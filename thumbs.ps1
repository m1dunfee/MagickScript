# Run from repo root.
# Creates: .\output\thumbs\<base>.webp
# Does NOT modify originals.

$ErrorActionPreference = "Stop"

$in  = ".\input"
$out = ".\output\thumbs"

New-Item -ItemType Directory -Force -Path $in  | Out-Null
New-Item -ItemType Directory -Force -Path $out | Out-Null

$files = Get-ChildItem $in -File -Recurse | Where-Object {
  $_.Extension -match '^\.(jpg|jpeg|png|webp|avif)$'
}

if (-not $files -or $files.Count -eq 0) {
  Write-Host "No images found in $in"
  exit 0
}

foreach ($f in $files) {
  $base = $f.BaseName
  $src  = $f.FullName
  $dst  = Join-Path $out "$base.webp"

  magick "$src" `
    -auto-orient `
    -strip `
    -resize 320x320^ `
    -gravity center `
    -extent 320x320 `
    -quality 75 `
    "$dst"

  Write-Host "THUMB OK: $($f.Name) -> $(Split-Path -Leaf $dst)"
}

Write-Host "Done. Thumbnails in $out"
