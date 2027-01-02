using System;
using System.IO;
using System.Text;
using System.Collections.Generic;
public class SolarFontInfo {
 public static string Read(Stream stream) {
  using(var r=new BinaryReader(stream,Encoding.UTF8,true)) {
   if(Encoding.ASCII.GetString(r.ReadBytes(3))!="XNB") throw new Exception("Not XNB");
   byte platform=r.ReadByte(), version=r.ReadByte(), flags=r.ReadByte(); int size=r.ReadInt32();
   if((flags&0x80)!=0 || (flags&0x40)!=0) throw new Exception("Compressed XNB unsupported");
   int n=r.Read7BitEncodedInt(); var names=new List<string>();
   for(int i=0;i<n;i++){names.Add(r.ReadString());r.ReadInt32();}
   int shared=r.Read7BitEncodedInt();
   int root=r.Read7BitEncodedInt(); int texture=r.Read7BitEncodedInt();
   int format=r.ReadInt32(),width=r.ReadInt32(),height=r.ReadInt32(),levels=r.ReadInt32();
   for(int i=0;i<levels;i++){int bytes=r.ReadInt32();r.BaseStream.Seek(bytes,SeekOrigin.Current);}
   int glyphType=r.Read7BitEncodedInt(),glyphs=r.ReadInt32();
   r.BaseStream.Seek(16L*glyphs,SeekOrigin.Current);
   int cropType=r.Read7BitEncodedInt(),crops=r.ReadInt32();
   r.BaseStream.Seek(16L*crops,SeekOrigin.Current);
   int charType=r.Read7BitEncodedInt(),count=r.ReadInt32();
   var chars=new List<int>(); for(int i=0;i<count;i++)chars.Add((int)r.ReadChar());
   return String.Format("platform={0} version={1} flags={2} size={3} texture={4}x{5} format={6} glyphs={7} crops={8} chars={9} codepoints={10}",(char)platform,version,flags,size,width,height,format,glyphs,crops,count,String.Join(",",chars));
  }
 }
}
