using System;
using System.IO;
using System.Text;
using System.Linq;
using System.Collections.Generic;
using System.Drawing;
using System.Drawing.Imaging;
using System.Drawing.Text;
using System.Drawing.Drawing2D;
using System.Runtime.InteropServices;

// Extends an uncompressed Color-format MonoGame SpriteFont XNB.
// Keeps the original texture pixels and all original glyph metrics.
public static class SolarFontExtension {
    struct Rect {
        public int X,Y,W,H;
        public Rect(int x,int y,int w,int h){X=x;Y=y;W=w;H=h;}
        public static Rect Read(BinaryReader r){return new Rect(r.ReadInt32(),r.ReadInt32(),r.ReadInt32(),r.ReadInt32());}
        public void Write(BinaryWriter w){w.Write(X);w.Write(Y);w.Write(W);w.Write(H);}
    }
    class Glyph { public Rect Bounds,Crop; public float L,W,R; }
    [DllImport("gdi32.dll")] static extern IntPtr CreateCompatibleDC(IntPtr dc);
    [DllImport("gdi32.dll")] static extern IntPtr SelectObject(IntPtr dc,IntPtr obj);
    [DllImport("gdi32.dll")] static extern bool DeleteObject(IntPtr obj);
    [DllImport("gdi32.dll")] static extern bool DeleteDC(IntPtr dc);
    [DllImport("gdi32.dll", CharSet=CharSet.Unicode)] static extern uint GetGlyphIndicesW(IntPtr dc,string text,int count,ushort[] glyphs,uint flags);
    static void CheckFont(Font font, char[] chars) {
        IntPtr dc=CreateCompatibleDC(IntPtr.Zero), hf=font.ToHfont(), old=SelectObject(dc,hf);
        try {
            var ids=new ushort[chars.Length];
            if(GetGlyphIndicesW(dc,new string(chars),chars.Length,ids,1)==0xffffffff) throw new Exception("Font coverage check failed");
            var missing=new List<string>();
            for(int i=0;i<ids.Length;i++) if(ids[i]==0xffff) missing.Add("U+"+((int)chars[i]).ToString("X4"));
            if(missing.Count>0) throw new Exception("Installed font lacks "+String.Join(", ",missing));
        } finally {SelectObject(dc,old);DeleteObject(hf);DeleteDC(dc);}
    }
    public static void Build(Stream input,string output,string required,string family) {
        using(var r=new BinaryReader(input,Encoding.UTF8,true)) {
            if(Encoding.ASCII.GetString(r.ReadBytes(3))!="XNB") throw new Exception("Not XNB");
            byte platform=r.ReadByte(),version=r.ReadByte(),flags=r.ReadByte();
            r.ReadInt32();
            if(platform!=(byte)'d' || version!=5 || flags!=0) throw new Exception("Expected uncompressed DesktopGL XNB v5");
            int readers=r.Read7BitEncodedInt();
            for(int i=0;i<readers;i++){r.ReadString();r.ReadInt32();}
            int shared=r.Read7BitEncodedInt(),root=r.Read7BitEncodedInt(),tex=r.Read7BitEncodedInt();
            if(shared!=0 || root!=1 || tex!=2) throw new Exception("Unexpected XNB reader layout");
            long prefixEnd=input.Position;
            int format=r.ReadInt32(),ow=r.ReadInt32(),oh=r.ReadInt32(),levels=r.ReadInt32();
            if(format!=0 || levels!=1) throw new Exception("Expected Color texture, one mip");
            int length=r.ReadInt32(); if(length!=ow*oh*4) throw new Exception("Unexpected texture length");
            byte[] original=r.ReadBytes(length);
            int boundsType=r.Read7BitEncodedInt(),n=r.ReadInt32();
            Rect[] bounds=new Rect[n];for(int i=0;i<n;i++)bounds[i]=Rect.Read(r);
            int cropType=r.Read7BitEncodedInt(),nc=r.ReadInt32();
            Rect[] crops=new Rect[nc];for(int i=0;i<nc;i++)crops[i]=Rect.Read(r);
            int charType=r.Read7BitEncodedInt(),nchar=r.ReadInt32();
            char[] chars=new char[nchar];for(int i=0;i<nchar;i++)chars[i]=r.ReadChar();
            int line=r.ReadInt32();float spacing=r.ReadSingle();
            int kernType=r.Read7BitEncodedInt(),nk=r.ReadInt32();
            if(n!=nc || n!=nchar || n!=nk) throw new Exception("Mismatched glyph arrays");
            var glyphs=new SortedDictionary<char,Glyph>();
            var kern=new float[n,3];for(int i=0;i<n;i++)for(int j=0;j<3;j++)kern[i,j]=r.ReadSingle();
            for(int i=0;i<n;i++) glyphs.Add(chars[i],new Glyph{Bounds=bounds[i],Crop=crops[i],L=kern[i,0],W=kern[i,1],R=kern[i,2]});
            bool hasDefault=r.ReadBoolean();char def=hasDefault?r.ReadChar():'?';
            char[] added=required.Where(c=>!char.IsControl(c) && !glyphs.ContainsKey(c)).Distinct().OrderBy(c=>c).ToArray();
            if(added.Any(char.IsSurrogate)) throw new Exception("Supplementary characters are unsupported");
            using(var font=new Font(family,line*0.80f,FontStyle.Regular,GraphicsUnit.Pixel)) {
                CheckFont(font,added);
                int cell=(int)Math.Ceiling(line*1.30)+4;
                int width=2048;if(ow>width)width=ow;
                int cols=(width-2)/cell;if(cols<1)throw new Exception("Atlas too narrow");
                int rows=(added.Length+cols-1)/cols;
                int need=oh+4+rows*cell,height=1;while(height<need)height*=2;
                if(height>8192)throw new Exception("Atlas too large");
                byte[] pixels=new byte[checked(width*height*4)];
                for(int y=0;y<oh;y++)Buffer.BlockCopy(original,y*ow*4,pixels,y*width*4,ow*4);
                using(var bitmap=new Bitmap(width,Math.Max(1,rows*cell+2),PixelFormat.Format32bppPArgb)) {
                    using(var g=Graphics.FromImage(bitmap)) using(var sf=(StringFormat)StringFormat.GenericTypographic.Clone()) {
                        g.Clear(Color.Transparent);g.TextRenderingHint=TextRenderingHint.AntiAliasGridFit;
                        sf.FormatFlags|=StringFormatFlags.NoClip|StringFormatFlags.MeasureTrailingSpaces;
                        for(int i=0;i<added.Length;i++) {
                            int x=2+(i%cols)*cell,y=1+(i/cols)*cell;
                            string s=added[i].ToString();
                            float advance=g.MeasureString(s,font,PointF.Empty,sf).Width;
                            int aw=Math.Max(1,(int)Math.Ceiling(advance));
                            if(aw+3>cell)throw new Exception("Glyph exceeds cell");
                            g.DrawString(s,font,Brushes.White,new PointF(x,y),sf);
                            glyphs.Add(added[i],new Glyph{
                                Bounds=new Rect(x,oh+4+y,aw+2,cell-1),
                                Crop=new Rect(0,0,aw,line),L=0,W=aw,R=0});
                        }
                    }
                    var data=bitmap.LockBits(new Rectangle(0,0,bitmap.Width,bitmap.Height),ImageLockMode.ReadOnly,PixelFormat.Format32bppPArgb);
                    try {
                        byte[] row=new byte[width*4];
                        for(int y=0;y<bitmap.Height;y++) {
                            Marshal.Copy(IntPtr.Add(data.Scan0,y*data.Stride),row,0,row.Length);
                            for(int x=0;x<width;x++) {
                                int src=x*4,dst=((oh+4+y)*width+x)*4;
                                if(dst+3>=pixels.Length)break;
                                pixels[dst]=row[src+2];pixels[dst+1]=row[src+1];pixels[dst+2]=row[src];pixels[dst+3]=row[src+3];
                            }
                        }
                    } finally {bitmap.UnlockBits(data);}
                }
                input.Position=0;byte[] prefix=new byte[prefixEnd];input.ReadExactly(prefix);
                using(var mem=new MemoryStream()) using(var w=new BinaryWriter(mem,Encoding.UTF8,true)) {
                    w.Write(prefix);w.Write(0);w.Write(width);w.Write(height);w.Write(1);w.Write(pixels.Length);w.Write(pixels);
                    Write7(w,boundsType);w.Write(glyphs.Count);foreach(var v in glyphs.Values)v.Bounds.Write(w);
                    Write7(w,cropType);w.Write(glyphs.Count);foreach(var v in glyphs.Values)v.Crop.Write(w);
                    Write7(w,charType);w.Write(glyphs.Count);foreach(var c in glyphs.Keys)w.Write(c);
                    w.Write(line);w.Write(spacing);Write7(w,kernType);w.Write(glyphs.Count);
                    foreach(var v in glyphs.Values){w.Write(v.L);w.Write(v.W);w.Write(v.R);}
                    w.Write(hasDefault);if(hasDefault)w.Write(def);
                    w.Flush();mem.Position=6;w.Write((int)mem.Length);w.Flush();
                    File.WriteAllBytes(output,mem.ToArray());
                }
            }
        }
    }
    static void Write7(BinaryWriter w,int n){while(n>=128){w.Write((byte)(n|128));n>>=7;}w.Write((byte)n);}
}
