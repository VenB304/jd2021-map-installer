<#
Build sample mod ZIP for GetGetDown by copying required files from the game folder.

Usage (PowerShell):
.
  Set-ExecutionPolicy -Scope Process -ExecutionPolicy RemoteSigned
  .\build_sample_mod.ps1 -GameRoot "D:\jd21PC\jd21" -OutDir "docs/modding-wiki/sample-mod/working" -ZipPath "docs/modding-wiki/sample-mod/GetGetDown_mod.zip"

This script only copies files (read-only) and creates a ZIP. It does not modify game files.
#>

param(
    [string]$GameRoot = "D:\jd21PC\jd21",
    [string]$OutDir = "docs/modding-wiki/sample-mod/working",
    [string]$ZipPath = "docs/modding-wiki/sample-mod/GetGetDown_mod.zip"
)

if (-not (Test-Path $GameRoot)) {
    Write-Error "Game root not found: $GameRoot"
    exit 1
}

$mapRel = "data/World/MAPS/GetGetDown"
$src = Join-Path $GameRoot $mapRel

if (-not (Test-Path $src)) {
    Write-Error "Map source not found: $src"
    exit 1
}

Write-Host "Copying map files from $src to $OutDir"
Remove-Item -LiteralPath $OutDir -Recurse -Force -ErrorAction SilentlyContinue
New-Item -ItemType Directory -Path $OutDir | Out-Null

$filesToCopy = @(
    "Audio\GetGetDown.wav",
    "SongDesc.tpl",
    "MenuArt\Textures\GetGetDown_Cover_Phone.jpg",
    "MenuArt\Textures\GetGetDown_Cover_1024.tga"
)

foreach ($f in $filesToCopy) {
    $s = Join-Path $src $f
    if (Test-Path $s) {
        $d = Join-Path $OutDir $f
        $pd = Split-Path $d -Parent
        if (-not (Test-Path $pd)) { New-Item -ItemType Directory -Path $pd -Force | Out-Null }
        Copy-Item -Path $s -Destination $d -Force
        Write-Host "Copied: $f"
    } else {
        Write-Warning "Missing: $f (skipping)"
    }
}

Write-Host "Writing manifest.json"
$manifest = @{
    map = "GetGetDown"
    target_path = "data/World/MAPS/GetGetDown"
    version = "0.1"
    files = $filesToCopy
}
$manifest | ConvertTo-Json -Depth 4 | Out-File -FilePath (Join-Path $OutDir "manifest.json") -Encoding UTF8

Write-Host "Creating ZIP: $ZipPath"
if (Test-Path $ZipPath) { Remove-Item $ZipPath -Force }
Compress-Archive -Path (Join-Path $OutDir "*") -DestinationPath $ZipPath

Write-Host "Done. ZIP created at $ZipPath"
