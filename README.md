# MicroC Compiler

This repository contains a simplified C compiler calculator implementation that performs lexical analysis, syntax parsing, and perform the required operations.

## Overview

The calculator is built using Flex (for lexical analysis) and Yacc/Bison (for syntax parsing). It processes input code instruction for the calculator one at a time. It performs the following tasks:

1. **Lexical Analysis**: Tokenizes the input code using Flex
2. **Syntax Parsing**: Parses the tokens according to the microC grammar using Yacc
3. **Calculate the result**: Performs the operation and prints the result.

## Project Structure

The project consists of the following major components:

- `220101103.l`: The Flex file containing regular expressions and rules for tokenizing the input code
- `220101103.y`: The Yacc file containing the grammar rules and actions for parsing
- `Makefile`: Build configuration for compiling and testing the project

## Features

The microC compiler supports the following calculations features:

- Expression Evaluation
- Binary to Decimal Conversion
- Binary to Hexadecimal Conversion
- Hexadecimal to Binary Conversion
- Hexadecimal to Decimal Conversion

## Grammar Modifications from Reference Specification

The implementation contains several significant modifications from the original grammar specification.


## Building and Running

### Prerequisites

- GCC
- Flex
- Yacc/Bison
- Make

### Build Commands

```bash
# Build the compiler
make

# Clean build artifacts
make clean

#Usage
./parser
```


### In Terminal

yacc -d 220101103.y
flex 220101103.l
gcc -g -o parser lex.yy.c y.tab.c -lfl

### Usage

./parser

## Error Handling

The compiler provides error messages for syntax errors, showing:
- The nature of the error
- The line number where the error occurred

## Limitations

- Provide one input testcase at a time.
- For multiple testcases, use (./parser) again and provide the next testcase.



