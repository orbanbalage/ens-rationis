/*  logic/syllogism.pl -- the categorical syllogism: its rules, figures
    and moods.

    Hugon, Logica Minor tr. III q.1 aa.2-5 (pp. 167-194); Aristotle,
    Prior Analytics I.1-7 (24b18-29b25); Peter of Spain, Summulae tr. IV.

    A syllogism is written syl(Major, Minor, Conclusion), each a
    prop/3.  The major premiss is the one that contains the major
    extreme; in a direct mood that is the predicate of the conclusion, in
    an indirect mood its subject ("in modis indirectis majus extremum ...
    est subjectum in conclusione", p. 190).

    The legitimate moods are not listed by hand: they are found by
    applying the eight rules to every arrangement of A, E, I, O in each
    figure, as Hugon does in a.5 (pp. 187-190), and the mnemonic names
    are then matched to them.
*/

:- encoding(utf8).

:- module(syllogism,
          [ rule/2,                % ?RuleId, ?Group
            violations/2,          % +Syl, -RuleIds
            analyse/2,             % +Syl, -Analysis
            figure/3,              % ?Figure, ?MiddleInMajor, ?MiddleInMinor
            abstract_syllogism/4,  % ?Figure, ?Direction, ?Letters, -Syl
            concludes/3,           % ?Figure, ?Direction, ?Letters  (by the rules)
            useful_mood/3,         % ?Figure, ?Direction, ?Letters  (not weakened)
            mood_name/4,           % ?Name, ?Figure, ?Direction, ?Letters
            system/2,              % ?System, ?Figure-Direction
            legitimate_mood/4,     % ?System, ?Figure, ?Direction, ?Letters
            perfect_mood/1,        % ?Name
            figure_rule/2,         % ?Figure, ?RuleId
            figure_rule_holds/3,   % +Figure, +RuleId, +Letters
            check/2,               % +Syl, -Verdict
            name_vowels/2          % +Name, -Letters
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(propositions).

%   ----------------------------------------------------------------
%   The eight rules (a.3, p. 177): four of the terms, four of the
%   propositions.

rule(three_terms,           terms).   % Terminus esto triplex: major, mediusque, minorque.
rule(not_wider,             terms).   % Latius hos quam praemissae conclusio non vult.
rule(middle_not_in_conclusion, terms).% Nequaquam medium capiat conclusio fas est.
rule(middle_distributed,    terms).   % Aut semel aut iterum medius generaliter esto.
rule(not_both_negative,     propositions). % Utraque si praemissa neget, nil inde sequetur.
rule(affirmatives_affirm,   propositions). % Ambae affirmantes nequeunt generare negantem.
rule(not_both_particular,   propositions). % Nil sequitur geminis ex particularibus unquam.
rule(follows_weaker,        propositions). % Pejorem sequitur semper conclusio partem.

%!  figure(?Figure, ?MiddleInMajor, ?MiddleInMinor)
%   "Sub prae prima, sed altera bis prae, tertia bis sub" (p. 181).
%   The fourth is the Galenic figure, which Hugon holds to be "only a new
%   arrangement of the first" (a.4).

figure(first,   subject,   predicate).
figure(second,  predicate, predicate).
figure(third,   subject,   subject).
figure(galenic, predicate, subject).

%!  analyse(+Syl, -Analysis) is semidet.
%   Analysis = analysis(Figure, Direction, Letters, terms(Minor, Middle, Major)).
%   Fails if the syllogism does not have exactly three terms arranged as
%   a syllogism.

analyse(syl(Maj, Min, C), analysis(Fig, Dir, [F1, F2, F3], terms(S, M, P))) :-
    Maj = prop(F1, A1, B1),
    Min = prop(F2, A2, B2),
    C   = prop(F3, X, Y),
    common_term([A1, B1], [A2, B2], M),
    other([A1, B1], M, P),
    other([A2, B2], M, S),
    S \== P,
    (   X == S, Y == P -> Dir = direct
    ;   X == P, Y == S -> Dir = indirect
    ),
    position(Maj, M, PosMaj),
    position(Min, M, PosMin),
    figure(Fig, PosMaj, PosMin).

common_term(L1, L2, M) :-
    member(M, L1), memberchk(M, L2), !.

other([A, B], M, O) :- ( A == M -> O = B ; B == M -> O = A ).

position(prop(_, M, _), M, subject) :- !.
position(prop(_, _, M), M, predicate).

%!  violations(+Syl, -RuleIds) is det.
%   The rules Syl breaks, in Hugon's order.

violations(Syl, Vs) :-
    (   analyse(Syl, analysis(_, _, _, Terms))
    ->  findall(R, ( rule(R, _), R \== three_terms, breaks(R, Syl, Terms) ), Vs)
    ;   Vs = [three_terms]
    ).

breaks(not_wider, syl(Maj, Min, C), terms(S, _, P)) :-
    (   distributed(C, S), \+ distributed(Min, S)
    ;   distributed(C, P), \+ distributed(Maj, P)
    ), !.
breaks(middle_not_in_conclusion, syl(_, _, C), terms(_, M, _)) :-
    terms_of(C, Ts), memberchk(M, Ts).
breaks(middle_distributed, syl(Maj, Min, _), terms(_, M, _)) :-
    \+ distributed(Maj, M),
    \+ distributed(Min, M).
breaks(not_both_negative, syl(Maj, Min, _), _) :-
    quality(Maj, negative), quality(Min, negative).
breaks(affirmatives_affirm, syl(Maj, Min, C), _) :-
    quality(Maj, affirmative), quality(Min, affirmative),
    quality(C, negative).
breaks(not_both_particular, syl(Maj, Min, _), _) :-
    quantity(Maj, particular), quantity(Min, particular).
breaks(follows_weaker, syl(Maj, Min, C), _) :-
    (   ( quality(Maj, negative) ; quality(Min, negative) ),
        quality(C, affirmative)
    ;   ( quantity(Maj, particular) ; quantity(Min, particular) ),
        \+ quantity(C, particular)
    ), !.

%   ----------------------------------------------------------------
%   Moods

letter(a). letter(e). letter(i). letter(o).

%!  abstract_syllogism(?Figure, ?Direction, ?Letters, -Syl) is nondet.
%   The syllogism of the given figure and mood over the terms s (minor),
%   m (middle) and p (major).

abstract_syllogism(Fig, Dir, [A, B, C], syl(prop(A, X1, Y1), prop(B, X2, Y2), Concl)) :-
    figure(Fig, PMaj, PMin),
    member(Dir, [direct, indirect]),
    maplist(letter, [A, B, C]),
    place(PMaj, m, p, X1, Y1),
    place(PMin, m, s, X2, Y2),
    (   Dir == direct -> Concl = prop(C, s, p)
    ;   Concl = prop(C, p, s)
    ).

place(subject,   M, T, M, T).
place(predicate, M, T, T, M).

%!  concludes(?Figure, ?Direction, ?Letters) is nondet.
%   The mood breaks none of the eight rules.

concludes(Fig, Dir, Letters) :-
    abstract_syllogism(Fig, Dir, Letters, Syl),
    violations(Syl, []).

%!  useful_mood(?Figure, ?Direction, ?Letters) is nondet.
%   Hugon sets aside a mood that concludes particularly where the same
%   premisses conclude universally ("quia continentur in aaa, eae,
%   possunt negligi ut non necessarii", p. 188).

useful_mood(Fig, Dir, [A, B, C]) :-
    concludes(Fig, Dir, [A, B, C]),
    \+ weakened(Fig, Dir, [A, B, C]).

weakened(Fig, Dir, [A, B, C]) :-
    subaltern_of(U, C),
    concludes(Fig, Dir, [A, B, U]).

subaltern_of(a, i).
subaltern_of(e, o).

%!  system(?System, ?FigureDirection)
%   The two ways of counting the nineteen moods (a.5 V): with the Galenic
%   figure, or, as the old Scholastics did, with five indirect moods of
%   the first figure in its place ("recte Scholastici veteres
%   suppresserunt omnes modos in prae-sub, et eorum loco suffecerunt modos
%   indirectos", p. 190).

system(scholastic, first-direct).
system(scholastic, first-indirect).
system(scholastic, second-direct).
system(scholastic, third-direct).
system(galenic,    first-direct).
system(galenic,    second-direct).
system(galenic,    third-direct).
system(galenic,    galenic-direct).

legitimate_mood(System, Fig, Dir, Letters) :-
    system(System, Fig-Dir),
    useful_mood(Fig, Dir, Letters).

%!  mood_name(?Name, ?Figure, ?Direction, ?Letters)
%   The verses (p. 189-190):
%     Barbara, Celarent, Darii, Ferio; Baralipton, Celantes, Dabitis,
%     Fapesmo, Frisesomorum; Cesare, Camestres, Festino, Baroco; Darapti,
%     Felapton, Disamis, Datisi, Bocardo, Ferison;
%   and for the Galenic figure: Bamalipton, Camentes, Dimatis, Fresapno,
%   Fresisonorum.

mood_name(barbara,      first,   direct,   [a, a, a]).
mood_name(celarent,     first,   direct,   [e, a, e]).
mood_name(darii,        first,   direct,   [a, i, i]).
mood_name(ferio,        first,   direct,   [e, i, o]).
mood_name(baralipton,   first,   indirect, [a, a, i]).
mood_name(celantes,     first,   indirect, [e, a, e]).
mood_name(dabitis,      first,   indirect, [a, i, i]).
mood_name(fapesmo,      first,   indirect, [a, e, o]).
mood_name(frisesomorum, first,   indirect, [i, e, o]).
mood_name(cesare,       second,  direct,   [e, a, e]).
mood_name(camestres,    second,  direct,   [a, e, e]).
mood_name(festino,      second,  direct,   [e, i, o]).
mood_name(baroco,       second,  direct,   [a, o, o]).
mood_name(darapti,      third,   direct,   [a, a, i]).
mood_name(felapton,     third,   direct,   [e, a, o]).
mood_name(disamis,      third,   direct,   [i, a, i]).
mood_name(datisi,       third,   direct,   [a, i, i]).
mood_name(bocardo,      third,   direct,   [o, a, o]).
mood_name(ferison,      third,   direct,   [e, i, o]).
mood_name(bamalipton,   galenic, direct,   [a, a, i]).
mood_name(camentes,     galenic, direct,   [a, e, e]).
mood_name(dimatis,      galenic, direct,   [i, a, i]).
mood_name(fresapno,     galenic, direct,   [e, a, o]).
mood_name(fresisonorum, galenic, direct,   [e, i, o]).

%!  perfect_mood(?Name)
%   The four direct moods of the first figure, in which the dictum de
%   omni et de nullo is seen at once (a.6 I, p. 194).

perfect_mood(N) :- mood_name(N, first, direct, _).

%!  name_vowels(+Name, -Letters)
%   The first three vowels of a mood's name are its propositions.

name_vowels(Name, Letters) :-
    atom_chars(Name, Cs),
    include([C]>>memberchk(C, [a, e, i, o, u]), Cs, Vs),
    Vs = [A, B, C | _],
    Letters = [A, B, C].

%!  figure_rule(?Figure, ?RuleId)
%   The special rules of each figure (a.4), which Hugon derives from the
%   general ones; figure_rule_holds/3 checks a mood against them.
%     first:   Sit minor affirmans, major vero generalis.
%     second:  Una negans esto, nec major sit specialis.
%     third:   Sit minor affirmans, conclusio particularis.
%     galenic: Major ubi affirmat, generalis tum minor esto;
%              Si minor affirmat, sit conclusio particularis;
%              Si una negat, major generalis postulat esse.

figure_rule(first,   minor_affirmative).
figure_rule(first,   major_universal).
figure_rule(second,  one_negative).
figure_rule(second,  major_universal).
figure_rule(third,   minor_affirmative).
figure_rule(third,   conclusion_particular).
figure_rule(galenic, if_major_affirms_minor_universal).
figure_rule(galenic, if_minor_affirms_conclusion_particular).
figure_rule(galenic, if_one_negative_major_universal).

figure_rule_holds(_, minor_affirmative, [_, B, _]) :- form(B, _, affirmative).
figure_rule_holds(_, major_universal, [A, _, _]) :- form(A, universal, _).
figure_rule_holds(_, one_negative, [A, B, _]) :-
    ( form(A, _, negative) ; form(B, _, negative) ), !.
figure_rule_holds(_, conclusion_particular, [_, _, C]) :- form(C, particular, _).
figure_rule_holds(_, if_major_affirms_minor_universal, [A, B, _]) :-
    ( form(A, _, affirmative) -> form(B, universal, _) ; true ).
figure_rule_holds(_, if_minor_affirms_conclusion_particular, [_, B, C]) :-
    ( form(B, _, affirmative) -> form(C, particular, _) ; true ).
figure_rule_holds(_, if_one_negative_major_universal, [A, B, _]) :-
    (   ( form(A, _, negative) ; form(B, _, negative) )
    ->  form(A, universal, _)
    ;   true
    ).

%!  check(+Syl, -Verdict) is det.
%   Verdict is one of
%     legitimate(Name, Figure, Direction)
%     legitimate_unnamed(Figure, Direction, Letters)  e.g. a weakened mood
%     illegitimate(RuleIds)
%   Singular premisses are read as universals (Hugon tr. II q.2 a.2).

%   Indefinite propositions are first given their quantity by matter.

check(syl(A0, B0, C0), Verdict) :-
    maplist(resolve_indefinite, [A0, B0, C0], [A, B, C]),
    Syl = syl(A, B, C),
    violations(Syl, Vs),
    (   Vs \== []
    ->  Verdict = illegitimate(Vs)
    ;   analyse(Syl, analysis(Fig, Dir, Letters, _)),
        (   mood_name(Name, Fig, Dir, Letters)
        ->  Verdict = legitimate(Name, Fig, Dir)
        ;   Verdict = legitimate_unnamed(Fig, Dir, Letters)
        )
    ).
