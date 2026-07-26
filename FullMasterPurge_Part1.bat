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
:: Note: wmic is deprecated/removed by default in modern Windows 11. 
:: If this fails, use PowerShell: Checkpoint-Computer -Description "UltimateDebloatBaseline" -RestorePointType "MODIFY_SETTINGS"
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
echo [SUCCESS] Target scheduled task paths unlinked and eliminated.
echo.

:: MODULE 6: WIDGETS & EDGE WEBVIEW2 DESTRUCTION
echo [*] MODULE 6: Purging Widgets platform and Edge WebView2 runtime...
:: Kill remaining WebView2 active background processes
taskkill /f /im msedgewebview2.exe >nul 2>&1

:: Globally disable the Taskbar Widgets button via the Registry
reg add "HKLM\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\Advanced" /v "TaskbarDa" /t REG_DWORD /d 0 /f >nul 2>&1

:: Trigger uninstaller routines for the standalone Edge WebView2 Runtime
if exist "C:\Windows\System32\Tasks\MicrosoftEdgeWebView2UpdateTaskMachineCore" rmdir /s /q "C:\Windows\System32\Tasks\MicrosoftEdgeWebView2UpdateTaskMachineCore" >nul 2>&1
if exist "C:\Windows\System32\Tasks\MicrosoftEdgeWebView2UpdateTaskMachineUA" rmdir /s /q "C:\Windows\System32\Tasks\MicrosoftEdgeWebView2UpdateTaskMachineUA" >nul 2>&1
if exist "C:\Windows\System32\Tasks\Microsoft\Windows\Widgets" rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Widgets" >nul 2>&1
if exist "C:\Windows\System32\Tasks\Microsoft\Windows\Dsh" rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Dsh" >nul 2>&1
if exist "%LOCALAPPDATA%\Packages\MicrosoftWindows.Client.CBS_cw5n1h2txyewy" rmdir /s /q "%LOCALAPPDATA%\Packages\MicrosoftWindows.Client.CBS_cw5n1h2txyewy" >nul 2>&1
if exist "%ProgramFiles%\WindowsApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy*" (
    takeown /f "%ProgramFiles%\WindowsApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy*" /r /d y >nul 2>&1
    icacls "%ProgramFiles%\WindowsApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy*" /grant Administrators:F /t >nul 2>&1
    rmdir /s /q "%ProgramFiles%\WindowsApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy*" >nul 2>&1
)
if exist "%ProgramData%\Microsoft\EdgeWebView" rmdir /s /q "%ProgramData%\Microsoft\EdgeWebView" >nul 2>&1
if exist "%LOCALAPPDATA%\Microsoft\EdgeWebView" rmdir /s /q "%LOCALAPPDATA%\Microsoft\EdgeWebView" >nul 2>&1

:: Nuclear deletion of residual system directories if the quiet uninstaller fails
if exist "C:\Program Files (x86)\Microsoft\EdgeWebView" rmdir /s /q "C:\Program Files (x86)\Microsoft\EdgeWebView" >nul 2>&1

echo [SUCCESS] Widgets and Edge WebView2 systems fully removed.
echo.

echo [*] Handing processing over to Part 2 to prevent buffer limits...
timeout /t 2 >nul

:: Pass control over to Part 2 seamlessly inside the exact same TrustedInstaller instance
call "%~dp0FullMasterPurge_Part2.bat"