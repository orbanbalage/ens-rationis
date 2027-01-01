/*  tests/metaphysics.plt -- tests of the metaphysics (the 24 Theses).

    Run from the repository root:

        swipl -g run_tests -t halt prolog/tests/metaphysics.plt

    The main test runs every claim of every thesis (metaphysics/
    theses.pl).  The others check single derivations, the syllogisms,
    the five ways, and that the syllogisms and the rules agree.
*/

:- encoding(utf8).
:- prolog_load_context(directory, Dir),
   atom_concat(Dir, '/../load.pl', Load),
   ensure_loaded(Load).
:- use_module(library(plunit)).
:- use_module(library(lists)).
:- use_module(library(apply)).

:- begin_tests(texts).

test(bilingual, Problems == []) :-
    check_bilingual(Problems).

test(every_thesis_in_both_languages, [forall(between(1, 24, N)), nondet]) :-
    text(thesis(N), la, _),
    text(thesis(N), en, _),
    translator(thesis(N), en, published(lumbreras)).

test(every_thesis_has_hugon_page, [forall(between(1, 24, N))]) :-
    once(cites(thesis(N), hugon(xxiv_tesis_es, page(_)))).

test(every_thesis_has_a_passage_of_st_thomas, [forall(between(1, 24, N))]) :-
    once(( about(P, thesis(N)), source(P, la, Ref), functor(Ref, aquinas, _) )).

%   Published, or supplied by isidore.co where the Dominican translation
%   leaves a piece out; two pieces no English edition here has right
%   (I q.76 a.3 arg. 3; I q.117 a.2 s.c., misprinted in Benziger; I-II
%   q.3 a.2 ad 5, left out there) are
%   translated by Claude.
test(st_thomas_in_english_is_published) :-
    forall(( text(P, en, _), source(P, en, Ref), functor(Ref, aquinas, _) ),
           (   translator(P, en, published(_))
           ->  true
           ;   translator(P, en, supplied(_))
           ->  true
           ;   memberchk(P, [st(i, 76, 3, obj(3)), st(i, 117, 2, sed_contra),
                              st(i_ii, 3, 2, ad(5))]),
               translator(P, en, claude)
           )).

test(thirteen_effata) :-
    aggregate_all(count, effatum(_, _), 13).

:- end_tests(texts).

:- begin_tests(theses).

test(thesis_holds, [forall(between(1, 24, N)), Failed == []]) :-
    verify_thesis(N, Failed).

test(parts) :-
    aggregate_all(count, thesis(_, ontology), 7),
    aggregate_all(count, thesis(_, cosmology), 5),
    aggregate_all(count, thesis(_, psychology), 9),
    aggregate_all(count, thesis(_, theodicy), 3).

:- end_tests(theses).

:- begin_tests(act_and_potency).

test(compositions) :-
    compositions(god, []),
    compositions(angel, [existence, accident]),
    forall(member(K, [man, brute, plant, stone]),
           compositions(K, [existence, essence, accident])).

test(god_alone_pure_act, all(K == [god])) :-
    pure_act(K).

test(infinity, [nondet]) :-
    infinite(god, simpliciter),
    infinite(angel, secundum_quid(essence)),
    \+ infinite(man, _).

test(only_bodies_multiplied_in_species, all(K == [man, brute, plant, stone])) :-
    multiplied_in_species(K).

test(no_mutable_pure_act) :-
    mutable_is_composite([]).

:- end_tests(act_and_potency).

:- begin_tests(being).

test(real_distinction_in_creatures_only) :-
    \+ really_distinct(god, essence, esse),
    forall(member(K, [angel, man, stone]), really_distinct(K, essence, esse)).

test(analogy_god_creature) :-
    analogy_of_being(god, angel, [proper_proportionality-formal, proportion-virtual]).

test(analogy_between_creatures) :-
    analogy_of_being(man, stone, [proper_proportionality-formal]).

test(analogy_substance_accident) :-
    analogy_of_being(substance, accident, [proper_proportionality-formal, proportion-virtual]).

test(relations, [nondet]) :-
    relation_kind(creature_to_god, real),
    relation_kind(son_to_father, real),
    relation_kind(god_to_creature, of_reason),
    relation_kind(species_to_genus, of_reason).

:- end_tests(being).

:- begin_tests(cosmology).

test(matter_and_form) :-
    essential_parts(man, prime_matter, rational_soul),
    essential_parts(stone, prime_matter, form_of_mixed_body),
    \+ essential_parts(angel, _, _).

test(only_rational_soul_has_esse_per_se, all(F == [rational_soul])) :-
    principle_of_body(F),
    has_esse_per_se(F).

test(individuation, [nondet]) :-
    individuation(man, materia_signata),
    individuation(angel, none_within_species),
    species_of_individual(peter, man),
    species_of_individual(michael, species(michael)).

test(place, [nondet]) :-
    places(stone, one),
    places(angel, one),
    places(god, all),
    \+ presence(angel, circumscriptive).

:- end_tests(cosmology).

:- begin_tests(psychology).

test(souls, all(K-S == [man-rational_soul, brute-sensitive_soul, plant-vegetative_soul])) :-
    soul(K, S).

test(subsistent_forms, all(F == [angelic_form, rational_soul])) :-
    user:substantial_form_of(_, F),
    subsistent_form(F).

test(created_forms, all(F == [angelic_form, rational_soul])) :-
    origin(F, creation).

test(grades_from_the_porphyrian_tree) :-
    grades_of_being(man, [man, animal, living_body, body, substance, being]),
    grades_of_being(plant, [plant, living_body, body, substance, being]).

test(intellectual_kinds, all(K == [god, angel, man])) :-
    user:kind(K), intellectual(K).

test(knowledge, [nondet]) :-
    knows(man, singular, intellect, by_conversion_to_phantasms),
    \+ knows(angel, singular, intellect, by_conversion_to_phantasms),
    \+ needs_agent_intellect(god).

:- end_tests(psychology).

:- begin_tests(theodicy).

test(first_way_series) :-
    series(1, stone, [stone, stick, hand, man, god]).

test(every_way_ends_in_god, [forall(between(1, 5, N))]) :-
    terminus(N, stone, god).

test(fourth_way_grades) :-
    series(4, stone, [stone, man, angel, god]).

test(regress, [forall(between(1, 5, N))]) :-
    no_regress(N, argument(_, _, first(_), mood(conditional, tollens(second), legitimate))).

test(known_a_posteriori, all(W == [a_posteriori])) :-
    how_known(god_exists, W).

test(creation, [nondet]) :-
    can_create(god),
    \+ can_create(angel),
    instrument_of(generation, yes),
    instrument_of(creation, no),
    \+ needs_premotion(god),
    needs_premotion(angel).

:- end_tests(theodicy).

:- begin_tests(arguments).

test(moods) :-
    findall(Id-M, demonstrate(Id, _, M), Ms),
    Ms == [ creature_composite-barbara,
            real_distinction-camestres,
            limited_esse-cesare,
            god_simple-celarent,
            angels_not_conspecific-camestres,
            sensitive_soul_not_subsistent-camestres,
            rational_soul_incorruptible-barbara,
            creative_power_incommunicable-camestres ].

test(render_singular) :-
    show_argument(god_simple, la, [L|_]),
    L == "Deus non est compositum.  (Celarent)",
    show_argument(god_simple, en, [E|_]),
    E == "God is not a composite.  (Celarent)".

test(all_terms_labelled) :-
    forall(( argument(Id, _, _, _, _), member(Lang, [la, en]),
             show_argument(Id, Lang, Lines), member(Line, Lines) ),
           \+ sub_string(Line, _, _, _, "[")).

%   The syllogisms and the rules reach the same conclusions.
test(agree_angels) :-
    \+ multiplied_in_species(angel).
test(agree_souls) :-
    corruption(rational_soul, none),
    \+ subsistent_form(sensitive_soul).
test(agree_creation, all(K == [god])) :-
    can_create(K).

:- end_tests(arguments).
