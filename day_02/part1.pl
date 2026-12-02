:- use_module(library(readutil)).

% map each color to its position in the cycle.
position(r, 0).
position(o, 1).
position(y, 2).
position(g, 3).
position(b, 4).
position(v, 5).


% the same color requires a full cycle.
distance(X, X, 6) :- !.

distance(From, To, Dist) :-
    position(From, PosFrom),
    position(To, PosTo),
    distance_helper(PosFrom, PosTo, Dist).

distance_helper(PosFrom, PosTo, Dist) :-
    PosFrom < PosTo,
    Dist is PosTo - PosFrom.

% wrapping around the color cycle.
distance_helper(PosFrom, PosTo, Dist) :-
    PosFrom > PosTo,
    Dist is 6 - PosFrom + PosTo.


solve_p1([], _, CurrDist, CurrDist).

solve_p1([H|T], From, CurrDist, TotalDist) :-
    distance(From, H, Dist),
    NewDist is CurrDist + Dist,
    solve_p1(T, H, NewDist, TotalDist).

main_p1(TotalDist) :-
    read_file_to_string('input.txt', Content, []),

    string_chars(Content, Program),

    solve_p1(Program, r, 0, TotalDist).


