/*  metaphysics/data/lexicon_en.pl -- English labels and grammar for the
    metaphysics.  Kept line for line parallel with lexicon_la.pl.

    Where a published English version exists (Lumbreras for the theses,
    the Dominican Fathers for the Summa) its terms are followed.
*/

:- encoding(utf8).

:- discontiguous label/3, lex/3.

label(god, en, 'God').
lex(god, en, proper('God')).
label(angel, en, 'angel').
lex(angel, en, noun('angel', an)).
label(michael, en, 'Michael').
lex(michael, en, proper('Michael')).
label(gabriel, en, 'Gabriel').
lex(gabriel, en, proper('Gabriel')).
label(creature, en, 'creature').
lex(creature, en, noun('creature', a)).
label(order(existence), en, 'order of existence').
label(order(essence), en, 'order of essence').
label(order(accident), en, 'order of accidents').
label(act, en, 'act').
lex(act, en, noun('act', an)).
label(potency, en, 'potency').
lex(potency, en, noun('potency', a)).
label(essence, en, 'essence').
lex(essence, en, noun('essence', an)).
label(esse, en, 'existence (act of being)').
lex(esse, en, noun('existence', none)).
label(prime_matter, en, 'prime matter').
lex(prime_matter, en, noun('prime matter', none)).
label(accidents, en, 'accidents').
lex(accidents, en, noun('accidents', none)).
label(pure_act, en, 'pure act').
lex(pure_act, en, noun('pure act', a)).
label(ipsum_esse_subsistens, en, 'subsistent being itself').
lex(ipsum_esse_subsistens, en, noun('subsistent being itself', none)).
label(extension, en, 'extension').
label(substantial_change, en, 'substantial change').
label(many_in_one_species, en, 'many individuals in one species').
label(intellection, en, 'understanding').
label(volition, en, 'willing').
label(sensation, en, 'sensation').
label(nutrition, en, 'nutrition').
label(transient_action, en, 'transient action').
label(inorganic, en, 'inorganic').
label(organic, en, 'organic').
label(transient, en, 'transient').
label(intellect, en, 'intellect').
lex(intellect, en, noun('intellect', an)).
label(will, en, 'will').
lex(will, en, noun('will', a)).
label(sense, en, 'sense').
lex(sense, en, noun('sense', a)).
label(vegetative_power, en, 'vegetative power').
lex(vegetative_power, en, noun('vegetative power', a)).
label(agent_intellect, en, 'active intellect').
lex(agent_intellect, en, noun('active intellect', an)).
label(angelic_form, en, 'angelic form').
lex(angelic_form, en, noun('angelic form', an)).
label(rational_soul, en, 'rational soul').
lex(rational_soul, en, noun('rational soul', a)).
label(sensitive_soul, en, 'sensitive soul').
lex(sensitive_soul, en, noun('sensitive soul', a)).
label(vegetative_soul, en, 'vegetative soul').
lex(vegetative_soul, en, noun('vegetative soul', a)).
label(form_of_mixed_body, en, 'form of a mixed body').
lex(form_of_mixed_body, en, noun('form of a mixed body', a)).
label(relation(creature_to_god), en, 'relation of the creature to God').
label(relation(god_to_creature), en, 'relation of God to the creature').
label(relation(son_to_father), en, 'sonship').
label(relation(species_to_genus), en, 'relation of species to genus').
label(relation_kind(real), en, 'real relation').
label(relation_kind(of_reason), en, 'relation of reason').
label(ontology, en, 'Ontology').
label(cosmology, en, 'Cosmology').
label(psychology, en, 'Psychology').
label(theodicy, en, 'Theodicy').
label(way(1), en, 'first way, from motion').
label(way(2), en, 'second way, from efficient causes').
label(way(3), en, 'third way, from the possible and the necessary').
label(way(4), en, 'fourth way, from the grades found in things').
label(way(5), en, 'fifth way, from the governance of things').
label(infinite, en, 'infinite').
label(unique, en, 'unique').
label(simplest, en, 'most simple').
label(immutable, en, 'immutable').
label(in_no_genus, en, 'in no genus').
label(creation, en, 'creation').
label(premotion, en, 'physical premotion').
label(irreceived_act, en, 'act neither received nor receptive').
lex(irreceived_act, en, noun('act neither received nor receptive', an)).
label(esse_identical_with_essence, en, 'existence not distinct from essence').
lex(esse_identical_with_essence, en, noun('existence not distinct from essence', an)).
label(created_esse, en, 'created existence').
lex(created_esse, en, noun('created existence', a)).
label(limited_act, en, 'limited act').
lex(limited_act, en, noun('limited act', a)).
label(received_act, en, 'act received in a potency').
lex(received_act, en, noun('act received in a potency', an)).
label(conspecific_individual, en, 'individual numerically distinct from another of its species').
lex(conspecific_individual, en, noun('individual numerically distinct from another of its species', an)).
label(material_composite, en, 'composite of matter and form').
lex(material_composite, en, noun('composite of matter and form', a)).
label(per_se_operating_form, en, 'form that operates by itself').
lex(per_se_operating_form, en, noun('form that operates by itself', a)).
label(subsistent_form, en, 'subsistent form').
lex(subsistent_form, en, noun('subsistent form', a)).
label(incorruptible, en, 'incorruptible').
lex(incorruptible, en, adj('incorruptible')).
label(subsistent_esse, en, 'subsistent existence').
lex(subsistent_esse, en, noun('subsistent existence', none)).
label(composite, en, 'composite').
lex(composite, en, noun('composite', a)).
label(mutable_being, en, 'mutable being').
lex(mutable_being, en, noun('mutable being', a)).
label(potency_act_composite, en, 'composite of potency and act').
lex(potency_act_composite, en, noun('composite of potency and act', a)).
label(creative_power, en, 'creative power').
lex(creative_power, en, noun('creative power', a)).
label(finite_power, en, 'finite power').
lex(finite_power, en, noun('finite power', a)).
label(power_over_being_as_being, en, 'power that reaches being as being').
lex(power_over_being_as_being, en, noun('power that reaches being as being', a)).
