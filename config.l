%{
#include "config.tab.h" 
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern int yywrap(void);
int yywrap() { return 1; }
%}

/* Regular Expression Definitions */
%option yylineno

IDENTIFIER_CHAR [a-zA-Z0-9_-]

%%
 /* RULES */

[ \t\r]+        { /* Ignore whitespace */ }

\n              { return NEWLINE; }  /* <-- Fix: Removed yylineno++, logic handled by option */

\/\/.* { /* Ignore C++ style comments */ }
\#.* { /* Ignore shell style comments */ }

"["             { return SECTION_START; }
"]"             { return SECTION_END; }
"="             { return EQUAL; }

[0-9]+(\.[0-9]+)? {
    yylval.num_val = atof(yytext);
    return NUMBER_VALUE;
}

\"[^\"]*\" {
    yytext[yyleng - 1] = '\0'; 
    yylval.str_val = strdup(yytext + 1);
    return STRING_VALUE;
}

[a-zA-Z_]{IDENTIFIER_CHAR}* {
    yylval.str_val = strdup(yytext);
    return IDENTIFIER;
}

<<EOF>> {
    /* Safety: If file ends without newline, send a newline first, then terminate */
    static int eof_newline_sent = 0;
    if (!eof_newline_sent) {
        eof_newline_sent = 1;
        return NEWLINE;
    }
    return 0;
}

. {
    fprintf(stderr, "Lexical Error: Unknown character '%s' at line %d\n", yytext, yylineno);
}

%%