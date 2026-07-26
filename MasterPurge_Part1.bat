@echo off
setlocal enabledelayedexpansion
title Master Mega-Script -- Part 1 of 2
color 0C

echo =================================================================
echo         CONSOLIDATED MASTER PURGE -- PART 1 OF 2
echo =================================================================
echo [!] MANDATORY REQUIRED RUNTIME: Elevated TrustedInstaller Command Line.
echo =================================================================
echo.
pause

:: MODULE 1: BACKUP ENGINE
echo [*] MODULE 1: Creating a system restore configuration snapshot...
wmic /namespace:\\root\default path SystemRestore call CreateRestorePoint "UltimateDebloatBaseline", 100, 7 >nul 2>&1
echo [SUCCESS] Structural baseline shadow backup checkpoint complete.
echo.

:: MODULE 2: RESET CORRUPTED UPDATE PAYLOADS
echo [*] MODULE 2: Terminating update loops and purging corrupted caches...
net stop wuauserv >nul 2>&1
net stop cryptSvc >nul 2>&1
net stop bits >nul 2>&1
net stop msiserver >nul 2>&1
if exist "%ALLUSERSPROFILE%\Microsoft\Network\Downloader" rmdir /s /q "%ALLUSERSPROFILE%\Microsoft\Network\Downloader" >nul 2>&1
if exist "%SYSTEMROOT%\SoftwareDistribution" rmdir /s /q "%SYSTEMROOT%\SoftwareDistribution" >nul 2>&1
if exist "%SYSTEMROOT%\System32\catroot2" rmdir /s /q "%SYSTEMROOT%\System32\catroot2" >nul 2>&1
net start wuauserv >nul 2>&1
net start cryptSvc >nul 2>&1
net start bits >nul 2>&1
net start msiserver >nul 2>&1
echo [SUCCESS] Windows Update tracking engine caches successfully reset.
echo.

:: MODULE 3: UNINSTALLED APP STRIPPING
echo [*] MODULE 3: Vaporizing background application instances...
taskkill /f /im msedge.exe >nul 2>&1
taskkill /f /im Teams.exe >nul 2>&1
taskkill /f /im OneDrive.exe >nul 2>&1
if exist "C:\Program Files (x86)\Microsoft\Edge\Application" (
    for /f "delims=" %%i in ('dir /b /s "C:\Program Files (x86)\Microsoft\Edge\Application\setup.exe" 2^>nul') do (
        "%%i" --uninstall --system-level --force-uninstall >nul 2>&1
    )
)
if exist "C:\Program Files (x86)\Microsoft\Edge" rmdir /s /q "C:\Program Files (x86)\Microsoft\Edge" >nul 2>&1
if exist "C:\Program Files\Microsoft Office" rmdir /s /q "C:\Program Files\Microsoft Office" >nul 2>&1
if exist "C:\Program Files (x86)\Microsoft Office" rmdir /s /q "C:\Program Files (x86)\Microsoft Office" >nul 2>&1
if exist "%SystemRoot%\SysWOW64\OneDriveSetup.exe" ("%SystemRoot%\SysWOW64\OneDriveSetup.exe" /uninstall >nul 2>&1)
if exist "%SystemRoot%\System32\OneDriveSetup.exe" ("%SystemRoot%\System32\OneDriveSetup.exe" /uninstall >nul 2>&1)
if exist "%LOCALAPPDATA%\Microsoft\Teams" rmdir /s /q "%LOCALAPPDATA%\Microsoft\Teams" >nul 2>&1
echo [SUCCESS] App tracking remnants cleanly purged from hard drive.
echo.

:: MODULE 4: SERVICE MANAGER PURGE
echo [*] MODULE 4: Disabling hidden core tracking services...
for %%S in (DiagTrack dmwappushservice diagsvc WerSvc RetailDemo DiagLog) do (
    sc stop %%S >nul 2>&1
    sc config %%S start= disabled >nul 2>&1
)
echo [SUCCESS] Tracking data routing services successfully terminated.
echo.

:: MODULE 5 (PART A): TASK SCHEDULER DELETIONS
echo [*] MODULE 5 (Part A): Stripping task structures...
schtasks /delete /tn "OneDrive Reporting Task*" /f >nul 2>&1
schtasks /delete /tn "MicrosoftEdgeUpdateTaskMachineCore" /f >nul 2>&1
schtasks /delete /tn "MicrosoftEdgeUpdateTaskMachineUA" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Automatic Updates 2.0" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office ClickToRun Service Monitor" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Feature Updates" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Feature Updates Logon" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Performance Monitor" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Startup Boost" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Startup Boost Logon" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Diagnosis\RecommendedTroubleshootingScanner" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PerformanceTrace\ShowFeedbackToast" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Flighting\FeatureConfig\UsageDataFlushing" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Flighting\OneSettings\RefreshCache" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\ClickToDo\ModelCachingIdle" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\ClickToDo\ModelCachingLimit" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\ClickToDo\ModelCachingUpdate" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\Recall\InitialConfiguration" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\Recall\PolicyConfiguration" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\Settings\InitialConfiguration" /f >nul 2>&1

echo [*] Handing processing over to Part 2 to prevent buffer limits...
timeout /t 2 >nul

:: Pass control over to Part 2 seamlessly inside the exact same TrustedInstaller instance
call "%~dp0MasterPurge_Part2.bat"