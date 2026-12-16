param(
    [Parameter(Mandatory)][string]$ApplicationPath,
    [Parameter(Mandatory)][string]$BackupPath
)
$ErrorActionPreference = 'Stop'
try {
    if (!(Test-Path -LiteralPath $ApplicationPath -PathType Container)) {
        throw "Application path not found: $ApplicationPath"
    }
    $src = (Resolve-Path -LiteralPath $ApplicationPath).ProviderPath.TrimEnd('\')
    $dst = [IO.Path]::GetFullPath($BackupPath).TrimEnd('\')

    if (Test-Path -LiteralPath $dst) { throw "Backup path already exists; refusing to overwrite: $dst" }
    if ($src -eq $dst -or $dst.StartsWith($src + '\', [StringComparison]::OrdinalIgnoreCase) -or
        $src.StartsWith($dst + '\', [StringComparison]::OrdinalIgnoreCase)) {
        throw 'Application and backup paths must not overlap.'
    }

    New-Item -ItemType Directory -Path $dst -Force | Out-Null
    & robocopy.exe $src $dst /E /COPY:DAT /DCOPY:DAT /R:3 /W:2 /XJ
    if ($LASTEXITCODE -ge 8) { throw "Robocopy backup failed with exit code $LASTEXITCODE." }
    Write-Output "Backup completed: $dst"
    exit 0
} catch {
    [Console]::Error.WriteLine($_.ToString())
    exit 1
}
