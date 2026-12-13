/*  metaphysics/data/concepts.pl -- the concepts of the metaphysics, as
    neutral IDs.  Kinds of being, operations, faculties, forms and
    phenomena are declared in kinds.pl; theses and effata in theses.pl
    and principles.pl.  Labels are in lexicon_la.pl and lexicon_en.pl.
*/

:- encoding(utf8).

:- discontiguous concept/2.

concept(creature, term).

concept(order(existence), order).
concept(order(essence),   order).
concept(order(accident),  order).

concept(act,                   principle).
concept(potency,               principle).
concept(essence,               principle).
concept(esse,                  principle).
concept(prime_matter,          principle).
concept(accidents,             principle).
concept(pure_act,              principle).
concept(ipsum_esse_subsistens, principle).

concept(agent_intellect, faculty).

concept(relation(creature_to_god),  relation_example).
concept(relation(god_to_creature),  relation_example).
concept(relation(son_to_father),    relation_example).
concept(relation(species_to_genus), relation_example).
concept(relation_kind(real),        relation_kind).
concept(relation_kind(of_reason),   relation_kind).

concept(way(1), way).
concept(way(2), way).
concept(way(3), way).
concept(way(4), way).
concept(way(5), way).

concept(infinite,    divine_attribute).
concept(unique,      divine_attribute).
concept(simplest,    divine_attribute).
concept(immutable,   divine_attribute).
concept(in_no_genus, divine_attribute).

concept(creation,  action).
concept(premotion, action).

%   Terms of the syllogisms in arguments.pl.
concept(irreceived_act,              term).
concept(esse_identical_with_essence, term).
concept(created_esse,                term).
concept(limited_act,                 term).
concept(received_act,                term).
concept(conspecific_individual,      term).
concept(material_composite,          term).
concept(per_se_operating_form,       term).
concept(subsistent_form,             term).
concept(incorruptible,               term).
concept(subsistent_esse,             term).
concept(composite,                   term).
concept(mutable_being,               term).
concept(potency_act_composite,       term).
concept(creative_power,              term).
concept(finite_power,                term).
concept(power_over_being_as_being,   term).
