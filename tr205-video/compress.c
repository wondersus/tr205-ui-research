#include <stdio.h>
#include <stdint.h>
#include <stdlib.h>
enum { W=227,H=170,N=W*H };
int main(void) {
    uint8_t in[N], out[N*2];
    static uint8_t lut[256];
    unsigned frames=0, bytes=0;
    for(int k=0;k<256;k++) lut[k]=k<4?0:k>251?255:k;
    for(;;){
        size_t n=fread(in,1,N,stdin);
        if(!n)break;
        if(n!=N)return 1;
        for(int k=0;k<N;k++) in[k]=lut[in[k]];
        unsigned j=0,i=0;
        while(i<N){
            unsigned r=i+1;
            while(r<N && r-i<128 && in[r]==in[i])r++;
            if(r-i>=3){out[j++]=128|(r-i-1);out[j++]=in[i];i=r;continue;}
            unsigned start=i,pos=j++;
            do{
                out[j++]=in[i++];
            }while(i<N && i-start<128 && (i+2>=N || in[i]!=in[i+1] || in[i]!=in[i+2]));
            out[pos]=i-start-1;
        }
        if(fwrite(&j,4,1,stdout)!=1 || fwrite(out,1,j,stdout)!=j) return 2;
        bytes+=j; frames++;
    }
    fprintf(stderr,"frames=%u, packed_bytes=%u\n",frames,bytes);
    return ferror(stdin)||fflush(stdout)||frames!=6955;
}
