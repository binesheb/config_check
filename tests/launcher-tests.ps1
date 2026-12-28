$ErrorActionPreference='Stop'
$Root=Split-Path -Parent $PSScriptRoot
foreach($Name in 'irm.ps1','SurfaceBook3Check.ps1'){
 $Tokens=$null; $Errors=$null
 [void][System.Management.Automation.Language.Parser]::ParseFile((Join-Path $Root $Name),[ref]$Tokens,[ref]$Errors)
 if($Errors.Count){throw "Parser errors in $Name : $Errors"}
}
$Temp=Join-Path ([IO.Path]::GetTempPath()) ("config check test "+[guid]::NewGuid())
New-Item -ItemType Directory -Path $Temp | Out-Null
try {
 Copy-Item -LiteralPath (Join-Path $Root 'irm.ps1') -Destination $Temp
 $Launcher=Join-Path $Temp 'irm.ps1'
 $Fixture=Join-Path $Temp 'SurfaceBook3Check.ps1'
 $Out=Join-Path $Temp 'output folder'
 @'
param([decimal]$AskingPrice,[switch]$Quick,[string]$OutputDirectory)
New-Item -ItemType Directory -Path $OutputDirectory -Force | Out-Null
[pscustomobject]@{Price=$AskingPrice;Quick=$Quick.IsPresent;OutputDirectory=$OutputDirectory} |
 ConvertTo-Json | Set-Content -LiteralPath (Join-Path $OutputDirectory 'marker.json')
'@ | Set-Content -LiteralPath $Fixture -Encoding UTF8
 $Digest=(Get-FileHash -LiteralPath $Fixture -Algorithm SHA256).Hash
 $Marker=Join-Path $Out 'marker.json'
 $PowerShell=Join-Path $PSHOME 'powershell.exe'
 & $PowerShell -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -File $Launcher -OutputDirectory $Out
 if($LASTEXITCODE -eq 0 -or (Test-Path -LiteralPath $Marker)){throw 'Missing digest unexpectedly executed'}
 & $PowerShell -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -File $Launcher -ExpectedSha256 ('0'*64) -OutputDirectory $Out
 if($LASTEXITCODE -eq 0 -or (Test-Path -LiteralPath $Marker)){throw 'Wrong digest unexpectedly executed'}
 & $PowerShell -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -File $Launcher -ExpectedSha256 $Digest -OutputDirectory $Out -Quick -AskingPrice 1234
 if($LASTEXITCODE -ne 0 -or -not (Test-Path -LiteralPath $Marker)){throw 'Verified fixture did not execute'}
 $Result=Get-Content -LiteralPath $Marker -Raw | ConvertFrom-Json
 if($Result.Price -ne 1234 -or -not $Result.Quick -or $Result.OutputDirectory -ne $Out){throw 'Arguments were not forwarded exactly'}
 Remove-Item -LiteralPath $Marker
 Add-Content -LiteralPath $Fixture -Value '# Tampered fixture'
 & $PowerShell -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -File $Launcher -ExpectedSha256 $Digest -OutputDirectory $Out
 if($LASTEXITCODE -eq 0 -or (Test-Path -LiteralPath $Marker)){throw 'Tampered fixture unexpectedly executed'}
 Remove-Item -LiteralPath $Fixture
 & $PowerShell -NoProfile -NonInteractive -ExecutionPolicy RemoteSigned -File $Launcher -ExpectedSha256 $Digest -OutputDirectory $Out
 if($LASTEXITCODE -eq 0 -or (Test-Path -LiteralPath $Marker)){throw 'Missing fixture unexpectedly executed'}
 Write-Host 'PASS: local launcher parser, missing/wrong digest, verified args, tamper and missing fixture'
}
finally {
 Remove-Item -LiteralPath $Temp -Recurse -Force
}

exit 0
