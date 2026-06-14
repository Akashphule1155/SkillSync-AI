# Opens backend and frontend in two separate PowerShell windows.
$Root = $PSScriptRoot
$backendScript = Join-Path $Root "backend\run-backend.ps1"
$frontendScript = Join-Path $Root "frontend\run-frontend.ps1"

if (-not (Test-Path $backendScript)) {
    Write-Host "Missing: $backendScript" -ForegroundColor Red
    exit 1
}
if (-not (Test-Path $frontendScript)) {
    Write-Host "Missing: $frontendScript" -ForegroundColor Red
    exit 1
}

Write-Host "Starting SkillSync in two windows..." -ForegroundColor Green
Write-Host "1) Backend  – keep window open" -ForegroundColor Yellow
Write-Host "2) Frontend – then open http://localhost:3000 in your browser" -ForegroundColor Yellow
Write-Host ""

Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy", "Bypass", "-File", "`"$backendScript`""
Start-Sleep -Seconds 2
Start-Process powershell -ArgumentList "-NoExit", "-ExecutionPolicy", "Bypass", "-File", "`"$frontendScript`""
