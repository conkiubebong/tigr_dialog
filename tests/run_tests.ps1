# Build and run the tigr_dialog tests (Windows x64).
#   powershell -NoProfile -ExecutionPolicy Bypass -File tests\run_tests.ps1 [-Compiler daomai.exe] [-Out out]
param(
    [string]$Compiler = $(if ($env:DAOMAI) { $env:DAOMAI } else { 'daomai' }),
    [string]$Out = ''
)
$ErrorActionPreference = 'Stop'
$root = (Resolve-Path (Join-Path $PSScriptRoot '..')).Path
if ($Out -eq '') { $Out = Join-Path $root 'out' }
New-Item -ItemType Directory -Force $Out | Out-Null
Set-Location $root

# Resolve modules: tigr_win32 must be installed or available via --path.
# If the caller has run `daomai install tigr_win32` in this directory the
# modules/ folder is already present; otherwise fall back to the sibling repo.
$win32Path = ''
if (-not (Test-Path (Join-Path $root 'modules\win32'))) {
    $candidate = Join-Path (Split-Path -Parent $root) 'tigr_win32'
    if (-not (Test-Path $candidate)) { $candidate = 'e:\github\tigr_win32' }
    if (Test-Path $candidate) {
        $win32Path = "--path $candidate"
    }
}

$testExe = Join-Path $Out 'test_dialog.exe'
$buildArgs = @('build', 'tests/test_dialog.tg', '--release', '--path', $root)
if ($win32Path -ne '') {
    $buildArgs += '--path'
    $buildArgs += $win32Path.Replace('--path ', '')
}
$buildArgs += '-o'
$buildArgs += $testExe

Write-Host "Building test_dialog..."
& $Compiler @buildArgs
if ($LASTEXITCODE -ne 0) { Write-Host "build failed"; exit 1 }

Write-Host "Running test_dialog..."
& $testExe
exit $LASTEXITCODE
