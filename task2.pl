:- consult(task1).

% some/3 - el operador diamante
some(F, N, M) :-
    some(F, N, M, []).

some(_, N, _, Visited) :-
    member(N, Visited), !, fail.

% el caso base la formula valida en nodo actual
some(F, N, M, _) :-
    valid(M, N, F), !.

% un caso recursivo buscando sucesores
some(F, N, M, Visited) :-
    edge(M, N, Next),
    some(F, Next, M, [N|Visited]).

% some(p, a, m1).
% some(q, a, m1).
% some(or(neg(c), b), a, m1).
