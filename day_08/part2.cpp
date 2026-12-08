#include <iostream>
#include <fstream>
#include <string>
#include <cmath>

using namespace std;

struct Input {
    string seed;
    long long start_pos;
    long long code_length;
};

// read the input parameters
Input read_input(const string& path) {
    ifstream fin(path);

    Input input;

    fin >> input.seed;
    fin >> input.start_pos;
    fin >> input.code_length;

    return input;
}

// trace the position back to the original seed
char find_character(const string& seed, long long p) {
    long long seed_length = seed.length();

    while (p > seed_length) {
        // determine the step where the character was created
        long long n = ceil(
            (sqrt(1.0L + 8.0L * (p - seed_length)) - 1) / 2
        );

        // calculate the string length after step n
        long long length = seed_length + n * (n + 1) / 2;

        // calculate the original position
        p = n + length - p;
    }

    return seed[p - 1];
}

// construct the password character by character
string solve(const Input& input, long long offset) {
    string password;

    for (long long i = 0; i < input.code_length; i++) {
        password += find_character(
            input.seed,
            input.start_pos + offset + i
        );
    }

    return password;
}

int main() {
    Input input = read_input("input.txt");

    cout << solve(input, 100000000000000LL) << endl;

    return 0;
}