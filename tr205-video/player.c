#define _GNU_SOURCE
#include <errno.h>
#include <fcntl.h>
#include <inttypes.h>
#include <math.h>
#include <poll.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <sys/stat.h>
#include <time.h>
#include <unistd.h>

enum { W=320,H=170,VW=227,LEFT=(W-VW)/2, RATE=48000, BLOCK=240, NBUF=3 };
struct Header {
    char magic[8];
    uint32_t w,h,num,den,nframes,rate,samples,beats;
};
struct Pulse { uint32_t on,off; };
static const struct Header *film;
static const struct Pulse *pulse;
static const uint32_t *index_offset;
static const int16_t *soundtrack;
static const uint8_t *video;
static uint32_t shade[256];
static uint32_t volume=3;
static const int gains[]={0,850,1900,3700,6400,9700,14200,19700};
static int gain=3700;
static int load_movie(const char *name){
    int fd=open(name,O_RDONLY|O_CLOEXEC);
    struct stat st;
    if(fd<0 || fstat(fd,&st) || st.st_size<40 || st.st_size>110*1024*1024)return 0;
    void *p=mmap(NULL,st.st_size,PROT_READ,MAP_PRIVATE,fd,0);
    close(fd);
    if(p==MAP_FAILED)return 0;
    film=p;
    if(memcmp(film->magic,"TR205BA1",8)||film->w!=VW||film->h!=H||
       film->rate!=RATE || film->num!=30000 || film->den!=1001 ||
       film->nframes!=6955 ||film->samples!=11142235 ||film->beats!=486)return 0;
    size_t base=sizeof(*film)+(film->nframes+1)*4+film->beats*8+film->samples*2;
    if((size_t)st.st_size<=base)return 0;
    index_offset=(const uint32_t*)(film+1);
    pulse=(const struct Pulse*)(index_offset+film->nframes+1);
    soundtrack=(const int16_t*)(pulse+film->beats);
    video=(const uint8_t*)(soundtrack+film->samples);
    if(index_offset[0] || index_offset[film->nframes]!=(size_t)st.st_size-base)return 0;
    for(uint32_t i=0;i<film->nframes;i++) if(index_offset[i]>=index_offset[i+1])return 0;
    for(uint32_t i=0;i<film->beats;i++)
        if(pulse[i].on>=pulse[i].off || pulse[i].off>film->samples ||
           pulse[i].off-pulse[i].on>RATE/14 ||
           (i && pulse[i].on-pulse[i-1].on<17280) ||
           (i && pulse[i].on<pulse[i-1].off)) return 0;
    for(unsigned i=0;i<256;i++)shade[i]=0xff000000u|(i*0x010101u);
    return 1;
}
static int decode(uint32_t frame,uint32_t *screen){
    if(frame>=film->nframes)return 0;
    const uint8_t *p=video+index_offset[frame], *end=video+index_offset[frame+1];
    int pos=0;
    uint8_t gray[VW*H];
    while(p<end){
        unsigned code=*p++;
        int run=(code&127)+1;
        if(pos>VW*H-run)return 0;
        if(code&128){
            if(p==end)return 0;
            memset(gray+pos,*p++,run);
        }else{
            if(end-p<run)return 0;
            memcpy(gray+pos,p,run);p+=run;
        }
        pos+=run;
    }
    if(pos!=VW*H)return 0;
    for(int y=0;y<H;y++){
        uint32_t *line=screen+W*y;
        memset(line,0,LEFT*4);
        for(int x=0;x<VW;x++)line[LEFT+x]=shade[gray[y*VW+x]];
        memset(line+LEFT+VW,0,(W-LEFT-VW)*4);
    }
    return 1;
}
static void mix(int16_t *dst,uint32_t at){
    int target=gains[volume];
    for(int i=0;i<BLOCK;i++){
        uint32_t s=at+i;
        int src=s<film->samples?soundtrack[s]:0;
        int g=gain+(target-gain)*(i+1)/BLOCK;
        dst[2*i]=dst[2*i+1]=(int16_t)((src*g)/32768);
    }
    gain=target;
}
static uint32_t frame_at(uint32_t sample){
    uint64_t i=(sample+576ull)*film->num/((uint64_t)film->den*RATE);
    return i>=film->nframes?film->nframes-1:(uint32_t)i;
}
static int led_at(uint32_t played,uint32_t *cursor){
    while(*cursor<film->beats && played>=pulse[*cursor].off)(*cursor)++;
    return *cursor<film->beats && played>=pulse[*cursor].on;
}
struct Clock { uint32_t passed; int64_t at; };
static uint32_t advance(struct Clock *clk,uint32_t sent,long delay,int64_t us){
    if(delay<0)delay=0;
    uint32_t live=(uint32_t)delay<sent?sent-(uint32_t)delay:0;
    int64_t dt=clk->at?us-clk->at:0;
    int64_t predicted=clk->passed+dt*RATE/1000000;
    int64_t error=(int64_t)live-predicted;
    int64_t cur=(llabs(error)>720||!clk->at)?live:predicted+error/6;
    if(cur<clk->passed)cur=clk->passed;
    if(cur>sent)cur=sent;
    clk->at=us;
    return clk->passed=(uint32_t)cur;
}
// 等待画面为黑底白色播放键，标题和时间使用内嵌点阵。
static const uint8_t glyphs[][7]={
    {30,17,17,30,17,17,30},{14,17,17,31,17,17,17},{30,17,17,17,17,17,30},
    {30,17,17,30,16,16,16},{16,16,16,16,16,16,31},{31,16,16,30,16,16,31},
    {4,4,4,4,4,0,4},{14,17,19,21,25,17,14},{30,1,1,14,1,1,30},
    {0,4,4,0,4,4,0},{31,16,16,30,1,1,30},{14,17,1,2,4,8,31}
};
static void title(uint32_t *img,const char *s,int y,int size,uint32_t ink){
    const char *chars="BADPLE!03:52";
    int x=(W-(int)(strlen(s)*6-1)*size)/2;
    for(;*s;s++,x+=6*size){
        const char *ptr=strchr(chars,*s);
        if(!ptr)continue;
        for(int r=0;r<7;r++)for(int c=0;c<5;c++)
            if(glyphs[ptr-chars][r]&(16>>c))
                for(int dy=0;dy<size;dy++)for(int dx=0;dx<size;dx++)
                    img[(y+r*size+dy)*W+x+c*size+dx]=ink;
    }
}
static void poster(uint32_t *img){
    memset(img,0,W*H*4);
    title(img,"BAD APPLE!!",24,2,0xffffffff);
    for(int y=-34;y<=34;y++)for(int x=-34;x<=34;x++){
        int n=0;
        for(int a=0;a<4;a++)for(int b=0;b<4;b++){
            float dx=x+(a+.5f)/4, dy=y+(b+.5f)/4;
            float r=dx*dx+dy*dy;
            if((r<961 && r>841) || (dx>=-7 && dx<14 && fabsf(dy)<(14-dx)*.62f))n++;
        }
        if(n)img[(89+y)*W+160+x]=shade[255*n/16];
    }
    title(img,"03:52",137,1,shade[177]);
}
static int selfcheck(void){
    uint32_t *pixels=malloc(W*H*4),first=0,last=0,flashes=0,cursor=0;
    if(!pixels)return 1;
    poster(pixels);
    for(uint32_t i=0;i<film->nframes;i++){
        if(!decode(i,pixels))return 2;
        for(int j=0;j<H;j++)if(pixels[j*W+LEFT-1]||pixels[j*W+LEFT+VW])return 3;
    }
    int16_t buf[2*BLOCK];
    int max=0,lit=0;
    for(uint32_t i=0;i<film->samples;i+=BLOCK){
        mix(buf,i);
        for(int j=0;j<BLOCK;j++){
            if(buf[j*2]!=buf[j*2+1])return 4;
            int v=abs(buf[j*2]);if(v>max)max=v;
        }
    }
    struct Clock test={0};
    uint32_t n=0;
    for(uint32_t i=0;i<film->samples;i+=96){
        long queued=1920+(i%240);
        uint32_t s=advance(&test,i+queued,queued,1+i*1000ll/48);
        int p=led_at(s,&cursor);
        if(p && !lit){if(!flashes)first=s; flashes++;last=s;}
        lit=p;
        uint32_t j=frame_at(s);
        if(j>n+1 || j<n || s!=i)return 5;
        n=j;
    }
    printf("frames=%u samples=%u peak=%d pulses=%u first_ms=%u last_ms=%u clock_frames=%u\n",
           film->nframes,film->samples,max,flashes,first/48,last/48,n+1);
    free(pixels);
    return flashes!=film->beats || n+1!=film->nframes || !max;
}
#ifdef HOST
int main(int argc,char **argv){return argc==2 && load_movie(argv[1])?selfcheck():1;}
#else
#include <linux/input.h>
#include <sys/ioctl.h>
#include <sys/wait.h>
typedef void* Obj;
typedef void (*Callback)(void);
extern Obj wl_display_connect(const char *);
extern int wl_display_roundtrip(Obj),wl_display_dispatch(Obj),wl_display_flush(Obj),wl_display_get_fd(Obj);
extern void wl_display_disconnect(Obj);
extern int wl_proxy_add_listener(Obj,Callback *,void *);
extern void wl_proxy_marshal(Obj,unsigned,...);
extern Obj wl_proxy_marshal_constructor(Obj,unsigned,const void *,...);
extern Obj wl_proxy_marshal_constructor_versioned(Obj,unsigned,const void *,unsigned,...);
#define IFACE(n) extern const char wl_##n##_interface[]
IFACE(registry);IFACE(compositor);IFACE(surface);IFACE(shm);IFACE(shm_pool);
IFACE(buffer);IFACE(shell);IFACE(shell_surface);IFACE(seat);IFACE(touch);
#define CREATE(o,op,n,...) wl_proxy_marshal_constructor(o,op,wl_##n##_interface,NULL,##__VA_ARGS__)
#define CB(f) ((Callback)(f))
extern int snd_pcm_open(Obj *,const char *,int,int),snd_pcm_close(Obj),snd_pcm_drop(Obj);
extern int snd_pcm_set_params(Obj,int,int,unsigned,unsigned,int,unsigned);
extern int snd_pcm_sw_params_malloc(Obj *),snd_pcm_sw_params_current(Obj,Obj);
extern int snd_pcm_sw_params_set_start_threshold(Obj,Obj,unsigned long),snd_pcm_sw_params(Obj,Obj);
extern void snd_pcm_sw_params_free(Obj);
extern int snd_pcm_prepare(Obj),snd_pcm_delay(Obj,long *),snd_pcm_state(Obj);
extern long snd_pcm_writei(Obj,const void *,unsigned long),snd_pcm_avail_update(Obj);
static Obj display,compositor,shm,shell,seat,touch,surface,pcm;
struct Frame { Obj handle;uint32_t *pixels;int busy; };
static struct Frame frames[NBUF];
static int armed,started,exit_key,power,side,lit=-1;
static volatile sig_atomic_t done;
static const char *lamp="/sys/class/leds/camera-led/brightness";
static const char *bl="/sys/class/backlight/backlight/bl_power";
static const char *brightness="/sys/class/backlight/backlight/brightness";
static int64_t now_us(void){
    struct timespec ts;clock_gettime(CLOCK_MONOTONIC,&ts);
    return ts.tv_sec*1000000ll+ts.tv_nsec/1000;
}
static int setting(const char *path,const char *v){
    int fd=open(path,O_WRONLY|O_CLOEXEC);
    if(fd<0)return 0;
    ssize_t n;
    do n=write(fd,v,strlen(v));while(n<0 && errno==EINTR);
    close(fd);return n==(ssize_t)strlen(v);
}
static void light(int on){
    if(lit!=on && setting(lamp,on?"175\n":"0\n"))lit=on;
}
static int backlight(int on){
    if(!on){setting(brightness,"0\n");return setting(bl,"4\n");}
    return setting(bl,"0\n") && setting(brightness,"160\n");
}
static void stop(int sig){done=1;}
static void press(void *data,Obj obj,unsigned serial,unsigned t,Obj target,int id,int x,int y){
    if(armed && !started && target==surface && id>=0 && !exit_key)started=1;
}
static void up(void *data,Obj o,unsigned serial,unsigned t,int id){}
static void motion(void *data,Obj o,unsigned t,int id,int x,int y){}
static void empty(void *data,Obj o){}
static void ping(void *d,Obj o,unsigned serial){wl_proxy_marshal(o,0,serial);}
static void configure(void *d,Obj o,unsigned e,int w,int h){}
static void release(void *data,Obj o){((struct Frame*)data)->busy=0;}
static void capabilities(void *data,Obj o,unsigned bits){
    static Callback ev[]={CB(press),CB(up),CB(motion),CB(empty),CB(empty)};
    if((bits&4)&&!touch){
        touch=CREATE(o,2,touch);
        if(touch)wl_proxy_add_listener(touch,ev,NULL);
    }
}
static void global(void *data,Obj reg,unsigned n,const char *iface,unsigned version){
#define BIND(k) if(!strcmp(iface,"wl_" #k))k=wl_proxy_marshal_constructor_versioned(reg,0,wl_##k##_interface,1,n,iface,1,NULL)
    BIND(compositor);BIND(shm);BIND(shell);BIND(seat);
}
static void removed(void *d,Obj r,unsigned n){}
static int setup(void){
    static Callback registry_ev[]={CB(global),CB(removed)},seat_ev[]={CB(capabilities)};
    static Callback shell_ev[]={CB(ping),CB(configure),CB(empty)},buffer_ev[]={CB(release)};
    display=wl_display_connect(NULL);
    if(!display)return 0;
    Obj reg=CREATE(display,1,registry);
    wl_proxy_add_listener(reg,registry_ev,NULL);
    if(wl_display_roundtrip(display)<0||!compositor||!seat||!shm||!shell)return 0;
    wl_proxy_add_listener(seat,seat_ev,NULL);
    surface=CREATE(compositor,0,surface);
    Obj role=CREATE(shell,0,shell_surface,surface);
    if(!surface||!role)return 0;
    wl_proxy_add_listener(role,shell_ev,NULL);
    wl_proxy_marshal(role,5,0u,0u,NULL);
    char tmp[]="/tmp/apple-pixels.XXXXXX";
    int fd=mkstemp(tmp);
    if(fd<0)return 0;
    unlink(tmp);
    int bytes=W*H*4*NBUF;
    if(ftruncate(fd,bytes))return 0;
    uint32_t *pixels=mmap(NULL,bytes,PROT_READ|PROT_WRITE,MAP_SHARED,fd,0);
    if(pixels==MAP_FAILED)return 0;
    Obj pool=CREATE(shm,0,shm_pool,fd,bytes);
    close(fd);
    if(!pool)return 0;
    for(int i=0;i<NBUF;i++){
        frames[i].pixels=pixels+W*H*i;
        frames[i].handle=CREATE(pool,0,buffer,W*H*4*i,W,H,W*4,1u);
        if(!frames[i].handle)return 0;
        wl_proxy_add_listener(frames[i].handle,buffer_ev,&frames[i]);
    }
    return wl_display_roundtrip(display)>=0 && touch;
}
static int paint(int n){
    for(int i=0;i<NBUF;i++){
        struct Frame *f=frames+i;
        if(f->busy)continue;
        if(n<0)poster(f->pixels);
        else if(!decode((uint32_t)n,f->pixels))return -1;
        f->busy=1;
        wl_proxy_marshal(surface,1,f->handle,0,0);
        wl_proxy_marshal(surface,2,0,0,W,H);
        wl_proxy_marshal(surface,6);
        return 1;
    }
    return 0;
}
static int input(int wait_ms){
    int events=POLLIN;
    if(wl_display_flush(display)<0){
        if(errno!=EAGAIN)return -1;
        events|=POLLOUT;
    }
    struct pollfd fds[]={{wl_display_get_fd(display),events,0},{power,POLLIN,0},{side,POLLIN,0}};
    int n=poll(fds,3,wait_ms);
    if(n<0)return errno==EINTR?0:-1;
    for(int j=0;j<3;j++)if(fds[j].revents&(POLLERR|POLLHUP|POLLNVAL))return -1;
    if((fds[0].revents&POLLIN)&&wl_display_dispatch(display)<0)return -1;
    for(int j=1;j<3;j++)if(fds[j].revents&POLLIN){
        struct input_event e;
        while(read(fds[j].fd,&e,sizeof e)==sizeof e){
            if(e.type!=EV_KEY)continue;
            if(e.code==KEY_POWER){
                if(e.value==1)exit_key=1;
                if(exit_key && !e.value)done=1;
            }
            if(e.value==1||e.value==2){
                if(e.code==KEY_VOLUMEUP && volume<7)volume++;
                if(e.code==KEY_VOLUMEDOWN && volume>0)volume--;
            }
        }
    }
    return 0;
}
static int audio(void){
    int e=-1;
    for(int i=0;i<4;i++){
        e=snd_pcm_open(&pcm,"hooks_ply",0,1);
        if(e!=-EBUSY && e!=-EAGAIN)break;
        usleep(12000);
    }
    if(e<0){pcm=NULL;return e;}
    if((e=snd_pcm_set_params(pcm,2,3,2,RATE,0,64000))<0)return e;
    Obj sw;
    if((e=snd_pcm_sw_params_malloc(&sw))<0)return e;
    e=snd_pcm_sw_params_current(pcm,sw);
    if(e>=0)e=snd_pcm_sw_params_set_start_threshold(pcm,sw,3*BLOCK);
    if(e>=0)e=snd_pcm_sw_params(pcm,sw);
    snd_pcm_sw_params_free(sw);
    return e;
}
static int play(void){
    int e=audio();
    if(e<0){fprintf(stderr,"PCM %d\n",e);return 5;}
    struct Clock clk={0};
    int16_t block[2*BLOCK];
    uint32_t sent=0,cursor=0,last_passed=0,displayed=0,skipped=0,underruns=0;
    int used=BLOCK,last=-1;
    int64_t alive=now_us();
    gain=gains[volume];
    while(!done){
        if(input(0)<0)return 6;
        if(done)break;
        long space=snd_pcm_avail_update(pcm);
        int error=space<0?(int)space:0;
        for(int step=0;step<10 && space>0 && sent<film->samples+RATE/5;step++){
            if(used==BLOCK){mix(block,sent);used=0;}
            long want=BLOCK-used;
            if(want>space)want=space;
            long n=snd_pcm_writei(pcm,block+2*used,(unsigned long)want);
            if(n<=0){error=(int)n;break;}
            used+=(int)n;
            sent+=(uint32_t)n;
            space-=n;
        }
        if(error==-EPIPE || snd_pcm_state(pcm)==4){
            light(0);
            if(++underruns>10 || snd_pcm_prepare(pcm)<0)return 7;
            sent=clk.passed;
            used=BLOCK;clk.at=0;
            continue;
        }
        if(error<0 && error!=-EINTR && error!=-EAGAIN)return 8;
        long delay;
        if(snd_pcm_state(pcm)==3 && !snd_pcm_delay(pcm,&delay)){
            uint32_t played=advance(&clk,sent,delay,now_us());
            if(played>last_passed){last_passed=played;alive=now_us();}
            if(played>=film->samples)break;
            light(!exit_key && volume && led_at(played,&cursor));
            int frame=(int)frame_at(played);
            if(frame!=last){
                int ok=paint(frame);
                if(ok<0)return 9;
                if(ok){skipped+=frame-last-1;displayed++;last=frame;}
            }
        }
        if(now_us()-alive>1600000)return 10;
        if(input(2)<0)return 11;
    }
    fprintf(stderr,"end shown=%u skipped=%u underruns=%u sample=%u\n",displayed,skipped,underruns,clk.passed);
    return exit_key?42:0;
}
static int locked(void){
    int fd=open(bl,O_RDONLY|O_CLOEXEC);
    if(fd<0)return -1;
    char v=0;
    int ok=read(fd,&v,1)==1;
    close(fd);return !ok?-1:v=='4'?1:v=='0'?0:-1;
}
static int power_tap(void){
    struct input_event tap[4]={0};
    tap[0].type=EV_KEY;tap[0].code=KEY_POWER;tap[0].value=1;
    tap[2].type=EV_KEY;tap[2].code=KEY_POWER;
    int fd=open("/dev/input/event0",O_WRONLY|O_CLOEXEC);
    if(fd<0)return 0;
    int ok=write(fd,tap,sizeof tap)==sizeof tap;
    close(fd);return ok;
}
static int child(void){
    signal(SIGTERM,stop);signal(SIGINT,stop);
    power=open("/dev/input/event0",O_RDONLY|O_NONBLOCK|O_CLOEXEC);
    side=open("/dev/input/event2",O_RDONLY|O_NONBLOCK|O_CLOEXEC);
    if(power<0 || side<0 || ioctl(power,EVIOCGRAB,1)<0 || ioctl(side,EVIOCGRAB,1)<0)return 12;
    if(!setup() || paint(-1)!=1 || wl_display_roundtrip(display)<0)return 13;
    if(locked()!=1 || !backlight(1))return 14;
    light(0);
    armed=1;
    fprintf(stderr,"READY locked_source=1 armed=1 audio=closed touch=1 pid=%ld\n",(long)getpid());
    while(!done && !started)if(input(-1)<0)return 15;
    int status=exit_key?42:0;
    if(started && !exit_key && !done){
        fprintf(stderr,"START touch\n");
        status=play();
    }
    light(0);
    if(pcm){snd_pcm_drop(pcm);snd_pcm_close(pcm);}
    backlight(0);
    wl_display_disconnect(display);
    close(side);close(power);
    return status;
}
int main(int argc,char **argv){
    if(argc!=2 || !load_movie("movie.ba"))return 2;
    if(!strcmp(argv[1],"--check"))return selfcheck();
    if(strcmp(argv[1],"--arm"))return 64;
    char path[160];
    if(!getcwd(path,sizeof path) || strncmp(path,"/tmp/tr205-show.",16) || strchr(path+16,'/'))return 18;
    signal(SIGHUP,SIG_IGN);
    int was_locked=locked();
    if(was_locked<0)return 19;
    if(!was_locked){
        if(!power_tap())return 20;
        for(int k=0;k<100 && locked()!=1;k++)usleep(10000);
        if(locked()!=1)return 21;
        usleep(120000);
    }
    pid_t pid=fork();
    if(pid==0)_exit(child());
    int status=-1;
    if(pid>0){
        while(waitpid(pid,&status,0)<0 && errno==EINTR){}
    }
    int code=status>=0 && WIFEXITED(status)?WEXITSTATUS(status):22;
    setting(lamp,"0\n");
    backlight(0);
    usleep(120000);
    if(!was_locked && code!=42 && locked()==1)power_tap();
    fprintf(stderr,"RESTORED code=%d locked_before=%d\n",code,was_locked);
    if(code==0 || code==42){
        unlink("movie.ba");unlink("player");unlink("session.log");
        if(!chdir("/tmp"))rmdir(path);
    }
    return code;
}
#endif
