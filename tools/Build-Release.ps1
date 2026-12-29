#Requires -Version 5.1
# SPDX-License-Identifier: MIT
# Build in a fresh directory. The files in dist are never overwritten.
[CmdletBinding()]
param(
    [string] $Converter = 'C:\Program Files\Graphisoft\Archicad 27\LP_XMLConverter.exe',
    [switch] $UseExistingGsm
)

Set-StrictMode -Version Latest
$ErrorActionPreference = 'Stop'
$root = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root 'source\HSF'
$objectName = '3Cycle 3.0 - v1.0.0.gsm'
$zipName = '3Cycle-3.0-Archicad-v1.0.0.zip'
$notices = @('LICENSE', 'NOTICE.md', 'LICENSES\CC-BY-4.0.txt', 'LICENSES\Lucide-LICENSE.txt')

function Assert-NonEmptyFile {
    param([string] $Path)
    if (-not (Test-Path -LiteralPath $Path -PathType Leaf)) {
        throw "File not found: $Path"
    }
    if ((Get-Item -LiteralPath $Path).Length -eq 0) {
        throw "Empty file: $Path"
    }
}

foreach ($item in $notices) {
    Assert-NonEmptyFile (Join-Path $root $item)
}

if ($UseExistingGsm) {
    $existing = Join-Path (Join-Path $root 'dist') $objectName
    Assert-NonEmptyFile $existing
} else {
    Assert-NonEmptyFile $Converter
    foreach ($item in @('libpartdata.xml', 'libpartdocs.xml', 'paramlist.xml', 'ancestry.xml', 'calledmacros.xml',
                        'scripts\1d.gdl', 'scripts\2d.gdl', 'scripts\3d.gdl', 'scripts\ui.gdl', 'scripts\vl.gdl')) {
        Assert-NonEmptyFile (Join-Path $source $item)
    }
    [xml] $manifest = Get-Content -LiteralPath (Join-Path $source 'libpartdata.xml') -Encoding UTF8 -Raw
    $pictures = $manifest.SelectNodes('/LibpartData/GDLPict')
    $ids = @($pictures | ForEach-Object { [int]$_.GetAttribute('SubIdent') } | Sort-Object)
    if (($ids -join ',') -ne ((1..25) -join ',')) {
        throw 'Expected interface image IDs 1 through 25.'
    }
    $preview = $manifest.SelectSingleNode('/LibpartData/Picture[@SubIdent="0"]')
    if ($null -eq $preview) { throw 'Missing object preview.' }
    foreach ($image in $manifest.SelectNodes('/LibpartData/GDLPict | /LibpartData/Picture')) {
        Assert-NonEmptyFile (Join-Path (Join-Path $source 'images') $image.GetAttribute('Name'))
    }
}

$run = Join-Path (Join-Path $root 'build') (Get-Date -Format 'yyyyMMdd-HHmmss-fff')
$package = Join-Path $run 'package'
$gsm = Join-Path $package $objectName
$zip = Join-Path $run $zipName
if (Test-Path -LiteralPath $run) { throw "Build directory already exists: $run" }
[void][System.IO.Directory]::CreateDirectory((Join-Path $package 'LICENSES'))

if ($UseExistingGsm) {
    Copy-Item -LiteralPath $existing -Destination $gsm
} else {
    & $Converter hsf2libpart $source $gsm
    $status = $LASTEXITCODE
    if ($status -ne 0) { throw "LP_XMLConverter exited with code $status." }
}
Assert-NonEmptyFile $gsm
foreach ($item in $notices) {
    Copy-Item -LiteralPath (Join-Path $root $item) -Destination (Join-Path $package $item)
}

# LP_XMLConverter may also write an _svg_source folder next to the GSM.
# Ship only the tested library part and notices, using portable ZIP paths.
Add-Type -AssemblyName System.IO.Compression
Add-Type -AssemblyName System.IO.Compression.FileSystem
$files = @($objectName) + $notices
$archive = [System.IO.Compression.ZipFile]::Open($zip, [System.IO.Compression.ZipArchiveMode]::Create)
try {
    foreach ($name in $files) {
        $path = Join-Path $package $name
        [void][System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($archive, $path, $name.Replace('\', '/'))
    }
} finally {
    $archive.Dispose()
}
Assert-NonEmptyFile $zip
$archive = [System.IO.Compression.ZipFile]::OpenRead($zip)
try {
    if ($archive.Entries.Count -ne $files.Count) { throw 'Unexpected ZIP contents.' }
    foreach ($name in $files) {
        $entry = $archive.GetEntry($name.Replace('\', '/'))
        if ($null -eq $entry -or $entry.Length -eq 0) { throw "Missing or empty ZIP entry: $name" }
    }
} finally {
    $archive.Dispose()
}
Write-Host "GSM: $gsm"
Write-Host "ZIP: $zip"
Write-Host "GSM SHA-256: $((Get-FileHash -Algorithm SHA256 -LiteralPath $gsm).Hash)"
