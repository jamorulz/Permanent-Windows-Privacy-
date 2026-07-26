@echo off
setlocal enabledelayedexpansion
title Ultimate Master System Purge - Part 2 of 3
color 0C

echo =================================================================
echo         ULTIMATE MASTER SYSTEM PURGE -- PART 2 OF 3
echo =================================================================
echo [*] Processing Task Scheduler Sweeps and Global Permission Blocks...
echo -----------------------------------------------------------------

:: MODULE 6: COMPREHENSIVE TASK SCHEDULER DELETIONS
echo [*] MODULE 6: Purging all telemetry, tracking, and AI tasks...
schtasks /delete /tn "OneDrive Reporting Task*" /f >nul 2>&1
schtasks /delete /tn "MicrosoftEdgeUpdateTaskMachineCore" /f >nul 2>&1
schtasks /delete /tn "MicrosoftEdgeUpdateTaskMachineUA" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Automatic Updates 2.0" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office ClickToRun Service Monitor" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Office\Office Feature Updates" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Diagnosis\RecommendedTroubleshootingScanner" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Windows Error Reporting\QueueReporting" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\ClickToDo\ModelCachingIdle" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\Recall\InitialConfiguration" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WindowsAI\Recall\PolicyConfiguration" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\ConsentUX\UnifiedConsent\UnifiedConsentSyncTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Device Information\Device" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Device Setup\Metadata Refresh" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser Exp" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Feedback\Siuf\DmClient" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\InputSettingsRestoreDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\TouchpadSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Maps\MapsToastTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Maps\MapsUpdateTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PI\Sqm-Tasks" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Sustainability\SustainabilityTelemetry" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PushToInstall\LoginCheck" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WDI\ResolutionHost" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\XblGameSave\XblGameSaveTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\SoftLanding" /f >nul 2>&1

:: Wipe physical task folders from disk architecture
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Office" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Diagnosis" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Windows Error Reporting" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\WindowsAI" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\SoftLanding" >nul 2>&1
echo.

:: MODULE 7: GLOBAL ZERO-TRUST CAPABILITY ACCESS LOCKS
echo [*] MODULE 7: Sandboxing universal app permissions system-wide...
for %%C in (location camera microphone voiceActivation accountInfo contacts calendar phoneCall callHistory email tasks messaging radios wirelessDevicePairs appDiagnosticInfo documentsLibrary musicLibrary videosLibrary fileSystem screenshotBorders screenDuplication backgroundMediaPlayback broadbandConnection automaticFileDownloads) do (
    reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\%%C" /v "Value" /t REG_SZ /d "Deny" /f >nul 2>&1
    reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\%%C" /v "Value" /t REG_SZ /d "Deny" /f >nul 2>&1
)
echo.

:: MODULE 8: SYSTEM COMPONENT STORE & LOG OPTIMIZATION
echo [*] MODULE 8: Running deep WinSxS component store compression...
DISM /Online /Cleanup-Image /StartComponentCleanup /ResetBase >nul 2>&1
DISM /Online /Cleanup-Image /SFCScan >nul 2>&1

echo [*] Transferring execution to final block Part 3...
timeout /t 1 >nul
call "%~dp0Ultimate_Master_System_Part3.bat"