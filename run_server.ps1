# Into ID - Django Development Server Starter

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$env:PYTHONPATH = Join-Path $projectRoot ".python_packages"

Write-Host "=================================================="
Write-Host "Into ID - Development Server Startup"
Write-Host "=================================================="
Write-Host ""
Write-Host "Python package path: $env:PYTHONPATH"
Write-Host "Database: test_db"
Write-Host "Engine: MySQL (phpMyAdmin visible)"
Write-Host ""

if (-not (Test-Path $env:PYTHONPATH)) {
    Write-Host "Missing .python_packages. Run .\\setup_environment.ps1 first." -ForegroundColor Yellow
    exit 1
}

Write-Host "Running migrations..."
py -3.11 manage.py migrate --noinput
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
Write-Host "Seeding default users..."
py -3.11 manage.py seed_default_users
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
Write-Host "Refreshing reporting table..."
py -3.11 manage.py refresh_admin_panel_table
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
Write-Host "Access the application at:"
Write-Host "  - Home:         http://127.0.0.1:8000/"
Write-Host "  - Register:     http://127.0.0.1:8000/register/"
Write-Host "  - Login:        http://127.0.0.1:8000/login/"
Write-Host "  - Admin Panel:  http://127.0.0.1:8000/admin-panel/"
Write-Host "  - Member Panel: http://127.0.0.1:8000/members-panel/"
Write-Host "  - Django Admin: http://127.0.0.1:8000/admin/"
Write-Host ""
Write-Host "Press CTRL+C to stop the server"
Write-Host ""

py -3.11 manage.py runserver --noreload
