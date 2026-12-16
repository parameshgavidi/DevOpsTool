#Requires -RunAsAdministrator
param(
    [Parameter(Mandatory)][string]$SiteName,
    [Parameter(Mandatory)][string]$AppPoolName
)
$ErrorActionPreference = 'Stop'
try {
    Import-Module WebAdministration
    if ((Get-WebAppPoolState -Name $AppPoolName).Value -ne 'Started') { Start-WebAppPool -Name $AppPoolName }
    if ((Get-WebsiteState -Name $SiteName).Value -ne 'Started') { Start-Website -Name $SiteName }

    for ($i = 0; $i -lt 60; $i++) {
        if ((Get-WebsiteState -Name $SiteName).Value -eq 'Started' -and
            (Get-WebAppPoolState -Name $AppPoolName).Value -eq 'Started') {
            Write-Output 'IIS website and application pool started successfully.'
            exit 0
        }
        Start-Sleep -Seconds 1
    }
    throw 'Timed out waiting for IIS to start.'
} catch {
    [Console]::Error.WriteLine($_.ToString())
    exit 1
}
