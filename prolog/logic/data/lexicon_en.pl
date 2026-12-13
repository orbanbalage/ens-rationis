/*  logic/data/lexicon_en.pl -- English labels and grammar for the Logic.

    The usual English terms of the Thomist manuals.  The English labels of
    the rules are translations of Hugon's verses made for this project;
    the verses themselves are texts in texts_la.pl, and their English
    versions in texts_en.pl are marked translator(_, en, claude).
*/

:- encoding(utf8).

:- discontiguous label/3, lex/3.


label(substance, en, 'substance').
lex(substance, en, noun(substance, a)).
label(body, en, 'body').
lex(body, en, noun(body, a)).
label(incorporeal_substance, en, 'incorporeal substance').
lex(incorporeal_substance, en, noun('incorporeal substance', an)).
label(living_body, en, 'living body').
lex(living_body, en, noun('living body', a)).
label(inanimate_body, en, 'inanimate body').
lex(inanimate_body, en, noun('inanimate body', an)).
label(animal, en, 'animal').
lex(animal, en, noun(animal, an)).
label(plant, en, 'plant').
lex(plant, en, noun(plant, a)).
label(man, en, 'man').
lex(man, en, noun(man, a)).
label(brute, en, 'brute').
lex(brute, en, noun(brute, a)).
label(stone, en, 'stone').
lex(stone, en, noun(stone, a)).
label(corporeal, en, 'corporeal').
lex(corporeal, en, adj(corporeal)).
label(incorporeal, en, 'incorporeal').
lex(incorporeal, en, adj(incorporeal)).
label(animate, en, 'animate').
lex(animate, en, adj(animate)).
label(inanimate, en, 'inanimate').
lex(inanimate, en, adj(inanimate)).
label(sentient, en, 'sentient').
lex(sentient, en, adj(sentient)).
label(insentient, en, 'insentient').
lex(insentient, en, adj(insentient)).
label(rational, en, 'rational').
lex(rational, en, adj(rational)).
label(irrational, en, 'irrational').
lex(irrational, en, adj(irrational)).
label(peter, en, 'Peter').
lex(peter, en, proper('Peter')).
label(paul, en, 'Paul').
lex(paul, en, proper('Paul')).
label(risible, en, 'risible').
lex(risible, en, adj(risible)).
label(white, en, 'white').
lex(white, en, adj(white)).
label(just, en, 'just').
lex(just, en, adj(just)).
label(sitting, en, 'sitting').
lex(sitting, en, adj(sitting)).
label(running, en, 'running').
lex(running, en, adj(running)).
label(healthy, en, 'healthy').
lex(healthy, en, adj(healthy)).
label(food, en, 'food').
lex(food, en, noun(food, none)).
label(colour, en, 'colour').
lex(colour, en, noun(colour, a)).
label(foot, en, 'foot').
lex(foot, en, noun(foot, a)).
label(mountain, en, 'mountain').
lex(mountain, en, noun(mountain, a)).
label(accidental_being, en, 'accident (being in another)').
lex(accidental_being, en, noun(accident, an)).
label(ox, en, 'ox').
lex(ox, en, noun(ox, an)).
label(being, en, 'being').
lex(being, en, noun(being, a)).
label(thing, en, 'thing').
lex(thing, en, noun(thing, a)).
label(one, en, 'one').
lex(one, en, adj(one)).
label(something, en, 'something').
lex(something, en, noun(something, none)).
label(true, en, 'true').
lex(true, en, adj(true)).
label(good, en, 'good').
lex(good, en, adj(good)).
label(quantity, en, 'quantity').
lex(quantity, en, noun(quantity, a)).
label(quality, en, 'quality').
lex(quality, en, noun(quality, a)).
label(relation, en, 'relation').
lex(relation, en, noun(relation, a)).
label(action, en, 'action').
lex(action, en, noun(action, an)).
label(passion, en, 'passion').
lex(passion, en, noun(passion, a)).
label(where, en, 'where').
lex(where, en, noun(where, none)).
label(when, en, 'when').
lex(when, en, noun(when, none)).
label(position, en, 'position').
lex(position, en, noun(position, a)).
label(habitus, en, 'having (habitus)').
lex(habitus, en, noun(having, none)).
label(exists_in_itself, en, 'can exist in itself').
label(exists_in_another, en, 'requires to be sustained in another').
label(absolute, en, 'purely absolute').
label(by_reason_of_matter, en, 'by reason of matter').
label(by_reason_of_form, en, 'by reason of form').
label(purely_relative, en, 'purely relative').
label(connoting_extrinsic, en, 'absolute with an order to something extrinsic').
label(as_active_principle, en, 'as the active principle from which it flows').
label(as_passive_principle, en, 'as the passive principle in which it is received').
label(measure_of_place, en, 'as a measure in place').
label(place_absolutely, en, 'in place absolutely').
label(order_of_parts_in_place, en, 'by the disposition of its parts in place').
label(measure_of_time, en, 'as the measure of time').
label(ornament_or_covering, en, 'as the adornment and covering of the body').
label(quid, en, 'What is it?').
label(quantus, en, 'How great is it?').
label(qualis, en, 'Of what kind is it?').
label(cujus, en, 'Whose is it?').
label(quid_agat, en, 'What does it do?').
label(quid_patiatur, en, 'What does it receive or undergo?').
label(ubi, en, 'In what place?').
label(quando, en, 'At what time?').
label(quomodo_situs, en, 'How is it placed?').
label(quid_gerat, en, 'What does it wear?').
label(proportion, en, 'analogy of proportion').
label(attribution, en, 'analogy of attribution').
label(proper_proportionality, en, 'analogy of proper proportionality').
label(metaphorical_proportionality, en, 'analogy of metaphorical proportionality').
label(univocal, en, 'univocal').
label(analogous, en, 'analogous').
label(equivocal, en, 'equivocal').
label(act(simple_apprehension), en, 'simple apprehension').
label(act(judgment), en, 'judgment').
label(act(reasoning), en, 'reasoning').
label(sign(term), en, 'term').
label(sign(proposition), en, 'proposition').
label(sign(argumentation), en, 'argumentation').
label(ens_rationis, en, 'being of reason').
label(first_intention, en, 'first intention').
label(second_intention, en, 'second intention').
label(predicable(genus), en, 'genus').
label(predicable(species), en, 'species').
label(predicable(difference), en, 'difference').
label(predicable(property), en, 'property').
label(predicable(accident), en, 'accident').
label(rank(supreme), en, 'supreme').
label(rank(subalternate), en, 'subalternate').
label(rank(lowest), en, 'lowest').
label(per_se(first_mode_primo), en, 'first mode of predicating per se, primarily').
label(per_se(first_mode_secundo), en, 'first mode of predicating per se, secondarily').
label(per_se(second_mode), en, 'second mode of predicating per se').
label(porphyrian_tree, en, 'Porphyrian tree').
label(differ(numerically), en, 'numerical distinction').
label(differ(in_species), en, 'difference in species').
label(differ(in_genus), en, 'diversity in genus').
label(differ(totally), en, 'differing totally in genus').
label(accident(separable), en, 'separable accident').
label(accident(inseparable), en, 'inseparable accident').
label(form(a), en, 'A (universal affirmative)').
label(form(e), en, 'E (universal negative)').
label(form(i), en, 'I (particular affirmative)').
label(form(o), en, 'O (particular negative)').
label(quantity(universal), en, 'universal').
label(quantity(particular), en, 'particular').
label(quantity(singular), en, 'singular').
label(quantity(indefinite), en, 'indefinite').
label(quality(affirmative), en, 'affirmative').
label(quality(negative), en, 'negative').
label(matter(necessary), en, 'necessary (natural) matter').
label(matter(contingent), en, 'contingent (possible) matter').
label(matter(remote), en, 'remote (impossible) matter').
label(truth_value(true), en, 'true').
label(truth_value(false), en, 'false').
label(truth_value(undetermined), en, 'undetermined').
label(distributed, en, 'distributive supposition').
label(opposition(contradictory), en, 'contradictories').
label(opposition(contrary), en, 'contraries').
label(opposition(subcontrary), en, 'subcontraries').
label(opposition(subaltern), en, 'subalterns').
label(square_of_opposition, en, 'square of opposition').
label(equipollence, en, 'equipollence').
label(mode(necessary), en, 'necessary').
label(mode(impossible), en, 'impossible').
label(mode(possible), en, 'possible').
label(mode(contingent), en, 'contingent').
label(conversion(simple), en, 'simple conversion').
label(conversion(per_accidens), en, 'conversion per accidens').
label(conversion(contraposition), en, 'conversion by contraposition').
label(infinite_term, en, 'infinite term').
label(syllogism, en, 'syllogism').
label(term(major), en, 'major term').
label(term(minor), en, 'minor term').
label(term(middle), en, 'middle term').
label(premiss(major), en, 'major premiss').
label(premiss(minor), en, 'minor premiss').
label(conclusion, en, 'conclusion').
label(rule(three_terms), en, 'There must be three terms: major, middle and minor.').
label(rule(not_wider), en, 'The conclusion must not take the terms more widely than the premisses do.').
label(rule(middle_not_in_conclusion), en, 'The conclusion may never contain the middle term.').
label(rule(middle_distributed), en, 'The middle term must be taken universally at least once.').
label(rule(not_both_negative), en, 'If both premisses deny, nothing follows.').
label(rule(affirmatives_affirm), en, 'Two affirmative premisses cannot produce a negative conclusion.').
label(rule(not_both_particular), en, 'Nothing ever follows from two particular premisses.').
label(rule(follows_weaker), en, 'The conclusion always follows the weaker part.').
label(figure(first), en, 'first figure').
label(figure(second), en, 'second figure').
label(figure(third), en, 'third figure').
label(figure(galenic), en, 'Galenic (fourth) figure').
label(direction(direct), en, 'direct mood').
label(direction(indirect), en, 'indirect mood').
label(system(scholastic), en, 'the moods of the old Scholastics').
label(system(galenic), en, 'the moods with the Galenic figure').
label(figure_rule(minor_affirmative), en, 'The minor must be affirmative.').
label(figure_rule(major_universal), en, 'The major must be universal.').
label(figure_rule(one_negative), en, 'One premiss must be negative.').
label(figure_rule(conclusion_particular), en, 'The conclusion must be particular.').
label(figure_rule(if_major_affirms_minor_universal), en, 'Where the major affirms, the minor must be universal.').
label(figure_rule(if_minor_affirms_conclusion_particular), en, 'If the minor affirms, the conclusion must be particular.').
label(figure_rule(if_one_negative_major_universal), en, 'If one premiss denies, the major must be universal.').
label(dictum_de_omni, en, 'dictum de omni (said of all)').
label(dictum_de_nullo, en, 'dictum de nullo (said of none)').
label(perfect_syllogism, en, 'perfect syllogism').
label(imperfect_syllogism, en, 'imperfect syllogism').
label(reduction(direct), en, 'direct (ostensive) reduction').
label(reduction(per_impossibile), en, 'reduction per impossibile').
label(reduction(transpose), en, 'transposition of the premisses').
label(hypothetical(conditional), en, 'conditional syllogism').
label(hypothetical(disjunctive), en, 'disjunctive syllogism').
label(hypothetical(conjunctive), en, 'conjunctive syllogism').
label(hyp_mood(ponens(first)), en, 'modus ponens (first figure)').
label(hyp_mood(tollens(first)), en, 'modus tollens (first figure)').
label(hyp_mood(tollens(second)), en, 'modus tollens (second figure)').
label(hyp_mood(ponens(second)), en, 'modus ponens (second figure)').
label(hyp_mood(ponendo_tollens), en, 'modus ponendo tollens').
label(hyp_mood(tollendo_ponens), en, 'modus tollendo ponens').
label(legitimacy(legitimate), en, 'legitimate conclusion').
label(legitimacy(sophistic), en, 'sophistic conclusion').
label(legitimacy(not_per_se), en, 'not valid of itself').
label(barbara, en, 'Barbara').
label(celarent, en, 'Celarent').
label(darii, en, 'Darii').
label(ferio, en, 'Ferio').
label(baralipton, en, 'Baralipton').
label(celantes, en, 'Celantes').
label(dabitis, en, 'Dabitis').
label(fapesmo, en, 'Fapesmo').
label(frisesomorum, en, 'Frisesomorum').
label(cesare, en, 'Cesare').
label(camestres, en, 'Camestres').
label(festino, en, 'Festino').
label(baroco, en, 'Baroco').
label(darapti, en, 'Darapti').
label(felapton, en, 'Felapton').
label(disamis, en, 'Disamis').
label(datisi, en, 'Datisi').
label(bocardo, en, 'Bocardo').
label(ferison, en, 'Ferison').
label(bamalipton, en, 'Bamalipton').
label(camentes, en, 'Camentes').
label(dimatis, en, 'Dimatis').
label(fresapno, en, 'Fresapno').
label(fresisonorum, en, 'Fresisonorum').
