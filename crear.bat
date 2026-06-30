@echo off
echo ============================================
echo   Creando README.md en todas las carpetas...
echo ============================================

for /r %%d in (.) do (
    if exist "%%d" (
        echo # Documentación de %%~nd > "%%d\README.md"
        echo Este módulo pertenece al sistema SIFCORP. >> "%%d\README.md"
        echo Estructura generada automáticamente. >> "%%d\README.md"
    )
)

echo ============================================
echo   READMEs creados correctamente
echo ============================================
pause
