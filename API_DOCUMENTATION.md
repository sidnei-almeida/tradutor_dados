# 📚 API Documentation - Tradutor de Dados Universal

## Table of Contents
- [Overview](#overview)
- [Main Application Class](#main-application-class)
- [UI Components](#ui-components)
- [Translation Methods](#translation-methods)
- [File Handling](#file-handling)
- [Configuration System](#configuration-system)
- [Utility Functions](#utility-functions)
- [Usage Examples](#usage-examples)
- [Error Handling](#error-handling)

---

## Overview

The **Tradutor de Dados Universal** is a modern desktop application built with Python and CustomTkinter for translating datasets (CSV, Excel, SQLite) using AI-powered translation services. The application provides a clean, dark-themed interface with efficient batch processing capabilities.

### Key Features
- **Multi-format support**: CSV, Excel, and SQLite databases
- **Batch processing**: Efficient memory management with configurable batch sizes
- **Real-time progress tracking**: Visual progress bars and activity logs
- **Modern UI**: Dark theme with CustomTkinter components
- **Error handling**: Robust error recovery and user feedback
- **Configuration management**: Persistent settings and preferences

---

## Main Application Class

### `TradutorCustomTkinterUX`

The main application class that orchestrates the entire translation workflow.

#### Constructor
```python
def __init__(self):
    """Initialize the TradutorCustomTkinterUX application."""
```

**Description**: Creates and configures the main application window with dark theme, initializes all UI components, and sets up the translation system.

**Parameters**: None

**Returns**: `TradutorCustomTkinterUX` instance

**Example**:
```python
from app_customtkinter_ux import TradutorCustomTkinterUX

# Create application instance
app = TradutorCustomTkinterUX()

# Run the application
app.run()
```

#### Public Methods

##### `run()`
```python
def run(self):
    """Execute the application main loop."""
```

**Description**: Starts the main event loop of the application.

**Parameters**: None

**Returns**: None

**Example**:
```python
app = TradutorCustomTkinterUX()
app.run()  # Starts the GUI application
```

##### `selecionar_arquivo()`
```python
def selecionar_arquivo(self):
    """Open file dialog to select dataset file."""
```

**Description**: Opens a file dialog based on the selected file type (CSV, Excel, or SQLite) and loads the dataset for preview.

**Parameters**: None

**Returns**: None

**File Types Supported**:
- CSV: `*.csv`
- Excel: `*.xlsx`, `*.xls`
- SQLite: `*.db`, `*.sqlite`, `*.sqlite3`

**Example**:
```python
# This method is called when user clicks "Selecionar Arquivo" button
# The file type is determined by the radio button selection
```

##### `iniciar_traducao()`
```python
def iniciar_traducao(self):
    """Start the translation process with selected columns."""
```

**Description**: Initiates the translation process for selected columns. Validates input, shows confirmation dialog, and starts background translation thread.

**Parameters**: None

**Returns**: None

**Prerequisites**:
- Dataset must be loaded
- At least one column must be selected for translation
- Source and target languages must be configured

**Example**:
```python
# User selects columns and clicks "Iniciar Tradução"
# Method validates selection and starts translation
```

##### `parar_traducao()`
```python
def parar_traducao(self):
    """Stop the ongoing translation process."""
```

**Description**: Safely stops the translation process, allowing the user to interrupt long-running operations.

**Parameters**: None

**Returns**: None

**Example**:
```python
# User clicks "Parar Tradução" during translation
# Method shows confirmation dialog and stops the process
```

##### `exportar_resultado(formato)`
```python
def exportar_resultado(self, formato):
    """Export translated results to specified format."""
```

**Description**: Exports the translated dataset to the specified format (CSV or Excel).

**Parameters**:
- `formato` (str): Export format - "CSV" or "Excel"

**Returns**: None

**Supported Formats**:
- CSV: Direct copy of translated file
- Excel: Conversion from CSV to Excel format

**Example**:
```python
# Export as CSV
app.exportar_resultado("CSV")

# Export as Excel
app.exportar_resultado("Excel")
```

---

## UI Components

### Sidebar Components

#### File Type Selection
```python
def criar_selecao_tipo_arquivo(self, parent):
    """Create file type selection component."""
```

**Components**:
- Radio buttons for CSV, Excel, SQLite
- File selection button
- Dynamic SQLite table selection (when applicable)

#### Language Selection
```python
def criar_selecao_idiomas(self, parent):
    """Create language selection component."""
```

**Components**:
- Source language dropdown
- Target language dropdown
- Supported languages: EN, PT, ES, FR, DE, IT, JA, KO, ZH, AR, HI, RU

#### Advanced Settings
```python
def criar_configuracoes_avancadas(self, parent):
    """Create advanced settings component."""
```

**Components**:
- Batch size slider (5-50)
- Translation delay slider (0.1-1.0 seconds)
- Real-time value display

### Central Area Components

#### Column Selection
```python
def criar_card_selecao_colunas(self, parent):
    """Create column selection card."""
```

**Components**:
- Dynamic checkboxes for dataset columns
- Select all/none functionality
- Start/Stop translation buttons

#### Data Preview
```python
def criar_card_preview_dados(self, parent):
    """Create data preview card."""
```

**Components**:
- Treeview table for data display
- Scrollable content area
- Column width auto-adjustment
- Dark theme styling

### Right Sidebar Components

#### Activity Log
```python
def criar_log_atividades(self, parent):
    """Create activity log component."""
```

**Components**:
- Scrollable text area for logs
- Clear log button
- Export buttons (CSV, Excel)
- Timestamped entries

#### Status Bar
```python
def criar_barra_status(self, parent):
    """Create status bar component."""
```

**Components**:
- Status text display
- Progress bar with percentage
- Translation status indicator

---

## Translation Methods

### Batch Processing

#### `_executar_traducao(colunas_selecionadas)`
```python
def _executar_traducao(self, colunas_selecionadas):
    """Execute translation in background thread."""
```

**Description**: Main translation method that runs in a separate thread to prevent UI blocking.

**Parameters**:
- `colunas_selecionadas` (list): List of column names to translate

**Returns**: None

**Process**:
1. Loads full dataset in batches
2. Translates selected columns using Google Translator
3. Saves results incrementally
4. Updates progress via queue system

#### `_traduzir_csv_lotes(colunas_selecionadas, tradutor, tamanho_lote, delay)`
```python
def _traduzir_csv_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate CSV file in batches for memory efficiency."""
```

**Description**: Processes CSV files in configurable batches to manage memory usage.

**Parameters**:
- `colunas_selecionadas` (list): Columns to translate
- `tradutor` (GoogleTranslator): Translation service instance
- `tamanho_lote` (int): Number of rows per batch
- `delay` (float): Delay between API calls in seconds

**Returns**: None

**Memory Management**:
- Reads file in chunks
- Processes and saves each batch
- Releases memory after each batch

#### `_traduzir_excel_lotes(colunas_selecionadas, tradutor, tamanho_lote, delay)`
```python
def _traduzir_excel_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate Excel file in batches."""
```

**Description**: Processes Excel files using openpyxl for memory-efficient reading.

**Parameters**:
- `colunas_selecionadas` (list): Columns to translate
- `tradutor` (GoogleTranslator): Translation service instance
- `tamanho_lote` (int): Number of rows per batch
- `delay` (float): Delay between API calls in seconds

**Returns**: None

#### `_traduzir_sqlite_lotes(colunas_selecionadas, tradutor, tamanho_lote, delay)`
```python
def _traduzir_sqlite_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate SQLite database in batches."""
```

**Description**: Processes SQLite databases using SQL queries with LIMIT and OFFSET.

**Parameters**:
- `colunas_selecionadas` (list): Columns to translate
- `tradutor` (GoogleTranslator): Translation service instance
- `tamanho_lote` (int): Number of rows per batch
- `delay` (float): Delay between API calls in seconds

**Returns**: None

### Translation Service Integration

#### Google Translator Setup
```python
# Translation service initialization
tradutor = GoogleTranslator(source=idioma_origem, target=idioma_destino)
```

**Supported Languages**:
- English (en) → Portuguese (pt)
- Spanish (es) → Portuguese (pt)
- French (fr) → Portuguese (pt)
- German (de) → Portuguese (pt)
- Italian (it) → Portuguese (pt)
- Japanese (ja) → Portuguese (pt)
- Korean (ko) → Portuguese (pt)
- Chinese (zh) → Portuguese (pt)
- Arabic (ar) → Portuguese (pt)
- Hindi (hi) → Portuguese (pt)
- Russian (ru) → Portuguese (pt)

---

## File Handling

### File Loading

#### `carregar_arquivo(filename, tipo)`
```python
def carregar_arquivo(self, filename: str, tipo: str):
    """Load dataset file for preview (first 18 rows only)."""
```

**Description**: Loads dataset file and creates preview for user interface.

**Parameters**:
- `filename` (str): Path to the dataset file
- `tipo` (str): File type - "CSV", "Excel", or "SQLite"

**Returns**: None

**Process**:
1. Validates file type
2. Loads first 18 rows for preview
3. Updates column selection interface
4. Displays data in preview table

**Example**:
```python
# Load CSV file
app.carregar_arquivo("data.csv", "CSV")

# Load Excel file
app.carregar_arquivo("data.xlsx", "Excel")

# Load SQLite database
app.carregar_arquivo("data.db", "SQLite")
```

#### `obter_tabela_sqlite(filename)`
```python
def obter_tabela_sqlite(self, filename: str):
    """Get table selection dialog for SQLite databases."""
```

**Description**: Shows dialog for selecting table when multiple tables exist in SQLite database.

**Parameters**:
- `filename` (str): Path to SQLite database file

**Returns**: `str` - Selected table name or None if cancelled

**Example**:
```python
# Get table selection from user
tabela = app.obter_tabela_sqlite("database.db")
if tabela:
    print(f"Selected table: {tabela}")
```

### File Export

#### `_salvar_lote_csv(df_lote, primeiro_lote)`
```python
def _salvar_lote_csv(self, df_lote, primeiro_lote=False):
    """Save translated batch to CSV file."""
```

**Description**: Saves translated data batch to CSV file with proper formatting.

**Parameters**:
- `df_lote` (DataFrame): Translated data batch
- `primeiro_lote` (bool): Whether this is the first batch (writes header)

**Returns**: None

**File Format**:
- UTF-8 encoding
- Comma-separated values
- Original columns + translated columns

---

## Configuration System

### Settings Management

#### `salvar_configuracoes()`
```python
def salvar_configuracoes(self):
    """Save current configuration to settings file."""
```

**Description**: Saves current application settings to `settings.json` file.

**Parameters**: None

**Returns**: None

**Settings Saved**:
- Batch size
- Translation delay
- Language preferences
- UI preferences

#### Configuration Structure
```json
{
  "idioma_origem": "en",
  "idioma_destino": "pt",
  "tamanho_lote": 15,
  "delay_traducao": 0.3
}
```

### UI Configuration

#### Color Scheme
```python
self.cores = {
    'primary': '#10b981',        # Green for primary actions
    'primary_hover': '#059669',  # Darker green on hover
    'secondary': '#1a202c',      # Dark gray for secondary elements
    'accent': '#ef4444',         # Red for warnings/errors
    'text_primary': '#f9fafb',   # Light text
    'text_secondary': '#cbd5e1', # Secondary text
    'glass': '#1a202c'           # Glass effect background
}
```

#### Theme Configuration
```python
# Dark theme setup
ctk.set_appearance_mode("dark")
self.root.configure(fg_color="#000000")
```

---

## Utility Functions

### Progress Monitoring

#### `monitorar_progresso()`
```python
def monitorar_progresso(self):
    """Monitor translation progress through message queue."""
```

**Description**: Continuously monitors progress queue and updates UI components.

**Parameters**: None

**Returns**: None

**Updates**:
- Progress bar percentage
- Status text
- Activity log entries
- Button states

### Dialog Management

#### `mostrar_dialogo_personalizado(titulo, mensagem, tipo)`
```python
def mostrar_dialogo_personalizado(self, titulo, mensagem, tipo="info"):
    """Show custom styled dialog box."""
```

**Description**: Displays custom-styled dialog boxes matching the application theme.

**Parameters**:
- `titulo` (str): Dialog title
- `mensagem` (str): Dialog message
- `tipo` (str): Dialog type - "info", "warning", "error"

**Returns**: `CTkToplevel` - Dialog window instance

**Dialog Types**:
- Info: Blue theme with "i" icon
- Warning: Orange theme with "!" icon
- Error: Red theme with "x" icon

#### `mostrar_confirmacao_personalizada(titulo, mensagem)`
```python
def mostrar_confirmacao_personalizada(self, titulo, mensagem):
    """Show custom confirmation dialog (Yes/No)."""
```

**Description**: Displays confirmation dialog with Yes/No buttons.

**Parameters**:
- `titulo` (str): Dialog title
- `mensagem` (str): Confirmation message

**Returns**: `bool` - True if user clicks "Yes", False otherwise

### Logging

#### `log_atividade(mensagem)`
```python
def log_atividade(self, mensagem):
    """Add message to activity log."""
```

**Description**: Adds timestamped message to the activity log.

**Parameters**:
- `mensagem` (str): Log message

**Returns**: None

**Log Format**:
```
[HH:MM:SS] Message content
```

#### `limpar_log()`
```python
def limpar_log(self):
    """Clear activity log."""
```

**Description**: Clears all messages from the activity log.

**Parameters**: None

**Returns**: None

---

## Usage Examples

### Basic Application Setup

```python
from app_customtkinter_ux import TradutorCustomTkinterUX

# Create and run application
app = TradutorCustomTkinterUX()
app.run()
```

### Programmatic File Loading

```python
# Load different file types
app.carregar_arquivo("products.csv", "CSV")
app.carregar_arquivo("inventory.xlsx", "Excel")
app.carregar_arquivo("database.db", "SQLite")
```

### Configuration Management

```python
# Update configuration
app.config['idioma_origem'] = 'en'
app.config['idioma_destino'] = 'pt'
app.config['tamanho_lote'] = 20
app.config['delay_traducao'] = 0.5

# Save configuration
app.salvar_configuracoes()
```

### Translation Process

```python
# Start translation (after loading file and selecting columns)
app.iniciar_traducao()

# Stop translation if needed
app.parar_traducao()

# Export results
app.exportar_resultado("CSV")
app.exportar_resultado("Excel")
```

### Custom Dialog Usage

```python
# Show information dialog
app.mostrar_dialogo_personalizado("Info", "Translation completed!", "info")

# Show warning dialog
app.mostrar_dialogo_personalizado("Warning", "Low memory available", "warning")

# Show error dialog
app.mostrar_dialogo_personalizado("Error", "Failed to load file", "error")

# Show confirmation dialog
if app.mostrar_confirmacao_personalizada("Confirm", "Delete all data?"):
    print("User confirmed deletion")
else:
    print("User cancelled deletion")
```

### Logging Activities

```python
# Log different types of activities
app.log_atividade("Application started")
app.log_atividade("File loaded: data.csv")
app.log_atividade("Translation started for 5 columns")
app.log_atividade("Translation completed successfully")

# Clear log
app.limpar_log()
```

---

## Error Handling

### Common Exceptions

#### File Loading Errors
```python
try:
    app.carregar_arquivo("invalid_file.txt", "CSV")
except Exception as e:
    app.mostrar_dialogo_personalizado("Error", f"Failed to load file: {e}", "error")
    app.log_atividade(f"ERROR loading file: {e}")
```

#### Translation Errors
```python
# Translation errors are handled automatically by the batch processing methods
# Failed translations are logged and original text is preserved
```

#### Configuration Errors
```python
try:
    app.salvar_configuracoes()
except Exception as e:
    app.mostrar_dialogo_personalizado("Error", f"Failed to save settings: {e}", "error")
```

### Error Recovery

The application includes several error recovery mechanisms:

1. **Translation Failures**: Original text is preserved when translation fails
2. **File Access Errors**: User is notified and can retry with different file
3. **Memory Issues**: Batch processing prevents memory overflow
4. **Network Issues**: Retry mechanism with exponential backoff
5. **UI Errors**: Graceful degradation with error messages

### Debugging

Enable debug logging by modifying the configuration:

```json
{
  "logging": {
    "nivel": "DEBUG",
    "salvar_log_arquivo": true,
    "arquivo_log": "tradutor_debug.log"
  }
}
```

---

## Performance Considerations

### Memory Management
- Files are processed in configurable batches (default: 15 rows)
- Memory is released after each batch
- Preview is limited to 18 rows to reduce memory usage

### Translation Optimization
- Configurable delay between API calls (default: 0.3 seconds)
- Batch processing reduces API calls
- Error handling prevents unnecessary retries

### UI Responsiveness
- Translation runs in separate thread
- Progress updates via queue system
- Non-blocking UI operations

---

## Dependencies

### Required Packages
```
pandas>=2.0.0
deep-translator>=1.11.0
openpyxl>=3.1.0
xlrd>=2.0.0
customtkinter>=5.2.0
```

### System Requirements
- Python 3.8+
- Tkinter (usually included with Python)
- Internet connection for translation services

---

## License

This project is licensed under the MIT License. See the LICENSE file for details.

---

## Support

For issues, questions, or contributions, please refer to the project repository or create an issue in the project's issue tracker.