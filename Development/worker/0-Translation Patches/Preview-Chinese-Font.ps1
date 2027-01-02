param([string]$Font=(Join-Path $PSScriptRoot 'Chinese-v001/Content/Fonts/Venus_30.xnb'),
      [string]$Output=(Join-Path $PSScriptRoot 'Investigation/Chinese-v001-font-preview.png'))
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing.Common
$fs=[IO.File]::OpenRead((Resolve-Path -LiteralPath $Font).Path)
$r=[IO.BinaryReader]::new($fs,[Text.Encoding]::UTF8)
try {
 $null=$r.ReadBytes(10)
 $n=$r.Read7BitEncodedInt();for($i=0;$i -lt $n;$i++){$null=$r.ReadString();$null=$r.ReadInt32()}
 $null=$r.Read7BitEncodedInt();$null=$r.Read7BitEncodedInt();$null=$r.Read7BitEncodedInt()
 $null=$r.ReadInt32();$w=$r.ReadInt32();$h=$r.ReadInt32();$null=$r.ReadInt32()
 $length=$r.ReadInt32();$pixels=$r.ReadBytes($length)
 $null=$r.Read7BitEncodedInt();$n=$r.ReadInt32()
 $rect=[int[,]]::new($n,4)
 for($i=0;$i -lt $n;$i++){for($j=0;$j -lt 4;$j++){$rect[$i,$j]=$r.ReadInt32()}}
 $null=$r.Read7BitEncodedInt();$nc=$r.ReadInt32();$fs.Position+=16L*$nc
 $null=$r.Read7BitEncodedInt();$nc=$r.ReadInt32()
 $map=[Collections.Generic.Dictionary[char,int]]::new()
 for($i=0;$i -lt $nc;$i++){$map.Add($r.ReadChar(),$i)}
 $sample='恒星行星吸收小行星轨道中文'
 $canvas=[Drawing.Bitmap]::new(($sample.Length*72),90)
 $g=[Drawing.Graphics]::FromImage($canvas)
 try {
  $g.Clear([Drawing.Color]::FromArgb(16,20,28))
  for($k=0;$k -lt $sample.Length;$k++){
   $i=$map[$sample[$k]];$x=$rect[$i,0];$y=$rect[$i,1];$rw=$rect[$i,2];$rh=$rect[$i,3]
   $tile=[Drawing.Bitmap]::new($rw,$rh)
   try {
    for($ty=0;$ty -lt $rh;$ty++){for($tx=0;$tx -lt $rw;$tx++){
     $off=(($y+$ty)*$w+$x+$tx)*4
     $a=[int]$pixels[$off+3]
     if($a -gt 0){$tile.SetPixel($tx,$ty,[Drawing.Color]::FromArgb($a,255,255,255))}
    }}
    $g.DrawImage($tile,($k*72+8),8)
   } finally {$tile.Dispose()}
  }
  $canvas.Save($Output,[Drawing.Imaging.ImageFormat]::Png)
 } finally {$g.Dispose();$canvas.Dispose()}
} finally {$r.Dispose();$fs.Dispose()}
