# Script to run the e-commerce microservices project

$services = @(
    "microservice",
    "Gateway-service",
    "Customer-Service",
    "Inventory-Service",
    "Billing-Service"
)

$rootPath = "c:\Users\ROG STRIX G17\Desktop\Aymen_Rhroussi_tp2"

# 1. Build all services
Write-Host "Building services..." -ForegroundColor Cyan
foreach ($service in $services) {
    Write-Host "Building $service..." -ForegroundColor Yellow
    Push-Location "$rootPath\$service"
    # Skip tests to speed up and avoid environment-related failures
    cmd.exe /c "mvn clean install -DskipTests"
    if ($LASTEXITCODE -ne 0) {
        Write-Error "Build failed for $service"
        Read-Host "Press Enter to exit..."
        Pop-Location
        exit 1
    }
    Pop-Location
}

# 2. Run services
Write-Host "Starting services..." -ForegroundColor Cyan

# Function to start a service in a new window
function Start-ServiceWindow {
    param(
        [string]$ServiceName,
        [string]$JarPath
    )
    Write-Host "Starting $ServiceName..." -ForegroundColor Green
    Start-Process powershell -ArgumentList "-NoExit", "-Command", "& java -jar '$JarPath'"
}

foreach ($service in $services) {
    $targetDir = "$rootPath\$service\target"
    $jarFile = Get-ChildItem -Path $targetDir -Filter "*.jar" | Select-Object -First 1
    
    if ($jarFile) {
        Start-ServiceWindow -ServiceName $service -JarPath $jarFile.FullName
        Start-Sleep -Seconds 5 # Wait a bit between services
    }
    else {
        Write-Error "Could not find JAR for $service"
    }
}

Write-Host "All services attempted to start." -ForegroundColor Cyan
Write-Host "Please check the opened windows for logs."
