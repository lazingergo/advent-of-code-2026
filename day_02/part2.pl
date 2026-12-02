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


% find the furthest unused color and its frequency
max_dist(From, Used, Counts, Furthest, Count) :-
    max_dist_helper(From, Used, Counts, -1, none, 0, Furthest, Count).

max_dist_helper(_, _, [], _, BestChar, BestCount, BestChar, BestCount).

% update the maximum if a better unused color is found
max_dist_helper(From, Used, [Char-Count|T], MaxDist, _, _, Furthest, ResultCount) :-
    Count > 0,
    \+ member(Char, Used),
    distance(From, Char, Dist),
    Dist > MaxDist,
    !,
    max_dist_helper(From, Used, T, Dist, Char, Count, Furthest, ResultCount).

% skip colors that do not improve the maximum
max_dist_helper(From, Used, [_|T], MaxDist, BestChar, BestCount, Furthest, ResultCount) :-
    max_dist_helper(From, Used, T, MaxDist, BestChar, BestCount, Furthest, ResultCount).


% greedily process all occurrences of the furthest unused color
solve_p2(From, Counts, Used, TotalDist) :-
    max_dist(From, Used, Counts, Furthest, Count),
    (
        Furthest == none ->
            TotalDist = 0
        ;
            distance(From, Furthest, Dist),
            solve_p2(Furthest, Counts, [Furthest|Used], RemainingDist),

            % each additional occurrence requires a full cycle
            TotalDist is Dist + (Count - 1) * 6 + RemainingDist
    ).


main_p2(TotalDist) :-
    read_file_to_string('input.txt', Content, []),
    normalize_space(string(CleanContent), Content),
    string_chars(CleanContent, Program),

    frequencies([r,o,y,g,b,v], Program, Counts),

    solve_p2(r, Counts, [], TotalDist).