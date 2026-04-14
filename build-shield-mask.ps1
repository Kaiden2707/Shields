Add-Type -AssemblyName System.Drawing

$outlinePath = Join-Path $PSScriptRoot "Shield_outline.png"
$maskPath = Join-Path $PSScriptRoot "Shield_mask.png"
$strokePath = Join-Path $PSScriptRoot "Shield_stroke_top.png"

if (!(Test-Path $outlinePath)) {
  throw "Missing input image: $outlinePath"
}

$source = [System.Drawing.Bitmap]::FromFile($outlinePath)
$width = $source.Width
$height = $source.Height

# Treat any alpha pixel as boundary stroke.
$stroke = New-Object 'bool[,]' $width, $height
for ($y = 0; $y -lt $height; $y++) {
  for ($x = 0; $x -lt $width; $x++) {
    $stroke[$x, $y] = $source.GetPixel($x, $y).A -gt 0
  }
}

# Flood-fill from canvas edges across non-stroke pixels to identify "outside".
$outside = New-Object 'bool[,]' $width, $height
$queue = New-Object System.Collections.Generic.Queue[System.Drawing.Point]

function Enqueue-IfOpen([int]$x, [int]$y) {
  if ($x -lt 0 -or $x -ge $width -or $y -lt 0 -or $y -ge $height) { return }
  if ($outside[$x, $y]) { return }
  if ($stroke[$x, $y]) { return }
  $outside[$x, $y] = $true
  $queue.Enqueue([System.Drawing.Point]::new($x, $y))
}

for ($x = 0; $x -lt $width; $x++) {
  Enqueue-IfOpen $x 0
  Enqueue-IfOpen $x ($height - 1)
}
for ($y = 0; $y -lt $height; $y++) {
  Enqueue-IfOpen 0 $y
  Enqueue-IfOpen ($width - 1) $y
}

while ($queue.Count -gt 0) {
  $pt = $queue.Dequeue()
  Enqueue-IfOpen ($pt.X - 1) $pt.Y
  Enqueue-IfOpen ($pt.X + 1) $pt.Y
  Enqueue-IfOpen $pt.X ($pt.Y - 1)
  Enqueue-IfOpen $pt.X ($pt.Y + 1)
}

$mask = New-Object System.Drawing.Bitmap $width, $height, ([System.Drawing.Imaging.PixelFormat]::Format32bppArgb)

for ($y = 0; $y -lt $height; $y++) {
  for ($x = 0; $x -lt $width; $x++) {
    # Interior is open area not connected to outside and not part of stroke.
    $isInterior = (-not $outside[$x, $y]) -and (-not $stroke[$x, $y])
    if ($isInterior) {
      $mask.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(255, 255, 255, 255))
    } else {
      $mask.SetPixel($x, $y, [System.Drawing.Color]::FromArgb(0, 255, 255, 255))
    }
  }
}

$mask.Save($maskPath, [System.Drawing.Imaging.ImageFormat]::Png)
$source.Save($strokePath, [System.Drawing.Imaging.ImageFormat]::Png)

$source.Dispose()
$mask.Dispose()

Write-Output "Generated:"
Write-Output " - $maskPath"
Write-Output " - $strokePath"
