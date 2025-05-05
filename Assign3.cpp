#include <iostream>
#include <fstream>
#include <string>
#include <cctype>
#include <vector>
#include <unordered_set>

using namespace std;

// Define token types
enum TokenType
{
    KEYWORD,
    IDENTIFIER,
    OPERATOR,
    CONSTANT,
    DELIMITER,
    UNKNOWN
};

// Structure to represent a token
struct Token
{
    TokenType type;
    string value;
    string dataType; // Only for CONSTANT tokens
    int lineNumber;  // Line number where the token was found
};

// Function to check if a string is a SQL keyword
bool isKeyword(const string &str)
{
    unordered_set<string> keywords = {
        "SELECT", "FROM", "WHERE", "INSERT", "INTO", "VALUES", "UPDATE", "SET",
        "DELETE", "CREATE", "TABLE", "DROP", "ALTER", "ADD", "JOIN", "ON", "AND", "OR",
        "NOT", "NULL", "PRIMARY", "KEY", "FOREIGN", "REFERENCES", "ASC", "DESC", "INT", "FLOAT", "VARCHAR", "DECIMAL"};
    return keywords.find(str) != keywords.end();
}

// Function to check if a character is an operator
bool isOperator(char ch)
{
    string operators = "=<>!+-*/%";
    return operators.find(ch) != string::npos;
}

// Function to check if a character is a delimiter
bool isDelimiter(char ch)
{
    string delimiters = "(),;";
    return delimiters.find(ch) != string::npos;
}

// Function to detect the type of constant/literal (integer, float, or string)
string getConstantType(const string &constant)
{
    if (constant[0] == '\'' || constant[0] == '"')
    {
        return "String";
    }
    else if (constant.find('.') != string::npos)
    {
        return "Float";
    }
    else
    {
        return "Integer";
    }
}

// Function to tokenize the input SQL code with line numbers
vector<Token> tokenize(const string &code, int lineNumber)
{
    vector<Token> tokens;
    size_t i = 0;
    while (i < code.length())
    {
        // Skip whitespace
        if (isspace(code[i]))
        {
            ++i;
            continue;
        }

        // Handle keywords and identifiers
        if (isalpha(code[i]))
        {
            string identifier;
            while (i < code.length() && (isalnum(code[i]) || code[i] == '_'))
            {
                identifier += code[i++];
            }
            if (isKeyword(identifier))
            {
                tokens.push_back({KEYWORD, identifier, "", lineNumber});
            }
            else
            {
                tokens.push_back({IDENTIFIER, identifier, "", lineNumber});
            }
        }
        // Handle numbers or constants (literals)
        else if (isdigit(code[i]) || code[i] == '\'' || code[i] == '"')
        {
            string constant;
            char quoteChar = '\0'; // To handle strings enclosed in quotes
            if (code[i] == '\'' || code[i] == '"')
            {
                quoteChar = code[i]; // Capture the quote type (single or double)
                constant += code[i++];
                while (i < code.length() && code[i] != quoteChar)
                {
                    constant += code[i++];
                }
                if (i < code.length())
                    constant += code[i++]; // Close the string literal
            }
            else
            {
                while (i < code.length() && (isdigit(code[i]) || code[i] == '.'))
                {
                    constant += code[i++];
                }
            }
            string constantType = getConstantType(constant);
            tokens.push_back({CONSTANT, constant, constantType, lineNumber});
        }
        // Handle operators
        else if (isOperator(code[i]))
        {
            tokens.push_back({OPERATOR, string(1, code[i]), "", lineNumber});
            ++i;
        }
        // Handle delimiters
        else if (isDelimiter(code[i]))
        {
            tokens.push_back({DELIMITER, string(1, code[i]), "", lineNumber});
            ++i;
        }
        // Handle unknown characters
        else
        {
            tokens.push_back({UNKNOWN, string(1, code[i]), "", lineNumber});
            ++i;
        }
    }
    return tokens;
}

// Function to print tokens with line number and constant data type
void printTokens(const vector<Token> &tokens)
{
    for (const auto &token : tokens)
    {
        cout << "Line " << token.lineNumber << ": ";
        switch (token.type)
        {
        case KEYWORD:
            cout << "Keyword: " << token.value << endl;
            break;
        case IDENTIFIER:
            cout << "Identifier: " << token.value << endl;
            break;
        case OPERATOR:
            cout << "Operator: " << token.value << endl;
            break;
        case CONSTANT:
            cout << "Constant (" << token.dataType << "): " << token.value << endl;
            break;
        case DELIMITER:
            cout << "Delimiter: " << token.value << endl;
            break;
        case UNKNOWN:
            cout << "Unknown: " << token.value << endl;
            break;
        }
    }
}

int main()
{
    string fileName;
    cout << "Enter SQL file name (with extension): ";
    cin >> fileName;

    ifstream file(fileName);
    if (!file.is_open())
    {
        cerr << "Error: Could not open the file." << endl;
        return 1;
    }

    string line;
    int lineNumber = 0;
    vector<Token> allTokens;

    while (getline(file, line))
    {
        ++lineNumber; // Increment the line number
        vector<Token> tokens = tokenize(line, lineNumber);
        allTokens.insert(allTokens.end(), tokens.begin(), tokens.end());
    }

    file.close();

    cout << "\nTokens:\n";
    printTokens(allTokens);

    return 0;
}
