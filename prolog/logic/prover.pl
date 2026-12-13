/*  logic/prover.pl -- drawing conclusions from a body of propositions.

    This is the piece later steps build on: a thesis of the metaphysics
    or an article of the Summa states its premisses as prop/3 facts, and
    the prover finds what follows from them, with the proof written as
    the moods and conversions of the Logica.

    A knowledge base is a list of Id-Prop pairs.  derive/3 closes it
    under the immediate inferences (conversion, subalternation) and the
    legitimate moods, and returns each new proposition with its proof:

        proof(Prop, given(Id))
        proof(Prop, conversion(Kind, proof(Converted, _)))
        proof(Prop, subalternation(proof(Universal, _)))
        proof(Prop, syllogism(MoodName, proof(Major, _), proof(Minor, _)))

    Only the first-figure direct moods and the moods of the second and
    third figures are used, since every other legitimate conclusion is
    reached from them by conversion.
*/

:- encoding(utf8).

:- module(prover,
          [ derive/3,              % +KB, +MaxRounds, -Proofs
            proves/3,              % +KB, +Goal, -Proof
            proof_steps/2          % +Proof, -Depth
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(propositions).
:- use_module(conversion).
:- use_module(syllogism).

%!  derive(+KB, +MaxRounds, -Proofs) is det.

derive(KB, Max, Proofs) :-
    findall(proof(P, given(Id)), member(Id-P, KB), Given),
    closure(Given, Max, Proofs).

closure(Ps, 0, Ps) :- !.
closure(Ps, N, Out) :-
    findall(New, ( step(Ps, New), \+ known(New, Ps) ), News0),
    dedupe(News0, News),
    (   News == []
    ->  Out = Ps
    ;   append(Ps, News, Ps1),
        N1 is N - 1,
        closure(Ps1, N1, Out)
    ).

known(proof(P, _), Ps) :- memberchk(proof(P, _), Ps).

dedupe([], []).
dedupe([proof(P, Pr)|Xs], [proof(P, Pr)|Ys]) :-
    exclude([proof(Q, _)]>>(Q == P), Xs, Xs1),
    dedupe(Xs1, Ys).

step(Ps, proof(C, conversion(K, proof(P, Pr)))) :-
    member(proof(P, Pr), Ps),
    memberchk(K, [simple, per_accidens]),
    convert(P, K, C),
    \+ (K == per_accidens, P = prop(e, _, _)).   % keep E per accidens out: it is E simple + subalternation
step(Ps, proof(prop(L2, S, P), subalternation(proof(prop(L1, S, P), Pr)))) :-
    member(proof(prop(L1, S, P), Pr), Ps),
    \+ singular_term(S),
    subalternate(L1, L2).
step(Ps, proof(C, syllogism(Name, proof(Maj, PrMaj), proof(Min, PrMin)))) :-
    member(proof(Maj, PrMaj), Ps),
    member(proof(Min, PrMin), Ps),
    Maj \== Min,
    Maj = prop(_, _, _), Min = prop(_, _, _),
    conclusion(Maj, Min, C, Name).

subalternate(a, i).
subalternate(e, o).

%   conclusion(+Major, +Minor, -Conclusion, -MoodName)
conclusion(Maj, Min, C, Name) :-
    mood_name(Name, Fig, direct, [A, B, L]),
    memberchk(Fig, [first, second, third]),
    Maj = prop(A, MA1, MA2),
    Min = prop(B, MI1, MI2),
    figure(Fig, PMaj, PMin),
    split(PMaj, MA1, MA2, M, P),
    split(PMin, MI1, MI2, M2, S),
    M == M2, S \== P, S \== M, P \== M,
    C = prop(L, S, P),
    violations(syl(Maj, Min, C), []).

split(subject,   X, Y, X, Y).
split(predicate, X, Y, Y, X).

%!  proves(+KB, +Goal, -Proof) is semidet.

proves(KB, Goal, proof(G, How)) :-
    derive(KB, 6, Ps),
    member(proof(G, How), Ps),
    G =@= Goal, !.

%!  proof_steps(+Proof, -Depth) is det.

proof_steps(proof(_, given(_)), 0) :- !.
proof_steps(proof(_, conversion(_, P)), N) :- !, proof_steps(P, N0), N is N0 + 1.
proof_steps(proof(_, subalternation(P)), N) :- !, proof_steps(P, N0), N is N0 + 1.
proof_steps(proof(_, syllogism(_, A, B)), N) :-
    proof_steps(A, NA), proof_steps(B, NB), N is max(NA, NB) + 1.
