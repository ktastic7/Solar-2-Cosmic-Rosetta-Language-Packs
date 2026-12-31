using System;
using System.IO;
using System.Text;
using System.Collections.Generic;
public static class WordAtlasAudit {
 public static string Check(string file,HashSet<char> wanted) {
  using(var fs=File.OpenRead(file))using(var r=new BinaryReader(fs,Encoding.UTF8)){
   if(Encoding.ASCII.GetString(r.ReadBytes(3))!="XNB")throw new Exception("Not XNB");
   r.ReadByte();r.ReadByte();r.ReadByte();r.ReadInt32();
   int n=r.Read7BitEncodedInt();for(int i=0;i<n;i++){r.ReadString();r.ReadInt32();}
   r.Read7BitEncodedInt();r.Read7BitEncodedInt();r.Read7BitEncodedInt();
   int fmt=r.ReadInt32(),w=r.ReadInt32(),h=r.ReadInt32(),levels=r.ReadInt32(),len=r.ReadInt32();
   if(fmt!=0 || levels!=1 || len!=w*h*4)throw new Exception("Unexpected texture");
   byte[] pixels=r.ReadBytes(len);
   r.Read7BitEncodedInt();int count=r.ReadInt32();int[,] b=new int[count,4];
   for(int i=0;i<count;i++)for(int j=0;j<4;j++)b[i,j]=r.ReadInt32();
   r.Read7BitEncodedInt();int crops=r.ReadInt32();fs.Position+=16L*crops;
   r.Read7BitEncodedInt();int chars=r.ReadInt32();if(chars!=count)throw new Exception("Count mismatch");
   int found=0,edge=0,left=0,right=0,top=0,bottom=0;
   for(int i=0;i<chars;i++){
    char c=r.ReadChar();if(!wanted.Contains(c))continue;found++;
    int x=b[i,0],y=b[i,1],cw=b[i,2],ch=b[i,3];bool ink=false,border=false;
    for(int yy=0;yy<ch;yy++)for(int xx=0;xx<cw;xx++){
     if(pixels[((y+yy)*w+x+xx)*4+3]==0)continue;
     ink=true;if(xx==0 || yy==0 || xx==cw-1 || yy==ch-1)border=true;
     if(xx==0)left++;if(xx==cw-1)right++;if(yy==0)top++;if(yy==ch-1)bottom++;
    }
    if(!ink)throw new Exception("Blank word U+"+((int)c).ToString("X4"));
    if(border)edge++;
   }
   if(found!=wanted.Count)throw new Exception("Missing word tiles");
   return String.Format("PASS {0} {1} painted tiles, {2} with edge ink (L{5} R{6} T{7} B{8}), {3}x{4}",Path.GetFileName(file),found,edge,w,h,left,right,top,bottom);
  }
 }
}
