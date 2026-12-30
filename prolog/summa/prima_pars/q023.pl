/*  summa/prima_pars/q023.pl -- I q.23, De praedestinatione: the
    arguments of the eight articles.

    Eternal life exceeds the proportion of created nature, so the
    rational creature is brought to it as sent by God; the ratio of
    that sending pre-existing in God is predestination, a part of
    providence (a.1, on q.22).  It is in the one predestining only, a
    ratio in the divine mind (a.2).  As providence permits defects, so
    God permits some to fall away from eternal life: reprobation (a.3).
    Predestination presupposes, in reason, election, and election love
    (a.4).  Merits are not the reason of the whole effect of
    predestination, which has for its reason the divine goodness (a.5).
    It attains its effect most certainly, yet without imposing
    necessity (a.6, on q.22 a.4); the number of the predestined is
    certain to God, by a principal predefinition (a.7); and it is
    helped by the prayers of the saints, not as to the preordination,
    but as to its effect (a.8).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum homines praedestinentur a Deo.

conclusio(st(i, 23, 1), prop(i, man, predestined_by_god)).
conclusio(st(i, 23, 1), prop(a, praedestinatio, part_of_providence)).

ratio(st(i, 23, 1), obj(1),
      [ praecognoscit_non_praedeterminat - prop(e, in_our_power_through_free_choice, predestined_by_god),
        merita_in_nobis - prop(a, pertaining_to_merit_or_demerit, in_our_power_through_free_choice),
        praedestinatio_tollitur - if(prop(e, pertaining_to_merit_or_demerit, predestined_by_god), prop(e, man, predestined_by_god)) ],
      prop(e, man, predestined_by_god)).
ratio(st(i, 23, 1), obj(2),
      [ aliae_creaturae_non_praedestinantur - prop(e, irrational_creature, predestined_by_god),
        omnes_ordinantur_per_providentiam - if(prop(e, irrational_creature, predestined_by_god), prop(e, man, predestined_by_god)) ],
      prop(e, man, predestined_by_god)).
ratio(st(i, 23, 1), obj(3),
      [ propositum_miserendi - prop(a, predestined_by_god, predestined_from_a_state_of_misery),
        in_angelis_nunquam_miseria - prop(e, angel, predestined_from_a_state_of_misery),
        angeli_capaces_sicut_homines - if(prop(e, angel, predestined_by_god), prop(e, man, predestined_by_god)) ],
      prop(e, man, predestined_by_god)).
ratio(st(i, 23, 1), obj(4),
      [ beneficia_revelantur - if(prop(i, man, predestined_by_god), prop(a, predestined_by_god, knowing_his_own_predestination)),
        quod_patet_falsum - prop(o, predestined_by_god, knowing_his_own_predestination) ],
      prop(e, man, predestined_by_god)).
ratio(st(i, 23, 1), sed_contra,
      [ quos_praedestinavit_vocavit - prop(i, man, predestined_by_god) ],
      prop(i, man, predestined_by_god)).
%   The end exceeding the proportion and faculty of created nature is
%   eternal life, in the divine vision; what cannot reach something by
%   the power of its nature must be sent to it by another, as an arrow by
%   the archer.  So the rational creature, capable of eternal life, is
%   brought to it as sent by God; and the ratio of that sending,
%   pre-existing in God, is called predestination, for to destine is to
%   send.
ratio(st(i, 23, 1), respondeo(1),
      [ quasi_a_deo_transmissa - prop(i, man, brought_to_eternal_life_as_sent_by_god),
        ratio_transmissionis - prop(a, brought_to_eternal_life_as_sent_by_god, predestined_by_god) ],
      prop(i, man, predestined_by_god)).
ratio(st(i, 23, 1), respondeo(2),
      [ praedestinatio_nominatur - prop(a, praedestinatio, the_ratio_of_sending_the_rational_creature_to_eternal_life),
        quantum_ad_obiecta_pars_providentiae - prop(a, the_ratio_of_sending_the_rational_creature_to_eternal_life, part_of_providence) ],
      prop(a, praedestinatio, part_of_providence)).
%   Ad 2: irrational creatures are not capable of the end that exceeds
%   the faculty of human nature, so they are not properly said to be
%   predestined.
ratio(st(i, 23, 1), ad(2),
      [ non_capaces_illius_finis - prop(e, irrational_creature, capable_of_eternal_life) ],
      prop(e, irrational_creature, capable_of_eternal_life)).
%   Ad 4: even if to some, by special privilege, their predestination is
%   revealed, it is not fitting that it be revealed to all.
ratio(st(i, 23, 1), ad(4),
      [ non_convenit_reveletur_omnibus - prop(o, predestined_by_god, knowing_his_own_predestination) ],
      prop(o, predestined_by_god, knowing_his_own_predestination)).

%   Ad 1: Damascene calls predetermination the imposition of necessity,
%   as in natural things predetermined to one.
solutio(st(i, 23, 1), 1, distinguo(praecognoscit_non_praedeterminat, sensus(praedeterminatio_ut_impositio_necessitatis), sensus(praedestinatio_ut_transmissio_in_finem))).
solutio(st(i, 23, 1), 2, nego(omnes_ordinantur_per_providentiam)).
%   Ad 3: movement takes its species from its term, not its starting
%   point; it does not matter to predestination whether one is
%   predestined to eternal life from a state of misery or not; though
%   every bestowal of good beyond what is due belongs to mercy.
solutio(st(i, 23, 1), 3, distinguo(propositum_miserendi, sensus(misericordia_ut_collatio_boni_supra_debitum), sensus(ut_a_statu_miseriae))).
solutio(st(i, 23, 1), 4, distinguo(beneficia_revelantur, sensus(ex_speciali_privilegio_aliquibus), sensus(omnibus))).

st_cite(praecognoscit_non_praedeterminat, 'dicit Damascenus, in II libro: oportet cognoscere quod omnia quidem praecognoscit Deus, non autem omnia praedeterminat; praecognoscit enim ea quae in nobis sunt; non autem praedeterminat ea', 'Damascene says (De Fide Orth. ii, 30): it must be borne in mind that God foreknows but does not predetermine everything, since He foreknows all that is in us, but does not predetermine it all').
st_cite(merita_in_nobis, 'sed merita et demerita humana sunt in nobis, inquantum sumus nostrorum actuum domini per liberum arbitrium', 'but human merit and demerit are in us, forasmuch as we are the masters of our own acts by free will').
st_cite(praedestinatio_tollitur, 'ea ergo quae pertinent ad meritum vel demeritum, non praedestinantur a Deo; et sic hominum praedestinatio tollitur', 'all that pertains to merit or demerit is not predestined by God; and thus man\'s predestination is done away with').
st_cite(aliae_creaturae_non_praedestinantur, 'sed aliae creaturae non dicuntur praedestinari a Deo', 'other creatures are not said to be predestined by God').
st_cite(omnes_ordinantur_per_providentiam, 'omnes creaturae ordinantur ad suos fines per divinam providentiam; ergo nec homines', 'all creatures are directed to their end by divine providence; therefore men are not predestined').
st_cite(propositum_miserendi, 'praedestinatio autem est propositum miserendi, ut dicit Augustinus', 'predestination is the purpose to take pity, as Augustine says').
st_cite(in_angelis_nunquam_miseria, 'sed Angelis non competit praedestinari, ut videtur, cum in eis nunquam fuerit miseria', 'it would seem that predestination does not belong to angels, since there never was any unhappiness in them').
st_cite(angeli_capaces_sicut_homines, 'Angeli sunt capaces beatitudinis, sicut et homines; ergo homines non praedestinantur', 'the angels are capable of beatitude, as well as men; therefore men are not predestined').
st_cite(beneficia_revelantur, 'beneficia hominibus a Deo collata, per spiritum sanctum viris sanctis revelantur; si ergo homines praedestinarentur a Deo, cum praedestinatio sit Dei beneficium, esset praedestinatis nota sua praedestinatio', 'the benefits God confers upon men are revealed by the Holy Ghost to holy men; if therefore man were predestined by God, since predestination is a benefit from God, his predestination would be made known to each predestined').
st_cite(quod_patet_falsum, 'quod patet esse falsum', 'which is clearly untrue').
st_cite(quos_praedestinavit_vocavit, 'dicitur Rom. VIII: quos praedestinavit, hos et vocavit', 'it is written (Rom. 8:30): whom He predestinated, them He also called').
st_cite(quasi_a_deo_transmissa, 'ad illud autem ad quod non potest aliquid virtute suae naturae pervenire, oportet quod ab alio transmittatur; unde, proprie loquendo, rationalis creatura, quae est capax vitae aeternae, perducitur in ipsam quasi a Deo transmissa', 'if a thing cannot attain to something by the power of its nature, it must be directed thereto by another; hence, properly speaking, a rational creature, capable of eternal life, is led towards it, directed, as it were, by God').
st_cite(ratio_transmissionis, 'cuius quidem transmissionis ratio in Deo praeexistit; unde ratio praedictae transmissionis creaturae rationalis in finem vitae aeternae, praedestinatio nominatur, nam destinare est mittere', 'the reason of that direction pre-exists in God; hence the type of the aforesaid direction of a rational creature towards the end of life eternal is called predestination; for to destine is to direct, or send').
st_cite(praedestinatio_nominatur, 'ratio praedictae transmissionis creaturae rationalis in finem vitae aeternae, praedestinatio nominatur', 'the type of the aforesaid direction of a rational creature towards the end of life eternal is called predestination').
st_cite(quantum_ad_obiecta_pars_providentiae, 'et sic patet quod praedestinatio, quantum ad obiecta, est quaedam pars providentiae', 'thus it is clear that predestination, as regards its objects, is a part of providence').
st_cite(non_capaces_illius_finis, 'creaturae irrationales non sunt capaces illius finis qui facultatem humanae naturae excedit; unde non proprie dicuntur praedestinari', 'irrational creatures are not capable of that end which exceeds the faculty of human nature; whence they cannot be properly said to be predestined').
st_cite(non_convenit_reveletur_omnibus, 'etiam si aliquibus ex speciali privilegio sua praedestinatio reveletur, non tamen convenit ut reveletur omnibus, quia sic illi qui non sunt praedestinati, desperarent; et securitas in praedestinatis negligentiam pareret', 'even if by a special privilege their predestination were revealed to some, it is not fitting that it should be revealed to everyone; because, if so, those who were not predestined would despair; and security would beget negligence in the predestined').

%   ================================================================
%   a.2  Utrum praedestinatio aliquid ponat in praedestinato.

conclusio(st(i, 23, 2), prop(e, praedestinatio, putting_something_in_the_things_it_concerns)).
conclusio(st(i, 23, 2), prop(a, praedestinatio, a_ratio_existing_in_the_divine_mind)).

ratio(st(i, 23, 2), obj(1),
      [ omnis_actio_passionem - prop(a, an_action, putting_something_in_the_things_it_concerns),
        praedestinatio_actio - prop(a, praedestinatio, an_action) ],
      prop(a, praedestinatio, putting_something_in_the_things_it_concerns)).
ratio(st(i, 23, 2), obj(2),
      [ praedestinatio_destinatio - prop(a, praedestinatio, only_of_what_exists),
        et_ita_ponit - prop(a, only_of_what_exists, putting_something_in_the_things_it_concerns) ],
      prop(a, praedestinatio, putting_something_in_the_things_it_concerns)).
ratio(st(i, 23, 2), obj(3),
      [ praeparatio_in_praeparato - prop(a, a_preparation, putting_something_in_the_things_it_concerns),
        praedestinatio_praeparatio - prop(a, praedestinatio, a_preparation) ],
      prop(a, praedestinatio, putting_something_in_the_things_it_concerns)).
ratio(st(i, 23, 2), obj(4),
      [ temporale_non_in_definitione_aeterni - prop(e, having_something_temporal_in_its_definition, eternal),
        gratia_in_definitione - prop(a, praedestinatio, having_something_temporal_in_its_definition),
        quidquid_in_deo_est_aeternum - if(prop(e, praedestinatio, eternal), prop(a, praedestinatio, putting_something_in_the_things_it_concerns)) ],
      prop(a, praedestinatio, putting_something_in_the_things_it_concerns)).
ratio(st(i, 23, 2), sed_contra,
      [ praedestinatio_praescientia - prop(a, praedestinatio, a_foreknowledge),
        praescientia_in_praesciente - prop(e, a_foreknowledge, putting_something_in_the_things_it_concerns) ],
      prop(e, praedestinatio, putting_something_in_the_things_it_concerns)).
%   Predestination is a part of providence (a.1); providence is not in
%   the things provided, but is a ratio in the intellect of the provider;
%   its execution, government, is passively in the governed.
ratio(st(i, 23, 2), respondeo(1),
      [ supra(st(i, 23, 1)) - prop(a, praedestinatio, part_of_providence),
        providentia_non_in_provisis - prop(e, part_of_providence, putting_something_in_the_things_it_concerns) ],
      prop(e, praedestinatio, putting_something_in_the_things_it_concerns)).
ratio(st(i, 23, 2), respondeo(2),
      [ ratio_ordinis_in_mente_divina - prop(a, praedestinatio, a_ratio_existing_in_the_divine_mind) ],
      prop(a, praedestinatio, a_ratio_existing_in_the_divine_mind)).

%   Ad 1: actions passing into external matter, as heating, imply of
%   themselves passion; not actions remaining in the agent, as
%   understanding and willing; predestination is such.
solutio(st(i, 23, 2), 1, distinguo(omnis_actio_passionem, sensus(actio_in_exteriorem_materiam_transiens), sensus(actio_in_agente_manens))).
%   Ad 2: destination is taken for a real sending, and so is only of
%   what is; or for a sending the mind conceives, and so can be of what
%   is not.
solutio(st(i, 23, 2), 2, distinguo(praedestinatio_destinatio, sensus(destinatio_ut_realis_missio), sensus(destinatio_ut_missio_mente_concepta))).
%   Ad 3: the preparation of the patient is in it; the preparation of an
%   agent by intellect, preconceiving the ratio of the work, is in the
%   agent; and such is predestination.
solutio(st(i, 23, 2), 3, distinguo(praeparatio_in_praeparato, sensus(praeparatio_patientis), sensus(praeparatio_agentis))).
%   Ad 4: grace is put in the definition of predestination not as of
%   its essence, but as predestination implies a relation to grace, as
%   of cause to effect.
solutio(st(i, 23, 2), 4, distinguo(gratia_in_definitione, sensus(ut_respectus_ad_effectum), sensus(quasi_de_essentia_eius))).

st_cite(omnis_actio_passionem, 'omnis enim actio ex se passionem infert', 'every action of itself causes passion').
st_cite(praedestinatio_actio, 'si ergo praedestinatio actio est in Deo, oportet quod praedestinatio passio sit in praedestinatis', 'if therefore predestination is action in God, predestination must be passion in the predestined').
st_cite(praedestinatio_destinatio, 'Augustinus dicit, in libro de praedestinatione sanctorum: quid est praedestinatio, nisi destinatio alicuius? ergo praedestinatio non est nisi alicuius existentis', 'Augustine says (De Praed. Sanct.): what is predestination but the destination of one who exists? and thus predestination is only of someone who exists').
st_cite(et_ita_ponit, 'et ita ponit aliquid in praedestinato', 'and thus it puts something in the predestined').
st_cite(praeparatio_in_praeparato, 'praeparatio est aliquid in praeparato', 'preparation is something in the thing prepared').
st_cite(praedestinatio_praeparatio, 'sed praedestinatio est praeparatio beneficiorum Dei, ut dicit Augustinus, in libro de Praedest. Sanct.', 'but predestination is the preparation of the benefits of God, as Augustine says (De Praed. Sanct. ii)').
st_cite(temporale_non_in_definitione_aeterni, 'temporale non ponitur in definitione aeterni', 'nothing temporal enters into the definition of eternity').
st_cite(gratia_in_definitione, 'sed gratia, quae est aliquid temporale, ponitur in definitione praedestinationis, nam praedestinatio dicitur esse praeparatio gratiae in praesenti, et gloriae in futuro', 'but grace, which is something temporal, is placed in the definition of predestination; for predestination is the preparation of grace in the present, and of glory in the future').
st_cite(quidquid_in_deo_est_aeternum, 'ergo praedestinatio non est aliquid aeternum; et ita oportet quod non sit in Deo, sed in praedestinatis, nam quidquid est in Deo, est aeternum', 'therefore predestination is not anything eternal; so it must needs be that it is not in God, but in the predestined, for whatever is in God is eternal').
st_cite(praedestinatio_praescientia, 'Augustinus dicit, quod praedestinatio est praescientia beneficiorum Dei', 'Augustine says that predestination is the foreknowledge of God\'s benefits').
st_cite(praescientia_in_praesciente, 'sed praescientia non est in praescitis, sed in praesciente; ergo nec praedestinatio est in praedestinatis, sed in praedestinante', 'but foreknowledge is not in the things foreknown, but in the person who foreknows them; therefore, predestination is in the one who predestines, and not in the predestined').
st_cite(providentia_non_in_provisis, 'dictum est enim quod praedestinatio est quaedam pars providentiae; providentia autem non est in rebus provisis; sed est quaedam ratio in intellectu provisoris', 'predestination is a part of providence; now providence is not anything in the things provided for, but is a type in the mind of the provider').
st_cite(ratio_ordinis_in_mente_divina, 'unde manifestum est quod praedestinatio est quaedam ratio ordinis aliquorum in salutem aeternam, in mente divina existens', 'whence it is clear that predestination is a kind of type of the ordering of some persons towards eternal salvation, existing in the divine mind').

%   ================================================================
%   a.3  Utrum Deus aliquem hominem reprobet.

conclusio(st(i, 23, 3), prop(i, man, reprobated_by_god)).

ratio(st(i, 23, 3), obj(1),
      [ nullus_reprobat_quem_diligit - prop(e, loved_by_god, reprobated_by_god),
        diligis_omnia_quae_sunt - prop(a, man, loved_by_god) ],
      prop(e, man, reprobated_by_god)).
ratio(st(i, 23, 3), obj(2),
      [ sicut_praedestinatio_causa_salutis - if(prop(i, man, reprobated_by_god), prop(a, reprobatio, cause_of_the_perdition_of_the_reprobate)),
        perditio_tua_ex_te - prop(e, reprobatio, cause_of_the_perdition_of_the_reprobate) ],
      prop(e, man, reprobated_by_god)).
ratio(st(i, 23, 3), obj(3),
      [ nulli_imputandum_inevitabile - if(prop(i, man, reprobated_by_god), prop(i, man, perishing_without_its_being_imputed_to_him)),
        hoc_autem_falsum - prop(e, man, perishing_without_its_being_imputed_to_him) ],
      prop(e, man, reprobated_by_god)).
ratio(st(i, 23, 3), sed_contra,
      [ esau_odio_habui - prop(i, man, reprobated_by_god) ],
      prop(i, man, reprobated_by_god)).
%   It belongs to providence to permit some defect in what is subject to
%   it; so, as men are ordered by providence to eternal life, it belongs
%   to it to permit some to fall away from that end; and this is to
%   reprobate.
ratio(st(i, 23, 3), respondeo,
      [ permittat_aliquos_deficere - prop(i, man, permitted_by_god_to_fall_away_from_eternal_life),
        hoc_dicitur_reprobare - prop(a, permitted_by_god_to_fall_away_from_eternal_life, reprobated_by_god) ],
      prop(i, man, reprobated_by_god)).
%   Ad 2: reprobation is not the cause of what is in the present, fault,
%   but of abandonment by God, and of the eternal punishment; fault
%   comes from the free will of the one reprobated and deserted by
%   grace.
ratio(st(i, 23, 3), ad(2),
      [ culpa_ex_libero_arbitrio - prop(e, reprobatio, cause_of_fault) ],
      prop(e, reprobatio, cause_of_fault)).
%   Ad 3: that the reprobate cannot obtain grace is of conditional, not
%   absolute, impossibility; that he falls into this sin or that comes
%   from his free will, and so is rightly imputed to him.
ratio(st(i, 23, 3), ad(3),
      [ ex_libero_arbitrio_labitur - prop(a, reprobated_by_god, falling_into_sin_by_his_own_free_will) ],
      prop(a, reprobated_by_god, falling_into_sin_by_his_own_free_will)).

%   Ad 1: God loves all men, willing to all some good, not every good;
%   inasmuch as He does not will to some the good of eternal life, He is
%   said to hate or reprobate them.
solutio(st(i, 23, 3), 1, distinguo(diligis_omnia_quae_sunt, sensus(dilectus_quantum_ad_aliquod_bonum), sensus(dilectus_quantum_ad_vitam_aeternam))).
solutio(st(i, 23, 3), 2, distinguo(sicut_praedestinatio_causa_salutis, sensus(causa_derelictionis_et_poenae), sensus(causa_culpae))).
solutio(st(i, 23, 3), 3, distinguo(nulli_imputandum_inevitabile, sensus(impossibilitas_absoluta), sensus(impossibilitas_conditionata))).

st_cite(nullus_reprobat_quem_diligit, 'nullus enim reprobat quem diligit', 'no one reprobates what he loves').
st_cite(diligis_omnia_quae_sunt, 'sed Deus omnem hominem diligit, secundum illud Sap. XI: diligis omnia quae sunt, et nihil odisti eorum quae fecisti', 'but God loves every man, according to (Wis. 11:25): Thou lovest all things that are, and Thou hatest none of the things Thou hast made').
st_cite(sicut_praedestinatio_causa_salutis, 'si Deus aliquem hominem reprobat, oportet quod sic se habeat reprobatio ad reprobatos, sicut praedestinatio ad praedestinatos; sed praedestinatio est causa salutis praedestinatorum; ergo reprobatio erit causa perditionis reproborum', 'if God reprobates any man, it would be necessary for reprobation to have the same relation to the reprobates as predestination has to the predestined; but predestination is the cause of the salvation of the predestined; therefore reprobation will likewise be the cause of the loss of the reprobate').
st_cite(perditio_tua_ex_te, 'hoc autem est falsum, dicitur enim Osee XIII: perditio tua, Israel, ex te est; tantummodo ex me auxilium tuum', 'but this is false; for it is said (Osee 13:9): destruction is thy own, O Israel; thy help is only in Me').
st_cite(nulli_imputandum_inevitabile, 'nulli debet imputari quod vitare non potest; sed si Deus aliquem reprobat, non potest vitare quin ipse pereat; ergo non esset hominibus imputandum quod pereunt', 'to no one ought anything be imputed which he cannot avoid; but if God reprobates anyone, that one must perish; therefore it could not be imputed to men, that they perish').
st_cite(hoc_autem_falsum, 'hoc autem est falsum', 'but this is false').
st_cite(esau_odio_habui, 'dicitur Malach. I: Iacob dilexi, Esau autem odio habui', 'it is said (Malachi 1:2,3): I have loved Jacob, but have hated Esau').
st_cite(permittat_aliquos_deficere, 'unde, cum per divinam providentiam homines in vitam aeternam ordinentur, pertinet etiam ad divinam providentiam, ut permittat aliquos ab isto fine deficere', 'thus, as men are ordained to eternal life through the providence of God, it likewise is part of that providence to permit some to fall away from that end').
st_cite(hoc_dicitur_reprobare, 'et hoc dicitur reprobare', 'this is called reprobation').
st_cite(culpa_ex_libero_arbitrio, 'reprobatio vero non est causa eius quod est in praesenti, scilicet culpae; sed est causa derelictionis a Deo; culpa provenit ex libero arbitrio eius qui reprobatur et a gratia deseritur', 'reprobation is not the cause of what is in the present, namely, sin; but it is the cause of abandonment by God; guilt proceeds from the free-will of the person who is reprobated and deserted by grace').
st_cite(ex_libero_arbitrio_labitur, 'licet aliquis non possit gratiam adipisci qui reprobatur a Deo, tamen quod in hoc peccatum vel illud labatur, ex eius libero arbitrio contingit; unde et merito sibi imputatur in culpam', 'although anyone reprobated by God cannot acquire grace, nevertheless that he falls into this or that particular sin comes from the use of his free-will; and so it is rightly imputed to him as guilt').

%   ================================================================
%   a.4  Utrum praedestinati eligantur a Deo.

conclusio(st(i, 23, 4), prop(a, predestined_by_god, chosen_and_loved_by_god)).

ratio(st(i, 23, 4), obj(1),
      [ sicut_sol_non_eligendo - prop(e, receiving_grace_and_glory_from_god, chosen_and_loved_by_god),
        quod_ad_praedestinationem_pertinet - prop(a, predestined_by_god, receiving_grace_and_glory_from_god) ],
      prop(e, predestined_by_god, chosen_and_loved_by_god)).
ratio(st(i, 23, 4), obj(2),
      [ electio_eorum_quae_sunt - prop(e, not_existing_when_predestined, chosen_and_loved_by_god),
        praedestinatio_eorum_quae_non_sunt - prop(i, predestined_by_god, not_existing_when_predestined) ],
      prop(o, predestined_by_god, chosen_and_loved_by_god)).
ratio(st(i, 23, 4), obj(3),
      [ electio_discretionem_importat - prop(a, chosen_and_loved_by_god, discriminated_from_others_in_gods_will_to_save),
        vult_omnes_homines_salvos - prop(e, predestined_by_god, discriminated_from_others_in_gods_will_to_save) ],
      prop(e, predestined_by_god, chosen_and_loved_by_god)).
ratio(st(i, 23, 4), sed_contra,
      [ elegit_nos_in_ipso - prop(a, predestined_by_god, chosen_and_loved_by_god) ],
      prop(a, predestined_by_god, chosen_and_loved_by_god)).
%   Providence, like prudence, commands the ordering of some to an end,
%   which presupposes the will of the end; so predestination of some to
%   salvation presupposes, in reason, that God wills their salvation:
%   love, as He wills them this good; election, as He wills it to some
%   before others.
ratio(st(i, 23, 4), respondeo,
      [ praesupponit_voluntatem_salutis - prop(a, predestined_by_god, one_whose_salvation_god_wills_before_others),
        electio_et_dilectio - prop(a, one_whose_salvation_god_wills_before_others, chosen_and_loved_by_god) ],
      prop(a, predestined_by_god, chosen_and_loved_by_god)).

%   Ad 1: in the communication of the divine goodness in common there is
%   no choice; in the communication of this or that good, as grace and
%   glory, there is.
solutio(st(i, 23, 4), 1, distinguo(sicut_sol_non_eligendo, sensus(communicatio_bonitatis_in_communi), sensus(communicatio_istius_vel_illius_boni))).
%   Ad 2: when the will of the chooser is provoked by a good pre-existing
%   in the thing, choice must be of what is; not so in God.
solutio(st(i, 23, 4), 2, distinguo(electio_eorum_quae_sunt, sensus(electio_provocata_a_bono_praeexistente), sensus(electio_divina))).
%   Ad 3: God wills all men to be saved antecedently, which is to will
%   in a respect, not consequently, which is to will simply (q.19 a.6).
solutio(st(i, 23, 4), 3, distinguo(vult_omnes_homines_salvos, sensus(voluntate_antecedente), sensus(voluntate_consequente))).

st_cite(sicut_sol_non_eligendo, 'dicit Dionysius, IV cap. de Div. Nom., quod, sicut sol corporeus non eligendo omnibus corporibus lumen immittit, ita et Deus suam bonitatem; ergo Deus absque electione gratiam et gloriam communicat', 'Dionysius says (Div. Nom. iv) that as the corporeal sun sends his rays upon all without selection, so does God His goodness; therefore God communicates grace and glory without choice').
st_cite(quod_ad_praedestinationem_pertinet, 'sed bonitas divina communicatur praecipue aliquibus secundum participationem gratiae et gloriae; quod ad praedestinationem pertinet', 'but the goodness of God is communicated to some in an especial manner through a participation of grace and glory; and this belongs to predestination').
st_cite(electio_eorum_quae_sunt, 'electio est eorum quae sunt', 'election is of things that exist').
st_cite(praedestinatio_eorum_quae_non_sunt, 'sed praedestinatio ab aeterno est etiam eorum quae non sunt; ergo praedestinantur aliqui absque electione', 'but predestination from all eternity is also of things which do not exist; therefore, some are predestined without election').
st_cite(electio_discretionem_importat, 'electio quandam discretionem importat', 'election implies some discrimination').
st_cite(vult_omnes_homines_salvos, 'sed Deus vult omnes homines salvos fieri, ut dicitur I Tim. II; ergo praedestinatio, quae praeordinat homines in salutem, est absque electione', 'now God wills all men to be saved (1 Tim. 2:4); therefore, predestination, which ordains men towards eternal salvation, is without election').
st_cite(elegit_nos_in_ipso, 'dicitur Ephes. I: elegit nos in ipso ante mundi constitutionem', 'it is said (Eph. 1:4): He chose us in Him before the foundation of the world').
st_cite(praesupponit_voluntatem_salutis, 'unde praedestinatio aliquorum in salutem aeternam, praesupponit, secundum rationem, quod Deus illorum velit salutem', 'hence the predestination of some to eternal salvation presupposes, in the order of reason, that God wills their salvation').
st_cite(electio_et_dilectio, 'ad quod pertinet electio et dilectio; dilectio quidem, inquantum vult eis hoc bonum salutis aeternae; electio autem, inquantum hoc bonum aliquibus prae aliis vult; unde omnes praedestinati sunt electi et dilecti', 'to which belong both election and love: love, inasmuch as He wills them this particular good of eternal salvation; election, inasmuch as He wills this good to some in preference to others; whence all the predestined are objects of election and love').

%   ================================================================
%   a.5  Utrum praescientia meritorum sit causa praedestinationis.

conclusio(st(i, 23, 5), prop(e, foreseen_merit, the_reason_of_predestination_as_a_whole)).
conclusio(st(i, 23, 5), prop(a, divina_bonitas, the_reason_of_predestination_as_a_whole)).

ratio(st(i, 23, 5), obj(1),
      [ quos_praescivit_praedestinavit - prop(a, foreseen_merit, a_reason_of_predestination),
        ratio_praedestinationis_simpliciter - prop(a, a_reason_of_predestination, the_reason_of_predestination_as_a_whole) ],
      prop(a, foreseen_merit, the_reason_of_predestination_as_a_whole)).
ratio(st(i, 23, 5), obj(2),
      [ voluntas_non_irrationabilis - prop(a, praedestinatio, having_a_reason),
        nulla_alia_ratio_nisi_praescientia - if(prop(a, praedestinatio, having_a_reason), prop(a, foreseen_merit, the_reason_of_predestination_as_a_whole)) ],
      prop(a, foreseen_merit, the_reason_of_predestination_as_a_whole)).
ratio(st(i, 23, 5), obj(3),
      [ inaequalia_aequalibus_iniquum - if(prop(e, foreseen_merit, the_reason_of_predestination_as_a_whole), prop(a, god, giving_unequal_things_to_equals_unjustly)),
        non_est_iniquitas_apud_deum - prop(e, god, giving_unequal_things_to_equals_unjustly) ],
      prop(i, foreseen_merit, the_reason_of_predestination_as_a_whole)).
ratio(st(i, 23, 5), sed_contra,
      [ non_ex_operibus_iustitiae - prop(e, foreseen_merit, the_reason_of_predestination_as_a_whole) ],
      prop(e, foreseen_merit, the_reason_of_predestination_as_a_whole)).
%   No one held that merits are the cause of predestination on the part
%   of the act.  On the part of the effect, one effect may be the reason
%   of another; but the whole effect in common cannot have a cause on
%   our part, as whatever in man orders him to salvation, even the
%   preparation for grace, is comprised under the effect of
%   predestination.
ratio(st(i, 23, 5), respondeo(1),
      [ quidquid_in_homine_ordinans - prop(a, foreseen_merit, comprised_under_the_effect_of_predestination),
        sub_praedestinatione_concluditur - prop(e, comprised_under_the_effect_of_predestination, the_reason_of_predestination_as_a_whole) ],
      prop(e, foreseen_merit, the_reason_of_predestination_as_a_whole)).
%   Predestination has for its reason, on the part of the effect, the
%   divine goodness, to which the whole effect is ordered as to its end.
ratio(st(i, 23, 5), respondeo(2),
      [ pro_ratione_divinam_bonitatem - prop(a, divina_bonitas, the_reason_of_predestination_as_a_whole) ],
      prop(a, divina_bonitas, the_reason_of_predestination_as_a_whole)).
%   Ad 2: predestination has for its reason, on the part of the effect,
%   in common, the divine goodness itself; in particular, one effect is
%   the reason of another.
ratio(st(i, 23, 5), ad(2),
      [ habet_rationem_divinam_bonitatem - prop(a, divina_bonitas, the_reason_of_predestination_as_a_whole) ],
      prop(a, divina_bonitas, the_reason_of_predestination_as_a_whole)).
%   Ad 3: it would be against justice if the effect of predestination
%   were rendered as due, and not given by grace; in what is given by
%   grace one may give more or less to whom he wills, provided he takes
%   from no one his due.
ratio(st(i, 23, 5), ad(3),
      [ ex_gratia_datur - prop(e, god, giving_unequal_things_to_equals_unjustly) ],
      prop(e, god, giving_unequal_things_to_equals_unjustly)).

%   Ad 1: the foreseen use of grace is not the reason of conferring
%   grace, except as a final cause; so one effect of predestination is
%   the reason of another, but not of the whole.
solutio(st(i, 23, 5), 1, distinguo(quos_praescivit_praedestinavit, sensus(secundum_rationem_causae_finalis_in_particulari), sensus(ut_ratio_totius_effectus))).
solutio(st(i, 23, 5), 2, nego(nulla_alia_ratio_nisi_praescientia)).
solutio(st(i, 23, 5), 3, distinguo(inaequalia_aequalibus_iniquum, sensus(si_effectus_ex_debito_redderetur), sensus(cum_effectus_ex_gratia_detur))).

st_cite(quos_praescivit_praedestinavit, 'dicit apostolus, Rom. VIII: quos praescivit, hos et praedestinavit; et Glossa Ambrosii, super illud Rom. IX: miserebor cui miserebor etc., dicit: misericordiam illi dabo, quem praescio toto corde reversurum ad me; ergo videtur quod praescientia meritorum sit causa praedestinationis',
        'the Apostle says (Rom. 8:29): whom He foreknew, He also predestinated; and the gloss of Ambrose on Rom. 9:15, I will have mercy upon whom I will have mercy, says: I will give mercy to him who, I foresee, will turn to Me with his whole heart; therefore it seems the foreknowledge of merits is the cause of predestination').
st_cite(ratio_praedestinationis_simpliciter, '(implicitum:) quod est ratio praedestinationis, est ratio totius praedestinationis', '(implied:) what is a reason of predestination is the reason of predestination as a whole').
st_cite(voluntas_non_irrationabilis, 'praedestinatio divina includit divinam voluntatem, quae irrationabilis esse non potest, cum praedestinatio sit propositum miserendi', 'divine predestination includes the divine will, which by no means can be irrational; since predestination is the purpose to have mercy').
st_cite(nulla_alia_ratio_nisi_praescientia, 'sed nulla alia ratio potest esse praedestinationis nisi praescientia meritorum; ergo praescientia meritorum est causa vel ratio praedestinationis', 'but there can be no other reason for predestination than the foreknowledge of merits; therefore it must be the cause or reason of predestination').
st_cite(inaequalia_aequalibus_iniquum, 'iniquum autem esse videtur, ut aequalibus inaequalia dentur; non igitur inaequalia praeparat Deus hominibus, praedestinando et reprobando, nisi propter differentium meritorum praescientiam', 'now it would seem unjust that unequal things be given to equals; therefore God does not prepare unequal things for men by predestinating and reprobating, unless through the foreknowledge of their various merits').
st_cite(non_est_iniquitas_apud_deum, 'non est iniquitas apud Deum, ut dicitur Rom. IX', 'there is no injustice with God (Rom. 9:14)').
st_cite(non_ex_operibus_iustitiae, 'dicit apostolus, ad Tit. III: non ex operibus iustitiae, quae fecimus nos, sed secundum suam misericordiam salvos nos fecit; sicut autem salvos nos fecit, ita et praedestinavit nos salvos fieri; non ergo praescientia meritorum est causa vel ratio praedestinationis',
        'the Apostle says (Titus 3:5): not by works of justice which we have done, but according to His mercy He saved us; but as He saved us, so He predestined that we should be saved; therefore, foreknowledge of merits is not the cause or reason of predestination').
st_cite(quidquid_in_homine_ordinans, 'quia quidquid est in homine ordinans ipsum in salutem, comprehenditur totum sub effectu praedestinationis, etiam ipsa praeparatio ad gratiam', 'because whatsoever is in man disposing him towards salvation, is all included under the effect of predestination; even the preparation for grace').
st_cite(sub_praedestinatione_concluditur, 'id quod est gratiae, est praedestinationis effectus, et hoc non potest poni ut ratio praedestinationis, cum hoc sub praedestinatione concludatur; impossibile est quod totus praedestinationis effectus in communi habeat aliquam causam ex parte nostra',
        'what is of grace is the effect of predestination; and this cannot be considered as the reason of predestination, since it is contained in the notion of predestination; it is impossible that the whole of the effect of predestination in general should have any cause as coming from us').
st_cite(pro_ratione_divinam_bonitatem, 'habet tamen hoc modo praedestinatio, ex parte effectus, pro ratione divinam bonitatem; ad quam totus effectus praedestinationis ordinatur ut in finem, et ex qua procedit sicut ex principio primo movente', 'yet, looked at in this way, predestination has its foundation in the goodness of God with regard to its effects; for the effect of predestination is directed to that goodness as to an end, and proceeds from it, as from its first moving principle').
st_cite(habet_rationem_divinam_bonitatem, 'praedestinatio habet rationem ex parte effectus, in communi, ipsam divinam bonitatem; in particulari autem, unus effectus est ratio alterius', 'predestination has as its reason the goodness of God, in its general effect; in particular, one effect is the reason of another').
st_cite(ex_gratia_datur, 'hoc enim esset contra iustitiae rationem, si praedestinationis effectus ex debito redderetur, et non daretur ex gratia; in his enim quae ex gratia dantur, potest aliquis pro libito suo dare cui vult, plus vel minus, dummodo nulli subtrahat debitum, absque praeiudicio iustitiae',
        'this would be contrary to the notion of justice, if the effect of predestination were granted as a debt, and not gratuitously; in things which are given gratuitously, a person can give more or less, just as he pleases, provided he deprives nobody of his due, without any infringement of justice').

%   ================================================================
%   a.6  Utrum praedestinatio sit certa.

conclusio(st(i, 23, 6), prop(a, praedestinatio, certain_of_its_effect)).
conclusio(st(i, 23, 6), prop(e, praedestinatio, imposing_necessity_on_its_effect)).

ratio(st(i, 23, 6), obj(1),
      [ corona_perdi_potest - prop(a, praedestinatio, having_an_effect_that_can_be_lost),
        perditum_non_certum - prop(e, having_an_effect_that_can_be_lost, certain_of_its_effect) ],
      prop(e, praedestinatio, certain_of_its_effect)).
ratio(st(i, 23, 6), obj(2),
      [ possibile_petrum_peccare - prop(a, petrus_praedestinatus, able_to_die_in_mortal_sin),
        posito_possibili - if(prop(a, petrus_praedestinatus, able_to_die_in_mortal_sin), prop(e, praedestinatio, certain_of_its_effect)) ],
      prop(e, praedestinatio, certain_of_its_effect)).
ratio(st(i, 23, 6), obj(3),
      [ quidquid_potuit_potest - prop(a, god, able_now_not_to_predestine_whom_he_predestined),
        ergo_non_certa - if(prop(a, god, able_now_not_to_predestine_whom_he_predestined), prop(e, praedestinatio, certain_of_its_effect)) ],
      prop(e, praedestinatio, certain_of_its_effect)).
ratio(st(i, 23, 6), sed_contra,
      [ certissime_liberantur - prop(a, praedestinatio, certain_of_its_effect) ],
      prop(a, praedestinatio, certain_of_its_effect)).
%   Predestination is a part of providence (a.1); the order of
%   providence is infallible (q.22 a.4), though not all it provides are
%   necessary.
ratio(st(i, 23, 6), respondeo(1),
      [ supra(st(i, 23, 1)) - prop(a, praedestinatio, part_of_providence),
        ordo_providentiae_infallibilis - prop(a, part_of_providence, certain_of_its_effect) ],
      prop(a, praedestinatio, certain_of_its_effect)).
ratio(st(i, 23, 6), respondeo(2),
      [ libertas_arbitrii_non_tollitur - prop(e, praedestinatio, imposing_necessity_on_its_effect) ],
      prop(e, praedestinatio, imposing_necessity_on_its_effect)).

%   Ad 1: the crown is one's own by divine predestination, and so no one
%   loses it; or by the merit of grace, and so one can lose it by a
%   subsequent mortal sin.
solutio(st(i, 23, 6), 1, distinguo(corona_perdi_potest, sensus(ex_merito_gratiae), sensus(ex_praedestinatione_divina))).
%   Ad 2: it is possible that one predestined die in mortal sin,
%   considered in itself; but impossible, supposing that he is
%   predestined.
solutio(st(i, 23, 6), 2, distinguo(possibile_petrum_peccare, sensus(secundum_se_consideratum), sensus(posito_eum_esse_praedestinatum))).
%   Ad 3: absolutely, God can predestine or not predestine; but not in
%   the composite sense, that He can not predestine whom He predestined.
solutio(st(i, 23, 6), 3, distinguo(quidquid_potuit_potest, sensus(absolute_considerando), sensus(in_sensu_composito))).

st_cite(corona_perdi_potest, 'super illud Apoc. III: tene quod habes, ne alius accipiat coronam tuam, dicit Augustinus, quod alius non est accepturus, nisi iste perdiderit; potest ergo et acquiri et perdi corona, quae est praedestinationis effectus', 'on the words (Apoc. 3:11): hold fast that which thou hast, that no one take thy crown, Augustine says: another will not receive, unless this one were to lose it; hence the crown, which is the effect of predestination, can be both acquired and lost').
st_cite(perditum_non_certum, 'non est igitur praedestinatio certa', 'therefore predestination cannot be certain').
st_cite(possibile_petrum_peccare, 'possibile est autem aliquem praedestinatum, ut Petrum, peccare, et tunc occidi', 'it is possible that one predestined, Peter for instance, may sin and then be killed').
st_cite(posito_possibili, 'posito possibili, nullum sequitur impossibile; hoc autem posito, sequitur praedestinationis effectum frustrari; hoc igitur non est impossibile; non ergo est praedestinatio certa', 'granted what is possible, nothing impossible follows; but if this were so, it would follow that the effect of predestination would be thwarted; this then is not impossible; therefore predestination is not certain').
st_cite(quidquid_potuit_potest, 'quidquid Deus potuit, potest; sed potuit non praedestinare quem praedestinavit; ergo nunc potest non praedestinare', 'whatever God could do in the past, He can do now; but He could have not predestined whom He hath predestined; therefore now He is able not to predestine him').
st_cite(ergo_non_certa, 'ergo praedestinatio non est certa', 'therefore predestination is not certain').
st_cite(certissime_liberantur, 'super illud Rom. VIII, quos praescivit, et praedestinavit etc., dicit Glossa: praedestinatio est praescientia et praeparatio beneficiorum Dei, qua certissime liberantur quicumque liberantur', 'a gloss on Rom. 8:29, whom He foreknew, He also predestinated, says: predestination is the foreknowledge and preparation of the benefits of God, by which whosoever are freed will most certainly be freed').
st_cite(ordo_providentiae_infallibilis, 'praedestinatio certissime et infallibiliter consequitur suum effectus; dictum est enim supra quod praedestinatio est pars providentiae; et tamen providentiae ordo est infallibilis', 'predestination most certainly and infallibly takes effect; for predestination is a part of providence; and yet the order of providence is infallible').
st_cite(libertas_arbitrii_non_tollitur, 'nec tamen imponit necessitatem, ut scilicet effectus eius ex necessitate proveniat; sic igitur et ordo praedestinationis est certus; et tamen libertas arbitrii non tollitur, ex qua contingenter provenit praedestinationis effectus', 'yet it imposes no kind of necessity; so that, namely, its effect should take place from necessity; so also the order of predestination is certain; yet free-will is not destroyed; whence the effect of predestination has its contingency').

%   ================================================================
%   a.7  Utrum numerus praedestinatorum sit certus.

conclusio(st(i, 23, 7), prop(a, numerus_praedestinatorum, certain_to_god)).

ratio(st(i, 23, 7), obj(1),
      [ additio_non_certus - prop(e, admitting_of_addition, certain_to_god),
        addat_ad_hunc_numerum - prop(a, numerus_praedestinatorum, admitting_of_addition) ],
      prop(e, numerus_praedestinatorum, certain_to_god)).
ratio(st(i, 23, 7), obj(2),
      [ ratio_quare_hoc_numero - if(prop(a, numerus_praedestinatorum, certain_to_god), prop(a, god, disposing_something_without_reason)),
        nihil_sine_ratione - prop(e, god, disposing_something_without_reason) ],
      prop(e, numerus_praedestinatorum, certain_to_god)).
ratio(st(i, 23, 7), obj(3),
      [ plures_salvandi_quam_damnandi - if(prop(a, numerus_praedestinatorum, certain_to_god), prop(a, numerus_praedestinatorum, greater_than_the_number_of_the_damned)),
        pauci_inveniunt - prop(e, numerus_praedestinatorum, greater_than_the_number_of_the_damned) ],
      prop(e, numerus_praedestinatorum, certain_to_god)).
ratio(st(i, 23, 7), sed_contra,
      [ certus_est_numerus - prop(a, numerus_praedestinatorum, certain_to_god) ],
      prop(a, numerus_praedestinatorum, certain_to_god)).
%   Certain to God not only by reason of knowledge, as the number of the
%   drops of rain, but by reason of choice and definition: whoever
%   intends a determinate measure in his effect thinks out a number in
%   its essential parts; and among creatures the rational, above all
%   those who attain beatitude, are ordered more principally to the good
%   of the universe.
ratio(st(i, 23, 7), respondeo,
      [ principalis_praefinitio - prop(a, numerus_praedestinatorum, fixed_by_a_principal_predefinition),
        ratione_electionis_et_definitionis - prop(a, fixed_by_a_principal_predefinition, certain_to_god) ],
      prop(a, numerus_praedestinatorum, certain_to_god)).
%   Ad 2: the reason of the quantity of a part is taken from its
%   proportion to the whole: so God has a reason why He predestined so
%   many, from the proportion of the principal parts to the good of the
%   universe.
ratio(st(i, 23, 7), ad(2),
      [ ex_proportione_partium - prop(a, numerus_praedestinatorum, having_its_reason_in_the_proportion_of_parts_to_the_good_of_the_universe) ],
      prop(a, numerus_praedestinatorum, having_its_reason_in_the_proportion_of_parts_to_the_good_of_the_universe)).
%   Ad 3: the good proportioned to the common state of nature is found
%   in the greater number; the good that exceeds it, as eternal
%   beatitude, in the smaller; so fewer are saved.
ratio(st(i, 23, 7), ad(3),
      [ bonum_excedens_in_paucioribus - prop(e, numerus_praedestinatorum, greater_than_the_number_of_the_damned) ],
      prop(e, numerus_praedestinatorum, greater_than_the_number_of_the_damned)).

%   Ad 1: the words of Deuteronomy are of those foreknown by God with
%   respect to present justice, whose number increases and decreases;
%   not of the predestined.
solutio(st(i, 23, 7), 1, distinguo(addat_ad_hunc_numerum, sensus(de_praenotatis_respectu_praesentis_iustitiae), sensus(de_praedestinatis))).
solutio(st(i, 23, 7), 2, nego(ratio_quare_hoc_numero)).
solutio(st(i, 23, 7), 3, nego(plures_salvandi_quam_damnandi)).

st_cite(additio_non_certus, 'numerus enim cui potest fieri additio, non est certus', 'a number to which an addition can be made is not certain').
st_cite(addat_ad_hunc_numerum, 'sed numero praedestinatorum potest fieri additio, ut videtur, dicitur enim Deut. I: dominus Deus noster addat ad hunc numerum multa millia; Glossa: idest definitum apud Deum, qui novit qui sunt eius', 'but there can be an addition to the number of the predestined, as it seems; for it is written (Dt. 1:11): the Lord God adds to this number many thousands, and a gloss thereon says: fixed by God, who knows those who belong to Him').
st_cite(ratio_quare_hoc_numero, 'non potest assignari ratio quare magis in hoc numero quam in alio, Deus homines praeordinet ad salutem', 'no reason can be assigned why God pre-ordains to salvation one number of men more than another').
st_cite(nihil_sine_ratione, 'sed nihil a Deo sine ratione disponitur; ergo non est certus numerus salvandorum praeordinatus a Deo', 'but nothing is arranged by God without a reason; therefore the number to be saved, pre-ordained by God, cannot be certain').
st_cite(plures_salvandi_quam_damnandi, 'operatio Dei est perfectior quam operatio naturae; sed in operibus naturae bonum invenitur ut in pluribus; si igitur a Deo institueretur numerus salvandorum, plures essent salvandi quam damnandi', 'the operations of God are more perfect than those of nature; but in the works of nature, good is found in the majority of things; if, therefore, the number of the saved were fixed by God at a certain figure, there would be more saved than lost').
st_cite(pauci_inveniunt, 'cuius contrarium ostenditur Matt. VII: angusta est porta, et arcta via, quae ducit ad vitam, et pauci sunt qui inveniunt eam', 'yet the contrary follows from Mt. 7:14: narrow is the gate, and strait is the way that leadeth to life; and few there are who find it').
st_cite(certus_est_numerus, 'Augustinus dicit, in libro de correptione et gratia: certus est praedestinatorum numerus, qui neque augeri potest, neque minui', 'Augustine says (De Correp. et Grat. 13): the number of the predestined is certain, and can neither be increased nor diminished').
st_cite(principalis_praefinitio, 'unde certus est Deo numerus praedestinatorum, non solum per modum cognitionis, sed etiam per modum cuiusdam principalis praefinitionis', 'hence the number of the predestined is certain to God; not only by way of knowledge, but also by way of a first principal pre-ordination').
st_cite(ratione_electionis_et_definitionis, 'numerus praedestinatorum certus Deo dicitur, non solum ratione cognitionis, sed ratione electionis et definitionis cuiusdam', 'the number of the predestined is said to be certain to God, not only by reason of His knowledge, but by reason of a definite choice and determination').
st_cite(ex_proportione_partium, 'ratio quantitatis alicuius partis, accipienda est ex proportione illius partis ad totum; sic enim est apud Deum ratio quare tot praedestinavit, ex proportione partium principalium ad bonum universi', 'the reason of the quantity of any one part must be judged from the proportion of that part to the whole; thus in God the reason why He has predestined so many is in the proportion of the principal parts to the good of the whole').
st_cite(bonum_excedens_in_paucioribus, 'bonum quod excedit communem statum naturae, invenitur ut in paucioribus; cum igitur beatitudo aeterna, in visione Dei consistens, excedat communem statum naturae, pauciores sunt qui salvantur', 'the good that exceeds the common state of nature is to be found in a small number; since their eternal happiness, consisting in the vision of God, exceeds the common state of nature, the greater number are lost').

%   ================================================================
%   a.8  Utrum praedestinatio possit iuvari precibus sanctorum.

conclusio(st(i, 23, 8), prop(a, praedestinatio, helped_by_the_prayers_of_the_saints)).
conclusio(st(i, 23, 8), prop(e, praeordinatio_divina, helped_by_the_prayers_of_the_saints)).

ratio(st(i, 23, 8), obj(1),
      [ aeternum_non_iuvatur_a_temporali - prop(e, eternal, helped_by_the_prayers_of_the_saints),
        praedestinatio_aeterna - prop(a, praedestinatio, eternal) ],
      prop(e, praedestinatio, helped_by_the_prayers_of_the_saints)).
ratio(st(i, 23, 8), obj(2),
      [ auxilium_propter_defectum_virtutis - prop(a, helped_by_the_prayers_of_the_saints, defective_in_power),
        quis_adiuvit_spiritum - prop(e, praedestinatio, defective_in_power) ],
      prop(e, praedestinatio, helped_by_the_prayers_of_the_saints)).
ratio(st(i, 23, 8), obj(3),
      [ eiusdem_adiuvari_et_impediri - prop(a, helped_by_the_prayers_of_the_saints, able_to_be_hindered),
        non_potest_impediri - prop(e, praedestinatio, able_to_be_hindered) ],
      prop(e, praedestinatio, helped_by_the_prayers_of_the_saints)).
ratio(st(i, 23, 8), sed_contra,
      [ isaac_rogavit - prop(a, praedestinatio, helped_by_the_prayers_of_the_saints) ],
      prop(a, praedestinatio, helped_by_the_prayers_of_the_saints)).
%   Two things are to be considered in predestination: the divine
%   preordination, which is in no way helped by prayers, and its effect.
ratio(st(i, 23, 8), respondeo(1),
      [ quantum_ad_praeordinationem - prop(e, praeordinatio_divina, helped_by_the_prayers_of_the_saints) ],
      prop(e, praeordinatio_divina, helped_by_the_prayers_of_the_saints)).
%   As to its effect, it is helped: providence does not withdraw
%   secondary causes, and whatever promotes a man's salvation, prayers
%   too, falls under the order of predestination.
ratio(st(i, 23, 8), respondeo(2),
      [ sub_ordine_praedestinationis - prop(a, praedestinatio, comprising_under_its_order_whatever_promotes_salvation),
        orationes_sub_ordine - prop(a, comprising_under_its_order_whatever_promotes_salvation, helped_by_the_prayers_of_the_saints) ],
      prop(a, praedestinatio, helped_by_the_prayers_of_the_saints)).

%   Ad 1: the argument proceeds of predestination as to the
%   preordination itself, which is eternal; its effect is not.
solutio(st(i, 23, 8), 1, distinguo(praedestinatio_aeterna, sensus(quantum_ad_ipsam_praeordinationem), sensus(quantum_ad_effectum_praedestinationis))).
%   Ad 2: one is helped by another either by receiving power from him,
%   which belongs to the weak; or as one through whom he executes his
%   operation, as a master by a servant: so God is helped by us.
solutio(st(i, 23, 8), 2, distinguo(auxilium_propter_defectum_virtutis, sensus(adiuvari_accipiendo_virtutem), sensus(adiuvari_per_exsequentem))).
%   Ad 3: secondary causes cannot go outside the order of the first
%   universal cause, but execute it; so predestination can be helped by
%   creatures, but not hindered.
solutio(st(i, 23, 8), 3, distinguo(eiusdem_adiuvari_et_impediri, sensus(per_causas_ordinem_egredientes), sensus(per_causas_secundas_exsequentes))).

st_cite(aeternum_non_iuvatur_a_temporali, 'nullum enim aeternum praeceditur ab aliquo temporali, et per consequens non potest temporale iuvare ad hoc quod aliquod aeternum sit; cum igitur preces sanctorum sint temporales, non possunt iuvare ad hoc quod aliquis praedestinetur', 'nothing eternal can be preceded by anything temporal; and in consequence nothing temporal can help towards making something else eternal; since then the prayers of the saints are temporal, they cannot so help as to cause anyone to become predestined').
st_cite(praedestinatio_aeterna, 'sed praedestinatio est aeterna', 'but predestination is eternal').
st_cite(auxilium_propter_defectum_virtutis, 'sicut nihil indiget consilio nisi propter defectum cognitionis, ita nihil indiget auxilio nisi propter defectum virtutis', 'as there is no need of advice except on account of defective knowledge, so there is no need of help except through defective power').
st_cite(quis_adiuvit_spiritum, 'sed neutrum horum competit Deo praedestinanti, unde dicitur Rom. XI: quis adiuvit spiritum domini? aut quis consiliarius eius fuit?', 'but neither of these things can be said of God when He predestines; whence it is said (Rom. 11:34): who hath helped the Spirit of the Lord? or who hath been His counsellor?').
st_cite(eiusdem_adiuvari_et_impediri, 'eiusdem est adiuvari et impediri', 'if a thing can be helped, it can also be hindered').
st_cite(non_potest_impediri, 'sed praedestinatio non potest aliquo impediri; ergo non potest aliquo iuvari', 'but predestination cannot be hindered by anything; therefore it cannot be helped by anything').
st_cite(isaac_rogavit, 'dicitur Genes. XXV, quod Isaac rogavit Deum pro Rebecca uxore sua, et dedit conceptum Rebeccae; ex illo autem conceptu natus est Iacob, qui praedestinatus fuit; non autem fuisset impleta praedestinatio, si natus non fuisset; ergo praedestinatio iuvatur precibus sanctorum',
        'it is said (Gn. 25:21) that Isaac besought the Lord for his wife because she was barren; and He heard him and made Rebecca to conceive; but from that conception Jacob was born, and he was predestined; now his predestination would not have happened if he had never been born; therefore predestination can be furthered by the prayers of the saints').
st_cite(quantum_ad_praeordinationem, 'in praedestinatione duo sunt consideranda, scilicet ipsa praeordinatio divina, et effectus eius; quantum igitur ad primum, nullo modo praedestinatio iuvatur precibus sanctorum, non enim precibus sanctorum fit, quod aliquis praedestinetur a Deo', 'in predestination two things are to be considered, the divine ordination and its effect; as regards the former, in no possible way can predestination be furthered by the prayers of the saints, for it is not due to their prayers that anyone is predestined by God').
st_cite(sub_ordine_praedestinationis, 'ita praedestinatur a Deo salus alicuius, ut etiam sub ordine praedestinationis cadat quidquid hominem promovet in salutem, vel orationes propriae, vel aliorum, vel alia bona', 'so the salvation of a person is predestined by God in such a manner, that whatever helps that person towards salvation falls under the order of predestination; whether it be one\'s own prayers or those of another, or other good works').
st_cite(orationes_sub_ordine, 'quantum vero ad secundum, dicitur praedestinatio iuvari precibus sanctorum, et aliis bonis operibus, quia providentia, cuius praedestinatio est pars, non subtrahit causas secundas', 'as regards its effect, predestination is said to be helped by the prayers of the saints, and by other good works; because providence, of which predestination is a part, does not do away with secondary causes').
