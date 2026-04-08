# Unilevel Setup Commands

Use these commands exactly in order from `C:\Users\hp\OneDrive\Desktop\into_id`.

```powershell
$env:PYTHONPATH = Join-Path (Get-Location) '.python_packages'
```

```powershell
py -3.11 manage.py migrate
```

```powershell
py -3.11 manage.py import_unilevel_excel --force
```

```powershell
py -3.11 manage.py check
```

Start server:

```powershell
$env:PYTHONPATH = Join-Path (Get-Location) '.python_packages'
py -3.11 manage.py runserver
```

Pages:

1. `http://127.0.0.1:8000/members-panel/unilevel-view/`
2. `http://127.0.0.1:8000/members-panel/view-downline/`
3. `http://127.0.0.1:8000/open-users-panel/unilevel-view/`
4. `http://127.0.0.1:8000/open-users-panel/view-downline/`
5. `http://127.0.0.1:8000/admin-panel/` (combined Member + Open User Excel tree section)
6. `http://127.0.0.1:8000/tables-panel/` (combined Member + Open User Excel tree table)

One-click scripts:

1. `.\setup_unilevel_flow.ps1`
2. `setup_unilevel_flow.bat`

Optional cleanup (only if you truly want to drop legacy/auth-related tables):

```powershell
$env:PYTHONPATH = Join-Path (Get-Location) '.python_packages'
py -3.11 manage.py drop_legacy_tables --confirm
```
