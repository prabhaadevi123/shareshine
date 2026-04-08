@echo off
setlocal

cd /d "%~dp0"
set "PYTHONPATH=%CD%\.python_packages"

echo Installing project dependencies into %PYTHONPATH%
py -3.11 -m pip install --no-user --upgrade --target "%PYTHONPATH%" -r requirements.txt
if errorlevel 1 exit /b %errorlevel%

echo.
echo Running migrations...
py -3.11 manage.py migrate --noinput
if errorlevel 1 exit /b %errorlevel%

echo.
echo Seeding default users...
py -3.11 manage.py seed_default_users
if errorlevel 1 exit /b %errorlevel%

echo.
echo Refreshing reporting table...
py -3.11 manage.py refresh_admin_panel_table
endlocal
