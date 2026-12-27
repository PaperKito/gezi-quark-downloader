@echo off
rem Build GeZi from source and update the runtime folder (app\) in place.
rem Data files (config/state/accounts/Download) in app\ are NEVER touched.
rem NOTE: keep this file ASCII-only. cmd.exe parses .bat in the ANSI codepage
rem       (GBK on zh-CN); UTF-8 Chinese comments get misread and break the script.
cd /d "%~dp0"

rem The fork (<= v2.3.1 base) shipped GeZi.exe; upstream renamed the assembly to
rem GeZi-download.exe (2026-11). Close both: graceful WM_CLOSE, then force after
rem 2s. Download progress lives in .qmeta/.qparts and resumes on next start, so
rem a force kill loses nothing.
tasklist /fi "imagename eq GeZi-download.exe" 2>nul | find /i "GeZi-download.exe" >nul
if not errorlevel 1 (
    echo === GeZi-download.exe is running, closing it first ===
    taskkill /im GeZi-download.exe >nul 2>&1
    timeout /t 2 /nobreak >nul
    taskkill /f /im GeZi-download.exe >nul 2>&1
)
tasklist /fi "imagename eq GeZi.exe" 2>nul | find /i "GeZi.exe" >nul
if not errorlevel 1 (
    echo === legacy GeZi.exe is running, closing it first ===
    taskkill /im GeZi.exe >nul 2>&1
    timeout /t 2 /nobreak >nul
    taskkill /f /im GeZi.exe >nul 2>&1
)

echo === Building GeZi (Release, 5 projects) ===
dotnet build GeZi.slnx -c Release -v minimal --nologo
if errorlevel 1 goto :fail
echo === Syncing build output to app\ ===
robocopy "src\GeZi\bin\Release\net48" "app" /E /NFL /NDL /NJH /NJS /XF GeZi.config.xml GeZi.state.json >nul
if errorlevel 8 goto :fail
rem Remove the superseded fork binary (<= v2.3.1 base, assembly GeZi.exe).
rem Keeping both would let a stale shortcut launch the old Quark-only build.
if exist "app\GeZi.exe" del /q "app\GeZi.exe"
echo === Done. EXE: %~dp0app\GeZi-download.exe ===
exit /b 0
:fail
echo === BUILD FAILED ===
exit /b 1
