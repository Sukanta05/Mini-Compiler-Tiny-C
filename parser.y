
%{
#include <stdio.h>
#include <stdlib.h>

int yylex(void);
void yyerror(const char *s);
%}

%token INT FLOAT CHAR
%token IF ELSE WHILE RETURN
%token ID NUMBER

%token PLUS MINUS MULTIPLY DIVIDE
%token ASSIGN LT GT EQ NE LE GE
%token SEMICOLON COMMA
%token LPAREN RPAREN LBRACE RBRACE

%right ASSIGN
%left PLUS MINUS
%left MULTIPLY DIVIDE

%%

program:
    function_definition
    ;

function_definition:
    data_type ID LPAREN RPAREN LBRACE statements RBRACE
    ;

data_type:
    INT
    | FLOAT
    | CHAR
    ;

statements:
    statements statement
    | statement
    ;

statement:
    declaration
    | expression SEMICOLON
    | RETURN expression SEMICOLON
    ;

declaration:
    data_type ID SEMICOLON
    ;

expression:
    ID ASSIGN expression
    | expression PLUS expression
    | expression MINUS expression
    | expression MULTIPLY expression
    | expression DIVIDE expression
    | LPAREN expression RPAREN
    | ID
    | NUMBER
    ;

%%

void yyerror(const char *s)
{
    printf("Syntax Error: %s\n", s);
}