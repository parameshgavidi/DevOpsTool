#Requires -RunAsAdministrator
param(
    [Parameter(Mandatory)][string]$SiteName,
    [Parameter(Mandatory)][string]$AppPoolName
)
$ErrorActionPreference = 'Stop'
try {
    Import-Module WebAdministration
    if (!(Test-Path "IIS:\Sites\$SiteName") -or !(Test-Path "IIS:\AppPools\$AppPoolName")) {
        throw "IIS website or application pool not found."
    }
    if ((Get-WebsiteState -Name $SiteName).Value -ne 'Stopped') { Stop-Website -Name $SiteName }
    if ((Get-WebAppPoolState -Name $AppPoolName).Value -ne 'Stopped') { Stop-WebAppPool -Name $AppPoolName }

    for ($i = 0; $i -lt 60; $i++) {
        if ((Get-WebsiteState -Name $SiteName).Value -eq 'Stopped' -and
            (Get-WebAppPoolState -Name $AppPoolName).Value -eq 'Stopped') {
            Write-Output 'IIS website and application pool stopped successfully.'
            exit 0
        }
        Start-Sleep -Seconds 1
    }
    throw 'Timed out waiting for IIS to stop.'
} catch {
    [Console]::Error.WriteLine($_.ToString())
    exit 1
}
