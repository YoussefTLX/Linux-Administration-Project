
public class Main {

    public static void main(String[] args) {

        System.out.println("Hello World!\n");

        String[] logo = {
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

        for (int i = 0; i < logo.length; i++) {
            for (int j = 0; j < logo[i].length(); j++) {
                System.out.print(logo[i].charAt(j));
            }
            System.out.println();
        }
    }
}
