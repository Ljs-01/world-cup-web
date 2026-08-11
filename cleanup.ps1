# Cleanup script for football_web residual processes
$ports = @(8080, 5173, 80)
$killed = 0

Write-Host "========================================"
Write-Host "   Cleanup Residual Processes"
Write-Host "========================================"
Write-Host ""

Write-Host "[1/3] Checking port usage..."
foreach ($port in $ports) {
    $conns = netstat -ano | Select-String ":$port\s+.*LISTENING"
    foreach ($conn in $conns) {
        $parts = $conn -split '\s+'
        $procId = $parts[-1]
        if ($procId -match '^\d+$') {
            taskkill /PID $procId /F 2>&1 | Out-Null
            if ($LASTEXITCODE -eq 0) {
                Write-Host "   Killed port $port process PID: $procId"
                $killed++
            }
        }
    }
}

Write-Host "[2/3] Checking Java processes..."
Get-Process -Name java -ErrorAction SilentlyContinue | ForEach-Object {
    Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
    Write-Host "   Killed Java process PID: $($_.Id)"
    $killed++
}

Write-Host "[3/3] Checking Node processes..."
Get-Process -Name node -ErrorAction SilentlyContinue | ForEach-Object {
    Stop-Process -Id $_.Id -Force -ErrorAction SilentlyContinue
    Write-Host "   Killed Node process PID: $($_.Id)"
    $killed++
}

Write-Host ""
if ($killed -eq 0) {
    Write-Host "No residual processes found. System is clean."
} else {
    Write-Host "Total cleaned: $killed process(es)."
}
Write-Host ""
Write-Host "Cleanup complete!"