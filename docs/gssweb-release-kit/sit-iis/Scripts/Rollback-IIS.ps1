#Requires -RunAsAdministrator
[CmdletBinding()]
param(
    [Parameter(Mandatory)][string]$BackupPath,
    [Parameter(Mandatory)][string]$ApplicationPath,
    [Parameter(Mandatory)][string]$SiteName,
    [Parameter(Mandatory)][string]$AppPoolName
)
$ErrorActionPreference = 'Stop'
try {
    Import-Module WebAdministration

    if (!(Test-Path -LiteralPath $BackupPath -PathType Container)) {
        throw "Backup directory not found: $BackupPath"
    }
    if (!(Test-Path -LiteralPath $ApplicationPath -PathType Container)) {
        throw "Application directory not found: $ApplicationPath"
    }
    if (!(Test-Path "IIS:\Sites\$SiteName") -or !(Test-Path "IIS:\AppPools\$AppPoolName")) {
        throw 'IIS website or application pool not found.'
    }

    $backup = (Resolve-Path -LiteralPath $BackupPath).ProviderPath.TrimEnd('\')
    $target = (Resolve-Path -LiteralPath $ApplicationPath).ProviderPath.TrimEnd('\')
    if ($backup -eq $target -or $backup.StartsWith($target + '\', [StringComparison]::OrdinalIgnoreCase) -or
        $target.StartsWith($backup + '\', [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Backup and application paths must not overlap.'
    }

    if ((Get-WebsiteState -Name $SiteName).Value -ne 'Stopped') { Stop-Website -Name $SiteName }
    if ((Get-WebAppPoolState -Name $AppPoolName).Value -ne 'Stopped') { Stop-WebAppPool -Name $AppPoolName }

    $stopped = $false
    for ($i = 0; $i -lt 60; $i++) {
        if ((Get-WebsiteState -Name $SiteName).Value -eq 'Stopped' -and
            (Get-WebAppPoolState -Name $AppPoolName).Value -eq 'Stopped') {
            $stopped = $true
            break
        }
        Start-Sleep -Seconds 1
    }
    if (-not $stopped) { throw 'Timed out waiting for IIS to stop before rollback.' }

    # /MIR restores the target to match the backup, including removing newly deployed files.
    & robocopy.exe $backup $target /MIR /COPY:DAT /DCOPY:DAT /R:3 /W:2 /XJ
    if ($LASTEXITCODE -ge 8) { throw "Robocopy rollback failed with exit code $LASTEXITCODE." }

    Start-WebAppPool -Name $AppPoolName
    Start-Website -Name $SiteName

    $started = $false
    for ($i = 0; $i -lt 60; $i++) {
        if ((Get-WebsiteState -Name $SiteName).Value -eq 'Started' -and
            (Get-WebAppPoolState -Name $AppPoolName).Value -eq 'Started') {
            $started = $true
            break
        }
        Start-Sleep -Seconds 1
    }
    if (-not $started) { throw 'Rollback restored files, but IIS did not return to Started state.' }

    Write-Output 'Rollback completed: backup restored and IIS started.'
    exit 0
} catch {
    [Console]::Error.WriteLine($_.ToString())
    exit 1
}
