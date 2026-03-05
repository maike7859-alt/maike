@echo off
title Launcher Profissional - Meu Super
color 0A

:menu
cls
echo ==========================================
echo            MEU SUPER LAUNCHER
echo ==========================================
echo.
echo 1 - Iniciar Projeto
echo 2 - Reiniciar Servidores
echo 3 - Parar Servidores
echo 4 - Limpar e Reinstalar Dependencias
echo 5 - Sair
echo.
set /p opcao=Escolha uma opcao:

if "%opcao%"=="1" goto iniciar
if "%opcao%"=="2" goto reiniciar
if "%opcao%"=="3" goto parar
if "%opcao%"=="4" goto limpar
if "%opcao%"=="5" exit
goto menu

:iniciar
cls
echo A iniciar projeto...

cd /d "C:\Users\Maike Lopes\Desktop\ACABADO MEU SUPER\FINAL PRONTO FUNCIONAL MEU SUPER\FINAL PRONTO FUNCIONAL\meu-super-main\serverr"

echo.
echo Verificando Node.js...
node -v >nul 2>&1
if %errorlevel% neq 0 (
echo Node.js nao encontrado
pause
goto menu
)

echo Node.js OK
echo.

if not exist node_modules (
echo Instalando dependencias...
npm install
)

echo.
echo Iniciando Backend...
start "Backend Meu Super" cmd /k "npm run server"

timeout /t 3 >nul

echo Iniciando Frontend...
start "Frontend Meu Super" cmd /k "npm run dev"

timeout /t 6 >nul

start "" http://localhost:5173

echo Projeto iniciado!
pause
goto menu

:reiniciar
cls
echo Reiniciando servidores...

taskkill /F /IM node.exe >nul 2>&1

timeout /t 2 >nul

start "Backend Meu Super" cmd /k "npm run server"
timeout /t 3 >nul
start "Frontend Meu Super" cmd /k "npm run dev"

timeout /t 6 >nul

start "" http://localhost:5173

echo Servidores reiniciados.
pause
goto menu

:parar
cls
echo A parar servidores...

taskkill /F /IM node.exe >nul 2>&1

echo Servidores parados.
pause
goto menu

:limpar
cls
echo Limpando projeto...

cd /d "C:\Users\Maike Lopes\Desktop\ACABADO MEU SUPER\FINAL PRONTO FUNCIONAL MEU SUPER\FINAL PRONTO FUNCIONAL\meu-super-main\serverr"

rmdir /s /q node_modules
del package-lock.json

echo Reinstalando dependencias...
npm install

echo Limpeza concluida.
pause
goto menu