#Requires -RunAsAdministrator
param(
    [Parameter(Mandatory)][string]$SiteName,
    [Parameter(Mandatory)][string]$AppPoolName,
    [Parameter(Mandatory)][uri]$HealthUrl,
    [int]$MaxAttempts = 12,
    [int]$RetrySeconds = 5
)
$ErrorActionPreference = 'Stop'
try {
    Import-Module WebAdministration
    for ($i = 1; $i -le $MaxAttempts; $i++) {
        try {
            if ((Get-WebsiteState -Name $SiteName).Value -ne 'Started') { throw 'IIS website is not started.' }
            if ((Get-WebAppPoolState -Name $AppPoolName).Value -ne 'Started') { throw 'IIS application pool is not started.' }
            $response = Invoke-WebRequest -Uri $HealthUrl -UseBasicParsing -TimeoutSec 15
            if ([int]$response.StatusCode -ne 200) { throw "Unexpected HTTP status: $($response.StatusCode)" }
            Write-Output 'Deployment validation passed: IIS is started and health endpoint returned HTTP 200.'
            exit 0
        } catch {
            Write-Warning "Validation attempt ${i}/${MaxAttempts} failed: $($_.Exception.Message)"
            if ($i -lt $MaxAttempts) { Start-Sleep -Seconds $RetrySeconds }
        }
    }
    throw 'Deployment health validation failed after all retries.'
} catch {
    [Console]::Error.WriteLine($_.ToString())
    exit 1
}
