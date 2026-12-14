/*  summa/argue.pl -- proving the arguments of an article.

    An argument of the Summa mixes categorical and hypothetical
    premisses: the first way has "Omne quod movetur, ab alio movetur"
    beside "Si non esset primum movens, nec aliquod aliud movens".  The
    categorical premisses go to the prover of the Logic (logic/
    prover.pl); a hypothetical premiss is applied in a legitimate mood of
    logic/hypothetical.pl whenever its antecedent, or the contradictory
    of its consequent, has been proved.  What it concludes is added to
    the categorical premisses and the prover runs again.

    Negations are kept as propositions: not(prop(e, ens, motum)) is the
    contradictory prop(i, ens, motum) (opposition:contradictory/2), so
    "Some being is moved" serves as the minor that removes "No being is
    moved".

    Proofs are those of the prover, with one more kind of step:

        proof(Prop, hypothetical(Mood, proof(Major, given(Id)), MinorProof))
*/

:- encoding(utf8).

:- module(argue,
          [ argue/3,               % +Premisses, ?Goal, -Proof
            established/3,         % +Premisses, +Rounds, -Props
            opposite/2,            % ?Prop, ?Opposite
            normal/2               % +Form, -Prop
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(kb(logic/prover)).
:- use_module(kb(logic/opposition)).
:- use_module(kb(logic/hypothetical)).
:- use_module(kb(logic/propositions)).

%!  normal(+Form, -Prop) is det.
%   Remove not/1 by taking the contradictory.
normal(not(not(P)), Q) :- !, normal(P, Q).
normal(not(P), Q) :- P = prop(_, _, _), !, contradictory(P, Q0), !, Q = Q0.
normal(P, P).

%!  opposite(?P, ?Q)   contradictory or contrary.
opposite(P, Q) :- opposition(contradictory, P, Q).
opposite(P, Q) :- opposition(contrary, P, Q).

categorical(_-prop(_, _, _)).

%!  argue(+Premisses, ?Goal, -Proof) is semidet.
argue(Premisses, Goal, Proof) :-
    partition(categorical, Premisses, Cat, Hyp),
    closure(Cat, Hyp, [], 0, Proofs, Derived),
    member(proof(G, How), Proofs),
    G =@= Goal, !,
    expand(proof(G, How), Derived, Proof).

%!  established(+Premisses, +Rounds, -Props) is det.
%   Everything that follows from the premisses.
established(Premisses, _, Props) :-
    partition(categorical, Premisses, Cat, Hyp),
    closure(Cat, Hyp, [], 0, Proofs, _),
    findall(P, ( member(proof(P0, _), Proofs), singular_form(P0, P) ), Props0),
    sort(Props0, Props).

%   With a singular subject the particular says what the singular says:
%   "Aliqua deitas non est in Deo" from a third-figure mood is "Deitas
%   non est in Deo".
singular_form(prop(i, S, P), prop(a, S, P)) :- singular_term(S), !.
singular_form(prop(o, S, P), prop(e, S, P)) :- singular_term(S), !.
singular_form(P, P).

%   closure(+Cat, +Hyp, +Derived, +N, -Proofs, -DerivedOut)
%   Derived holds hyp(K)-Proof for each conclusion of a hypothetical
%   premiss, which enters Cat as the given hyp(K).
closure(Cat, Hyp, D, N, Proofs, DOut) :-
    derive(Cat, 6, Ps),
    (   N < 12,
        extra_step(Hyp, Ps, P),
        P = proof(C, _),
        \+ memberchk(proof(C, _), Ps)
    ->  N1 is N + 1,
        K = hyp(N1),
        closure([K-C|Cat], Hyp, [K-P|D], N1, Proofs, DOut)
    ;   Proofs = Ps, DOut = D
    ).

%   The steps the prover of the Logic does not take: a hypothetical
%   premiss applied, and the simple conversion of an affirmative whose
%   subject and predicate are both singular names, which is an identity
%   ("Essentia Dei est esse Dei", so "Esse Dei est essentia Dei").
extra_step(Hyp, Ps, proof(C, hypothetical(Mood, proof(Major, given(Id)), MinorProof))) :-
    member(Id-Major, Hyp),
    apply_hypothetical(Major, Ps, C, Mood, MinorProof).
extra_step(_, Ps, proof(prop(a, P, S), conversion(simple, proof(prop(a, S, P), How)))) :-
    member(proof(prop(a, S, P), How), Ps),
    singular_term(S), singular_term(P).

%   A copulative antecedent, if(and(Ps), Q): ponens when every member
%   is proved ("Cum enim in Deo non sit compositio, neque ...; neque
%   ...; manifestum est quod Deus nullo modo compositus est").
apply_hypothetical(if(and(Ps), Q), Proofs, C, ponens(first),
                   proof(and(Ps), conjunction(Subs))) :- !,
    maplist([P, proof(PN, How)]>>( normal(P, PN),
                                   member(proof(PN0, How), Proofs),
                                   PN0 =@= PN, ! ),
            Ps, Subs),
    normal(Q, C).
%   Ponens: the antecedent is proved.  Tollens: the contradictory of
%   the consequent is proved.  Only the legitimate moods are used.
apply_hypothetical(if(P, Q), Ps, C, Mood, proof(PN, How)) :-
    normal(P, PN),
    member(proof(PN0, How), Ps), PN0 =@= PN,
    hypothetical(if(P, Q), P, Q0, mood(conditional, Mood, legitimate)),
    normal(Q0, C).
apply_hypothetical(if(P, Q), Ps, C, Mood, proof(NQ, How)) :-
    negation(Q, NotQ), normal(NotQ, NQ),
    member(proof(NQ0, How), Ps), NQ0 =@= NQ,
    hypothetical(if(P, Q), NotQ, NotP, mood(conditional, Mood, legitimate)),
    normal(NotP, C).

%   Replace the given hyp(K) by the proof of the hypothetical step.
expand(proof(P, given(hyp(K))), D, Proof) :- !,
    memberchk(hyp(K)-P0, D),
    expand(P0, D, Proof0),
    Proof0 = proof(_, How), Proof = proof(P, How).
expand(proof(P, given(Id)), _, proof(P, given(Id))) :- !.
expand(proof(P, conversion(K, A)), D, proof(P, conversion(K, A1))) :- !,
    expand(A, D, A1).
expand(proof(P, subalternation(A)), D, proof(P, subalternation(A1))) :- !,
    expand(A, D, A1).
expand(proof(P, syllogism(M, A, B)), D, proof(P, syllogism(M, A1, B1))) :- !,
    expand(A, D, A1), expand(B, D, B1).
expand(proof(P, hypothetical(M, A, B)), D, proof(P, hypothetical(M, A, B1))) :- !,
    expand(B, D, B1).
expand(proof(P, conjunction(Bs)), D, proof(P, conjunction(Bs1))) :-
    maplist([B, B1]>>expand(B, D, B1), Bs, Bs1).
