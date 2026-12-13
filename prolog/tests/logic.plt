/*  tests/logic.plt -- tests of the Logic.

    Run from the repository root:

        swipl -g run_tests -t halt prolog/tests/logic.plt

    Many tests check the encoding against Hugon's own statements (the
    nineteen moods, the reduction verses, the laws of the square); others
    check the rules against the model in semantics.pl, so that a rule
    that is too strict or too loose would show.
*/

:- encoding(utf8).
:- prolog_load_context(directory, Dir),
   atom_concat(Dir, '/../load.pl', Load),
   ensure_loaded(Load).
:- use_module(library(plunit)).
:- use_module(library(lists)).
:- use_module(library(apply)).

:- begin_tests(bilingual).

test(no_problems, Problems == []) :-
    check_bilingual(Problems).

test(every_claude_translation_has_latin) :-
    forall(translator(P, en, claude), text(P, la, _)).

:- end_tests(bilingual).

:- begin_tests(predicables).

test(genus, [nondet])      :- predicable(animal, man, genus).
test(species, [nondet])    :- predicable(man, peter, species).
test(difference, [nondet]) :- predicable(rational, man, difference).
test(property, [nondet])   :- predicable(risible, man, property).
test(accident, [nondet])   :- predicable(white, man, accident).
test(remote_genus, [nondet]) :- predicable(substance, peter, genus).

test(ranks, [nondet]) :-
    genus(substance, supreme),
    genus(living_body, subalternate),
    genus(animal, lowest),
    species(body, supreme),
    species(man, lowest).

test(definition) :- definition(man, animal, rational).

test(per_se_modes, [nondet]) :-
    per_se_mode(man, definition(animal, rational), first_mode_primo),
    per_se_mode(man, animal, first_mode_secundo),
    per_se_mode(man, risible, second_mode).

test(matter) :-
    matter(man, animal, necessary),
    matter(man, risible, necessary),
    matter(man, just, contingent),
    matter(animal, rational, contingent),
    matter(man, stone, remote),
    matter(man, irrational, remote).

% Hugon a.6 V: "Homo et planta differunt in genere"; homo et albedo toto genere.
test(differ) :-
    differ(peter, paul, numerically),
    differ(man, brute, in_species),
    differ(man, plant, in_genus).

test(ten_categories, N == 10) :-
    findall(C, category_division(C, _), Cs), length(Cs, N).

test(category_verse_is_a_permutation) :-
    category_order(Order),
    findall(C, category_division(C, _), Cs),
    msort(Order, S), msort(Cs, S).

test(derivation_paths_distinct) :-
    findall(P, category_division(_, P), Ps),
    sort(Ps, Ss), length(Ps, N), length(Ss, N).

test(being_not_univocal) :-
    analogy(proper_proportionality, being, _),
    \+ univocal(being, _).

:- end_tests(predicables).

:- begin_tests(propositions).

test(distribution, [nondet]) :-
    distributed(prop(a, man, animal), man),
    \+ distributed(prop(a, man, animal), animal),
    distributed(prop(e, man, stone), stone),
    distributed(prop(o, animal, rational), rational),
    \+ distributed(prop(i, animal, rational), animal).

test(indefinite_by_matter) :-
    resolve_indefinite(prop(indef(affirmative), man, animal), prop(a, man, animal)),
    resolve_indefinite(prop(indef(affirmative), man, white), prop(i, man, white)),
    % Aquinas, In I Periherm. lect. 11; Grenier n. 45: remote matter too.
    resolve_indefinite(prop(indef(negative), man, stone), prop(e, man, stone)).

test(truth_from_matter, [nondet]) :-
    truth(prop(a, man, animal), true),
    truth(prop(o, man, animal), false),
    truth(prop(a, man, white), false),
    truth(prop(i, man, white), true),
    truth(prop(e, man, stone), true),
    truth(prop(a, peter, man), true).

test(singular_contingent_unsettled, fail) :-
    truth(prop(a, peter, white), _).

:- end_tests(propositions).

:- begin_tests(opposition).

test(laws) :-
    forall(member(K, [contradictory, contrary, subcontrary, subaltern]), law_holds(K)).

%   The traditional square, which square_inference/3 derives from the
%   three matters.
square(a-true,  [e-false, i-true, o-false]).
square(a-false, [e-undetermined, i-undetermined, o-true]).
square(e-true,  [a-false, i-false, o-true]).
square(e-false, [a-undetermined, i-true, o-undetermined]).
square(i-true,  [a-undetermined, e-false, o-undetermined]).
square(i-false, [a-false, e-true, o-true]).
square(o-true,  [a-false, e-undetermined, i-undetermined]).
square(o-false, [a-true, e-false, i-true]).

test(square_inference) :-
    forall(square(Given, Expect),
           forall(member(L-TV, Expect), square_inference(Given, L, TV))).

test(square_agrees_with_semantics) :-
    forall(( square(L1-true, Exp), member(L2-TV, Exp), TV \== undetermined ),
           (   TV == true
           ->  valid([prop(L1, s, p)], prop(L2, s, p))
           ;   opposed(contradictory, L2, L3),
               valid([prop(L1, s, p)], prop(L3, s, p))
           )).

test(singular_contradictory) :-
    opposition(contradictory, prop(a, peter, white), prop(e, peter, white)).

test(equipollence_signs, [nondet]) :-
    % "Non omnis, quidam non; omnis non quasi nullus. Non nullus, quidam;
    %  nullus non, valet omnis. Non aliquis, nullus; non quidam non, valet omnis."
    equipollent(sign(non,  omnis,   none), o),
    equipollent(sign(none, omnis,   non),  e),
    equipollent(sign(non,  nullus,  none), i),
    equipollent(sign(none, nullus,  non),  a),
    equipollent(sign(non,  aliquis, none), e),
    equipollent(sign(non,  quidam,  non),  a).

test(equipollence_rules) :-
    % Prae contradic., post contra., prae postque subaltern.
    forall(member(Sign-L, [omnis-a, nullus-e]),
           ( equipollent(sign(non, Sign, none), C), opposed(contradictory, L, C),
             equipollent(sign(none, Sign, non), K), opposed(contrary, L, K),
             equipollent(sign(non, Sign, non), S), opposed(subaltern, L, S) )).

test(modals, [nondet]) :-
    modal_opposition(contrary, necessary, impossible),
    modal_opposition(contradictory, impossible, possible),
    modal_opposition(contradictory, necessary, contingent),
    modal_opposition(subcontrary, possible, contingent).

:- end_tests(opposition).

:- begin_tests(conversion).

test(legitimate_conversions_are_valid) :-
    forall(( member(L, [a, e, i, o]), convert(prop(L, s, p), _, C) ),
           valid([prop(L, s, p)], C)).

test(verse_letters) :-
    forall(conversion_letters(K, Ls),
           forall(member(L, Ls), convert(prop(L, s, p), K, _))).

test(a_does_not_convert_simply, fail) :-
    valid([prop(a, s, p)], prop(a, p, s)).

test(o_does_not_convert_simply, fail) :-
    valid([prop(o, s, p)], prop(o, p, s)).

test(hugon_example, [nondet]) :-
    % Nullus homo est lapis. Ergo nullus lapis est homo.
    convert(prop(e, man, stone), simple, prop(e, stone, man)),
    % Omnis homo est animal: non "omne animal est homo" sed "aliquod animal est homo".
    convert(prop(a, man, animal), per_accidens, prop(i, animal, man)),
    convert(prop(a, man, animal), contraposition, prop(a, non(animal), non(man))).

:- end_tests(conversion).

:- begin_tests(syllogism).

test(nineteen_scholastic, N == 19) :-
    findall(x, legitimate_mood(scholastic, _, _, _), Xs), length(Xs, N).

test(nineteen_galenic, N == 19) :-
    findall(x, legitimate_mood(galenic, _, _, _), Xs), length(Xs, N).

test(counts_per_figure) :-
    % "Quatuor modi in prima, quatuor in secunda, sex in tertia, quinque in galenica."
    forall(member(F-N, [first-4, second-4, third-6, galenic-5]),
           ( findall(x, useful_mood(F, direct, _), Xs), length(Xs, N) )),
    findall(x, useful_mood(first, indirect, _), Ys), length(Ys, 5).

test(names_match_moods) :-
    forall(mood_name(N, F, D, L),
           ( useful_mood(F, D, L), name_vowels(N, L) )),
    forall(( system(_, F-D), useful_mood(F, D, L) ), mood_name(_, F, D, L)).

test(rules_agree_with_semantics) :-
    forall(abstract_syllogism(F, D, L, syl(A, B, C)),
           (   violations(syl(A, B, C), []) -> valid([A, B], C)
           ;   \+ valid([A, B], C)
           )).

test(figure_rules) :-
    forall(( figure_rule(F, R), useful_mood(F, direct, L) ),
           figure_rule_holds(F, R, L)).

test(hugon_barbara, [nondet, V == legitimate(barbara, first, direct)]) :-
    % Omne animal est sensibile. Atqui omnis homo est animal. Ergo omnis homo est sensibilis.
    check(syl(prop(a, animal, sentient), prop(a, man, animal), prop(a, man, sentient)), V).

test(hugon_camestres, [nondet, V == legitimate(camestres, second, direct)]) :-
    % Omne sensitivum est animal. Atqui nullus lapis est animal. Ergo nullus lapis est sensitivus.
    check(syl(prop(a, sentient, animal), prop(e, stone, animal), prop(e, stone, sentient)), V).

test(hugon_disamis, V == legitimate(disamis, third, direct)) :-
    % Aliquod animal est rationale. Omne animal est substantia. Aliqua substantia est rationalis.
    check(syl(prop(i, animal, rational), prop(a, animal, substance), prop(i, substance, rational)), V).

test(hugon_fapesmo, [nondet, V == legitimate(fapesmo, first, indirect)]) :-
    % Omne animal est vivens. Nullus lapis est animal. Aliquod vivens non est lapis.
    check(syl(prop(a, animal, living_body), prop(e, stone, animal), prop(o, living_body, stone)), V).

test(undistributed_middle, V == illegitimate([middle_distributed])) :-
    check(syl(prop(a, man, animal), prop(a, brute, animal), prop(a, brute, man)), V).

test(singular_premiss, [nondet, V == legitimate(barbara, first, direct)]) :-
    check(syl(prop(a, man, animal), prop(a, peter, man), prop(a, peter, animal)), V).

test(indefinite_premiss, [nondet, V == legitimate(barbara, first, direct)]) :-
    % "Homo est animal" in necessary matter is universal.
    check(syl(prop(a, animal, sentient), prop(indef(affirmative), man, animal),
              prop(a, man, sentient)), V).

test(four_terms, V == illegitimate([three_terms])) :-
    check(syl(prop(a, man, animal), prop(a, stone, body), prop(a, stone, animal)), V).

:- end_tests(syllogism).

:- begin_tests(reduction).

test(direct_reduction) :-
    forall(( mood_name(N, _, _, _), \+ perfect_mood(N), \+ memberchk(N, [baroco, bocardo]) ),
           ( reduce(N, P, _), sub_atom(N, 0, 1, _, I), sub_atom(P, 0, 1, _, I) )).

test(baroco_bocardo_only_per_impossibile, [nondet]) :-
    \+ reduce(baroco, _, _), \+ reduce(bocardo, _, _),
    per_impossibile(baroco, barbara, _),
    per_impossibile(bocardo, barbara, _).

test(disamis_to_darii, [nondet]) :-
    % "sic Disamis reducitur ad Darii, minore Disamis facta majore"
    reduce(disamis, darii, Steps),
    memberchk(step(transpose, _, _), Steps).

test(febiferaxis) :-
    forall(febiferaxis(N, L),
           ( mood_name(P, first, direct, [_, _, L]),
             per_impossibile(N, P, _) )).

test(febiferaxis_covers_fifteen, N == 15) :-
    findall(M, febiferaxis(M, _), Ms), length(Ms, N).

:- end_tests(reduction).

:- begin_tests(hypothetical).

test(si_deus_creat, [nondet]) :-
    % Si Deus creat, existit. Atqui Deus creat. Ergo Deus existit.
    hypothetical(if(creates, exists), creates, exists,
                 mood(conditional, ponens(first), legitimate)),
    % Atqui Deus non creat. Ergo non existit: conclusio sophistica.
    hypothetical(if(creates, exists), not(creates), not(exists),
                 mood(conditional, tollens(first), sophistic)).

test(planta_vivit, [nondet]) :-
    % Si aliquid est planta, vivit. Atqui lapis non vivit. Ergo lapis non est planta.
    hypothetical(if(plant, lives), not(lives), not(plant),
                 mood(conditional, tollens(second), legitimate)),
    hypothetical(if(plant, lives), lives, plant,
                 mood(conditional, ponens(second), sophistic)).

test(anima_humana, [nondet]) :-
    % Anima humana aut est materialis aut est spiritualis.
    hypothetical(or([material, spiritual]), spiritual, and([not(material)]),
                 mood(disjunctive, ponendo_tollens, legitimate)),
    hypothetical(or([material, spiritual]), not(material), spiritual,
                 mood(disjunctive, tollendo_ponens, legitimate)).

test(nemo_amat_simul, [nondet]) :-
    hypothetical(not_both(loves_sin, loves_god), loves_sin, not(loves_god),
                 mood(conjunctive, ponendo_tollens, legitimate)),
    hypothetical(not_both(loves, hates), not(hates), loves,
                 mood(conjunctive, tollendo_ponens, not_per_se)).

:- end_tests(hypothetical).

:- begin_tests(prover).

kb([m1-prop(a, animal, sentient), m2-prop(a, man, animal), m3-prop(e, stone, animal)]).

test(cesare) :-
    kb(KB),
    proves(KB, prop(e, man, stone), proof(_, syllogism(cesare, _, _))).

test(barbara_chain) :-
    proves([p1-prop(a, animal, living_body), p2-prop(a, living_body, body),
            p3-prop(a, man, animal)],
           prop(a, man, body), P),
    proof_steps(P, 2).

test(all_derived_are_valid) :-
    kb(KB),
    derive(KB, 4, Ps),
    findall(P, member(_-P, KB), Prem),
    forall(member(proof(C, _), Ps), valid(Prem, C)).

:- end_tests(prover).

:- begin_tests(render).

test(latin, [nondet]) :-
    render(prop(a, man, animal), la, "Omnis homo est animal."),
    render(prop(a, animal, sentient), la, "Omne animal est sensibile."),
    render(prop(e, man, stone), la, "Nullus homo est lapis."),
    render(prop(o, substance, stone), la, "Aliqua substantia non est lapis."),
    render(prop(a, non(animal), non(man)), la, "Omne non animal est non homo."),
    render(prop(a, peter, man), la, "Petrus est homo.").

test(english) :-
    render(prop(a, man, animal), en, "Every man is an animal."),
    render(prop(o, animal, rational), en, "Some animal is not rational."),
    render(prop(e, peter, stone), en, "Peter is not a stone.").

:- end_tests(render).
