/*  summa/prima_secundae/q005.pl -- I-II q.5, the attainment of happiness.

    De adeptione beatitudinis: man can attain happiness (a.1), and one
    man can be happier than another as to its enjoyment, though not as
    to its object (a.2); true happiness cannot be had in this life
    (a.3); perfect happiness cannot be lost, though that of this life
    can (a.4); man cannot attain final happiness by his natural powers
    (a.5), nor through the action of any creature, but from God alone
    (a.6); good works are required for it (a.7); and every man desires
    happiness according to its general notion (a.8).
    Texts are in summa/data/prima_secundae/q005.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homo possit consequi beatitudinem.

conclusio(st(i_ii, 5, 1), prop(a, homo, potens_beatitudinem_adipisci)).

%   Obj 1: as the rational is above the sensible, so the intellectual is
%   above the rational; brutes cannot reach the end of rational nature,
%   so neither can man reach the end of intellectual nature.
ratio(st(i_ii, 5, 1), obj(1),
      [ bruta_animalia_non_possunt_pervenire_ad_finem_rationalis_naturae - prop(e, animal_brutum, potens_pervenire_ad_finem_rationalis_naturae),
        ergo_nec_homo_potest_pervenire_ad_finem_intellectualis_naturae - if(prop(e, animal_brutum, potens_pervenire_ad_finem_rationalis_naturae), prop(e, homo, potens_beatitudinem_adipisci)) ],
      prop(e, homo, potens_beatitudinem_adipisci)).
%   Obj 2: true happiness consists in seeing God, Who is pure truth; but
%   it is connatural to man to see truth in material things.
ratio(st(i_ii, 5, 1), obj(2),
      [ beatitudo_vera_consistit_in_visione_dei_qui_est_veritas_pura - prop(a, potens_beatitudinem_adipisci, potens_videre_deum_qui_est_veritas_pura),
        homini_est_connaturale_ut_veritatem_intueatur_in_rebus_materialibus - prop(e, homo, potens_videre_deum_qui_est_veritas_pura) ],
      prop(e, homo, potens_beatitudinem_adipisci)).
%   Obj 3: no one reaches the top without surmounting the middle; and the
%   angelic nature, which man cannot surmount, lies between God and man.
ratio(st(i_ii, 5, 1), obj(3),
      [ aliquis_non_potest_pervenire_ad_summum_nisi_transcendat_media - prop(a, potens_beatitudinem_adipisci, transcendens_naturam_angelicam),
        natura_angelica_quam_homo_transcendere_non_potest - prop(e, homo, transcendens_naturam_angelicam) ],
      prop(e, homo, potens_beatitudinem_adipisci)).
%   Sed contra: "Blessed is the man whom Thou shalt instruct, O Lord."
ratio(st(i_ii, 5, 1), sed_contra,
      [ beatus_homo_quem_tu_erudieris_domine - prop(a, homo, quem_scriptura_beatum_dicit),
        implicitum_quem_scriptura_beatum_dicit_potest_beatitudinem_adipisci - prop(a, quem_scriptura_beatum_dicit, potens_beatitudinem_adipisci) ],
      prop(a, homo, potens_beatitudinem_adipisci)).
%   Whoever is capable of the perfect good can attain happiness; and man
%   is, since his intellect can apprehend the universal and perfect good
%   and his will can desire it.
ratio(st(i_ii, 5, 1), respondeo,
      [ homo_perfecti_boni_est_capax - prop(a, homo, capax_perfecti_boni),
        quicumque_est_capax_perfecti_boni_potest_ad_beatitudinem_pervenire - prop(a, capax_perfecti_boni, potens_beatitudinem_adipisci) ],
      prop(a, homo, potens_beatitudinem_adipisci)).
%   Again: man is capable of the vision of the divine essence, in which
%   his perfect happiness consists.
ratio(st(i_ii, 5, 1), respondeo(2),
      [ homo_est_capax_visionis_divinae_essentiae - prop(a, homo, capax_visionis_divinae_essentiae),
        in_qua_visione_perfecta_hominis_beatitudo_consistit - prop(a, capax_visionis_divinae_essentiae, potens_beatitudinem_adipisci) ],
      prop(a, homo, potens_beatitudinem_adipisci)).
%   Ad 1: the intellectual exceeds the rational only as to the mode of
%   knowing the same intelligible truth, which reason reaches by a kind
%   of movement; so the rational nature can attain happiness.
ratio(st(i_ii, 5, 1), ad(1),
      [ intellectualis_natura_excedit_rationalem_quantum_ad_modum_cognoscendi - prop(a, homo, cognoscens_eandem_veritatem_quam_intellectualis_natura_apprehendit),
        ratio_per_quendam_motum_pertingit_ad_id_quod_intellectus_apprehendit - prop(a, cognoscens_eandem_veritatem_quam_intellectualis_natura_apprehendit, potens_beatitudinem_adipisci) ],
      prop(a, homo, potens_beatitudinem_adipisci)).

solutio(st(i_ii, 5, 1), 1, nego(ergo_nec_homo_potest_pervenire_ad_finem_intellectualis_naturae)).
%   Ad 2: the connatural way of knowing through phantasms belongs to man
%   in the present state of life; after it he has another.
solutio(st(i_ii, 5, 1), 2, distinguo(homini_est_connaturale_ut_veritatem_intueatur_in_rebus_materialibus, sensus(secundum_statum_praesentis_vitae), sensus(post_huius_vitae_statum))).
%   Ad 3: man cannot surmount the angels in the degree of nature, but he
%   can by the operation of the intellect.
solutio(st(i_ii, 5, 1), 3, distinguo(natura_angelica_quam_homo_transcendere_non_potest, sensus(gradu_naturae_ut_naturaliter_sit_eis_superior), sensus(per_operationem_intellectus_dum_intelligit_aliquid_super_angelos_esse))).

st_cite(bruta_animalia_non_possunt_pervenire_ad_finem_rationalis_naturae, 'Sed bruta animalia, quae habent naturam sensibilem tantum, non possunt pervenire ad finem rationalis naturae', 'But irrational animals that have the sensitive nature only, cannot attain the end of the rational nature').
st_cite(ergo_nec_homo_potest_pervenire_ad_finem_intellectualis_naturae, 'Sicut enim natura rationalis est supra sensibilem ita natura intellectualis est supra rationalem ... Ergo nec homo, qui est rationalis naturae, potest pervenire ad finem intellectualis naturae, qui est beatitudo', 'For just as the rational is above the sensible nature, so the intellectual is above the rational ... Therefore neither can man, who is of rational nature, attain the end of the intellectual nature, which is Happiness').
st_cite(beatitudo_vera_consistit_in_visione_dei_qui_est_veritas_pura, 'beatitudo vera consistit in visione Dei, qui est veritas pura', 'True Happiness consists in seeing God, Who is pure Truth').
st_cite(homini_est_connaturale_ut_veritatem_intueatur_in_rebus_materialibus, 'Sed homini est connaturale ut veritatem intueatur in rebus materialibus, unde species intelligibiles in phantasmatibus intelligit', 'But from his very nature, man considers truth in material things: wherefore "he understands the intelligible species in the phantasm"').
st_cite(aliquis_non_potest_pervenire_ad_summum_nisi_transcendat_media, 'beatitudo consistit in adeptione summi boni. Sed aliquis non potest pervenire ad summum, nisi transcendat media', 'Happiness consists in attaining the Sovereign Good. But we cannot arrive at the top without surmounting the middle').
st_cite(natura_angelica_quam_homo_transcendere_non_potest, 'Cum igitur inter Deum et naturam humanam media sit natura angelica, quam homo transcendere non potest', 'Since, therefore, the angelic nature through which man cannot mount is midway between God and human nature').
st_cite(beatus_homo_quem_tu_erudieris_domine, 'dicitur in Psalmo XCIII, beatus homo quem tu erudieris, domine', 'It is written (Ps. 93:12): "Blessed is the man whom Thou shalt instruct, O Lord."').
st_cite(implicitum_quem_scriptura_beatum_dicit_potest_beatitudinem_adipisci, '(implicitum:) quem Scriptura beatum dicit, potest beatitudinem adipisci', '(implicit:) he whom Scripture calls blessed can attain happiness').
st_cite(homo_perfecti_boni_est_capax, 'Quod autem homo perfecti boni sit capax, ex hoc apparet, quia et eius intellectus apprehendere potest universale et perfectum bonum, et eius voluntas appetere illud', 'Now, that man is capable of the Perfect Good, is proved both because his intellect can apprehend the universal and perfect good, and because his will can desire it').
st_cite(quicumque_est_capax_perfecti_boni_potest_ad_beatitudinem_pervenire, 'beatitudo nominat adeptionem perfecti boni. Quicumque ergo est capax perfecti boni, potest ad beatitudinem pervenire', 'Happiness is the attainment of the Perfect Good. Whoever, therefore, is capable of the Perfect Good can attain Happiness').
st_cite(homo_est_capax_visionis_divinae_essentiae, 'Apparet etiam idem ex hoc quod homo est capax visionis divinae essentiae', 'This can be proved again from the fact that man is capable of seeing God').
st_cite(in_qua_visione_perfecta_hominis_beatitudo_consistit, 'in qua quidem visione perfectam hominis beatitudinem consistere diximus', 'in which vision, as we stated above ... man''s perfect Happiness consists').
st_cite(intellectualis_natura_excedit_rationalem_quantum_ad_modum_cognoscendi, 'Sed intellectualis natura excedit rationalem quantum ad modum cognoscendi eandem intelligibilem veritatem', 'But the intellectual surpasses the rational nature, as to the mode of knowing the same intelligible truth').
st_cite(ratio_per_quendam_motum_pertingit_ad_id_quod_intellectus_apprehendit, 'Et ideo ad id quod intellectus apprehendit, ratio per quendam motum pertingit. Unde rationalis natura consequi potest beatitudinem, quae est perfectio intellectualis naturae', 'Therefore reason arrives by a kind of movement at that which the intellect grasps. Consequently the rational nature can attain Happiness, which is the perfection of the intellectual nature').

%   ================================================================
%   a.2  Utrum unus homo possit esse beatior altero.

conclusio(st(i_ii, 5, 2), prop(a, beatitudo_hominis, in_uno_maior_quam_in_alio)).
conclusio(st(i_ii, 5, 2), prop(e, beatitudo_quantum_ad_obiectum, in_uno_maior_quam_in_alio)).

%   Obj 1: happiness is the reward of virtue; and an equal reward is
%   given for all works of virtue (each received a penny).
ratio(st(i_ii, 5, 2), obj(1),
      [ beatitudo_enim_est_praemium_virtutis - prop(a, beatitudo_hominis, praemium_virtutis),
        pro_operibus_virtutum_omnibus_aequalis_merces_redditur - prop(e, praemium_virtutis, in_uno_maior_quam_in_alio) ],
      prop(e, beatitudo_hominis, in_uno_maior_quam_in_alio)).
%   Obj 2: happiness is the supreme good; nothing can be greater than
%   the supreme.
ratio(st(i_ii, 5, 2), obj(2),
      [ praeterea_beatitudo_est_summum_bonum - prop(a, beatitudo_hominis, summum_bonum),
        summo_non_potest_esse_aliquid_maius - prop(e, summum_bonum, in_uno_maior_quam_in_alio) ],
      prop(e, beatitudo_hominis, in_uno_maior_quam_in_alio)).
%   Obj 3: happiness sets desire at rest; if a greater happiness could
%   be, the less happy would lack some good.
ratio(st(i_ii, 5, 2), obj(3),
      [ beatitudo_desiderium_hominis_quietat - prop(e, beatus, carens_aliquo_bono_quod_suppleri_possit),
        si_alia_maior_beatitudo_esse_posset_beato_aliquod_bonum_deesset - if(prop(a, beatitudo_hominis, in_uno_maior_quam_in_alio), prop(i, beatus, carens_aliquo_bono_quod_suppleri_possit)) ],
      prop(e, beatitudo_hominis, in_uno_maior_quam_in_alio)).
%   Sed contra: the many mansions are the diverse dignities of merit in
%   eternal life; and that dignity is happiness itself.
ratio(st(i_ii, 5, 2), sed_contra,
      [ dignitas_vitae_aeternae_quae_pro_merito_datur_est_ipsa_beatitudo - prop(a, beatitudo_hominis, dignitas_vitae_aeternae_quae_pro_merito_datur),
        mansiones_multae_sunt_diversae_meritorum_dignitates - prop(a, dignitas_vitae_aeternae_quae_pro_merito_datur, in_uno_maior_quam_in_alio) ],
      prop(a, beatitudo_hominis, in_uno_maior_quam_in_alio)).
%   As to the attainment or enjoyment of the good, one can be happier
%   than another: the more one enjoys it, the happier he is.
ratio(st(i_ii, 5, 2), respondeo,
      [ in_ratione_beatitudinis_includitur_adeptio_vel_fruitio_summi_boni - prop(a, beatitudo_hominis, fruitio_summi_boni),
        quanto_magis_hoc_bono_fruitur_tanto_beatior_est - prop(a, fruitio_summi_boni, in_uno_maior_quam_in_alio) ],
      prop(a, beatitudo_hominis, in_uno_maior_quam_in_alio)).
%   As to the good itself, its object and cause, one happiness cannot be
%   greater than another, since there is but one sovereign good, God.
ratio(st(i_ii, 5, 2), respondeo(2),
      [ ipsum_bonum_quod_est_beatitudinis_obiectum_est_deus - prop(a, beatitudo_quantum_ad_obiectum, god),
        non_est_nisi_unum_summum_bonum - prop(e, god, in_uno_maior_quam_in_alio) ],
      prop(e, beatitudo_quantum_ad_obiectum, in_uno_maior_quam_in_alio)).
%   Ad 3: none of the blessed lacks any desirable good, since they have
%   the infinite good itself.
ratio(st(i_ii, 5, 2), ad(3),
      [ nulli_beato_deest_aliquod_bonum_desiderandum - prop(a, beatus, habens_ipsum_bonum_infinitum),
        implicitum_qui_habet_bonum_infinitum_nullo_bono_caret - prop(e, habens_ipsum_bonum_infinitum, carens_aliquo_bono_quod_suppleri_possit) ],
      prop(e, beatus, carens_aliquo_bono_quod_suppleri_possit)).

%   Ad 1: the one penny signifies that happiness is one in its object;
%   the many mansions, its diversity in degrees of enjoyment.
solutio(st(i_ii, 5, 2), 1, distinguo(pro_operibus_virtutum_omnibus_aequalis_merces_redditur, sensus(unitas_beatitudinis_ex_parte_obiecti), sensus(secundum_diversum_gradum_fruitionis))).
%   Ad 2: happiness is called the supreme good as the perfect possession
%   or enjoyment of the supreme good.
solutio(st(i_ii, 5, 2), 2, distinguo(praeterea_beatitudo_est_summum_bonum, sensus(inquantum_est_summi_boni_perfecta_possessio_sive_fruitio), sensus(quasi_sit_ipsum_summum_bonum))).
%   Ad 3: one is happier than another by diverse participation of the
%   same good, not by lacking some good.
solutio(st(i_ii, 5, 2), 3, nego(si_alia_maior_beatitudo_esse_posset_beato_aliquod_bonum_deesset)).

st_cite(beatitudo_enim_est_praemium_virtutis, 'Beatitudo enim est praemium virtutis, ut philosophus dicit in I Ethic.', 'For Happiness is "the reward of virtue," as the Philosopher says').
st_cite(pro_operibus_virtutum_omnibus_aequalis_merces_redditur, 'Sed pro operibus virtutum omnibus aequalis merces redditur, dicitur enim Matth. XX, quod omnes qui operati sunt in vinea, acceperunt singulos denarios', 'But equal reward is given for all the works of virtue; because it is written (Mt. 20:10) that all who labor in the vineyard "received every man a penny"').
st_cite(praeterea_beatitudo_est_summum_bonum, 'beatitudo est summum bonum', 'Happiness is the supreme good').
st_cite(summo_non_potest_esse_aliquid_maius, 'Sed summo non potest esse aliquid maius', 'But nothing can surpass the supreme').
st_cite(beatitudo_desiderium_hominis_quietat, 'beatitudo, cum sit perfectum et sufficiens bonum, desiderium hominis quietat', 'since Happiness is "the perfect and sufficient good" ... it brings rest to man''s desire').
st_cite(si_alia_maior_beatitudo_esse_posset_beato_aliquod_bonum_deesset, 'Sed non quietatur desiderium, si aliquod bonum deest quod suppleri possit. Si autem nihil deest quod suppleri possit, non poterit esse aliquid aliud maius bonum. Ergo ... si est beatus, non potest alia maior beatitudo esse', 'But his desire is not at rest, if he yet lacks some good that can be got. And if he lack nothing that he can get, there can be no still greater good. Therefore ... if he be happy, no other Happiness can be greater').
st_cite(dignitas_vitae_aeternae_quae_pro_merito_datur_est_ipsa_beatitudo, 'Dignitas autem vitae aeternae, quae pro merito datur, est ipsa beatitudo', 'But the dignity of eternal life which is given according to merit, is Happiness itself').
st_cite(mansiones_multae_sunt_diversae_meritorum_dignitates, 'in domo patris mei mansiones multae sunt; per quas, ut Augustinus dicit, diversae meritorum dignitates intelliguntur in vita aeterna', '"In My Father''s house there are many mansions"; which, according to Augustine ... signify "the diverse dignities of merits in the one eternal life."').
st_cite(in_ratione_beatitudinis_includitur_adeptio_vel_fruitio_summi_boni, 'in ratione beatitudinis duo includuntur, scilicet ipse finis ultimus, qui est summum bonum; et adeptio vel fruitio ipsius boni', 'Happiness implies two things, to wit, the last end itself, i.e. the Sovereign Good; and the attainment or enjoyment of that same Good').
st_cite(quanto_magis_hoc_bono_fruitur_tanto_beatior_est, 'Sed quantum ad adeptionem huiusmodi boni vel fruitionem, potest aliquis alio esse beatior, quia quanto magis hoc bono fruitur, tanto beatior est', 'But as to the attainment or enjoyment of this Good, one man can be happier than another; because the more a man enjoys this Good the happier he is').
st_cite(ipsum_bonum_quod_est_beatitudinis_obiectum_est_deus, 'Quantum igitur ad ipsum bonum quod est beatitudinis obiectum et causa ... scilicet Deus, cuius fruitione homines sunt beati', 'As to that Good itself, Which is the object and cause of Happiness ... namely, God, by enjoying Whom, men are made happy').
st_cite(non_est_nisi_unum_summum_bonum, 'non potest esse una beatitudo alia maior, quia non est nisi unum summum bonum, scilicet Deus', 'one Happiness cannot be greater than another, since there is but one Sovereign Good, namely, God').
st_cite(nulli_beato_deest_aliquod_bonum_desiderandum, 'nulli beato deest aliquod bonum desiderandum, cum habeat ipsum bonum infinitum, quod est bonum omnis boni', 'None of the Blessed lacks any desirable good; since they have the Infinite Good Itself, Which is "the good of all good"').
st_cite(implicitum_qui_habet_bonum_infinitum_nullo_bono_caret, '(implicitum:) qui habet ipsum bonum infinitum, nullo bono caret quod suppleri possit', '(implicit:) he who has the infinite good itself lacks no good that can be got').

%   ================================================================
%   a.3  Utrum beatitudo possit haberi in hac vita.

conclusio(st(i_ii, 5, 3), prop(e, homo_in_hac_vita, capax_beatitudinis)).

%   Obj 1: "Blessed are the undefiled in the way"; and this happens in
%   this life.
ratio(st(i_ii, 5, 3), obj(1),
      [ beati_immaculati_in_via - prop(a, immaculatus_in_via, capax_beatitudinis),
        hoc_in_hac_vita_contingit - prop(a, homo_in_hac_vita, immaculatus_in_via) ],
      prop(a, homo_in_hac_vita, capax_beatitudinis)).
%   Obj 2: imperfect participation of the sovereign good does not take
%   away the notion of happiness; and in this life men participate in
%   it by knowing and loving God, albeit imperfectly.
ratio(st(i_ii, 5, 3), obj(2),
      [ imperfecta_participatio_summi_boni_non_adimit_rationem_beatitudinis - prop(a, imperfecte_participans_summum_bonum, capax_beatitudinis),
        in_hac_vita_homines_possunt_participare_summum_bonum - prop(a, homo_in_hac_vita, imperfecte_participans_summum_bonum) ],
      prop(a, homo_in_hac_vita, capax_beatitudinis)).
%   Obj 3: what many say cannot be wholly false; and many place
%   happiness in this life.
ratio(st(i_ii, 5, 3), obj(3),
      [ quod_a_pluribus_dicitur_non_potest_totaliter_falsum_esse - prop(e, dictum_a_pluribus, totaliter_falsum),
        plures_ponunt_beatitudinem_in_hac_vita - prop(a, positio_beatitudinis_in_hac_vita, dictum_a_pluribus),
        implicitum_ergo_aliquis_in_hac_vita_potest_esse_beatus - if(prop(e, positio_beatitudinis_in_hac_vita, totaliter_falsum), prop(a, homo_in_hac_vita, capax_beatitudinis)) ],
      prop(a, homo_in_hac_vita, capax_beatitudinis)).
%   Sed contra: man born of woman is filled with many miseries; and
%   happiness excludes misery.
ratio(st(i_ii, 5, 3), sed_contra,
      [ homo_natus_de_muliere_repletur_multis_miseriis - prop(a, homo_in_hac_vita, repletus_multis_miseriis),
        beatitudo_excludit_miseriam - prop(e, repletus_multis_miseriis, capax_beatitudinis) ],
      prop(e, homo_in_hac_vita, capax_beatitudinis)).
%   First, from the general notion: happiness excludes every evil, and
%   this life is subject to many unavoidable evils.
ratio(st(i_ii, 5, 3), respondeo,
      [ in_hac_vita_non_potest_omne_malum_excludi - prop(a, homo_in_hac_vita, subiectum_malis_quae_vitari_non_possunt),
        beatitudo_omne_malum_excludit - prop(e, subiectum_malis_quae_vitari_non_possunt, capax_beatitudinis) ],
      prop(e, homo_in_hac_vita, capax_beatitudinis)).
%   Happiness fulfils every desire, and the desire of good cannot be
%   satiated in this life, whose goods pass away.
ratio(st(i_ii, 5, 3), respondeo(2),
      [ desiderium_boni_in_hac_vita_satiari_non_potest - prop(a, homo_in_hac_vita, habens_desiderium_boni_non_satiatum),
        beatitudo_omne_desiderium_implet - prop(e, habens_desiderium_boni_non_satiatum, capax_beatitudinis) ],
      prop(e, homo_in_hac_vita, capax_beatitudinis)).
%   Secondly, from what happiness specially consists in, the vision of
%   the divine essence, which man cannot have in this life.
ratio(st(i_ii, 5, 3), respondeo(3),
      [ id_in_quo_specialiter_beatitudo_consistit_est_visio_divinae_essentiae - prop(a, capax_beatitudinis, cui_visio_divinae_essentiae_provenire_potest),
        visio_divinae_essentiae_non_potest_homini_provenire_in_hac_vita - prop(e, homo_in_hac_vita, cui_visio_divinae_essentiae_provenire_potest) ],
      prop(e, homo_in_hac_vita, capax_beatitudinis)).
%   Ad 3: men think there is some happiness in this life on account of
%   some likeness to true happiness, and so do not fail altogether.
ratio(st(i_ii, 5, 3), ad(3),
      [ homines_reputant_in_hac_vita_esse_aliquam_beatitudinem_propter_similitudinem - prop(a, positio_beatitudinis_in_hac_vita, fundatum_in_aliqua_similitudine_verae_beatitudinis),
        et_sic_non_ex_toto_in_sua_aestimatione_deficiunt - prop(e, fundatum_in_aliqua_similitudine_verae_beatitudinis, totaliter_falsum) ],
      prop(e, positio_beatitudinis_in_hac_vita, totaliter_falsum)).

%   Ad 1: some are called blessed in this life for the hope of happiness
%   or for some participation of it.
solutio(st(i_ii, 5, 3), 1, distinguo(beati_immaculati_in_via, sensus(propter_spem_vel_aliquam_participationem_beatitudinis), sensus(de_vera_et_perfecta_beatitudine))).
%   Ad 2: imperfection on the part of the participant leaves the true
%   notion of happiness; on the part of the object, not seen in its
%   essence, it takes it away.
solutio(st(i_ii, 5, 3), 2, distinguo(imperfecta_participatio_summi_boni_non_adimit_rationem_beatitudinis, sensus(de_imperfectione_ex_parte_participantis), sensus(de_imperfectione_ex_parte_obiecti_quod_secundum_sui_essentiam_non_videtur))).
solutio(st(i_ii, 5, 3), 3, nego(implicitum_ergo_aliquis_in_hac_vita_potest_esse_beatus)).

st_cite(beati_immaculati_in_via, 'Dicitur enim in Psalmo CXVIII, beati immaculati in via, qui ambulant in lege domini', 'For it is written (Ps. 118:1): "Blessed are the undefiled in the way, who walk in the law of the Lord."').
st_cite(hoc_in_hac_vita_contingit, 'Hoc autem in hac vita contingit', 'But this happens in this life').
st_cite(imperfecta_participatio_summi_boni_non_adimit_rationem_beatitudinis, 'imperfecta participatio summi boni non adimit rationem beatitudinis, alioquin unus non esset alio beatior', 'imperfect participation in the Sovereign Good does not destroy the nature of Happiness, otherwise one would not be happier than another').
st_cite(in_hac_vita_homines_possunt_participare_summum_bonum, 'Sed in hac vita homines possunt participare summum bonum, cognoscendo et amando Deum, licet imperfecte', 'But men can participate in the Sovereign Good in this life, by knowing and loving God, albeit imperfectly').
st_cite(quod_a_pluribus_dicitur_non_potest_totaliter_falsum_esse, 'quod a pluribus dicitur, non potest totaliter falsum esse, videtur enim esse naturale quod in pluribus est; natura autem non totaliter deficit', 'what is said by many cannot be altogether false: since what is in many, comes, apparently, from nature; and nature does not fail altogether').
st_cite(plures_ponunt_beatitudinem_in_hac_vita, 'Sed plures ponunt beatitudinem in hac vita, ut patet per illud Psalmi CXLIII, beatum dixerunt populum cui haec sunt', 'Now many say that Happiness can be had in this life, as appears from Ps. 143:15: "They have called the people happy that hath these things"').
st_cite(implicitum_ergo_aliquis_in_hac_vita_potest_esse_beatus, '(implicitum:) si id non est totaliter falsum, ergo aliquis in hac vita potest esse beatus', '(implicit:) if that is not altogether false, therefore one can be happy in this life').
st_cite(homo_natus_de_muliere_repletur_multis_miseriis, 'dicitur Iob XIV, homo natus de muliere, brevi vivens tempore, repletur multis miseriis', 'It is written (Job 14:1): "Man born of a woman, living for a short time, is filled with many miseries."').
st_cite(beatitudo_excludit_miseriam, 'Sed beatitudo excludit miseriam', 'But Happiness excludes misery').
st_cite(in_hac_vita_non_potest_omne_malum_excludi, 'In hac autem vita non potest omne malum excludi. Multis enim malis praesens vita subiacet, quae vitari non possunt', 'But in this life every evil cannot be excluded. For this present life is subject to many unavoidable evils').
st_cite(beatitudo_omne_malum_excludit, 'Nam beatitudo, cum sit perfectum et sufficiens bonum, omne malum excludit', 'For since happiness is a "perfect and sufficient good," it excludes every evil').
st_cite(desiderium_boni_in_hac_vita_satiari_non_potest, 'Similiter etiam desiderium boni in hac vita satiari non potest ... Bona autem praesentis vitae transitoria sunt, cum et ipsa vita transeat', 'Likewise neither can the desire for good be satiated in this life ... Now the goods of the present life pass away; since life itself passes away').
st_cite(beatitudo_omne_desiderium_implet, 'beatitudo ... omne desiderium implet', 'happiness ... fulfils every desire').
st_cite(id_in_quo_specialiter_beatitudo_consistit_est_visio_divinae_essentiae, 'si consideretur id in quo specialiter beatitudo consistit, scilicet visio divinae essentiae', 'from a consideration of the specific nature of Happiness, viz. the vision of the Divine Essence').
st_cite(visio_divinae_essentiae_non_potest_homini_provenire_in_hac_vita, 'quae non potest homini provenire in hac vita, ut in primo ostensum est', 'which man cannot obtain in this life, as was shown in the FP').
st_cite(homines_reputant_in_hac_vita_esse_aliquam_beatitudinem_propter_similitudinem, 'homines reputant in hac vita esse aliquam beatitudinem, propter aliquam similitudinem verae beatitudinis', 'Men esteem that there is some kind of happiness to be had in this life, on account of a certain likeness to true Happiness').
st_cite(et_sic_non_ex_toto_in_sua_aestimatione_deficiunt, 'Et sic non ex toto in sua aestimatione deficiunt', 'And thus they do not fail altogether in their estimate').

%   ================================================================
%   a.4  Utrum beatitudo adepta possit amitti.

conclusio(st(i_ii, 5, 4), prop(e, beatitudo_perfecta, amissibile)).
conclusio(st(i_ii, 5, 4), prop(a, beatitudo_imperfecta, amissibile)).

%   Obj 1: happiness is a perfection; every perfection is in the
%   perfectible according to its mode; and man is changeable.
ratio(st(i_ii, 5, 4), obj(1),
      [ beatitudo_est_perfectio_quaedam - prop(a, beatitudo_perfecta, perfectio_hominis),
        omnis_perfectio_inest_perfectibili_secundum_modum_ipsius - prop(a, perfectio_hominis, amissibile) ],
      prop(a, beatitudo_perfecta, amissibile)).
%   Obj 2: happiness consists in an act of the intellect, which is
%   subject to the will; and the will can be directed to opposites.
ratio(st(i_ii, 5, 4), obj(2),
      [ beatitudo_consistit_in_actione_intellectus_qui_subiacet_voluntati - prop(a, beatitudo_perfecta, actio_intellectus_subiacentis_voluntati),
        voluntas_se_habet_ad_opposita - prop(a, actio_intellectus_subiacentis_voluntati, amissibile) ],
      prop(a, beatitudo_perfecta, amissibile)).
%   Obj 3: the end corresponds to the beginning; and man's happiness has
%   a beginning.
ratio(st(i_ii, 5, 4), obj(3),
      [ principio_respondet_finis - prop(a, habens_principium, amissibile),
        beatitudo_hominis_habet_principium - prop(a, beatitudo_perfecta, habens_principium) ],
      prop(a, beatitudo_perfecta, amissibile)).
%   Sed contra: the just go into life everlasting, which is the
%   happiness of the saints; and what is eternal ceases not.
ratio(st(i_ii, 5, 4), sed_contra,
      [ ibunt_in_vitam_aeternam_quae_est_beatitudo_sanctorum - prop(a, beatitudo_perfecta, aeternum),
        quod_est_aeternum_non_deficit - prop(e, aeternum, amissibile) ],
      prop(e, beatitudo_perfecta, amissibile)).
%   Imperfect happiness, such as can be had in this life, can be lost,
%   by forgetfulness or occupations, or by the will falling to vice.
ratio(st(i_ii, 5, 4), respondeo,
      [ felicitas_huius_vitae_amittitur_per_oblivionem_vel_transmutationem_voluntatis - prop(a, beatitudo_imperfecta, amittibile_per_oblivionem_vel_per_transmutationem_voluntatis),
        implicitum_quod_sic_amitti_potest_est_amissibile - prop(a, amittibile_per_oblivionem_vel_per_transmutationem_voluntatis, amissibile) ],
      prop(a, beatitudo_imperfecta, amissibile)).
%   Perfect happiness, first from its general notion: it sets desire at
%   rest and excludes every evil, so it must be secure from loss.
ratio(st(i_ii, 5, 4), respondeo(2),
      [ ipsa_beatitudo_oportet_quod_desiderium_quietet_et_omne_malum_excludat - prop(a, beatitudo_perfecta, quietans_desiderium_et_excludens_omne_malum),
        requiritur_ad_veram_beatitudinem_quod_homo_certam_habeat_opinionem_se_nunquam_amissurum - prop(e, quietans_desiderium_et_excludens_omne_malum, amissibile) ],
      prop(e, beatitudo_perfecta, amissibile)).
%   Secondly, from its special notion: it consists in the vision of the
%   divine essence, which the blessed cannot will to leave, God does not
%   withdraw, and no other agent can take away.
ratio(st(i_ii, 5, 4), respondeo(3),
      [ perfecta_beatitudo_hominis_in_visione_divinae_essentiae_consistit - prop(a, beatitudo_perfecta, consistens_in_visione_divinae_essentiae),
        beatus_non_potest_beatitudinem_deserere_nec_perdere - prop(e, consistens_in_visione_divinae_essentiae, amissibile) ],
      prop(e, beatitudo_perfecta, amissibile)).

%   Ad 1: happiness is consummate perfection, and by the divine power
%   comes without changeableness to him who has it.
solutio(st(i_ii, 5, 4), 1, distinguo(omnis_perfectio_inest_perfectibili_secundum_modum_ipsius, sensus(de_perfectione_quae_inest_homini_secundum_modum_naturae_eius), sensus(de_perfectione_consummata_quae_virtute_divina_advenit_absque_mutabilitate))).
%   Ad 2: the will is directed to opposites in things ordained to the
%   end, but to the last end by natural necessity.
solutio(st(i_ii, 5, 4), 2, distinguo(voluntas_se_habet_ad_opposita, sensus(in_his_quae_ad_finem_ordinantur), sensus(quantum_ad_ultimum_finem_ad_quem_naturali_necessitate_ordinatur))).
%   Ad 3: happiness has a beginning from the condition of the
%   participant, but no end, by the condition of the good participated.
solutio(st(i_ii, 5, 4), 3, distinguo(principio_respondet_finis, sensus(quando_ab_eodem_est_initium_et_finis), sensus(quando_initium_est_ex_conditione_participantis_et_carentia_finis_ex_conditione_boni))).

st_cite(beatitudo_est_perfectio_quaedam, 'Beatitudo enim est perfectio quaedam', 'For Happiness is a perfection').
st_cite(omnis_perfectio_inest_perfectibili_secundum_modum_ipsius, 'Sed omnis perfectio inest perfectibili secundum modum ipsius. Cum igitur homo secundum suam naturam sit mutabilis, videtur quod beatitudo mutabiliter ab homine participetur', 'But every perfection is in the thing perfected according to the mode of the latter. Since then man is, by his nature, changeable, it seems that Happiness is participated by man in a changeable manner').
st_cite(beatitudo_consistit_in_actione_intellectus_qui_subiacet_voluntati, 'beatitudo consistit in actione intellectus, qui subiacet voluntati', 'Happiness consists in an act of the intellect; and the intellect is subject to the will').
st_cite(voluntas_se_habet_ad_opposita, 'Sed voluntas se habet ad opposita. Ergo videtur quod possit desistere ab operatione qua homo beatificatur', 'But the will can be directed to opposites. Therefore it seems that it can desist from the operation whereby man is made happy').
st_cite(principio_respondet_finis, 'principio respondet finis', 'the end corresponds to the beginning').
st_cite(beatitudo_hominis_habet_principium, 'Sed beatitudo hominis habet principium, quia homo non semper fuit beatus', 'But man''s Happiness has a beginning, since man was not always happy').
st_cite(ibunt_in_vitam_aeternam_quae_est_beatitudo_sanctorum, 'dicitur Matth. XXV, de iustis, quod ibunt in vitam aeternam; quae, ut dictum est, est beatitudo sanctorum', 'It is written (Mt. 25:46) of the righteous that "they shall go ... into life everlasting," which, as above stated ... is the Happiness of the saints').
st_cite(quod_est_aeternum_non_deficit, 'Quod autem est aeternum, non deficit', 'Now what is eternal ceases not').
st_cite(felicitas_huius_vitae_amittitur_per_oblivionem_vel_transmutationem_voluntatis, 'si loquamur de beatitudine imperfecta, qualis in hac vita potest haberi, sic potest amitti. Et hoc patet in felicitate contemplativa, quae amittitur vel per oblivionem ... Patet etiam idem in felicitate activa, voluntas enim hominis transmutari potest, ut in vitium degeneret a virtute', 'If we speak of imperfect happiness, such as can be had in this life, in this sense it can be lost. This is clear of contemplative happiness, which is lost either by forgetfulness ... This is also clear of active happiness: since man''s will can be changed so as to fall to vice from the virtue').
st_cite(implicitum_quod_sic_amitti_potest_est_amissibile, '(implicitum:) quod per oblivionem vel per transmutationem voluntatis amitti potest, amitti potest', '(implicit:) what can be lost by forgetfulness or by a change of the will can be lost').
st_cite(ipsa_beatitudo_oportet_quod_desiderium_quietet_et_omne_malum_excludat, 'Cum enim ipsa beatitudo sit perfectum bonum et sufficiens, oportet quod desiderium hominis quietet, et omne malum excludat', 'For since happiness is the "perfect and sufficient good," it must needs set man''s desire at rest and exclude every evil').
st_cite(requiritur_ad_veram_beatitudinem_quod_homo_certam_habeat_opinionem_se_nunquam_amissurum, 'Requiritur igitur ad veram beatitudinem quod homo certam habeat opinionem bonum quod habet, nunquam se amissurum. Quae quidem opinio si vera sit, consequens est quod beatitudinem nunquam amittet', 'Therefore it is necessary for true Happiness that man have the assured opinion of never losing the good that he possesses. If this opinion be true, it follows that he never will lose happiness').
st_cite(perfecta_beatitudo_hominis_in_visione_divinae_essentiae_consistit, 'Ostensum est enim supra quod perfecta beatitudo hominis in visione divinae essentiae consistit', 'For it has been shown above ... that man''s perfect Happiness consists in the vision of the Divine Essence').
st_cite(beatus_non_potest_beatitudinem_deserere_nec_perdere, 'Sic ergo patet quod propria voluntate beatus non potest beatitudinem deserere. Similiter etiam non potest eam perdere, Deo subtrahente ... Similiter etiam nec aliquod aliud agens potest eam subtrahere', 'It is thus evident that the happy man cannot forsake Happiness of his own accord. Moreover, neither can he lose Happiness, through God taking it away from him ... Nor again can it be withdrawn by any other agent').

%   ================================================================
%   a.5  Utrum homo possit beatitudinem acquirere per sua naturalia.

conclusio(st(i_ii, 5, 5), prop(e, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)).
conclusio(st(i_ii, 5, 5), prop(a, beatitudo_imperfecta, acquisibile_ab_homine_per_sua_naturalia)).

%   Obj 1: nature does not fail in necessary things; and nothing is so
%   necessary to man as that by which he attains the last end.
ratio(st(i_ii, 5, 5), obj(1),
      [ natura_non_deficit_in_necessariis - prop(e, necessarium_homini, in_quo_natura_homini_deficit),
        nihil_est_homini_tam_necessarium_quam_id_per_quod_finem_ultimum_consequitur - prop(a, per_quod_homo_finem_ultimum_consequitur, necessarium_homini),
        potest_igitur_homo_per_sua_naturalia_beatitudinem_consequi - if(prop(e, per_quod_homo_finem_ultimum_consequitur, in_quo_natura_homini_deficit), prop(a, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)) ],
      prop(a, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)).
%   Obj 2: man is nobler than irrational creatures, which attain their
%   ends by their natural powers; much more then man.
ratio(st(i_ii, 5, 5), obj(2),
      [ homo_est_nobilior_irrationalibus_creaturis - prop(a, homo, nobilior_irrationalibus_creaturis),
        irrationales_creaturae_per_sua_naturalia_possunt_consequi_suos_fines - prop(a, creatura_irrationalis, potens_consequi_suum_finem_per_sua_naturalia),
        ergo_multo_magis_homo_per_sua_naturalia_potest_beatitudinem_consequi - if(prop(a, creatura_irrationalis, potens_consequi_suum_finem_per_sua_naturalia), prop(a, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)) ],
      prop(a, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)).
%   Obj 3: to begin a thing and to perfect it belong to the same; and
%   imperfect operation is subject to man's natural power.
ratio(st(i_ii, 5, 5), obj(3),
      [ eiusdem_est_incipere_rem_et_perficere_ipsam - prop(a, potens_per_sua_naturalia_operationem_imperfectam, potens_consequi_beatitudinem_ultimam_per_sua_naturalia),
        operatio_imperfecta_subditur_naturali_hominis_potestati - prop(a, homo, potens_per_sua_naturalia_operationem_imperfectam) ],
      prop(a, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)).
%   Sed contra: man is naturally the principle of his acts by intellect
%   and will; and final happiness surpasses man's intellect and will.
ratio(st(i_ii, 5, 5), sed_contra,
      [ homo_est_principium_naturaliter_actuum_suorum_per_intellectum_et_voluntatem - prop(a, homo, principium_actuum_suorum_per_intellectum_et_voluntatem_tantum),
        ultima_beatitudo_excedit_intellectum_hominis_et_voluntatem - prop(e, principium_actuum_suorum_per_intellectum_et_voluntatem_tantum, potens_consequi_beatitudinem_ultimam_per_sua_naturalia) ],
      prop(e, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)).
%   Perfect happiness consists in the vision of the divine essence; and
%   to see God in His essence is above the nature of every creature,
%   since every knowledge according to the mode of created substance
%   falls short of it.
ratio(st(i_ii, 5, 5), respondeo,
      [ beatitudo_hominis_perfecta_consistit_in_visione_divinae_essentiae - prop(a, potens_consequi_beatitudinem_ultimam_per_sua_naturalia, potens_per_sua_naturalia_videre_deum_per_essentiam),
        videre_deum_per_essentiam_est_supra_naturam_omnis_creaturae - prop(e, homo, potens_per_sua_naturalia_videre_deum_per_essentiam) ],
      prop(e, homo, potens_consequi_beatitudinem_ultimam_per_sua_naturalia)).
%   Imperfect happiness can be acquired by man's natural powers, as the
%   virtue in whose operation it consists.
ratio(st(i_ii, 5, 5), respondeo(2),
      [ beatitudo_imperfecta_consistit_in_operatione_virtutis - prop(a, beatitudo_imperfecta, consistens_in_operatione_virtutis_acquisitae),
        eo_modo_quo_et_virtus - prop(a, consistens_in_operatione_virtutis_acquisitae, acquisibile_ab_homine_per_sua_naturalia) ],
      prop(a, beatitudo_imperfecta, acquisibile_ab_homine_per_sua_naturalia)).
%   Ad 1: nature gave man free will, with which he can turn to God, Who
%   makes him happy; and what we can do through friends we can in a way
%   do ourselves.
ratio(st(i_ii, 5, 5), ad(1),
      [ dedit_ei_liberum_arbitrium_quo_possit_converti_ad_deum - prop(a, homo, habens_liberum_arbitrium_quo_possit_converti_ad_deum),
        quae_per_amicos_possumus_per_nos_aliqualiter_possumus - prop(a, habens_liberum_arbitrium_quo_possit_converti_ad_deum, potens_deo_faciente_beatitudinem_consequi) ],
      prop(a, homo, potens_deo_faciente_beatitudinem_consequi)).
%   Ad 2: the rational creature, which can attain the perfect good with
%   divine help, is more perfect than the irrational, which cannot.
ratio(st(i_ii, 5, 5), ad(2),
      [ creatura_rationalis_potest_consequi_perfectum_beatitudinis_bonum_indigens_divino_auxilio - prop(a, creatura_rationalis, potens_consequi_perfectum_bonum_auxilio_exteriori),
        nobilioris_conditionis_est_natura_quae_potest_consequi_perfectum_bonum - prop(a, potens_consequi_perfectum_bonum_auxilio_exteriori, perfectior_creatura_irrationali) ],
      prop(a, creatura_rationalis, perfectior_creatura_irrationali)).

solutio(st(i_ii, 5, 5), 1, nego(potest_igitur_homo_per_sua_naturalia_beatitudinem_consequi)).
solutio(st(i_ii, 5, 5), 2, nego(ergo_multo_magis_homo_per_sua_naturalia_potest_beatitudinem_consequi)).
%   Ad 3: the same power can cause the imperfect and the perfect when
%   they are of the same species; imperfect operation is not of the same
%   species as the perfect operation which is happiness.
solutio(st(i_ii, 5, 5), 3, distinguo(eiusdem_est_incipere_rem_et_perficere_ipsam, sensus(quando_imperfectum_et_perfectum_sunt_eiusdem_speciei), sensus(quando_imperfectum_et_perfectum_sunt_alterius_speciei))).

st_cite(natura_non_deficit_in_necessariis, 'Natura enim non deficit in necessariis', 'For nature does not fail in necessary things').
st_cite(nihil_est_homini_tam_necessarium_quam_id_per_quod_finem_ultimum_consequitur, 'Sed nihil est homini tam necessarium quam id per quod finem ultimum consequitur', 'But nothing is so necessary to man as that by which he attains the last end').
st_cite(potest_igitur_homo_per_sua_naturalia_beatitudinem_consequi, 'Ergo hoc naturae humanae non deest. Potest igitur homo per sua naturalia beatitudinem consequi', 'Therefore this is not lacking to human nature. Therefore man can attain Happiness by his natural powers').
st_cite(homo_est_nobilior_irrationalibus_creaturis, 'homo, cum sit nobilior irrationalibus creaturis, videtur esse sufficientior', 'since man is more noble than irrational creatures, it seems that he must be better equipped than they').
st_cite(irrationales_creaturae_per_sua_naturalia_possunt_consequi_suos_fines, 'Sed irrationales creaturae per sua naturalia possunt consequi suos fines', 'But irrational creatures can attain their end by their natural powers').
st_cite(ergo_multo_magis_homo_per_sua_naturalia_potest_beatitudinem_consequi, 'Ergo multo magis homo per sua naturalia potest beatitudinem consequi', 'Much more therefore can man attain Happiness by his natural powers').
st_cite(eiusdem_est_incipere_rem_et_perficere_ipsam, 'beatitudo est operatio perfecta ... Eiusdem autem est incipere rem, et perficere ipsam', 'Happiness is a "perfect operation" ... Now the beginning of a thing belongs to the same principle as the perfecting thereof').
st_cite(operatio_imperfecta_subditur_naturali_hominis_potestati, 'Cum igitur operatio imperfecta, quae est quasi principium in operationibus humanis, subdatur naturali hominis potestati, qua suorum actuum est dominus', 'Since, therefore, the imperfect operation, which is as the beginning in human operations, is subject to man''s natural power, whereby he is master of his own actions').
st_cite(homo_est_principium_naturaliter_actuum_suorum_per_intellectum_et_voluntatem, 'homo est principium naturaliter actuum suorum per intellectum et voluntatem', 'Man is naturally the principle of his action, by his intellect and will').
st_cite(ultima_beatitudo_excedit_intellectum_hominis_et_voluntatem, 'Sed ultima beatitudo sanctis praeparata, excedit intellectum hominis et voluntatem', 'But final Happiness prepared for the saints, surpasses the intellect and will of man').
st_cite(beatitudo_hominis_perfecta_consistit_in_visione_divinae_essentiae, 'Sed beatitudo hominis perfecta, sicut supra dictum est, consistit in visione divinae essentiae', 'But man''s perfect Happiness, as stated above ... consists in the vision of the Divine Essence').
st_cite(videre_deum_per_essentiam_est_supra_naturam_omnis_creaturae, 'Videre autem Deum per essentiam est supra naturam non solum hominis, sed etiam omnis creaturae ... Omnis autem cognitio quae est secundum modum substantiae creatae, deficit a visione divinae essentiae', 'Now the vision of God''s Essence surpasses the nature not only of man, but also of every creature ... But every knowledge that is according to the mode of created substance, falls short of the vision of the Divine Essence').
st_cite(beatitudo_imperfecta_consistit_in_operatione_virtutis, 'beatitudo imperfecta quae in hac vita haberi potest, potest ab homine acquiri per sua naturalia', 'Imperfect happiness that can be had in this life, can be acquired by man by his natural powers').
st_cite(eo_modo_quo_et_virtus, 'eo modo quo et virtus, in cuius operatione consistit', 'in the same way as virtue, in whose operation it consists').
st_cite(dedit_ei_liberum_arbitrium_quo_possit_converti_ad_deum, 'Sed dedit ei liberum arbitrium, quo possit converti ad Deum, qui eum faceret beatum', 'But it did give him free-will, with which he can turn to God, that He may make him happy').
st_cite(quae_per_amicos_possumus_per_nos_aliqualiter_possumus, 'Quae enim per amicos possumus, per nos aliqualiter possumus, ut dicitur in III Ethic.', '"For what we do by means of our friends, is done, in a sense, by ourselves"').
st_cite(creatura_rationalis_potest_consequi_perfectum_beatitudinis_bonum_indigens_divino_auxilio, 'creatura rationalis, quae potest consequi perfectum beatitudinis bonum, indigens ad hoc divino auxilio', 'the rational creature, which can attain the perfect good of happiness, but needs the Divine assistance for the purpose').
st_cite(nobilioris_conditionis_est_natura_quae_potest_consequi_perfectum_bonum, 'nobilioris conditionis est natura quae potest consequi perfectum bonum, licet indigeat exteriori auxilio ad hoc consequendum, quam natura quae non potest consequi perfectum bonum', 'The nature that can attain perfect good, although it needs help from without in order to attain it, is of more noble condition than a nature which cannot attain perfect good').

%   ================================================================
%   a.6  Utrum homo consequatur beatitudinem per actionem alicuius
%        superioris creaturae.

conclusio(st(i_ii, 5, 6), prop(e, beatitudo_perfecta, collatum_per_actionem_alicuius_creaturae)).
conclusio(st(i_ii, 5, 6), prop(a, beatitudo_perfecta, factum_immediate_a_deo)).

%   Obj 1: the mutual order of the parts of the universe, which consists
%   in the higher creatures acting on the lower, is ordained to the
%   order of the whole to the good outside it; and happiness consists in
%   man's order to that good.
ratio(st(i_ii, 5, 6), obj(1),
      [ beatitudo_consistit_in_ordine_hominis_ad_bonum_quod_est_extra_universum - prop(a, beatitudo_perfecta, ordo_hominis_ad_bonum_extra_universum),
        ordo_partium_universi_attenditur_secundum_quod_superiores_creaturae_agunt_in_inferiores - prop(a, ordo_hominis_ad_bonum_extra_universum, collatum_per_actionem_alicuius_creaturae) ],
      prop(a, beatitudo_perfecta, collatum_per_actionem_alicuius_creaturae)).
%   Obj 2: what is such in potentiality is reduced to act by what is
%   such actually; man is potentially happy, the angel actually happy.
ratio(st(i_ii, 5, 6), obj(2),
      [ homo_est_in_potentia_beatus - prop(a, beatitudo_perfecta, ad_quod_homo_est_in_potentia),
        quod_est_in_potentia_tale_potest_reduci_in_actum_per_id_quod_est_actu_tale - prop(a, ad_quod_homo_est_in_potentia, collatum_per_actionem_alicuius_creaturae) ],
      prop(a, beatitudo_perfecta, collatum_per_actionem_alicuius_creaturae)).
%   Obj 3: happiness consists in an operation of the intellect; and an
%   angel can enlighten man's intellect.
ratio(st(i_ii, 5, 6), obj(3),
      [ beatitudo_consistit_in_operatione_intellectus - prop(a, beatitudo_perfecta, consistens_in_operatione_intellectus),
        angelus_potest_illuminare_intellectum_hominis - prop(a, consistens_in_operatione_intellectus, collatum_per_actionem_alicuius_creaturae) ],
      prop(a, beatitudo_perfecta, collatum_per_actionem_alicuius_creaturae)).
%   Sed contra: "The Lord will give grace and glory."
ratio(st(i_ii, 5, 6), sed_contra,
      [ gratiam_et_gloriam_dabit_dominus - prop(a, beatitudo_perfecta, gloria_quam_dominus_dabit),
        implicitum_gloria_quam_dominus_dabit_fit_immediate_a_deo - prop(a, gloria_quam_dominus_dabit, factum_immediate_a_deo) ],
      prop(a, beatitudo_perfecta, factum_immediate_a_deo)).
%   What surpasses created nature cannot be done by the power of any
%   creature; and happiness is a good surpassing created nature.
ratio(st(i_ii, 5, 6), respondeo,
      [ beatitudo_est_quoddam_bonum_excedens_naturam_creatam - prop(a, beatitudo_perfecta, excedens_naturam_creatam),
        illud_quod_excedit_naturam_creatam_non_potest_fieri_virtute_alicuius_creaturae - prop(e, excedens_naturam_creatam, collatum_per_actionem_alicuius_creaturae) ],
      prop(e, beatitudo_perfecta, collatum_per_actionem_alicuius_creaturae)).
%   What is to be done above nature is done by God immediately.
ratio(st(i_ii, 5, 6), respondeo(2),
      [ beatitudo_est_quoddam_bonum_excedens_naturam_creatam - prop(a, beatitudo_perfecta, excedens_naturam_creatam),
        si_quid_fieri_oporteat_quod_sit_supra_naturam_hoc_fit_immediate_a_deo - prop(a, excedens_naturam_creatam, factum_immediate_a_deo) ],
      prop(a, beatitudo_perfecta, factum_immediate_a_deo)).

%   Ad 1: man is helped by the angels as to certain preliminary
%   dispositions, but attains the last end itself through God.
solutio(st(i_ii, 5, 6), 1, distinguo(ordo_partium_universi_attenditur_secundum_quod_superiores_creaturae_agunt_in_inferiores, sensus(secundum_aliqua_praecedentia_quibus_disponitur_ad_consecutionem_finis), sensus(quantum_ad_ipsum_ultimum_finem_quem_consequitur_per_primum_agentem))).
%   Ad 2: a form in something perfectly and naturally can be the
%   principle of action on another; the light of glory is in every
%   creature imperfectly and by participation.
solutio(st(i_ii, 5, 6), 2, distinguo(quod_est_in_potentia_tale_potest_reduci_in_actum_per_id_quod_est_actu_tale, sensus(quando_forma_existit_in_agente_secundum_esse_perfectum_et_naturale), sensus(quando_forma_existit_in_agente_imperfecte_et_secundum_esse_participatum))).
%   Ad 3: an angel enlightens man as to certain notions of the divine
%   works, not as to the vision of the divine essence.
solutio(st(i_ii, 5, 6), 3, distinguo(angelus_potest_illuminare_intellectum_hominis, sensus(quantum_ad_aliquas_rationes_divinorum_operum), sensus(quantum_ad_visionem_divinae_essentiae_ad_quam_omnes_immediate_a_deo_illuminantur))).

st_cite(beatitudo_consistit_in_ordine_hominis_ad_bonum_quod_est_extra_universum, 'beatitudo autem consistit in ordine hominis ad bonum quod est extra universum, quod est Deus', 'while happiness consists in the order of man to a good which is outside the universe, i.e. God').
st_cite(ordo_partium_universi_attenditur_secundum_quod_superiores_creaturae_agunt_in_inferiores, 'primus ordo ordinatur ad secundum sicut ad finem ... Sed ordo partium universi ad invicem attenditur secundum quod superiores creaturae agunt in inferiores', 'the former order is ordained to the second as to its end ... But the mutual order of the parts of the universe consists in the higher creatures acting on the lower').
st_cite(homo_est_in_potentia_beatus, 'Sed homo est in potentia beatus', 'But man is potentially happy').
st_cite(quod_est_in_potentia_tale_potest_reduci_in_actum_per_id_quod_est_actu_tale, 'quod est in potentia tale, potest reduci in actum per id quod est actu tale ... per Angelum, qui est actu beatus', 'that which is such in potentiality, can be reduced to act, by that which is such actually ... by an angel who is actually happy').
st_cite(beatitudo_consistit_in_operatione_intellectus, 'beatitudo consistit in operatione intellectus, ut supra dictum est', 'Happiness consists in an operation of the intellect as stated above').
st_cite(angelus_potest_illuminare_intellectum_hominis, 'Sed Angelus potest illuminare intellectum hominis, ut in primo habitum est', 'But an angel can enlighten man''s intellect as shown in the FP').
st_cite(gratiam_et_gloriam_dabit_dominus, 'dicitur in Psalmo LXXXIII, gratiam et gloriam dabit dominus', 'It is written (Ps. 83:12): "The Lord will give grace and glory."').
st_cite(implicitum_gloria_quam_dominus_dabit_fit_immediate_a_deo, '(implicitum:) gloria quam dominus dabit fit immediate a Deo', '(implicit:) the glory which the Lord will give is given by God immediately').
st_cite(beatitudo_est_quoddam_bonum_excedens_naturam_creatam, 'Ostensum est autem quod beatitudo est quoddam bonum excedens naturam creatam', 'Now it has been shown above ... that Happiness is a good surpassing created nature').
st_cite(illud_quod_excedit_naturam_creatam_non_potest_fieri_virtute_alicuius_creaturae, 'cum omnis creatura naturae legibus sit subiecta, utpote habens limitatam virtutem et actionem; illud quod excedit naturam creatam, non potest fieri virtute alicuius creaturae', 'Since every creature is subject to the laws of nature, from the very fact that its power and action are limited: that which surpasses created nature, cannot be done by the power of any creature').
st_cite(si_quid_fieri_oporteat_quod_sit_supra_naturam_hoc_fit_immediate_a_deo, 'Et ideo si quid fieri oporteat quod sit supra naturam, hoc fit immediate a Deo', 'Consequently if anything need to be done that is above nature, it is done by God immediately').

%   ================================================================
%   a.7  Utrum requirantur aliqua opera bona ad hoc quod homo
%        beatitudinem consequatur a Deo.

conclusio(st(i_ii, 5, 7), prop(a, beatitudo_hominis, consecutum_per_opera)).

%   Obj 1: God, an agent of infinite power, requires no disposition
%   before acting; and man's works can be required only as dispositions.
ratio(st(i_ii, 5, 7), obj(1),
      [ beatitudinem_consequitur_a_deo_qui_est_agens_infinitae_virtutis - prop(a, beatitudo_hominis, effectus_agentis_infinitae_virtutis),
        deus_non_praeexigit_in_agendo_dispositionem_materiae - prop(e, effectus_agentis_infinitae_virtutis, consecutum_per_opera) ],
      prop(e, beatitudo_hominis, consecutum_per_opera)).
%   Obj 2: as God is the immediate author of happiness, so He instituted
%   nature immediately, producing creatures without previous disposition
%   or action of the creature.
ratio(st(i_ii, 5, 7), obj(2),
      [ in_prima_institutione_naturae_produxit_creaturas_nulla_actione_creaturae_praecedente - prop(a, creatura_in_prima_institutione_naturae_producta, productum_sine_operatione_creaturae_praecedente),
        ergo_beatitudinem_confert_homini_sine_operationibus_praecedentibus - if(prop(a, creatura_in_prima_institutione_naturae_producta, productum_sine_operatione_creaturae_praecedente), prop(e, beatitudo_hominis, consecutum_per_opera)) ],
      prop(e, beatitudo_hominis, consecutum_per_opera)).
%   Obj 3: the Apostle says that happiness is of the man to whom God
%   reputeth justice without works.
ratio(st(i_ii, 5, 7), obj(3),
      [ beatitudo_hominis_est_cui_deus_confert_iustitiam_sine_operibus - prop(a, beatitudo_hominis, datum_sine_operibus),
        implicitum_quod_sine_operibus_datur_non_consequimur_per_opera - prop(e, datum_sine_operibus, consecutum_per_opera) ],
      prop(e, beatitudo_hominis, consecutum_per_opera)).
%   Sed contra: "If you know these things, you shall be blessed if you
%   do them."
ratio(st(i_ii, 5, 7), sed_contra,
      [ beati_eritis_si_feceritis_ea - prop(a, beatitudo_hominis, promissum_facientibus),
        implicitum_quod_facientibus_promittitur_per_actionem_consequimur - prop(a, promissum_facientibus, consecutum_per_opera) ],
      prop(a, beatitudo_hominis, consecutum_per_opera)).
%   The order of divine wisdom requires that no pure creature gain
%   happiness without the movement of operation by which it tends to it,
%   since to have it without movement belongs to God alone.
ratio(st(i_ii, 5, 7), respondeo,
      [ implicitum_homo_est_pura_creatura - prop(a, beatitudo_hominis, beatitudo_purae_creaturae),
        nulla_pura_creatura_convenienter_beatitudinem_consequitur_absque_motu_operationis - prop(a, beatitudo_purae_creaturae, consecutum_per_opera) ],
      prop(a, beatitudo_hominis, consecutum_per_opera)).
%   Ad 2: the soul of Christ, through Whom happiness was to flow to
%   others, was happy from His conception without previous merit.
ratio(st(i_ii, 5, 7), ad(2),
      [ per_christum_beatitudo_erat_ad_alios_derivanda - prop(a, anima_christi, anima_per_quam_beatitudo_ad_alios_derivatur),
        statim_a_principio_suae_conceptionis_anima_eius_fuit_beata - prop(a, anima_per_quam_beatitudo_ad_alios_derivatur, beatum_absque_operatione_meritoria_praecedente) ],
      prop(a, anima_christi, beatum_absque_operatione_meritoria_praecedente)).

%   Ad 1: works are required not for any insufficiency of the divine
%   power, but that the order in things be observed.
solutio(st(i_ii, 5, 7), 1, distinguo(deus_non_praeexigit_in_agendo_dispositionem_materiae, sensus(propter_insufficientiam_divinae_virtutis_beatificantis), sensus(ut_servetur_ordo_in_rebus))).
%   Ad 2: the first creatures were made perfect forthwith, that nature
%   might be propagated through them; and this is singular, as in
%   Christ, not the rule for happiness.
solutio(st(i_ii, 5, 7), 2, nego(ergo_beatitudinem_confert_homini_sine_operationibus_praecedentibus)).
%   Ad 3: the Apostle speaks of the happiness of hope, had by justifying
%   grace, which is not given for previous works.
solutio(st(i_ii, 5, 7), 3, distinguo(beatitudo_hominis_est_cui_deus_confert_iustitiam_sine_operibus, sensus(de_beatitudine_spei_quae_habetur_per_gratiam_iustificantem), sensus(de_beatitudine_quae_habet_rationem_termini_motus))).

st_cite(beatitudinem_consequitur_a_deo_qui_est_agens_infinitae_virtutis, 'ut beatitudinem consequatur a Deo. Deus enim, cum sit agens infinitae virtutis', 'that he may obtain Happiness from God. For since God is an agent of infinite power').
st_cite(deus_non_praeexigit_in_agendo_dispositionem_materiae, 'non praeexigit in agendo materiam, aut dispositionem materiae, sed statim potest totum producere. Sed opera hominis ... non possunt requiri ad eam nisi sicut dispositiones', 'He requires before acting, neither matter, nor disposition of matter, but can forthwith produce the whole effect. But man''s works ... can be required only as dispositions thereto').
st_cite(in_prima_institutione_naturae_produxit_creaturas_nulla_actione_creaturae_praecedente, 'Sed in prima institutione naturae, produxit creaturas nulla dispositione praecedente vel actione creaturae; sed statim fecit unumquodque perfectum in sua specie', 'But when God first established nature, He produced creatures without any previous disposition or action on the part of the creature, but made each one perfect forthwith in its species').
st_cite(ergo_beatitudinem_confert_homini_sine_operationibus_praecedentibus, 'sicut Deus est auctor beatitudinis immediate, ita et naturam immediate instituit ... Ergo videtur quod beatitudinem conferat homini sine aliquibus operationibus praecedentibus', 'just as God is the immediate cause of Happiness, so is He the immediate cause of nature ... Therefore it seems that He bestows Happiness on man without any previous works').
st_cite(beatitudo_hominis_est_cui_deus_confert_iustitiam_sine_operibus, 'apostolus dicit, Rom. IV, beatitudinem hominis esse cui Deus confert iustitiam sine operibus', 'the Apostle says (Rm. 4:6) that Happiness is of the man "to whom God reputeth justice without works."').
st_cite(implicitum_quod_sine_operibus_datur_non_consequimur_per_opera, '(implicitum:) quod sine operibus datur, non per opera consequimur', '(implicit:) what is given without works is not obtained through works').
st_cite(beati_eritis_si_feceritis_ea, 'dicitur Ioan. XIII, si haec scitis, beati eritis si feceritis ea', 'It is written (Jn. 13:17): "If you know these things, you shall be blessed if you do them."').
st_cite(implicitum_quod_facientibus_promittitur_per_actionem_consequimur, '(implicitum:) quod facientibus promittitur, per actionem consequimur', '(implicit:) what is promised to those who do is obtained through action').
st_cite(implicitum_homo_est_pura_creatura, '(implicitum:) beatitudo hominis est beatitudo purae creaturae', '(implicit:) man''s happiness is the happiness of a pure creature').
st_cite(nulla_pura_creatura_convenienter_beatitudinem_consequitur_absque_motu_operationis, 'Unde solius Dei proprium est quod ad beatitudinem non moveatur per aliquam operationem praecedentem. Cum autem beatitudo excedat omnem naturam creatam, nulla pura creatura convenienter beatitudinem consequitur absque motu operationis, per quam tendit in ipsam', 'Therefore it belongs to God alone not to be moved towards Happiness by any previous operation. Now since Happiness surpasses every created nature, no pure creature can becomingly gain Happiness, without the movement of operation, whereby it tends thereto').
st_cite(per_christum_beatitudo_erat_ad_alios_derivanda, 'quia per Christum, qui est Deus et homo, beatitudo erat ad alios derivanda', 'because Happiness was to be bestowed on others through Christ, who is God and Man').
st_cite(statim_a_principio_suae_conceptionis_anima_eius_fuit_beata, 'statim a principio suae conceptionis, absque aliqua operatione meritoria praecedente, anima eius fuit beata', 'from the very beginning of His conception, His soul was happy, without any previous meritorious operation').

%   ================================================================
%   a.8  Utrum omnis homo appetat beatitudinem.

conclusio(st(i_ii, 5, 8), prop(a, man, appetens_beatitudinem)).

%   Obj 1: no one can desire what he knows not; and many know not what
%   happiness is.
ratio(st(i_ii, 5, 8), obj(1),
      [ nullus_potest_appetere_quod_ignorat - prop(e, ignorans_quid_sit_beatitudo, appetens_beatitudinem),
        multi_nesciunt_quid_sit_beatitudo - prop(i, man, ignorans_quid_sit_beatitudo) ],
      prop(o, man, appetens_beatitudinem)).
%   Obj 2: the essence of happiness is the vision of the divine essence;
%   and some think it impossible, and so desire it not.
ratio(st(i_ii, 5, 8), obj(2),
      [ essentia_beatitudinis_est_visio_essentiae_divinae - prop(e, opinans_visionem_dei_per_essentiam_esse_impossibilem, appetens_beatitudinem),
        aliqui_opinantur_hoc_esse_impossibile - prop(i, man, opinans_visionem_dei_per_essentiam_esse_impossibilem) ],
      prop(o, man, appetens_beatitudinem)).
%   Obj 3: happy is he who has all he desires and desires nothing amiss;
%   and some desire things amiss, and wish to desire them.
ratio(st(i_ii, 5, 8), obj(3),
      [ beatus_est_qui_habet_omnia_quae_vult_et_nihil_male_vult - prop(e, volens_aliqua_male, appetens_beatitudinem),
        quidam_male_aliqua_volunt_et_tamen_volunt_illa_se_velle - prop(i, man, volens_aliqua_male) ],
      prop(o, man, appetens_beatitudinem)).
%   Sed contra: no one would fail to acknowledge in his will, "You all
%   wish to be happy."
ratio(st(i_ii, 5, 8), sed_contra,
      [ omnes_beati_esse_vultis - prop(a, man, cognoscens_in_sua_voluntate_se_velle_esse_beatum),
        implicitum_quod_in_sua_voluntate_cognoscit_se_velle_esse_beatum_appetit_beatitudinem - prop(a, cognoscens_in_sua_voluntate_se_velle_esse_beatum, appetens_beatitudinem) ],
      prop(a, man, appetens_beatitudinem)).
%   According to its general notion, to desire happiness is nothing else
%   than to desire that one's will be satisfied, and this everyone
%   desires.
ratio(st(i_ii, 5, 8), respondeo,
      [ appetere_beatitudinem_nihil_aliud_est_quam_appetere_ut_voluntas_satietur - prop(a, appetens_ut_voluntas_satietur, appetens_beatitudinem),
        quod_quilibet_vult - prop(a, man, appetens_ut_voluntas_satietur) ],
      prop(a, man, appetens_beatitudinem)).

%   Ad 1 (from the respondeo): not all know happiness as to that in which
%   it consists, but all know its general notion.
solutio(st(i_ii, 5, 8), 1, distinguo(multi_nesciunt_quid_sit_beatitudo, sensus(secundum_specialem_rationem_quantum_ad_id_in_quo_beatitudo_consistit), sensus(secundum_communem_rationem_beatitudinis))).
%   Ad 2: considered under special aspects happiness is not willed of
%   necessity; as the final and perfect good the will tends to it
%   naturally and of necessity.
solutio(st(i_ii, 5, 8), 2, distinguo(essentia_beatitudinis_est_visio_essentiae_divinae, sensus(secundum_alias_speciales_considerationes_beatitudinis), sensus(sub_ratione_finalis_boni_et_perfecti))).
%   Ad 3: the definition understood of what man wills by the apprehension
%   of reason is incomplete; of what he wills by natural appetite, it is
%   true that he who has all he wills is happy.
solutio(st(i_ii, 5, 8), 3, distinguo(beatus_est_qui_habet_omnia_quae_vult_et_nihil_male_vult, sensus(de_his_quae_homo_vult_secundum_apprehensionem_rationis), sensus(de_omnibus_quae_vult_homo_naturali_appetitu))).

st_cite(nullus_potest_appetere_quod_ignorat, 'Nullus enim potest appetere quod ignorat, cum bonum apprehensum sit obiectum appetitus', 'For no man can desire what he knows not; since the apprehended good is the object of the appetite').
st_cite(multi_nesciunt_quid_sit_beatitudo, 'Sed multi nesciunt quid sit beatitudo, quod, sicut Augustinus dicit in XIII de Trin., patet ex hoc, quod quidam posuerunt beatitudinem in voluptate corporis, quidam in virtute animi, quidam in aliis rebus', 'But many know not what Happiness is. This is evident from the fact that, as Augustine says ... "some thought that Happiness consists in pleasures of the body; some, in a virtue of the soul; some in other things."').
st_cite(essentia_beatitudinis_est_visio_essentiae_divinae, 'essentia beatitudinis est visio essentiae divinae ... unde hoc non appetunt', 'the essence of Happiness is the vision of the Divine Essence ... wherefore they desire it not').
st_cite(aliqui_opinantur_hoc_esse_impossibile, 'Sed aliqui opinantur hoc esse impossibile, quod Deus per essentiam ab homine videatur', 'But some consider it impossible for man to see the Divine Essence').
st_cite(beatus_est_qui_habet_omnia_quae_vult_et_nihil_male_vult, 'Augustinus dicit, in XIII de Trin. quod beatus est qui habet omnia quae vult, et nihil male vult', 'Augustine says ... that "happy is he who has all he desires, and desires nothing amiss."').
st_cite(quidam_male_aliqua_volunt_et_tamen_volunt_illa_se_velle, 'Sed non omnes hoc volunt, quidam enim male aliqua volunt, et tamen volunt illa se velle', 'But all do not desire this; for some desire certain things amiss, and yet they wish to desire such things').
st_cite(omnes_beati_esse_vultis, 'si minus dixisset, omnes beati esse vultis, miseri esse non vultis, dixisset aliquid quod nullus in sua non cognosceret voluntate', '"If that actor had said: ''You all wish to be happy; you do not wish to be unhappy,'' he would have said that which none would have failed to acknowledge in his will."').
st_cite(implicitum_quod_in_sua_voluntate_cognoscit_se_velle_esse_beatum_appetit_beatitudinem, '(implicitum:) qui in sua voluntate cognoscit se velle esse beatum, beatitudinem appetit', '(implicit:) he who acknowledges in his will that he wishes to be happy desires happiness').
st_cite(appetere_beatitudinem_nihil_aliud_est_quam_appetere_ut_voluntas_satietur, 'Unde appetere beatitudinem nihil aliud est quam appetere ut voluntas satietur', 'Consequently to desire happiness is nothing else than to desire that one''s will be satisfied').
st_cite(quod_quilibet_vult, 'Quod quilibet vult', 'And this everyone desires').
