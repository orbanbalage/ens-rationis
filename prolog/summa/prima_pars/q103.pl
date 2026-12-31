/*  summa/prima_pars/q103.pl -- I q.103, the government of things in
    general.

    De gubernatione rerum in communi: the world is governed (a.1); the
    end of its government is a good outside it (a.2); it is governed by
    one (a.3); the effects of government are one on the part of the end,
    two in general, innumerable in particular (a.4); all things are
    subject to it (a.5), immediately as to its design, through others as
    to its execution (a.6); nothing happens outside its order (a.7), and
    nothing resists it (a.8).  Texts are in summa/data/prima_pars/q103.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum mundus ab aliquo gubernetur.

conclusio(st(i, 103, 1), prop(a, mundus, governed)).

ratio(st(i, 103, 1), obj(1),
      [ illorum_est_gubernari_quae_moventur_propter_finem - prop(a, governed, moving_or_working_for_an_end),
        res_naturales_non_moventur_propter_finem_quia_non_cognoscunt_finem - prop(e, mundus, moving_or_working_for_an_end) ],
      prop(e, mundus, governed)).
ratio(st(i, 103, 1), obj(2),
      [ eorum_est_proprie_gubernari_quae_ad_aliquid_moventur - prop(a, governed, moved_towards_something),
        mundus_in_se_stabilitatem_habet - prop(e, mundus, moved_towards_something) ],
      prop(e, mundus, governed)).
ratio(st(i, 103, 1), obj(3),
      [ quod_habet_necessitatem_qua_determinatur_ad_unum_non_indiget_gubernante - prop(e, determined_to_one_by_an_inherent_necessity, governed),
        principaliores_mundi_partes_necessitate_determinantur_ad_unum - prop(a, mundus, determined_to_one_by_an_inherent_necessity) ],
      prop(e, mundus, governed)).
ratio(st(i, 103, 1), sed_contra,
      [ tu_autem_pater_gubernas_omnia_providentia - prop(a, mundus, governed) ],
      prop(a, mundus, governed)).
%   First, from what appears in things: in nature the better comes about
%   always or for the most part, which would not be unless providence
%   directed natural things to the end of good, which is to govern.
ratio(st(i, 103, 1), respondeo(1),
      [ in_rebus_naturalibus_provenit_quod_melius_est_aut_semper_aut_in_pluribus - prop(a, mundus, one_in_which_the_better_comes_about_always_or_mostly),
        quod_non_contingeret_nisi_per_providentiam_res_dirigerentur_ad_finem - prop(a, one_in_which_the_better_comes_about_always_or_mostly, governed) ],
      prop(a, mundus, governed)).
%   Secondly, from the divine goodness that brought things into being:
%   it belongs to it to lead them to their end, which is to govern.
ratio(st(i, 103, 1), respondeo(2),
      [ ex_consideratione_divinae_bonitatis_per_quam_res_in_esse_productae_sunt - prop(a, mundus, brought_into_being_by_the_divine_goodness),
        ad_divinam_bonitatem_pertinet_ut_res_ad_finem_perducat - prop(a, brought_into_being_by_the_divine_goodness, governed) ],
      prop(a, mundus, governed)).
%   Ad 2: even what is stable in things would fall back into nothing
%   unless it were kept by the hand of the governor.
ratio(st(i, 103, 1), ad(2),
      [ quod_in_rebus_est_stabile_in_nihilum_decideret_nisi_manu_gubernatoris_servaretur - prop(o, governed, moved_towards_something) ],
      prop(o, governed, moved_towards_something)).
%   Ad 3: the natural necessity of creatures is an impression of God
%   directing them, and shows the government of providence.
ratio(st(i, 103, 1), ad(3),
      [ necessitas_naturalis_creaturarum_demonstrat_divinae_providentiae_gubernationem - prop(i, determined_to_one_by_an_inherent_necessity, governed) ],
      prop(i, determined_to_one_by_an_inherent_necessity, governed)).

solutio(st(i, 103, 1), 1, distinguo(res_naturales_non_moventur_propter_finem_quia_non_cognoscunt_finem, sensus(sicut_agens_seipsum_in_finem), sensus(sicut_ab_alio_directum_in_finem))).
solutio(st(i, 103, 1), 2, nego(eorum_est_proprie_gubernari_quae_ad_aliquid_moventur)).
solutio(st(i, 103, 1), 3, nego(quod_habet_necessitatem_qua_determinatur_ad_unum_non_indiget_gubernante)).

st_cite(illorum_est_gubernari_quae_moventur_propter_finem, 'illorum enim est gubernari, quae moventur vel operantur propter finem', 'for it belongs to those things to be governed, which move or work for an end').
st_cite(res_naturales_non_moventur_propter_finem_quia_non_cognoscunt_finem, 'sed res naturales, quae sunt magna pars mundi, non moventur aut operantur propter finem, quia non cognoscunt finem', 'but natural things which make up the greater part of the world do not move, or work for an end; for they have no knowledge of their end').
st_cite(eorum_est_proprie_gubernari_quae_ad_aliquid_moventur, 'eorum est proprie gubernari, quae ad aliquid moventur', 'those things are governed which are moved towards an object').
st_cite(mundus_in_se_stabilitatem_habet, 'sed mundus non videtur ad aliquid moveri, sed in se stabilitatem habet', 'but the world does not appear to be so directed, but has stability in itself').
st_cite(quod_habet_necessitatem_qua_determinatur_ad_unum_non_indiget_gubernante, 'id quod in se habet necessitatem qua determinatur ad unum, non indiget exteriori gubernante', 'what is necessarily determined by its own nature to one particular thing, does not require any external principle of government').
st_cite(principaliores_mundi_partes_necessitate_determinantur_ad_unum, 'sed principaliores mundi partes quadam necessitate determinantur ad unum in suis actibus et motibus', 'but the principal parts of the world are by a certain necessity determined to something particular in their actions and movements').
st_cite(tu_autem_pater_gubernas_omnia_providentia, 'dicitur Sap. XIV, tu autem, pater, gubernas omnia providentia', 'it is written (Wis. 14:3): "But Thou, O Father, governest all things by Thy Providence."').
st_cite(in_rebus_naturalibus_provenit_quod_melius_est_aut_semper_aut_in_pluribus, 'videmus enim in rebus naturalibus provenire quod melius est, aut semper aut in pluribus', 'for we observe that in nature things happen always or nearly always for the best').
st_cite(quod_non_contingeret_nisi_per_providentiam_res_dirigerentur_ad_finem, 'quod non contingeret, nisi per aliquam providentiam res naturales dirigerentur ad finem boni, quod est gubernare', 'which would not be the case unless some sort of providence directed nature towards good as an end; which is to govern').
st_cite(ex_consideratione_divinae_bonitatis_per_quam_res_in_esse_productae_sunt, 'secundo autem apparet idem ex consideratione divinae bonitatis, per quam res in esse productae sunt', 'secondly, this is clear from a consideration of Divine goodness, which ... was the cause of the production of things in existence').
st_cite(ad_divinam_bonitatem_pertinet_ut_res_ad_finem_perducat, 'ultima autem perfectio uniuscuiusque est in consecutione finis. Unde ad divinam bonitatem pertinet ut, sicut produxit res in esse, ita etiam eas ad finem perducat. Quod est gubernare', 'now a thing''s ultimate perfection consists in the attainment of its end. Therefore it belongs to the Divine goodness, as it brought things into existence, so to lead them to their end: and this is to govern').
st_cite(quod_in_rebus_est_stabile_in_nihilum_decideret_nisi_manu_gubernatoris_servaretur, 'et quantum ad utrumque, res indiget gubernatione, quia hoc ipsum quod in rebus est stabile, in nihilum decideret (quia ex nihilo est), nisi manu gubernatoris servaretur', 'and things need governing as to both: because even that which is stable, since it is created from nothing, would return to nothingness were it not sustained by a governing hand').
st_cite(necessitas_naturalis_creaturarum_demonstrat_divinae_providentiae_gubernationem, 'unde sicut necessitas violentiae in motu sagittae demonstrat sagittantis directionem; ita necessitas naturalis creaturarum demonstrat divinae providentiae gubernationem', 'wherefore, as the violent necessity in the movement of the arrow shows the action of the archer, so the natural necessity of things shows the government of Divine Providence').

%   ================================================================
%   a.2  Utrum finis gubernationis mundi sit aliquid extra mundum.

conclusio(st(i, 103, 2), prop(a, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).

ratio(st(i, 103, 2), obj(1),
      [ illud_est_finis_gubernationis_ad_quod_res_gubernata_perducitur - prop(a, finis_gubernationis_mundi, that_to_which_the_thing_governed_is_brought),
        illud_ad_quod_res_perducitur_est_aliquod_bonum_in_ipsa_re - prop(e, that_to_which_the_thing_governed_is_brought, a_good_extrinsic_to_the_whole_universe) ],
      prop(e, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).
ratio(st(i, 103, 2), obj(2),
      [ finium_quidam_sunt_operationes_quidam_opera - prop(a, finis_gubernationis_mundi, either_an_operation_or_a_work),
        nihil_extrinsecum_a_toto_universo_potest_esse_operatum - prop(e, either_an_operation_or_a_work, a_good_extrinsic_to_the_whole_universe) ],
      prop(e, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).
%   Obj 3: the good of a multitude is order and peace, and the world is
%   a multitude: its end is the peaceful order in things themselves.
ratio(st(i, 103, 2), obj(3),
      [ bonum_multitudinis_est_ordo_et_pax_mundus_in_rerum_multitudine_consistit - prop(a, finis_gubernationis_mundi, a_good_existing_in_the_things_themselves),
        implicitum_bonum_in_ipsis_rebus_existens_non_est_extrinsecum - prop(e, a_good_existing_in_the_things_themselves, a_good_extrinsic_to_the_whole_universe) ],
      prop(e, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).
ratio(st(i, 103, 2), sed_contra,
      [ universa_propter_se_operatus_est_dominus - prop(a, finis_gubernationis_mundi, that_for_which_the_lord_made_all_things),
        ipse_autem_est_extra_totum_ordinem_universi - prop(a, that_for_which_the_lord_made_all_things, a_good_extrinsic_to_the_whole_universe) ],
      prop(a, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).
%   The end answers to the beginning, and the beginning of things is
%   outside the whole universe, namely God.
ratio(st(i, 103, 2), respondeo(1),
      [ finis_respondet_principio - prop(a, finis_gubernationis_mundi, answering_to_the_beginning_of_things),
        principium_rerum_est_aliquid_extrinsecum_a_toto_universo - prop(a, answering_to_the_beginning_of_things, a_good_extrinsic_to_the_whole_universe) ],
      prop(a, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).
%   By reason: the universal end is the universal good, good by its
%   essence; and in the whole universe of creatures every good is good
%   by participation.
ratio(st(i, 103, 2), respondeo(2),
      [ finis_universalis_est_bonum_universale_quod_est_per_suam_essentiam_bonum - prop(a, finis_gubernationis_mundi, good_by_its_essence),
        in_tota_universitate_creaturarum_nullum_est_bonum_quod_non_sit_participative_bonum - prop(a, good_by_its_essence, a_good_extrinsic_to_the_whole_universe) ],
      prop(a, finis_gubernationis_mundi, a_good_extrinsic_to_the_whole_universe)).
%   Ad 1: a good is attained as a form in us, as a work, or as a thing
%   possessed: nothing prevents that to which the universe is brought
%   being an extrinsic good.
ratio(st(i, 103, 2), ad(1),
      [ nihil_prohibet_illud_ad_quod_perducitur_universum_esse_bonum_extrinsecum - prop(i, that_to_which_the_thing_governed_is_brought, a_good_extrinsic_to_the_whole_universe) ],
      prop(i, that_to_which_the_thing_governed_is_brought, a_good_extrinsic_to_the_whole_universe)).
%   Ad 2: the Philosopher speaks of the ends of arts; the extrinsic good
%   is the end of government as possessed and represented.
ratio(st(i, 103, 2), ad(2),
      [ bonum_extrinsecum_est_finis_gubernationis_sicut_habitum_et_repraesentatum - prop(e, finis_gubernationis_mundi, either_an_operation_or_a_work) ],
      prop(e, finis_gubernationis_mundi, either_an_operation_or_a_work)).

solutio(st(i, 103, 2), 1, nego(illud_ad_quod_res_perducitur_est_aliquod_bonum_in_ipsa_re)).
solutio(st(i, 103, 2), 2, nego(finium_quidam_sunt_operationes_quidam_opera)).
solutio(st(i, 103, 2), 3, distinguo(bonum_multitudinis_est_ordo_et_pax_mundus_in_rerum_multitudine_consistit, sensus(de_fine_non_ultimo_scilicet_ordine_universi), sensus(de_ultimo_fine))).

st_cite(illud_est_finis_gubernationis_ad_quod_res_gubernata_perducitur, 'illud enim est finis gubernationis rei, ad quod res gubernata perducitur', 'for the end of the government of a thing is that whereto the thing governed is brought').
st_cite(illud_ad_quod_res_perducitur_est_aliquod_bonum_in_ipsa_re, 'sed illud ad quod res aliqua perducitur, est aliquod bonum in ipsa re, sicut infirmus perducitur ad sanitatem', 'but that whereto a thing is brought is some good in the thing itself; thus a sick man is brought back to health').
st_cite(finium_quidam_sunt_operationes_quidam_opera, 'philosophus dicit, I Ethic., quod finium quidam sunt operationes, quidam opera, idest operata', 'the Philosopher says (Ethic. i, 1): "Some ends are an operation; some are a work"').
st_cite(nihil_extrinsecum_a_toto_universo_potest_esse_operatum, 'sed nihil extrinsecum a toto universo potest esse operatum, operatio autem est in ipsis operantibus', 'but nothing can be produced by the whole universe outside itself; and operation exists in the agent').
st_cite(bonum_multitudinis_est_ordo_et_pax_mundus_in_rerum_multitudine_consistit, 'bonum multitudinis videtur esse ordo et pax, quae est tranquillitas ordinis ... Sed mundus in quadam rerum multitudine consistit', 'the good of the multitude seems to consist in order, and peace which is the "tranquillity of order," ... But the world is composed of a multitude of things').
st_cite(implicitum_bonum_in_ipsis_rebus_existens_non_est_extrinsecum, '(implicitum:) bonum in ipsis rebus existens non est bonum extrinsecum', '(implicit:) a good existing in the things themselves is not an extrinsic good').
st_cite(universa_propter_se_operatus_est_dominus, 'dicitur Prov. XVI, universa propter se operatus est dominus', 'it is written (Prov. 16:4): "The Lord hath made all things for Himself."').
st_cite(ipse_autem_est_extra_totum_ordinem_universi, 'ipse autem est extra totum ordinem universi', 'but God is outside the entire order of the universe').
st_cite(finis_respondet_principio, 'cum finis respondeat principio, non potest fieri ut, principio cognito, quid sit rerum finis ignoretur', 'as the end of a thing corresponds to its beginning, it is not possible to be ignorant of the end of things if we know their beginning').
st_cite(principium_rerum_est_aliquid_extrinsecum_a_toto_universo, 'cum igitur principium rerum sit aliquid extrinsecum a toto universo, scilicet Deus', 'therefore, since the beginning of all things is something outside the universe, namely, God').
st_cite(finis_universalis_est_bonum_universale_quod_est_per_suam_essentiam_bonum, 'finis autem universalis rerum omnium est quoddam bonum universale. Bonum autem universale est quod est per se et per suam essentiam bonum', 'while the universal end of all things is the Universal Good; Which is good of Itself by virtue of Its Essence').
st_cite(in_tota_universitate_creaturarum_nullum_est_bonum_quod_non_sit_participative_bonum, 'manifestum est autem quod in tota universitate creaturarum nullum est bonum quod non sit participative bonum', 'now it is manifest that in the whole created universe there is not a good which is not such by participation').
st_cite(nihil_prohibet_illud_ad_quod_perducitur_universum_esse_bonum_extrinsecum, 'unde nihil prohibet illud ad quod perducitur universum, esse quoddam bonum extrinsecum', 'wherefore nothing prevents something outside the universe being the good to which it is directed').
st_cite(bonum_extrinsecum_est_finis_gubernationis_sicut_habitum_et_repraesentatum, 'sic igitur potest dici quod bonum extrinsecum a toto universo est finis gubernationis rerum sicut habitum et repraesentatum', 'therefore we may say that some good outside the whole universe is the end of the government of the universe, as something possessed and represented').

%   ================================================================
%   a.3  Utrum mundus gubernetur ab uno.

conclusio(st(i, 103, 3), prop(a, mundus, governed_by_one)).

ratio(st(i, 103, 3), obj(1),
      [ de_causa_per_effectus_iudicamus - prop(e, moved_and_operating_not_uniformly, governed_by_one),
        res_non_uniformiter_moventur_et_operantur - prop(a, mundus, moved_and_operating_not_uniformly) ],
      prop(e, mundus, governed_by_one)).
ratio(st(i, 103, 3), obj(2),
      [ quae_gubernantur_ab_uno_a_se_invicem_non_dissentiunt - prop(a, governed_by_one, free_of_strife_among_its_parts),
        res_creatae_a_se_invicem_dissentiunt - prop(e, mundus, free_of_strife_among_its_parts) ],
      prop(e, mundus, governed_by_one)).
ratio(st(i, 103, 3), obj(3),
      [ in_natura_semper_invenitur_quod_melius_est - prop(a, mundus, disposed_as_is_better),
        melius_est_simul_esse_duos_quam_unum - prop(e, disposed_as_is_better, governed_by_one) ],
      prop(e, mundus, governed_by_one)).
ratio(st(i, 103, 3), sed_contra,
      [ nobis_est_unus_deus_pater_et_dominus_unus - prop(a, mundus, governed_by_him_who_is_one_god_and_one_lord),
        implicitum_qui_ab_uno_deo_et_domino_gubernatur_ab_uno_gubernatur - prop(a, governed_by_him_who_is_one_god_and_one_lord, governed_by_one) ],
      prop(a, mundus, governed_by_one)).
%   The end of the world's government is what is essentially good, the
%   best; so its government is the best, and the best is by one.
ratio(st(i, 103, 3), respondeo(1),
      [ necesse_est_quod_mundi_gubernatio_sit_optima - prop(a, mundus, governed_with_the_best_government),
        optima_gubernatio_est_quae_fit_per_unum - prop(a, governed_with_the_best_government, governed_by_one) ],
      prop(a, mundus, governed_by_one)).
%   Why the best is by one: the ruler of a multitude intends unity or
%   peace, and the proper cause of unity is one.
ratio(st(i, 103, 3), respondeo(2),
      [ id_ad_quod_tendit_intentio_multitudinem_gubernantis_est_unitas - prop(a, governed_with_the_best_government, directed_to_unity_or_peace),
        unitatis_causa_per_se_est_unum - prop(a, directed_to_unity_or_peace, governed_by_one) ],
      prop(a, governed_with_the_best_government, governed_by_one)).
%   Ad 1: the diversity of movements is from the diversity of the things
%   moved, not of the governors.
ratio(st(i, 103, 3), ad(1),
      [ difformitas_motuum_est_ex_diversitate_mobilium_non_ex_diversitate_gubernantium - prop(i, moved_and_operating_not_uniformly, governed_by_one) ],
      prop(i, moved_and_operating_not_uniformly, governed_by_one)).

solutio(st(i, 103, 3), 1, nego(de_causa_per_effectus_iudicamus)).
solutio(st(i, 103, 3), 2, distinguo(res_creatae_a_se_invicem_dissentiunt, sensus(quantum_ad_fines_proximos), sensus(quantum_ad_finem_ultimum_sub_uno_ordine_universi))).
solutio(st(i, 103, 3), 3, distinguo(melius_est_simul_esse_duos_quam_unum, sensus(in_particularibus_bonis), sensus(in_eo_quod_est_essentialiter_bonum))).

st_cite(de_causa_per_effectus_iudicamus, 'de causa enim per effectus iudicamus', 'for we judge the cause by the effect').
st_cite(res_non_uniformiter_moventur_et_operantur, 'sed in gubernatione rerum apparet quod res non uniformiter moventur et operantur, quaedam enim contingenter, quaedam vero ex necessitate', 'now, we see in the government of the universe that things are not moved and do not operate uniformly, but some contingently and some of necessity').
st_cite(quae_gubernantur_ab_uno_a_se_invicem_non_dissentiunt, 'ea quae gubernantur ab uno, a se invicem non dissentiunt nisi propter imperitiam aut impotentiam gubernantis, quae a Deo sunt procul', 'things which are governed by one do not act against each other, except by the incapacity or unskillfulness of the ruler; which cannot apply to God').
st_cite(res_creatae_a_se_invicem_dissentiunt, 'sed res creatae a se invicem dissentiunt, et contra se invicem pugnant; ut in contrariis apparet', 'but created things agree not together, and act against each other; as is evident in the case of contraries').
st_cite(in_natura_semper_invenitur_quod_melius_est, 'in natura semper invenitur quod melius est', 'in nature we always find what is the better').
st_cite(melius_est_simul_esse_duos_quam_unum, 'sed melius est simul esse duos quam unum, ut dicitur Eccle. IV', 'but it "is better that two should be together than one" (Eccles. 4:9)').
st_cite(nobis_est_unus_deus_pater_et_dominus_unus, 'nobis est unus Deus, pater, et dominus unus. Quorum utrumque ad gubernationem pertinet', '"To us there is but one God, the Father... and one Lord": and both of these pertain to government').
st_cite(implicitum_qui_ab_uno_deo_et_domino_gubernatur_ab_uno_gubernatur, '(implicitum:) quod gubernatur ab eo qui est unus Deus et unus dominus, ab uno gubernatur', '(implicit:) what is governed by Him Who is one God and one Lord is governed by one').
st_cite(necesse_est_quod_mundi_gubernatio_sit_optima, 'cum enim finis gubernationis mundi sit quod est essentialiter bonum, quod est optimum, necesse est quod mundi gubernatio sit optima', 'for since the end of the government of the world is that which is essentially good, which is the greatest good; the government of the world must be the best kind of government').
st_cite(optima_gubernatio_est_quae_fit_per_unum, 'optima autem gubernatio est quae fit per unum', 'now the best government is the government by one').
st_cite(id_ad_quod_tendit_intentio_multitudinem_gubernantis_est_unitas, 'et ideo id ad quod tendit intentio multitudinem gubernantis, est unitas sive pax', 'therefore the intention of a ruler over a multitude is unity, or peace').
st_cite(unitatis_causa_per_se_est_unum, 'unitatis autem causa per se est unum ... Unde multitudo melius gubernatur per unum quam per plures', 'now the proper cause of unity is one ... Therefore a multitude is better governed by one than by several').
st_cite(difformitas_motuum_est_ex_diversitate_mobilium_non_ex_diversitate_gubernantium, 'difformitas ergo motuum est ex diversitate mobilium, quam requirit perfectio universi, ut supra dictum est; non ex diversitate gubernantium', 'wherefore dissimilarity of movements is caused by diversity of things moved, which diversity is essential to the perfection of the universe ... and not by a diversity of governors').

%   ================================================================
%   a.4  Utrum effectus gubernationis sit unus tantum, et non plures.

conclusio(st(i, 103, 4), prop(a, gubernatio_mundi, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good)).
conclusio(st(i, 103, 4), prop(e, gubernatio_mundi, having_only_one_effect)).
conclusio(st(i, 103, 4), prop(a, gubernatio_mundi, having_certain_determinate_effects)).

ratio(st(i, 103, 4), obj(1),
      [ effectus_gubernationis_est_unum_scilicet_bonum_ordinis - prop(a, gubernatio_mundi, causing_the_good_of_order_in_the_things_governed),
        effectus_gubernationis_est_quod_in_rebus_gubernatis_causatur - prop(a, causing_the_good_of_order_in_the_things_governed, having_only_one_effect) ],
      prop(a, gubernatio_mundi, having_only_one_effect)).
ratio(st(i, 103, 4), obj(2),
      [ ab_uno_natum_est_unum_tantum_procedere - prop(a, proceeding_from_one_governor, having_only_one_effect),
        mundus_gubernatur_ab_uno_ut_ostensum_est - prop(a, gubernatio_mundi, proceeding_from_one_governor) ],
      prop(a, gubernatio_mundi, having_only_one_effect)).
ratio(st(i, 103, 4), obj(3),
      [ effectus_multiplicetur_secundum_multitudinem_gubernatorum - prop(a, gubernatio_mundi, having_effects_as_many_as_the_things_governed),
        haec_sunt_nobis_innumerabilia - prop(e, having_effects_as_many_as_the_things_governed, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good) ],
      prop(e, gubernatio_mundi, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good)).
ratio(st(i, 103, 4), sed_contra,
      [ deitas_providentia_et_bonitate_perfecta_omnia_continet - prop(a, gubernatio_mundi, belonging_to_the_providence_that_contains_and_fills_all),
        implicitum_quod_ad_providentiam_pertinet_habet_determinatos_effectus - prop(a, belonging_to_the_providence_that_contains_and_fills_all, having_certain_determinate_effects) ],
      prop(a, gubernatio_mundi, having_certain_determinate_effects)).
%   The effect is judged from the end, the essential good, to whose
%   likeness all tend; the creature is likened to God as good and as the
%   cause of goodness in others: so the two effects are the preservation
%   of things in good and their moving to good.
ratio(st(i, 103, 4), respondeo(1),
      [ creatura_assimilatur_deo_quantum_ad_duo - prop(a, gubernatio_mundi, likening_creatures_to_god_as_good_and_as_cause_of_goodness),
        duo_sunt_effectus_gubernationis_conservatio_et_motio - prop(a, likening_creatures_to_god_as_good_and_as_cause_of_goodness, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good) ],
      prop(a, gubernatio_mundi, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good)).
%   So it has not one effect only, but one on the part of the end (to be
%   likened to the highest good), two in general, and in particular
%   innumerable.
ratio(st(i, 103, 4), respondeo(2),
      [ implicitum_quod_habet_duos_effectus_non_habet_unum_tantum - prop(e, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good, having_only_one_effect),
        duo_sunt_effectus_gubernationis_conservatio_et_motio - prop(a, gubernatio_mundi, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good) ],
      prop(e, gubernatio_mundi, having_only_one_effect)).
ratio(st(i, 103, 4), respondeo(3),
      [ et_sic_in_generali_sunt_duo_effectus_gubernationis - prop(a, gubernatio_mundi, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good),
        implicitum_quod_habet_duos_effectus_in_generali_habet_determinatos_effectus - prop(a, having_two_general_effects_the_preservation_and_the_moving_of_things_to_good, having_certain_determinate_effects) ],
      prop(a, gubernatio_mundi, having_certain_determinate_effects)).
%   Ad 1: the order of the universe includes both the preservation and
%   the movement of things.
ratio(st(i, 103, 4), ad(1),
      [ ordo_universi_includit_conservationem_et_motionem - prop(e, gubernatio_mundi, having_only_one_effect),
        effectus_gubernationis_est_unum_scilicet_bonum_ordinis - prop(a, gubernatio_mundi, causing_the_good_of_order_in_the_things_governed) ],
      prop(o, causing_the_good_of_order_in_the_things_governed, having_only_one_effect)).
%   Ad 2 (and 3): from what has been said.
ratio(st(i, 103, 4), ad(2),
      [ ad_alia_duo_patet_responsio_per_ea_quae_dicta_sunt - prop(e, gubernatio_mundi, having_only_one_effect),
        mundus_gubernatur_ab_uno_ut_ostensum_est - prop(a, gubernatio_mundi, proceeding_from_one_governor) ],
      prop(o, proceeding_from_one_governor, having_only_one_effect)).

solutio(st(i, 103, 4), 1, nego(effectus_gubernationis_est_quod_in_rebus_gubernatis_causatur)).
solutio(st(i, 103, 4), 2, nego(ab_uno_natum_est_unum_tantum_procedere)).
solutio(st(i, 103, 4), 3, distinguo(effectus_multiplicetur_secundum_multitudinem_gubernatorum, sensus(effectus_gubernationis_in_particulari), sensus(effectus_gubernationis_in_generali))).

st_cite(effectus_gubernationis_est_unum_scilicet_bonum_ordinis, 'hoc autem est unum, scilicet bonum ordinis; ut in exercitu patet', 'this is one, namely, the good which consists in order; as may be seen in the example of an army').
st_cite(effectus_gubernationis_est_quod_in_rebus_gubernatis_causatur, 'effectus enim gubernationis esse videtur id quod per gubernationem in rebus gubernatis causatur', 'for the effect of government is that which is caused in the things governed').
st_cite(ab_uno_natum_est_unum_tantum_procedere, 'ab uno natum est unum tantum procedere', 'from one there naturally proceeds but one').
st_cite(mundus_gubernatur_ab_uno_ut_ostensum_est, 'sed mundus gubernatur ab uno, ut ostensum est', 'but the world is governed by one as we have proved').
st_cite(effectus_multiplicetur_secundum_multitudinem_gubernatorum, 'si effectus gubernationis non est unus tantum propter unitatem gubernantis, oportet quod multiplicetur secundum multitudinem gubernatorum', 'if the effect of government is not one by reason of the unity of the Governor, it must be many by reason of the many things governed').
st_cite(haec_sunt_nobis_innumerabilia, 'haec autem sunt nobis innumerabilia', 'but these are too numerous to be counted').
st_cite(deitas_providentia_et_bonitate_perfecta_omnia_continet, 'Dionysius dicit, quod deitas providentia et bonitate perfecta omnia continet, et seipsa implet. Gubernatio autem ad providentiam pertinet', 'Dionysius says (Div. Nom. xii): "God contains all and fills all by His providence and perfect goodness." But government belongs to providence').
st_cite(implicitum_quod_ad_providentiam_pertinet_habet_determinatos_effectus, '(implicitum:) quod ad providentiam omnia continentem et implentem pertinet, aliquos determinatos effectus habet', '(implicit:) what belongs to the providence that contains and fills all has certain definite effects').
st_cite(creatura_assimilatur_deo_quantum_ad_duo, 'creatura enim assimilatur Deo quantum ad duo, scilicet quantum ad id quod Deus bonus est, inquantum creatura est bona; et quantum ad hoc quod Deus est aliis causa bonitatis, inquantum una creatura movet aliam ad bonitatem', 'for the creature is assimilated to God in two things; first, with regard to this, that God is good; and so the creature becomes like Him by being good; and secondly, with regard to this, that God is the cause of goodness in others; and so the creature becomes like God by moving others to be good').
st_cite(duo_sunt_effectus_gubernationis_conservatio_et_motio, 'unde duo sunt effectus gubernationis, scilicet conservatio rerum in bono, et motio earum ad bonum', 'wherefore there are two effects of government, the preservation of things in their goodness, and the moving of things to good').
st_cite(implicitum_quod_habet_duos_effectus_non_habet_unum_tantum, '(implicitum:) quod duos effectus in generali habet, non habet unum tantum', '(implicit:) what has two effects in general has not one effect only').
st_cite(et_sic_in_generali_sunt_duo_effectus_gubernationis, 'et sic in generali sunt duo effectus gubernationis', 'thus there are, in general, two effects of the government').
st_cite(implicitum_quod_habet_duos_effectus_in_generali_habet_determinatos_effectus, '(implicitum:) quod duos effectus in generali habet, aliquos determinatos effectus habet', '(implicit:) what has two effects in general has certain definite effects').
st_cite(ordo_universi_includit_conservationem_et_motionem, 'ordo universi includit in se et conservationem rerum diversarum a Deo institutarum, et motionem earum', 'the order of the universe includes both the preservation of things created by God and their movement').
st_cite(ad_alia_duo_patet_responsio_per_ea_quae_dicta_sunt, 'ad alia duo patet responsio per ea quae dicta sunt', 'from what has been said above, we can gather the replies to the other two objections').

%   ================================================================
%   a.5  Utrum omnia divinae gubernationi subdantur.

conclusio(st(i, 103, 5), prop(a, creature, subject_to_the_divine_government)).

ratio(st(i, 103, 5), obj(1),
      [ quae_gubernationi_alicuius_subsunt_non_sunt_casualia - prop(e, ruled_by_chance, subject_to_the_divine_government),
        vidi_sub_sole_tempus_casumque_in_omnibus - prop(a, a_thing_under_the_sun, ruled_by_chance) ],
      prop(e, a_thing_under_the_sun, subject_to_the_divine_government)).
ratio(st(i, 103, 5), obj(2),
      [ unicuique_est_cura_eorum_quae_gubernantur_ab_ipso - prop(a, subject_to_the_divine_government, cared_for_by_god),
        non_est_deo_cura_de_bobus - prop(e, bos, cared_for_by_god) ],
      prop(e, bos, subject_to_the_divine_government)).
ratio(st(i, 103, 5), obj(3),
      [ quod_seipsum_gubernare_potest_non_indiget_alterius_gubernatione - prop(e, able_to_govern_itself, subject_to_the_divine_government),
        creatura_rationalis_seipsam_gubernare_potest - prop(a, creatura_rationalis, able_to_govern_itself) ],
      prop(e, creatura_rationalis, subject_to_the_divine_government)).
ratio(st(i, 103, 5), sed_contra,
      [ nec_arboris_folium_sine_suarum_partium_convenientia_dereliquit - prop(a, creature, endowed_by_god_with_every_fitting_detail_of_its_nature),
        implicitum_quod_deus_non_dereliquit_eius_gubernationi_subditur - prop(a, endowed_by_god_with_every_fitting_detail_of_its_nature, subject_to_the_divine_government) ],
      prop(a, creature, subject_to_the_divine_government)).
%   God is ruler of things for the same reason as He is their cause, and
%   He is the universal cause of all being: as nothing is not created by
%   Him, so nothing is not subject to His government.
ratio(st(i, 103, 5), respondeo(1),
      [ deus_est_causa_universalis_totius_entis - prop(a, creature, caused_by_god_the_universal_cause_of_all_being),
        secundum_eandem_rationem_competit_deo_esse_gubernatorem_rerum_et_causam - prop(a, caused_by_god_the_universal_cause_of_all_being, subject_to_the_divine_government) ],
      prop(a, creature, subject_to_the_divine_government)).
%   From the end: government extends as far as its end, which is the
%   divine goodness, and nothing is not ordered to it.
ratio(st(i, 103, 5), respondeo(2),
      [ nihil_esse_potest_quod_non_ordinetur_in_divinam_bonitatem - prop(a, creature, ordered_to_the_divine_goodness_as_its_end),
        intantum_gubernatio_se_extendit_inquantum_finis_gubernationis - prop(a, ordered_to_the_divine_goodness_as_its_end, subject_to_the_divine_government) ],
      prop(a, creature, subject_to_the_divine_government)).
%   Ad 1: the very element of chance in these things shows them subject
%   to some government.
ratio(st(i, 103, 5), ad(1),
      [ quod_aliquid_casuale_invenitur_demonstrat_ea_gubernationi_esse_subiecta - prop(a, a_thing_under_the_sun, subject_to_the_divine_government) ],
      prop(a, a_thing_under_the_sun, subject_to_the_divine_government)).
%   Ad 2: the Apostle does not withdraw oxen wholly from God's care, but
%   only as to the mode proper to the rational creature.
ratio(st(i, 103, 5), ad(2),
      [ non_totaliter_subtrahit_boves_a_cura_gubernationis_divinae - prop(a, bos, subject_to_the_divine_government) ],
      prop(a, bos, subject_to_the_divine_government)).
%   Ad 3: the rational creature governs itself by intellect and will,
%   which need to be ruled by God's intellect and will.
ratio(st(i, 103, 5), ad(3),
      [ supra_gubernationem_qua_creatura_rationalis_gubernat_seipsam_indiget_gubernari_a_deo - prop(a, creatura_rationalis, subject_to_the_divine_government),
        creatura_rationalis_seipsam_gubernare_potest - prop(a, creatura_rationalis, able_to_govern_itself) ],
      prop(i, able_to_govern_itself, subject_to_the_divine_government)).

solutio(st(i, 103, 5), 1, distinguo(vidi_sub_sole_tempus_casumque_in_omnibus, sensus(quia_in_quolibet_aliquid_casuale_inveniri_potest), sensus(ita_quod_omnia_quae_in_eis_fiunt_sint_casualia))).
solutio(st(i, 103, 5), 2, distinguo(non_est_deo_cura_de_bobus, sensus(quantum_ad_modum_qui_proprie_competit_rationali_creaturae), sensus(totaliter_a_cura_gubernationis_divinae))).
solutio(st(i, 103, 5), 3, nego(quod_seipsum_gubernare_potest_non_indiget_alterius_gubernatione)).

st_cite(quae_gubernationi_alicuius_subsunt_non_sunt_casualia, 'quae autem gubernationi alicuius subsunt, non sunt casualia', 'but things subject to the Divine government are not ruled by chance').
st_cite(vidi_sub_sole_tempus_casumque_in_omnibus, 'dicitur enim Eccle. IX, vidi sub sole nec velocium esse cursum ... sed tempus casumque in omnibus', 'for it is written (Eccles. 9:11): "I saw that under the sun the race is not to the swift ... but time and chance in all."').
st_cite(unicuique_est_cura_eorum_quae_gubernantur_ab_ipso, 'sed unicuique est cura eorum quae gubernantur ab ipso', 'but he that governs has care for the things he governs').
st_cite(non_est_deo_cura_de_bobus, 'apostolus, I ad Cor. IX, dicit quod non est Deo cura de bobus', 'the Apostle says (1 Cor. 9:9): "God hath no care for oxen."').
st_cite(quod_seipsum_gubernare_potest_non_indiget_alterius_gubernatione, 'illud quod seipsum gubernare potest, non videtur alterius gubernatione indigere', 'what can govern itself needs not to be governed by another').
st_cite(creatura_rationalis_seipsam_gubernare_potest, 'sed creatura rationalis seipsam gubernare potest, cum habeat dominium sui actus, et per se agat', 'but the rational creature can govern itself; since it is master of its own act, and acts of itself').
st_cite(nec_arboris_folium_sine_suarum_partium_convenientia_dereliquit, 'Deus non solum caelum et terram, nec solum hominem et Angelum, sed nec exigui et contemptibilis animantis viscera, nec avis pennulam, nec herbae flosculum, nec arboris folium, sine suarum partium convenientia dereliquit', '"Not only heaven and earth, not only man and angel, even the bowels of the lowest animal, even the wing of the bird, the flower of the plant, the leaf of the tree, hath God endowed with every fitting detail of their nature."').
st_cite(implicitum_quod_deus_non_dereliquit_eius_gubernationi_subditur, '(implicitum:) quod Deus sine suarum partium convenientia non dereliquit, eius gubernationi subditur', '(implicit:) what God has endowed with every fitting detail of its nature is subject to His government').
st_cite(deus_est_causa_universalis_totius_entis, 'Deus autem est causa non quidem particularis unius generis rerum, sed universalis totius entis', 'now God is the cause not indeed only of some particular kind of being, but of the whole universal being').
st_cite(secundum_eandem_rationem_competit_deo_esse_gubernatorem_rerum_et_causam, 'secundum eandem rationem competit Deo esse gubernatorem rerum, et causam earum ... Unde sicut nihil potest esse quod non sit a Deo creatum, ita nihil potest esse quod eius gubernationi non subdatur', 'for the same reason is God the ruler of things as He is their cause ... Wherefore, as there can be nothing which is not created by God, so there can be nothing which is not subject to His government').
st_cite(nihil_esse_potest_quod_non_ordinetur_in_divinam_bonitatem, 'unde cum nihil esse possit quod non ordinetur in divinam bonitatem sicut in finem', 'wherefore, as there can be nothing that is not ordered to the Divine goodness as its end').
st_cite(intantum_gubernatio_se_extendit_inquantum_finis_gubernationis, 'intantum enim alicuius gubernatio se extendit, inquantum se extendere potest finis gubernationis. Finis autem divinae gubernationis est ipsa sua bonitas', 'for a man''s government extends over all those things which come under the end of his government. Now the end of the Divine government is the Divine goodness').
st_cite(quod_aliquid_casuale_invenitur_demonstrat_ea_gubernationi_esse_subiecta, 'et hoc ipsum quod aliquid casuale invenitur in huiusmodi rebus, demonstrat ea alicuius gubernationi esse subiecta', 'and the very fact that an element of chance is found in those things proves that they are subject to government of some kind').
st_cite(non_totaliter_subtrahit_boves_a_cura_gubernationis_divinae, 'cum ergo apostolus dicit quod Deo non est cura de bobus, non totaliter subtrahit boves a cura gubernationis divinae; sed solum quantum ad modum qui proprie competit rationali creaturae', 'hence, when the Apostle says that "God hath no care for oxen," he does not wholly withdraw them from the Divine government, but only as regards the way in which rational creatures are governed').
st_cite(supra_gubernationem_qua_creatura_rationalis_gubernat_seipsam_indiget_gubernari_a_deo, 'creatura rationalis gubernat seipsam per intellectum et voluntatem, quorum utrumque indiget regi et perfici ab intellectu et voluntate Dei. Et ideo supra gubernationem qua creatura rationalis gubernat seipsam tanquam domina sui actus, indiget gubernari a Deo', 'the rational creature governs itself by its intellect and will, both of which require to be governed and perfected by the Divine intellect and will. Therefore above the government whereby the rational creature governs itself as master of its own act, it requires to be governed by God').

%   ================================================================
%   a.6  Utrum omnia immediate gubernentur a Deo.
%   "Governed immediately by God" is taken simply; St Thomas grants it
%   as to the design of government and denies it as to its execution.

conclusio(st(i, 103, 6), prop(a, creature, governed_immediately_by_god_as_to_the_design_of_government)).
conclusio(st(i, 103, 6), prop(o, creature, governed_immediately_by_god)).

ratio(st(i, 103, 6), obj(1),
      [ gregorius_nyssenus_reprehendit_opinionem_platonis_qui_divisit_providentiam_in_tria - prop(a, creature, governed_immediately_by_god) ],
      prop(a, creature, governed_immediately_by_god)).
ratio(st(i, 103, 6), obj(2),
      [ deus_potest_per_seipsum_absque_mediis_causis_omnia_gubernare - prop(a, creature, governable_by_god_himself_without_intermediary_causes),
        melius_est_aliquid_fieri_per_unum_quam_per_multa_si_sit_possibile - prop(a, governable_by_god_himself_without_intermediary_causes, governed_immediately_by_god) ],
      prop(a, creature, governed_immediately_by_god)).
ratio(st(i, 103, 6), obj(3),
      [ nihil_in_deo_est_deficiens_et_imperfectum - prop(a, creature, governed_by_one_in_whom_nothing_is_defective),
        ad_defectum_gubernatoris_pertinet_quod_mediantibus_aliquibus_gubernet - prop(a, governed_by_one_in_whom_nothing_is_defective, governed_immediately_by_god) ],
      prop(a, creature, governed_immediately_by_god)).
ratio(st(i, 103, 6), sed_contra,
      [ corpora_crassiora_per_subtiliora_reguntur_et_spiritus_per_spiritum - prop(o, creature, governed_immediately_by_god) ],
      prop(o, creature, governed_immediately_by_god)).
%   As to the design: the best in practical knowledge is to know the
%   particulars, as the best physician considers the least details; so
%   God has the design of government of all, even the least.
ratio(st(i, 103, 6), respondeo(1),
      [ optimum_in_ratione_practica_est_quod_particularia_cognoscantur - prop(a, creature, a_particular_known_by_the_best_practical_design),
        deus_omnium_etiam_minimorum_particularium_rationem_gubernationis_habet - prop(a, a_particular_known_by_the_best_practical_design, governed_immediately_by_god_as_to_the_design_of_government) ],
      prop(a, creature, governed_immediately_by_god_as_to_the_design_of_government)).
%   As to the execution: it is a greater perfection to be good and the
%   cause of goodness in others; so God makes some things causes of
%   others in governing.
ratio(st(i, 103, 6), respondeo(2),
      [ deus_gubernat_res_ut_quasdam_aliarum_in_gubernando_causas_instituat - prop(o, creature, governed_immediately_by_god) ],
      prop(o, creature, governed_immediately_by_god)).
%   Ad 2: if God governed alone, the perfection of causality would be
%   taken from things.
ratio(st(i, 103, 6), ad(2),
      [ si_solus_deus_gubernaret_subtraheretur_perfectio_causalis_a_rebus - prop(o, governable_by_god_himself_without_intermediary_causes, governed_immediately_by_god) ],
      prop(o, governable_by_god_himself_without_intermediary_causes, governed_immediately_by_god)).
%   Ad 3: ministers belong not only to the imperfection of an earthly
%   king but to his dignity.
ratio(st(i, 103, 6), ad(3),
      [ non_solum_ad_imperfectionem_regis_sed_ad_dignitatem_pertinet_quod_executores_habeat - prop(o, governed_by_one_in_whom_nothing_is_defective, governed_immediately_by_god) ],
      prop(o, governed_by_one_in_whom_nothing_is_defective, governed_immediately_by_god)).

solutio(st(i, 103, 6), 1, distinguo(gregorius_nyssenus_reprehendit_opinionem_platonis_qui_divisit_providentiam_in_tria, sensus(quantum_ad_rationem_gubernationis), sensus(quantum_ad_executionem_gubernationis))).
solutio(st(i, 103, 6), 2, nego(melius_est_aliquid_fieri_per_unum_quam_per_multa_si_sit_possibile)).
solutio(st(i, 103, 6), 3, nego(ad_defectum_gubernatoris_pertinet_quod_mediantibus_aliquibus_gubernet)).

st_cite(gregorius_nyssenus_reprehendit_opinionem_platonis_qui_divisit_providentiam_in_tria, 'Gregorius enim Nyssenus reprehendit opinionem Platonis, qui divisit providentiam in tria', 'for Gregory of Nyssa (Nemesius, De Nat. Hom.) reproves the opinion of Plato who divides providence into three parts').
st_cite(deus_potest_per_seipsum_absque_mediis_causis_omnia_gubernare, 'sed Deus potest per seipsum absque mediis causis omnia gubernare', 'but God can by Himself govern all things without any intermediary cause').
st_cite(melius_est_aliquid_fieri_per_unum_quam_per_multa_si_sit_possibile, 'melius est aliquid fieri per unum quam per multa, si sit possibile, ut dicitur in VIII Physic.', 'it is better that a thing be done by one, if possible, than by many, as the Philosopher says (Phys. viii, 6)').
st_cite(nihil_in_deo_est_deficiens_et_imperfectum, 'nihil in Deo est deficiens et imperfectum', 'in God nothing is defective or imperfect').
st_cite(ad_defectum_gubernatoris_pertinet_quod_mediantibus_aliquibus_gubernet, 'sed ad defectum gubernatoris pertinere videtur quod mediantibus aliquibus gubernet, sicut rex terrenus', 'but it seems to be imperfect in a ruler to govern by means of others; thus an earthly king').
st_cite(corpora_crassiora_per_subtiliora_reguntur_et_spiritus_per_spiritum, 'quemadmodum corpora crassiora et inferiora per subtiliora et potentiora quodam ordine reguntur; ita omnia corpora per spiritum vitae rationalem', '"As the lower and grosser bodies are ruled in a certain orderly way by bodies of greater subtlety and power; so all bodies are ruled by the rational spirit of life"').
st_cite(optimum_in_ratione_practica_est_quod_particularia_cognoscantur, 'optimum autem in omni genere vel ratione vel cognitione practica, qualis est ratio gubernationis, in hoc consistit, quod particularia cognoscantur, in quibus est actus', 'now the highest degree of goodness in any practical order, design or knowledge (and such is the design of government) consists in knowing the individuals acted upon').
st_cite(deus_omnium_etiam_minimorum_particularium_rationem_gubernationis_habet, 'unde oportet dicere quod Deus omnium etiam minimorum particularium rationem gubernationis habeat', 'therefore we must say that God has the design of the government of all things, even of the very least').
st_cite(deus_gubernat_res_ut_quasdam_aliarum_in_gubernando_causas_instituat, 'maior autem perfectio est quod aliquid in se sit bonum, et etiam sit aliis causa bonitatis, quam si esset solummodo in se bonum. Et ideo sic Deus gubernat res, ut quasdam aliarum in gubernando causas instituat', 'now it is a greater perfection for a thing to be good in itself and also the cause of goodness in others, than only to be good in itself. Therefore God so governs things that He makes some of them to be causes of others in government').
st_cite(si_solus_deus_gubernaret_subtraheretur_perfectio_causalis_a_rebus, 'si solus Deus gubernaret, subtraheretur perfectio causalis a rebus', 'if God governed alone, things would be deprived of the perfection of causality').
st_cite(non_solum_ad_imperfectionem_regis_sed_ad_dignitatem_pertinet_quod_executores_habeat, 'non solum pertinet ad imperfectionem regis terreni quod executores habeat suae gubernationis, sed etiam ad regis dignitatem', 'that an earthly king should have ministers to execute his laws is a sign not only of his being imperfect, but also of his dignity').

%   ================================================================
%   a.7  Utrum aliquid possit evenire praeter ordinem divinae
%        gubernationis.

conclusio(st(i, 103, 7), prop(e, happening_in_things, outside_the_order_of_the_divine_government)).
conclusio(st(i, 103, 7), prop(i, happening_in_things, outside_the_order_of_some_particular_cause)).

%   Obj 1-3 conclude that something happens outside the order: evil, the
%   fortuitous and the contingent, which (tacitly) are found in things.
ratio(st(i, 103, 7), obj(1),
      [ deus_per_bonum_cuncta_disponit - prop(a, malum_in_rebus, outside_the_order_of_the_divine_government),
        implicitum_aliquid_est_malum_in_rebus - prop(a, malum_in_rebus, happening_in_things) ],
      prop(i, happening_in_things, outside_the_order_of_the_divine_government)).
ratio(st(i, 103, 7), obj(2),
      [ nihil_est_casuale_quod_evenit_secundum_praeordinationem_gubernantis - prop(a, eventus_casualis, outside_the_order_of_the_divine_government),
        implicitum_aliquid_in_rebus_est_fortuitum_et_casuale - prop(a, eventus_casualis, happening_in_things) ],
      prop(i, happening_in_things, outside_the_order_of_the_divine_government)).
ratio(st(i, 103, 7), obj(3),
      [ ordo_divinae_gubernationis_est_certus_et_immutabilis - prop(a, effectus_contingens, outside_the_order_of_the_divine_government),
        implicitum_aliquid_est_in_rebus_contingens - prop(a, effectus_contingens, happening_in_things) ],
      prop(i, happening_in_things, outside_the_order_of_the_divine_government)).
ratio(st(i, 103, 7), sed_contra,
      [ in_ditione_tua_cuncta_sunt_posita - prop(a, happening_in_things, placed_in_the_power_of_god),
        non_est_qui_possit_resistere_tuae_voluntati - prop(e, placed_in_the_power_of_god, outside_the_order_of_the_divine_government) ],
      prop(e, happening_in_things, outside_the_order_of_the_divine_government)).
%   What happens outside the order of a particular cause comes from some
%   other, impeding cause, which must be reduced to the first universal
%   cause; and God is the first universal cause of all being.
ratio(st(i, 103, 7), respondeo(1),
      [ quam_causam_necesse_est_reducere_in_primam_causam_universalem - prop(a, happening_in_things, reducible_to_the_first_universal_cause),
        deus_est_prima_causa_universalis_totius_entis - prop(e, reducible_to_the_first_universal_cause, outside_the_order_of_the_divine_government) ],
      prop(e, happening_in_things, outside_the_order_of_the_divine_government)).
ratio(st(i, 103, 7), respondeo(2),
      [ praeter_ordinem_alicuius_particularis_causae_aliquis_effectus_evenire_potest - prop(i, happening_in_things, outside_the_order_of_some_particular_cause) ],
      prop(i, happening_in_things, outside_the_order_of_some_particular_cause)).

solutio(st(i, 103, 7), 1, distinguo(deus_per_bonum_cuncta_disponit, sensus(extra_ordinem_alicuius_particularis_boni), sensus(totaliter_extra_ordinem_gubernationis_divinae))).
solutio(st(i, 103, 7), 2, distinguo(nihil_est_casuale_quod_evenit_secundum_praeordinationem_gubernantis, sensus(per_ordinem_ad_causas_particulares), sensus(quantum_ad_divinam_providentiam))).
solutio(st(i, 103, 7), 3, distinguo(ordo_divinae_gubernationis_est_certus_et_immutabilis, sensus(per_comparationem_ad_proximas_causas), sensus(extra_totum_ordinem_gubernationis_divinae))).

st_cite(deus_per_bonum_cuncta_disponit, 'dicit enim Boetius, in III de Consol., quod Deus per bonum cuncta disponit. Si ergo nihil in rebus contingit praeter ordinem divinae gubernationis, sequeretur quod nihil esset malum in rebus', 'for Boethius says (De Consol. iii) that "God disposes all for good." Therefore, if nothing happens outside the order of the Divine government, it would follow that no evil exists').
st_cite(implicitum_aliquid_est_malum_in_rebus, '(implicitum:) aliquid est malum in rebus', '(implicit:) there is evil in things').
st_cite(nihil_est_casuale_quod_evenit_secundum_praeordinationem_gubernantis, 'nihil est casuale quod evenit secundum praeordinationem alicuius gubernantis', 'nothing that is in accordance with the pre-ordination of a ruler occurs by chance').
st_cite(implicitum_aliquid_in_rebus_est_fortuitum_et_casuale, '(implicitum:) aliquid in rebus est fortuitum et casuale', '(implicit:) something in things is fortuitous and casual').
st_cite(ordo_divinae_gubernationis_est_certus_et_immutabilis, 'ordo divinae gubernationis est certus et immutabilis, quia est secundum rationem aeternam. Si igitur nihil possit contingere in rebus praeter ordinem divinae gubernationis, sequitur quod omnia ex necessitate eveniant, et nihil sit in rebus contingens', 'the order of Divine Providence is certain and unchangeable; because it is in accordance with the eternal design. Therefore, if nothing happens outside the order of the Divine government, it follows that all things happen by necessity, and nothing is contingent').
st_cite(implicitum_aliquid_est_in_rebus_contingens, '(implicitum:) aliquid est in rebus contingens', '(implicit:) something in things is contingent').
st_cite(in_ditione_tua_cuncta_sunt_posita, 'dicitur Esther XIII, domine Deus, rex omnipotens, in ditione tua cuncta sunt posita', 'it is written (Esther 13:9): "O Lord, Lord, almighty King, all things are in Thy power"').
st_cite(non_est_qui_possit_resistere_tuae_voluntati, 'et non est qui possit resistere tuae voluntati', '"and there is none that can resist Thy will."').
st_cite(quam_causam_necesse_est_reducere_in_primam_causam_universalem, 'praeter ordinem particularis causae nihil provenit nisi ex aliqua alia causa impediente, quam quidem causam necesse est reducere in primam causam universalem', 'no effect results outside the order of a particular cause, except through some other impeding cause; which other cause must itself be reduced to the first universal cause').
st_cite(deus_est_prima_causa_universalis_totius_entis, 'cum igitur Deus sit prima causa universalis non unius generis tantum, sed universaliter totius entis; impossibile est quod aliquid contingat praeter ordinem divinae gubernationis', 'therefore as God is the first universal cause, not of one genus only, but of all being in general, it is impossible for anything to occur outside the order of the Divine government').
st_cite(praeter_ordinem_alicuius_particularis_causae_aliquis_effectus_evenire_potest, 'praeter ordinem alicuius particularis causae, aliquis effectus evenire potest; non autem praeter ordinem causae universalis', 'it is possible for an effect to result outside the order of some particular cause; but not outside the order of the universal cause').

%   ================================================================
%   a.8  Utrum aliquid possit reniti contra ordinem gubernationis
%        Dei.

conclusio(st(i, 103, 8), prop(e, creature, resisting_the_order_of_the_divine_government)).

ratio(st(i, 103, 8), obj(1),
      [ lingua_eorum_et_adinventiones_eorum_contra_dominum - prop(i, creature, resisting_the_order_of_the_divine_government) ],
      prop(i, creature, resisting_the_order_of_the_divine_government)).
ratio(st(i, 103, 8), obj(2),
      [ nullus_rex_iuste_punit_eos_qui_eius_ordinationi_non_repugnant - prop(a, justly_punished_by_god, resisting_the_order_of_the_divine_government),
        implicitum_aliqui_iuste_puniuntur_a_deo - prop(a, justly_punished_by_god, creature) ],
      prop(i, creature, resisting_the_order_of_the_divine_government)).
ratio(st(i, 103, 8), obj(3),
      [ quaelibet_res_est_subiecta_ordini_divinae_gubernationis - prop(a, opposing_another_thing, resisting_the_order_of_the_divine_government),
        una_res_ab_alia_impugnatur - prop(a, opposing_another_thing, creature) ],
      prop(i, creature, resisting_the_order_of_the_divine_government)).
ratio(st(i, 103, 8), sed_contra,
      [ non_est_aliquid_quod_summo_huic_bono_vel_velit_vel_possit_obsistere - prop(e, creature, resisting_the_order_of_the_divine_government) ],
      prop(e, creature, resisting_the_order_of_the_divine_government)).
%   Considered in general, as it proceeds from the governing cause of
%   all: first, the order of divine government tends wholly to good, and
%   each thing in its operation tends only to good.
ratio(st(i, 103, 8), respondeo(1),
      [ unaquaeque_res_in_sua_operatione_non_tendit_nisi_ad_bonum - prop(a, creature, tending_in_its_operation_only_to_good),
        ordo_divinae_gubernationis_totaliter_in_bonum_tendit - prop(e, tending_in_its_operation_only_to_good, resisting_the_order_of_the_divine_government) ],
      prop(e, creature, resisting_the_order_of_the_divine_government)).
%   Secondly, every inclination, natural or voluntary, is an impression
%   from the first mover, as the arrow's from the archer.
ratio(st(i, 103, 8), respondeo(2),
      [ omnis_inclinatio_rei_est_impressio_a_primo_movente - prop(a, creature, one_whose_every_inclination_is_an_impression_from_the_first_mover),
        omnia_quasi_propria_sponte_perveniunt_in_id_ad_quod_divinitus_ordinantur - prop(e, one_whose_every_inclination_is_an_impression_from_the_first_mover, resisting_the_order_of_the_divine_government) ],
      prop(e, creature, resisting_the_order_of_the_divine_government)).

solutio(st(i, 103, 8), 1, distinguo(lingua_eorum_et_adinventiones_eorum_contra_dominum, sensus(contranituntur_cuidam_determinato_bono), sensus(totaliter_renitantur_ordini_divinae_gubernationis))).
solutio(st(i, 103, 8), 2, distinguo(nullus_rex_iuste_punit_eos_qui_eius_ordinationi_non_repugnant, sensus(contranituntur_cuidam_determinato_bono), sensus(totaliter_renitantur_ordini_divinae_gubernationis))).
solutio(st(i, 103, 8), 3, distinguo(quaelibet_res_est_subiecta_ordini_divinae_gubernationis, sensus(ordini_qui_est_ex_aliqua_causa_particulari), sensus(ordini_qui_dependet_a_causa_universali_totius))).

st_cite(lingua_eorum_et_adinventiones_eorum_contra_dominum, 'dicitur enim Isaiae III, lingua eorum et adinventiones eorum contra dominum', 'for it is written (Is. 3:8): "Their tongue and their devices are against the Lord."').
st_cite(nullus_rex_iuste_punit_eos_qui_eius_ordinationi_non_repugnant, 'nullus rex iuste punit eos qui eius ordinationi non repugnant', 'a king does not justly punish those who do not rebel against his commands').
st_cite(implicitum_aliqui_iuste_puniuntur_a_deo, '(implicitum:) aliqui iuste puniuntur a Deo', '(implicit:) some are justly punished by God').
st_cite(quaelibet_res_est_subiecta_ordini_divinae_gubernationis, 'quaelibet res est subiecta ordini divinae gubernationis', 'everything is subject to the order of the Divine government').
st_cite(una_res_ab_alia_impugnatur, 'sed una res ab alia impugnatur', 'but some things oppose others').
st_cite(non_est_aliquid_quod_summo_huic_bono_vel_velit_vel_possit_obsistere, 'dicit Boetius, in III de Consol., non est aliquid quod summo huic bono vel velit vel possit obsistere', 'Boethius says (De Consol. iii): "There is nothing that can desire or is able to resist this sovereign good."').
st_cite(unaquaeque_res_in_sua_operatione_non_tendit_nisi_ad_bonum, 'unaquaeque res in sua operatione et conatu non tendit nisi ad bonum, nullus enim respiciens ad malum operatur, ut Dionysius dicit', 'everything by its own operation and effort tends to good only, "for no one acts intending evil," as Dionysius says').
st_cite(ordo_divinae_gubernationis_totaliter_in_bonum_tendit, 'primo quidem, ex hoc quod ordo divinae gubernationis totaliter in bonum tendit', 'firstly from the fact that the order of the Divine government is wholly directed to good').
st_cite(omnis_inclinatio_rei_est_impressio_a_primo_movente, 'omnis inclinatio alicuius rei vel naturalis vel voluntaria, nihil est aliud quam quaedam impressio a primo movente', 'every inclination of anything, whether natural or voluntary, is nothing but a kind of impression from the first mover').
st_cite(omnia_quasi_propria_sponte_perveniunt_in_id_ad_quod_divinitus_ordinantur, 'unde omnia quae agunt vel naturaliter vel voluntarie, quasi propria sponte perveniunt in id ad quod divinitus ordinantur', 'wherefore every agent, whether natural or free, attains to its divinely appointed end, as though of its own accord').
