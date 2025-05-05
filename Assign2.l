%{
#include <stdio.h>
#include <string.h>

int line_num = 1;
%}

%option noyywrap

%%


"the"|"a"|"an"                   { printf("Line %d: Lexeme: %-10s Token: ARTICLE\n", line_num, yytext); }
[A-Z][a-z]*                      { printf("Line %d: Lexeme: %-10s Token: NOUN\n", line_num, yytext); }
"is"|"am"|"are"                  { printf("Line %d: Lexeme: %-10s Token: VERB\n", line_num, yytext); }
[a-z]+ing                        { printf("Line %d: Lexeme: %-10s Token: VERB\n", line_num, yytext); }

[\n]                             { line_num++; } // Track new lines

[ \t]+                           ; // Ignore spaces and tabs

.                                ; // Ignore any unmatched characters

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("fopen");
            return 1;
        }
        yyin = file;
    }

    yylex(); // Run the lexical analyzer

    return 0;
}
