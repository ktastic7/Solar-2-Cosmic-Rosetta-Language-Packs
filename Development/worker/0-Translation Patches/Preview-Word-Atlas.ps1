param([Parameter(Mandatory)][string]$Font,
      [Parameter(Mandatory)][string]$EncodedText,
      [Parameter(Mandatory)][string]$Output)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.Drawing.Common
$fs=[IO.File]::OpenRead((Resolve-Path -LiteralPath $Font).Path)
$r=[IO.BinaryReader]::new($fs,[Text.Encoding]::UTF8)
try {
 $null=$r.ReadBytes(10);$n=$r.Read7BitEncodedInt()
 for($i=0;$i -lt $n;$i++){$null=$r.ReadString();$null=$r.ReadInt32()}
 $null=$r.Read7BitEncodedInt();$null=$r.Read7BitEncodedInt();$null=$r.Read7BitEncodedInt()
 $null=$r.ReadInt32();$w=$r.ReadInt32();$null=$r.ReadInt32();$null=$r.ReadInt32()
 $len=$r.ReadInt32();$pixels=$r.ReadBytes($len)
 function Read-Rects {
  $null=$r.Read7BitEncodedInt();$n=$r.ReadInt32();$a=[int[,]]::new($n,4)
  for($i=0;$i -lt $n;$i++){for($j=0;$j -lt 4;$j++){$a[$i,$j]=$r.ReadInt32()}}
  return ,$a
 }
 $bounds=Read-Rects;$crop=Read-Rects
 $null=$r.Read7BitEncodedInt();$n=$r.ReadInt32();$map=@{}
 for($i=0;$i -lt $n;$i++){$map[[int]$r.ReadChar()]=$i}
 $line=$r.ReadInt32();$spacing=$r.ReadSingle()
 $null=$r.Read7BitEncodedInt();$n=$r.ReadInt32();$ker=[double[,]]::new($n,3)
 for($i=0;$i -lt $n;$i++){for($j=0;$j -lt 3;$j++){$ker[$i,$j]=$r.ReadSingle()}}
 $width=20
 foreach($c in $EncodedText.ToCharArray()){$i=$map[[int]$c];$width+=[int][Math]::Ceiling($ker[$i,0]+$ker[$i,1]+$ker[$i,2]+$spacing)}
 $canvas=[Drawing.Bitmap]::new([Math]::Max(20,$width),($line*2+20));$g=[Drawing.Graphics]::FromImage($canvas)
 try {
  $g.Clear([Drawing.Color]::FromArgb(16,20,28));$pos=10.0
  foreach($c in $EncodedText.ToCharArray()){
   $i=$map[[int]$c];$x=$bounds[$i,0];$y=$bounds[$i,1];$cw=$bounds[$i,2];$ch=$bounds[$i,3]
   $pos+=$ker[$i,0];$tile=[Drawing.Bitmap]::new($cw,$ch)
   try {
    for($ty=0;$ty -lt $ch;$ty++){for($tx=0;$tx -lt $cw;$tx++){
     $a=[int]$pixels[((($y+$ty)*$w+$x+$tx)*4)+3]
     if($a){$tile.SetPixel($tx,$ty,[Drawing.Color]::FromArgb($a,255,255,255))}
    }}
    $g.DrawImage($tile,[int]($pos+$crop[$i,0]),(10+$crop[$i,1]))
   } finally {$tile.Dispose()}
   $pos+=$ker[$i,1]+$ker[$i,2]+$spacing
  }
  $canvas.Save($Output,[Drawing.Imaging.ImageFormat]::Png)
 } finally {$g.Dispose();$canvas.Dispose()}
} finally {$r.Dispose();$fs.Dispose()}
