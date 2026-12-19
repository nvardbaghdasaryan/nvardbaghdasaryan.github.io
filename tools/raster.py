"""Rasterize the NB favicon geometry (mirrors favicon.svg exactly) with stdlib only."""
import math, struct, sys, zlib

BG = (0x0B, 0x0D, 0x12); ACC = (0x9D, 0x8C, 0xFF); SIG = (0x4F, 0xD8, 0xEB)
HW = 1.75  # half of stroke-width 3.5
SEGS = [((6,24),(6,10)), ((6,10),(12.5,24)), ((12.5,24),(12.5,10)),
        ((17.5,10),(17.5,24)), ((17.5,24),(21.75,24)), ((21.75,17),(17.5,17)),
        ((17.5,17),(21.25,17)), ((21.25,10),(17.5,10))]
ARCS = [((21.75,20.5),3.5), ((21.25,13.5),3.5)]  # right half-circles
DOT = ((26.5,5.5),2.5)

def dseg(px,py,a,b):
    ax,ay=a; bx,by=b; dx,dy=bx-ax,by-ay
    t=max(0,min(1,((px-ax)*dx+(py-ay)*dy)/(dx*dx+dy*dy)))
    return math.hypot(px-ax-t*dx, py-ay-t*dy)

def darc(px,py,c,r):
    cx,cy=c
    if px>=cx: return abs(math.hypot(px-cx,py-cy)-r)
    return min(math.hypot(px-cx,py-cy+r), math.hypot(px-cx,py-cy-r))

def in_stroke(x,y):
    return any(dseg(x,y,a,b)<=HW for a,b in SEGS) or any(darc(x,y,c,r)<=HW for c,r in ARCS)

def in_rrect(x,y,rx=7.0,s=32.0):
    cx=min(max(x,rx),s-rx); cy=min(max(y,rx),s-rx)
    return math.hypot(x-cx,y-cy)<=rx

def render(size, full_bg, ss=8):
    k=32.0/size; rows=[]
    for j in range(size):
        row=bytearray()
        for i in range(size):
            r=g=b=a=0.0
            for sj in range(ss):
                for si in range(ss):
                    x=(i+(si+0.5)/ss)*k; y=(j+(sj+0.5)/ss)*k
                    if not full_bg and not in_rrect(x,y): continue
                    if math.hypot(x-DOT[0][0],y-DOT[0][1])<=DOT[1]: c=SIG
                    elif in_stroke(x,y): c=ACC
                    else: c=BG
                    r+=c[0]; g+=c[1]; b+=c[2]; a+=1
            n=ss*ss
            if a: px=(round(r/a),round(g/a),round(b/a),round(255*a/n))
            else: px=(0,0,0,0)
            row+=bytes(px[:3] if full_bg else px)
        rows.append(bytes(row))
    return rows

def png(size, rows, alpha):
    raw=b''.join(b'\x00'+r for r in rows)
    def chunk(t,d): return struct.pack('>I',len(d))+t+d+struct.pack('>I',zlib.crc32(t+d)&0xffffffff)
    ihdr=struct.pack('>IIBBBBB',size,size,8,6 if alpha else 2,0,0,0)
    return b'\x89PNG\r\n\x1a\n'+chunk(b'IHDR',ihdr)+chunk(b'IDAT',zlib.compress(raw,9))+chunk(b'IEND',b'')

def ico(pngdata,size):
    hdr=struct.pack('<HHH',0,1,1)
    ent=struct.pack('<BBBBHHII',size%256,size%256,0,0,1,32,len(pngdata),6+16)
    return hdr+ent+pngdata

if __name__=='__main__':
    site=sys.argv[1]
    open(site+'/assets/img/apple-touch-icon.png','wb').write(png(180,render(180,True),False))
    open(site+'/favicon.ico','wb').write(ico(png(32,render(32,False),True),32))
    # previews (not shipped)
    out=sys.argv[2]
    open(out+'/preview16.png','wb').write(png(16,render(16,False),True))
    open(out+'/preview32.png','wb').write(png(32,render(32,False),True))
