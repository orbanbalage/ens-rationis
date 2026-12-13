/*  metaphysics/data/lexicon_la.pl -- Latin labels and grammar for the
    metaphysics.  Generated line for line parallel with lexicon_en.pl.

    The vocabulary is that of the theses and of Hugon's Cursus.  The
    terms of the arguments (arguments.pl) are Hugon's and St Thomas's
    own phrases, made into nouns so that the propositions render.
*/

:- encoding(utf8).

:- discontiguous label/3, lex/3.

label(god, la, 'Deus').
lex(god, la, proper('Deus')).
label(angel, la, 'angelus').
lex(angel, la, noun('angelus', m)).
label(michael, la, 'Michael').
lex(michael, la, proper('Michael')).
label(gabriel, la, 'Gabriel').
lex(gabriel, la, proper('Gabriel')).
label(creature, la, 'creatura').
lex(creature, la, noun('creatura', f)).
label(order(existence), la, 'ordo essendi').
label(order(essence), la, 'ordo essentiae').
label(order(accident), la, 'ordo accidentium').
label(act, la, 'actus').
lex(act, la, noun('actus', m)).
label(potency, la, 'potentia').
lex(potency, la, noun('potentia', f)).
label(essence, la, 'essentia').
lex(essence, la, noun('essentia', f)).
label(esse, la, 'esse (actus essendi)').
lex(esse, la, noun('esse', n)).
label(prime_matter, la, 'materia prima').
lex(prime_matter, la, noun('materia prima', f)).
label(accidents, la, 'accidentia').
lex(accidents, la, noun('accidentia', n)).
label(pure_act, la, 'actus purus').
lex(pure_act, la, noun('actus purus', m)).
label(ipsum_esse_subsistens, la, 'ipsum esse subsistens').
lex(ipsum_esse_subsistens, la, noun('ipsum esse subsistens', n)).
label(extension, la, 'extensio').
label(substantial_change, la, 'mutatio substantialis').
label(many_in_one_species, la, 'multiplicatio individuorum in eadem specie').
label(intellection, la, 'intellectio').
label(volition, la, 'volitio').
label(sensation, la, 'sensatio').
label(nutrition, la, 'nutritio').
label(transient_action, la, 'actio transiens').
label(inorganic, la, 'inorganica').
label(organic, la, 'organica').
label(transient, la, 'transiens').
label(intellect, la, 'intellectus').
lex(intellect, la, noun('intellectus', m)).
label(will, la, 'voluntas').
lex(will, la, noun('voluntas', f)).
label(sense, la, 'sensus').
lex(sense, la, noun('sensus', m)).
label(vegetative_power, la, 'potentia vegetativa').
lex(vegetative_power, la, noun('potentia vegetativa', f)).
label(agent_intellect, la, 'intellectus agens').
lex(agent_intellect, la, noun('intellectus agens', m)).
label(angelic_form, la, 'forma angelica').
lex(angelic_form, la, noun('forma angelica', f)).
label(rational_soul, la, 'anima rationalis').
lex(rational_soul, la, noun('anima rationalis', f)).
label(sensitive_soul, la, 'anima sensitiva').
lex(sensitive_soul, la, noun('anima sensitiva', f)).
label(vegetative_soul, la, 'anima vegetativa').
lex(vegetative_soul, la, noun('anima vegetativa', f)).
label(form_of_mixed_body, la, 'forma corporis mixti').
lex(form_of_mixed_body, la, noun('forma corporis mixti', f)).
label(relation(creature_to_god), la, 'relatio creaturae ad Deum').
label(relation(god_to_creature), la, 'relatio Dei ad creaturam').
label(relation(son_to_father), la, 'filiatio').
label(relation(species_to_genus), la, 'relatio speciei ad genus').
label(relation_kind(real), la, 'relatio realis').
label(relation_kind(of_reason), la, 'relatio rationis').
label(ontology, la, 'Ontologia').
label(cosmology, la, 'Cosmologia').
label(psychology, la, 'Psychologia').
label(theodicy, la, 'Theodicea').
label(way(1), la, 'prima via, ex parte motus').
label(way(2), la, 'secunda via, ex ratione causae efficientis').
label(way(3), la, 'tertia via, ex possibili et necessario').
label(way(4), la, 'quarta via, ex gradibus qui in rebus inveniuntur').
label(way(5), la, 'quinta via, ex gubernatione rerum').
label(infinite, la, 'infinitus').
label(unique, la, 'unicus').
label(simplest, la, 'simplicissimus').
label(immutable, la, 'immutabilis').
label(in_no_genus, la, 'in nullo genere').
label(creation, la, 'creatio').
label(premotion, la, 'praemotio physica').
label(irreceived_act, la, 'actus irreceptus et irreceptivus').
lex(irreceived_act, la, noun('actus irreceptus et irreceptivus', m)).
label(esse_identical_with_essence, la, 'existentia ab essentia indistincta').
lex(esse_identical_with_essence, la, noun('existentia ab essentia indistincta', f)).
label(created_esse, la, 'existentia creata').
lex(created_esse, la, noun('existentia creata', f)).
label(limited_act, la, 'actus limitatus').
lex(limited_act, la, noun('actus limitatus', m)).
label(received_act, la, 'actus in potentia receptus').
lex(received_act, la, noun('actus in potentia receptus', m)).
label(conspecific_individual, la, 'individuum ab alio ejusdem speciei numero distinctum').
lex(conspecific_individual, la, noun('individuum ab alio ejusdem speciei numero distinctum', n)).
label(material_composite, la, 'compositum ex materia et forma').
lex(material_composite, la, noun('compositum ex materia et forma', n)).
label(per_se_operating_form, la, 'forma per se operans').
lex(per_se_operating_form, la, noun('forma per se operans', f)).
label(subsistent_form, la, 'forma subsistens').
lex(subsistent_form, la, noun('forma subsistens', f)).
label(incorruptible, la, 'incorruptibile').
lex(incorruptible, la, adj('incorruptibilis', 'incorruptibilis', 'incorruptibile')).
label(subsistent_esse, la, 'esse subsistens').
lex(subsistent_esse, la, noun('esse subsistens', n)).
label(composite, la, 'compositum').
lex(composite, la, noun('compositum', n)).
label(mutable_being, la, 'ens mutabile').
lex(mutable_being, la, noun('ens mutabile', n)).
label(potency_act_composite, la, 'compositum ex potentia et actu').
lex(potency_act_composite, la, noun('compositum ex potentia et actu', n)).
label(creative_power, la, 'virtus creativa').
lex(creative_power, la, noun('virtus creativa', f)).
label(finite_power, la, 'virtus finita').
lex(finite_power, la, noun('virtus finita', f)).
label(power_over_being_as_being, la, 'virtus quae per se attingit ens in quantum ens').
lex(power_over_being_as_being, la, noun('virtus quae per se attingit ens in quantum ens', f)).
