%{
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <ctype.h>

// Counters
int digit_count = 0, letter_count = 0, special_count = 0;
int positive_int_count = 0, negative_int_count = 0;
int sentence_count = 0;
int parentheses_balance = 0;
int operator_count = 0, operand_count = 0;
int word_freq = 0;

// Flags for parentheses checking
int open_paren = 0, close_paren = 0;

// Word frequency check
char search_word[50];  // Word to search for frequency

// Word-to-Digit Mapping
struct mapping {
    char *word;
    char *digit;
} mappings[] = {
    {"one", "1"}, {"two", "2"}, {"three", "3"}, {"four", "4"}, {"five", "5"},
    {"six", "6"}, {"seven", "7"}, {"eight", "8"}, {"nine", "9"}, {"ten", "10"},
    {"1", "one"}, {"2", "two"}, {"3", "three"}, {"4", "four"}, {"5", "five"},
    {"6", "six"}, {"7", "seven"}, {"8", "eight"}, {"9", "nine"}, {"10", "ten"},
    {NULL, NULL} // Sentinel value to mark end of array
};

// Function to look up a word or number and get its replacement
const char* lookup(const char* input) {
    for (int i = 0; mappings[i].word != NULL; i++) {
        if (strcmp(input, mappings[i].word) == 0) {
            return mappings[i].digit;
        }
    }
    return NULL; // If not found, return NULL
}

int isValidDate(int dd, int mm, int yyyy) {
    // Array to store days in each month
    int monthDays[] = {31, 28, 31, 30, 31, 30, 31, 31, 30, 31, 30, 31};
    
    // Check year range (assuming 1900-2099 is valid range)
    if (yyyy < 1900 || yyyy > 2099) return 0;
    
    // Check month range
    if (mm < 1 || mm > 12) return 0;
    
    // Adjust February for leap year
    if (mm == 2) {
        if ((yyyy % 400 == 0) || (yyyy % 4 == 0 && yyyy % 100 != 0))
            monthDays[1] = 29;
    }
    
    // Check day range
    if (dd < 1 || dd > monthDays[mm-1]) return 0;
    
    return 1;
}

%}

%option noyywrap

%%

[0-9]{2}([/])[0-9]{2}([/])[0-9]{4} {
    int dd, mm, yyyy;
    sscanf(yytext, "%d/%d/%d", &dd, &mm, &yyyy);
    if (isValidDate(dd, mm, yyyy)) {
        printf("Valid Date Format: %s\n", yytext);
    } else {
        printf("Invalid Date: %s\n", yytext);
    }
}

[0-9]{2}([-])[0-9]{2}([-])[0-9]{4} {
    int dd, mm, yyyy;
    sscanf(yytext, "%d-%d-%d", &dd, &mm, &yyyy);
    if (isValidDate(dd, mm, yyyy)) {
        printf("Valid Date Format: %s\n", yytext);
    } else {
        printf("Invalid Date: %s\n", yytext);
    }
}

"SELECT"|"INSERT"|"UPDATE"|"DELETE"|"FROM"|"WHERE"|"VALUES" {
    printf("SQL Command: %s\n", yytext);
}

[-]?[0-9]+      { printf("Integer: %s\n", yytext);
                  if(yytext[0] == '-') negative_int_count++;
                  else positive_int_count++;
                  digit_count += strlen(yytext);
                }

[-]?[0-9]*\.[0-9]+ { printf("Floating Point: %s\n", yytext);
                     digit_count += strlen(yytext);
                   }

'[^']'           { printf("Character: %s\n", yytext); letter_count++; }

[0-9]+[a-zA-Z]+  { printf("Invalid Number: %s\n", yytext); }

"=="|"!="|"<="|">="|"<"|">"|"="|"+"|"-"|"*"|"/" {
    printf("Operator: %s\n", yytext);
    operator_count++;
}

[a-zA-Z_][a-zA-Z0-9_]* {
    printf("Operand: %s\n", yytext);
    operand_count++;
    if (strcmp(yytext, search_word) == 0) word_freq++;
}

"("  { open_paren++; parentheses_balance++; printf("Open Parenthesis: %s\n", yytext); }
")"  { close_paren++; parentheses_balance--; printf("Close Parenthesis: %s\n", yytext); }

[^a-zA-Z0-9 \t\n] { printf("Special Character: %s\n", yytext); special_count++; }

[a-zA-Z0-9_.]+@[a-zA-Z]+\.[a-zA-Z]+ {
    printf("Valid Email: %s\n", yytext);
}

\n { printf("\n"); }

[ \t] { }

. { printf("Invalid Character: %s\n", yytext); }

%%

int main(int argc, char **argv) {
    if (argc > 1) {
        FILE *file = fopen(argv[1], "r");
        if (!file) {
            perror("fopen");
            return 1;
        }
        yyin = file;
    }

    // Ask for the word to search
    printf("Enter the word to count its frequency: ");
    scanf("%s", search_word);

    printf("\nProcessing Input...\n");
    yylex();

    // Display results
    printf("\nTotal Digits: %d\n", digit_count);
    printf("Total Letters: %d\n", letter_count);
    printf("Total Special Characters: %d\n", special_count);
    printf("Total Operators: %d\n", operator_count);
    printf("Total Operands: %d\n", operand_count);
    printf("Positive Integers: %d\n", positive_int_count);
    printf("Negative Integers: %d\n", negative_int_count);
    printf("Total Sentences: %d\n", sentence_count);
    printf("Word Frequency ('%s'): %d\n", search_word, word_freq);
    
    if (parentheses_balance == 0)
        printf("Parentheses are Balanced\n");
    else
        printf("Parentheses are Not Balanced\n");

    return 0;
}
