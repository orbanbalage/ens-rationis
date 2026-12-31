/*  summa/prima_pars/q114.pl -- I q.114, the assaults of the demons.

    De impugnatione Daemonum: the demons assail men, the order of the
    assault being from God (a.1); to tempt is the devil's proper office
    (a.2); not every sin is directly from his instigation, though he is
    the indirect cause of all (a.3); the demons cannot work miracles
    properly so called, but can work wonders and sometimes real things
    (a.4); a demon overcome is kept for a time from assailing the same man
    (a.5).  Texts are in summa/data/prima_pars/q114.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homines a Daemonibus impugnentur.

conclusio(st(i, 114, 1), prop(a, demon, assailing_men)).

%   Obj 1: whoever is deputed to men is sent by God, as the angels are;
%   and the demons, who seek the loss of souls, are not sent by God.
ratio(st(i, 114, 1), obj(1),
      [ angeli_deputantur_ad_hominum_custodiam_missi_a_deo - prop(a, assailing_men, sent_by_god),
        daemones_non_mittuntur_a_deo - prop(e, demon, sent_by_god) ],
      prop(e, demon, assailing_men)).
%   Obj 2: it is no fair fight for the weak and ignorant against the
%   strong and astute.
ratio(st(i, 114, 1), obj(2),
      [ non_est_ergo_permittendum_a_deo_ut_homines_a_daemonibus_impugnentur - prop(e, fighting_men_on_unequal_terms, assailing_men),
        daemones_inaequali_pugnae_conditione_homines_impugnant - prop(a, demon, fighting_men_on_unequal_terms) ],
      prop(e, demon, assailing_men)).
%   Obj 3: the assaults of the flesh and the world suffice for man's
%   exercise.
ratio(st(i, 114, 1), obj(3),
      [ ad_exercitium_hominum_sufficit_impugnatio_carnis_et_mundi - prop(a, impugnatio_carnis_et_mundi, sufficient_for_the_exercise_of_men),
        ergo_non_videtur_necessarium_quod_a_daemonibus_impugnentur - if(prop(a, impugnatio_carnis_et_mundi, sufficient_for_the_exercise_of_men), prop(e, demon, assailing_men)) ],
      prop(e, demon, assailing_men)).
ratio(st(i, 114, 1), sed_contra,
      [ non_est_nobis_colluctatio_adversus_carnem_sed_adversus_principes_et_potestates - prop(a, demon, assailing_men) ],
      prop(a, demon, assailing_men)).
%   The assault itself comes from the malice of the demons, who through
%   envy strive to hinder man's progress.
ratio(st(i, 114, 1), respondeo(1),
      [ daemones_propter_invidiam_profectum_hominum_impedire_nituntur - prop(a, demon, striving_through_envy_to_hinder_the_progress_of_men),
        impugnatio_ex_daemonum_malitia_procedit - prop(a, striving_through_envy_to_hinder_the_progress_of_men, assailing_men) ],
      prop(a, demon, assailing_men)).
%   But the order of the assault is from God, who knows how to use evil
%   by ordering it to good.
ratio(st(i, 114, 1), respondeo(2),
      [ ordo_impugnationis_est_a_deo - prop(a, impugnatio_daemonum, ordered_by_god_to_good) ],
      prop(a, impugnatio_daemonum, ordered_by_god_to_good)).
%   Ad 1: demons who assail by punishing are sent by God.
ratio(st(i, 114, 1), ad(1),
      [ impugnant_homines_puniendo_et_sic_mittuntur_a_deo - prop(a, daemon_puniens, sent_by_god),
        implicitum_daemon_puniens_est_daemon - prop(a, daemon_puniens, demon) ],
      prop(i, demon, sent_by_god)).
%   Ad 2: the fight is made equal on man's part by the grace of God and
%   the guardianship of the angels.
ratio(st(i, 114, 1), ad(2),
      [ ne_sit_inaequalis_pugnae_conditio_fit_ex_parte_hominis_recompensatio - prop(e, demon, fighting_men_on_unequal_terms) ],
      prop(e, demon, fighting_men_on_unequal_terms)).
%   Ad 3: the flesh and the world would suffice for man's weakness, but
%   not for the demons' malice, which uses both.
ratio(st(i, 114, 1), ad(3),
      [ malitia_daemonum_utroque_utitur_ad_hominum_impugnationem - prop(a, demon, using_the_flesh_and_the_world_to_assail_men) ],
      prop(a, demon, using_the_flesh_and_the_world_to_assail_men)).

%   Ad 1: by instigating to sin they are not sent but permitted; by
%   punishing they are sent.
solutio(st(i, 114, 1), 1, distinguo(daemones_non_mittuntur_a_deo, sensus(instigando_ad_peccatum), sensus(puniendo))).
solutio(st(i, 114, 1), 2, nego(daemones_inaequali_pugnae_conditione_homines_impugnant)).
solutio(st(i, 114, 1), 3, nego(ergo_non_videtur_necessarium_quod_a_daemonibus_impugnentur)).

st_cite(angeli_deputantur_ad_hominum_custodiam_missi_a_deo, 'Angeli enim deputantur ad hominum custodiam, missi a Deo', 'for angels are sent by God to guard man').
st_cite(daemones_non_mittuntur_a_deo, 'sed Daemones non mittuntur a Deo, cum Daemonum intentio sit perdere animas, Dei autem salvare', 'but demons are not sent by God: for the demons'' intention is the loss of souls; whereas God''s is the salvation of souls').
st_cite(non_est_ergo_permittendum_a_deo_ut_homines_a_daemonibus_impugnentur, 'non est ergo permittendum a Deo, qui est omnis iustitiae auctor, ut homines a Daemonibus impugnentur', 'it is not therefore to be permitted by God, the author of all justice, that men should be assailed by demons').
st_cite(daemones_inaequali_pugnae_conditione_homines_impugnant, 'non est aequa conditio pugnae, ut infirmus contra fortem, ignarus contra astutum exponatur ad bellum. Sed homines sunt infirmi et ignari; Daemones autem potentes et astuti', 'it is not a fair fight, for the weak to be set against the strong, and the ignorant against the astute. But men are weak and ignorant, whereas the demons are strong and astute').
st_cite(ad_exercitium_hominum_sufficit_impugnatio_carnis_et_mundi, 'ad exercitium hominum sufficit impugnatio carnis et mundi', 'the assaults of the flesh and the world are enough for man''s exercise').
st_cite(ergo_non_videtur_necessarium_quod_a_daemonibus_impugnentur, 'sed Deus permittit electos suos impugnari propter eorum exercitium. Ergo non videtur necessarium quod a Daemonibus impugnentur', 'but God permits His elect to be assailed that they may be exercised. Therefore there is no need for them to be assailed by the demons').
st_cite(non_est_nobis_colluctatio_adversus_carnem_sed_adversus_principes_et_potestates, 'apostolus dicit, ad Ephes. VI, quod non est nobis colluctatio adversus carnem et sanguinem, sed adversus principes et potestates', 'the Apostle says (Eph. 6:12): "Our wrestling is not against flesh and blood; but against Principalities and Powers"').
st_cite(daemones_propter_invidiam_profectum_hominum_impedire_nituntur, 'qui propter invidiam profectum hominum impedire nituntur', 'who through envy endeavor to hinder man''s progress').
st_cite(impugnatio_ex_daemonum_malitia_procedit, 'impugnatio quidem ipsa ex Daemonum malitia procedit', 'the assault itself is due to the malice of the demons').
st_cite(ordo_impugnationis_est_a_deo, 'sed ordo impugnationis ipsius est a Deo, qui ordinate novit malis uti, ad bona ea ordinando', 'but the ordering of the assault is from God, Who knows how to make orderly use of evil by ordering it to good').
st_cite(impugnant_homines_puniendo_et_sic_mittuntur_a_deo, 'aliquando autem impugnant homines puniendo. Et sic mittuntur a Deo; sicut missus est spiritus mendax ad puniendum Achab regem Israel', 'but sometimes their assault is a punishment to man: and thus they are sent by God; as the lying spirit was sent to punish Achab, King of Israel').
st_cite(implicitum_daemon_puniens_est_daemon, '(implicitum:) Daemon ad puniendum missus est Daemon', '(implicit:) a demon sent to punish is a demon').
st_cite(ne_sit_inaequalis_pugnae_conditio_fit_ex_parte_hominis_recompensatio, 'ad hoc quod non sit inaequalis pugnae conditio, fit ex parte hominis recompensatio, principaliter quidem per auxilium divinae gratiae; secundario autem per custodiam Angelorum', 'in order that the conditions of the fight be not unequal, there is as regards man the promised recompense, to be gained principally through the grace of God, secondarily through the guardianship of the angels').
st_cite(malitia_daemonum_utroque_utitur_ad_hominum_impugnationem, 'infirmitati humanae sufficeret ad exercitium impugnatio quae est a carne et mundo, sed malitiae Daemonum non sufficit, quae utroque utitur ad hominum impugnationem', 'the assault of the flesh and the world would suffice for the exercise of human weakness: but it does not suffice for the demon''s malice, which makes use of both the above in assailing men').

%   ================================================================
%   a.2  Utrum tentare sit proprium Diaboli.

conclusio(st(i, 114, 2), prop(a, diabolus, having_tempting_as_his_proper_office)).

%   Obj 1: God tempts, and the flesh, the world and man.
ratio(st(i, 114, 2), obj(1),
      [ tentavit_deus_abraham - prop(a, god, tempting),
        ergo_non_est_proprium_daemonis_tentare - if(prop(a, god, tempting), prop(e, diabolus, having_tempting_as_his_proper_office)) ],
      prop(e, diabolus, having_tempting_as_his_proper_office)).
%   Obj 2: to tempt is a sign of ignorance, and the demons know what
%   happens among men.
ratio(st(i, 114, 2), obj(2),
      [ tentare_est_ignorantis - prop(a, tempting, ignorant_of_something_about_men),
        daemones_sciunt_quid_circa_homines_agatur - prop(e, diabolus, ignorant_of_something_about_men) ],
      prop(e, diabolus, tempting)).
%   Obj 3: temptation is the road to sin, which is in the will; and the
%   demons cannot change the will.
ratio(st(i, 114, 2), obj(3),
      [ tentatio_est_via_in_peccatum_quod_in_voluntate_consistit - prop(a, tempting, able_to_change_the_will_of_man_from_within),
        daemones_non_possunt_voluntatem_hominis_immutare - prop(e, diabolus, able_to_change_the_will_of_man_from_within) ],
      prop(e, diabolus, tempting)).
ratio(st(i, 114, 2), sed_contra,
      [ diabolus_cuius_officium_est_tentare - prop(a, diabolus, having_tempting_as_his_proper_office) ],
      prop(a, diabolus, having_tempting_as_his_proper_office)).
%   The devil always tempts in order to hurt, by urging man into sin;
%   and in this sense it is his proper office.
ratio(st(i, 114, 2), respondeo,
      [ diabolus_semper_tentat_ut_noceat - prop(a, diabolus, always_tempting_in_order_to_hurt),
        secundum_hoc_dicitur_proprium_officium_eius_tentare - prop(a, always_tempting_in_order_to_hurt, having_tempting_as_his_proper_office) ],
      prop(a, diabolus, having_tempting_as_his_proper_office)).
%   Ad 1 (from the respondeo): God tempts that he may know, as that is
%   said to know which makes others know.
ratio(st(i, 114, 2), ad(1),
      [ deus_tentare_dicitur_ut_sciat_quia_facit_alios_scire - prop(a, god, tempting_only_so_that_it_may_be_known) ],
      prop(a, god, tempting_only_so_that_it_may_be_known)).
%   Ad 2: the inward disposition of man God alone knows; so the devil
%   tempts to explore it.
ratio(st(i, 114, 2), ad(2),
      [ diabolus_tentat_explorando_interiorem_conditionem_hominis - prop(a, diabolus, tempting) ],
      prop(a, diabolus, tempting)).
%   Ad 3: though he cannot change the will, he can change man's lower
%   powers, by which the will is inclined.
ratio(st(i, 114, 2), ad(3),
      [ daemones_non_possunt_voluntatem_hominis_immutare - prop(e, diabolus, able_to_change_the_will_of_man_from_within),
        daemon_potest_immutare_inferiores_hominis_vires_ex_quibus_voluntas_inclinatur - prop(a, diabolus, tempting) ],
      prop(o, tempting, able_to_change_the_will_of_man_from_within)).

solutio(st(i, 114, 2), 1, nego(ergo_non_est_proprium_daemonis_tentare)).
%   Ad 2: the demons know what happens outwardly, not man's inward
%   disposition.
solutio(st(i, 114, 2), 2, distinguo(daemones_sciunt_quid_circa_homines_agatur, sensus(ea_quae_exterius_aguntur), sensus(interiorem_hominis_conditionem))).
solutio(st(i, 114, 2), 3, nego(tentatio_est_via_in_peccatum_quod_in_voluntate_consistit)).

st_cite(tentavit_deus_abraham, 'dicitur enim Deus tentare; secundum illud Gen. XXII, tentavit Deus Abraham', 'for God is said to tempt, according to Gn. 22:1, "God tempted Abraham."').
st_cite(ergo_non_est_proprium_daemonis_tentare, 'tentat etiam caro, et mundus. Et etiam homo dicitur tentare Deum, et hominem. Ergo non est proprium Daemonis tentare', 'moreover man is tempted by the flesh and the world. Again, man is said to tempt God, and to tempt man. Therefore it is not proper to the devil to tempt').
st_cite(tentare_est_ignorantis, 'tentare est ignorantis', 'to tempt is a sign of ignorance').
st_cite(daemones_sciunt_quid_circa_homines_agatur, 'sed Daemones sciunt quid circa homines agatur', 'but the demons know what happens among men').
st_cite(tentatio_est_via_in_peccatum_quod_in_voluntate_consistit, 'tentatio est via in peccatum. Peccatum autem in voluntate consistit', 'temptation is the road to sin. Now sin dwells in the will').
st_cite(daemones_non_possunt_voluntatem_hominis_immutare, 'cum ergo Daemones non possint voluntatem hominis immutare, ut per supra dicta patet', 'since therefore the demons cannot change man''s will, as appears from what has been said above').
st_cite(diabolus_cuius_officium_est_tentare, 'dicitur I ad Thessal. III, ne forte tentaverit vos is qui tentat; Glossa, idest Diabolus, cuius officium est tentare', 'it is written (1 Thess. 3:5): "Lest perhaps he that tempteth should have tempted you": to which the gloss adds, "that is, the devil, whose office it is to tempt."').
st_cite(diabolus_semper_tentat_ut_noceat, 'Diabolus autem semper tentat ut noceat, in peccatum praecipitando', 'the devil, however, always tempts in order to hurt by urging man into sin').
st_cite(secundum_hoc_dicitur_proprium_officium_eius_tentare, 'et secundum hoc, dicitur proprium officium eius tentare, nam etsi homo aliquando sic tentet, hoc agit inquantum est minister Diaboli', 'in this sense it is said to be his proper office to tempt: for thought at times man tempts thus, he does this as minister of the devil').
st_cite(deus_tentare_dicitur_ut_sciat_quia_facit_alios_scire, 'Deus autem tentare dicitur ut sciat, eo modo loquendi quo dicitur scire quod facit alios scire', 'God is said to tempt that He may know, in the same sense as that is said to know which makes others to know').
st_cite(diabolus_tentat_explorando_interiorem_conditionem_hominis, 'interiorem hominis conditionem solus Deus novit ... Et ideo Diabolus tentat explorando interiorem conditionem hominis, ut de illo vitio tentet, ad quod homo magis pronus est', 'the inward disposition of man God alone knows ... hence the devil tempts, in order to explore this inward disposition of man, so that he may tempt him to that vice to which he is most prone').
st_cite(daemon_potest_immutare_inferiores_hominis_vires_ex_quibus_voluntas_inclinatur, 'Daemon, etsi non possit immutare voluntatem, potest tamen, ut supra dictum est, aliqualiter immutare inferiores hominis vires; ex quibus etsi non cogitur voluntas, tamen inclinatur', 'although a demon cannot change the will, yet, as stated above ..., he can change the inferior powers of man, in a certain degree: by which powers, though the will cannot be forced, it can nevertheless be inclined').

%   ================================================================
%   a.3  Utrum omnia peccata hominum ex impugnatione sive tentatione
%   Daemonum proveniant.

conclusio(st(i, 114, 3), prop(o, peccatum_hominis, due_to_the_instigation_of_the_devil)).
conclusio(st(i, 114, 3), prop(a, peccatum_hominis, caused_indirectly_by_the_devil)).

%   Obj 1: the multitude of demons is the cause of all evils.
ratio(st(i, 114, 3), obj(1),
      [ multitudo_daemonum_est_causa_omnium_malorum - prop(a, peccatum_hominis, due_to_the_instigation_of_the_devil) ],
      prop(a, peccatum_hominis, due_to_the_instigation_of_the_devil)).
%   Obj 2: every sinner is "of his father the devil", which is by sinning
%   at the devil's suggestion.
ratio(st(i, 114, 3), obj(2),
      [ hoc_est_inquantum_ex_diaboli_suggestione_peccabant - prop(a, making_the_sinner_a_child_of_the_devil, due_to_the_instigation_of_the_devil),
        de_quolibet_peccatore_dici_posset_vos_ex_patre_diabolo_estis - prop(a, peccatum_hominis, making_the_sinner_a_child_of_the_devil) ],
      prop(a, peccatum_hominis, due_to_the_instigation_of_the_devil)).
%   Obj 3: as all our good is from the suggestion of the good angels, so
%   all our evil from the devil's.
ratio(st(i, 114, 3), obj(3),
      [ omnia_bona_quae_facimus_ex_suggestione_bonorum_angelorum_procedunt - prop(a, bonum_quod_facimus, due_to_the_suggestion_of_the_good_angels),
        ergo_et_omnia_mala_quae_facimus_proveniunt_ex_suggestione_diaboli - if(prop(a, bonum_quod_facimus, due_to_the_suggestion_of_the_good_angels), prop(a, peccatum_hominis, due_to_the_instigation_of_the_devil)) ],
      prop(a, peccatum_hominis, due_to_the_instigation_of_the_devil)).
ratio(st(i, 114, 3), sed_contra,
      [ non_omnes_cogitationes_nostrae_malae_a_diabolo_excitantur - prop(o, peccatum_hominis, due_to_the_instigation_of_the_devil) ],
      prop(o, peccatum_hominis, due_to_the_instigation_of_the_devil)).
%   Directly the devil is not the cause of every sin: some are from free
%   choice and the corruption of the flesh.
ratio(st(i, 114, 3), respondeo(1),
      [ quaedam_peccata_ex_libertate_arbitrii_et_carnis_corruptione - prop(e, peccatum_ex_libero_arbitrio, due_to_the_instigation_of_the_devil),
        implicitum_peccatum_ex_libero_arbitrio_est_peccatum_hominis - prop(a, peccatum_ex_libero_arbitrio, peccatum_hominis) ],
      prop(o, peccatum_hominis, due_to_the_instigation_of_the_devil)).
%   Indirectly he is the cause of all, having instigated the first man,
%   from whose sin a proneness to all sins followed in the whole race.
ratio(st(i, 114, 3), respondeo(2),
      [ ex_peccato_primi_hominis_consecuta_est_pronitas_ad_omnia_peccata - prop(a, peccatum_hominis, arising_from_the_proneness_to_sin_that_followed_the_first_sin),
        diabolus_est_causa_omnium_peccatorum_quia_instigavit_primum_hominem - prop(a, arising_from_the_proneness_to_sin_that_followed_the_first_sin, caused_indirectly_by_the_devil) ],
      prop(a, peccatum_hominis, caused_indirectly_by_the_devil)).
%   Ad 2: sins committed without the devil's instigation still make men
%   his children, by imitation.
ratio(st(i, 114, 3), ad(2),
      [ quaedam_peccata_ex_libertate_arbitrii_et_carnis_corruptione - prop(e, peccatum_ex_libero_arbitrio, due_to_the_instigation_of_the_devil),
        per_peccata_absque_instinctu_diaboli_fiunt_homines_filii_diaboli - prop(a, peccatum_ex_libero_arbitrio, making_the_sinner_a_child_of_the_devil) ],
      prop(o, making_the_sinner_a_child_of_the_devil, due_to_the_instigation_of_the_devil)).
%   Ad 3: man can fall into sin of himself, but cannot advance in merit
%   without divine help, borne by the angels.
ratio(st(i, 114, 3), ad(3),
      [ homo_potest_per_seipsum_ruere_in_peccatum - prop(a, man, able_to_fall_into_sin_of_his_own_accord) ],
      prop(a, man, able_to_fall_into_sin_of_his_own_accord)).

%   Ad 1: Dionysius and Damascene speak of the indirect cause.
solutio(st(i, 114, 3), 1, distinguo(multitudo_daemonum_est_causa_omnium_malorum, sensus(indirecte), sensus(directe))).
solutio(st(i, 114, 3), 2, nego(hoc_est_inquantum_ex_diaboli_suggestione_peccabant)).
solutio(st(i, 114, 3), 3, nego(ergo_et_omnia_mala_quae_facimus_proveniunt_ex_suggestione_diaboli)).

st_cite(multitudo_daemonum_est_causa_omnium_malorum, 'dicit enim Dionysius, IV cap. de Div. Nom., quod multitudo Daemonum est causa omnium malorum et sibi et aliis. Et Damascenus dicit quod omnis malitia et omnis immunditia a Diabolo excogitatae sunt', 'for Dionysius says (Div. Nom. iv) that "the multitude of demons is the cause of all evils, both to themselves and to others." And Damascene says ... that "all malice and all uncleanness have been devised by the devil."').
st_cite(hoc_est_inquantum_ex_diaboli_suggestione_peccabant, 'hoc autem est inquantum ipsi ex Diaboli suggestione peccabant', 'but this was in as far as they sinned through the devil''s instigation').
st_cite(de_quolibet_peccatore_dici_posset_vos_ex_patre_diabolo_estis, 'de quolibet peccatore dici posset quod dominus de Iudaeis dicit, Ioan. VIII, vos ex patre Diabolo estis', 'of every sinner can be said what the Lord said of the Jews (Jn. 8:44): "You are of your father the devil."').
st_cite(omnia_bona_quae_facimus_ex_suggestione_bonorum_angelorum_procedunt, 'sed omnia bona quae facimus, ex suggestione bonorum Angelorum procedunt, quia divina ad nos mediantibus Angelis perferuntur', 'but every good thing we do is due to the suggestion of the good angels: because the Divine gifts are borne to us by the angels').
st_cite(ergo_et_omnia_mala_quae_facimus_proveniunt_ex_suggestione_diaboli, 'sicut Angeli deputantur ad custodiam hominum, ita Daemones ad impugnationem ... Ergo et omnia mala quae facimus, proveniunt ex suggestione Diaboli', 'as angels are deputed to guard men, so demons are deputed to assail men ... Therefore all the evil we do, is due to the instigation of the devil').
st_cite(non_omnes_cogitationes_nostrae_malae_a_diabolo_excitantur, 'dicitur in libro de Eccles. Dogmat., non omnes cogitationes nostrae malae a Diabolo excitantur, sed aliquoties ex nostri arbitrii motu emergunt', 'it is written (De Eccl. Dogmat. xlix): "Not all our evil thoughts are stirred up by the devil, but sometimes they arise from the movement of our free-will."').
st_cite(quaedam_peccata_ex_libertate_arbitrii_et_carnis_corruptione, 'et hoc modo Diabolus non est causa omnis peccati non enim omnia peccata committuntur Diabolo instigante, sed quaedam ex libertate arbitrii et carnis corruptione', 'and in this way the devil is not the cause of every sin: for all sins are not committed at the devil''s instigation, but some are due to the free-will and the corruption of the flesh').
st_cite(implicitum_peccatum_ex_libero_arbitrio_est_peccatum_hominis, '(implicitum:) peccatum quod ex libertate arbitrii committitur est peccatum hominis', '(implicit:) a sin due to the free-will is a sin of man').
st_cite(ex_peccato_primi_hominis_consecuta_est_pronitas_ad_omnia_peccata, 'ex cuius peccato consecuta est in toto genere humano quaedam pronitas ad omnia peccata', 'from whose sin there resulted a proneness to sin in the whole human race').
st_cite(diabolus_est_causa_omnium_peccatorum_quia_instigavit_primum_hominem, 'et hoc modo dicendum est quod Diabolus est causa omnium peccatorum nostrorum, quia ipse instigavit primum hominem ad peccandum', 'in this way we must admit that the devil is the cause of all our sins; because he it was who instigated the first man to sin').
st_cite(per_peccata_absque_instinctu_diaboli_fiunt_homines_filii_diaboli, 'si qua peccata absque instinctu Diaboli perpetrantur, per ea tamen fiunt homines filii Diaboli, inquantum ipsum primo peccantem imitantur', 'when man commits sin without being thereto instigated by the devil, he nevertheless becomes a child of the devil thereby, in so far as he imitates him who was the first to sin').
st_cite(homo_potest_per_seipsum_ruere_in_peccatum, 'homo potest per seipsum ruere in peccatum, sed ad meritum proficere non potest nisi auxilio divino, quod homini exhibetur mediante ministerio Angelorum', 'man can of his own accord fall into sin: but he cannot advance in merit without the Divine assistance, which is borne to man by the ministry of the angels').

%   ================================================================
%   a.4  Utrum possint vera miracula facere ad seducendum.

conclusio(st(i, 114, 4), prop(e, demon, able_to_work_miracles)).
conclusio(st(i, 114, 4), prop(a, demon, able_to_work_wonders_beyond_human_power)).

%   Obj 1: Antichrist's works will be lying wonders; much more at other
%   times.
ratio(st(i, 114, 4), obj(1),
      [ adventus_antichristi_est_in_signis_et_prodigiis_mendacibus - prop(a, antichristus, working_lying_wonders),
        ergo_multo_magis_alio_tempore_per_daemones_non_fiunt_nisi_signa_mendacia - if(prop(a, antichristus, working_lying_wonders), prop(e, demon, sometimes_producing_something_real)) ],
      prop(e, demon, sometimes_producing_something_real)).
%   Obj 2: real wonders need a change of bodies, and demons cannot change
%   a body into another nature.
ratio(st(i, 114, 4), obj(2),
      [ vera_miracula_per_aliquam_corporum_immutationem_fiunt - prop(a, sometimes_producing_something_real, able_to_transmute_matter_from_form_to_form_by_its_own_power),
        daemones_non_possunt_immutare_corpus_in_aliam_naturam - prop(e, demon, able_to_transmute_matter_from_form_to_form_by_its_own_power) ],
      prop(e, demon, sometimes_producing_something_real)).
%   Obj 3: an argument that proves both ways is useless; so miracles
%   would not confirm the faith, which is unfitting.
ratio(st(i, 114, 4), obj(3),
      [ si_miracula_vera_possunt_fieri_a_daemonibus_non_erunt_efficacia_ad_fidem - if(prop(a, demon, sometimes_producing_something_real), prop(e, miraculum_verum, efficacious_for_confirming_the_faith)),
        dominus_sermonem_confirmat_sequentibus_signis - prop(a, miraculum_verum, efficacious_for_confirming_the_faith) ],
      prop(o, demon, sometimes_producing_something_real)).
ratio(st(i, 114, 4), sed_contra,
      [ magicis_artibus_fiunt_miracula_similia_illis_quae_fiunt_per_servos_dei - prop(a, demon, able_to_work_wonders_beyond_human_power) ],
      prop(a, demon, able_to_work_wonders_beyond_human_power)).
%   A miracle strictly is done outside the order of all created nature,
%   under which every creature's power is contained.
ratio(st(i, 114, 4), respondeo(1),
      [ miraculum_proprie_fit_praeter_ordinem_totius_naturae_creatae - prop(a, able_to_work_miracles, able_to_act_outside_the_order_of_all_created_nature),
        nulla_creatura_potest_agere_praeter_ordinem_totius_naturae_creatae - prop(e, demon, able_to_act_outside_the_order_of_all_created_nature) ],
      prop(e, demon, able_to_work_miracles)).
%   Taken widely, a miracle is what exceeds human power and knowledge,
%   and such the demons can work.
ratio(st(i, 114, 4), respondeo(2),
      [ daemones_possunt_facere_miracula_quae_homines_mirantur - prop(a, demon, able_to_work_wonders_beyond_human_power) ],
      prop(a, demon, able_to_work_wonders_beyond_human_power)).
%   These works are sometimes real things, as the serpents and frogs of
%   Pharaoh's magicians.
ratio(st(i, 114, 4), respondeo(3),
      [ opera_daemonum_sunt_quandoque_verae_res - prop(a, demon, sometimes_producing_something_real) ],
      prop(a, demon, sometimes_producing_something_real)).
%   Ad 1: Antichrist's works are lying wonders either because they
%   deceive the senses, or because, though real, they lead to falsehood.
ratio(st(i, 114, 4), ad(1),
      [ si_sint_vera_prodigia_ad_mendacium_pertrahent_credituros - prop(a, antichristus, leading_believers_into_falsehood) ],
      prop(a, antichristus, leading_believers_into_falsehood)).
%   Ad 2: matter does not obey them at will, but by using the seeds in
%   the elements they can produce what natural powers can.
ratio(st(i, 114, 4), ad(2),
      [ daemones_non_possunt_immutare_corpus_in_aliam_naturam - prop(e, demon, able_to_transmute_matter_from_form_to_form_by_its_own_power),
        transmutationes_quae_fieri_possunt_per_virtutes_naturales_possunt_fieri_per_daemones - prop(a, demon, sometimes_producing_something_real) ],
      prop(o, sometimes_producing_something_real, able_to_transmute_matter_from_form_to_form_by_its_own_power)).
%   Ad 3: magicians and saints do like things for a different end and by
%   a different right.
ratio(st(i, 114, 4), ad(3),
      [ cum_talia_faciunt_magi_qualia_sancti_diverso_fine_et_diverso_iure_fiunt - prop(a, opus_magorum, done_for_a_different_end_and_by_a_different_right) ],
      prop(a, opus_magorum, done_for_a_different_end_and_by_a_different_right)).

solutio(st(i, 114, 4), 1, nego(ergo_multo_magis_alio_tempore_per_daemones_non_fiunt_nisi_signa_mendacia)).
solutio(st(i, 114, 4), 2, nego(vera_miracula_per_aliquam_corporum_immutationem_fiunt)).
solutio(st(i, 114, 4), 3, nego(si_miracula_vera_possunt_fieri_a_daemonibus_non_erunt_efficacia_ad_fidem)).

st_cite(adventus_antichristi_est_in_signis_et_prodigiis_mendacibus, 'operatio enim Daemonum maxime vigebit in operibus Antichristi. Sed sicut apostolus dicit II ad Thessal. II, eius adventus est secundum operationem Satanae, in omni virtute et signis et prodigiis mendacibus', 'for the activity of the demons will show itself especially in the works of Antichrist. But as the Apostle says (2 Thess. 2:9), his "coming is according to the working of Satan, in all power, and signs, and lying wonders."').
st_cite(ergo_multo_magis_alio_tempore_per_daemones_non_fiunt_nisi_signa_mendacia, 'ergo multo magis alio tempore per Daemones non fiunt nisi signa mendacia', 'much more therefore at other times do the demons perform lying wonders').
st_cite(vera_miracula_per_aliquam_corporum_immutationem_fiunt, 'vera miracula per aliquam corporum immutationem fiunt', 'true miracles are wrought by some corporeal change').
st_cite(daemones_non_possunt_immutare_corpus_in_aliam_naturam, 'sed Daemones non possunt immutare corpus in aliam naturam, dicit enim Augustinus, XVIII de Civ. Dei, nec corpus quidem humanum ulla ratione crediderim Daemonum arte vel potestate in membra bestialia posse converti', 'but demons are unable to change the nature of a body; for Augustine says ...: "I cannot believe that the human body can receive the limbs of a beast by means of a demon''s art or power."').
st_cite(si_miracula_vera_possunt_fieri_a_daemonibus_non_erunt_efficacia_ad_fidem, 'argumentum efficaciam non habet, quod se habet ad opposita. Si ergo miracula vera possunt fieri a Daemonibus ad falsitatem persuadendam, non erunt efficacia ad veritatem fidei confirmandam', 'an argument is useless which may prove both ways. If therefore real miracles can be wrought by demons, to persuade one of what is false, they will be useless to confirm the teaching of the faith').
st_cite(dominus_sermonem_confirmat_sequentibus_signis, 'quod est inconveniens, cum dicatur Marci ult., domino cooperante, et sermonem confirmante sequentibus signis', 'this is unfitting; for it is written (Mk. 16:20): "The Lord working withal, and confirming the word with signs that followed."').
st_cite(magicis_artibus_fiunt_miracula_similia_illis_quae_fiunt_per_servos_dei, 'Augustinus dicit, libro octoginta trium quaest., quod magicis artibus fiunt miracula plerumque similia illis miraculis quae fiunt per servos Dei', 'Augustine says ...: "Often by means of the magic art miracles are wrought like those which are wrought by the servants of God."').
st_cite(miraculum_proprie_fit_praeter_ordinem_totius_naturae_creatae, 'miraculum proprie dicitur quod fit praeter ordinem totius naturae creatae, sub quo ordine continetur omnis virtus creaturae', 'in the strict sense a miracle is something done outside the order of the entire created nature, under which order every power of a creature is contained').
st_cite(nulla_creatura_potest_agere_praeter_ordinem_totius_naturae_creatae, 'si miraculum proprie accipiatur, Daemones miracula facere non possunt, nec aliqua creatura, sed solus Deus', 'if we take a miracle in the strict sense, the demons cannot work miracles, nor can any creature, but God alone').
st_cite(daemones_possunt_facere_miracula_quae_homines_mirantur, 'dicitur tamen quandoque miraculum large, quod excedit humanam facultatem et considerationem. Et sic Daemones possunt facere miracula, quae scilicet homines mirantur, inquantum eorum facultatem et cognitionem excedunt', 'but sometimes miracle may be taken in a wide sense, for whatever exceeds the human power and experience. And thus demons can work miracles, that is, things which rouse man''s astonishment, by reason of their being beyond his power and outside his sphere of knowledge').
st_cite(opera_daemonum_sunt_quandoque_verae_res, 'quamvis huiusmodi opera Daemonum, quae nobis miracula videntur, ad veram rationem miraculi non pertingant; sunt tamen quandoque verae res. Sicut magi Pharaonis per virtutem Daemonum veros serpentes et ranas fecerunt', 'although these works of demons which appear marvelous to us are not real miracles, they are sometimes nevertheless something real. Thus the magicians of Pharaoh by the demons'' power produced real serpents and frogs').
st_cite(si_sint_vera_prodigia_ad_mendacium_pertrahent_credituros, 'Antichristi opera possunt dici esse signa mendacii, vel quia mortales sensus per phantasmata decepturus est ... vel quia, si sint vera prodigia, ad mendacium tamen pertrahent credituros', 'the works of Antichrist may be called lying wonders, "either because he will deceive men''s senses by means of phantoms ...; or because, if he work real prodigies, they will lead those into falsehood who believe in him."').
st_cite(transmutationes_quae_fieri_possunt_per_virtutes_naturales_possunt_fieri_per_daemones, 'omnes transmutationes corporalium rerum quae possunt fieri per aliquas virtutes naturales, ad quas pertinent praedicta semina, possunt fieri per operationem Daemonum, huiusmodi seminibus adhibitis', 'all the transformation of corporeal things which can be produced by certain natural powers, to which we must assign the seeds above mentioned, can alike be produced by the operation of the demons, by the employment of these seeds').
st_cite(cum_talia_faciunt_magi_qualia_sancti_diverso_fine_et_diverso_iure_fiunt, 'cum talia faciunt magi qualia sancti, diverso fine et diverso iure fiunt. Illi enim faciunt, quaerentes gloriam suam, isti, quaerentes gloriam Dei', '"When magicians do what holy men do, they do it for a different end and by a different right. The former do it for their own glory; the latter, for the glory of God"').

%   ================================================================
%   a.5  Utrum Daemones qui ab hominibus superantur, ab impugnatione
%   hominum arceantur.

%   The more probable opinion: a demon overcome cannot tempt the same
%   man again, for a certain time.
conclusio(st(i, 114, 5), prop(a, daemon_superatus, kept_for_a_time_from_assailing_the_same_man)).

%   Obj 1: Christ overcame the tempter, who afterwards assailed him by
%   stirring the Jews to kill him.
ratio(st(i, 114, 5), obj(1),
      [ postea_eum_impugnavit_ad_occisionem_eius_iudaeos_incitando - prop(e, diabolus, kept_for_a_time_from_assailing_the_same_man),
        christus_efficacissime_suum_tentatorem_vicit - prop(a, diabolus, daemon_superatus) ],
      prop(o, daemon_superatus, kept_for_a_time_from_assailing_the_same_man)).
%   Obj 2: to punish the defeated is to incite him to a sharper attack,
%   which does not befit God's mercy.
ratio(st(i, 114, 5), obj(2),
      [ infligere_poenam_ei_qui_succumbit_est_incitare_ad_acrius_impugnandum - prop(a, kept_for_a_time_from_assailing_the_same_man, punished_so_as_to_be_incited_to_a_sharper_attack),
        hoc_non_pertinet_ad_dei_misericordiam - prop(e, daemon_superatus, punished_so_as_to_be_incited_to_a_sharper_attack) ],
      prop(e, daemon_superatus, kept_for_a_time_from_assailing_the_same_man)).
ratio(st(i, 114, 5), sed_contra,
      [ tunc_reliquit_eum_diabolus - prop(a, daemon_superatus, kept_for_a_time_from_assailing_the_same_man) ],
      prop(a, daemon_superatus, kept_for_a_time_from_assailing_the_same_man)).
%   On the part of God's clemency: he lets the devil tempt a little, then
%   drives him off on account of our weakness.
ratio(st(i, 114, 5), respondeo(1),
      [ deus_permittit_paulisper_tentare_tamen_repellit_propter_infirmam_naturam - prop(a, daemon_superatus, driven_off_by_god_on_account_of_our_weakness),
        implicitum_quem_deus_repellit_ab_impugnatione_arcetur - prop(a, driven_off_by_god_on_account_of_our_weakness, kept_for_a_time_from_assailing_the_same_man) ],
      prop(a, daemon_superatus, kept_for_a_time_from_assailing_the_same_man)).
%   On the part of the devil's astuteness: he fears to persist, shrinking
%   from frequent defeat.
ratio(st(i, 114, 5), respondeo(2),
      [ diabolus_instare_formidat_quia_frequentius_refugit_triumphari - prop(a, daemon_superatus, afraid_of_persisting_for_fear_of_frequent_defeat),
        implicitum_qui_instare_formidat_ab_impugnatione_cessat - prop(a, afraid_of_persisting_for_fear_of_frequent_defeat, kept_for_a_time_from_assailing_the_same_man) ],
      prop(a, daemon_superatus, kept_for_a_time_from_assailing_the_same_man)).

%   "Et per hoc patet solutio ad obiecta."
%   Ad 1: the devil departed from Christ "for a time"; that he returns
%   after a time is granted.
solutio(st(i, 114, 5), 1, distinguo(postea_eum_impugnavit_ad_occisionem_eius_iudaeos_incitando, sensus(post_aliquod_tempus), sensus(statim_post_victoriam))).
%   Ad 2: the conquered demon is kept off by God's clemency to us and by
%   his own fear, not punished so as to be incited.
solutio(st(i, 114, 5), 2, distinguo(infligere_poenam_ei_qui_succumbit_est_incitare_ad_acrius_impugnandum, sensus(de_poena_quae_ad_impugnandum_relinquit), sensus(de_repulsione_propter_divinam_clementiam))).

st_cite(postea_eum_impugnavit_ad_occisionem_eius_iudaeos_incitando, 'sed tamen postea eum impugnavit, ad occisionem eius Iudaeos incitando', 'yet afterwards the demon assailed Him by instigating the Jews to kill Him').
st_cite(christus_efficacissime_suum_tentatorem_vicit, 'Christus enim efficacissime suum tentatorem vicit', 'for Christ overcame the tempter most effectively').
st_cite(infligere_poenam_ei_qui_succumbit_est_incitare_ad_acrius_impugnandum, 'infligere poenam ei qui in pugna succumbit, est incitare ad acrius impugnandum', 'to inflict punishment on one who has been worsted in a fight, is to incite him to a sharper attack').
st_cite(hoc_non_pertinet_ad_dei_misericordiam, 'hoc autem non pertinet ad Dei misericordiam', 'but this is not befitting God''s mercy').
st_cite(tunc_reliquit_eum_diabolus, 'dicitur Matth. IV, tunc reliquit eum Diabolus, scilicet Christum superantem', 'it is written (Mt. 4:11): "Then the devil left Him," i.e. Christ Who overcame').
st_cite(deus_permittit_paulisper_tentare_tamen_repellit_propter_infirmam_naturam, 'non tandiu homines Diabolus tentat, quandiu vult, sed quandiu Deus permittit; quia etsi permittat paulisper tentare, tamen repellit, propter infirmam naturam', '"the devil does not tempt man for just as long as he likes, but for as long as God allows; for although He allows him to tempt for a short time, He orders him off on account of our weakness."').
st_cite(implicitum_quem_deus_repellit_ab_impugnatione_arcetur, '(implicitum:) quem Deus repellit, ab impugnatione arcetur', '(implicit:) he whom God orders off is hindered from further assault').
st_cite(diabolus_instare_formidat_quia_frequentius_refugit_triumphari, 'Ambrosius dicit, super Lucam, quod Diabolus instare formidat, quia frequentius refugit triumphari', 'Ambrose says on Lk. 4:13: "The devil is afraid of persisting, because he shrinks from frequent defeat."').
st_cite(implicitum_qui_instare_formidat_ab_impugnatione_cessat, '(implicitum:) qui instare formidat, ab impugnatione cessat', '(implicit:) he who is afraid of persisting ceases from his assault').
