%{
#include <stdio.h>
#include <stdlib.h>
#include <math.h>
#include <string.h>
#include <ctype.h>

int yylex();
void yyerror(const char *s);

// Function prototypes
int binary_to_decimal(char* binary);
char* binary_to_hex(char* binary);
char* hex_to_binary(char* hex);
int hex_to_decimal(char* hex);
double power_func(int a, int b);
%}

%union {
    int ival;
    char* sval;
}

%token EXPR BINTODEC BINTOHEX HEXTOBIN HEXTODEC
%token PLUS MINUS MULT DIV POW
%token LPAREN RPAREN
%token <ival> DECIMAL
%token <sval> BINARY HEX

%type <ival> expr term factor primary
%type <sval> conversion

%left PLUS MINUS
%left MULT DIV
%right POW

%%
program: statement_list
       ;

statement_list: statement_list statement
              | statement
              ;

statement: expr { printf("Result: %d\n", $1); }
         | conversion { printf("Result: %s\n", $1); free($1); }
         | EXPR LPAREN expr RPAREN { printf("Expression result: %d\n", $3); }
         ;

conversion: BINTODEC LPAREN BINARY RPAREN { 
              int result = binary_to_decimal($3);
              char* str = (char*)malloc(20);
              sprintf(str, "%d", result);
              free($3);
              $$ = str;
            }
          | HEXTODEC LPAREN HEX RPAREN { 
              int result = hex_to_decimal($3);
              char* str = (char*)malloc(20);
              sprintf(str, "%d", result);
              free($3);
              $$ = str;
            }
          | BINTOHEX LPAREN BINARY RPAREN { 
              $$ = binary_to_hex($3); 
              free($3);
            }
          | HEXTOBIN LPAREN HEX RPAREN { 
              $$ = hex_to_binary($3); 
              free($3);
            }
          ;

expr: expr PLUS term { $$ = $1 + $3; }
    | expr MINUS term { $$ = $1 - $3; }
    | term { $$ = $1; }
    ;

term: term MULT factor { $$ = $1 * $3; }
    | term DIV factor { 
        if ($3 == 0) {
            yyerror("Division by zero");
            $$ = 0;
        } else {
            $$ = $1 / $3;
        }
      }
    | factor { $$ = $1; }
    ;

factor: factor POW primary { $$ = (int)power_func($1, $3); }
      | primary { $$ = $1; }
      ;

primary: LPAREN expr RPAREN { $$ = $2; }
       | DECIMAL { $$ = $1; }
       ;

%%

void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

// Convert binary string to decimal
int binary_to_decimal(char* binary) {
    return (int)strtol(binary, NULL, 2);
}

// Convert binary string to hex string
char* binary_to_hex(char* binary) {
    int decimal = binary_to_decimal(binary);
    char* hex = (char*)malloc(20 * sizeof(char));
    sprintf(hex, "0x%X", decimal);
    return hex;
}

// Convert hex string to binary string
char* hex_to_binary(char* hex) {
    int decimal = hex_to_decimal(hex);
    char* binary = (char*)malloc(33 * sizeof(char));
    
    if (decimal == 0) {
        strcpy(binary, "0b00000000");
        return binary;
    }
    
    // Convert to binary
    char temp[33];
    int i = 0;
    while (decimal > 0) {
        temp[i++] = (decimal % 2) + '0';
        decimal = decimal / 2;
    }
    temp[i] = '\0';
    
    // Reverse the string
    int len = i;
    for (int j = 0; j < len; j++) {
        binary[j + 2] = temp[len - 1 - j];
    }
    
    // Add "0b" prefix
    binary[0] = '0';
    binary[1] = 'b';
    binary[len + 2] = '\0';
    
    return binary;
}

// Convert hex string to decimal
int hex_to_decimal(char* hex) {
    return (int)strtol(hex, NULL, 16);
}

// Power function implementation
double power_func(int a, int b) {
    if (b < 0) return 1.0 / power_func(a, -b);
    if (b == 0) return 1.0;
    
    double result = 1.0;
    for (int i = 0; i < b; i++) {
        result *= a;
    }
    return result;
}

int main() {
    printf("Calculator ready. Enter expressions:\n");
    yyparse();
    return 0;
}