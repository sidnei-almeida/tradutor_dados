@echo off
chcp 65001 >nul
echo ========================================
echo    Tradutor de Dados Universal - Windows
echo ========================================
echo.

echo [1/4] Verificando arquivo da aplicação...
if not exist "app_customtkinter_ux.py" (
    echo ❌ Arquivo app_customtkinter_ux.py não encontrado!
    echo Verifique se você está no diretório correto
    pause
    exit /b 1
)
echo ✅ Arquivo encontrado!

echo.
echo [2/4] Verificando ambiente virtual...
if not exist "venv" (
    echo ❌ Ambiente virtual não encontrado!
    echo Execute primeiro: install.bat
    pause
    exit /b 1
)
echo ✅ Ambiente virtual encontrado!

echo.
echo [3/4] Ativando ambiente virtual...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ❌ Erro ao ativar ambiente virtual!
    pause
    exit /b 1
)
echo ✅ Ambiente virtual ativado!

echo.
echo [4/4] Verificando Tkinter...
python -c "import tkinter" >nul 2>&1
if errorlevel 1 (
    echo ⚠️  Tkinter não encontrado no ambiente virtual!
    echo Tentando instalar...
    pip install tk
    if errorlevel 1 (
        echo ❌ Não foi possível instalar Tkinter!
        echo Tkinter geralmente vem com Python no Windows
        echo Verifique sua instalação do Python
        pause
        exit /b 1
    )
)
echo ✅ Tkinter disponível!

echo.
echo [5/5] Iniciando aplicação...
echo 🚀 A aplicação será aberta em uma janela desktop
echo.
echo Para parar a aplicação, feche a janela ou pressione Ctrl+C
echo.
python app_customtkinter_ux.py

echo.
echo Aplicação encerrada.
pause
