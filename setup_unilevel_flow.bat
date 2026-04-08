@echo off
setlocal

cd /d C:\Users\hp\OneDrive\Desktop\into_id
set PYTHONPATH=%CD%\.python_packages

echo.
echo ==> Checking MySQL on port 3306
netstat -ano | findstr :3306 >nul
if errorlevel 1 (
  echo [WARN] MySQL is not running on port 3306.
  echo [WARN] Start MySQL in XAMPP and run this file again.
  exit /b 1
)
echo [OK] MySQL listener detected.

echo.
echo ==> Applying migrations
py -3.11 manage.py migrate
if errorlevel 1 exit /b 1
echo [OK] Migrations applied.

echo.
echo ==> Importing unilevel Excel data
py -3.11 manage.py import_unilevel_excel --force
if errorlevel 1 exit /b 1
echo [OK] Import completed.

echo.
echo ==> Running Django check
py -3.11 manage.py check
if errorlevel 1 exit /b 1
echo [OK] Django check passed.

echo.
echo Setup complete.
echo Open:
echo   /members-panel/unilevel-view/
echo   /members-panel/view-downline/
endlocal
