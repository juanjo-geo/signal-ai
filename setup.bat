@echo off
echo ========================================
echo  SIGNAL/AI - Setup del sitio en GitHub
echo ========================================
echo.

REM Navegar a la carpeta del sitio
cd /d "%~dp0"

REM Inicializar repositorio git
git init
git branch -M main

REM Agregar todos los archivos
git add .
git commit -m "Primer deploy de SIGNAL/AI sitio web"

REM Crear repositorio en GitHub y hacer push
gh repo create signal-ai --public --source=. --remote=origin --push

REM Activar GitHub Pages
gh api repos/juanjo-geo/signal-ai/pages -X POST -f "build_type=legacy" -f "source[branch]=main" -f "source[path]=/"

echo.
echo ========================================
echo  Listo! Tu sitio estara disponible en:
echo  https://juanjo-geo.github.io/signal-ai/
echo ========================================
echo  (puede tardar 1-2 minutos en activarse)
pause
