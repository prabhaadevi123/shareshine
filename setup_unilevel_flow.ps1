Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

function Write-Step($message) {
    Write-Host ""
    Write-Host "==> $message" -ForegroundColor Cyan
}

function Write-Ok($message) {
    Write-Host "[OK] $message" -ForegroundColor Green
}

function Write-Warn($message) {
    Write-Host "[WARN] $message" -ForegroundColor Yellow
}

$projectRoot = "C:\Users\hp\OneDrive\Desktop\into_id"
Set-Location $projectRoot

$pythonPath = Join-Path (Get-Location) ".python_packages"
$env:PYTHONPATH = $pythonPath

Write-Step "Checking MySQL listener on port 3306"
$mysqlListening = netstat -ano | Select-String ":3306"
if (-not $mysqlListening) {
    Write-Warn "MySQL is not listening on 3306."
    Write-Warn "Start MySQL from XAMPP Control Panel, then rerun this script."
    exit 1
}
Write-Ok "MySQL listener detected."

Write-Step "Applying migrations"
py -3.11 manage.py migrate
Write-Ok "Migrations applied."

Write-Step "Importing Excel data into unilevel tables"
py -3.11 manage.py import_unilevel_excel --force
Write-Ok "Excel import finished."

Write-Step "Running Django health check"
py -3.11 manage.py check
Write-Ok "Django check passed."

Write-Step "Completed"
Write-Host "Unilevel setup is ready." -ForegroundColor Green
Write-Host "Open these pages after login:" -ForegroundColor White
Write-Host "1) /members-panel/unilevel-view/" -ForegroundColor White
Write-Host "2) /members-panel/view-downline/" -ForegroundColor White
