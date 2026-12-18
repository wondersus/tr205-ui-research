import array,math,subprocess,statistics,struct
import sys
source = sys.argv[1] if len(sys.argv) == 2 else "complete.mp4"
hz = 200
def band(filt):
    cmd = ['ffmpeg','-nostdin','-v','error','-i',source,'-vn','-af',
           'pan=mono|c0=0.5*c0+0.5*c1,aresample=12000,'+filt,'-f','s16le','-']
    raw = array.array("h",subprocess.check_output(cmd))
    return [math.sqrt(sum(x*x for x in raw[i:i+60])/60) for i in range(0,len(raw)-59,60)]
def attack(a):
    b=[math.log(1+x/180) for x in a]
    y=[0.]*len(a)
    for i in range(10,len(a)-4):
        recent=sum(b[i:i+3])/3
        past=sum(b[i-9:i-2])/7
        y[i]=max(0,recent-past-.08)*min(1,a[i+1]/750)
    scale=sorted(y)[int(.98*len(a))]
    return [min(3,v/scale) for v in y]
low=band('highpass=f=39:p=2,lowpass=f=155:p=2,lowpass=f=155:p=2')
high=band('highpass=f=1800:p=2')
a,b=attack(low),attack(high)
flux=[x+.40*y for x,y in zip(a,b)]
times=[i for i in range(3,len(a)-4) if flux[i]>.32 and flux[i]==max(flux[i-3:i+4])]
def strength(bpm):
    w=math.tau*bpm/(60*hz)
    return abs(sum(flux[i]*complex(math.cos(i*w),math.sin(i*w)) for i in times))
top=sorted([(strength(j/50),j/50) for j in range(5000,9001)],reverse=True)
bpm=top[0][1]
step=60*hz/bpm
def phase_score(p):
    return sum(max(flux[max(0,round(p+n*step)-4):round(p+n*step)+5],default=0)
               for n in range(int(len(flux)/step)))
phase=max(range(round(step)),key=phase_score)
print('tempo',top[:4], 'phase_ms',phase*5,'step_ms',step*5)
pulses=[]
for k in range(math.ceil(len(flux)/step)):
    pred=round(phase+k*step)
    if pred+10>=len(a):break
    cand=range(max(pred-9,2),pred+10)
    best=max(cand,key=lambda j:flux[j]*math.exp(-.5*((j-pred)/5)**2))
    val=flux[best]
    if max(low[max(0,pred-4):pred+14])<280 and max(high[max(0,pred-4):pred+14])<200:continue
    if val<.10 and low[pred]<1600:continue
    # 限制拍点修正，柔和拍使用短脉冲。
    pos=round((.30*pred+.70*best) if val>.24 else pred)
    if pulses and pos*5-pulses[-1][0]<360:continue
    dur=round(24+31*min(1,val/1.7))
    pulses.append((pos*5,dur))
print('pulses',len(pulses),'first',pulses[:10],'last',pulses[-6:])
print('median interval',statistics.median(t[0]-s[0] for s,t in zip(pulses,pulses[1:])))
print('per 10s',[sum(1 for t,_ in pulses if i*10000<=t<(i+1)*10000) for i in range(24)])
with open('beats.bin','xb') as f:
    for t,d in pulses:f.write(struct.pack('<II',t*48,(t+d)*48))
