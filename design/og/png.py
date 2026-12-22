"""Minimal PNG reader (stdlib only): 8-bit RGB/RGBA, non-interlaced."""
import zlib, struct
def read(fn):
    d = open(fn,'rb').read(); assert d[:8]==b'\x89PNG\r\n\x1a\n'
    i=8; idat=b''; 
    while i < len(d):
        ln,=struct.unpack('>I',d[i:i+4]); t=d[i+4:i+8]; c=d[i+8:i+8+ln]; i+=12+ln
        if t==b'IHDR': w,h,bd,ct,_,_,il=struct.unpack('>IIBBBBB',c)
        elif t==b'IDAT': idat+=c
    assert bd==8 and ct in (2,6) and il==0, (bd,ct,il)
    bpp = 3 if ct==2 else 4; raw = zlib.decompress(idat); stride=w*bpp
    rows=[]; prev=bytearray(stride); p=0
    for y in range(h):
        f=raw[p]; line=bytearray(raw[p+1:p+1+stride]); p+=1+stride
        for x in range(stride):
            a = line[x-bpp] if x>=bpp else 0; b=prev[x]; c = prev[x-bpp] if x>=bpp else 0
            if f==1: line[x]=(line[x]+a)&255
            elif f==2: line[x]=(line[x]+b)&255
            elif f==3: line[x]=(line[x]+((a+b)>>1))&255
            elif f==4:
                pa=abs(b-c); pb=abs(a-c); pc=abs(a+b-2*c)
                line[x]=(line[x]+(a if pa<=pb and pa<=pc else (b if pb<=pc else c)))&255
        rows.append(bytes(line)); prev=line
    px=[ [tuple(r[x*bpp:x*bpp+3]) for x in range(w)] for r in rows]
    return w,h,px
