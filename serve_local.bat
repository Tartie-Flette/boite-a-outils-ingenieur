@echo off
chcp 65001 >nul
echo =======================================================
echo   Démarrage du serveur local pour le Hub de Révision
echo =======================================================
echo.
echo Tentative 1 : Lancement avec Node.js (npx serve)...
where node >nul 2>nul
if %ERRORLEVEL% equ 0 (
    echo Serveur en cours d'exécution.
    echo Ouvrez votre navigateur sur : http://localhost:3000
    echo.
    start http://localhost:3000
    npx -y serve . -p 3000
    goto end
)
echo Node.js n'est pas installé.
echo.
echo Tentative 2 : Lancement avec Python (http.server)...
where python >nul 2>nul
if %ERRORLEVEL% equ 0 (
    echo Serveur en cours d'exécution.
    echo Ouvrez votre navigateur sur : http://localhost:3000
    echo.
    start http://localhost:3000
    python -m http.server 3000
    goto end
)
echo Python n'est pas installé.
echo.
echo =======================================================
echo   ERREUR : Node.js ou Python requis pour le mode local
echo =======================================================
echo.
echo Solutions de contournement :
echo 1. Dans VS Code, installez l'extension "Live Server".
echo    Puis faites un clic droit sur "index.html" -^> "Open with Live Server".
echo 2. Installez Node.js (https://nodejs.org) ou Python.
echo.
pause
:end
