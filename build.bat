@echo off
chcp 65001 >nul
echo ========================================
echo    Gerando Executável - Windows
echo ========================================
echo.

echo [1/5] Verificando arquivo da aplicação...
if not exist "app_customtkinter_ux.py" (
    echo ❌ Arquivo app_customtkinter_ux.py não encontrado!
    echo Verifique se você está no diretório correto
    pause
    exit /b 1
)
echo ✅ Arquivo encontrado!

echo.
echo [2/5] Verificando ambiente virtual...
if not exist "venv" (
    echo ❌ Ambiente virtual não encontrado!
    echo Execute primeiro: install.bat
    pause
    exit /b 1
)
echo ✅ Ambiente virtual encontrado!

echo.
echo [3/5] Ativando ambiente virtual...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ❌ Erro ao ativar ambiente virtual!
    pause
    exit /b 1
)
echo ✅ Ambiente virtual ativado!

echo.
echo [4/5] Verificando PyInstaller...
pip show pyinstaller >nul 2>&1
if errorlevel 1 (
    echo ⚠️  PyInstaller não encontrado! Instalando...
    pip install pyinstaller
    if errorlevel 1 (
        echo ❌ Erro ao instalar PyInstaller!
        pause
        exit /b 1
    )
)
echo ✅ PyInstaller disponível!

echo.
echo [5/5] Gerando executável...
echo ⏳ Isso pode levar alguns minutos...
echo.
pyinstaller --onefile --windowed --name "Tradutor_Dados_Universal" --icon=NONE app_customtkinter_ux.py

if errorlevel 1 (
    echo ❌ Erro ao gerar executável!
    echo.
    echo Possíveis soluções:
    echo   - Verifique se todas as dependências estão instaladas
    echo   - Execute: install.bat novamente
    echo   - Verifique os logs acima para mais detalhes
    pause
    exit /b 1
)

echo.
echo ========================================
echo 🎉 Executável gerado com sucesso!
echo ========================================
echo.
if exist "dist\Tradutor_Dados_Universal.exe" (
    echo Arquivo criado em: dist\Tradutor_Dados_Universal.exe
    echo Tamanho aproximado: 
    dir dist\Tradutor_Dados_Universal.exe | find "Tradutor"
) else (
    echo ⚠️  Arquivo não encontrado em dist\
    echo Verifique a pasta dist\ para o executável
)
echo.
echo Para distribuir:
echo   - Copie o arquivo .exe para qualquer computador Windows
echo   - Não precisa de Python instalado
echo   - Execute com duplo-clique
echo.
pause
