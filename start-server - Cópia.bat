@echo off
cd /d "C:\Users\Maike Lopes\Desktop\ACABADO MEU SUPER\FINAL PRONTO FUNCIONAL MEU SUPER\FINAL PRONTO FUNCIONAL\meu-super-main\serverr"

:: Inicia o servidor em uma janela separada
start "" cmd /k "npm run dev"

:: Espera alguns segundos para o servidor subir (ajuste se precisar)
timeout /t 5 /nobreak

:: Abre o navegador na URL do seu servidor
start "" "http://localhost:5173"

exit