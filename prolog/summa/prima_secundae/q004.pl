/*  summa/prima_secundae/q004.pl -- I-II q.4, the things required for
    happiness.

    De his quae ad beatitudinem exiguntur: delight is required, as
    concomitant (a.1), though vision ranks before it (a.2); comprehension
    (a.3) and rectitude of the will (a.4) are required; the soul can be
    happy without the body, on which perfect happiness does not depend
    (a.5), though a good disposition of the body is required (a.6);
    external goods are not required for perfect happiness (a.7), nor the
    fellowship of friends, which the happiness of this life needs (a.8).
    Texts are in summa/data/prima_secundae/q004.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum delectatio requiratur ad beatitudinem.

conclusio(st(i_ii, 4, 1), prop(a, delectatio, requisitum_ad_beatitudinem)).

%   Obj 1: vision is the whole reward of faith, and the reward of virtue
%   is happiness; so nothing but vision is required.
ratio(st(i_ii, 4, 1), obj(1),
      [ visio_est_tota_merces_fidei - prop(a, requisitum_ad_beatitudinem, contentum_in_mercede_virtutis),
        implicitum_delectatio_non_continetur_in_visione - prop(e, delectatio, contentum_in_mercede_virtutis) ],
      prop(e, delectatio, requisitum_ad_beatitudinem)).
%   Obj 2: happiness is the most self-sufficient good, and its essence is
%   in the vision of God; if delight were required, the vision would
%   need something else.
ratio(st(i_ii, 4, 1), obj(2),
      [ si_delectatio_requireretur_visio_egeret_aliquo_alio - if(prop(a, delectatio, requisitum_ad_beatitudinem), prop(a, visio_divinae_essentiae, indigens_alio)),
        beatitudo_est_per_se_sufficientissimum_bonum - prop(e, visio_divinae_essentiae, indigens_alio) ],
      prop(e, delectatio, requisitum_ad_beatitudinem)).
%   Obj 3: the operation of happiness must be unhindered; delight hinders
%   the action of the intellect.
ratio(st(i_ii, 4, 1), obj(3),
      [ operationem_beatitudinis_oportet_esse_non_impeditam - prop(e, impediens_actionem_intellectus, requisitum_ad_beatitudinem),
        delectatio_impedit_actionem_intellectus - prop(a, delectatio, impediens_actionem_intellectus) ],
      prop(e, delectatio, requisitum_ad_beatitudinem)).
%   Sed contra: happiness is joy in truth.
ratio(st(i_ii, 4, 1), sed_contra,
      [ beatitudo_est_gaudium_de_veritate - prop(a, delectatio, pertinens_ad_rationem_beatitudinis),
        implicitum_quod_pertinet_ad_rationem_beatitudinis_requiritur - prop(a, pertinens_ad_rationem_beatitudinis, requisitum_ad_beatitudinem) ],
      prop(a, delectatio, requisitum_ad_beatitudinem)).
%   Delight is required as concomitant: it is caused by the appetite's
%   rest in the good attained, and happiness is the attainment of the
%   sovereign good.
ratio(st(i_ii, 4, 1), respondeo,
      [ delectatio_causatur_ex_hoc_quod_appetitus_requiescit_in_bono_adepto - prop(a, delectatio, concomitans_adeptionem_summi_boni),
        non_potest_esse_beatitudo_sine_delectatione_concomitante - prop(a, concomitans_adeptionem_summi_boni, requisitum_ad_beatitudinem) ],
      prop(a, delectatio, requisitum_ad_beatitudinem)).
%   Ad 1: when a reward is given, the will of him who deserves it rests,
%   which is to delight; so delight is included in the notion of reward.
ratio(st(i_ii, 4, 1), ad(1),
      [ ex_hoc_quod_merces_redditur_voluntas_merentis_requiescit - prop(a, delectatio, requies_voluntatis_merentis),
        in_ratione_mercedis_redditae_delectatio_includitur - prop(a, requies_voluntatis_merentis, contentum_in_mercede_virtutis) ],
      prop(a, delectatio, contentum_in_mercede_virtutis)).
%   Ad 2: the very vision of God causes delight, so he who sees God
%   cannot need delight.
ratio(st(i_ii, 4, 1), ad(2),
      [ ex_ipsa_visione_dei_causatur_delectatio - prop(a, delectatio, causatum_ex_visione_dei),
        ille_qui_deum_videt_delectatione_indigere_non_potest - prop(e, causatum_ex_visione_dei, quo_indiget_videns_deum) ],
      prop(e, delectatio, quo_indiget_videns_deum)).

solutio(st(i_ii, 4, 1), 1, nego(implicitum_delectatio_non_continetur_in_visione)).
solutio(st(i_ii, 4, 1), 2, nego(si_delectatio_requireretur_visio_egeret_aliquo_alio)).
%   Ad 3: delight attendant on the operation of the intellect strengthens
%   it; extraneous delight hinders it.
solutio(st(i_ii, 4, 1), 3, distinguo(delectatio_impedit_actionem_intellectus, sensus(de_delectatione_extranea), sensus(de_delectatione_concomitante_operationem_intellectus))).

st_cite(visio_est_tota_merces_fidei, 'Dicit enim Augustinus, in I de Trin., quod visio est tota merces fidei. Sed id quod est praemium vel merces virtutis, est beatitudo', 'For Augustine says ... that "vision is the entire reward of faith." But the prize or reward of virtue is happiness').
st_cite(implicitum_delectatio_non_continetur_in_visione, '(implicitum:) Ergo nihil aliud requiritur ad beatitudinem nisi sola visio', '(implicit:) Therefore nothing besides vision is required for happiness').
st_cite(si_delectatio_requireretur_visio_egeret_aliquo_alio, 'Quod autem eget aliquo alio, non est per se sufficiens. Cum igitur essentia beatitudinis in visione Dei consistat', 'But that which needs something else is not self-sufficient. Since then the essence of happiness consists in seeing God').
st_cite(beatitudo_est_per_se_sufficientissimum_bonum, 'beatitudo est per se sufficientissimum bonum, ut philosophus dicit I Ethic.', 'happiness is "the most self-sufficient of all goods," as the Philosopher declares').
st_cite(operationem_beatitudinis_oportet_esse_non_impeditam, 'operationem felicitatis seu beatitudinis oportet esse non impeditam', 'the "operation of bliss or happiness should be unhindered"').
st_cite(delectatio_impedit_actionem_intellectus, 'Sed delectatio impedit actionem intellectus corrumpit enim aestimationem prudentiae', 'But delight hinders the operation of the intellect: since it destroys the estimate of prudence').
st_cite(beatitudo_est_gaudium_de_veritate, 'Augustinus dicit, X Confess., quod beatitudo est gaudium de veritate', 'Augustine says ... that happiness is "joy in truth."').
st_cite(implicitum_quod_pertinet_ad_rationem_beatitudinis_requiritur, '(implicitum:) quod pertinet ad rationem beatitudinis requiritur ad beatitudinem', '(implicit:) what belongs to the notion of happiness is required for happiness').
st_cite(delectatio_causatur_ex_hoc_quod_appetitus_requiescit_in_bono_adepto, 'Delectatio enim causatur ex hoc quod appetitus requiescit in bono adepto', 'For it is caused by the appetite being at rest in the good attained').
st_cite(non_potest_esse_beatitudo_sine_delectatione_concomitante, 'Quarto modo, sicut aliquid concomitans ... Unde, cum beatitudo nihil aliud sit quam adeptio summi boni, non potest esse beatitudo sine delectatione concomitante', 'Fourthly, as something attendant on it ... Wherefore, since happiness is nothing else but the attainment of the Sovereign Good, it cannot be without concomitant delight').
st_cite(ex_hoc_quod_merces_redditur_voluntas_merentis_requiescit, 'ex hoc ipso quod merces alicui redditur, voluntas merentis requiescit, quod est delectari', 'From the very fact that a reward is given to anyone, the will of him who deserves it is at rest, and in this consists delight').
st_cite(in_ratione_mercedis_redditae_delectatio_includitur, 'Unde in ipsa ratione mercedis redditae delectatio includitur', 'Consequently, delight is included in the very notion of reward').
st_cite(ex_ipsa_visione_dei_causatur_delectatio, 'ex ipsa visione Dei causatur delectatio', 'The very sight of God causes delight').
st_cite(ille_qui_deum_videt_delectatione_indigere_non_potest, 'Unde ille qui Deum videt, delectatione indigere non potest', 'Consequently, he who sees God cannot need delight').

%   ================================================================
%   a.2  Utrum in beatitudine sit principalius visio quam delectatio.

conclusio(st(i_ii, 4, 2), prop(a, visio, potius_delectatione)).
conclusio(st(i_ii, 4, 2), prop(e, delectatio, potius_visione)).

%   Obj 1: delight is the perfection of operation; and perfection ranks
%   before what it perfects.
ratio(st(i_ii, 4, 2), obj(1),
      [ delectatio_est_perfectio_operationis - prop(a, delectatio, perfectio_visionis),
        perfectio_est_potior_perfectibili - prop(a, perfectio_visionis, potius_visione) ],
      prop(a, delectatio, potius_visione)).
%   Obj 2: that for which a thing is desirable is more desirable; and
%   operations are desired for their delight.
ratio(st(i_ii, 4, 2), obj(2),
      [ illud_propter_quod_aliquid_est_appetibile_est_potius - prop(a, propter_quod_operatio_appetitur, potius_visione),
        operationes_appetuntur_propter_delectationem_ipsarum - prop(a, delectatio, propter_quod_operatio_appetitur) ],
      prop(a, delectatio, potius_visione)).
%   Obj 3: vision answers to faith, delight to charity; and charity is
%   greater than faith.
ratio(st(i_ii, 4, 2), obj(3),
      [ delectatio_sive_fruitio_respondet_caritati - prop(a, delectatio, respondens_caritati),
        caritas_est_maior_fide - prop(a, respondens_caritati, potius_visione) ],
      prop(a, delectatio, potius_visione)).
%   Sed contra: the cause ranks before its effect; and vision is the
%   cause of delight.
ratio(st(i_ii, 4, 2), sed_contra,
      [ causa_est_potior_effectu_quam_delectatio - prop(a, causa_delectationis, potius_delectatione),
        visio_est_causa_delectationis - prop(a, visio, causa_delectationis) ],
      prop(a, visio, potius_delectatione)).
%   Delight is a certain repose of the will, which rests in an operation
%   because the operation is its good; so the operation in which the will
%   rests ranks before its resting.
ratio(st(i_ii, 4, 2), respondeo,
      [ operatio_intellectus_quae_est_visio - prop(a, visio, operatio_in_qua_quietatur_voluntas),
        principalius_bonum_est_ipsa_operatio_in_qua_quietatur_voluntas - prop(a, operatio_in_qua_quietatur_voluntas, potius_delectatione) ],
      prop(a, visio, potius_delectatione)).
%   The will does not seek the good for the sake of its repose, or the
%   act of the will would be the end.
ratio(st(i_ii, 4, 2), respondeo(2),
      [ delectatio_consistit_in_quadam_quietatione_voluntatis - prop(a, delectatio, quietatio_voluntatis),
        nec_voluntas_quaerit_bonum_propter_quietationem - prop(e, quietatio_voluntatis, potius_visione) ],
      prop(e, delectatio, potius_visione)).

%   Ad 1: delight perfects operation as vigour perfects youth, as a
%   perfection attendant on vision, not one making vision perfect in its
%   species.
solutio(st(i_ii, 4, 2), 1, distinguo(delectatio_est_perfectio_operationis, sensus(perfectio_concomitans_sicut_decor_iuventutem), sensus(perfectio_faciens_visionem_esse_in_sua_specie_perfectam))).
%   Ad 2: by the sensitive appetite operations are sought for delight; by
%   the intellectual appetite the good is intended rather than delight,
%   and the divine intellect joined delights to operations for the sake
%   of the operations.
solutio(st(i_ii, 4, 2), 2, distinguo(operationes_appetuntur_propter_delectationem_ipsarum, sensus(secundum_appetitum_sensitivum_qui_est_in_animalibus), sensus(secundum_ordinem_appetitus_intellectivi))).
%   Ad 3: charity does not seek the good for delight; delight follows;
%   what answers to charity as its end is vision.
solutio(st(i_ii, 4, 2), 3, distinguo(delectatio_sive_fruitio_respondet_caritati, sensus(ut_consequens_caritatem), sensus(ut_finis_caritatis))).

st_cite(delectatio_est_perfectio_operationis, 'Delectatio enim, ut dicitur in X Ethic., est perfectio operationis', 'For "delight is the perfection of operation"').
st_cite(perfectio_est_potior_perfectibili, 'Sed perfectio est potior perfectibili', 'But perfection ranks before the thing perfected').
st_cite(illud_propter_quod_aliquid_est_appetibile_est_potius, 'illud propter quod aliquid est appetibile, est potius', 'that by reason of which a thing is desirable, is yet more desirable').
st_cite(operationes_appetuntur_propter_delectationem_ipsarum, 'Sed operationes appetuntur propter delectationem ipsarum', 'But operations are desired on account of the delight they afford').
st_cite(delectatio_sive_fruitio_respondet_caritati, 'visio respondet fidei, delectatio autem, sive fruitio, caritati', 'vision corresponds to faith; while delight or enjoyment corresponds to charity').
st_cite(caritas_est_maior_fide, 'Sed caritas est maior fide, ut dicit apostolus I ad Cor. XIII', 'But charity ranks before faith, as the Apostle says').
st_cite(causa_est_potior_effectu_quam_delectatio, 'causa est potior effectu', 'The cause is greater than its effect').
st_cite(visio_est_causa_delectationis, 'Sed visio est causa delectationis', 'But vision is the cause of delight').
st_cite(operatio_intellectus_quae_est_visio, 'operatio intellectus, quae est visio ... Si ergo voluntas quietatur in aliqua operatione, ex bonitate operationis procedit quietatio voluntatis', 'the operation of the intellect which is vision ... If therefore the will reposes in an operation, the will''s repose is caused by the goodness of the operation').
st_cite(principalius_bonum_est_ipsa_operatio_in_qua_quietatur_voluntas, 'Unde manifestum est quod principalius bonum est ipsa operatio in qua quietatur voluntas, quam quietatio voluntatis in ipso', 'Consequently it is evident that the operation in which the will reposes ranks before the resting of the will therein').
st_cite(delectatio_consistit_in_quadam_quietatione_voluntatis, 'Delectatio enim consistit in quadam quietatione voluntatis', 'For delight consists in a certain repose of the will').
st_cite(nec_voluntas_quaerit_bonum_propter_quietationem, 'Nec voluntas quaerit bonum propter quietationem, sic enim ipse actus voluntatis esset finis, quod est contra praemissa', 'Nor does the will seek good for the sake of repose; for thus the very act of the will would be the end, which has been disproved above').

%   ================================================================
%   a.3  Utrum ad beatitudinem requiratur comprehensio.

conclusio(st(i_ii, 4, 3), prop(a, comprehensio, requisitum_ad_beatitudinem)).

%   Obj 1: to reach God with the mind is happiness; to comprehend Him is
%   impossible.
ratio(st(i_ii, 4, 3), obj(1),
      [ comprehendere_deum_est_impossibile - prop(a, comprehensio, impossibile_homini),
        implicitum_quod_est_impossibile_non_requiritur_ad_beatitudinem - prop(e, impossibile_homini, requisitum_ad_beatitudinem) ],
      prop(e, comprehensio, requisitum_ad_beatitudinem)).
%   Obj 2: happiness perfects the intellective part, in which there are
%   only intellect and will; the intellect is perfected by vision, the
%   will by delight.
ratio(st(i_ii, 4, 3), obj(2),
      [ beatitudo_est_perfectio_hominis_secundum_intellectivam_partem - prop(a, requisitum_ad_beatitudinem, perficiens_intellectum_vel_voluntatem),
        intellectus_perficitur_per_visionem_voluntas_per_delectationem - prop(a, perficiens_intellectum_vel_voluntatem, visio_vel_delectatio),
        implicitum_comprehensio_esset_aliquod_tertium - prop(e, comprehensio, visio_vel_delectatio) ],
      prop(e, comprehensio, requisitum_ad_beatitudinem)).
%   Obj 3: happiness is an operation; operations are determined by their
%   objects, which are two, the true answering to vision, the good to
%   delight.
ratio(st(i_ii, 4, 3), obj(3),
      [ obiecta_generalia_sunt_duo_verum_et_bonum - prop(a, requisitum_ad_beatitudinem, visio_vel_delectatio),
        implicitum_comprehensio_esset_tertium_obiectum - prop(e, comprehensio, visio_vel_delectatio) ],
      prop(e, comprehensio, requisitum_ad_beatitudinem)).
%   Sed contra: so run that you may comprehend; and the spiritual race
%   ends in happiness.
ratio(st(i_ii, 4, 3), sed_contra,
      [ sic_currite_ut_comprehendatis - prop(a, comprehensio, terminus_spiritualis_cursus),
        spiritualis_cursus_terminatur_ad_beatitudinem - prop(a, terminus_spiritualis_cursus, requisitum_ad_beatitudinem) ],
      prop(a, comprehensio, requisitum_ad_beatitudinem)).
%   To the three ways man is ordered to the end (imperfect knowledge,
%   hope, love) answer three in happiness: vision, comprehension, which
%   implies the presence of the end, and delight.
ratio(st(i_ii, 4, 3), respondeo,
      [ comprehensio_importat_praesentiam_finis - prop(a, comprehensio, praesentia_finis),
        praesentia_finis_respondet_habitudini_spei - prop(a, praesentia_finis, requisitum_ad_beatitudinem) ],
      prop(a, comprehensio, requisitum_ad_beatitudinem)).

%   Ad 1: comprehension as inclusion of the comprehended is impossible
%   to a created intellect; as the holding of what is present it is
%   required.
solutio(st(i_ii, 4, 3), 1, distinguo(comprehendere_deum_est_impossibile, sensus(comprehensio_ut_inclusio_comprehensi_in_comprehendente), sensus(comprehensio_ut_tentio_rei_praesentialiter_habitae))).
%   Ad 2: comprehension and delight both belong to the will, since it is
%   the same that has a thing and rests in it.
solutio(st(i_ii, 4, 3), 2, distinguo(intellectus_perficitur_per_visionem_voluntas_per_delectationem, sensus(quantum_ad_operationes_intellectus_et_voluntatis), sensus(quantum_ad_omnia_quae_ad_voluntatem_pertinent))).
%   Ad 3: comprehension is not an operation besides vision, but a
%   relation to the end already had.
solutio(st(i_ii, 4, 3), 3, distinguo(obiecta_generalia_sunt_duo_verum_et_bonum, sensus(de_operationibus_quae_ad_beatitudinem_requiruntur), sensus(de_habitudine_ad_finem_iam_habitum))).

st_cite(comprehendere_deum_est_impossibile, 'Dicit enim Augustinus, ad Paulinam de videndo Deum, attingere mente Deum magna est beatitudo, comprehendere autem est impossibile', 'For Augustine says ...: "To reach God with the mind is happiness, to comprehend Him is impossible."').
st_cite(implicitum_quod_est_impossibile_non_requiritur_ad_beatitudinem, '(implicitum:) Ergo sine comprehensione est beatitudo', '(implicit:) Therefore happiness is without comprehension').
st_cite(beatitudo_est_perfectio_hominis_secundum_intellectivam_partem, 'beatitudo est perfectio hominis secundum intellectivam partem, in qua non sunt aliae potentiae quam intellectus et voluntas', 'happiness is the perfection of man as to his intellective part, wherein there are no other powers than the intellect and will').
st_cite(intellectus_perficitur_per_visionem_voluntas_per_delectationem, 'Sed intellectus sufficienter perficitur per visionem Dei, voluntas autem per delectationem in ipso', 'But the intellect is sufficiently perfected by seeing God, and the will by enjoying Him').
st_cite(implicitum_comprehensio_esset_aliquod_tertium, '(implicitum:) Ergo non requiritur comprehensio tanquam aliquod tertium', '(implicit:) Therefore there is no need for comprehension as a third').
st_cite(obiecta_generalia_sunt_duo_verum_et_bonum, 'beatitudo in operatione consistit. Operationes autem determinantur secundum obiecta. Obiecta autem generalia sunt duo, verum et bonum, verum correspondet visioni, et bonum correspondet delectationi', 'happiness consists in an operation. But operations are determined by their objects: and there are two universal objects, the true and the good: of which the true corresponds to vision, and good to delight').
st_cite(implicitum_comprehensio_esset_tertium_obiectum, '(implicitum:) Ergo non requiritur comprehensio quasi aliquod tertium', '(implicit:) Therefore there is no need for comprehension as a third').
st_cite(sic_currite_ut_comprehendatis, 'apostolus dicit, I ad Cor. IX, sic currite ut comprehendatis', 'The Apostle says ...: "So run that you may comprehend ..."').
st_cite(spiritualis_cursus_terminatur_ad_beatitudinem, 'Sed spiritualis cursus terminatur ad beatitudinem', 'But happiness is the goal of the spiritual race').
st_cite(comprehensio_importat_praesentiam_finis, 'comprehensionem, quae importat praesentiam finis', 'comprehension, which implies presence of the end').
st_cite(praesentia_finis_respondet_habitudini_spei, 'praesentia vero ipsius finis respondet habitudini spei ... Et ideo necesse est ad beatitudinem ista tria concurrere', 'presence of the end corresponds to the relation of hope ... And therefore these three must concur with Happiness').

%   ================================================================
%   a.4  Utrum ad beatitudinem requiratur rectitudo voluntatis.

conclusio(st(i_ii, 4, 4), prop(a, rectitudo_voluntatis, requisitum_ad_beatitudinem)).

%   Obj 1: happiness is essentially in the operation of the intellect,
%   for which rectitude of the will is not required; many who are not
%   clean know many truths.
ratio(st(i_ii, 4, 4), obj(1),
      [ beatitudo_essentialiter_consistit_in_operatione_intellectus - prop(a, requisitum_ad_beatitudinem, requisitum_ad_operationem_intellectus),
        ad_perfectam_intellectus_operationem_non_requiritur_rectitudo_voluntatis - prop(e, rectitudo_voluntatis, requisitum_ad_operationem_intellectus) ],
      prop(e, rectitudo_voluntatis, requisitum_ad_beatitudinem)).
%   Obj 2: the prior does not depend on the posterior; the operation of
%   the intellect is prior to that of the will.
ratio(st(i_ii, 4, 4), obj(2),
      [ prius_non_dependet_a_posteriori - prop(e, posterius_operatione_intellectus, requisitum_ad_beatitudinem),
        operatio_intellectus_est_prior_quam_operatio_voluntatis - prop(a, rectitudo_voluntatis, posterius_operatione_intellectus) ],
      prop(e, rectitudo_voluntatis, requisitum_ad_beatitudinem)).
%   Obj 3: what is ordered to an end is not needed once the end is
%   gained; rectitude of the will is ordered to happiness as its end.
ratio(st(i_ii, 4, 4), obj(3),
      [ quod_ordinatur_ad_finem_non_est_necessarium_adepto_fine - prop(e, ordinatum_ad_beatitudinem_ut_ad_finem, requisitum_ad_beatitudinem),
        rectitudo_voluntatis_ordinatur_ad_beatitudinem_tanquam_ad_finem - prop(a, rectitudo_voluntatis, ordinatum_ad_beatitudinem_ut_ad_finem) ],
      prop(e, rectitudo_voluntatis, requisitum_ad_beatitudinem)).
%   Sed contra: blessed are the clean of heart, for they shall see God;
%   and without holiness no man shall see God.
ratio(st(i_ii, 4, 4), sed_contra,
      [ sanctimoniam_sine_qua_nemo_videbit_deum - prop(a, rectitudo_voluntatis, sine_quo_nemo_videbit_deum),
        implicitum_sine_quo_nemo_videbit_deum_requiritur_ad_beatitudinem - prop(a, sine_quo_nemo_videbit_deum, requisitum_ad_beatitudinem) ],
      prop(a, rectitudo_voluntatis, requisitum_ad_beatitudinem)).
%   Antecedently: rectitude of will is the due order to the last end;
%   and nothing gains an end unless duly ordered to it.
ratio(st(i_ii, 4, 4), respondeo,
      [ rectitudo_voluntatis_est_per_debitum_ordinem_ad_finem_ultimum - prop(a, rectitudo_voluntatis, debitus_ordo_ad_finem_ultimum),
        nihil_consequitur_finem_nisi_sit_debito_modo_ordinatum_ad_ipsum - prop(a, debitus_ordo_ad_finem_ultimum, requisitum_ad_beatitudinem) ],
      prop(a, rectitudo_voluntatis, requisitum_ad_beatitudinem)).
%   Concomitantly: the will of one who sees the essence of God, the very
%   essence of goodness, loves all it loves in order to God, which is what
%   makes the will right.
ratio(st(i_ii, 4, 4), respondeo(2),
      [ voluntas_videntis_dei_essentiam_amat_quidquid_amat_sub_ordine_ad_deum - prop(a, rectitudo_voluntatis, concomitans_visionem_divinae_essentiae),
        beatitudo_ultima_consistit_in_visione_divinae_essentiae - prop(a, concomitans_visionem_divinae_essentiae, requisitum_ad_beatitudinem) ],
      prop(a, rectitudo_voluntatis, requisitum_ad_beatitudinem)).

%   Ad 1: Augustine speaks of the knowledge of a truth that is not the
%   very essence of goodness.
solutio(st(i_ii, 4, 4), 1, distinguo(ad_perfectam_intellectus_operationem_non_requiritur_rectitudo_voluntatis, sensus(de_cognitione_veri_quod_non_est_ipsa_essentia_bonitatis), sensus(de_visione_essentiae_dei_quae_est_ipsa_essentia_bonitatis))).
%   Ad 2: every act of the will is preceded by some act of the
%   intellect, but some act of the will precedes some act of the
%   intellect: the will tends to the final act of the intellect, which is
%   happiness.
solutio(st(i_ii, 4, 4), 2, distinguo(operatio_intellectus_est_prior_quam_operatio_voluntatis, sensus(quantum_ad_aliquem_actum_intellectus_qui_praecedit_actum_voluntatis), sensus(quantum_ad_finalem_actum_intellectus_qui_est_beatitudo))).
%   Ad 3: only what involves imperfection, as movement, ceases when the
%   end is gained; the due order to the end remains necessary.
solutio(st(i_ii, 4, 4), 3, distinguo(quod_ordinatur_ad_finem_non_est_necessarium_adepto_fine, sensus(de_eo_quod_se_habet_in_ratione_imperfectionis_ut_motus), sensus(de_debito_ordine_ad_finem))).

st_cite(beatitudo_essentialiter_consistit_in_operatione_intellectus, 'Beatitudo enim essentialiter consistit in operatione intellectus, ut dictum est', 'For Happiness consists essentially in an operation of the intellect, as stated above').
st_cite(ad_perfectam_intellectus_operationem_non_requiritur_rectitudo_voluntatis, 'Sed ad perfectam intellectus operationem non requiritur rectitudo voluntatis, per quam homines mundi dicuntur ... Responderi enim potest multos etiam non mundos multa scire vera', 'But rectitude of the will, by reason of which men are said to be clean of heart, is not necessary for the perfect operation of the intellect ... For it can be answered that many who are not clean of heart, know many truths').
st_cite(prius_non_dependet_a_posteriori, 'prius non dependet a posteriori ... Ergo beatitudo, quae est perfecta operatio intellectus, non dependet a rectitudine voluntatis', 'what precedes does not depend on what follows ... Therefore Happiness, which is the perfect operation of the intellect, does not depend on rectitude of the will').
st_cite(operatio_intellectus_est_prior_quam_operatio_voluntatis, 'Sed operatio intellectus est prior quam operatio voluntatis', 'But the operation of the intellect precedes the operation of the will').
st_cite(quod_ordinatur_ad_finem_non_est_necessarium_adepto_fine, 'quod ordinatur ad aliquid tanquam ad finem, non est necessarium adepto iam fine, sicut navis postquam pervenitur ad portum', 'that which is ordained to another as its end, is not necessary, when the end is already gained; as a ship, for instance, after arrival in port').
st_cite(rectitudo_voluntatis_ordinatur_ad_beatitudinem_tanquam_ad_finem, 'Sed rectitudo voluntatis, quae est per virtutem, ordinatur ad beatitudinem tanquam ad finem', 'But rectitude of will, which is by reason of virtue, is ordained to Happiness as to its end').
st_cite(sanctimoniam_sine_qua_nemo_videbit_deum, 'dicitur Matth. V, beati mundo corde, quoniam ipsi Deum videbunt. Et Heb. XII, pacem sequimini cum omnibus, et sanctimoniam, sine qua nemo videbit Deum', 'It is written ...: "Blessed are the clean of heart; for they shall see God": and ...: "Follow peace with all men, and holiness; without which no man shall see God."').
st_cite(implicitum_sine_quo_nemo_videbit_deum_requiritur_ad_beatitudinem, '(implicitum:) beatitudo ultima consistit in visione divinae essentiae', '(implicit:) final Happiness consists in the vision of the Divine Essence').
st_cite(rectitudo_voluntatis_est_per_debitum_ordinem_ad_finem_ultimum, 'Antecedenter quidem, quia rectitudo voluntatis est per debitum ordinem ad finem ultimum', 'Antecedently, because rectitude of the will consists in being duly ordered to the last end').
st_cite(nihil_consequitur_finem_nisi_sit_debito_modo_ordinatum_ad_ipsum, 'ita nihil consequitur finem, nisi sit debito modo ordinatum ad ipsum. Et ideo nullus potest ad beatitudinem pervenire, nisi habeat rectitudinem voluntatis', 'so nothing gains an end, except it be duly ordained thereto. And therefore none can obtain Happiness, without rectitude of the will').
st_cite(voluntas_videntis_dei_essentiam_amat_quidquid_amat_sub_ordine_ad_deum, 'Et ita voluntas videntis Dei essentiam, ex necessitate amat quidquid amat, sub ordine ad Deum ... Et hoc ipsum est quod facit voluntatem rectam', 'So that the will of him who sees the Essence of God, of necessity, loves, whatever he loves, in subordination to God ... And this is precisely what makes the will right').
st_cite(beatitudo_ultima_consistit_in_visione_divinae_essentiae, 'Concomitanter autem, quia, sicut dictum est, beatitudo ultima consistit in visione divinae essentiae, quae est ipsa essentia bonitatis', 'Concomitantly, because as stated above ..., final Happiness consists in the vision of the Divine Essence, Which is the very essence of goodness').

%   ================================================================
%   a.5  Utrum ad beatitudinem hominis requiratur corpus.

%   The soul of a saint separated from the body can be happy; perfect
%   happiness does not depend on the body; the happiness of this life
%   needs it.
conclusio(st(i_ii, 4, 5), prop(a, anima_sancti_separata, capax_beatitudinis)).
conclusio(st(i_ii, 4, 5), prop(a, in_quo_consistit_ultima_beatitudo, independens_a_corpore)).
conclusio(st(i_ii, 4, 5), prop(a, corpus, requisitum_ad_beatitudinem_huius_vitae)).

%   Obj 1: the perfection of virtue and grace, which happiness is,
%   presupposes that of nature; the soul without the body lacks the
%   perfection of nature, being a part separated from its whole.
ratio(st(i_ii, 4, 5), obj(1),
      [ perfectio_virtutis_et_gratiae_praesupponit_perfectionem_naturae - prop(e, carens_perfectione_naturae, capax_beatitudinis),
        anima_sine_corpore_non_habet_perfectionem_naturae - prop(a, anima_sancti_separata, carens_perfectione_naturae) ],
      prop(e, anima_sancti_separata, capax_beatitudinis)).
%   Obj 2: perfect operation follows perfect being; the separated soul
%   has not perfect being.
ratio(st(i_ii, 4, 5), obj(2),
      [ operatio_perfecta_sequitur_esse_perfectum - prop(e, carens_esse_perfecto, capax_beatitudinis),
        anima_non_habet_esse_perfectum_quando_est_a_corpore_separata - prop(a, anima_sancti_separata, carens_esse_perfecto) ],
      prop(e, anima_sancti_separata, capax_beatitudinis)).
%   Obj 3: happiness is the perfection of man; the soul without the body
%   is not man.
ratio(st(i_ii, 4, 5), obj(3),
      [ beatitudo_est_perfectio_hominis_5 - prop(a, capax_beatitudinis, homo),
        anima_sine_corpore_non_est_homo - prop(e, anima_sancti_separata, homo) ],
      prop(e, anima_sancti_separata, capax_beatitudinis)).
%   Obj 4: the operation of happiness is unhindered; that of the separated
%   soul is hindered by its natural desire to rule the body.
ratio(st(i_ii, 4, 5), obj(4),
      [ felicitatis_operatio_est_non_impedita - prop(e, habens_operationem_impeditam, capax_beatitudinis),
        operatio_animae_separatae_est_impedita - prop(a, anima_sancti_separata, habens_operationem_impeditam) ],
      prop(e, anima_sancti_separata, capax_beatitudinis)).
%   Obj 5: happiness is the sufficient good and stills desire; the
%   separated soul still desires union with the body.
ratio(st(i_ii, 4, 5), obj(5),
      [ beatitudo_est_sufficiens_bonum_et_quietat_desiderium - prop(e, habens_desiderium_non_quietatum, capax_beatitudinis),
        anima_separata_adhuc_appetit_corporis_unionem - prop(a, anima_sancti_separata, habens_desiderium_non_quietatum) ],
      prop(e, anima_sancti_separata, capax_beatitudinis)).
%   Obj 6: in happiness man is equal to the angels; the soul without the
%   body is not equal to the angels.
ratio(st(i_ii, 4, 5), obj(6),
      [ homo_in_beatitudine_est_angelis_aequalis - prop(a, capax_beatitudinis, aequalis_angelis),
        anima_sine_corpore_non_aequatur_angelis - prop(e, anima_sancti_separata, aequalis_angelis) ],
      prop(e, anima_sancti_separata, capax_beatitudinis)).
%   Sed contra: blessed are the dead who die in the Lord.
ratio(st(i_ii, 4, 5), sed_contra,
      [ beati_mortui_qui_in_domino_moriuntur - prop(a, anima_mortui_in_domino, capax_beatitudinis),
        implicitum_anima_sancti_separata_est_anima_mortui_in_domino - prop(a, anima_sancti_separata, anima_mortui_in_domino) ],
      prop(a, anima_sancti_separata, capax_beatitudinis)).
%   By authority: while in the body we walk by faith, not by sight; the
%   souls of the saints separated from their bodies are present to the
%   Lord, walking by sight, seeing the essence of God, in which is true
%   happiness.
ratio(st(i_ii, 4, 5), respondeo,
      [ animae_sanctorum_separatae_ambulant_per_speciem - prop(a, anima_sancti_separata, videns_dei_essentiam),
        in_visione_essentiae_dei_est_vera_beatitudo - prop(a, videns_dei_essentiam, capax_beatitudinis) ],
      prop(a, anima_sancti_separata, capax_beatitudinis)).
%   By reason: the intellect needs the body only for phantasms, and the
%   divine essence cannot be seen by phantasms; perfect happiness is in
%   that vision.
ratio(st(i_ii, 4, 5), respondeo(2),
      [ cum_in_visione_divinae_essentiae_perfecta_beatitudo_consistat - prop(a, in_quo_consistit_ultima_beatitudo, visio_divinae_essentiae),
        divina_essentia_per_phantasmata_videri_non_potest - prop(a, visio_divinae_essentiae, independens_a_corpore) ],
      prop(a, in_quo_consistit_ultima_beatitudo, independens_a_corpore)).
%   The happiness of this life is an operation of the intellect, which in
%   this life is not without a phantasm, and a phantasm is only in a
%   bodily organ.
ratio(st(i_ii, 4, 5), respondeo(3),
      [ phantasma_non_est_nisi_in_organo_corporeo - prop(a, corpus, sine_quo_non_est_phantasma),
        operatio_intellectus_in_hac_vita_non_potest_esse_sine_phantasmate - prop(a, sine_quo_non_est_phantasma, requisitum_ad_beatitudinem_huius_vitae) ],
      prop(a, corpus, requisitum_ad_beatitudinem_huius_vitae)).
%   Ad 2: the human soul keeps the being of the composite after the body
%   is destroyed, and subsists in its own being; so after separation it
%   has perfect being.
ratio(st(i_ii, 4, 5), ad(2),
      [ animae_humanae_remanet_esse_compositi_post_corporis_destructionem - prop(a, anima_sancti_separata, retinens_esse_compositi),
        post_separationem_a_corpore_perfectum_esse_habeat - prop(e, retinens_esse_compositi, carens_esse_perfecto) ],
      prop(e, anima_sancti_separata, carens_esse_perfecto)).

%   Ad 1: happiness is the perfection of the soul as to the intellect,
%   by which it transcends the bodily organs; the soul keeps that natural
%   perfection, though not the one by which it is the form of the body.
solutio(st(i_ii, 4, 5), 1, distinguo(anima_sine_corpore_non_habet_perfectionem_naturae, sensus(quantum_ad_perfectionem_naturae_secundum_quam_anima_est_forma_corporis), sensus(quantum_ad_perfectionem_naturae_secundum_quam_ei_beatitudo_debetur))).
solutio(st(i_ii, 4, 5), 2, nego(anima_non_habet_esse_perfectum_quando_est_a_corpore_separata)).
%   Ad 3: happiness belongs to man as to his intellect; the intellect
%   remaining, happiness can be in it, as an Ethiopian's teeth stay
%   white after extraction.
solutio(st(i_ii, 4, 5), 3, distinguo(beatitudo_est_perfectio_hominis_5, sensus(secundum_intellectum_qui_remanet_in_anima), sensus(secundum_totum_compositum))).
%   Ad 4: hindrance by way of defect is not repugnant to happiness, but
%   to its being perfect in every way; hindrance by way of opposition is.
solutio(st(i_ii, 4, 5), 4, distinguo(operatio_animae_separatae_est_impedita, sensus(impedimentum_per_modum_defectus), sensus(impedimentum_per_modum_contrarietatis))).
%   Ad 5: the separated soul's desire is wholly at rest as to the thing
%   desired, not as to the desirer.
solutio(st(i_ii, 4, 5), 5, distinguo(anima_separata_adhuc_appetit_corporis_unionem, sensus(ex_parte_appetentis), sensus(ex_parte_appetibilis))).
%   Ad 6: not equal to the angels in proportion, not in quantity.
solutio(st(i_ii, 4, 5), 6, distinguo(anima_sine_corpore_non_aequatur_angelis, sensus(secundum_inaequalitatem_proportionis), sensus(secundum_inaequalitatem_quantitatis))).

st_cite(perfectio_virtutis_et_gratiae_praesupponit_perfectionem_naturae, 'Perfectio enim virtutis et gratiae praesupponit perfectionem naturae. Sed beatitudo est perfectio virtutis et gratiae', 'For the perfection of virtue and grace presupposes the perfection of nature. But Happiness is the perfection of virtue and grace').
st_cite(anima_sine_corpore_non_habet_perfectionem_naturae, 'Anima autem sine corpore non habet perfectionem naturae, cum sit pars naturaliter humanae naturae, omnis autem pars est imperfecta a suo toto separata', 'Now the soul, without the body, has not the perfection of nature; since it is naturally a part of human nature, and every part is imperfect while separated from its whole').
st_cite(operatio_perfecta_sequitur_esse_perfectum, 'beatitudo est operatio quaedam perfecta, ut supra dictum est. Sed operatio perfecta sequitur esse perfectum', 'Happiness is a perfect operation, as stated above ... But perfect operation follows perfect being').
st_cite(anima_non_habet_esse_perfectum_quando_est_a_corpore_separata, 'Cum ergo anima non habeat esse perfectum quando est a corpore separata, sicut nec aliqua pars quando separata est a toto', 'Since, therefore, the soul has not perfect being, while it is separated from the body, just as neither has a part, while separate from its whole').
st_cite(beatitudo_est_perfectio_hominis_5, 'beatitudo est perfectio hominis', 'Happiness is the perfection of man').
st_cite(anima_sine_corpore_non_est_homo, 'Sed anima sine corpore non est homo', 'But the soul, without the body, is not man').
st_cite(felicitatis_operatio_est_non_impedita, 'secundum philosophum, in VII Ethic., felicitatis operatio, in qua consistit beatitudo, est non impedita', 'according to the Philosopher ... "the operation of bliss," in which operation happiness consists, is "not hindered."').
st_cite(operatio_animae_separatae_est_impedita, 'Sed operatio animae separatae est impedita, quia ... inest ei naturalis quidam appetitus corpus administrandi', 'But the operation of the separate soul is hindered; because ... the soul "has a natural desire to rule the body').
st_cite(beatitudo_est_sufficiens_bonum_et_quietat_desiderium, 'beatitudo est sufficiens bonum, et quietat desiderium', 'Happiness is the sufficient good and lulls desire').
st_cite(anima_separata_adhuc_appetit_corporis_unionem, 'Sed hoc non convenit animae separatae, quia adhuc appetit corporis unionem, ut Augustinus dicit', 'But this cannot be said of the separated soul; for it yet desires to be united to the body, as Augustine says').
st_cite(homo_in_beatitudine_est_angelis_aequalis, 'homo in beatitudine est Angelis aequalis', 'in Happiness man is equal to the angels').
st_cite(anima_sine_corpore_non_aequatur_angelis, 'Sed anima sine corpore non aequatur Angelis, ut Augustinus dicit', 'But the soul without the body is not equal to the angels, as Augustine says').
st_cite(beati_mortui_qui_in_domino_moriuntur, 'dicitur Apoc. XIV, beati mortui qui in domino moriuntur', 'It is written ...: "Happy ... are the dead who die in the Lord."').
st_cite(implicitum_anima_sancti_separata_est_anima_mortui_in_domino, '(implicitum:) anima sancti a corpore separata est anima eius qui in domino mortuus est', '(implicit:) the soul of a saint separated from the body is the soul of one who has died in the Lord').
st_cite(animae_sanctorum_separatae_ambulant_per_speciem, 'Animae autem sanctorum a corporibus separatae, sunt Deo praesentes ... Unde manifestum est quod animae sanctorum separatae a corporibus, ambulant per speciem, Dei essentiam videntes', 'But the souls of the saints, separated from their bodies, are in God''s presence ... Whence it is evident that the souls of the saints, separated from their bodies, "walk by sight," seeing the Essence of God').
st_cite(in_visione_essentiae_dei_est_vera_beatitudo, 'Dei essentiam videntes, in quo est vera beatitudo', 'seeing the Essence of God, wherein is true Happiness').
st_cite(cum_in_visione_divinae_essentiae_perfecta_beatitudo_consistat, 'Unde, cum in visione divinae essentiae perfecta hominis beatitudo consistat, non dependet beatitudo perfecta hominis a corpore', 'Wherefore, since man''s perfect Happiness consists in the vision of the Divine Essence, it does not depend on the body').
st_cite(divina_essentia_per_phantasmata_videri_non_potest, 'Nam intellectus ad suam operationem non indiget corpore nisi propter phantasmata ... Manifestum est autem quod divina essentia per phantasmata videri non potest', 'For the intellect needs not the body, for its operation, save on account of the phantasms ... Now it is evident that the Divine Essence cannot be seen by means of phantasms').
st_cite(phantasma_non_est_nisi_in_organo_corporeo, 'sine phantasmate, quod non est nisi in organo corporeo', 'without a phantasm, which is only in a bodily organ').
st_cite(operatio_intellectus_in_hac_vita_non_potest_esse_sine_phantasmate, 'Est enim beatitudo huius vitae operatio intellectus, vel speculativi vel practici. Operatio autem intellectus in hac vita non potest esse sine phantasmate', 'For the happiness of this life consists in an operation of the intellect, either speculative or practical. And the operation of the intellect in this life cannot be without a phantasm').
st_cite(animae_humanae_remanet_esse_compositi_post_corporis_destructionem, 'Sed animae humanae remanet esse compositi post corporis destructionem', 'But the human soul retains the being of the composite after the destruction of the body').
st_cite(post_separationem_a_corpore_perfectum_esse_habeat, 'Anima autem subsistit in suo esse ... Unde relinquitur quod post separationem a corpore perfectum esse habeat', 'Now the soul subsists in its own being ... It follows, therefore, that after being separated from the body it has perfect being').

%   ================================================================
%   a.6  Utrum ad beatitudinem requiratur aliqua perfectio corporis.

conclusio(st(i_ii, 4, 6), prop(a, bona_dispositio_corporis, requisitum_ad_beatitudinem)).

%   Obj 1: perfection of the body is a bodily good, and happiness does
%   not consist in bodily goods.
ratio(st(i_ii, 4, 6), obj(1),
      [ perfectio_corporis_est_quoddam_corporale_bonum - prop(a, bona_dispositio_corporis, bonum_corporale),
        beatitudo_non_consistit_in_corporalibus_bonis - prop(e, bonum_corporale, requisitum_ad_beatitudinem) ],
      prop(e, bona_dispositio_corporis, requisitum_ad_beatitudinem)).
%   Obj 2: happiness is in the vision of the divine essence, to which the
%   body contributes nothing.
ratio(st(i_ii, 4, 6), obj(2),
      [ beatitudo_hominis_consistit_in_visione_divinae_essentiae_6 - prop(a, requisitum_ad_beatitudinem, conferens_ad_visionem_dei),
        ad_hanc_operationem_nihil_exhibet_corpus - prop(e, bona_dispositio_corporis, conferens_ad_visionem_dei) ],
      prop(e, bona_dispositio_corporis, requisitum_ad_beatitudinem)).
%   Obj 3: the more abstracted from the body, the more perfectly the
%   intellect understands; so the soul should be abstracted from the
%   body in every way.
ratio(st(i_ii, 4, 6), obj(3),
      [ quanto_intellectus_est_magis_abstractus_a_corpore_tanto_perfectius_intelligit - prop(e, quo_anima_corpori_coniungitur, requisitum_ad_beatitudinem),
        implicitum_dispositio_corporis_est_quo_anima_corpori_coniungitur - prop(a, bona_dispositio_corporis, quo_anima_corpori_coniungitur) ],
      prop(e, bona_dispositio_corporis, requisitum_ad_beatitudinem)).
%   Sed contra: happiness is the reward of virtue, and the good
%   disposition of the body is promised to the saints as a reward.
ratio(st(i_ii, 4, 6), sed_contra,
      [ praemium_virtutis_est_beatitudo - prop(a, promissum_sanctis_pro_praemio, requisitum_ad_beatitudinem),
        sanctis_repromittitur_corporis_bona_dispositio - prop(a, bona_dispositio_corporis, promissum_sanctis_pro_praemio) ],
      prop(a, bona_dispositio_corporis, requisitum_ad_beatitudinem)).
%   For the happiness of this life: it is an operation of perfect virtue,
%   from which man can be hindered by ill health of body.
ratio(st(i_ii, 4, 6), respondeo,
      [ per_invaletudinem_corporis_in_omni_operatione_virtutis_homo_impediri_potest - prop(a, bona_dispositio_corporis, sine_quo_impeditur_operatio_virtutis),
        haec_beatitudo_consistit_in_operatione_virtutis_perfectae - prop(a, sine_quo_impeditur_operatio_virtutis, requisitum_ad_beatitudinem) ],
      prop(a, bona_dispositio_corporis, requisitum_ad_beatitudinem)).
%   For perfect happiness, antecedently: a body whose governance is
%   burdensome turns the mind from the vision of the highest heaven.
ratio(st(i_ii, 4, 6), respondeo(2),
      [ corpus_cuius_sit_gravis_administratio_avertit_mentem_a_visione - prop(a, bona_dispositio_corporis, sine_quo_mens_avertitur_a_visione),
        ad_beatitudinem_perfectam_requiritur_perfecta_dispositio_corporis_antecedenter - prop(a, sine_quo_mens_avertitur_a_visione, requisitum_ad_beatitudinem) ],
      prop(a, bona_dispositio_corporis, requisitum_ad_beatitudinem)).

%   Ad 1: happiness does not consist in bodily good as in its object,
%   but bodily good can add to its charm and perfection.
solutio(st(i_ii, 4, 6), 1, distinguo(beatitudo_non_consistit_in_corporalibus_bonis, sensus(sicut_in_obiecto_beatitudinis), sensus(quantum_ad_decorem_vel_perfectionem_beatitudinis))).
%   Ad 2: though the body contributes nothing to that operation, it
%   could hinder it; so its perfection is required lest it hinder the
%   mind's elevation.
solutio(st(i_ii, 4, 6), 2, distinguo(beatitudo_hominis_consistit_in_visione_divinae_essentiae_6, sensus(de_eo_quod_requiritur_ut_conferens_ad_operationem), sensus(de_eo_quod_requiritur_ne_impediat_elevationem_mentis))).
%   Ad 3: abstraction is required from this corruptible body that weighs
%   on the soul, not from the spiritual body.
solutio(st(i_ii, 4, 6), 3, distinguo(quanto_intellectus_est_magis_abstractus_a_corpore_tanto_perfectius_intelligit, sensus(de_hoc_corruptibili_corpore_quod_aggravat_animam), sensus(de_corpore_spirituali_quod_erit_totaliter_spiritui_subiectum))).

st_cite(perfectio_corporis_est_quoddam_corporale_bonum, 'Perfectio enim corporis est quoddam corporale bonum', 'For perfection of the body is a bodily good').
st_cite(beatitudo_non_consistit_in_corporalibus_bonis, 'Sed supra ostensum est quod beatitudo non consistit in corporalibus bonis', 'But it has been shown above ... that Happiness does not consist in bodily goods').
st_cite(beatitudo_hominis_consistit_in_visione_divinae_essentiae_6, 'beatitudo hominis consistit in visione divinae essentiae, ut ostensum est', 'man''s Happiness consists in the vision of the Divine Essence, as shown above').
st_cite(ad_hanc_operationem_nihil_exhibet_corpus, 'Sed ad hanc operationem nihil exhibet corpus, ut dictum est', 'But the body has not part in this operation, as shown above').
st_cite(quanto_intellectus_est_magis_abstractus_a_corpore_tanto_perfectius_intelligit, 'quanto intellectus est magis abstractus a corpore, tanto perfectius intelligit. Sed beatitudo consistit in perfectissima operatione intellectus', 'the more the intellect is abstracted from the body, the more perfectly it understands. But Happiness consists in the most perfect operation of the intellect').
st_cite(implicitum_dispositio_corporis_est_quo_anima_corpori_coniungitur, '(implicitum:) Ergo oportet omnibus modis animam esse abstractam a corpore', '(implicit:) Therefore the soul should be abstracted from the body in every way').
st_cite(praemium_virtutis_est_beatitudo, 'praemium virtutis est beatitudo, unde dicitur Ioan. XIII, beati eritis, si feceritis ea', 'Happiness is the reward of virtue; wherefore it is written ...: "You shall be blessed, if you do them."').
st_cite(sanctis_repromittitur_corporis_bona_dispositio, 'Sed sanctis repromittitur pro praemio non solum visio Dei et delectatio, sed etiam corporis bona dispositio', 'But the reward promised to the saints is not only that they shall see and enjoy God, but also that their bodies shall be well-disposed').
st_cite(per_invaletudinem_corporis_in_omni_operatione_virtutis_homo_impediri_potest, 'Manifestum est autem quod per invaletudinem corporis, in omni operatione virtutis homo impediri potest', 'and it is clear that man can be hindered, by indisposition of the body, from every operation of virtue').
st_cite(haec_beatitudo_consistit_in_operatione_virtutis_perfectae, 'si loquamur de beatitudine hominis qualis in hac vita potest haberi, manifestum est quod ad eam ex necessitate requiritur bona dispositio corporis. Consistit enim haec beatitudo, secundum philosophum, in operatione virtutis perfectae', 'If we speak of that happiness which man can acquire in this life, it is evident that a well-disposed body is of necessity required for it. For this happiness consists, according to the Philosopher ... in "an operation according to perfect virtue"').
st_cite(corpus_cuius_sit_gravis_administratio_avertit_mentem_a_visione, 'si tale sit corpus, cuius sit difficilis et gravis administratio, sicut caro quae corrumpitur et aggravat animam, avertitur mens ab illa visione summi caeli', '"if body be such, that the governance thereof is difficult and burdensome, like unto flesh which is corruptible and weighs upon the soul, the mind is turned away from that vision of the highest heaven."').
st_cite(ad_beatitudinem_perfectam_requiritur_perfecta_dispositio_corporis_antecedenter, 'Et ideo dicendum est quod ad beatitudinem omnibus modis perfectam, requiritur perfecta dispositio corporis et antecedenter et consequenter', 'Consequently, we must say that perfect disposition of the body is necessary, both antecedently and consequently, for that Happiness which is in all ways perfect').

%   ================================================================
%   a.7  Utrum ad beatitudinem requirantur aliqua exteriora bona.

conclusio(st(i_ii, 4, 7), prop(e, exteriora_bona, requisitum_ad_beatitudinem_perfectam)).
conclusio(st(i_ii, 4, 7), prop(a, exteriora_bona, requisitum_ad_beatitudinem_imperfectam)).

%   Obj 1: what is promised the saints as reward belongs to happiness;
%   external goods are promised them, food and drink, riches and a
%   kingdom.
ratio(st(i_ii, 4, 7), obj(1),
      [ quod_in_praemium_sanctis_promittitur_ad_beatitudinem_pertinet - prop(a, promissum_sanctis_pro_praemio, requisitum_ad_beatitudinem_perfectam),
        sanctis_repromittuntur_exteriora_bona - prop(a, exteriora_bona, promissum_sanctis_pro_praemio) ],
      prop(a, exteriora_bona, requisitum_ad_beatitudinem_perfectam)).
%   Obj 2: happiness is the aggregate of all goods; external goods are
%   some of man's goods, though the least.
ratio(st(i_ii, 4, 7), obj(2),
      [ beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_exteriora - prop(a, bonum_ipsius_hominis, requisitum_ad_beatitudinem_perfectam),
        exteriora_sunt_aliqua_hominis_bona_licet_minima - prop(a, exteriora_bona, bonum_ipsius_hominis) ],
      prop(a, exteriora_bona, requisitum_ad_beatitudinem_perfectam)).
%   Obj 3: your reward is very great in heaven; and to be in heaven is
%   to be in a place.
ratio(st(i_ii, 4, 7), obj(3),
      [ merces_vestra_multa_est_in_caelis - prop(a, in_quo_est_merces_sanctorum, requisitum_ad_beatitudinem_perfectam),
        esse_in_caelis_significat_esse_in_loco - prop(a, locus_exterior, in_quo_est_merces_sanctorum) ],
      prop(a, locus_exterior, requisitum_ad_beatitudinem_perfectam)).
%   Sed contra: what have I in heaven, and besides Thee what do I desire
%   upon earth? It is good for me to adhere to my God.
ratio(st(i_ii, 4, 7), sed_contra,
      [ nihil_aliud_volo_nisi_mihi_adhaerere_deo - prop(a, requisitum_ad_beatitudinem_perfectam, adhaerere_deo),
        implicitum_exteriora_bona_non_sunt_adhaerere_deo - prop(e, exteriora_bona, adhaerere_deo) ],
      prop(e, exteriora_bona, requisitum_ad_beatitudinem_perfectam)).
%   All external goods serve the animal body or operations done by it;
%   perfect happiness will be in the soul without the body, or in the
%   soul united to a body no longer animal but spiritual.
ratio(st(i_ii, 4, 7), respondeo,
      [ omnia_bona_exteriora_requiruntur_ad_sustentationem_animalis_corporis - prop(a, exteriora_bona, ordinatum_ad_vitam_animalem),
        perfecta_beatitudo_erit_in_anima_sine_corpore_vel_corpori_spirituali_unita - prop(e, ordinatum_ad_vitam_animalem, requisitum_ad_beatitudinem_perfectam) ],
      prop(e, exteriora_bona, requisitum_ad_beatitudinem_perfectam)).
%   For imperfect happiness external goods are required as instruments
%   of the operation of virtue in which it consists.
ratio(st(i_ii, 4, 7), respondeo(2),
      [ indiget_homo_in_hac_vita_necessariis_corporis - prop(a, exteriora_bona, instrumentum_operationis_virtutis),
        ad_beatitudinem_imperfectam_requiruntur_exteriora_bona_instrumentaliter - prop(a, instrumentum_operationis_virtutis, requisitum_ad_beatitudinem_imperfectam) ],
      prop(a, exteriora_bona, requisitum_ad_beatitudinem_imperfectam)).
%   Ad 3: a bodily place, the empyrean heaven, will be given the blessed,
%   not as a need of happiness but for a certain fitness and adornment.
ratio(st(i_ii, 4, 7), ad(3),
      [ locus_corporeus_aderit_beatis_secundum_congruentiam_et_decorem - prop(a, locus_exterior, adiunctum_secundum_congruentiam),
        non_propter_necessitatem_beatitudinis - prop(e, adiunctum_secundum_congruentiam, requisitum_ad_beatitudinem_perfectam) ],
      prop(e, locus_exterior, requisitum_ad_beatitudinem_perfectam)).

%   Ad 1: the bodily promises of Scripture are to be understood
%   metaphorically: food and drink for the delight of happiness, riches
%   for God's sufficiency to man, the kingdom for man's exaltation to
%   union with God.
solutio(st(i_ii, 4, 7), 1, distinguo(sanctis_repromittuntur_exteriora_bona, sensus(metaphorice_intellecta), sensus(proprie_intellecta))).
%   Ad 2: goods serving the animal life do not belong to the spiritual
%   life; yet there all goods are gathered, since whatever good is in
%   them is had whole in the supreme fount of goods.
solutio(st(i_ii, 4, 7), 2, distinguo(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_exteriora, sensus(quantum_ad_bonum_eorum_habitum_in_summo_fonte_bonorum), sensus(quantum_ad_ipsa_bona_deservientia_animali_vitae))).
%   Ad 3: the reward is not said to be in the bodily heavens; by the
%   heavens is meant the height of spiritual goods.
solutio(st(i_ii, 4, 7), 3, distinguo(esse_in_caelis_significat_esse_in_loco, sensus(secundum_quandam_congruentiam_et_decorem), sensus(quasi_merces_sanctorum_sit_in_corporeis_caelis))).

st_cite(quod_in_praemium_sanctis_promittitur_ad_beatitudinem_pertinet, 'Quod enim in praemium sanctis promittitur, ad beatitudinem pertinet', 'For that which is promised the saints for reward, belongs to Happiness').
st_cite(sanctis_repromittuntur_exteriora_bona, 'Sed sanctis repromittuntur exteriora bona, sicut cibus et potus, divitiae et regnum', 'But external goods are promised the saints; for instance, food and drink, wealth and a kingdom').
st_cite(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus_exteriora, 'secundum Boetium, in III de Consol., beatitudo est status omnium bonorum aggregatione perfectus', 'according to Boethius ...: happiness is "a state made perfect by the aggregate of all good things."').
st_cite(exteriora_sunt_aliqua_hominis_bona_licet_minima, 'Sed exteriora sunt aliqua hominis bona, licet minima, ut Augustinus dicit', 'But some of man''s goods are external, although they be of least account, as Augustine says').
st_cite(merces_vestra_multa_est_in_caelis, 'dominus, Matth. V, dicit, merces vestra multa est in caelis', 'Our Lord said ...: "Your reward is very great in heaven."').
st_cite(esse_in_caelis_significat_esse_in_loco, 'Sed esse in caelis significat esse in loco', 'But to be in heaven implies being in a place').
st_cite(nihil_aliud_volo_nisi_mihi_adhaerere_deo, 'dicitur in Psalmo LXXII, quid enim mihi est in caelo? Et a te quid volui super terram? Quasi dicat, nihil aliud volo nisi hoc quod sequitur, mihi adhaerere Deo bonum est', 'It is written ...: "For what have I in heaven? and besides Thee what do I desire upon earth?" As though to say: "I desire nothing but this,"').
st_cite(implicitum_exteriora_bona_non_sunt_adhaerere_deo, '(implicitum:) Ergo nihil aliud exterius ad beatitudinem requiritur', '(implicit:) Therefore nothing further external is necessary for Happiness').
st_cite(omnia_bona_exteriora_requiruntur_ad_sustentationem_animalis_corporis, 'omnia huiusmodi bona exteriora vel requiruntur ad sustentationem animalis corporis; vel requiruntur ad aliquas operationes quas per animale corpus exercemus', 'all suchlike external goods are requisite either for the support of the animal body; or for certain operations which belong to human life, which we perform by means of the animal body').
st_cite(perfecta_beatitudo_erit_in_anima_sine_corpore_vel_corpori_spirituali_unita, 'Illa autem perfecta beatitudo quae in visione Dei consistit, vel erit in anima sine corpore; vel erit in anima corpori unita non iam animali, sed spirituali', 'whereas that perfect Happiness which consists in seeing God, will be either in the soul separated from the body, or in the soul united to the body then no longer animal but spiritual').
st_cite(indiget_homo_in_hac_vita_necessariis_corporis, 'Indiget enim homo in hac vita necessariis corporis tam ad operationem virtutis contemplativae quam etiam ad operationem virtutis activae', 'For man needs in this life, the necessaries of the body, both for the operation of contemplative virtue, and for the operation of active virtue').
st_cite(ad_beatitudinem_imperfectam_requiruntur_exteriora_bona_instrumentaliter, 'ad beatitudinem imperfectam, qualis in hac vita potest haberi, requiruntur exteriora bona, non quasi de essentia beatitudinis existentia, sed quasi instrumentaliter deservientia beatitudini, quae consistit in operatione virtutis', 'For imperfect happiness, such as can be had in this life, external goods are necessary, not as belonging to the essence of happiness, but by serving as instruments to happiness, which consists in an operation of virtue').
st_cite(locus_corporeus_aderit_beatis_secundum_congruentiam_et_decorem, 'Nihilominus tamen locus corporeus, scilicet caelum Empyreum, aderit beatis', 'Nevertheless a bodily place, viz. the empyrean heaven, will be appointed to the Blessed').
st_cite(non_propter_necessitatem_beatitudinis, 'non propter necessitatem beatitudinis, sed secundum quandam congruentiam et decorem', 'not as a need of Happiness, but by reason of a certain fitness and adornment').

%   ================================================================
%   a.8  Utrum ad beatitudinem requiratur societas amicorum.

conclusio(st(i_ii, 4, 8), prop(e, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).
conclusio(st(i_ii, 4, 8), prop(a, societas_amicorum, requisitum_ad_beatitudinem_imperfectam)).

%   Obj 1: future happiness is called glory; and glory consists in man's
%   good being brought to the notice of many.
ratio(st(i_ii, 4, 8), obj(1),
      [ gloria_consistit_in_hoc_quod_bonum_hominis_ad_notitiam_multorum_deducitur - prop(a, per_quod_bonum_hominis_ad_notitiam_multorum_deducitur, requisitum_ad_beatitudinem_perfectam),
        implicitum_societas_amicorum_deducit_bonum_ad_notitiam_multorum - prop(a, societas_amicorum, per_quod_bonum_hominis_ad_notitiam_multorum_deducitur) ],
      prop(a, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).
%   Obj 2: no good is possessed with delight without a companion; and
%   delight is required for happiness.
ratio(st(i_ii, 4, 8), obj(2),
      [ nullius_boni_sine_consortio_iucunda_est_possessio - prop(a, societas_amicorum, requisitum_ad_delectationem),
        ad_beatitudinem_requiritur_delectatio - prop(a, requisitum_ad_delectationem, requisitum_ad_beatitudinem_perfectam) ],
      prop(a, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).
%   Obj 3: charity is perfected in happiness; and charity extends to the
%   love of God and of neighbour.
ratio(st(i_ii, 4, 8), obj(3),
      [ caritas_in_beatitudine_perficitur_et_se_extendit_ad_proximum - prop(a, requisitum_ad_dilectionem_proximi, requisitum_ad_beatitudinem_perfectam),
        implicitum_societas_amicorum_requiritur_ad_dilectionem_proximi - prop(a, societas_amicorum, requisitum_ad_dilectionem_proximi) ],
      prop(a, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).
%   Sed contra: all good things came to me together with her, divine
%   wisdom, which consists in the contemplation of God.
ratio(st(i_ii, 4, 8), sed_contra,
      [ venerunt_mihi_omnia_bona_pariter_cum_illa - prop(a, requisitum_ad_beatitudinem_perfectam, contemplatio_dei),
        implicitum_societas_amicorum_non_est_contemplatio_dei - prop(e, societas_amicorum, contemplatio_dei) ],
      prop(e, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).
%   In perfect happiness man has the whole fulness of his perfection in
%   God: the spiritual creature is helped to happiness only inwardly, by
%   the Creator; outwardly, if at all, only by the fellowship of seeing
%   one another.
ratio(st(i_ii, 4, 8), respondeo,
      [ creatura_spiritualis_non_nisi_intrinsecus_adiuvatur_a_creatore - prop(e, adiuvans_extrinsecus, requisitum_ad_beatitudinem_perfectam),
        extrinsecus_fortasse_hoc_solo_adiuvatur_quod_invicem_vident - prop(a, societas_amicorum, adiuvans_extrinsecus) ],
      prop(e, societas_amicorum, requisitum_ad_beatitudinem_perfectam)).
%   In this life the happy man needs friends for good operation, to do
%   them good, delight in their well-doing, and be helped by them.
ratio(st(i_ii, 4, 8), respondeo(2),
      [ indiget_homo_ad_bene_operandum_auxilio_amicorum - prop(a, societas_amicorum, auxilium_ad_bene_operandum),
        felix_indiget_amicis_propter_bonam_operationem - prop(a, auxilium_ad_bene_operandum, requisitum_ad_beatitudinem_imperfectam) ],
      prop(a, societas_amicorum, requisitum_ad_beatitudinem_imperfectam)).

%   Ad 1: the glory essential to happiness is what man has not with man
%   but with God.
solutio(st(i_ii, 4, 8), 1, distinguo(gloria_consistit_in_hoc_quod_bonum_hominis_ad_notitiam_multorum_deducitur, sensus(de_gloria_quam_habet_homo_apud_deum), sensus(de_gloria_quam_habet_homo_apud_hominem))).
%   Ad 2: the saying holds when the good possessed is not fully
%   sufficient, which cannot be said here, since man has in God the
%   sufficiency of every good.
solutio(st(i_ii, 4, 8), 2, distinguo(nullius_boni_sine_consortio_iucunda_est_possessio, sensus(quando_in_bono_quod_habetur_non_est_plena_sufficientia), sensus(de_bono_in_quo_est_omnis_boni_sufficientia))).
%   Ad 3: the perfection of charity is essential to happiness as to the
%   love of God, not of neighbour; friendship is as it were concomitant.
solutio(st(i_ii, 4, 8), 3, distinguo(caritas_in_beatitudine_perficitur_et_se_extendit_ad_proximum, sensus(concomitanter_supposito_proximo), sensus(essentialiter_sicut_dilectio_dei))).

st_cite(gloria_consistit_in_hoc_quod_bonum_hominis_ad_notitiam_multorum_deducitur, 'Futura enim beatitudo in Scripturis frequenter nomine gloriae designatur. Sed gloria consistit in hoc quod bonum hominis ad notitiam multorum deducitur', 'For future Happiness is frequently designated by Scripture under the name of "glory." But glory consists in man''s good being brought to the notice of many').
st_cite(implicitum_societas_amicorum_deducit_bonum_ad_notitiam_multorum, '(implicitum:) Ergo ad beatitudinem requiritur societas amicorum', '(implicit:) Therefore the fellowship of friends is necessary for Happiness').
st_cite(nullius_boni_sine_consortio_iucunda_est_possessio, 'Boetius dicit quod nullius boni sine consortio iucunda est possessio', 'Boethius ... says that "there is no delight in possessing any good whatever, without someone to share it with us."').
st_cite(ad_beatitudinem_requiritur_delectatio, 'Sed ad beatitudinem requiritur delectatio', 'But delight is necessary for Happiness').
st_cite(caritas_in_beatitudine_perficitur_et_se_extendit_ad_proximum, 'caritas in beatitudine perficitur. Sed caritas se extendit ad dilectionem Dei et proximi', 'charity is perfected in Happiness. But charity includes the love of God and of our neighbor').
st_cite(implicitum_societas_amicorum_requiritur_ad_dilectionem_proximi, '(implicitum:) Ergo videtur quod ad beatitudinem requiratur societas amicorum', '(implicit:) Therefore it seems that fellowship of friends is necessary for Happiness').
st_cite(venerunt_mihi_omnia_bona_pariter_cum_illa, 'dicitur Sap. VII, venerunt mihi omnia bona pariter cum illa, scilicet cum divina sapientia, quae consistit in contemplatione Dei', 'It is written ...: "All good things came to me together with her," i.e. with divine wisdom, which consists in contemplating God').
st_cite(implicitum_societas_amicorum_non_est_contemplatio_dei, '(implicitum:) Et sic ad beatitudinem nihil aliud requiritur', '(implicit:) Consequently nothing else is necessary for Happiness').
st_cite(creatura_spiritualis_non_nisi_intrinsecus_adiuvatur_a_creatore, 'quia homo habet totam plenitudinem suae perfectionis in Deo ... creatura spiritualis, ad hoc quod beata sit, non nisi intrinsecus adiuvatur aeternitate, veritate, caritate creatoris', 'since man has the entire fulness of his perfection in God ... "the spiritual creatures receive no other interior aid to happiness than the eternity, truth, and charity of the Creator').
st_cite(extrinsecus_fortasse_hoc_solo_adiuvatur_quod_invicem_vident, 'Extrinsecus vero, si adiuvari dicenda est, fortasse hoc solo adiuvatur, quod invicem vident, et de sua societate gaudent in Deo', 'But if they can be said to be helped from without, perhaps it is only by this that they see one another and rejoice in God, at their fellowship').
st_cite(indiget_homo_ad_bene_operandum_auxilio_amicorum, 'Indiget enim homo ad bene operandum auxilio amicorum, tam in operibus vitae activae, quam in operibus vitae contemplativae', 'For in order that man may do well, whether in the works of the active life, or in those of the contemplative life, he needs the fellowship of friends').
st_cite(felix_indiget_amicis_propter_bonam_operationem, 'si loquamur de felicitate praesentis vitae, sicut philosophus dicit in IX Ethic., felix indiget amicis ... sed propter bonam operationem', 'If we speak of the happiness of this life, the happy man needs friends, as the Philosopher says ... but for the purpose of a good operation').
