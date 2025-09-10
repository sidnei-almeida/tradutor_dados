# 🛠️ Developer Guide - Tradutor de Dados Universal

## Table of Contents
- [Architecture Overview](#architecture-overview)
- [Development Setup](#development-setup)
- [Code Structure](#code-structure)
- [Extending Functionality](#extending-functionality)
- [Adding New File Formats](#adding-new-file-formats)
- [Custom Translation Services](#custom-translation-services)
- [UI Customization](#ui-customization)
- [Testing](#testing)
- [Contributing](#contributing)

---

## Architecture Overview

### System Design

The Tradutor de Dados Universal follows a modular architecture with clear separation of concerns:

```
┌─────────────────────────────────────────────────────────────┐
│                    Presentation Layer                       │
├─────────────────────────────────────────────────────────────┤
│  CustomTkinter UI Components  │  Dialog System  │  Logging  │
├─────────────────────────────────────────────────────────────┤
│                    Business Logic Layer                     │
├─────────────────────────────────────────────────────────────┤
│  Translation Engine  │  File Processors  │  Configuration  │
├─────────────────────────────────────────────────────────────┤
│                    Data Access Layer                        │
├─────────────────────────────────────────────────────────────┤
│  CSV Handler  │  Excel Handler  │  SQLite Handler  │  I/O   │
├─────────────────────────────────────────────────────────────┤
│                    External Services                        │
├─────────────────────────────────────────────────────────────┤
│  Google Translator API  │  File System  │  Network Services │
└─────────────────────────────────────────────────────────────┘
```

### Key Design Principles

1. **Separation of Concerns**: UI, business logic, and data access are separated
2. **Modularity**: Each component can be modified independently
3. **Extensibility**: New file formats and translation services can be added
4. **Thread Safety**: Translation runs in separate thread to maintain UI responsiveness
5. **Error Handling**: Comprehensive error handling and recovery mechanisms

---

## Development Setup

### Prerequisites

- Python 3.8 or higher
- Git
- Virtual environment tool (venv, conda, or pipenv)
- Code editor (VS Code, PyCharm, or similar)

### Environment Setup

#### 1. Clone Repository
```bash
git clone <repository-url>
cd tradutor-dados-universal
```

#### 2. Create Virtual Environment
```bash
# Using venv
python -m venv venv

# Using conda
conda create -n tradutor python=3.10
conda activate tradutor

# Using pipenv
pipenv install
pipenv shell
```

#### 3. Install Dependencies
```bash
# Activate virtual environment
# Windows:
venv\Scripts\activate
# Linux/macOS:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Install development dependencies
pip install -r requirements-dev.txt
```

#### 4. Verify Installation
```bash
python app_customtkinter_ux.py
```

### Development Dependencies

Create `requirements-dev.txt`:
```
pytest>=7.0.0
pytest-cov>=4.0.0
black>=22.0.0
flake8>=5.0.0
mypy>=1.0.0
pre-commit>=2.20.0
```

---

## Code Structure

### Main Application File

#### `app_customtkinter_ux.py`
The main application file containing the `TradutorCustomTkinterUX` class.

```python
class TradutorCustomTkinterUX:
    """Main application class for the Universal Data Translator."""
    
    def __init__(self):
        """Initialize the application."""
        # UI setup
        # Configuration loading
        # Event binding
        
    def run(self):
        """Start the application main loop."""
        # Main event loop
        
    # UI Methods
    def criar_interface(self):
        """Create the main UI layout."""
        
    def criar_sidebar_esquerda(self):
        """Create left sidebar with settings."""
        
    def criar_area_central(self):
        """Create central area with data preview."""
        
    def criar_sidebar_direita(self):
        """Create right sidebar with activity log."""
        
    # Translation Methods
    def iniciar_traducao(self):
        """Start translation process."""
        
    def _executar_traducao(self, colunas_selecionadas):
        """Execute translation in background thread."""
        
    # File Handling Methods
    def carregar_arquivo(self, filename, tipo):
        """Load dataset file."""
        
    def selecionar_arquivo(self):
        """Open file selection dialog."""
        
    # Utility Methods
    def log_atividade(self, mensagem):
        """Log activity message."""
        
    def mostrar_dialogo_personalizado(self, titulo, mensagem, tipo):
        """Show custom dialog."""
```

### Configuration Files

#### `config/settings.json`
Application configuration with default values.

#### `config/tradutor.py`
Translation logic and service integration.

### File Structure
```
tradutor-dados-universal/
├── app_customtkinter_ux.py      # Main application
├── config/
│   ├── settings.json            # Configuration
│   └── tradutor.py              # Translation logic
├── requirements.txt             # Dependencies
├── requirements-dev.txt         # Dev dependencies
├── run.sh                       # Linux/macOS launcher
├── run.bat                      # Windows launcher
├── install.bat                  # Windows installer
├── build.bat                    # Windows build script
├── manage_venv.sh               # Virtual env manager
├── exemplo_uso.py               # Usage examples
├── dados_teste.csv              # Test data
├── tradutor.spec                # PyInstaller spec
└── README.md                    # Documentation
```

---

## Extending Functionality

### Adding New Features

#### 1. Create Feature Module
```python
# features/novo_recurso.py
class NovoRecurso:
    """New feature implementation."""
    
    def __init__(self, app):
        self.app = app
        
    def implementar_recurso(self):
        """Implement the new feature."""
        pass
```

#### 2. Integrate with Main Application
```python
# In app_customtkinter_ux.py
from features.novo_recurso import NovoRecurso

class TradutorCustomTkinterUX:
    def __init__(self):
        # ... existing code ...
        self.novo_recurso = NovoRecurso(self)
        
    def criar_interface(self):
        # ... existing code ...
        self.novo_recurso.criar_ui_components()
```

#### 3. Add UI Components
```python
def criar_ui_components(self):
    """Create UI components for new feature."""
    # Add buttons, menus, or other UI elements
    pass
```

### Modifying Existing Features

#### 1. Override Methods
```python
class TradutorCustomTkinterUX:
    def carregar_arquivo(self, filename, tipo):
        """Override file loading with custom logic."""
        # Custom preprocessing
        resultado = super().carregar_arquivo(filename, tipo)
        # Custom postprocessing
        return resultado
```

#### 2. Extend Configuration
```python
# In config/settings.json
{
  "novo_recurso": {
    "configuracao1": "valor1",
    "configuracao2": "valor2"
  }
}
```

#### 3. Add Event Handlers
```python
def criar_interface(self):
    # ... existing code ...
    
    # Add new event handlers
    self.novo_botao.bind("<Button-1>", self.novo_evento)
```

---

## Adding New File Formats

### 1. Create File Processor

```python
# processors/novo_formato.py
import pandas as pd

class NovoFormatoProcessor:
    """Processor for new file format."""
    
    def __init__(self, app):
        self.app = app
        
    def carregar_preview(self, filename):
        """Load preview of new format file."""
        try:
            # Load first 18 rows for preview
            df = pd.read_novo_formato(filename, nrows=18)
            return df
        except Exception as e:
            raise Exception(f"Failed to load {filename}: {e}")
    
    def carregar_completo(self, filename):
        """Load complete file for translation."""
        try:
            # Load complete file
            df = pd.read_novo_formato(filename)
            return df
        except Exception as e:
            raise Exception(f"Failed to load {filename}: {e}")
    
    def salvar_traduzido(self, df, filename):
        """Save translated data to new format."""
        try:
            df.to_novo_formato(filename, index=False)
        except Exception as e:
            raise Exception(f"Failed to save {filename}: {e}")
```

### 2. Register File Type

```python
# In app_customtkinter_ux.py
from processors.novo_formato import NovoFormatoProcessor

class TradutorCustomTkinterUX:
    def __init__(self):
        # ... existing code ...
        self.processors = {
            'CSV': None,  # Will be set dynamically
            'Excel': None,  # Will be set dynamically
            'SQLite': None,  # Will be set dynamically
            'NovoFormato': NovoFormatoProcessor(self)
        }
    
    def criar_selecao_tipo_arquivo(self, parent):
        """Add new file type to selection."""
        tipos = [
            ("CSV", "CSV"), 
            ("Excel", "Excel"), 
            ("SQLite", "SQLite"),
            ("Novo Formato", "NovoFormato")  # Add new type
        ]
```

### 3. Update File Loading Logic

```python
def carregar_arquivo(self, filename, tipo):
    """Load file with new format support."""
    if tipo == "NovoFormato":
        processor = self.processors['NovoFormato']
        self.df_preview = processor.carregar_preview(filename)
        self.df_full_path = filename
        self.df_tipo = "NovoFormato"
        self.df_tabela = None
    # ... existing code ...
```

### 4. Update Translation Logic

```python
def _executar_traducao(self, colunas_selecionadas):
    """Execute translation with new format support."""
    if self.df_tipo == "NovoFormato":
        self._traduzir_novo_formato_lotes(colunas_selecionadas, tradutor, tamanho_lote, delay)
    # ... existing code ...

def _traduzir_novo_formato_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate new format file in batches."""
    processor = self.processors['NovoFormato']
    # Implement batch translation logic
```

---

## Custom Translation Services

### 1. Create Translation Service

```python
# services/novo_servico_traducao.py
class NovoServicoTraducao:
    """Custom translation service implementation."""
    
    def __init__(self, config):
        self.config = config
        self.setup_service()
    
    def setup_service(self):
        """Initialize translation service."""
        # Setup API keys, endpoints, etc.
        pass
    
    def traduzir(self, texto, idioma_origem, idioma_destino):
        """Translate text using custom service."""
        try:
            # Implement translation logic
            resultado = self.chamar_api_traducao(texto, idioma_origem, idioma_destino)
            return resultado
        except Exception as e:
            raise Exception(f"Translation failed: {e}")
    
    def chamar_api_traducao(self, texto, idioma_origem, idioma_destino):
        """Call translation API."""
        # Implement API call
        pass
```

### 2. Integrate with Translation Engine

```python
# In app_customtkinter_ux.py
from services.novo_servico_traducao import NovoServicoTraducao

class TradutorCustomTkinterUX:
    def __init__(self):
        # ... existing code ...
        self.servicos_traducao = {
            'google': GoogleTranslator,
            'novo_servico': NovoServicoTraducao
        }
    
    def _executar_traducao(self, colunas_selecionadas):
        """Execute translation with custom service."""
        # Get selected service
        servico = self.config.get('servico_traducao', 'google')
        
        if servico == 'novo_servico':
            tradutor = self.servicos_traducao['novo_servico'](self.config)
        else:
            tradutor = self.servicos_traducao['google'](source=idioma_origem, target=idioma_destino)
        
        # Continue with translation...
```

### 3. Add Service Configuration

```python
# In config/settings.json
{
  "traducao": {
    "servico_padrao": "google",
    "servicos": {
      "google": {
        "api_key": "",
        "rate_limit": 100
      },
      "novo_servico": {
        "api_key": "your_api_key",
        "endpoint": "https://api.example.com/translate",
        "rate_limit": 50
      }
    }
  }
}
```

---

## UI Customization

### 1. Custom Themes

```python
# themes/tema_personalizado.py
class TemaPersonalizado:
    """Custom theme implementation."""
    
    def __init__(self):
        self.cores = {
            'primary': '#your_color',
            'secondary': '#your_color',
            'accent': '#your_color',
            'text_primary': '#your_color',
            'text_secondary': '#your_color',
            'background': '#your_color',
            'glass': '#your_color'
        }
    
    def aplicar_tema(self, app):
        """Apply custom theme to application."""
        app.cores.update(self.cores)
        app.atualizar_ui_tema()
```

### 2. Custom UI Components

```python
# components/componente_personalizado.py
import customtkinter as ctk

class ComponentePersonalizado(ctk.CTkFrame):
    """Custom UI component."""
    
    def __init__(self, parent, **kwargs):
        super().__init__(parent, **kwargs)
        self.criar_componente()
    
    def criar_componente(self):
        """Create custom component UI."""
        # Add custom widgets
        pass
    
    def atualizar_estado(self, estado):
        """Update component state."""
        # Implement state updates
        pass
```

### 3. Layout Modifications

```python
def criar_interface_personalizada(self):
    """Create custom interface layout."""
    # Modify grid layout
    self.root.grid_columnconfigure(0, weight=1)
    self.root.grid_columnconfigure(1, weight=3)  # Wider central area
    self.root.grid_columnconfigure(2, weight=1)
    
    # Add custom components
    self.criar_componente_personalizado()
```

---

## Testing

### 1. Unit Testing

```python
# tests/test_tradutor.py
import pytest
from app_customtkinter_ux import TradutorCustomTkinterUX

class TestTradutorCustomTkinterUX:
    """Test cases for main application class."""
    
    def setup_method(self):
        """Setup test environment."""
        self.app = TradutorCustomTkinterUX()
    
    def test_inicializacao(self):
        """Test application initialization."""
        assert self.app is not None
        assert self.app.config is not None
    
    def test_carregar_arquivo_csv(self):
        """Test CSV file loading."""
        # Test with sample CSV file
        pass
    
    def test_carregar_arquivo_excel(self):
        """Test Excel file loading."""
        # Test with sample Excel file
        pass
    
    def test_carregar_arquivo_sqlite(self):
        """Test SQLite file loading."""
        # Test with sample SQLite file
        pass
    
    def test_traducao_simples(self):
        """Test simple translation."""
        # Test translation functionality
        pass
```

### 2. Integration Testing

```python
# tests/test_integracao.py
import pytest
from app_customtkinter_ux import TradutorCustomTkinterUX

class TestIntegracao:
    """Integration test cases."""
    
    def test_fluxo_completo_csv(self):
        """Test complete CSV translation workflow."""
        app = TradutorCustomTkinterUX()
        
        # Load CSV file
        app.carregar_arquivo("test_data.csv", "CSV")
        
        # Select columns
        # Start translation
        # Verify results
        
    def test_fluxo_completo_excel(self):
        """Test complete Excel translation workflow."""
        # Similar to CSV test
        pass
```

### 3. Performance Testing

```python
# tests/test_performance.py
import pytest
import time
from app_customtkinter_ux import TradutorCustomTkinterUX

class TestPerformance:
    """Performance test cases."""
    
    def test_traducao_grande_arquivo(self):
        """Test translation of large file."""
        app = TradutorCustomTkinterUX()
        
        # Load large file
        inicio = time.time()
        app.carregar_arquivo("large_file.csv", "CSV")
        tempo_carregamento = time.time() - inicio
        
        # Verify loading time is reasonable
        assert tempo_carregamento < 10.0  # Should load in under 10 seconds
    
    def test_memoria_uso(self):
        """Test memory usage during translation."""
        # Monitor memory usage
        pass
```

### 4. Running Tests

```bash
# Run all tests
pytest

# Run with coverage
pytest --cov=app_customtkinter_ux

# Run specific test file
pytest tests/test_tradutor.py

# Run with verbose output
pytest -v
```

---

## Contributing

### 1. Development Workflow

#### Fork and Clone
```bash
# Fork repository on GitHub
# Clone your fork
git clone https://github.com/your-username/tradutor-dados-universal.git
cd tradutor-dados-universal

# Add upstream remote
git remote add upstream https://github.com/original-repo/tradutor-dados-universal.git
```

#### Create Feature Branch
```bash
# Create and switch to feature branch
git checkout -b feature/nova-funcionalidade

# Make changes
# Test changes
# Commit changes
git add .
git commit -m "feat: add new functionality"

# Push to your fork
git push origin feature/nova-funcionalidade
```

#### Create Pull Request
1. Go to GitHub repository
2. Click "New Pull Request"
3. Select your feature branch
4. Add description of changes
5. Submit pull request

### 2. Code Style

#### Python Style Guide
```python
# Follow PEP 8
# Use type hints
# Add docstrings
# Use meaningful variable names

def exemplo_funcao(parametro: str) -> bool:
    """
    Example function with proper documentation.
    
    Args:
        parametro: Description of parameter
        
    Returns:
        Description of return value
    """
    return True
```

#### Code Formatting
```bash
# Use black for code formatting
black app_customtkinter_ux.py

# Use flake8 for linting
flake8 app_customtkinter_ux.py

# Use mypy for type checking
mypy app_customtkinter_ux.py
```

### 3. Documentation

#### Code Documentation
```python
def metodo_complexo(self, parametro1: str, parametro2: int) -> dict:
    """
    Complex method with detailed documentation.
    
    This method performs a complex operation that involves
    multiple steps and returns a dictionary with results.
    
    Args:
        parametro1: String parameter with specific requirements
        parametro2: Integer parameter with valid range 1-100
        
    Returns:
        Dictionary containing:
            - 'success': Boolean indicating success
            - 'result': The actual result data
            - 'error': Error message if failed
            
    Raises:
        ValueError: If parametro2 is outside valid range
        RuntimeError: If operation fails
        
    Example:
        >>> app = TradutorCustomTkinterUX()
        >>> resultado = app.metodo_complexo("test", 50)
        >>> print(resultado['success'])
        True
    """
    pass
```

#### README Updates
- Update installation instructions
- Add new features to feature list
- Update usage examples
- Add troubleshooting information

### 4. Testing Requirements

#### Test Coverage
- Aim for 80%+ code coverage
- Test all public methods
- Test error conditions
- Test edge cases

#### Test Quality
- Use descriptive test names
- Test one thing per test
- Use fixtures for setup
- Mock external dependencies

### 5. Release Process

#### Version Bumping
```python
# In config/settings.json
{
  "aplicacao": {
    "versao": "2.2.0"  # Update version
  }
}
```

#### Changelog
```markdown
# Changelog

## [2.2.0] - 2024-01-15

### Added
- New file format support
- Custom translation service integration
- Performance improvements

### Changed
- Updated UI layout
- Improved error handling

### Fixed
- Memory leak in large file processing
- Translation accuracy issues
```

#### Release Checklist
- [ ] All tests pass
- [ ] Code coverage meets requirements
- [ ] Documentation is updated
- [ ] Version is bumped
- [ ] Changelog is updated
- [ ] Release notes are written

---

This developer guide provides comprehensive information for extending and contributing to the Tradutor de Dados Universal application. Follow these guidelines to ensure code quality and maintainability.