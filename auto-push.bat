@echo off
REM ========================================
REM  SIGNAL/AI - Auto Push diario a GitHub
REM  Se ejecuta después de que Cowork genere el digest
REM ========================================

cd /d "C:\Users\Juan Jose\Documents\Claude\Projects\Signal - Ai\signal-ai-site"

REM Verificar si hay cambios
git diff --quiet && git diff --cached --quiet
if %errorlevel%==0 (
    REM Verificar archivos sin trackear
    for /f %%i in ('git ls-files --others --exclude-standard') do (
        goto :has_changes
    )
    echo [SIGNAL/AI] No hay cambios nuevos para publicar.
    exit /b 0
)

:has_changes
REM Obtener fecha actual
for /f "tokens=2 delims==" %%I in ('wmic os get localdatetime /value') do set datetime=%%I
set fecha=%datetime:~0,4%-%datetime:~4,2%-%datetime:~6,2%

REM Agregar, commitear y pushear
git add .
git commit -m "Digest %fecha% - actualización automática"
git push origin master

echo [SIGNAL/AI] Sitio actualizado con el digest del %fecha%
