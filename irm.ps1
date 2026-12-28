[CmdletBinding()]
param(
 [decimal]$AskingPrice=0,
 [switch]$Quick,
 [string]$OutputDirectory="$env:USERPROFILE\Desktop\SurfaceBook3-Diagnostic",
 [string]$ExpectedSha256
)
$ErrorActionPreference='Stop'
try {
 if([string]::IsNullOrWhiteSpace($PSScriptRoot)){
  throw 'Remote or pasted execution is disabled. Use a reviewed local checkout.'
 }
 if($ExpectedSha256 -notmatch '\A[0-9A-Fa-f]{64}\z'){
  throw 'Supply an independently authenticated SHA-256 digest for the reviewed local diagnostic.'
 }
 $scriptPath=Join-Path $PSScriptRoot 'SurfaceBook3Check.ps1'
 if(-not (Test-Path -LiteralPath $scriptPath -PathType Leaf)){
  throw 'The local reviewed SurfaceBook3Check.ps1 file is missing.'
 }
 $item=Get-Item -LiteralPath $scriptPath
 if(($item.Attributes -band [IO.FileAttributes]::ReparsePoint) -ne 0){
  throw 'Refusing to execute a diagnostic through a reparse point.'
 }
 $actual=(Get-FileHash -LiteralPath $scriptPath -Algorithm SHA256).Hash
 if($actual -ine $ExpectedSha256){
  throw 'Diagnostic SHA-256 does not match the independently authenticated digest.'
 }
 Write-Host 'Verified local diagnostic. Running with the current user privileges.'
 Write-Host 'No automatic download, elevation or execution-policy override is performed.'
 $arguments=@{AskingPrice=$AskingPrice;Quick=$Quick;OutputDirectory=$OutputDirectory}
 & $scriptPath @arguments
 if(-not $?){throw 'The diagnostic reported a PowerShell invocation error.'}
 exit 0
}
catch {
 Write-Host "ERROR: $($_.Exception.Message)" -ForegroundColor Red
 Write-Host 'The diagnostic did not complete.' -ForegroundColor Red
 exit 1
}
