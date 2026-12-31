/*  summa/prima_pars/q077.pl -- I q.77, the powers of the soul in general.

    De his quae pertinent ad potentias animae in generali: whether the
    essence of the soul is its power (a.1), whether there are several
    powers (a.2), how they are distinguished (a.3), their order (a.4),
    whether all are in the soul as in a subject (a.5), whether they flow
    from its essence (a.6), whether one rises from another (a.7), and
    whether all remain in the separated soul (a.8).  Texts are in
    summa/data/prima_pars/q077.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum essentia animae sit eius potentia.

conclusio(st(i, 77, 1), prop(e, essentia_animae, power_of_the_soul)).

ratio(st(i, 77, 1), obj(1),
      [ si_essentialiter_in_anima_essentia_est_potentia - if(prop(a, mens_notitia_et_amor, in_the_soul_essentially), prop(a, essentia_animae, power_of_the_soul)),
        mens_notitia_et_amor_essentialiter - prop(a, mens_notitia_et_amor, in_the_soul_essentially) ],
      prop(a, essentia_animae, power_of_the_soul)).
ratio(st(i, 77, 1), obj(2),
      [ multo_magis_anima_sua_potentia - if(prop(a, materia_prima, its_own_potentiality), prop(a, essentia_animae, power_of_the_soul)),
        materia_prima_est_sua_potentia - prop(a, materia_prima, its_own_potentiality) ],
      prop(a, essentia_animae, power_of_the_soul)).
ratio(st(i, 77, 1), obj(3),
      [ multo_magis_forma_substantialis_sua_virtus - if(prop(a, an_accidental_form, its_own_power), prop(a, essentia_animae, power_of_the_soul)),
        forma_accidentalis_est_sua_virtus - prop(a, an_accidental_form, its_own_power) ],
      prop(a, essentia_animae, power_of_the_soul)).
ratio(st(i, 77, 1), obj(4),
      [ ergo_anima_est_suae_potentiae - if(prop(a, soul, that_by_which_we_first_sense_and_understand), prop(a, essentia_animae, power_of_the_soul)),
        id_quo_primo_sentimus_est_anima - prop(a, soul, that_by_which_we_first_sense_and_understand) ],
      prop(a, essentia_animae, power_of_the_soul)).
ratio(st(i, 77, 1), obj(5),
      [ si_potentia_praeter_essentiam_est_accidens - if(prop(e, essentia_animae, power_of_the_soul), prop(a, power_of_the_soul, accidens)),
        praedicta_non_sunt_in_anima_sicut_in_subiecto - prop(e, power_of_the_soul, accidens) ],
      prop(a, essentia_animae, power_of_the_soul)).
ratio(st(i, 77, 1), obj(6),
      [ forma_simplex_non_potest_esse_subiectum - prop(e, simple_form, a_subject_of_an_accident),
        anima_est_forma_simplex - prop(a, soul, simple_form) ],
      prop(e, soul, a_subject_of_an_accident)).
ratio(st(i, 77, 1), obj(7),
      [ accidens_non_principium_differentiae - prop(e, accidens, that_from_which_a_substantial_difference_is_taken),
        differentiae_sumuntur_a_sensu_et_ratione - prop(a, power_of_the_soul, that_from_which_a_substantial_difference_is_taken),
        et_ita_potentia_est_essentia - if(prop(e, power_of_the_soul, accidens), prop(a, essentia_animae, power_of_the_soul)) ],
      prop(a, essentia_animae, power_of_the_soul)).
ratio(st(i, 77, 1), sed_contra,
      [ caelestes_spiritus_dividuntur_in_essentiam_virtutem - prop(e, essentia_animae, power_of_the_soul) ],
      prop(e, essentia_animae, power_of_the_soul)).
%   First: power and act are in the same genus, and the operation of the
%   soul is not in the genus of substance, as God's alone is.
ratio(st(i, 77, 1), respondeo(1),
      [ potentia_non_in_genere_substantiae - prop(e, power_of_the_soul, in_the_genus_of_substance),
        essentia_animae_in_genere_substantiae - prop(a, essentia_animae, in_the_genus_of_substance) ],
      prop(e, essentia_animae, power_of_the_soul)).
%   Second: the soul by its essence is act, the ultimate term of
%   generation, and is in potency to a further act by its power only.
ratio(st(i, 77, 1), respondeo(2),
      [ secundum_potentiam_in_potentia_ad_alium_actum - prop(a, power_of_the_soul, that_by_which_the_soul_is_in_potency_to_a_further_act),
        non_secundum_essentiam_in_potentia - prop(e, essentia_animae, that_by_which_the_soul_is_in_potency_to_a_further_act) ],
      prop(e, essentia_animae, power_of_the_soul)).
%   Ad 2: the act to which primary matter is in potency is the
%   substantial form, so its potency is nothing else but its essence.
ratio(st(i, 77, 1), ad(2),
      [ potentia_materiae_ad_formam_substantialem - prop(a, in_potency_to_the_substantial_form_as_its_act, its_own_potentiality),
        actus_materiae_primae_forma_substantialis - prop(a, materia_prima, in_potency_to_the_substantial_form_as_its_act) ],
      prop(a, materia_prima, its_own_potentiality)).
%   Ad 3: the composite has substantial being by the substantial form,
%   and operates by the power which follows it; so the power of the soul
%   is to the soul as an active accidental form to the form of fire.
ratio(st(i, 77, 1), ad(3),
      [ per_virtutem_consequentem_formam_operatur - prop(a, power_of_the_soul, a_power_following_the_substantial_form),
        essentia_non_virtus_consequens_formam - prop(e, essentia_animae, a_power_following_the_substantial_form) ],
      prop(e, essentia_animae, power_of_the_soul)).
%   Ad 4: the substantial form is the first principle of action, not the
%   proximate one; in this sense the soul is that by which we sense.
ratio(st(i, 77, 1), ad(4),
      [ forma_substantialis_primum_non_proximum - prop(a, a_substantial_form, that_by_which_we_first_sense_and_understand),
        anima_forma_substantialis_corporis - prop(a, soul, a_substantial_form) ],
      prop(a, soul, that_by_which_we_first_sense_and_understand)).
%   Ad 6: the soul, though not composed of matter and form, has some
%   potentiality admixed, and so can be the subject of an accident.
ratio(st(i, 77, 1), ad(6),
      [ potest_esse_subiectum_accidentis - prop(a, a_form_with_some_potentiality_admixed, a_subject_of_an_accident),
        anima_habet_aliquid_de_potentialitate - prop(a, soul, a_form_with_some_potentiality_admixed) ],
      prop(a, soul, a_subject_of_an_accident)).
%   Ad 7: rational and sensitive are taken from the sensitive and
%   rational soul itself, not from the powers.
ratio(st(i, 77, 1), ad(7),
      [ differentiae_sumuntur_ab_ipsa_anima - prop(a, that_from_which_a_substantial_difference_is_taken, the_sensitive_or_rational_soul_itself),
        potentia_non_ipsa_anima - prop(e, power_of_the_soul, the_sensitive_or_rational_soul_itself) ],
      prop(e, power_of_the_soul, that_from_which_a_substantial_difference_is_taken)).

%   Ad 1: Augustine speaks of the mind as it knows and loves itself, so
%   that knowledge and love, referred to the soul as known and loved,
%   are in it essentially.
solutio(st(i, 77, 1), 1, distinguo(mens_notitia_et_amor_essentialiter, sensus(inquantum_referuntur_ad_animam_ut_cognitam_et_amatam), sensus(inquantum_sunt_potentiae_animae_cognoscentis_et_amantis))).
solutio(st(i, 77, 1), 2, nego(multo_magis_anima_sua_potentia)).
solutio(st(i, 77, 1), 3, nego(multo_magis_forma_substantialis_sua_virtus)).
solutio(st(i, 77, 1), 4, nego(ergo_anima_est_suae_potentiae)).
%   Ad 5: taking accident as divided against substance, the power is an
%   accident, in the second species of quality; taking it as one of the
%   five universals, the powers are midway, as natural properties.
solutio(st(i, 77, 1), 5, distinguo(praedicta_non_sunt_in_anima_sicut_in_subiecto, sensus(accidens_ut_unum_quinque_universalium), sensus(accidens_ut_dividitur_contra_substantiam))).
%   Ad 6: the proposition holds of God, who is pure act.
solutio(st(i, 77, 1), 6, distinguo(forma_simplex_non_potest_esse_subiectum, sensus(de_forma_quae_est_actus_purus), sensus(de_forma_cui_aliquid_de_potentialitate_admixtum_est))).
solutio(st(i, 77, 1), 7, nego(differentiae_sumuntur_a_sensu_et_ratione)).

st_cite(si_essentialiter_in_anima_essentia_est_potentia, '(implicitum:) si mens, notitia et amor sunt essentialiter in anima, ipsa essentia animae est eius potentia', '(implicit:) if mind, knowledge, and love are in the soul essentially, the essence of the soul is its power').
st_cite(mens_notitia_et_amor_essentialiter, 'dicit enim Augustinus, in IX de Trin., quod mens, notitia et amor sunt substantialiter in anima, vel, ut idem dicam, essentialiter', 'for Augustine says (De Trin. ix, 4), that "mind, knowledge, and love are in the soul substantially, or, which is the same thing, essentially"').
st_cite(multo_magis_anima_sua_potentia, 'anima est nobilior quam materia prima; ... ergo multo magis anima', 'the soul is nobler than primary matter; ... much more therefore is the soul its own power').
st_cite(materia_prima_est_sua_potentia, 'sed materia prima est sua potentia', 'but primary matter is its own potentiality').
st_cite(multo_magis_forma_substantialis_sua_virtus, 'forma substantialis est simplicior quam accidentalis, cuius signum est, quod forma substantialis non intenditur vel remittitur, sed in indivisibili consistit', 'the substantial form is simpler than the accidental form; a sign of which is that the substantial form is not intensified or relaxed, but is indivisible').
st_cite(forma_accidentalis_est_sua_virtus, 'forma autem accidentalis est ipsa sua virtus', 'but the accidental form is its own power').
st_cite(ergo_anima_est_suae_potentiae, 'potentia sensitiva est qua sentimus, et potentia intellectiva qua intelligimus', 'we sense by the sensitive power and we understand by the intellectual power').
st_cite(id_quo_primo_sentimus_est_anima, 'sed id quo primo sentimus et intelligimus est anima, secundum philosophum, in II de anima', 'but "that by which we first sense and understand" is the soul, according to the Philosopher (De Anima ii, 2)').
st_cite(si_potentia_praeter_essentiam_est_accidens, 'omne quod non est de essentia rei, est accidens; si ergo potentia animae est praeter essentiam eius, sequitur quod sit accidens', 'whatever does not belong to the essence is an accident; therefore if the power of the soul is something else besides the essence thereof, it is an accident').
st_cite(praedicta_non_sunt_in_anima_sicut_in_subiecto, 'quod est contra Augustinum, in IX de Trin., ubi dicit quod praedicta non sunt in anima sicut in subiecto, ut color aut figura in corpore, aut ulla alia qualitas aut quantitas', 'which is contrary to Augustine, who says that the foregoing "are not in the soul as in a subject as color or shape, or any other quality, or quantity, are in a body"').
st_cite(forma_simplex_non_potest_esse_subiectum, 'forma simplex subiectum esse non potest', '"a simple form cannot be a subject"').
st_cite(anima_est_forma_simplex, 'anima autem est forma simplex, cum non sit composita ex materia et forma', 'but the soul is a simple form; since it is not composed of matter and form').
st_cite(accidens_non_principium_differentiae, 'accidens non est principium substantialis differentiae', 'an accident is not the principle of a substantial difference').
st_cite(differentiae_sumuntur_a_sensu_et_ratione, 'sed sensibile et rationale sunt substantiales differentiae, et sumuntur a sensu et ratione, quae sunt potentiae animae', 'but sensitive and rational are substantial differences; and they are taken from sense and reason, which are powers of the soul').
st_cite(et_ita_potentia_est_essentia, 'ergo potentiae animae non sunt accidentia; et ita videtur quod potentia animae sit eius essentia', 'therefore the powers of the soul are not accidents; and so it would seem that the power of the soul is its own essence').
st_cite(caelestes_spiritus_dividuntur_in_essentiam_virtutem, 'Dionysius dicit, XI cap. Caelest. Hier., quod caelestes spiritus dividuntur in essentiam, virtutem et operationem; multo igitur magis in anima aliud est essentia, et aliud virtus sive potentia', 'Dionysius (Coel. Hier. xi) says that "heavenly spirits are divided into essence, power, and operation"; much more, then, in the soul is the essence distinct from the virtue or power').
st_cite(potentia_non_in_genere_substantiae, 'si actus non est in genere substantiae, potentia quae dicitur ad illum actum, non potest esse in genere substantiae; operatio autem animae non est in genere substantiae; sed in solo Deo, cuius operatio est eius substantia', 'if the act be not in the genus of substance, the power directed to that act cannot be in the genus of substance; now the operation of the soul is not in the genus of substance; for this belongs to God alone, whose operation is His own substance').
st_cite(essentia_animae_in_genere_substantiae, '(implicitum:) essentia animae est in genere substantiae', '(implicit:) the essence of the soul is in the genus of substance').
st_cite(secundum_potentiam_in_potentia_ad_alium_actum, 'unde quod sit in potentia adhuc ad alium actum, hoc non competit ei secundum suam essentiam, inquantum est forma; sed secundum suam potentiam', 'wherefore, for it to be in potentiality to another act, does not belong to it according to its essence, as a form, but according to its power').
st_cite(non_secundum_essentiam_in_potentia, 'nam anima secundum suam essentiam est actus; ... non enim, inquantum est forma, est actus ordinatus ad ulteriorem actum, sed est ultimus terminus generationis', 'for the soul by its very essence is an act; ... for as a form the soul is not an act ordained to a further act, but the ultimate term of generation').
st_cite(potentia_materiae_ad_formam_substantialem, 'et ideo potentia materiae non est aliud quam eius essentia', 'therefore the potentiality of matter is nothing else but its essence').
st_cite(actus_materiae_primae_forma_substantialis, 'actus ad quem est in potentia materia prima, est substantialis forma', 'the act to which primary matter is in potentiality is the substantial form').
st_cite(per_virtutem_consequentem_formam_operatur, 'compositum autem per formam substantialem habet esse substantialiter; per virtutem autem quae consequitur formam substantialem, operatur', 'now the composite has substantial existence through the substantial form; and it operates by the power which results from the substantial form').
st_cite(essentia_non_virtus_consequens_formam, 'unde sic se habet forma accidentalis activa ad formam substantialem agentis (ut calor ad formam ignis), sicut se habet potentia animae ad animam', 'hence an active accidental form is to the substantial form of the agent (for instance, heat compared to the form of fire) as the power of the soul is to the soul').
st_cite(forma_substantialis_primum_non_proximum, 'hoc ipsum quod forma accidentalis est actionis principium, habet a forma substantiali; et ideo forma substantialis est primum actionis principium, sed non proximum', 'that the accidental form is a principle of action is due to the substantial form; therefore the substantial form is the first principle of action; but not the proximate principle').
st_cite(anima_forma_substantialis_corporis, '(implicitum:) anima est forma substantialis', '(implicit:) the soul is a substantial form').
st_cite(potest_esse_subiectum_accidentis, 'et ideo potest esse subiectum accidentis', 'and for this reason it can be the subject of an accident').
st_cite(anima_habet_aliquid_de_potentialitate, 'anima, licet non sit composita ex materia et forma, habet tamen aliquid de potentialitate admixtum', 'although the soul is not composed of matter and form, yet it has an admixture of potentiality').
st_cite(differentiae_sumuntur_ab_ipsa_anima, 'rationale et sensibile, prout sunt differentiae, non sumuntur a potentiis sensus et rationis; sed ab ipsa anima sensitiva et rationali', 'rational and sensitive, as differences, are not taken from the powers of sense and reason, but from the sensitive and rational soul itself').
st_cite(potentia_non_ipsa_anima, '(implicitum:) nulla potentia animae est ipsa anima sensitiva vel rationalis', '(implicit:) no power of the soul is the sensitive or rational soul itself').

%   ================================================================
%   a.2  Utrum sint plures potentiae animae.

conclusio(st(i, 77, 2), prop(a, anima_humana, having_several_powers)).

ratio(st(i, 77, 2), obj(1),
      [ in_deo_una_et_simplex_potentia - prop(e, approaching_nearest_to_the_likeness_of_god, having_several_powers),
        anima_maxime_ad_divinam_similitudinem - prop(a, anima_humana, approaching_nearest_to_the_likeness_of_god) ],
      prop(e, anima_humana, having_several_powers)).
ratio(st(i, 77, 2), obj(2),
      [ quanto_virtus_superior_tanto_magis_unita - prop(e, excelling_all_other_forms_in_power, having_several_powers),
        anima_excedit_omnes_formas_in_virtute - prop(a, anima_humana, excelling_all_other_forms_in_power) ],
      prop(e, anima_humana, having_several_powers)).
ratio(st(i, 77, 2), obj(3),
      [ per_eandem_potentiam_diversas_operationes - prop(e, giving_existence_in_various_degrees_of_perfection_by_one_essence, having_several_powers),
        per_eandem_essentiam_diversi_gradus - prop(a, anima_humana, giving_existence_in_various_degrees_of_perfection_by_one_essence) ],
      prop(e, anima_humana, having_several_powers)).
ratio(st(i, 77, 2), sed_contra,
      [ philosophus_ponit_plures_potentias - prop(a, anima_humana, having_several_powers) ],
      prop(a, anima_humana, having_several_powers)).
%   First: man can attain perfect goodness, but is in the last degree of
%   those to whom beatitude is possible, so he needs many operations and
%   powers.
ratio(st(i, 77, 2), respondeo(1),
      [ multis_et_diversis_operationibus_indiget - prop(a, in_the_last_degree_of_those_to_whom_beatitude_is_possible, having_several_powers),
        homo_in_ultimo_gradu_beatitudinis - prop(a, anima_humana, in_the_last_degree_of_those_to_whom_beatitude_is_possible) ],
      prop(a, anima_humana, having_several_powers)).
%   Second: the human soul is on the confines of spiritual and corporeal
%   creatures, so the powers of both meet in it.
ratio(st(i, 77, 2), respondeo(2),
      [ concurrunt_virtutes_utrarumque_creaturarum - prop(a, on_the_confines_of_spiritual_and_corporeal_creatures, having_several_powers),
        anima_in_confinio - prop(a, anima_humana, on_the_confines_of_spiritual_and_corporeal_creatures) ],
      prop(a, anima_humana, having_several_powers)).
%   Ad 3: one thing has one substantial being, but may have several
%   operations; so one essence of the soul, but several powers.
ratio(st(i, 77, 2), ad(3),
      [ unius_rei_unum_esse_substantiale - prop(a, anima_humana, giving_existence_in_various_degrees_of_perfection_by_one_essence),
        una_essentia_sed_potentiae_plures - prop(a, anima_humana, having_several_powers) ],
      prop(i, giving_existence_in_various_degrees_of_perfection_by_one_essence, having_several_powers)).

%   Ad 1: the soul approaches the divine likeness more than lower
%   creatures in being able to attain perfect goodness, though by many
%   and various means, and in this falls short of higher creatures.
solutio(st(i, 77, 2), 1, distinguo(anima_maxime_ad_divinam_similitudinem, sensus(magis_quam_creaturae_inferiores_in_hoc_quod_perfectam_bonitatem_consequi_potest), sensus(in_hoc_quod_per_unam_potentiam_eam_consequatur))).
%   Ad 2: a unified power is superior if it extends to equal things; a
%   multiform power is superior if more things are subject to it.
solutio(st(i, 77, 2), 2, distinguo(quanto_virtus_superior_tanto_magis_unita, sensus(si_ad_aequalia_se_extendat), sensus(si_plura_ei_subiiciantur))).
solutio(st(i, 77, 2), 3, nego(per_eandem_potentiam_diversas_operationes)).

st_cite(in_deo_una_et_simplex_potentia, 'sed in Deo est una et simplex potentia; ergo et in anima intellectiva', 'but in God there is one simple power: and therefore also in the intellectual soul').
st_cite(anima_maxime_ad_divinam_similitudinem, 'anima enim intellectiva maxime ad divinam similitudinem accedit', 'for the intellectual soul approaches nearest to the likeness of God').
st_cite(quanto_virtus_superior_tanto_magis_unita, 'quanto virtus est superior, tanto est magis unita', 'the higher a power is, the more unified it is').
st_cite(anima_excedit_omnes_formas_in_virtute, 'sed anima intellectiva excedit omnes alias formas in virtute', 'but the intellectual soul excels all other forms in power').
st_cite(per_eandem_potentiam_diversas_operationes, 'operari est existentis in actu; ... ergo per eandem potentiam animae operatur diversas operationes diversorum graduum', 'to operate belongs to what is in act; ... therefore by the one power of the soul he performs operations of various degrees').
st_cite(per_eandem_essentiam_diversi_gradus, 'sed per eandem essentiam animae homo habet esse secundum diversos gradus perfectionis', 'but by the one essence of the soul, man has actual existence in the different degrees of perfection').
st_cite(philosophus_ponit_plures_potentias, 'philosophus, in II de anima ponit plures animae potentias', 'the Philosopher places several powers in the soul (De Anima ii, 2,3)').
st_cite(multis_et_diversis_operationibus_indiget, 'est tamen in ultimo gradu, secundum naturam, eorum quibus competit beatitudo, et ideo multis et diversis operationibus et virtutibus indiget anima humana', 'yet he is in the last degree, according to his nature, of those to whom beatitude is possible; therefore the human soul requires many and various operations and powers').
st_cite(homo_in_ultimo_gradu_beatitudinis, 'homo autem potest consequi universalem et perfectam bonitatem, quia potest adipisci beatitudinem', 'but man can acquire universal and perfect goodness, because he can acquire beatitude').
st_cite(concurrunt_virtutes_utrarumque_creaturarum, 'et ideo concurrunt in ipsa virtutes utrarumque creaturarum', 'and therefore the powers of both meet together in the soul').
st_cite(anima_in_confinio, 'est et alia ratio quare anima humana abundat diversitate potentiarum, videlicet quia est in confinio spiritualium et corporalium creaturarum', 'there is yet another reason why the human soul abounds in a variety of powers, because it is on the confines of spiritual and corporeal creatures').
st_cite(unius_rei_unum_esse_substantiale, 'unius rei est unum esse substantiale, sed possunt esse operationes plures', 'one thing has one substantial existence, but may have several operations').
st_cite(una_essentia_sed_potentiae_plures, 'et ideo est una essentia animae, sed potentiae plures', 'so there is one essence of the soul, with several powers').

%   ================================================================
%   a.3  Utrum potentiae distinguantur per actus et obiecta.

conclusio(st(i, 77, 3), prop(a, power_of_the_soul, distinguished_by_acts_and_objects)).
conclusio(st(i, 77, 3), prop(e, power_of_the_soul, distinguished_by_any_difference_of_objects)).

ratio(st(i, 77, 3), obj(1),
      [ actus_posterior_obiectum_extrinsecum - prop(a, distinguished_by_acts_and_objects, determined_to_its_species_by_what_is_subsequent_or_extrinsic),
        nihil_determinatur_per_posterius_vel_extrinsecum - prop(e, power_of_the_soul, determined_to_its_species_by_what_is_subsequent_or_extrinsic) ],
      prop(e, power_of_the_soul, distinguished_by_acts_and_objects)).
ratio(st(i, 77, 3), obj(2),
      [ contrariorum_non_esset_eadem_potentia - if(prop(a, power_of_the_soul, distinguished_by_acts_and_objects), prop(e, power_of_the_soul, having_contrary_objects)),
        visiva_eadem_albi_et_nigri - prop(i, power_of_the_soul, having_contrary_objects) ],
      prop(o, power_of_the_soul, distinguished_by_acts_and_objects)).
ratio(st(i, 77, 3), obj(3),
      [ idem_obiectum_non_pertineret_ad_diversas - if(prop(a, power_of_the_soul, distinguished_by_acts_and_objects), prop(e, res_cognita_et_appetita, belonging_to_different_powers)),
        idem_cognoscit_et_appetit - prop(a, res_cognita_et_appetita, belonging_to_different_powers) ],
      prop(o, power_of_the_soul, distinguished_by_acts_and_objects)).
ratio(st(i, 77, 3), obj(4),
      [ quod_per_se_causa_in_omnibus_causat - if(prop(a, power_of_the_soul, distinguished_by_acts_and_objects), prop(e, sonus_et_color, belonging_to_one_power)),
        sonus_et_color_ad_sensum_communem - prop(a, sonus_et_color, belonging_to_one_power) ],
      prop(o, power_of_the_soul, distinguished_by_acts_and_objects)).
ratio(st(i, 77, 3), sed_contra,
      [ posteriora_distinguuntur_secundum_priora - prop(a, preceded_in_reason_by_its_acts_and_objects, distinguished_by_acts_and_objects),
        priores_potentiis_actus_et_obiecta - prop(a, power_of_the_soul, preceded_in_reason_by_its_acts_and_objects) ],
      prop(a, power_of_the_soul, distinguished_by_acts_and_objects)).
%   A power as such is directed to an act; the nature of the act is
%   diversified by the nature of the object, as principle of a passive
%   power's act or as term of an active power's.
ratio(st(i, 77, 3), respondeo(1),
      [ ratio_potentiae_ex_actu - prop(a, directed_to_an_act_diversified_by_the_nature_of_its_object, distinguished_by_acts_and_objects),
        potentia_ordinatur_ad_actum - prop(a, power_of_the_soul, directed_to_an_act_diversified_by_the_nature_of_its_object) ],
      prop(a, power_of_the_soul, distinguished_by_acts_and_objects)).
%   But what is accidental does not change the species: not any variety
%   of objects diversifies the powers, but a difference in that to which
%   the power of its nature is directed.
ratio(st(i, 77, 3), respondeo(2),
      [ quaecumque_diversitas_per_accidens - prop(a, distinguished_by_any_difference_of_objects, diversified_in_species_by_what_is_accidental),
        per_accidens_non_diversificant_speciem - prop(e, power_of_the_soul, diversified_in_species_by_what_is_accidental) ],
      prop(e, power_of_the_soul, distinguished_by_any_difference_of_objects)).
%   Ad 2: a power regards not the nature of one contrary, but the common
%   aspect of both, as sight regards color.
ratio(st(i, 77, 3), ad(2),
      [ respicit_communem_rationem_contrariorum - prop(a, power_of_the_soul, regarding_the_common_aspect_of_both_contraries),
        sicut_visus_rationem_coloris - prop(a, regarding_the_common_aspect_of_both_contraries, having_contrary_objects) ],
      prop(a, power_of_the_soul, having_contrary_objects)).
%   Ad 3: what is the same in subject can differ in aspect, and so belong
%   to different powers.
ratio(st(i, 77, 3), ad(3),
      [ idem_subiecto_diversum_ratione - prop(a, res_cognita_et_appetita, the_same_in_subject_but_different_in_aspect),
        ideo_ad_diversas_potentias_pertinere - prop(a, the_same_in_subject_but_different_in_aspect, belonging_to_different_powers) ],
      prop(a, res_cognita_et_appetita, belonging_to_different_powers)).
%   Ad 4: the higher power regards a more universal formality, in which
%   objects of the lower powers agree.
ratio(st(i, 77, 3), ad(4),
      [ multa_conveniunt_in_una_ratione_obiecti - prop(a, sonus_et_color, agreeing_in_the_one_formality_regarded_by_a_higher_power),
        uni_superiori_potentiae_subduntur - prop(a, agreeing_in_the_one_formality_regarded_by_a_higher_power, belonging_to_one_power) ],
      prop(a, sonus_et_color, belonging_to_one_power)).

%   Ad 1: act is subsequent in being but prior in intention; the object
%   is extrinsic but the principle or end of the action, to which what
%   is intrinsic is proportioned.
solutio(st(i, 77, 3), 1, distinguo(nihil_determinatur_per_posterius_vel_extrinsecum, sensus(per_id_quod_omnino_posterius_et_extrinsecum_est), sensus(per_id_quod_prius_est_in_intentione_vel_principium_aut_finis_actionis))).
solutio(st(i, 77, 3), 2, nego(contrariorum_non_esset_eadem_potentia)).
solutio(st(i, 77, 3), 3, nego(idem_obiectum_non_pertineret_ad_diversas)).
solutio(st(i, 77, 3), 4, nego(quod_per_se_causa_in_omnibus_causat)).

st_cite(actus_posterior_obiectum_extrinsecum, 'actus autem est posterior potentia; obiectum autem est extrinsecum', 'but the act is subsequent to the power; and the object is extrinsic to it').
st_cite(nihil_determinatur_per_posterius_vel_extrinsecum, 'nihil enim determinatur ad speciem per illud quod posterius, vel extrinsecum est', 'for nothing is determined to its species by what is subsequent and extrinsic to it').
st_cite(contrariorum_non_esset_eadem_potentia, 'contraria sunt quae maxime differunt; si igitur potentiae distinguerentur penes obiecta, sequeretur quod contrariorum non esset eadem potentia', 'contraries are what differ most from each other; therefore if the powers are distinguished by their objects, it follows that the same power could not have contrary objects').
st_cite(visiva_eadem_albi_et_nigri, 'quod patet esse falsum fere in omnibus, nam potentia visiva eadem est albi et nigri, et gustus idem est dulcis et amari', 'this is clearly false in almost all the powers; for the power of vision extends to white and black, and the power to taste to sweet and bitter').
st_cite(idem_obiectum_non_pertineret_ad_diversas, 'remota causa, removetur effectus; si igitur potentiarum differentia esset ex differentia obiectorum, idem obiectum non pertineret ad diversas potentias', 'if the cause be removed, the effect is removed; hence if the difference of powers came from the difference of objects, the same object would not come under different powers').
st_cite(idem_cognoscit_et_appetit, 'quod patet esse falsum, nam idem est quod potentia cognoscitiva cognoscit, et appetitiva appetit', 'this is clearly false; for the same thing is known by the cognitive power, and desired by the appetitive').
st_cite(quod_per_se_causa_in_omnibus_causat, 'id quod per se est causa alicuius, in omnibus causat illud', 'that which of itself is the cause of anything, is the cause thereof, wherever it is').
st_cite(sonus_et_color_ad_sensum_communem, 'sicut sonus et color pertinent ad visum et auditum, quae sunt diversae potentiae; et tamen pertinent ad unam potentiam sensus communis', 'as sound and color belong to sight and hearing, which are different powers, yet they come under the one power of common sense').
st_cite(posteriora_distinguuntur_secundum_priora, 'posteriora distinguuntur secundum priora', 'things that are subsequent are distinguished by what precedes').
st_cite(priores_potentiis_actus_et_obiecta, 'sed philosophus dicit II de anima, quod priores potentiis actus et operationes secundum rationem sunt; et adhuc his priora sunt opposita, sive obiecta', 'but the Philosopher says (De Anima ii, 4) that "acts and operations precede the powers according to reason; and these again are preceded by their opposites," that is their objects').
st_cite(ratio_potentiae_ex_actu, 'unde oportet rationem potentiae accipi ex actu ad quem ordinatur, et per consequens oportet quod ratio potentiae diversificetur, ut diversificatur ratio actus; ratio autem actus diversificatur secundum diversam rationem obiecti', 'wherefore we seek to know the nature of a power from the act to which it is directed, and consequently the nature of a power is diversified, as the nature of the act is diversified; now the nature of an act is diversified according to the various natures of the objects').
st_cite(potentia_ordinatur_ad_actum, 'potentia, secundum illud quod est potentia, ordinatur ad actum', 'a power as such is directed to an act').
st_cite(quaecumque_diversitas_per_accidens, '(implicitum:) si quaecumque diversitas obiectorum diversificaret potentias, diversificarentur per ea quae per accidens sunt, sicut colorato accidit esse musicum vel grammaticum', '(implicit:) if any variety of objects diversified the powers, they would be diversified by what is accidental, as it is accidental to something colored to be a musician or a grammarian').
st_cite(per_accidens_non_diversificant_speciem, 'ea quae sunt per accidens, non diversificant speciem; ... sic igitur non quaecumque diversitas obiectorum diversificat potentias animae; sed differentia eius ad quod per se potentia respicit', 'things which are accidental do not change the species; ... in like manner therefore, not any variety of objects diversifies the powers of the soul, but a difference in that to which the power of its very nature is directed').
st_cite(respicit_communem_rationem_contrariorum, 'sed potentia animae non per se respicit propriam rationem contrarii, sed communem rationem utriusque contrariorum', 'but the power of the soul does not regard the nature of the contrary as such, but rather the common aspect of both contraries').
st_cite(sicut_visus_rationem_coloris, 'sicut visus non respicit per se rationem albi, sed rationem coloris', 'as sight does not regard white as such, but as color').
st_cite(idem_subiecto_diversum_ratione, 'nihil prohibet id quod est subiecto idem esse diversum secundum rationem', 'nothing prevents things which coincide in subject, from being considered under different aspects').
st_cite(ideo_ad_diversas_potentias_pertinere, 'et ideo potest ad diversas potentias animae pertinere', 'therefore they can belong to various powers of the soul').
st_cite(multa_conveniunt_in_una_ratione_obiecti, 'et ideo multa conveniunt in una ratione obiecti, quam per se respicit superior potentia, quae tamen differunt secundum rationes quas per se respiciunt inferiores potentiae', 'therefore many things are combined in the one formality of the object, which the higher power considers of itself; while they differ in the formalities regarded by the lower powers of themselves').
st_cite(uni_superiori_potentiae_subduntur, 'et inde est quod diversa obiecta pertinent ad diversas inferiores potentias, quae tamen uni superiori potentiae subduntur', 'thus it is that various objects belong to various lower powers; which objects, however, are subject to one higher power').

%   ================================================================
%   a.4  Utrum in potentiis animae sit ordo.

conclusio(st(i, 77, 4), prop(a, potentiae_animae, having_an_order_among_themselves)).

ratio(st(i, 77, 4), obj(1),
      [ sub_una_divisione_naturaliter_simul - prop(e, falling_under_one_division, having_an_order_among_themselves),
        potentiae_contra_se_invicem_dividuntur - prop(a, potentiae_animae, falling_under_one_division) ],
      prop(e, potentiae_animae, having_an_order_among_themselves)).
ratio(st(i, 77, 4), obj(2),
      [ comparantur_ad_obiecta_et_ad_animam - prop(a, having_an_order_among_themselves, ordered_on_the_part_of_the_soul_or_of_the_objects),
        neque_ex_parte_animae_neque_obiectorum - prop(e, potentiae_animae, ordered_on_the_part_of_the_soul_or_of_the_objects) ],
      prop(e, potentiae_animae, having_an_order_among_themselves)).
ratio(st(i, 77, 4), obj(3),
      [ in_ordinatis_operatio_dependet - prop(a, having_an_order_among_themselves, having_operations_dependent_one_on_another),
        visus_absque_auditu - prop(e, potentiae_animae, having_operations_dependent_one_on_another) ],
      prop(e, potentiae_animae, having_an_order_among_themselves)).
ratio(st(i, 77, 4), sed_contra,
      [ figurae_habent_ordinem - prop(a, like_figures_which_have_an_order, having_an_order_among_themselves),
        potentias_comparat_figuris - prop(a, potentiae_animae, like_figures_which_have_an_order) ],
      prop(a, potentiae_animae, having_an_order_among_themselves)).
%   The soul is one and the powers many, and many things proceed from
%   one in a certain order.
ratio(st(i, 77, 4), respondeo,
      [ ab_uno_in_multitudinem_ordine - prop(a, proceeding_from_one_into_many, having_an_order_among_themselves),
        anima_una_potentiae_plures - prop(a, potentiae_animae, proceeding_from_one_into_many) ],
      prop(a, potentiae_animae, having_an_order_among_themselves)).
%   Ad 2: the order is on the part of the soul, which has an aptitude to
%   various acts in a certain order, and on the part of the objects and
%   of the acts.
ratio(st(i, 77, 4), ad(2),
      [ ordo_ex_parte_animae_et_obiectorum - prop(a, potentiae_animae, ordered_on_the_part_of_the_soul_or_of_the_objects) ],
      prop(a, potentiae_animae, ordered_on_the_part_of_the_soul_or_of_the_objects)).

%   Ad 1: species of a genus are before and after in their being, though
%   simultaneous as receiving the predication of the common genus.
solutio(st(i, 77, 4), 1, distinguo(sub_una_divisione_naturaliter_simul, sensus(inquantum_suscipiunt_communis_generis_praedicationem), sensus(quantum_ad_esse))).
solutio(st(i, 77, 4), 2, nego(neque_ex_parte_animae_neque_obiectorum)).
%   Ad 3: the argument holds of powers ordered only in the third way, by
%   their objects; in the other two the act of one depends on another.
solutio(st(i, 77, 4), 3, distinguo(visus_absque_auditu, sensus(de_potentiis_quae_ordinantur_solum_secundum_ordinem_obiectorum), sensus(de_potentiis_quae_ordinantur_secundum_alios_duos_modos))).

st_cite(sub_una_divisione_naturaliter_simul, 'in his enim quae cadunt sub una divisione, non est prius et posterius, sed sunt naturaliter simul', 'for in those things which come under one division, there is no before and after, but all are naturally simultaneous').
st_cite(potentiae_contra_se_invicem_dividuntur, 'sed potentiae animae contra se invicem dividuntur', 'but the powers of the soul are contradistinguished from one another').
st_cite(comparantur_ad_obiecta_et_ad_animam, 'potentiae animae comparantur ad obiecta, et ad ipsam animam', 'the powers of the soul are referred to their objects and to the soul itself').
st_cite(neque_ex_parte_animae_neque_obiectorum, 'sed ex parte animae, inter eas non est ordo, quia anima est una; similiter etiam nec ex parte obiectorum, cum sint diversa et penitus disparata', 'on the part of the soul, there is not order among them, because the soul is one; in like manner the objects are various and dissimilar').
st_cite(in_ordinatis_operatio_dependet, 'in potentiis ordinatis hoc invenitur, quod operatio unius dependet ab operatione alterius', 'where there is order among powers, we find that the operation of one depends on the operation of another').
st_cite(visus_absque_auditu, 'sed actus unius potentiae animae non dependet ab actu alterius, potest enim visus exire in actum absque auditu, et e converso', 'but the action of one power of the soul does not depend on that of another; for sight can act independently of hearing, and conversely').
st_cite(figurae_habent_ordinem, 'sed figurae habent ordinem ad invicem', 'but figures have an order among themselves').
st_cite(potentias_comparat_figuris, 'philosophus, in II de anima, comparat partes sive potentias animae figuris', 'the Philosopher (De Anima ii, 3) compares the parts or powers of the soul to figures').
st_cite(ab_uno_in_multitudinem_ordine, 'ordine autem quodam ab uno in multitudinem procedatur', 'since a number of things that proceed from one must proceed in a certain order').
st_cite(anima_una_potentiae_plures, 'cum anima sit una, potentiae vero plures', 'since the soul is one, and the powers are many').
st_cite(ordo_ex_parte_animae_et_obiectorum, 'ordo iste potentiarum animae est et ex parte animae, quae secundum ordinem quendam habet aptitudinem ad diversos actus, licet sit una secundum essentiam; et ex parte obiectorum; et etiam ex parte actuum', 'this order among the powers of the soul is both on the part of the soul (which, though it be one according to its essence, has a certain aptitude to various acts in a certain order) and on the part of the objects, and furthermore on the part of the acts').

%   ================================================================
%   a.5  Utrum omnes potentiae animae sint in anima sicut in subiecto.

conclusio(st(i, 77, 5), prop(a, intellectus_et_voluntas, in_the_soul_alone_as_in_its_subject)).
conclusio(st(i, 77, 5), prop(o, power_of_the_soul, in_the_soul_alone_as_in_its_subject)).

ratio(st(i, 77, 5), obj(1),
      [ sicut_potentiae_corporis_ad_corpus - if(prop(a, power_of_the_body, in_the_body_as_in_its_subject), prop(a, power_of_the_soul, in_the_soul_alone_as_in_its_subject)),
        corpus_subiectum_corporalium_potentiarum - prop(a, power_of_the_body, in_the_body_as_in_its_subject) ],
      prop(a, power_of_the_soul, in_the_soul_alone_as_in_its_subject)).
ratio(st(i, 77, 5), obj(2),
      [ potentiae_per_prius_in_anima - if(prop(a, soul, that_by_which_we_first_sense_and_understand), prop(a, power_of_the_soul, in_the_soul_alone_as_in_its_subject)),
        anima_quo_sentimus_et_intelligimus_primum - prop(a, soul, that_by_which_we_first_sense_and_understand) ],
      prop(a, power_of_the_soul, in_the_soul_alone_as_in_its_subject)).
ratio(st(i, 77, 5), obj(3),
      [ nihil_posset_sine_corpore_sentire - if(prop(e, sensitive_power, in_the_soul_alone_as_in_its_subject), prop(e, soul, sensing_some_things_without_the_body)),
        anima_quaedam_sentit_sine_corpore - prop(a, soul, sensing_some_things_without_the_body),
        pari_ratione_omnium_aliarum - if(prop(i, sensitive_power, in_the_soul_alone_as_in_its_subject), prop(a, power_of_the_soul, in_the_soul_alone_as_in_its_subject)) ],
      prop(a, power_of_the_soul, in_the_soul_alone_as_in_its_subject)).
ratio(st(i, 77, 5), sed_contra,
      [ potentia_sensitiva_in_coniuncto - prop(e, sensitive_power, in_the_soul_alone_as_in_its_subject),
        potentia_sensitiva_potentia_animae - prop(a, sensitive_power, power_of_the_soul) ],
      prop(o, power_of_the_soul, in_the_soul_alone_as_in_its_subject)).
%   The subject of a power is the subject of its operation.  Some
%   operations, understanding and will, are performed without a bodily
%   organ: their powers are in the soul as in a subject.
ratio(st(i, 77, 5), respondeo(1),
      [ potentiae_sine_organo_in_anima - prop(a, principle_of_an_operation_performed_without_a_corporeal_organ, in_the_soul_alone_as_in_its_subject),
        intelligere_et_velle_sine_organo - prop(a, intellectus_et_voluntas, principle_of_an_operation_performed_without_a_corporeal_organ) ],
      prop(a, intellectus_et_voluntas, in_the_soul_alone_as_in_its_subject)).
%   Others, as sight by the eye, are performed by bodily organs: their
%   powers are in the composite as in a subject, not in the soul alone.
ratio(st(i, 77, 5), respondeo(2),
      [ potentiae_per_organa_in_coniuncto - prop(e, principle_of_an_operation_performed_by_a_corporeal_organ, in_the_soul_alone_as_in_its_subject),
        quaedam_operationes_per_organa - prop(a, principle_of_an_operation_performed_by_a_corporeal_organ, power_of_the_soul) ],
      prop(o, power_of_the_soul, in_the_soul_alone_as_in_its_subject)).
%   Ad 1: all the powers belong to the soul, not as their subject, but
%   as their principle.
ratio(st(i, 77, 5), ad(1),
      [ omnes_potentiae_animae_sicut_principii - prop(a, power_of_the_soul, belonging_to_the_soul_as_to_its_principle) ],
      prop(a, power_of_the_soul, belonging_to_the_soul_as_to_its_principle)).
%   Ad 2: all such powers are primarily in the soul, not as in their
%   subject, but as in their principle.
ratio(st(i, 77, 5), ad(2),
      [ per_prius_in_anima_sicut_in_principio - prop(a, power_of_the_soul, primarily_in_the_soul_as_in_its_principle) ],
      prop(a, power_of_the_soul, primarily_in_the_soul_as_in_its_principle)).

solutio(st(i, 77, 5), 1, distinguo(sicut_potentiae_corporis_ad_corpus, sensus(sicut_ad_principium), sensus(sicut_ad_subiectum))).
solutio(st(i, 77, 5), 2, distinguo(potentiae_per_prius_in_anima, sensus(sicut_in_principio), sensus(sicut_in_subiecto))).
%   Ad 3: "with or without the body" may determine the act of sense on
%   the part of the object sensed, things in the body or only in the
%   soul's apprehension; not as it proceeds from the sentient, which is
%   never without a bodily organ.
solutio(st(i, 77, 5), 3, distinguo(anima_quaedam_sentit_sine_corpore, sensus(ex_parte_obiecti_quod_sentitur), sensus(secundum_quod_actus_sentiendi_exit_a_sentiente))).

st_cite(sicut_potentiae_corporis_ad_corpus, 'sicut enim se habent potentiae corporis ad corpus, ita se habent potentiae animae ad animam', 'for as the powers of the body are to the body; so are the powers of the soul to the soul').
st_cite(corpus_subiectum_corporalium_potentiarum, 'sed corpus est subiectum corporalium potentiarum', 'but the body is the subject of the corporeal powers').
st_cite(potentiae_per_prius_in_anima, 'sed propria principia operationum animae sunt potentiae; ergo potentiae per prius sunt in anima', 'but the natural principles of the operations of the soul are the powers; therefore the powers are primarily in the soul').
st_cite(anima_quo_sentimus_et_intelligimus_primum, 'operationes potentiarum animae attribuuntur corpori propter animam, quia, ut dicitur in II de anima, anima est quo sentimus et intelligimus primum', 'the operations of the powers of the soul are attributed to the body by reason of the soul; because, as the Philosopher says (De Anima ii, 2), "The soul is that by which we sense and understand primarily"').
st_cite(nihil_posset_sine_corpore_sentire, 'sed si potentia sensitiva non esset in sola anima sicut in subiecto, nihil posset sine corpore sentire', 'but if the sensitive powers were not in the soul alone as their subject, the soul could not sense anything without the body').
st_cite(anima_quaedam_sentit_sine_corpore, 'Augustinus dicit, XII super Gen. ad Litt., quod anima quaedam sentit non per corpus, immo sine corpore, ut est timor et huiusmodi', 'Augustine says (Gen. ad lit. xii, 7,24) that the soul senses certain things, not through the body, in fact, without the body, as fear and such like').
st_cite(pari_ratione_omnium_aliarum, 'ergo anima est subiectum potentiae sensitivae; et pari ratione, omnium aliarum potentiarum', 'therefore the soul is the subject of the sensitive powers; and for a similar reason, of all the other powers').
st_cite(potentia_sensitiva_in_coniuncto, 'philosophus dicit, in libro de somno et vigilia quod sentire non est proprium animae neque corporis, sed coniuncti; potentia ergo sensitiva est in coniuncto sicut in subiecto', 'the Philosopher says (De Somno et Vigilia i) that "sensation belongs neither to the soul, nor to the body, but to the composite"; therefore the sensitive power is in "the composite" as its subject').
st_cite(potentia_sensitiva_potentia_animae, '(implicitum:) potentia sensitiva est potentia animae', '(implicit:) the sensitive power is a power of the soul').
st_cite(potentiae_sine_organo_in_anima, 'unde potentiae quae sunt harum operationum principia, sunt in anima sicut in subiecto', 'hence the powers of these operations are in the soul as their subject').
st_cite(intelligere_et_velle_sine_organo, 'quaedam operationes sunt animae, quae exercentur sine organo corporali, ut intelligere et velle', 'some operations of the soul are performed without a corporeal organ, as understanding and will').
st_cite(potentiae_per_organa_in_coniuncto, 'et ideo potentiae quae sunt talium operationum principia, sunt in coniuncto sicut in subiecto, et non in anima sola', 'therefore the powers which are the principles of these operations have their subject in the composite, and not in the soul alone').
st_cite(quaedam_operationes_per_organa, 'quaedam vero operationes sunt animae, quae exercentur per organa corporalia; sicut visio per oculum, et auditus per aurem', 'but some operations of the soul are performed by means of corporeal organs; as sight by the eye, and hearing by the ear').
st_cite(omnes_potentiae_animae_sicut_principii, 'omnes potentiae dicuntur esse animae, non sicut subiecti, sed sicut principii, quia per animam coniunctum habet quod tales operationes operari possit', 'all the powers are said to belong to the soul, not as their subject, but as their principle; because it is by the soul that the composite has the power to perform such operations').
st_cite(per_prius_in_anima_sicut_in_principio, 'omnes huiusmodi potentiae per prius sunt in anima quam in coniuncto, non sicut in subiecto, sed sicut in principio', 'all such powers are primarily in the soul, as compared to the composite; not as in their subject, but as in their principle').

%   ================================================================
%   a.6  Utrum omnes potentiae animae ab essentia eius fluant.

conclusio(st(i, 77, 6), prop(a, potentiae_animae, derived_from_the_essence_of_the_soul)).

ratio(st(i, 77, 6), obj(1),
      [ ab_uno_simplici_non_procedunt_diversa - prop(e, derived_from_one_simple_thing, many_and_various),
        potentiae_multae_et_diversae - prop(a, potentiae_animae, many_and_various),
        essentia_animae_una_et_simplex - prop(a, derived_from_the_essence_of_the_soul, derived_from_one_simple_thing) ],
      prop(e, potentiae_animae, derived_from_the_essence_of_the_soul)).
ratio(st(i, 77, 6), obj(2),
      [ a_quo_procedit_est_causa - prop(a, derived_from_the_essence_of_the_soul, having_the_essence_of_the_soul_as_their_cause),
        essentia_non_causa_potentiarum - prop(e, potentiae_animae, having_the_essence_of_the_soul_as_their_cause) ],
      prop(e, potentiae_animae, derived_from_the_essence_of_the_soul)).
ratio(st(i, 77, 6), obj(3),
      [ emanatio_motum_nominat - prop(a, derived_from_the_essence_of_the_soul, produced_by_some_movement_of_the_soul),
        neque_anima_movetur - prop(e, potentiae_animae, produced_by_some_movement_of_the_soul) ],
      prop(e, potentiae_animae, derived_from_the_essence_of_the_soul)).
ratio(st(i, 77, 6), sed_contra,
      [ subiectum_causa_propriorum_accidentium - prop(a, among_the_natural_properties_of_the_soul, derived_from_the_essence_of_the_soul),
        potentiae_proprietates_naturales - prop(a, potentiae_animae, among_the_natural_properties_of_the_soul) ],
      prop(a, potentiae_animae, derived_from_the_essence_of_the_soul)).
%   A proper accident is caused by its subject as actual and received in
%   it as potential; the subject of the powers is the soul alone or the
%   composite, which is actual by the soul.
ratio(st(i, 77, 6), respondeo,
      [ accidens_causatur_a_subiecto_ut_actu - prop(a, accidents_whose_subject_is_actual_by_the_soul, derived_from_the_essence_of_the_soul),
        subiectum_potentiarum_anima_vel_compositum - prop(a, potentiae_animae, accidents_whose_subject_is_actual_by_the_soul) ],
      prop(a, potentiae_animae, derived_from_the_essence_of_the_soul)).
%   Ad 2: the subject is the final and in a way the active cause of its
%   proper accident, and as it were its material cause.
ratio(st(i, 77, 6), ad(2),
      [ essentia_causa_sicut_finis_et_principium - prop(a, potentiae_animae, having_the_essence_of_the_soul_as_their_cause) ],
      prop(a, potentiae_animae, having_the_essence_of_the_soul_as_their_cause)).
%   Ad 3: proper accidents emanate from the subject not by transmutation
%   but by a natural resultance, as color from light.
ratio(st(i, 77, 6), ad(3),
      [ non_per_transmutationem - prop(e, potentiae_animae, produced_by_some_movement_of_the_soul),
        per_naturalem_resultationem - prop(a, potentiae_animae, derived_from_the_essence_of_the_soul) ],
      prop(o, derived_from_the_essence_of_the_soul, produced_by_some_movement_of_the_soul)).

%   Ad 1: many things may proceed from one simple thing in a certain
%   order, or by the diversity of recipients.
solutio(st(i, 77, 6), 1, distinguo(ab_uno_simplici_non_procedunt_diversa, sensus(absque_ordine_et_in_uno_recipiente), sensus(ordine_quodam_vel_propter_diversitatem_recipientium))).
solutio(st(i, 77, 6), 2, nego(essentia_non_causa_potentiarum)).
solutio(st(i, 77, 6), 3, nego(emanatio_motum_nominat)).

st_cite(ab_uno_simplici_non_procedunt_diversa, 'ab uno enim simplici non procedunt diversa', 'for different things do not proceed from one simple thing').
st_cite(potentiae_multae_et_diversae, 'cum ergo potentiae animae sint multae et diversae', 'since, therefore, the powers of the soul are many and various').
st_cite(essentia_animae_una_et_simplex, 'essentia autem animae est una et simplex', 'but the essence of the soul is one and simple').
st_cite(a_quo_procedit_est_causa, 'illud a quo aliud procedit, est causa eius', 'that from which a thing proceeds is its cause').
st_cite(essentia_non_causa_potentiarum, 'sed essentia animae non potest dici causa potentiarum; ut patet discurrenti per singula causarum genera', 'but the essence of the soul cannot be said to be the cause of the powers; as is clear if one considers the different kinds of causes').
st_cite(emanatio_motum_nominat, 'emanatio quendam motum nominat', 'emanation involves some sort of movement').
st_cite(neque_anima_movetur, 'sed nihil movetur a seipso, ... neque etiam anima movetur, ut probatur in I de anima', 'but nothing is moved by itself, ... neither is the soul moved, as the Philosopher proves (De Anima i, 4)').
st_cite(subiectum_causa_propriorum_accidentium, 'sed subiectum est causa propriorum accidentium, unde et ponitur in definitione accidentis', 'but the subject is the cause of its proper accidents; whence also it is included in the definition of accident').
st_cite(potentiae_proprietates_naturales, 'potentiae animae sunt quaedam proprietates naturales ipsius', 'the powers of the soul are its natural properties').
st_cite(accidens_causatur_a_subiecto_ut_actu, 'quia iam dictum est quod accidens causatur a subiecto secundum quod est actu, et recipitur in eo inquantum est in potentia', 'because it has already been said that the accident is caused by the subject according as it is actual, and is received into it according as it is in potentiality').
st_cite(subiectum_potentiarum_anima_vel_compositum, 'potentiarum animae subiectum est vel ipsa anima sola, ... vel compositum; compositum autem est in actu per animam', 'either the subject of the soul\'s powers is the soul itself alone, ... or else this subject is the composite; now the composite is actual by the soul').
st_cite(essentia_causa_sicut_finis_et_principium, 'ex hoc potest accipi quod essentia animae est causa omnium potentiarum sicut finis et sicut principium activum; quarundam autem sicut susceptivum', 'from this we may gather that the essence of the soul is the cause of all its powers, as their end, and as their active principle; and of some as receptive thereof').
st_cite(non_per_transmutationem, 'emanatio propriorum accidentium a subiecto non est per aliquam transmutationem', 'the emanation of proper accidents from their subject is not by way of transmutation').
st_cite(per_naturalem_resultationem, 'sed per aliquam naturalem resultationem, sicut ex uno naturaliter aliud resultat, ut ex luce color', 'but by a certain natural resultance; thus one thing results naturally from another, as color from light').

%   ================================================================
%   a.7  Utrum una potentia animae oriatur ab alia.

conclusio(st(i, 77, 7), prop(a, sensus_hominis, derived_from_the_essence_of_the_soul_by_means_of_another_power)).
conclusio(st(i, 77, 7), prop(i, power_of_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power)).

ratio(st(i, 77, 7), obj(1),
      [ quae_simul_esse_incipiunt - prop(e, created_at_the_same_time_with_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power),
        omnes_potentiae_simul_concreatae - prop(a, power_of_the_soul, created_at_the_same_time_with_the_soul) ],
      prop(e, power_of_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power)).
ratio(st(i, 77, 7), obj(2),
      [ oritur_sicut_accidens_a_subiecto - prop(a, derived_from_the_essence_of_the_soul_by_means_of_another_power, having_another_power_as_its_subject),
        accidentis_non_est_accidens - prop(e, power_of_the_soul, having_another_power_as_its_subject) ],
      prop(e, power_of_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power)).
ratio(st(i, 77, 7), obj(3),
      [ oritur_ex_simili_secundum_speciem - prop(a, derived_from_the_essence_of_the_soul_by_means_of_another_power, like_in_species_to_that_from_which_it_arises),
        potentiae_ex_opposito_dividuntur - prop(e, power_of_the_soul, like_in_species_to_that_from_which_it_arises) ],
      prop(e, power_of_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power)).
ratio(st(i, 77, 7), sed_contra,
      [ actus_phantasiae_ab_actu_sensus - prop(a, phantasia, derived_from_the_essence_of_the_soul_by_means_of_another_power),
        phantasia_potentia_animae - prop(a, phantasia, power_of_the_soul) ],
      prop(i, power_of_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power)).
%   What is nearer the first is in a way the cause of what is more
%   remote; the senses are for the intellect, and a deficient
%   participation of it, so proceed from it as the imperfect from the
%   perfect, by way of end and active principle.
ratio(st(i, 77, 7), respondeo(1),
      [ quod_est_primo_propinquius_causa_remotiorum - prop(a, an_imperfect_participation_of_the_intellect, derived_from_the_essence_of_the_soul_by_means_of_another_power),
        sensus_deficiens_participatio_intellectus - prop(a, sensus_hominis, an_imperfect_participation_of_the_intellect) ],
      prop(a, sensus_hominis, derived_from_the_essence_of_the_soul_by_means_of_another_power)).
ratio(st(i, 77, 7), respondeo(2),
      [ una_potentia_mediante_alia - prop(a, sensus_hominis, derived_from_the_essence_of_the_soul_by_means_of_another_power),
        sensus_potentia_animae - prop(a, sensus_hominis, power_of_the_soul) ],
      prop(i, power_of_the_soul, derived_from_the_essence_of_the_soul_by_means_of_another_power)).

%   Ad 1: as a power flows from the essence by a natural resultance and
%   is simultaneous with the soul, so one power with regard to another.
solutio(st(i, 77, 7), 1, distinguo(quae_simul_esse_incipiunt, sensus(de_ortu_per_transmutationem), sensus(de_ortu_per_naturalem_resultationem))).
%   Ad 2: an accident cannot of itself be the subject of an accident, but
%   one accident is received before another, as surface before color.
solutio(st(i, 77, 7), 2, distinguo(accidentis_non_est_accidens, sensus(per_se), sensus(inquantum_substantia_uno_accidente_mediante_recipit_aliud))).
%   Ad 3: the powers are opposed as perfect and imperfect, which does
%   not prevent the imperfect from proceeding from the perfect.
solutio(st(i, 77, 7), 3, distinguo(oritur_ex_simili_secundum_speciem, sensus(de_oppositis_quae_non_se_habent_ut_perfectum_et_imperfectum), sensus(de_oppositis_ut_perfectum_et_imperfectum))).

st_cite(quae_simul_esse_incipiunt, 'eorum enim quae simul esse incipiunt, unum non oritur ab alio', 'for if several things arise together, one of them does not arise from another').
st_cite(omnes_potentiae_simul_concreatae, 'sed omnes potentiae animae sunt simul animae concreatae', 'but all the powers of the soul are created at the same time with the soul').
st_cite(oritur_sicut_accidens_a_subiecto, 'potentia animae oritur ab anima sicut accidens a subiecto', 'the power of the soul arises from the soul as an accident from the subject').
st_cite(accidentis_non_est_accidens, 'sed una potentia animae non potest esse subiectum alterius, quia accidentis non est accidens', 'but one power of the soul cannot be the subject of another; because nothing is the accident of an accident').
st_cite(oritur_ex_simili_secundum_speciem, 'oppositum non oritur a suo opposito, sed unumquodque oritur ex simili secundum speciem', 'one opposite does not arise from the other opposite; but everything arises from that which is like it in species').
st_cite(potentiae_ex_opposito_dividuntur, 'potentiae autem animae ex opposito dividuntur, sicut diversae species', 'now the powers of the soul are oppositely divided, as various species').
st_cite(actus_phantasiae_ab_actu_sensus, 'potentiae cognoscuntur per actus; sed actus unius potentiae causatur ab alio; sicut actus phantasiae ab actu sensus', 'powers are known by their actions; but the action of one power is caused by the action of another power, as the action of the imagination by the action of the senses').
st_cite(phantasia_potentia_animae, '(implicitum:) phantasia est potentia animae', '(implicit:) the imagination is a power of the soul').
st_cite(quod_est_primo_propinquius_causa_remotiorum, 'in his quae secundum ordinem naturalem procedunt ab uno, sicut primum est causa omnium, ita quod est primo propinquius, est quodammodo causa eorum quae sunt magis remota', 'in those things which proceed from one according to a natural order, as the first is the cause of all, so that which is nearer to the first is, in a way, the cause of those which are more remote').
st_cite(sensus_deficiens_participatio_intellectus, 'sensus etiam est quaedam deficiens participatio intellectus, unde secundum naturalem originem quodammodo est ab intellectu, sicut imperfectum a perfecto', 'the senses, moreover, are a certain imperfect participation of the intelligence; wherefore, according to their natural origin, they proceed from the intelligence as the imperfect from the perfect').
st_cite(una_potentia_mediante_alia, 'et ideo una potentia animae ab essentia animae procedit mediante alia', 'therefore one power of the soul proceeds from the essence of the soul by the medium of another').
st_cite(sensus_potentia_animae, '(implicitum:) sensus est potentia animae', '(implicit:) sense is a power of the soul').

%   ================================================================
%   a.8  Utrum omnes potentiae animae remaneant in anima a corpore
%        separata.

conclusio(st(i, 77, 8), prop(a, intellectus_et_voluntas, actually_in_the_separated_soul)).
conclusio(st(i, 77, 8), prop(e, potentiae_sensitivae, actually_in_the_separated_soul)).

ratio(st(i, 77, 8), obj(1),
      [ anima_secum_trahens_sensum - prop(a, potentiae_sensitivae, taken_with_it_by_the_soul_withdrawing_from_the_body),
        quod_trahit_secum_manet - prop(a, taken_with_it_by_the_soul_withdrawing_from_the_body, actually_in_the_separated_soul) ],
      prop(a, potentiae_sensitivae, actually_in_the_separated_soul)).
ratio(st(i, 77, 8), obj(2),
      [ potentiae_naturales_proprietates - prop(a, potentiae_sensitivae, among_the_natural_properties_of_the_soul),
        proprium_semper_inest - prop(a, among_the_natural_properties_of_the_soul, actually_in_the_separated_soul) ],
      prop(a, potentiae_sensitivae, actually_in_the_separated_soul)).
ratio(st(i, 77, 8), obj(3),
      [ debilitas_via_ad_corruptionem - prop(a, corrupted_when_the_body_is_corrupted, weakened_when_the_body_becomes_weak),
        non_debilitantur_debilitato_corpore - prop(e, potentiae_sensitivae, weakened_when_the_body_becomes_weak),
        non_corrumpuntur_sed_manent - if(prop(e, potentiae_sensitivae, corrupted_when_the_body_is_corrupted), prop(a, potentiae_sensitivae, actually_in_the_separated_soul)) ],
      prop(a, potentiae_sensitivae, actually_in_the_separated_soul)).
ratio(st(i, 77, 8), obj(4),
      [ memoria_manet_in_anima_separata - prop(a, memoria, actually_in_the_separated_soul),
        per_consequens_aliae_potentiae_sensitivae - if(prop(a, memoria, actually_in_the_separated_soul), prop(a, potentiae_sensitivae, actually_in_the_separated_soul)) ],
      prop(a, potentiae_sensitivae, actually_in_the_separated_soul)).
ratio(st(i, 77, 8), obj(5),
      [ gaudium_et_tristitia_in_concupiscibili - if(prop(a, anima_separata, grieving_and_rejoicing), prop(a, vis_concupiscibilis, actually_in_the_separated_soul)),
        animae_separatae_tristantur_et_gaudent - prop(a, anima_separata, grieving_and_rejoicing),
        concupiscibilis_potentia_sensitivae_partis - prop(a, vis_concupiscibilis, of_the_sensitive_or_nutritive_part) ],
      prop(a, vis_concupiscibilis, actually_in_the_separated_soul)).
ratio(st(i, 77, 8), obj(6),
      [ anima_separata_videt_imaginaria_visione - prop(a, phantasia, actually_in_the_separated_soul),
        imaginatio_potentia_sensitivae_partis - if(prop(a, phantasia, actually_in_the_separated_soul), prop(a, potentiae_sensitivae, actually_in_the_separated_soul)) ],
      prop(a, potentiae_sensitivae, actually_in_the_separated_soul)).
ratio(st(i, 77, 8), sed_contra,
      [ caro_cum_sensibus_suis - prop(a, potentiae_sensitivae, joined_with_the_flesh),
        defuncta_carne_non_manent - prop(e, joined_with_the_flesh, actually_in_the_separated_soul) ],
      prop(e, potentiae_sensitivae, actually_in_the_separated_soul)).
%   Some powers are in the soul alone as in a subject, the intellect and
%   the will; these must remain after the body is destroyed.
ratio(st(i, 77, 8), respondeo(1),
      [ huiusmodi_potentiae_manent - prop(a, in_the_soul_alone_as_in_its_subject, actually_in_the_separated_soul),
        intellectus_et_voluntas_in_anima_sola - prop(a, intellectus_et_voluntas, in_the_soul_alone_as_in_its_subject) ],
      prop(a, intellectus_et_voluntas, actually_in_the_separated_soul)).
%   Others are in the composite as in a subject, all the powers of the
%   sensitive and nutritive parts; an accident cannot remain when its
%   subject is destroyed, so these remain in the soul virtually only, as
%   in their principle or root.
ratio(st(i, 77, 8), respondeo(2),
      [ destructo_subiecto_non_remanet_accidens - prop(e, in_the_composite_as_in_its_subject, actually_in_the_separated_soul),
        potentiae_sensitivae_partis_in_coniuncto - prop(a, of_the_sensitive_or_nutritive_part, in_the_composite_as_in_its_subject),
        potentiae_sensitivae_sensitivae_partis - prop(a, potentiae_sensitivae, of_the_sensitive_or_nutritive_part) ],
      prop(e, potentiae_sensitivae, actually_in_the_separated_soul)).
%   Ad 5: sorrow and joy are in the separated soul by the intellectual
%   appetite, as in the angels.
ratio(st(i, 77, 8), ad(5),
      [ secundum_appetitum_intellectivum - prop(a, anima_separata, grieving_and_rejoicing_by_the_intellectual_appetite),
        sicut_etiam_in_angelis - prop(a, grieving_and_rejoicing_by_the_intellectual_appetite, grieving_and_rejoicing) ],
      prop(a, anima_separata, grieving_and_rejoicing)).
%   Ad 6: Augustine speaks there as inquiring, not asserting, and
%   retracted some of it; the imagination, a power of the sensitive part,
%   does not remain actually, as the respondeo shows.
ratio(st(i, 77, 8), ad(6),
      [ talium_potentiarum_nulla_actio_sine_organo - prop(e, of_the_sensitive_or_nutritive_part, actually_in_the_separated_soul),
        imaginatio_sensitivae_partis - prop(a, phantasia, of_the_sensitive_or_nutritive_part) ],
      prop(e, phantasia, actually_in_the_separated_soul)).

%   Ad 1: that book has no authority; yet the soul may be said to take
%   these powers with it, not actually, but virtually.
solutio(st(i, 77, 8), 1, distinguo(anima_secum_trahens_sensum, sensus(virtute_tantum), sensus(actu))).
%   Ad 2: these powers are properties not of the soul alone, but of the
%   composite.
solutio(st(i, 77, 8), 2, distinguo(potentiae_naturales_proprietates, sensus(proprietates_animae_ut_principii), sensus(proprietates_solius_animae_ut_subiecti))).
%   Ad 3: they are said not to be weakened because the soul, their
%   virtual principle, remains unchangeable.
solutio(st(i, 77, 8), 3, distinguo(non_debilitantur_debilitato_corpore, sensus(quantum_ad_animam_quae_est_virtuale_principium_earum), sensus(prout_sunt_in_coniuncto_sicut_in_subiecto))).
%   Ad 4: that recollection is memory in the mind, as Augustine places
%   it, not memory as a part of the sensitive soul.
solutio(st(i, 77, 8), 4, distinguo(memoria_manet_in_anima_separata, sensus(de_memoria_in_mente), sensus(de_memoria_quae_est_pars_animae_sensitivae))).
solutio(st(i, 77, 8), 5, nego(gaudium_et_tristitia_in_concupiscibili)).
solutio(st(i, 77, 8), 6, nego(anima_separata_videt_imaginaria_visione)).

st_cite(anima_secum_trahens_sensum, 'dicitur enim in libro de spiritu et anima, quod anima recedit a corpore, secum trahens sensum et imaginationem, rationem et intellectum et intelligentiam, concupiscibilitatem et irascibilitatem', 'for we read in the book De Spiritu et Anima that "the soul withdraws from the body, taking with itself sense and imagination, reason and intelligence, concupiscibility and irascibility"').
st_cite(quod_trahit_secum_manet, '(implicitum:) quod anima recedens a corpore secum trahit, manet in anima separata', '(implicit:) what the soul takes with itself in withdrawing from the body remains in the separated soul').
st_cite(potentiae_naturales_proprietates, 'potentiae animae sunt eius naturales proprietates', 'the powers of the soul are its natural properties').
st_cite(proprium_semper_inest, 'sed proprium semper inest, et nunquam separatur ab eo cuius est proprium; ergo potentiae animae sunt in ea etiam post mortem', 'but properties are always in that to which they belong; and are never separated from it; therefore the powers of the soul are in it even after death').
st_cite(debilitas_via_ad_corruptionem, 'sed debilitas est via ad corruptionem', 'but weakness is the road to corruption').
st_cite(non_debilitantur_debilitato_corpore, 'potentiae animae, etiam sensitivae, non debilitantur debilitato corpore, quia, ut dicitur in I de anima, si senex accipiat oculum iuvenis, videbit utique sicut et iuvenis', 'the powers even of the sensitive soul are not weakened when the body becomes weak; because, as the Philosopher says (De Anima i, 4), "If an old man were given the eye of a young man, he would see even as well as a young man"').
st_cite(non_corrumpuntur_sed_manent, 'ergo potentiae animae non corrumpuntur corrupto corpore, sed manent in anima separata', 'therefore the powers of the soul are not corrupted when the body is corrupted, but remain in the separated soul').
st_cite(memoria_manet_in_anima_separata, 'sed memoria manet in anima separata, dicitur enim, Luc. XVI, diviti epuloni in Inferno secundum animam existenti, recordare quia recepisti bona in vita tua', 'but memory remains in the separated soul; for it was said to the rich glutton whose soul was in hell: "Remember that thou didst receive good things during thy lifetime" (Lk. 16:25)').
st_cite(per_consequens_aliae_potentiae_sensitivae, 'memoria est potentia animae sensitivae, ut philosophus probat; ... ergo memoria manet in anima separata; et per consequens aliae potentiae sensitivae partis', 'memory is a power of the sensitive soul, as the Philosopher proves (De Memor. et Remin. 1); ... therefore memory remains in the separated soul; and consequently the other powers of the sensitive part').
st_cite(gaudium_et_tristitia_in_concupiscibili, 'gaudium et tristitia sunt in concupiscibili', 'joy and sorrow are in the concupiscible part').
st_cite(animae_separatae_tristantur_et_gaudent, 'manifestum est autem animas separatas tristari et gaudere de praemiis vel poenis quas habent', 'but it is clear that separate souls grieve or rejoice at the pains or rewards which they receive').
st_cite(concupiscibilis_potentia_sensitivae_partis, 'concupiscibili, quae est potentia sensitivae partis', 'the concupiscible part, which is a power of the sensitive soul').
st_cite(anima_separata_videt_imaginaria_visione, 'Augustinus dicit, XII super Gen. ad Litt., quod sicut anima, cum corpus iacet sine sensu nondum penitus mortuum, videt quaedam secundum imaginariam visionem; ita cum fuerit a corpore penitus separata per mortem', 'Augustine says (Gen. ad lit. xii, 32) that, as the soul, when the body lies senseless, yet not quite dead, sees some things by imaginary vision; so also when by death the soul is quite separate from the body').
st_cite(imaginatio_potentia_sensitivae_partis, 'sed imaginatio est potentia sensitivae partis; ergo potentia sensitivae partis manet in anima separata; et per consequens omnes aliae potentiae', 'but the imagination is a power of the sensitive part; therefore the power of the sensitive part remains in the separate soul; and consequently all the other powers').
st_cite(caro_cum_sensibus_suis, 'dicitur in libro de Eccles. Dogmat., ex duabus tantum substantiis constat homo, anima cum ratione sua, et carne cum sensibus suis', 'it is said (De Eccl. Dogm. xix) that "of two substances only does man consist; the soul with its reason, and the body with its senses"').
st_cite(defuncta_carne_non_manent, 'ergo, defuncta carne, potentiae sensitivae non manent', 'therefore the body being dead, the sensitive powers do not remain').
st_cite(huiusmodi_potentiae_manent, 'et huiusmodi potentiae necesse est quod maneant in anima, corpore destructo', 'these powers must remain in the soul, after the destruction of the body').
st_cite(intellectus_et_voluntas_in_anima_sola, 'sed quaedam potentiae comparantur ad animam solam sicut ad subiectum, ut intellectus et voluntas', 'but some powers belong to the soul alone as their subject; as the intelligence and the will').
st_cite(destructo_subiecto_non_remanet_accidens, 'destructo autem subiecto, non potest accidens remanere; unde, corrupto coniuncto, non manent huiusmodi potentiae actu; sed virtute tantum manent in anima, sicut in principio vel radice', 'now accidents cannot remain after the destruction of the subject; wherefore, the composite being destroyed, such powers do not remain actually; but they remain virtually in the soul, as in their principle or root').
st_cite(potentiae_sensitivae_partis_in_coniuncto, 'quaedam vero potentiae sunt in coniuncto sicut in subiecto, sicut omnes potentiae sensitivae partis et nutritivae', 'but other powers are subjected in the composite; as all the powers of the sensitive and nutritive parts').
st_cite(potentiae_sensitivae_sensitivae_partis, '(implicitum:) potentiae sensitivae sunt sensitivae partis', '(implicit:) the sensitive powers belong to the sensitive part').
st_cite(secundum_appetitum_intellectivum, 'tristitia et gaudium sunt in anima separata, non secundum appetitum sensitivum, sed secundum appetitum intellectivum', 'in the separate soul, sorrow and joy are not in the sensitive, but in the intellectual appetite').
st_cite(sicut_etiam_in_angelis, 'sicut etiam in Angelis', 'as in the angels').
st_cite(talium_potentiarum_nulla_actio_sine_organo, 'quia talium potentiarum nulla est actio nisi per organum corporeum', 'because these powers have no act apart from the corporeal organ').
st_cite(imaginatio_sensitivae_partis, '(implicitum:) imaginatio est potentia sensitivae partis, ut in obiectione dicitur', '(implicit:) the imagination is a power of the sensitive part, as the objection says').
