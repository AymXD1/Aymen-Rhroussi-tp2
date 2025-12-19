@echo off
setlocal enabledelayedexpansion

set "ROOT_PATH=c:\Users\ROG STRIX G17\Desktop\Aymen_Rhroussi_tp2"

echo ==========================================
echo      BUILDING ALL SERVICES
echo ==========================================

echo [1/5] Building microservice (Discovery)...
cd "%ROOT_PATH%\microservice"
call mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo Error building microservice
    pause
    exit /b %ERRORLEVEL%
)

echo [2/5] Building Gateway-service...
cd "%ROOT_PATH%\Gateway-service"
call mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo Error building Gateway-service
    pause
    exit /b %ERRORLEVEL%
)

echo [3/5] Building Customer-Service...
cd "%ROOT_PATH%\Customer-Service"
call mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo Error building Customer-Service
    pause
    exit /b %ERRORLEVEL%
)

echo [4/5] Building Inventory-Service...
cd "%ROOT_PATH%\Inventory-Service"
call mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo Error building Inventory-Service
    pause
    exit /b %ERRORLEVEL%
)

echo [5/5] Building Billing-Service...
cd "%ROOT_PATH%\Billing-Service"
call mvn clean package -DskipTests
if %ERRORLEVEL% NEQ 0 (
    echo Error building Billing-Service
    pause
    exit /b %ERRORLEVEL%
)

echo ==========================================
echo      STARTING SERVICES
echo ==========================================

echo Starting Discovery Service...
start "Discovery Service" java -jar "%ROOT_PATH%\microservice\target\microservice-0.0.1-SNAPSHOT.jar"
timeout /t 5

echo Starting Gateway Service...
start "Gateway Service" java -jar "%ROOT_PATH%\Gateway-service\target\gatewey-service-0.0.1-SNAPSHOT.jar"
timeout /t 5

echo Starting Customer Service...
start "Customer Service" java -jar "%ROOT_PATH%\Customer-Service\target\customer-service-0.0.1-SNAPSHOT.jar"
timeout /t 5

echo Starting Inventory Service...
start "Inventory Service" java -jar "%ROOT_PATH%\Inventory-Service\target\Inventory-Service-0.0.1-SNAPSHOT.jar"
timeout /t 5

echo Starting Billing Service...
start "Billing Service" java -jar "%ROOT_PATH%\Billing-Service\target\Billing-Service-0.0.1-SNAPSHOT.jar"

echo ==========================================
echo      ALL SERVICES STARTED
echo ==========================================
echo Please check the opened windows for logs.
pause
