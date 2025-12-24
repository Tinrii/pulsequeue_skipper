$now = Get-Date

$timeMorning = Get-Date -Hour 8 -Minute 10 -Second 0
$timeEvening = Get-Date -Hour 20 -Minute 02 -Second 0

if ($now -lt $timeMorning) {
    $targetTime = $timeMorning
}
elseif ($now -lt $timeEvening) {
    $targetTime = $timeEvening
}
else {
    $targetTime = $timeMorning.AddDays(1)
}

Write-Host "Waiting until $($targetTime.ToString('yyyy-MM-dd HH:mm:ss'))"

while ((Get-Date) -lt $targetTime) {
    Start-Sleep -Seconds 30
}

Start-Process "https://cfx.re/join/xkdrdr"