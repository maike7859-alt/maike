@echo off
title Iniciar Projeto Meu Super

echo ===============================
echo A iniciar o projeto Meu Super...
echo ===============================

:: Ir para a pasta do projeto
cd /d "CC:\Users\Maike Lopes\Desktop\ACABADO MEU SUPER\FINAL PRONTO FUNCIONAL MEU SUPER\FINAL PRONTO FUNCIONAL\meu-super-main\server"

echo.
echo A iniciar o BACKEND (npm run server)...
start "Backend Server" cmd /k "npm run server"

echo.
echo A iniciar o FRONTEND (npm run dev)...
start "Frontend Dev" cmd /k "npm run dev"

echo.
echo Aguarde alguns segundos para o servidor iniciar...
timeout /t 6 /nobreak >nul

echo.
echo A abrir o navegador...
start "" "http://localhost:5173"

echo.
echo Projeto iniciado com sucesso!
exit