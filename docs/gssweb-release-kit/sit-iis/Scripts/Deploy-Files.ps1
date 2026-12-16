#Requires -RunAsAdministrator
param(
    [Parameter(Mandatory)][string]$SourcePath,
    [Parameter(Mandatory)][string]$ApplicationPath,
    [Parameter(Mandatory)][string]$SiteName,
    [Parameter(Mandatory)][string]$AppPoolName,
    [string[]]$PreserveFiles = @('appsettings.SIT.json', 'appsettings.Production.json')
)
$ErrorActionPreference = 'Stop'
try {
    Import-Module WebAdministration
    if ((Get-WebsiteState -Name $SiteName).Value -ne 'Stopped' -or
        (Get-WebAppPoolState -Name $AppPoolName).Value -ne 'Stopped') {
        throw 'IIS website and application pool must be stopped before deployment.'
    }
    if (!(Test-Path -LiteralPath $SourcePath -PathType Container) -or
        !(Test-Path -LiteralPath $ApplicationPath -PathType Container)) {
        throw 'Source or target directory does not exist.'
    }

    $src = (Resolve-Path -LiteralPath $SourcePath).ProviderPath.TrimEnd('\')
    $dst = (Resolve-Path -LiteralPath $ApplicationPath).ProviderPath.TrimEnd('\')
    if ($src -eq $dst -or $src.StartsWith($dst + '\', [StringComparison]::OrdinalIgnoreCase) -or
        $dst.StartsWith($src + '\', [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Source and target paths must not overlap.'
    }
    if (!(Get-ChildItem -LiteralPath $src -File -Recurse | Select-Object -First 1)) {
        throw 'Artifact source directory is empty.'
    }

    $options = @('/E', '/COPY:DAT', '/DCOPY:DAT', '/R:3', '/W:2', '/XJ')
    if ($PreserveFiles.Count -gt 0) { $options += '/XF'; $options += $PreserveFiles }
    & robocopy.exe $src $dst @options
    if ($LASTEXITCODE -ge 8) { throw "Robocopy deployment failed with exit code $LASTEXITCODE." }
    Write-Output 'Application files deployed successfully.'
    exit 0
} catch {
    [Console]::Error.WriteLine($_.ToString())
    exit 1
}
