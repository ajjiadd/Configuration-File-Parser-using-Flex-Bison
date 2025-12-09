````markdown
# ⚙️ Configuration File Parser using Flex Bison

A robust **Configuration File Parser** built using **C**, **Flex** (Lexical Analyzer), and **Bison** (Parser Generator). This tool reads configuration files (similar to `.ini` format) containing sections, key-value pairs (strings & numbers), and comments, then stores them in a structured data structure (Linked List) for usage.

---

## 🚀 Features

- **Section Support:** Handles sections like `[Database]`, `[Server]`.
- **Data Types:** Supports both **String** (`"text"`) and **Numeric** (`123`, `54.5`) values.
- **Comment Handling:** Ignores comments starting with `#` (Shell style) or `//` (C++ style).
- **Error Handling:** Detects syntax errors and reports specific line numbers.
- **Memory Management:** Efficiently uses dynamic memory allocation (Linked Lists) in C.

---

## 📂 Project Structure

| File | Description |
| :--- | :--- |
| `config.l` | **Flex** file: Defines tokens (lexical rules) for the parser. |
| `config.y` | **Bison** file: Defines the grammar rules and parsing logic. |
| `main.c` | **C** source: Manages memory, stores data, and prints the output. |
| `input.conf` | Example configuration file to test the parser. |
| `build_and_run.bat` | Automated script to compile and run the project on Windows. |

---

## 🛠️ Prerequisites

To run this project, you need the following installed on your system:
1.  **GCC Compiler** (MinGW for Windows).
2.  **Flex** (Lexical Analyzer).
3.  **Bison** (Parser Generator).

---

## 💻 How to Build and Run

### Option 1: One-Click Run (Windows)
Simply double-click the `build_and_run.bat` file. It will automatically:
1.  Clean old files.
2.  Run Flex & Bison.
3.  Compile with GCC.
4.  Execute the parser with `input.conf`.

### Option 2: Manual Compilation (Command Line)
Open your terminal/command prompt in the project folder and run:

```bash
# 1. Generate Lexer
flex config.l

# 2. Generate Parser
bison -d config.y

# 3. Compile everything with GCC
gcc main.c config.tab.c lex.yy.c -o config_parser.exe

# 4. Run the application
config_parser.exe input.conf
````

-----

## 📝 Input File Example (`input.conf`)

```ini
# Global Settings
debug = "true"

[database]
host = "localhost"
port = 5432
// Connection timeout in seconds
timeout = 30.5
```

-----

## 📊 Expected Output

```text
Starting parsing...
SAVED: [Global] Key: debug, Value: true (STRING)
SAVED: [database] Key: host, Value: localhost (STRING)
SAVED: [database] Key: port, Value: 5432.00 (NUMBER)
SAVED: [database] Key: timeout, Value: 30.50 (NUMBER)

--- Final Parsed Configuration ---
[database] timeout = 30.50 (Type: NUMBER)
[database] port = 5432.00 (Type: NUMBER)
[database] host = localhost (Type: STRING)
[Global] debug = true (Type: STRING)
----------------------------------
```

-----

## 🧠 How It Works (Workflow)

1.  **Lexical Analysis (Flex):** Scans the `input.conf` file character by character and groups them into "Tokens" (e.g., `IDENTIFIER`, `EQUAL`, `NUMBER`).
2.  **Syntax Analysis (Bison):** Takes these tokens and checks if they follow the defined grammatical rules (e.g., `KEY = VALUE`).
3.  **Semantic Action (C):** If the grammar matches, C functions are called to store the data in a Linked List.

-----

## 📜 License

This project is open-source and available for educational purposes.

```
```