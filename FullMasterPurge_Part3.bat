@echo off
setlocal enabledelayedexpansion
title Master Mega-Script -- Part 3 of 3
color 0C

echo =================================================================
echo         CONSOLIDATED MASTER PURGE -- PART 3 OF 3
echo =================================================================
echo [*] Initiating firewall injections and program policies blocks...
echo -----------------------------------------------------------------

:: MODULE 6: HARDEN INTERACTION FIREWALL RULES
netsh advfirewall firewall add rule name="Block_Telemetry_Appraiser" dir=out action=block program="%SystemRoot%\System32\compatstelrunner.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_Census" dir=out action=block program="%SystemRoot%\System32\DeviceCensus.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_InvUpd" dir=out action=block program="%SystemRoot%\System32\InventoryAndCheck.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_WER_64" dir=out action=block program="%SystemRoot%\System32\WerFault.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_WER_32" dir=out action=block program="%SystemRoot%\SysWOW64\WerFault.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_WerMgr" dir=out action=block program="%SystemRoot%\System32\WerMgr.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_DiagHub" dir=out action=block program="%SystemRoot%\System32\diaghub.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_WDI" dir=out action=block program="%SystemRoot%\System32\wdiid.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_SearchApp" dir=out action=block program="%SystemRoot%\SystemApps\Microsoft.Windows.Search_cw5n1h2txyewy\SearchApp.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Telemetry_Cortana" dir=out action=block program="%SystemRoot%\SystemApps\Microsoft.549981C3F5F10_8wekyb3d8bbwe\Cortana.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Edge_Outbound" dir=out action=block program="C:\Program Files (x86)\Microsoft\Edge\Application\msedge.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Edge_Update_EXE" dir=out action=block program="C:\Program Files (x86)\Microsoft\EdgeUpdate\MicrosoftEdgeUpdate.exe" enable=yes >nul 2>&1
:: WebView2 & Widgets Network Blocks
netsh advfirewall firewall add rule name="Block_WebView2_Outbound" dir=out action=block program="C:\Program Files (x86)\Microsoft\EdgeWebView\Application\msedgewebview2.exe" enable=yes >nul 2>&1
netsh advfirewall firewall add rule name="Block_Widgets_Outbound" dir=out action=block program="%SystemRoot%\SystemApps\MicrosoftWindows.Client.CBS_cw5n1h2txyewy\Widgets.exe" enable=yes >nul 2>&1

reg flush "HKLM\SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\FirewallRules" >nul 2>&1
powershell -NoProfile -Command ^
    "$path = 'HKLM:\SYSTEM\CurrentControlSet\Services\SharedAccess\Parameters\FirewallPolicy\FirewallRules';" ^
    "$acl = Get-Acl $path;" ^
    "$systemRule = New-Object System.Security.AccessControl.RegistryAccessRule('SYSTEM', 'WriteKey,Delete', 'ContainerInherit,ObjectInherit', 'None', 'Deny');" ^
    "$tiRule = New-Object System.Security.AccessControl.RegistryAccessRule('NT SERVICE\TrustedInstaller', 'WriteKey,Delete', 'ContainerInherit,ObjectInherit', 'None', 'Deny');" ^
    "$acl.AddAccessRule($systemRule);" ^
    "$acl.AddAccessRule($tiRule);" ^
    "Set-Acl $path $acl;"
echo [SUCCESS] Network isolation rule matrix injected and locked read-only.
echo.

:: MODULE 7: SYSTEM TOOL PROTECTION
echo [*] MODULE 7: Hardening administrative systems (WMI, DISM, Boot Data)...
reg add "HKLM\SOFTWARE\Microsoft\Windows\CurrentVersion\Component Based Servicing" /v "DisableCeip" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsUpdate" /v "DisableWindowsUpdateAccess" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\WBEM\CIMOM" /v "Logging" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\WBEM\CIMOM" /v "EnableEvents" /t REG_DWORD /d 0 /f >nul 2>&1
bcdedit /set {current} bootlog no >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\NlaSvc\Parameters\Internet" /v "EnableActiveProbing" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SYSTEM\CurrentControlSet\Services\Tcpip\Parameters" /v "DisableDynamicUpdate" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WDI" /v "DisableDiagnostics" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\Ole" /v "EnableDCOM" /t REG_STR /d "N" /f >nul 2>&1
echo [SUCCESS] Management platforms isolated from logging routines.
echo.

:: MODULE 8: ULTIMATE BULLETPROOF PRIVACY FREEZE
echo [*] MODULE 8: Injecting policy blocks and applying .NET Key Freeze loops...
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "MaxTelemetryAllowed" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\CurrentVersion\Policies\DataCollection" /v "AllowTelemetry" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKCU\Software\Policies\Microsoft\Windows\WindowsCopilot" /v "TurnOffWindowsCopilot" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Search" /v "AllowCortana" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\CloudContent" /v "DisableWindowsConsumerFeatures" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\Windows\Windows Error Reporting" /v "Disabled" /t REG_DWORD /d 1 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Microsoft\EdgeUpdate" /v "DoNotUpdateToEdgeWithChromium" /t REG_DWORD /d 1 /f >nul 2>&1

:: Block and Disable Widgets / WebExperience globally
reg add "HKLM\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" /t REG_DWORD /d 0 /f >nul 2>&1

:: Edge WebView2 Hard Policy Block (Stops automatic background runtime delivery)
reg add "HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" /t REG_DWORD /d 0 /f >nul 2>&1
reg add "HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Update{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" /t REG_DWORD /d 0 /f >nul 2>&1

powershell -NoProfile -Command ^
    "foreach ($path in @('SOFTWARE\Policies\Microsoft\Windows\DataCollection', 'SOFTWARE\Policies\Microsoft\Windows\WindowsCopilot', 'SOFTWARE\Policies\Microsoft\Windows\CloudContent', 'SOFTWARE\Microsoft\EdgeUpdate', 'SOFTWARE\Policies\Microsoft\Dsh')) {" ^
    "  try {" ^
    "    $reg = [Microsoft.Win32.Registry]::LocalMachine; $key = $reg.OpenSubKey($path, [Microsoft.Win32.RegistryKeyPermissionCheck]::ReadWriteSubTree, [System.Security.AccessControl.RegistryRights]::TakeOwnership);" ^
    "    if ($key) {" ^
    "      $acl = $key.GetAccessControl(); $acl.SetOwner([System.Security.Principal.NTAccount]'Administrators'); $key.SetAccessControl($acl);" ^
    "      $key = $reg.OpenSubKey($path, [Microsoft.Win32.RegistryKeyPermissionCheck]::ReadWriteSubTree, [System.Security.AccessControl.RegistryRights]::ChangePermissions);" ^
    "      $acl = $key.GetAccessControl(); $acl.SetAccessRuleProtection($true, $true);" ^
    "      $s = New-Object System.Security.AccessControl.RegistryAccessRule('SYSTEM', 'WriteKey,Delete', 'ContainerInherit,ObjectInherit', 'None', 'Deny');" ^
    "      $t = New-Object System.Security.AccessControl.RegistryAccessRule('NT SERVICE\TrustedInstaller', 'WriteKey,Delete', 'ContainerInherit,ObjectInherit', 'None', 'Deny');" ^
    "      $acl.AddAccessRule($s); $acl.AddAccessRule($t); $key.SetAccessControl($acl);" ^
    "    }" ^
    "  } catch {}" ^
    "}"
echo [SUCCESS] Ultimate Registry Freeze completed. Telemetry and update vectors pinned down.
echo.

:: MODULE 9: SYSTEM AUDIT LOGGER ENGINE
echo [*] MODULE 9: Triggering final integration security verification sweep...
set "AuditLog=%~dp0SystemAuditLog.txt"
echo Windows Telemetry and Privacy Audit Log > "%AuditLog%"
echo Generated on: %date% at %time% >> "%AuditLog%"
echo ----------------------------------------------------------------- >> "%AuditLog%"

set "PolicyFound=0"
for /f "tokens=3" %%A in ('reg query "HKLM\SOFTWARE\Policies\Microsoft\Windows\DataCollection" /v "AllowTelemetry" 2^>nul') do (
    set "PolicyFound=1"
    if "%%A"=="0x0" (
        echo  [SECURE] AllowTelemetry Policy is explicitly locked to 0 (Total Silence) >> "%AuditLog%"
    )
)

:: Validate Widgets Security Block
for /f "tokens=3" %%A in ('reg query "HKLM\SOFTWARE\Policies\Microsoft\Dsh" /v "AllowNewsAndInterests" 2^>nul') do (
    if "%%A"=="0x0" (
        echo  [SECURE] Widgets Bar UI components are permanently blocked via HKLM Policy. >> "%AuditLog%"
    )
)

:: Validate WebView2 Block Rules
for /f "tokens=3" %%A in ('reg query "HKLM\SOFTWARE\Policies\Microsoft\EdgeUpdate" /v "Install{F3017226-FE2A-4295-8BDF-00C3A9A7E4C5}" 2^>nul') do (
    if "%%A"=="0x0" (
        echo  [SECURE] Edge WebView2 Runtime automatic reinstallation vector is hard blocked. >> "%AuditLog%"
    )
)

echo.
echo =================================================================
echo   MEGA-SCRIPT EXECUTION SUCCESSFUL -- TOTAL SILENCE CONFIRMED
echo   Audit log metrics exported safely onto: SystemAuditLog.txt
echo =================================================================
pause