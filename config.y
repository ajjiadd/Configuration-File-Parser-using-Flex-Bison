%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>

extern void store_config_entry(char *section, char *key, char *value_type, char *value);
extern char *current_section;
extern int yylex(); 
extern int yylineno;

void yyerror(const char *s); 
%}

%union {
    char *str_val;    
    double num_val;   
}

%token <str_val> IDENTIFIER STRING_VALUE
%token <num_val> NUMBER_VALUE
%token EQUAL NEWLINE SECTION_START SECTION_END

%type <str_val> config_file statements statement section_header 
%type <str_val> assignment_line 

%start config_file

%%

config_file:
    statements { $$ = $1; }
;

statements:
    /* empty */ { $$ = NULL; } 
    | statements statement { $$ = $1; }
;

statement:
    assignment_line { $$ = $1; }
    | section_header NEWLINE { $$ = $1; }
    | NEWLINE { $$ = NULL; } /* <-- Fix: Handle empty lines explicitly if needed */
;

assignment_line:
    IDENTIFIER EQUAL STRING_VALUE NEWLINE
    {
        store_config_entry(current_section, $1, "STRING", $3);
        free($3);
        free($1);
        $$ = NULL;
    }
    | IDENTIFIER EQUAL NUMBER_VALUE NEWLINE
    {
        char num_str[50];
        snprintf(num_str, 50, "%.2f", $3); /* Formatting float nicely */
        store_config_entry(current_section, $1, "NUMBER", num_str);
        free($1);
        $$ = NULL;
    }
;

section_header:
    SECTION_START IDENTIFIER SECTION_END
    {
        if (current_section) {
            free(current_section); 
        }
        current_section = $2; 
        $$ = NULL;
    }
;

%%