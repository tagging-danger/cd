%{
#include <stdio.h>
#include <stdlib.h>

// Keep track of the line number
int line_number = 1;  

#ifdef _WIN32
    #define PLATFORM "Windows"
#else
    #define PLATFORM "Linux"
#endif

%}

/* Flex Options */
%option noyywrap

/* Regular expressions for tokens */
%%
"if"            { printf("%d\t%s\tKEYWORD\t-\n", line_number, yytext); }
"else"          { printf("%d\t%s\tKEYWORD\t-\n", line_number, yytext); }
"for"           { printf("%d\t%s\tKEYWORD\t-\n", line_number, yytext); }
"while"         { printf("%d\t%s\tKEYWORD\t-\n", line_number, yytext); }
"return"        { printf("%d\t%s\tKEYWORD\t-\n", line_number, yytext); }

"int"|"float"|"char" { printf("%d\t%s\tTYPE\t-\n", line_number, yytext); }

[+-]?[0-9]+     { printf("%d\t%s\tNUMBER\t%s\n", line_number, yytext, yytext); }
\".*\"          { printf("%d\t%s\tSTRING\t%s\n", line_number, yytext, yytext); }

[a-zA-Z_][a-zA-Z0-9_]* { printf("%d\t%s\tIDENTIFIER\t-\n", line_number, yytext); }

"=="|"!="|"<="|">="|"<"|">" {
                    printf("%d\t%s\tOPERATOR\t-\n", line_number, yytext);
                 }

"="|"+"|"-"|"*"|"/" {
                    printf("%d\t%s\tOPERATOR\t-\n", line_number, yytext);
                 }

";"            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
","            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
"("            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
")"            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
"{"            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
"}"            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
"["            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }
"]"            { printf("%d\t%s\tDELIMITER\t-\n", line_number, yytext); }

[\n]           { line_number++; } // Increment line number on newline
[ \t]+         ;                 // Ignore whitespace

.              { printf("Error: Invalid character '%s' on line %d\n", yytext, line_number); return 1; }
%%

int main(int argc, char **argv) {
    // Open the input file if provided
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("fopen");
            exit(EXIT_FAILURE);
        }
        yyin = file;
    }

    // Print platform-specific information
    printf("Running on: %s\n", PLATFORM);
    printf("Line no\tLexeme\tToken\tToken-Value\n");
    
    // Call the lexer and check if it returns an error
    if (yylex() != 0) {
        printf("Error occurred during lexing.\n");
        return 1;  // Return non-zero to indicate an error
    }

    return 0;
}
