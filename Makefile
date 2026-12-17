
CC = gcc
FLEX = flex
BISON = bison

all: tinyc

tinyc: lex.yy.c parser.tab.c main.c
	$(CC) -o tinyc lex.yy.c parser.tab.c main.c -lfl

lex.yy.c: lexer.l parser.tab.h
	$(FLEX) lexer.l

parser.tab.c parser.tab.h: parser.y
	$(BISON) -d -o parser.tab.c parser.y

clean:
	rm -f tinyc lex.yy.c parser.tab.c parser.tab.h