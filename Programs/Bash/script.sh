
#!/bin/bash

echo "Hello World!"
echo

logo=(
    "       .-----------------.       "
    "    .-'                   '-.    "
    "   /     KING SALMAN        \\   "
    "  |                          |   "
    "  |          /\\              |   "
    "  |         /  \\             |   "
    "  |        /____\\            |   "
    "  |                          |   "
    "  |          KSIU            |   "
    "   \\                        /    "
    "    '-._________________.-'      "
    ""
    "   KING SALMAN INTERNATIONAL"
    "          UNIVERSITY"
)

for row in "${logo[@]}"; do
    for ((j = 0; j < ${#row}; j++)); do
        printf "%s" "${row:j:1}"
    done
    echo
done
