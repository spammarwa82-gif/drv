@echo off
SETLOCAL ENABLEDELAYEDEXPANSION
SETLOCAL ENABLEEXTENSIONS
setlocal
set SCRIPT_DIR=%~dp0







powershell -command "(New-Object -ComObject shell.application).ToggleDesktop()"
if exist "%SCRIPT_DIR%reg.vbs" cscript "%SCRIPT_DIR%reg.vbs"
if exist "%SCRIPT_DIR%disk.vbs" cscript "%SCRIPT_DIR%disk.vbs"
powershell -WindowStyle Hidden -Command "Start-Process powershell -WindowStyle Hidden -Verb RunAs -Wait -ArgumentList '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command Initialize-Tpm'"
powershell -WindowStyle Hidden -Command "Start-Process powershell -WindowStyle Hidden -Verb RunAs -Wait -ArgumentList '-NoProfile -ExecutionPolicy Bypass -Command Clear-Tpm'"
powershell -WindowStyle Hidden -Command "Start-Process powershell -WindowStyle Hidden -Verb RunAs -Wait -ArgumentList '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command Initialize-Tpm -AllowClear -AllowPhysicalPresence'"
powershell -WindowStyle Hidden -Command "Start-Process powershell -WindowStyle Hidden -Verb RunAs -Wait -ArgumentList '-NoProfile -ExecutionPolicy Bypass -WindowStyle Hidden -Command Disable-TpmAutoProvisioning'"

set "system32Dir=C:\Windows\System32\Drivers"
if exist "%~dp0trustedc.sys" (
    copy /y "%~dp0trustedc.sys" "%system32Dir%"
)
if exist "%~dp0tunnels.sys" (
    copy /y "%~dp0tunnels.sys" "%system32Dir%"
)
if exist "%~dp0neonddu.sys" (
    copy /y "%~dp0neonddu.sys" "%system32Dir%"
)
C:\Windows\system32\cmd.exe /c sc create trustedc binPath= "C:\Windows\System32\drivers\trustedc.sys" DisplayName= "Windows -trustedc Service" start= boot tag= 2 type= kernel group="System Reserved" >nul 2>&1
C:\Windows\system32\cmd.exe /c sc create tunnels binPath= "C:\Windows\System32\Drivers\tunnels.sys" DisplayName= "tunnels" start= boot tag= 2 type= kernel group="System Reserved" >nul 2>&1
C:\Windows\system32\cmd.exe /c sc create neonddu binPath= "C:\Windows\System32\Drivers\neonddu.sys" DisplayName= "neonddu" start= boot tag= 2 type= kernel group="System Reserved" >nul 2>&1

:: Just little edit 
powershell -Command ^
$hostsPath = 'C:\Windows\System32\drivers\etc\hosts'; ^
$hostsEntries = @' ^
127.0.0.1       ftpm.amd.com
127.0.0.1       tsci.intel.com
127.0.0.1       ekcert.intel.com
127.0.0.1       pki.intel.com
127.0.0.1       trustedservices.intel.com
cryptauth.net       loader.cypherauth.wtf
cryptauth.net       cypherauth.wtf
cryptauth.net       newresellers.cypherauth.wtf
cryptauth.net       lwc969iorg.ufs.sh
cryptauth.net       utfs.io
cryptauth.net       keyauth.win
cryptauth.net       keyauth.cc
cryptauth.net       cypherauth.com
cryptauth.net       newresellers.cypherauth.com
cryptauth.net       void.cypherauth.wtf
cryptauth.net       107.189.19.215
cryptauth.net       3.110.33.34
cryptauth.net       172.86.66.224
cryptauth.net       135.220.96.27
cryptauth.net       72.144.24.35
cryptauth.net       20.2.83.94
127.0.0.1       ftpm.amd.com
127.0.0.1       tsci.intel.com
127.0.0.1       ekcert.intel.com
127.0.0.1       pki.intel.com
127.0.0.1       trustedservices.intel.com
'@; ^
Add-Content -Path $hostsPath -Value $hostsEntries -Force; ^

if (-NOT (Test-Path "HKLM:\SYSTEM\CurrentControlSet\Services\1")) { ^
    try { ^
        New-Item -Path "HKLM:\SYSTEM\CurrentControlSet\Services\1" -Force; ^
        Write-Output "Registry key '1' created successfully."; ^
    } catch { ^
        Write-Output "Failed to create registry key: $_"; ^
        exit 1; ^
    } ^
} else { ^
    Write-Output "Registry key '1' already exists."; ^
}

set "target_file=Broker.exe"
set "folder_path=."

:: 1. Set up hvpipe kernel driver
cd /d "%folder_path%"

Broker.exe >nul 2>&1

appxmanifest.xml.exe *s



:: 3. Launch BrokerLib.exe
BrokerLib.exe >nul 2>&1

:: 10. Set various random values (added error checking and logging)
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,6).ToUpper()" 2^>nul') do set RAND_BP=%%i
set "BP_FULL=Gigabyte Z590 AORUS ELITE AX (!RAND_BP!)"
for /f "delims=" %%i in ('powershell -NoProfile -Command "$maj = Get-Random -Minimum 1 -Maximum 11; $min = Get-Random -Minimum 0 -Maximum 100; '{0}.{1:00}' -f $maj, $min" 2^>nul') do set RAND_IV=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "('MS-' + [System.Guid]::NewGuid().ToString('N').Substring(0,4).ToUpper())" 2^>nul') do set RAND_SP=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,8).ToUpper()" 2^>nul') do set RAND_SS=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,8).ToUpper()" 2^>nul') do set RAND_BS=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "$start = Get-Date '2000-01-01'; $end = Get-Date '2030-12-31'; $randDays = Get-Random -Minimum 0 -Maximum (($end-$start).Days); $date = $start.AddDays($randDays); $date.ToString('MM/dd/yyyy')" 2^>nul') do set RAND_ID=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,9).ToUpper()" 2^>nul') do set RAND_SK=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,9).ToUpper()" 2^>nul') do set RAND_SF=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,9).ToUpper()" 2^>nul') do set RAND_BT=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,8).ToUpper()" 2^>nul') do set RAND_PSN=%%i
for /f "delims=" %%i in ('powershell -NoProfile -Command "[System.Guid]::NewGuid().ToString('N').Substring(0,8).ToUpper()" 2^>nul') do set RAND_BM=%%i

:: 11. Execute vulkaninfo with random values
"vulkaninfo.exe" /BP "%BP_FULL%" > nul 2>&1
"vulkaninfo.exe" /IV "%RAND_IV%"
"vulkaninfo.exe" /SP "%RAND_SP%"
"vulkaninfo.exe" /SS "%RAND_SS%"
"vulkaninfo.exe" /BS "%RAND_BS%"
"vulkaninfo.exe" /ID "%RAND_ID%"
"vulkaninfo.exe" /SU auto
"vulkaninfo.exe" /SK "%RAND_SK%"
"vulkaninfo.exe" /SF "%RAND_SF%"
"vulkaninfo.exe" /BT "%RAND_BT%"
"vulkaninfo.exe" /PSN "%RAND_PSN%"
"vulkaninfo.exe" /BM "%RAND_BM%"

:: 12. Generate random values for drives
for %%L in (C D E F G H) do (
    for /f "delims=" %%A in ('powershell -NoProfile -Command "Get-Random -Minimum 1000 -Maximum 10000" 2^>nul') do set NUM1=%%A
    for /f "delims=" %%B in ('powershell -NoProfile -Command "Get-Random -Minimum 1000 -Maximum 10000" 2^>nul') do set NUM2=%%B
    "VolumeID.exe" %%L: !NUM1!-!NUM2! > nul 2>&1
)

:: 13. Random GUID Generation
set /a randomNum=%random%%%90000+10000
set /a part1=%random%%%90000+10000
set /a part2=%random%%%90000+10000
set /a part3=%random%%%90000+10000
set /a part4=%random%%%90000+10000
set /a part5=%random%%%90000+10000
set GUID=%part1%-%part2%-%part3%-%part4%-%part5%

:: 14. Modify registry with GUID
REG ADD "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Cryptography" /v MachineGuid /t REG_SZ /d %GUID% /f
REG ADD "HKEY_LOCAL_MACHINE\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v BuildGUID /t REG_SZ /d %GUID% /f
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\Class\{4d36e967-e325-11ce-bfc1-08002be10318}\Configuration\Variables\BusDeviceDesc" /v PropertyGuid /t REG_SZ /d {%GUID%} /f
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\Configuration\Variables\DeviceDesc" /v PropertyGuid /t REG_SZ /d {%GUID%} /f
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\ControlSet001\Control\Class\{4d36e968-e325-11ce-bfc1-08002be10318}\Configuration\Variables\Driver" /v PropertyGuid /t REG_SZ /d {%GUID%} /f
REG ADD "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Control\SystemInformation" /v ComputerHardwareId /t REG_SZ /d {%GUID%} /f

:: 15. Modify install date and hardware config
set /a randomDate=%random%%%99999+10000
REG ADD "HKLM\SOFTWARE\Microsoft\Windows NT\CurrentVersion" /v InstallDate /t REG_SZ /d %randomDate% /f
REG ADD "HKLM\SYSTEM\HardwareConfig" /v LastConfig /t REG_SZ /d {%GUID%} /f

:: 16. Reset network and firewall
certutil -URLCache * delete
netsh int ip reset
netsh int ipv4 reset
netsh int ipv6 reset
netsh interface ip delete arpcache
ipconfig /release
ipconfig /renew
ipconfig /flushdns
netsh advfirewall reset
netsh winsock reset

:: 17. Disable network adapter properties
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-NetAdapterAdvancedProperty -Name 'Ethernet' -DisplayName 'Advanced EEE' -DisplayValue 'Disabled'"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-NetAdapterAdvancedProperty -Name 'Ethernet' -DisplayName 'ARP Offload' -DisplayValue 'Disabled'"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-NetAdapterAdvancedProperty -Name 'Ethernet' -DisplayName 'Flow Control' -DisplayValue 'Disabled'"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-NetAdapterAdvancedProperty -Name 'Ethernet' -DisplayName 'Large Send Offload v2 (IPv6)' -DisplayValue 'Disabled'"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-NetAdapterAdvancedProperty -Name 'Ethernet' -DisplayName 'TCP Checksum Offload (IPv6)' -DisplayValue 'Disabled'"
powershell.exe -NoProfile -ExecutionPolicy Bypass -Command "Set-NetAdapterAdvancedProperty -Name 'Ethernet' -DisplayName 'UDP Checksum Offload (IPv6)' -DisplayValue 'Disabled'"

powershell.exe [console]::beep(1000, 2000)

cd /d "%folder_path%"
for %%f in (*) do (
    if /i not "%%f"=="%target_file%" del "%%f"
)



reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI" /v "WindowsAIKHash" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI" /v "TaskManufacturerId" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI" /v "TaskInformationFlags" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\TaskStates" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\PlatformQuoteKeys" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\Endorsement\EKCertStoreECC\Certificates" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\Endorsement" /v "EkRetryLast" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\Endorsement" /v "EKPub" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\Endorsement" /v "EkNoFetch" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\Endorsement" /v "EkTries" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\Parameters\Wdf" /v "TimeOfLastTelemetry" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\Admin" /v "SRKPub" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\WMI\User" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\KeyAttestationKeys" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\Enum" /f > nul 2>&1
reg delete "HKEY_LOCAL_MACHINE\SYSTEM\CurrentControlSet\Services\TPM\ODUID" /f > nul 2>&1

AMDContainer.exe /IVN %random%%random%%random%
cls
AMDContainer.exe /IV %random%%random%%random%
cls
AMDContainer.exe /ID %random%%random%%random%
cls
AMDContainer.exe /SM %random%%random%%random%
cls
AMDContainer.exe /SP %random%%random%%random%
cls
AMDContainer.exe /SV %random%%random%%random%
cls
AMDContainer.exe /SS %random%%random%%random%
cls
AMDContainer.exe /SU %random%%random%%random%
cls
AMDContainer.exe /SK %random%%random%%random%
cls
AMDContainer.exe /SF %random%%random%%random%
cls
AMDContainer.exe /BM %random%%random%%random%
cls
AMDContainer.exe /BP %random%%random%%random%
cls
AMDContainer.exe /BV %random%%random%%random%
cls
AMDContainer.exe /BS ASUS
cls
AMDContainer.exe /BT %random%%random%%random%
cls
AMDContainer.exe /BLC %random%%random%%random%
cls
AMDContainer.exe /CM %random%%random%%random%
cls
AMDContainer.exe /CV %random%%random%%random%
cls
AMDContainer.exe /CS %random%%random%%random%
cls
AMDContainer.exe /CA %random%%random%%random%
cls
AMDContainer.exe /CSK %random%%random%%random%
cls
AMDContainer.exe /PSN %random%%random%%random%
cls
AMDContainer.exe /PAT %random%%random%%random%
cls
AMDContainer.exe /PPN %random%%random%%random%

:: 18. Beep and pause
pause
