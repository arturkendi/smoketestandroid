# setup-appium.ps1
# CLYVO MED — Setup Appium Smoke Tests
# Device: 9872ff90
# Executar com: .\setup\setup-appium.ps1

$ErrorActionPreference = "Stop"

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " CLYVO MED - Setup Appium Smoke Tests"    -ForegroundColor Cyan
Write-Host " Device: 9872ff90"                         -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan

# 1. Pre-requisitos
Write-Host ""
Write-Host "[1/6] Verificando pre-requisitos..." -ForegroundColor Yellow

if (-not (Get-Command node -ErrorAction SilentlyContinue)) {
    Write-Host "ERRO: Node.js nao encontrado. Instale via https://nodejs.org" -ForegroundColor Red
    exit 1
}
if (-not (Get-Command adb -ErrorAction SilentlyContinue)) {
    Write-Host "ERRO: ADB nao encontrado. Adicione o Android SDK ao PATH." -ForegroundColor Red
    exit 1
}
if (-not (Get-Command java -ErrorAction SilentlyContinue)) {
    Write-Host "ERRO: Java nao encontrado. Instale o JDK 11+." -ForegroundColor Red
    exit 1
}

Write-Host "Node.js: $(node --version)" -ForegroundColor Green
Write-Host "ADB:     $((adb version)[0])" -ForegroundColor Green
Write-Host "Java:    $((java -version 2>&1)[0])" -ForegroundColor Green

# 2. Verifica device
Write-Host ""
Write-Host "[2/6] Verificando device 9872ff90..." -ForegroundColor Yellow

$devices = adb devices
if ($devices -notmatch "9872ff90") {
    Write-Host "ERRO: Device 9872ff90 nao encontrado." -ForegroundColor Red
    Write-Host "Verifique: cabo USB conectado + depuracao USB ativada." -ForegroundColor Red
    exit 1
}
Write-Host "Device 9872ff90 encontrado!" -ForegroundColor Green

# 3. npm install
Write-Host ""
Write-Host "[3/6] Instalando dependencias npm..." -ForegroundColor Yellow
npm install
if ($LASTEXITCODE -ne 0) { Write-Host "ERRO: npm install falhou." -ForegroundColor Red; exit 1 }

# 4. Appium
Write-Host ""
Write-Host "[4/6] Verificando Appium..." -ForegroundColor Yellow
if (-not (Get-Command appium -ErrorAction SilentlyContinue)) {
    Write-Host "Instalando Appium globalmente..." -ForegroundColor Yellow
    npm install -g appium
}
Write-Host "Appium: $(appium --version)" -ForegroundColor Green

# 5. Drivers
Write-Host ""
Write-Host "[5/6] Instalando drivers Appium..." -ForegroundColor Yellow
appium driver install uiautomator2
appium driver install flutter
Write-Host "Drivers instalados:" -ForegroundColor Green
appium driver list --installed

# 6. Pastas
Write-Host ""
Write-Host "[6/6] Criando pastas..." -ForegroundColor Yellow
@("logs", "allure-results", "allure-report") | ForEach-Object {
    if (-not (Test-Path $_)) { New-Item -ItemType Directory -Path $_ | Out-Null }
}

# 7. Info do device
Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " Informacoes do Device 9872ff90"           -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "Modelo:  $(adb -s 9872ff90 shell getprop ro.product.model)"
Write-Host "Android: $(adb -s 9872ff90 shell getprop ro.build.version.release)"
Write-Host "Arch:    $(adb -s 9872ff90 shell getprop ro.product.cpu.abi)"

Write-Host ""
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host " Setup concluido! Comandos disponiveis:"   -ForegroundColor Cyan
Write-Host "==========================================" -ForegroundColor Cyan
Write-Host "  npm run test:smoke       -> Todos os smoke tests"
Write-Host "  npm run test:flutter     -> Smoke tests Flutter Driver"
Write-Host "  npm run test:login       -> Apenas login"
Write-Host "  npm run test:consultas   -> Apenas consultas"
Write-Host "  npm run test:ia          -> Apenas IA"
Write-Host "  npm run appium:start     -> Inicia servidor Appium"
Write-Host "  npm run allure:generate  -> Gera relatorio Allure"
Write-Host ""
