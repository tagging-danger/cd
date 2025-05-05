%{
#include "y.tab.h"
int yylineno = 1;  // Initialize yylineno
%}

%%

"while"         { return WHILE; }
"("             { return LPAREN; }
")"             { return RPAREN; }
"{"             { return LBRACE; }
"}"             { return RBRACE; }
";"             { return SEMICOLON; }
"++"            { return PLUSPLUS; }
"--"            { return MINUSMINUS; }
"="             { return EQUALS; }
"<"             { return LESS; }
">"             { return GREATER; }
"=="            { return EQ; }
"!="            { return NE; }
"&&"            { return AND; }
"||"            { return OR; }
[a-zA-Z_][a-zA-Z0-9_]*  { return IDENTIFIER; }
[0-9]+          { return NUMBER; }
[ \t]           { /* Skip whitespace */ }
\n              { yylineno++; }  // Increment yylineno on newline
.               { printf("Unknown character: %s\n", yytext); return ERROR; }
<<EOF>>         { return 0; }    // Handle end of file
%%

int yywrap() {
    return 1;
}
