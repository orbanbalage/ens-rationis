/*  summa/prima_pars/q058.pl -- I q.58, De modo cognitionis angelicae:
    the arguments of the seven articles.

    The angel's intellect is never in potency, as before learning, to
    what its natural knowledge extends to, its intelligible potency being
    wholly completed by connatural species; nor is the blessed angel's
    to the vision of the Word, which it always beholds (a.1).  An angel
    understands many things at once, so far as they are known by one
    species (a.2).  It does not know by discursion, seeing at once in
    first principles all that can be known in them (a.3), nor by
    composing and dividing, seeing at once in the quiddity all that can
    be said of it (a.4).  There is no falsity per se in an angel's
    intellect, and none at all in the good angels (a.5).  There is in the
    angels a morning and an evening knowledge (a.6), which, as Augustine
    takes them, are not one and the same (a.7).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum intellectus Angeli quandoque sit in potentia, quandoque
%        in actu.

conclusio(st(i, 58, 1), prop(e, angel, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows)).
conclusio(st(i, 58, 1), prop(e, angelus_beatus, in_potency_to_the_vision_of_the_word)).

ratio(st(i, 58, 1), obj(1),
      [ motus_actus_existentis_in_potentia - prop(a, moved_in_understanding, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows),
        mentes_angelicae_moventur - prop(a, angel, moved_in_understanding) ],
      prop(a, angel, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows)).
ratio(st(i, 58, 1), obj(2),
      [ desiderium_rei_non_habitae - prop(a, desiring_to_look_upon_god, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows),
        in_quem_desiderant_angeli_prospicere - prop(a, angel, desiring_to_look_upon_god) ],
      prop(a, angel, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows)).
ratio(st(i, 58, 1), obj(3),
      [ intelligit_secundum_modum_substantiae - prop(a, having_a_substance_with_some_admixture_of_potency, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows),
        substantia_angeli_potentia_permixta - prop(a, angel, having_a_substance_with_some_admixture_of_potency) ],
      prop(a, angel, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows)).
ratio(st(i, 58, 1), sed_contra,
      [ intellectus_contemplans_in_actu - prop(e, enjoying_contemplation_from_its_creation, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows),
        angeli_ex_quo_creati_contemplatione_perfruuntur - prop(a, angel, enjoying_contemplation_from_its_creation) ],
      prop(e, angel, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows)).
%   As the heavenly bodies have no potency to being not completed by
%   act, so the angels have no intelligible potency not wholly completed
%   by connatural intelligible species.
ratio(st(i, 58, 1), respondeo,
      [ caelestes_intellectus_completi - prop(a, angel, having_its_intelligible_potency_wholly_completed_by_connatural_species),
        nunquam_in_potentia_ante_addiscere - prop(e, having_its_intelligible_potency_wholly_completed_by_connatural_species, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows) ],
      prop(e, angel, sometimes_in_potency_as_before_learning_to_what_it_naturally_knows)).
%   To the knowledge of the Word it is never in potency even as having
%   the habit without considering, for it always actually beholds the
%   Word; beatitude consists in act, not in habit.
ratio(st(i, 58, 1), respondeo(2),
      [ semper_actu_intuetur_verbum - prop(a, angelus_beatus, always_actually_beholding_the_word),
        beatitudo_in_actu - prop(e, always_actually_beholding_the_word, in_potency_to_the_vision_of_the_word) ],
      prop(e, angelus_beatus, in_potency_to_the_vision_of_the_word)).

%   Ad 1: movement is taken there not as the act of the imperfect, but
%   as the act of the perfect, as understanding and sensing are called
%   movements.
solutio(st(i, 58, 1), 1, distinguo(motus_actus_existentis_in_potentia, sensus(de_motu_qui_est_actus_imperfecti), sensus(de_motu_qui_est_actus_perfecti))).
%   Ad 2: the angels' desire excludes not the thing desired but
%   weariness of it; or it is as to new revelations.
solutio(st(i, 58, 1), 2, distinguo(desiderium_rei_non_habitae, sensus(de_desiderio_rei_non_habitae), sensus(de_desiderio_quod_excludit_fastidium))).
%   Ad 3: in the angel's substance there is no potency stripped of act,
%   nor is its intellect so in potency as to be without act.
solutio(st(i, 58, 1), 3, distinguo(intelligit_secundum_modum_substantiae, sensus(si_potentia_esset_denudata_ab_actu), sensus(cum_potentia_non_sit_denudata_ab_actu))).

st_cite(motus_actus_existentis_in_potentia, 'motus enim est actus existentis in potentia, ut dicitur III Physic.; ... ergo mentes angelicae quandoque sunt in potentia', 'for movement is the act of what is in potentiality, as stated in Phys. iii; ... therefore the angelic minds are sometimes in potentiality').
st_cite(mentes_angelicae_moventur, 'sed mentes angelicae intelligendo moventur, ut dicit Dionysius, IV cap. de Div. Nom.', 'but the angelic minds are moved by understanding, as Dionysius says (Div. Nom. iv)').
st_cite(desiderium_rei_non_habitae, 'cum desiderium sit rei non habitae, possibilis tamen haberi, quicumque desiderat aliquid intelligere, est in potentia ad illud', 'since desire is of a thing not possessed but possible to have, whoever desires to know anything is in potentiality thereto').
st_cite(in_quem_desiderant_angeli_prospicere, 'sed I Petri I, dicitur, in quem desiderant Angeli prospicere; ergo intellectus Angeli quandoque est in potentia', 'but it is said (1 Pet. 1:12): On Whom the angels desire to look; therefore the angelic mind is sometimes in potentiality').
st_cite(intelligit_secundum_modum_substantiae, 'in libro de causis dicitur quod intelligentia intelligit secundum modum suae substantiae; ... ergo quandoque intelligit in potentia', 'in the book De Causis it is stated that an intelligence understands according to the mode of its substance; ... therefore it sometimes understands potentially').
st_cite(substantia_angeli_potentia_permixta, 'sed substantia Angeli habet aliquid de potentia permixtum', 'but the angelic intelligence has some admixture of potentiality').
st_cite(intellectus_contemplans_in_actu, 'sed intellectus contemplans non est in potentia, sed in actu; ergo intellectus Angeli non est in potentia', 'now a contemplating intellect is not in potentiality, but in act; therefore the intellect of an angel is not in potentiality').
st_cite(angeli_ex_quo_creati_contemplatione_perfruuntur, 'Augustinus dicit, II super Gen. ad Litt., quod Angeli, ex quo creati sunt, ipsa verbi aeternitate, sancta et pia contemplatione perfruuntur', 'Augustine says (Gen. ad lit. ii) that since the angels were created, in the eternity of the Word, they enjoy holy and devout contemplation').
st_cite(caelestes_intellectus_completi, 'sicut enim corpora superiora, scilicet caelestia, non habent potentiam ad esse, quae non sit completa per actum; ita caelestes intellectus, scilicet Angeli, non habent aliquam intelligibilem potentiam, quae non sit totaliter completa per species intelligibiles connaturales eis', 'for as the higher, namely, the heavenly, bodies have no potentiality to existence, which is not fully actuated, in the same way the heavenly intelligences, the angels, have no intelligible potentiality which is not fully completed by connatural intelligible species').
st_cite(nunquam_in_potentia_ante_addiscere, 'intellectus dupliciter est in potentia, uno modo, sicut ante addiscere vel invenire, idest antequam habeat habitum scientiae; ... primo igitur modo, intellectus Angeli nunquam est in potentia respectu eorum ad quae eius cognitio naturalis se extendere potest', 'the intellect is in potentiality in two ways; first, before learning or discovering, that is, before it has the habit of knowledge; ... in the first way the angel\'s intellect is never in potentiality with regard to the things to which his natural knowledge extends').
st_cite(semper_actu_intuetur_verbum, 'sed ad cognitionem verbi, et eorum quae in verbo videt, nunquam hoc modo est in potentia, quia semper actu intuetur verbum, et ea quae in verbo videt', 'but as to the knowledge of the Word, and of the things he beholds in the Word, he is never in this way in potentiality; because he is always actually beholding the Word, and the things he sees in the Word').
st_cite(beatitudo_in_actu, 'in hac enim visione eorum beatitudo consistit, beatitudo autem non consistit in habitu, sed in actu, ut dicit philosophus, in I Ethic.', 'for the bliss of the angels consists in such vision; and beatitude does not consist in habit, but in act, as the Philosopher says (Ethic. i)').

%   ================================================================
%   a.2  Utrum Angelus possit simul multa intelligere.

conclusio(st(i, 58, 2), prop(a, angel, understanding_many_things_at_once)).
conclusio(st(i, 58, 2), prop(a, angelus_beatus, knowing_all_things_at_once_in_the_word)).

ratio(st(i, 58, 2), obj(1),
      [ contingit_unum_tantum_intelligere - prop(e, an_intellect, understanding_many_things_at_once),
        angelus_intellectus - prop(a, angel, an_intellect) ],
      prop(e, angel, understanding_many_things_at_once)).
ratio(st(i, 58, 2), obj(2),
      [ intellectus_formatur_per_speciem - prop(a, understanding_many_things_at_once, formed_at_once_by_diverse_intelligible_species),
        unum_corpus_non_diversis_figuris - prop(e, angel, formed_at_once_by_diverse_intelligible_species) ],
      prop(e, angel, understanding_many_things_at_once)).
ratio(st(i, 58, 2), obj(3),
      [ intelligere_motus_quidam - prop(a, understanding_many_things_at_once, terminating_one_movement_in_diverse_terms),
        nullus_motus_ad_diversos_terminos - prop(e, angel, terminating_one_movement_in_diverse_terms) ],
      prop(e, angel, understanding_many_things_at_once)).
ratio(st(i, 58, 2), sed_contra,
      [ cuncta_quae_voluerit_simul_comprehendit - prop(a, angel, understanding_many_things_at_once) ],
      prop(a, angel, understanding_many_things_at_once)).
%   Whatever is known by one intelligible species is known as one
%   intelligible, and so at once; by the knowledge in the Word the
%   angels know all by one species, the divine essence.
ratio(st(i, 58, 2), respondeo,
      [ per_verbum_una_specie - prop(a, angelus_beatus, knowing_things_in_the_word_by_one_intelligible_species),
        omnia_simul_cognoscunt - prop(a, knowing_things_in_the_word_by_one_intelligible_species, knowing_all_things_at_once_in_the_word) ],
      prop(a, angelus_beatus, knowing_all_things_at_once_in_the_word)).
%   By innate species they can understand at once all things known by
%   one species, not those known by diverse species.
ratio(st(i, 58, 2), respondeo(2),
      [ per_species_innatas_quae_una_specie - prop(a, angel, knowing_many_things_by_one_innate_species),
        quae_una_specie_simul_cognoscuntur - prop(a, knowing_many_things_by_one_innate_species, understanding_many_things_at_once) ],
      prop(a, angel, understanding_many_things_at_once)).

%   Ad 1 (and ad 3, "sicut ad primum"): to understand many things as one
%   is in a way to understand one thing.
solutio(st(i, 58, 2), 1, distinguo(contingit_unum_tantum_intelligere, sensus(multa_ut_distincta), sensus(multa_ut_unum))).
%   Ad 2: the intellect is formed by the species it has, and so by one
%   species can behold many intelligibles at once, as one body by one
%   figure can be likened to many bodies.
solutio(st(i, 58, 2), 2, distinguo(intellectus_formatur_per_speciem, sensus(multa_ut_distincta), sensus(multa_ut_unum))).
solutio(st(i, 58, 2), 3, distinguo(intelligere_motus_quidam, sensus(multa_ut_distincta), sensus(multa_ut_unum))).

st_cite(contingit_unum_tantum_intelligere, 'dicit enim philosophus, II Topic., quod contingit multa scire, sed unum tantum intelligere', 'for the Philosopher says (Topic. ii) that it may happen that we know many things, but understand only one').
st_cite(angelus_intellectus, '(implicitum:) Angelus est intellectus quidam', '(implicit:) an angel is an intellect').
st_cite(intellectus_formatur_per_speciem, 'nihil intelligitur nisi secundum quod intellectus formatur per speciem intelligibilem, sicut corpus formatur per figuram', 'nothing is understood except the intellect be informed by an intelligible species; just as the body is formed by shape').
st_cite(unum_corpus_non_diversis_figuris, 'sed unum corpus non potest formari diversis figuris; ergo unus intellectus non potest simul intelligere diversa intelligibilia', 'but one body cannot be formed into two shapes; therefore neither can one intellect simultaneously understand various intelligible things').
st_cite(intelligere_motus_quidam, 'intelligere est motus quidam', 'to understand is a kind of movement').
st_cite(nullus_motus_ad_diversos_terminos, 'nullus autem motus terminatur ad diversos terminos; ergo non contingit simul multa intelligere', 'but no movement terminates in various terms; therefore many things cannot be understood altogether').
st_cite(cuncta_quae_voluerit_simul_comprehendit, 'dicit Augustinus, IV Sup. Gen. ad Litt., potentia spiritualis mentis angelicae cuncta quae voluerit, facillime simul comprehendit', 'Augustine says (Gen. ad lit. iv): The spiritual faculty of the angelic mind comprehends most easily at the same time all things that it wills').
st_cite(per_verbum_una_specie, 'quaecumque igitur per unam speciem intelligibilem cognosci possunt, cognoscuntur ut unum intelligibile; et ideo simul cognoscuntur; ... Angeli igitur ea cognitione qua cognoscunt res per verbum, omnia cognoscunt una intelligibili specie, quae est essentia divina', 'consequently, whatever things the intellect can understand under one species, it can understand at the same time; ... so the angels, by the knowledge whereby they know things through the Word, know all things under one intelligible species, which is the Divine essence').
st_cite(omnia_simul_cognoscunt, 'et ideo quantum ad talem cognitionem, omnia simul cognoscunt', 'therefore, as regards such knowledge, they know all things at once').
st_cite(per_species_innatas_quae_una_specie, 'ea vero cognitione qua cognoscunt res per species innatas', 'but by the knowledge wherewith they know things by innate species').
st_cite(quae_una_specie_simul_cognoscuntur, 'omnia illa simul possunt intelligere, quae una specie cognoscuntur; non autem illa quae diversis', 'they can at one time know all things which can be comprised under one species; but not such as are under various species').

%   ================================================================
%   a.3  Utrum Angelus cognoscat discurrendo.

conclusio(st(i, 58, 3), prop(e, angel, knowing_by_discursion)).

ratio(st(i, 58, 3), obj(1),
      [ discursus_unum_per_aliud - prop(a, knowing_one_thing_through_another, knowing_by_discursion),
        cognoscunt_creaturas_per_verbum - prop(a, angel, knowing_one_thing_through_another) ],
      prop(a, angel, knowing_by_discursion)).
ratio(st(i, 58, 3), obj(2),
      [ multo_magis_angelus_syllogizare - if(prop(a, intellectus_hominis, syllogizing_and_knowing_causes_in_effects), prop(a, angel, knowing_by_discursion)),
        intellectus_humanus_syllogizat - prop(a, intellectus_hominis, syllogizing_and_knowing_causes_in_effects) ],
      prop(a, angel, knowing_by_discursion)).
ratio(st(i, 58, 3), obj(3),
      [ experimentalis_cognitio_discursiva - if(prop(a, daemones, knowing_many_things_by_experience), prop(a, angel, knowing_by_discursion)),
        daemones_per_experientiam - prop(a, daemones, knowing_many_things_by_experience) ],
      prop(a, angel, knowing_by_discursion)).
ratio(st(i, 58, 3), sed_contra,
      [ non_congregant_a_sermonibus_diffusis - prop(e, angel, gathering_divine_knowledge_from_diffuse_discourse),
        discurrens_congregat - prop(a, knowing_by_discursion, gathering_divine_knowledge_from_diffuse_discourse) ],
      prop(e, angel, knowing_by_discursion)).
%   As the heavenly bodies have their last perfection at once from
%   their nature, so the angels see at once, in what they first know
%   naturally, all that can be known in it.
ratio(st(i, 58, 3), respondeo,
      [ statim_inspiciunt_omnia - prop(a, angel, seeing_at_once_in_first_principles_all_that_can_be_known_in_them),
        discursus_locum_non_haberet - prop(e, seeing_at_once_in_first_principles_all_that_can_be_known_in_them, knowing_by_discursion) ],
      prop(e, angel, knowing_by_discursion)).
%   Ad 2: angels can syllogize as knowing a syllogism, and see effects in
%   causes and causes in effects, but not so as to acquire unknown truth
%   by syllogizing.
ratio(st(i, 58, 3), ad(2),
      [ syllogizare_tanquam_syllogismum_cognoscentes - prop(a, angel, knowing_syllogisms_without_acquiring_unknown_truth_by_syllogizing) ],
      prop(a, angel, knowing_syllogisms_without_acquiring_unknown_truth_by_syllogizing)).

%   Ad 1: knowledge is discursive when from what is first known one comes
%   to know what was unknown; seeing one thing at once in another, as an
%   image in a mirror, is not discursive; so the angels know things in
%   the Word.
solutio(st(i, 58, 3), 1, distinguo(discursus_unum_per_aliud, sensus(ex_priori_noto_in_cognitionem_posterius_ignoti), sensus(simul_in_uno_inspecto_aliud_sicut_in_speculo))).
solutio(st(i, 58, 3), 2, distinguo(multo_magis_angelus_syllogizare, sensus(tanquam_syllogismum_cognoscentes), sensus(cognitionem_veritatis_ignotae_syllogizando_acquirendo))).
%   Ad 3: experience is ascribed to angels and demons by a likeness, as
%   they know sensible things present, without any discursion.
solutio(st(i, 58, 3), 3, distinguo(daemones_per_experientiam, sensus(per_similitudinem_prout_cognoscunt_sensibilia_praesentia), sensus(ex_multis_memoriis_discurrendo))).

st_cite(discursus_unum_per_aliud, 'discursus enim intellectus attenditur secundum hoc, quod unum per aliud cognoscitur; ... ergo intellectus Angeli cognoscit discurrendo', 'for the discursive movement of the intellect comes from this, that one thing is known through another; ... therefore the intellect of an angel knows by discursive method').
st_cite(cognoscunt_creaturas_per_verbum, 'sed Angeli cognoscunt unum per aliud, cognoscunt enim creaturas per verbum', 'but the angels know one thing through another; for they know creatures through the Word').
st_cite(multo_magis_angelus_syllogizare, 'quidquid potest virtus inferior, potest et virtus superior; ... ergo intellectus Angeli, qui superior est ordine naturae, multo magis hoc potest', 'whatever a lower power can do, the higher can do; ... therefore the intellect of the angel, which is higher in the order of nature, can with greater reason do so').
st_cite(intellectus_humanus_syllogizat, 'sed intellectus humanus potest syllogizare, et in effectibus causas cognoscere, secundum quae discursus attenditur', 'but the human intellect can syllogize, and know causes in effects; all of which is the discursive method').
st_cite(experimentalis_cognitio_discursiva, 'sed experimentalis cognitio est discursiva, ex multis enim memoriis fit unum experimentum, et ex multis experimentis fit unum universale; ... ergo cognitio Angelorum est discursiva', 'but experimental knowledge is discursive: for, one experience comes of many remembrances, and one universal from many experiences; ... therefore an angel\'s knowledge is discursive').
st_cite(daemones_per_experientiam, 'Isidorus dicit quod Daemones per experientiam multa cognoscunt', 'Isidore says that demons learn more things by experience').
st_cite(non_congregant_a_sermonibus_diffusis, 'Dionysius dicit, VII cap. de Div. Nom., quod Angeli non congregant divinam cognitionem a sermonibus diffusis, neque ab aliquo communi ad ista specialia simul aguntur', 'Dionysius says (Div. Nom. vii) that the angels do not acquire Divine knowledge from separate discourses, nor are they led to something particular from something common').
st_cite(discurrens_congregat, '(implicitum:) quod cognoscit discurrendo, cognitionem a sermonibus diffusis congregat', '(implicit:) what knows by discursion gathers its knowledge from separate discourses').
st_cite(statim_inspiciunt_omnia, 'et hoc est in Angelis, quia statim in illis quae primo naturaliter cognoscunt, inspiciunt omnia quaecumque in eis cognosci possunt', 'and this is the case with the angels, because in the truths which they know naturally, they at once behold all things whatsoever that can be known in them').
st_cite(discursus_locum_non_haberet, 'si autem statim in ipsa cognitione principii noti, inspicerent quasi notas omnes conclusiones consequentes, in eis discursus locum non haberet', 'but if from the knowledge of a known principle they were straightway to perceive as known all its consequent conclusions, then there would be no discursive process at all').
st_cite(syllogizare_tanquam_syllogismum_cognoscentes, 'Angeli syllogizare possunt, tanquam syllogismum cognoscentes; et in causis effectus vident, et in effectibus causas, non tamen ita quod cognitionem veritatis ignotae acquirant syllogizando ex causis in causata, et ex causatis in causas', 'the angels can syllogize, in the sense of knowing a syllogism; and they see effects in causes, and causes in effects: yet they do not acquire knowledge of an unknown truth in this way, by syllogizing from causes to effect, or from effect to cause').

%   ================================================================
%   a.4  Utrum Angeli intelligant componendo et dividendo.

conclusio(st(i, 58, 4), prop(e, angel, understanding_by_composing_and_dividing)).
conclusio(st(i, 58, 4), prop(a, angel, understanding_the_composition_and_division_of_enunciations)).

ratio(st(i, 58, 4), obj(1),
      [ ubi_multitudo_ibi_compositio - prop(a, having_a_multitude_of_concepts, understanding_by_composing_and_dividing),
        in_intellectu_angeli_multitudo - prop(a, angel, having_a_multitude_of_concepts) ],
      prop(a, angel, understanding_by_composing_and_dividing)).
ratio(st(i, 58, 4), obj(2),
      [ plus_distat_negatio_ab_affirmatione - if(prop(a, angel, knowing_distant_natures_by_diverse_species), prop(a, angel, understanding_by_composing_and_dividing)),
        naturas_distantes_per_diversas_species - prop(a, angel, knowing_distant_natures_by_diverse_species) ],
      prop(a, angel, understanding_by_composing_and_dividing)).
ratio(st(i, 58, 4), obj(3),
      [ locutio_signum_intellectus - prop(a, uttering_affirmative_and_negative_enunciations, understanding_by_composing_and_dividing),
        angeli_proferunt_enuntiationes - prop(a, angel, uttering_affirmative_and_negative_enunciations) ],
      prop(a, angel, understanding_by_composing_and_dividing)).
ratio(st(i, 58, 4), sed_contra,
      [ simplex_intelligentia_sine_compositione - prop(e, understanding_with_simple_intelligence, understanding_by_composing_and_dividing),
        conspicaci_simplicitate - prop(a, angel, understanding_with_simple_intelligence) ],
      prop(e, angel, understanding_by_composing_and_dividing)).
%   As the reasoning intellect compares conclusion to principle, so the
%   composing intellect compares predicate to subject; an intellect that
%   saw at once in the quiddity of the subject all that can be said of it
%   would never compose and divide; such is the angel's perfect light.
ratio(st(i, 58, 4), respondeo,
      [ lumen_intellectuale_perfectum - prop(a, angel, seeing_at_once_in_the_quiddity_all_that_can_be_said_of_it),
        nunquam_intelligeret_componendo - prop(e, seeing_at_once_in_the_quiddity_all_that_can_be_said_of_it, understanding_by_composing_and_dividing) ],
      prop(e, angel, understanding_by_composing_and_dividing)).
%   Yet the angel understands the composition and division of
%   enunciations, understanding composite things simply.
ratio(st(i, 58, 4), respondeo(2),
      [ intelligit_composita_simpliciter - prop(a, angel, understanding_composite_things_simply),
        compositionem_enuntiationum_intelligit - prop(a, understanding_composite_things_simply, understanding_the_composition_and_division_of_enunciations) ],
      prop(a, angel, understanding_the_composition_and_division_of_enunciations)).
%   Ad 2: as to the ground of knowing, affirmation and negation agree
%   more, for in knowing the truth of the affirmation the falsity of the
%   opposite negation is known.
ratio(st(i, 58, 4), ad(2),
      [ affirmatio_et_negatio_magis_conveniunt - prop(a, angel, knowing_the_falsity_of_the_negation_in_knowing_the_truth_of_the_affirmation) ],
      prop(a, angel, knowing_the_falsity_of_the_negation_in_knowing_the_truth_of_the_affirmation)).

%   Ad 1: not any multitude of concepts causes composition, but only of
%   those of which one is attributed to or removed from another.
solutio(st(i, 58, 4), 1, distinguo(ubi_multitudo_ibi_compositio, sensus(de_multitudine_intellectuum_quorum_unum_attribuitur_alteri), sensus(de_qualibet_multitudine_intellectuum))).
%   Ad 2: negation is more distant from affirmation as to the ground of
%   existing, but agrees with it more as to the ground of knowing.
solutio(st(i, 58, 4), 2, distinguo(plus_distat_negatio_ab_affirmatione, sensus(quantum_ad_rationem_existendi), sensus(quantum_ad_rationem_cognoscendi))).
%   Ad 3: that angels utter enunciations shows that they know
%   composition and division, not that they know by composing and
%   dividing.
solutio(st(i, 58, 4), 3, distinguo(locutio_signum_intellectus, sensus(quod_cognoscunt_compositionem_et_divisionem), sensus(quod_cognoscunt_componendo_et_dividendo))).

st_cite(ubi_multitudo_ibi_compositio, 'ubi enim est multitudo intellectuum, ibi est compositio intellectuum, ut dicitur in III de anima; ... ergo in intellectu Angeli est compositio et divisio', 'for, where there is multiplicity of things understood, there is composition of the same, as is said in De Anima iii; ... therefore in an angel\'s mind there is composition and division').
st_cite(in_intellectu_angeli_multitudo, 'sed in intellectu Angeli est multitudo intellectuum, cum per diversas species diversa intelligat, et non omnia simul', 'but there is a multitude of things understood in the angelic mind; because angels apprehend different things by various species, and not all at one time').
st_cite(plus_distat_negatio_ab_affirmatione, 'plus distat negatio ab affirmatione, quam quaecumque duae naturae oppositae, quia prima distinctio est per affirmationem et negationem; ... ergo oportet quod affirmationem et negationem cognoscat per diversa; et ita videtur quod Angelus intelligat componendo et dividendo', 'negation is far more remote from affirmation than any two opposite natures are; because the first of distinctions is that of affirmation and negation; ... consequently he must know affirmation and negation by diverse species; and so it seems that the angel understands by composing and dividing').
st_cite(naturas_distantes_per_diversas_species, 'sed aliquas naturas distantes Angelus non cognoscit per unum, sed per diversas species, ut ex dictis patet', 'but the angel does not know certain distant natures by one, but by diverse species, as is evident from what was said above').
st_cite(locutio_signum_intellectus, 'locutio est signum intellectus; sed Angeli hominibus loquentes, proferunt affirmativas et negativas enuntiationes, quae sunt signa compositionis et divisionis in intellectu', 'speech is a sign of the intellect; but in speaking to men, angels use affirmative and negative expressions, which are signs of composition and of division in the intellect').
st_cite(angeli_proferunt_enuntiationes, 'ut ex multis locis sacrae Scripturae apparet; ergo videtur quod Angelus intelligat componendo et dividendo', 'as is manifest from many passages of Sacred Scripture; therefore it seems that the angel understands by composing and dividing').
st_cite(simplex_intelligentia_sine_compositione, 'sed simplex intelligentia est sine compositione et divisione, ut dicitur in III de anima; ergo Angelus intelligit sine compositione et divisione', 'but simple intelligence is without composition and division, as is said in De Anima iii; therefore the angel understands without composition or division').
st_cite(conspicaci_simplicitate, 'Dionysius dicit, VII cap. de Div. Nom., quod virtus intellectualis Angelorum resplendet conspicaci divinorum intellectuum simplicitate', 'Dionysius says (Div. Nom. vii) that the intellectual power of the angel shines forth with the clear simplicity of divine concepts').
st_cite(lumen_intellectuale_perfectum, 'unde cum in Angelo sit lumen intellectuale perfectum, cum sit speculum purum et clarissimum, ut dicit Dionysius, IV cap. de Div. Nom.', 'consequently, since there is perfect intellectual light in the angel, for he is a pure and most clear mirror, as Dionysius says (Div. Nom. iv)').
st_cite(nunquam_intelligeret_componendo, 'similiter si intellectus statim in apprehensione quidditatis subiecti, haberet notitiam de omnibus quae possunt attribui subiecto vel removeri ab eo, nunquam intelligeret componendo et dividendo, sed solum intelligendo quod quid est', 'in like manner, if the intellect in apprehending the quiddity of the subject were at once to have knowledge of all that can be attributed to, or removed from, the subject, it would never understand by composing and dividing, but only by understanding the essence').
st_cite(intelligit_composita_simpliciter, 'relinquitur quod Angelus, sicut non intelligit ratiocinando, ita non intelligit componendo et dividendo; ... intelligit enim composita simpliciter, et mobilia immobiliter, et materialia immaterialiter', 'it follows that as the angel does not understand by reasoning, so neither does he by composing and dividing; ... for he understands the composite simply, things movable immovably, and material things immaterially').
st_cite(compositionem_enuntiationum_intelligit, 'nihilominus tamen compositionem et divisionem enuntiationum intelligit, sicut et ratiocinationem syllogismorum', 'nevertheless, he understands the composition and the division of enunciations, just as he apprehends the reasoning of syllogisms').
st_cite(affirmatio_et_negatio_magis_conveniunt, 'diversae quidditates rerum minus differunt, quantum ad rationem existendi, quam affirmatio et negatio; tamen quantum ad rationem cognoscendi, affirmatio et negatio magis conveniunt, quia statim per hoc quod cognoscitur veritas affirmationis, cognoscitur falsitas negationis oppositae', 'diverse quiddities differ less as to their mode of existing than do affirmation and negation; yet, as to the way in which they are known, affirmation and negation have something more in common; because directly the truth of an affirmation is known, the falsehood of the opposite negation is known also').

%   ================================================================
%   a.5  Utrum in intellectu Angeli possit esse falsitas.

conclusio(st(i, 58, 5), prop(e, angel, having_falsity_in_its_intellect_per_se)).
conclusio(st(i, 58, 5), prop(e, daemones, having_falsity_in_its_intellect_per_se)).
conclusio(st(i, 58, 5), prop(e, angeli_boni, having_falsity_or_error_in_their_intellect)).

ratio(st(i, 58, 5), obj(1),
      [ protervitas_ad_falsitatem - prop(a, having_a_wanton_fancy, having_falsity_in_its_intellect_per_se),
        in_daemonibus_phantasia_proterva_falsitas - prop(a, daemones, having_a_wanton_fancy) ],
      prop(a, daemones, having_falsity_in_its_intellect_per_se)).
ratio(st(i, 58, 5), obj(2),
      [ nescientia_causa_falsae_aestimationis - prop(a, having_nescience, having_falsity_in_its_intellect_per_se),
        in_angelis_nescientia - prop(a, angel, having_nescience) ],
      prop(a, angel, having_falsity_in_its_intellect_per_se)).
ratio(st(i, 58, 5), obj(3),
      [ quod_cadit_a_veritate_sapientiae - prop(a, fallen_from_the_truth_of_wisdom_with_depraved_reason, having_falsity_in_its_intellect_per_se),
        dionysius_de_daemonibus - prop(a, daemones, fallen_from_the_truth_of_wisdom_with_depraved_reason) ],
      prop(a, daemones, having_falsity_in_its_intellect_per_se)).
ratio(st(i, 58, 5), sed_contra,
      [ intellectus_semper_verus - prop(e, knowing_only_by_understanding, having_falsity_in_its_intellect_per_se),
        angeli_non_cognoscunt_nisi_intelligendo - prop(a, angel, knowing_only_by_understanding) ],
      prop(e, angel, having_falsity_in_its_intellect_per_se)).
%   The angel understands not by composing and dividing but by knowing
%   what a thing is; the intellect about what a thing is is always true,
%   as the sense about its proper object.
ratio(st(i, 58, 5), respondeo,
      [ intelligendo_quod_quid_est - prop(a, angel, understanding_by_knowing_what_a_thing_is),
        intellectus_circa_quod_quid_est_verus - prop(e, understanding_by_knowing_what_a_thing_is, having_falsity_in_its_intellect_per_se) ],
      prop(e, angel, having_falsity_in_its_intellect_per_se)).
ratio(st(i, 58, 5), respondeo(2),
      [ per_se_non_in_intellectu_alicuius_angeli - prop(e, daemones, having_falsity_in_its_intellect_per_se) ],
      prop(e, daemones, having_falsity_in_its_intellect_per_se)).
%   The good angels, having a right will, judge of what naturally belongs
%   to things only with the divine ordering saved; so in them there can
%   be no falsity or error.
ratio(st(i, 58, 5), respondeo(3),
      [ angeli_boni_salva_ordinatione_divina - prop(a, angeli_boni, judging_with_the_divine_ordering_saved),
        in_eis_non_falsitas - prop(e, judging_with_the_divine_ordering_saved, having_falsity_or_error_in_their_intellect) ],
      prop(e, angeli_boni, having_falsity_or_error_in_their_intellect)).

%   The closing reply: the demons' wantonness is in their not being
%   subject to the divine wisdom; nescience is in the angels as to
%   supernatural things, not natural; the intellect of what a thing is
%   is always true, except by accident, as unduly ordered to some
%   composition or division.
solutio(st(i, 58, 5), 1, distinguo(in_daemonibus_phantasia_proterva_falsitas, sensus(secundum_quod_non_subduntur_divinae_sapientiae), sensus(quasi_falsitas_per_se_in_intellectu))).
solutio(st(i, 58, 5), 2, distinguo(in_angelis_nescientia, sensus(respectu_supernaturalium), sensus(respectu_naturalium_cognoscibilium))).
solutio(st(i, 58, 5), 3, distinguo(quod_cadit_a_veritate_sapientiae, sensus(per_accidens_quantum_ad_supernaturalia), sensus(per_se_circa_quod_quid_est))).

st_cite(protervitas_ad_falsitatem, 'protervitas enim ad falsitatem pertinet; ... ergo videtur quod in Angelorum intellectu possit esse falsitas', 'for perversity appertains to falsehood; ... therefore it seems that falsehood can exist in the intellect of the angels').
st_cite(in_daemonibus_phantasia_proterva_falsitas, 'sed in Daemonibus est phantasia proterva, ut dicit Dionysius, IV cap. de Div. Nom.', 'but, as Dionysius says (Div. Nom. iv), there is a perverted fancy in the demons').
st_cite(nescientia_causa_falsae_aestimationis, 'nescientia est causa falsae aestimationis; ... ergo videtur quod in eis possit esse falsitas', 'nescience is the cause of estimating falsely; ... therefore it seems that there can be falsehood in them').
st_cite(in_angelis_nescientia, 'sed in Angelis potest esse nescientia, ut Dionysius dicit, VI cap. Eccles. Hier.', 'but, as Dionysius says (Eccles. Hier. vi), there can be nescience in the angels').
st_cite(quod_cadit_a_veritate_sapientiae, 'omne quod cadit a veritate sapientiae, et habet rationem depravatam, habet falsitatem vel errorem in suo intellectu', 'everything which falls short of the truth of wisdom, and which has a depraved reason, has falsehood or error in its intellect').
st_cite(dionysius_de_daemonibus, 'sed hoc Dionysius dicit de Daemonibus, VII cap. de Div. Nom.; ergo videtur quod in intellectu Angelorum possit esse falsitas', 'but Dionysius (Div. Nom. vii) affirms this of the demons; therefore it seems that there can be error in the minds of the angels').
st_cite(intellectus_semper_verus, 'philosophus dicit, III de anima, quod intellectus semper verus est; Augustinus etiam dicit, in libro octoginta trium quaest., quod nihil intelligitur nisi verum; ... ergo in Angeli cognitione non potest esse deceptio et falsitas', 'the Philosopher says (De Anima iii) that the intellect is always true; Augustine likewise says (QQ. 83) that nothing but what is true can be the object of intelligence; ... therefore there can be neither deception nor falsehood in the angel\'s knowledge').
st_cite(angeli_non_cognoscunt_nisi_intelligendo, 'sed Angeli non cognoscunt aliquid nisi intelligendo', 'but the angels do not know anything except by understanding').
st_cite(intelligendo_quod_quid_est, 'dictum est enim quod Angelus non intelligit componendo et dividendo, sed intelligendo quod quid est', 'for it has been said that an angel understands not by composing and dividing, but by understanding what a thing is').
st_cite(intellectus_circa_quod_quid_est_verus, 'intellectus autem circa quod quid est semper verus est, sicut et sensus circa proprium obiectum, ut dicitur in III de anima', 'now the intellect is always true as regards what a thing is, just as the sense regarding its proper object, as is said in De Anima iii').
st_cite(per_se_non_in_intellectu_alicuius_angeli, 'sic igitur per se non potest esse falsitas aut error aut deceptio in intellectu alicuius Angeli; sed per accidens contingit; ... daemones vero, per voluntatem perversam subducentes intellectum a divina sapientia, ... in his quae naturaliter ad rem pertinent, non decipiuntur; sed decipi possunt quantum ad ea quae supernaturalia sunt', 'so, then, of itself, there can be no falsehood, error, or deception in the mind of any angel; yet it does so happen accidentally; ... but the demons, by subordinating their intellect to their perverse will from the Divine wisdom, ... are not deceived as to the natural properties of a thing; but they can be misled with regard to supernatural matters').
st_cite(angeli_boni_salva_ordinatione_divina, 'Angeli igitur boni, habentes rectam voluntatem, per cognitionem quidditatis rei non iudicant de his quae naturaliter ad rem pertinent, nisi salva ordinatione divina', 'consequently the good angels, having a right will, from their knowledge of the nature of a thing, do not pass judgment as to the natural properties of that thing, save under the Divine ordinance').
st_cite(in_eis_non_falsitas, 'unde in eis non potest esse falsitas aut error', 'hence there can be no error or falsehood in them').

%   ================================================================
%   a.6  Utrum in Angelis sit cognitio matutina et vespertina.

conclusio(st(i, 58, 6), prop(a, angel, having_a_morning_and_an_evening_knowledge)).

ratio(st(i, 58, 6), obj(1),
      [ vespere_et_mane_admixtionem_tenebrarum - prop(a, having_a_morning_and_an_evening_knowledge, having_knowledge_mixed_with_darkness),
        in_cognitione_angeli_non_tenebrositas - prop(e, angel, having_knowledge_mixed_with_darkness) ],
      prop(e, angel, having_a_morning_and_an_evening_knowledge)).
ratio(st(i, 58, 6), obj(2),
      [ inter_vespere_et_mane_nox - if(prop(a, angel, having_a_morning_and_an_evening_knowledge), prop(a, angel, having_a_night_knowledge)),
        non_nocturna_cognitio - prop(e, angel, having_a_night_knowledge) ],
      prop(o, angel, having_a_morning_and_an_evening_knowledge)).
ratio(st(i, 58, 6), obj(3),
      [ triplex_esse_rerum - prop(a, having_a_morning_and_an_evening_knowledge, having_a_third_knowledge_for_the_being_of_things_in_the_angelic_mind),
        si_ponatur_matutina_et_vespertina - prop(a, angel, having_a_morning_and_an_evening_knowledge) ],
      prop(a, angel, having_a_third_knowledge_for_the_being_of_things_in_the_angelic_mind)).
ratio(st(i, 58, 6), sed_contra,
      [ augustinus_distinguit_matutinam_et_vespertinam - prop(a, angel, having_a_morning_and_an_evening_knowledge) ],
      prop(a, angel, having_a_morning_and_an_evening_knowledge)).
%   As morning begins the day and evening ends it, the knowledge of the
%   primordial being of things in the Word is called morning, that of
%   their being in their own nature evening; the angels have both.
ratio(st(i, 58, 6), respondeo,
      [ cognitio_esse_in_verbo_et_in_natura - prop(a, angel, knowing_things_both_in_the_word_and_in_their_own_nature),
        matutina_in_verbo_vespertina_in_natura - prop(a, knowing_things_both_in_the_word_and_in_their_own_nature, having_a_morning_and_an_evening_knowledge) ],
      prop(a, angel, having_a_morning_and_an_evening_knowledge)).
%   Ad 2: the good angels, knowing the creature, are not fixed in it,
%   which would be to grow dark and become night, but refer it to the
%   praise of God.
ratio(st(i, 58, 6), ad(2),
      [ referunt_ad_laudem_dei - prop(a, angeli_boni, referring_their_knowledge_of_creatures_to_the_praise_of_god) ],
      prop(a, angeli_boni, referring_their_knowledge_of_creatures_to_the_praise_of_god)).
%   Ad 3: the angels too are creatures; so the being of things in the
%   angelic mind falls under evening knowledge.
ratio(st(i, 58, 6), ad(3),
      [ angeli_creaturae_sunt - prop(e, angel, having_a_third_knowledge_for_the_being_of_things_in_the_angelic_mind) ],
      prop(e, angel, having_a_third_knowledge_for_the_being_of_things_in_the_angelic_mind)).

%   Ad 1: evening and morning are taken not by likeness to the mingling
%   of darkness, but to beginning and end.
solutio(st(i, 58, 6), 1, distinguo(vespere_et_mane_admixtionem_tenebrarum, sensus(secundum_similitudinem_admixtionis_tenebrarum), sensus(secundum_similitudinem_principii_et_termini))).
solutio(st(i, 58, 6), 2, nego(inter_vespere_et_mane_nox)).
%   Ad 3: the threefold being of things is granted, but the being of
%   things in the angelic mind is the being of a creature, and so falls
%   under evening knowledge.
solutio(st(i, 58, 6), 3, distinguo(triplex_esse_rerum, sensus(si_esse_in_intelligentia_angelica_non_esset_esse_creaturae), sensus(cum_angeli_ipsi_creaturae_sint))).

st_cite(vespere_et_mane_admixtionem_tenebrarum, 'vespere enim et mane admixtionem tenebrarum habent; ... ergo cognitio Angeli non debet dici matutina vel vespertina', 'for evening and morning have an admixture of darkness; ... therefore the angelic knowledge ought not to be termed morning and evening knowledge').
st_cite(in_cognitione_angeli_non_tenebrositas, 'sed in cognitione Angeli non est aliqua tenebrositas; cum non sit ibi error vel falsitas', 'but there is no darkness in the angel\'s knowledge; since there is no error nor falsehood therein').
st_cite(inter_vespere_et_mane_nox, 'inter vespere et mane cadit nox; et inter mane et vespere cadit meridies; si igitur in Angelis cadit cognitio matutina et vespertina, pari ratione videtur quod in eis debeat esse meridiana et nocturna cognitio', 'between evening and morning the night intervenes; while noonday falls between morning and evening; consequently, if there be a morning and an evening knowledge in the angels, for the same reason it appears that there ought to be a noonday and a night knowledge').
st_cite(non_nocturna_cognitio, '(implicitum:) in Angelis non est nocturna cognitio', '(implicit:) there is no night knowledge in the angels').
st_cite(triplex_esse_rerum, 'cognitio distinguitur secundum differentiam cognitorum; ... triplex autem est esse rerum, scilicet in verbo, in propria natura, et in intelligentia angelica, ut Augustinus dicit, II super Gen. ad Litt.; ... debet etiam in eis poni tertia cognitio, propter esse rerum in intelligentia angelica', 'knowledge is diversified according to the difference of the objects known; ... now there is a threefold existence of things: to wit, in the Word, in their own natures, and in the angelic knowledge, as Augustine observes (Gen. ad lit. ii); ... there ought to be a third kind of knowledge in them, on account of the existence of things in the angelic mind').
st_cite(si_ponatur_matutina_et_vespertina, 'ergo, si ponatur cognitio matutina in Angelis et vespertina, propter esse rerum in verbo et in propria natura', 'if, therefore, a morning and an evening knowledge be admitted in the angels, because of the existence of things in the Word, and in their own nature').
st_cite(augustinus_distinguit_matutinam_et_vespertinam, 'Augustinus, IV super Gen. ad Litt., et XI de Civ. Dei, distinguit cognitionem Angelorum per matutinam et vespertinam', 'Augustine (Gen. ad lit. iv; De Civ. Dei xi) divides the knowledge of the angels into morning and evening knowledge').
st_cite(cognitio_esse_in_verbo_et_in_natura, 'cognitio ipsius primordialis esse rerum, dicitur cognitio matutina, et haec est secundum quod res sunt in verbo; cognitio autem ipsius esse rei creatae secundum quod in propria natura consistit, dicitur cognitio vespertina', 'the knowledge of the primordial being of things is called morning knowledge; and this is according as things exist in the Word; but the knowledge of the very being of the thing created, as it stands in its own nature, is termed evening knowledge').
st_cite(matutina_in_verbo_vespertina_in_natura, 'sicut autem in die consueto mane est principium diei, vespere autem terminus, ... nam esse rerum fluit a verbo sicut a quodam primordiali principio, et hic effluxus terminatur ad esse rerum quod in propria natura habent', 'now, just as in the ordinary day, morning is the beginning, and evening the close of day, ... because the being of things flows from the Word, as from a kind of primordial principle; and this flow terminates in the being which they have in themselves').
st_cite(referunt_ad_laudem_dei, 'Angeli autem boni, cognoscentes creaturam, non in ea figuntur, quod esset tenebrescere et noctem fieri; sed hoc ipsum referunt ad laudem Dei, in quo sicut in principio omnia cognoscunt; et ideo post vesperam non ponitur nox, sed mane', 'but the good angels, while knowing the creature, do not adhere to it, for that would be to turn to darkness and to night; but they refer this back to the praise of God, in Whom, as in their principle, they know all things; consequently after evening there is no night, but morning').
st_cite(angeli_creaturae_sunt, 'etiam ipsi Angeli creaturae sunt; unde esse rerum in intelligentia angelica comprehenditur sub vespertina cognitione, sicut et esse rerum in propria natura', 'the angels themselves are also creatures; accordingly the existence of things in the angelic knowledge is comprised under evening knowledge, as also the existence of things in their own nature').

%   ================================================================
%   a.7  Utrum sit una cognitio matutina et vespertina.

conclusio(st(i, 58, 7), prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).

ratio(st(i, 58, 7), obj(1),
      [ factum_est_vespere_et_mane_dies_unus - prop(a, called_one_day, one_and_the_same_knowledge),
        per_diem_cognitio_angelica - prop(a, cognitio_matutina_et_vespertina, called_one_day) ],
      prop(a, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).
ratio(st(i, 58, 7), obj(2),
      [ impossibile_unam_potentiam_duas_operationes - if(prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge), prop(e, cognitio_matutina_et_vespertina, able_to_be_in_an_angel_at_the_same_time)),
        angelus_semper_in_actu_matutinae_et_vespertinae - prop(a, cognitio_matutina_et_vespertina, able_to_be_in_an_angel_at_the_same_time) ],
      prop(a, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).
ratio(st(i, 58, 7), obj(3),
      [ evacuabitur_quod_ex_parte_est - if(prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge), prop(e, cognitio_matutina_et_vespertina, able_to_be_in_an_angel_at_the_same_time)),
        vespertina_simul_cum_matutina - prop(a, cognitio_matutina_et_vespertina, able_to_be_in_an_angel_at_the_same_time) ],
      prop(a, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).
ratio(st(i, 58, 7), sed_contra,
      [ multum_interest_inter_cognitionem - prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge) ],
      prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).
%   If evening knowledge is that by which the angels know the being of
%   things in their own nature through innate forms, as Augustine seems
%   to take it, it is other than the morning knowledge, which is through
%   the Word.
ratio(st(i, 58, 7), respondeo,
      [ per_duplex_medium - prop(a, cognitio_matutina_et_vespertina, knowledge_through_diverse_media_innate_forms_and_the_word),
        sic_alia_est_vespertina_et_matutina - prop(e, knowledge_through_diverse_media_innate_forms_and_the_word, one_and_the_same_knowledge) ],
      prop(e, cognitio_matutina_et_vespertina, one_and_the_same_knowledge)).
%   Ad 2: two operations of one power can be together when one is
%   referred to the other; the evening knowledge is referred to the
%   morning.
ratio(st(i, 58, 7), ad(2),
      [ vespertina_refertur_ad_matutinam - prop(a, cognitio_matutina_et_vespertina, such_that_one_is_referred_to_the_other) ],
      prop(a, cognitio_matutina_et_vespertina, such_that_one_is_referred_to_the_other)).
%   Ad 3: the imperfection of evening knowledge is not opposed to the
%   perfection of morning knowledge; a thing can be known by two media,
%   one more perfect than the other.
ratio(st(i, 58, 7), ad(3),
      [ imperfectio_vespertinae_non_opponitur - prop(e, cognitio_matutina_et_vespertina, opposed_as_imperfect_to_perfect) ],
      prop(e, cognitio_matutina_et_vespertina, opposed_as_imperfect_to_perfect)).

%   Ad 1: the unity of the day is taken by the unity of the thing known,
%   which can be known by diverse knowledges.
solutio(st(i, 58, 7), 1, distinguo(factum_est_vespere_et_mane_dies_unus, sensus(secundum_unitatem_rei_cognitae), sensus(secundum_unitatem_cognitionis))).
solutio(st(i, 58, 7), 2, nego(impossibile_unam_potentiam_duas_operationes)).
%   Ad 3: when the perfect comes, the imperfect opposed to it is done
%   away; but the imperfection of evening knowledge is not opposed to the
%   perfection of morning knowledge.
solutio(st(i, 58, 7), 3, distinguo(evacuabitur_quod_ex_parte_est, sensus(de_imperfecto_quod_perfecto_opponitur), sensus(de_imperfecto_quod_perfecto_non_opponitur))).

st_cite(factum_est_vespere_et_mane_dies_unus, 'dicitur enim Gen. I, factum est vespere et mane dies unus; ... ergo una et eadem est cognitio in Angelis matutina et vespertina', 'for it is said (Gn. 1:5): There was evening and morning, one day; ... therefore the morning and evening knowledge in the angels is one and the same').
st_cite(per_diem_cognitio_angelica, 'sed per diem intelligitur cognitio angelica, ut Augustinus dicit', 'but by the expression day the angelic knowledge is to be understood, as Augustine says').
st_cite(impossibile_unam_potentiam_duas_operationes, 'impossibile est unam potentiam simul duas operationes habere; ... ergo, si cognitio vespertina esset alia a matutina, nullo modo Angelus posset esse in actu cognitionis vespertinae', 'it is impossible for one faculty to have two operations at the same time; ... therefore, if the morning and evening knowledge were different, the angel could nowise exercise his evening knowledge').
st_cite(angelus_semper_in_actu_matutinae_et_vespertinae, 'sed Angeli semper sunt in actu cognitionis matutinae, quia semper vident Deum et res in Deo, secundum illud Matth. XVIII, Angeli eorum semper vident faciem patris mei; ... (implicitum:) et cognitione vespertina etiam utuntur', 'but the angels are always exercising their morning knowledge; because they always behold God and things in God, according to Mat. 18:10; ... (implicit:) and they also exercise their evening knowledge').
st_cite(evacuabitur_quod_ex_parte_est, 'apostolus dicit, I Cor. XIII, cum venerit quod perfectum est, evacuabitur quod ex parte est; sed si cognitio vespertina sit alia a matutina, comparatur ad ipsam sicut imperfectum ad perfectum; ergo non poterit simul vespertina cognitio esse cum matutina', 'the Apostle says (1 Cor. 13:10): When that which is perfect is come, then that which is in part shall be done away; but, if the evening knowledge be different from the morning, it is compared to it as the less perfect to the perfect; therefore the evening knowledge cannot exist together with the morning knowledge').
st_cite(vespertina_simul_cum_matutina, '(implicitum:) cognitio vespertina simul est in Angelis cum matutina', '(implicit:) the evening knowledge exists in the angels together with the morning knowledge').
st_cite(multum_interest_inter_cognitionem, 'dicit Augustinus, IV super Gen. ad Litt., quod multum interest inter cognitionem rei cuiuscumque in verbo Dei, et cognitionem eius in natura eius, ut illud merito pertineat ad diem, hoc ad vesperam', 'Augustine says (Gen. ad lit. iv): There is a vast difference between knowing anything as it is in the Word of God, and as it is in its own nature; so that the former belongs to the day, and the latter to the evening').
st_cite(per_duplex_medium, 'quod quidem per duplex medium cognoscunt, scilicet per species innatas, et per rationes rerum in verbo existentes', 'and they know this by a twofold medium, namely, by innate ideas, and by the forms of things existing in the Word').
st_cite(sic_alia_est_vespertina_et_matutina, 'si vero cognitio vespertina dicatur secundum quod Angeli cognoscunt esse rerum quod habent in propria natura, per formas innatas; sic alia est cognitio vespertina et matutina; et ita videtur intelligere Augustinus, cum unam ponat imperfectam respectu alterius', 'but if evening knowledge be taken in so far as through the innate ideas they know the being which things have in their own natures, then the evening knowledge differs from the morning; and thus Augustine seems to understand it, since he assigns one as imperfect in comparison with the other').
st_cite(vespertina_refertur_ad_matutinam, 'duae operationes possunt simul esse unius potentiae, quarum una ad aliam refertur; ... cognitio autem vespertina in Angelis refertur ad matutinam, ut Augustinus dicit; unde nihil prohibet utramque simul esse in Angelis', 'two operations of the same faculty, one of which is referred to the other, can exist together; ... but the evening knowledge is referred to the morning knowledge in the angels, as Augustine states; hence nothing hinders both from being at the same time in the angels').
st_cite(imperfectio_vespertinae_non_opponitur, 'sed imperfectio vespertinae cognitionis non opponitur perfectioni matutinae; quod enim cognoscatur aliquid in seipso, non est oppositum ei quod cognoscatur in sua causa; ... et similiter eadem res potest sciri ab Angelo per verbum increatum, et per speciem innatam', 'but the imperfection of the evening knowledge is not opposed to the perfection of the morning knowledge; for that a thing be known in itself is not opposite to its being known in its cause; ... and in like manner the same thing can be known by the angel through the uncreated Word, and through an innate species').
