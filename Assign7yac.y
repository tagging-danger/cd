%{
#include <stdio.h>
#include <stdlib.h>

extern int yylex();
extern int yylineno;   // Declare yylineno
extern FILE *yyin;     // Declare yyin for file input

void yyerror(const char *s) {
    fprintf(stderr, "Syntax error at line %d: %s\n", yylineno, s);
}
%}

/* Token definitions */
%token WHILE LPAREN RPAREN LBRACE RBRACE SEMICOLON IDENTIFIER NUMBER
%token PLUSPLUS MINUSMINUS EQUALS LESS GREATER EQ NE AND OR
%token ERROR

/* Operator precedence */
%left '<' '>' EQ NE AND OR

/* Grammar rules */
%%
program:
    statements
    ;

statements:
    statement { printf("Parsing completed successfully.\n"); }
    | statements statement
    | error { yyerror("Invalid statement"); yyerrok; }  // Skip erroneous statement
    ;

statement:
    WHILE LPAREN expression RPAREN block
    | IDENTIFIER PLUSPLUS SEMICOLON
    | IDENTIFIER MINUSMINUS SEMICOLON
    | IDENTIFIER EQUALS NUMBER SEMICOLON
    | error SEMICOLON { yyerror("Invalid statement"); yyerrok; }  // Skip erroneous statement
    ;

expression:
    IDENTIFIER LESS NUMBER
    | IDENTIFIER GREATER NUMBER
    | IDENTIFIER EQ NUMBER
    | IDENTIFIER NE NUMBER
    | IDENTIFIER AND IDENTIFIER
    | IDENTIFIER OR IDENTIFIER
    | error { yyerror("Invalid expression in while condition"); yyerrok; }  // Skip erroneous expression
    ;

block:
    LBRACE statements RBRACE
    | LBRACE RBRACE   // Allow empty block
    | error { yyerror("Invalid block"); yyerrok; }
    ;

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("Error opening file");
            return 1;
        }
        yyin = file;
    }

    yylineno = 1;
    printf("Parsing the input...\n");
    if (yyparse() == 0) {
        printf("No syntax errors found.\n");
    } else {
        printf("Parsing failed due to syntax errors.\n");
    }

    if (argc > 1) {
        fclose(yyin);
    }

    return 0;
}
