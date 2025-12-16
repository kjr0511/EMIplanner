# Simple build script for the LEPS project
# Usage: run from PowerShell in the project root or execute this script

# Change to the script directory (the folder containing the 'com' directory)
Set-Location -Path $PSScriptRoot

# Find all Java sources and compile into 'out' directory
$files = Get-ChildItem -Path . -Recurse -Filter *.java | ForEach-Object { $_.FullName }
if (Test-Path out) { Remove-Item -Recurse -Force out }
New-Item -ItemType Directory -Path out | Out-Null

javac -d out $files
if ($LASTEXITCODE -ne 0) { Write-Error "Compilation failed (javac exit code $LASTEXITCODE)"; exit $LASTEXITCODE }

Write-Host "Compilation successful. You can run the app with:`n  java -cp out com.klu.lepsx.MainApp`" -ForegroundColor Green
