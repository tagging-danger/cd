#include <iostream>
#include <vector>
#include <string>
#include <unordered_map>

using namespace std;

struct Quadruple {
    string op, arg1, arg2, result;
};

vector<Quadruple> eliminateCommonSubexpressions(vector<Quadruple>& quadruples) {
    unordered_map<string, string> expressionMap; // Maps expressions to result variables
    vector<Quadruple> optimizedQuadruples;

    for (const auto& quad : quadruples) {
        if (quad.op != "=") {
            // Create a unique key for the expression
            string expressionKey = quad.op + " " + quad.arg1 + " " + quad.arg2;

            if (expressionMap.count(expressionKey)) {
                // Common subexpression found, replace result with the existing one
                optimizedQuadruples.push_back({"=", expressionMap[expressionKey], "", quad.result});
            } else {
                // New expression, add it to the map and the optimized quadruples
                expressionMap[expressionKey] = quad.result;
                optimizedQuadruples.push_back(quad);
            }
        } else {
            // Assignment operation, directly add it to the optimized quadruples
            optimizedQuadruples.push_back(quad);
        }
    }

    return optimizedQuadruples;
}

int main() {
    vector<Quadruple> quadruples = {
        {"+", "a", "b", "t1"},
        {"+", "a", "b", "t2"},
        {"*", "t1", "c", "t3"},
        {"+", "a", "b", "t4"},
        {"=", "t3", "", "x"},
        {"=", "t4", "", "y"}
    };

    vector<Quadruple> optimizedQuadruples = eliminateCommonSubexpressions(quadruples);

    for (const auto& quad : optimizedQuadruples) {
        cout << "{ " << quad.op << ", " << quad.arg1 << ", " << quad.arg2 << ", " << quad.result << " }" << endl;
    }

    return 0;
}