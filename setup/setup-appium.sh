#!/bin/bash
# setup-appium.sh
# Configura o ambiente Appium para o device 9872ff90
# CLYVO MED — Sprint 3 Smoke Tests

set -e

echo "=========================================="
echo " CLYVO MED — Setup Appium Smoke Tests"
echo " Device: 9872ff90"
echo "=========================================="

# 1. Verifica pre-requisitos
echo ""
echo "[1/6] Verificando pre-requisitos..."
command -v node >/dev/null 2>&1 || { echo "Node.js nao encontrado. Instale via https://nodejs.org"; exit 1; }
command -v adb  >/dev/null 2>&1 || { echo "ADB nao encontrado. Instale o Android SDK."; exit 1; }
command -v java >/dev/null 2>&1 || { echo "Java nao encontrado. Instale o JDK 11+."; exit 1; }

echo "Node.js: $(node --version)"
echo "ADB:     $(adb version | head -1)"
echo "Java:    $(java -version 2>&1 | head -1)"

# 2. Verifica device conectado
echo ""
echo "[2/6] Verificando device 9872ff90..."
DEVICE=$(adb devices | grep "9872ff90")
if [ -z "$DEVICE" ]; then
  echo "Device 9872ff90 nao encontrado."
  echo "Verifique: USB conectado, depuracao USB ativada nas opcoes de desenvolvedor."
  exit 1
fi
echo "Device encontrado: $DEVICE"

# 3. Instala dependencias npm
echo ""
echo "[3/6] Instalando dependencias npm..."
npm install

# 4. Instala Appium globalmente (se nao instalado)
echo ""
echo "[4/6] Verificando Appium..."
if ! command -v appium &> /dev/null; then
  echo "Instalando Appium globalmente..."
  npm install -g appium
fi
echo "Appium: $(appium --version)"

# 5. Instala drivers Appium
echo ""
echo "[5/6] Instalando drivers Appium..."
appium driver install uiautomator2 || echo "UiAutomator2 ja instalado"
appium driver install flutter      || echo "Flutter Driver ja instalado"
echo "Drivers instalados:"
appium driver list --installed

# 6. Cria pastas necessarias
echo ""
echo "[6/6] Criando pastas de logs e relatorios..."
mkdir -p logs allure-results allure-report

# 7. Exibe info do device
echo ""
echo "=========================================="
echo " Informacoes do Device 9872ff90"
echo "=========================================="
echo "Modelo:    $(adb -s 9872ff90 shell getprop ro.product.model)"
echo "Android:   $(adb -s 9872ff90 shell getprop ro.build.version.release)"
echo "Arch:      $(adb -s 9872ff90 shell getprop ro.product.cpu.abi)"
echo "Package:   $(adb -s 9872ff90 shell pm list packages | grep clyvo || echo 'app nao instalado')"

echo ""
echo "=========================================="
echo " Setup concluido! Comandos disponiveis:"
echo "=========================================="
echo "  npm run test:smoke       -> Todos os smoke tests (UiAutomator2)"
echo "  npm run test:flutter     -> Smoke tests com Flutter Driver"
echo "  npm run test:login       -> Apenas testes de login"
echo "  npm run test:consultas   -> Apenas testes de consultas"
echo "  npm run test:ia          -> Apenas testes de IA"
echo "  npm run appium:start     -> Inicia servidor Appium"
echo ""
