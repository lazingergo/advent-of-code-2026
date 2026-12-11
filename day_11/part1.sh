#!/bin/bash

echo "#include <stdio.h>"

echo "int main() {"

echo "long long acc = 2026;"

cat input.txt | sed -E '
    / if / {
        s/(.*) if (.*)/if (\2) {\n\t\1;\n}/
        b
    }
    s/$/;/
'

echo -e "\n"
echo -e "printf(\"%lld  \", acc);"
echo -e "return 0;\n}"