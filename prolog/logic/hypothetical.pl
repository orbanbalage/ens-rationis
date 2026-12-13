/*  logic/hypothetical.pl -- hypothetical syllogisms.

    Hugon, Logica Minor tr. III q.2 a.2 (pp. 207-211); Aristotle, Prior
    Analytics I.44 (50a16-b4).

    Propositions here are opaque: a simple proposition is any term
    (usually a prop/3 or an ID), and its negation is not(P).

      if(P, Q)          conditional: P is the condition, Q the conditioned
      or(Ps)            disjunctive (exclusive, as Hugon's examples)
      not_both(P, Q)    conjunctive: P and Q cannot both be true
                        ("Nemo amat simul peccatum et Deum")

    hypothetical(+Major, +Minor, ?Conclusion, -Verdict) gives, for every
    mood Hugon discusses, the mood's name and whether it is legitimate.
*/

:- encoding(utf8).

:- module(hypothetical,
          [ hypothetical/4,        % +Major, +Minor, ?Conclusion, -Verdict
            hypothetical_mood/3,   % ?Kind, ?Mood, ?Legitimate
            negation/2             % ?P, ?NotP
          ]).

:- use_module(library(lists)).

negation(not(P), P) :- !.
negation(P, not(P)).

%!  hypothetical_mood(?Kind, ?Mood, ?Legitimacy)
%   Conditional: in the "first figure" the condition is in the minor
%   (ponens legitimate, tollens sophistic); in the "second" the
%   conditioned is (tollens legitimate, ponens sophistic).  Disjunctive:
%   both moods legitimate.  Conjunctive: ponendo tollens always,
%   tollendo ponens not per se (only by reason of the matter, when the
%   two have no medium).

hypothetical_mood(conditional, ponens(first),  legitimate).
hypothetical_mood(conditional, tollens(first), sophistic).
hypothetical_mood(conditional, tollens(second), legitimate).
hypothetical_mood(conditional, ponens(second), sophistic).
hypothetical_mood(disjunctive, ponendo_tollens, legitimate).
hypothetical_mood(disjunctive, tollendo_ponens, legitimate).
hypothetical_mood(conjunctive, ponendo_tollens, legitimate).
hypothetical_mood(conjunctive, tollendo_ponens, not_per_se).

%!  hypothetical(+Major, +Minor, ?Conclusion, -Verdict) is nondet.
%   Verdict = mood(Kind, Mood, Legitimacy).

% Conditional, first figure: the minor posits or removes the condition.
hypothetical(if(P, Q), P, Q, mood(conditional, ponens(first), legitimate)).
hypothetical(if(P, Q), NotP, NotQ, mood(conditional, tollens(first), sophistic)) :-
    negation(P, NotP), NotP \== P, negation(Q, NotQ).
% Conditional, second figure: the minor posits or removes the conditioned.
hypothetical(if(P, Q), NotQ, NotP, mood(conditional, tollens(second), legitimate)) :-
    negation(Q, NotQ), negation(P, NotP).
hypothetical(if(P, Q), Q, P, mood(conditional, ponens(second), sophistic)).
% Disjunctive: posit one member, remove the rest; remove all but one,
% posit that one; remove one of several, the rest stay disjoined.
hypothetical(or(Ms), M, and(Nots), mood(disjunctive, ponendo_tollens, legitimate)) :-
    select(M, Ms, Rest),
    findall(N, ( member(R, Rest), negation(R, N) ), Nots).
hypothetical(or(Ms), NotM, Concl, mood(disjunctive, tollendo_ponens, legitimate)) :-
    select(M, Ms, Rest),
    negation(M, NotM),
    (   Rest = [One] -> Concl = One ; Concl = or(Rest) ).
% Conjunctive.
hypothetical(not_both(P, Q), P, NotQ, mood(conjunctive, ponendo_tollens, legitimate)) :-
    negation(Q, NotQ).
hypothetical(not_both(P, Q), Q, NotP, mood(conjunctive, ponendo_tollens, legitimate)) :-
    negation(P, NotP).
hypothetical(not_both(P, Q), NotP, Q, mood(conjunctive, tollendo_ponens, not_per_se)) :-
    negation(P, NotP).
hypothetical(not_both(P, Q), NotQ, P, mood(conjunctive, tollendo_ponens, not_per_se)) :-
    negation(Q, NotQ).
