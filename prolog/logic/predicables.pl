/*  logic/predicables.pl -- the five predicables, the Porphyrian tree,
    the modes of predicating per se, and the matter of a proposition.

    Hugon, Logica Minor tr. I q.1 aa.4-6 (pp. 52-70) and tr. II q.2 a.2
    (pp. 131-133).  The tree itself is in data/tree.pl.

    The matter of a proposition is derived from the predicables, so the
    laws of the square (opposition.pl), which Hugon states per matter,
    follow from what the tree says about the terms:

      "Si praedicatum per se inest subjecto, dicitur propositio in materia
       necessaria vel naturali; si praedicatum per se repugnat subjecto
       dicitur enuntiatio in materia impossibili sive remota; si medio
       modo se habet ... in materia possibili vel contingenti."  (p. 131)
*/

:- encoding(utf8).

:- module(predicables,
          [ predicable/3,          % ?Predicate, ?Subject, ?Predicable
            superior/2,            % ?Higher, ?Lower
            under/2,               % ?Lower, ?HigherOrEqual
            genus/2,               % ?Genus, ?Rank   supreme/subalternate/lowest
            species/2,             % ?Species, ?Rank supreme/subalternate/lowest
            definition/3,          % ?Species, ?Genus, ?Difference
            comprehension/2,       % +Term, -Notes
            extension/2,           % +Term, -Inferiors
            per_se_mode/3,         % ?Subject, ?Predicate, ?Mode
            matter/3,              % +Subject, +Predicate, -Matter
            differ/3               % +A, +B, -How
          ]).

:- use_module(library(lists)).

predicable_kind(genus).
predicable_kind(species).
predicable_kind(difference).
predicable_kind(property).
predicable_kind(accident).

%!  superior(?Higher, ?Lower) is nondet.
%   Higher is a genus or species above Lower in the tree (Lower may be an
%   individual).

superior(G, S) :- user:species_of(S, G, _).
superior(G, I) :- user:individual_of(I, S), (G = S ; superior(G, S)).
superior(G, S) :- user:species_of(S, G1, _), superior(G, G1).

%!  under(?Lower, ?Higher) is nondet.
%   Lower is Higher or below it.

under(X, X) :- node(X).
under(X, Y) :- superior(Y, X).

node(X) :- user:supreme_genus(X).
node(X) :- user:species_of(X, _, _).
node(X) :- user:individual_of(X, _).

%!  genus(?Genus, ?Rank) is nondet.
%   Hugon a.6 I: supreme (no genus above), subalternate, lowest (only
%   species below).

genus(G, Rank) :-
    node(G),
    \+ user:individual_of(G, _),
    once(user:species_of(_, G, _)),
    genus_rank(G, Rank).

genus_rank(G, supreme) :- user:supreme_genus(G), !.
genus_rank(G, lowest) :-
    \+ ( user:species_of(S, G, _), user:species_of(_, S, _) ), !.
genus_rank(_, subalternate).

%!  species(?Species, ?Rank) is nondet.
%   Hugon a.6 II: supreme (only the supreme genus above), subalternate,
%   lowest (only individuals below: "species infima").

species(S, Rank) :-
    user:species_of(S, G, _),
    species_rank(S, G, Rank).

species_rank(S, _, lowest) :- \+ user:species_of(_, S, _), !.
species_rank(_, G, supreme) :- user:supreme_genus(G), !.
species_rank(_, _, subalternate).

%!  definition(?Species, ?Genus, ?Difference) is nondet.
%   The definition by proximate genus and specific difference.

definition(S, G, D) :-
    user:species_of(S, G, D),
    D \== unnamed.

%!  predicable(?Predicate, ?Subject, ?Kind) is nondet.
%   Predicate is said of Subject as genus, species, difference, property
%   or accident (Isagoge cc. 2-5; Hugon a.4-5).

predicable(G, S, genus) :-
    superior(G, S),
    \+ user:individual_of(S, G).
predicable(Sp, I, species) :-
    user:individual_of(I, Sp).
predicable(D, S, difference) :-
    under(S, X),
    user:species_of(X, _, D),
    D \== unnamed.
predicable(P, S, property) :-
    user:property_of(X, P),
    under(S, X).
predicable(A, S, accident) :-
    user:accident_of(X, A, _),
    under(S, X).

%!  comprehension(+Term, -Notes) is det.
%   The notes (genera and differences) contained in Term.

comprehension(T, Notes) :-
    findall(N, ( predicable(N, T, K), memberchk(K, [genus, species, difference]) ), Ns),
    sort(Ns, Notes).

%!  extension(+Term, -Inferiors) is det.
%   Everything below Term in the tree.

extension(T, Inferiors) :-
    findall(I, superior(T, I), Is),
    sort(Is, Inferiors).

%!  per_se_mode(?Subject, ?Predicate, ?Mode) is nondet.
%   Hugon tr. II q.2 a.2 III (p. 132), after Post. An. I.4 73a34-b26:
%     first mode   the predicate is the definition or part of it;
%                  primo if it is the whole definition and converts,
%                  secundo if it is a part and does not;
%     second mode  the subject falls in the definition of the predicate,
%                  an inseparable property.
%   The third and fourth modes (substance existing per se; the proper
%   operation of a subject) are modes of being and causing, not of
%   predicating, and are not computed here.

per_se_mode(S, P, first_mode_primo) :-
    definition(S, G, D),
    P = definition(G, D).
per_se_mode(S, P, first_mode_secundo) :-
    predicable(P, S, K),
    memberchk(K, [genus, species, difference]).
per_se_mode(S, P, second_mode) :-
    predicable(P, S, property).

%!  matter(+Subject, +Predicate, -Matter) is semidet.
%   Matter is necessary, contingent or remote (impossible).
%   Fails when the tree says nothing that settles it.

matter(S, P, necessary) :-
    ( S == P ; per_se_mode(S, P, _) ), !.
matter(S, P, contingent) :-
    predicable(P, S, accident), !.
matter(S, P, contingent) :-             % "animal est rationale":
    superior(S, X),                     % P belongs per se to some
    per_se_mode(X, P, _), !.            % inferior of S, not to S
matter(S, P, remote) :-
    repugnant(S, P), !.

%   repugnant(S, P): P belongs per se to something that excludes S.
repugnant(S, P) :-
    node(S), node(P),
    \+ under(S, P), \+ under(P, S),
    !.
repugnant(S, D) :-
    user:species_of(X, _, D),
    D \== unnamed,
    node(S),
    \+ under(S, X),
    disjoint_with(S, X),
    !.
repugnant(S, P) :-
    user:property_of(X, P),
    node(S),
    \+ under(S, X),
    disjoint_with(S, X),
    !.

%   Two nodes are disjoint when neither is under the other.
disjoint_with(S, X) :- \+ under(S, X), \+ under(X, S).

%!  differ(+A, +B, -How) is semidet.
%   Hugon a.6 V: things differ in genus (not under the same lowest
%   genus), in species (same lowest genus), numerically (same lowest
%   species), or totally (in no genus at all, only in being).

differ(A, B, numerically) :-
    user:individual_of(A, S), user:individual_of(B, S), A \== B, !.
differ(A, B, in_species) :-
    proximate_genus(A, G), proximate_genus(B, G), A \== B, !.
differ(A, B, in_genus) :-
    superior(G, A), superior(G, B), !.
differ(_, _, totally).

proximate_genus(X, G) :- user:species_of(X, G, _), !.
proximate_genus(X, G) :- user:individual_of(X, S), user:species_of(S, G, _).
