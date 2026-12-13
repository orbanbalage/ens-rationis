/*  logic/data/lexicon_la.pl -- Latin labels and grammar for the Logic.

    The labels follow Hugon's own vocabulary (Cursus Philosophiae
    Thomisticae I, Logica, 1902).  The eight rules and the figure rules are
    labelled with his mnemonic verses.  Kept line for line parallel with
    lexicon_en.pl; checks:check_bilingual/1 verifies that every concept has
    a label in both languages.
*/

:- encoding(utf8).

:- discontiguous label/3, lex/3.


label(substance, la, 'substantia').
lex(substance, la, noun(substantia, f)).
label(body, la, 'corpus').
lex(body, la, noun(corpus, n)).
label(incorporeal_substance, la, 'substantia incorporea').
lex(incorporeal_substance, la, noun('substantia incorporea', f)).
label(living_body, la, 'vivens (corpus animatum)').
lex(living_body, la, noun(vivens, n)).
label(inanimate_body, la, 'corpus inanimatum').
lex(inanimate_body, la, noun('corpus inanimatum', n)).
label(animal, la, 'animal').
lex(animal, la, noun(animal, n)).
label(plant, la, 'planta').
lex(plant, la, noun(planta, f)).
label(man, la, 'homo').
lex(man, la, noun(homo, m)).
label(brute, la, 'brutum').
lex(brute, la, noun(brutum, n)).
label(stone, la, 'lapis').
lex(stone, la, noun(lapis, m)).
label(corporeal, la, 'corporeum').
lex(corporeal, la, adj(corporeus, corporea, corporeum)).
label(incorporeal, la, 'incorporeum').
lex(incorporeal, la, adj(incorporeus, incorporea, incorporeum)).
label(animate, la, 'animatum').
lex(animate, la, adj(animatus, animata, animatum)).
label(inanimate, la, 'inanimatum').
lex(inanimate, la, adj(inanimatus, inanimata, inanimatum)).
label(sentient, la, 'sensibile').
lex(sentient, la, adj(sensibilis, sensibilis, sensibile)).
label(insentient, la, 'insensibile').
lex(insentient, la, adj(insensibilis, insensibilis, insensibile)).
label(rational, la, 'rationale').
lex(rational, la, adj(rationalis, rationalis, rationale)).
label(irrational, la, 'irrationale').
lex(irrational, la, adj(irrationalis, irrationalis, irrationale)).
label(peter, la, 'Petrus').
lex(peter, la, proper('Petrus')).
label(paul, la, 'Paulus').
lex(paul, la, proper('Paulus')).
label(risible, la, 'risibile').
lex(risible, la, adj(risibilis, risibilis, risibile)).
label(white, la, 'album').
lex(white, la, adj(albus, alba, album)).
label(just, la, 'justum').
lex(just, la, adj(justus, justa, justum)).
label(sitting, la, 'sedens').
lex(sitting, la, adj(sedens, sedens, sedens)).
label(running, la, 'currens').
lex(running, la, adj(currens, currens, currens)).
label(healthy, la, 'sanum').
lex(healthy, la, adj(sanus, sana, sanum)).
label(food, la, 'cibus').
lex(food, la, noun(cibus, m)).
label(colour, la, 'color').
lex(colour, la, noun(color, m)).
label(foot, la, 'pes').
lex(foot, la, noun(pes, m)).
label(mountain, la, 'mons').
lex(mountain, la, noun(mons, m)).
label(accidental_being, la, 'accidens (ens in alio)').
lex(accidental_being, la, noun(accidens, n)).
label(ox, la, 'bos').
lex(ox, la, noun(bos, m)).
label(being, la, 'ens').
lex(being, la, noun(ens, n)).
label(thing, la, 'res').
lex(thing, la, noun(res, f)).
label(one, la, 'unum').
lex(one, la, adj(unus, una, unum)).
label(something, la, 'aliquid').
lex(something, la, noun(aliquid, n)).
label(true, la, 'verum').
lex(true, la, adj(verus, vera, verum)).
label(good, la, 'bonum').
lex(good, la, adj(bonus, bona, bonum)).
label(quantity, la, 'quantitas').
lex(quantity, la, noun(quantitas, f)).
label(quality, la, 'qualitas').
lex(quality, la, noun(qualitas, f)).
label(relation, la, 'relatio (ad aliquid)').
lex(relation, la, noun(relatio, f)).
label(action, la, 'actio').
lex(action, la, noun(actio, f)).
label(passion, la, 'passio').
lex(passion, la, noun(passio, f)).
label(where, la, 'ubi').
lex(where, la, noun(ubi, n)).
label(when, la, 'quando').
lex(when, la, noun(quando, n)).
label(position, la, 'situs').
lex(position, la, noun(situs, m)).
label(habitus, la, 'habitus').
lex(habitus, la, noun(habitus, m)).
label(exists_in_itself, la, 'potest in seipsa existere').
label(exists_in_another, la, 'exigit ut in alio sustentetur').
label(absolute, la, 'pure absolutum').
label(by_reason_of_matter, la, 'ratione materiae').
label(by_reason_of_form, la, 'ratione formae').
label(purely_relative, la, 'pure relativum').
label(connoting_extrinsic, la, 'absolutum cum ordine ad aliquid extrinsecum').
label(as_active_principle, la, 'tanquam principium activum a quo profluit').
label(as_passive_principle, la, 'tanquam principium passivum in quo recipitur').
label(measure_of_place, la, 'tanquam mensuram in loco').
label(place_absolutely, la, 'in loco absolute').
label(order_of_parts_in_place, la, 'secundum dispositionem partium in loco').
label(measure_of_time, la, 'tanquam mensuram temporis').
label(ornament_or_covering, la, 'tanquam ornamentum et tegumentum corporis').
label(quid, la, 'Quid sit?').
label(quantus, la, 'Quantus sit?').
label(qualis, la, 'Qualis sit?').
label(cujus, la, 'Cujus sit?').
label(quid_agat, la, 'Quid agat?').
label(quid_patiatur, la, 'Quid recipiat, quidve patiatur?').
label(ubi, la, 'Quo loco?').
label(quando, la, 'Quo tempore?').
label(quomodo_situs, la, 'Quomodo sit in loco?').
label(quid_gerat, la, 'Quid gerat ad sui corporis ornamentum vel tegumentum?').
label(proportion, la, 'analogia proportionis').
label(attribution, la, 'analogia attributionis').
label(proper_proportionality, la, 'analogia proportionalitatis propria').
label(metaphorical_proportionality, la, 'analogia proportionalitatis metaphorica').
label(univocal, la, 'univocum').
label(analogous, la, 'analogum').
label(equivocal, la, 'aequivocum').
label(act(simple_apprehension), la, 'simplex apprehensio').
label(act(judgment), la, 'judicium').
label(act(reasoning), la, 'ratiocinium').
label(sign(term), la, 'terminus').
label(sign(proposition), la, 'propositio').
label(sign(argumentation), la, 'argumentatio').
label(ens_rationis, la, 'ens rationis').
label(first_intention, la, 'prima intentio').
label(second_intention, la, 'secunda intentio').
label(predicable(genus), la, 'genus').
label(predicable(species), la, 'species').
label(predicable(difference), la, 'differentia').
label(predicable(property), la, 'proprium').
label(predicable(accident), la, 'accidens').
label(rank(supreme), la, 'supremum (generalissimum)').
label(rank(subalternate), la, 'subalternum').
label(rank(lowest), la, 'infimum (specialissimum)').
label(per_se(first_mode_primo), la, 'primus modus dicendi per se, primo').
label(per_se(first_mode_secundo), la, 'primus modus dicendi per se, secundo').
label(per_se(second_mode), la, 'secundus modus dicendi per se').
label(porphyrian_tree, la, 'arbor Porphyriana').
label(differ(numerically), la, 'distinctio (numero)').
label(differ(in_species), la, 'differentia (specie)').
label(differ(in_genus), la, 'diversitas (genere)').
label(differ(totally), la, 'differre toto genere').
label(accident(separable), la, 'accidens separabile').
label(accident(inseparable), la, 'accidens inseparabile').
label(form(a), la, 'A (universalis affirmativa)').
label(form(e), la, 'E (universalis negativa)').
label(form(i), la, 'I (particularis affirmativa)').
label(form(o), la, 'O (particularis negativa)').
label(quantity(universal), la, 'universalis (generalis)').
label(quantity(particular), la, 'particularis').
label(quantity(singular), la, 'singularis').
label(quantity(indefinite), la, 'indefinita (indeterminata)').
label(quality(affirmative), la, 'affirmativa').
label(quality(negative), la, 'negativa').
label(matter(necessary), la, 'materia necessaria (naturalis)').
label(matter(contingent), la, 'materia contingens (possibilis)').
label(matter(remote), la, 'materia remota (impossibilis)').
label(truth_value(true), la, 'vera').
label(truth_value(false), la, 'falsa').
label(truth_value(undetermined), la, 'incerta').
label(distributed, la, 'suppositio distributiva').
label(opposition(contradictory), la, 'contradictoriae').
label(opposition(contrary), la, 'contrariae').
label(opposition(subcontrary), la, 'subcontrariae').
label(opposition(subaltern), la, 'subalternae').
label(square_of_opposition, la, 'schema oppositionum (quadratum)').
label(equipollence, la, 'aequipollentia').
label(mode(necessary), la, 'necessarium').
label(mode(impossible), la, 'impossibile').
label(mode(possible), la, 'possibile').
label(mode(contingent), la, 'contingens').
label(conversion(simple), la, 'conversio simpliciter').
label(conversion(per_accidens), la, 'conversio per accidens').
label(conversion(contraposition), la, 'conversio per contrapositionem').
label(infinite_term, la, 'terminus infinitus').
label(syllogism, la, 'syllogismus').
label(term(major), la, 'majus extremum (terminus major)').
label(term(minor), la, 'minus extremum (terminus minor)').
label(term(middle), la, 'medium (terminus medius)').
label(premiss(major), la, 'major').
label(premiss(minor), la, 'minor').
label(conclusion, la, 'conclusio').
label(rule(three_terms), la, 'Terminus esto triplex: major, mediusque, minorque.').
label(rule(not_wider), la, 'Latius hos quam praemissae conclusio non vult.').
label(rule(middle_not_in_conclusion), la, 'Nequaquam medium capiat conclusio fas est.').
label(rule(middle_distributed), la, 'Aut semel aut iterum medius generaliter esto.').
label(rule(not_both_negative), la, 'Utraque si praemissa neget, nil inde sequetur.').
label(rule(affirmatives_affirm), la, 'Ambae affirmantes nequeunt generare negantem.').
label(rule(not_both_particular), la, 'Nil sequitur geminis ex particularibus unquam.').
label(rule(follows_weaker), la, 'Pejorem sequitur semper conclusio partem.').
label(figure(first), la, 'prima figura (sub prae)').
label(figure(second), la, 'secunda figura (prae prae)').
label(figure(third), la, 'tertia figura (sub sub)').
label(figure(galenic), la, 'figura galenica (prae sub)').
label(direction(direct), la, 'modus directus').
label(direction(indirect), la, 'modus indirectus').
label(system(scholastic), la, 'modi Scholasticorum veterum').
label(system(galenic), la, 'modi cum figura galenica').
label(figure_rule(minor_affirmative), la, 'Sit minor affirmans.').
label(figure_rule(major_universal), la, 'Major sit generalis.').
label(figure_rule(one_negative), la, 'Una negans esto.').
label(figure_rule(conclusion_particular), la, 'Conclusio particularis.').
label(figure_rule(if_major_affirms_minor_universal), la, 'Major ubi affirmat, generalis tum minor esto.').
label(figure_rule(if_minor_affirms_conclusion_particular), la, 'Si minor affirmat, sit conclusio particularis.').
label(figure_rule(if_one_negative_major_universal), la, 'Si una negat, major generalis postulat esse.').
label(dictum_de_omni, la, 'dictum de omni').
label(dictum_de_nullo, la, 'dictum de nullo').
label(perfect_syllogism, la, 'syllogismus perfectus').
label(imperfect_syllogism, la, 'syllogismus imperfectus').
label(reduction(direct), la, 'reductio directa seu ostensiva').
label(reduction(per_impossibile), la, 'reductio per impossibile').
label(reduction(transpose), la, 'transpositio praemissarum').
label(hypothetical(conditional), la, 'syllogismus conditionalis').
label(hypothetical(disjunctive), la, 'syllogismus disjunctivus').
label(hypothetical(conjunctive), la, 'syllogismus conjunctivus').
label(hyp_mood(ponens(first)), la, 'modus ponens (prima figura)').
label(hyp_mood(tollens(first)), la, 'modus tollens (prima figura)').
label(hyp_mood(tollens(second)), la, 'modus tollens (secunda figura)').
label(hyp_mood(ponens(second)), la, 'modus ponens (secunda figura)').
label(hyp_mood(ponendo_tollens), la, 'modus ponendo tollens').
label(hyp_mood(tollendo_ponens), la, 'modus tollendo ponens').
label(legitimacy(legitimate), la, 'conclusio legitima').
label(legitimacy(sophistic), la, 'conclusio sophistica').
label(legitimacy(not_per_se), la, 'per se non valet').
label(barbara, la, 'Barbara').
label(celarent, la, 'Celarent').
label(darii, la, 'Darii').
label(ferio, la, 'Ferio').
label(baralipton, la, 'Baralipton').
label(celantes, la, 'Celantes').
label(dabitis, la, 'Dabitis').
label(fapesmo, la, 'Fapesmo').
label(frisesomorum, la, 'Frisesomorum').
label(cesare, la, 'Cesare').
label(camestres, la, 'Camestres').
label(festino, la, 'Festino').
label(baroco, la, 'Baroco').
label(darapti, la, 'Darapti').
label(felapton, la, 'Felapton').
label(disamis, la, 'Disamis').
label(datisi, la, 'Datisi').
label(bocardo, la, 'Bocardo').
label(ferison, la, 'Ferison').
label(bamalipton, la, 'Bamalipton').
label(camentes, la, 'Camentes').
label(dimatis, la, 'Dimatis').
label(fresapno, la, 'Fresapno').
label(fresisonorum, la, 'Fresisonorum').
