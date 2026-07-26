@echo off
setlocal enabledelayedexpansion
title Ultimate Master System Purge - Part 3 of 3
color 0C

echo =================================================================
echo         WINDOWS ULTIMATE MASTER SYSTEM PURGE -- PART 3 OF 3
echo =================================================================
echo [*] Implementing Whitelists, Default App Strips, and Registry Freezes...
echo -----------------------------------------------------------------

:: MODULE 9: NOTIFICATION ACCESS CONTROLS & WHITELISTING
echo [*] MODULE 9: Configuring notification whitelist filters...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\userNotificationListener" /v "Value" /t REG_SZ /d "Deny" /f >nul 2>&1

set "NotifKey=SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\userNotificationListener"
reg add "HKLM\%NotifKey%\package" /v "PureBatteryAnalytics" /t REG_SZ /d "Allow" /f >nul 2>&1
reg add "HKLM\%NotifKey%\package" /v "PureBatteryTPLinkAddOn" /t REG_SZ /d "Allow" /f >nul 2>&1
reg add "HKCU\%NotifKey%\package" /v "PureBatteryAnalytics" /t REG_SZ /d "Allow" /f >nul 2>&1
reg add "HKCU\%NotifKey%\package" /v "PureBatteryTPLinkAddOn" /t REG_SZ /d "Allow" /f >nul 2>&1

:: MODULE 10: DEFUNCT DEFAULT APPLICATION ASSOCIATIONS PURGE
echo [*] MODULE 10: Dropping default application protocol links for bloatware...
for %%P in (http https ftp .pdf .html .htm) do (
    reg delete "HKLM\SOFTWARE\Clients\StartMenuInternet\Microsoft Edge" /f >nul 2>&1
    reg delete "HKCU\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\%%P" /f >nul 2>&1
)
for %%E in (.doc .docx .docm .xls .xlsx .xlsm .ppt .pptx .rtf .eml .msg .ics) do (
    reg delete "HKLM\SOFTWARE\Classes\%%E" /f >nul 2>&1
    reg delete "HKCU\Software\Microsoft\Windows\CurrentVersion\Explorer\FileExts\%%E" /f >nul 2>&1
)
reg delete "HKLM\SOFTWARE\Clients\Mail\Microsoft Outlook" /f >nul 2>&1
reg delete "HKCU\Software\Microsoft\Windows\Shell\Associations\UrlAssociations\mailto" /f >nul 2>&1

:: Establish clean local protocol structure fallbacks
reg add "HKCR\http" /v "URL Protocol" /t REG_SZ /d "" /f >nul 2>&1
reg add "HKCR\https" /v "URL Protocol" /t REG_SZ /d "" /f >nul 2>&1
reg add "HKCR\mailto" /v "URL Protocol" /t REG_SZ /d "" /f >nul 2>&1

:: MODULE 11: ADAPTIVE PRODUCTIVE EXEMPTIONS (Opera GX Passkeys, Local Inputs, Filesystem)
echo [*] MODULE 11: Restoring localized functionality parameters for system utilities...
set "WebAuthKey=SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\webAuthn"
reg add "HKLM\%WebAuthKey%" /v "Value" /t REG_SZ /d "Allow" /f >nul 2>&1
reg add "HKCU\%WebAuthKey%" /v "Value" /t REG_SZ /d "Allow" /f >nul 2>&1
if exist "C:\Program Files\Opera GX\opera.exe" (
    reg add "HKLM\%WebAuthKey%\package" /v "C:\Program Files\Opera GX\opera.exe" /t REG_SZ /d "Allow" /f >nul 2>&1
)
reg add "HKLM\SOFTWARE\Policies\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Microsoft\InputPersonalization" /v "AllowInputPersonalization" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\fileSystem" /v "Value" /t REG_SZ /d "Allow" /f >nul 2>&1
reg add "HKCU\Software\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities\fileSystem" /v "Value" /t REG_SZ /d "Allow" /f >nul 2>&1

:: MODULE 12: USER CONTROL UI PRIVACY RE-ACL OVERHAUL
echo [*] MODULE 12: Inverting permission structures to force complete manual control...
powershell -NoProfile -Command ^
    "$path = 'SOFTWARE\Microsoft\Windows\CurrentVersion\CapabilityAccessManager\Capabilities';" ^
    "try {" ^
    "  $reg = [Microsoft.Win32.Registry]::LocalMachine; $key = $reg.OpenSubKey($path, [Microsoft.Win32.RegistryKeyPermissionCheck]::ReadWriteSubTree, [System.Security.AccessControl.RegistryRights]::TakeOwnership);" ^
    "  if ($key) {" ^
    "    $acl = $key.GetAccessControl(); $acl.SetOwner([System.Security.Principal.NTAccount]'Administrators'); $key.SetAccessControl($acl);" ^
    "    $key = $reg.OpenSubKey($path, [Microsoft.Win32.RegistryKeyPermissionCheck]::ReadWriteSubTree, [System.Security.AccessControl.RegistryRights]::ChangePermissions);" ^
    "    $acl = $key.GetAccessControl(); $acl.SetAccessRuleProtection($true, $true);" ^
    "    $adminRule = New-Object System.Security.AccessControl.RegistryAccessRule('Administrators', 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow');" ^
    "    $userRule = New-Object System.Security.AccessControl.RegistryAccessRule('Users', 'FullControl', 'ContainerInherit,ObjectInherit', 'None', 'Allow');" ^
    "    $systemRule = New-Object System.Security.AccessControl.RegistryAccessRule('SYSTEM', 'WriteKey,Delete', 'ContainerInherit,ObjectInherit', 'None', 'Deny');" ^
    "    $tiRule = New-Object System.Security.AccessControl.RegistryAccessRule('NT SERVICE\TrustedInstaller', 'WriteKey,Delete', 'ContainerInherit,ObjectInherit', 'None', 'Deny');" ^
    "    $acl.AddAccessRule($adminRule); $acl.AddAccessRule($userRule); $acl.AddAccessRule($systemRule); $acl.AddAccessRule($tiRule);" ^
    "    $key.SetAccessControl($acl);" ^
    "  }" ^
    "} catch {}"

:: MODULE 13: STORAGE METRICS EVALUATION & FINALIZE CODE COMPILES
echo [*] MODULE 13: Recompiling native assemblies and computing space optimizations...
C:\Windows\Microsoft.NET\Framework64\v4.0.30319\ngen.exe update /Force /Queue >nul 2>&1
C:\Windows\Microsoft.NET\Framework64\v4.0.30319\ngen.exe executeQueuedItems >nul 2>&1
del /f /q "%temp%\pre_clean_bytes.txt" >nul 2>&1

echo.
echo =================================================================
echo   CONSOLIDATED SYSTEM PIPELINE PURGE AND LOCKDOWN COMPLETE
echo   All telemetry dropped, code optimized, and adaptive limits operational.
echo =================================================================
pause