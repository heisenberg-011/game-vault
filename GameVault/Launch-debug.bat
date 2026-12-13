@echo off
cd /d "%~dp0"
echo ===== Game Vault diagnostic =====
echo Folder: %~dp0
echo.
if exist "nwjs\nw.exe" (echo [OK] nwjs\nw.exe found) else (echo [MISSING] nwjs\nw.exe  - nw.exe must be directly inside the nwjs folder)
if exist "launcher\index.html" (echo [OK] launcher\index.html found) else (echo [MISSING] launcher\index.html)
if exist "launcher\package.json" (echo [OK] launcher\package.json found) else (echo [MISSING] launcher\package.json)
if exist "launcher\games.json" (echo [OK] launcher\games.json found) else (echo [MISSING] launcher\games.json)
if exist "nwjs\icudtl.dat" (echo [OK] nwjs\icudtl.dat found) else (echo [MISSING] nwjs\icudtl.dat - the nwjs folder is incomplete)
echo.
ver
echo.
echo Starting NW.js and waiting for it to close...
"%~dp0nwjs\nw.exe" "%~dp0launcher"
echo.
echo NW.js exited with code: %errorlevel%
echo.
pause
