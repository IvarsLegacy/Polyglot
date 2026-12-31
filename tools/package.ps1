# Builds dist\Polyglot-<version>.zip (Data layout, for mod managers) and dist\Polyglot-ModAuthorKit-<version>.zip.
$ErrorActionPreference = 'Stop'
$proj = Split-Path $PSScriptRoot -Parent
$ver = [regex]::Match((Get-Content "$proj\xmake.lua" -Raw), "set_version\('([\d.]+)'\)").Groups[1].Value
$dll = "$proj\build\windows\x64\release\Polyglot.dll"
$pex = "$proj\build\scripts\Polyglot.pex"
$mcmPex = "$proj\build\scripts\Polyglot_MCM.pex"
$esp = "$proj\build\esp\Polyglot.esp"
foreach ($f in $dll, $pex, $mcmPex, $esp) { if (-not (Test-Path $f)) { throw "missing: $f (run tools\build.ps1)" } }
$dist = "$proj\dist"; $stage = "$dist\stage"
if (Test-Path $dist) { Remove-Item $dist -Recurse -Force }
New-Item -ItemType Directory -Force "$stage\SKSE\Plugins\Polyglot\Polyglot", "$stage\Scripts", "$stage\Source\Scripts" | Out-Null
Copy-Item $dll "$stage\SKSE\Plugins\"
Copy-Item "$proj\data\SKSE\Plugins\Polyglot\Polyglot\*.txt" "$stage\SKSE\Plugins\Polyglot\Polyglot\" -Exclude TRANSLATION_TEMPLATE.txt  # GERMAN, RUSSIAN
# in-game guide for Mod Atlas (optional mod; the file does nothing without it)
New-Item -ItemType Directory -Force "$stage\SKSE\Plugins\SkyrimTutorials\Packs" | Out-Null
Copy-Item "$proj\data\SKSE\Plugins\SkyrimTutorials\Packs\lenceviox-polyglot.json" "$stage\SKSE\Plugins\SkyrimTutorials\Packs\"
Copy-Item $pex, $mcmPex "$stage\Scripts\"
Copy-Item $esp "$stage\"
Copy-Item "$proj\papyrus\Polyglot.psc", "$proj\papyrus\Polyglot_MCM.psc" "$stage\Source\Scripts\"
Copy-Item "$proj\LICENSE" "$stage\SKSE\Plugins\Polyglot-LICENSE.txt"
Copy-Item "$proj\docs\README.txt" "$stage\SKSE\Plugins\Polyglot-README.txt"
Compress-Archive -Path "$stage\*" -DestinationPath "$dist\Polyglot-$ver.zip"
Remove-Item $stage -Recurse -Force
# kit for mod authors and translators: not a mod, nothing in it goes into Data
$kit = "$stage\Polyglot-ModAuthorKit"
New-Item -ItemType Directory -Force "$kit\include", "$kit\example", "$kit\papyrus", "$kit\tools", "$kit\example-data" | Out-Null
Copy-Item "$proj\include\PolyglotAPI.h" "$kit\include\"
Copy-Item "$proj\example\*" "$kit\example\"
Copy-Item "$proj\papyrus\Polyglot.psc" "$kit\papyrus\"
Copy-Item "$proj\tools\check_translations.py" "$kit\tools\"
Copy-Item "$proj\data\SKSE\Plugins\Polyglot\PolyglotExample" "$kit\example-data\" -Recurse
Copy-Item "$proj\data\SKSE\Plugins\Polyglot\Polyglot\GERMAN.txt" "$kit\example-data\Polyglot-menu-GERMAN.txt"
Copy-Item "$proj\docs\MOD-AUTHORS.md" "$kit\"
Copy-Item "$proj\LICENSE" "$kit\LICENSE-GPL-3.0.txt"
Compress-Archive -Path $kit -DestinationPath "$dist\Polyglot-ModAuthorKit-$ver.zip"
Remove-Item $stage -Recurse -Force
Get-ChildItem $dist | Select-Object Name, Length
