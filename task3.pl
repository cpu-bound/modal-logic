:- consult(task1).
:- consult(task2).

% mostramos  como valid/3 evalua las formulas modales
% el caso base con predicados atomicos
valid(M, N, P) :-
    atom(P),
    node(M, N, Props),
    member(P, Props).

valid(M, N, neg(F)) :-
    \+ valid(M, N, F).

valid(M, N, or(F1, F2)) :-
    valid(M, N, F1) ;
    valid(M, N, F2).

valid(M, N, some(F)) :-
    some(F, N, M).

valid(M, N, always(F)) :-
    always(F, N, M).

always(F, N, M) :-
    \+ (edge(M, N, Next), \+ valid(M, Next, F)).

% valid(m1, a, p).
% valid(m1, a, neg(q)).
% valid(m1, a, or(p, q)).
% valid(m1, a, some(q)).
% valid(m1, a, always(p)).
% valid(m1, a, some(always(q))).
