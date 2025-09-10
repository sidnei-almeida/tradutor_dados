# 📖 Usage Guide - Tradutor de Dados Universal

## Table of Contents
- [Quick Start](#quick-start)
- [Basic Usage](#basic-usage)
- [Advanced Features](#advanced-features)
- [File Format Support](#file-format-support)
- [Configuration Options](#configuration-options)
- [Troubleshooting](#troubleshooting)
- [Best Practices](#best-practices)

---

## Quick Start

### 1. Installation

#### Windows
```batch
# Clone or download the project
git clone <repository-url>
cd tradutor-dados-universal

# Run installation script
install.bat

# Start the application
run.bat
```

#### Linux/macOS
```bash
# Clone or download the project
git clone <repository-url>
cd tradutor-dados-universal

# Make scripts executable
chmod +x run.sh

# Run the application
./run.sh
```

#### Manual Installation
```bash
# Create virtual environment
python -m venv venv

# Activate virtual environment
# Windows:
venv\Scripts\activate.bat
# Linux/macOS:
source venv/bin/activate

# Install dependencies
pip install -r requirements.txt

# Run the application
python app_customtkinter_ux.py
```

### 2. First Translation

1. **Select File Type**: Choose CSV, Excel, or SQLite
2. **Load Dataset**: Click "Selecionar Arquivo" and choose your file
3. **Select Columns**: Check the columns you want to translate
4. **Choose Languages**: Select source and target languages
5. **Start Translation**: Click "Iniciar Tradução"
6. **Export Results**: Use export buttons to save translated data

---

## Basic Usage

### Loading Different File Types

#### CSV Files
```python
# The application automatically detects CSV files
# Supported formats: .csv
# Encoding: UTF-8 (recommended)

# Example CSV structure:
# name,description,category
# Apple,Red fruit,Fruit
# Banana,Yellow fruit,Fruit
```

#### Excel Files
```python
# Supported formats: .xlsx, .xls
# The application reads the first worksheet by default

# Example Excel structure:
# | A | B | C |
# |---|---|---|
# | name | description | category |
# | Apple | Red fruit | Fruit |
# | Banana | Yellow fruit | Fruit |
```

#### SQLite Databases
```python
# Supported formats: .db, .sqlite, .sqlite3
# The application will prompt you to select a table

# Example SQLite structure:
# Table: products
# Columns: id, name, description, category
# Data: 1, 'Apple', 'Red fruit', 'Fruit'
```

### Language Configuration

#### Supported Language Pairs
The application supports translation between these languages:

| Language | Code | Flag |
|----------|------|------|
| English | en | 🇺🇸 |
| Portuguese | pt | 🇧🇷 |
| Spanish | es | 🇪🇸 |
| French | fr | 🇫🇷 |
| German | de | 🇩🇪 |
| Italian | it | 🇮🇹 |
| Japanese | ja | 🇯🇵 |
| Korean | ko | 🇰🇷 |
| Chinese | zh | 🇨🇳 |
| Arabic | ar | 🇸🇦 |
| Hindi | hi | 🇮🇳 |
| Russian | ru | 🇷🇺 |

#### Changing Languages
1. Use the dropdown menus in the left sidebar
2. Select source language (what your data is currently in)
3. Select target language (what you want to translate to)
4. Changes are applied immediately

### Column Selection

#### Selecting Columns for Translation
1. After loading a file, columns appear as checkboxes
2. Check the columns you want to translate
3. Uncheck columns you want to keep in original language
4. The first 3 columns are selected by default

#### Column Selection Tips
- **Text Columns**: Only select columns containing text data
- **ID Columns**: Don't translate ID or numeric columns
- **Mixed Columns**: Be careful with columns containing both text and numbers

### Starting Translation

#### Before Starting
- Ensure you have an internet connection
- Verify your file is loaded correctly
- Check that at least one column is selected
- Confirm source and target languages are correct

#### Translation Process
1. Click "Iniciar Tradução"
2. Confirm the translation settings in the dialog
3. Choose where to save the translated file
4. Monitor progress in the activity log
5. Wait for completion or stop if needed

#### During Translation
- **Progress Bar**: Shows percentage complete
- **Activity Log**: Displays real-time status updates
- **Stop Button**: Allows safe interruption
- **Status Text**: Shows current operation

---

## Advanced Features

### Batch Processing Configuration

#### Batch Size Settings
```python
# Adjust batch size for optimal performance
# Range: 5-50 rows per batch
# Default: 15 rows

# For large files (>10,000 rows):
# - Use smaller batches (5-10) for better memory management
# - Use larger batches (20-30) for faster processing

# For small files (<1,000 rows):
# - Use larger batches (30-50) for efficiency
```

#### Translation Delay
```python
# Configure delay between API calls
# Range: 0.1-1.0 seconds
# Default: 0.3 seconds

# For rate-limited APIs:
# - Use longer delays (0.5-1.0 seconds)
# - Prevents API blocking

# For fast processing:
# - Use shorter delays (0.1-0.3 seconds)
# - Faster translation but higher API usage
```

### Memory Management

#### Large File Processing
```python
# The application automatically manages memory by:
# 1. Processing files in batches
# 2. Releasing memory after each batch
# 3. Saving results incrementally
# 4. Limiting preview to 18 rows

# For very large files (>100,000 rows):
# - Use smaller batch sizes (5-10)
# - Increase translation delay (0.5-1.0)
# - Monitor system memory usage
```

#### Memory Optimization Tips
- Close other applications during translation
- Use SSD storage for better performance
- Ensure sufficient RAM (4GB+ recommended)
- Process files during off-peak hours

### Error Handling and Recovery

#### Common Errors and Solutions

##### File Loading Errors
```
Error: "Failed to load file"
Solution: 
- Check file format is supported
- Ensure file is not corrupted
- Verify file permissions
- Try saving file in different format
```

##### Translation Errors
```
Error: "Translation failed"
Solution:
- Check internet connection
- Verify API service availability
- Increase translation delay
- Try smaller batch sizes
```

##### Memory Errors
```
Error: "Out of memory"
Solution:
- Reduce batch size
- Close other applications
- Process file in smaller chunks
- Use 64-bit Python if available
```

#### Recovery Procedures
1. **Translation Interruption**: Click "Parar Tradução" to stop safely
2. **File Corruption**: Reload original file and restart
3. **API Blocking**: Wait 15-30 minutes before retrying
4. **Memory Issues**: Restart application and use smaller batches

### Export Options

#### CSV Export
```python
# Exports translated data as CSV file
# Format: UTF-8 encoding, comma-separated
# Structure: Original columns + translated columns

# Example output:
# name,name_traduzido,description,description_traduzido
# Apple,Maçã,Red fruit,Fruta vermelha
# Banana,Banana,Yellow fruit,Fruta amarela
```

#### Excel Export
```python
# Converts translated CSV to Excel format
# Format: .xlsx with UTF-8 encoding
# Structure: Same as CSV but in Excel format

# Benefits:
# - Better formatting options
# - Easier to view and edit
# - Preserves data types
```

---

## File Format Support

### CSV Files

#### Supported Formats
- **Encoding**: UTF-8 (recommended), UTF-16, Latin-1
- **Separators**: Comma (,), Semicolon (;), Tab (\t)
- **Line Endings**: Windows (\r\n), Unix (\n), Mac (\r)

#### CSV Best Practices
```csv
# Use UTF-8 encoding
# Include header row
# Escape special characters
# Use consistent separators

# Example:
name,description,category,price
"Apple","Red fruit","Fruit","1.50"
"Banana","Yellow fruit","Fruit","0.80"
```

#### CSV Limitations
- No data type preservation
- Limited formatting options
- Size limitations (1GB+ files may be slow)

### Excel Files

#### Supported Formats
- **Excel 2007+**: .xlsx (recommended)
- **Excel 97-2003**: .xls (legacy support)
- **Worksheets**: First worksheet only
- **Data Types**: Text, numbers, dates

#### Excel Best Practices
```python
# Use .xlsx format for better compatibility
# Keep data in first worksheet
# Use clear column headers
# Avoid merged cells
# Limit file size (<100MB recommended)
```

#### Excel Limitations
- File size restrictions
- Complex formatting may cause issues
- Only first worksheet is processed

### SQLite Databases

#### Supported Formats
- **SQLite 3**: .db, .sqlite, .sqlite3
- **Tables**: Any table with text columns
- **Data Types**: All SQLite data types supported
- **Encoding**: UTF-8 (recommended)

#### SQLite Best Practices
```sql
-- Use UTF-8 encoding
-- Create clear table structure
-- Use appropriate data types
-- Index frequently queried columns

-- Example table:
CREATE TABLE products (
    id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    description TEXT,
    category TEXT
);
```

#### SQLite Limitations
- Single table processing only
- No complex queries supported
- File must be accessible locally

---

## Configuration Options

### Application Settings

#### Interface Settings
```json
{
  "interface": {
    "tema": "dark",
    "tamanho_padrao": {
      "largura": 1400,
      "altura": 900
    },
    "tamanho_minimo": {
      "largura": 1000,
      "altura": 700
    }
  }
}
```

#### Translation Settings
```json
{
  "traducao": {
    "configuracoes_padrao": {
      "idioma_origem": "en",
      "idioma_destino": "pt",
      "tamanho_lote": 15,
      "delay_traducao": 0.3
    },
    "limites": {
      "tamanho_lote_min": 5,
      "tamanho_lote_max": 50,
      "delay_min": 0.1,
      "delay_max": 1.0
    }
  }
}
```

#### Performance Settings
```json
{
  "performance": {
    "max_linhas_visualizacao": 50,
    "timeout_traducao": 30,
    "max_tentativas": 3,
    "pausa_entre_lotes": true
  }
}
```

### Customizing Settings

#### Modifying Configuration
```python
# Access configuration
config = app.config

# Modify settings
config['tamanho_lote'] = 20
config['delay_traducao'] = 0.5
config['idioma_origem'] = 'es'
config['idioma_destino'] = 'pt'

# Save changes
app.salvar_configuracoes()
```

#### Persistent Settings
- Settings are automatically saved to `settings.json`
- Changes persist between application sessions
- Default settings are restored if file is deleted

---

## Troubleshooting

### Common Issues

#### Application Won't Start
```
Problem: "ModuleNotFoundError: No module named 'customtkinter'"
Solution: 
1. Ensure virtual environment is activated
2. Run: pip install -r requirements.txt
3. Check Python version (3.8+ required)
```

#### File Loading Issues
```
Problem: "Failed to load file"
Solution:
1. Check file format is supported
2. Verify file is not corrupted
3. Ensure file permissions allow reading
4. Try different file format
```

#### Translation Problems
```
Problem: "Translation failed"
Solution:
1. Check internet connection
2. Verify API service is available
3. Increase translation delay
4. Try smaller batch sizes
5. Check if API rate limit is exceeded
```

#### Memory Issues
```
Problem: "Out of memory"
Solution:
1. Reduce batch size to 5-10
2. Close other applications
3. Use 64-bit Python
4. Process file in smaller chunks
5. Increase system RAM
```

#### UI Issues
```
Problem: "Interface not displaying correctly"
Solution:
1. Check display resolution (minimum 1000x700)
2. Update graphics drivers
3. Try different display scaling
4. Restart application
```

### Debug Mode

#### Enabling Debug Logging
```python
# Modify settings.json
{
  "logging": {
    "nivel": "DEBUG",
    "salvar_log_arquivo": true,
    "arquivo_log": "tradutor_debug.log"
  }
}
```

#### Debug Information
- Detailed error messages
- API call logging
- Memory usage tracking
- Performance metrics

### Getting Help

#### Log Files
- Check `tradutor.log` for error details
- Enable debug logging for more information
- Include log files when reporting issues

#### System Information
- Python version
- Operating system
- Available memory
- File sizes and formats

---

## Best Practices

### File Preparation

#### Before Translation
1. **Clean Data**: Remove unnecessary columns
2. **Check Encoding**: Use UTF-8 for best results
3. **Backup Files**: Keep original files safe
4. **Test Small**: Try with small sample first
5. **Validate Structure**: Ensure consistent data format

#### Data Quality
```python
# Good data structure:
# - Clear column headers
# - Consistent data types
# - No special characters in headers
# - Proper encoding (UTF-8)

# Example:
name,description,category
Apple,Red fruit,Fruit
Banana,Yellow fruit,Fruit
```

### Translation Strategy

#### Column Selection
- **Translate**: Text columns, descriptions, names
- **Don't Translate**: IDs, numbers, codes, URLs
- **Be Careful**: Mixed content columns

#### Batch Size Optimization
```python
# Small files (<1,000 rows): 30-50 rows per batch
# Medium files (1,000-10,000 rows): 15-25 rows per batch
# Large files (>10,000 rows): 5-15 rows per batch
# Very large files (>100,000 rows): 5-10 rows per batch
```

#### Translation Quality
- **Review Results**: Check translated output
- **Handle Errors**: Fix failed translations manually
- **Validate Accuracy**: Spot-check translations
- **Update Settings**: Adjust based on results

### Performance Optimization

#### System Resources
- **RAM**: 4GB+ recommended for large files
- **Storage**: SSD preferred for better performance
- **Network**: Stable internet connection required
- **CPU**: Multi-core processor recommended

#### Processing Strategy
```python
# For large datasets:
# 1. Process during off-peak hours
# 2. Use smaller batch sizes
# 3. Increase translation delays
# 4. Monitor system resources
# 5. Save progress frequently
```

#### Memory Management
- Close unnecessary applications
- Use 64-bit Python for large files
- Process files in chunks if needed
- Monitor memory usage during translation

### Quality Assurance

#### Translation Validation
1. **Spot Check**: Review random samples
2. **Compare**: Check against original text
3. **Context**: Ensure translations make sense
4. **Consistency**: Verify consistent terminology
5. **Format**: Check for formatting issues

#### Error Handling
- **Failed Translations**: Identify and fix manually
- **API Errors**: Wait and retry
- **Memory Issues**: Adjust batch sizes
- **File Errors**: Verify file integrity

### Maintenance

#### Regular Tasks
- **Update Dependencies**: Keep packages current
- **Clear Logs**: Remove old log files
- **Backup Settings**: Save configuration files
- **Test Functionality**: Verify features work

#### Long-term Usage
- **Monitor Performance**: Track translation speeds
- **Update Settings**: Adjust based on experience
- **Document Changes**: Keep track of modifications
- **Plan Upgrades**: Consider new features

---

This usage guide provides comprehensive information for using the Tradutor de Dados Universal application effectively, from basic operations to advanced features and troubleshooting.