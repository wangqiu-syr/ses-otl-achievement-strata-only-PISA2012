# Runs the Mplus inputs listed in queue.csv of one folder. Finished runs are skipped, so the script can be restarted.
# Usage, from the repository root:  powershell -File R/06_run_mplus.ps1 -Folder mplus_main
# Folders: mplus_main (24,300 runs), mplus_unweighted (9,720), mplus_variance_strict (512), mplus_variance (512), mplus_simulation (38,880)
param([Parameter(Mandatory = $true)][string]$Folder, [int]$Workers = 4)
. (Join-Path (Split-Path $PSScriptRoot) 'config.ps1')
$dir = Join-Path $WorkDir $Folder
$todo = @(Import-Csv (Join-Path $dir 'queue.csv') | Where-Object {
  $o = Join-Path $dir "$($_.folder)\$($_.name).out"
  -not ((Test-Path $o) -and (Select-String -Path $o -Pattern 'Ending Time' -Quiet)) })
"$($todo.Count) runs to do"
$active = @(); $i = 0
foreach ($r in $todo) {
  while (($active = @($active | Where-Object { -not $_.HasExited })).Count -ge $Workers) { Start-Sleep -Milliseconds 100 }
  $active += Start-Process $MplusExe -ArgumentList "`"$($r.name).inp`"" -WorkingDirectory (Join-Path $dir $r.folder) -WindowStyle Hidden -PassThru
  $i++; if ($i % 500 -eq 0) { "$i of $($todo.Count) started" }
}
$active | Where-Object { -not $_.HasExited } | Wait-Process
'done'
