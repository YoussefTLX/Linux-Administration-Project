
#include <iostream>
#include <string>
using namespace std;

int main() {
    cout << "Hello World!" << endl << endl;

    string logo[] = {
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
        for (int j = 0; j < logo[i].length(); j++) {
            cout << logo[i][j];
        }
        cout << endl;
    }

    return 0;
}
