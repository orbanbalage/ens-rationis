/*  logic/reduction.pl -- reduction of the imperfect moods to the four
    perfect moods of the first figure.

    Hugon, Logica Minor tr. III q.1 a.6 (pp. 194-200); Aristotle, Prior
    Analytics I.7 (29a19-29b25).

    Direct (ostensive) reduction reads the consonants of the mood's name:
      the initial letter names the perfect mood (B Barbara, C Celarent,
        D Darii, F Ferio);
      "S vult simpliciter verti, P vero per accid.,
       M vult transponi, C per impossibile duci."  (p. 195)
    A letter after the first vowel acts on the major, after the second on
    the minor, after the third on the conclusion of the perfect mood
    (which is converted to give back the conclusion of the imperfect one).

    Reduction per impossibile assumes the contradictory of the conclusion
    together with one premiss and concludes, in a perfect mood, the
    opposite of the other premiss.  The verse "Febiferaxis obit terras
    spheramque quotannis" (p. 199) gives, by its vowels, the conclusion of
    the perfect mood used for each imperfect mood.
*/

:- encoding(utf8).

:- module(reduction,
          [ name_operations/2,     % +Name, -Ops
            reduce/3,              % +Name, -PerfectName, -Steps
            reduce_syllogism/4,    % +Syl, +Ops, +Perfect, -Steps
            per_impossibile/3,     % +Name, -PerfectName, -Steps
            febiferaxis/2          % ?Name, ?ConclusionLetter
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(propositions).
:- use_module(syllogism).
:- use_module(conversion).
:- use_module(opposition).

%!  name_operations(+Name, -Ops) is det.
%   Ops = ops(Initial, MajorOps, MinorOps, ConclusionOps, Transpose)
%   read from the letters s, p, m, c of the mood's name.

name_operations(Name, ops(Initial, OMaj, OMin, OCon, Transpose)) :-
    atom_chars(Name, [Initial|Cs]),
    segments(Cs, Segs),
    Segs = [S1, S2, S3 | _],
    maplist(conversions, [S1, S2, S3], [OMaj, OMin, OCon]),
    (   member(Seg, [S1, S2, S3]), memberchk(m, Seg) -> Transpose = true
    ;   Transpose = false
    ).

%   segments(+Chars, -Segs): the consonants after each vowel.
segments(Cs, Segs) :-
    drop_to_vowel(Cs, Rest),
    (   Rest = [_|After]
    ->  take_consonants(After, Seg, Rest1),
        segments(Rest1, Segs1),
        Segs = [Seg|Segs1]
    ;   Segs = []
    ).

drop_to_vowel([], []).
drop_to_vowel([C|Cs], R) :-
    (   vowel(C) -> R = [C|Cs] ; drop_to_vowel(Cs, R) ).

take_consonants([], [], []).
take_consonants([C|Cs], Seg, Rest) :-
    (   vowel(C) -> Seg = [], Rest = [C|Cs]
    ;   Seg = [C|Seg1], take_consonants(Cs, Seg1, Rest)
    ).

vowel(C) :- memberchk(C, [a, e, i, o, u]).

conversions(Seg, Ops) :-
    findall(Op, ( member(L, Seg), letter_op(L, Op) ), Ops).

letter_op(s, simple).
letter_op(p, per_accidens).
letter_op(c, per_impossibile).

initial_perfect(b, barbara).
initial_perfect(c, celarent).
initial_perfect(d, darii).
initial_perfect(f, ferio).

%!  reduce(+Name, -PerfectName, -Steps) is semidet.
%   Direct reduction of the named mood, run on its abstract syllogism.
%   Steps is a list of step(Operation, Before, After).

reduce(Name, Perfect, Steps) :-
    mood_name(Name, Fig, Dir, Letters),
    \+ perfect_mood(Name),
    name_operations(Name, Ops),
    Ops = ops(Initial, _, _, _, _),
    initial_perfect(Initial, Perfect),
    abstract_syllogism(Fig, Dir, Letters, Syl),
    reduce_syllogism(Syl, Ops, Perfect, Steps).

reduce_syllogism(syl(Maj, Min, C), ops(_, OMaj, OMin, OCon, T), Perfect, Steps) :-
    \+ memberchk(per_impossibile, OMaj),
    \+ memberchk(per_impossibile, OMin),
    apply_conversions(OMaj, Maj, Maj1, major, S1),
    apply_conversions(OMin, Min, Min1, minor, S2),
    (   T == true
    ->  NewMaj = Min1, NewMin = Maj1, S3 = [step(transpose, [Maj1, Min1], [NewMaj, NewMin])]
    ;   NewMaj = Maj1, NewMin = Min1, S3 = []
    ),
    perfect_conclusion(Perfect, NewMaj, NewMin, C1),
    S4 = [step(perfect(Perfect), syl(NewMaj, NewMin), C1)],
    apply_conversions(OCon, C1, C2, conclusion, S5),
    C2 == C,
    append([S1, S2, S3, S4, S5], Steps).

apply_conversions([], P, P, _, []).
apply_conversions([K|Ks], P0, P, Role, [step(convert(Role, K), P0, P1)|Ss]) :-
    convert(P0, K, P1),
    apply_conversions(Ks, P1, P, Role, Ss).

%!  perfect_conclusion(+Perfect, +Major, +Minor, -Conclusion) is semidet.
%   Conclusion follows from Major and Minor in the perfect mood Perfect.

perfect_conclusion(Perfect, Maj, Min, C) :-
    mood_name(Perfect, first, direct, [A, B, L]),
    Maj = prop(A, M, P),
    Min = prop(B, S, M),
    S \== P,
    C = prop(L, S, P).

%!  per_impossibile(+Name, -PerfectName, -Steps) is nondet.
%   The contradictory of the conclusion is taken with one premiss; a
%   perfect mood then concludes a proposition that cannot be true with
%   the other premiss (its contradictory or contrary, directly or after
%   simple conversion of either).

per_impossibile(Name, Perfect, [step(assume, contradictory_of(C), NotC),
                                step(perfect(Perfect), syl(PMaj, PMin), C1),
                                step(incompatible(Kind), Dropped, C2)]) :-
    mood_name(Name, Fig, Dir, Letters),
    \+ perfect_mood(Name),
    abstract_syllogism(Fig, Dir, Letters, syl(Maj, Min, C)),
    contradictory(C, NotC),
    select(Dropped, [Maj, Min], [Kept]),
    member(Pair, [[Kept, NotC], [NotC, Kept]]),
    Pair = [X0, Y0],
    maybe_simple(X0, PMaj),
    maybe_simple(Y0, PMin),
    perfect_mood(Perfect),
    perfect_conclusion(Perfect, PMaj, PMin, C1),
    maybe_simple(C1, C2),
    maybe_simple(Dropped, D2),
    incompatible(D2, C2, Kind).

maybe_simple(P, P).
maybe_simple(P, Q) :- convert(P, simple, Q).

incompatible(P, Q, contradictory) :- opposition(contradictory, P, Q).
incompatible(P, Q, contrary)      :- opposition(contrary, P, Q).

%!  febiferaxis(?Name, ?Letter)
%   "Febiferaxis obit terras spheramque quotannis": the vowels, in order,
%   for the five indirect moods of the first figure, the four of the
%   second and the six of the third (pp. 199-200).

febiferaxis(Name, Letter) :-
    verse_word_moods(Words),
    member(Word-Moods, Words),
    verse_vowels(Word, Vowels),
    nth1(I, Moods, Name),
    nth1(I, Vowels, Letter).

verse_word_moods([ febiferaxis       - [baralipton, celantes, dabitis, fapesmo, frisesomorum],
                   obit_terras       - [cesare, camestres, festino, baroco],
                   spheramque_quotannis - [darapti, felapton, disamis, datisi, bocardo, ferison]
                 ]).

%   The vowels of each part of the verse.  In "spheramque quotannis" the
%   u after q is not counted (Hugon counts six vowels there).
verse_vowels(Word, Vowels) :-
    atom_chars(Word, Cs),
    drop_qu(Cs, Cs1),
    include(vowel, Cs1, Vowels).

drop_qu([], []).
drop_qu([q, u|Cs], [q|Rs]) :- !, drop_qu(Cs, Rs).
drop_qu([C|Cs], [C|Rs]) :- drop_qu(Cs, Rs).
