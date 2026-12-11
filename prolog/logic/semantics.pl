/*  logic/semantics.pl -- a model of categorical propositions, used to
    check the rules against what they are rules of.

    Hugon defines a valid consequence as one in which the conclusion
    "necessario sequitur" from the premisses; Aristotle (Pr. An. I.1
    24b18) as one in which, certain things being laid down, something
    else "necessarily results".  Here that is made exact over finite
    models: an inference is valid when every model that makes the
    premisses true makes the conclusion true.

    A model assigns to each term a set of individuals.  Following the
    Scholastics, every term used is supposed to stand for something
    (it has existential import, so "omnis homo est animal" implies
    "aliquis homo est animal").  An infinite term non(T) stands for what
    T does not.

    For n base terms, an individual is fully described by which of the n
    terms it falls under, so a model is a set of these 2^n "kinds of
    individual", and checking every such set is a complete test.
*/

:- encoding(utf8).

:- module(semantics,
          [ valid/2,               % +Premisses, +Conclusion
            counter_model/3,       % +Premisses, +Conclusion, -Model
            true_in/2              % +Prop, +Model
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).

%!  valid(+Premisses, +Conclusion) is semidet.

valid(Ps, C) :- \+ counter_model(Ps, C, _).

%!  counter_model(+Premisses, +Conclusion, -Model) is nondet.
%   Model makes every premiss true and Conclusion false.

counter_model(Ps, C, Model) :-
    foldl(prop_terms, [C|Ps], [], Used0),
    sort(Used0, Used),
    base_terms(Used, Base),
    findall(K, kind(Base, K), Kinds),
    subset_of(Kinds, Model),
    Model \== [],
    forall(member(T, Used), nonempty(T, Model)),
    forall(member(P, Ps), true_in(P, Model)),
    \+ true_in(C, Model).

prop_terms(prop(_, S, P), Acc, [S, P|Acc]).

base_terms(Used, Base) :-
    maplist(base, Used, B0),
    sort(B0, Base).

base(non(T), B) :- !, base(T, B).
base(T, T).

%   A kind of individual: the base terms it falls under.
kind([], []).
kind([T|Ts], K) :-
    kind(Ts, K0),
    ( K = [T|K0] ; K = K0 ).

subset_of([], []).
subset_of([X|Xs], S) :-
    subset_of(Xs, S0),
    ( S = [X|S0] ; S = S0 ).

falls_under(K, non(T)) :- !, \+ falls_under(K, T).
falls_under(K, T) :- memberchk(T, K).

nonempty(T, Model) :- member(K, Model), falls_under(K, T), !.

%!  true_in(+Prop, +Model) is semidet.

true_in(prop(a, S, P), M) :- forall((member(K, M), falls_under(K, S)), falls_under(K, P)).
true_in(prop(e, S, P), M) :- \+ (member(K, M), falls_under(K, S), falls_under(K, P)).
true_in(prop(i, S, P), M) :- member(K, M), falls_under(K, S), falls_under(K, P), !.
true_in(prop(o, S, P), M) :- member(K, M), falls_under(K, S), \+ falls_under(K, P), !.
