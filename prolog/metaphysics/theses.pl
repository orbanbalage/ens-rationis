/*  metaphysics/theses.pl -- what each of the 24 Theses claims, as goals
    over the rules of the metaphysics.

    claim(N, Name, Goal): Thesis N asserts Name, and Goal checks it
    against what the rules derive.  verify_thesis(N, Failed) runs every
    claim of thesis N; tests/metaphysics.plt requires Failed == [] for
    all 24.  The claims follow the clauses of each thesis in order.
*/

:- encoding(utf8).

:- module(theses,
          [ claim/3,               % ?N, ?Name, ?Goal
            verify_thesis/2,       % ?N, -Failed
            thesis_report/2        % +Lang, -Lines
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(act_potency).
:- use_module(being).
:- use_module(cosmology).
:- use_module(psychology).
:- use_module(theodicy).
:- use_module(arguments).
:- use_module(kb(core/render)).

creature(K) :- user:kind(K), \+ user:uncaused(K).

%   I.  Whatever is, is pure act or composed of potency and act.
claim(1, divides_being,
      forall(user:kind(K), ( pure_act(K) ; composition(K, _, _, _) ))).
claim(1, one_pure_act,
      findall(K, pure_act(K), [god])).
claim(1, mutable_is_composite,
      mutable_is_composite([])).
claim(1, syllogism,
      demonstrate(creature_composite, _, barbara)).

%   II.  Act is limited only by potency; where pure, unlimited and
%   unique; where finite and many, composed with potency.
claim(2, limited_only_where_composed,
      forall(limited(K, O), composition(K, O, _, _))).
claim(2, pure_esse_unlimited_and_unique,
      ( unique_in_order(existence, [G]), infinite(G, simpliciter) )).
claim(2, many_in_species_means_matter,
      forall(user:phenomenon(K, many_in_one_species),
             composition(K, essence, prime_matter, _))).
claim(2, angelic_form_infinite_secundum_quid,
      infinite(angel, secundum_quid(essence))).

%   III.  God alone subsists in the very notion of esse, and is most
%   simple; all else participates esse and is composed of essence and
%   esse as really distinct principles.
claim(3, god_alone_ipsum_esse,
      findall(K, ipsum_esse_subsistens(K), [god])).
claim(3, god_simplest,
      simplest(god)).
claim(3, others_participate,
      forall(creature(K), participates_esse(K))).
claim(3, real_distinction,
      forall(creature(K), really_distinct(K, essence, esse))).
claim(3, syllogisms,
      ( demonstrate(real_distinction, _, _),
        demonstrate(limited_esse, _, _),
        demonstrate(god_simple, _, celarent) )).

%   IV.  Being is said of God and creatures neither univocally nor
%   equivocally but analogically, by attribution and proportionality.
claim(4, not_univocal_not_equivocal,
      forall(creature(K), predication_of_being(god, K, analogical))).
claim(4, substance_and_accident,
      predication_of_being(substance, accident, analogical)).
claim(4, both_analogies,
      forall(creature(K),
             analogy_of_being(god, K, [proper_proportionality-formal,
                                      proportion-virtual]))).
claim(4, never_univocal,
      \+ ( user:kind(A), user:kind(B), A \== B,
           \+ predication_of_being(A, B, analogical) )).

%   V.  In every creature a real composition of subsisting subject and
%   accidents, which needs esse received in a distinct essence.
claim(5, every_creature,
      forall(creature(K), composition(K, accident, substance, _))).
claim(5, none_in_god,
      \+ composition(god, accident, _, _)).
claim(5, needs_real_distinction,
      accidents_need_esse([])).

%   VI.  Besides absolute accidents there is relation, which often has a
%   cause in things and so is real and distinct from its subject.
claim(6, some_real,
      relation_kind(creature_to_god, real)).
claim(6, some_of_reason,
      ( relation_kind(species_to_genus, of_reason),
        relation_kind(god_to_creature, of_reason) )).

%   VII.  The spiritual creature is simple in its essence, but composed
%   of essence and esse, and of substance and accidents.
claim(7, spiritual_creature,
      findall(K, spiritual_creature(K), [angel])).
claim(7, simple_in_essence,
      pure_in_order(angel, essence)).
claim(7, twofold_composition,
      compositions(angel, [existence, accident])).

%   VIII.  The corporeal creature is composed in its essence of potency
%   and act, called matter and form.
claim(8, bodies_composed,
      forall(corporeal(K), essential_parts(K, prime_matter, _))).
claim(8, only_bodies,
      forall(composition(K, essence, _, _), corporeal(K))).

%   IX.  Neither part has esse per se, nor is produced or corrupted per
%   se, nor is in a category except by reduction.  (The rational soul,
%   a spiritual form, is the exception of Thesis XV.)
claim(9, no_esse_per_se,
      forall(( principle_of_body(P), P \== rational_soul ),
             \+ has_esse_per_se(P))).
claim(9, not_produced_per_se,
      forall(( principle_of_body(P), P \== rational_soul ),
             \+ produced_per_se(P))).
claim(9, reductively_in_substance,
      forall(principle_of_body(P), in_category(P, substance, reductively))).

%   X.  Extension in integral parts follows bodily nature, but quantity
%   differs really from substance and is an accident.
claim(10, integral_and_essential_parts,
      forall(corporeal(K), ( parts(K, integral), parts(K, essential) ))).
claim(10, quantity_distinct,
      forall(corporeal(K), quantity_distinct(K))).
claim(10, spirits_no_quantity,
      \+ quantity_distinct(angel)).

%   XI.  Signate matter is the principle of individuation, which cannot
%   be in pure spirits.
claim(11, bodies_by_signate_matter,
      forall(corporeal(K), individuation(K, materia_signata))).
claim(11, angels_one_per_species,
      ( species_of_individual(michael, S1),
        species_of_individual(gabriel, S2), S1 \== S2 )).
claim(11, men_one_species,
      ( species_of_individual(peter, man), species_of_individual(paul, man) )).
claim(11, syllogism,
      demonstrate(angels_not_conspecific, _, camestres)).

%   XII.  Quantity makes a body be in place circumscriptively, and in
%   one place only.
claim(12, bodies_circumscriptive,
      forall(corporeal(K), ( presence(K, circumscriptive), places(K, one) ))).
claim(12, angels_definitive,
      presence(angel, definitive)).
claim(12, god_everywhere,
      presence(god, everywhere)).

%   XIII.  Bodies are living or lifeless; the soul of a living body
%   requires heterogeneous parts.
claim(13, living_and_lifeless,
      ( living(man), living(plant), \+ living(stone) )).
claim(13, souls_require_organs,
      forall(soul(K, _), user:organic_body(K))).

%   XIV.  Vegetative and sensitive souls do not subsist, are not
%   produced per se, and perish per accidens.
claim(14, not_subsistent,
      ( \+ subsistent_form(vegetative_soul), \+ subsistent_form(sensitive_soul) )).
claim(14, educed_and_perish_per_accidens,
      forall(member(S, [vegetative_soul, sensitive_soul]),
             ( origin(S, eduction_from_matter), corruption(S, per_accidens) ))).
claim(14, syllogism,
      demonstrate(sensitive_soul_not_subsistent, _, camestres)).

%   XV.  The human soul subsists, is created, and is incorruptible.
claim(15, human_soul,
      ( subsistent_form(rational_soul),
        origin(rational_soul, creation),
        corruption(rational_soul, none) )).
claim(15, syllogism,
      demonstrate(rational_soul_incorruptible, _, barbara)).

%   XVI.  The rational soul is the one substantial form of man, giving
%   him to be man, animal, living, body, substance and being.
claim(16, all_grades,
      grades_of_being(man, [man, animal, living_body, body, substance, being])).
claim(16, one_form,
      findall(F, user:substantial_form_of(man, F), [rational_soul])).

%   XVII.  Organic faculties are in the compound, inorganic in the soul
%   alone; the intellect is intrinsically independent of an organ.
claim(17, organic_in_compound,
      faculty(man, sense, compound)).
claim(17, inorganic_in_soul,
      ( faculty(man, intellect, soul_alone), faculty(man, will, soul_alone) )).

%   XVIII.  Intellectuality follows immateriality, in degree; being is
%   the adequate object of intellect, and abstracted quiddities the
%   proper object of ours.
claim(18, follows_immateriality,
      forall(user:kind(K),
             ( intellectual(K) -> user:has_operation(K, intellection)
             ; \+ user:has_operation(K, intellection) ))).
claim(18, degrees,
      ( immateriality(god, 3), immateriality(angel, 2),
        immateriality(man, 1), immateriality(brute, 0) )).
claim(18, objects,
      ( object_of_intellect(man, adequate, being),
        object_of_intellect(man, proper, quiddity_of_material_things),
        \+ object_of_intellect(angel, proper, quiddity_of_material_things) )).

%   XIX.  Since the sensible is not intelligible in act, an active
%   power abstracts the species: the agent intellect.
claim(19, agent_intellect,
      ( needs_agent_intellect(man), \+ needs_agent_intellect(angel) )).

%   XX.  The universal directly, the singular by sense and by conversion
%   to phantasms, the spiritual by analogy.
claim(20, how_we_know,
      ( knows(man, universal, intellect, directly),
        knows(man, singular, sense, directly),
        knows(man, singular, intellect, by_conversion_to_phantasms),
        knows(man, spiritual, intellect, by_analogy) )).

%   XXI.  The will follows the intellect; wills the complete good
%   necessarily, particular goods freely; it makes the last judgment
%   last.
claim(21, follows_intellect,
      moves(intellect, will, specification)).
claim(21, necessity_and_freedom,
      ( wills(beatitude, necessarily), wills(particular_good, freely) )).
claim(21, will_makes_judgment_last,
      moves(will, last_practical_judgment, exercise)).

%   XXII.  God's existence is known neither by intuition nor a priori,
%   but a posteriori, by the five ways.
claim(22, a_posteriori_only,
      findall(W, how_known(god_exists, W), [a_posteriori])).
claim(22, five_ways_reach_god,
      forall(between(1, 5, N),
             ( way(N, _, _), once(terminus(N, _, F)), F == god ))).
claim(22, no_regress,
      forall(between(1, 5, N), no_regress(N, _))).

%   XXIII.  The divine essence is constituted, for us, by being
%   subsistent esse itself, which grounds its infinity.
claim(23, metaphysical_essence,
      metaphysical_essence(god, ipsum_esse_subsistens)).
claim(23, attributes_follow,
      forall(member(A, [infinite, unique, simplest, immutable, in_no_genus]),
             divine_attribute(god, A, _))).

%   XXIV.  Hence creation; the creative power incommunicable; every
%   created agent needs premotion.
claim(24, only_god_creates,
      findall(K, can_create(K), [god])).
claim(24, not_even_as_instrument,
      instrument_of(creation, no)).
claim(24, premotion,
      forall(creature(K), needs_premotion(K))).
claim(24, syllogism,
      demonstrate(creative_power_incommunicable, _, camestres)).

%!  verify_thesis(?N, -Failed) is nondet.
verify_thesis(N, Failed) :-
    between(1, 24, N),
    findall(Name, ( claim(N, Name, G), \+ call(G) ), Failed).

%!  thesis_report(+Lang, -Lines) is det.
%   One line per thesis: its label and whether every claim holds.
thesis_report(Lang, Lines) :-
    findall(Line,
            ( between(1, 24, N),
              verify_thesis(N, Failed),
              say(thesis(N), Lang, L),
              aggregate_all(count, claim(N, _, _), C),
              (   Failed == []
              ->  format(string(Line), "~w: ~d/~d", [L, C, C])
              ;   length(Failed, NF), Ok is C - NF,
                  format(string(Line), "~w: ~d/~d ~w", [L, Ok, C, Failed])
              ) ),
            Lines).
