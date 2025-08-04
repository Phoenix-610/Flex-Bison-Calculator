%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "y.tab.h"
%}

%%
"expr"      { return EXPR; }
"bintodec"  { return BINTODEC; }
"bintohex"  { return BINTOHEX; }
"hextobin"  { return HEXTOBIN; }
"hextodec"  { return HEXTODEC; }

"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { if (yytext[1] != '*') return MULT; }
"/"         { return DIV; }
"**"        { return POW; }
"("         { return LPAREN; }
")"         { return RPAREN; }

0[bB][0-1]+ {
               yylval.sval = strdup(yytext + 2); // Skip "0b" or "0B" prefix
               return BINARY;
            }

[0-9]+      {
               yylval.ival = atoi(yytext);
               return DECIMAL;
            }

0[xX][0-9A-Fa-f]+ {
               yylval.sval = strdup(yytext + 2); // Skip "0x" or "0X" prefix
               return HEX;
            }

[ \t\n]     ; /* Skip whitespace */
.           { printf("Unexpected character: %s\n", yytext); }

%%

int yywrap() {
    return 1;
}