/*  logic/propositions.pl -- the categorical proposition.

    Hugon, Logica Minor tr. II q.2 (pp. 127-146).

    A categorical proposition is written

        prop(Form, Subject, Predicate)

    where Form is one of the four letters of the Schools ("Asserit A,
    negat E; verum generaliter ambo. Asserit I, negat O; sed particulariter
    ambo", p. 154), or indef(affirmative) / indef(negative) for an
    indefinite proposition, whose quantity is fixed by its matter.

    A singular proposition ("Petrus est homo") is prop(a, peter, man) or
    prop(e, peter, man) with an individual as subject.  Hugon treats it as
    equivalent to a universal in syllogisms; its contradictory is the
    singular of opposite quality.

    Terms are neutral IDs.  non(T) is the infinite term ("non homo"),
    used in conversion by contraposition.
*/

:- encoding(utf8).

:- module(propositions,
          [ form/3,                % ?Letter, ?Quantity, ?Quality
            quantity/2,            % +Prop, -Quantity
            quality/2,             % +Prop, -Quality
            subject/2, predicate/2,
            distributed/2,         % +Prop, ?Term
            singular_term/1,       % ?Term
            terms_of/2,            % +Prop, -[S,P]
            resolve_indefinite/2,  % +Prop, -Prop
            truth_in_matter/3,     % +Form, +Matter, -TruthValue
            truth/2,               % +Prop, -TruthValue
            matter_of/2            % +Prop, -Matter
          ]).

:- use_module(predicables).

%!  form(?Letter, ?Quantity, ?Quality)

form(a, universal,  affirmative).
form(e, universal,  negative).
form(i, particular, affirmative).
form(o, particular, negative).

quantity(prop(indef(_), _, _), indefinite) :- !.
quantity(prop(F, S, _), singular) :- singular_term(S), memberchk(F, [a, e]), !.
quantity(prop(F, _, _), Q) :- form(F, Q, _).

quality(prop(indef(Q), _, _), Q) :- !.
quality(prop(F, _, _), Q) :- form(F, _, Q).

subject(prop(_, S, _), S).
predicate(prop(_, _, P), P).
terms_of(prop(_, S, P), [S, P]).

singular_term(T) :- atom(T), user:individual_of(T, _), !.
singular_term(T) :- atom(T), user:singular_name(T).

%!  distributed(+Prop, ?Term) is nondet.
%   Supposition of the extremes (Hugon tr. I q.2 a.2; tr. II q.3 a.2 III):
%   the subject is distributed in a universal (and a singular stands for
%   all it signifies); the predicate is distributed in a negative and
%   taken particularly in an affirmative.

distributed(prop(F, S, _), S) :- memberchk(F, [a, e]).
distributed(prop(F, _, P), P) :- memberchk(F, [e, o]).

%!  resolve_indefinite(+Prop, -Resolved) is semidet.
%   Hugon tr. II q.2 a.2 VII (p. 133): in necessary matter the subject of
%   an indefinite supposes distributively ("circulus est rotundus" =
%   "omnis circulus est rotundus"), in contingent matter particularly
%   ("circulus est ferreus" = "aliquis circulus est ferreus").
%   Hugon names only these two.  Remote matter is taken universally, as
%   St Thomas and Grenier say:
%     Aquinas, In I Periherm. lect. 11 n. 9 (on De Int. 7 17b29): the
%       philosophers "utuntur ... indefinitis negativis pro universalibus
%       in his, quae per se removentur ab universalibus; sicut et utuntur
%       indefinitis affirmativis pro universalibus in his, quae per se de
%       universalibus praedicantur";
%     Grenier, Thomistic Philosophy I, n. 45 (p. 31): "An indefinite
%       proposition whose predicate necessarily belongs to or necessarily
%       is incompatible with its subject is universal".
%   Hugon's division of matter (p. 131) is itself Aquinas's, In I
%   Periherm. lect. 13, almost word for word.

resolve_indefinite(prop(indef(Q), S, P), prop(F, S, P)) :-
    !,
    matter(S, P, M),
    indefinite_quantity(M, Quant),
    form(F, Quant, Q).
resolve_indefinite(Prop, Prop).

indefinite_quantity(necessary,  universal).
indefinite_quantity(remote,     universal).
indefinite_quantity(contingent, particular).

%!  truth_in_matter(+Form, +Matter, -TruthValue) is det.
%   The truth of each form in each matter, from Hugon's proofs of the
%   laws of opposition (tr. II q.3 a.1 VI, pp. 155-156):
%     necessary matter: the predicate "si cuidam convenit, omnibus
%       convenit", so A and I are true, E and O false;
%     remote matter: the predicate is excluded per se, so E and O true;
%     contingent matter: the predicate "potest convenire quibusdam, non
%       tamen omnibus", so I and O true, A and E false.
%   Every law of the square follows from this table (see opposition.pl).

truth_in_matter(a, necessary,  true).
truth_in_matter(e, necessary,  false).
truth_in_matter(i, necessary,  true).
truth_in_matter(o, necessary,  false).
truth_in_matter(a, remote,     false).
truth_in_matter(e, remote,     true).
truth_in_matter(i, remote,     false).
truth_in_matter(o, remote,     true).
truth_in_matter(a, contingent, false).
truth_in_matter(e, contingent, false).
truth_in_matter(i, contingent, true).
truth_in_matter(o, contingent, true).

matter_of(prop(_, S, P), M) :- matter(S, P, M).

%!  truth(+Prop, -TruthValue) is semidet.
%   The truth of a proposition about terms in the tree, from its matter.
%   A singular in contingent matter is not settled by matter ("Petrus est
%   albus"), so truth/2 fails for it.

truth(Prop0, TV) :-
    resolve_indefinite(Prop0, Prop),
    Prop = prop(F, S, P),
    matter(S, P, M),
    (   singular_term(S)
    ->  M \== contingent,
        singular_truth(F, M, TV)
    ;   truth_in_matter(F, M, TV)
    ).

singular_truth(a, necessary, true).
singular_truth(e, necessary, false).
singular_truth(a, remote,    false).
singular_truth(e, remote,    true).
