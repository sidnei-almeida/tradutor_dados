# 🧩 Component Reference - Tradutor de Dados Universal

## Table of Contents
- [UI Components](#ui-components)
- [Translation Engine](#translation-engine)
- [File Processors](#file-processors)
- [Configuration Components](#configuration-components)
- [Utility Components](#utility-components)

---

## UI Components

### Main Window (`TradutorCustomTkinterUX`)

The main application window with a 3-column layout optimized for productivity.

#### Layout Structure
```
┌─────────────────┬─────────────────┬─────────────────┐
│   Left Sidebar  │  Central Area   │  Right Sidebar  │
│   (Settings)    │  (Data Preview) │   (Activity)    │
├─────────────────┼─────────────────┼─────────────────┤
│                 │                 │                 │
│ • File Type     │ • Column        │ • Activity Log  │
│ • Languages     │   Selection     │ • Export Buttons│
│ • Advanced      │ • Data Preview  │ • Status Info   │
│   Settings      │ • Translation   │                 │
│ • Action Buttons│   Controls      │                 │
└─────────────────┴─────────────────┴─────────────────┘
```

#### Key Properties
- **Window Size**: Responsive (1200x800 default, 960x600 minimum)
- **Theme**: Dark with green accents
- **Resizable**: Yes, with minimum size constraints
- **Grid Layout**: 3 columns with weighted distribution

### Left Sidebar Components

#### File Type Selection (`criar_selecao_tipo_arquivo`)

**Purpose**: Allows users to select the type of dataset to load.

**Components**:
```python
# Radio buttons for file types
tipos = [("CSV", "CSV"), ("Excel", "Excel"), ("SQLite", "SQLite")]

# File selection button
btn_selecionar = ctk.CTkButton(
    text="Selecionar Arquivo",
    command=self.selecionar_arquivo
)
```

**Features**:
- Dynamic SQLite table selection
- File type validation
- Visual feedback on selection

#### Language Selection (`criar_selecao_idiomas`)

**Purpose**: Configure source and target languages for translation.

**Supported Languages**:
```python
idiomas = {
    'en': '🇺🇸 Inglês', 'pt': '🇧🇷 Português', 'es': '🇪🇸 Espanhol',
    'fr': '🇫🇷 Francês', 'de': '🇩🇪 Alemão', 'it': '🇮🇹 Italiano',
    'ja': '🇯🇵 Japonês', 'ko': '🇰🇷 Coreano', 'zh': '🇨🇳 Chinês',
    'ar': '🇸🇦 Árabe', 'hi': '🇮🇳 Hindi', 'ru': '🇷🇺 Russo'
}
```

**Components**:
- Source language dropdown
- Target language dropdown
- Real-time language switching

#### Advanced Settings (`criar_configuracoes_avancadas`)

**Purpose**: Configure translation parameters for optimal performance.

**Settings**:
- **Batch Size**: 5-50 rows per batch
- **Translation Delay**: 0.1-1.0 seconds between API calls

**Components**:
```python
# Batch size slider
self.slider_lote = ctk.CTkSlider(
    from_=5, to=50, number_of_steps=45,
    command=self.atualizar_label_lote
)

# Delay slider
self.slider_delay = ctk.CTkSlider(
    from_=100, to=1000, number_of_steps=18,
    command=self.atualizar_label_delay
)
```

### Central Area Components

#### Column Selection Card (`criar_card_selecao_colunas`)

**Purpose**: Display dataset columns and allow selection for translation.

**Features**:
- Dynamic checkbox generation
- Horizontal layout (6 columns per row)
- Auto-selection of first 3 columns
- Visual feedback for selections

**Layout**:
```python
# Dynamic checkbox creation
for col in self.colunas_originais:
    checkbox = ctk.CTkCheckBox(
        text=col,
        command=self.atualizar_selecao_colunas
    )
```

#### Data Preview Card (`criar_card_preview_dados`)

**Purpose**: Display dataset preview in a scrollable table format.

**Features**:
- Treeview with custom styling
- Auto-adjusting column widths
- Dark theme integration
- Scrollable content (vertical and horizontal)

**Table Configuration**:
```python
# Treeview styling
style.configure("Treeview",
    background=self.cores['glass'],
    foreground=self.cores['text_primary'],
    font=('Consolas', 9)
)
```

### Right Sidebar Components

#### Activity Log (`criar_log_atividades`)

**Purpose**: Display real-time activity logs and system messages.

**Features**:
- Timestamped entries
- Scrollable text area
- Clear log functionality
- Export buttons

**Log Format**:
```
[HH:MM:SS] Message content
```

#### Status Bar (`criar_barra_status`)

**Purpose**: Display current status and progress information.

**Components**:
- Status text (left)
- Progress bar with percentage (center)
- Translation status (right)

---

## Translation Engine

### Core Translation Class

The translation system is built around the `GoogleTranslator` from the `deep-translator` library.

#### Initialization
```python
tradutor = GoogleTranslator(source=idioma_origem, target=idioma_destino)
```

#### Batch Processing Architecture

The translation engine uses a sophisticated batch processing system:

1. **File Reading**: Loads data in configurable batches
2. **Translation**: Processes each batch through Google Translator
3. **Saving**: Incrementally saves translated data
4. **Memory Management**: Releases memory after each batch

#### Translation Methods

##### CSV Translation (`_traduzir_csv_lotes`)
```python
def _traduzir_csv_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate CSV file in memory-efficient batches."""
```

**Process**:
1. Count total rows in file
2. Read file in batches using `pd.read_csv()`
3. Translate selected columns
4. Save batch to output file
5. Update progress

##### Excel Translation (`_traduzir_excel_lotes`)
```python
def _traduzir_excel_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate Excel file using openpyxl for memory efficiency."""
```

**Process**:
1. Load workbook in read-only mode
2. Process rows in batches
3. Translate selected columns
4. Update progress

##### SQLite Translation (`_traduzir_sqlite_lotes`)
```python
def _traduzir_sqlite_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    """Translate SQLite database using SQL queries."""
```

**Process**:
1. Connect to SQLite database
2. Use LIMIT and OFFSET for batching
3. Translate selected columns
4. Update progress

### Progress Monitoring System

#### Queue-Based Progress Updates
```python
# Progress queue for thread-safe communication
self.progress_queue = queue.Queue()

# Monitor progress in main thread
def monitorar_progresso(self):
    while not self.progress_queue.empty():
        tipo, mensagem = self.progress_queue.get_nowait()
        # Update UI based on message type
```

#### Progress Message Types
- `progresso`: Update progress bar percentage
- `erro`: Display error message
- `concluido`: Translation completed
- `parada`: Translation stopped by user

---

## File Processors

### CSV Processor

#### File Loading
```python
def carregar_arquivo(self, filename: str, tipo: str):
    if tipo == "CSV":
        # Load first 18 rows for preview
        self.df_preview = pd.read_csv(filename, nrows=18)
```

#### Batch Processing
```python
def _traduzir_csv_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    # Count total rows
    total_linhas = sum(1 for _ in open(self.df_full_path, 'r', encoding='utf-8')) - 1
    
    # Process in batches
    for i in range(0, total_linhas, tamanho_lote):
        df_lote = pd.read_csv(self.df_full_path, skiprows=i+1, nrows=tamanho_lote)
        # Translate and save
```

### Excel Processor

#### File Loading
```python
def carregar_arquivo(self, filename: str, tipo: str):
    if tipo == "Excel":
        # Load first 18 rows for preview
        self.df_preview = pd.read_excel(filename, nrows=18)
```

#### Batch Processing
```python
def _traduzir_excel_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    from openpyxl import load_workbook
    
    wb = load_workbook(self.df_full_path, read_only=True)
    ws = wb.active
    
    # Process rows in batches
    for i in range(0, total_linhas, tamanho_lote):
        # Read batch of rows
        dados_lote = []
        for row_idx in range(i + 2, min(i + 2 + tamanho_lote, total_linhas + 2)):
            row_data = [ws.cell(row=row_idx, column=col_idx).value 
                       for col_idx in range(1, len(self.colunas_originais) + 1)]
            dados_lote.append(row_data)
```

### SQLite Processor

#### Database Connection
```python
def carregar_arquivo(self, filename: str, tipo: str):
    if tipo == "SQLite":
        # Get table selection
        tabela = self.obter_tabela_sqlite(filename)
        if not tabela:
            return
        
        conn = sqlite3.connect(filename)
        # Load preview
        self.df_preview = pd.read_sql_query(f"SELECT * FROM {tabela} LIMIT 18", conn)
```

#### Batch Processing
```python
def _traduzir_sqlite_lotes(self, colunas_selecionadas, tradutor, tamanho_lote, delay):
    conn = sqlite3.connect(self.df_full_path)
    
    # Count total rows
    cursor = conn.cursor()
    cursor.execute(f"SELECT COUNT(*) FROM {self.df_tabela}")
    total_linhas = cursor.fetchone()[0]
    
    # Process in batches
    for i in range(0, total_linhas, tamanho_lote):
        query = f"SELECT * FROM {self.df_tabela} LIMIT {tamanho_lote} OFFSET {i}"
        df_lote = pd.read_sql_query(query, conn)
```

---

## Configuration Components

### Settings Management

#### Configuration Structure
```python
self.config = {
    'idioma_origem': 'en',
    'idioma_destino': 'pt',
    'tamanho_lote': 15,
    'delay_traducao': 0.3
}
```

#### Settings Persistence
```python
def salvar_configuracoes(self):
    """Save current configuration to settings.json."""
    config_file = Path("settings.json")
    with open(config_file, 'w', encoding='utf-8') as f:
        json.dump(self.config, f, indent=2, ensure_ascii=False)
```

### Theme Configuration

#### Color Scheme
```python
self.cores = {
    'primary': '#10b981',           # Green for primary actions
    'primary_hover': '#059669',     # Darker green on hover
    'secondary': '#1a202c',         # Dark gray for secondary elements
    'accent': '#ef4444',            # Red for warnings/errors
    'accent_hover': '#dc2626',      # Darker red on hover
    'warning': '#f59e0b',           # Orange for warnings
    'warning_hover': '#d97706',     # Darker orange on hover
    'transparent': 'transparent',   # Transparent
    'semi_transparent': '#0f1419',  # Semi-transparent dark
    'glass': '#1a202c',             # Glass effect background
    'text_primary': '#f9fafb',      # Light text
    'text_secondary': '#cbd5e1',    # Secondary text
    'text_muted': '#94a3b8',        # Muted text
    'border': '#2d3748'             # Border color
}
```

#### Theme Application
```python
# Set dark appearance mode
ctk.set_appearance_mode("dark")

# Configure main window
self.root.configure(fg_color="#000000")

# Apply theme to components
component.configure(
    fg_color=self.cores['glass'],
    text_color=self.cores['text_primary']
)
```

---

## Utility Components

### Dialog System

#### Custom Dialog Factory
```python
def mostrar_dialogo_personalizado(self, titulo, mensagem, tipo="info"):
    """Create custom styled dialog matching application theme."""
    
    # Dialog configuration based on type
    if tipo == "info":
        cor_primaria = self.cores['primary']
        icone = "i"
    elif tipo == "warning":
        cor_primaria = self.cores['warning']
        icone = "!"
    elif tipo == "error":
        cor_primaria = self.cores['danger']
        icone = "x"
```

#### Confirmation Dialog
```python
def mostrar_confirmacao_personalizada(self, titulo, mensagem):
    """Create Yes/No confirmation dialog."""
    
    # Dialog with Yes/No buttons
    btn_sim = ctk.CTkButton(
        text="Sim",
        command=lambda: self._confirmar_dialogo(dialog, resposta, True)
    )
    btn_nao = ctk.CTkButton(
        text="Não",
        command=lambda: self._confirmar_dialogo(dialog, resposta, False)
    )
```

### Logging System

#### Activity Logger
```python
def log_atividade(self, mensagem):
    """Add timestamped message to activity log."""
    timestamp = datetime.now().strftime("%H:%M:%S")
    log_entry = f"[{timestamp}] {mensagem}\n"
    
    self.textbox_log.insert("end", log_entry)
    self.textbox_log.see("end")
```

#### Log Management
```python
def limpar_log(self):
    """Clear all messages from activity log."""
    self.textbox_log.delete("0.0", "end")
    self.log_atividade("Log limpo")
```

### File Management

#### File Selection
```python
def selecionar_arquivo(self):
    """Open file dialog based on selected file type."""
    tipo = self.tipo_arquivo.get()
    
    if tipo == "CSV":
        filename = filedialog.askopenfilename(
            title="Selecionar arquivo CSV",
            filetypes=[("CSV", "*.csv"), ("Todos", "*.*")]
        )
    elif tipo == "Excel":
        filename = filedialog.askopenfilename(
            title="Selecionar arquivo Excel",
            filetypes=[("Excel", "*.xlsx *.xls"), ("Todos", "*.*")]
        )
    elif tipo == "SQLite":
        filename = filedialog.askopenfilename(
            title="Selecionar banco SQLite",
            filetypes=[("SQLite", "*.db *.sqlite *.sqlite3"), ("Todos", "*.*")]
        )
```

#### Export Management
```python
def exportar_resultado(self, formato):
    """Export translated results to specified format."""
    if formato == "CSV":
        # Copy translated CSV file
        shutil.copy2(self.arquivo_saida, filename)
    elif formato == "Excel":
        # Convert CSV to Excel
        df_traduzido = pd.read_csv(self.arquivo_saida)
        df_traduzido.to_excel(filename, index=False)
```

---

## Component Integration

### Event Handling

#### Button Events
```python
# File selection button
btn_selecionar.bind("<Button-1>", self.selecionar_arquivo)

# Translation buttons
self.btn_iniciar.configure(command=self.iniciar_traducao)
self.btn_parar.configure(command=self.parar_traducao)

# Export buttons
btn_csv.configure(command=lambda: self.exportar_resultado('CSV'))
btn_excel.configure(command=lambda: self.exportar_resultado('Excel'))
```

#### Slider Events
```python
# Batch size slider
self.slider_lote.configure(command=self.atualizar_label_lote)

# Delay slider
self.slider_delay.configure(command=self.atualizar_label_delay)
```

#### ComboBox Events
```python
# Language selection
self.combo_idioma_origem.bind("<<ComboboxSelected>>", self.atualizar_idioma_origem)
self.combo_idioma_destino.bind("<<ComboboxSelected>>", self.atualizar_idioma_destino)
```

### State Management

#### Application State
```python
# Dataset state
self.df = None                    # Full dataset (for compatibility)
self.df_preview = None            # Preview dataset (18 rows)
self.df_full_path = None          # Full file path
self.df_tipo = None               # File type
self.df_tabela = None             # SQLite table name

# Translation state
self.traducao_ativa = False       # Translation in progress
self.thread_traducao = None       # Translation thread
self.progress_queue = queue.Queue()  # Progress communication

# UI state
self.colunas_originais = []       # Original column names
self.colunas_traduzidas = []      # Translated column names
self.checkboxes_colunas = {}      # Column selection checkboxes
```

#### State Updates
```python
def atualizar_interface_dataset(self, filename: str = ""):
    """Update UI components based on loaded dataset."""
    if self.df_preview is None:
        return
    
    # Create column checkboxes
    self.criar_checkboxes_colunas()
    
    # Update dataset info
    info_txt = f"📁 {os.path.basename(filename)} | 📊 {len(self.df_preview):,} linhas | 🗂️ {len(self.colunas_originais)} colunas"
    self.label_info_dataset.configure(text=info_txt)
```

---

## Performance Optimization

### Memory Management
- **Batch Processing**: Configurable batch sizes (5-50 rows)
- **Memory Release**: Explicit deletion after each batch
- **Preview Limitation**: Only 18 rows loaded for preview

### UI Responsiveness
- **Threading**: Translation runs in separate thread
- **Queue Communication**: Thread-safe progress updates
- **Non-blocking Operations**: UI remains responsive during translation

### Translation Efficiency
- **API Rate Limiting**: Configurable delays between calls
- **Error Handling**: Graceful failure recovery
- **Progress Tracking**: Real-time progress updates

---

## Customization

### Theme Customization
```python
# Modify color scheme
self.cores['primary'] = '#your_color'
self.cores['secondary'] = '#your_color'

# Apply theme changes
self.atualizar_tema()
```

### Layout Customization
```python
# Modify grid weights
self.root.grid_columnconfigure(0, weight=1)  # Left sidebar
self.root.grid_columnconfigure(1, weight=2)  # Central area
self.root.grid_columnconfigure(2, weight=1)  # Right sidebar
```

### Functionality Extension
```python
# Add custom file processors
def processar_arquivo_customizado(self, filename, tipo):
    """Custom file processing logic."""
    pass

# Add custom translation methods
def traduzir_com_servico_customizado(self, texto, idioma_origem, idioma_destino):
    """Custom translation service integration."""
    pass
```

---

This component reference provides detailed information about all major components in the Tradutor de Dados Universal application, enabling developers to understand, modify, and extend the system effectively.