@echo off
setlocal

cd /d "%~dp0"
set "PYTHONPATH=%CD%\.python_packages"

echo ============================================
echo Into ID - Development Server
echo ============================================
echo.
echo Python package path: %PYTHONPATH%
echo Database: db.sqlite3
echo Engine: SQLite
echo.

if not exist "%PYTHONPATH%" (
    echo Missing .python_packages. Run setup_environment.bat first.
    exit /b 1
)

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
if errorlevel 1 exit /b %errorlevel%

echo.
echo Access the application at:
echo   - Home:         http://127.0.0.1:8000/
echo   - Register:     http://127.0.0.1:8000/register/
echo   - Login:        http://127.0.0.1:8000/login/
echo   - Admin Panel:  http://127.0.0.1:8000/admin-panel/
echo   - Member Panel: http://127.0.0.1:8000/members-panel/
echo   - Django Admin: http://127.0.0.1:8000/admin/
echo.
echo Press CTRL+C to stop the server
echo.

py -3.11 manage.py runserver --noreload
endlocal
