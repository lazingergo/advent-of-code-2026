#include <iostream>
#include <fstream>
#include <algorithm>

using namespace std;

struct Input {
    string seed;
    long long start_pos;
    long long code_length;
};

Input read_input(const string& path) {
    ifstream fin(path);

    Input input;

    fin >> input.seed;
    fin >> input.start_pos;
    fin >> input.code_length;

    return input;
}

string solve(Input input){

    int required_distance = input.start_pos + input.code_length;

    int i = 1;

    string sequence = input.seed;

    while(sequence.length() < required_distance) {
        string new_s = sequence.substr(i-1,i);
        reverse(new_s.begin(),new_s.end());

        sequence += new_s;
        i++;
    }

    return sequence.substr(input.start_pos-1,input.code_length);
}


int main() {
  
    Input input = read_input("input.txt");


    cout << solve(input) << endl;

}
