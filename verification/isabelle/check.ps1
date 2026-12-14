# Check all Isabelle theories in this folder (or, with -NegativeControl, in negative_control) with Isabelle2026 on Windows.
# Isabelle2026 is expected in %USERPROFILE%\Isabelle2026; pass -IsabelleHome for another location.
param(
    [string]$IsabelleHome = (Join-Path $env:USERPROFILE 'Isabelle2026'),
    [switch]$NegativeControl
)
$env:HOME = "$env:HOMEDRIVE$env:HOMEPATH"
$env:PATH = "$IsabelleHome\bin;$env:PATH"
$env:LANG = "en_US.UTF-8"
$dir = if ($NegativeControl) { Join-Path $PSScriptRoot 'negative_control' } else { $PSScriptRoot }
$drive = $dir.Substring(0, 1).ToLower()
$cyg = "/cygdrive/$drive" + ($dir.Substring(2) -replace '\\', '/')
& "$IsabelleHome\contrib\cygwin\bin\bash.exe" --login -c "cd '$cyg' && isabelle build -v -c -D . 2>&1"
