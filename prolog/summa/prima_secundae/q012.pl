/*  summa/prima_secundae/q012.pl -- I-II q.12, intention.

    De intentione: intention is properly an act of the will (a.1); it is
    not always of the last end (a.2); one can intend several things at
    once (a.3); the intention of the end and the willing of the means,
    taken as the will is borne to the means for the sake of the end, are
    one movement in subject (a.4); irrational animals do not intend the
    end properly, but only as moved to it by natural instinct (a.5).
    Texts are in summa/data/prima_secundae/q012.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum intentio sit actus intellectus, vel voluntatis.

conclusio(st(i_ii, 12, 1), prop(a, intentio, actus_voluntatis_in_genere)).

%   Obj 1: the eye, which signifies intention, signifies the apprehensive
%   power.
ratio(st(i_ii, 12, 1), obj(1),
      [ per_oculum_significatur_intentio - prop(a, intentio, significatum_per_oculum),
        oculus_significat_apprehensivam_potentiam - prop(e, significatum_per_oculum, actus_voluntatis_in_genere) ],
      prop(e, intentio, actus_voluntatis_in_genere)).
%   Obj 2: intention is called a light; and light pertains to knowledge.
ratio(st(i_ii, 12, 1), obj(2),
      [ intentio_lumen_vocatur_a_domino - prop(a, intentio, lumen_dictum),
        lumen_ad_cognitionem_pertinet - prop(e, lumen_dictum, actus_voluntatis_in_genere) ],
      prop(e, intentio, actus_voluntatis_in_genere)).
%   Obj 3: intention designates an ordering to the end; and to order
%   belongs to reason.
ratio(st(i_ii, 12, 1), obj(3),
      [ intentio_designat_ordinationem_quandam_in_finem - prop(a, intentio, ordinatio_in_finem),
        ordinare_est_rationis - prop(e, ordinatio_in_finem, actus_voluntatis_in_genere) ],
      prop(e, intentio, actus_voluntatis_in_genere)).
%   Obj 4: an act of the will is volition or enjoyment of the end, or
%   choice of the means; and intention differs from these.
ratio(st(i_ii, 12, 1), obj(4),
      [ actus_voluntatis_respectu_finis_vocatur_voluntas_seu_fruitio_respectu_eorum_quae_sunt_ad_finem_electio - prop(a, actus_voluntatis_in_genere, voluntas_vel_fruitio_vel_electio),
        a_quibus_differt_intentio - prop(e, intentio, voluntas_vel_fruitio_vel_electio) ],
      prop(e, intentio, actus_voluntatis_in_genere)).
%   Sed contra: Augustine, the intention of the will unites the body seen
%   to the sight.
ratio(st(i_ii, 12, 1), sed_contra,
      [ voluntatis_intentio_copulat_corpus_visum_visui - prop(a, intentio, actus_voluntatis_in_genere) ],
      prop(a, intentio, actus_voluntatis_in_genere)).
%   Intention belongs first and principally to what moves to the end; and
%   the will moves all the other powers of the soul to the end.
ratio(st(i_ii, 12, 1), respondeo,
      [ intentio_primo_et_principaliter_pertinet_ad_id_quod_movet_ad_finem - prop(a, intentio, actus_moventis_omnes_vires_ad_finem),
        voluntas_movet_omnes_alias_vires_animae_ad_finem - prop(a, actus_moventis_omnes_vires_ad_finem, actus_voluntatis_in_genere) ],
      prop(a, intentio, actus_voluntatis_in_genere)).
%   Ad 4: intention is an act of the will regarding the end as the term
%   to which something is ordained, neither volition nor enjoyment.
ratio(st(i_ii, 12, 1), ad(4),
      [ intentio_est_actus_voluntatis_respectu_finis - prop(a, intentio, actus_voluntatis_in_genere),
        tertio_modo_consideratur_finis_ut_terminus_et_sic_intentio_respicit_finem - prop(e, intentio, voluntas_vel_fruitio_vel_electio) ],
      prop(o, actus_voluntatis_in_genere, voluntas_vel_fruitio_vel_electio)).

%   Ad 1: intention is called the eye metaphorically, because it
%   presupposes knowledge, not because it is knowledge.
solutio(st(i_ii, 12, 1), 1, distinguo(oculus_significat_apprehensivam_potentiam, sensus(de_oculo_proprie_dicto), sensus(de_oculo_metaphorice_dicto))).
%   Ad 2: intention is called a light because it is manifest to the one
%   intending.
solutio(st(i_ii, 12, 1), 2, distinguo(lumen_ad_cognitionem_pertinet, sensus(de_lumine_quod_pertinet_ad_cognitionem), sensus(de_lumine_dicto_quia_manifestum_intendenti))).
%   Ad 3: the will does not order, but tends to something according to
%   the order of reason.
solutio(st(i_ii, 12, 1), 3, distinguo(ordinare_est_rationis, sensus(de_ipso_ordinare_quod_est_rationis), sensus(de_tendere_secundum_ordinem_rationis))).
%   Ad 4: the will regards the end in three ways: absolutely (volition),
%   as resting in it (enjoyment), as the term of what is ordained to it
%   (intention).
solutio(st(i_ii, 12, 1), 4, nego(actus_voluntatis_respectu_finis_vocatur_voluntas_seu_fruitio_respectu_eorum_quae_sunt_ad_finem_electio)).

st_cite(per_oculum_significatur_intentio, 'Dicitur enim Matth. VI, si oculus tuus fuerit simplex, totum corpus tuum lucidum erit, ubi per oculum significatur intentio, ut dicit Augustinus in libro de Serm. Dom. in Mont.', 'For it is written (Mt. 6:22): "If thy eye be single, thy whole body shall be lightsome": where, according to Augustine (De Serm. Dom. in Monte ii, 13) the eye signifies intention').
st_cite(oculus_significat_apprehensivam_potentiam, 'Sed oculus, cum sit instrumentum visus, significat apprehensivam potentiam', 'But since the eye is the organ of sight, it signifies the apprehensive power').
st_cite(intentio_lumen_vocatur_a_domino, 'Praeterea, ibidem Augustinus dicit quod intentio lumen vocatur a domino', 'Further, Augustine says (De Serm. Dom. in Monte ii, 13) that Our Lord spoke of intention as a light').
st_cite(lumen_ad_cognitionem_pertinet, 'Sed lumen ad cognitionem pertinet', 'But light pertains to knowledge').
st_cite(intentio_designat_ordinationem_quandam_in_finem, 'Praeterea, intentio designat ordinationem quandam in finem', 'Further, intention implies a kind of ordaining to an end').
st_cite(ordinare_est_rationis, 'Sed ordinare est rationis', 'But to ordain is an act of reason').
st_cite(actus_voluntatis_respectu_finis_vocatur_voluntas_seu_fruitio_respectu_eorum_quae_sunt_ad_finem_electio, 'Praeterea, actus voluntatis non est nisi vel finis, vel eorum quae sunt ad finem. Sed actus voluntatis respectu finis, vocatur voluntas seu fruitio, respectu autem eorum quae sunt ad finem, est electio', 'Further, an act of the will is either of the end or of the means. But the act of the will in respect of the end is called volition, or enjoyment; with regard to the means, it is choice').
st_cite(a_quibus_differt_intentio, 'a quibus differt intentio', 'from which intention is distinct').
st_cite(voluntatis_intentio_copulat_corpus_visum_visui, 'Sed contra est quod Augustinus dicit, in XI de Trin., quod voluntatis intentio copulat corpus visum visui, et similiter speciem in memoria existentem ad aciem animi interius cogitantis', 'Augustine says (De Trin. xi, 4,8,9) that "the intention of the will unites the sight to the object seen; and the images retained in the memory, to the penetrating gaze of the soul''s inner thought."').
st_cite(intentio_primo_et_principaliter_pertinet_ad_id_quod_movet_ad_finem, 'Unde intentio primo et principaliter pertinet ad id quod movet ad finem', 'Consequently intention belongs first and principally to that which moves to the end').
st_cite(voluntas_movet_omnes_alias_vires_animae_ad_finem, 'Voluntas autem movet omnes alias vires animae ad finem, ut supra habitum est', 'Now the will moves all the other powers of the soul to the end').
st_cite(intentio_est_actus_voluntatis_respectu_finis, 'Ad quartum dicendum quod intentio est actus voluntatis respectu finis', 'Intention is an act of the will in regard to the end').
st_cite(tertio_modo_consideratur_finis_ut_terminus_et_sic_intentio_respicit_finem, 'Tertio modo consideratur finis secundum quod est terminus alicuius quod in ipsum ordinatur, et sic intentio respicit finem', 'Thirdly, it considers the end as the term towards which something is ordained; and thus "intention" regards the end').

%   ================================================================
%   a.2  Utrum intentio sit tantum ultimi finis.

conclusio(st(i_ii, 12, 2), prop(e, intentio, semper_respiciens_ultimum_finem)).

%   Obj 1: "the intention of the heart is a cry to God"; and God is the
%   last end of the human heart.
ratio(st(i_ii, 12, 2), obj(1),
      [ clamor_ad_deum_est_intentio_cordis - prop(a, intentio, clamor_ad_deum),
        deus_est_ultimus_finis_humani_cordis - prop(a, clamor_ad_deum, semper_respiciens_ultimum_finem) ],
      prop(a, intentio, semper_respiciens_ultimum_finem)).
%   Obj 2: intention regards the end as a term; and a term is something
%   last.
ratio(st(i_ii, 12, 2), obj(2),
      [ intentio_respicit_finem_secundum_quod_est_terminus - prop(a, intentio, respiciens_finem_ut_terminum),
        terminus_habet_rationem_ultimi - prop(a, respiciens_finem_ut_terminum, semper_respiciens_ultimum_finem) ],
      prop(a, intentio, semper_respiciens_ultimum_finem)).
%   Obj 3: as intention regards the end, so does enjoyment; and
%   enjoyment is always of the last end.
ratio(st(i_ii, 12, 2), obj(3),
      [ sicut_intentio_respicit_finem_ita_et_fruitio_ergo_et_intentio_est_ultimi_finis - if(prop(a, fruitio, semper_respiciens_ultimum_finem), prop(a, intentio, semper_respiciens_ultimum_finem)),
        fruitio_semper_est_ultimi_finis - prop(a, fruitio, semper_respiciens_ultimum_finem) ],
      prop(a, intentio, semper_respiciens_ultimum_finem)).
%   Sed contra: the last end of human wills is one, happiness; if
%   intention were only of the last end, men would not have different
%   intentions, which is false.
ratio(st(i_ii, 12, 2), sed_contra,
      [ si_intentio_esset_tantum_ultimi_finis_non_essent_diversae_hominum_intentiones - if(prop(a, intentio, semper_respiciens_ultimum_finem), prop(a, intentio, non_diversum_in_hominibus)),
        quod_patet_esse_falsum_diversae_sunt_hominum_intentiones - prop(e, intentio, non_diversum_in_hominibus) ],
      prop(e, intentio, semper_respiciens_ultimum_finem)).
%   A term of movement is either the last, or a midway point, the term of
%   one part; and intention can be of both.
ratio(st(i_ii, 12, 2), respondeo,
      [ et_utriusque_potest_esse_intentio - prop(a, intentio, respiciens_etiam_terminum_non_ultimum),
        implicitum_quod_potest_respicere_terminum_non_ultimum_non_semper_respicit_ultimum_finem - prop(e, respiciens_etiam_terminum_non_ultimum, semper_respiciens_ultimum_finem) ],
      prop(e, intentio, semper_respiciens_ultimum_finem)).
%   Ad 3: enjoyment implies rest in the end, intention movement towards
%   it.
ratio(st(i_ii, 12, 2), ad(3),
      [ intentio_importat_motum_in_finem_non_autem_quietem - prop(a, intentio, importans_motum_in_finem_non_quietem) ],
      prop(a, intentio, importans_motum_in_finem_non_quietem)).

%   Ad 1: it is called a cry to God because He knows it, or because in
%   prayer we direct it to God, not because God is always its object.
solutio(st(i_ii, 12, 2), 1, distinguo(clamor_ad_deum_est_intentio_cordis, sensus(quia_deus_est_intentionis_cognitor), sensus(quasi_deus_sit_semper_obiectum_intentionis))).
%   Ad 2: a term is last, not always in respect of the whole, but
%   sometimes in respect of a part.
solutio(st(i_ii, 12, 2), 2, distinguo(terminus_habet_rationem_ultimi, sensus(ultimi_respectu_alicuius_partis), sensus(ultimi_respectu_totius))).
%   Ad 3: the comparison fails: enjoyment implies rest in the end, which
%   belongs to the last end alone, intention movement towards it.  The
%   step from enjoyment to intention is denied.
solutio(st(i_ii, 12, 2), 3, nego(sicut_intentio_respicit_finem_ita_et_fruitio_ergo_et_intentio_est_ultimi_finis)).

st_cite(clamor_ad_deum_est_intentio_cordis, 'Dicitur enim in libro sententiarum prosperi, clamor ad Deum est intentio cordis', 'For it is said in the book of Prosper''s Sentences (Sent. 100): "The intention of the heart is a cry to God."').
st_cite(deus_est_ultimus_finis_humani_cordis, 'Sed Deus est ultimus finis humani cordis', 'But God is the last end of the human heart').
st_cite(intentio_respicit_finem_secundum_quod_est_terminus, 'Praeterea, intentio respicit finem secundum quod est terminus, ut dictum est', 'Further, intention regards the end as the terminus').
st_cite(terminus_habet_rationem_ultimi, 'Sed terminus habet rationem ultimi', 'But a terminus is something last').
st_cite(sicut_intentio_respicit_finem_ita_et_fruitio_ergo_et_intentio_est_ultimi_finis, 'Praeterea, sicut intentio respicit finem, ita et fruitio ... Ergo et intentio', 'Further, just as intention regards the end, so does enjoyment ... Therefore intention is too').
st_cite(fruitio_semper_est_ultimi_finis, 'Sed fruitio semper est ultimi finis', 'But enjoyment is always of the last end').
st_cite(si_intentio_esset_tantum_ultimi_finis_non_essent_diversae_hominum_intentiones, 'Sed contra, ultimus finis humanarum voluntatum est unus, scilicet beatitudo, ut supra dictum est. Si igitur intentio esset tantum ultimi finis, non essent diversae hominum intentiones', 'There is but one last end of human wills, viz. Happiness ... If, therefore, intentions were only of the last end, men would not have different intentions').
st_cite(quod_patet_esse_falsum_diversae_sunt_hominum_intentiones, 'Quod patet esse falsum', 'which is evidently false').
st_cite(et_utriusque_potest_esse_intentio, 'Sicut in motu quo itur de a in c per b, c est terminus ultimus, b autem est terminus, sed non ultimus. Et utriusque potest esse intentio', 'Thus in the movement from A to C through B, C is the last terminus, while B is a terminus, but not the last. And intention can be both').
st_cite(implicitum_quod_potest_respicere_terminum_non_ultimum_non_semper_respicit_ultimum_finem, '(implicitum:) quod potest respicere terminum non ultimum, non semper respicit ultimum finem', '(implicit:) what can regard a term that is not the last does not always regard the last end').
st_cite(intentio_importat_motum_in_finem_non_autem_quietem, 'Sed intentio importat motum in finem, non autem quietem', 'But intention implies movement towards an end, not rest').

%   ================================================================
%   a.3  Utrum aliquis possit simul duo intendere.

conclusio(st(i_ii, 12, 3), prop(a, homo, potens_simul_plura_intendere)).

%   Obj 1: Augustine, man cannot intend God and bodily advantage at once;
%   so, by parity, nor any other two things.
ratio(st(i_ii, 12, 3), obj(1),
      [ non_potest_homo_simul_intendere_deum_et_commodum_corporale - prop(a, homo, non_potens_simul_intendere_deum_et_commodum),
        implicitum_pari_ratione_neque_aliqua_alia_duo - if(prop(a, homo, non_potens_simul_intendere_deum_et_commodum), prop(e, homo, potens_simul_plura_intendere)) ],
      prop(e, homo, potens_simul_plura_intendere)).
%   Obj 2: intention names a movement of the will to a term; and one
%   movement cannot have several terms on one side.
ratio(st(i_ii, 12, 3), obj(2),
      [ intentio_nominat_motum_voluntatis_ad_terminum - prop(a, intentio, motus_voluntatis_ad_terminum),
        unius_motus_non_possunt_esse_plures_termini_ex_una_parte - prop(a, motus_voluntatis_ad_terminum, non_habens_plures_terminos),
        implicitum_si_intentio_non_habet_plures_terminos_homo_non_potest_simul_plura_intendere - if(prop(a, intentio, non_habens_plures_terminos), prop(e, homo, potens_simul_plura_intendere)) ],
      prop(e, homo, potens_simul_plura_intendere)).
%   Obj 3: intention presupposes an act of the intellect; and one cannot
%   understand several things at once.
ratio(st(i_ii, 12, 3), obj(3),
      [ intentio_praesupponit_actum_rationis_sive_intellectus - if(prop(a, intellectus, non_potens_simul_plura_intelligere), prop(e, homo, potens_simul_plura_intendere)),
        non_contingit_simul_plura_intelligere - prop(a, intellectus, non_potens_simul_plura_intelligere) ],
      prop(e, homo, potens_simul_plura_intendere)).
%   Sed contra: art imitates nature, and nature intends two uses from one
%   instrument, as the tongue for taste and speech.
ratio(st(i_ii, 12, 3), sed_contra,
      [ ars_imitatur_naturam - if(prop(a, natura, intendens_ex_uno_instrumento_duas_utilitates), prop(a, homo, potens_simul_plura_intendere)),
        natura_ex_uno_instrumento_intendit_duas_utilitates - prop(a, natura, intendens_ex_uno_instrumento_duas_utilitates) ],
      prop(a, homo, potens_simul_plura_intendere)).
%   Of two things ordered to each other: a man intends at once the
%   proximate and the last end.
ratio(st(i_ii, 12, 3), respondeo(1),
      [ simul_intendit_aliquis_et_finem_proximum_et_ultimum - prop(a, homo, intendens_simul_finem_proximum_et_ultimum),
        implicitum_qui_intendit_simul_finem_proximum_et_ultimum_potest_simul_plura_intendere - prop(a, intendens_simul_finem_proximum_et_ultimum, potens_simul_plura_intendere) ],
      prop(a, homo, potens_simul_plura_intendere)).
%   Of two things not ordered to each other: a man prefers one thing to
%   another because it avails for more.
ratio(st(i_ii, 12, 3), respondeo(2),
      [ potest_aliquid_praeeligi_alteri_ex_hoc_quod_ad_plura_valet - prop(a, homo, praeeligens_aliquid_quia_ad_plura_valet),
        et_sic_manifeste_homo_simul_plura_intendit - prop(a, praeeligens_aliquid_quia_ad_plura_valet, potens_simul_plura_intendere) ],
      prop(a, homo, potens_simul_plura_intendere)).
%   Ad 1: one man cannot have several last ends.
ratio(st(i_ii, 12, 3), ad(1),
      [ non_possunt_esse_plures_fines_ultimi_unius_hominis - prop(a, homo, non_potens_habere_plures_fines_ultimos) ],
      prop(a, homo, non_potens_habere_plures_fines_ultimos)).

%   Ad 1: Augustine means that man cannot intend God and temporal
%   advantage as two last ends; the parity does not hold of other things.
solutio(st(i_ii, 12, 3), 1, nego(implicitum_pari_ratione_neque_aliqua_alia_duo)).
%   Ad 2: one movement can have several terms on one side if one is
%   ordered to the other, and what is many in reality can be one term of
%   intention as one in reason.
solutio(st(i_ii, 12, 3), 2, distinguo(unius_motus_non_possunt_esse_plures_termini_ex_una_parte, sensus(de_terminis_non_ordinatis_neque_unis_secundum_rationem), sensus(de_terminis_ordinatis_vel_unis_secundum_rationem))).
%   Ad 3: several things can be understood at once in so far as they are
%   in some way one.
solutio(st(i_ii, 12, 3), 3, distinguo(non_contingit_simul_plura_intelligere, sensus(de_pluribus_ut_plura), sensus(de_pluribus_inquantum_sunt_aliquo_modo_unum))).

st_cite(non_potest_homo_simul_intendere_deum_et_commodum_corporale, 'Dicit enim Augustinus, in libro de Serm. Dom. in monte, quod non potest homo simul intendere Deum et commodum corporale', 'For Augustine says (De Serm. Dom. in Monte ii, 14,16,17) that man''s intention cannot be directed at the same time to God and to bodily benefits').
st_cite(implicitum_pari_ratione_neque_aliqua_alia_duo, '(implicitum:) si homo non potest simul intendere Deum et commodum corporale, pari ratione neque aliqua alia duo', '(implicit:) if man cannot intend at once God and bodily benefits, for the same reason neither any other two things').
st_cite(intentio_nominat_motum_voluntatis_ad_terminum, 'Praeterea, intentio nominat motum voluntatis ad terminum', 'Further, intention designates a movement of the will towards a terminus').
st_cite(unius_motus_non_possunt_esse_plures_termini_ex_una_parte, 'Sed unius motus non possunt esse plures termini ex una parte', 'Now there cannot be several termini in the same direction of one movement').
st_cite(implicitum_si_intentio_non_habet_plures_terminos_homo_non_potest_simul_plura_intendere, '(implicitum:) si intentio non potest habere plures terminos, homo non potest simul multa intendere', '(implicit:) if intention cannot have several termini, a man cannot intend several things at the same time').
st_cite(intentio_praesupponit_actum_rationis_sive_intellectus, 'Praeterea, intentio praesupponit actum rationis sive intellectus', 'Further, intention presupposes an act of reason or of the intellect').
st_cite(non_contingit_simul_plura_intelligere, 'Sed non contingit simul plura intelligere, secundum philosophum', 'But "it is not possible to understand several things at the same time," according to the Philosopher (Topic. ii, 10)').
st_cite(ars_imitatur_naturam, 'Sed contra, ars imitatur naturam', 'Art imitates nature').
st_cite(natura_ex_uno_instrumento_intendit_duas_utilitates, 'Sed natura ex uno instrumento intendit duas utilitates, sicut lingua ordinatur et ad gustum et ad locutionem, ut dicitur in II de anima', 'Now nature intends two purposes by means of one instrument: thus "the tongue is for the purpose of taste and speech" (De Anima ii, 8)').
st_cite(simul_intendit_aliquis_et_finem_proximum_et_ultimum, 'Simul autem intendit aliquis et finem proximum, et ultimum; sicut confectionem medicinae, et sanitatem', 'Now a man intends at the same time, both the proximate and the last end; as the mixing of a medicine and the giving of health').
st_cite(implicitum_qui_intendit_simul_finem_proximum_et_ultimum_potest_simul_plura_intendere, '(implicitum:) qui simul intendit finem proximum et ultimum, potest simul plura intendere', '(implicit:) one who intends at once the proximate and the last end can intend several things at once').
st_cite(potest_aliquid_praeeligi_alteri_ex_hoc_quod_ad_plura_valet, 'unde potest aliquid praeeligi alteri, ex hoc quod ad plura valet', 'wherefore one thing can be chosen in preference to another, because of the greater number of purposes for which it is available').
st_cite(et_sic_manifeste_homo_simul_plura_intendit, 'Et sic manifeste homo simul plura intendit', 'so that evidently a man can intend several things at the same time').
st_cite(non_possunt_esse_plures_fines_ultimi_unius_hominis, 'quia, ut supra ostensum est, non possunt esse plures fines ultimi unius hominis', 'since ... one man cannot have several last ends').

%   ================================================================
%   a.4  Utrum sit unus et idem motus intentio finis, et voluntas eius
%   quod est ad finem.

conclusio(st(i_ii, 12, 4), prop(a, motus_intentionis_et_voluntatis_medii, unus_motus_subiecto)).

%   Obj 1: Augustine, the will to see the window and the will to see the
%   passers-by through it are different.
ratio(st(i_ii, 12, 4), obj(1),
      [ hoc_pertinet_ad_intentionem_quod_velim_videre_transeuntes - prop(a, motus_intentionis_et_voluntatis_medii, similis_voluntati_videndi_fenestram_et_transeuntes),
        altera_est_voluntas_per_fenestram_videndi_transeuntes - prop(e, similis_voluntati_videndi_fenestram_et_transeuntes, unus_motus_subiecto) ],
      prop(e, motus_intentionis_et_voluntatis_medii, unus_motus_subiecto)).
%   Obj 2: acts are distinguished by their objects; and the end and the
%   means are diverse objects.
ratio(st(i_ii, 12, 4), obj(2),
      [ finis_et_id_quod_est_ad_finem_sunt_diversa_obiecta - prop(a, motus_intentionis_et_voluntatis_medii, actus_circa_diversa_obiecta),
        actus_distinguuntur_secundum_obiecta - prop(e, actus_circa_diversa_obiecta, unus_motus_subiecto) ],
      prop(e, motus_intentionis_et_voluntatis_medii, unus_motus_subiecto)).
%   Obj 3: the willing of the means is choice; and choice and intention
%   are not the same.
ratio(st(i_ii, 12, 4), obj(3),
      [ voluntas_eius_quod_est_ad_finem_dicitur_electio - prop(a, motus_intentionis_et_voluntatis_medii, comprehendens_electionem_et_intentionem),
        non_est_idem_electio_et_intentio - prop(e, comprehendens_electionem_et_intentionem, unus_motus_subiecto) ],
      prop(e, motus_intentionis_et_voluntatis_medii, unus_motus_subiecto)).
%   Sed contra: the means is to the end as the middle to the term; and in
%   natural things it is the same movement that passes through the
%   middle to the term.
ratio(st(i_ii, 12, 4), sed_contra,
      [ id_quod_est_ad_finem_se_habet_ad_finem_ut_medium_ad_terminum - prop(a, motus_intentionis_et_voluntatis_medii, motus_per_medium_ad_terminum),
        idem_motus_est_qui_per_medium_transit_ad_terminum - prop(a, motus_per_medium_ad_terminum, unus_motus_subiecto) ],
      prop(a, motus_intentionis_et_voluntatis_medii, unus_motus_subiecto)).
%   The end is the reason for willing the means; and the same act bears
%   on the object and on the reason of the object.
ratio(st(i_ii, 12, 4), respondeo,
      [ finis_ratio_est_volendi_ea_quae_sunt_ad_finem - prop(a, motus_intentionis_et_voluntatis_medii, actus_cadens_super_obiectum_et_rationem_obiecti),
        idem_actus_cadit_super_obiectum_et_super_rationem_obiecti - prop(a, actus_cadens_super_obiectum_et_rationem_obiecti, unus_motus_subiecto) ],
      prop(a, motus_intentionis_et_voluntatis_medii, unus_motus_subiecto)).

%   Ad 1: Augustine speaks of the will borne to each absolutely.
solutio(st(i_ii, 12, 4), 1, distinguo(altera_est_voluntas_per_fenestram_videndi_transeuntes, sensus(secundum_quod_voluntas_in_utrumque_absolute_fertur), sensus(secundum_quod_voluntas_fertur_in_medium_propter_finem))).
%   Ad 2: the end as a thing is another object than the means; as the
%   reason for willing the means it is one and the same object.
solutio(st(i_ii, 12, 4), 2, distinguo(finis_et_id_quod_est_ad_finem_sunt_diversa_obiecta, sensus(finis_inquantum_est_res_quaedam), sensus(finis_inquantum_est_ratio_volendi_medium))).
%   Ad 3: a movement one in subject can differ in reason by its
%   beginning and end, as ascent and descent.
solutio(st(i_ii, 12, 4), 3, distinguo(non_est_idem_electio_et_intentio, sensus(quantum_ad_differentiam_rationis), sensus(quantum_ad_unitatem_subiecti))).

st_cite(hoc_pertinet_ad_intentionem_quod_velim_videre_transeuntes, 'Sed hoc pertinet ad intentionem, quod velim videre transeuntes per fenestram, hoc autem ad voluntatem eius quod est ad finem, quod velim videre fenestram', 'But that I should will to see the passersby, through the window, belongs to intention; whereas that I will to see the window, belongs to the volition of the means').
st_cite(altera_est_voluntas_per_fenestram_videndi_transeuntes, 'Dicit enim Augustinus, in XI de Trin., quod voluntas videndi fenestram, finem habet fenestrae visionem; et altera est voluntas per fenestram videndi transeuntes', 'For Augustine says (De Trin. xi, 6) that "the will to see the window, has for its end the seeing of the window; and is another act from the will to see, through the window, the passersby."').
st_cite(finis_et_id_quod_est_ad_finem_sunt_diversa_obiecta, 'Sed finis, et id quod est ad finem, sunt diversa obiecta', 'But the end and the means are distinct objects').
st_cite(actus_distinguuntur_secundum_obiecta, 'Praeterea, actus distinguuntur secundum obiecta', 'Further, acts are distinct according to their objects').
st_cite(voluntas_eius_quod_est_ad_finem_dicitur_electio, 'Praeterea, voluntas eius quod est ad finem, dicitur electio', 'Further, the willing of the means is called choice').
st_cite(non_est_idem_electio_et_intentio, 'Sed non est idem electio et intentio', 'But choice and intention are not the same').
st_cite(id_quod_est_ad_finem_se_habet_ad_finem_ut_medium_ad_terminum, 'Sed contra, id quod est ad finem, se habet ad finem ut medium ad terminum', 'The means in relation to the end, are as the mid-space to the terminus').
st_cite(idem_motus_est_qui_per_medium_transit_ad_terminum, 'Sed idem motus est qui per medium transit ad terminum, in rebus naturalibus', 'Now it is all the same movement that passes through the mid-space to the terminus, in natural things').
st_cite(finis_ratio_est_volendi_ea_quae_sunt_ad_finem, 'Cuius ratio est quia finis ratio est volendi ea quae sunt ad finem', 'And this is because the end is the reason for willing the means').
st_cite(idem_actus_cadit_super_obiectum_et_super_rationem_obiecti, 'Idem autem actus cadit super obiectum, et super rationem obiecti, sicut eadem visio est coloris et luminis', 'Now the object, and that by reason of which it is an object, come under the same act; thus it is the same act of sight that perceives color and light').

%   ================================================================
%   a.5  Utrum intendere finem conveniat brutis animalibus.

conclusio(st(i_ii, 12, 5), prop(e, animal_brutum, intendens_finem_proprie)).
conclusio(st(i_ii, 12, 5), prop(a, animal_brutum, intendens_finem_ut_motum_ab_alio)).

%   Obj 1: nature intends the end even in things lacking knowledge, which
%   are further from rational nature than the sensitive nature of
%   brutes; much more then do brutes intend the end.
ratio(st(i_ii, 12, 5), obj(1),
      [ natura_in_his_quae_cognitione_carent_magis_distat_a_rationali_natura - if(prop(a, res_cognitione_carens, intendens_finem), prop(a, animal_brutum, intendens_finem_proprie)),
        natura_intendit_finem_etiam_in_his_quae_cognitione_carent - prop(a, res_cognitione_carens, intendens_finem) ],
      prop(a, animal_brutum, intendens_finem_proprie)).
%   Obj 2: as intention is of the end, so is enjoyment; and enjoyment
%   belongs to brutes.
ratio(st(i_ii, 12, 5), obj(2),
      [ sicut_intentio_est_finis_ita_et_fruitio_ergo_et_intentio_convenit_brutis - if(prop(a, animal_brutum, capax_fruitionis), prop(a, animal_brutum, intendens_finem_proprie)),
        fruitio_convenit_brutis_animalibus - prop(a, animal_brutum, capax_fruitionis) ],
      prop(a, animal_brutum, intendens_finem_proprie)).
%   Obj 3: to intend the end belongs to what acts for an end; and brutes
%   act for an end.
ratio(st(i_ii, 12, 5), obj(3),
      [ eius_est_intendere_finem_cuius_est_agere_propter_finem - prop(a, agens_propter_finem, intendens_finem_proprie),
        bruta_animalia_agunt_propter_finem - prop(a, animal_brutum, agens_propter_finem) ],
      prop(a, animal_brutum, intendens_finem_proprie)).
%   Sed contra: intention of the end implies an ordering, which is of
%   reason; and brutes lack reason.
ratio(st(i_ii, 12, 5), sed_contra,
      [ intentio_finis_importat_ordinationem_alicuius_in_finem_quod_est_rationis - prop(a, intendens_finem_proprie, habens_rationem),
        bruta_animalia_non_habent_rationem - prop(e, animal_brutum, habens_rationem) ],
      prop(e, animal_brutum, intendens_finem_proprie)).
%   As what is moved to the end by another is said to intend it, so
%   brutes intend the end, being moved by natural instinct.
ratio(st(i_ii, 12, 5), respondeo(1),
      [ bruta_animalia_moventur_instinctu_naturali_ad_aliquid - prop(a, animal_brutum, motum_instinctu_naturali),
        sic_dicitur_intendere_finem_id_quod_movetur_ad_finem_ab_alio - prop(a, motum_instinctu_naturali, intendens_finem_ut_motum_ab_alio) ],
      prop(a, animal_brutum, intendens_finem_ut_motum_ab_alio)).
%   To intend properly and principally belongs to the mover, as ordering
%   a movement to the end, which is of reason alone.
ratio(st(i_ii, 12, 5), respondeo(2),
      [ intendere_finem_proprie_est_moventis_quod_est_rationis_tantum - prop(a, intendens_finem_proprie, habens_rationem),
        bruta_animalia_non_habent_rationem - prop(e, animal_brutum, habens_rationem) ],
      prop(e, animal_brutum, intendens_finem_proprie)).
%   Ad 1: the argument holds of intending as being moved to the end.
ratio(st(i_ii, 12, 5), ad(1),
      [ ratio_illa_procedit_secundum_quod_intendere_est_eius_quod_movetur_ad_finem - prop(a, animal_brutum, intendens_finem_ut_motum_ab_alio) ],
      prop(a, animal_brutum, intendens_finem_ut_motum_ab_alio)).
%   Ad 2: enjoyment implies no ordering of one thing to another, but
%   absolute rest in the end.
ratio(st(i_ii, 12, 5), ad(2),
      [ fruitio_non_importat_ordinationem_alicuius_in_aliquid - prop(e, fruitio, importans_ordinationem_alicuius_in_aliquid) ],
      prop(e, fruitio, importans_ordinationem_alicuius_in_aliquid)).

%   Ad 1: the argument holds of intending as being moved to the end, not
%   of intending properly.
solutio(st(i_ii, 12, 5), 1, nego(natura_in_his_quae_cognitione_carent_magis_distat_a_rationali_natura)).
%   Ad 2: the comparison fails: enjoyment implies no ordering of one
%   thing to another, as intention does, but rest in the end.  The words
%   "as intention is of the end, so is enjoyment" are granted; the step
%   from enjoyment to intention is denied.
solutio(st(i_ii, 12, 5), 2, nego(sicut_intentio_est_finis_ita_et_fruitio_ergo_et_intentio_convenit_brutis)).
%   Ad 3: brutes act for an end as moved by another, desiring the end by
%   natural instinct, not as considering that they can gain it by their
%   movement.
solutio(st(i_ii, 12, 5), 3, distinguo(bruta_animalia_agunt_propter_finem, sensus(quasi_ab_alio_mota_instinctu_naturali), sensus(quasi_considerantia_quod_per_motum_consequi_possunt_finem))).

st_cite(natura_in_his_quae_cognitione_carent_magis_distat_a_rationali_natura, 'Natura enim in his quae cognitione carent, magis distat a rationali natura, quam natura sensitiva, quae est in animalibus brutis', 'For in things void of reason nature stands further apart from the rational nature, than does the sensitive nature in irrational animals').
st_cite(natura_intendit_finem_etiam_in_his_quae_cognitione_carent, 'Sed natura intendit finem etiam in his quae cognitione carent, ut probatur in II Physic.', 'But nature intends the end even in things void of reason, as is proved in Phys. ii, 8').
st_cite(sicut_intentio_est_finis_ita_et_fruitio_ergo_et_intentio_convenit_brutis, 'Praeterea, sicut intentio est finis, ita et fruitio ... Ergo et intentio', 'Further, just as intention is of the end, so is enjoyment ... Therefore intention is too').
st_cite(fruitio_convenit_brutis_animalibus, 'Sed fruitio convenit brutis animalibus, ut dictum est', 'But enjoyment is in irrational animals').
st_cite(eius_est_intendere_finem_cuius_est_agere_propter_finem, 'Praeterea, eius est intendere finem, cuius est agere propter finem, cum intendere nihil sit nisi in aliud tendere', 'Further, to intend an end belongs to one who acts for an end; since to intend is nothing else than to tend to something').
st_cite(bruta_animalia_agunt_propter_finem, 'Sed bruta animalia agunt propter finem, movetur enim animal vel ad cibum quaerendum, vel ad aliquid huiusmodi', 'But irrational animals act for an end; for an animal is moved either to seek food, or to do something of the kind').
st_cite(intentio_finis_importat_ordinationem_alicuius_in_finem_quod_est_rationis, 'Sed contra, intentio finis importat ordinationem alicuius in finem quod est rationis', 'Intention of an end implies ordaining something to an end: which belongs to reason').
st_cite(bruta_animalia_non_habent_rationem, 'Cum igitur bruta animalia non habeant rationem', 'Since therefore irrational animals are void of reason').
st_cite(bruta_animalia_moventur_instinctu_naturali_ad_aliquid, 'Et hoc modo etiam bruta animalia intendunt finem, inquantum moventur instinctu naturali ad aliquid', 'And in this way, irrational animals intend an end, inasmuch as they are moved to something by natural instinct').
st_cite(sic_dicitur_intendere_finem_id_quod_movetur_ad_finem_ab_alio, 'Secundum quidem igitur quod dicitur intendere finem id quod movetur ad finem ab alio, sic natura dicitur intendere finem, quasi mota ad suum finem a Deo, sicut sagitta a sagittante', 'According, therefore, as that which is moved to an end by another is said to intend the end, thus nature is said to intend an end, as being moved to its end by God, as the arrow is moved by the archer').
st_cite(intendere_finem_proprie_est_moventis_quod_est_rationis_tantum, 'Alio modo intendere finem est moventis, prout scilicet ordinat motum alicuius, vel sui vel alterius, in finem. Quod est rationis tantum', 'The other way of intending an end belongs to the mover; according as he ordains the movement of something, either his own or another''s, to an end. This belongs to reason alone').
st_cite(fruitio_non_importat_ordinationem_alicuius_in_aliquid, 'Ad secundum dicendum quod fruitio non importat ordinationem alicuius in aliquid, sicut intentio; sed absolutam quietem in fine', 'Enjoyment does not imply the ordaining of one thing to another, as intention does, but absolute repose in the end').
st_cite(ratio_illa_procedit_secundum_quod_intendere_est_eius_quod_movetur_ad_finem, 'Ad primum ergo dicendum quod ratio illa procedit secundum quod intendere est eius quod movetur ad finem', 'This argument takes intention in the sense of being moved to an end').
