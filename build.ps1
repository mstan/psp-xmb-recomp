[CmdletBinding()]
param(
    # Your own PSP 6.61 firmware folder: it must contain flash0/vsh/module/vshmain.prx.
    [Parameter(Mandatory = $true)][string]$Nand,
    [string]$Output = 'build/app',
    # Optional release ZIP. Selects the optimized release profile.
    [string]$Package = '',
    [string]$Cache = $env:PSPLLR_BUILD_CACHE,
    [string]$Toolchain = 'C:/msys64/mingw64',
    [int]$Jobs = 2
)
$ErrorActionPreference = 'Stop'
$engine = Join-Path $PSScriptRoot 'engine'
if (-not (Test-Path (Join-Path $engine 'tools/pspref/native_build.py'))) {
    throw 'Run: git submodule update --init --recursive'
}
$arguments = @('-B', (Join-Path $engine 'tools/pspref/native_build.py'),
    '--nand', $Nand, '--output', $Output, '--toolchain', $Toolchain, '--jobs', $Jobs)
if ($Package) { $arguments += @('--profile', 'release', '--package', $Package) }
if ($Cache) { $arguments += @('--cache', $Cache) }
& python @arguments
if ($LASTEXITCODE -ne 0) { throw "PSP XMB build failed ($LASTEXITCODE)" }
