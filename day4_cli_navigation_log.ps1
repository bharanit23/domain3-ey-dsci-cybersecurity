Write-Host "=============================================================="
Write-Host "DAY 4 - COMMAND LINE & FILE NAVIGATION PRACTICE (SAFE SANDBOX)"
Write-Host "=============================================================="

$sandbox = Join-Path (Get-Location) "sandbox"
if (Test-Path $sandbox) { Remove-Item -Recurse -Force $sandbox }
New-Item -ItemType Directory -Path "$sandbox\logs", "$sandbox\notes" | Out-Null

# Create sample benign files
"2026-12-25 10:00:01 INFO  Service started on localhost" | Set-Content "$sandbox\logs\app.log"
"2026-12-25 10:02:14 WARN  Invalid config key ignored"   | Add-Content "$sandbox\logs\app.log"
"2026-12-25 10:05:33 INFO  Health check OK"              | Add-Content "$sandbox\logs\app.log"
"Lab Safety Rule: Only test inside authorized sandboxes." | Set-Content "$sandbox\notes\safety.txt"

Write-Host "[1] Directory Tree Created in .\sandbox"
Get-ChildItem -Path $sandbox -Recurse | Select-Object @{N='RelativePath';E={$_.FullName.Replace((Get-Location).Path + '\', '')}}, @{N='Type';E={if($_.PSIsContainer){'DIR'}else{'FILE'}}}, Length | Format-Table -AutoSize

Write-Host "[2] Filter Log Entries Matching 'WARN'"
Select-String -Path "$sandbox\logs\app.log" -Pattern "WARN" | ForEach-Object { Write-Host "  Line $($_.LineNumber): $($_.Line)" }

Write-Host "`n[3] File Integrity Check (SHA-256 Hash)"
$hash = (Get-FileHash -Path "$sandbox\notes\safety.txt" -Algorithm SHA256).Hash
Write-Host "  safety.txt SHA256: $($hash.Substring(0, 32))..."

Write-Host "`n[4] Line & Word Count (app.log)"
$stats = Get-Content "$sandbox\logs\app.log" | Measure-Object -Line -Word
Write-Host "  Lines: $($stats.Lines) | Words: $($stats.Words)"
Write-Host "=============================================================="
Write-Host "STATUS: CLI navigation, filtering & hashing drill PASSED."
