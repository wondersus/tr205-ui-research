from pathlib import Path
import struct,hashlib
def read(name):
    return Path(name).read_bytes()
beats=read("beats.bin")
audio=read("audio.pcm")
frames=read("frames.pack")
pos=0
encoded=bytearray()
offsets=[0]
while pos<len(frames):
    n,=struct.unpack_from('<I',frames,pos)
    pos+=4
    if not (0<n<=227*170*2 and pos+n<=len(frames)):
        raise ValueError("压缩帧长度无效")
    encoded.extend(frames[pos:pos+n])
    pos+=n
    offsets.append(len(encoded))
if (len(offsets)-1,len(audio),len(beats))!=(6955,11142235*2,486*8):
    raise ValueError(f"帧数或音轨、灯光数据长度不符 {len(offsets)-1}, {len(audio)}, {len(beats)}")
h=struct.pack('<8s8I',b'TR205BA1',227,170,30000,1001,len(offsets)-1,48000,len(audio)//2,len(beats)//8)
with open("movie.ba","xb") as out:
    out.write(h)
    out.write(struct.pack('<%dI'%len(offsets),*offsets))
    out.write(beats)
    out.write(audio)
    out.write(encoded)
print(len(encoded),len(audio)//2,len(beats)//8,hashlib.sha256(read("movie.ba")).hexdigest())
