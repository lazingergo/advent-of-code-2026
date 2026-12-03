:- ensure_loaded('part1.pl').

% count the occurrences of a given color
count(_, [], 0).

count(Char, [Char|T], Count) :-
    !,
    count(Char, T, PrevCount),
    Count is PrevCount + 1.

count(Char, [_|T], Count) :-
    count(Char, T, Count).


% build a list of color-frequency pairs
frequencies([], _, []).

frequencies([Char|T], Program, [Char-Count|Frequencies]) :-
    count(Char, Program, Count),
    frequencies(T, Program, Frequencies).


% all color groups have been processed
solve_p2(_, [], 0).

% skip colors with zero occurrences
solve_p2(From, [_-0|T], TotalDist) :-
    !,
    solve_p2(From, T, TotalDist).

% process all occurrences of the current color together
solve_p2(From, [Char-Count|T], TotalDist) :-
    distance(From, Char, Dist),
    solve_p2(Char, T, RemainingDist),

    % each additional occurrence requires a full cycle
    TotalDist is Dist + (Count - 1) * 6 + RemainingDist.


main_p2(TotalDist) :-
    read_file_to_string('input.txt', Content, []),
    normalize_space(string(CleanContent), Content),
    string_chars(CleanContent, Program),

    % reverse cyclic order guarantees the greedy selection
    frequencies([r,v,b,g,y,o], Program, Counts),

    solve_p2(r, Counts, TotalDist).