$ErrorActionPreference = "Stop"

$installerUrl = "https://dl.google.com/chrome/install/latest/chrome_installer.exe"
$installerPath = Join-Path $env:TEMP "chrome_installer.exe"

Write-Host "Downloading Google Chrome..."
Invoke-WebRequest -Uri $installerUrl -OutFile $installerPath

Write-Host "Installing Google Chrome..."
Start-Process -FilePath $installerPath -Args "/silent /install" -Wait

Remove-Item -Path $installerPath -Force -ErrorAction SilentlyContinue
Write-Host "Google Chrome installation completed."
