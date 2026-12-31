/*  summa/prima_pars/q079.pl -- I q.79, the intellectual powers.

    De potentiis intellectivis: whether the intellect is a power of the
    soul (a.1), a passive power (a.2), whether there is an active
    intellect (a.3), whether it is something of the soul (a.4), one in
    all (a.5); memory in the intellect (a.6), a power other than the
    intellect (a.7); reason (a.8), higher and lower reason (a.9),
    intelligence (a.10), speculative and practical intellect (a.11),
    synderesis (a.12) and conscience (a.13).  Texts are in
    summa/data/prima_pars/q079.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum intellectus sit potentia animae, vel eius essentia.

conclusio(st(i, 79, 1), prop(a, intellectus_hominis, power_of_the_soul)).
conclusio(st(i, 79, 1), prop(e, intellectus_hominis, the_essence_of_the_soul)).

ratio(st(i, 79, 1), obj(1),
      [ intellectus_idem_quod_mens - prop(a, intellectus_hominis, the_same_as_the_mind),
        mens_essentiam_demonstrat - prop(e, the_same_as_the_mind, power_of_the_soul) ],
      prop(e, intellectus_hominis, power_of_the_soul)).
ratio(st(i, 79, 1), obj(2),
      [ diversa_genera_uniuntur_in_sola_essentia - prop(e, that_in_which_diverse_genera_of_powers_are_united, power_of_the_soul),
        intelligentia_et_voluntas_in_mente - prop(a, the_same_as_the_mind, that_in_which_diverse_genera_of_powers_are_united),
        mens_et_intellectus_idem - prop(a, intellectus_hominis, the_same_as_the_mind) ],
      prop(e, intellectus_hominis, power_of_the_soul)).
ratio(st(i, 79, 1), obj(3),
      [ homo_intelligit_cum_angelis - prop(a, intellectus_hominis, an_intellect_like_that_of_the_angels),
        angeli_dicuntur_mentes_et_intellectus - prop(e, an_intellect_like_that_of_the_angels, power_of_the_soul) ],
      prop(e, intellectus_hominis, power_of_the_soul)).
ratio(st(i, 79, 1), obj(4),
      [ intellectiva_quia_immaterialis - prop(a, immaterial_by_its_essence, whose_essence_is_its_intellective_power),
        anima_immaterialis_per_essentiam - prop(a, anima_humana, immaterial_by_its_essence) ],
      prop(a, anima_humana, whose_essence_is_its_intellective_power)).
ratio(st(i, 79, 1), sed_contra,
      [ philosophus_ponit_intellectivum_potentiam - prop(a, intellectus_hominis, power_of_the_soul) ],
      prop(a, intellectus_hominis, power_of_the_soul)).
%   The essence of the operator is the immediate principle of operation
%   only when the operation is its being; in God alone is understanding
%   His being.  So the intellect of man is not the essence of the soul,
%   and therefore (q.77 a.1) is one of its powers.
ratio(st(i, 79, 1), respondeo(1),
      [ essentia_principium_quando_operatio_est_esse - prop(e, an_intellect_whose_understanding_is_not_its_being, the_essence_of_the_soul),
        in_solo_deo_intelligere_est_esse - prop(a, intellectus_hominis, an_intellect_whose_understanding_is_not_its_being) ],
      prop(e, intellectus_hominis, the_essence_of_the_soul)).
ratio(st(i, 79, 1), respondeo(2),
      [ secundum_praemissa_si_non_essentia_potentia - if(prop(e, intellectus_hominis, the_essence_of_the_soul), prop(a, intellectus_hominis, power_of_the_soul)),
        in_solo_deo_intellectus_essentia - prop(e, intellectus_hominis, the_essence_of_the_soul) ],
      prop(a, intellectus_hominis, power_of_the_soul)).
%   Ad 4: the soul has from its immateriality the power to understand,
%   but its immateriality is not its intellect.
ratio(st(i, 79, 1), ad(4),
      [ intellectus_virtus_et_potentia_animae - prop(a, anima_humana, having_the_intellect_as_its_power_and_not_as_its_substance),
        habens_intellectum_ut_virtutem - prop(e, having_the_intellect_as_its_power_and_not_as_its_substance, whose_essence_is_its_intellective_power) ],
      prop(e, anima_humana, whose_essence_is_its_intellective_power)).

%   Ad 1: the intellective soul is sometimes named intellect, from its
%   principal power; so Augustine calls the mind essence.
solutio(st(i, 79, 1), 1, distinguo(mens_essentiam_demonstrat, sensus(de_mente_pro_anima_intellectiva_a_principaliori_virtute_nominata), sensus(de_mente_pro_ipsa_potentia))).
%   Ad 2: the appetitive and intellective are diverse genera by the
%   formalities of their objects; the appetitive agrees with the
%   intellective in operating without an organ, and so the will is put
%   in the mind.
solutio(st(i, 79, 1), 2, distinguo(diversa_genera_uniuntur_in_sola_essentia, sensus(secundum_diversas_rationes_obiectorum), sensus(quantum_ad_modum_operandi_sine_organo_corporali))).
%   Ad 3: an angel has no power but intellect and will, and so is called
%   mind; the soul has many others: "non est simile".
solutio(st(i, 79, 1), 3, distinguo(homo_intelligit_cum_angelis, sensus(quantum_ad_ipsum_intelligere), sensus(quantum_ad_hoc_quod_tota_virtus_in_intellectu_consistat))).
%   Ad 4.
solutio(st(i, 79, 1), 4, distinguo(intellectiva_quia_immaterialis, sensus(quod_ex_immaterialitate_habet_virtutem_ad_intelligendum), sensus(quod_ipsa_immaterialitas_sit_eius_intellectus))).

st_cite(intellectus_idem_quod_mens, 'intellectus idem enim videtur esse quod mens', 'for the intellect seems to be the same as the mind').
st_cite(mens_essentiam_demonstrat, 'mens non est potentia animae sed essentia, dicit enim Augustinus, IX de Trin., mens et spiritus non relative dicuntur, sed essentiam demonstrant', 'the mind is not a power of the soul, but the essence; for Augustine says (De Trin. ix, 2): "Mind and spirit are not relative things, but denominate the essence"').
st_cite(diversa_genera_uniuntur_in_sola_essentia, 'diversa genera potentiarum animae non uniuntur in aliqua potentia una, sed in sola essentia animae', 'different genera of the soul\'s powers are not united in some one power, but only in the essence of the soul').
st_cite(intelligentia_et_voluntas_in_mente, 'appetitivum autem et intellectivum sunt diversa genera potentiarum animae ... conveniunt autem in mente, quia Augustinus, X de Trin., ponit intelligentiam et voluntatem in mente', 'the appetitive and the intellectual are different genera of the soul\'s powers ... but they are united in the mind, for Augustine (De Trin. x, 11) places the intelligence and will in the mind').
st_cite(mens_et_intellectus_idem, '(implicitum:) mens et intellectus idem sunt', '(implicit:) the mind and the intellect are the same').
st_cite(homo_intelligit_cum_angelis, 'secundum Gregorium, in homilia ascensionis, homo intelligit cum Angelis', 'according to Gregory, in a homily for the Ascension (xxix in Ev.), "man understands with the angels"').
st_cite(angeli_dicuntur_mentes_et_intellectus, 'Angeli dicuntur mentes et intellectus', 'angels are called "minds" and "intellects"').
st_cite(intellectiva_quia_immaterialis, 'ex hoc convenit alicui substantiae quod sit intellectiva, quia est immaterialis', 'a substance is intellectual by the fact that it is immaterial').
st_cite(anima_immaterialis_per_essentiam, 'anima est immaterialis per suam essentiam', 'the soul is immaterial through its essence').
st_cite(philosophus_ponit_intellectivum_potentiam, 'philosophus ponit intellectivum potentiam animae, ut patet in II de anima', 'the Philosopher assigns the intellectual faculty as a power of the soul (De Anima ii, 3)').
st_cite(essentia_principium_quando_operatio_est_esse, 'tunc enim solum immediatum principium operationis est ipsa essentia rei operantis, quando ipsa operatio est eius esse', 'for then alone the essence of that which operates is the immediate principle of operation, when operation itself is its being').
st_cite(in_solo_deo_intelligere_est_esse, 'in solo Deo autem idem est intelligere quod suum esse', 'but in God alone His action of understanding is His very Being').
st_cite(secundum_praemissa_si_non_essentia_potentia, 'necesse est dicere, secundum praemissa, quod intellectus sit aliqua potentia animae, et non ipsa animae essentia', 'in accordance with what has been already shown it is necessary to say that the intellect is a power of the soul, and not the very essence of the soul').
st_cite(in_solo_deo_intellectus_essentia, 'unde in solo Deo intellectus est eius essentia, in aliis autem creaturis intellectualibus intellectus est quaedam potentia intelligentis', 'wherefore in God alone is His intellect His essence: while in other intellectual creatures, the intellect is power').
st_cite(intellectus_virtus_et_potentia_animae, 'unde non oportet quod intellectus sit substantia animae, sed eius virtus et potentia', 'wherefore it follows not that the intellect is the substance of the soul, but that it is its virtue and power').
st_cite(habens_intellectum_ut_virtutem, 'ipsa immaterialitas substantiae intelligentis creatae non est eius intellectus', 'the immateriality of the created intelligent substance is not its intellect').

%   ================================================================
%   a.2  Utrum intellectus sit potentia passiva.

conclusio(st(i, 79, 2), prop(a, intellectus_hominis, in_potency_to_intelligibles)).
conclusio(st(i, 79, 2), prop(a, intellectus_hominis, a_passive_power)).

ratio(st(i, 79, 2), obj(1),
      [ patitur_unumquodque_secundum_materiam - prop(a, a_passive_power, passive_by_reason_of_matter),
        virtus_intellectiva_consequitur_immaterialitatem - prop(e, intellectus_hominis, passive_by_reason_of_matter) ],
      prop(e, intellectus_hominis, a_passive_power)).
ratio(st(i, 79, 2), obj(2),
      [ potentia_intellectiva_incorruptibilis - prop(e, intellectus_hominis, corruptible_by_nature),
        intellectus_si_passivus_corruptibilis - if(prop(a, intellectus_hominis, a_passive_power), prop(a, intellectus_hominis, corruptible_by_nature)) ],
      prop(e, intellectus_hominis, a_passive_power)).
ratio(st(i, 79, 2), obj(3),
      [ agens_nobilius_patiente - if(prop(a, potentiae_vegetativae, active_powers), prop(e, intellectus_hominis, a_passive_power)),
        potentiae_vegetativae_omnes_activae - prop(a, potentiae_vegetativae, active_powers) ],
      prop(e, intellectus_hominis, a_passive_power)).
ratio(st(i, 79, 2), sed_contra,
      [ intelligere_est_pati_quoddam - prop(a, intellectus_hominis, a_passive_power) ],
      prop(a, intellectus_hominis, a_passive_power)).
%   No created intellect is the act of all universal being, for then it
%   would be infinite; so every created intellect is related to the
%   intelligibles as potency to act.
ratio(st(i, 79, 2), respondeo(1),
      [ omnis_intellectus_creatus_potentia_ad_intelligibilia - prop(a, created_intellect, in_potency_to_intelligibles),
        intellectus_humanus_infimus_in_ordine_intellectuum - prop(a, intellectus_hominis, created_intellect) ],
      prop(a, intellectus_hominis, in_potency_to_intelligibles)).
%   Whatever passes from potency to act may be said to suffer, in the
%   third and widest sense; our intellect passes from understanding in
%   potency to understanding in act.
ratio(st(i, 79, 2), respondeo(2),
      [ omne_quod_exit_de_potentia_in_actum_pati - prop(a, passing_from_potency_to_act_in_its_operation, a_passive_power),
        intelligentes_in_potentia_postmodum_in_actu - prop(a, intellectus_hominis, passing_from_potency_to_act_in_its_operation) ],
      prop(a, intellectus_hominis, a_passive_power)).
%   Ad 2: what is called passive intellect (the sensitive appetite, or
%   the cogitative) is passive in the first two senses as the act of an
%   organ; the possible intellect is not the act of an organ.
ratio(st(i, 79, 2), ad(2),
      [ passivum_primis_modis_inquantum_actus_organi - prop(a, passive_in_the_first_two_senses, the_act_of_a_bodily_organ),
        intellectus_possibilis_non_actus_organi - prop(e, intellectus_hominis, the_act_of_a_bodily_organ) ],
      prop(e, intellectus_hominis, passive_in_the_first_two_senses)).
%   Ad 3: the intellect is passive with regard to all universal being,
%   the vegetative active with regard to a particular being.
ratio(st(i, 79, 2), ad(3),
      [ nihil_prohibet_passivum_esse_nobilius - prop(a, passive_with_regard_to_all_universal_being, nobler_than_what_is_active_with_regard_to_a_particular_being),
        intellectus_vis_passiva_respectu_totius_entis - prop(a, intellectus_hominis, passive_with_regard_to_all_universal_being) ],
      prop(a, intellectus_hominis, nobler_than_what_is_active_with_regard_to_a_particular_being)).

%   Ad 1: the objection holds of the first and second modes of passion,
%   proper to prime matter.
solutio(st(i, 79, 2), 1, distinguo(patitur_unumquodque_secundum_materiam, sensus(de_primo_et_secundo_modo_passionis), sensus(de_tertio_modo_passionis))).
%   Ad 2.
solutio(st(i, 79, 2), 2, distinguo(intellectus_si_passivus_corruptibilis, sensus(de_intellectu_passivo_qui_est_actus_organi_corporalis), sensus(de_intellectu_possibili_qui_non_est_passivus_nisi_tertio_modo))).
%   Ad 3.
solutio(st(i, 79, 2), 3, distinguo(agens_nobilius_patiente, sensus(si_ad_idem_actio_et_passio_referantur), sensus(si_ad_diversa_referantur))).

st_cite(patitur_unumquodque_secundum_materiam, 'patitur enim unumquodque secundum materiam; sed agit ratione formae', 'for everything is passive by its matter, and acts by its form').
st_cite(virtus_intellectiva_consequitur_immaterialitatem, 'virtus intellectiva consequitur immaterialitatem substantiae intelligentis', 'the intellectual power results from the immateriality of the intelligent substance').
st_cite(potentia_intellectiva_incorruptibilis, 'potentia intellectiva est incorruptibilis, ut supra dictum est', 'the intellectual power is incorruptible, as we have said above').
st_cite(intellectus_si_passivus_corruptibilis, 'intellectus si est passivus, est corruptibilis, ut dicitur in III de anima', '"if the intellect is passive, it is corruptible" (De Anima iii, 5)').
st_cite(agens_nobilius_patiente, 'agens est nobilius patiente, ut dicit Augustinus XII super Gen. ad Litt., et Aristoteles in III de anima ... ergo multo magis potentiae intellectivae, quae sunt supremae', 'the "agent is nobler than the patient," as Augustine (Gen. ad lit. xii, 16) and Aristotle (De Anima iii, 5) says ... much more, therefore, the intellectual powers, which are the highest').
st_cite(potentiae_vegetativae_omnes_activae, 'potentiae autem vegetativae partis omnes sunt activae, quae tamen sunt infimae inter potentias animae', 'but all the powers of the vegetative part are active; yet they are the lowest among the powers of the soul').
st_cite(intelligere_est_pati_quoddam, 'philosophus dicit, in III de anima, quod intelligere est pati quoddam', 'the Philosopher says (De Anima iii, 4) that "to understand is in a way to be passive"').
st_cite(omnis_intellectus_creatus_potentia_ad_intelligibilia, 'unde omnis intellectus creatus, per hoc ipsum quod est, non est actus omnium intelligibilium, sed comparatur ad ipsa intelligibilia sicut potentia ad actum', 'wherefore every created intellect is not the act of all things intelligible, by reason of its very existence; but is compared to these intelligible things as a potentiality to act').
st_cite(intellectus_humanus_infimus_in_ordine_intellectuum, 'intellectus autem humanus, qui est infimus in ordine intellectuum, et maxime remotus a perfectione divini intellectus', 'but the human intellect, which is the lowest in the order of intelligence and most remote from the perfection of the Divine intellect').
st_cite(omne_quod_exit_de_potentia_in_actum_pati, 'secundum quem modum, omne quod exit de potentia in actum, potest dici pati, etiam cum perficitur', 'and accordingly, whatever passes from potentiality to act, may be said to be passive, even when it is perfected').
st_cite(intelligentes_in_potentia_postmodum_in_actu, 'in principio sumus intelligentes solum in potentia, postmodum autem efficimur intelligentes in actu', 'at first we are only in potentiality to understand, and afterwards we are made to understand actually').
st_cite(passivum_primis_modis_inquantum_actus_organi, 'utroque modo passivum accipi potest secundum primos duos modos passionis, inquantum talis intellectus sic dictus, est actus alicuius organi corporalis', 'in each case "passive" may be taken in the two first senses; forasmuch as this so-called intellect is the act of a corporeal organ').
st_cite(intellectus_possibilis_non_actus_organi, 'sed intellectus qui est in potentia ad intelligibilia ... non est passivus nisi tertio modo, quia non est actus organi corporalis', 'but the intellect which is in potentiality to things intelligible ... is not passive except in the third sense: for it is not an act of a corporeal organ').
st_cite(nihil_prohibet_passivum_esse_nobilius, 'unde nihil prohibet huiusmodi passivum esse nobilius tali activo', 'wherefore nothing prevents such a passive force being nobler than such an active one').
st_cite(intellectus_vis_passiva_respectu_totius_entis, 'intellectus autem est vis passiva respectu totius entis universalis', 'now the intellect is a passive power in regard to the whole universal being').

%   ================================================================
%   a.3  Utrum sit ponere aliquem intellectum agentem.

conclusio(st(i, 79, 3), prop(a, anima_humana, having_an_active_intellect)).

ratio(st(i, 79, 3), obj(1),
      [ sicut_sensus_ad_sensibilia_ita_intellectus - if(prop(e, sensus_hominis, needing_an_active_power_to_make_its_objects_actual), prop(e, anima_humana, having_an_active_intellect)),
        non_ponitur_sensus_agens - prop(e, sensus_hominis, needing_an_active_power_to_make_its_objects_actual) ],
      prop(e, anima_humana, having_an_active_intellect)).
ratio(st(i, 79, 3), obj(2),
      [ lumen_requiritur_ut_medium_fiat_lucidum - if(prop(e, operatio_intellectus, needing_a_medium_to_be_brought_into_act), prop(e, anima_humana, having_an_active_intellect)),
        in_operatione_intellectus_non_ponitur_medium - prop(e, operatio_intellectus, needing_a_medium_to_be_brought_into_act) ],
      prop(e, anima_humana, having_an_active_intellect)).
ratio(st(i, 79, 3), obj(3),
      [ similitudo_recipitur_secundum_modum_patientis - if(prop(a, intellectus_possibilis, an_immaterial_power), prop(a, intellectus_possibilis, sufficient_by_its_immateriality_to_make_species_intelligible_in_act)),
        intellectus_possibilis_virtus_immaterialis - prop(a, intellectus_possibilis, an_immaterial_power),
        forma_intelligibilis_ex_hoc_quod_immaterialis - if(prop(a, intellectus_possibilis, sufficient_by_its_immateriality_to_make_species_intelligible_in_act), prop(e, anima_humana, having_an_active_intellect)) ],
      prop(e, anima_humana, having_an_active_intellect)).
ratio(st(i, 79, 3), sed_contra,
      [ in_anima_aliquid_quo_est_omnia_facere - prop(a, anima_humana, having_an_active_intellect) ],
      prop(a, anima_humana, having_an_active_intellect)).
%   Forms existing in matter are not actually intelligible, and nothing
%   is reduced from potency to act except by a being in act: so a power
%   must be put on the part of the intellect that makes intelligibles in
%   act by abstraction.
ratio(st(i, 79, 3), respondeo,
      [ oportebat_ponere_virtutem_quae_faceret_intelligibilia_in_actu - prop(a, understanding_natures_not_intelligible_in_act, having_an_active_intellect),
        naturae_quas_intelligimus_non_intelligibiles_actu - prop(a, anima_humana, understanding_natures_not_intelligible_in_act) ],
      prop(a, anima_humana, having_an_active_intellect)).
%   Ad 1: sensibles are found in act outside the soul.
ratio(st(i, 79, 3), ad(1),
      [ sensibilia_inveniuntur_actu_extra_animam - prop(a, sensus_hominis, having_its_objects_in_act_outside_the_soul),
        habens_obiecta_actu_non_indiget_agente - prop(e, having_its_objects_in_act_outside_the_soul, needing_an_active_power_to_make_its_objects_actual) ],
      prop(e, sensus_hominis, needing_an_active_power_to_make_its_objects_actual)).
%   Ad 2: on either opinion about light, as light is required for seeing,
%   so the active intellect for understanding.
ratio(st(i, 79, 3), ad(2),
      [ sicut_lumen_ad_videndum_ita_intellectus_agens - prop(a, anima_humana, requiring_for_understanding_what_light_is_for_seeing),
        requirens_quod_lumen_ad_videndum - prop(a, requiring_for_understanding_what_light_is_for_seeing, having_an_active_intellect) ],
      prop(a, anima_humana, having_an_active_intellect)).
%   Ad 3: the disposition of the recipient does nothing unless the agent
%   pre-exists; and the intelligible in act does not exist in nature.
ratio(st(i, 79, 3), ad(3),
      [ si_agens_non_praeexistit_nihil_facit_dispositio - prop(e, receiving_what_does_not_exist_in_act_in_nature, sufficient_by_its_immateriality_to_make_species_intelligible_in_act),
        intelligibile_in_actu_non_existens_in_rerum_natura - prop(a, intellectus_possibilis, receiving_what_does_not_exist_in_act_in_nature) ],
      prop(e, intellectus_possibilis, sufficient_by_its_immateriality_to_make_species_intelligible_in_act)).

%   Ad 1.
solutio(st(i, 79, 3), 1, distinguo(sicut_sensus_ad_sensibilia_ita_intellectus, sensus(quantum_ad_hoc_quod_uterque_est_in_potentia_ad_sua_obiecta), sensus(quantum_ad_hoc_quod_obiecta_actu_extra_animam_inveniantur))).
%   Ad 2.
solutio(st(i, 79, 3), 2, distinguo(lumen_requiritur_ut_medium_fiat_lucidum, sensus(quantum_ad_rationem_propter_quam_lumen_requiritur), sensus(quantum_ad_hoc_quod_sicut_lumen_ad_videndum_ita_intellectus_agens_necessarius_est))).
%   Ad 3.
solutio(st(i, 79, 3), 3, distinguo(similitudo_recipitur_secundum_modum_patientis, sensus(supposito_agente), sensus(si_agens_non_praeexistit))).

st_cite(sicut_sensus_ad_sensibilia_ita_intellectus, 'sicut enim se habet sensus ad sensibilia, ita se habet intellectus noster ad intelligibilia', 'for as the senses are to things sensible, so is our intellect to things intelligible').
st_cite(non_ponitur_sensus_agens, 'sed quia sensus est in potentia ad sensibilia non ponitur sensus agens, sed sensus patiens tantum', 'but because sense is in potentiality to things sensible, the sense is not said to be active, but only passive').
st_cite(lumen_requiritur_ut_medium_fiat_lucidum, 'lumen requiritur ad visum inquantum facit medium lucidum in actu, nam color ipse secundum se est motivus lucidi', 'light is required for sight, inasmuch as it makes the medium to be actually luminous; for color of its own nature moves the luminous medium').
st_cite(in_operatione_intellectus_non_ponitur_medium, 'sed in operatione intellectus non ponitur aliquod medium quod necesse sit fieri in actu', 'but in the operation of the intellect there is no appointed medium that has to be brought into act').
st_cite(similitudo_recipitur_secundum_modum_patientis, 'similitudo agentis recipitur in patiente secundum modum patientis ... ergo immaterialitas eius sufficit ad hoc quod recipiantur in eo formae immaterialiter', 'the likeness of the agent is received into the patient according to the nature of the patient ... therefore its immaterial nature suffices for forms to be received into it immaterially').
st_cite(intellectus_possibilis_virtus_immaterialis, 'sed intellectus possibilis est virtus immaterialis', 'but the passive intellect is an immaterial power').
st_cite(forma_intelligibilis_ex_hoc_quod_immaterialis, 'sed ex hoc ipso aliqua forma est intelligibilis in actu, quod est immaterialis', 'now a form is intelligible in act from the very fact that it is immaterial').
st_cite(in_anima_aliquid_quo_est_omnia_facere, 'philosophus dicit, in III de anima, quod sicut in omni natura ita et in anima est aliquid quo est omnia fieri, et aliquid quo est omnia facere', 'the Philosopher says (De Anima iii, 5), "As in every nature, so in the soul is there something by which it becomes all things, and something by which it makes all things"').
st_cite(oportebat_ponere_virtutem_quae_faceret_intelligibilia_in_actu, 'nihil autem reducitur de potentia in actum, nisi per aliquod ens actu ... oportebat igitur ponere aliquam virtutem ex parte intellectus, quae faceret intelligibilia in actu, per abstractionem specierum a conditionibus materialibus', 'now nothing is reduced from potentiality to act except by something in act ... we must therefore assign on the part of the intellect some power to make things actually intelligible, by abstraction of the species from material conditions').
st_cite(naturae_quas_intelligimus_non_intelligibiles_actu, 'formae autem in materia existentes non sunt intelligibiles actu, sequebatur quod naturae seu formae rerum sensibilium, quas intelligimus, non essent intelligibiles actu', 'as forms existing in matter are not actually intelligible; it follows that the natures of forms of the sensible things which we understand are not actually intelligible').
st_cite(sensibilia_inveniuntur_actu_extra_animam, 'sensibilia inveniuntur actu extra animam', 'sensible things are found in act outside the soul').
st_cite(habens_obiecta_actu_non_indiget_agente, 'et ideo non oportuit ponere sensum agentem', 'and hence there is no need for an active sense').
st_cite(sicut_lumen_ad_videndum_ita_intellectus_agens, 'similitudo qua Aristoteles assimilat intellectum agentem lumini, attenditur quantum ad hoc, quod sicut hoc est necessarium ad videndum, ita illud ad intelligendum', 'Aristotle\'s comparison of the active intellect to light is verified in this, that as it is required for understanding, so is light required for seeing').
st_cite(requirens_quod_lumen_ad_videndum, '(implicitum:) quod requirit ad intelligendum id quod est lumen ad videndum, habet intellectum agentem', '(implicit:) what requires for understanding what light is for seeing has an active intellect').
st_cite(si_agens_non_praeexistit_nihil_facit_dispositio, 'sed si agens non praeexistit, nihil ad hoc faciet dispositio recipientis', 'but if the agent does not pre-exist, the disposition of the recipient has nothing to do with the matter').
st_cite(intelligibile_in_actu_non_existens_in_rerum_natura, 'intelligibile autem in actu non est aliquid existens in rerum natura, quantum ad naturam rerum sensibilium, quae non subsistunt praeter materiam', 'now the intelligible in act is not something existing in nature; if we consider the nature of things sensible, which do not subsist apart from matter').

%   ================================================================
%   a.4  Utrum intellectus agens sit aliquid animae.

conclusio(st(i, 79, 4), prop(a, anima_humana, having_in_itself_a_proper_power_derived_from_the_universal_causes)).
conclusio(st(i, 79, 4), prop(a, intellectus_agens, something_in_our_soul)).

ratio(st(i, 79, 4), obj(1),
      [ illuminare_effectus_intellectus_agentis - prop(a, intellectus_agens, giving_light_for_understanding),
        illuminatio_per_aliquid_altius_anima - prop(e, giving_light_for_understanding, something_in_our_soul) ],
      prop(e, intellectus_agens, something_in_our_soul)).
ratio(st(i, 79, 4), obj(2),
      [ intellectus_agens_non_aliquando_intelligit - prop(a, intellectus_agens, not_sometimes_understanding_and_sometimes_not),
        anima_aliquando_intelligit_aliquando_non - prop(e, something_in_our_soul, not_sometimes_understanding_and_sometimes_not) ],
      prop(e, intellectus_agens, something_in_our_soul)).
ratio(st(i, 79, 4), obj(3),
      [ agens_et_patiens_sufficiunt_ad_agendum - if(prop(a, intellectus_agens, something_in_our_soul), prop(a, homo, able_to_understand_whenever_he_wills)),
        homo_non_semper_intelligere_potest - prop(e, homo, able_to_understand_whenever_he_wills) ],
      prop(e, intellectus_agens, something_in_our_soul)).
ratio(st(i, 79, 4), obj(4),
      [ intellectus_agens_substantia_actu_ens - prop(a, intellectus_agens, in_act_with_regard_to_the_intelligibles),
        nihil_respectu_eiusdem_in_actu_et_potentia - if(prop(a, intellectus_possibilis, something_in_our_soul), prop(e, in_act_with_regard_to_the_intelligibles, something_in_our_soul)),
        intellectus_possibilis_aliquid_animae - prop(a, intellectus_possibilis, something_in_our_soul) ],
      prop(e, intellectus_agens, something_in_our_soul)).
ratio(st(i, 79, 4), obj(5),
      [ si_aliquid_animae_ab_essentia_fluit - if(prop(a, intellectus_agens, something_in_our_soul), prop(a, intellectus_agens, flowing_from_the_essence_of_the_soul)),
        intellectus_agens_inest_per_participationem - prop(e, intellectus_agens, flowing_from_the_essence_of_the_soul) ],
      prop(e, intellectus_agens, something_in_our_soul)).
ratio(st(i, 79, 4), sed_contra,
      [ necesse_in_anima_has_differentias - prop(a, intellectus_agens, something_in_our_soul) ],
      prop(a, intellectus_agens, something_in_our_soul)).
%   Perfect natural things have, besides the universal causes, proper
%   powers derived from them (the sun does not alone generate man); and
%   nothing among lower things is more perfect than the human soul.
ratio(st(i, 79, 4), respondeo(1),
      [ in_rebus_perfectis_propriae_virtutes_inditae - prop(a, perfect_among_lower_things, having_in_itself_a_proper_power_derived_from_the_universal_causes),
        nihil_perfectius_anima_humana - prop(a, anima_humana, perfect_among_lower_things) ],
      prop(a, anima_humana, having_in_itself_a_proper_power_derived_from_the_universal_causes)).
%   We know by experience that we abstract universal forms, which is to
%   make things actually intelligible; and no action belongs to a thing
%   except through a principle formally inherent in it.
ratio(st(i, 79, 4), respondeo(2),
      [ nulla_actio_nisi_per_principium_formaliter_inhaerens - prop(a, the_principle_of_an_action_of_ours, something_in_our_soul),
        experimento_abstrahimus_formas_universales - prop(a, intellectus_agens, the_principle_of_an_action_of_ours) ],
      prop(a, intellectus_agens, something_in_our_soul)).
%   Ad 3: the active intellect is not an object but makes objects in act,
%   which needs also phantasms, disposition of the senses and practice.
ratio(st(i, 79, 4), ad(3),
      [ intellectus_agens_faciens_obiecta_in_actu - prop(a, intellectus_agens, making_objects_actual_and_not_itself_an_object),
        requiritur_praesentia_phantasmatum - prop(a, making_objects_actual_and_not_itself_an_object, requiring_also_phantasms_and_practice_for_understanding) ],
      prop(a, intellectus_agens, requiring_also_phantasms_and_practice_for_understanding)).
%   Ad 4: the soul is actually immaterial but in potency to determinate
%   species; phantasms are the reverse.
ratio(st(i, 79, 4), ad(4),
      [ anima_actu_immaterialis_in_potentia_ad_species - prop(a, anima_humana, actually_immaterial_but_in_potency_to_determinate_species),
        nihil_prohibet_eandem_animam_utramque_virtutem - prop(a, actually_immaterial_but_in_potency_to_determinate_species, having_an_active_and_a_possible_intellect) ],
      prop(a, anima_humana, having_an_active_and_a_possible_intellect)).
%   Ad 5: the essence of the soul is immaterial, created by the supreme
%   intellect.
ratio(st(i, 79, 4), ad(5),
      [ nihil_prohibet_virtutem_participatam_ab_essentia_procedere - prop(a, a_power_participated_from_the_supreme_intellect_by_an_immaterial_essence, flowing_from_the_essence_of_the_soul),
        intellectus_agens_virtus_participata - prop(a, intellectus_agens, a_power_participated_from_the_supreme_intellect_by_an_immaterial_essence) ],
      prop(a, intellectus_agens, flowing_from_the_essence_of_the_soul)).

%   Ad 1: that true light enlightens as a universal cause, from which the
%   soul participates a particular power.
solutio(st(i, 79, 4), 1, distinguo(illuminatio_per_aliquid_altius_anima, sensus(sicut_per_causam_universalem), sensus(quasi_anima_nullam_particularem_virtutem_participet))).
%   Ad 2: said of the intellect in act; or, of the active intellect,
%   because it is not on its part that we sometimes do not understand.
solutio(st(i, 79, 4), 2, distinguo(intellectus_agens_non_aliquando_intelligit, sensus(quia_non_est_ex_parte_intellectus_agentis_quod_quandoque_non_intelligimus), sensus(quasi_intellectus_agens_sit_substantia_semper_actu_intelligens))).
%   Ad 3.
solutio(st(i, 79, 4), 3, distinguo(agens_et_patiens_sufficiunt_ad_agendum, sensus(si_intellectus_agens_compararetur_ad_possibilem_ut_obiectum_agens_ad_potentiam), sensus(cum_se_habeat_ut_faciens_obiecta_in_actu))).
%   Ad 4: not in act and potency with regard to the same.
solutio(st(i, 79, 4), 4, distinguo(nihil_respectu_eiusdem_in_actu_et_potentia, sensus(respectu_eiusdem), sensus(respectu_immaterialitatis_et_determinatarum_specierum))).
%   Ad 5.
solutio(st(i, 79, 4), 5, nego(intellectus_agens_inest_per_participationem)).

st_cite(illuminare_effectus_intellectus_agentis, 'intellectus enim agentis effectus est illuminare ad intelligendum', 'for the effect of the active intellect is to give light for the purpose of understanding').
st_cite(illuminatio_per_aliquid_altius_anima, 'sed hoc fit per aliquid quod est altius anima; secundum illud Ioan. I, erat lux vera, quae illuminat omnem hominem venientem in hunc mundum', 'but this is done by something higher than the soul: according to Jn. 1:9, "He was the true light that enlighteneth every man coming into this world"').
st_cite(intellectus_agens_non_aliquando_intelligit, 'philosophus, in III de anima, attribuit intellectui agenti quod non aliquando intelligit et aliquando non intelligit', 'the Philosopher (De Anima iii, 5) says of the active intellect, "that it does not sometimes understand and sometimes not understand"').
st_cite(anima_aliquando_intelligit_aliquando_non, 'sed anima nostra non semper intelligit; sed aliquando intelligit et aliquando non intelligit', 'but our soul does not always understand: sometimes it understands, sometimes it does not understand').
st_cite(agens_et_patiens_sufficiunt_ad_agendum, 'agens et patiens sufficiunt ad agendum. Si igitur intellectus possibilis est aliquid animae nostrae ... et similiter intellectus agens ... sequitur quod homo semper poterit intelligere cum voluerit', 'agent and patient suffice for action. If, therefore, the passive intellect ... is something belonging to the soul; and also the active intellect ... it follows that a man would always be able to understand when he wished').
st_cite(homo_non_semper_intelligere_potest, 'quod patet esse falsum', 'which is clearly false').
st_cite(intellectus_agens_substantia_actu_ens, 'philosophus dicit, in III de anima, quod intellectus agens est substantia actu ens', 'the Philosopher (De Anima iii, 5) says that the active intellect is a "substance in actual being"').
st_cite(nihil_respectu_eiusdem_in_actu_et_potentia, 'nihil autem est respectu eiusdem in actu et in potentia', 'but nothing can be in potentiality and in act with regard to the same thing').
st_cite(intellectus_possibilis_aliquid_animae, 'si ergo intellectus possibilis, qui est in potentia ad omnia intelligibilia, est aliquid animae nostrae', 'if, therefore, the passive intellect, which is in potentiality to all things intelligible, is something in the soul').
st_cite(si_aliquid_animae_ab_essentia_fluit, 'si intellectus agens est aliquid animae nostrae, oportet quod sit aliqua potentia ... omnis autem potentia fluit ab essentia animae', 'if the active intellect is something in the soul, it must be a power ... but every power flows from the essence of the soul').
st_cite(intellectus_agens_inest_per_participationem, 'et sic non inesset animae per participationem ab aliquo superiori intellectu, quod est inconveniens', 'and thus it would not be in the soul by way of participation from some higher intellect: which is unfitting').
st_cite(necesse_in_anima_has_differentias, 'philosophus dicit, III de anima quod necesse est in anima has esse differentias, scilicet intellectum possibilem, et agentem', 'the Philosopher says (De Anima iii, 5), that "it is necessary for these differences," namely, the passive and active intellect, "to be in the soul"').
st_cite(in_rebus_perfectis_propriae_virtutes_inditae, 'sicut et in aliis rebus naturalibus perfectis, praeter universales causas agentes, sunt propriae virtutes inditae singulis rebus perfectis, ab universalibus agentibus derivatae', 'just as in other perfect natural things, besides the universal active causes, each one is endowed with its proper powers derived from those universal causes').
st_cite(nihil_perfectius_anima_humana, 'nihil autem est perfectius in inferioribus rebus anima humana', 'now among these lower things nothing is more perfect than the human soul').
st_cite(nulla_actio_nisi_per_principium_formaliter_inhaerens, 'nulla autem actio convenit alicui rei, nisi per aliquod principium formaliter ei inhaerens ... ergo oportet virtutem quae est principium huius actionis, esse aliquid in anima', 'now no action belongs to anything except through some principle formally inherent therein ... therefore the power which is the principle of this action must be something in the soul').
st_cite(experimento_abstrahimus_formas_universales, 'et hoc experimento cognoscimus, dum percipimus nos abstrahere formas universales a conditionibus particularibus, quod est facere actu intelligibilia', 'and we know this by experience, since we perceive that we abstract universal forms from their particular conditions, which is to make them actually intelligible').
st_cite(intellectus_agens_faciens_obiecta_in_actu, 'nunc autem non se habet ut obiectum, sed ut faciens obiecta in actu', 'but now the active intellect is not an object, rather is it that whereby the objects are made to be in act').
st_cite(requiritur_praesentia_phantasmatum, 'ad quod requiritur, praeter praesentiam intellectus agentis, praesentia phantasmatum, et bona dispositio virium sensitivarum, et exercitium in huiusmodi opere', 'for which, besides the presence of the active intellect, we require the presence of phantasms, the good disposition of the sensitive powers, and practice in this sort of operation').
st_cite(anima_actu_immaterialis_in_potentia_ad_species, 'anima intellectiva est quidem actu immaterialis, sed est in potentia ad determinatas species rerum', 'the intellectual soul is indeed actually immaterial, but it is in potentiality to determinate species').
st_cite(nihil_prohibet_eandem_animam_utramque_virtutem, 'unde nihil prohibet unam et eandem animam, inquantum est immaterialis in actu, habere aliquam virtutem per quam faciat immaterialia in actu ... et aliam virtutem receptivam huiusmodi specierum', 'wherefore nothing prevents one and the same soul, inasmuch as it is actually immaterial, having one power by which it makes things actually immaterial ... and another power, receptive of such species').
st_cite(nihil_prohibet_virtutem_participatam_ab_essentia_procedere, 'cum essentia animae sit immaterialis, a supremo intellectu creata, nihil prohibet virtutem quae a supremo intellectu participatur ... ab essentia ipsius procedere, sicut et alias eius potentias', 'since the essence of the soul is immaterial, created by the supreme intellect, nothing prevents that power which it derives from the supreme intellect ... flowing from the essence of the soul, in the same way as its other powers').
st_cite(intellectus_agens_virtus_participata, 'virtutem quae a supremo intellectu participatur, per quam abstrahit a materia', 'that power which it derives from the supreme intellect, and whereby it abstracts from matter').

%   ================================================================
%   a.5  Utrum intellectus agens sit unus omnium.

conclusio(st(i, 79, 5), prop(e, intellectus_agens, one_in_all_men)).

ratio(st(i, 79, 5), obj(1),
      [ separatum_non_multiplicatur_secundum_corpora - prop(a, separate_from_the_body, one_in_all_men),
        intellectus_agens_separatus - prop(a, intellectus_agens, separate_from_the_body) ],
      prop(a, intellectus_agens, one_in_all_men)).
ratio(st(i, 79, 5), obj(2),
      [ intellectus_agens_facit_universale - prop(a, intellectus_agens, the_cause_of_the_universal_which_is_one_in_many),
        causa_unitatis_magis_unum - prop(a, the_cause_of_the_universal_which_is_one_in_many, one_in_all_men) ],
      prop(a, intellectus_agens, one_in_all_men)).
ratio(st(i, 79, 5), obj(3),
      [ primis_conceptionibus_assentiunt_per_intellectum_agentem - prop(a, intellectus_agens, that_by_which_all_men_assent_to_the_first_conceptions),
        omnes_homines_conveniunt_in_primis_conceptionibus - prop(a, that_by_which_all_men_assent_to_the_first_conceptions, one_in_all_men) ],
      prop(a, intellectus_agens, one_in_all_men)).
ratio(st(i, 79, 5), sed_contra,
      [ intellectus_agens_sicut_lumen - prop(a, intellectus_agens, like_a_light),
        non_idem_lumen_in_diversis_illuminatis - prop(e, like_a_light, one_in_all_men) ],
      prop(e, intellectus_agens, one_in_all_men)).
%   If the active intellect is a power of the soul, there are as many as
%   there are souls, which are multiplied with men; for one and the same
%   power cannot belong to diverse substances.
ratio(st(i, 79, 5), respondeo,
      [ non_una_virtus_numero_diversarum_substantiarum - prop(e, a_power_of_souls_multiplied_with_men, one_in_all_men),
        intellectus_agens_quaedam_virtus_animae - prop(a, intellectus_agens, a_power_of_souls_multiplied_with_men) ],
      prop(e, intellectus_agens, one_in_all_men)).

%   Ad 1: called separate as the possible intellect is, not being the act
%   of an organ, not as a separate substance.
solutio(st(i, 79, 5), 1, distinguo(intellectus_agens_separatus, sensus(quia_non_est_actus_alicuius_organi_corporalis), sensus(quasi_sit_aliqua_substantia_separata))).
%   Ad 2: it need be one only in relation to all from which it abstracts
%   the universal.
solutio(st(i, 79, 5), 2, distinguo(causa_unitatis_magis_unum, sensus(secundum_habitudinem_ad_omnia_a_quibus_abstrahit_universale), sensus(in_omnibus_habentibus_intellectum))).
%   Ad 3: all of one species share the power that is the principle of
%   the specific action, derived from one principle, not the same in
%   number.
solutio(st(i, 79, 5), 3, distinguo(omnes_homines_conveniunt_in_primis_conceptionibus, sensus(in_virtute_eiusdem_speciei_ab_uno_principio_derivata), sensus(in_virtute_eadem_numero))).

st_cite(separatum_non_multiplicatur_secundum_corpora, 'nihil enim quod est separatum a corpore, multiplicatur secundum multiplicationem corporum', 'for what is separate from the body is not multiplied according to the number of bodies').
st_cite(intellectus_agens_separatus, 'sed intellectus agens est separatus, ut dicitur in III de anima', 'but the active intellect is "separate," as the Philosopher says (De Anima iii, 5)').
st_cite(intellectus_agens_facit_universale, 'intellectus agens facit universale, quod est unum in multis', 'the active intellect is the cause of the universal, which is one in many').
st_cite(causa_unitatis_magis_unum, 'sed illud quod est causa unitatis, magis est unum', 'but that which is the cause of unity is still more itself one').
st_cite(primis_conceptionibus_assentiunt_per_intellectum_agentem, 'his autem assentiunt per intellectum agentem', 'but to these they assent by the active intellect').
st_cite(omnes_homines_conveniunt_in_primis_conceptionibus, 'omnes homines conveniunt in primis conceptionibus intellectus', 'all men agree in the first intellectual concepts').
st_cite(intellectus_agens_sicut_lumen, 'philosophus dicit, in III de anima, quod intellectus agens est sicut lumen', 'the Philosopher says (De Anima iii, 5) that the active intellect is as a light').
st_cite(non_idem_lumen_in_diversis_illuminatis, 'non autem est idem lumen in diversis illuminatis', 'but light is not the same in the various things enlightened').
st_cite(non_una_virtus_numero_diversarum_substantiarum, 'non enim potest esse quod una et eadem virtus numero sit diversarum substantiarum', 'for it is impossible that one same power belong to various substances').
st_cite(intellectus_agens_quaedam_virtus_animae, 'si autem intellectus agens sit aliquid animae, ut quaedam virtus ipsius, necesse est dicere quod sint plures intellectus agentes, secundum pluralitatem animarum, quae multiplicantur secundum multiplicationem hominum', 'but if the active intellect is something belonging to the soul, as one of its powers, we are bound to say that there are as many active intellects as there are souls, which are multiplied according to the number of men').

%   ================================================================
%   a.6  Utrum memoria sit in parte intellectiva.

conclusio(st(i, 79, 6), prop(a, memoria_conservativa, in_the_intellectual_part)).
conclusio(st(i, 79, 6), prop(e, memoria_praeteriti_ut_praeteriti, in_the_intellectual_part)).

ratio(st(i, 79, 6), obj(1),
      [ ad_partem_superiorem_quae_non_communia - prop(e, common_to_man_and_beast, in_the_intellectual_part),
        memoria_hominibus_pecoribusque_communis - prop(a, memoria_conservativa, common_to_man_and_beast) ],
      prop(e, memoria_conservativa, in_the_intellectual_part)).
ratio(st(i, 79, 6), obj(2),
      [ memoria_praeteritorum_sub_determinato_tempore - prop(a, memoria_praeteritorum, knowing_something_under_a_determinate_time),
        hoc_non_est_intellectus_sed_sensus - prop(e, knowing_something_under_a_determinate_time, in_the_intellectual_part) ],
      prop(e, memoria_praeteritorum, in_the_intellectual_part)).
ratio(st(i, 79, 6), obj(3),
      [ in_memoria_conservantur_species_non_cogitatae - prop(a, memoria_conservativa, retaining_species_not_actually_understood),
        intellectus_omnia_intelligit_quorum_species_habet - prop(e, retaining_species_not_actually_understood, in_the_intellectual_part) ],
      prop(e, memoria_conservativa, in_the_intellectual_part)).
ratio(st(i, 79, 6), sed_contra,
      [ memoria_intelligentia_voluntas_una_mens - prop(a, memoria_conservativa, one_mind_with_understanding_and_will),
        una_mens_in_parte_intellectiva - prop(a, one_mind_with_understanding_and_will, in_the_intellectual_part) ],
      prop(a, memoria_conservativa, in_the_intellectual_part)).
%   Against Avicenna: what is received is received according to the mode
%   of the recipient, and the intellect is more stable than corporeal
%   matter, which keeps its forms after it ceases to act through them;
%   so if memory is the power of retaining species, it is in the
%   intellect.
ratio(st(i, 79, 6), respondeo(1),
      [ quod_recipitur_secundum_modum_recipientis - prop(a, more_stable_and_immovable_than_corporeal_matter, retaining_species_not_actually_understood),
        intellectus_magis_stabilis_naturae - prop(a, intellectus_possibilis, more_stable_and_immovable_than_corporeal_matter),
        si_memoria_pro_vi_conservativa - if(prop(a, intellectus_possibilis, retaining_species_not_actually_understood), prop(a, memoria_conservativa, in_the_intellectual_part)) ],
      prop(a, memoria_conservativa, in_the_intellectual_part)).
%   The past as past signifies being under a determinate time, a
%   condition of the particular; it is apprehended by the sensitive part
%   alone.
ratio(st(i, 79, 6), respondeo(2),
      [ praeteritum_ad_conditionem_particularis - prop(e, apprehending_the_past_as_past, in_the_intellectual_part),
        memoria_cuius_obiectum_praeteritum - prop(a, memoria_praeteriti_ut_praeteriti, apprehending_the_past_as_past) ],
      prop(e, memoria_praeteriti_ut_praeteriti, in_the_intellectual_part)).
%   Ad 1: the intellect of itself retains species without a bodily
%   organ; the memorative power, common to us and the beasts, is the act
%   of an organ.
ratio(st(i, 79, 6), ad(1),
      [ intellectus_secundum_seipsum_conservativus - prop(a, memoria_conservativa, retaining_species_without_a_bodily_organ),
        vis_memorativa_actus_organi - prop(e, common_to_man_and_beast, retaining_species_without_a_bodily_organ) ],
      prop(e, memoria_conservativa, common_to_man_and_beast)).
%   Ad 2: on the part of the act, the past is per se in the intellect,
%   which understands that it understood before.
ratio(st(i, 79, 6), ad(2),
      [ intellectus_intelligit_se_prius_intellexisse - prop(a, memoria_praeteritorum, understanding_that_it_understood_before),
        intelligere_suum_intelligere_non_repugnat - prop(a, understanding_that_it_understood_before, in_the_intellectual_part) ],
      prop(a, memoria_praeteritorum, in_the_intellectual_part)).
%   Ad 3: the species is sometimes in the intellect in a middle way
%   between potency and act, as habit.
ratio(st(i, 79, 6), ad(3),
      [ intellectus_in_habitu_conservat_species - prop(a, intellectus_in_habitu, retaining_species_not_actually_understood),
        intellectus_in_habitu_in_parte_intellectiva - prop(a, intellectus_in_habitu, in_the_intellectual_part) ],
      prop(i, retaining_species_not_actually_understood, in_the_intellectual_part)).

%   Ad 1.
solutio(st(i, 79, 6), 1, nego(memoria_hominibus_pecoribusque_communis)).
%   Ad 2: the past belongs per se to the sensitive part on the part of the
%   object; on the part of the act it is in the intellect too.
solutio(st(i, 79, 6), 2, distinguo(hoc_non_est_intellectus_sed_sensus, sensus(ex_parte_obiecti_prout_praeteritum_est_hic_et_nunc), sensus(ex_parte_actus_secundum_quod_intelligit_se_prius_intellexisse))).
%   Ad 3.
solutio(st(i, 79, 6), 3, nego(intellectus_omnia_intelligit_quorum_species_habet)).

st_cite(ad_partem_superiorem_quae_non_communia, 'dicit enim Augustinus, XII de Trin., quod ad partem superiorem animae pertinent quae non sunt hominibus pecoribusque communia', 'for Augustine says (De Trin. xii, 2,3,8) that to the higher part of the soul belongs those things which are not "common to man and beast"').
st_cite(memoria_hominibus_pecoribusque_communis, 'sed memoria est hominibus pecoribusque communis, dicit enim ibidem quod possunt pecora sentire per corporis sensus corporalia, et ea mandare memoriae', 'but memory is common to man and beast, for he says (De Trin. xii, 2,3,8) that "beasts can sense corporeal things through the senses of the body, and commit them to memory"').
st_cite(memoria_praeteritorum_sub_determinato_tempore, 'memoria praeteritorum est. Sed praeteritum dicitur secundum aliquod determinatum tempus. Memoria igitur est cognoscitiva alicuius sub determinato tempore', 'memory is of the past. But the past is said of something with regard to a fixed time. Memory, therefore, knows a thing under a condition of a fixed time').
st_cite(hoc_non_est_intellectus_sed_sensus, 'quod est cognoscere aliquid sub hic et nunc. Hoc autem non est intellectus, sed sensus', 'which involves knowledge under the conditions of "here" and "now." But this is not the province of the intellect, but of the sense').
st_cite(in_memoria_conservantur_species_non_cogitatae, 'in memoria conservantur species rerum quae actu non cogitantur', 'in the memory are preserved the species of those things of which we are not actually thinking').
st_cite(intellectus_omnia_intelligit_quorum_species_habet, 'sed hoc non est possibile accidere in intellectu ... et sic intellectus omnia intelligit in actu, quorum species apud se habet', 'but this cannot happen in the intellect ... and therefore the intellect actually understands all things of which it has the species').
st_cite(memoria_intelligentia_voluntas_una_mens, 'Augustinus dicit, X de Trin., quod memoria, intelligentia et voluntas sunt una mens', 'Augustine says (De Trin. x, 11) that "memory, understanding, and will are one mind"').
st_cite(una_mens_in_parte_intellectiva, '(implicitum:) quod est una mens cum intelligentia et voluntate, est in parte intellectiva', '(implicit:) what is one mind with understanding and will is in the intellectual part').
st_cite(quod_recipitur_secundum_modum_recipientis, 'quod enim recipitur in aliquo, recipitur in eo secundum modum recipientis ... si ergo materia corporalis formas quas recipit, non solum tenet dum per eas agit in actu, sed etiam postquam agere per eas cessaverit; multo fortius intellectus immobiliter et inamissibiliter recipit species intelligibiles', 'for what is received into something is received according to the conditions of the recipient ... if, therefore, corporeal matter holds the forms which it receives, not only while it actually does something through them, but also after ceasing to act through them, much more cogent reason is there for the intellect to receive the species unchangeably and lastingly').
st_cite(intellectus_magis_stabilis_naturae, 'intellectus autem est magis stabilis naturae et immobilis, quam materia corporalis', 'but the intellect is of a more stable nature, and is more immovable than corporeal nature').
st_cite(si_memoria_pro_vi_conservativa, 'sic igitur, si memoria accipiatur solum pro vi conservativa specierum, oportet dicere memoriam esse in intellectiva parte', 'thus, therefore, if we take memory only for the power of retaining species, we must say that it is in the intellectual part').
st_cite(praeteritum_ad_conditionem_particularis, 'memoria in parte intellectiva non erit, sed sensitiva tantum, quae est apprehensiva particularium. Praeteritum enim, ut praeteritum, cum significet esse sub determinato tempore, ad conditionem particularis pertinet', 'then the memory is not in the intellectual, but only in the sensitive part, which apprehends individual things. For past, as past, since it signifies being under a condition of fixed time, is something individual').
st_cite(memoria_cuius_obiectum_praeteritum, 'si vero de ratione memoriae sit quod eius obiectum sit praeteritum, ut praeteritum', 'but if in the notion of memory we include its object as something past').
st_cite(intellectus_secundum_seipsum_conservativus, 'sed intellectus secundum seipsum est conservativus specierum, praeter concomitantiam organi corporalis', 'but the intellect in itself is retentive of species, without the association of any corporeal organ').
st_cite(vis_memorativa_actus_organi, 'species enim conservantur non in parte animae sensitiva tantum, sed magis in coniuncto; cum vis memorativa sit actus organi cuiusdam', 'for species are not retained in the sensitive part of the soul only, but rather in the body and soul united: since the memorative power is the act of some organ').
st_cite(intellectus_intelligit_se_prius_intellexisse, 'sic igitur salvatur ratio memoriae, quantum ad hoc quod est praeteritorum, in intellectu, secundum quod intelligit se prius intellexisse', 'in this way, then, the notion of memory, in as far as it regards past events, is preserved in the intellect, forasmuch as it understands that it previously understood').
st_cite(intelligere_suum_intelligere_non_repugnat, 'et hoc non repugnat intellectualitati, quia huiusmodi intelligere, quamvis sit quoddam particulare, tamen est immaterialis actus', 'and this is not incompatible with the intellectual nature: for such an act of understanding, though something individual, is yet an immaterial act').
st_cite(intellectus_in_habitu_conservat_species, 'aliquando medio modo se habet inter potentiam et actum, et tunc dicitur esse intellectus in habitu. Et secundum hunc modum intellectus conservat species, etiam quando actu non intelligit', 'and sometimes the intelligible species is in a middle state, between potentiality and act: and then we have habitual knowledge. In this way the intellect retains the species, even when it does not understand in act').
st_cite(intellectus_in_habitu_in_parte_intellectiva, '(implicitum:) intellectus in habitu est in parte intellectiva', '(implicit:) the intellect in habit is in the intellectual part').

%   ================================================================
%   a.7  Utrum memoria sit alia potentia ab intellectu.

conclusio(st(i, 79, 7), prop(e, intellectus_possibilis, differentiated_by_the_differences_of_beings)).
conclusio(st(i, 79, 7), prop(e, memoria_intellectiva, a_power_other_than_the_intellect)).

ratio(st(i, 79, 7), obj(1),
      [ augustinus_ponit_in_mente_memoriam_intelligentiam_voluntatem - if(prop(a, memoria_intellectiva, a_power_other_than_the_will), prop(a, memoria_intellectiva, a_power_other_than_the_intellect)),
        memoria_alia_potentia_a_voluntate - prop(a, memoria_intellectiva, a_power_other_than_the_will) ],
      prop(a, memoria_intellectiva, a_power_other_than_the_intellect)).
ratio(st(i, 79, 7), obj(2),
      [ eadem_ratio_distinctionis_sensitivae_et_intellectivae - if(prop(a, memoria_sensitiva, a_power_other_than_sense), prop(a, memoria_intellectiva, a_power_other_than_the_intellect)),
        memoria_in_parte_sensitiva_alia_a_sensu - prop(a, memoria_sensitiva, a_power_other_than_sense) ],
      prop(a, memoria_intellectiva, a_power_other_than_the_intellect)).
ratio(st(i, 79, 7), obj(3),
      [ unum_eorum_ab_alio_oritur - prop(a, memoria_intellectiva, that_from_which_understanding_arises_as_its_equal),
        hoc_esse_non_posset_si_eadem_potentia - prop(a, that_from_which_understanding_arises_as_its_equal, a_power_other_than_the_intellect) ],
      prop(a, memoria_intellectiva, a_power_other_than_the_intellect)).
ratio(st(i, 79, 7), sed_contra,
      [ de_ratione_memoriae_thesaurus_specierum - prop(a, memoria_intellectiva, the_storehouse_of_species),
        philosophus_attribuit_hoc_intellectui - prop(e, the_storehouse_of_species, a_power_other_than_the_intellect) ],
      prop(e, memoria_intellectiva, a_power_other_than_the_intellect)).
%   A power directed to its object under a common ratio is not
%   differentiated by the particular differences of the object; and the
%   intellect regards its object under the common ratio of being.
ratio(st(i, 79, 7), respondeo(1),
      [ potentia_secundum_communem_rationem_obiecti_non_diversificatur - prop(e, regarding_its_object_under_the_common_ratio_of_being, differentiated_by_the_differences_of_beings),
        intellectus_possibilis_quo_est_omnia_fieri - prop(a, intellectus_possibilis, regarding_its_object_under_the_common_ratio_of_being) ],
      prop(e, intellectus_possibilis, differentiated_by_the_differences_of_beings)).
%   So there can be no other difference of powers in the intellect than
%   possible and active; and to retain belongs to the passive power, as
%   to receive.
ratio(st(i, 79, 7), respondeo(2),
      [ nulla_alia_differentia_nisi_possibilis_et_agentis - prop(e, belonging_to_the_passive_power_of_the_intellect, a_power_other_than_the_intellect),
        ad_rationem_potentiae_passivae_pertinet_conservare - prop(a, memoria_intellectiva, belonging_to_the_passive_power_of_the_intellect) ],
      prop(e, memoria_intellectiva, a_power_other_than_the_intellect)).
%   Ad 1: Augustine takes memory for the soul's habitual retention, not
%   for a third power.
ratio(st(i, 79, 7), ad(1),
      [ memoriam_accipit_pro_habituali_retentione - prop(a, memoria_augustini, the_habitual_retention_of_the_soul),
        habitualis_retentio_non_alia_potentia - prop(e, the_habitual_retention_of_the_soul, a_power_other_than_the_intellect) ],
      prop(e, memoria_augustini, a_power_other_than_the_intellect)).
%   Ad 2: past and present differentiate the sensitive powers, not the
%   intellectual.
ratio(st(i, 79, 7), ad(2),
      [ praeteritum_et_praesens_non_diversificant_intellectivas - prop(e, an_intellectual_power, differentiated_by_past_and_present),
        memoria_intellectiva_potentia_intellectiva - prop(a, memoria_intellectiva, an_intellectual_power) ],
      prop(e, memoria_intellectiva, differentiated_by_past_and_present)).

%   Ad 1.
solutio(st(i, 79, 7), 1, distinguo(augustinus_ponit_in_mente_memoriam_intelligentiam_voluntatem, sensus(si_ista_tria_accipiantur_pro_tribus_potentiis), sensus(secundum_intentionem_augustini_qui_memoriam_accipit_pro_habituali_retentione))).
%   Ad 2.
solutio(st(i, 79, 7), 2, nego(eadem_ratio_distinctionis_sensitivae_et_intellectivae)).
%   Ad 3: understanding arises from memory as act from habit, and so is
%   equal to it, not as power from power.
solutio(st(i, 79, 7), 3, distinguo(hoc_esse_non_posset_si_eadem_potentia, sensus(si_oriatur_sicut_potentia_a_potentia), sensus(si_oriatur_sicut_actus_ex_habitu))).

st_cite(augustinus_ponit_in_mente_memoriam_intelligentiam_voluntatem, 'Augustinus enim, in X de Trin., ponit in mente memoriam, intelligentiam et voluntatem ... ergo similiter est alia ab intellectu', 'for Augustine (De Trin. x, 11) assigns to the soul memory, understanding, and will ... therefore it is also distinct from the intellect').
st_cite(memoria_alia_potentia_a_voluntate, 'manifestum est autem quod memoria est alia potentia a voluntate', 'but it is clear that the memory is a distinct power from the will').
st_cite(eadem_ratio_distinctionis_sensitivae_et_intellectivae, 'eadem ratio distinctionis est potentiarum sensitivae partis et intellectivae', 'the reason of distinction among the powers in the sensitive part is the same as in the intellectual part').
st_cite(memoria_in_parte_sensitiva_alia_a_sensu, 'sed memoria in parte sensitiva est alia potentia a sensu, ut supra dictum est', 'but memory in the sensitive part is distinct from sense, as we have said').
st_cite(unum_eorum_ab_alio_oritur, 'secundum Augustinum, memoria, intelligentia et voluntas sunt sibi invicem aequalia, et unum eorum ab alio oritur', 'according to Augustine (De Trin. x, 11; xi, 7), memory, understanding, and will are equal to one another, and one flows from the other').
st_cite(hoc_esse_non_posset_si_eadem_potentia, 'hoc autem esse non posset, si memoria esset eadem potentia cum intellectu', 'but this could not be if memory and intellect were the same power').
st_cite(de_ratione_memoriae_thesaurus_specierum, 'de ratione memoriae est, quod sit thesaurus vel locus conservativus specierum', 'from its nature the memory is the treasury or storehouse of species').
st_cite(philosophus_attribuit_hoc_intellectui, 'hoc autem philosophus, in III de anima, attribuit intellectui, ut dictum est', 'but the Philosopher (De Anima iii) attributes this to the intellect, as we have said').
st_cite(potentia_secundum_communem_rationem_obiecti_non_diversificatur, 'si aliqua potentia secundum propriam rationem ordinetur ad aliquod obiectum secundum communem rationem obiecti, non diversificabitur illa potentia secundum diversitates particularium differentiarum', 'if any power by its nature be directed to an object according to the common ratio of the object, that power will not be differentiated according to the individual differences of that object').
st_cite(intellectus_possibilis_quo_est_omnia_fieri, 'intellectus autem respicit suum obiectum secundum communem rationem entis; eo quod intellectus possibilis est quo est omnia fieri', 'now, the intellect regards its object under the common ratio of being: since the passive intellect is that "in which all are in potentiality"').
st_cite(nulla_alia_differentia_nisi_possibilis_et_agentis, 'sic igitur nulla alia differentia potentiarum in intellectu esse potest, nisi possibilis et agentis', 'therefore there can be no other difference of powers in the intellect, but that of passive and active').
st_cite(ad_rationem_potentiae_passivae_pertinet_conservare, 'unde patet quod memoria non est alia potentia ab intellectu, ad rationem enim potentiae passivae pertinet conservare, sicut et recipere', 'wherefore it is clear that memory is not a distinct power from the intellect: for it belongs to the nature of a passive power to retain as well as to receive').
st_cite(memoriam_accipit_pro_habituali_retentione, 'ex quo patet quod ista tria non accipit Augustinus pro tribus potentiis; sed memoriam accipit pro habituali animae retentione', 'wherefore it is clear that Augustine does not take the above three for three powers; but by memory he understands the soul\'s habit of retention').
st_cite(habitualis_retentio_non_alia_potentia, '(implicitum:) habitualis animae retentio non est alia potentia ab intellectu', '(implicit:) the soul\'s habit of retention is not a power distinct from the intellect').
st_cite(praeteritum_et_praesens_non_diversificant_intellectivas, 'praeteritum et praesens possunt esse propriae differentiae potentiarum sensitivarum diversificativae; non autem potentiarum intellectivarum', 'past and present may differentiate the sensitive powers, but not the intellectual powers').
st_cite(memoria_intellectiva_potentia_intellectiva, '(implicitum:) memoria intellectiva est potentia intellectiva', '(implicit:) the intellectual memory is an intellectual power').

%   ================================================================
%   a.8  Utrum ratio sit alia potentia ab intellectu.

conclusio(st(i, 79, 8), prop(e, ratio_in_homine, a_power_other_than_the_intellect)).

ratio(st(i, 79, 8), obj(1),
      [ prius_sensus_deinde_imaginatio_deinde_ratio - prop(a, ratio_in_homine, distinguished_from_the_intellect_in_the_order_of_ascent),
        sicut_imaginatio_a_ratione - prop(a, distinguished_from_the_intellect_in_the_order_of_ascent, a_power_other_than_the_intellect) ],
      prop(a, ratio_in_homine, a_power_other_than_the_intellect)).
ratio(st(i, 79, 8), obj(2),
      [ intellectus_ad_rationem_sicut_aeternitas_ad_tempus - prop(a, ratio_in_homine, compared_to_the_intellect_as_time_to_eternity),
        non_eiusdem_virtutis_esse_in_aeternitate_et_tempore - prop(a, compared_to_the_intellect_as_time_to_eternity, a_power_other_than_the_intellect) ],
      prop(a, ratio_in_homine, a_power_other_than_the_intellect)).
ratio(st(i, 79, 8), obj(3),
      [ pari_ratione_alia_ab_intellectu - if(prop(a, ratio_in_homine, a_power_other_than_sense), prop(a, ratio_in_homine, a_power_other_than_the_intellect)),
        ratio_propria_hominis_alia_a_sensu - prop(a, ratio_in_homine, a_power_other_than_sense) ],
      prop(a, ratio_in_homine, a_power_other_than_the_intellect)).
ratio(st(i, 79, 8), sed_contra,
      [ quo_homo_antecellit_est_ratio_vel_mens - prop(a, ratio_in_homine, that_in_which_man_excels_irrational_animals),
        ratio_et_intellectus_et_mens_una_potentia - prop(e, that_in_which_man_excels_irrational_animals, a_power_other_than_the_intellect) ],
      prop(e, ratio_in_homine, a_power_other_than_the_intellect)).
%   To reason is to advance from one thing understood to another;
%   reasoning is compared to understanding as movement to rest; and rest
%   and movement belong to one and the same power, even in natural
%   things.
ratio(st(i, 79, 8), respondeo,
      [ quiescere_et_moveri_ad_unam_potentiam - prop(e, compared_to_understanding_as_movement_to_rest, a_power_other_than_the_intellect),
        ratiocinari_comparatur_ad_intelligere_sicut_moveri_ad_quiescere - prop(a, ratio_in_homine, compared_to_understanding_as_movement_to_rest) ],
      prop(e, ratio_in_homine, a_power_other_than_the_intellect)).
%   Ad 3: man attains, though imperfectly, the truth the angels know; the
%   angels' power of knowing is to reason as perfect to imperfect.
ratio(st(i, 79, 8), ad(3),
      [ vis_angelorum_ut_perfectum_ad_imperfectum - prop(a, ratio_in_homine, related_to_the_angelic_power_of_knowing_as_imperfect_to_perfect),
        non_alterius_generis - prop(e, related_to_the_angelic_power_of_knowing_as_imperfect_to_perfect, a_power_of_another_genus_than_the_intellect) ],
      prop(e, ratio_in_homine, a_power_of_another_genus_than_the_intellect)).

%   Ad 1: the enumeration follows the order of acts, not the distinction
%   of powers.
solutio(st(i, 79, 8), 1, distinguo(sicut_imaginatio_a_ratione, sensus(secundum_distinctionem_potentiarum), sensus(secundum_ordinem_actuum))).
%   Ad 2: eternity is to time as the immovable to the movable.
solutio(st(i, 79, 8), 2, distinguo(non_eiusdem_virtutis_esse_in_aeternitate_et_tempore, sensus(de_esse_in_aeternitate_et_in_tempore_proprie_dicto), sensus(de_comparatione_immobilis_ad_mobile))).
%   Ad 3.
solutio(st(i, 79, 8), 3, nego(pari_ratione_alia_ab_intellectu)).

st_cite(prius_sensus_deinde_imaginatio_deinde_ratio, 'in libro enim de spiritu et anima dicitur, cum ab inferioribus ad superiora ascendere volumus, prius occurrit nobis sensus, deinde imaginatio, deinde ratio, deinde intellectus', 'for it is stated in De Spiritu et Anima that "when we wish to rise from lower things to higher, first the sense comes to our aid, then imagination, then reason, then the intellect"').
st_cite(sicut_imaginatio_a_ratione, 'est ergo alia potentia ratio ab intellectu, sicut imaginatio a ratione', 'therefore the reason is distinct from the intellect, as imagination is from sense').
st_cite(intellectus_ad_rationem_sicut_aeternitas_ad_tempus, 'Boetius dicit, in libro de Consol., quod intellectus comparatur ad rationem sicut aeternitas ad tempus', 'Boethius says (De Consol. iv, 6), that intellect is compared to reason, as eternity to time').
st_cite(non_eiusdem_virtutis_esse_in_aeternitate_et_tempore, 'sed non est eiusdem virtutis esse in aeternitate et esse in tempore', 'but it does not belong to the same power to be in eternity and to be in time').
st_cite(pari_ratione_alia_ab_intellectu, 'ergo pari ratione est alia potentia ab intellectu, qui proprie convenit Angelis, unde et intellectuales dicuntur', 'therefore is it equally true to say that it is distinct from the intellect, which properly belongs to the angel: whence they are called intellectual').
st_cite(ratio_propria_hominis_alia_a_sensu, 'sed ratio, quae est propria hominis, qua animal rationale dicitur, est alia potentia a sensu', 'but reason, which is proper to man, whence he is called a rational animal, is a power distinct from sense').
st_cite(quo_homo_antecellit_est_ratio_vel_mens, 'Augustinus dicit, III super Gen. ad Litt., quod illud quo homo irrationabilibus animalibus antecellit, est ratio, vel mens, vel intelligentia, vel si quo alio vocabulo commodius appellatur', 'Augustine says (Gen. ad lit. iii, 20) that "that in which man excels irrational animals is reason, or mind, or intelligence or whatever appropriate name we like to give it"').
st_cite(ratio_et_intellectus_et_mens_una_potentia, '(implicitum:) illud quo homo irrationabilibus animalibus antecellit, una potentia est, sive ratio sive intellectus sive mens dicatur', '(implicit:) that in which man excels irrational animals is one power, whether it be called reason, intellect or mind').
st_cite(quiescere_et_moveri_ad_unam_potentiam, 'manifestum est autem quod quiescere et moveri non reducuntur ad diversas potentias, sed ad unam et eandem ... multo ergo magis per eandem potentiam intelligimus et ratiocinamur', 'now it is clear that rest and movement are not to be referred to different powers, but to one and the same ... much more, therefore, by the same power do we understand and reason').
st_cite(ratiocinari_comparatur_ad_intelligere_sicut_moveri_ad_quiescere, 'patet ergo quod ratiocinari comparatur ad intelligere sicut moveri ad quiescere, vel acquirere ad habere', 'reasoning, therefore, is compared to understanding, as movement is to rest, or acquisition to possession').
st_cite(vis_angelorum_ut_perfectum_ad_imperfectum, 'homo vero attingit ad cognoscendam intelligibilem veritatem, quam Angeli cognoscunt; sed imperfecte', 'but man attains, although imperfectly, to the knowledge of intelligible truth, which angels know').
st_cite(non_alterius_generis, 'et ideo vis cognoscitiva Angelorum non est alterius generis a vi cognoscitiva rationis, sed comparatur ad ipsam ut perfectum ad imperfectum', 'therefore in the angels the power of knowledge is not of a different genus from that which is in the human reason, but is compared to it as the perfect to the imperfect').

%   ================================================================
%   a.9  Utrum ratio superior et inferior sint diversae potentiae.

conclusio(st(i, 79, 9), prop(e, ratio_superior_et_inferior, two_powers)).

ratio(st(i, 79, 9), obj(1),
      [ imago_trinitatis_in_superiori_parte_rationis - prop(a, ratio_superior_et_inferior, two_parts_of_the_soul),
        partes_animae_ipsae_potentiae - prop(a, two_parts_of_the_soul, two_powers) ],
      prop(a, ratio_superior_et_inferior, two_powers)).
ratio(st(i, 79, 9), obj(2),
      [ ratio_inferior_oritur_a_superiori - prop(a, ratio_superior_et_inferior, related_as_what_rules_and_what_arises_from_it),
        nihil_oritur_a_seipso - prop(a, related_as_what_rules_and_what_arises_from_it, two_powers) ],
      prop(a, ratio_superior_et_inferior, two_powers)).
ratio(st(i, 79, 9), obj(3),
      [ scientificum_aliud_ab_opinativo - prop(a, scientificum_et_ratiocinativum, two_powers),
        idem_scientificum_et_ratio_superior - if(prop(a, scientificum_et_ratiocinativum, two_powers), prop(a, ratio_superior_et_inferior, two_powers)) ],
      prop(a, ratio_superior_et_inferior, two_powers)).
ratio(st(i, 79, 9), obj(4),
      [ opinativum_aliud_a_mente - prop(a, ratio_superior_et_inferior, distinguished_as_opinion_and_the_judging_mind),
        ex_imaginatione_fit_opinio - prop(a, distinguished_as_opinion_and_the_judging_mind, two_powers) ],
      prop(a, ratio_superior_et_inferior, two_powers)).
ratio(st(i, 79, 9), sed_contra,
      [ non_nisi_per_officia_distinguuntur - prop(a, ratio_superior_et_inferior, distinguished_only_by_their_functions),
        per_officia_distincta_non_duae_potentiae - prop(e, distinguished_only_by_their_functions, two_powers) ],
      prop(e, ratio_superior_et_inferior, two_powers)).
%   The eternal and the temporal are each the medium of knowing the
%   other; and the act of reason is a movement in which the same movable
%   passes through the medium and reaches the term.
ratio(st(i, 79, 9), respondeo,
      [ eadem_potentia_ad_quam_pertinet_medium_et_ultimum - prop(e, related_as_medium_and_term_of_one_movement_of_reason, two_powers),
        temporalia_et_aeterna_unum_medium_ad_alterum - prop(a, ratio_superior_et_inferior, related_as_medium_and_term_of_one_movement_of_reason) ],
      prop(e, ratio_superior_et_inferior, two_powers)).

%   Ad 1: anything can be called a part by any division; they are called
%   parts as reason is divided by its functions.
solutio(st(i, 79, 9), 1, distinguo(partes_animae_ipsae_potentiae, sensus(de_partibus_secundum_distinctionem_potentiarum), sensus(de_partitionibus_secundum_diversa_officia))).
%   Ad 2: the lower reason is drawn from the higher as its principles are
%   drawn from the principles of the higher.
solutio(st(i, 79, 9), 2, distinguo(ratio_inferior_oritur_a_superiori, sensus(inquantum_principia_inferioris_deducuntur_a_principiis_superioris), sensus(quasi_potentia_ex_potentia_oriatur))).
%   Ad 3: the Philosopher puts two particles of the soul not as two
%   powers, but by their different aptitude for diverse habits.
solutio(st(i, 79, 9), 3, distinguo(scientificum_aliud_ab_opinativo, sensus(secundum_diversam_aptitudinem_ad_recipiendum_diversos_habitus), sensus(quasi_sint_duae_potentiae))).
%   Ad 4: Damascene's distinction is by the diversity of acts.
solutio(st(i, 79, 9), 4, distinguo(ex_imaginatione_fit_opinio, sensus(si_distinctio_sit_secundum_diversitatem_potentiarum), sensus(cum_distinctio_sit_secundum_diversitatem_actuum))).

st_cite(imago_trinitatis_in_superiori_parte_rationis, 'dicit enim Augustinus, XII de Trin., quod imago Trinitatis est in superiori parte rationis, non autem in inferiori', 'for Augustine says (De Trin. xii, 4,7), that the image of the Trinity is in the higher part of the reason, and not in the lower').
st_cite(partes_animae_ipsae_potentiae, 'sed partes animae sunt ipsae eius potentiae', 'but the parts of the soul are its powers').
st_cite(ratio_inferior_oritur_a_superiori, 'sed ratio inferior oritur a superiori, et ab ea regulatur et dirigitur', 'now, the lower reason flows from the higher, and is ruled and directed by it').
st_cite(nihil_oritur_a_seipso, 'nihil oritur a seipso', 'nothing flows from itself').
st_cite(scientificum_aliud_ab_opinativo, 'philosophus dicit, in VI Ethic., quod scientificum animae quo cognoscit anima necessaria, est aliud principium et alia pars animae ab opinativo et ratiocinativo, quo cognoscit contingentia', 'the Philosopher says (Ethic. vi, 1) that "the scientific part" of the soul, by which the soul knows necessary things, is another principle, and another part from the "opinionative" and "reasoning" part by which it knows contingent things').
st_cite(idem_scientificum_et_ratio_superior, 'cum autem idem sit necessarium quod aeternum, et temporale idem quod contingens; videtur quod idem sit quod philosophus vocat scientificum, et superior pars rationis ... et quod idem sit quod philosophus vocat ratiocinativum vel opinativum, et inferior ratio', 'since, therefore, necessary is the same as eternal, and temporal the same as contingent, it seems that what the Philosopher calls the "scientific" part must be the same as the higher reason ... and that what the Philosopher calls the "reasoning" or "opinionative" part is the same as the lower reason').
st_cite(opinativum_aliud_a_mente, 'sic igitur opinativum, quod est ratio inferior, est aliud a mente et intellectu, per quod potest intelligi ratio superior', 'therefore the opinionative power, which is the lower reason, is distinct from the mind and the intellect, by which we may understand the higher reason').
st_cite(ex_imaginatione_fit_opinio, 'Damascenus dicit quod ex imaginatione fit opinio; deinde mens, diiudicans opinionem sive vera sit sive falsa, diiudicat veritatem', 'Damascene says (De Fide Orth. ii) that "opinion rises from the imagination: then the mind by judging of the truth or error of the opinion discovers the truth"').
st_cite(non_nisi_per_officia_distinguuntur, 'Augustinus dicit, XII de Trin., quod ratio superior et inferior non nisi per officia distinguuntur', 'Augustine says (De Trin. xii, 4) that "the higher and lower reason are only distinct by their functions"').
st_cite(per_officia_distincta_non_duae_potentiae, '(implicitum:) quae non nisi per officia distinguuntur, non sunt duae potentiae', '(implicit:) what are distinct only by their functions are not two powers').
st_cite(eadem_potentia_ad_quam_pertinet_medium_et_ultimum, 'sed eadem potentia rationis est, ad quam pertinet et medium et ultimum. Est enim actus rationis quasi quidam motus de uno in aliud perveniens, idem autem est mobile quod pertransiens medium pertingit ad terminum', 'but the power of the reason is such that both medium and term belong to it. For the act of the reason is, as it were, a movement from one thing to another. But the same movable thing passes through the medium and reaches the end').
st_cite(temporalia_et_aeterna_unum_medium_ad_alterum, 'haec autem duo, scilicet temporalia et aeterna, comparantur ad cognitionem nostram hoc modo, quod unum eorum est medium ad cognoscendum alterum', 'now these two—namely, eternal and temporal—are related to our knowledge in this way, that one of them is the means of knowing the other').

%   ================================================================
%   a.10  Utrum intelligentia sit alia potentia praeter intellectum.

conclusio(st(i, 79, 10), prop(e, intelligentia, a_power_other_than_the_intellect)).

ratio(st(i, 79, 10), obj(1),
      [ deinde_intellectus_et_postea_intelligentia - prop(a, intelligentia, distinguished_from_the_intellect_in_the_order_of_ascent),
        imaginatio_et_sensus_diversae_potentiae - prop(a, distinguished_from_the_intellect_in_the_order_of_ascent, a_power_other_than_the_intellect) ],
      prop(a, intelligentia, a_power_other_than_the_intellect)).
ratio(st(i, 79, 10), obj(2),
      [ aliter_ratio_aliter_intelligentia_intuetur - prop(a, intelligentia, considering_man_otherwise_than_reason),
        intellectus_eadem_potentia_cum_ratione - prop(a, considering_man_otherwise_than_reason, a_power_other_than_the_intellect) ],
      prop(a, intelligentia, a_power_other_than_the_intellect)).
ratio(st(i, 79, 10), obj(3),
      [ actus_sunt_praevii_potentiis - prop(a, an_act_divided_from_the_other_acts_attributed_to_the_intellect, a_power_other_than_the_intellect),
        intelligentia_actus_ab_aliis_divisus - prop(a, intelligentia, an_act_divided_from_the_other_acts_attributed_to_the_intellect) ],
      prop(a, intelligentia, a_power_other_than_the_intellect)).
ratio(st(i, 79, 10), sed_contra,
      [ intelligentia_indivisibilium_est - prop(a, intelligentia, of_indivisible_things_in_which_there_is_nothing_false),
        huiusmodi_cognoscere_pertinet_ad_intellectum - prop(e, of_indivisible_things_in_which_there_is_nothing_false, a_power_other_than_the_intellect) ],
      prop(e, intelligentia, a_power_other_than_the_intellect)).
%   "Intelligence" properly signifies the very act of the intellect, and
%   is distinguished from the intellect as act from power.
ratio(st(i, 79, 10), respondeo,
      [ intelligentia_distinguitur_sicut_actus_a_potentia - prop(e, the_very_act_of_the_intellect, a_power_other_than_the_intellect),
        intelligentia_proprie_significat_actum - prop(a, intelligentia, the_very_act_of_the_intellect) ],
      prop(e, intelligentia, a_power_other_than_the_intellect)).

%   Ad 1: if the authority is received, intelligence is put for the act
%   of the intellect, and divided against it as act against power.
solutio(st(i, 79, 10), 1, distinguo(imaginatio_et_sensus_diversae_potentiae, sensus(de_distinctis_sicut_potentia_a_potentia), sensus(de_distinctis_sicut_actus_a_potentia))).
%   Ad 2: Boethius takes intelligence for the act of the intellect that
%   transcends the act of reason.
solutio(st(i, 79, 10), 2, distinguo(aliter_ratio_aliter_intelligentia_intuetur, sensus(pro_actu_intellectus_qui_transcendit_actum_rationis), sensus(pro_potentia_alia_ab_intellectu))).
%   Ad 3: all the acts Damascene lists are of one power; only a
%   difference of acts that cannot be reduced to the same principle
%   diversifies powers.
solutio(st(i, 79, 10), 3, distinguo(actus_sunt_praevii_potentiis, sensus(de_differentia_actuum_quae_non_potest_reduci_in_idem_principium), sensus(de_differentia_actuum_quae_reducitur_in_idem_principium))).

st_cite(deinde_intellectus_et_postea_intelligentia, 'dicitur enim in libro de spiritu et anima, quod cum ab inferioribus ad superiora ascendere volumus, prius occurrit nobis sensus, deinde imaginatio, deinde ratio, postea intellectus, et postea intelligentia', 'for we read in De Spiritu et Anima that "when we wish to rise from lower to higher things, first the sense comes to our aid, then imagination, then reason, then intellect, and afterwards intelligence"').
st_cite(imaginatio_et_sensus_diversae_potentiae, 'sed imaginatio et sensus sunt diversae potentiae. Ergo et intellectus et intelligentia', 'but imagination and sense are distinct powers. Therefore also intellect and intelligence are distinct').
st_cite(aliter_ratio_aliter_intelligentia_intuetur, 'Boetius dicit, in V de Consol., quod ipsum hominem aliter sensus, aliter imaginatio, aliter ratio, aliter intelligentia intuetur', 'Boethius says (De Consol. v, 4) that "sense considers man in one way, imagination in another, reason in another, intelligence in another"').
st_cite(intellectus_eadem_potentia_cum_ratione, 'sed intellectus est eadem potentia cum ratione', 'but intellect is the same power as reason').
st_cite(actus_sunt_praevii_potentiis, 'actus sunt praevii potentiis, ut dicitur in II de anima', '"actions came before powers," as the Philosopher says (De Anima ii, 4)').
st_cite(intelligentia_actus_ab_aliis_divisus, 'sed intelligentia est quidam actus ab aliis actibus qui attribuuntur intellectui divisus. Dicit enim Damascenus quod primus motus intelligentia dicitur', 'but intelligence is an act separate from others attributed to the intellect. For Damascene says (De Fide Orth. ii) that "the first movement is called intelligence"').
st_cite(intelligentia_indivisibilium_est, 'philosophus dicit, in III de anima, quod intelligentia indivisibilium est, in quibus non est falsum', 'the Philosopher says (De Anima iii, 6) that "intelligence is of indivisible things in which there is nothing false"').
st_cite(huiusmodi_cognoscere_pertinet_ad_intellectum, 'sed huiusmodi cognoscere pertinet ad intellectum', 'but the knowledge of these things belongs to the intellect').
st_cite(intelligentia_distinguitur_sicut_actus_a_potentia, 'sic ergo intelligentia ab intellectu non distinguitur sicut potentia a potentia; sed sicut actus a potentia', 'thus intelligence is not distinct from intellect, as power is from power; but as act is from power').
st_cite(intelligentia_proprie_significat_actum, 'hoc nomen intelligentia proprie significat ipsum actum intellectus qui est intelligere', 'this word "intelligence" properly signifies the intellect\'s very act, which is to understand').

%   ================================================================
%   a.11  Utrum intellectus speculativus et practicus sint diversae
%   potentiae.

conclusio(st(i, 79, 11), prop(e, intellectus_speculativus_et_practicus, two_powers)).

ratio(st(i, 79, 11), obj(1),
      [ speculativus_apprehensivus_practicus_motivus - prop(a, intellectus_speculativus_et_practicus, apprehensive_and_motive_respectively),
        apprehensivum_et_motivum_diversa_genera - prop(a, apprehensive_and_motive_respectively, two_powers) ],
      prop(a, intellectus_speculativus_et_practicus, two_powers)).
ratio(st(i, 79, 11), obj(2),
      [ obiectum_speculativi_verum_practici_bonum - prop(a, intellectus_speculativus_et_practicus, having_objects_differing_in_ratio_as_the_true_and_the_good),
        diversa_ratio_obiecti_diversificat_potentiam - prop(a, having_objects_differing_in_ratio_as_the_true_and_the_good, two_powers) ],
      prop(a, intellectus_speculativus_et_practicus, two_powers)).
ratio(st(i, 79, 11), obj(3),
      [ practicus_ad_speculativum_sicut_aestimativa_ad_imaginativam - if(prop(a, aestimativa_et_imaginativa, two_powers), prop(a, intellectus_speculativus_et_practicus, two_powers)),
        aestimativa_differt_ab_imaginativa - prop(a, aestimativa_et_imaginativa, two_powers) ],
      prop(a, intellectus_speculativus_et_practicus, two_powers)).
ratio(st(i, 79, 11), sed_contra,
      [ speculativus_per_extensionem_fit_practicus - prop(a, intellectus_speculativus_et_practicus, related_as_one_becoming_the_other_by_extension),
        una_potentia_non_mutatur_in_aliam - prop(e, related_as_one_becoming_the_other_by_extension, two_powers) ],
      prop(e, intellectus_speculativus_et_practicus, two_powers)).
%   What is accidental to the ratio of the object does not diversify a
%   power; and it is accidental to a thing apprehended to be directed to
%   operation or not, by which alone they differ.
ratio(st(i, 79, 11), respondeo,
      [ quod_accidentaliter_se_habet_non_diversificat_potentiam - prop(e, differing_by_what_is_accidental_to_the_ratio_of_the_object, two_powers),
        accidit_apprehenso_quod_ordinetur_ad_opus - prop(a, intellectus_speculativus_et_practicus, differing_by_what_is_accidental_to_the_ratio_of_the_object) ],
      prop(e, intellectus_speculativus_et_practicus, two_powers)).
%   Ad 3: many differences diversify the sensitive powers which do not
%   diversify the intellectual.
ratio(st(i, 79, 11), ad(3),
      [ multae_differentiae_non_diversificant_intellectivas - prop(e, an_intellectual_power, differentiated_by_differences_that_differentiate_the_sensitive_powers),
        intellectus_practicus_potentia_intellectiva - prop(a, intellectus_practicus, an_intellectual_power) ],
      prop(e, intellectus_practicus, differentiated_by_differences_that_differentiate_the_sensitive_powers)).

%   Ad 1: the practical intellect is motive as directing movement, not as
%   executing it.
solutio(st(i, 79, 11), 1, distinguo(speculativus_apprehensivus_practicus_motivus, sensus(quasi_dirigens_ad_motum_secundum_modum_suae_apprehensionis), sensus(quasi_exequens_motum))).
%   Ad 2: the true and the good include each other; the object of the
%   practical intellect is the good directed to operation, under the
%   aspect of the true.
solutio(st(i, 79, 11), 2, distinguo(obiectum_speculativi_verum_practici_bonum, sensus(de_bono_ordinabili_ad_opus_sub_ratione_veri), sensus(quasi_verum_et_bonum_differant_ut_diversae_rationes_obiecti_intellectus))).
%   Ad 3.
solutio(st(i, 79, 11), 3, nego(practicus_ad_speculativum_sicut_aestimativa_ad_imaginativam)).

st_cite(speculativus_apprehensivus_practicus_motivus, 'sed intellectus speculativus est apprehensivus tantum, intellectus autem practicus est motivus', 'but the speculative intellect is merely an apprehensive power; while the practical intellect is a motive power').
st_cite(apprehensivum_et_motivum_diversa_genera, 'apprehensivum enim et motivum sunt diversa genera potentiarum, ut patet in II de anima', 'for the apprehensive and motive are different kinds of powers, as is clear from De Anima ii, 3').
st_cite(obiectum_speculativi_verum_practici_bonum, 'sed obiectum speculativi intellectus est verum, practici autem bonum; quae differunt ratione', 'but the object of the speculative intellect is "truth," and of the practical is "good"; which differ in nature').
st_cite(diversa_ratio_obiecti_diversificat_potentiam, 'diversa ratio obiecti diversificat potentiam', 'the different nature of the object differentiates the power').
st_cite(practicus_ad_speculativum_sicut_aestimativa_ad_imaginativam, 'in parte intellectiva intellectus practicus comparatur ad speculativum, sicut aestimativa ad imaginativam in parte sensitiva', 'in the intellectual part, the practical intellect is compared to the speculative, as the estimative is to the imaginative power in the sensitive part').
st_cite(aestimativa_differt_ab_imaginativa, 'sed aestimativa differt ab imaginativa sicut potentia a potentia, ut supra dictum est', 'but the estimative differs from the imaginative, as power from power, as we have said above').
st_cite(speculativus_per_extensionem_fit_practicus, 'dicitur in III de anima, quod intellectus speculativus per extensionem fit practicus', 'the speculative intellect by extension becomes practical (De Anima iii, 10)').
st_cite(una_potentia_non_mutatur_in_aliam, 'una autem potentia non mutatur in aliam', 'but one power is not changed into another').
st_cite(quod_accidentaliter_se_habet_non_diversificat_potentiam, 'id quod accidentaliter se habet ad obiecti rationem quam respicit aliqua potentia, non diversificat potentiam', 'what is accidental to the nature of the object of a power, does not differentiate that power').
st_cite(accidit_apprehenso_quod_ordinetur_ad_opus, 'accidit autem alicui apprehenso per intellectum, quod ordinetur ad opus, vel non ordinetur. Secundum hoc autem differunt intellectus speculativus et practicus', 'now, to a thing apprehended by the intellect, it is accidental whether it be directed to operation or not, and according to this the speculative and practical intellects differ').
st_cite(multae_differentiae_non_diversificant_intellectivas, 'multae differentiae diversificant sensitivas potentias, quae non diversificant potentias intellectivas', 'many differences differentiate the sensitive powers, which do not differentiate the intellectual powers').
st_cite(intellectus_practicus_potentia_intellectiva, '(implicitum:) intellectus practicus est potentia intellectiva', '(implicit:) the practical intellect is an intellectual power').

%   ================================================================
%   a.12  Utrum synderesis sit aliqua potentia intellectivae partis.

conclusio(st(i, 79, 12), prop(a, synderesis, a_natural_habit)).
conclusio(st(i, 79, 12), prop(e, synderesis, power_of_the_soul)).

ratio(st(i, 79, 12), obj(1),
      [ quae_cadunt_sub_una_divisione_unius_generis - prop(a, divided_against_the_powers_in_one_division, power_of_the_soul),
        synderesis_dividitur_contra_irascibilem - prop(a, synderesis, divided_against_the_powers_in_one_division) ],
      prop(a, synderesis, power_of_the_soul)).
ratio(st(i, 79, 12), obj(2),
      [ opposita_sunt_unius_generis - prop(a, opposed_to_sensuality, power_of_the_soul),
        synderesis_et_sensualitas_opponuntur - prop(a, synderesis, opposed_to_sensuality) ],
      prop(a, synderesis, power_of_the_soul)).
ratio(st(i, 79, 12), obj(3),
      [ regulae_et_semina_virtutum_synderesis - prop(a, synderesis, the_unchangeable_rules_by_which_we_judge),
        regulae_incommutabiles_pertinent_ad_rationem - prop(a, the_unchangeable_rules_by_which_we_judge, power_of_the_soul) ],
      prop(a, synderesis, power_of_the_soul)).
ratio(st(i, 79, 12), sed_contra,
      [ synderesis_ad_bonum_tantum_inclinat - prop(e, synderesis, related_to_opposites),
        si_potentia_rationalis_ad_opposita - if(prop(a, synderesis, power_of_the_soul), prop(a, synderesis, related_to_opposites)) ],
      prop(e, synderesis, power_of_the_soul)).
%   As the first speculative principles naturally bestowed on us belong
%   to a special habit, the understanding of principles, so the first
%   practical principles belong to a special natural habit, synderesis,
%   and not to a special power.
ratio(st(i, 79, 12), respondeo(1),
      [ principia_speculabilium_ad_specialem_habitum - prop(a, that_to_which_the_first_principles_naturally_bestowed_on_us_belong, a_natural_habit),
        principia_operabilium_ad_habitum_quem_dicimus_synderesim - prop(a, synderesis, that_to_which_the_first_principles_naturally_bestowed_on_us_belong) ],
      prop(a, synderesis, a_natural_habit)).
ratio(st(i, 79, 12), respondeo(2),
      [ principia_naturaliter_indita_non_ad_specialem_potentiam - prop(e, that_to_which_the_first_principles_naturally_bestowed_on_us_belong, power_of_the_soul),
        synderesis_instigat_ad_bonum_per_prima_principia - prop(a, synderesis, that_to_which_the_first_principles_naturally_bestowed_on_us_belong) ],
      prop(e, synderesis, power_of_the_soul)).

%   Ad 1: Jerome's division is by the diversity of acts.
solutio(st(i, 79, 12), 1, distinguo(quae_cadunt_sub_una_divisione_unius_generis, sensus(si_divisio_sit_secundum_diversitatem_potentiarum), sensus(si_divisio_attendatur_secundum_diversitatem_actuum))).
%   Ad 2: the opposition is of acts, not of species of one genus.
solutio(st(i, 79, 12), 2, distinguo(opposita_sunt_unius_generis, sensus(de_oppositis_sicut_diversis_speciebus_unius_generis), sensus(de_oppositione_actuum))).
%   Ad 3: the unchangeable rules are the first practical principles,
%   attributed to reason as to a power and to synderesis as to a habit.
solutio(st(i, 79, 12), 3, distinguo(regulae_incommutabiles_pertinent_ad_rationem, sensus(sicut_ad_potentiam_cui_attribuuntur), sensus(quasi_habitus_earum_sit_ipsa_potentia))).

st_cite(quae_cadunt_sub_una_divisione_unius_generis, 'ea enim quae cadunt sub una divisione, videntur esse unius generis', 'for those things which fall under one division, seem to be of the same genus').
st_cite(synderesis_dividitur_contra_irascibilem, 'sed in Glossa Hieronymi Ezech. I, dividitur synderesis contra irascibilem et concupiscibilem et rationalem; quae sunt quaedam potentiae', 'but in the gloss of Jerome on Ezech. 1:6, "synderesis" is divided against the irascible, the concupiscible, and the rational, which are powers').
st_cite(opposita_sunt_unius_generis, 'opposita sunt unius generis ... videtur ergo quod synderesis sit potentia, sicut et sensualitas', 'opposite things are of the same genus ... it seems, therefore, that "synderesis" is a power just as sensuality is').
st_cite(synderesis_et_sensualitas_opponuntur, 'sed synderesis et sensualitas opponi videntur, quia synderesis semper inclinat ad bonum, sensualitas autem semper ad malum', 'but "synderesis" and sensuality seem to be opposed to one another because "synderesis" always incites to good; while sensuality always incites to evil').
st_cite(regulae_et_semina_virtutum_synderesis, 'Augustinus dicit, in libro de libero arbitrio, quod in naturali iudicatorio adsunt quaedam regulae et semina virtutum et vera et incommutabilia, haec autem dicimus synderesim', 'Augustine says (De Lib. Arb. ii, 10) that in the natural power of judgment there are certain "rules and seeds of virtue, both true and unchangeable." And this is what we call synderesis').
st_cite(regulae_incommutabiles_pertinent_ad_rationem, 'cum ergo regulae incommutabiles quibus iudicamus, pertineant ad rationem secundum sui superiorem partem ... videtur quod synderesis sit idem quod ratio. Et ita est quaedam potentia', 'since, therefore, the unchangeable rules which guide our judgment belong to the reason as to its higher part ... it seems that "synderesis" is the same as reason: and thus it is a power').
st_cite(synderesis_ad_bonum_tantum_inclinat, 'synderesis autem non se habet ad opposita, sed ad bonum tantum inclinat', 'but "synderesis" does not regard opposites, but inclines to good only').
st_cite(si_potentia_rationalis_ad_opposita, 'potentiae rationales se habent ad opposita, secundum philosophum ... si enim esset potentia, oporteret quod esset rationalis potentia, non enim invenitur in brutis', 'according to the Philosopher (Metaph. viii, 2), "rational powers regard opposite things" ... for if it were a power it would be a rational power, since it is not found in brute animals').
st_cite(principia_speculabilium_ad_specialem_habitum, 'prima autem principia speculabilium nobis naturaliter indita, non pertinent ad aliquam specialem potentiam; sed ad quendam specialem habitum, qui dicitur intellectus principiorum', 'now the first speculative principles bestowed on us by nature do not belong to a special power, but to a special habit, which is called "the understanding of principles"').
st_cite(principia_operabilium_ad_habitum_quem_dicimus_synderesim, 'unde et principia operabilium nobis naturaliter indita ... pertinent ... ad specialem habitum naturalem, quem dicimus synderesim', 'wherefore the first practical principles, bestowed on us by nature ... belong ... to a special natural habit, which we call "synderesis"').
st_cite(principia_naturaliter_indita_non_ad_specialem_potentiam, 'unde et principia operabilium nobis naturaliter indita, non pertinent ad specialem potentiam', 'wherefore the first practical principles, bestowed on us by nature, do not belong to a special power').
st_cite(synderesis_instigat_ad_bonum_per_prima_principia, 'unde et synderesis dicitur instigare ad bonum, et murmurare de malo, inquantum per prima principia procedimus ad inveniendum, et iudicamus inventa', 'whence "synderesis" is said to incite to good, and to murmur at evil, inasmuch as through first principles we proceed to discover, and judge of what we have discovered').

%   ================================================================
%   a.13  Utrum conscientia sit aliqua potentia intellectivae partis.

conclusio(st(i, 79, 13), prop(a, conscientia, an_act)).
conclusio(st(i, 79, 13), prop(e, conscientia, power_of_the_soul)).

ratio(st(i, 79, 13), obj(1),
      [ conscientia_spiritus_corrector - prop(a, conscientia, a_spirit_in_the_soul),
        spiritus_in_anima_nominat_potentiam - prop(a, a_spirit_in_the_soul, power_of_the_soul) ],
      prop(a, conscientia, power_of_the_soul)).
ratio(st(i, 79, 13), obj(2),
      [ nihil_subiectum_peccati_nisi_potentia - prop(a, a_subject_of_sin, power_of_the_soul),
        inquinatae_sunt_mens_et_conscientia - prop(a, conscientia, a_subject_of_sin) ],
      prop(a, conscientia, power_of_the_soul)).
ratio(st(i, 79, 13), obj(3),
      [ conscientia_non_actus_quia_non_semper_maneret - prop(e, conscientia, an_act),
        vel_actus_vel_habitus_vel_potentia - if(prop(e, conscientia, an_act), prop(a, conscientia, power_of_the_soul)) ],
      prop(a, conscientia, power_of_the_soul)).
ratio(st(i, 79, 13), sed_contra,
      [ conscientia_deponi_potest - prop(a, conscientia, able_to_be_laid_aside),
        potentia_non_deponitur - prop(e, able_to_be_laid_aside, power_of_the_soul) ],
      prop(e, conscientia, power_of_the_soul)).
%   From the name: conscience is knowledge applied to something, and the
%   application of knowledge is made by an act.
ratio(st(i, 79, 13), respondeo(1),
      [ applicatio_scientiae_fit_per_actum - prop(a, the_application_of_knowledge_to_something, an_act),
        conscientia_cum_alio_scientia - prop(a, conscientia, the_application_of_knowledge_to_something) ],
      prop(a, conscientia, an_act)).
%   From what is attributed to it: to witness, bind or incite, accuse or
%   torment all follow the actual application of knowledge to what we
%   do.
ratio(st(i, 79, 13), respondeo(2),
      [ omnia_haec_consequuntur_actualem_applicationem - prop(a, said_to_witness_bind_incite_and_accuse, an_act),
        conscientia_dicitur_testificari_ligare_accusare - prop(a, conscientia, said_to_witness_bind_incite_and_accuse) ],
      prop(a, conscientia, an_act)).
ratio(st(i, 79, 13), respondeo(3),
      [ conscientia_proprie_non_potentia_sed_actus - prop(e, an_act, power_of_the_soul),
        proprie_loquendo_conscientia_nominat_actum - prop(a, conscientia, an_act) ],
      prop(e, conscientia, power_of_the_soul)).

%   Ad 1: conscience is called spirit as spirit is put for mind, being a
%   dictate of the mind.
solutio(st(i, 79, 13), 1, distinguo(conscientia_spiritus_corrector, sensus(secundum_quod_spiritus_pro_mente_ponitur_quia_est_mentis_dictamen), sensus(quasi_conscientia_sit_ipsa_mens_vel_potentia))).
%   Ad 2: defilement is in conscience as the known in knowledge, not as
%   in a subject.
solutio(st(i, 79, 13), 2, distinguo(inquinatae_sunt_mens_et_conscientia, sensus(sicut_cognitum_in_cognitione), sensus(sicut_in_subiecto))).
%   Ad 3: an act, though it does not always remain in itself, remains in
%   its cause, power and habit.
solutio(st(i, 79, 13), 3, nego(conscientia_non_actus_quia_non_semper_maneret)).

st_cite(conscientia_spiritus_corrector, 'dicit enim Origenes quod conscientia est spiritus corrector et paedagogus animae sociatus, quo separatur a malis et adhaeret bonis', 'for Origen says that "conscience is a correcting and guiding spirit accompanying the soul, by which it is led away from evil and made to cling to good"').
st_cite(spiritus_in_anima_nominat_potentiam, 'sed spiritus in anima nominat potentiam aliquam, vel ipsam mentem ... vel ipsam imaginationem', 'but in the soul, spirit designates a power—either the mind itself ... or the imagination').
st_cite(nihil_subiectum_peccati_nisi_potentia, 'nihil est peccati subiectum nisi potentia animae', 'nothing is a subject of sin, except a power of the soul').
st_cite(inquinatae_sunt_mens_et_conscientia, 'sed conscientia est subiectum peccati, dicitur enim ad Tit. I, de quibusdam, quod inquinatae sunt eorum mens et conscientia', 'but conscience is a subject of sin; for it is said of some that "their mind and conscience are defiled" (Titus 1:15)').
st_cite(conscientia_non_actus_quia_non_semper_maneret, 'sed non est actus, quia non semper maneret in homine', 'but it is not an act; for thus it would not always exist in man').
st_cite(vel_actus_vel_habitus_vel_potentia, 'necesse est quod conscientia sit vel actus, vel habitus, vel potentia ... nec est habitus, non enim esset unum quid conscientia, sed multa', 'conscience must of necessity be either an act, a habit, or a power ... nor is it a habit; for conscience is not one thing but many').
st_cite(conscientia_deponi_potest, 'conscientia deponi potest', 'conscience can be laid aside').
st_cite(potentia_non_deponitur, 'non autem potentia', 'but a power cannot be laid aside').
st_cite(applicatio_scientiae_fit_per_actum, 'applicatio autem scientiae ad aliquid fit per aliquem actum', 'but the application of knowledge to something is done by some act').
st_cite(conscientia_cum_alio_scientia, 'conscientia enim, secundum proprietatem vocabuli, importat ordinem scientiae ad aliquid, nam conscientia dicitur cum alio scientia', 'for conscience, according to the very nature of the word, implies the relation of knowledge to something: for conscience may be resolved into "cum alio scientia"').
st_cite(omnia_haec_consequuntur_actualem_applicationem, 'patet autem quod omnia haec consequuntur actualem applicationem scientiae ad ea quae agimus', 'now, it is clear that all these things follow the actual application of knowledge to what we do').
st_cite(conscientia_dicitur_testificari_ligare_accusare, 'dicitur enim conscientia testificari, ligare vel instigare, et etiam accusare vel remordere sive reprehendere', 'for conscience is said to witness, to bind, or incite, and also to accuse, torment, or rebuke').
st_cite(conscientia_proprie_non_potentia_sed_actus, 'conscientia, proprie loquendo, non est potentia, sed actus', 'properly speaking, conscience is not a power, but an act').
st_cite(proprie_loquendo_conscientia_nominat_actum, 'unde proprie loquendo, conscientia nominat actum', 'wherefore, properly speaking, conscience denominates an act').
