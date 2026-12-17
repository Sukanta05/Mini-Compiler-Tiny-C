
#include <stdio.h>
#include <stdlib.h>

extern int yyparse(void);
extern FILE *yyin;

int main(int argc, char *argv[])
{
    printf("\n===== TINY C COMPILER =====\n");

    if (argc > 1)
    {
        yyin = fopen(argv[1], "r");

        if (yyin == NULL)
        {
            printf("Error: Cannot open file %s\n", argv[1]);
            return 1;
        }
    }

    printf("Starting compilation...\n\n");

    int result = yyparse();

    if (result == 0)
    {
        printf("\nCompilation Successful!\n");
        printf("No syntax errors found.\n");
    }
    else
    {
        printf("\nCompilation Failed!\n");
    }

    if (argc > 1)
    {
        fclose(yyin);
    }

    return result;
}