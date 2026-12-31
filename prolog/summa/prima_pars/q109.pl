/*  summa/prima_pars/q109.pl -- I q.109, the orders of the bad angels.

    De ordinatione malorum Angelorum: the demons are still in the orders
    as to nature, though not as to glory (a.1); there is precedence among
    them, following their natural order (a.2); one demon does not properly
    enlighten another, though it can speak to him (a.3); the good angels
    preside over the bad (a.4).  Texts are in
    summa/data/prima_pars/q109.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum ordines sint in Daemonibus.

conclusio(st(i, 109, 1), prop(a, demon, in_an_angelic_order_as_to_nature)).

%   Obj 1: order belongs to good, disorder to evil.
ratio(st(i, 109, 1), obj(1),
      [ ordo_pertinet_ad_rationem_boni - prop(a, in_an_angelic_order_as_to_nature, pertaining_to_good),
        implicitum_mali_angeli_non_pertinent_ad_rationem_boni - prop(e, demon, pertaining_to_good) ],
      prop(e, demon, in_an_angelic_order_as_to_nature)).
%   Obj 2: the angelic orders are under a hierarchy, a sacred
%   principality, and the demons are void of all holiness.
ratio(st(i, 109, 1), obj(2),
      [ ordines_angelici_sub_aliqua_hierarchia_continentur - prop(a, in_an_angelic_order_as_to_nature, under_a_sacred_principality),
        daemones_non_sunt_sub_aliqua_hierarchia_cum_ab_omni_sanctitate_sint_vacui - prop(e, demon, under_a_sacred_principality) ],
      prop(e, demon, in_an_angelic_order_as_to_nature)).
%   Obj 3: they would be called by the names of the orders they fell
%   from, and they are never called Seraphim, Thrones or Dominations.
ratio(st(i, 109, 1), obj(3),
      [ pari_ratione_non_sunt_in_aliquibus_ordinibus - if(prop(e, demon, called_by_the_names_of_seraphim_thrones_or_dominations), prop(e, demon, in_an_angelic_order_as_to_nature)),
        nunquam_invenitur_quod_dicantur_seraphim_vel_throni_vel_dominationes - prop(e, demon, called_by_the_names_of_seraphim_thrones_or_dominations) ],
      prop(e, demon, in_an_angelic_order_as_to_nature)).
ratio(st(i, 109, 1), sed_contra,
      [ est_nobis_colluctatio_adversus_principes_et_potestates - prop(a, demon, in_an_angelic_order_as_to_nature) ],
      prop(a, demon, in_an_angelic_order_as_to_nature)).
%   As to nature the demons are still in the orders, for they have not
%   lost their natural gifts.
ratio(st(i, 109, 1), respondeo(1),
      [ data_naturalia_non_amiserunt - prop(a, demon, keeping_its_natural_gifts),
        quantum_ad_id_quod_est_naturae_adhuc_sunt_in_ordinibus - prop(a, keeping_its_natural_gifts, in_an_angelic_order_as_to_nature) ],
      prop(a, demon, in_an_angelic_order_as_to_nature)).
%   As to the perfection of glory they neither are nor ever were in the
%   orders; as to imperfect grace they were, and fell from them.
ratio(st(i, 109, 1), respondeo(2),
      [ quantum_ad_perfectionem_gloriae_daemones_neque_sunt_in_ordinibus_neque_unquam_fuerunt - prop(e, demon, in_an_angelic_order_as_to_glory) ],
      prop(e, demon, in_an_angelic_order_as_to_glory)).
ratio(st(i, 109, 1), respondeo(3),
      [ quantum_ad_gratiam_imperfectam_fuerunt_in_ordinibus_sed_ab_eis_ceciderunt - prop(a, demon, fallen_from_the_orders_it_had_in_imperfect_grace) ],
      prop(a, demon, fallen_from_the_orders_it_had_in_imperfect_grace)).
%   Ad 3: these names are from the ardor of charity, the divine
%   indwelling and a certain liberty, all opposed to sin; so they are not
%   given to the angels who sinned.
ratio(st(i, 109, 1), ad(3),
      [ peccantibus_angelis_huiusmodi_nomina_non_attribuuntur - prop(e, demon, called_by_the_names_of_seraphim_thrones_or_dominations) ],
      prop(e, demon, called_by_the_names_of_seraphim_thrones_or_dominations)).

%   Ad 1: evil cannot be without good; the demons, having a good nature,
%   are ordered.
solutio(st(i, 109, 1), 1, distinguo(implicitum_mali_angeli_non_pertinent_ad_rationem_boni, sensus(quantum_ad_voluntatem_malam), sensus(quantum_ad_naturam_bonam))).
%   Ad 2: their ordering is sacred on the part of God who orders them,
%   not on the part of their will.
solutio(st(i, 109, 1), 2, distinguo(daemones_non_sunt_sub_aliqua_hierarchia_cum_ab_omni_sanctitate_sint_vacui, sensus(ex_parte_voluntatis_daemonum), sensus(ex_parte_dei_ordinantis))).
solutio(st(i, 109, 1), 3, nego(pari_ratione_non_sunt_in_aliquibus_ordinibus)).

st_cite(ordo_pertinet_ad_rationem_boni, 'ordo enim pertinet ad rationem boni, sicut et modus et species, ut Augustinus dicit in libro de natura boni; et e contrario inordinatio pertinet ad rationem mali', 'for order belongs to good, as also mode, and species, as Augustine says (De Nat. Boni iii); and on the contrary, disorder belongs to evil').
st_cite(implicitum_mali_angeli_non_pertinent_ad_rationem_boni, '(implicitum:) mali Angeli non pertinent ad rationem boni', '(implicit:) the bad angels do not belong to good').
st_cite(ordines_angelici_sub_aliqua_hierarchia_continentur, 'ordines angelici sub aliqua hierarchia continentur', 'the angelic orders are contained under a hierarchy').
st_cite(daemones_non_sunt_sub_aliqua_hierarchia_cum_ab_omni_sanctitate_sint_vacui, 'sed Daemones non sunt sub aliqua hierarchia, quae est sacer principatus, cum ab omni sanctitate sint vacui', 'but the demons are not in a hierarchy, which is defined as a holy principality; for they are void of all holiness').
st_cite(pari_ratione_non_sunt_in_aliquibus_ordinibus, 'si ergo aliqui Daemones dicuntur esse alicuius ordinis, quia de illo ordine ceciderunt; videtur quod deberent eis attribui nomina singulorum ordinum ... Ergo, pari ratione, non sunt in aliquibus ordinibus', 'therefore, if some demons are said to belong to an order, as falling from that order, it would seem necessary to give them the names of each of those orders ... Therefore on the same ground they are not to be placed in any other order').
st_cite(nunquam_invenitur_quod_dicantur_seraphim_vel_throni_vel_dominationes, 'nunquam autem invenitur quod dicantur Seraphim, vel throni, vel dominationes', 'but we never find that they are called "Seraphim," or "Thrones," or "Dominations."').
st_cite(est_nobis_colluctatio_adversus_principes_et_potestates, 'apostolus dicit, ad Ephes. ult., quod est nobis colluctatio adversus principes et potestates, adversus mundi rectores tenebrarum harum', 'the Apostle says (Eph. 6:12): "Our wrestling... is against principalities and powers, against the rulers of the world of this darkness."').
st_cite(data_naturalia_non_amiserunt, 'quia data naturalia non amiserunt, ut Dionysius dicit', 'because they have not lost their natural gifts; as Dionysius says').
st_cite(quantum_ad_id_quod_est_naturae_adhuc_sunt_in_ordinibus, 'si autem considerentur quantum ad id quod est naturae, sic adhuc sunt in ordinibus', 'but if we consider them in the light of nature, in that view they are still in those orders').
st_cite(quantum_ad_perfectionem_gloriae_daemones_neque_sunt_in_ordinibus_neque_unquam_fuerunt, 'si ergo considerentur ordines angelici quantum ad perfectionem gloriae, sic Daemones neque sunt in ordinibus angelicis, neque unquam fuerunt', 'if therefore we consider the angelic orders in the light of the perfection of glory, then the demons are not in the angelic orders, and never were').
st_cite(quantum_ad_gratiam_imperfectam_fuerunt_in_ordinibus_sed_ab_eis_ceciderunt, 'si autem considerentur quantum ad id quod est gratiae imperfectae, sic Daemones fuerunt quidem aliquando in ordinibus Angelorum, sed ab eis ceciderunt', 'but if we consider them in relation to imperfect grace, in that view the demons were at the time in the orders of angels, but fell away from them').
st_cite(peccantibus_angelis_huiusmodi_nomina_non_attribuuntur, 'nomen Seraphim imponitur ab ardore caritatis, nomen autem thronorum ab inhabitatione divina, nomen autem dominationum importat libertatem quandam, quae omnia opponuntur peccato. Et ideo peccantibus Angelis huiusmodi nomina non attribuuntur', 'the name "Seraphim" is given from the ardor of charity; and the name "Thrones" from the Divine indwelling; and the name "Dominations" imports a certain liberty; all of which are opposed to sin; and therefore these names are not given to the angels who sinned').

%   ================================================================
%   a.2  Utrum in eis sit praelatio.

conclusio(st(i, 109, 2), prop(a, multitudo_daemonum, having_precedence_within_it)).

%   Obj 1: every precedence is according to some order of justice, and
%   the demons are wholly fallen from justice.
ratio(st(i, 109, 2), obj(1),
      [ omnis_praelatio_est_secundum_aliquem_ordinem_iustitiae - prop(a, having_precedence_within_it, according_to_an_order_of_justice),
        daemones_totaliter_a_iustitia_ceciderunt - prop(e, multitudo_daemonum, according_to_an_order_of_justice) ],
      prop(e, multitudo_daemonum, having_precedence_within_it)).
%   Obj 2: there is no precedence without obedience and subjection, nor
%   these without concord, and among the proud there is none.
ratio(st(i, 109, 2), obj(2),
      [ obedientia_et_subiectio_sine_concordia_esse_non_possunt - prop(a, having_precedence_within_it, having_concord),
        concordia_in_daemonibus_nulla_est - prop(e, multitudo_daemonum, having_concord) ],
      prop(e, multitudo_daemonum, having_precedence_within_it)).
%   Obj 3: precedence among them would belong either to their nature or
%   to their sin or punishment, and it belongs to neither.
ratio(st(i, 109, 2), obj(3),
      [ aut_pertinet_ad_eorum_naturam_aut_ad_eorum_culpam_vel_poenam - prop(a, having_precedence_within_it, having_a_precedence_belonging_to_nature_or_to_fault_or_punishment),
        sed_non_ad_eorum_naturam_nec_ad_culpam_vel_poenam - prop(e, multitudo_daemonum, having_a_precedence_belonging_to_nature_or_to_fault_or_punishment) ],
      prop(e, multitudo_daemonum, having_precedence_within_it)).
ratio(st(i, 109, 2), sed_contra,
      [ quandiu_durat_mundus_daemones_daemonibus_praesunt - prop(a, multitudo_daemonum, having_precedence_within_it) ],
      prop(a, multitudo_daemonum, having_precedence_within_it)).
%   Action follows nature; where natures are ordered, actions are
%   ordered under one another, which is the nature of precedence; and
%   some demons are by natural order under others.
ratio(st(i, 109, 2), respondeo(1),
      [ daemonum_quidam_naturali_ordine_sub_aliis_constituuntur - prop(a, multitudo_daemonum, a_multitude_whose_natures_are_ordered_under_one_another),
        quorumcumque_naturae_sunt_ordinatae_oportet_quod_etiam_actiones_sub_invicem_ordinentur - prop(a, a_multitude_whose_natures_are_ordered_under_one_another, having_precedence_within_it) ],
      prop(a, multitudo_daemonum, having_precedence_within_it)).
%   This befits the divine wisdom too, which leaves nothing inordinate.
ratio(st(i, 109, 2), respondeo(2),
      [ convenit_etiam_hoc_divinae_sapientiae_quae_nihil_in_universo_inordinatum_relinquit - prop(a, multitudo_daemonum, having_precedence_within_it) ],
      prop(a, multitudo_daemonum, having_precedence_within_it)).
%   Ad 3: the demons are not equal in nature, so there is a natural
%   precedence among them.
ratio(st(i, 109, 2), ad(3),
      [ daemones_non_sunt_aequales_secundum_naturam_unde_in_eis_est_naturalis_praelatio - prop(a, multitudo_daemonum, having_a_precedence_belonging_to_nature_or_to_fault_or_punishment) ],
      prop(a, multitudo_daemonum, having_a_precedence_belonging_to_nature_or_to_fault_or_punishment)).

%   Ad 1: their precedence is founded not on their justice but on the
%   justice of God ordering all things.
solutio(st(i, 109, 2), 1, distinguo(daemones_totaliter_a_iustitia_ceciderunt, sensus(quantum_ad_iustitiam_ipsorum_daemonum), sensus(quantum_ad_iustitiam_dei_cuncta_ordinantis))).
%   Ad 2: their concord is not from friendship but from common
%   wickedness.
solutio(st(i, 109, 2), 2, distinguo(concordia_in_daemonibus_nulla_est, sensus(concordia_ex_amicitia), sensus(concordia_ex_communi_nequitia))).
solutio(st(i, 109, 2), 3, nego(sed_non_ad_eorum_naturam_nec_ad_culpam_vel_poenam)).

st_cite(omnis_praelatio_est_secundum_aliquem_ordinem_iustitiae, 'omnis enim praelatio est secundum aliquem ordinem iustitiae', 'for every precedence is according to some order of justice').
st_cite(daemones_totaliter_a_iustitia_ceciderunt, 'sed Daemones totaliter a iustitia ceciderunt', 'but the demons are wholly fallen from justice').
st_cite(obedientia_et_subiectio_sine_concordia_esse_non_possunt, 'ubi non est obedientia et subiectio, non est praelatio. Haec autem sine concordia esse non possunt', 'there is no precedence where obedience and subjection do not exist. But these cannot be without concord').
st_cite(concordia_in_daemonibus_nulla_est, 'quae in Daemonibus nulla est, secundum illud Prov. XIII, inter superbos semper sunt iurgia', 'which is not to be found among the demons, according to the text, "Among the proud there are always contentions" (Prov. 13:10)').
st_cite(aut_pertinet_ad_eorum_naturam_aut_ad_eorum_culpam_vel_poenam, 'si in eis est aliqua praelatio, aut hoc pertinet ad eorum naturam, aut ad eorum culpam vel poenam', 'if there be precedence among them it is either according to nature, or according to their sin or punishment').
st_cite(sed_non_ad_eorum_naturam_nec_ad_culpam_vel_poenam, 'sed non ad eorum naturam, quia subiectio et servitus non est ex natura, sed est ex peccato subsecuta. Nec pertinet ad culpam vel poenam, quia sic superiores Daemones, qui magis peccaverunt, inferioribus subderentur', 'but it is not according to their nature, for subjection and service do not come from nature but from subsequent sin; neither is it according to sin or punishment, because in that case the superior demons who have sinned the most grievously, would be subject to the inferior').
st_cite(quandiu_durat_mundus_daemones_daemonibus_praesunt, 'dicit Glossa, I ad Cor. XV, quandiu durat mundus, Angeli Angelis, homines hominibus, et Daemones Daemonibus praesunt', 'on 1 Cor. 15:24 the gloss says: "While the world lasts, angels will preside over angels, men over men, and demons over demons."').
st_cite(daemonum_quidam_naturali_ordine_sub_aliis_constituuntur, 'manifestum est autem ex praemissis quod Daemonum quidam naturali ordine sub aliis constituuntur', 'now it is plain from what we have said ..., that the demons are by natural order subject to others').
st_cite(quorumcumque_naturae_sunt_ordinatae_oportet_quod_etiam_actiones_sub_invicem_ordinentur, 'cum actio sequatur naturam rei, quorumcumque naturae sunt ordinatae, oportet quod etiam actiones sub invicem ordinentur ... Et hoc est quod rationem praelationis facit, ut scilicet actio subditi subdatur actioni praelati', 'since action follows the nature of a thing, where natures are subordinate, actions also must be subordinate to each other ... and this is what we mean by precedence—that the action of the subject should be under the action of the prelate').
st_cite(convenit_etiam_hoc_divinae_sapientiae_quae_nihil_in_universo_inordinatum_relinquit, 'convenit etiam hoc divinae sapientiae, quae nihil in universo inordinatum relinquit', 'this agrees too with Divine wisdom, which leaves nothing inordinate').
st_cite(daemones_non_sunt_aequales_secundum_naturam_unde_in_eis_est_naturalis_praelatio, 'Daemones non sunt aequales secundum naturam, unde in eis est naturalis praelatio', 'the demons are not equal in nature; and so among them there exists a natural precedence').

%   ================================================================
%   a.3  Utrum unus illuminet alium.

conclusio(st(i, 109, 3), prop(e, daemon_superior, enlightening_an_inferior_demon)).

%   Obj 1: enlightenment is the manifestation of truth, and one demon can
%   manifest truth to another.
ratio(st(i, 109, 3), obj(1),
      [ unus_daemon_potest_alteri_veritatem_manifestare - prop(a, daemon_superior, able_to_manifest_truth_to_another),
        illuminatio_consistit_in_manifestatione_veritatis - prop(a, able_to_manifest_truth_to_another, enlightening_an_inferior_demon) ],
      prop(a, daemon_superior, enlightening_an_inferior_demon)).
%   Obj 2: a body abounding in light can enlighten one deficient in it,
%   and the higher demons abound more in natural light.
ratio(st(i, 109, 3), obj(2),
      [ superiores_daemones_magis_abundant_in_participatione_luminis_naturalis - prop(a, daemon_superior, abounding_more_in_natural_light),
        corpus_quod_superabundat_in_lumine_potest_illuminare_corpus_quod_in_lumine_deficit - prop(a, abounding_more_in_natural_light, enlightening_an_inferior_demon) ],
      prop(a, daemon_superior, enlightening_an_inferior_demon)).
%   Enlightenment goes with cleansing, and to cleanse does not befit the
%   demons.
ratio(st(i, 109, 3), sed_contra,
      [ illuminatio_cum_purgatione_est_et_perfectione - prop(a, enlightening_an_inferior_demon, cleansing_another),
        purgare_non_convenit_daemonibus - prop(e, daemon_superior, cleansing_another) ],
      prop(e, daemon_superior, enlightening_an_inferior_demon)).
%   Enlightenment properly is the manifestation of truth as ordered to
%   God; and the demons' perversity leads one not to order another to
%   God, but away from the divine order.
ratio(st(i, 109, 3), respondeo(1),
      [ illuminatio_proprie_est_manifestatio_veritatis_secundum_quod_habet_ordinem_ad_deum - prop(a, enlightening_an_inferior_demon, ordering_another_to_god),
        unus_daemon_alium_non_intendit_ordinare_ad_deum - prop(e, daemon_superior, ordering_another_to_god) ],
      prop(e, daemon_superior, enlightening_an_inferior_demon)).
%   But one can make his concept known to another by way of speech.
ratio(st(i, 109, 3), respondeo(2),
      [ unus_alii_suum_conceptum_per_modum_locutionis_intimare_potest - prop(a, daemon_superior, able_to_make_its_concept_known_to_another_by_speech) ],
      prop(a, daemon_superior, able_to_make_its_concept_known_to_another_by_speech)).
%   Ad 1: not every manifestation of truth is enlightenment, but only the
%   one described.
ratio(st(i, 109, 3), ad(1),
      [ et_ideo_unus_daemon_alium_non_illuminat - prop(e, daemon_superior, enlightening_an_inferior_demon),
        unus_daemon_potest_alteri_veritatem_manifestare - prop(a, daemon_superior, able_to_manifest_truth_to_another) ],
      prop(o, able_to_manifest_truth_to_another, enlightening_an_inferior_demon)).
%   Ad 2: as to natural knowledge no manifestation of truth is needed,
%   for they knew all of it from the first; so the greater fulness of
%   natural light in the higher demons is no ground of enlightenment.
ratio(st(i, 109, 3), ad(2),
      [ maior_plenitudo_naturalis_luminis_non_potest_esse_ratio_illuminationis - prop(e, daemon_superior, enlightening_an_inferior_demon),
        superiores_daemones_magis_abundant_in_participatione_luminis_naturalis - prop(a, daemon_superior, abounding_more_in_natural_light) ],
      prop(o, abounding_more_in_natural_light, enlightening_an_inferior_demon)).

solutio(st(i, 109, 3), 1, nego(illuminatio_consistit_in_manifestatione_veritatis)).
solutio(st(i, 109, 3), 2, nego(corpus_quod_superabundat_in_lumine_potest_illuminare_corpus_quod_in_lumine_deficit)).

st_cite(unus_daemon_potest_alteri_veritatem_manifestare, 'sed unus Daemon potest alteri veritatem manifestare, quia superiores magis acumine naturalis scientiae vigent', 'but one demon can manifest truth to another, because the superior excel in natural knowledge').
st_cite(illuminatio_consistit_in_manifestatione_veritatis, 'illuminatio enim consistit in manifestatione veritatis', 'for enlightenment means the manifestation of the truth').
st_cite(superiores_daemones_magis_abundant_in_participatione_luminis_naturalis, 'sed superiores Daemones magis abundant in participatione luminis naturalis', 'but the superior demons abound in the participation of natural light').
st_cite(corpus_quod_superabundat_in_lumine_potest_illuminare_corpus_quod_in_lumine_deficit, 'corpus quod superabundat in lumine, potest illuminare corpus quod in lumine deficit; sicut sol lunam', 'a body abounding in light can enlighten a body deficient in light, as the sun enlightens the moon').
st_cite(illuminatio_cum_purgatione_est_et_perfectione, 'illuminatio cum purgatione est et perfectione, ut supra dictum est', 'enlightenment is not without cleansing and perfecting').
st_cite(purgare_non_convenit_daemonibus, 'sed purgare non convenit Daemonibus; secundum illud Eccli. XXXIV, ab immundo quid mundabitur?', 'but to cleanse does not befit the demons, according to the words: "What can be made clean by the unclean?" (Ecclus. 34:4)').
st_cite(illuminatio_proprie_est_manifestatio_veritatis_secundum_quod_habet_ordinem_ad_deum, 'illuminatio proprie est manifestatio veritatis, secundum quod habet ordinem ad Deum, qui illuminat omnem intellectum', 'enlightenment properly speaking is the manifestation of the truth in reference to God, Who enlightens every intellect').
st_cite(unus_daemon_alium_non_intendit_ordinare_ad_deum, 'perversitas autem Daemonum hoc habet, quod unus alium non intendit ordinare ad Deum, sed magis ab ordine divino abducere', 'now the demon''s perversity does not lead one to order another to God, but rather to lead away from the Divine order').
st_cite(unus_alii_suum_conceptum_per_modum_locutionis_intimare_potest, 'sed unus alii suum conceptum per modum locutionis intimare potest', 'but one can make known his mental concept to another by way of speech').
st_cite(et_ideo_unus_daemon_alium_non_illuminat, 'et ideo unus Daemon alium non illuminat', 'and so one demon does not enlighten another').
st_cite(maior_plenitudo_naturalis_luminis_non_potest_esse_ratio_illuminationis, 'et ideo maior plenitudo naturalis luminis quae est in superioribus Daemonibus, non potest esse ratio illuminationis', 'so the greater fulness of natural light in the superior demons does not prove that they can enlighten others').

%   ================================================================
%   a.4  Utrum subiiciantur praelationi bonorum Angelorum.

conclusio(st(i, 109, 4), prop(a, angelus_bonus, presiding_over_the_demons)).

%   Obj 1: the angels' precedence is chiefly by enlightenment, and the
%   bad angels, being darkness, are not enlightened by the good.
ratio(st(i, 109, 4), obj(1),
      [ praelatio_angelorum_praecipue_attenditur_secundum_illuminationes - prop(a, presiding_over_the_demons, enlightening_the_demons),
        mali_angeli_cum_sint_tenebrae_non_illuminantur_a_bonis - prop(e, angelus_bonus, enlightening_the_demons) ],
      prop(e, angelus_bonus, presiding_over_the_demons)).
%   Obj 2: the evil done by subjects seems to belong to the negligence
%   of the superior, and the demons do much evil; but negligence in the
%   good angels is unfitting.
ratio(st(i, 109, 4), obj(2),
      [ ad_negligentiam_praesidentis_pertinere_videntur_ea_quae_per_subditos_male_fiunt - prop(a, presiding_over_the_demons, negligent_of_evil_done_by_subjects),
        negligentia_in_angelis_bonis_est_inconveniens - prop(e, angelus_bonus, negligent_of_evil_done_by_subjects) ],
      prop(e, angelus_bonus, presiding_over_the_demons)).
%   Obj 3: precedence follows the order of nature, and many demons are
%   above many good angels in that order.
ratio(st(i, 109, 4), obj(3),
      [ praelatio_angelorum_super_daemones_sequitur_naturae_ordinem - prop(a, presiding_over_the_demons, superior_to_them_in_the_order_of_nature),
        multi_daemones_multis_bonis_angelis_sunt_superiores_ordine_naturae - prop(e, angelus_bonus_inferior_ordine_naturae, superior_to_them_in_the_order_of_nature) ],
      prop(e, angelus_bonus_inferior_ordine_naturae, presiding_over_the_demons)).
ratio(st(i, 109, 4), sed_contra,
      [ spiritus_vitae_desertor_atque_peccator_regitur_per_spiritum_vitae_rationalem_pium_et_iustum - prop(a, angelus_bonus, presiding_over_the_demons) ],
      prop(a, angelus_bonus, presiding_over_the_demons)).
%   The order of precedence is first in God and shared by creatures as
%   they are nearer to Him; and the holy angels, enjoying God, are nearer
%   to Him than the demons, who lack that perfection.
ratio(st(i, 109, 4), respondeo,
      [ maxima_perfectio_est_creaturarum_fruentium_deo_qua_daemones_privantur - prop(a, angelus_bonus, nearer_to_god_than_the_demons),
        illae_creaturae_super_alias_influentiam_habent_quae_sunt_deo_propinquiores - prop(a, nearer_to_god_than_the_demons, presiding_over_the_demons) ],
      prop(a, angelus_bonus, presiding_over_the_demons)).
%   Ad 2: the holy angels are ministers of the divine wisdom, which
%   permits some evil for the good it draws from it; so they do not
%   wholly restrain the bad from harming.
ratio(st(i, 109, 4), ad(2),
      [ negligentia_in_angelis_bonis_est_inconveniens - prop(e, angelus_bonus, negligent_of_evil_done_by_subjects),
        boni_angeli_non_totaliter_cohibent_malos_a_nocendo - prop(a, angelus_bonus, presiding_over_the_demons) ],
      prop(o, presiding_over_the_demons, negligent_of_evil_done_by_subjects)).
%   Ad 3: an angel lower in nature presides over demons higher in
%   nature, for the power of divine justice to which the good angels
%   cleave is stronger than natural power.
ratio(st(i, 109, 4), ad(3),
      [ multi_daemones_multis_bonis_angelis_sunt_superiores_ordine_naturae - prop(e, angelus_bonus_inferior_ordine_naturae, superior_to_them_in_the_order_of_nature),
        angelus_qui_est_inferior_ordine_naturae_praeest_daemonibus - prop(a, angelus_bonus_inferior_ordine_naturae, presiding_over_the_demons) ],
      prop(o, presiding_over_the_demons, superior_to_them_in_the_order_of_nature)).

%   Ad 1: revelations made by the holy angels to the demons are
%   enlightenments on the part of the revealers, not on the part of the
%   demons.
solutio(st(i, 109, 4), 1, distinguo(mali_angeli_cum_sint_tenebrae_non_illuminantur_a_bonis, sensus(ex_parte_daemonum_revelationes_in_deum_non_ordinantium), sensus(ex_parte_angelorum_revelantium))).
solutio(st(i, 109, 4), 2, nego(ad_negligentiam_praesidentis_pertinere_videntur_ea_quae_per_subditos_male_fiunt)).
%   Ad 3: St Thomas keeps that precedence follows nature among the
%   angels (q.108 a.4, a.2 here); what he denies is the objection's
%   application of it to precedence over the demons, where the power of
%   divine justice prevails over natural power.
solutio(st(i, 109, 4), 3, nego(praelatio_angelorum_super_daemones_sequitur_naturae_ordinem)).

st_cite(praelatio_angelorum_praecipue_attenditur_secundum_illuminationes, 'praelatio enim Angelorum praecipue attenditur secundum illuminationes', 'for the angels'' precedence is especially connected with enlightenment').
st_cite(mali_angeli_cum_sint_tenebrae_non_illuminantur_a_bonis, 'sed mali Angeli, cum sint tenebrae, non illuminantur a bonis', 'but the bad angels, being darkness, are not enlightened by the good angels').
st_cite(ad_negligentiam_praesidentis_pertinere_videntur_ea_quae_per_subditos_male_fiunt, 'ad negligentiam praesidentis pertinere videntur ea quae per subditos male fiunt. Sed Daemones multa mala faciunt', 'superiors are responsible as regards negligence for the evil deeds of their subjects. But the demons do much evil').
st_cite(negligentia_in_angelis_bonis_est_inconveniens, 'si igitur subsunt praelationi bonorum Angelorum, videtur in Angelis bonis esse aliqua negligentia. Quod est inconveniens', 'therefore if they are subject to the good angels, it seems that negligence is to be charged to the good angels; which cannot be admitted').
st_cite(praelatio_angelorum_super_daemones_sequitur_naturae_ordinem, 'praelatio Angelorum sequitur naturae ordinem, ut supra dictum est', 'the angels'' precedence follows upon the order of nature, as above explained').
st_cite(multi_daemones_multis_bonis_angelis_sunt_superiores_ordine_naturae, 'sed si Daemones de singulis ordinibus ceciderunt, ut communiter dicitur, multi Daemones multis bonis Angelis sunt superiores ordine naturae', 'but if the demons fell from every order, as is commonly said, many of the demons are superior to many good angels in the natural order').
st_cite(spiritus_vitae_desertor_atque_peccator_regitur_per_spiritum_vitae_rationalem_pium_et_iustum, 'Augustinus dicit, III de Trin., quod spiritus vitae desertor atque peccator regitur per spiritum vitae rationalem, pium et iustum', 'Augustine says (De Trin. iii), that "the treacherous and sinful spirit of life is ruled by the rational, pious, and just spirit of life"').
st_cite(maxima_perfectio_est_creaturarum_fruentium_deo_qua_daemones_privantur, 'maxima autem perfectio, et per quam maxime Deo appropinquatur, est creaturarum fruentium Deo, sicut sunt sancti Angeli, qua perfectione Daemones privantur', 'now the greatest perfection and that which brings them nearest to God belongs to the creatures who enjoy God, as the holy angels; of which perfection the demons are deprived').
st_cite(illae_creaturae_super_alias_influentiam_habent_quae_sunt_deo_propinquiores, 'totus ordo praelationis primo et originaliter est in Deo, et participatur a creaturis secundum quod Deo magis appropinquant, illae enim creaturae super alias influentiam habent, quae sunt perfectiores et Deo propinquiores', 'the whole order of precedence is first and originally in God; and it is shared by creatures accordingly as they are the nearer to God. For those creatures, which are more perfect and nearer to God, have the power to act on others').
st_cite(boni_angeli_non_totaliter_cohibent_malos_a_nocendo, 'sancti Angeli sunt ministri divinae sapientiae. Unde sicut divina sapientia permittit aliqua mala fieri per malos Angelos vel homines, propter bona quae ex eis elicit; ita et boni Angeli non totaliter cohibent malos a nocendo', 'the holy angels are the ministers of the Divine wisdom. Hence as the Divine wisdom permits some evil to be done by bad angels or men, for the sake of the good that follows; so also the good angels do not entirely restrain the bad from inflicting harm').
st_cite(angelus_qui_est_inferior_ordine_naturae_praeest_daemonibus, 'Angelus qui est inferior ordine naturae, praeest Daemonibus, quamvis superioribus ordine naturae; quia virtus divinae iustitiae, cui inhaerent boni Angeli, potior est quam virtus naturalis Angelorum', 'an angel who is inferior in the natural order presides over demons, although these may be naturally superior; because the power of Divine justice to which the good angels cleave, is stronger than the natural power of the angels').
