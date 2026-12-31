[CmdletBinding()]
param([string]$PatchDirectory,[string]$LanguageCode)
$ErrorActionPreference='Stop'
Add-Type -AssemblyName System.IO.Compression.FileSystem
function Read-Font([IO.Stream]$stream){
 $r=[IO.BinaryReader]::new($stream,[Text.Encoding]::UTF8,$true)
 try {
  if([Text.Encoding]::ASCII.GetString($r.ReadBytes(3)) -ne 'XNB'){throw 'Not XNB'}
  $platform=$r.ReadByte();$version=$r.ReadByte();$flags=$r.ReadByte();$total=$r.ReadInt32()
  if($platform -ne 100 -or $version -ne 5 -or $flags -ne 0 -or $total -ne $stream.Length){throw 'Invalid XNB header'}
  $n=$r.Read7BitEncodedInt()
  for($i=0;$i -lt $n;$i++){$null=$r.ReadString();$null=$r.ReadInt32()}
  if($r.Read7BitEncodedInt() -ne 0 -or $r.Read7BitEncodedInt() -ne 1 -or $r.Read7BitEncodedInt() -ne 2){throw 'Unexpected object layout'}
  $fmt=$r.ReadInt32();$w=$r.ReadInt32();$h=$r.ReadInt32();$levels=$r.ReadInt32();$len=$r.ReadInt32()
  if($fmt -ne 0 -or $levels -ne 1 -or $len -ne $w*$h*4){throw 'Invalid texture'}
  $pixels=$r.ReadBytes($len)
  $null=$r.Read7BitEncodedInt();$count=$r.ReadInt32()
  $rects=[int[,]]::new($count,4)
  for($i=0;$i -lt $count;$i++){for($j=0;$j -lt 4;$j++){$rects[$i,$j]=$r.ReadInt32()}}
  $null=$r.Read7BitEncodedInt();$nc=$r.ReadInt32()
  if($nc -ne $count){throw 'Crop count mismatch'}
  $stream.Position+=16L*$nc
  $null=$r.Read7BitEncodedInt();$nc=$r.ReadInt32()
  if($nc -ne $count){throw 'Character count mismatch'}
  $map=[Collections.Generic.Dictionary[char,int]]::new()
  $last=-1
  for($i=0;$i -lt $nc;$i++){
   $c=$r.ReadChar()
   if([int]$c -le $last){throw 'Characters not sorted'}
   $last=[int]$c;$map.Add($c,$i)
   $x=$rects[$i,0];$y=$rects[$i,1];$rw=$rects[$i,2];$rh=$rects[$i,3]
   if($x -lt 0 -or $y -lt 0 -or $rw -lt 1 -or $rh -lt 1 -or $x+$rw -gt $w -or $y+$rh -gt $h){throw "Glyph outside texture U+$('{0:X4}' -f [int]$c)"}
  }
  $line=$r.ReadInt32();$spacing=$r.ReadSingle()
  $null=$r.Read7BitEncodedInt();$nk=$r.ReadInt32()
  if($nk -ne $count){throw 'Kerning count mismatch'}
  $stream.Position+=12L*$nk
  $hasDefault=$r.ReadBoolean();if($hasDefault){$null=$r.ReadChar()}
  if($stream.Position -ne $stream.Length){throw 'Unexpected trailing data'}
  return @{Width=$w;Height=$h;Pixels=$pixels;Map=$map;Rects=$rects;Line=$line}
 } finally {$r.Dispose()}
}
$text=[IO.File]::ReadAllText((Resolve-Path -LiteralPath (Join-Path $PatchDirectory ("Content/Languages/strung."+$LanguageCode+".txt"))).Path)
$required=[Collections.Generic.HashSet[char]]::new()
foreach($c in $text.ToCharArray()){if(![char]::IsControl($c)){$null=$required.Add($c)}}
$zip=[IO.Compression.ZipFile]::OpenRead((Resolve-Path (Join-Path $PSScriptRoot '../Solar 2.zip')).Path)
try {
 foreach($size in 10,12,14,30){
  $file=Join-Path $PatchDirectory "Content/Fonts/Venus_$size.xnb"
  $fs=[IO.File]::OpenRead((Resolve-Path -LiteralPath $file).Path)
  try {$new=Read-Font $fs} finally {$fs.Dispose()}
  $entry=$zip.GetEntry("Solar 2/Content/Fonts/Venus_$size.xnb")
  $s=$entry.Open();$mem=[IO.MemoryStream]::new()
  try {$s.CopyTo($mem);$mem.Position=0;$old=Read-Font $mem} finally {$s.Dispose();$mem.Dispose()}
  foreach($c in $required){if(!$new.Map.ContainsKey($c)){throw "Missing glyph U+$('{0:X4}' -f [int]$c) in $size"}}
  foreach($c in $old.Map.Keys){
   if(!$new.Map.ContainsKey($c)){throw "Lost original glyph $c"}
   $a=$old.Map[$c];$b=$new.Map[$c]
   for($j=0;$j -lt 4;$j++){if($old.Rects[$a,$j] -ne $new.Rects[$b,$j]){throw "Changed original bounds $c"}}
  }
  $cropped=[byte[]]::new($old.Pixels.Length)
  for($y=0;$y -lt $old.Height;$y++){[Array]::Copy($new.Pixels,($y*$new.Width*4),$cropped,($y*$old.Width*4),($old.Width*4))}
  $h1=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($old.Pixels))
  $h2=[Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($cropped))
  if($h1 -ne $h2){throw 'Original texture pixels changed'}
  $chars=($new.Map.Keys | Sort-Object {[int]$_} | ForEach-Object {[int]$_}) -join ','
  [IO.File]::WriteAllText((Join-Path $PatchDirectory "Venus_$size.glyphs.txt"),$chars)
  "PASS Venus_$size $($new.Width)x$($new.Height) glyphs=$($new.Map.Count) added=$($new.Map.Count-$old.Map.Count) line=$($new.Line)"
 }
} finally {$zip.Dispose()}
$baseline=(Get-FileHash -LiteralPath (Join-Path $PSScriptRoot 'English-Baseline/strung.en.txt') -Algorithm SHA256).Hash
if($baseline -ne '350A09FF5EF7D98C160983CBDAAA0C5DA9F711F3B3A725C9D86FD5E302185B5C'){throw 'Baseline hash changed'}
'PASS English baseline SHA256'
& (Get-Process -Id $PID).Path -NoProfile -File (Join-Path $PSScriptRoot 'Investigation/Test-GameLoader.ps1') -File (Join-Path $PatchDirectory ("Content/Languages/strung."+$LanguageCode+".txt"))
if($LASTEXITCODE -ne 0){throw 'Game loader failed'}
'PASS game text loader'
