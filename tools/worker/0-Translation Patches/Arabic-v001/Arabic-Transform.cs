using System;
using System.Text;
using System.Text.RegularExpressions;
using System.Collections.Generic;
using System.Runtime.InteropServices;

public static class ArabicTransform {
 [DllImport("icu.dll",ExactSpelling=true,CharSet=CharSet.Unicode)]
 static extern int u_shapeArabic(string src,int len,StringBuilder dst,int cap,uint options,ref int error);
 [DllImport("icu.dll",ExactSpelling=true)] static extern IntPtr ubidi_open();
 [DllImport("icu.dll",ExactSpelling=true)] static extern void ubidi_close(IntPtr bidi);
 [DllImport("icu.dll",ExactSpelling=true)] static extern void ubidi_setPara(IntPtr bidi,IntPtr text,int len,byte level,IntPtr levels,ref int error);
 [DllImport("icu.dll",ExactSpelling=true,CharSet=CharSet.Unicode)] static extern int ubidi_writeReordered(IntPtr bidi,StringBuilder dst,int cap,ushort options,ref int error);
 [DllImport("icu.dll",ExactSpelling=true,CharSet=CharSet.Unicode)] static extern IntPtr utrans_openU(string id,int len,int dir,IntPtr rules,int rulesLen,IntPtr parseError,ref int error);
 [DllImport("icu.dll",ExactSpelling=true)] static extern void utrans_close(IntPtr trans);
 [DllImport("icu.dll",ExactSpelling=true,CharSet=CharSet.Unicode)] static extern void utrans_transUChars(IntPtr trans,[In,Out] char[] text,ref int len,int cap,int start,ref int limit,ref int error);
 static readonly Regex Tokens=new Regex(@"\{[^}]+\}|<[^>]+>",RegexOptions.CultureInvariant);
 static string Protect(string s,List<string> tokens) {
  return Tokens.Replace(s,m=>{int i=tokens.Count;tokens.Add(m.Value);return ((char)(0xe000+i)).ToString();});
 }
 static string Restore(string s,List<string> tokens) {
  for(int i=0;i<tokens.Count;i++)s=s.Replace(((char)(0xe000+i)).ToString(),tokens[i]);
  return s;
 }
 static void Check(int e){if(e>0)throw new Exception("ICU error "+e);}
 public static string VisualLine(string s) {
  var tokens=new List<string>();s=Protect(s,tokens);
  int e=0;var shaped=new StringBuilder(s.Length*2+32);
  int n=u_shapeArabic(s,s.Length,shaped,shaped.Capacity,8,ref e);Check(e);
  string t=shaped.ToString();var pin=GCHandle.Alloc(t,GCHandleType.Pinned);
  IntPtr b=ubidi_open();
  try {
   e=0;ubidi_setPara(b,pin.AddrOfPinnedObject(),t.Length,1,IntPtr.Zero,ref e);Check(e);
   var dst=new StringBuilder(t.Length*2+32);
   e=0;int written=ubidi_writeReordered(b,dst,dst.Capacity,3,ref e);Check(e);
   return Restore(dst.ToString(),tokens);
  } finally {ubidi_close(b);pin.Free();}
 }
 public static string Latin(string s) {
  var tokens=new List<string>();s=Protect(s,tokens);
  int e=0;IntPtr trans=utrans_openU("Arabic-Latin",12,0,IntPtr.Zero,0,IntPtr.Zero,ref e);Check(e);
  try {
   char[] buf=new char[s.Length*5+100];s.CopyTo(0,buf,0,s.Length);int len=s.Length,limit=len;
   e=0;utrans_transUChars(trans,buf,ref len,buf.Length,0,ref limit,ref e);Check(e);
   string result=new string(buf,0,len);
   return Restore(result,tokens);
  } finally {utrans_close(trans);}
 }
}
