# Buat ZIP distribusi sideload plugin NidhiBooks untuk CrossPoint.
# Hasil: dist/nidhibooks-<version>.crosspoint-plugin.zip
#   (di dalam ZIP, root = folder nidhibooks.crosspoint-plugin/)
$ErrorActionPreference = "Stop"

$root    = Split-Path -Parent $PSScriptRoot          # folder crosspoint-plugin/
$payload = "nidhibooks.crosspoint-plugin"
$manifestPath = Join-Path $root "$payload\manifest.json"

if (-not (Test-Path $manifestPath)) {
    throw "manifest.json tidak ditemukan: $manifestPath"
}
$manifest = Get-Content $manifestPath -Raw | ConvertFrom-Json
$version  = $manifest.version

# Validasi singkat sesuai kontrak Plugin Hub
if ($manifest.name -ne "nidhibooks") {
    throw "manifest.name (' $($manifest.name) ') harus sama dengan stem folder payload."
}
$devicePath = Join-Path $root "$payload\device.json"
if (-not (Test-Path $devicePath)) { throw "device.json tidak ada." }
$deviceSize = (Get-Item $devicePath).Length
if ($deviceSize -ge 8192) {
    throw "device.json $deviceSize byte - melebihi batas firmware 8 KB."
}

# Validasi JSON
foreach ($f in @("manifest.json", "device.json")) {
    $p = Join-Path $root "$payload\$f"
    try { Get-Content $p -Raw | ConvertFrom-Json | Out-Null }
    catch { throw "JSON tidak valid: $f - $($_.Exception.Message)" }
}

$dist = Join-Path $root "dist"
New-Item -ItemType Directory -Path $dist -Force | Out-Null
$zip = Join-Path $dist "nidhibooks-$version.crosspoint-plugin.zip"
if (Test-Path $zip) { Remove-Item $zip -Force }

Compress-Archive -Path (Join-Path $root $payload) -DestinationPath $zip -CompressionLevel Optimal

Write-Output "OK  : $zip"
Write-Output "Name: $($manifest.name)  Version: $version  device.json: $deviceSize byte"
