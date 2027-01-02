$ErrorActionPreference='Stop'
. (Join-Path $PSScriptRoot 'Initialize-Inspection.ps1')
$t=[Power.Strung]
$root=Join-Path ([IO.Path]::GetTempPath()) ('Solar2LocVerification-'+[guid]::NewGuid().ToString('N'))
$null=New-Item -ItemType Directory -Path $root
$utf8=[Text.UTF8Encoding]::new($false)
$checks=[Collections.Generic.List[string]]::new()
function Assert-Equal($label,$actual,$expected) {
 if(![object]::Equals($actual,$expected)){throw "$label failed. Actual=[$actual] Expected=[$expected]"}
 $checks.Add("PASS $label")
}
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'strung.en.reference.txt') -Destination (Join-Path $root 'strung.en.txt')

[IO.File]::WriteAllText((Join-Path $root 'strung.fr.txt'),"// test`r`nmenu_back : Retour`r`nmenu_back : Ignoré`r`nprobe : First: second\nThird`r`n",$utf8)
$t::AddLanguageFile($null,(Join-Path $root 'strung.fr.txt'))
$fr=[Globalization.CultureInfo]::GetCultureInfo('fr')
Assert-Equal 'no English loaded returns key' ($t::Get('menu_okay',$fr)) 'menu_okay'
$t::AddLanguageFile($null,(Join-Path $root 'strung.en.txt'))
Assert-Equal 'translated value' ($t::Get('menu_back',$fr)) 'Retour'
Assert-Equal 'first duplicate wins' ($t::Get('menu_back',$fr)) 'Retour'
Assert-Equal 'colon and newline decoding' ($t::Get('probe',$fr)) ("First: second"+ "`n" +"Third")
Assert-Equal 'English fallback' ($t::Get('menu_okay',$fr)) 'OK'
Assert-Equal 'unknown key returned' ($t::Get('no_such_key',$fr)) 'no_such_key'
$t::TrySetLanguageFromTwoLetterName('fr')
Assert-Equal 'selected culture lookup' ($t::Get('menu_back')) 'Retour'
Copy-Item -LiteralPath (Join-Path $PSScriptRoot 'example.strung.en.txt') -Destination (Join-Path $root 'strung.zh.txt')
$t::AddLanguageFile($null,(Join-Path $root 'strung.zh.txt'))
$zh=[Globalization.CultureInfo]::GetCultureInfo('zh')
Assert-Equal 'example translated value' ($t::Get('menu_back',$zh)) '返回'
Assert-Equal 'example missing key falls back' ($t::Get('options_clearareyousure',$zh)) ($t::Get('options_clearareyousure',[Globalization.CultureInfo]::GetCultureInfo('en')))
$checks.Add("Test files: $root")
$checks
