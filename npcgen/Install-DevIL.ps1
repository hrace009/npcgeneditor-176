# Download and Install DevIL.dll for NPC Gen Editor
# This script downloads DevIL SDK and copies the required DLLs

param(
    [string]$ProjectPath = "C:\Users\hrace009\source\repos\hrace009\npcgeneditor-176\npcgen"
)

Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  DevIL.dll Installation Script" -ForegroundColor Cyan
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""

# Step 1: Check if DevIL already exists
$debugPath = Join-Path $ProjectPath "bin\Debug\net481"
$releasePath = Join-Path $ProjectPath "bin\Release\net481"

if (Test-Path "$debugPath\DevIL.dll") {
    Write-Host "✓ DevIL.dll already exists in Debug folder" -ForegroundColor Green
    Write-Host "  Path: $debugPath\DevIL.dll"
    Write-Host ""
    $overwrite = Read-Host "Do you want to re-download and replace it? (y/n)"
    if ($overwrite -ne 'y') {
        Write-Host "Installation cancelled." -ForegroundColor Yellow
        exit 0
    }
}

Write-Host "DevIL (Developer's Image Library) is required for loading DDS textures." -ForegroundColor Yellow
Write-Host ""
Write-Host "This script will help you:" -ForegroundColor White
Write-Host "  1. Guide you to download DevIL SDK" -ForegroundColor Gray
Write-Host "  2. Help you extract the DLLs" -ForegroundColor Gray
Write-Host "  3. Copy them to the correct locations" -ForegroundColor Gray
Write-Host "  4. Configure auto-copy in the project" -ForegroundColor Gray
Write-Host ""

# Step 2: Provide download instructions
Write-Host "STEP 1: Download DevIL SDK" -ForegroundColor Yellow
Write-Host "─────────────────────────────────────────" -ForegroundColor DarkGray
Write-Host ""
Write-Host "Option 1: Official SourceForge (Recommended)" -ForegroundColor White
Write-Host "  URL: http://openil.sourceforge.net/download.php" -ForegroundColor Cyan
Write-Host "  File: DevIL-Windows-SDK-1.8.0.zip" -ForegroundColor Gray
Write-Host ""
Write-Host "Option 2: GitHub Mirror" -ForegroundColor White
Write-Host "  URL: https://github.com/DentonW/DevIL/releases" -ForegroundColor Cyan
Write-Host ""

$openBrowser = Read-Host "Open download page in browser? (y/n)"
if ($openBrowser -eq 'y') {
    Start-Process "http://openil.sourceforge.net/download.php"
}

Write-Host ""
Write-Host "After downloading, extract the ZIP file to a location you can access." -ForegroundColor Yellow
Write-Host ""

# Step 3: Locate the DLLs
Write-Host "STEP 2: Locate DevIL DLLs" -ForegroundColor Yellow
Write-Host "─────────────────────────────────────────" -ForegroundColor DarkGray
Write-Host ""
Write-Host "After extracting DevIL SDK, you need these files:" -ForegroundColor White
Write-Host "  📁 DevIL-SDK-x86-1.8.0\" -ForegroundColor Gray
Write-Host "     └─ lib\" -ForegroundColor Gray
Write-Host "        └─ x86\" -ForegroundColor Gray
Write-Host "           └─ Release\" -ForegroundColor Gray
Write-Host "              ├─ DevIL.dll  ✓ Required" -ForegroundColor Green
Write-Host "              ├─ ILU.dll    ✓ Required" -ForegroundColor Green
Write-Host "              └─ ILUT.dll   (Optional)" -ForegroundColor DarkGray
Write-Host ""

# Let user browse for the files
Write-Host "Please provide the path to the extracted DevIL SDK folder:" -ForegroundColor White
$devilSdkPath = Read-Host "Path (or press Enter to browse)"

if ([string]::IsNullOrWhiteSpace($devilSdkPath)) {
    Add-Type -AssemblyName System.Windows.Forms
    $folderBrowser = New-Object System.Windows.Forms.FolderBrowserDialog
    $folderBrowser.Description = "Select the extracted DevIL SDK folder (contains 'lib' subfolder)"
    $folderBrowser.ShowDialog() | Out-Null
    $devilSdkPath = $folderBrowser.SelectedPath
}

if ([string]::IsNullOrWhiteSpace($devilSdkPath)) {
    Write-Host "No path selected. Exiting." -ForegroundColor Red
    exit 1
}

# Try to find the DLLs
$possiblePaths = @(
    "$devilSdkPath\lib\x86\Release",
    "$devilSdkPath\lib\Release",
    "$devilSdkPath\x86\Release",
    "$devilSdkPath\Release",
    "$devilSdkPath"
)

$devilDllPath = $null
foreach ($path in $possiblePaths) {
    if (Test-Path "$path\DevIL.dll") {
        $devilDllPath = $path
        break
    }
}

if ($null -eq $devilDllPath) {
    Write-Host "ERROR: Could not find DevIL.dll in the specified location." -ForegroundColor Red
    Write-Host "Please make sure you've extracted the SDK and selected the correct folder." -ForegroundColor Yellow
    exit 1
}

Write-Host ""
Write-Host "✓ Found DevIL DLLs at: $devilDllPath" -ForegroundColor Green
Write-Host ""

# Step 4: Copy DLLs
Write-Host "STEP 3: Copy DLLs to Project" -ForegroundColor Yellow
Write-Host "─────────────────────────────────────────" -ForegroundColor DarkGray
Write-Host ""

$filesToCopy = @("DevIL.dll", "ILU.dll", "ILUT.dll")
$copiedFiles = @()

foreach ($file in $filesToCopy) {
    $sourcePath = Join-Path $devilDllPath $file
    if (Test-Path $sourcePath) {
        # Copy to project root
        $destPath = Join-Path $ProjectPath $file
        Copy-Item $sourcePath $destPath -Force
        Write-Host "  ✓ Copied $file to project root" -ForegroundColor Green

        # Copy to Debug output
        if (Test-Path $debugPath) {
            Copy-Item $sourcePath "$debugPath\$file" -Force
            Write-Host "  ✓ Copied $file to Debug output" -ForegroundColor Green
        }

        # Copy to Release output
        if (Test-Path $releasePath) {
            Copy-Item $sourcePath "$releasePath\$file" -Force
            Write-Host "  ✓ Copied $file to Release output" -ForegroundColor Green
        }

        $copiedFiles += $file
    } else {
        Write-Host "  ⚠ $file not found (optional)" -ForegroundColor DarkYellow
    }
}

Write-Host ""

# Step 5: Configure auto-copy
Write-Host "STEP 4: Configure Auto-Copy in Project" -ForegroundColor Yellow
Write-Host "─────────────────────────────────────────" -ForegroundColor DarkGray
Write-Host ""

$csprojPath = Join-Path $ProjectPath "Npcgen-Editor.csproj"
if (Test-Path $csprojPath) {
    $csprojContent = Get-Content $csprojPath -Raw

    # Check if already configured
    if ($csprojContent -match "DevIL\.dll.*CopyToOutputDirectory") {
        Write-Host "✓ Auto-copy already configured in project file" -ForegroundColor Green
    } else {
        Write-Host "Adding auto-copy configuration to Npcgen-Editor.csproj..." -ForegroundColor White

        $itemGroup = @"
  <ItemGroup>
    <None Update="DevIL.dll">
      <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
    </None>
    <None Update="ILU.dll">
      <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
    </None>
    <None Update="ILUT.dll">
      <CopyToOutputDirectory>PreserveNewest</CopyToOutputDirectory>
    </None>
  </ItemGroup>
</Project>
"@

        $csprojContent = $csprojContent -replace '</Project>', $itemGroup
        Set-Content $csprojPath $csprojContent -Encoding UTF8

        Write-Host "✓ Auto-copy configuration added" -ForegroundColor Green
    }
} else {
    Write-Host "⚠ Could not find Npcgen-Editor.csproj" -ForegroundColor Yellow
}

Write-Host ""

# Summary
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host "  Installation Complete!" -ForegroundColor Green
Write-Host "═══════════════════════════════════════════" -ForegroundColor Cyan
Write-Host ""
Write-Host "Files copied:" -ForegroundColor White
foreach ($file in $copiedFiles) {
    Write-Host "  ✓ $file" -ForegroundColor Green
}
Write-Host ""
Write-Host "Locations:" -ForegroundColor White
Write-Host "  • Project root: $ProjectPath" -ForegroundColor Gray
Write-Host "  • Debug output: $debugPath" -ForegroundColor Gray
Write-Host "  • Release output: $releasePath" -ForegroundColor Gray
Write-Host ""
Write-Host "Next steps:" -ForegroundColor Yellow
Write-Host "  1. Rebuild your solution in Visual Studio" -ForegroundColor White
Write-Host "  2. Run the application (F5)" -ForegroundColor White
Write-Host "  3. Try displaying a map" -ForegroundColor White
Write-Host ""
Write-Host "The DevIL.dll error should now be resolved! ✓" -ForegroundColor Green
Write-Host ""
