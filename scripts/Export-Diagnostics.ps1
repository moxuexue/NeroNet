# Write a diagnostic package (zip) beside start.bat for an issue report. diagnostics.bat runs this
# script. Nothing is sent anywhere; secrets and message texts are left out, numbers are masked.
param([string]$HomeDirectory,[string]$NodePath)
$ErrorActionPreference='Stop'
$main={
 $root=Split-Path -Parent $PSScriptRoot
 . (Join-Path $PSScriptRoot 'Resolve-NeroNetNode.ps1')
 $NodePath=Resolve-NeroNetNode $root $NodePath
 if(!$HomeDirectory){$HomeDirectory=Join-Path $root 'data'}
 if(!(Test-Path -LiteralPath $HomeDirectory -PathType Container)){throw ('没有找到数据目录：'+$HomeDirectory+'。NeroNet 还没有启动过，或者用 -HomeDirectory 指定数据目录')}
 # Node writes the result to the console itself (Chinese text and paths stay readable).
 & $NodePath (Join-Path $root 'app\index.mjs') diagnostics --home ([IO.Path]::GetFullPath($HomeDirectory)) --out $root
 if($LASTEXITCODE){throw '生成诊断包失败'}
 $file=Get-ChildItem -LiteralPath $root -Filter 'neronet-diagnostics-*.zip' | Sort-Object LastWriteTime | Select-Object -Last 1
 if($file){try{Start-Process explorer.exe -ArgumentList ('/select,"'+$file.FullName+'"')}catch{}}
}
if($env:NERONET_LAUNCHER -eq '1'){
 . (Join-Path $PSScriptRoot 'Write-LauncherFailure.ps1')
 try{& $main}catch{Write-LauncherFailure $_ '导出诊断包';exit 1}
}else{& $main}
