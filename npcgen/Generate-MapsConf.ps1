# Generate Maps.conf from Perfect World Client
# This script analyzes map files and creates Maps.conf automatically
# 
# Usage: 
#   1. Edit $clientMapsPath to point to your client's maps folder
#   2. Edit $outputPath to specify where Maps.conf should be created
#   3. Run this script in PowerShell

# ============= CONFIGURATION =============
$clientMapsPath = "D:\PW Data\00.PWZENITH\00.CLIENT\PW_Zenith\element\maps"
$outputPath = "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen\Maps.conf"
# =========================================

Write-Host "==================================" -ForegroundColor Cyan
Write-Host "Perfect World Maps.conf Generator" -ForegroundColor Cyan
Write-Host "==================================" -ForegroundColor Cyan
Write-Host ""

# Verify paths
if (-not (Test-Path $clientMapsPath)) {
    Write-Host "ERROR: Client maps path not found: $clientMapsPath" -ForegroundColor Red
    Write-Host "Please edit this script and set the correct path." -ForegroundColor Yellow
    exit 1
}

Write-Host "Scanning maps directory: $clientMapsPath" -ForegroundColor Green

# Get all map directories, excluding .ori backups
$mapDirs = Get-ChildItem $clientMapsPath -Directory | Where-Object { $_.Name -notmatch '\.ori$' }
Write-Host "Found $($mapDirs.Count) map directories" -ForegroundColor Green
Write-Host ""

# Build the configuration lines
$lines = @()
$lines += "# Maps Configuration File for Perfect World"
$lines += "# Auto-generated from: $clientMapsPath"
$lines += "# Format: MapName->Width,Height"
$lines += "# Generated on: $(Get-Date -Format 'yyyy-MM-dd HH:mm:ss')"
$lines += ""

$validMapCount = 0
$skippedMaps = @()

foreach ($dir in $mapDirs | Sort-Object Name) {
    # Count terrain block files
    $tileCount = (Get-ChildItem $dir.FullName -Filter "*.t2bk" -ErrorAction SilentlyContinue).Count

    # Skip maps with no tiles
    if ($tileCount -eq 0) {
        $skippedMaps += $dir.Name
        continue
    }

    # Calculate dimensions based on tile count
    # Each tile is 1024x1024 pixels
    $width = 0
    $height = 0

    switch ($tileCount) {
        88 { 
            # World map: 11x8 grid
            $width = 11264
            $height = 8192
        }
        1 { 
            # Single tile instance
            $width = 1024
            $height = 1024
        }
        4 { 
            # 2x2 grid
            $width = 2048
            $height = 2048
        }
        9 { 
            # 3x3 grid
            $width = 3072
            $height = 3072
        }
        12 { 
            # 4x3 grid (special case like a43)
            $width = 4096
            $height = 3072
        }
        16 { 
            # 4x4 grid
            $width = 4096
            $height = 4096
        }
        default {
            # Calculate for other tile counts
            $sqrtTiles = [math]::Sqrt($tileCount)
            if ($sqrtTiles -eq [math]::Floor($sqrtTiles)) {
                # Perfect square grid
                $width = [int]($sqrtTiles * 1024)
                $height = [int]($sqrtTiles * 1024)
            } else {
                # Non-square, estimate dimensions
                $width = [int]([math]::Ceiling($sqrtTiles) * 1024)
                $height = [int]([math]::Ceiling($sqrtTiles) * 1024)
            }
        }
    }

    # Add map entry
    $lines += "$($dir.Name)->$width,$height"
    $validMapCount++

    # Show progress
    $sizeDesc = "${width}x${height}"
    $tileDesc = "($tileCount tiles)"
    Write-Host "  ✓ $($dir.Name.PadRight(15)) $sizeDesc $tileDesc" -ForegroundColor Gray
}

Write-Host ""

# Write to file
try {
    $lines -join "`n" | Out-File -FilePath $outputPath -Encoding UTF8 -Force
    Write-Host "✓ Maps.conf generated successfully!" -ForegroundColor Green
    Write-Host "  Output: $outputPath" -ForegroundColor Cyan
    Write-Host "  Valid maps: $validMapCount" -ForegroundColor Cyan

    if ($skippedMaps.Count -gt 0) {
        Write-Host ""
        Write-Host "Skipped maps (no tiles):" -ForegroundColor Yellow
        foreach ($skipped in $skippedMaps) {
            Write-Host "  - $skipped" -ForegroundColor DarkYellow
        }
    }

    Write-Host ""
    Write-Host "==================================" -ForegroundColor Cyan
    Write-Host "Generation Complete!" -ForegroundColor Green
    Write-Host "==================================" -ForegroundColor Cyan

} catch {
    Write-Host "ERROR: Failed to write Maps.conf" -ForegroundColor Red
    Write-Host $_.Exception.Message -ForegroundColor Red
    exit 1
}

# Show file preview
Write-Host ""
Write-Host "First 10 lines of generated file:" -ForegroundColor Cyan
Write-Host "-----------------------------------" -ForegroundColor DarkGray
Get-Content $outputPath | Select-Object -First 10 | ForEach-Object {
    Write-Host $_ -ForegroundColor White
}
Write-Host "..." -ForegroundColor DarkGray
Write-Host ""
Write-Host "Last 5 lines of generated file:" -ForegroundColor Cyan
Write-Host "-----------------------------------" -ForegroundColor DarkGray
Get-Content $outputPath | Select-Object -Last 5 | ForEach-Object {
    Write-Host $_ -ForegroundColor White
}
Write-Host ""
