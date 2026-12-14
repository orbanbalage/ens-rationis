/*  summa/prima_pars/q003.pl -- I q.3, De Dei simplicitate: the
    arguments of the eight articles.

    "Cognito de aliquo an sit, inquirendum restat quomodo sit, ut
    sciatur de eo quid sit.  Sed quia de Deo scire non possumus quid
    sit, sed quid non sit, non possumus considerare de Deo quomodo sit,
    sed potius quomodo non sit" (prologue).  So every answer here is a
    negation, and the later articles rest on the earlier: the premisses
    marked supra(Art) are conclusions of an earlier article, and the
    checks prove that they are.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum Deus sit corpus.

conclusio(st(i, 3, 1), prop(e, god, body)).
conclusio(st(i, 3, 1), prop(a, god, pure_act)).

ratio(st(i, 3, 1), obj(1),
      [ trina_dimensio - prop(a, three_dimensional, body),
        iob_11_8 - prop(a, god, three_dimensional) ],
      prop(a, god, body)).
ratio(st(i, 3, 1), obj(2),
      [ figura - prop(a, figured, body),
        genesis_1_26 - prop(a, god, figured) ],
      prop(a, god, body)).
ratio(st(i, 3, 1), obj(3),
      [ partes - prop(a, having_bodily_parts, body),
        iob_40_4 - prop(a, god, having_bodily_parts) ],
      prop(a, god, body)).
ratio(st(i, 3, 1), obj(4),
      [ situs - prop(a, having_position, body),
        isaias_6_1 - prop(a, god, having_position) ],
      prop(a, god, body)).
ratio(st(i, 3, 1), obj(5),
      [ terminus - prop(a, local_term_of_motion, body),
        psalmus_33_6 - prop(a, god, local_term_of_motion) ],
      prop(a, god, body)).
ratio(st(i, 3, 1), sed_contra,
      [ ioannes_4_24 - prop(a, god, spirit),
        subintellecta - prop(e, spirit, body) ],
      prop(e, god, body)).
%   First: no body moves without being moved; God is the first,
%   unmoved mover.
ratio(st(i, 3, 1), respondeo(1),
      [ nullum_corpus_movet - prop(e, body, unmoved_mover),
        subintellecta - prop(a, first_unmoved_mover, unmoved_mover),
        supra(st(i, 2, 3)) - prop(a, god, first_unmoved_mover) ],
      prop(e, god, body)).
%   Second: the first being is in act and in no way in potency; every
%   body is in potency, being divisible to infinity.
ratio(st(i, 3, 1), respondeo(2),
      [ primum_ens_actu - prop(a, first_being, pure_act),
        ex(st(i, 2, 3)) - prop(a, god, first_being),
        continuum - prop(e, body, pure_act) ],
      prop(e, god, body)).
%   Third: God is the most noble of beings; no body is.
ratio(st(i, 3, 1), respondeo(3),
      [ ex(st(i, 2, 3)) - prop(a, god, noblest_being),
        corpus_vivum - prop(e, body, noblest_being) ],
      prop(e, god, body)).

%   The replies: Scripture puts forward spiritual and divine things
%   under the likeness of bodily things.
solutio(st(i, 3, 1), 1, distinguo(iob_11_8, sensus(per_similitudinem), sensus(proprie))).
solutio(st(i, 3, 1), 2, distinguo(genesis_1_26, sensus(secundum_intellectum), sensus(secundum_corpus))).
solutio(st(i, 3, 1), 3, distinguo(iob_40_4, sensus(per_similitudinem), sensus(proprie))).
solutio(st(i, 3, 1), 4, distinguo(isaias_6_1, sensus(per_similitudinem), sensus(proprie))).
solutio(st(i, 3, 1), 5, distinguo(psalmus_33_6, sensus(per_similitudinem), sensus(proprie))).

st_cite(trina_dimensio, 'corpus est quod habet trinam dimensionem', 'a body is that which has three dimensions').
st_cite(iob_11_8, 'Iob XI, 8-9', 'Job 11:8-9').
st_cite(figura, 'figura est qualitas circa quantitatem', 'figure is a quality of quantity').
st_cite(genesis_1_26, 'Gen. I, 26', 'Gn. 1:26').
st_cite(partes, 'quod habet partes corporeas, est corpus', 'what has corporeal parts is a body').
st_cite(iob_40_4, 'Iob XL, 4', 'Job 40:4').
st_cite(situs, 'situs non convenit nisi corpori', 'posture belongs only to bodies').
st_cite(isaias_6_1, 'Isai. VI, 1', 'Is. 6:1').
st_cite(terminus, 'terminus localis', 'a local term').
st_cite(psalmus_33_6, 'Psalm. XXXIII, 6', 'Ps. 33:6').
st_cite(ioannes_4_24, 'Ioann. IV, 24', 'Jn. 4:24').
st_cite(nullum_corpus_movet, 'nullum corpus movet non motum', 'no body is in motion unless it be put in motion').
st_cite(primum_ens_actu, 'primum ens esse in actu, et nullo modo in potentia',
        'the first being must of necessity be in act, and in no way in potentiality').
st_cite(continuum, 'continuum divisibile est in infinitum', 'the continuous is infinitely divisible').
st_cite(corpus_vivum, 'corpus vivum vivit per aliquid nobilius corpore',
        'a living body lives by something nobler than the body').

%   ================================================================
%   a.2  Utrum sit in eo compositio formae et materiae.

conclusio(st(i, 3, 2), prop(e, god, material_composite)).
conclusio(st(i, 3, 2), prop(a, god, form_by_essence)).

ratio(st(i, 3, 2), obj(1),
      [ anima - prop(a, ensouled, material_composite),
        hebr_10_38 - prop(a, god, ensouled) ],
      prop(a, god, material_composite)).
ratio(st(i, 3, 2), obj(2),
      [ passiones_coniuncti - prop(a, subject_to_anger, material_composite),
        psalmus_105_40 - prop(a, god, subject_to_anger) ],
      prop(a, god, material_composite)).
ratio(st(i, 3, 2), obj(3),
      [ individuatio - prop(a, individuum, material_composite),
        de_multis - prop(a, god, individuum) ],
      prop(a, god, material_composite)).
ratio(st(i, 3, 2), sed_contra,
      [ quantitas_dimensiva - prop(a, material_composite, body),
        supra(st(i, 3, 1)) - prop(e, god, body) ],
      prop(e, god, material_composite)).
ratio(st(i, 3, 2), respondeo(1),
      [ materia_in_potentia - prop(e, material_composite, pure_act),
        supra(st(i, 3, 1)) - prop(a, god, pure_act) ],
      prop(e, god, material_composite)).
ratio(st(i, 3, 2), respondeo(2),
      [ per_formam - prop(a, material_composite, good_by_participation),
        bonum_per_essentiam - prop(e, god, good_by_participation) ],
      prop(e, god, material_composite)).
ratio(st(i, 3, 2), respondeo(3),
      [ agens_per_formam - prop(a, first_uncaused_cause, form_by_essence),
        supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause),
        subintellecta - prop(e, form_by_essence, material_composite) ],
      prop(e, god, material_composite)).

solutio(st(i, 3, 2), 1, distinguo(hebr_10_38, sensus(per_similitudinem), sensus(proprie))).
solutio(st(i, 3, 2), 2, distinguo(psalmus_105_40, sensus(per_similitudinem), sensus(proprie))).
%   Ad 3: forms receivable in matter are individuated by matter; a form
%   that is not receivable in matter but subsists of itself is
%   individuated by that very fact.
solutio(st(i, 3, 2), 3, distinguo(individuatio, sensus(forma_receptibilis), sensus(forma_per_se_subsistens))).

st_cite(anima, 'anima est forma corporis', 'the soul is the form of the body').
st_cite(hebr_10_38, 'Hebr. X, 38', 'Heb. 10:38').
st_cite(passiones_coniuncti, 'ira, gaudium sunt passiones coniuncti (I De anima)',
        'anger, joy are passions of the composite (De Anima i)').
st_cite(psalmus_105_40, 'Psalm. CV, 40', 'Ps. 105:40').
st_cite(individuatio, 'materia est principium individuationis', 'matter is the principle of individualization').
st_cite(de_multis, 'Deus non de multis praedicatur', 'God is not predicated of many').
st_cite(quantitas_dimensiva, 'quantitas dimensiva primo inhaeret materiae', 'dimensive quantity is the first property of matter').
st_cite(materia_in_potentia, 'materia est id quod est in potentia', 'matter is in potentiality').
st_cite(per_formam, 'compositum est bonum per suam formam', 'a composite is good by its form').
st_cite(bonum_per_essentiam, 'bonum per essentiam prius est bono per participationem',
        'what is good essentially is prior to what is good by participation').
st_cite(agens_per_formam, 'unumquodque agens agit per suam formam', 'everything acts by its form').

%   ================================================================
%   a.3  Utrum sit in eo compositio quidditatis et subiecti.

conclusio(st(i, 3, 3), prop(e, god, supposit_distinct_from_nature)).
conclusio(st(i, 3, 3), prop(a, god, deitas)).

ratio(st(i, 3, 3), obj(1),
      [ nihil_in_seipso - prop(e, god, in_god),
        deitas_in_deo - prop(a, deitas, in_god) ],
      prop(e, god, deitas)).
ratio(st(i, 3, 3), obj(2),
      [ effectus_assimilatur - prop(a, cause_of_effects_with_supposit_distinct, supposit_distinct_from_nature),
        humanitas - prop(a, god, cause_of_effects_with_supposit_distinct) ],
      prop(a, god, supposit_distinct_from_nature)).
ratio(st(i, 3, 3), sed_contra,
      [ ioannes_14_6 - prop(a, god, life),
        sicut_vita - if(prop(a, god, life), prop(a, god, deitas)) ],
      prop(a, god, deitas)).
ratio(st(i, 3, 3), respondeo,
      [ materia_individualis - prop(a, supposit_distinct_from_nature, material_composite),
        supra(st(i, 3, 2)) - prop(e, god, material_composite),
        formae_supposita - if(prop(e, god, supposit_distinct_from_nature), prop(a, god, deitas)) ],
      prop(a, god, deitas)).

%   Ad 1: we speak of simple things after the manner of composite
%   ones; the diversity is in our apprehension, not in the thing.
solutio(st(i, 3, 3), 1, distinguo(deitas_in_deo, sensus(secundum_modum_intelligendi), sensus(secundum_rem))).
%   Ad 2: the effects of God imitate Him not perfectly but as far as
%   they can; that what is simple and one is represented by many is a
%   defect of the imitation.
solutio(st(i, 3, 3), 2, distinguo(effectus_assimilatur, sensus(imitatio_deficiens), sensus(imitatio_perfecta))).

st_cite(nihil_in_seipso, 'nihil est in seipso', 'nothing is in itself').
st_cite(deitas_in_deo, 'deitas dicitur esse in Deo', 'the Godhead is said to be in God').
st_cite(effectus_assimilatur, 'omne agens agit sibi simile', 'every agent produces its like').
st_cite(humanitas, 'non idem est homo quod sua humanitas', 'a man is not the same as his manhood').
st_cite(sicut_vita, 'sicut se habet vita ad viventem, ita deitas ad Deum',
        'as life is to a living thing, so Godhead is to God').
st_cite(materia_individualis, 'materia individualis non cadit in definitione speciei',
        'individual matter is not included in the definition of the species').
st_cite(formae_supposita, 'formae per se individuantur, sunt supposita subsistentia',
        'forms individualized of themselves are subsisting supposita').

%   ================================================================
%   a.4  Utrum sit in eo compositio quae est ex essentia et esse.

conclusio(st(i, 3, 4), prop(a, quidditas_dei, esse_dei)).
conclusio(st(i, 3, 4), prop(a, god, subsistent_esse)).

ratio(st(i, 3, 4), obj(1),
      [ nihil_additur - if(prop(a, god, subsistent_esse), prop(a, god, esse_without_addition)),
        esse_commune - prop(a, esse_without_addition, common_esse),
        sapientia_14_21 - prop(e, god, common_esse) ],
      prop(e, god, subsistent_esse)).
ratio(st(i, 3, 4), obj(2),
      [ scimus_an_sit - prop(a, esse_dei, known_to_us),
        quid_sit - prop(e, quidditas_dei, known_to_us) ],
      prop(e, quidditas_dei, esse_dei)).
ratio(st(i, 3, 4), sed_contra,
      [ hilarius - prop(a, god, subsistent_esse) ],
      prop(a, god, subsistent_esse)).
%   First: what is in a thing beside its essence is caused, by the
%   principles of the essence or by another; esse cannot be caused by
%   the essence alone; God is the first efficient cause.
ratio(st(i, 3, 4), respondeo(1),
      [ causatum_ab_alio - if(prop(e, quidditas_dei, esse_dei), prop(a, god, having_esse_caused_by_another)),
        supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause),
        subintellecta - prop(e, first_uncaused_cause, having_esse_caused_by_another) ],
      prop(a, quidditas_dei, esse_dei)).
%   Second: esse is compared to an essence other than itself as act to
%   potency; in God there is no potency.
ratio(st(i, 3, 4), respondeo(2),
      [ actualitas_formae - if(prop(e, quidditas_dei, esse_dei), prop(e, god, pure_act)),
        supra(st(i, 3, 1)) - prop(a, god, pure_act) ],
      prop(a, quidditas_dei, esse_dei)).
%   Third: what has esse and is not esse is a being by participation;
%   God is the first being.
ratio(st(i, 3, 4), respondeo(3),
      [ ignitum - if(prop(e, god, subsistent_esse), prop(a, god, being_by_participation)),
        ex(st(i, 2, 3)) - prop(a, god, first_being),
        subintellecta - prop(e, first_being, being_by_participation) ],
      prop(a, god, subsistent_esse)).

%   Ad 1: "without addition" said of what by its nature admits none
%   (the divine esse) and of what by its nature does not require one
%   (esse commune).
solutio(st(i, 3, 4), 1, distinguo(esse_commune, sensus(sine_additione_negative), sensus(sine_additione_praecise))).
%   Ad 2: "esse" as the act of being we do not know, no more than His
%   essence; as the truth of the proposition "Deus est", we do.
solutio(st(i, 3, 4), 2, distinguo(scimus_an_sit, sensus(esse_compositio), sensus(esse_actus_essendi))).

st_cite(nihil_additur, 'ad esse divinum nihil additur', 'nothing is added to the divine being').
st_cite(esse_commune, 'esse cui nulla fit additio, est esse commune', 'being to which no addition is made is universal being').
st_cite(sapientia_14_21, 'Sap. XIV, 21', 'Wis. 14:21').
st_cite(scimus_an_sit, 'de Deo scire possumus an sit (q.2 a.2)', 'we can know whether God exists (q.2 a.2)').
st_cite(quid_sit, 'non possumus scire quid sit', 'we cannot know what He is').
st_cite(hilarius, 'Hilarius, De Trin. VII', 'Hilary, De Trin. vii').
st_cite(causatum_ab_alio, 'nulla res sufficit quod sit sibi causa essendi',
        'nothing can be the sufficient cause of its own existence').
st_cite(actualitas_formae, 'esse est actualitas omnis formae vel naturae',
        'existence is that which makes every form or nature actual').
st_cite(ignitum, 'quod habet esse et non est esse, est ens per participationem',
        'that which has existence, but is not existence, is a being by participation').

%   ================================================================
%   a.5  Utrum sit in eo compositio generis et differentiae.

conclusio(st(i, 3, 5), prop(e, god, in_genus)).

ratio(st(i, 3, 5), obj(1),
      [ substantia - prop(a, per_se_subsistent, in_genus),
        maxime_convenit - prop(a, god, per_se_subsistent) ],
      prop(a, god, in_genus)).
ratio(st(i, 3, 5), obj(2),
      [ mensura_homogenea - prop(a, measure_of_a_genus, in_genus),
        commentator - prop(a, god, measure_of_a_genus) ],
      prop(a, god, in_genus)).
ratio(st(i, 3, 5), sed_contra,
      [ genus_prius - prop(a, in_genus, posterior_to_something),
        nihil_prius - prop(e, god, posterior_to_something) ],
      prop(e, god, in_genus)).
%   First: a species is constituted of genus and difference, which
%   stand as potency and act; God is pure act.
ratio(st(i, 3, 5), respondeo(1),
      [ species - prop(a, in_genus, composite_of_genus_and_difference),
        differentia_actus - prop(e, pure_act, composite_of_genus_and_difference),
        supra(st(i, 3, 1)) - prop(a, god, pure_act) ],
      prop(e, god, in_genus)).
%   Second: if God were in a genus, it would be the genus "being";
%   being is not a genus (Metaph. III).
ratio(st(i, 3, 5), respondeo(2),
      [ genus_dei - if(prop(a, god, in_genus), prop(a, ratio_entis, predicable(genus))),
        philosophus_iii_metaph - prop(e, ratio_entis, predicable(genus)) ],
      prop(e, god, in_genus)).
%   Third: things in one genus share the quiddity of the genus and
%   differ in esse; in God esse and essence are not other.
ratio(st(i, 3, 5), respondeo(3),
      [ quidditas_generis - prop(a, in_genus, having_esse_distinct_from_quiddity),
        supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        subintellecta - prop(e, subsistent_esse, having_esse_distinct_from_quiddity) ],
      prop(e, god, in_genus)).

%   Ad 1: "substance" signifies an essence to which it belongs to be of
%   itself, an essence that is not its own esse.
solutio(st(i, 3, 5), 1, distinguo(substantia, sensus(essentia_cui_competit_per_se_esse), sensus(ipsum_per_se_esse))).
%   Ad 2: the objection holds of a proportionate measure; God is the
%   measure of all because each has as much of being as it approaches
%   Him.
solutio(st(i, 3, 5), 2, distinguo(mensura_homogenea, sensus(mensura_proportionata), sensus(mensura_non_proportionata))).

st_cite(substantia, 'substantia est ens per se subsistens', 'substance is a being that subsists of itself').
st_cite(maxime_convenit, 'hoc maxime convenit Deo', 'this belongs chiefly to God').
st_cite(mensura_homogenea, 'unumquodque mensuratur per aliquid sui generis', 'a thing is measured by something of its own genus').
st_cite(commentator, 'Commentator, X Metaph.', 'the Commentator, Metaph. x').
st_cite(genus_prius, 'genus est prius, secundum intellectum, eo quod in genere continetur',
        'a genus is prior in idea to what it contains').
st_cite(nihil_prius, 'nihil est prius Deo', 'nothing is prior to God').
st_cite(species, 'species constituitur ex genere et differentia', 'a species is constituted of genus and difference').
st_cite(differentia_actus, 'differentia se habet ad genus sicut actus ad potentiam',
        'the difference is to the genus as actuality to potentiality').
st_cite(philosophus_iii_metaph, 'Philosophus, III Metaph.: ens non est genus', 'the Philosopher, Metaph. iii: being is not a genus').
st_cite(genus_dei, 'si Deus esset in genere, genus eius esset ens', 'if God were in a genus, His genus would be being').
st_cite(quidditas_generis, 'omnia quae sunt in genere uno, communicant in quidditate generis',
        'all in one genus agree in the quiddity of the genus').

%   ================================================================
%   a.6  Utrum sit in eo compositio subiecti et accidentis.

conclusio(st(i, 3, 6), prop(e, accidens, in_god)).

ratio(st(i, 3, 6), obj(1),
      [ substantia_nulli_accidens - prop(a, attributed_to_god, in_god),
        sapientia_virtus - prop(i, accidens, attributed_to_god) ],
      prop(i, accidens, in_god)).
ratio(st(i, 3, 6), obj(2),
      [ multa_prima - prop(a, first_of_a_genus, in_god),
        genera_accidentium - prop(i, first_of_a_genus, accidens) ],
      prop(i, accidens, in_god)).
ratio(st(i, 3, 6), sed_contra,
      [ accidens_in_subiecto - if(prop(i, accidens, in_god), prop(a, god, subject)),
        boethius_de_trin - prop(e, god, subject) ],
      prop(e, accidens, in_god)).
%   First: the subject is to the accident as potency to act.
ratio(st(i, 3, 6), respondeo(1),
      [ subiectum_potentia - if(prop(i, accidens, in_god), prop(e, god, pure_act)),
        supra(st(i, 3, 1)) - prop(a, god, pure_act) ],
      prop(e, accidens, in_god)).
%   Second: God is His own esse, and esse itself can have nothing
%   added to it (Boethius, De Hebdomadibus).
ratio(st(i, 3, 6), respondeo(2),
      [ adiunctum - if(prop(i, accidens, in_god), prop(a, god, having_something_added)),
        boethius_de_hebdom - prop(e, subsistent_esse, having_something_added),
        supra(st(i, 3, 4)) - prop(a, god, subsistent_esse) ],
      prop(e, accidens, in_god)).

%   Ad 1: virtue and wisdom are not said of God and of us univocally.
solutio(st(i, 3, 6), 1, distinguo(sapientia_virtus, sensus(analogice), sensus(univoce))).
%   Ad 2: the principles of accidents are reduced to the principles of
%   substance as to what is prior; God is first outside every genus.
solutio(st(i, 3, 6), 2, distinguo(multa_prima, sensus(ut_in_causa), sensus(ut_in_subiecto))).

st_cite(substantia_nulli_accidens, 'substantia nulli est accidens (I Physic.)', 'substance is never accidental (Phys. i)').
st_cite(sapientia_virtus, 'sapientia, virtus Deo attribuuntur', 'wisdom, virtue are attributed to God').
st_cite(multa_prima, 'in quolibet genere est unum primum', 'in every genus there is a first principle').
st_cite(genera_accidentium, 'multa sunt genera accidentium', 'there are many genera of accidents').
st_cite(accidens_in_subiecto, 'omne accidens in subiecto est', 'every accident is in a subject').
st_cite(boethius_de_trin, 'Boethius, De Trin.: forma simplex non potest esse subiectum', 'Boethius, De Trin.: a simple form cannot be a subject').
st_cite(boethius_de_hebdom, 'Boethius, De Hebdom.', 'Boethius, De Hebdom.').
st_cite(subiectum_potentia, 'subiectum comparatur ad accidens sicut potentia ad actum',
        'a subject is compared to its accidents as potentiality to actuality').
st_cite(adiunctum, 'ipsum esse nihil aliud adiunctum habere potest', 'existence itself can have nothing else added to it').

%   ================================================================
%   a.7  Utrum sit quocumque modo compositus, vel totaliter simplex.

conclusio(st(i, 3, 7), prop(e, god, composite)).

ratio(st(i, 3, 7), obj(1),
      [ imitantur - prop(a, cause_whose_effects_are_composite, composite),
        nihil_simplex - prop(a, god, cause_whose_effects_are_composite) ],
      prop(a, god, composite)).
ratio(st(i, 3, 7), obj(2),
      [ melius_attribuendum - prop(a, better, to_be_attributed_to_god),
        composita_meliora - prop(i, composite, better) ],
      prop(i, composite, to_be_attributed_to_god)).
ratio(st(i, 3, 7), sed_contra,
      [ augustinus_de_trin - prop(e, god, composite) ],
      prop(e, god, composite)).
%   First, from what has been said: none of the six compositions is in
%   God.
ratio(st(i, 3, 7), respondeo(1),
      [ supra(st(i, 3, 1)) - prop(e, god, body),
        supra(st(i, 3, 2)) - prop(e, god, material_composite),
        supra(st(i, 3, 3)) - prop(e, god, supposit_distinct_from_nature),
        supra(st(i, 3, 4)) - prop(a, quidditas_dei, esse_dei),
        supra(st(i, 3, 5)) - prop(e, god, in_genus),
        supra(st(i, 3, 6)) - prop(e, accidens, in_god),
        enumeratio - if(and([ prop(e, god, body),
                              prop(e, god, material_composite),
                              prop(e, god, supposit_distinct_from_nature),
                              prop(a, quidditas_dei, esse_dei),
                              prop(e, god, in_genus),
                              prop(e, accidens, in_god) ]),
                        prop(e, god, composite)) ],
      prop(e, god, composite)).
%   Second: every composite is posterior to its components.
ratio(st(i, 3, 7), respondeo(2),
      [ posterius - prop(a, composite, posterior_to_its_components),
        ex(st(i, 2, 3)) - prop(a, god, first_being),
        subintellecta - prop(e, first_being, posterior_to_its_components) ],
      prop(e, god, composite)).
%   Third: every composite has a cause.
ratio(st(i, 3, 7), respondeo(3),
      [ causa_adunans - prop(a, composite, caused),
        supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause),
        subintellecta - prop(e, first_uncaused_cause, caused) ],
      prop(e, god, composite)).
%   Fourth: in every composite there is potency and act.
ratio(st(i, 3, 7), respondeo(4),
      [ potentia_et_actus - prop(a, composite, potency_act_composite),
        supra(st(i, 3, 1)) - prop(a, god, pure_act),
        subintellecta - prop(e, pure_act, potency_act_composite) ],
      prop(e, god, composite)).
%   Ad 2: the perfection of the divine goodness is found in one simple
%   thing.
ratio(st(i, 3, 7), ad(2),
      [ bonitas_divina - prop(a, to_be_attributed_to_god, simple),
        subintellecta - prop(e, composite, simple) ],
      prop(e, composite, to_be_attributed_to_god)).

%   Ad 1: what is from God imitates Him as caused things imitate the
%   first cause, and it belongs to what is caused to be in some way
%   composite: the likeness of effect to cause holds as far as the
%   effect can imitate, not perfectly.
solutio(st(i, 3, 7), 1, distinguo(imitantur, sensus(imitatio_deficiens), sensus(imitatio_perfecta))).
%   Ad 2: composites are better than simple things with us, because the
%   perfection of the creature's goodness is found in many; not in God.
solutio(st(i, 3, 7), 2, distinguo(composita_meliora, sensus(apud_nos), sensus(in_deo))).

st_cite(augustinus_de_trin, 'Augustinus, VI De Trin.', 'Augustine, De Trin. vi').
st_cite(imitantur, 'ea quae sunt a Deo, imitantur ipsum', 'the things that come from God imitate Him').
st_cite(nihil_simplex, 'in rebus quae sunt a Deo, nihil est omnino simplex',
        'among things that come from God nothing is altogether simple').
st_cite(melius_attribuendum, 'omne quod est melius, Deo attribuendum est', 'whatever is best must be attributed to God').
st_cite(composita_meliora, 'apud nos composita sunt meliora simplicibus', 'with us that which is composite is better than that which is simple').
st_cite(enumeratio, 'nullo modo compositus', 'He is nowise composite').
st_cite(posterius, 'omne compositum est posterius suis componentibus', 'every composite is posterior to its component parts').
st_cite(causa_adunans, 'omne compositum causam habet', 'every composite has a cause').
st_cite(potentia_et_actus, 'in omni composito oportet esse potentiam et actum', 'in every composite there must be potentiality and actuality').
st_cite(bonitas_divina, 'perfectio divinae bonitatis invenitur in uno simplici',
        'the perfection of the divine goodness is found in one simple thing').

%   ================================================================
%   a.8  Utrum veniat in compositionem cum aliis.

conclusio(st(i, 3, 8), prop(e, god, part_of_a_composite)).

ratio(st(i, 3, 8), obj(1),
      [ dionysius - prop(a, god, esse_of_all),
        intrat_compositionem - prop(a, esse_of_all, part_of_a_composite) ],
      prop(a, god, part_of_a_composite)).
ratio(st(i, 3, 8), obj(2),
      [ augustinus_de_verbis - prop(a, god, form),
        forma_pars - prop(a, form, part_of_a_composite) ],
      prop(a, god, part_of_a_composite)).
ratio(st(i, 3, 8), obj(3),
      [ probatio_mediae - prop(a, differing_from_prime_matter, composite),
        supra(st(i, 3, 7)) - prop(e, god, composite),
        nullo_modo_differunt - if(prop(e, god, differing_from_prime_matter),
                                  prop(a, god, identical_with_prime_matter)),
        materia_intrat - prop(a, identical_with_prime_matter, part_of_a_composite) ],
      prop(a, god, part_of_a_composite)).
ratio(st(i, 3, 8), sed_contra,
      [ dionysius_div_nom - prop(e, god, part_of_a_composite) ],
      prop(e, god, part_of_a_composite)).
%   First: the efficient cause is not numerically one with the form or
%   the matter of the thing made; God is the first efficient cause.
ratio(st(i, 3, 8), respondeo(1),
      [ causa_efficiens - prop(e, first_uncaused_cause, part_of_a_composite),
        supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause) ],
      prop(e, god, part_of_a_composite)).
%   Second: God, the first agent, acts of Himself; a part of a
%   composite does not act first and of itself, the whole does.
ratio(st(i, 3, 8), respondeo(2),
      [ pars_non_agit - prop(e, part_of_a_composite, first_agent),
        ex(st(i, 2, 3)) - prop(a, god, first_agent) ],
      prop(e, god, part_of_a_composite)).
%   Third: no part of a composite can be absolutely first among beings.
ratio(st(i, 3, 8), respondeo(3),
      [ nulla_pars_prima - prop(e, part_of_a_composite, first_being),
        ex(st(i, 2, 3)) - prop(a, god, first_being) ],
      prop(e, god, part_of_a_composite)).
%   Ad 3: simple things do not differ by differences, they are diverse
%   of themselves; "unde non sequitur quod sint idem".
ratio(st(i, 3, 8), ad(3),
      [ philosophus_x_metaph - prop(a, god, diverse_from_prime_matter_by_itself) ],
      prop(a, god, diverse_from_prime_matter_by_itself)).

%   Ad 1: the Godhead is the being of all "effective et exemplariter,
%   non autem per essentiam".
solutio(st(i, 3, 8), 1, distinguo(dionysius, sensus(effective_et_exemplariter), sensus(per_essentiam))).
%   Ad 2: the Word is an exemplar form, not a form that is part of a
%   compound.
solutio(st(i, 3, 8), 2, distinguo(augustinus_de_verbis, sensus(forma_exemplaris), sensus(forma_pars_compositi))).
solutio(st(i, 3, 8), 3, nego(nullo_modo_differunt)).

st_cite(dionysius, 'Dionysius, Cael. Hier. IV', 'Dionysius, Coel. Hier. iv').
st_cite(intrat_compositionem, 'esse omnium intrat compositionem uniuscuiusque', 'the being of all things enters into the composition of everything').
st_cite(augustinus_de_verbis, 'Augustinus, De verbis Domini', 'Augustine, De Verb. Dom.').
st_cite(forma_pars, 'forma est pars compositi', 'a form is part of a compound').
st_cite(probatio_mediae, 'quaecumque differunt, aliquibus differentiis differunt', 'whatever things differ, they differ by some differences').
st_cite(nullo_modo_differunt, 'quaecumque sunt et nullo modo differunt, sunt idem', 'whatever things are, and do not differ, are the same').
st_cite(materia_intrat, 'materia prima intrat compositionem rerum', 'primary matter enters into the composition of things').
st_cite(dionysius_div_nom, 'Dionysius, Div. Nom. II; Liber de causis', 'Dionysius, Div. Nom. ii; De Causis').
st_cite(causa_efficiens, 'causa efficiens cum forma rei factae non incidit in idem numero',
        'the efficient cause is not identical numerically with the form of the thing caused').
st_cite(pars_non_agit, 'pars compositi non est primum agens', 'a part of the compound is not the primal agent').
st_cite(nulla_pars_prima, 'nulla pars compositi potest esse simpliciter prima in entibus',
        'no part of a compound can be absolutely primal among beings').
st_cite(philosophus_x_metaph, 'Philosophus, X Metaph.: diversum absolute dicitur', 'the Philosopher, Metaph. x: "diverse" is said absolutely').
