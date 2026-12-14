@echo off
REM Stamp deploy_manifest.json from deploy_manifest.json.template.
REM VERSION = Artifactory folder (example: 1.0-SNAPSHOT).
REM Or set RELEASE=1.0 (CLASSIC6) — this adds -SNAPSHOT.
REM No secrets. Do not upload deploy-request-sit.json.

if "%VERSION%"=="" (
  if not "%RELEASE%"=="" set "VERSION=%RELEASE%-SNAPSHOT"
)
if "%VERSION%"=="" (
  echo ERROR: set VERSION=1.0-SNAPSHOT  or  RELEASE=1.0
  exit /b 1
)

set "HERE=%~dp0"
set "TPL=%HERE%deploy_manifest.json.template"
if not exist "%TPL%" (
  echo ERROR: missing template %TPL%
  exit /b 1
)

powershell -NoProfile -Command ^
  "$v = $env:VERSION; if (-not $v) { throw 'VERSION empty' }; $tpl = Get-Content -Raw -LiteralPath $env:TPL; $out = $tpl.Replace('__VERSION__', $v); $dest = Join-Path (Get-Location) 'deploy_manifest.json'; $utf8 = New-Object System.Text.UTF8Encoding $false; [System.IO.File]::WriteAllText($dest, $out, $utf8); Write-Host ('STAMP_OK deploy_manifest.json VERSION=' + $v)"
if errorlevel 1 exit /b 1

echo Upload:
echo jf rt upload deploy_manifest.json eir-1369-snapshot/gov/usps/eir1369/deploy_manifest/%VERSION%/deploy_manifest-%VERSION%.json
