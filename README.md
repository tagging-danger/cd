# Compiler Design Lab (`cd`)

Lex/Flex, Yacc/Bison, and C++ implementations for Compiler Design assignments, including lexical analyzers, parsers, and sample inputs.

## Contents

- **Lex / Flex Programs:** `Assign1.l`, `Assign2.l`, `Assign4.l`
- **Lex + Yacc Pairs:** `Assign5lex.l` / `Assign5yac.y`, `Assign6lex.l` / `Assign6yac.y`, `Assign7lex.l` / `Assign7yac.y`
- **C++ Implementations:** `Assign3.cpp`, `Assign8.cpp`
- **Sample Inputs:** `input.txt`, `input2.txt`, `input7.c`, `inputA4.txt`, `inputSql.sql`

## Building (Linux / WSL)

```bash
flex Assign1.l
gcc lex.yy.c -o assign1 -lfl
./assign1 < input.txt
```

For Lex + Yacc assignments:

```bash
bison -d Assign5yac.y
flex Assign5lex.l
gcc lex.yy.c Assign5yac.tab.c -o assign5
```
