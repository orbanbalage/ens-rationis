/*  summa/prima_secundae/q003.pl -- I-II q.3, what happiness is.

    Quid sit beatitudo: man's happiness, as to its essence, is something
    created, though as to its cause or object it is uncreated (a.1); it
    is an operation (a.2); it does not consist essentially in an
    operation of the senses (a.3), nor in an act of the will, but in an
    act of the intellect (a.4), of the speculative rather than of the
    practical intellect (a.5); not in the consideration of the
    speculative sciences (a.6), nor in the knowledge of the angels (a.7),
    but in the vision of the divine essence (a.8).  Texts are in
    summa/data/prima_secundae/q003.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum beatitudo sit aliquid increatum.

%   "Beatitudo hominis" here is happiness as to its very essence, the
%   sense in which the sed contra concludes and St Thomas grants it;
%   as to its cause or object it is uncreated (the second conclusio).
conclusio(st(i_ii, 3, 1), prop(e, beatitudo_hominis, aliquid_increatum)).
conclusio(st(i_ii, 3, 1), prop(a, beatitudo_quantum_ad_obiectum, aliquid_increatum)).

%   Obj 1: God is happiness itself (Boethius).
ratio(st(i_ii, 3, 1), obj(1),
      [ deum_esse_ipsam_beatitudinem_necesse_est_confiteri - prop(a, beatitudo_hominis, idem_quod_deus),
        implicitum_quod_est_idem_quod_deus_est_increatum - prop(a, idem_quod_deus, aliquid_increatum) ],
      prop(a, beatitudo_hominis, aliquid_increatum)).
%   Obj 2: happiness is the supreme good; to be the supreme good belongs
%   to God, and there are not several supreme goods.
ratio(st(i_ii, 3, 1), obj(2),
      [ beatitudo_est_summum_bonum - prop(a, beatitudo_hominis, summum_bonum),
        esse_summum_bonum_convenit_deo - prop(a, summum_bonum, idem_quod_deus),
        implicitum_quod_est_idem_quod_deus_est_increatum - prop(a, idem_quod_deus, aliquid_increatum) ],
      prop(a, beatitudo_hominis, aliquid_increatum)).
%   Obj 3: happiness is the last end to which the will tends; the will
%   should tend to nothing as its end but God.
ratio(st(i_ii, 3, 1), obj(3),
      [ beatitudo_est_ultimus_finis_in_quem_voluntas_tendit - prop(a, beatitudo_hominis, ultimus_finis_voluntatis),
        in_nullum_aliud_voluntas_tendere_debet_nisi_in_deum - prop(a, ultimus_finis_voluntatis, idem_quod_deus),
        implicitum_quod_est_idem_quod_deus_est_increatum - prop(a, idem_quod_deus, aliquid_increatum) ],
      prop(a, beatitudo_hominis, aliquid_increatum)).
%   Sed contra: nothing made is uncreated; man's happiness is something
%   made, for the things to be enjoyed are those that make us happy.
ratio(st(i_ii, 3, 1), sed_contra,
      [ nullum_factum_est_increatum - prop(e, aliquid_factum, aliquid_increatum),
        beatitudo_hominis_est_aliquid_factum - prop(a, beatitudo_hominis, aliquid_factum) ],
      prop(e, beatitudo_hominis, aliquid_increatum)).
%   The end is twofold: the thing desired, and its attainment.  In the
%   second way man's last end, which is called happiness, is something
%   created in him, the attainment or enjoyment of the last end.
ratio(st(i_ii, 3, 1), respondeo,
      [ implicitum_nullum_creatum_est_increatum - prop(e, aliquid_creatum, aliquid_increatum),
        ultimus_finis_secundo_modo_est_aliquid_creatum_in_ipso_existens - prop(a, adeptio_finis_ultimi, aliquid_creatum),
        beatitudo_dicitur_ultimus_finis_per_modum_quo_adeptio_finis_dicitur_finis - prop(a, beatitudo_hominis, adeptio_finis_ultimi) ],
      prop(e, beatitudo_hominis, aliquid_increatum)).
%   In the first way man's last end is the uncreated good, God; and as to
%   its cause or object happiness is that end.
ratio(st(i_ii, 3, 1), respondeo(2),
      [ ultimus_finis_primo_modo_est_bonum_increatum_scilicet_deus - prop(a, ultimus_finis_ut_res_cupita, aliquid_increatum),
        beatitudo_quantum_ad_causam_vel_obiectum_est_res_quam_cupimus - prop(a, beatitudo_quantum_ad_obiectum, ultimus_finis_ut_res_cupita) ],
      prop(a, beatitudo_quantum_ad_obiectum, aliquid_increatum)).

%   Ad 1: God is happiness by His essence; men are happy by
%   participation, and that participation is something created.
solutio(st(i_ii, 3, 1), 1, distinguo(deum_esse_ipsam_beatitudinem_necesse_est_confiteri, sensus(de_beatitudine_quantum_ad_obiectum_quod_est_deus), sensus(de_participatione_beatitudinis_qua_homo_dicitur_beatus))).
%   Ad 2: happiness is called man's supreme good because it is the
%   attainment or enjoyment of the supreme good.
solutio(st(i_ii, 3, 1), 2, distinguo(beatitudo_est_summum_bonum, sensus(quia_est_adeptio_vel_fruitio_summi_boni), sensus(quasi_sit_ipsum_summum_bonum))).
%   Ad 3: happiness is called the last end as the attainment of the end
%   is called the end.
solutio(st(i_ii, 3, 1), 3, distinguo(beatitudo_est_ultimus_finis_in_quem_voluntas_tendit, sensus(per_modum_quo_adeptio_finis_dicitur_finis), sensus(sicut_ipsa_res_quae_est_finis))).

st_cite(deum_esse_ipsam_beatitudinem_necesse_est_confiteri, 'Dicit enim Boetius, in III de Consol., Deum esse ipsam beatitudinem necesse est confiteri', 'For Boethius says ...: "We must needs confess that God is happiness itself."').
st_cite(implicitum_quod_est_idem_quod_deus_est_increatum, '(implicitum:) quod est idem quod Deus, est aliquid increatum', '(implicit:) what is the same as God is something uncreated').
st_cite(beatitudo_est_summum_bonum, 'beatitudo est summum bonum', 'happiness is the supreme good').
st_cite(esse_summum_bonum_convenit_deo, 'Sed esse summum bonum convenit Deo. Cum ergo non sint plura summa bona', 'But it belongs to God to be the supreme good. Since, then, there are not several supreme goods').
st_cite(beatitudo_est_ultimus_finis_in_quem_voluntas_tendit, 'beatitudo est ultimus finis, in quem naturaliter humana voluntas tendit', 'happiness is the last end, to which man''s will tends naturally').
st_cite(in_nullum_aliud_voluntas_tendere_debet_nisi_in_deum, 'Sed in nullum aliud voluntas tanquam in finem tendere debet nisi in Deum; quo solo fruendum est, ut Augustinus dicit', 'But man''s will should tend to nothing else as an end, but to God, Who alone is to be enjoyed, as Augustine says').
st_cite(nullum_factum_est_increatum, 'nullum factum est increatum', 'Nothing made is uncreated').
st_cite(beatitudo_hominis_est_aliquid_factum, 'Sed beatitudo hominis est aliquid factum, quia secundum Augustinum, I de Doctr. Christ., illis rebus fruendum est, quae nos beatos faciunt', 'But man''s happiness is something made; because according to Augustine ...: "Those things are to be enjoyed which make us happy."').
st_cite(implicitum_nullum_creatum_est_increatum, '(implicitum:) nullum creatum est increatum', '(implicit:) nothing created is uncreated').
st_cite(ultimus_finis_secundo_modo_est_aliquid_creatum_in_ipso_existens, 'Secundo autem modo, ultimus finis hominis est aliquid creatum in ipso existens, quod nihil est aliud quam adeptio vel fruitio finis ultimi', 'But in the second way, man''s last end is something created, existing in him, and this is nothing else than the attainment or enjoyment of the last end').
st_cite(beatitudo_dicitur_ultimus_finis_per_modum_quo_adeptio_finis_dicitur_finis, 'Ultimus autem finis vocatur beatitudo ... beatitudo dicitur ultimus finis, per modum quo adeptio finis dicitur finis', 'Now the last end is called happiness ... Happiness is said to be the last end, in the same way as the attainment of the end is called the end').
st_cite(ultimus_finis_primo_modo_est_bonum_increatum_scilicet_deus, 'Primo ergo modo, ultimus hominis finis est bonum increatum, scilicet Deus, qui solus sua infinita bonitate potest voluntatem hominis perfecte implere', 'In the first sense, then, man''s last end is the uncreated good, namely, God, Who alone by His infinite goodness can perfectly satisfy man''s will').
st_cite(beatitudo_quantum_ad_causam_vel_obiectum_est_res_quam_cupimus, 'finis dicitur dupliciter. Uno modo, ipsa res quam cupimus adipisci ... Si ergo beatitudo hominis consideretur quantum ad causam vel obiectum, sic est aliquid increatum', 'our end is twofold. First, there is the thing itself which we desire to attain ... If, therefore, we consider man''s happiness in its cause or object, then it is something uncreated').

%   ================================================================
%   a.2  Utrum beatitudo sit operatio.

conclusio(st(i_ii, 3, 2), prop(a, beatitudo_hominis, operatio)).

%   Obj 1: the end is life everlasting; and life is not an operation but
%   the very being of living things.
ratio(st(i_ii, 3, 2), obj(1),
      [ finem_vero_vitam_aeternam - prop(a, beatitudo_hominis, vita),
        vita_non_est_operatio_sed_ipsum_esse_viventium - prop(e, vita, operatio) ],
      prop(e, beatitudo_hominis, operatio)).
%   Obj 2: happiness is a state (Boethius); and state does not indicate
%   operation.
ratio(st(i_ii, 3, 2), obj(2),
      [ beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_boetius - prop(a, beatitudo_hominis, status),
        status_non_nominat_operationem - prop(e, status, operatio) ],
      prop(e, beatitudo_hominis, operatio)).
%   Obj 3: happiness signifies something existing in the happy one; an
%   operation is signified as proceeding from the operator.
ratio(st(i_ii, 3, 2), obj(3),
      [ beatitudo_significat_aliquid_in_beato_existens - prop(a, beatitudo_hominis, existens_in_subiecto),
        operatio_non_significat_ut_aliquid_existens_in_operante - prop(e, operatio, existens_in_subiecto) ],
      prop(e, beatitudo_hominis, operatio)).
%   Obj 4: happiness remains in the happy one; operation passes.
ratio(st(i_ii, 3, 2), obj(4),
      [ beatitudo_permanet_in_beato - prop(a, beatitudo_hominis, permanens),
        operatio_non_permanet_sed_transit - prop(e, operatio, permanens) ],
      prop(e, beatitudo_hominis, operatio)).
%   Obj 5: to one man there is one happiness; operations are many.
ratio(st(i_ii, 3, 2), obj(5),
      [ unius_hominis_est_una_beatitudo - prop(a, beatitudo_hominis, unicum_in_uno_homine),
        operationes_sunt_multae - prop(e, operatio, unicum_in_uno_homine) ],
      prop(e, beatitudo_hominis, operatio)).
%   Obj 6: happiness is in the happy one without interruption; human
%   operation is often interrupted.
ratio(st(i_ii, 3, 2), obj(6),
      [ beatitudo_inest_beato_absque_interruptione - prop(a, beatitudo_hominis, inhaerens_sine_interruptione),
        operatio_humana_frequenter_interrumpitur - prop(e, operatio, inhaerens_sine_interruptione) ],
      prop(e, beatitudo_hominis, operatio)).
%   Sed contra: happiness is an operation according to perfect virtue.
ratio(st(i_ii, 3, 2), sed_contra,
      [ felicitas_est_operatio_secundum_virtutem_perfectam - prop(a, beatitudo_hominis, operatio_secundum_virtutem_perfectam),
        implicitum_operatio_secundum_virtutem_est_operatio - prop(a, operatio_secundum_virtutem_perfectam, operatio) ],
      prop(a, beatitudo_hominis, operatio)).
%   Happiness is man's last perfection; a thing is perfect in so far as
%   it is in act, so happiness is in man's last act; and operation is
%   the last act of the operator.
ratio(st(i_ii, 3, 2), respondeo,
      [ beatitudo_est_ultima_hominis_perfectio - prop(a, beatitudo_hominis, ultima_perfectio_hominis),
        oportet_beatitudinem_in_ultimo_actu_hominis_consistere - prop(a, ultima_perfectio_hominis, ultimus_actus_hominis),
        operatio_est_ultimus_actus_operantis - prop(a, ultimus_actus_hominis, operatio) ],
      prop(a, beatitudo_hominis, operatio)).
%   Ad 2: Aristotle expressed the very essence of happiness: man is in
%   that state by an operation (so happiness, in its essence, is not the
%   state Boethius names in giving its common notion).
ratio(st(i_ii, 3, 2), ad(2),
      [ aristoteles_expressit_ipsam_essentiam_beatitudinis - prop(a, beatitudo_hominis, operatio),
        status_non_nominat_operationem - prop(e, status, operatio) ],
      prop(e, beatitudo_hominis, status)).

%   Ad 1: life is the very being of the living, and so happiness is not
%   life; or the operation of the living, and so eternal life is the end.
solutio(st(i_ii, 3, 2), 1, distinguo(vita_non_est_operatio_sed_ipsum_esse_viventium, sensus(de_vita_ut_ipsum_esse_viventis), sensus(de_vita_ut_ipsa_operatio_viventis))).
%   Ad 2: Boethius gave the common notion of happiness; Aristotle its
%   essence, an operation.
solutio(st(i_ii, 3, 2), 2, distinguo(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_boetius, sensus(quantum_ad_communem_rationem_beatitudinis), sensus(quantum_ad_ipsam_essentiam_beatitudinis))).
%   Ad 3: action passing into outward matter is not happiness; action
%   remaining in the agent can be.
solutio(st(i_ii, 3, 2), 3, distinguo(operatio_non_significat_ut_aliquid_existens_in_operante, sensus(de_actione_quae_procedit_in_exteriorem_materiam), sensus(de_actione_manente_in_ipso_agente))).
%   Ad 4 (and so 5 and 6): the operation by which man is united to God
%   in this life is neither continual nor one; in perfect happiness it
%   will be one, continual and everlasting.
solutio(st(i_ii, 3, 2), 4, distinguo(operatio_non_permanet_sed_transit, sensus(de_operatione_praesentis_vitae), sensus(de_operatione_beatitudinis_perfectae))).
solutio(st(i_ii, 3, 2), 5, distinguo(operationes_sunt_multae, sensus(de_operatione_praesentis_vitae), sensus(de_operatione_beatitudinis_perfectae))).
solutio(st(i_ii, 3, 2), 6, distinguo(operatio_humana_frequenter_interrumpitur, sensus(de_operatione_praesentis_vitae), sensus(de_operatione_beatitudinis_perfectae))).

st_cite(finem_vero_vitam_aeternam, 'Dicit enim apostolus, Rom. VI, habetis fructum vestrum in sanctificationem, finem vero vitam aeternam', 'For the Apostle says ...: "You have your fruit unto sanctification, and the end, life everlasting."').
st_cite(vita_non_est_operatio_sed_ipsum_esse_viventium, 'Sed vita non est operatio, sed ipsum esse viventium', 'But life is not an operation, but the very being of living things').
st_cite(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_boetius, 'Boetius dicit, in III de Consol., quod beatitudo est status omnium bonorum aggregatione perfectus', 'Boethius says ... that happiness is "a state made perfect by the aggregate of all good things."').
st_cite(status_non_nominat_operationem, 'Sed status non nominat operationem', 'But state does not indicate operation').
st_cite(beatitudo_significat_aliquid_in_beato_existens, 'beatitudo significat aliquid in beato existens, cum sit ultima perfectio hominis', 'happiness signifies something existing in the happy one: since it is man''s final perfection').
st_cite(operatio_non_significat_ut_aliquid_existens_in_operante, 'Sed operatio non significat ut aliquid existens in operante, sed magis ut ab ipso procedens', 'But the meaning of operation does not imply anything existing in the operator, but rather something proceeding therefrom').
st_cite(beatitudo_permanet_in_beato, 'beatitudo permanet in beato', 'happiness remains in the happy one').
st_cite(operatio_non_permanet_sed_transit, 'Operatio autem non permanet, sed transit', 'Now operation does not remain, but passes').
st_cite(unius_hominis_est_una_beatitudo, 'unius hominis est una beatitudo', 'to one man there is one happiness').
st_cite(operationes_sunt_multae, 'Operationes autem sunt multae', 'But operations are many').
st_cite(beatitudo_inest_beato_absque_interruptione, 'beatitudo inest beato absque interruptione', 'happiness is in the happy one uninterruptedly').
st_cite(operatio_humana_frequenter_interrumpitur, 'Sed operatio humana frequenter interrumpitur puta somno, vel aliqua alia occupatione, vel quiete', 'But human operation is often interrupted; for instance, by sleep, or some other occupation, or by cessation').
st_cite(felicitas_est_operatio_secundum_virtutem_perfectam, 'philosophus dicit, in I Ethic., quod felicitas est operatio secundum virtutem perfectam', 'The Philosopher says ... that "happiness is an operation according to perfect virtue."').
st_cite(implicitum_operatio_secundum_virtutem_est_operatio, '(implicitum:) operatio secundum virtutem perfectam est operatio', '(implicit:) an operation according to perfect virtue is an operation').
st_cite(beatitudo_est_ultima_hominis_perfectio, 'Est enim beatitudo ultima hominis perfectio', 'For happiness is man''s supreme perfection').
st_cite(oportet_beatitudinem_in_ultimo_actu_hominis_consistere, 'Unumquodque autem intantum perfectum est, inquantum est actu, nam potentia sine actu imperfecta est. Oportet ergo beatitudinem in ultimo actu hominis consistere', 'Now each thing is perfect in so far as it is actual; since potentiality without act is imperfect. Consequently happiness must consist in man''s last act').
st_cite(operatio_est_ultimus_actus_operantis, 'Manifestum est autem quod operatio est ultimus actus operantis; unde et actus secundus a philosopho nominatur', 'But it is evident that operation is the last act of the operator, wherefore the Philosopher calls it "second act"').
st_cite(aristoteles_expressit_ipsam_essentiam_beatitudinis, 'Sed Aristoteles expressit ipsam essentiam beatitudinis, ostendens per quid homo sit in huiusmodi statu, quia per operationem quandam', 'But Aristotle expressed the very essence of happiness, showing by what man is established in this state, and that it is by some kind of operation').

%   ================================================================
%   a.3  Utrum beatitudo consistat etiam in operatione sensus.

conclusio(st(i_ii, 3, 3), prop(e, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
conclusio(st(i_ii, 3, 3), prop(a, operatio_sensus, pertinens_ad_beatitudinem_antecedenter_vel_consequenter)).

%   Obj 1: no operation in man is nobler than that of sense but the
%   intellective; and the intellective depends on the sensitive.
ratio(st(i_ii, 3, 3), obj(1),
      [ operatio_intellectiva_dependet_ab_operatione_sensitiva - prop(a, operatio_sensus, a_quo_dependet_operatio_intellectiva),
        implicitum_beatitudo_consistit_in_eo_a_quo_dependet_operatio_intellectiva - prop(a, a_quo_dependet_operatio_intellectiva, in_quo_essentialiter_consistit_beatitudo) ],
      prop(a, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
%   Obj 2: happiness is the aggregate of all goods; some goods are
%   sensible, attained by the operation of the senses.
ratio(st(i_ii, 3, 3), obj(2),
      [ beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_in_sensibus - prop(a, per_quod_aliqua_bona_attinguntur, in_quo_essentialiter_consistit_beatitudo),
        quaedam_bona_sunt_sensibilia_quae_attingimus_per_sensus_operationem - prop(a, operatio_sensus, per_quod_aliqua_bona_attinguntur) ],
      prop(a, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
%   Obj 3: happiness is the perfect good, which it would not be unless
%   man were perfected by it in all his parts; some parts of the soul
%   are perfected by sensitive operations.
ratio(st(i_ii, 3, 3), obj(3),
      [ homo_perficitur_per_beatitudinem_secundum_omnes_partes_suas - prop(a, perficiens_aliquam_partem_hominis, in_quo_essentialiter_consistit_beatitudo),
        per_operationes_sensitivas_quaedam_partes_animae_perficiuntur - prop(a, operatio_sensus, perficiens_aliquam_partem_hominis) ],
      prop(a, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
%   Sed contra: brute animals share the sensitive operation with us, but
%   not happiness.
ratio(st(i_ii, 3, 3), sed_contra,
      [ in_operatione_sensitiva_communicant_nobiscum_bruta_animalia - prop(a, operatio_sensus, communis_nobis_et_brutis),
        non_autem_in_beatitudine - prop(e, communis_nobis_et_brutis, in_quo_essentialiter_consistit_beatitudo) ],
      prop(e, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
%   Happiness consists essentially in union with the uncreated good, to
%   which man cannot be united by an operation of sense.
ratio(st(i_ii, 3, 3), respondeo,
      [ beatitudo_hominis_consistit_essentialiter_in_coniunctione_ad_bonum_increatum - prop(a, in_quo_essentialiter_consistit_beatitudo, coniungens_hominem_bono_increato),
        cui_homo_coniungi_non_potest_per_sensus_operationem - prop(e, operatio_sensus, coniungens_hominem_bono_increato) ],
      prop(e, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
%   Again: happiness does not consist in bodily goods, which alone we
%   attain by the operation of sense.
ratio(st(i_ii, 3, 3), respondeo(2),
      [ in_corporalibus_bonis_beatitudo_hominis_non_consistit - prop(e, attingens_sola_bona_corporalia, in_quo_essentialiter_consistit_beatitudo),
        quae_tamen_sola_per_operationem_sensus_attingimus - prop(a, operatio_sensus, attingens_sola_bona_corporalia) ],
      prop(e, operatio_sensus, in_quo_essentialiter_consistit_beatitudo)).
%   Antecedently, for imperfect happiness, since the operation of the
%   intellect demands that of sense; consequently, in perfect happiness,
%   by an overflow into the body after the resurrection.
ratio(st(i_ii, 3, 3), respondeo(3),
      [ operatio_intellectus_praeexigit_operationem_sensus - prop(a, operatio_sensus, praeexactum_ab_operatione_intellectus),
        possunt_operationes_sensus_pertinere_ad_beatitudinem_antecedenter - prop(a, praeexactum_ab_operatione_intellectus, pertinens_ad_beatitudinem_antecedenter_vel_consequenter) ],
      prop(a, operatio_sensus, pertinens_ad_beatitudinem_antecedenter_vel_consequenter)).

%   Ad 1: the objection proves only that the operation of sense is
%   required antecedently for the imperfect happiness of this life.
solutio(st(i_ii, 3, 3), 1, distinguo(implicitum_beatitudo_consistit_in_eo_a_quo_dependet_operatio_intellectiva, sensus(antecedenter_ad_beatitudinem_imperfectam), sensus(quantum_ad_id_in_quo_beatitudo_essentialiter_consistit))).
%   Ad 2: perfect happiness has all goods by union with the universal
%   source of good, not needing each particular good; imperfect
%   happiness needs the goods sufficient for the best operation of this
%   life.
solutio(st(i_ii, 3, 3), 2, distinguo(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_in_sensibus, sensus(de_beatitudine_imperfecta_quae_requirit_bona_sufficientia), sensus(de_beatitudine_perfecta_quae_habet_omnia_bona_in_fonte_totius_boni))).
%   Ad 3: in perfect happiness the whole man is perfected, the lower part
%   by an overflow from the higher.
solutio(st(i_ii, 3, 3), 3, distinguo(homo_perficitur_per_beatitudinem_secundum_omnes_partes_suas, sensus(per_redundantiam_a_superiori_parte), sensus(quasi_beatitudo_essentialiter_sit_in_perfectione_inferioris_partis))).

st_cite(operatio_intellectiva_dependet_ab_operatione_sensitiva, 'Sed operatio intellectiva dependet in nobis ab operatione sensitiva, quia non possumus intelligere sine phantasmate', 'But in us the intellective operation depends on the sensitive: since "we cannot understand without a phantasm"').
st_cite(implicitum_beatitudo_consistit_in_eo_a_quo_dependet_operatio_intellectiva, '(implicitum:) Nulla enim operatio invenitur in homine nobilior operatione sensitiva, nisi intellectiva', '(implicit:) For there is no more excellent operation in man than that of the senses, except the intellective operation').
st_cite(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_in_sensibus, 'Boetius dicit, in III de Consol., quod beatitudo est status omnium bonorum aggregatione perfectus', 'Boethius says ... that happiness is "a state made perfect by the aggregate of all good things."').
st_cite(quaedam_bona_sunt_sensibilia_quae_attingimus_per_sensus_operationem, 'Sed quaedam bona sunt sensibilia, quae attingimus per sensus operationem', 'But some goods are sensible, which we attain by the operation of the senses').
st_cite(homo_perficitur_per_beatitudinem_secundum_omnes_partes_suas, 'beatitudo est bonum perfectum ... quod non esset, nisi homo perficeretur per ipsam secundum omnes partes suas', 'happiness is the perfect good ...: which would not be true, were not man perfected thereby in all his parts').
st_cite(per_operationes_sensitivas_quaedam_partes_animae_perficiuntur, 'Sed per operationes sensitivas quaedam partes animae perficiuntur', 'But some parts of the soul are perfected by sensitive operations').
st_cite(in_operatione_sensitiva_communicant_nobiscum_bruta_animalia, 'in operatione sensitiva communicant nobiscum bruta animalia', 'Irrational animals have the sensitive operation in common with us').
st_cite(non_autem_in_beatitudine, 'Non autem in beatitudine', 'but they have not happiness in common with us').
st_cite(beatitudo_hominis_consistit_essentialiter_in_coniunctione_ad_bonum_increatum, 'Nam beatitudo hominis consistit essentialiter in coniunctione ipsius ad bonum increatum, quod est ultimus finis', 'For man''s happiness consists essentially in his being united to the Uncreated Good, Which is his last end').
st_cite(cui_homo_coniungi_non_potest_per_sensus_operationem, 'cui homo coniungi non potest per sensus operationem', 'to Which man cannot be united by an operation of his senses').
st_cite(in_corporalibus_bonis_beatitudo_hominis_non_consistit, 'Similiter etiam quia, sicut ostensum est, in corporalibus bonis beatitudo hominis non consistit', 'Again, in like manner, because, as shown above ..., man''s happiness does not consist in goods of the body').
st_cite(quae_tamen_sola_per_operationem_sensus_attingimus, 'quae tamen sola per operationem sensus attingimus', 'which goods alone, however, we attain through the operation of the senses').
st_cite(operatio_intellectus_praeexigit_operationem_sensus, 'nam operatio intellectus praeexigit operationem sensus', 'since the operation of the intellect demands a previous operation of the sense').
st_cite(possunt_operationes_sensus_pertinere_ad_beatitudinem_antecedenter, 'Possunt autem operationes sensus pertinere ad beatitudinem antecedenter et consequenter. Antecedenter quidem, secundum beatitudinem imperfectam, qualis in praesenti vita haberi potest', 'Nevertheless the operations of the senses can belong to happiness, both antecedently and consequently: antecedently, in respect of imperfect happiness, such as can be had in this life').

%   ================================================================
%   a.4  Utrum, si beatitudo est intellectivae partis, sit operatio
%        intellectus, an voluntatis.

conclusio(st(i_ii, 3, 4), prop(e, beatitudo_hominis, actus_voluntatis)).
conclusio(st(i_ii, 3, 4), prop(a, beatitudo_hominis, actus_intellectus)).

%   Obj 1: man's happiness consists in peace; and peace pertains to the
%   will.
ratio(st(i_ii, 3, 4), obj(1),
      [ beatitudo_hominis_in_pace_consistit - prop(a, beatitudo_hominis, pax),
        pax_ad_voluntatem_pertinet - prop(a, pax, actus_voluntatis) ],
      prop(a, beatitudo_hominis, actus_voluntatis)).
%   Obj 2: happiness is the supreme good; good is the object of the
%   will.
ratio(st(i_ii, 3, 4), obj(2),
      [ beatitudo_est_summum_bonum_voluntatis - prop(a, beatitudo_hominis, summum_bonum),
        bonum_est_obiectum_voluntatis - prop(a, summum_bonum, obiectum_voluntatis),
        implicitum_obiectum_voluntatis_in_operatione_voluntatis_consistit - prop(a, obiectum_voluntatis, actus_voluntatis) ],
      prop(a, beatitudo_hominis, actus_voluntatis)).
%   Obj 3: the last end corresponds to the first mover; and the first
%   mover to operation is the will.
ratio(st(i_ii, 3, 4), obj(3),
      [ primo_moventi_respondet_ultimus_finis_et_primum_movens_est_voluntas - prop(a, beatitudo_hominis, finis_voluntatis),
        implicitum_finis_voluntatis_est_actus_voluntatis - prop(a, finis_voluntatis, actus_voluntatis) ],
      prop(a, beatitudo_hominis, actus_voluntatis)).
%   Obj 4: happiness, if an operation, is man's noblest operation; the
%   love of God, an act of the will, is nobler than knowledge.
ratio(st(i_ii, 3, 4), obj(4),
      [ beatitudo_est_nobilissima_operatio_hominis - prop(a, beatitudo_hominis, nobilissima_operatio_hominis),
        nobilior_operatio_est_dilectio_dei_quam_cognitio - prop(a, nobilissima_operatio_hominis, dilectio_dei),
        dilectio_dei_est_actus_voluntatis - prop(a, dilectio_dei, actus_voluntatis) ],
      prop(a, beatitudo_hominis, actus_voluntatis)).
%   Obj 5: happy is he who has all he wills and wills nothing ill; good
%   things make happy, and he already has a good will.
ratio(st(i_ii, 3, 4), obj(5),
      [ beatus_est_qui_habet_omnia_quae_vult_et_nihil_vult_male - prop(a, beatitudo_hominis, habere_quae_vult_et_nihil_male_velle),
        bona_beatum_faciunt_ipsam_scilicet_bonam_voluntatem - prop(a, habere_quae_vult_et_nihil_male_velle, actus_voluntatis) ],
      prop(a, beatitudo_hominis, actus_voluntatis)).
%   Sed contra: this is eternal life, that they know Thee; eternal life
%   is the last end; so happiness consists in the knowledge of God,
%   which is an act of the intellect.
ratio(st(i_ii, 3, 4), sed_contra,
      [ vita_aeterna_est_ultimus_finis - prop(a, beatitudo_hominis, vita_aeterna),
        haec_est_vita_aeterna_ut_cognoscant_te - prop(a, vita_aeterna, cognitio_dei),
        cognitio_dei_est_actus_intellectus - prop(a, cognitio_dei, actus_intellectus) ],
      prop(a, beatitudo_hominis, actus_intellectus)).
%   Happiness is the attainment of the last end; and the attainment of
%   the end does not consist in the act of the will, which desires the
%   end absent and delights in it present.
ratio(st(i_ii, 3, 4), respondeo,
      [ consecutio_finis_non_consistit_in_ipso_actu_voluntatis - prop(e, consecutio_finis_ultimi, actus_voluntatis),
        beatitudo_est_consecutio_finis_ultimi - prop(a, beatitudo_hominis, consecutio_finis_ultimi) ],
      prop(e, beatitudo_hominis, actus_voluntatis)).
%   We attain an intelligible end by its being made present to us by an
%   act of the intellect.
ratio(st(i_ii, 3, 4), respondeo(2),
      [ beatitudo_est_consecutio_finis_ultimi - prop(a, beatitudo_hominis, consecutio_finis_ultimi),
        consequimur_finem_intelligibilem_per_actum_intellectus - prop(a, consecutio_finis_ultimi, actus_intellectus) ],
      prop(a, beatitudo_hominis, actus_intellectus)).
%   Ad 2: the will's first object is not its act; so from the fact that
%   happiness belongs to the will as its object, it follows that it does
%   not belong to it as its act.
ratio(st(i_ii, 3, 4), ad(2),
      [ primum_obiectum_voluntatis_non_est_actus_eius - prop(e, obiectum_voluntatis, actus_voluntatis),
        beatitudo_pertinet_ad_voluntatem_tanquam_primum_obiectum_eius - prop(a, beatitudo_hominis, obiectum_voluntatis) ],
      prop(e, beatitudo_hominis, actus_voluntatis)).

%   Ad 1: peace pertains to the last end not as being essentially
%   happiness, but as antecedent and consequent to it.
solutio(st(i_ii, 3, 4), 1, distinguo(beatitudo_hominis_in_pace_consistit, sensus(antecedenter_et_consequenter_se_habens_ad_beatitudinem), sensus(quasi_essentialiter_sit_ipsa_beatitudo))).
%   Ad 2: the object of the will is not its act.
solutio(st(i_ii, 3, 4), 2, nego(implicitum_obiectum_voluntatis_in_operatione_voluntatis_consistit)).
%   Ad 3: to the will, where motion to the end begins, belongs what last
%   follows the attainment of the end, delight or enjoyment.
solutio(st(i_ii, 3, 4), 3, distinguo(implicitum_finis_voluntatis_est_actus_voluntatis, sensus(quantum_ad_delectationem_quae_consequitur_consecutionem_finis), sensus(quantum_ad_ipsam_consecutionem_finis))).
%   Ad 4: love ranks above knowledge in moving; knowledge precedes love
%   in attaining.
solutio(st(i_ii, 3, 4), 4, distinguo(nobilior_operatio_est_dilectio_dei_quam_cognitio, sensus(praeeminentia_in_movendo), sensus(praeeminentia_in_attingendo))).
%   Ad 5: having what one wills is by something other than the act of
%   the will; to will nothing ill is a due disposition; a good will is
%   among the goods that make happy as an inclination.
solutio(st(i_ii, 3, 4), 5, distinguo(bona_beatum_faciunt_ipsam_scilicet_bonam_voluntatem, sensus(quantum_ad_bonam_voluntatem_quae_est_debita_dispositio), sensus(quantum_ad_habere_quae_vult_quod_est_per_aliud_quam_actum_voluntatis))).

st_cite(beatitudo_hominis_in_pace_consistit, 'Dicit enim Augustinus, XIX de Civ. Dei, quod beatitudo hominis in pace consistit', 'For Augustine says ..., that man''s happiness consists in peace').
st_cite(pax_ad_voluntatem_pertinet, 'Sed pax ad voluntatem pertinet', 'But peace pertains to the will').
st_cite(beatitudo_est_summum_bonum_voluntatis, 'beatitudo est summum bonum', 'happiness is the supreme good').
st_cite(bonum_est_obiectum_voluntatis, 'Sed bonum est obiectum voluntatis', 'But good is the object of the will').
st_cite(implicitum_obiectum_voluntatis_in_operatione_voluntatis_consistit, '(implicitum:) Ergo beatitudo in operatione voluntatis consistit', '(implicit:) Therefore happiness consists in an operation of the will').
st_cite(primo_moventi_respondet_ultimus_finis_et_primum_movens_est_voluntas, 'primo moventi respondet ultimus finis ... Sed primum movens ad operandum est voluntas, quia movet alias vires', 'the last end corresponds to the first mover ... But the first mover in regard to operations is the will: because it moves the other powers').
st_cite(implicitum_finis_voluntatis_est_actus_voluntatis, '(implicitum:) Ergo beatitudo ad voluntatem pertinet', '(implicit:) Therefore happiness regards the will').
st_cite(beatitudo_est_nobilissima_operatio_hominis, 'si beatitudo est aliqua operatio, oportet quod sit nobilissima operatio hominis', 'if happiness be an operation, it must needs be man''s most excellent operation').
st_cite(nobilior_operatio_est_dilectio_dei_quam_cognitio, 'Sed nobilior operatio est dilectio Dei ... quam cognitio, quae est operatio intellectus', 'But the love of God ... is a more excellent operation than knowledge, which is an operation of the intellect').
st_cite(dilectio_dei_est_actus_voluntatis, 'dilectio Dei, quae est actus voluntatis', 'the love of God, which is an act of the will').
st_cite(beatus_est_qui_habet_omnia_quae_vult_et_nihil_vult_male, 'Augustinus dicit, in XIII de Trin., quod beatus est qui habet omnia quae vult, et nihil vult male', 'Augustine says ... that "happy is he who has whatever he desires, and desires nothing amiss."').
st_cite(bona_beatum_faciunt_ipsam_scilicet_bonam_voluntatem, 'propinquat beato qui bene vult quodcumque vult, bona enim beatum faciunt, quorum bonorum iam habet aliquid, ipsam scilicet bonam voluntatem', 'He is most happy who desires well, whatever he desires: for good things make a man happy, and such a man already possesses some good').
st_cite(vita_aeterna_est_ultimus_finis, 'Vita autem aeterna est ultimus finis, ut dictum est', 'Now eternal life is the last end, as stated above').
st_cite(haec_est_vita_aeterna_ut_cognoscant_te, 'dominus dicit, Ioan. XVII, haec est vita aeterna, ut cognoscant te, Deum verum unum', 'Our Lord said ...: "This is eternal life: that they may know Thee, the only true God."').
st_cite(cognitio_dei_est_actus_intellectus, 'Ergo beatitudo hominis in cognitione Dei consistit, quae est actus intellectus', 'Therefore man''s happiness consists in the knowledge of God, which is an act of the intellect').
st_cite(consecutio_finis_non_consistit_in_ipso_actu_voluntatis, 'Consecutio autem finis non consistit in ipso actu voluntatis. Voluntas enim fertur in finem et absentem, cum ipsum desiderat; et praesentem, cum in ipso requiescens delectatur', 'But the attainment of the end does not consist in the very act of the will. For the will is directed to the end, both absent, when it desires it; and present, when it is delighted by resting therein').
st_cite(beatitudo_est_consecutio_finis_ultimi, 'Manifestum est enim ex praemissis quod beatitudo est consecutio finis ultimi', 'For it is evident from what has been said ... that happiness is the attainment of the last end').
st_cite(consequimur_finem_intelligibilem_per_actum_intellectus, 'Nam a principio volumus consequi finem intelligibilem; consequimur autem ipsum per hoc quod fit praesens nobis per actum intellectus', 'For at first we desire to attain an intelligible end; we attain it, through its being made present to us by an act of the intellect').
st_cite(primum_obiectum_voluntatis_non_est_actus_eius, 'primum obiectum voluntatis non est actus eius sicut nec primum obiectum visus est visio, sed visibile', 'The will''s first object is not its act: just as neither is the first object of the sight, vision, but a visible thing').
st_cite(beatitudo_pertinet_ad_voluntatem_tanquam_primum_obiectum_eius, 'ex hoc ipso quod beatitudo pertinet ad voluntatem tanquam primum obiectum eius, sequitur quod non pertineat ad ipsam tanquam actus ipsius', 'from the very fact that happiness belongs to the will, as the will''s first object, it follows that it does not belong to it as its act').

%   ================================================================
%   a.5  Utrum beatitudo sit operatio intellectus speculativi, an
%        practici.

conclusio(st(i_ii, 3, 5), prop(a, beatitudo_hominis, operatio_magis_speculativi_quam_practici)).
conclusio(st(i_ii, 3, 5), prop(e, beatitudo_hominis, operatio_magis_practici_quam_speculativi)).

%   Obj 1: the end of every creature is likeness to God; man is more like
%   God by the practical intellect, the cause of things understood.
ratio(st(i_ii, 3, 5), obj(1),
      [ finis_ultimus_cuiuslibet_creaturae_consistit_in_assimilatione_ad_deum - prop(a, beatitudo_hominis, quo_homo_maxime_deo_assimilatur),
        homo_magis_assimilatur_deo_per_intellectum_practicum - prop(a, quo_homo_maxime_deo_assimilatur, operatio_magis_practici_quam_speculativi) ],
      prop(a, beatitudo_hominis, operatio_magis_practici_quam_speculativi)).
%   Obj 2: happiness is man's perfect good; the practical intellect is
%   ordained to the good rather than the speculative.
ratio(st(i_ii, 3, 5), obj(2),
      [ beatitudo_est_perfectum_hominis_bonum - prop(a, beatitudo_hominis, proprium_et_perfectum_bonum),
        intellectus_practicus_magis_ordinatur_ad_bonum_quam_speculativus - prop(a, proprium_et_perfectum_bonum, operatio_magis_practici_quam_speculativi) ],
      prop(a, beatitudo_hominis, operatio_magis_practici_quam_speculativi)).
%   Obj 3: happiness is a good of man himself; the practical intellect is
%   concerned with what belongs to man himself.
ratio(st(i_ii, 3, 5), obj(3),
      [ beatitudo_est_quoddam_bonum_ipsius_hominis - prop(a, beatitudo_hominis, bonum_ipsius_hominis),
        practicus_intellectus_occupatur_circa_ea_quae_sunt_ipsius_hominis - prop(a, bonum_ipsius_hominis, operatio_magis_practici_quam_speculativi) ],
      prop(a, beatitudo_hominis, operatio_magis_practici_quam_speculativi)).
%   Sed contra: contemplation is promised us as the end of all actions.
ratio(st(i_ii, 3, 5), sed_contra,
      [ contemplatio_promittitur_nobis_actionum_omnium_finis - prop(a, beatitudo_hominis, contemplatio),
        implicitum_contemplatio_est_operatio_intellectus_speculativi - prop(a, contemplatio, operatio_magis_speculativi_quam_practici) ],
      prop(a, beatitudo_hominis, operatio_magis_speculativi_quam_practici)).
%   First: happiness is man's best operation, that of his best power
%   about its best object, the divine good, which is the object of the
%   speculative intellect: the contemplation of divine things.
ratio(st(i_ii, 3, 5), respondeo,
      [ si_beatitudo_est_operatio_oportet_quod_sit_optima_operatio_hominis - prop(a, beatitudo_hominis, optima_operatio_hominis),
        optima_operatio_est_contemplatio_divinorum - prop(a, optima_operatio_hominis, contemplatio_divinorum),
        bonum_divinum_non_est_obiectum_practici_intellectus_sed_speculativi - prop(a, contemplatio_divinorum, operatio_magis_speculativi_quam_practici) ],
      prop(a, beatitudo_hominis, operatio_magis_speculativi_quam_practici)).
%   Second: the act of the practical intellect is sought for the sake of
%   action, not for its own sake, as the last end is.
ratio(st(i_ii, 3, 5), respondeo(2),
      [ actus_intellectus_practici_non_quaeritur_propter_seipsum - prop(a, operatio_magis_practici_quam_speculativi, quaesitum_propter_aliud),
        implicitum_ultimus_finis_non_quaeritur_propter_aliud - prop(e, beatitudo_hominis, quaesitum_propter_aliud) ],
      prop(e, beatitudo_hominis, operatio_magis_practici_quam_speculativi)).
%   Third: in the active life other animals too share with man; by
%   happiness man is made like to God and the angels.
ratio(st(i_ii, 3, 5), respondeo(3),
      [ in_vita_activa_etiam_alia_animalia_cum_homine_communicant - prop(a, operatio_magis_practici_quam_speculativi, communis_nobis_et_brutis),
        per_beatitudinem_homo_superioribus_assimilatur - prop(e, beatitudo_hominis, communis_nobis_et_brutis) ],
      prop(e, beatitudo_hominis, operatio_magis_practici_quam_speculativi)).

%   Ad 1: the practical intellect's likeness to God is one of
%   proportion; the speculative intellect's, of union and information,
%   a much greater likeness.
solutio(st(i_ii, 3, 5), 1, distinguo(homo_magis_assimilatur_deo_per_intellectum_practicum, sensus(assimilatio_secundum_proportionalitatem), sensus(assimilatio_secundum_unionem_vel_informationem))).
%   Ad 2: the practical intellect is ordained to a good outside itself;
%   the speculative has its good, the contemplation of truth, within it.
solutio(st(i_ii, 3, 5), 2, distinguo(intellectus_practicus_magis_ordinatur_ad_bonum_quam_speculativus, sensus(ad_bonum_quod_est_extra_ipsum), sensus(quasi_habeat_bonum_perfectum_in_seipso))).
%   Ad 3: the argument would hold if man were his own last end; but his
%   last end is an outward good, God, reached by the speculative
%   intellect.
solutio(st(i_ii, 3, 5), 3, distinguo(practicus_intellectus_occupatur_circa_ea_quae_sunt_ipsius_hominis, sensus(de_bono_hominis_in_ordinatione_actuum_et_passionum_eius), sensus(de_bono_hominis_quod_est_bonum_extrinsecum_scilicet_deus))).

st_cite(finis_ultimus_cuiuslibet_creaturae_consistit_in_assimilatione_ad_deum, 'Finis enim ultimus cuiuslibet creaturae consistit in assimilatione ad Deum', 'For the end of every creature consists in becoming like God').
st_cite(homo_magis_assimilatur_deo_per_intellectum_practicum, 'Sed homo magis assimilatur Deo per intellectum practicum, qui est causa rerum intellectarum, quam per intellectum speculativum, cuius scientia accipitur a rebus', 'But man is like God, by his practical intellect, which is the cause of things understood, rather than by his speculative intellect, which derives its knowledge from things').
st_cite(beatitudo_est_perfectum_hominis_bonum, 'beatitudo est perfectum hominis bonum', 'happiness is man''s perfect good').
st_cite(intellectus_practicus_magis_ordinatur_ad_bonum_quam_speculativus, 'Sed intellectus practicus magis ordinatur ad bonum quam speculativus, qui ordinatur ad verum', 'But the practical intellect is ordained to the good rather than the speculative intellect, which is ordained to the true').
st_cite(beatitudo_est_quoddam_bonum_ipsius_hominis, 'beatitudo est quoddam bonum ipsius hominis', 'happiness is a good of man himself').
st_cite(practicus_intellectus_occupatur_circa_ea_quae_sunt_ipsius_hominis, 'practicus autem intellectus occupatur circa ea quae sunt ipsius hominis, scilicet circa operationes et passiones eius', 'whereas the practical intellect is concerned with things belonging to man himself, viz. his operations and passions').
st_cite(contemplatio_promittitur_nobis_actionum_omnium_finis, 'Augustinus dicit, in I de Trin., quod contemplatio promittitur nobis, actionum omnium finis, atque aeterna perfectio gaudiorum', 'Augustine says ... that "contemplation is promised us, as being the goal of all our actions, and the everlasting perfection of our joys."').
st_cite(implicitum_contemplatio_est_operatio_intellectus_speculativi, '(implicitum:) contemplatio est operatio intellectus speculativi', '(implicit:) contemplation is an operation of the speculative intellect').
st_cite(si_beatitudo_est_operatio_oportet_quod_sit_optima_operatio_hominis, 'si beatitudo hominis est operatio, oportet quod sit optima operatio hominis', 'if man''s happiness is an operation, it must needs be man''s highest operation').
st_cite(optima_operatio_est_contemplatio_divinorum, 'Optima autem operatio hominis est quae est optimae potentiae respectu optimi obiecti ... Unde in tali operatione, scilicet in contemplatione divinorum, maxime consistit beatitudo', 'Now man''s highest operation is that of his highest power in respect of its highest object ... Consequently happiness consists principally in such an operation, viz. in the contemplation of Divine things').
st_cite(bonum_divinum_non_est_obiectum_practici_intellectus_sed_speculativi, 'Optima autem potentia est intellectus, cuius optimum obiectum est bonum divinum, quod quidem non est obiectum practici intellectus, sed speculativi', 'and his highest power is the intellect, whose highest object is the Divine Good, which is the object, not of the practical but of the speculative intellect').
st_cite(actus_intellectus_practici_non_quaeritur_propter_seipsum, 'Actus autem intellectus practici non quaeritur propter seipsum, sed propter actionem', 'But the act of the practical intellect is not sought for its own sake but for the sake of action').
st_cite(implicitum_ultimus_finis_non_quaeritur_propter_aliud, '(implicitum:) contemplatio maxime quaeritur propter seipsam ... Unde manifestum est quod ultimus finis non potest consistere in vita activa', '(implicit:) contemplation is sought principally for its own sake ... Consequently it is evident that the last end cannot consist in the active life').
st_cite(in_vita_activa_etiam_alia_animalia_cum_homine_communicant, 'Sed in his quae pertinent ad vitam activam, etiam alia animalia cum homine aliqualiter communicant, licet imperfectae', 'But in things pertaining to the active life, other animals also have something in common with man, although imperfectly').
st_cite(per_beatitudinem_homo_superioribus_assimilatur, 'in vita contemplativa homo communicat cum superioribus, scilicet cum Deo et Angelis, quibus per beatitudinem assimilatur', 'in the contemplative life man has something in common with things above him, viz. with God and the angels, to whom he is made like by happiness').

%   ================================================================
%   a.6  Utrum beatitudo hominis consistat in consideratione
%        speculativarum scientiarum.

conclusio(st(i_ii, 3, 6), prop(e, consideratio_scientiarum_speculativarum, in_quo_consistit_ultima_beatitudo)).

%   Obj 1: happiness is an operation according to perfect virtue; the
%   speculative virtues all belong to the consideration of the
%   speculative sciences.
ratio(st(i_ii, 3, 6), obj(1),
      [ felicitas_est_operatio_secundum_perfectam_virtutem_speculativam - prop(a, operatio_secundum_virtutes_speculativas, in_quo_consistit_ultima_beatitudo),
        virtutes_speculativae_pertinent_ad_considerationem_scientiarum_speculativarum - prop(a, consideratio_scientiarum_speculativarum, operatio_secundum_virtutes_speculativas) ],
      prop(a, consideratio_scientiarum_speculativarum, in_quo_consistit_ultima_beatitudo)).
%   Obj 2: what all naturally desire for its own sake seems to be man's
%   last happiness; such is the consideration of the speculative
%   sciences.
ratio(st(i_ii, 3, 6), obj(2),
      [ illud_videtur_esse_ultima_beatitudo_quod_naturaliter_desideratur_propter_se - prop(a, naturaliter_desideratum_propter_se, in_quo_consistit_ultima_beatitudo),
        huiusmodi_est_consideratio_speculativarum_scientiarum - prop(a, consideratio_scientiarum_speculativarum, naturaliter_desideratum_propter_se) ],
      prop(a, consideratio_scientiarum_speculativarum, in_quo_consistit_ultima_beatitudo)).
%   Obj 3: happiness is man's last perfection; a thing is perfected by
%   being reduced to act; the human intellect is reduced to act by the
%   speculative sciences.
ratio(st(i_ii, 3, 6), obj(3),
      [ beatitudo_est_ultima_perfectio_et_unumquodque_perficitur_per_reductionem_in_actum - prop(a, reducens_intellectum_in_actum, in_quo_consistit_ultima_beatitudo),
        intellectus_humanus_reducitur_in_actum_per_considerationem_scientiarum - prop(a, consideratio_scientiarum_speculativarum, reducens_intellectum_in_actum) ],
      prop(a, consideratio_scientiarum_speculativarum, in_quo_consistit_ultima_beatitudo)).
%   Sed contra: let not the wise man glory in his wisdom, said of the
%   wisdom of the speculative sciences.
ratio(st(i_ii, 3, 6), sed_contra,
      [ non_glorietur_sapiens_in_sapientia_sua - prop(a, consideratio_scientiarum_speculativarum, in_quo_non_est_gloriandum),
        implicitum_in_eo_in_quo_non_est_gloriandum_non_consistit_beatitudo - prop(e, in_quo_non_est_gloriandum, in_quo_consistit_ultima_beatitudo) ],
      prop(e, consideratio_scientiarum_speculativarum, in_quo_consistit_ultima_beatitudo)).
%   The consideration of the speculative sciences, whose first
%   principles come from sense, goes no farther than the knowledge of
%   sensibles can lead; and man's last happiness cannot consist in the
%   knowledge of sensibles.
ratio(st(i_ii, 3, 6), respondeo,
      [ in_cognitione_sensibilium_non_potest_consistere_ultima_beatitudo - prop(e, non_extensum_ultra_cognitionem_sensibilium, in_quo_consistit_ultima_beatitudo),
        consideratio_scientiarum_speculativarum_non_potest_ultra_extendi_quam_sensibilium_cognitio - prop(a, consideratio_scientiarum_speculativarum, non_extensum_ultra_cognitionem_sensibilium) ],
      prop(e, consideratio_scientiarum_speculativarum, in_quo_consistit_ultima_beatitudo)).

%   Ad 1: the Philosopher speaks of the imperfect happiness of this
%   life.
solutio(st(i_ii, 3, 6), 1, distinguo(felicitas_est_operatio_secundum_perfectam_virtutem_speculativam, sensus(de_felicitate_imperfecta_huius_vitae), sensus(de_beatitudine_perfecta_et_ultima))).
%   Ad 2: not only perfect happiness is naturally desired, but any
%   likeness or participation of it.
solutio(st(i_ii, 3, 6), 2, distinguo(illud_videtur_esse_ultima_beatitudo_quod_naturaliter_desideratur_propter_se, sensus(de_eo_quod_desideratur_ut_ipsa_perfecta_beatitudo), sensus(de_eo_quod_desideratur_ut_similitudo_vel_participatio_beatitudinis))).
%   Ad 3: the intellect is reduced to act by them in a fashion, not to
%   its last and complete act.
solutio(st(i_ii, 3, 6), 3, distinguo(intellectus_humanus_reducitur_in_actum_per_considerationem_scientiarum, sensus(aliquo_modo_in_actum), sensus(in_actum_ultimum_et_completum))).

st_cite(felicitas_est_operatio_secundum_perfectam_virtutem_speculativam, 'Philosophus enim dicit, in libro Ethic., quod felicitas est operatio secundum perfectam virtutem. Et distinguens virtutes, non ponit speculativas nisi tres, scientiam, sapientiam et intellectum', 'For the Philosopher says ... that "happiness is an operation according to perfect virtue." And in distinguishing the virtues, he gives no more than three speculative virtues ...').
st_cite(virtutes_speculativae_pertinent_ad_considerationem_scientiarum_speculativarum, 'quae omnes pertinent ad considerationem scientiarum speculativarum', 'which all belong to the consideration of speculative sciences').
st_cite(illud_videtur_esse_ultima_beatitudo_quod_naturaliter_desideratur_propter_se, 'illud videtur esse ultima hominis beatitudo, quod naturaliter desideratur ab omnibus propter seipsum', 'that which all desire for its own sake, seems to be man''s final happiness').
st_cite(huiusmodi_est_consideratio_speculativarum_scientiarum, 'Sed huiusmodi est consideratio speculativarum scientiarum, quia, ut dicitur in I Metaphys., omnes homines natura scire desiderant', 'Now such is the consideration of speculative sciences; because, as stated in Metaph. i, 1, "all men naturally desire to know"').
st_cite(beatitudo_est_ultima_perfectio_et_unumquodque_perficitur_per_reductionem_in_actum, 'beatitudo est ultima hominis perfectio. Unumquodque autem perficitur secundum quod reducitur de potentia in actum', 'happiness is man''s final perfection. Now everything is perfected, according as it is reduced from potentiality to act').
st_cite(intellectus_humanus_reducitur_in_actum_per_considerationem_scientiarum, 'Intellectus autem humanus reducitur in actum per considerationem scientiarum speculativarum', 'But the human intellect is reduced to act by the consideration of speculative sciences').
st_cite(non_glorietur_sapiens_in_sapientia_sua, 'dicitur Ierem. IX, non glorietur sapiens in sapientia sua; et loquitur de sapientia speculativarum scientiarum', 'It is written ...: "Let not the wise man glory in his wisdom": and this is said in reference to speculative sciences').
st_cite(implicitum_in_eo_in_quo_non_est_gloriandum_non_consistit_beatitudo, '(implicitum:) Non ergo consistit in harum consideratione ultima hominis beatitudo', '(implicit:) Therefore man''s final happiness does not consist in the consideration of these').
st_cite(in_cognitione_sensibilium_non_potest_consistere_ultima_beatitudo, 'In cognitione autem sensibilium non potest consistere ultima hominis beatitudo, quae est ultima eius perfectio', 'Now man''s final happiness, which is his final perfection cannot consist in the knowledge of sensibles').
st_cite(consideratio_scientiarum_speculativarum_non_potest_ultra_extendi_quam_sensibilium_cognitio, 'Prima autem principia scientiarum speculativarum sunt per sensum accepta ... Unde tota consideratio scientiarum speculativarum non potest ultra extendi quam sensibilium cognitio ducere potest', 'Now the first principles of speculative sciences are received through the senses ... Wherefore the entire consideration of speculative sciences cannot extend farther than knowledge of sensibles can lead').

%   ================================================================
%   a.7  Utrum beatitudo hominis consistat in cognitione substantiarum
%        separatarum, idest Angelorum.

conclusio(st(i_ii, 3, 7), prop(e, contemplatio_angelorum, in_quo_consistit_ultima_beatitudo)).

%   Obj 1: to take part in the feasts of the angels is final happiness;
%   we take part in them by contemplating the angels.
ratio(st(i_ii, 3, 7), obj(1),
      [ interesse_festis_angelorum_est_finalis_beatitudo - prop(a, interesse_festis_angelorum, in_quo_consistit_ultima_beatitudo),
        festis_angelorum_interesse_possumus_per_eorum_contemplationem - prop(a, contemplatio_angelorum, interesse_festis_angelorum) ],
      prop(a, contemplatio_angelorum, in_quo_consistit_ultima_beatitudo)).
%   Obj 2: the last perfection of a thing is to be united to its
%   principle; the principle of human knowledge is from the angels.
ratio(st(i_ii, 3, 7), obj(2),
      [ ultima_perfectio_rei_est_ut_coniungatur_suo_principio - prop(a, contemplatio_principii_cognitionis_humanae, in_quo_consistit_ultima_beatitudo),
        principium_cognitionis_humanae_est_ab_ipsis_angelis - prop(a, contemplatio_angelorum, contemplatio_principii_cognitionis_humanae) ],
      prop(a, contemplatio_angelorum, in_quo_consistit_ultima_beatitudo)).
%   Obj 3: a nature is perfect when joined to a higher nature; the angels
%   are above the human intellect.
ratio(st(i_ii, 3, 7), obj(3),
      [ unaquaeque_natura_perfecta_est_quando_coniungitur_superiori_naturae - prop(a, contemplatio_naturae_superioris, in_quo_consistit_ultima_beatitudo),
        supra_intellectum_humanum_sunt_angeli - prop(a, contemplatio_angelorum, contemplatio_naturae_superioris) ],
      prop(a, contemplatio_angelorum, in_quo_consistit_ultima_beatitudo)).
%   Sed contra: let him that glories glory in knowing Me; so man's last
%   glory or happiness consists only in the knowledge of God.
ratio(st(i_ii, 3, 7), sed_contra,
      [ in_hoc_glorietur_qui_gloriatur_scire_et_nosse_me - prop(a, in_quo_consistit_ultima_beatitudo, cognitio_dei),
        implicitum_contemplatio_angelorum_non_est_cognitio_dei - prop(e, contemplatio_angelorum, cognitio_dei) ],
      prop(e, contemplatio_angelorum, in_quo_consistit_ultima_beatitudo)).
%   The contemplation of what has participated truth does not perfect
%   the intellect with its last perfection; angels, having participated
%   being, have participated truth; perfect happiness is in what
%   perfects the intellect by its essence.
ratio(st(i_ii, 3, 7), respondeo,
      [ quidquid_habet_veritatem_participatam_contemplatum_non_facit_intellectum_perfectum - prop(e, contemplatio_rei_habentis_veritatem_participatam, perficiens_intellectum_ultima_perfectione),
        angeli_habent_esse_participatum_ergo_veritatem_participatam - prop(a, contemplatio_angelorum, contemplatio_rei_habentis_veritatem_participatam),
        perfecta_beatitudo_consistit_in_eo_quod_est_per_essentiam_perfectio_intellectus - prop(a, in_quo_consistit_ultima_beatitudo, perficiens_intellectum_ultima_perfectione) ],
      prop(e, contemplatio_angelorum, in_quo_consistit_ultima_beatitudo)).

%   Ad 1: we shall take part in the feasts of the angels by contemplating
%   not only the angels but, together with them, God.
solutio(st(i_ii, 3, 7), 1, distinguo(festis_angelorum_interesse_possumus_per_eorum_contemplationem, sensus(si_simul_cum_angelis_deum_contemplemur), sensus(de_sola_contemplatione_angelorum))).
%   Ad 2: God is the first principle of the soul's creation and
%   enlightenment; the angel enlightens as a minister.
solutio(st(i_ii, 3, 7), 2, distinguo(principium_cognitionis_humanae_est_ab_ipsis_angelis, sensus(tanquam_a_ministris_illuminantibus), sensus(tanquam_a_primo_principio_creationis_et_illuminationis_animae))).
%   Ad 3: the lower nature reaches the higher by the degree of the
%   participating power, or as the object is attained by the power.
solutio(st(i_ii, 3, 7), 3, distinguo(unaquaeque_natura_perfecta_est_quando_coniungitur_superiori_naturae, sensus(secundum_gradum_potentiae_participantis), sensus(sicut_obiectum_attingitur_a_potentia))).

st_cite(interesse_festis_angelorum_est_finalis_beatitudo, 'Dicit enim Gregorius, in quadam homilia, nihil prodest interesse festis hominum, si non contingat interesse festis Angelorum; per quod finalem beatitudinem designat', 'For Gregory says in a homily ...: "It avails nothing to take part in the feasts of men, if we fail to take part in the feasts of angels"; by which he means final happiness').
st_cite(festis_angelorum_interesse_possumus_per_eorum_contemplationem, 'Sed festis Angelorum interesse possumus per eorum contemplationem', 'But we can take part in the feasts of the angels by contemplating them').
st_cite(ultima_perfectio_rei_est_ut_coniungatur_suo_principio, 'ultima perfectio uniuscuiusque rei est ut coniungatur suo principio', 'the final perfection of each thing is for it to be united to its principle').
st_cite(principium_cognitionis_humanae_est_ab_ipsis_angelis, 'Sed principium cognitionis humanae est ab ipsis Angelis, per quos homines illuminantur, ut dicit Dionysius', 'But the beginning of human knowledge is from the angels, by whom men are enlightened, as Dionysius says').
st_cite(unaquaeque_natura_perfecta_est_quando_coniungitur_superiori_naturae, 'unaquaeque natura perfecta est, quando coniungitur superiori naturae', 'each nature is perfect, when united to a higher nature').
st_cite(supra_intellectum_humanum_sunt_angeli, 'Sed supra intellectum humanum, ordine naturae, sunt Angeli', 'But above the human intellect, in the natural order, are the angels').
st_cite(in_hoc_glorietur_qui_gloriatur_scire_et_nosse_me, 'dicitur Ierem. IX, in hoc glorietur qui gloriatur, scire et nosse me. Ergo ultima hominis gloria, vel beatitudo, non consistit nisi in cognitione Dei', 'It is written ...: "Let him that glorieth, glory in this, that he understandeth and knoweth Me." Therefore man''s final glory or happiness consists only in the knowledge of God').
st_cite(implicitum_contemplatio_angelorum_non_est_cognitio_dei, '(implicitum:) contemplatio Angelorum non est cognitio Dei', '(implicit:) the contemplation of the angels is not the knowledge of God').
st_cite(quidquid_habet_veritatem_participatam_contemplatum_non_facit_intellectum_perfectum, 'Proprium autem obiectum intellectus est verum. Quidquid ergo habet veritatem participatam, contemplatum non facit intellectum perfectum ultima perfectione', 'Now the proper object of the intellect is the true. Therefore the contemplation of whatever has participated truth, does not perfect the intellect with its final perfection').
st_cite(angeli_habent_esse_participatum_ergo_veritatem_participatam, 'quaecumque sunt entia per participationem, sunt vera per participationem. Angeli autem habent esse participatum', 'whatever are beings by participation, are true by participation. Now angels have being by participation').
st_cite(perfecta_beatitudo_consistit_in_eo_quod_est_per_essentiam_perfectio_intellectus, 'perfecta hominis beatitudo non consistit in eo quod est perfectio intellectus secundum alicuius participationem, sed in eo quod est per essentiam tale', 'man''s perfect happiness consists not in that which perfects the intellect by some participation, but in that which is so by its essence').

%   ================================================================
%   a.8  Utrum beatitudo hominis sit in visione divinae essentiae.

conclusio(st(i_ii, 3, 8), prop(a, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae)).

%   Obj 1: by the highest of his intellect man is united to God as to one
%   wholly unknown; what is seen in its essence is not wholly unknown.
ratio(st(i_ii, 3, 8), obj(1),
      [ homo_deo_coniungitur_sicut_omnino_ignoto - prop(a, in_quo_consistit_ultima_beatitudo, coniunctio_deo_sicut_omnino_ignoto),
        id_quod_videtur_per_essentiam_non_est_omnino_ignotum - prop(e, visio_divinae_essentiae, coniunctio_deo_sicut_omnino_ignoto) ],
      prop(e, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae)).
%   Obj 2: the higher nature has the higher perfection; to see His
%   essence is the perfection proper to the divine intellect.
ratio(st(i_ii, 3, 8), obj(2),
      [ haec_est_perfectio_divini_intellectus_propria_ut_suam_essentiam_videat - prop(a, visio_divinae_essentiae, perfectio_propria_divini_intellectus),
        altioris_naturae_altior_est_perfectio - prop(e, perfectio_propria_divini_intellectus, in_quo_consistit_ultima_beatitudo) ],
      prop(e, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae)).
%   Sed contra: when He shall appear we shall be like Him, and shall see
%   Him as He is.
ratio(st(i_ii, 3, 8), sed_contra,
      [ videbimus_eum_sicuti_ipse_est - prop(a, promissum_cum_deus_apparuerit, visio_divinae_essentiae),
        implicitum_ultima_beatitudo_est_quod_promittitur_cum_deus_apparuerit - prop(a, in_quo_consistit_ultima_beatitudo, promissum_cum_deus_apparuerit) ],
      prop(a, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae)).
%   Man is not perfectly happy while something remains for him to desire;
%   knowing a created effect and only that God is, there remains the
%   natural desire to know of the cause what it is; so perfect happiness
%   needs the intellect to reach the very essence of the first cause.
ratio(st(i_ii, 3, 8), respondeo,
      [ homo_non_est_perfecte_beatus_quandiu_restat_aliquid_desiderandum - prop(a, in_quo_consistit_ultima_beatitudo, quo_nihil_restat_desiderandum),
        ad_perfectam_beatitudinem_requiritur_quod_intellectus_pertingat_ad_essentiam_primae_causae - prop(a, quo_nihil_restat_desiderandum, visio_divinae_essentiae) ],
      prop(a, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae)).

%   Ad 1: Dionysius speaks of the knowledge of wayfarers.
solutio(st(i_ii, 3, 8), 1, distinguo(homo_deo_coniungitur_sicut_omnino_ignoto, sensus(de_cognitione_eorum_qui_sunt_in_via), sensus(de_cognitione_beatorum_in_patria))).
%   Ad 2: the end as the thing desired is the same for the higher and
%   the lower nature; as its attainment it differs: God's happiness,
%   comprehending His essence, is higher than that of man or angel who
%   sees it without comprehending.
solutio(st(i_ii, 3, 8), 2, distinguo(haec_est_perfectio_divini_intellectus_propria_ut_suam_essentiam_videat, sensus(quantum_ad_comprehensionem_divinae_essentiae), sensus(quantum_ad_rem_ipsam_visam_quae_est_idem_finis_omnium))).

st_cite(homo_deo_coniungitur_sicut_omnino_ignoto, 'Dicit enim Dionysius, in I cap. Myst. Theol., quod per id quod est supremum intellectus, homo Deo coniungitur sicut omnino ignoto', 'For Dionysius says ... that by that which is highest in his intellect, man is united to God as to something altogether unknown').
st_cite(id_quod_videtur_per_essentiam_non_est_omnino_ignotum, 'Sed id quod videtur per essentiam, non est omnino ignotum', 'But that which is seen in its essence is not altogether unknown').
st_cite(haec_est_perfectio_divini_intellectus_propria_ut_suam_essentiam_videat, 'Sed haec est perfectio divini intellectus propria, ut suam essentiam videat', 'But to see His own Essence is the perfection proper to the Divine intellect').
st_cite(altioris_naturae_altior_est_perfectio, 'altioris naturae altior est perfectio ... Ergo ultima perfectio intellectus humani ad hoc non pertingit, sed infra subsistit', 'the higher the perfection belongs to the higher nature ... Therefore the final perfection of the human intellect does not reach to this, but consists in something less').
st_cite(videbimus_eum_sicuti_ipse_est, 'dicitur I Ioan. III, cum apparuerit, similes ei erimus, et videbimus eum sicuti ipse est', 'It is written ...: "When He shall appear, we shall be like to Him; and ... we shall see Him as He is."').
st_cite(implicitum_ultima_beatitudo_est_quod_promittitur_cum_deus_apparuerit, '(implicitum:) cum apparuerit, similes ei erimus', '(implicit:) When He shall appear, we shall be like to Him').
st_cite(homo_non_est_perfecte_beatus_quandiu_restat_aliquid_desiderandum, 'homo non est perfecte beatus, quandiu restat sibi aliquid desiderandum et quaerendum', 'man is not perfectly happy, so long as something remains for him to desire and seek').
st_cite(ad_perfectam_beatitudinem_requiritur_quod_intellectus_pertingat_ad_essentiam_primae_causae, 'Si igitur intellectus humanus, cognoscens essentiam alicuius effectus creati, non cognoscat de Deo nisi an est ... remanet ei adhuc naturale desiderium inquirendi causam ... Ad perfectam igitur beatitudinem requiritur quod intellectus pertingat ad ipsam essentiam primae causae', 'If therefore the human intellect, knowing the essence of some created effect, knows no more of God than "that He is" ... there remains in it the natural desire to seek the cause ... Consequently, for perfect happiness the intellect needs to reach the very Essence of the First Cause').
