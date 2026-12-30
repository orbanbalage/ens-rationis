/*  summa/prima_pars/q027.pl -- I q.27, De processione divinarum
    personarum: the arguments of the five articles, the first of the
    treatise on the Trinity.

    Every procession follows an action; an action that remains in the
    agent, as understanding, gives a procession within, the word of the
    intellect; so there is procession in God (a.1).  The procession of
    the word is the origin of a living thing from a conjoined living
    principle, in likeness, in the same nature: a generation (a.2).
    Besides it there is a procession of love, by the will (a.3), which
    is not a generation, since the will is not by likeness but by
    inclination (a.4).  As the only actions remaining in the intellectual
    and divine nature are understanding and willing, there are no more
    than two processions (a.5).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum processio sit in divinis.
%
%   The objections speak of procession as such ("processio significat
%   motum ad extra", "omne procedens est diversum"); "having_procession"
%   is "such that there is procession in it", whatever kind.

conclusio(st(i, 27, 1), prop(a, god, having_procession)).

ratio(st(i, 27, 1), obj(1),
      [ processio_motus_ad_extra - prop(a, having_procession, having_movement_towards_something_outside),
        nihil_mobile_neque_extraneum - prop(e, god, having_movement_towards_something_outside) ],
      prop(e, god, having_procession)).
ratio(st(i, 27, 1), obj(2),
      [ omne_procedens_diversum - prop(a, having_procession, having_something_proceeding_diverse_from_him),
        summa_simplicitas - prop(e, god, having_something_proceeding_diverse_from_him) ],
      prop(e, god, having_procession)).
ratio(st(i, 27, 1), obj(3),
      [ procedere_repugnat_primo_principio - prop(e, first_principle, proceeding_from_another),
        deus_primum_principium - prop(a, god, first_principle),
        processio_est_procedere_ab_alio - if(prop(e, god, proceeding_from_another), prop(e, god, having_procession)) ],
      prop(e, god, having_procession)).
ratio(st(i, 27, 1), sed_contra,
      [ ego_ex_deo_processi - prop(a, god, having_procession) ],
      prop(a, god, having_procession)).
%   As there is a procession outward by an action passing into outward
%   matter, so there is a procession within by an action remaining in
%   the agent, most of all in the intellect: whoever understands, by the
%   very fact of understanding, something proceeds within him, the
%   conception of the thing understood, the word of the heart.
ratio(st(i, 27, 1), respondeo,
      [ secundum_emanationem_intelligibilem - prop(a, god, understanding_by_an_action_remaining_in_him),
        quicumque_intelligit_procedit - prop(a, understanding_by_an_action_remaining_in_him, having_procession) ],
      prop(a, god, having_procession)).

%   Ad 1: the objection proceeds of procession as local motion, or as
%   action tending to outward matter or effect; such is not in God.
solutio(st(i, 27, 1), 1, distinguo(processio_motus_ad_extra, sensus(de_processione_motus_localis_vel_actionis_in_exteriorem), sensus(de_processione_intelligibili_ad_intra))).
%   Ad 2: what proceeds by a procession outward must be diverse; what
%   proceeds within by an intelligible process need not be, and the more
%   perfectly it proceeds, the more it is one with its source.
solutio(st(i, 27, 1), 2, distinguo(omne_procedens_diversum, sensus(de_processione_ad_extra), sensus(de_processione_ad_intra))).
%   Ad 3: to proceed from a principle as extraneous and diverse is
%   repugnant to a first principle; to proceed as intimate and without
%   diversity, intelligibly, is included in it.  The objection's step
%   from "nothing in God proceeds from another" to "no procession in
%   God" holds only of the first kind.
ratio(st(i, 27, 1), ad(3),
      [ includitur_in_ratione_primi_principii - prop(a, first_principle, having_procession) ],
      prop(a, first_principle, having_procession)).
solutio(st(i, 27, 1), 3, distinguo(processio_est_procedere_ab_alio, sensus(procedere_ut_extraneum_et_diversum), sensus(procedere_ut_intimum_absque_diversitate))).

st_cite(processio_motus_ad_extra, 'processio enim significat motum ad extra', 'procession signifies outward movement').
st_cite(nihil_mobile_neque_extraneum, 'sed in divinis nihil est mobile, neque extraneum; ergo neque processio', 'but in God there is nothing mobile, nor anything extraneous; therefore neither is there procession in God').
st_cite(omne_procedens_diversum, 'omne procedens est diversum ab eo a quo procedit', 'everything which proceeds differs from that whence it proceeds').
st_cite(summa_simplicitas, 'sed in Deo non est aliqua diversitas, sed summa simplicitas; ergo in Deo non est processio aliqua', 'but in God there is no diversity; but supreme simplicity; therefore in God there is no procession').
st_cite(procedere_repugnat_primo_principio, 'procedere ab alio videtur rationi primi principii repugnare', 'to proceed from another seems to be against the nature of the first principle').
st_cite(processio_est_procedere_ab_alio, '(implicitum:) si in Deo nihil procedit ab alio, in Deo processio locum non habet', '(implied:) if nothing in God proceeds from another, there is no procession in God').
st_cite(includitur_in_ratione_primi_principii, 'unde procedere ut intimum et absque diversitate per modum intelligibilem, includitur in ratione primi principii', 'hence to proceed as something intimate and without distinction, in an intelligible manner, is included in the idea of a first principle').
st_cite(deus_primum_principium, 'sed Deus est primum principium, ut supra ostensum est; ergo in Deo processio locum non habet', 'but God is the first principle, as shown above; therefore in God there is no procession').
st_cite(ego_ex_deo_processi, 'dicit dominus, Ioan. VIII, ego ex Deo processi', 'our Lord says, from God I proceeded (Jn. 8:42)').
st_cite(secundum_emanationem_intelligibilem, 'non ergo accipienda est processio secundum quod est in corporalibus, sed secundum emanationem intelligibilem, utpote verbi intelligibilis a dicente, quod manet in ipso; et sic fides Catholica processionem ponit in divinis', 'procession, therefore, is not to be understood from what it is in bodies, but rather it is to be understood by way of an intelligible emanation, for example, of the intelligible word which proceeds from the speaker, yet remains in him; in that sense the Catholic Faith understands procession as existing in God').
st_cite(quicumque_intelligit_procedit, 'secundum actionem quae manet in ipso agente, attenditur processio quaedam ad intra; et hoc maxime patet in intellectu; quicumque enim intelligit, ex hoc ipso quod intelligit, procedit aliquid intra ipsum, quod est conceptio rei intellectae', 'so an inward procession corresponds to the act remaining within the agent; this applies most conspicuously to the intellect; for whenever we understand, by the very fact of understanding there proceeds something within us, which is a conception of the object understood').

%   ================================================================
%   a.2  Utrum aliqua processio in divinis generatio dici possit.

conclusio(st(i, 27, 2), prop(a, processio_verbi, a_generation)).

ratio(st(i, 27, 2), obj(1),
      [ generatio_mutatio_de_non_esse - prop(a, a_generation, a_change_from_non_being_to_being),
        nihil_horum_divinis - prop(e, processio_verbi, a_change_from_non_being_to_being) ],
      prop(e, processio_verbi, a_generation)).
ratio(st(i, 27, 2), obj(2),
      [ processio_secundum_modum_intelligibilem - prop(a, processio_verbi, an_intelligible_procession),
        in_nobis_non_generatio - prop(e, an_intelligible_procession, a_generation) ],
      prop(e, processio_verbi, a_generation)).
ratio(st(i, 27, 2), obj(3),
      [ genitum_accipit_esse - prop(a, begotten, having_received_being),
        receptum_non_per_se_subsistens - prop(e, having_received_being, having_self_subsistent_being),
        non_est_generatio_in_divinis - if(prop(e, begotten, having_self_subsistent_being), prop(e, processio_verbi, a_generation)) ],
      prop(e, processio_verbi, a_generation)).
ratio(st(i, 27, 2), sed_contra,
      [ ego_hodie_genui_te - prop(a, processio_verbi, a_generation) ],
      prop(a, processio_verbi, a_generation)).
%   Generation, properly in living things, is the origin of a living
%   thing from a conjoined living principle, by way of likeness in a
%   nature of the same species; the procession of the word is by an
%   intelligible action, an operation of life, from a conjoined
%   principle, by way of likeness, and in the same nature, as in God to
%   understand and to be are the same.
ratio(st(i, 27, 2), respondeo,
      [ processio_verbi_habet_rationem - prop(a, processio_verbi, an_origin_of_a_living_thing_from_a_conjoined_living_principle_in_likeness_of_nature),
        generatio_proprie_in_viventibus - prop(a, an_origin_of_a_living_thing_from_a_conjoined_living_principle_in_likeness_of_nature, a_generation) ],
      prop(a, processio_verbi, a_generation)).

%   Ad 1: the objection proceeds of generation in its first sense, as
%   it implies going from potency to act; so it is not in God.
solutio(st(i, 27, 2), 1, distinguo(generatio_mutatio_de_non_esse, sensus(generatio_communiter_in_generabilibus_et_corruptibilibus), sensus(generatio_proprie_in_viventibus))).
%   Ad 2: in us understanding is not the substance of the intellect, so
%   the word is not of the same nature as its source; in God it is.
solutio(st(i, 27, 2), 2, distinguo(in_nobis_non_generatio, sensus(in_nobis), sensus(in_deo))).
%   Ad 3: not everything received is received in a subject: the
%   begotten in God receives being not as received in a matter or
%   subject, but as, proceeding from another, it has the divine being.
solutio(st(i, 27, 2), 3, distinguo(receptum_non_per_se_subsistens, sensus(acceptum_ut_receptum_in_subiecto), sensus(acceptum_ut_habens_esse_divinum_ab_alio))).

st_cite(generatio_mutatio_de_non_esse, 'generatio enim est mutatio de non esse in esse, corruptioni opposita; et utriusque subiectum est materia', 'generation is change from non-existence to existence, and is opposed to corruption; while matter is the subject of both').
st_cite(nihil_horum_divinis, 'sed nihil horum competit divinis; ergo non potest generatio esse in divinis', 'nothing of all this belongs to God; therefore generation cannot exist in God').
st_cite(processio_secundum_modum_intelligibilem, 'in Deo est processio secundum modum intelligibilem, ut dictum est', 'procession exists in God, according to an intelligible mode, as above explained').
st_cite(in_nobis_non_generatio, 'sed in nobis talis processio non dicitur generatio; ergo neque in Deo', 'but such a process is not called generation in us; therefore neither is it to be so called in God').
st_cite(genitum_accipit_esse, 'omne genitum accipit esse a generante; esse ergo cuiuslibet geniti est esse receptum', 'anything that is generated derives existence from its generator; therefore such existence is a derived existence').
st_cite(receptum_non_per_se_subsistens, 'sed nullum esse receptum est per se subsistens', 'but no derived existence can be a self-subsistence').
st_cite(non_est_generatio_in_divinis, 'cum igitur esse divinum sit esse per se subsistens, ut supra probatum est, sequitur quod nullius geniti esse sit esse divinum; non est ergo generatio in divinis', 'therefore, since the divine existence is self-subsisting, as proved above, it follows that no generated existence can be the divine existence; therefore there is no generation in God').
st_cite(ego_hodie_genui_te, 'dicitur in Psalmo II, ego hodie genui te', 'it is said (Ps. 2:7): this day have I begotten Thee').
st_cite(processio_verbi_habet_rationem, 'sic igitur processio verbi in divinis habet rationem generationis; procedit enim per modum intelligibilis actionis, quae est operatio vitae, et a principio coniuncto, et secundum rationem similitudinis, et in eadem natura existens, quia in Deo idem est intelligere et esse', 'thus the procession of the Word in God is generation; for He proceeds by way of intelligible action, which is a vital operation, from a conjoined principle, by way of similitude, inasmuch as the concept of the intellect is a likeness of the object conceived, and exists in the same nature, because in God the act of understanding and His existence are the same').
st_cite(generatio_proprie_in_viventibus, 'proprie in viventibus generatio significat originem alicuius viventis a principio vivente coniuncto; requiritur ad rationem talis generationis, quod procedat secundum rationem similitudinis in natura eiusdem speciei', 'in a proper sense generation applies to living beings, and signifies the origin of a living being from a conjoined living principle; it is required for generation that there should be a procession by way of similitude in the same specific nature').

%   ================================================================
%   a.3  Utrum alia processio sit in divinis a generatione verbi.

conclusio(st(i, 27, 3), prop(a, god, having_a_procession_of_love_besides_that_of_the_word)).

ratio(st(i, 27, 3), obj(1),
      [ procederetur_in_infinitum - if(prop(a, god, having_a_procession_of_love_besides_that_of_the_word), prop(a, god, having_processions_to_infinity)),
        quod_est_inconveniens - prop(e, god, having_processions_to_infinity) ],
      prop(e, god, having_a_procession_of_love_besides_that_of_the_word)).
ratio(st(i, 27, 3), obj(2),
      [ unus_modus_communicationis - prop(a, a_nature, communicated_in_one_mode_only),
        natura_divina_una - prop(a, natura_divina, a_nature),
        una_tantum_processio - if(prop(a, natura_divina, communicated_in_one_mode_only), prop(e, god, having_a_procession_of_love_besides_that_of_the_word)) ],
      prop(e, god, having_a_procession_of_love_besides_that_of_the_word)).
ratio(st(i, 27, 3), obj(3),
      [ non_alia_ab_intellectu - if(prop(e, voluntas_dei, other_than_the_divine_intellect), prop(e, god, having_a_procession_of_love_besides_that_of_the_word)),
        voluntas_non_aliud_ab_intellectu - prop(e, voluntas_dei, other_than_the_divine_intellect) ],
      prop(e, god, having_a_procession_of_love_besides_that_of_the_word)).
ratio(st(i, 27, 3), sed_contra,
      [ alium_paracletum - prop(a, spiritus_sanctus, a_proceeding_person_other_than_the_son),
        ergo_alia_processio - if(prop(a, spiritus_sanctus, a_proceeding_person_other_than_the_son), prop(a, god, having_a_procession_of_love_besides_that_of_the_word)) ],
      prop(a, god, having_a_procession_of_love_besides_that_of_the_word)).
%   In God there is procession only by an action remaining in the
%   agent; in an intellectual nature such actions are of intellect and
%   of will; by the will there is a procession of love, by which the
%   beloved is in the lover.
ratio(st(i, 27, 3), respondeo,
      [ actio_voluntatis_manens - prop(a, god, having_an_operation_of_will_remaining_in_him),
        processio_amoris - prop(a, having_an_operation_of_will_remaining_in_him, having_a_procession_of_love_besides_that_of_the_word) ],
      prop(a, god, having_a_procession_of_love_besides_that_of_the_word)).
%   Ad 1: the procession within an intellectual nature terminates in
%   the procession of the will.
ratio(st(i, 27, 3), ad(1),
      [ terminatur_in_processione_voluntatis - prop(a, processio_amoris, terminating_the_processions_within_an_intellectual_nature) ],
      prop(a, processio_amoris, terminating_the_processions_within_an_intellectual_nature)).
%   Ad 3: the procession of love is only in order to the procession of
%   the word: nothing can be loved by the will unless conceived in the
%   intellect.
ratio(st(i, 27, 3), ad(3),
      [ non_nisi_a_conceptione_intellectus - prop(a, processio_amoris, proceeding_only_from_a_conception_of_the_intellect) ],
      prop(a, processio_amoris, proceeding_only_from_a_conception_of_the_intellect)).

solutio(st(i, 27, 3), 1, nego(procederetur_in_infinitum)).
%   Ad 2: whatever is in God is God, which is not so in other things;
%   so by any procession not outward the divine nature is communicated.
solutio(st(i, 27, 3), 2, distinguo(unus_modus_communicationis, sensus(in_aliis_rebus), sensus(in_deo_ubi_quidquid_est_deus_est))).
solutio(st(i, 27, 3), 3, distinguo(non_alia_ab_intellectu, sensus(si_processiones_distinguerentur_solum_secundum_rem), sensus(cum_distinguantur_ordine_ex_ratione_voluntatis_et_intellectus))).

st_cite(procederetur_in_infinitum, 'eadem enim ratione erit aliqua alia processio ab illa alia processione, et sic procederetur in infinitum', 'for, for whatever reason we admit another procession, we should be led to admit yet another, and so on to infinitude').
st_cite(quod_est_inconveniens, 'quod est inconveniens; standum est igitur in primo, ut sit una tantum processio in divinis', 'which cannot be; therefore we must stop at the first, and hold that there exists only one procession in God').
st_cite(unus_modus_communicationis, 'in omni natura invenitur tantum unus modus communicationis illius naturae', 'every nature possesses but one mode of self-communication').
st_cite(natura_divina_una, 'cum igitur sit una tantum natura divina, ut supra ostensum est', 'since then there is only one divine nature, as shown above').
st_cite(una_tantum_processio, 'sed processio in divinis non est nisi secundum communicationem divinae naturae; relinquitur quod una sit tantum processio in divinis', 'procession in God regards only the communication of the divine nature; it follows that only one procession exists in God').
st_cite(non_alia_ab_intellectu, 'si sit in divinis alia processio ab intelligibili processione verbi, non erit nisi processio amoris; sed talis processio non potest esse alia a processione intellectus intelligibili; ergo in Deo non est alia processio praeter processionem verbi', 'if any other procession but the intelligible procession of the Word existed in God, it could only be the procession of love; but such a procession cannot be distinct from the intelligible procession of the intellect; therefore there is no other procession in God but the procession of the Word').
st_cite(voluntas_non_aliud_ab_intellectu, 'quia voluntas in Deo non est aliud ab intellectu, ut supra ostensum est', 'because the will in God is not other than His intellect, as stated above').
st_cite(alium_paracletum, 'spiritus sanctus procedit a patre, ut dicitur Ioan. XV; ipse autem est alius a filio, secundum illud Ioan. XIV, rogabo patrem meum, et alium Paracletum dabit vobis', 'the Holy Ghost proceeds from the Father (Jn. 15:26); and He is distinct from the Son, according to the words, I will ask My Father, and He will give you another Paraclete (Jn. 14:16)').
st_cite(ergo_alia_processio, 'ergo in divinis est alia processio praeter processionem verbi', 'thus in God another procession exists besides the procession of the Word').
st_cite(actio_voluntatis_manens, 'in divinis non est processio nisi secundum actionem quae non tendit in aliquid extrinsecum, sed manet in ipso agente; huiusmodi autem actio in intellectuali natura est actio intellectus et actio voluntatis', 'there is no procession in God, except according to an action which does not tend to anything external, but remains in the agent itself; such an action in an intellectual nature is that of the intellect, and of the will').
st_cite(processio_amoris, 'secundum autem operationem voluntatis invenitur in nobis quaedam alia processio, scilicet processio amoris, secundum quam amatum est in amante; unde et praeter processionem verbi, ponitur alia processio in divinis, quae est processio amoris', 'according to the operation of the will there is found in ourselves another procession, that of love, whereby the object loved is in the lover; hence, besides the procession of the Word in God, there exists in Him another procession called the procession of love').
st_cite(terminatur_in_processione_voluntatis, 'non est necessarium procedere in divinis processionibus in infinitum; processio enim quae est ad intra in intellectuali natura, terminatur in processione voluntatis', 'it is not necessary to go on to infinitude in the divine processions; for the procession which is accomplished within the agent in an intellectual nature terminates in the procession of the will').
st_cite(non_nisi_a_conceptione_intellectus, 'non enim est processio amoris nisi in ordine ad processionem verbi, nihil enim potest voluntate amari, nisi sit in intellectu conceptum', 'for there is no procession of love except as in due order to the procession of the Word; since nothing can be loved by the will unless it is conceived in the intellect').

%   ================================================================
%   a.4  Utrum processio amoris in divinis sit generatio.

conclusio(st(i, 27, 4), prop(e, processio_amoris, a_generation)).

ratio(st(i, 27, 4), obj(1),
      [ procedit_in_similitudine_naturae - prop(a, processio_amoris, a_procession_in_likeness_of_nature),
        dicitur_generatum_et_nascens - prop(a, a_procession_in_likeness_of_nature, a_generation) ],
      prop(a, processio_amoris, a_generation)).
ratio(st(i, 27, 4), obj(2),
      [ similitudo_de_ratione_amoris - prop(a, processio_amoris, a_procession_by_reason_of_likeness),
        ratione_similitudinis_generari - prop(a, a_procession_by_reason_of_likeness, a_generation) ],
      prop(a, processio_amoris, a_generation)).
ratio(st(i, 27, 4), obj(3),
      [ non_est_in_genere - prop(a, processio_amoris, having_a_special_name),
        non_aliud_nomen_nisi_generatio - if(prop(a, processio_amoris, having_a_special_name), prop(a, processio_amoris, a_generation)) ],
      prop(a, processio_amoris, a_generation)).
ratio(st(i, 27, 4), sed_contra,
      [ procederet_ut_genitus - if(prop(a, processio_amoris, a_generation), prop(a, spiritus_sanctus, begotten)),
        nec_genitus_sed_procedens - prop(e, spiritus_sanctus, begotten) ],
      prop(e, processio_amoris, a_generation)).
%   The intellect is in act as the thing understood is in it by its
%   likeness; the will, by an inclination to the thing willed; so the
%   procession by way of the will is not by way of likeness, but of
%   impulse and movement, and what proceeds by way of love proceeds not
%   as begotten, but as spirit.
ratio(st(i, 27, 4), respondeo,
      [ processio_secundum_rationem_voluntatis - prop(a, processio_amoris, a_procession_according_to_the_ratio_of_will),
        non_ut_genitum_sed_ut_spiritus - prop(e, a_procession_according_to_the_ratio_of_will, a_generation) ],
      prop(e, processio_amoris, a_generation)).
%   Ad 3: the procession that is not generation remained without a
%   special name, but can be called spiration.
ratio(st(i, 27, 4), ad(3),
      [ potest_nominari_spiratio - prop(a, processio_amoris, able_to_be_called_spiration) ],
      prop(a, processio_amoris, able_to_be_called_spiration)).

%   Ad 1: whatever is in God is one with the divine nature, so the
%   proper ratio of each procession is taken not from that unity, but
%   from the order of one to the other; what proceeds by way of love
%   receives the divine nature and yet is not said to be born.
solutio(st(i, 27, 4), 1, distinguo(dicitur_generatum_et_nascens, sensus(in_viventibus_creatis), sensus(in_divinis_ubi_ratio_processionis_ex_ordine_accipitur))).
%   Ad 2: likeness belongs to the word as it is itself a likeness; to
%   love, not that love is a likeness, but as likeness is the principle
%   of loving.
solutio(st(i, 27, 4), 2, distinguo(similitudo_de_ratione_amoris, sensus(ut_similitudo_sit_principium_amandi), sensus(ut_amor_ipse_sit_similitudo))).
solutio(st(i, 27, 4), 3, nego(non_aliud_nomen_nisi_generatio)).

st_cite(procedit_in_similitudine_naturae, 'sed id quod procedit in divinis per modum amoris, procedit in similitudine naturae, alias esset extraneum a natura divina, et sic esset processio ad extra', 'but what proceeds in God by way of love, proceeds in the likeness of nature; otherwise it would be extraneous to the divine nature, and would be an external procession').
st_cite(dicitur_generatum_et_nascens, 'quod enim procedit in similitudine naturae in viventibus, dicitur generatum et nascens', 'what proceeds by way of likeness of nature among living things is said to be generated and born').
st_cite(similitudo_de_ratione_amoris, 'sicut similitudo est de ratione verbi, ita est etiam de ratione amoris, unde dicitur Eccli. XIII, quod omne animal diligit simile sibi', 'as similitude is of the nature of the word, so does it belong to love; hence it is said, that every beast loves its like (Ecclus. 13:19)').
st_cite(ratione_similitudinis_generari, 'si igitur ratione similitudinis verbo procedenti convenit generari et nasci, videtur etiam quod amori procedenti convenit generari', 'therefore if the Word is begotten and born by way of likeness, it seems becoming that love should proceed by way of generation').
st_cite(non_est_in_genere, 'non est in genere quod non est in aliqua eius specie; si igitur in divinis sit quaedam processio amoris, oportet quod, praeter hoc nomen commune, habeat aliquod nomen speciale', 'what is not in any species is not in the genus; so if there is a procession of love in God, there ought to be some special name besides this common name of procession').
st_cite(non_aliud_nomen_nisi_generatio, 'sed non est aliud nomen dare nisi generatio; ergo videtur quod processio amoris in divinis sit generatio', 'but no other name is applicable but generation; therefore the procession of love in God is generation').
st_cite(procederet_ut_genitus, 'secundum hoc sequeretur quod spiritus sanctus, qui procedit ut amor, procederet ut genitus', 'were this true, it would follow that the Holy Ghost Who proceeds as love, would proceed as begotten').
st_cite(nec_genitus_sed_procedens, 'quod est contra illud Athanasii, spiritus sanctus a patre et filio non factus nec creatus nec genitus, sed procedens', 'which is against the statement of Athanasius: the Holy Ghost is from the Father and the Son, not made, nor begotten, but proceeding').
st_cite(processio_secundum_rationem_voluntatis, 'processio autem quae attenditur secundum rationem voluntatis, non consideratur secundum rationem similitudinis, sed magis secundum rationem impellentis et moventis in aliquid', 'whereas the procession which exists by way of the will, is not by way of similitude, but rather by way of impulse and movement towards an object').
st_cite(non_ut_genitum_sed_ut_spiritus, 'et ideo quod procedit in divinis per modum amoris, non procedit ut genitum vel ut filius, sed magis procedit ut spiritus', 'so what proceeds in God by way of love, does not proceed as begotten, or as son, but proceeds rather as spirit').
st_cite(potest_nominari_spiratio, 'unde processio quae non est generatio, remansit sine speciali nomine; sed potest nominari spiratio, quia est processio spiritus', 'hence the procession which is not generation has remained without a special name; but it can be called spiration, as it is the procession of the Spirit').

%   ================================================================
%   a.5  Utrum sint plures processiones in divinis quam duae.

conclusio(st(i, 27, 5), prop(e, god, having_more_than_two_processions)).

ratio(st(i, 27, 5), obj(1),
      [ tertia_secundum_potentiam - if(prop(a, god, having_processions_by_intellect_and_will), prop(a, god, having_more_than_two_processions)),
        duae_secundum_intellectum_et_voluntatem - prop(a, god, having_processions_by_intellect_and_will) ],
      prop(a, god, having_more_than_two_processions)).
ratio(st(i, 27, 5), obj(2),
      [ bonum_diffusivum_sui - if(prop(a, god, good), prop(a, god, having_more_than_two_processions)),
        deus_bonus - prop(a, god, good) ],
      prop(a, god, having_more_than_two_processions)).
ratio(st(i, 27, 5), obj(3),
      [ maior_fecunditatis_virtus - prop(a, god, having_greater_power_of_fecundity_than_we),
        in_nobis_multae_processiones - if(prop(a, god, having_greater_power_of_fecundity_than_we), prop(a, god, having_more_than_two_processions)) ],
      prop(a, god, having_more_than_two_processions)).
ratio(st(i, 27, 5), sed_contra,
      [ non_nisi_duo_procedentes - prop(e, god, having_more_than_two_processions) ],
      prop(e, god, having_more_than_two_processions)).
%   The divine processions can be taken only from actions remaining in
%   the agent; in the intellectual and divine nature there are only two
%   such, understanding and willing.
ratio(st(i, 27, 5), respondeo,
      [ non_nisi_duae_actiones - prop(a, god, having_only_two_actions_remaining_in_him),
        nulla_alia_processio - prop(e, having_only_two_actions_remaining_in_him, having_more_than_two_processions) ],
      prop(e, god, having_more_than_two_processions)).
%   Ad 1: power is the principle of acting on another; by it is taken
%   the action outward, the procession of creatures.
ratio(st(i, 27, 5), ad(1),
      [ potentia_principium_in_aliud - prop(a, potentia_dei, a_principle_of_action_upon_another) ],
      prop(a, potentia_dei, a_principle_of_action_upon_another)).
%   Ad 2: good pertains to the essence, not to operation, except as the
%   object of the will.
ratio(st(i, 27, 5), ad(2),
      [ bonum_ad_essentiam - prop(a, divina_bonitas, pertaining_to_the_essence_and_not_to_operation) ],
      prop(a, divina_bonitas, pertaining_to_the_essence_and_not_to_operation)).
%   Ad 3: God understands all things by one simple act, and wills all
%   likewise: one perfect word, one perfect love.
ratio(st(i, 27, 5), ad(3),
      [ uno_simplici_actu - prop(a, god, understanding_and_willing_all_things_by_one_simple_act) ],
      prop(a, god, understanding_and_willing_all_things_by_one_simple_act)).

solutio(st(i, 27, 5), 1, nego(tertia_secundum_potentiam)).
solutio(st(i, 27, 5), 2, nego(bonum_diffusivum_sui)).
solutio(st(i, 27, 5), 3, nego(in_nobis_multae_processiones)).

st_cite(tertia_secundum_potentiam, 'sicut enim scientia et voluntas attribuitur Deo, ita et potentia; si igitur secundum intellectum et voluntatem accipiuntur in Deo duae processiones, videtur quod tertia sit accipienda secundum potentiam', 'as knowledge and will are attributed to God, so is power; therefore, if two processions exist in God, of intellect and will, it seems that there must also be a third, of power').
st_cite(duae_secundum_intellectum_et_voluntatem, '(implicitum:) secundum intellectum et voluntatem accipiuntur in Deo duae processiones', '(implied:) two processions exist in God, of intellect and will').
st_cite(bonum_diffusivum_sui, 'bonitas maxime videtur esse principium processionis, cum bonum dicatur diffusivum sui esse; videtur igitur quod secundum bonitatem aliqua processio in divinis accipi debeat', 'goodness seems to be the greatest principle of procession, since goodness is diffusive of itself; therefore there must be a procession of goodness in God').
st_cite(deus_bonus, '(implicitum:) Deus est bonus', '(implied:) God is good').
st_cite(maior_fecunditatis_virtus, 'maior est fecunditatis virtus in Deo quam in nobis', 'in God there is greater power of fecundity than in us').
st_cite(in_nobis_multae_processiones, 'sed in nobis non est tantum una processio verbi, sed multae, quia ex uno verbo in nobis procedit aliud verbum; ergo et in Deo sunt plures processiones quam duae', 'but in us there is not only one procession of the word, but there are many: for in us from one word proceeds another; therefore in God there are more than two processions').
st_cite(non_nisi_duo_procedentes, 'in Deo non sunt nisi duo procedentes, scilicet filius et spiritus sanctus; ergo sunt ibi tantum duae processiones', 'in God there are not more than two who proceed, the Son and the Holy Ghost; therefore there are in Him but two processions').
st_cite(non_nisi_duae_actiones, 'processiones in divinis accipi non possunt nisi secundum actiones quae in agente manent; huiusmodi autem actiones in natura intellectuali et divina non sunt nisi duae, scilicet intelligere et velle', 'the divine processions can be derived only from the actions which remain within the agent; in a nature which is intellectual, and in the divine nature these actions are two, the acts of intelligence and of will').
st_cite(nulla_alia_processio, 'relinquitur igitur quod nulla alia processio possit esse in Deo, nisi verbi et amoris', 'it follows that no other procession is possible in God but the procession of the Word, and of Love').
st_cite(potentia_principium_in_aliud, 'potentia est principium agendi in aliud, unde secundum potentiam accipitur actio ad extra; et sic secundum attributum potentiae non accipitur processio divinae personae, sed solum processio creaturarum', 'power is the principle whereby one thing acts on another; hence it is that external action points to power; thus the divine power does not imply the procession of a divine person; but is indicated by the procession therefrom of creatures').
st_cite(bonum_ad_essentiam, 'bonum, sicut dicit Boetius in libro de Hebd., pertinet ad essentiam et non ad operationem, nisi forte sicut obiectum voluntatis', 'as Boethius says (De Hebdom.), goodness belongs to the essence and not to the operation, unless considered as the object of the will').
st_cite(uno_simplici_actu, 'Deus uno simplici actu omnia intelligit, et similiter omnia vult; unde in eo non potest esse processio verbi ex verbo, neque amoris ex amore, sed est in eo solum unum verbum perfectum, et unus amor perfectus', 'God understands all things by one simple act, and by one act also He wills all things; hence there cannot exist in Him a procession of Word from Word, nor of Love from Love: for there is in Him only one perfect Word, and one perfect Love').
