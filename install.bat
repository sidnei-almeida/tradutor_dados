@echo off
chcp 65001 >nul
echo ========================================
echo    Tradutor de Dados Universal - Windows
echo ========================================
echo.

echo [1/6] Verificando arquivo da aplicação...
if not exist "app_customtkinter_ux.py" (
    echo ❌ Arquivo app_customtkinter_ux.py não encontrado!
    echo Verifique se você está no diretório correto
    pause
    exit /b 1
)
echo ✅ Arquivo encontrado!

echo.
echo [2/6] Verificando Python...
python --version >nul 2>&1
if errorlevel 1 (
    echo ❌ Python não encontrado! Instale Python 3.8+ em: https://python.org
    pause
    exit /b 1
)
python --version
echo ✅ Python encontrado!

echo.
echo [3/6] Verificando Tkinter...
python -c "import tkinter" >nul 2>&1
if errorlevel 1 (
    echo ⚠️  Tkinter não encontrado!
    echo Tkinter geralmente vem com Python no Windows
    echo Se o erro persistir, reinstale Python marcando a opção "tcl/tk"
    echo Continuando com a instalação...
) else (
    echo ✅ Tkinter disponível!
)

echo.
echo [4/6] Criando ambiente virtual...
if exist "venv" (
    echo ⚠️  Ambiente virtual já existe. Removendo...
    rmdir /s /q venv
)
python -m venv venv
if errorlevel 1 (
    echo ❌ Erro ao criar ambiente virtual!
    pause
    exit /b 1
)
echo ✅ Ambiente virtual criado!

echo.
echo [5/6] Ativando ambiente virtual e instalando dependências...
call venv\Scripts\activate.bat
if errorlevel 1 (
    echo ❌ Erro ao ativar ambiente virtual!
    pause
    exit /b 1
)
echo ✅ Ambiente virtual ativado!

echo.
echo [6/6] Instalando dependências...
pip install --upgrade pip
if errorlevel 1 (
    echo ⚠️  Erro ao atualizar pip, continuando...
)

if exist "requirements.txt" (
    pip install -r requirements.txt
    if errorlevel 1 (
        echo ❌ Erro ao instalar dependências do requirements.txt!
        echo Tentando instalar individualmente...
        pip install pandas deep-translator openpyxl xlrd customtkinter
        if errorlevel 1 (
            echo ❌ Erro ao instalar dependências!
            pause
            exit /b 1
        )
    )
) else (
    echo ⚠️  Arquivo requirements.txt não encontrado!
    echo Instalando dependências principais...
    pip install pandas deep-translator openpyxl xlrd customtkinter
    if errorlevel 1 (
        echo ❌ Erro ao instalar dependências!
        pause
        exit /b 1
    )
)
echo ✅ Dependências instaladas!

echo.
echo [7/7] Instalando dependências extras para Windows...
pip install pyinstaller
if errorlevel 1 (
    echo ⚠️  PyInstaller não instalado (opcional para build)
) else (
    echo ✅ PyInstaller instalado!
)

echo.
echo ========================================
echo 🎉 Instalação concluída com sucesso!
echo ========================================
echo.
echo Para executar a aplicação:
echo   - Duplo-clique em: run.bat
echo   - Ou execute: python app_customtkinter_ux.py
echo.
echo Para gerar o executável:
echo   - Execute: build.bat
echo.
pause
