# Mini Compiler for Tiny C Language

A beginner-friendly compiler project developed using **C, Flex, and Bison** as part of the Compiler Design subject.

The project demonstrates the basic working of a compiler, including lexical analysis, syntax analysis, and syntax error detection for a small subset of the C programming language.

## 1. Project Overview

A compiler translates source code into another form by analyzing its structure and checking whether it follows the language grammar.

This project implements a basic compiler for a simplified version of C, called Tiny C.

The compiler reads a source file (`.tc`) and checks whether the program follows the supported syntax rules.

## 2. Features

- Lexical analysis using Flex.
- Syntax analysis using Bison.
- Recognition of basic data types: `int`, `float`, and `char`.
- Variable declarations.
- Assignment statements.
- Basic arithmetic expressions.
- Return statements.
- Syntax error detection.
- Compilation success and failure messages.

## 3. Technologies Used

| Technology | Purpose |
|---|---|
| C | Main programming language |
| Flex | Lexical analysis |
| Bison | Syntax analysis |
| GCC | C compiler |
| Make | Build automation |
| VS Code | Development environment |
| Ubuntu / WSL | Development environment |

## 4. Project Structure

```text
Mini-Compiler-Tiny-C/
│
├── main.c          # Main compiler program
├── lexer.l         # Lexical analyzer rules
├── parser.y        # Grammar and syntax rules
├── Makefile        # Build instructions
├── test.tc         # Sample input program
├── README.md       # Project documentation
└── .gitignore      # Files excluded from Git
```

Generated files such as `lex.yy.c`, `parser.tab.c`, and the `tinyc` executable are created during the build process.

## 5. Requirements

Before running the project, install:

- GCC
- Flex
- Bison
- Make

On Ubuntu or WSL, install them using:

```bash
sudo apt update
sudo apt install gcc flex bison make
```

## 6. How to Run the Project

**Step 1: Clone the repository**

```bash
git clone https://github.com/Sukanta05/Mini-Compiler-Tiny-C.git
```

**Step 2: Open the project directory**

```bash
cd Mini-Compiler-Tiny-C
```

**Step 3: Build the compiler**

```bash
make
```

**Step 4: Run the compiler**

```bash
./tinyc test.tc
```

## 7. Sample Input

Create a file named `test.tc`:

```c
int main() {
    int a;
    int b;
    return 10;
}
```

## 8. Sample Output

Successful compilation:

```text
===== TINY C COMPILER =====

Starting compilation...

Compilation Successful!
No syntax errors found.
```

Example of invalid syntax:

```c
int main() {
    int a = ;
    return 0;
}
```

Expected error output:

```text
===== TINY C COMPILER =====

Starting compilation...

Syntax Error: syntax error

Compilation Failed!
```

## 9. Current Limitations

This project currently implements a basic syntax checker for a subset of C.

The following features are not yet fully implemented:

- Semantic analysis.
- Symbol table management.
- Intermediate code generation.
- Code optimization.
- Machine code generation.
- Execution of compiled programs.

## 10. Future Improvements

Possible improvements include:

- Supporting initialized variable declarations.
- Implementing semantic analysis.
- Detecting undeclared and duplicate variables.
- Generating intermediate code.
- Adding more C language constructs.
- Improving error messages.
- Implementing code generation.

## 11. Learning Outcomes

Through this project, the following compiler design concepts can be explored:

- Structure and phases of a compiler.
- Lexical analysis.
- Syntax analysis.
- Token recognition.
- Grammar rules and parsing.
- Error detection.

## 12. Repository

**GitHub:** https://github.com/Sukanta05/Mini-Compiler-Tiny-C

---

*Developed as an academic Compiler Design project.*