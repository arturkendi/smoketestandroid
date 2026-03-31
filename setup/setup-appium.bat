@echo off
chcp 65001 >nul
echo ==========================================
echo  CLYVO MED — Setup Appium Smoke Tests
echo  Device: 9872ff90
echo ==========================================

:: 1. Verifica pre-requisitos
echo.
echo [1/6] Verificando pre-requisitos...

where node >nul 2>&1
if %errorlevel% neq 0 ( echo ERRO: Node.js nao encontrado. Instale via https://nodejs.org & exit /b 1 )

where adb >nul 2>&1
if %errorlevel% neq 0 ( echo ERRO: ADB nao encontrado. Adicione o Android SDK ao PATH. & exit /b 1 )

where java >nul 2>&1
if %errorlevel% neq 0 ( echo ERRO: Java nao encontrado. Instale o JDK 11+. & exit /b 1 )

for /f "tokens=*" %%i in ('node --version') do echo Node.js: %%i
for /f "tokens=*" %%i in ('adb version') do ( echo ADB: %%i & goto :adb_done )
:adb_done

:: 2. Verifica device conectado
echo.
echo [2/6] Verificando device 9872ff90...
adb devices | find "9872ff90" >nul 2>&1
if %errorlevel% neq 0 (
  echo ERRO: Device 9872ff90 nao encontrado.
  echo Verifique: cabo USB conectado + depuracao USB ativada nas opcoes de desenvolvedor.
  exit /b 1
)
echo Device 9872ff90 encontrado!

:: 3. Instala dependencias npm
echo.
echo [3/6] Instalando dependencias npm...
call npm install
if %errorlevel% neq 0 ( echo ERRO: npm install falhou. & exit /b 1 )

:: 4. Verifica/instala Appium
echo.
echo [4/6] Verificando Appium...
where appium >nul 2>&1
if %errorlevel% neq 0 (
  echo Instalando Appium globalmente...
  call npm install -g appium
)
for /f "tokens=*" %%i in ('appium --version') do echo Appium: %%i

:: 5. Instala drivers Appium
echo.
echo [5/6] Instalando drivers Appium...
call appium driver install uiautomator2
call appium driver install flutter
echo Drivers instalados:
call appium driver list --installed

:: 6. Cria pastas
echo.
echo [6/6] Criando pastas de logs e relatorios...
if not exist logs mkdir logs
if not exist allure-results mkdir allure-results
if not exist allure-report mkdir allure-report

:: 7. Info do device
echo.
echo ==========================================
echo  Informacoes do Device 9872ff90
echo ==========================================
for /f "tokens=*" %%i in ('adb -s 9872ff90 shell getprop ro.product.model') do echo Modelo:  %%i
for /f "tokens=*" %%i in ('adb -s 9872ff90 shell getprop ro.build.version.release') do echo Android: %%i
for /f "tokens=*" %%i in ('adb -s 9872ff90 shell getprop ro.product.cpu.abi') do echo Arch:    %%i

echo.
echo ==========================================
echo  Setup concluido! Comandos disponiveis:
echo ==========================================
echo   npm run test:smoke       -^> Todos os smoke tests
echo   npm run test:flutter     -^> Smoke tests Flutter Driver
echo   npm run test:login       -^> Apenas login
echo   npm run test:consultas   -^> Apenas consultas
echo   npm run test:ia          -^> Apenas IA
echo   npm run appium:start     -^> Inicia servidor Appium
echo   npm run allure:generate  -^> Gera relatorio Allure
echo.
pause
