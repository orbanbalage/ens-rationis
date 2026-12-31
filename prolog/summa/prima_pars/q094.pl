/*  summa/prima_pars/q094.pl -- I q.94, the state of the first man as to
    his intellect.

    De statu et conditione primi hominis quantum ad intellectum: the
    first man did not see God through His essence in the common state
    of that life, though he knew Him more clearly than we do (a.1); his
    soul could not see the angels through their essence (a.2); he knew
    all things in which man is naturally instructed (a.3); and in the
    state of innocence man could not be deceived (a.4).  Texts are in
    summa/data/prima_pars/q094.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum primus homo per essentiam Deum viderit.

%   St Thomas limits the conclusion to "the common state of that life",
%   leaving open a vision in rapture when God cast a deep sleep upon
%   Adam; the predicate carries that limit.
conclusio(st(i, 94, 1), prop(e, primus_homo, seeing_god_through_his_essence_in_the_common_state_of_that_life)).
conclusio(st(i, 94, 1), prop(a, primus_homo, knowing_god_more_clearly_than_we_know_him_now)).

ratio(st(i, 94, 1), obj(1),
      [ primus_homo_beatam_habuit_vitam - prop(a, primus_homo, blessed_in_paradise),
        beatitudo_hominis_in_visione_divinae_essentiae_consistit - prop(a, blessed_in_paradise, seeing_god_through_his_essence_in_the_common_state_of_that_life) ],
      prop(a, primus_homo, seeing_god_through_his_essence_in_the_common_state_of_that_life)).
ratio(st(i, 94, 1), obj(2),
      [ primo_homini_non_aberat_quidquam_quod_bona_voluntas_adipisceretur - prop(a, primus_homo, lacking_nothing_his_good_will_might_obtain),
        nihil_melius_bona_voluntas_adipisci_potest - prop(a, lacking_nothing_his_good_will_might_obtain, seeing_god_through_his_essence_in_the_common_state_of_that_life) ],
      prop(a, primus_homo, seeing_god_through_his_essence_in_the_common_state_of_that_life)).
ratio(st(i, 94, 1), obj(3),
      [ visio_per_essentiam_est_sine_medio_et_sine_aenigmate - prop(a, seeing_god_without_a_medium_and_without_an_enigma, seeing_god_through_his_essence_in_the_common_state_of_that_life),
        homo_in_statu_innocentiae_vidit_deum_sine_medio - prop(a, primus_homo, seeing_god_without_a_medium_and_without_an_enigma) ],
      prop(a, primus_homo, seeing_god_through_his_essence_in_the_common_state_of_that_life)).
ratio(st(i, 94, 1), sed_contra,
      [ maxime_spirituale_est_videre_deum_per_essentiam - prop(a, seeing_god_through_his_essence_in_the_common_state_of_that_life, having_what_is_most_spiritual),
        non_prius_quod_spirituale_est_sed_quod_animale - prop(e, primus_homo, having_what_is_most_spiritual) ],
      prop(e, primus_homo, seeing_god_through_his_essence_in_the_common_state_of_that_life)).
%   No one who sees the essence of God can willingly turn from Him,
%   which is to sin, as no man can turn from beatitude; but Adam
%   sinned.
ratio(st(i, 94, 1), respondeo(1),
      [ omnes_videntes_deum_per_essentiam_peccare_non_possunt - prop(a, seeing_god_through_his_essence_in_the_common_state_of_that_life, unable_to_sin),
        adam_peccavit - prop(e, primus_homo, unable_to_sin) ],
      prop(e, primus_homo, seeing_god_through_his_essence_in_the_common_state_of_that_life)).
%   God is seen more clearly through intelligible effects than through
%   sensible ones; man now is hindered from considering them by being
%   occupied with sensible things, but the first man, made right, was
%   not hindered by exterior things from contemplating them.
ratio(st(i, 94, 1), respondeo(2),
      [ homo_primus_non_impediebatur_per_res_exteriores - prop(a, primus_homo, unhindered_by_exterior_things_from_contemplating_the_intelligible_effects_of_god),
        per_intelligibiles_effectus_deum_clarius_cognoscebat - prop(a, unhindered_by_exterior_things_from_contemplating_the_intelligible_effects_of_god, knowing_god_more_clearly_than_we_know_him_now) ],
      prop(a, primus_homo, knowing_god_more_clearly_than_we_know_him_now)).

solutio(st(i, 94, 1), 1, distinguo(primus_homo_beatam_habuit_vitam, sensus(beatus_secundum_quendam_modum_per_integritatem_naturalem), sensus(beatus_perfecta_beatitudine_quae_in_visione_divinae_essentiae_consistit))).
solutio(st(i, 94, 1), 2, distinguo(nihil_melius_bona_voluntas_adipisci_potest, sensus(de_bona_voluntate_quantum_ad_id_quod_ei_promittebatur_pro_praemio), sensus(de_voluntate_ordinata_in_statu_meriti))).
solutio(st(i, 94, 1), 3, distinguo(homo_in_statu_innocentiae_vidit_deum_sine_medio, sensus(sine_medio_demonstrationis_et_sine_obscuritate_ex_peccato), sensus(sine_medio_in_quo_videtur_et_sine_obscuritate_creaturae))).

st_cite(primus_homo_beatam_habuit_vitam, 'sed primus homo, in Paradiso conversans, beatam et omnium divitem habuit vitam, ut Damascenus dicit in II libro', 'but the first man, "while established in paradise, led a life of happiness in the enjoyment of all things," as Damascene says (De Fide Orth. ii, 11)').
st_cite(beatitudo_hominis_in_visione_divinae_essentiae_consistit, 'beatitudo enim hominis in visione divinae essentiae consistit', 'for man''s happiness consists in the vision of the Divine Essence').
st_cite(primo_homini_non_aberat_quidquam_quod_bona_voluntas_adipisceretur, 'Augustinus dicit, XIV de Civ. Dei, quod primo homini non aberat quidquam quod bona voluntas adipisceretur', 'Augustine says (De Civ. Dei xiv, loc. cit.) that "the first man lacked nothing which his good-will might obtain."').
st_cite(nihil_melius_bona_voluntas_adipisci_potest, 'sed nihil melius bona voluntas adipisci potest quam divinae essentiae visionem', 'but our good-will can obtain nothing better than the vision of the Divine Essence').
st_cite(visio_per_essentiam_est_sine_medio_et_sine_aenigmate, 'visio Dei per essentiam est qua videtur Deus sine medio et sine aenigmate', 'the vision of God is His Essence is whereby God is seen without a medium or enigma').
st_cite(homo_in_statu_innocentiae_vidit_deum_sine_medio, 'sed homo in statu innocentiae vidit Deum sine medio; ut Magister dicit in I distinctione IV libri Sent. Vidit etiam sine aenigmate', 'but man in the state of innocence "saw God immediately," as the Master of the Sentences asserts (Sent. iv, D, i). He also saw without an enigma').
st_cite(maxime_spirituale_est_videre_deum_per_essentiam, 'sed maxime spirituale est videre Deum per essentiam', 'but to see God through His Essence is most spiritual').
st_cite(non_prius_quod_spirituale_est_sed_quod_animale, 'apostolus dicit, I ad Cor. XV, quod non prius quod spirituale est, sed quod animale', 'the Apostle says (1 Cor. 15:46): "That was not first which is spiritual, but that which is natural."').
st_cite(omnes_videntes_deum_per_essentiam_peccare_non_possunt, 'unde nullus videns Deum per essentiam, potest voluntate averti a Deo, quod est peccare. Et propter hoc, omnes videntes Deum per essentiam, sic in amore Dei stabiliuntur, quod in aeternum peccare non possunt', 'wherefore no one who sees the Essence of God can willingly turn away from God, which means to sin. Hence all who see God through His Essence are so firmly established in the love of God, that for eternity they can never sin').
st_cite(adam_peccavit, 'cum ergo Adam peccaverit, manifestum est quod Deum per essentiam non videbat', 'therefore, as Adam did sin, it is clear that he did not see God through His Essence').
st_cite(homo_primus_non_impediebatur_per_res_exteriores, 'unde homo primus non impediebatur per res exteriores a clara et firma contemplatione intelligibilium effectuum', 'wherefore the first man was not impeded by exterior things from a clear and steady contemplation of the intelligible effects').
st_cite(per_intelligibiles_effectus_deum_clarius_cognoscebat, 'sic igitur per huiusmodi intelligibiles effectus Dei, Deum clarius cognoscebat quam modo cognoscamus', 'therefore, through these intelligible effects of God, man knew God then more clearly than we know Him now').

%   ================================================================
%   a.2  Utrum Adam in statu innocentiae Angelos per essentiam viderit.

conclusio(st(i, 94, 2), prop(e, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).
conclusio(st(i, 94, 2), prop(a, anima_primi_hominis, having_a_more_excellent_knowledge_of_the_angels_than_we)).

ratio(st(i, 94, 2), obj(1),
      [ beatorum_angelorum_spiritibus_interesse - prop(a, anima_primi_hominis, having_the_company_of_the_angels_by_loftiness_of_vision),
        implicitum_qui_angelis_interest_eos_per_essentiam_videt - prop(a, having_the_company_of_the_angels_by_loftiness_of_vision, able_to_see_the_angels_through_their_essence) ],
      prop(a, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).
ratio(st(i, 94, 2), obj(2),
      [ anima_primi_hominis_non_aggravabatur_a_corpore - prop(e, anima_primi_hominis, weighed_down_by_a_corruptible_body),
        ergo_poterat_videre_substantias_separatas - if(prop(e, anima_primi_hominis, weighed_down_by_a_corruptible_body), prop(a, anima_primi_hominis, able_to_see_the_angels_through_their_essence)) ],
      prop(a, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).
ratio(st(i, 94, 2), obj(3),
      [ una_substantia_separata_cognoscit_aliam_cognoscendo_seipsam - prop(a, knowing_itself, able_to_see_the_angels_through_their_essence),
        anima_primi_hominis_cognoscebat_seipsam - prop(a, anima_primi_hominis, knowing_itself) ],
      prop(a, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).
ratio(st(i, 94, 2), sed_contra,
      [ anima_adae_fuit_eiusdem_naturae_cum_animabus_nostris - prop(a, anima_primi_hominis, of_the_same_nature_as_our_souls),
        animae_nostrae_non_possunt_nunc_intelligere_substantias_separatas - prop(e, of_the_same_nature_as_our_souls, able_to_see_the_angels_through_their_essence) ],
      prop(e, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).
%   The soul of the first man, adapted like ours to perfect and govern
%   the body in animal life, understood by turning to phantasms; and
%   that mode of knowing, by which the soul knows itself, does not
%   suffice to lead it to the knowledge of an angel, who does not
%   understand by turning to phantasms.
ratio(st(i, 94, 2), respondeo(1),
      [ hic_modus_intelligendi_animae_primi_hominis_competebat - prop(a, anima_primi_hominis, understanding_by_turning_to_phantasms),
        praedictus_modus_cognoscendi_non_ducit_in_angeli_cognitionem - prop(e, understanding_by_turning_to_phantasms, able_to_see_the_angels_through_their_essence) ],
      prop(e, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).
ratio(st(i, 94, 2), respondeo(2),
      [ eius_cognitio_erat_magis_certa_et_fixa - prop(a, anima_primi_hominis, having_a_more_certain_and_fixed_knowledge_of_intelligible_things_within),
        excellentiorem_modum_cognitionis_habebat_de_angelis - prop(a, having_a_more_certain_and_fixed_knowledge_of_intelligible_things_within, having_a_more_excellent_knowledge_of_the_angels_than_we) ],
      prop(a, anima_primi_hominis, having_a_more_excellent_knowledge_of_the_angels_than_we)).
%   Ad 2: the soul of the first man fell short not because the body
%   weighed it down, but because its connatural object fell short of
%   the excellence of separate substances.
ratio(st(i, 94, 2), ad(2),
      [ obiectum_ei_connaturale_erat_deficiens - prop(a, anima_primi_hominis, having_a_connatural_object_falling_short_of_separate_substances),
        implicitum_cuius_obiectum_deficit_non_videt_substantias_separatas - prop(e, having_a_connatural_object_falling_short_of_separate_substances, able_to_see_the_angels_through_their_essence) ],
      prop(e, anima_primi_hominis, able_to_see_the_angels_through_their_essence)).

solutio(st(i, 94, 2), 1, distinguo(beatorum_angelorum_spiritibus_interesse, sensus(propter_eminentiam_cognitionis_de_angelis), sensus(per_visionem_essentiae_angelorum))).
solutio(st(i, 94, 2), 2, nego(ergo_poterat_videre_substantias_separatas)).
solutio(st(i, 94, 2), 3, distinguo(una_substantia_separata_cognoscit_aliam_cognoscendo_seipsam, sensus(de_substantia_separata_quae_cognoscit_aliam_per_modum_sui_ipsius), sensus(de_anima_quae_intelligit_per_conversionem_ad_phantasmata))).

st_cite(beatorum_angelorum_spiritibus_interesse, 'in Paradiso quippe assueverat homo verbis Dei perfrui, beatorum Angelorum spiritibus cordis munditia et celsitudine visionis interesse', '"in paradise man was accustomed to enjoy the words of God; and by purity of heart and loftiness of vision to have the company of the good angels."').
st_cite(implicitum_qui_angelis_interest_eos_per_essentiam_videt, '(implicitum:) qui celsitudine visionis Angelorum spiritibus interest, eos per essentiam videt', '(implicit:) whoever has the company of the angels by loftiness of vision sees them through their essence').
st_cite(anima_primi_hominis_non_aggravabatur_a_corpore, 'sed anima primi hominis non aggravabatur a corpore, cum non esset corruptibile', 'but the body of the first man was not a load upon his soul; for the latter was not corruptible').
st_cite(ergo_poterat_videre_substantias_separatas, 'anima in statu praesenti impeditur a cognitione substantiarum separatarum, ex hoc quod est unita corpori corruptibili ... Ergo poterat videre substantias separatas', 'the soul in the present state is impeded from the knowledge of separate substances by union with a corruptible body ... Therefore he was able to see separate substances').
st_cite(una_substantia_separata_cognoscit_aliam_cognoscendo_seipsam, 'una substantia separata cognoscit aliam cognoscendo seipsam, ut dicitur in libro de causis', 'one separate substance knows another separate substance, by knowing itself (De Causis xiii)').
st_cite(anima_primi_hominis_cognoscebat_seipsam, 'sed anima primi hominis cognoscebat seipsam', 'but the soul of the first man knew itself').
st_cite(anima_adae_fuit_eiusdem_naturae_cum_animabus_nostris, 'anima Adae fuit eiusdem naturae cum animabus nostris', 'the soul of Adam was of the same nature as ours').
st_cite(animae_nostrae_non_possunt_nunc_intelligere_substantias_separatas, 'sed animae nostrae non possunt nunc intelligere substantias separatas', 'but our souls cannot now understand separate substances').
st_cite(hic_modus_intelligendi_animae_primi_hominis_competebat, 'competit animae nostrae talis modus intelligendi, qui est per conversionem ad phantasmata. Unde et hic modus intelligendi etiam animae primi hominis competebat', 'it is fitting that it should have that mode of understanding which is by turning to phantasms. Wherefore this mode of understanding was becoming to the soul of the first man also').
st_cite(praedictus_modus_cognoscendi_non_ducit_in_angeli_cognitionem, 'cum Angelus non intelligat per conversionem ad phantasmata, sed longe eminentiori modo ... praedictus modus cognoscendi, quo anima cognoscit seipsam, non sufficienter ducit in Angeli cognitionem', 'since the angel does not understand by turning to phantasms, but by a far more excellent process ... the above-mentioned mode of knowledge, by which the soul knows itself, is not sufficient to lead it to the knowledge of an angel').
st_cite(eius_cognitio_erat_magis_certa_et_fixa, 'quia eius cognitio erat magis certa et fixa circa interiora intelligibilia, quam cognitio nostra', 'because his knowledge of intelligible things within him was more certain and fixed than our knowledge').
st_cite(excellentiorem_modum_cognitionis_habebat_de_angelis, 'sed tamen excellentiorem modum cognitionis habebat de eis, quam nos habeamus', 'nevertheless he had a more excellent mode of knowledge regarding the angels than we possess').
st_cite(obiectum_ei_connaturale_erat_deficiens, 'sed ex hoc quod obiectum ei connaturale erat deficiens ab excellentia substantiarum separatarum', 'but to the fact that its connatural object fell short of the excellence of separate substances').
st_cite(implicitum_cuius_obiectum_deficit_non_videt_substantias_separatas, '(implicitum:) anima cuius obiectum connaturale deficit ab excellentia substantiarum separatarum, eas per essentiam videre non potest', '(implicit:) a soul whose connatural object falls short of the excellence of separate substances cannot see them through their essence').

%   ================================================================
%   a.3  Utrum primus homo habuerit scientiam omnium.

conclusio(st(i, 94, 3), prop(a, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)).
conclusio(st(i, 94, 3), prop(a, primus_homo, having_as_much_supernatural_knowledge_as_the_direction_of_human_life_required)).

ratio(st(i, 94, 3), obj(1),
      [ scientia_per_species_infusas_non_erat_eiusdem_rationis - prop(a, having_knowledge_of_all_things_in_which_man_is_naturally_instructed, having_knowledge_of_another_kind_from_ours),
        erat_eiusdem_naturae_nobiscum - prop(e, primus_homo, having_knowledge_of_another_kind_from_ours) ],
      prop(e, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)).
ratio(st(i, 94, 3), obj(2),
      [ in_omnibus_individuis_eiusdem_speciei_est_idem_modus - prop(a, primus_homo, arriving_at_perfection_in_the_same_way_as_other_men),
        alii_homines_non_statim_habent_omnium_scientiam - prop(e, arriving_at_perfection_in_the_same_way_as_other_men, having_knowledge_of_all_things_in_which_man_is_naturally_instructed) ],
      prop(e, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)).
ratio(st(i, 94, 3), obj(3),
      [ homo_in_statu_illo_profecisset_quantum_ad_meritum - prop(a, primus_homo, advancing_in_merit),
        ergo_etiam_profecisset_quantum_ad_cognitionem - if(prop(a, primus_homo, advancing_in_merit), prop(e, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)) ],
      prop(e, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)).
ratio(st(i, 94, 3), sed_contra,
      [ ipse_imposuit_nomina_animalibus - prop(a, primus_homo, naming_the_animals_with_names_adapted_to_their_natures),
        nomina_debent_naturis_rerum_congruere - prop(a, naming_the_animals_with_names_adapted_to_their_natures, knowing_the_natures_of_the_animals),
        pari_ratione_habuit_omnium_aliorum_scientiam - if(prop(a, primus_homo, knowing_the_natures_of_the_animals), prop(a, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)) ],
      prop(a, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)).
%   Things were first instituted by God in a perfect state, to be the
%   principles of others; man is a principle of others also by
%   instruction and government; and no one can instruct unless he has
%   knowledge.
ratio(st(i, 94, 3), respondeo(1),
      [ institutus_est_in_statu_perfecto_quantum_ad_animam - prop(a, primus_homo, established_in_a_perfect_state_to_instruct_and_govern_others),
        non_potest_aliquis_instruere_nisi_habeat_scientiam - prop(a, established_in_a_perfect_state_to_instruct_and_govern_others, having_knowledge_of_all_things_in_which_man_is_naturally_instructed) ],
      prop(a, primus_homo, having_knowledge_of_all_things_in_which_man_is_naturally_instructed)).
%   The direction of human life, ordered to a supernatural end, needs
%   also knowledge of what exceeds natural knowledge.
ratio(st(i, 94, 3), respondeo(2),
      [ vita_hominis_ordinatur_ad_finem_supernaturalem - prop(a, primus_homo, directing_a_human_life_ordered_to_a_supernatural_end),
        de_his_supernaturalibus_tantam_cognitionem_accepit - prop(a, directing_a_human_life_ordered_to_a_supernatural_end, having_as_much_supernatural_knowledge_as_the_direction_of_human_life_required) ],
      prop(a, primus_homo, having_as_much_supernatural_knowledge_as_the_direction_of_human_life_required)).
%   Ad 3: in natural knowledge Adam would have advanced not in the
%   number of things known but in the manner of knowing; and there is
%   no likeness between advance in merit and in knowledge.
ratio(st(i, 94, 3), ad(3),
      [ non_profecisset_quantum_ad_numerum_scitorum - prop(a, primus_homo, advancing_in_natural_knowledge_in_the_manner_of_knowing_not_in_number) ],
      prop(a, primus_homo, advancing_in_natural_knowledge_in_the_manner_of_knowing_not_in_number)).

solutio(st(i, 94, 3), 1, distinguo(scientia_per_species_infusas_non_erat_eiusdem_rationis, sensus(quantum_ad_species_a_deo_infusas), sensus(quantum_ad_rationem_scientiae))).
solutio(st(i, 94, 3), 2, distinguo(in_omnibus_individuis_eiusdem_speciei_est_idem_modus, sensus(de_ceteris_hominibus), sensus(de_adam_inquantum_erat_primus_homo))).
solutio(st(i, 94, 3), 3, nego(ergo_etiam_profecisset_quantum_ad_cognitionem)).

st_cite(scientia_per_species_infusas_non_erat_eiusdem_rationis, 'si autem per species infusas, ergo scientia eius quam habebat de rebus, non erat eiusdem rationis cum scientia nostra, quam a rebus acquirimus', 'and if his knowledge came by infused species, it would have been of a different kind from ours, which we acquire from things themselves').
st_cite(erat_eiusdem_naturae_nobiscum, '(implicitum:) primus homo erat eiusdem naturae nobiscum, unde scientia eius non erat alterius rationis a nostra', '(implicit:) the first man was of the same nature as we are, so his knowledge was not of a different kind from ours').
st_cite(in_omnibus_individuis_eiusdem_speciei_est_idem_modus, 'in omnibus individuis eiusdem speciei est idem modus consequendi perfectionem', 'individuals of the same species have the same way of arriving at perfection').
st_cite(alii_homines_non_statim_habent_omnium_scientiam, 'sed alii homines non statim in sui principio habent omnium scientiam, sed eam per temporis successionem acquirunt secundum suum modum', 'now other men have not, from the beginning, knowledge of all things, but they acquire it in the course of time according to their capacity').
st_cite(homo_in_statu_illo_profecisset_quantum_ad_meritum, 'sed homo in statu illo profecisset quantum ad meritum', 'now man would have advanced in merit in that state of life').
st_cite(ergo_etiam_profecisset_quantum_ad_cognitionem, 'status praesentis vitae homini conceditur ut in eo proficiat anima et quantum ad cognitionem, et quantum ad meritum ... Ergo etiam profecisset quantum ad cognitionem rerum. Non ergo habuit omnium rerum scientiam', 'the present state of life is given to man in order that his soul may advance in knowledge and merit ... therefore also in knowledge. Therefore he was not endowed with knowledge of all things').
st_cite(ipse_imposuit_nomina_animalibus, 'ipse imposuit nomina animalibus, ut dicitur Gen. II', 'man named the animals (Gn. 2:20)').
st_cite(nomina_debent_naturis_rerum_congruere, 'nomina autem debent naturis rerum congruere. Ergo Adam scivit naturas omnium animalium', 'but names should be adapted to the nature of things. Therefore Adam knew the animals'' natures').
st_cite(pari_ratione_habuit_omnium_aliorum_scientiam, 'et pari ratione, habuit omnium aliorum scientiam', 'and in like manner he was possessed of the knowledge of all other things').
st_cite(institutus_est_in_statu_perfecto_quantum_ad_animam, 'ita etiam institutus est in statu perfecto quantum ad animam, ut statim posset alios instruere et gubernare', 'so also was his soul established in a perfect state to instruct and govern others').
st_cite(non_potest_aliquis_instruere_nisi_habeat_scientiam, 'non potest autem aliquis instruere, nisi habeat scientiam. Et ideo primus homo sic institutus est a Deo, ut haberet omnium scientiam in quibus homo natus est instrui', 'now no one can instruct others unless he has knowledge, and so the first man was established by God in such a manner as to have knowledge of all those things for which man has a natural aptitude').
st_cite(vita_hominis_ordinatur_ad_finem_supernaturalem, 'ad gubernationem autem vitae propriae et aliorum, non solum requiritur cognitio eorum quae naturaliter sciri possunt, sed etiam cognitio eorum quae naturalem cognitionem excedunt; eo quod vita hominis ordinatur ad quendam finem supernaturalem', 'moreover, in order to direct his own life and that of others, man needs to know not only those things which can be naturally known, but also things surpassing natural knowledge; because the life of man is directed to a supernatural end').
st_cite(de_his_supernaturalibus_tantam_cognitionem_accepit, 'unde et de his supernaturalibus tantam cognitionem primus homo accepit, quanta erat necessaria ad gubernationem vitae humanae secundum statum illum', 'wherefore the first man was endowed with such a knowledge of these supernatural truths as was necessary for the direction of human life in that state').
st_cite(non_profecisset_quantum_ad_numerum_scitorum, 'Adam in scientia naturalium scibilium non profecisset quantum ad numerum scitorum, sed quantum ad modum sciendi', 'Adam would have advanced in natural knowledge, not in the number of things known, but in the manner of knowing').

%   ================================================================
%   a.4  Utrum homo in primo statu decipi potuisset.

conclusio(st(i, 94, 4), prop(e, homo_in_statu_innocentiae, able_to_be_deceived)).

ratio(st(i, 94, 4), obj(1),
      [ mulier_seducta_in_praevaricatione_fuit - prop(a, mulier, seduced_in_the_transgression),
        implicitum_ergo_homo_in_primo_statu_decipi_potuisset - if(prop(a, mulier, seduced_in_the_transgression), prop(a, homo_in_statu_innocentiae, able_to_be_deceived)) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_deceived)).
ratio(st(i, 94, 4), obj(2),
      [ mulier_putavit_serpentem_officium_loquendi_accepisse_a_deo - prop(a, mulier, thinking_that_the_serpent_had_received_the_faculty_of_speech_from_god),
        mulier_decepta_fuit_ante_peccatum - if(prop(a, mulier, thinking_that_the_serpent_had_received_the_faculty_of_speech_from_god), prop(a, homo_in_statu_innocentiae, able_to_be_deceived)) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_deceived)).
ratio(st(i, 94, 4), obj(3),
      [ hoc_idem_in_statu_innocentiae_contigisset - prop(a, homo_in_statu_innocentiae, seeing_farther_things_as_smaller),
        fuisset_homo_deceptus_circa_quantitatem_rei_visae - prop(a, seeing_farther_things_as_smaller, able_to_be_deceived) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_deceived)).
ratio(st(i, 94, 4), obj(4),
      [ homo_in_statu_innocentiae_dormivisset_et_somniasset - prop(a, homo_in_statu_innocentiae, sleeping_and_dreaming),
        in_somno_adhaeret_anima_similitudini_tanquam_ipsi_rei - prop(a, sleeping_and_dreaming, able_to_be_deceived) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_deceived)).
ratio(st(i, 94, 4), obj(5),
      [ primus_homo_nescivisset_cogitationes_hominum - prop(e, homo_in_statu_innocentiae, knowing_the_thoughts_of_men_and_future_contingents),
        si_aliquis_falsum_diceret_deceptus_fuisset - if(prop(e, homo_in_statu_innocentiae, knowing_the_thoughts_of_men_and_future_contingents), prop(a, homo_in_statu_innocentiae, able_to_be_deceived)) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_deceived)).
ratio(st(i, 94, 4), sed_contra,
      [ approbare_vera_pro_falsis_non_est_natura_instituti_hominis - prop(e, homo_in_statu_innocentiae, able_to_be_deceived) ],
      prop(e, homo_in_statu_innocentiae, able_to_be_deceived)).
%   In that state no evil could be while innocence remained; and as the
%   true is the good of the intellect, so the false is its evil.
ratio(st(i, 94, 4), respondeo(1),
      [ falsum_est_malum_intellectus - prop(a, able_to_be_deceived, liable_to_an_evil_of_the_intellect),
        innocentia_manente_nullum_malum_esse_poterat - prop(e, homo_in_statu_innocentiae, liable_to_an_evil_of_the_intellect) ],
      prop(e, homo_in_statu_innocentiae, able_to_be_deceived)).
%   The intellect is never deceived of itself, but only from some lower
%   power, such as the imagination; and by the rectitude of the first
%   state the higher powers were not hindered by the lower.
ratio(st(i, 94, 4), respondeo(2),
      [ omnis_deceptio_accidit_in_intellectu_ex_aliquo_inferiori - prop(a, able_to_be_deceived, having_the_intellect_hindered_by_a_lower_power),
        nec_superiora_per_inferiora_impedirentur - prop(e, homo_in_statu_innocentiae, having_the_intellect_hindered_by_a_lower_power) ],
      prop(e, homo_in_statu_innocentiae, able_to_be_deceived)).
%   Ad 1: the woman's seduction, though it came before the sin in deed,
%   followed the sin of interior pride, so she was no longer innocent.
ratio(st(i, 94, 4), ad(1),
      [ seductio_subsecuta_est_peccatum_internae_elationis - prop(a, mulier, seduced_only_after_the_sin_of_interior_pride) ],
      prop(a, mulier, seduced_only_after_the_sin_of_interior_pride)).
%   Ad 5: told something false of future contingents or of thoughts, man
%   in the state of innocence would not have believed it was so, but
%   that it was possible, which is not to judge falsely.
ratio(st(i, 94, 4), ad(5),
      [ non_credidisset_ita_esse_sed_quod_hoc_esset_possibile - prop(a, homo_in_statu_innocentiae, believing_such_a_report_only_possible_and_not_so) ],
      prop(a, homo_in_statu_innocentiae, believing_such_a_report_only_possible_and_not_so)).

solutio(st(i, 94, 4), 1, nego(implicitum_ergo_homo_in_primo_statu_decipi_potuisset)).
solutio(st(i, 94, 4), 2, distinguo(mulier_putavit_serpentem_officium_loquendi_accepisse_a_deo, sensus(per_aliquam_supernaturalem_operationem), sensus(per_naturam))).
solutio(st(i, 94, 4), 3, distinguo(fuisset_homo_deceptus_circa_quantitatem_rei_visae, sensus(quantum_ad_sensum_vel_phantasiam_cui_aliquid_aliter_repraesentatur), sensus(quantum_ad_intellectum_qui_per_rationem_veritatem_diiudicat))).
solutio(st(i, 94, 4), 4, distinguo(in_somno_adhaeret_anima_similitudini_tanquam_ipsi_rei, sensus(quantum_ad_id_quod_accidit_in_somno_quod_non_imputatur_homini), sensus(quantum_ad_hominem_utentem_ratione))).
solutio(st(i, 94, 4), 5, nego(si_aliquis_falsum_diceret_deceptus_fuisset)).

st_cite(mulier_seducta_in_praevaricatione_fuit, 'dicit enim apostolus, I ad Tim. II, quod mulier seducta in praevaricatione fuit', 'for the Apostle says (1 Tim. 2:14) that "the woman being seduced was in the transgression."').
st_cite(implicitum_ergo_homo_in_primo_statu_decipi_potuisset, '(implicitum:) si mulier seducta fuit, homo in primo statu decipi potuisset', '(implicit:) if the woman was seduced, man in his primitive state could have been deceived').
st_cite(mulier_putavit_serpentem_officium_loquendi_accepisse_a_deo, 'Magister dicit, XXI dist. II Sent., quod ideo mulier non horruit serpentem loquentem, quia officium loquendi eum accepisse a Deo putavit', 'the Master says (Sent. ii, D, xxi) that, "the woman was not frightened at the serpent speaking, because she thought that he had received the faculty of speech from God."').
st_cite(mulier_decepta_fuit_ante_peccatum, 'sed hoc falsum erat. Ergo mulier decepta fuit ante peccatum', 'but this was untrue. Therefore before sin the woman was deceived').
st_cite(hoc_idem_in_statu_innocentiae_contigisset, 'naturale est quod quanto aliquid remotius videtur, tanto minus videtur. Sed natura oculi non est contracta per peccatum. Ergo hoc idem in statu innocentiae contigisset', 'it is natural that the farther off anything is from us, the smaller it seems to be. Now, the nature of the eyes is not changed by sin. Therefore this would have been the case in the state of innocence').
st_cite(fuisset_homo_deceptus_circa_quantitatem_rei_visae, 'fuisset ergo homo deceptus circa quantitatem rei visae, sicut et modo', 'wherefore man would have been deceived in the size of what he saw, just as he is deceived now').
st_cite(homo_in_statu_innocentiae_dormivisset_et_somniasset, 'sed homo in statu innocentiae comedisset, et per consequens dormivisset et somniasset', 'but in the state of innocence man would have eaten and consequently have slept and dreamed').
st_cite(in_somno_adhaeret_anima_similitudini_tanquam_ipsi_rei, 'Augustinus dicit, XII super Gen. ad Litt., quod in somno adhaeret anima similitudini tanquam ipsi rei', 'Augustine says (Gen. ad lit. xii, 2) that, in sleep the soul adheres to the images of things as if they were the things themselves').
st_cite(primus_homo_nescivisset_cogitationes_hominum, 'primus homo nescivisset cogitationes hominum et futura contingentia, ut dictum est', 'the first man would have been ignorant of other men''s thoughts, and of future contingent events, as stated above').
st_cite(si_aliquis_falsum_diceret_deceptus_fuisset, 'si igitur aliquis super his sibi falsum diceret, deceptus fuisset', 'so if anyone had told him what was false about these things, he would have been deceived').
st_cite(approbare_vera_pro_falsis_non_est_natura_instituti_hominis, 'Augustinus dicit, approbare vera pro falsis, non est natura instituti hominis, sed poena damnati', 'Augustine says (De Lib. Arb. iii, 18): "To regard what is true as false, is not natural to man as created; but is a punishment of man condemned."').
st_cite(falsum_est_malum_intellectus, 'manifestum est autem quod, sicut verum est bonum intellectus, ita falsum est malum eius, ut dicitur in VI Ethic.', 'now it is clear that as truth is the good of the intellect, so falsehood is its evil, as the Philosopher says (Ethic. vi, 2)').
st_cite(innocentia_manente_nullum_malum_esse_poterat, 'in illo statu erat devitatio tranquilla peccati, qua manente, nullum malum omnino esse poterat', 'in that state of life "sin was avoided without struggle, and while it remained so, no evil could exist."').
st_cite(omnis_deceptio_accidit_in_intellectu_ex_aliquo_inferiori, 'unde ex seipso nunquam decipitur, sed omnis deceptio accidit in intellectu ex aliquo inferiori, puta phantasia vel aliquo huiusmodi', 'and hence it is never deceived of itself; but whatever deception occurs must be ascribed to some lower faculty, such as the imagination or the like').
st_cite(nec_superiora_per_inferiora_impedirentur, 'quandiu anima maneret Deo subdita, tandiu in homine inferiora superioribus subderentur, nec superiora per inferiora impedirentur', 'while the soul remained subject to God, the lower faculties in man were subject to the higher, and were no impediment to their action').
st_cite(seductio_subsecuta_est_peccatum_internae_elationis, 'illa seductio mulieris, etsi praecesserit peccatum operis, subsecuta tamen est peccatum internae elationis', 'though the woman was deceived before she sinned in deed, still it was not till she had already sinned by interior pride').
st_cite(non_credidisset_ita_esse_sed_quod_hoc_esset_possibile, 'homo in statu innocentiae non credidisset ita esse, sed credidisset quod hoc esset possibile, et hoc non esset existimare falsum', 'man in the primitive state would not have believed it was so: but he might have believed that such a thing was possible; which would not have been to entertain a false opinion').
