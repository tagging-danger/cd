%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
void yyerror(const char *s);

int sym[26];  // Array to store values for variables 'a' to 'z'
%}

%token NUMBER VARIABLE
%left '+' '-'
%left '*' '/'
%right UMINUS  // Unary minus for negative numbers

%%

/* Grammar rules */
program:
    program statement '\n'
    | statement '\n'
    ;

statement:
    expr { printf("Result: %d\n", $1); }
    | VARIABLE '=' expr { sym[$1 - 'a'] = $3; printf("%c = %d\n", $1, $3); }
    ;

expr:
    expr '+' expr { $$ = $1 + $3; }
    | expr '-' expr { $$ = $1 - $3; }
    | expr '*' expr { $$ = $1 * $3; }
    | expr '/' expr { if ($3 == 0) yyerror("division by zero"); else $$ = $1 / $3; }
    | '-' expr %prec UMINUS { $$ = -$2; }
    | '(' expr ')' { $$ = $2; }
    | NUMBER { $$ = $1; }
    | VARIABLE { $$ = sym[$1 - 'a']; }
    ;

%%

/* Error handler */
void yyerror(const char *s) {
    fprintf(stderr, "Error: %s\n", s);
}

int main() {
    printf("Enter expressions (e.g., a=31+42*23 or ad+be*cf):\n");
    return yyparse();
}