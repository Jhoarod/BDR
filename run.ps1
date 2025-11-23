
$dockerProcess = Get-Process -Name "Docker Desktop" -ErrorAction SilentlyContinue
if (-not $dockerProcess) {
    Start-Process "C:\Program Files\Docker\Docker\Docker Desktop.exe"
    Write-Host "Esperando que Docker Desktop inicie..."
    Start-Sleep -Seconds 20  # espera 20s
}

docker compose up --build -d
