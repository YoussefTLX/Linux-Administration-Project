
#include <stdio.h>
#include <string.h>

int main() {
    printf("Hello World!\n\n");

    const char *logo[] = {
        "       .-----------------.       ",
        "    .-'                   '-.    ",
        "   /     KING SALMAN        \\   ",
        "  |                          |   ",
        "  |          /\\              |   ",
        "  |         /  \\             |   ",
        "  |        /____\\            |   ",
        "  |                          |   ",
        "  |          KSIU            |   ",
        "   \\                        /    ",
        "    '-._________________.-'      ",
        "",
        "   KING SALMAN INTERNATIONAL",
        "          UNIVERSITY"
    };

    int rows = sizeof(logo) / sizeof(logo[0]);

    for (int i = 0; i < rows; i++) {
        for (int j = 0; j < strlen(logo[i]); j++) {
            printf("%c", logo[i][j]);
        }
        printf("\n");
    }

    return 0;
}
