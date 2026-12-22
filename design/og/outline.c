// outline <fontfile> <wght> <size> <trackingEm> <x> <baselineY> <text>
#include <CoreText/CoreText.h>
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
static CGFloat gx, gy;
static void pr(CGFloat v){ double r = round(v*100)/100; printf("%g", r); }
static void pt(CGPoint q){ pr(gx+q.x); printf(" "); pr(gy-q.y); }
static void apply(void *info, const CGPathElement *e){
  switch(e->type){
    case kCGPathElementMoveToPoint: printf("M"); pt(e->points[0]); break;
    case kCGPathElementAddLineToPoint: printf("L"); pt(e->points[0]); break;
    case kCGPathElementAddQuadCurveToPoint: printf("Q"); pt(e->points[0]); printf(" "); pt(e->points[1]); break;
    case kCGPathElementAddCurveToPoint: printf("C"); pt(e->points[0]); printf(" "); pt(e->points[1]); printf(" "); pt(e->points[2]); break;
    case kCGPathElementCloseSubpath: printf("Z"); break;
  }
}
int main(int argc, char **argv){
  if(argc<8){ fprintf(stderr,"usage: outline <fontfile> <wght> <size> <trackingEm> <x> <baselineY> <text>\n"); return 1; }
  CFURLRef url = CFURLCreateFromFileSystemRepresentation(NULL,(const UInt8*)argv[1],strlen(argv[1]),false);
  CFArrayRef descs = CTFontManagerCreateFontDescriptorsFromURL(url);
  if(!descs || CFArrayGetCount(descs)==0){ fprintf(stderr,"cannot load font\n"); return 1; }
  CTFontDescriptorRef d0 = CFArrayGetValueAtIndex(descs,0);
  double wght = atof(argv[2]); CGFloat size = atof(argv[3]); CGFloat track = atof(argv[4]);
  CGFloat ox = atof(argv[5]), oy = atof(argv[6]);
  int tag = 0x77676874; CFNumberRef tagN = CFNumberCreate(NULL,kCFNumberIntType,&tag); CFNumberRef wN = CFNumberCreate(NULL,kCFNumberDoubleType,&wght);
  CFDictionaryRef var = CFDictionaryCreate(NULL,(const void**)&tagN,(const void**)&wN,1,&kCFTypeDictionaryKeyCallBacks,&kCFTypeDictionaryValueCallBacks);
  CFStringRef vk = kCTFontVariationAttribute;
  CFDictionaryRef va = CFDictionaryCreate(NULL,(const void**)&vk,(const void**)&var,1,&kCFTypeDictionaryKeyCallBacks,&kCFTypeDictionaryValueCallBacks);
  CTFontDescriptorRef vd = CTFontDescriptorCreateCopyWithAttributes(d0,va);
  CTFontRef font = CTFontCreateWithFontDescriptor(vd,size,NULL);
  CGFloat kern = track*size; CFNumberRef kN = CFNumberCreate(NULL,kCFNumberCGFloatType,&kern);
  const void *keys[] = {kCTFontAttributeName,kCTKernAttributeName}; const void *vals[] = {font,kN};
  CFDictionaryRef attrs = CFDictionaryCreate(NULL,keys,vals,2,&kCFTypeDictionaryKeyCallBacks,&kCFTypeDictionaryValueCallBacks);
  CFStringRef s = CFStringCreateWithCString(NULL,argv[7],kCFStringEncodingUTF8);
  CFAttributedStringRef as = CFAttributedStringCreate(NULL,s,attrs);
  CTLineRef line = CTLineCreateWithAttributedString(as);
  CFArrayRef runs = CTLineGetGlyphRuns(line);
  for(CFIndex r=0;r<CFArrayGetCount(runs);r++){
    CTRunRef run = CFArrayGetValueAtIndex(runs,r); CFIndex n = CTRunGetGlyphCount(run); if(n>512) n=512; /* clamp to the arrays below */
    CGGlyph g[512]; CGPoint p[512]; CTRunGetGlyphs(run,CFRangeMake(0,n),g); CTRunGetPositions(run,CFRangeMake(0,n),p);
    CTFontRef rf = CFDictionaryGetValue(CTRunGetAttributes(run),kCTFontAttributeName);
    for(CFIndex i=0;i<n;i++){ CGPathRef path = CTFontCreatePathForGlyph(rf,g[i],NULL); if(!path) continue; gx = ox+p[i].x; gy = oy; CGPathApply(path,NULL,apply); CGPathRelease(path); }
  }
  printf("\n");
  CGFloat asc,desc,lead; double w = CTLineGetTypographicBounds(line,&asc,&desc,&lead);
  CFStringRef fn = CTFontCopyFullName(font); char buf[256]; CFStringGetCString(fn,buf,256,kCFStringEncodingUTF8);
  CGFloat capH = CTFontGetCapHeight(font);
  fprintf(stderr,"width=%.2f asc=%.2f desc=%.2f cap=%.2f font=%s\n",w,asc,desc,capH,buf);
  CFShow(CTFontCopyVariation(font));
  return 0;
}
