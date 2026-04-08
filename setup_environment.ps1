# Into ID - Local Python Setup

$projectRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
Set-Location $projectRoot

$env:PYTHONPATH = Join-Path $projectRoot ".python_packages"

Write-Host "Installing project dependencies into $env:PYTHONPATH"
py -3.11 -m pip install --no-user --upgrade --target "$env:PYTHONPATH" -r requirements.txt
if ($LASTEXITCODE -ne 0) { exit $LASTEXITCODE }

Write-Host ""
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
exit $LASTEXITCODE
