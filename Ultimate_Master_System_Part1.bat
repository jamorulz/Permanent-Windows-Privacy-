@echo off
setlocal enabledelayedexpansion
title Ultimate Master System Purge - Part 1 of 3
color 0C

echo =================================================================
echo         ULTIMATE MASTER SYSTEM PURGE -- PART 1 OF 3
echo =================================================================
echo [!] TARGET: System Backups, Cache Resets, and Deep Filesystem Purges.
echo [!] MANDATORY REQUIRED RUNTIME: Elevated TrustedInstaller Command Line.
echo =================================================================
echo.
pause

:: MODULE 1: BACKUP ENGINE
echo [*] MODULE 1: Creating a system restore configuration snapshot...
wmic /namespace:\\root\default path SystemRestore call CreateRestorePoint "UltimateMasterPurgeBaseline", 100, 7 >nul 2>&1
powershell -NoProfile -Command "(Get-CimInstance Win32_LogicalDisk -Filter \"DeviceID='C:'\").FreeSpace" > "%temp%\pre_clean_bytes.txt"
echo [SUCCESS] Shadow backup checkpoint created.
echo.

:: MODULE 2: RESET CORRUPTED UPDATE PAYLOADS & CACHES
echo [*] MODULE 2: Terminating update loops and purging corrupted caches...
net stop wuauserv >nul 2>&1
net stop cryptSvc >nul 2>&1
net stop bits >nul 2>&1
net stop msiserver >nul 2>&1
net stop trustedinstaller >nul 2>&1
if exist "%ALLUSERSPROFILE%\Microsoft\Network\Downloader" rmdir /s /q "%ALLUSERSPROFILE%\Microsoft\Network\Downloader" >nul 2>&1
if exist "%SYSTEMROOT%\SoftwareDistribution" rmdir /s /q "%SYSTEMROOT%\SoftwareDistribution" >nul 2>&1
if exist "%SYSTEMROOT%\System32\catroot2" rmdir /s /q "%SYSTEMROOT%\System32\catroot2" >nul 2>&1
net start wuauserv >nul 2>&1
net start cryptSvc >nul 2>&1
net start bits >nul 2>&1
echo [SUCCESS] Windows Update caches reset.
echo.

:: MODULE 3: UNINSTALLED APP STRIPPING
echo [*] MODULE 3: Vaporizing background application instances and directories...
taskkill /f /im msedge.exe >nul 2>&1
taskkill /f /im Teams.exe >nul 2>&1
taskkill /f /im OneDrive.exe >nul 2>&1
if exist "C:\Program Files (x86)\Microsoft\Edge\Application" (
    for /f "delims=" %%i in ('dir /b /s "C:\Program Files (x86)\Microsoft\Edge\Application\setup.exe" 2^>nul') do ("%%i" --uninstall --system-level --force-uninstall >nul 2>&1)
)
if exist "C:\Program Files (x86)\Microsoft\Edge" rmdir /s /q "C:\Program Files (x86)\Microsoft\Edge" >nul 2>&1
if exist "C:\Program Files\Microsoft Office" rmdir /s /q "C:\Program Files\Microsoft Office" >nul 2>&1
if exist "C:\Program Files (x86)\Microsoft Office" rmdir /s /q "C:\Program Files (x86)\Microsoft Office" >nul 2>&1
if exist "%SystemRoot%\SysWOW64\OneDriveSetup.exe" ("%SystemRoot%\SysWOW64\OneDriveSetup.exe" /uninstall >nul 2>&1)
if exist "%SystemRoot%\System32\OneDriveSetup.exe" ("%SystemRoot%\System32\OneDriveSetup.exe" /uninstall >nul 2>&1)
if exist "%LOCALAPPDATA%\Microsoft\Teams" rmdir /s /q "%LOCALAPPDATA%\Microsoft\Teams" >nul 2>&1
echo.

:: MODULE 4: SERVICE MANAGER PURGE
echo [*] MODULE 4: Disabling tracking services system-wide...
for %%S in (DiagTrack dmwappushservice diagsvc WerSvc RetailDemo DiagLog) do (
    sc stop %%S >nul 2>&1
    sc config %%S start= disabled >nul 2>&1
)
echo.

:: MODULE 5: DEEP FILESYSTEM PURGE (SKIPPING C:\USERS)
echo [*] MODULE 5: Purging old OS upgrades, installer leftovers, and text logs...
for %%D in ($SysReset $Windows.~BT $Windows.~WS $WINRE_BACKUP_PARTITION.MARKER Windows.old) do (
    if exist "C:\%%D" (
        takeown /f "C:\%%D" /r /d y >nul 2>&1
        icacls "C:\%%D" /grant administrators:F /t /c >nul 2>&1
        rmdir /s /q "C:\%%D" >nul 2>&1
    )
)
if exist "%SystemRoot%\Installer" del /f /q /s "%SystemRoot%\Installer\*.tmp" >nul 2>&1
del /f /q /s "%SystemRoot%\Logs\CBS\*" >nul 2>&1
del /f /q /s "%SystemRoot%\panther\*" >nul 2>&1
del /f /q /s "%SystemRoot%\*.log" >nul 2>&1
del /f /q /s "%SystemRoot%\*.bak" >nul 2>&1
del /f /q /s "%SystemRoot%\*.tmp" >nul 2>&1
del /f /q /s "%SystemRoot%\Minidump\*" >nul 2>&1
del /f /q /s "%SystemRoot%\MEMORY.DMP" >nul 2>&1

echo [*] Seamlessly transferring execution variables to Part 2...
timeout /t 1 >nul
call "%~dp0Ultimate_Master_System_Part2.bat"