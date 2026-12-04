max([X],X).
max([L | Ls], L):- max(Ls, K), L > K. 
max([L | Ls], K):- max(Ls, K), K >= L.

list_length([], 0).
list_length([_ | Ls], N):- list_length(Ls, N1), N is N1 + 1.

champions(L,N):-
    max(L, MaxNum),
    list_length(L, Points),
    champions_b(L, MaxNum, Points, N). 
champions_b([], _, _, 0).
champions_b([L | Ls], MaxNum, Points, N):-
    Points + L >= MaxNum, 
    champions_b(Ls, MaxNum, Points, N1),
    N is N1 + 1.
champions_b([L | Ls], MaxNum, Points, N):-
    Points + L < MaxNum, 
    champions_b(Ls, MaxNum, Points, N1),
    N is N1.

/* Ασκηση 2 */


append([], X, X).
append([L1 | L1x], L2, [L1 | NewList]):- append(L1x, L2, NewList).

check(List):-
    list_length(List, Length),
    checkWord(List, Length, 0).

checkWord([], _,  _):- !.
checkWord([_], _, _):-
    fail.
checkWord([First, Second | Ls], Length, Times):-
    First == Second, 
    checkWord(Ls, Length, Times).
checkWord([First, Second | Ls], Length, Times):-
    First \= Second, !,
    Times < Length,
    NewTimes is Times + 1,
    append([Second | Ls], [First], NewList),
    checkWord(NewList, Length, NewTimes).

beautiful(L, N):-
    beautiful_b(L, N).

beautiful_b([], 0).
beautiful_b([FirstWord | Rest], N):-
    check(FirstWord),
    beautiful_b(Rest, N1),
    N is N1 + 1.
beautiful_b([FirstWord|Rest], N):-
    \+ check(FirstWord),
    beautiful_b(Rest, N1),
    N is N1.

/* Ασκηση 3 */

bletter_count([], 0).
bletter_count([First | Ls], N):-
    First == b,
    bletter_count(Ls, N1),
    N is N1 + 1.
bletter_count([First | Ls], N):-
    First == a,
    bletter_count(Ls, N1),
    N is N1.

convert([], []).
convert([First | Ls], [b | NewList]):-
    First == a,
    convert(Ls, NewList).
convert([First | Ls], [a | NewList]):-
    First == b,
    convert(Ls, NewList).

shrink_list(X, 0, [], X).
shrink_list([Head | Rest],Total, [Head | NewRest], RestList):-
    Total > 0,
    NewTotal is Total - 1,
    shrink_list(Rest, NewTotal, NewRest, RestList). 


for_loop(I, J, _, Min, Min):-
    I > J, !.
for_loop(I, J, List, Min, FinalMin):-
    I =< J,
    shrink_list(List, I, NewList, RestList),
    convert(NewList, NNList),
    append(NNList, RestList, OurList),
    bletter_count(OurList, B1),
    Total is B1 + 1,
    Total < Min,
    NewI is I + 1,
    for_loop(NewI, J, List, Total, FinalMin).
for_loop(I, J, List, Min, FinalMin):-
    I =< J,
    shrink_list(List, I, NewList, RestList),
    convert(NewList, NNList),
    append(NNList, RestList, OurList),
    bletter_count(OurList, B1),
    Total is B1 + 1,
    Total >= Min,
    NewI is I + 1,
    for_loop(NewI, J, List, Min, FinalMin).

changes([], 0).
changes(List, N):-
    bletter_count(List, Count),
    list_length(List, Leng),
    for_loop(1, Leng, List, Count, N).


/* Ασκηση 4 */

/* Λιστα με ολα τα γραμματα */

insertToList(Char, CurrChars, NewChars):-
    checkIfExists(Char, CurrChars),
    NewChars = CurrChars, !.
insertToList(Char, CurrChars, [Char | CurrChars]).

checkIfExists(Char, [Node | _]):-
    Char == Node, !.
checkIfExists(Char, [_ | RestList]):-

    checkIfExists(Char, RestList).

addWordChars([], X, X).
addWordChars([Char | RestChars], UniqLetters, FinalList):-
    insertToList(Char, UniqLetters, NewLetters),
    addWordChars(RestChars, NewLetters, FinalList).

getAllCharacters([], X, X).
getAllCharacters([Word | RestWords], CharacterList, FinalList):-
    addWordChars(Word, CharacterList, OurList),
    getAllCharacters(RestWords, OurList, FinalList).


wordDifferences([],_, 0, 0):- !.
wordDifferences([_ | _] ,[], -1, -1).
wordDifferences([Char1 | RestChars1], [Char2 | RestChars2], C1, C2):-
    Char1 == Char2,
    wordDifferences(RestChars1, RestChars2, C1, C2).
wordDifferences([Char1 | RestChars1], [Char2 | RestChars2], C1, C2):-
    Char1 \== Char2,
    C1 = Char1,
    C2 = Char2, !.

getRules([], X, X).
getRules([_], X, X).
getRules([Word1, Word2 | RestWords], List, FinalList):-
    wordDifferences(Word1, Word2, C1,C2),
    C1 \== -1,
    C1 \== 0,
    insertToList([C1,C2], List, NewList),
    getRules([Word2 | RestWords], NewList, FinalList).
getRules([Word1, Word2 | RestWords], List, none):-
    wordDifferences(Word1, Word2, C1,C2),
    C1 == -1,
    !.
getRules([Word1, Word2 | RestWords], List, FinalList):-
    wordDifferences(Word1, Word2, C1,C2),
    C1 == 0,
    getRules([Word2 | RestWords], List, FinalList).


isBlocked(Char, [[_, B] | _]):-
    Char == B,
    !.
isBlocked(Char, [_ | RestChars]):-
    isBlocked(Char, RestChars).


findFree([], _, []).
findFree([Char | Rest], Rules, FreeLetters):-
    isBlocked(Char, Rules),
    findFree(Rest, Rules, FreeLetters).
findFree([Char | Rest], Rules, [Char | RestFree]):-
    \+ isBlocked(Char, Rules),
    findFree(Rest, Rules, RestFree).

removeChar(_, [], []).
removeChar(X, [Char | Rest], NewLetters):-
    Char == X,
    removeChar(X, Rest, NewLetters).
removeChar(X, [Char | Rest], [Char | RestNew]):-
    Char \== X,
    removeChar(X, Rest, RestNew).

removeRules(_, [], []).
removeRules(X, [[A, _] | Rest], NewRules):-
    A == X,
    removeRules(X, Rest, NewRules).
removeRules(X, [[A, B] | Rest], [[A, B] | NewRest]):-
    A \== X,
    removeRules(X, Rest, NewRest).

solve([], Rules, Alph, Flag, Result):-
    Flag == many,
    Result = many, !.
solve([], Rules, Alph, Flag, Result):-
    Flag == uniq,
    Result = Alph, !.
solve(Letters, Rules, Alph, Flag, Result):-
    findFree(Letters, Rules, Free),
    Free = [],
    Result = none, !.
solve(Letters, Rules, Alph, Flag, Result):-
    findFree(Letters, Rules, Free),
    Free = [X],
    !,
    removeChar(X, Letters, NewLetters),
    removeRules(X, Rules, NewRules),
    append(Alph, [X], NewAlph),
    solve(NewLetters, NewRules, NewAlph, Flag, Result).
solve(Letters, Rules, Alph, Flag, Result):-
    findFree(Letters, Rules, Free),
    Free = [X, _ | _],
    !,
    removeChar(X, Letters, NewLetters),
    removeRules(X, Rules, NewRules),
    append(Alph, [X], NewAlph),
    solve(NewLetters, NewRules, NewAlph, many, Result).

alphabet(L, M):-
    getRules(L, [], Rules),
    Rules == none,
    M = none,
    !.
alphabet(L, M):-
    getRules(L, [], Rules),
    Rules \== none,
    getAllCharacters(L, [], Letters),
    solve(Letters, Rules, [], uniq, M),
    !.

/* Ασκηση 5 */

isSorted([]).
isSorted([_]).
isSorted([A, B | Rest]):-
    A < B,
    isSorted([B | Rest]).

removeAt(X, [Head | Rest], Head, Rest):-
    X = 1.
removeAt(X, [Head | Rest], Elem, [Head | NewRest]):-
    X > 1,
    X1 is X - 1,
    removeAt(X1, Rest, Elem, NewRest).


moveXElement(X, List, [Head | RestList]):-
    removeAt(X, List, Head, RestList).

my_forloop(Low, High, X):-
    Low =< High, 
    X is Low.
my_forloop(Low, High, X):-
    Low < High,
    NewLow is Low + 1,
    my_forloop(NewLow, High, X).
    
move([], []).
move([X], [X]).
move(List, NewList):-
    list_length(List, OurLength),
    my_forloop(2, OurLength, X),
    moveXElement(X, List, NewList).

canISort(0, List):-
    isSorted(List).
canISort(N, List):-
    N > 0,
    N1 is N - 1,
    move(List, NewList),
    canISort(N1, NewList).

booksort(L, M):-
    list_length(L, OurLength),
    my_forloop(0, OurLength, N),
    canISort(N, L),
    !,
    M is N.   
