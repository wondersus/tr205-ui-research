#!/usr/bin/env python3
import hashlib
import json
import shutil
import re
import subprocess
import sys
import time
from pathlib import Path

here = Path(__file__).resolve().parent
root = here / "build"
bundled = here.parent / "platform-tools" / "adb"
adb = str(bundled) if bundled.is_file() else shutil.which("adb")
fader = "9ce176e9fba6c91d22d6fbad415897814f5f39fc6496760f8625144b4bc0464e"

def call(*args, timeout=10):
    r = subprocess.run([adb, "-d", *args], text=True, errors="replace",
                       stdout=subprocess.PIPE, stderr=subprocess.PIPE, timeout=timeout)
    if r.returncode:
        raise RuntimeError((r.stderr or r.stdout or "设备没有完成操作").strip())
    return r.stdout.replace("\r","").strip()

def shell(command, timeout=10):
    return call("shell", command, timeout=timeout)

def check_local():
    manifest = root / "sha256.json"
    if not manifest.is_file():
        raise RuntimeError("请先按 README 使用 build.py 制作播放器。")
    assets = json.loads(manifest.read_text(encoding="ascii"))
    if not isinstance(assets, dict) or set(assets) != {"movie.ba", "player"}:
        raise RuntimeError("构建清单与预期不符。")
    for name, checksum in assets.items():
        digest = hashlib.sha256()
        with (root / name).open("rb") as f:
            for block in iter(lambda:f.read(1048576), b""):
                digest.update(block)
        if digest.hexdigest() != checksum:
            raise RuntimeError("校验失败，请勿使用 "+name)
    print("音画和播放器文件校验通过。", flush=True)
    return assets

def arm():
    assets = check_local()
    if sys.argv[1:]==["--check-local"]:
        return
    if sys.argv[1:] not in ([],["--now"]):
        raise RuntimeError("请直接运行此文件。")
    if not adb:
        raise RuntimeError("找不到 ADB，请核对 platform-tools 路径。")
    deadline = time.monotonic() + (0 if "--now" in sys.argv else 45)
    print("等待一支已开机、开启 ADB 的 TR205，请用数据线直连 Mac。", flush=True)
    while True:
        try:
            if call("get-state", timeout=5)=="device":
                break
        except RuntimeError as e:
            if "more than one" in str(e):raise
        if time.monotonic()>=deadline:
            raise RuntimeError("Mac 尚未找到词典笔。接好数据线后，双击本文件即可重试。")
        time.sleep(1)
    # 仅对已确认的 V19 进程操作。锁屏、显示和音频均由播放器负责。
    preflight = """
set -e
p=$(pidof fader || :)
case "$p" in ''|*[!0-9]*) echo '未检测到唯一的推子进程。'; exit 21;; esac
test "$(sha256sum /proc/$p/exe | cut -d ' ' -f1)" = FADER || { echo '当前程序不匹配 V19。'; exit 22; }
test -S /tmp/.xdg/wayland-0 || { echo '图形服务尚未就绪。'; exit 23; }
for file in /dev/input/event0 /dev/input/event2 /sys/class/backlight/backlight/bl_power /sys/class/backlight/backlight/brightness /sys/class/leds/camera-led/brightness; do
  test -w "$file" || { echo "接口不可用 $file"; exit 24; }
done
if pidof player >/dev/null; then echo '有播放器在运行，请先检查笔的屏幕。'; exit 25; fi
test "$(df -k /tmp | tail -n 1 | awk '{print $4}')" -gt 72000 || { echo '临时存储不足。'; exit 26; }
test "$(cat /sys/class/leds/camera-led/brightness)" = 0 || { echo '请先松开屏幕与笔尖。'; exit 27; }
if cat /proc/asound/card*/pcm*p/sub*/status | grep -v '^closed$' >/dev/null; then echo '声卡仍在使用，松手后等三秒再试。'; exit 28; fi
""".replace("FADER",fader)
    shell(preflight)
    tmp=shell("umask 077; mktemp -d /tmp/tr205-show.XXXXXX")
    if not re.fullmatch(r"/tmp/tr205-show\.[a-zA-Z0-9]{6}",tmp):
        raise RuntimeError("临时目录异常。")
    print("传送到词典笔的临时内存。请先不要触屏。",flush=True)
    print("笔端临时目录", tmp, flush=True)
    call("push",str(root/"player"),str(root/"movie.ba"),tmp+"/",timeout=50)
    verify = ["set -e","cd "+tmp]
    for name, checksum in assets.items():
        verify.append("test \"$(sha256sum "+name+" | cut -d ' ' -f1)\" = "+checksum+
                      " || { echo '笔端散列校验失败'; exit 29; }")
    verify += ["chmod 700 player","timeout -k 1 12 ./player --check"]
    result=shell("\n".join(verify),timeout=20)
    if "frames=6955" not in result or "pulses=486" not in result or "clock_frames=6955" not in result:
        raise RuntimeError("笔端静默自检未通过。")
    print("笔端全片静默自检通过。",flush=True)
    shell(preflight)
    launch="cd "+tmp+" && { XDG_RUNTIME_DIR=/tmp/.xdg setsid ./player --arm </dev/null >session.log 2>&1 & }"
    shell(launch)
    for i in range(20):
        time.sleep(.15)
        log=shell("cd "+tmp+" && cat session.log")
        if "RESTORED" in log:
            raise RuntimeError("播放器退出，推子已接回。"+log)
        if "READY " in log:
            print("就绪。轻点屏幕一次开始，侧键调音量，电源键提前退出。",flush=True)
            return
    state=shell("if pidof player >/dev/null; then echo running; else echo stopped; fi")
    raise RuntimeError("未看到待播标记，请核对屏幕和临时日志，当前进程状态 " + state)

if __name__=="__main__":
    try:
        arm()
    except (RuntimeError, OSError, ValueError, subprocess.TimeoutExpired) as error:
        print(str(error), file=sys.stderr)
        sys.exit(1)
