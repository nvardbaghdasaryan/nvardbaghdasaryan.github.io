"""Reduce the Chrome render to a 256-colour palette PNG; the six token colours stay exact.
Usage: python3 design/og/quant.py <in.png> <out.png> 256"""
import png, zlib, struct, sys, collections
w,h,px = png.read(sys.argv[1]); N=int(sys.argv[3])
cnt = collections.Counter(c for r in px for c in r)
boxes=[list(cnt.items())]
def rng(b,i): v=[c[i] for c,_ in b]; return max(v)-min(v)
TOK=[(0x0B,0x0D,0x12),(0xF2,0xF4,0xF8),(0x9D,0x8C,0xFF),(0xA9,0xB1,0xC1),(0x1A,0x1E,0x27),(0x4F,0xD8,0xEB)]
boxes=[[e for e in boxes[0] if e[0] not in TOK]]
while len(boxes)<N-len(TOK):
    # split the box with largest (range * weight) score
    cand=[(max(rng(b,i) for i in range(3))*sum(n for _,n in b)**0.5, k) for k,b in enumerate(boxes) if len(b)>1]
    if not cand: break
    _,k=max(cand); b=boxes.pop(k); i=max(range(3),key=lambda i:rng(b,i))
    b.sort(key=lambda e:e[0][i]); tot=sum(n for _,n in b); acc=0
    for j,(c,n) in enumerate(b):
        acc+=n
        if acc>=tot/2: break
    j=min(max(j,0),len(b)-2); boxes+= [b[:j+1], b[j+1:]]
pal=[]
for b in boxes:
    t=sum(n for _,n in b); pal.append(tuple(round(sum(c[i]*n for c,n in b)/t) for i in range(3)))
pal+=TOK
idx={}
for c in cnt:
    idx[c]=min(range(len(pal)),key=lambda k:(pal[k][0]-c[0])**2*3+(pal[k][1]-c[1])**2*4+(pal[k][2]-c[2])**2*2)
raw=b''.join(b'\x00'+bytes(idx[c] for c in r) for r in px)
def chunk(t,d): return struct.pack('>I',len(d))+t+d+struct.pack('>I',zlib.crc32(t+d)&0xffffffff)
bd=8
out=b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',struct.pack('>IIBBBBB',w,h,bd,3,0,0,0))+chunk(b'PLTE',b''.join(bytes(p) for p in pal))+chunk(b'IDAT',zlib.compress(raw,9))+chunk(b'IEND',b'')
open(sys.argv[2],'wb').write(out)
err=max(max(abs(a-b) for a,b in zip(c,pal[idx[c]])) for c in cnt)
print(len(pal),'colors',len(out),'bytes','maxchannelerr',err)
