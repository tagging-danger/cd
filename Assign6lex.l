%{
#include "y.tab.h"
#include <ctype.h>

extern int yylval;
%}

%%

[a-z]*     { yylval = yytext[0]; return VARIABLE; }

[0-9]{2}    { yylval = atoi(yytext); return NUMBER; }

[ \t]     { /* Ignore whitespace */ }

\n        { return '\n'; }

[-+*/=()] { return yytext[0]; }

%%

int yywrap() {
    return 1;
}