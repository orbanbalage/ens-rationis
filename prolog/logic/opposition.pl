/*  logic/opposition.pl -- opposition, the square, equipollence, modals.

    Hugon, Logica Minor tr. II q.3 aa.1 and 3 (pp. 153-158, 161-163);
    Aristotle, De Interpretatione 7 (17a38-18a12).

    The four laws of opposition are not stored: they are derived from the
    truth of each form in each matter (propositions:truth_in_matter/3),
    which is how Hugon proves them.  law/4 states each law and holds/1
    checks it against the table.
*/

:- encoding(utf8).

:- module(opposition,
          [ opposition/3,          % ?Kind, ?Prop1, ?Prop2
            opposed/3,             % ?Kind, ?Letter1, ?Letter2
            law/4,                 % ?Kind, ?Matter, ?BothTrue, ?BothFalse
            law_holds/1,           % +Kind
            square_inference/3,    % +Letter-TV, ?Letter2, -TV2
            infer/3,               % +Prop-TV, ?Prop2, -TV2
            contradictory/2,       % ?Prop, ?Prop
            equipollent/2,         % +SignExpr, -Letter
            equipollence_rule/2,   % ?Kind, ?NegationPlace
            modal_letter/2,        % ?Mode, ?Letter
            modal_opposition/3,    % ?Kind, ?Mode1, ?Mode2
            opposition_rank/2      % ?Kind, ?Rank
          ]).

:- use_module(propositions).

%!  opposed(?Kind, ?L1, ?L2) is nondet.
%   Hugon a.1 II-III.  Subalternation is stated from the universal
%   (subalternans) to the particular (subalternata).

opposed(contradictory, a, o).
opposed(contradictory, o, a).
opposed(contradictory, e, i).
opposed(contradictory, i, e).
opposed(contrary,      a, e).
opposed(contrary,      e, a).
opposed(subcontrary,   i, o).
opposed(subcontrary,   o, i).
opposed(subaltern,     a, i).
opposed(subaltern,     e, o).

%!  opposition(?Kind, +P1, ?P2) is nondet.
%   P1 and P2 have the same subject and predicate (Hugon's first two
%   conditions) and differ as Kind says.  Two singulars of opposite
%   quality are contradictories ("Petrus currit, Petrus non currit").

opposition(contradictory, prop(a, S, P), prop(e, S, P)) :-
    singular_term(S), !.
opposition(contradictory, prop(e, S, P), prop(a, S, P)) :-
    singular_term(S), !.
opposition(Kind, prop(F1, S, P), prop(F2, S, P)) :-
    \+ singular_term(S),
    opposed(Kind, F1, F2).

contradictory(P1, P2) :- opposition(contradictory, P1, P2).

%!  opposition_rank(?Kind, ?Rank)
%   Hugon a.1 VII-VIII: contradiction is the greatest opposition and the
%   only one properly so called; the division is analogous, not univocal.

opposition_rank(contradictory, 1).
opposition_rank(contrary,      2).
opposition_rank(subcontrary,   3).
opposition_rank(subaltern,     4).

%!  law(?Kind, ?Matter, ?BothTrue, ?BothFalse)
%   Hugon's laws (a.1 VI), as he states them: whether the two can be true
%   together, false together, in each matter.  For subalterns the fourth
%   law is about transmission and is stated in law_holds(subaltern).

law(contradictory, M, impossible, impossible) :- matter(M).
law(contrary, M, impossible, BF) :-
    matter(M),
    ( M == contingent -> BF = possible ; BF = impossible ).
law(subcontrary, M, BT, impossible) :-
    matter(M),
    ( M == contingent -> BT = possible ; BT = impossible ).

matter(necessary).
matter(contingent).
matter(remote).

%!  law_holds(+Kind) is semidet.
%   The law for Kind follows from the truth table of the four forms.

law_holds(Kind) :-
    memberchk(Kind, [contradictory, contrary, subcontrary]),
    forall(law(Kind, M, BT, BF),
           ( forall(opposed(Kind, F1, F2),
                    ( together(F1, F2, M, true, BT),
                      together(F1, F2, M, false, BF) )) )).
law_holds(subaltern) :-
    % "In materia necessaria, si subalternans est vera, vera erit
    %  subalternata; si falsa subalternans, falsa subalternata; in materia
    %  autem contingenti potest esse subalternans falsa, subalternata vera."
    forall(opposed(subaltern, U, P),
           ( truth_in_matter(U, necessary, T), truth_in_matter(P, necessary, T),
             truth_in_matter(U, contingent, false),
             truth_in_matter(P, contingent, true),
             forall(matter(M), \+ ( truth_in_matter(U, M, true),
                                    truth_in_matter(P, M, false) )) )).

together(F1, F2, M, TV, Possible) :-
    (   truth_in_matter(F1, M, TV), truth_in_matter(F2, M, TV)
    ->  Possible = possible
    ;   Possible = impossible
    ).

%!  square_inference(+L1-TV1, ?L2, -TV2) is nondet.
%   From the truth or falsity of one form, the truth value of another
%   form with the same terms, when the matter is not known: TV2 is
%   `true` or `false` if it is the same in every matter in which L1 has
%   TV1, and `undetermined` otherwise.

square_inference(L1-TV1, L2, TV2) :-
    form(L2, _, _),
    L2 \== L1,
    findall(T, ( matter(M), truth_in_matter(L1, M, TV1),
                 truth_in_matter(L2, M, T) ), Ts0),
    sort(Ts0, Ts),
    (   Ts = [TV2] -> true
    ;   Ts = [] -> TV2 = undetermined
    ;   TV2 = undetermined
    ).

%!  infer(+Prop-TV, ?Prop2, -TV2) is nondet.
%   square_inference/3 on concrete propositions; also covers a singular
%   and its contradictory.

infer(prop(F, S, P)-TV, prop(F2, S, P), TV2) :-
    singular_term(S), !,
    memberchk(F, [a, e]),
    opposition(contradictory, prop(F, S, P), prop(F2, S, P)),
    negate(TV, TV2).
infer(prop(F, S, P)-TV, prop(F2, S, P), TV2) :-
    square_inference(F-TV, F2, TV2).

negate(true, false).
negate(false, true).

%   ----------------------------------------------------------------
%   Equipollence (Hugon a.3, pp. 161-162).
%
%   A sign expression is sign(Pre, Sign, Post): Pre and Post are `non` or
%   `none`, the negation placed before the sign and after the subject;
%   Sign is omnis, nullus, aliquis (= quidam).  The negation "destroys the
%   form and quantity of the signs it precedes" (II).

%!  equipollent(+SignExpr, -Letter) is det.

equipollent(sign(Pre, Sign, Post), Letter) :-
    sign_letter(Sign, L0),
    ( Post == non -> post_negate(L0, L1) ; L1 = L0 ),
    ( Pre  == non -> opposed(contradictory, L1, Letter) ; Letter = L1 ).

sign_letter(omnis,   a).
sign_letter(nullus,  e).
sign_letter(aliquis, i).
sign_letter(quidam,  i).

post_negate(a, e).
post_negate(e, a).
post_negate(i, o).
post_negate(o, i).

%!  equipollence_rule(?Kind, ?Place)
%   "Prae contradic., post contra., prae postque subaltern." (p. 162):
%   negation before the sign makes a proposition equipollent to its
%   contradictory, after it to its contrary, before and after to its
%   subaltern.  Checked in the tests against equipollent/2.

equipollence_rule(contradictory, prae).
equipollence_rule(contrary,      post).
equipollence_rule(subaltern,     prae_postque).

%   ----------------------------------------------------------------
%   Modals (Hugon a.1 IX, pp. 156-157).
%   "Necessarium aequivalet termino universali affirmativo, impossibile
%    termino negativo universali ... possibile aequivalet termino
%    particulari affirmativo ... contingens aequivalet termino particulari
%    negativo."  Contingent here is "not necessarily": possibly not.

modal_letter(necessary,      a).
modal_letter(impossible,     e).
modal_letter(possible,       i).
modal_letter(contingent,     o).

modal_opposition(Kind, M1, M2) :-
    modal_letter(M1, L1),
    modal_letter(M2, L2),
    opposed(Kind, L1, L2).
