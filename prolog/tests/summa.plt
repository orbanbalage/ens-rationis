/*  tests/summa.plt -- tests of the Summa (I qq.2-11, as texts and as
    proved disputations).

    Run from the repository root:

        swipl -g run_tests -t halt prolog/tests/summa.plt

    The main test runs check_article/2 on every encoded article: every
    argument proved, every objection concluding against the answer and
    struck in a premiss by its reply, every "supra" a conclusion of an
    earlier article.  The others check the texts and that the Summa and
    the metaphysics (step 3) agree.
*/

:- encoding(utf8).
:- prolog_load_context(directory, Dir),
   atom_concat(Dir, '/../load.pl', Load),
   ensure_loaded(Load).
:- use_module(library(plunit)).
:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(library(aggregate)).

encoded(A) :- encoded_article(A).

:- begin_tests(summa_texts).

test(bilingual, Problems == []) :-
    check_bilingual(Problems).

test(one_hundred_eighteen_questions, [nondet]) :-
    aggregate_all(count, question(st(i, _), part(i), _), 118).

test(five_hundred_seventy_four_articles, [nondet]) :-
    aggregate_all(count, article(st(i, _, _), _, _, _), 574).

%   The Prima Secundae so far: beatitude (I-II qq.1-5) and human acts (qq.6-21).
test(prima_secundae_questions, [nondet]) :-
    aggregate_all(count, question(st(i_ii, _), part(i_ii), _), 21),
    aggregate_all(count, article(st(i_ii, _, _), _, _, _), 134).

%   Every article has its objections, a respondeo and a reply to each
%   objection (or one reply to all), in both languages.
test(article_pieces, [forall(article(A, _, _, NObj)), nondet]) :-
    A = st(P, Q, N),
    forall(between(1, NObj, K),
           ( text(st(P, Q, N, obj(K)), la, _), text(st(P, Q, N, obj(K)), en, _) )),
    (   no_respondeo(A)
    ->  true
    ;   text(st(P, Q, N, respondeo), la, _),
        text(st(P, Q, N, respondeo), en, _)
    ),
    (   text(st(P, Q, N, ad(all)), la, _)
    ->  true
    ;   forall(between(1, NObj, K), answered(st(P, Q, N), K))
    ).

%   I q.74 a.3, on the words of Scripture for the six days, has neither
%   sed contra nor respondeo: St Thomas answers the seven objections one
%   by one.
no_respondeo(st(i, 74, 3)).
%   I q.91 a.4, on the account of man's body in Genesis, has a one-line
%   sed contra ("Sed contra est auctoritas Scripturae") and no respondeo.
no_respondeo(st(i, 91, 4)).

%   One reply may answer two objections: "Et similiter dicendum ad
%   secundum et tertium" (I q.13 a.10 ad 2).
answered(st(P, Q, N), K) :-
    text(st(P, Q, N, ad(K)), la, _), !.
answered(st(P, Q, N), K) :-
    K > 1, J is K - 1,
    text(st(P, Q, N, ad(J)), la, T),
    sub_string(T, _, _, _, " et ").
%   ... or the first two: "Et per hoc solvuntur duo prima obiecta"
%   (I q.78 a.1 ad 1).
answered(st(P, Q, N), 2) :-
    text(st(P, Q, N, ad(1)), la, T),
    sub_string(T, _, _, _, "duo prima obiecta").
%   ... or "Et per hoc patet responsio ad duo prima" (I q.93 a.5 ad 1).
answered(st(P, Q, N), 2) :-
    text(st(P, Q, N, ad(1)), la, T),
    sub_string(T, _, _, _, "responsio ad duo prima").
%   ... or "Ad alia duo patet responsio" (I q.103 a.4 ad 2) answers the
%   objection after it too.
answered(st(P, Q, N), K) :-
    K > 2, J is K - 1,
    text(st(P, Q, N, ad(J)), la, T),
    sub_string(T, _, _, _, "Ad alia duo").


test(latin_titles_from_the_prologue, [nondet]) :-
    label(st(i, 2, 1), la, 'Utrum Deum esse sit per se notum'),
    label(st(i, 3, 7), la, 'Utrum sit quocumque modo compositus, vel totaliter simplex'),
    label(st(i, 12, 13), la, 'Utrum, supra cognitionem naturalis rationis, sit in praesenti vita aliqua cognitio Dei per gratiam').

%   The English is the Dominican Fathers', except three pieces they leave
%   out: two supplied by isidore.co, and the embryo argument of I q.76
%   a.3, translated for this edition.
test(english_is_the_dominican_fathers) :-
    forall(( text(T, en, _), T = st(_, _, _, _),
             \+ not_dominican(T, _) ),
           translator(T, en, published(dominican_fathers_1920))).

test(pieces_the_dominican_fathers_leave_out, [nondet]) :-
    findall(T-W, ( translator(T, en, W), T = st(_, _, _, _),
                   W \= published(dominican_fathers_1920) ), L),
    msort(L, S),
    findall(T-W, not_dominican(T, W), E),
    msort(E, S).

not_dominican(st(i, 76, 3, obj(3)), claude).
not_dominican(st(i, 80, 2, ad(3)), supplied(isidore_co)).
not_dominican(st(i, 89, 3, sed_contra), supplied(isidore_co)).
not_dominican(st(i, 117, 2, sed_contra), claude).
not_dominican(st(i_ii, 3, 2, ad(5)), claude).
not_dominican(st(i_ii, 4, 4, ad(1)), supplied(isidore_co)).

test(latin_is_leonine_text, [nondet]) :-
    text(st(i, 2, 3, respondeo), la, T),
    sub_string(T, 0, _, _, "Respondeo dicendum quod Deum esse quinque viis probari potest").

%   I q.10 a.1 arg.5: isidore.co repeats the Latin of arg.6 beside the
%   English of objection 5; the Latin here is Corpus Thomisticum's.
test(latin_not_shifted, [nondet]) :-
    text(st(i, 10, 1, obj(5)), la, L5),
    text(st(i, 10, 1, obj(6)), la, L6),
    L5 \== L6.

%   I q.19 a.8: isidore.co puts "I answer that" one row before its Latin;
%   the respondeo is one piece.
test(respondeo_not_split, [nondet]) :-
    text(st(i, 19, 8, respondeo), en, E),
    sub_string(E, 0, _, _, "The divine will imposes necessity on some things"),
    sub_string(E, _, _, _, "This does not seem to be a sufficient explanation").

:- end_tests(summa_texts).

:- begin_tests(disputation).

test(article_in_order, [forall(encoded(A)), Problems == []]) :-
    check_article(A, Problems).

test(all_four_hundred_forty_four_articles_encoded, [nondet]) :-
    aggregate_all(count, encoded_article(_), 660).

%   q.22: providence imposes necessity on some things provided, not on
%   all, as the will of God does on things willed (q.19 a.8).
test(providence_necessity_on_some, [nondet]) :-
    conclusio(st(i, 22, 4), prop(i, provided_by_god, coming_about_of_necessity)),
    conclusio(st(i, 22, 4), prop(o, provided_by_god, coming_about_of_necessity)),
    conclusio(st(i, 19, 8), prop(o, willed_by_god, coming_about_of_necessity)).

%   q.23: predestination is a part of providence (a.1), so it is in the
%   one predestining only (a.2) and certain of its effect (a.6).
test(predestination_rests_on_providence, [nondet]) :-
    ratio(st(i, 23, 2), respondeo(1), P2, _),
    memberchk(supra(st(i, 23, 1)) - prop(a, praedestinatio, part_of_providence), P2),
    ratio(st(i, 23, 6), respondeo(1), P6, _),
    memberchk(supra(st(i, 23, 1)) - _, P6),
    conclusio(st(i, 23, 1), prop(a, praedestinatio, part_of_providence)).

%   q.24: the book of life is the knowledge of predestination (a.1), so
%   it regards properly the life of glory (a.2, sed contra).
test(book_of_life_rests_on_predestination, [nondet]) :-
    ratio(st(i, 24, 2), sed_contra, P, _),
    memberchk(supra(st(i, 24, 1)) - prop(a, liber_vitae, the_knowledge_of_predestination), P),
    conclusio(st(i, 24, 3), prop(e, ordained_to_eternal_life_by_divine_predestination, able_to_be_blotted_out_of_the_book_of_life)).

%   q.25: what implies contradiction is not subject to omnipotence
%   (a.3), so neither is that the past should not have been (a.4).
test(past_not_subject_to_omnipotence, [nondet]) :-
    ratio(st(i, 25, 4), respondeo, P, _),
    memberchk(supra(st(i, 25, 3)) - prop(e, implying_contradiction, subject_to_divine_omnipotence), P),
    conclusio(st(i, 25, 4), prop(e, the_past_not_having_been, subject_to_divine_omnipotence)).

%   q.26: God is blessed (a.1); as to the object, God alone is
%   beatitude, created beatitude is not God (a.3).
test(beatitude_object_and_act, [nondet]) :-
    conclusio(st(i, 26, 1), prop(a, god, blessed)),
    conclusio(st(i, 26, 3), prop(a, beatitudo_ex_parte_obiecti, identical_with_god)),
    conclusio(st(i, 26, 3), prop(e, beatitudo_creata, identical_with_god)).

%   q.27: two processions in God, of the word, a generation (a.2), and
%   of love, not a generation (a.4); no more (a.5).
test(two_processions, [nondet]) :-
    conclusio(st(i, 27, 2), prop(a, processio_verbi, a_generation)),
    conclusio(st(i, 27, 4), prop(e, processio_amoris, a_generation)),
    conclusio(st(i, 27, 5), prop(e, god, having_more_than_two_processions)).

%   q.28: the relations are real (a.1), the same in reality as the
%   essence (a.2), and really distinct from one another (a.3).
test(real_relations_one_with_the_essence, [nondet]) :-
    conclusio(st(i, 28, 1), prop(a, paternitas, real_in_god)),
    conclusio(st(i, 28, 2), prop(a, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)),
    conclusio(st(i, 28, 3), prop(a, paternitas, really_distinct_from_its_opposite_relation)).

%   q.29: Boethius's definition stands (a.1); "person" is said of God
%   (a.3) and there signifies relation (a.4).
test(person_signifies_relation_in_god, [nondet]) :-
    conclusio(st(i, 29, 1), prop(a, definitio_boetii, a_fitting_definition_of_person)),
    conclusio(st(i, 29, 3), prop(a, nomen_personae, fittingly_said_of_god)),
    conclusio(st(i, 29, 4), prop(a, nomen_personae_in_divinis, signifying_relation)).

%   I q.29 a.2: the Leonine "sed contra" (objections 4-5) concludes
%   truly, and its corrected premisses are met by the replies.
test(sed_contra_correcta_concludes_truly, [nondet]) :-
    forall(sed_contra_correcta(A, N),
           ( ratio(A, obj(N), _, C), conclusio(A, C0), C0 =@= C,
             ratio(A, ad(N), _, _) )),
    sed_contra_correcta(st(i, 29, 2), 4).

%   q.30: several persons (a.1), only three (a.2), and numeral terms
%   add only negation (a.3).
test(three_persons_only, [nondet]) :-
    conclusio(st(i, 30, 1), prop(a, god, having_several_persons)),
    conclusio(st(i, 30, 2), prop(a, god, having_only_three_persons)),
    conclusio(st(i, 30, 3), prop(e, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).

%   q.31: the Trinity is in God (a.1); the Son is other (alius) than
%   the Father (a.2), but not something else (aliud) (a.2 ad 4).
test(son_other_but_not_another_thing, [nondet]) :-
    conclusio(st(i, 31, 1), prop(a, trinitas, existing_in_god)),
    conclusio(st(i, 31, 2), prop(a, filius, other_than_the_father)),
    ratio(st(i, 31, 2), ad(4), _, prop(e, filius, another_thing_than_the_father)).

%   q.32: the Trinity is not known by natural reason (a.1); five
%   notions, neither more nor fewer (a.3).
test(trinity_not_by_reason_five_notions, [nondet]) :-
    conclusio(st(i, 32, 1), prop(e, trinitas, knowable_by_natural_reason)),
    conclusio(st(i, 32, 3), prop(e, god, having_fewer_than_five_notions)),
    conclusio(st(i, 32, 3), prop(e, god, having_more_than_five_notions)).

%   q.33: the Father is a principle (a.1) and unbegotten, innascibility
%   being His property (a.4).
test(father_principle_and_unbegotten, [nondet]) :-
    conclusio(st(i, 33, 1), prop(a, persona_patris, a_principle)),
    conclusio(st(i, 33, 4), prop(a, persona_patris, unbegotten)),
    conclusio(st(i, 33, 4), prop(a, innascibilitas, a_property_proper_to_the_father)).

%   q.34: "Word" is a personal name, proper to the Son, and implies a
%   relation to creatures.
test(word_personal_proper_to_son, [nondet]) :-
    conclusio(st(i, 34, 1), prop(a, nomen_verbi, a_personal_name_in_god)),
    conclusio(st(i, 34, 2), prop(a, nomen_verbi, the_proper_name_of_the_son)),
    conclusio(st(i, 34, 3), prop(a, nomen_verbi, implying_a_relation_to_creatures)).

%   q.35: "Image" is personal and proper to the Son; the Holy Ghost is
%   not an image.
test(image_proper_to_son, [nondet]) :-
    conclusio(st(i, 35, 1), prop(a, nomen_imaginis, a_personal_name_in_god)),
    conclusio(st(i, 35, 2), prop(a, nomen_imaginis, proper_to_the_son)),
    conclusio(st(i, 35, 2), prop(e, spiritus_sanctus, an_image_in_god)).

%   q.36: the Holy Ghost proceeds from the Son (a.2), from the Father
%   through the Son (a.3), and the Father and the Son are one principle
%   of Him (a.4), rendered with a plural copula.
test(filioque_one_principle, [nondet]) :-
    conclusio(st(i, 36, 2), prop(a, spiritus_sanctus, proceeding_from_the_son)),
    conclusio(st(i, 36, 3), prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son)),
    conclusio(st(i, 36, 4), prop(a, pater_et_filius, one_principle_of_the_holy_ghost)),
    render:render(prop(a, pater_et_filius, one_principle_of_the_holy_ghost), la, La),
    sub_string(La, _, _, _, " sunt "),
    render:render(prop(a, pater_et_filius, one_principle_of_the_holy_ghost), en, En),
    sub_string(En, _, _, _, " are ").

%   q.37: "Love" is the Holy Ghost's proper name, and the Father loves
%   Himself (and the Son, and us) by the Holy Ghost.
test(love_proper_to_holy_ghost, [nondet]) :-
    conclusio(st(i, 37, 1), prop(a, nomen_amoris, the_proper_name_of_the_holy_ghost)),
    conclusio(st(i, 37, 2), prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)),
    ratio(st(i, 37, 2), ad(3), _, prop(a, persona_patris, loving_himself_by_the_holy_ghost)).

%   q.75: the soul is not a body but the act of a body; the human soul
%   is subsistent and incorruptible, not composed of matter and form,
%   not man, and not of one species with the angel.
test(the_essence_of_the_soul, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 3-respondeo,
                        4-respondeo(2), 5-respondeo(3), 6-respondeo(1), 7-respondeo]),
           prove_ratio(st(i, 75, A), P, _)).

%   q.76: the intellectual principle is the form of the body (a.1),
%   multiplied with the bodies (a.2), the one soul in man (a.3) and his
%   only substantial form (a.4), united to such a body fittingly (a.5),
%   through no accidental dispositions (a.6) and no body (a.7), and whole
%   in each part (a.8).
test(the_union_of_soul_and_body, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo,
                        5-respondeo, 6-respondeo, 7-respondeo(2), 8-respondeo(2)]),
           prove_ratio(st(i, 76, A), P, _)),
    conclusio(st(i, 76, 2), prop(e, principium_intellectivum, one_in_all_men)),
    conclusio(st(i, 76, 4), prop(a, anima_humana, the_only_substantial_form_in_man)),
    label(st(i, 76, 6), la, 'Utrum mediante aliquo accidente').

%   q.77: the essence of the soul is not its power (a.1); the powers are
%   several (a.2), distinguished by acts and objects (a.3), ordered
%   (a.4), some in the soul alone, some in the composite (a.5), all
%   flowing from its essence (a.6), one through another (a.7); intellect
%   and will remain actually in the separated soul, the sensitive powers
%   do not (a.8).
test(the_powers_of_the_soul_in_general, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 3-respondeo(1),
                        4-respondeo, 5-respondeo(2), 6-respondeo, 7-respondeo(2),
                        8-respondeo(1), 8-respondeo(2)]),
           prove_ratio(st(i, 77, A), P, _)),
    conclusio(st(i, 77, 1), prop(e, essentia_animae, power_of_the_soul)),
    conclusio(st(i, 77, 8), prop(e, potentiae_sensitivae, actually_in_the_separated_soul)).

%   q.78: the appetitive and the locomotive are genera of powers, though
%   neither a soul nor a mode of living (a.1); the vegetative powers
%   (a.2); five exterior senses (a.3); four interior senses, Avicenna's
%   fifth not being distinct from the imagination (a.4).
test(the_specific_powers_of_the_soul, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 1-respondeo(3), 2-respondeo(1),
                        2-respondeo(2), 3-respondeo, 4-respondeo(1), 4-respondeo(5)]),
           prove_ratio(st(i, 78, A), P, _)),
    conclusio(st(i, 78, 4), prop(e, vis_quinta_avicennae, distinct_from_the_imagination)).

%   q.79: the intellect is a passive power of the soul (aa.1-2); the
%   active intellect is something of each soul (aa.3-5); memory is in the
%   intellect and no other power (aa.6-7); reason, higher and lower
%   reason, intelligence, speculative and practical intellect are one
%   power (aa.8-11); synderesis is a natural habit and conscience an act
%   (aa.12-13).
test(the_intellectual_powers, [nondet]) :-
    forall(member(A-P, [1-respondeo(2), 2-respondeo(2), 3-respondeo, 4-respondeo(2), 5-respondeo,
                        6-respondeo(1), 7-respondeo(2), 8-respondeo, 9-respondeo, 10-respondeo,
                        11-respondeo, 12-respondeo(1), 13-respondeo(3)]),
           prove_ratio(st(i, 79, A), P, _)),
    conclusio(st(i, 79, 13), prop(e, conscientia, power_of_the_soul)).

%   q.80: the appetitive is a special power of the soul (a.1); the
%   sensitive and intellectual appetites are two powers (a.2).
test(the_appetitive_powers_in_general, [nondet]) :-
    prove_ratio(st(i, 80, 1), respondeo(2), _),
    prove_ratio(st(i, 80, 2), respondeo, _),
    conclusio(st(i, 80, 2), prop(a, appetitus_sensitivus_et_intellectivus, two_powers)).

%   q.81: sensuality is only appetitive (a.1); the irascible and
%   concupiscible are two powers (a.2) and obey reason (a.3).
test(sensuality, [nondet]) :-
    forall(member(A-P, [1-respondeo(2), 2-respondeo(1), 2-respondeo(2), 3-respondeo(1), 3-respondeo(2)]),
           prove_ratio(st(i, 81, A), P, _)),
    conclusio(st(i, 81, 3), prop(a, irascibilis_et_concupiscibilis, obeying_reason)).

%   q.82: the will desires the last end of necessity (a.1) but not
%   whatever it desires (a.2); the intellect is simply higher (a.3); the
%   will moves the intellect as agent (a.4) and is not divided into
%   irascible and concupiscible (a.5).
test(the_will, [nondet]) :-
    forall(member(A-P, [1-respondeo(2), 2-respondeo(1), 3-respondeo(1), 4-respondeo(1), 5-respondeo]),
           prove_ratio(st(i, 82, A), P, _)),
    conclusio(st(i, 82, 3), prop(a, intellectus, simply_higher_than_the_will)).

%   q.83: man has free choice (a.1); it is a power, not a habit (a.2),
%   an appetitive power (a.3), and not a power other than the will (a.4).
%   q.119: food is changed into true human nature (a.1); the semen is
%   from the surplus food (a.2).  This ends the Prima Pars.
%   I-II q.2: happiness consists in no external good (a.4, the four
%   I-II q.14: counsel is an inquiry (a.1), not of the end as such
%   (a.2), of what is done by us (a.3), not of all we do (a.4), by
%   analysis (a.5), and actually finite (a.6).
test(counsel, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo, 2-ad(1), 2-ad(2), 3-respondeo, 4-respondeo, 4-sed_contra, 5-respondeo, 6-respondeo, 6-sed_contra]),
           prove_ratio(st(i_ii, 14, A), P, _)),
    check_article(st(i_ii, 14, 4), []).

%   I-II q.13: choice is substantially an act of the will (a.1), not in
%   brutes (a.2), not of the end as such (a.3), always of human acts
%   (a.4), only of what is apprehended as possible (a.5), and not of
%   necessity (a.6).
test(choice, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo, 3-respondeo(1), 3-respondeo(2), 4-respondeo, 5-respondeo, 5-ad(1), 6-respondeo]),
           prove_ratio(st(i_ii, 13, A), P, _)),
    conclusio(st(i_ii, 13, 3), prop(e, ultimus_finis, cadens_sub_electione)),
    conclusio(st(i_ii, 13, 6), prop(e, homo, eligens_ex_necessitate)).

%   I-II q.12: intention is an act of the will (a.1), not always of the
%   last end (a.2); one can intend several things at once (a.3); the
%   intention of the end and the willing of the means are one movement
%   (a.4); brutes do not intend the end properly (a.5).
test(intention, [nondet]) :-
    forall(member(A-P, [1-respondeo, 1-ad(4), 2-respondeo, 3-respondeo(1), 3-respondeo(2), 4-respondeo, 5-respondeo(1), 5-respondeo(2)]),
           prove_ratio(st(i_ii, 12, A), P, _)),
    conclusio(st(i_ii, 12, 1), prop(a, intentio, actus_voluntatis_in_genere)),
    conclusio(st(i_ii, 12, 5), prop(e, animal_brutum, intendens_finem_proprie)).

%   I-II q.11: enjoyment is an act of the appetitive power (a.1); it
%   belongs to brutes imperfectly and to rational nature perfectly (a.2);
%   properly it is of the last end only (a.3), and imperfectly also of
%   the end possessed in intention only (a.4).
test(enjoyment, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 2-respondeo(2), 2-respondeo(3), 2-respondeo(4), 3-respondeo(1), 3-respondeo(2), 4-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i_ii, 11, A), P, _)),
    conclusio(st(i_ii, 11, 3), prop(a, id_quo_aliquis_proprie_fruitur, ultimus_finis)),
    text(st(i_ii, 11, 2, ad(1)), en, T),
    \+ sub_atom(T, _, _, _, 'Ad secundum').

%   I-II q.10: the will wills something naturally (a.1); happiness moves
%   it of necessity, particular goods do not, and no object as to the
%   exercise (a.2); neither passion (a.3) nor God (a.4) moves it of
%   necessity.
test(how_the_will_is_moved, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 2-respondeo(2), 2-respondeo(3), 2-ad(3), 3-respondeo, 4-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i_ii, 10, A), P, _)),
    conclusio(st(i_ii, 10, 2), prop(a, beatitudo_hominis, movens_voluntatem_ex_necessitate)),
    conclusio(st(i_ii, 10, 4), prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)),
    text(st(i_ii, 10, 3, sed_contra), en, T),
    sub_atom(T, _, _, _, 'is not moved of necessity').

%   I-II q.9: the will is moved by the intellect (a.1) and the sensitive
%   appetite (a.2), moves itself (a.3), is moved from without (a.4), not
%   directly by a heavenly body (a.5), and by God alone as exterior
%   principle (a.6).
test(what_moves_the_will, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo, 3-respondeo, 4-respondeo(2), 5-respondeo, 5-ad(1), 5-ad(3), 6-respondeo(1), 6-respondeo(2)]),
           prove_ratio(st(i_ii, 9, A), P, _)),
    conclusio(st(i_ii, 9, 5), prop(e, voluntas, directe_motum_a_corpore_caelesti)),
    conclusio(st(i_ii, 9, 6), prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).

%   I-II q.8: the will is of the good alone (a.1); as a power it extends
%   to the means, its simple act is of the end alone (a.2); it wills the
%   end without the means, not the means without the end (a.3).
test(the_will_and_what_it_wills, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 2-respondeo(2), 2-ad(3), 3-sed_contra, 3-respondeo(1), 3-respondeo(2)]),
           prove_ratio(st(i_ii, 8, A), P, _)),
    conclusio(st(i_ii, 8, 1), prop(a, voluntas, appetitus_tantum_boni)),
    conclusio(st(i_ii, 8, 3), prop(o, actus_quo_vult_finem, actus_quo_vult_media)),
    label(st(i_ii, 8, 1), la, 'Utrum voluntas sit tantum boni').

%   I-II q.7: circumstances are accidents of human acts (a.1), for the
%   theologian to consider (a.2), fittingly enumerated (a.3); "why" is
%   the most important (a.4).
test(the_circumstances_of_human_acts, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(2), 2-ad(1), 3-respondeo, 4-respondeo(3), 4-ad(1), 4-ad(2)]),
           prove_ratio(st(i_ii, 7, A), P, _)),
    conclusio(st(i_ii, 7, 1), prop(a, circumstantia, accidens_actus_humani)),
    conclusio(st(i_ii, 7, 4), prop(a, circumstantia_cuius_gratia, principalissima_circumstantia)).

%   I-II q.6: human acts are voluntary (a.1), brutes' acts imperfectly
%   (a.2); not willing can be voluntary (a.3); the will's own act cannot
%   be compelled (a.4); violence causes the involuntary (a.5), fear does
%   not simply (a.6), nor concupiscence (a.7); ignorance does (a.8).
test(the_voluntary_and_the_involuntary, [nondet]) :-
    forall(member(A-P, [2-respondeo(2), 4-respondeo(2), 6-respondeo(2), 6-ad(1), 6-ad(3), 7-ad(2), 8-respondeo(4)]),
           prove_ratio(st(i_ii, 6, A), P, _)),
    conclusio(st(i_ii, 6, 3), prop(a, non_velle_et_non_agere, voluntarium)),
    conclusio(st(i_ii, 6, 4), prop(e, voluntas_humana, coactum)),
    conclusio(st(i_ii, 6, 8), prop(a, ignorantia_antecedens, causa_involuntarii_simpliciter)).

%   I-II q.5: man can attain happiness (a.1), one more than another as to
%   its enjoyment (a.2), but not in this life (a.3); perfect happiness
%   cannot be lost (a.4), nor be attained by nature (a.5) or through a
%   creature (a.6); works are required (a.7), and every man desires it
%   (a.8).
test(attainment_of_happiness, [nondet]) :-
    forall(member(A-P, [1-ad(1), 2-respondeo(2), 2-ad(3), 3-respondeo(3), 3-ad(3), 4-respondeo(3), 5-ad(1), 5-ad(2), 7-ad(2), 8-respondeo]),
           prove_ratio(st(i_ii, 5, A), P, _)),
    conclusio(st(i_ii, 5, 3), prop(e, homo_in_hac_vita, capax_beatitudinis)),
    conclusio(st(i_ii, 5, 6), prop(a, beatitudo_perfecta, factum_immediate_a_deo)),
    conclusio(st(i_ii, 5, 8), prop(a, man, appetens_beatitudinem)).

%   I-II q.4: delight is required for happiness (a.1), vision ranks
%   before it (a.2); the soul of a saint can be happy without the body
%   (a.5); external goods are not required for perfect happiness (a.7),
%   nor the fellowship of friends, which this life needs (a.8).
test(things_required_for_happiness, [nondet]) :-
    forall(member(A-P, [1-ad(1), 2-respondeo(2), 5-respondeo(3), 5-ad(2), 7-ad(3), 8-respondeo(2)]),
           prove_ratio(st(i_ii, 4, A), P, _)),
    conclusio(st(i_ii, 4, 5), prop(a, anima_sancti_separata, capax_beatitudinis)),
    conclusio(st(i_ii, 4, 8), prop(e, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).

%   I-II q.3: man's happiness, as to its essence, is something created
%   (a.1) and an operation (a.2); not essentially of sense (a.3), nor an
%   act of the will but of the intellect (a.4), of the speculative rather
%   than the practical intellect (a.5); it is in the vision of the divine
%   essence (a.8).
test(what_happiness_is, [nondet]) :-
    forall(member(A-P, [1-respondeo(2), 3-respondeo(3), 4-respondeo(2), 5-respondeo(3), 8-respondeo]),
           prove_ratio(st(i_ii, 3, A), P, _)),
    conclusio(st(i_ii, 3, 4), prop(a, beatitudo_hominis, actus_intellectus)),
    conclusio(st(i_ii, 3, 8), prop(a, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae)).

%   general reasons), nor in any created good, but in God alone (a.8).
test(things_in_which_happiness_consists, [nondet]) :-
    forall(member(A-P, [1-respondeo, 4-respondeo(3), 6-respondeo(1), 7-respondeo(2), 8-respondeo(2)]),
           prove_ratio(st(i_ii, 2, A), P, _)),
    conclusio(st(i_ii, 2, 4), prop(e, bona_exteriora, in_quo_consistit_beatitudo)),
    conclusio(st(i_ii, 2, 8), prop(a, god, in_quo_consistit_beatitudo)).

%   I-II q.1: every human action is for an end (a.1); every agent acts
%   for an end (a.2); one man's will cannot have several last ends
%   (a.5); irrational creatures concur in man's last end as to the
%   thing, not as to its attainment (a.8).
test(last_end_of_man, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 5-respondeo(3), 8-respondeo(2)]),
           prove_ratio(st(i_ii, 1, A), P, _)),
    conclusio(st(i_ii, 1, 5), prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)),
    conclusio(st(i_ii, 1, 8), prop(a, irrational_creature, concurring_in_mans_last_end)).

test(propagation_of_man_as_to_the_body, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1)]),
           prove_ratio(st(i, 119, A), P, _)),
    conclusio(st(i, 119, 2), prop(a, semen, produced_from_the_surplus_food)).

%   q.118: the sensitive soul is caused by the power in the semen (a.1);
%   the intellectual soul is not, but is created (a.2); souls are not
%   created before their bodies (a.3).
test(production_of_man_as_to_the_soul, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(3), 2-respondeo(1), 2-respondeo(2), 3-respondeo(1)]),
           prove_ratio(st(i, 118, A), P, _)),
    conclusio(st(i, 118, 2), prop(a, anima_intellectiva, produced_by_creation)).

%   q.117: one man can teach another (a.1); men do not enlighten the
%   angels (a.2); the soul cannot change corporeal matter by its natural
%   power (a.3); the separated soul cannot move bodies (a.4).
test(action_of_man, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo]),
           prove_ratio(st(i, 117, A), P, _)),
    conclusio(st(i, 117, 4), prop(e, anima_separata_a_corpore, moving_a_body_by_its_natural_power)).

%   q.116: fate is something, as the ordering of providence (a.1); it is
%   in the created causes (a.2); as subject to providence it is
%   unchangeable (a.3); not all things are subject to it (a.4).
test(fate, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo, 3-respondeo(1), 4-respondeo(1)]),
           prove_ratio(st(i, 116, A), P, _)),
    conclusio(st(i, 116, 4), prop(o, creature, subject_to_fate)).

%   q.115: some bodies are active (a.1); there are seminal virtues in
%   corporeal matter (a.2); the heavenly bodies cause the movements of
%   bodies here below (a.3) but not human actions (a.4); the demons are
%   not subject to them (a.5); not all their effects are necessary (a.6).
test(action_of_bodies, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo, 3-respondeo, 4-respondeo(1), 5-respondeo, 6-respondeo(1)]),
           prove_ratio(st(i, 115, A), P, _)),
    conclusio(st(i, 115, 6), prop(o, effectus_corporis_caelestis, resulting_of_necessity)).

%   q.114: the demons assail men (a.1); tempting is the devil's proper
%   office (a.2); not every sin is from his instigation (a.3); they work
%   wonders but not true miracles (a.4); the demon overcome is kept for a
%   time from assailing the same man (a.5).
test(assaults_of_the_demons, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo, 3-respondeo(1), 4-respondeo(1), 5-respondeo(1)]),
           prove_ratio(st(i, 114, A), P, _)),
    conclusio(st(i, 114, 4), prop(e, demon, able_to_work_miracles)).

%   q.113: men are guarded by the angels (a.1), each by his own (a.2), of
%   the lowest order (a.3), every wayfarer (a.4), from birth (a.5); the
%   guardian never forsakes him (a.6) nor grieves (a.7); the angels resist
%   one another only by consulting God on contrary merits (a.8).
test(guardian_angels, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 3-respondeo(1), 4-respondeo, 5-respondeo, 6-respondeo(1), 7-respondeo, 8-respondeo(1)]),
           prove_ratio(st(i, 113, A), P, _)),
    conclusio(st(i, 113, 6), prop(e, angelus_custos, forsaking_the_man_in_his_charge)).

%   q.112: some angels are sent in ministry (a.1); the higher are never
%   sent to the outward ministry (a.2); those sent see God but do not
%   assist (a.3); the Dominations are not sent, the five lower orders are
%   (a.4).
test(mission_of_the_angels, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 3-respondeo(1), 3-respondeo(2), 4-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i, 112, A), P, _)),
    conclusio(st(i, 112, 2), prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry)).

%   q.111: men are enlightened by the angels (a.1); an angel cannot
%   change man's will from within, though he can move it (a.2); he can
%   change man's imagination (a.3) and senses (a.4).
test(angels_and_men, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 2-respondeo(2), 3-respondeo, 4-respondeo]),
           prove_ratio(st(i, 111, A), P, _)),
    conclusio(st(i, 111, 2), prop(e, angel, able_to_change_the_will_of_man_from_within)).

%   q.110: the corporeal creature is governed by the angels (a.1); they
%   cannot give form to matter immediately (a.2); they can move bodies
%   locally (a.3); they cannot work miracles (a.4).
test(angels_and_bodies, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo, 3-respondeo(1), 3-respondeo(2), 4-respondeo(1)]),
           prove_ratio(st(i, 110, A), P, _)),
    conclusio(st(i, 110, 4), prop(e, angel, able_to_work_miracles)).

%   q.109: the demons are still in the orders as to nature (a.1); there
%   is precedence among them (a.2); one does not enlighten another (a.3);
%   the good angels preside over the bad (a.4).
test(orders_of_the_bad_angels, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo]),
           prove_ratio(st(i, 109, A), P, _)),
    conclusio(st(i, 109, 3), prop(e, daemon_superior, enlightening_an_inferior_demon)).

%   q.108: the angels are not one hierarchy on the part of the multitude
%   (a.1); each hierarchy has several orders (a.2); in an order, as we
%   know them, are many angels (a.3); the orders are by nature as well as
%   grace (a.4); they are fittingly named (a.5) and ranked (a.6); they
%   remain after the Judgment (a.7); men are taken up into them (a.8).
test(hierarchies_and_orders_of_the_angels, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo(1), 5-respondeo,
                        6-respondeo(1), 6-respondeo(2), 7-respondeo(1), 8-respondeo(1)]),
           prove_ratio(st(i, 108, A), P, _)),
    conclusio(st(i, 108, 1), prop(e, angeli, of_one_hierarchy)).

%   q.107: one angel speaks to another (a.1); the lower to the higher,
%   though not every speech is an illumination (a.2); an angel speaks to
%   God (a.3); local distance does nothing in it (a.4); one angel can
%   perceive another's speech without the rest (a.5).
test(speech_of_the_angels, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 2-respondeo(2), 3-respondeo(1), 4-respondeo, 5-respondeo(1)]),
           prove_ratio(st(i, 107, A), P, _)),
    conclusio(st(i, 107, 4), prop(e, locutio_angeli, affected_by_local_distance)).

%   q.106: a higher angel enlightens a lower one (a.1); no angel can change
%   another's will (a.2); the lower never enlighten the higher (a.3); the
%   higher impart to the lower all they receive from God (a.4).
test(illumination_of_the_angels, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 2-respondeo(2), 3-respondeo(2), 4-respondeo(1)]),
           prove_ratio(st(i, 106, A), P, _)),
    conclusio(st(i, 106, 2), prop(e, angel, able_to_change_the_will_of_another_angel)).

%   q.105: God can move matter to form (a.1) and any body (a.2)
%   immediately; He moves the created intellect (a.3) and will (a.4); He
%   works in every agent, which keeps its own operation (a.5); He can act
%   outside the order of secondary causes (a.6); what He does outside the
%   order of nature is a miracle (a.7), and one miracle is greater than
%   another (a.8).
test(change_of_creatures_by_god, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo, 3-respondeo(1), 3-respondeo(2), 4-respondeo(2),
                        5-respondeo(1), 5-respondeo(3), 6-respondeo(1), 7-respondeo, 8-respondeo(1)]),
           prove_ratio(st(i, 105, A), P, _)),
    conclusio(st(i, 105, 5), prop(a, agens_creatum, having_its_own_operation)).

%   q.104: creatures need to be kept in being by God (a.1), some through
%   intermediate causes (a.2); God can reduce them to nothing (a.3), but
%   nothing is reduced to nothing (a.4).
test(preservation_of_things, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 1-respondeo(3), 2-respondeo(1), 2-respondeo(2),
                        3-respondeo, 4-respondeo(1)]),
           prove_ratio(st(i, 104, A), P, _)),
    conclusio(st(i, 104, 4), prop(e, creature, reduced_to_nothing)).

%   q.103: the world is governed (a.1), for an end outside it (a.2), by
%   one (a.3); all things are subject to that government (a.5), and
%   nothing happens outside its order (a.7) or resists it (a.8).
test(government_of_things_in_general, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 2-respondeo(2),
                        3-respondeo(1), 4-respondeo(1), 5-respondeo(1), 5-respondeo(2),
                        6-respondeo(1), 7-respondeo(1), 8-respondeo(1), 8-respondeo(2)]),
           prove_ratio(st(i, 103, A), P, _)),
    conclusio(st(i, 103, 3), prop(a, mundus, governed_by_one)).

%   q.102: paradise is a corporeal place in the east (a.1), fit for human
%   habitation (a.2); man was placed there to dress and keep it (a.3),
%   but not made there (a.4).
test(paradise, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo, 3-respondeo(1), 4-respondeo]),
           prove_ratio(st(i, 102, A), P, _)),
    conclusio(st(i, 102, 4), prop(e, primus_homo, made_in_paradise)).

%   q.101: children in innocence would not have been born perfect in
%   knowledge (a.1), nor with the perfect use of reason (a.2).
test(condition_of_the_offspring_as_to_knowledge, [nondet]) :-
    forall(member(A, [1, 2]), prove_ratio(st(i, 101, A), respondeo, _)),
    conclusio(st(i, 101, 2), prop(e, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason)).

%   q.100: children in innocence would have been born with original
%   righteousness (a.1), but not confirmed in it (a.2).
test(condition_of_the_offspring_as_to_righteousness, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 2-respondeo(2)]),
           prove_ratio(st(i, 100, A), P, _)),
    conclusio(st(i, 100, 2), prop(e, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).

%   q.99: children in innocence would have had strength only for the
%   acts of infancy (a.1), and both sexes would have been begotten (a.2).
test(condition_of_the_offspring_as_to_the_body, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo]),
           prove_ratio(st(i, 99, A), P, _)),
    conclusio(st(i, 99, 2), prop(a, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).

%   q.98: in the state of innocence there would have been generation
%   (a.1), by coition, without immoderate concupiscence (a.2).
test(preservation_of_the_species, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 2-respondeo(2)]),
           prove_ratio(st(i, 98, A), P, _)),
    conclusio(st(i, 98, 2), prop(a, homo_in_statu_innocentiae, begetting_by_coition)).

%   q.97: man in innocence was immortal, not by nature (a.1),
%   impassible in the proper sense (a.2), needed food (a.3), and the
%   tree of life warded off corruption without making him immortal
%   absolutely (a.4).
test(preservation_of_the_individual, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 2-respondeo(2), 3-respondeo, 4-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i, 97, A), P, _)),
    conclusio(st(i, 97, 1), prop(a, homo_in_statu_innocentiae, immortal)).

%   q.96: man in innocence was master over the animals (a.1), over
%   every creature not made to God's image but not the angels (a.2);
%   there was inequality among men (a.3); and man could rule free men,
%   not slaves (a.4).
test(mastership_of_man_in_innocence, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 2-respondeo(3), 3-respondeo(1), 3-respondeo(2), 3-respondeo(3), 4-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i, 96, A), P, _)),
    conclusio(st(i, 96, 2), prop(e, homo_in_statu_innocentiae, master_over_the_angels)).

%   q.95: the first man was created in grace (a.1), had passions only
%   consequent on reason (a.2), all the virtues in a sense (a.3), and
%   works more meritorious than ours as to grace (a.4).
test(grace_and_justice_of_the_first_man, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 2-respondeo(2), 2-respondeo(3), 3-respondeo(1), 3-respondeo(2), 4-respondeo(1), 4-respondeo(3)]),
           prove_ratio(st(i, 95, A), P, _)),
    conclusio(st(i, 95, 1), prop(a, primus_homo, created_in_grace)).

%   q.94: the first man did not see God through His essence (a.1), nor
%   the angels (a.2), knew all that man is naturally instructed in
%   (a.3), and could not be deceived in the state of innocence (a.4).
test(state_of_the_first_mans_intellect, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 1-respondeo(2), 2-respondeo(1), 3-respondeo(1), 3-respondeo(2), 4-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i, 94, A), P, _)),
    conclusio(st(i, 94, 4), prop(e, homo_in_statu_innocentiae, able_to_be_deceived)).

%   q.93: man is to the image of God, though not perfectly (a.1), and
%   irrational creatures are not (a.2); the image is in the mind (a.6),
%   chiefly in its acts (a.7), by comparison with God as object (a.8).
test(image_of_god, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo, 3-respondeo(1), 4-respondeo, 5-respondeo, 6-respondeo, 7-respondeo, 8-respondeo, 9-respondeo]),
           prove_ratio(st(i, 93, A), P, _)),
    conclusio(st(i, 93, 1), prop(a, homo, to_the_image_of_god)).

%   q.92: the woman was fittingly made in the first production of
%   things (a.1), from man (a.2), from his rib (a.3), and immediately by
%   God (a.4).
test(production_of_the_woman, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(1), 2-respondeo(4), 3-respondeo(2), 4-respondeo]),
           prove_ratio(st(i, 92, A), P, _)),
    conclusio(st(i, 92, 4), prop(a, mulier, produced_immediately_by_god)).

%   q.91: the first man's body was made of the slime of the earth (a.1),
%   immediately by God (a.2), and aptly disposed (a.3); a.4 has no
%   respondeo, its replies answering one by one.
test(production_of_the_first_mans_body, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo, 3-respondeo, 4-ad(1)]),
           prove_ratio(st(i, 91, A), P, _)),
    conclusio(st(i, 91, 2), prop(a, corpus_primi_hominis, produced_immediately_by_god)),
    \+ conclusio(st(i, 91, 4), _).

test(production_of_the_first_mans_soul, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(2), 3-respondeo(1), 4-respondeo(1)]),
           prove_ratio(st(i, 90, A), P, _)),
    conclusio(st(i, 90, 3), prop(a, anima_rationalis, produced_immediately_by_god)).

test(knowledge_of_the_separated_soul, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo(1),
                        5-respondeo, 6-respondeo(1), 7-respondeo, 8-respondeo(1)]),
           prove_ratio(st(i, 89, A), P, _)),
    conclusio(st(i, 89, 5), prop(a, habitus_scientiae_hic_acquisitae, remaining_in_the_separated_soul)).

test(how_the_soul_knows_what_is_above_it, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo, 3-respondeo(1)]),
           prove_ratio(st(i, 88, A), P, _)),
    conclusio(st(i, 88, 3), prop(a, quidditas_rei_materialis, first_known_by_us_in_this_life)).

test(how_the_soul_knows_itself, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(2), 4-respondeo]),
           prove_ratio(st(i, 87, A), P, _)),
    conclusio(st(i, 87, 1), prop(a, intellectus_noster, knowing_itself_through_its_act)).

test(what_the_intellect_knows_in_material_things, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo(2)]),
           prove_ratio(st(i, 86, A), P, _)),
    conclusio(st(i, 86, 1), prop(a, intellectus_noster, knowing_material_singulars_indirectly_by_reflection)).

test(mode_and_order_of_understanding, [nondet]) :-
    forall(member(A-P, [1-respondeo, 2-respondeo(3), 3-respondeo(1), 4-respondeo(1),
                        5-respondeo, 6-respondeo(1), 7-respondeo(2), 8-respondeo(3)]),
           prove_ratio(st(i, 85, A), P, _)),
    conclusio(st(i, 85, 2), prop(e, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).

test(knowledge_of_bodies, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(1), 3-respondeo(1), 4-respondeo(1),
                        5-respondeo(1), 6-respondeo(1), 7-respondeo(1), 8-respondeo]),
           prove_ratio(st(i, 84, A), P, _)),
    conclusio(st(i, 84, 6), prop(a, cognitio_intellectualis, derived_from_sensible_things)).

test(free_choice, [nondet]) :-
    forall(member(A-P, [1-respondeo(1), 2-respondeo(2), 3-respondeo(1), 4-respondeo]),
           prove_ratio(st(i, 83, A), P, _)),
    conclusio(st(i, 83, 4), prop(e, liberum_arbitrium, a_power_other_than_the_will)).

%   q.74: the seven days are sufficiently enumerated, are distinguished
%   by some order on either reading, and the words of Scripture for them
%   are fitting (a.3, without respondeo, by its replies).
test(the_seven_days_together, [nondet]) :-
    prove_ratio(st(i, 74, 1), respondeo(1), _),
    prove_ratio(st(i, 74, 1), respondeo(2), _),
    prove_ratio(st(i, 74, 2), respondeo(1), _),
    prove_ratio(st(i, 74, 2), respondeo(2), _),
    forall(between(1, 7, N), prove_ratio(st(i, 74, 3), ad(N), _)).

%   q.73: the completion of the works is ascribed to the seventh day;
%   God rested on it in two ways; it is blessed and sanctified.
test(the_seventh_day, [nondet]) :-
    prove_ratio(st(i, 73, 1), respondeo, _),
    prove_ratio(st(i, 73, 2), respondeo(1), _),
    prove_ratio(st(i, 73, 2), respondeo(2), _),
    prove_ratio(st(i, 73, 3), respondeo(1), _),
    prove_ratio(st(i, 73, 3), respondeo(2), _).

%   q.72: the land animals, adorning the lowest body, are fittingly
%   produced on the sixth day, and the work is fittingly described.
test(work_of_the_sixth_day, [nondet]) :-
    prove_ratio(st(i, 72, 1), respondeo(1), _),
    prove_ratio(st(i, 72, 1), respondeo(2), _).

%   q.71: the fishes and birds, adorning the middle body, are fittingly
%   produced on the fifth day, and the work is fittingly described.
test(work_of_the_fifth_day, [nondet]) :-
    prove_ratio(st(i, 71, 1), respondeo(1), _),
    prove_ratio(st(i, 71, 1), respondeo(2), _).

%   q.70: the lights were fittingly produced on the fourth day, for
%   men's service; they are not living beings as plants and animals
%   are, but are moved by an apprehending substance.
test(work_of_the_fourth_day, [nondet]) :-
    prove_ratio(st(i, 70, 1), respondeo, _),
    prove_ratio(st(i, 70, 2), respondeo(4), _),
    prove_ratio(st(i, 70, 3), respondeo(1), _),
    prove_ratio(st(i, 70, 3), respondeo(2), _).

%   q.69: the gathering of the waters and the production of plants are
%   fittingly placed on the third day.
test(work_of_the_third_day, [nondet]) :-
    prove_ratio(st(i, 69, 1), respondeo(1), _),
    prove_ratio(st(i, 69, 1), respondeo(2), _),
    prove_ratio(st(i, 69, 2), respondeo, _).

%   q.68: the firmament was made on the second day; there are waters
%   above it; there is not one heaven only.
test(work_of_the_second_day, [nondet]) :-
    prove_ratio(st(i, 68, 1), respondeo(2), _),
    prove_ratio(st(i, 68, 2), respondeo(1), _),
    prove_ratio(st(i, 68, 3), respondeo, _),
    prove_ratio(st(i, 68, 4), respondeo, _).

%   name_gender/2 makes a name's predicates agree in Latin.
test(latin_gender_of_names, [nondet]) :-
    render:render(prop(a, terra, one_only), la, S),
    S == "Terra est una tantum.".

%   q.67: light is not a body but a sensible quality; its production
%   was fittingly placed on the first day.
test(light_of_the_first_day, [nondet]) :-
    prove_ratio(st(i, 67, 1), respondeo(1), _),
    prove_ratio(st(i, 67, 2), respondeo(2), _),
    prove_ratio(st(i, 67, 3), respondeo(5), _),
    prove_ratio(st(i, 67, 4), respondeo(1), _).

%   q.66: prime matter was not formless before its formation in time;
%   heavenly bodies have not the matter of the elements.
test(order_of_creation_to_distinction, [nondet]) :-
    prove_ratio(st(i, 66, 1), respondeo(1), _),
    prove_ratio(st(i, 66, 1), respondeo(2), _),
    prove_ratio(st(i, 66, 2), respondeo(1), _),
    prove_ratio(st(i, 66, 3), respondeo, _),
    prove_ratio(st(i, 66, 4), respondeo, _).

%   q.65: corporeal creatures are from God, made for His goodness,
%   produced immediately by Him; their forms are not poured in by angels.
test(creation_of_corporeal_creatures, [nondet]) :-
    prove_ratio(st(i, 65, 1), respondeo, _),
    prove_ratio(st(i, 65, 2), respondeo, _),
    prove_ratio(st(i, 65, 3), respondeo, _),
    prove_ratio(st(i, 65, 4), respondeo, _),
    prove_ratio(st(i, 65, 4), respondeo(2), _).

%   q.64: the demons keep their natural knowledge, are obstinate in
%   evil, have sorrow as an act of will, and are punished in hell and in
%   the dark atmosphere.
test(punishment_of_the_demons, [nondet]) :-
    prove_ratio(st(i, 64, 1), respondeo, _),
    prove_ratio(st(i, 64, 2), respondeo, _),
    prove_ratio(st(i, 64, 2), respondeo(2), _),
    prove_ratio(st(i, 64, 3), respondeo, _),
    prove_ratio(st(i, 64, 4), respondeo, _).

%   q.63: an angel can sin by its nature; the first sin was pride; the
%   devil desired to be as God by likeness, was not evil in his first
%   instant, and his sin induced the others; more stood than fell.
test(sin_of_the_angels, [nondet]) :-
    prove_ratio(st(i, 63, 1), respondeo, _),
    prove_ratio(st(i, 63, 2), respondeo, _),
    prove_ratio(st(i, 63, 3), respondeo(5), _),
    prove_ratio(st(i, 63, 4), respondeo, _),
    prove_ratio(st(i, 63, 5), respondeo, _),
    prove_ratio(st(i, 63, 6), respondeo, _),
    prove_ratio(st(i, 63, 7), respondeo, _),
    prove_ratio(st(i, 63, 8), respondeo, _),
    prove_ratio(st(i, 63, 9), respondeo, _).

%   q.62: the angels, created in grace, merited beatitude after one act
%   of charity; the blessed cannot sin nor advance in beatitude.
test(grace_and_glory_of_the_angels, [nondet]) :-
    prove_ratio(st(i, 62, 1), respondeo(2), _),
    prove_ratio(st(i, 62, 2), respondeo, _),
    conclusio(st(i, 62, 3), prop(a, angel, created_in_sanctifying_grace)),
    prove_ratio(st(i, 62, 4), respondeo, _),
    prove_ratio(st(i, 62, 5), respondeo, _),
    prove_ratio(st(i, 62, 6), respondeo(2), _),
    prove_ratio(st(i, 62, 7), respondeo, _),
    conclusio(st(i, 62, 8), prop(e, angelus_beatus, able_to_sin)),
    prove_ratio(st(i, 62, 9), respondeo, _).

%   q.61: the angels were made by God, not from eternity, not before the
%   corporeal world, and in the highest body.
test(production_of_the_angels, [nondet]) :-
    prove_ratio(st(i, 61, 1), respondeo, _),
    prove_ratio(st(i, 61, 2), respondeo, _),
    conclusio(st(i, 61, 3), prop(e, angel, created_before_the_corporeal_world)),
    prove_ratio(st(i, 61, 4), respondeo(2), _).

%   q.60: the angels love with natural and elective love, themselves,
%   one another as themselves, and God more than themselves.
test(love_of_the_angels, [nondet]) :-
    prove_ratio(st(i, 60, 1), respondeo, _),
    prove_ratio(st(i, 60, 2), respondeo, _),
    prove_ratio(st(i, 60, 3), respondeo(2), _),
    prove_ratio(st(i, 60, 4), respondeo, _),
    conclusio(st(i, 60, 5), prop(a, angel, loving_god_more_than_itself_with_natural_love)).

%   q.59: the angels have will, distinct from their nature and intellect,
%   and free choice, but no irascible and concupiscible.
test(will_of_the_angels, [nondet]) :-
    prove_ratio(st(i, 59, 1), respondeo, _),
    prove_ratio(st(i, 59, 2), respondeo(2), _),
    conclusio(st(i, 59, 3), prop(a, angel, having_free_choice)),
    prove_ratio(st(i, 59, 4), respondeo, _).

%   q.58: the angel knows without discursion, composition or falsity,
%   with a morning and an evening knowledge that are not one.
test(mode_of_angelic_knowledge, [nondet]) :-
    prove_ratio(st(i, 58, 1), respondeo, _),
    prove_ratio(st(i, 58, 2), respondeo(2), _),
    conclusio(st(i, 58, 3), prop(e, angel, knowing_by_discursion)),
    prove_ratio(st(i, 58, 4), respondeo, _),
    prove_ratio(st(i, 58, 5), respondeo(3), _),
    prove_ratio(st(i, 58, 6), respondeo, _),
    conclusio(st(i, 58, 7), prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).

%   q.57: angels know material things and singulars, the future only in
%   its causes, thoughts only in their effects, and some mysteries of
%   grace only as revealed in the Word.
test(angels_knowledge_of_material_things, [nondet]) :-
    conclusio(st(i, 57, 1), prop(a, angel, knowing_material_things)),
    prove_ratio(st(i, 57, 2), respondeo(2), _),
    conclusio(st(i, 57, 3), prop(e, angel, knowing_future_things_in_themselves)),
    prove_ratio(st(i, 57, 4), respondeo, _),
    prove_ratio(st(i, 57, 5), respondeo(2), _).

%   q.56: an angel knows itself, another angel, and God by its natural
%   principles.
test(angels_knowledge_of_immaterial_things, [nondet]) :-
    conclusio(st(i, 56, 1), prop(a, angel, knowing_itself)),
    prove_ratio(st(i, 56, 1), respondeo(2), _),
    conclusio(st(i, 56, 2), prop(a, angel, knowing_another_angel)),
    conclusio(st(i, 56, 3), prop(a, angel, able_to_know_god_by_its_natural_principles)),
    prove_ratio(st(i, 56, 3), respondeo, _).

%   q.55: an angel does not know all by its essence, its species are
%   connatural, and the higher angels have more universal species.
test(medium_of_angelic_knowledge, [nondet]) :-
    conclusio(st(i, 55, 1), prop(e, angel, knowing_all_things_by_its_essence)),
    prove_ratio(st(i, 55, 2), respondeo(2), _),
    conclusio(st(i, 55, 3), prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower)),
    prove_ratio(st(i, 55, 3), respondeo, _).

%   q.54: the angel's action is not its substance, nor its understanding
%   its being, nor its power its essence; it has no active and possible
%   intellect and no sensitive powers.
test(angels_knowledge, [nondet]) :-
    conclusio(st(i, 54, 1), prop(e, angel, whose_action_is_its_substance)),
    prove_ratio(st(i, 54, 2), respondeo, _),
    prove_ratio(st(i, 54, 3), respondeo, _),
    conclusio(st(i, 54, 5), prop(e, angel, having_sensitive_powers)),
    prove_ratio(st(i, 54, 5), respondeo, _).

%   q.53: a blessed angel can move locally; continuously through the
%   middle, or not, without it; and its movement is in time.
test(angels_local_movement, [nondet]) :-
    conclusio(st(i, 53, 1), prop(a, angelus_beatus, able_to_move_locally)),
    prove_ratio(st(i, 53, 2), respondeo(2), _),
    conclusio(st(i, 53, 3), prop(a, motus_angeli, in_time)),
    prove_ratio(st(i, 53, 3), respondeo(2), _).

%   q.52: an angel is in a place by applying its power, in one place
%   only, and two angels are not in the same place.
test(angels_and_place, [nondet]) :-
    conclusio(st(i, 52, 1), prop(a, angel, in_place)),
    prove_ratio(st(i, 52, 2), respondeo, _),
    conclusio(st(i, 52, 3), prop(e, plures_angeli, able_to_be_in_the_same_place_at_once)),
    prove_ratio(st(i, 52, 3), respondeo, _).

%   q.51: the angels have no bodies naturally united, they sometimes
%   assume bodies, but exercise no proper vital functions in them.
test(angels_and_bodies, [nondet]) :-
    conclusio(st(i, 51, 1), prop(e, angel, having_a_body_naturally_united_to_it)),
    prove_ratio(st(i, 51, 1), respondeo, _),
    conclusio(st(i, 51, 2), prop(a, angeli, sometimes_assuming_bodies)),
    prove_ratio(st(i, 51, 3), respondeo, _).

%   q.50: the angel is incorporeal, a form without matter, the angels
%   exceed all material multitude, no two are of one species, and they
%   are incorruptible (from a.2).
test(substance_of_the_angels, [nondet]) :-
    conclusio(st(i, 50, 1), prop(a, angel, incorporeal)),
    prove_ratio(st(i, 50, 2), respondeo, _),
    conclusio(st(i, 50, 4), prop(e, angel, of_one_species_with_another_angel)),
    ratio(st(i, 50, 5), respondeo, Ps, _),
    memberchk(supra(st(i, 50, 2))-_, Ps),
    prove_ratio(st(i, 50, 5), respondeo, _).

%   q.49: good is the cause of evil, per accidens only; God causes the
%   evil of pain, not of fault; there is no supreme evil (from q.48 a.4).
test(cause_of_evil, [nondet]) :-
    conclusio(st(i, 49, 1), prop(a, malum, caused_by_good)),
    prove_ratio(st(i, 49, 1), respondeo, _),
    conclusio(st(i, 49, 2), prop(e, malum_culpae, reduced_to_god_as_its_cause)),
    prove_ratio(st(i, 49, 2), respondeo(2), _),
    ratio(st(i, 49, 3), respondeo, [supra(st(i, 48, 4))-_|_], _),
    prove_ratio(st(i, 49, 3), respondeo, _).

%   q.48: evil is no nature but the absence of good, found in things,
%   its subject is good, it cannot wholly consume good; evil in
%   voluntary things is pain or fault, and fault is the greater evil.
test(evil, [nondet]) :-
    conclusio(st(i, 48, 1), prop(e, malum, a_nature)),
    prove_ratio(st(i, 48, 1), respondeo, _),
    conclusio(st(i, 48, 3), prop(a, malum, in_good_as_in_its_subject)),
    conclusio(st(i, 48, 4), prop(e, malum, wholly_consuming_good)),
    prove_ratio(st(i, 48, 5), respondeo, _),
    conclusio(st(i, 48, 6), prop(a, culpa, having_more_of_evil_than_pain)),
    prove_ratio(st(i, 48, 6), respondeo(2), _).

%   q.47: the multitude of things is from the intention of God, their
%   inequality from His wisdom, and the world is one by unity of order.
test(distinction_of_things, [nondet]) :-
    conclusio(st(i, 47, 1), prop(a, distinctio_et_multitudo_rerum, from_the_intention_of_the_first_agent)),
    prove_ratio(st(i, 47, 1), respondeo, _),
    conclusio(st(i, 47, 2), prop(e, god, making_all_things_equal)),
    prove_ratio(st(i, 47, 3), respondeo, _),
    ratio(st(i, 47, 3), ad(3), _, prop(e, mundus, multipliable_in_number)).

%   q.46: the world was not from eternity and need not always be; that
%   it began is held by faith alone, not demonstrable; it was created
%   in the beginning of time.
test(beginning_of_the_world, [nondet]) :-
    conclusio(st(i, 46, 1), prop(e, mundus, necessarily_always_existing)),
    prove_ratio(st(i, 46, 1), respondeo, _),
    conclusio(st(i, 46, 2), prop(e, novitas_mundi, demonstrable)),
    prove_ratio(st(i, 46, 2), respondeo, _),
    conclusio(st(i, 46, 3), prop(a, creatio, in_the_beginning_of_time)).

%   q.45: creation is from nothing, possible to God alone, a relation
%   in the creature; the subsistent is properly created; it is common
%   to the Trinity and not mixed in the works of nature.
test(creation, [nondet]) :-
    conclusio(st(i, 45, 1), prop(a, creatio, making_something_from_nothing)),
    conclusio(st(i, 45, 3), prop(a, creatio_passive_accepta, a_relation_to_the_creator_as_principle_of_its_being)),
    prove_ratio(st(i, 45, 5), respondeo, _),
    conclusio(st(i, 45, 6), prop(a, actio_creandi, common_to_the_whole_trinity)),
    conclusio(st(i, 45, 8), prop(e, operatio_naturae, mixed_with_creation)).

%   q.44: all things other than God are caused by Him, prime matter
%   too; God is the first exemplar and the final cause of all things.
test(first_cause_of_beings, [nondet]) :-
    conclusio(st(i, 44, 1), prop(a, other_than_god, caused_by_god)),
    conclusio(st(i, 44, 2), prop(a, materia_prima, created_by_god)),
    prove_ratio(st(i, 44, 3), respondeo, _),
    conclusio(st(i, 44, 4), prop(a, god, the_final_cause_of_all_things)).

%   q.43: mission is temporal only, invisibly by sanctifying grace alone;
%   the Father is not sent; the Holy Ghost is sent visibly; the Son is
%   sent by the Father alone as principle of His person.
test(missions_of_persons, [nondet]) :-
    conclusio(st(i, 43, 2), prop(a, missio_divinae_personae, temporal_only)),
    conclusio(st(i, 43, 3), prop(a, missio_invisibilis, according_to_sanctifying_grace_only)),
    conclusio(st(i, 43, 4), prop(e, persona_patris, such_as_can_be_sent)),
    prove_ratio(st(i, 43, 4), respondeo, _),
    conclusio(st(i, 43, 7), prop(a, spiritus_sanctus, sent_visibly)),
    prove_ratio(st(i, 43, 8), respondeo(2), _).

%   q.42: the persons are equal; the Son is coeternal, equal in
%   greatness and in power, and in the Father; there is an order of
%   nature by origin without priority.
test(equality_of_persons, [nondet]) :-
    conclusio(st(i, 42, 1), prop(a, tres_personae, equal_to_one_another)),
    conclusio(st(i, 42, 3), prop(a, ordo_naturae, found_in_the_divine_persons)),
    solutio(st(i, 42, 2), 2, distinguo(nullum_aeternum_principium, _, sensus(de_principio_originis))),
    conclusio(st(i, 42, 5), prop(a, persona_patris, in_the_son)),
    prove_ratio(st(i, 42, 6), respondeo, _).

%   q.41: the Son is begotten by nature, not by will as principle, of
%   the Father's substance; the power of begetting signifies the divine
%   nature directly; there cannot be several Sons.
test(notional_acts, [nondet]) :-
    conclusio(st(i, 41, 2), prop(a, filius, begotten_by_nature)),
    conclusio(st(i, 41, 3), prop(a, filius, begotten_of_the_substance_of_the_father)),
    prove_ratio(st(i, 41, 5), respondeo(2), _),
    conclusio(st(i, 41, 6), prop(e, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).

%   q.40: the relations distinguish and constitute the persons; without
%   the personal property no hypostasis remains; paternity as
%   constitutive is understood before generation, as relation after.
test(persons_and_relations, [nondet]) :-
    conclusio(st(i, 40, 2), prop(a, relationes_personales, distinguishing_and_constituting_the_divine_persons)),
    conclusio(st(i, 40, 3), prop(e, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)),
    prove_ratio(st(i, 40, 4), respondeo, _),
    prove_ratio(st(i, 40, 4), respondeo(2), _).

%   q.39: essence and person are the same in reality; "God begot God"
%   is true and "essence begets essence" false, by their modes of
%   signifying.
test(persons_and_essence, [nondet]) :-
    conclusio(st(i, 39, 1), prop(a, essentia_divina, the_same_in_reality_as_a_divine_person)),
    conclusio(st(i, 39, 4), prop(a, locutio_deus_genuit_deum, a_true_locution)),
    conclusio(st(i, 39, 5), prop(e, locutio_essentia_generat_essentiam, a_true_locution)),
    prove_ratio(st(i, 39, 5), respondeo(2), _).

%   q.38: "Gift" is a personal name, and, taken personally, the Holy
%   Ghost's proper name, as He proceeds as Love, the first gift.
test(gift_proper_to_holy_ghost, [nondet]) :-
    conclusio(st(i, 38, 1), prop(a, nomen_doni, a_personal_name_in_god)),
    conclusio(st(i, 38, 2), prop(a, nomen_doni, the_proper_name_of_the_holy_ghost)),
    solutio(st(i, 38, 2), 1, distinguo(donum_convenit_filio, _, _)).

%   q.21: distributive, not commutative, justice in God; mercy as to
%   effect, not as to passion.
test(justice_distributive_mercy_in_effect, [nondet]) :-
    conclusio(st(i, 21, 1), prop(e, god, having_commutative_justice)),
    conclusio(st(i, 21, 1), prop(a, god, having_distributive_justice)),
    conclusio(st(i, 21, 3), prop(e, god, merciful_as_to_the_affection_of_passion)).

%   q.20: love in God rests on will in God (q.19 a.1).
test(love_rests_on_will, [nondet]) :-
    rests_on(st(i, 20, 1), st(i, 19, 1)),
    conclusio(st(i, 20, 4), prop(a, better_thing, loved_more_by_god)).

%   q.19: will in God follows from intellect in God (q.14 a.1); His will
%   is immutable as His substance is (q.9 a.1); free choice rests on
%   a.3, that He wills other things not of necessity.
test(will_rests_on_intellect, [nondet]) :-
    rests_on(st(i, 19, 1), st(i, 14, 1)),
    rests_on(st(i, 19, 7), st(i, 9, 1)),
    rests_on(st(i, 19, 10), st(i, 19, 3)).
test(others_not_willed_of_absolute_necessity, [nondet]) :-
    conclusio(st(i, 19, 3), prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)),
    conclusio(st(i, 19, 3), prop(a, god, willing_his_own_goodness_of_necessity)).

%   q.18: God's life rests on His understanding being His substance
%   (q.14 a.4).
test(life_rests_on_understanding, [nondet]) :-
    rests_on(st(i, 18, 3), st(i, 14, 4)),
    conclusio(st(i, 18, 3), prop(a, god, having_life_most_properly)).

%   q.17 a.1 rests on q.16 a.1: natural things are true by relation to
%   the divine intellect, false only in a certain respect, to ours.
test(falsity_rests_on_truth, [nondet]) :-
    rests_on(st(i, 17, 1), st(i, 16, 1)),
    conclusio(st(i, 17, 1), prop(e, natural_thing, false_by_relation_to_the_divine_intellect)).

%   q.16: the true is convertible with being, as the Metaphysics has
%   the transcendentals; truth in God rests on q.14 a.4.
test(true_convertible_with_being, [nondet]) :-
    conclusio(st(i, 16, 3), prop(a, being, true)),
    conclusio(st(i, 16, 3), prop(a, true, being)),
    rests_on(st(i, 16, 5), st(i, 14, 4)),
    rests_on(st(i, 16, 6), st(i, 16, 1)).

%   The many ideas are God's essence known as imitable by each creature
%   (q.14 a.6); the exemplar belongs to His practical knowledge (a.16).
test(ideas_rest_on_knowledge, [nondet]) :-
    rests_on(st(i, 15, 2), st(i, 14, 6)),
    rests_on(st(i, 15, 3), st(i, 14, 16)).

%   q.15 a.2 ad 4: the relations that multiply the ideas are not real.
test(ideas_no_real_plurality, [nondet]) :-
    prove_ratio(st(i, 15, 2), ad(4), _),
    ratio(st(i, 15, 2), ad(4), _, prop(e, relation_multiplying_ideas, real_relation)).

%   A cited text is found by its id alone, so no id may name two texts.
test(cited_texts_have_unique_ids) :-
    findall(Id, st_cite(Id, _, _), Ids),
    msort(Ids, Sorted), sort(Ids, Set),
    Sorted == Set.

%   God's knowledge rests on His immateriality (q.3), His understanding
%   on His being pure act; its invariability on His immutability.
test(knowledge_rests_on_simplicity, [nondet]) :-
    rests_on(st(i, 14, 1), st(i, 3, 1)),
    rests_on(st(i, 14, 4), st(i, 3, 1)),
    rests_on(st(i, 14, 15), st(i, 9, 1)),
    rests_on(st(i, 14, 6), st(i, 14, 3)).

%   Each question from q.4 on rests on the one before it.
test(eternity_rests_on_immutability, [nondet]) :-
    rests_on(st(i, 10, 2), st(i, 9, 1)),
    rests_on(st(i, 9, 1), st(i, 7, 1)),
    rests_on(st(i, 7, 1), st(i, 4, 1)),
    rests_on(st(i, 4, 1), st(i, 2, 3)).

%   I q.12: the vision of God rests on what was shown before.
test(vision_rests_on_what_went_before, [nondet]) :-
    rests_on(st(i, 12, 8), st(i, 12, 7)),
    rests_on(st(i, 12, 4), st(i, 12, 1)),
    rests_on(st(i, 12, 1), st(i, 3, 1)),
    rests_on(st(i, 12, 3), st(i, 3, 1)).

test(every_argument_proved, [forall(ratio(A, Piece, _, _))]) :-
    once(prove_ratio(A, Piece, _)).

test(every_objection_answered, [forall(( encoded(A), article(A, _, _, N) ))]) :-
    forall(between(1, N, K), solutio(A, K, _)).

%   A broken reply is caught: if the reply to q.2 a.1 obj.1 struck the
%   major ("what is known by nature is self-evident"), which nothing in
%   the article contradicts, the check would fail.
test(wrong_reply_is_caught, [setup(swap_reply), cleanup(restore_reply)]) :-
    check_article(st(i, 2, 1), Ps),
    memberchk(premiss_not_refuted(1, per_se_nota), Ps).

swap_reply :-
    retract(user:solutio(st(i, 2, 1), 1, Old)),
    asserta(saved_reply(Old)),
    assertz(user:solutio(st(i, 2, 1), 1, nego(per_se_nota))).
restore_reply :-
    retract(user:solutio(st(i, 2, 1), 1, _)),
    retract(saved_reply(Old)),
    assertz(user:solutio(st(i, 2, 1), 1, Old)).

:- dynamic saved_reply/1.

%   I q.13 aa.5, 10: the sed contra says "aequivoce" and proves only
%   "non univoce"; the stated conclusion is kept apart and shown.
test(stated_conclusion_kept_apart, [nondet]) :-
    conclusio_dicta(st(i, 13, 5), sed_contra, prop(a, name_said_of_god_and_creatures, equivocal), ad(4)),
    ratio(st(i, 13, 5), sed_contra, _, prop(e, name_said_of_god_and_creatures, univocal)),
    conclusio_dicta(st(i, 13, 10), sed_contra, _, ad(4)),
    show_article(st(i, 13, 5), en, Lines),
    member(L, Lines), sub_string(L, _, _, _, "It concludes"), !.

%   A stated conclusion that its premisses do prove, or that St Thomas
%   does not deny, or with no reply to answer it, is caught.
test(wrong_stated_conclusion_is_caught,
     [setup(assertz(user:conclusio_dicta(st(i, 13, 5), sed_contra,
                                         prop(e, name_said_of_god_and_creatures, univocal), ad(9)))),
      cleanup(retract(user:conclusio_dicta(st(i, 13, 5), sed_contra,
                                           prop(e, name_said_of_god_and_creatures, univocal), ad(9))))]) :-
    check_article(st(i, 13, 5), Ps),
    memberchk(dicta_follows(sed_contra), Ps),
    memberchk(dicta_not_denied(sed_contra), Ps),
    memberchk(dicta_no_reply(sed_contra, ad(9)), Ps).

%   An objection that does not conclude against the answer is caught.
test(wrong_objection_is_caught, [setup(swap_obj), cleanup(restore_obj)]) :-
    check_article(st(i, 3, 1), Ps),
    memberchk(objection_not_opposed(1), Ps).

swap_obj :-
    retract(user:ratio(st(i, 3, 1), obj(1), Ps, C)),
    asserta(saved_obj(Ps, C)),
    asserta(user:ratio(st(i, 3, 1), obj(1),
                       [ x - prop(a, god, spirit) ], prop(a, god, spirit))).
restore_obj :-
    retract(user:ratio(st(i, 3, 1), obj(1), _, _)),
    retract(saved_obj(Ps, C)),
    asserta(user:ratio(st(i, 3, 1), obj(1), Ps, C)).

:- dynamic saved_obj/2.

test(simplicity_rests_on_the_five_ways, [nondet]) :-
    foundations(st(i, 3, 7), Fs),
    memberchk(st(i, 2, 3), Fs),
    forall(between(1, 6, N), memberchk(st(i, 3, N), Fs)).

test(supra_only_backwards) :-
    forall(( ratio(A, _, Ps, _), member(supra(E)-_, Ps) ),
           ( E = st(i, Q1, N1), A = st(i, Q2, N2),
             ( Q1 < Q2 ; Q1 =:= Q2, N1 < N2 ) )).

test(render_both_languages, [forall(( encoded(A), language(L) ))]) :-
    show_article(A, L, Lines),
    Lines = [_, _|_],
    \+ ( member(S, Lines), sub_string(S, _, _, _, "[") ).

test(first_way_rendered, [nondet]) :-
    prove_ratio(st(i, 2, 3), respondeo(1), P),
    render_proof(P, la, [L|_]),
    L == "Deus est in rerum natura.  (modus ponens (prima figura))".

:- end_tests(disputation).

:- begin_tests(summa_and_metaphysics).

%   The five ways of the respondeo reach the same first beings as the
%   series of metaphysics/theodicy.pl, and the series end in God.
test(five_ways, [forall(way(N, _, First)), nondet]) :-
    ratio(st(i, 2, 3), respondeo(N), Ps, _),
    argue:established(Ps, _, Props),
    memberchk(prop(i, being, First), Props),
    once(terminus(N, _, god)).

test(not_self_evident_to_us, [nondet]) :-
    conclusio(st(i, 2, 1), prop(e, deum_esse, per_se_notum_quoad_nos)),
    \+ how_known(god_exists, immediate_intuition).

test(demonstrable_a_posteriori, [nondet]) :-
    conclusio(st(i, 2, 2), prop(a, deum_esse, demonstrable)),
    how_known(god_exists, a_posteriori),
    \+ how_known(god_exists, a_priori).

test(not_a_body, [nondet]) :-
    conclusio(st(i, 3, 1), prop(e, god, body)),
    \+ phenomenon(god, extension).

test(pure_act, [nondet]) :-
    conclusio(st(i, 3, 1), prop(a, god, pure_act)),
    pure_act(god).

test(no_matter_and_form, [nondet]) :-
    conclusio(st(i, 3, 2), prop(e, god, material_composite)),
    \+ composition(god, essence, prime_matter, _).

test(essence_is_esse, [nondet]) :-
    conclusio(st(i, 3, 4), prop(a, god, subsistent_esse)),
    ipsum_esse_subsistens(god),
    \+ composition(god, existence, essence, esse).

test(in_no_genus, [nondet]) :-
    conclusio(st(i, 3, 5), prop(e, god, in_genus)),
    divine_attribute(god, in_no_genus, _),
    \+ genus(being, _).

test(no_accidents, [nondet]) :-
    conclusio(st(i, 3, 6), prop(e, accidens, in_god)),
    \+ composition(god, accident, _, _).

%   I q.3 a.7 and the metaphysics' god_simple (Thesis III) conclude the
%   same proposition.
test(altogether_simple, [nondet]) :-
    conclusio(st(i, 3, 7), C),
    argument(god_simple, _, _, _, C),
    simplest(god),
    compositions(god, []).

%   I q.7: God infinite simply, the angels relatively (Thesis II).
test(infinite, [nondet]) :-
    conclusio(st(i, 7, 1), prop(a, god, infinite)),
    divine_attribute(god, infinite, _),
    infinite(god, simpliciter).

test(angels_infinite_secundum_quid, [nondet]) :-
    conclusio(st(i, 7, 2), prop(e, creature, infinite)),
    ratio(st(i, 7, 2), respondeo, Ps, _),
    memberchk(_-prop(a, angel, infinite_secundum_quid), Ps),
    infinite(angel, secundum_quid(essence)),
    \+ infinite(angel, simpliciter).

test(immutable, [nondet]) :-
    conclusio(st(i, 9, 1), prop(e, god, mutable)),
    divine_attribute(god, immutable, _).

test(one, [nondet]) :-
    conclusio(st(i, 11, 3), prop(a, god, one)),
    divine_attribute(god, unique, _).

%   I q.12 a.12: by natural reason God is known from His effects, not in
%   His essence; the metaphysics says the same of "God exists".
test(known_by_natural_reason_from_effects, [nondet]) :-
    conclusio(st(i, 12, 12), prop(a, god, knowable_by_natural_reason)),
    conclusio(st(i, 12, 12), prop(e, quidditas_dei, knowable_by_natural_reason)),
    how_known(god_exists, a_posteriori),
    \+ how_known(god_exists, immediate_intuition),
    \+ how_known(god_exists, a_priori).

%   I q.12 aa.4-5: no created intellect sees God by its natural powers;
%   He is seen under the light of glory.
test(light_of_glory, [nondet]) :-
    conclusio(st(i, 12, 4), prop(e, created_intellect, seeing_gods_essence_by_natural_powers)),
    conclusio(st(i, 12, 5), prop(a, god, seen_under_a_created_light)),
    conclusio(st(i, 12, 7), prop(e, created_intellect, comprehending_god)).

%   I q.13 a.5: names of God and creatures are neither univocal nor
%   purely equivocal, but analogous; Thesis IV says the same of being.
test(names_analogous_as_being_is, [nondet]) :-
    conclusio(st(i, 13, 5), prop(e, name_said_of_god_and_creatures, univocal)),
    conclusio(st(i, 13, 5), prop(e, name_said_of_god_and_creatures, equivocal)),
    conclusio(st(i, 13, 5), prop(a, name_said_of_god_and_creatures, analogous)),
    predication_of_being(god, angel, analogical).

%   I q.13 a.7: God's relation to creatures is of reason only, theirs to
%   Him real, as Thesis VI has it.
test(relation_to_creatures_of_reason, [nondet]) :-
    conclusio(st(i, 13, 7), prop(e, god, really_related_to_creatures)),
    relation_kind(god_to_creature, of_reason),
    relation_kind(creature_to_god, real).

%   q.14 a.15 and the effatum of immutability: God's knowledge, being
%   His substance, cannot vary.
test(knowledge_invariable_as_god_immutable, [nondet]) :-
    conclusio(st(i, 14, 15), prop(e, scientia_dei, variable)),
    divine_attribute(god, immutable, _).

:- end_tests(summa_and_metaphysics).
