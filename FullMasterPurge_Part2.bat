@echo off
setlocal enabledelayedexpansion
title Master Mega-Script -- Part 2 of 3
color 0C

echo =================================================================
echo         CONSOLIDATED MASTER PURGE -- PART 2 OF 3
echo =================================================================
echo [*] Processing Phase 3-7 task schedules and network firewalls...
echo -----------------------------------------------------------------

:: MODULE 5 (PART B): FINAL TASK SCHEDULER DELETIONS
schtasks /delete /tn "\Microsoft\Windows\CloudExperienceHost\CreateObjectTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\ConsentUX\UnifiedConsent\UnifiedConsentSyncTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Device Information\Device" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Device Information\Device User" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Device Setup\Metadata Refresh" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\HandleCommand" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\HandleWnsCommand" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\IntegrityCheck" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\LocateCommandUserSession" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDeviceAccountChange" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDeviceLocationRightsChange" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDevicePeriodic24" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDevicePolicyChange" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDeviceProtectionStateChanged" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDeviceSettingChange" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterDeviceWnsFallback" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DeviceDirectoryClient\RegisterUserDevice" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Diagnosis\Scheduled" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Diagnosis\UnexpectedCodepath" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\DiskFootprint\Diagnostics" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\CloudRestore\Backup" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\CloudRestore\Restore" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Application Experience\Microsoft Compatibility Appraiser Exp" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Application Experience\MareBackup" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\AccountHealth\RecoverabilityToastTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\AppListBackup\Backup" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\AppListBackup\BackupNonMaintenance" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\AppxDeploymentClient\Pre-staged app cleanup" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\AppxDeploymentClient\UCPD velocity" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Feedback\Siuf\DmClient" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Feedback\Siuf\DmClientOnScenarioDownload" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\InputSettingsRestoreDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\LocalUserSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\MouseSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\PenSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\RemoteMouseSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\RemotePenSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\RemoteTouchpadSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\syncpensettings" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\input\TouchpadSyncDataAvailable" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Management\Autopilot\DetectHardwareChange" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Management\Autopilot\RemediateHardwareChange" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Maps\MapsToastTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Maps\MapsUpdateTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\International\Synchronize Language Settings" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Maintenance\WinSAT" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PI\Sqm-Tasks" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Sustainability\PowerGridForecastTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Sustainability\SustainabilityTelemetry" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Shell\ThemeAssetTask_SyncFODState" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Shell\ThemesSyncedImageDownload" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PushToInstall\LoginCheck" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PushToInstall\Registration" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\PerformanceTrace\WhesvcToast" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Printing\EduPrintProv" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\RemoteAssistance\RemoteAssistanceTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Speech\SpeechModelDownloadTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Work Folders\Work Folders Logon Synchronization" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Work Folders\Work Folders Maintenance Work" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Workplace Join\Automatic-Device-Join" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Workplace Join\Device-Sync" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Workplace Join\Recovery-Check" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\User Profile Service\HiveUploadTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WlanSvc\CDSSync" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Windows Media Sharing\UpdateLibrary" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\WDI\ResolutionHost" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\XblGameSave\XblGameSaveTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Widgets\WebExperienceSignInTask" /f >nul 2>&1
schtasks /delete /tn "\Microsoft\Windows\Dsh\ContentPreFetchTask" /f >nul 2>&1
schtasks /delete /tn "MicrosoftEdgeWebView2UpdateTaskMachineCore" /f >nul 2>&1
schtasks /delete /tn "MicrosoftEdgeWebView2UpdateTaskMachineUA" /f >nul 2>&1
echo [SUCCESS] Final background tracking schedules deleted.
echo.

:: Clean up physical task directories on raw disk map
rmdir /s /q "C:\Windows\System32\Tasks\MicrosoftEdgeUpdateTaskMachineCore" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\MicrosoftEdgeUpdateTaskMachineUA" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Office" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Diagnosis" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Windows Error Reporting" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Flighting" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\WindowsAI" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\AccountHealth" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\AppListBackup" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Feedback" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\input" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Management\Autopilot" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Maps" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Sustainability" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\PushToInstall" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Work Folders" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Workplace Join" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\Windows Media Sharing" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\Windows\WDI" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\Microsoft\XblGameSave" >nul 2>&1
rmdir /s /q "C:\Windows\System32\Tasks\SoftLanding" >nul 2>&1
echo [SUCCESS] Task structures cleaned. Passing over to Part 3...
timeout /t 1 >nul

call "%~dp0FullMasterPurge_Part3.bat"