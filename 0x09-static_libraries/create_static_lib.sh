#!/bin/bash

set -e

rm -f ./*.o liball.a

for file in *.c
do
    if [ "$file" = "main.c" ]; then
        continue
    fi

    gcc -c -Wall -Werror -Wextra -pedantic -std=gnu89 "$file"
done

ar rcs liball.a ./*.o

