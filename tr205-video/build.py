#!/usr/bin/env python3
"""用指定片源构建 TR205 临时播放器。所有校验均在本机静默完成。"""

import argparse
import hashlib
import json
from pathlib import Path
import shutil
import subprocess
import sys
import tempfile

SRC = Path(__file__).resolve().parent
SOURCE_SHA = "d8339642fd3303a0c4971e1564515e82f69ef61b700ce17b681debb19404c23a"


def digest(path):
    h = hashlib.sha256()
    with path.open("rb") as src:
        for chunk in iter(lambda: src.read(1024 * 1024), b""):
            h.update(chunk)
    return h.hexdigest()


def prepare(source, work):
    common = ["ffmpeg", "-nostdin", "-v", "error", "-xerror", "-n", "-i", str(source)]
    flags = ["clang", "-O3", "-Wall", "-Wextra", "-Werror"]
    subprocess.run(flags + [str(SRC / "compress.c"), "-o", "compress"], cwd=work, check=True)
    video = common + [
        "-map", "0:v:0", "-an", "-vf",
        "scale=227:170:flags=lanczos+accurate_rnd:in_range=tv:out_range=full,format=gray",
        "-fps_mode", "passthrough", "-f", "rawvideo", "-",
    ]
    with (work / "frames.pack").open("xb") as frames, subprocess.Popen(
        video, cwd=work, stdout=subprocess.PIPE
    ) as decoder:
        try:
            encoder = subprocess.run(["./compress"], cwd=work, stdin=decoder.stdout, stdout=frames)
        finally:
            decoder.stdout.close()
        encoder.check_returncode()
        if decoder.wait():
            raise RuntimeError("视频解码未完成")
    audio = common + [
        "-map", "0:a:0", "-vn", "-af",
        "pan=mono|c0=0.5*c0+0.5*c1,aresample=48000:filter_size=64,volume=0.84,"
        "highpass=f=95:p=2,alimiter=limit=0.94:level=false:latency=true",
        "-f", "s16le", "audio.pcm",
    ]
    subprocess.run(audio, cwd=work, check=True)
    subprocess.run([sys.executable, str(SRC / "rhythm.py"), str(source)], cwd=work, check=True)
    subprocess.run([sys.executable, str(SRC / "pack.py")], cwd=work, check=True)
    subprocess.run(flags + ["-DHOST=1", str(SRC / "player.c"), "-o", "verify"], cwd=work, check=True)
    subprocess.run(["./verify", "movie.ba"], cwd=work, check=True)


def main():
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("source", type=Path, help="本地 MP4 路径")
    parser.add_argument("--host-only", action="store_true", help="仅运行主机测试，不保留产物")
    parser.add_argument("--zig", default="zig", help="Zig 0.13.0 可执行文件路径")
    parser.add_argument("--libs", type=Path, help="目标架构的动态库目录")
    args = parser.parse_args()
    source = args.source.resolve(strict=True)
    if sys.byteorder != "little":
        parser.error("制作工具要求小端主机")
    if digest(source) != SOURCE_SHA:
        parser.error("片源 SHA-256 与本版本不匹配，请核对 README")
    destination = SRC / "build"
    if not args.host_only:
        if destination.exists():
            parser.error("build 已存在，请保留旧版并换用新的工作目录")
        if not args.libs:
            parser.error("交叉编译需指定 --libs，主机测试可用 --host-only")
        libs = args.libs.resolve(strict=True)
        for lib in ("libasound.so", "libwayland-client.so"):
            if not (libs / lib).is_file():
                parser.error("缺少目标库 " + lib)
        zig = shutil.which(args.zig)
        if not zig or subprocess.check_output([zig, "version"], text=True).strip() != "0.13.0":
            parser.error("需要 Zig 0.13.0")
        zig = str(Path(zig).resolve())
    with tempfile.TemporaryDirectory(prefix=".stage-", dir=SRC) as tmp:
        work = Path(tmp)
        prepare(source, work)
        if args.host_only:
            return
        subprocess.run([
            zig, "build-exe", "-cflags", "-Wall", "-Wextra", "-Wno-unused-parameter", "-Werror",
            "--", str(SRC / "player.c"), "-target", "aarch64-linux-gnu.2.28", "-mcpu", "cortex_a35",
            "-lc", "-lm", "-L" + str(libs), "-lwayland-client", "-lasound",
            "-O", "ReleaseFast", "--cache-dir", ".cache", "--global-cache-dir", ".global-cache",
            "-fstrip", "-femit-bin=player",
        ], cwd=work, check=True)
        out = work / "ready"
        out.mkdir()
        manifest = {}
        for name in ("player", "movie.ba"):
            (work / name).rename(out / name)
            manifest[name] = digest(out / name)
        (out / "sha256.json").write_text(json.dumps(manifest, indent=2) + "\n", encoding="ascii")
        out.rename(destination)
    print("构建及静默校验通过，产物位于", destination)


if __name__ == "__main__":
    main()
