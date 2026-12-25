Write-Host "=============================================================="
Write-Host "DAY 3 - HARDWARE, OS & FILE SYSTEM BASICS (READ-ONLY INSPECT)"
Write-Host "=============================================================="

$os = Get-CimInstance Win32_OperatingSystem
$cpu = Get-CimInstance Win32_Processor | Select-Object -First 1
$totalRamGB = [math]::Round($os.TotalVisibleMemorySize / 1MB, 2)
$freeRamGB  = [math]::Round($os.FreePhysicalMemory / 1MB, 2)
$disk = Get-PSDrive -Name C | Select-Object -First 1
$diskFreeGB = [math]::Round($disk.Free / 1GB, 2)
$diskUsedGB = [math]::Round($disk.Used / 1GB, 2)

Write-Host "[OS Information]"
Write-Host "  Caption       : $($os.Caption)"
Write-Host "  Version       : $($os.Version) (Build $($os.BuildNumber))"
Write-Host "  Architecture  : $($os.OSArchitecture)"
Write-Host "  PowerShell    : $($PSVersionTable.PSVersion)"

Write-Host "`n[Hardware Summary]"
Write-Host "  CPU           : $($cpu.Name.Trim())"
Write-Host "  Cores/Threads : $($cpu.NumberOfCores) cores / $($cpu.NumberOfLogicalProcessors) logical"
Write-Host "  RAM (Free/Tot): $freeRamGB GB free / $totalRamGB GB total"
Write-Host "  Drive C:      : $diskUsedGB GB used / $diskFreeGB GB free"

Write-Host "`n[Project Directory File Basics]"
Get-ChildItem -File | Select-Object Name, Length, Extension | Format-Table -AutoSize
Write-Host "=============================================================="
Write-Host "STATUS: Read-only baseline system inspection complete."
