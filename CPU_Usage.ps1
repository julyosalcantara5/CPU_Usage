# Path to log file
$logPath = "C:\Users\juliu\Desktop\CPU_Usage\Logs\cpu_usage.txt"

# Create directory if it does not exist
$logDir = Split-Path $logPath
if (!(Test-Path $logDir)) {
    New-Item -ItemType Directory -Path $logDir -Force | Out-Null
}

Write-Host "Logging CPU usage every 5 seconds... Press CTRL + C to stop."

while ($true) {
    # Get CPU usage
    $cpu = (Get-Counter '\Processor(_Total)\% Processor Time').CounterSamples.CookedValue
    $cpuRounded = [math]::Round($cpu, 2)

    # Timestamp
    $timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"

    # Log entry
    $logEntry = "$timestamp - CPU Usage: $cpuRounded%"

    # Append to file
    Add-Content -Path $logPath -Value $logEntry

    # Wait 5 seconds
    Start-Sleep -Seconds 5
}