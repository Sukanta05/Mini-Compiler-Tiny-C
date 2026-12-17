
%{
#include "parser.tab.h"
#include <stdio.h>
%}

%option noyywrap

DIGIT       [0-9]
LETTER      [a-zA-Z_]
IDENTIFIER  {LETTER}({LETTER}|{DIGIT})*

%%

"int"       { return INT; }
"float"     { return FLOAT; }
"char"      { return CHAR; }
"if"        { return IF; }
"else"      { return ELSE; }
"while"     { return WHILE; }
"return"    { return RETURN; }

{DIGIT}+"."{DIGIT}+  { return NUMBER; }
{DIGIT}+             { return NUMBER; }

{IDENTIFIER}         { return ID; }

"=="        { return EQ; }
"!="        { return NE; }
"<="        { return LE; }
">="        { return GE; }
"="         { return ASSIGN; }
"+"         { return PLUS; }
"-"         { return MINUS; }
"*"         { return MULTIPLY; }
"/"         { return DIVIDE; }
"<"         { return LT; }
">"         { return GT; }

";"         { return SEMICOLON; }
","         { return COMMA; }
"("         { return LPAREN; }
")"         { return RPAREN; }
"{"         { return LBRACE; }
"}"         { return RBRACE; }

"//".*      { /* Ignore single-line comments */ }
[ \t\r\n]+  { /* Ignore whitespace */ }

.           { printf("Unknown character: %s\n", yytext); }

%%