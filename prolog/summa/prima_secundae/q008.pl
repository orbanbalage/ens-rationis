/*  summa/prima_secundae/q008.pl -- I-II q.8, the will, in regard to
    what it wills.

    De voluntate, quorum sit ut volitorum: the will is of the good alone
    (a.1); as a power it extends to the means, as an act it is properly
    of the end alone (a.2); the will is moved to the means by the same
    act by which it is moved to the end as the reason for willing them,
    but to the end absolutely by another act (a.3).
    Texts are in summa/data/prima_secundae/q008.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum voluntas sit tantum boni.

conclusio(st(i_ii, 8, 1), prop(a, voluntas, appetitus_tantum_boni)).

%   Obj 1: the same power regards opposites; good and evil are
%   opposites; so the will, being of good, is of evil too.
ratio(st(i_ii, 8, 1), obj(1),
      [ eadem_enim_est_potentia_oppositorum - prop(a, potentia_boni, potentia_mali),
        implicitum_voluntas_est_potentia_boni - prop(a, voluntas, potentia_boni),
        implicitum_potentia_mali_non_est_tantum_boni - prop(e, potentia_mali, appetitus_tantum_boni) ],
      prop(e, voluntas, appetitus_tantum_boni)).
%   Obj 2: rational powers are directed to opposite purposes; the will
%   is a rational power.
ratio(st(i_ii, 8, 1), obj(2),
      [ potentiae_rationales_se_habent_ad_opposita_prosequenda - prop(a, potentia_rationalis, potentia_ad_opposita_prosequenda),
        voluntas_est_potentia_rationalis - prop(a, voluntas, potentia_rationalis),
        implicitum_potentia_ad_opposita_prosequenda_non_est_tantum_boni - prop(e, potentia_ad_opposita_prosequenda, appetitus_tantum_boni) ],
      prop(e, voluntas, appetitus_tantum_boni)).
%   Obj 3: good and being are convertible; but volition is also of
%   non-beings.
ratio(st(i_ii, 8, 1), obj(3),
      [ voluntas_non_solum_est_entium_sed_etiam_non_entium - prop(a, voluntas, appetitus_non_entium),
        bonum_et_ens_convertuntur - prop(e, appetitus_non_entium, appetitus_tantum_boni) ],
      prop(e, voluntas, appetitus_tantum_boni)).
%   Sed contra: Dionysius.
ratio(st(i_ii, 8, 1), sed_contra,
      [ malum_est_praeter_voluntatem_et_omnia_bonum_appetunt - prop(a, voluntas, appetitus_tantum_boni) ],
      prop(a, voluntas, appetitus_tantum_boni)).
%   The will is a rational appetite; every appetite is only of good,
%   being an inclination to what is like and suitable.
ratio(st(i_ii, 8, 1), respondeo,
      [ voluntas_est_appetitus_quidam_rationalis - prop(a, voluntas, appetitus_in_genere),
        omnis_appetitus_non_est_nisi_boni - prop(a, appetitus_in_genere, appetitus_tantum_boni) ],
      prop(a, voluntas, appetitus_tantum_boni)).

%   Ad 1: the same power regards opposites, but not in the same way: the
%   will regards good by desiring it, evil by shunning it ("nolition").
solutio(st(i_ii, 8, 1), 1, distinguo(eadem_enim_est_potentia_oppositorum, sensus(quantum_ad_fugam_mali), sensus(quantum_ad_appetitum_mali))).
%   Ad 2: a rational power is directed to the opposites contained under
%   its proper object, not to any opposites.
solutio(st(i_ii, 8, 1), 2, distinguo(potentiae_rationales_se_habent_ad_opposita_prosequenda, sensus(de_oppositis_quae_sub_obiecto_convenienti_continentur), sensus(de_quibuslibet_oppositis))).
%   Ad 3: what is not a being in nature is taken as a being of reason,
%   and so apprehended under the aspect of good.
solutio(st(i_ii, 8, 1), 3, distinguo(bonum_et_ens_convertuntur, sensus(de_non_ente_in_rerum_natura_ut_non_ente), sensus(de_non_ente_accepto_ut_ens_in_ratione))).

st_cite(eadem_enim_est_potentia_oppositorum, 'Eadem enim est potentia oppositorum, sicut visus albi et nigri. Sed bonum et malum sunt opposita', 'For the same power regards opposites; for instance, sight regards white and black. But good and evil are opposites').
st_cite(implicitum_voluntas_est_potentia_boni, '(implicitum:) voluntas est boni', '(implicit:) the will is of good').
st_cite(implicitum_potentia_mali_non_est_tantum_boni, '(implicitum:) potentia quae est mali non est tantum boni', '(implicit:) a power that is of evil is not of good only').
st_cite(potentiae_rationales_se_habent_ad_opposita_prosequenda, 'Praeterea, potentiae rationales se habent ad opposita prosequenda, secundum philosophum', 'Further, rational powers can be directed to opposite purposes, according to the Philosopher').
st_cite(voluntas_est_potentia_rationalis, 'Sed voluntas est potentia rationalis, est enim in ratione, ut dicitur in III de anima', 'But the will is a rational power, since it is "in the reason," as is stated in De Anima iii, 9').
st_cite(implicitum_potentia_ad_opposita_prosequenda_non_est_tantum_boni, '(implicitum:) potentia quae se habet ad opposita prosequenda non est tantum ad volendum bonum', '(implicit:) a power directed to opposite purposes is not confined to good').
st_cite(voluntas_non_solum_est_entium_sed_etiam_non_entium, 'Sed voluntas non solum est entium, sed etiam non entium, volumus enim quandoque non ambulare et non loqui', 'But volition is directed not only to beings, but also to non-beings. For sometimes we wish "not to walk," or "not to speak"').
st_cite(bonum_et_ens_convertuntur, 'Praeterea, bonum et ens convertuntur', 'Further, good and being are convertible').
st_cite(malum_est_praeter_voluntatem_et_omnia_bonum_appetunt, 'Sed contra est quod Dionysius dicit, IV cap. de Div. Nom., quod malum est praeter voluntatem, et quod omnia bonum appetunt', 'Dionysius says (Div. Nom. iv) that "evil is outside the scope of the will," and that "all things desire good."').
st_cite(voluntas_est_appetitus_quidam_rationalis, 'Respondeo dicendum quod voluntas est appetitus quidam rationalis', 'The will is a rational appetite').
st_cite(omnis_appetitus_non_est_nisi_boni, 'Omnis autem appetitus non est nisi boni. Cuius ratio est quia appetitus nihil aliud est quam inclinatio appetentis in aliquid. Nihil autem inclinatur nisi in aliquid simile et conveniens', 'Now every appetite is only of something good. The reason of this is that the appetite is nothing else than an inclination of a person desirous of a thing towards that thing. Now every inclination is to something like and suitable to the thing inclined').

%   ================================================================
%   a.2  Utrum voluntas sit tantum finis, an etiam eorum quae sunt ad
%        finem.
%   "voluntas" here is the power; "actus simplex voluntatis" its act.

conclusio(st(i_ii, 8, 2), prop(a, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)).
conclusio(st(i_ii, 8, 2), prop(a, actus_simplex_voluntatis, ipsius_finis_tantum)).

%   Obj 1: volition is of the end, choice of the means.
ratio(st(i_ii, 8, 2), obj(1),
      [ voluntas_est_finis_electio_autem_eorum_quae_sunt_ad_finem - prop(a, voluntas, ipsius_finis_tantum),
        implicitum_quod_est_finis_tantum_non_se_extendit_ad_ea_quae_sunt_ad_finem - prop(e, ipsius_finis_tantum, se_extendens_ad_ea_quae_sunt_ad_finem) ],
      prop(e, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)).
%   Obj 2: objects differing in genus have different powers; the end and
%   the means are in different genera of good; so if the will is of the
%   end it is not of the means.
ratio(st(i_ii, 8, 2), obj(2),
      [ ad_ea_quae_sunt_diversa_genere_diversae_potentiae_animae_ordinantur - prop(e, potentia_animae, potentia_diversorum_generum),
        implicitum_voluntas_est_potentia_animae - prop(a, voluntas, potentia_animae),
        finis_et_ea_quae_sunt_ad_finem_sunt_in_diverso_genere_boni - if(prop(a, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem), prop(a, voluntas, potentia_diversorum_generum)) ],
      prop(e, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)).
%   Obj 3: habits are proportionate to powers; in the practical arts the
%   end belongs to one art, the means to another.
ratio(st(i_ii, 8, 2), obj(3),
      [ habitus_proportionantur_potentiis_ergo_quod_diversificat_habitum_diversificat_potentiam - prop(a, quod_diversificat_habitum, quod_diversificat_potentiam),
        in_artibus_operativis_ad_aliud_pertinet_finis_et_ad_aliud_quod_est_ad_finem - prop(a, distinctio_finis_et_eius_quod_est_ad_finem, quod_diversificat_habitum),
        ergo_cum_voluntas_sit_finis_non_erit_eorum_quae_sunt_ad_finem - if(prop(a, distinctio_finis_et_eius_quod_est_ad_finem, quod_diversificat_potentiam), prop(e, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)) ],
      prop(e, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)).
%   Sed contra: in natural things the same power passes through the
%   middle and reaches the term; the means are a middle to the end.
ratio(st(i_ii, 8, 2), sed_contra,
      [ in_rebus_naturalibus_per_eandem_potentiam_aliquid_pertransit_media_et_pertingit_ad_terminum - prop(a, potentia_pertingens_ad_terminum, pertransiens_media),
        ea_quae_sunt_ad_finem_sunt_quaedam_media - prop(a, pertransiens_media, se_extendens_ad_ea_quae_sunt_ad_finem),
        si_voluntas_est_finis - prop(a, voluntas, potentia_pertingens_ad_terminum) ],
      prop(a, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)).
%   As a power: every power extends to all in which the aspect of its
%   object is found; and good is found in the means too.
ratio(st(i_ii, 8, 2), respondeo(1),
      [ ratio_boni_invenitur_non_solum_in_fine_sed_etiam_in_his_quae_sunt_ad_finem - prop(a, voluntas, se_extendens_ad_omne_in_quo_invenitur_ratio_sui_obiecti),
        ad_ea_se_extendit_unaquaeque_potentia_in_quibus_inveniri_potest_ratio_sui_obiecti - prop(a, se_extendens_ad_omne_in_quo_invenitur_ratio_sui_obiecti, se_extendens_ad_ea_quae_sunt_ad_finem) ],
      prop(a, voluntas, se_extendens_ad_ea_quae_sunt_ad_finem)).
%   As an act: the simple act of a power is of what is in itself its
%   object; and what is good and willed in itself is the end.
ratio(st(i_ii, 8, 2), respondeo(2),
      [ simplex_actus_potentiae_est_in_id_quod_est_secundum_se_obiectum_potentiae - prop(a, actus_simplex_voluntatis, actus_in_id_quod_est_secundum_se_obiectum),
        id_quod_est_propter_se_bonum_et_volitum_est_finis - prop(a, actus_in_id_quod_est_secundum_se_obiectum, ipsius_finis_tantum) ],
      prop(a, actus_simplex_voluntatis, ipsius_finis_tantum)).
%   Ad 3: not everything that diversifies habits diversifies powers,
%   since habits are determinations of powers to special acts.
ratio(st(i_ii, 8, 2), ad(3),
      [ habitus_sunt_quaedam_determinationes_potentiarum_ad_aliquos_speciales_actus - prop(a, determinatio_potentiae_ad_specialem_actum, quod_diversificat_habitum),
        implicitum_determinatio_potentiae_non_diversificat_potentiam - prop(e, determinatio_potentiae_ad_specialem_actum, quod_diversificat_potentiam) ],
      prop(o, quod_diversificat_habitum, quod_diversificat_potentiam)).

%   Ad 1: the Philosopher speaks of the will as the simple act, not as
%   the power.
solutio(st(i_ii, 8, 2), 1, distinguo(voluntas_est_finis_electio_autem_eorum_quae_sunt_ad_finem, sensus(secundum_quod_voluntas_nominat_simplicem_actum), sensus(secundum_quod_voluntas_nominat_potentiam))).
%   Ad 2: different powers answer to genera on an equal footing; the
%   useful and the righteous are as what is of itself and what is for
%   another, and such are referred to the same power.
solutio(st(i_ii, 8, 2), 2, distinguo(ad_ea_quae_sunt_diversa_genere_diversae_potentiae_animae_ordinantur, sensus(de_diversis_generibus_ex_aequo_se_habentibus), sensus(de_his_quae_se_habent_sicut_secundum_se_et_secundum_alterum))).
solutio(st(i_ii, 8, 2), 3, nego(habitus_proportionantur_potentiis_ergo_quod_diversificat_habitum_diversificat_potentiam)).

st_cite(voluntas_est_finis_electio_autem_eorum_quae_sunt_ad_finem, 'Dicit enim philosophus, in III Ethic., quod voluntas est finis, electio autem eorum quae sunt ad finem', 'For the Philosopher says (Ethic. iii, 2) that "volition is of the end, while choice is of the means."').
st_cite(implicitum_quod_est_finis_tantum_non_se_extendit_ad_ea_quae_sunt_ad_finem, '(implicitum:) quod est finis tantum non est eorum quae sunt ad finem', '(implicit:) what is of the end only is not of the means').
st_cite(ad_ea_quae_sunt_diversa_genere_diversae_potentiae_animae_ordinantur, 'Praeterea, ad ea quae sunt diversa genere, diversae potentiae animae ordinantur, ut dicitur in VI Ethic.', 'Further, "For objects differing in genus there are corresponding different powers of the soul"').
st_cite(implicitum_voluntas_est_potentia_animae, '(implicitum:) voluntas est potentia animae', '(implicit:) the will is a power of the soul').
st_cite(finis_et_ea_quae_sunt_ad_finem_sunt_in_diverso_genere_boni, 'Sed finis et ea quae sunt ad finem sunt in diverso genere boni', 'Now, the end and the means are in different genera of good').
st_cite(habitus_proportionantur_potentiis_ergo_quod_diversificat_habitum_diversificat_potentiam, 'Praeterea, habitus proportionantur potentis, cum sint earum perfectiones', 'Further, habits are proportionate to powers, since they are perfections thereof').
st_cite(in_artibus_operativis_ad_aliud_pertinet_finis_et_ad_aliud_quod_est_ad_finem, 'Sed in habitibus qui dicuntur artes operativae, ad aliud pertinet finis, et ad aliud quod est ad finem', 'But in those habits which are called practical arts, the end belongs to one, and the means to another art').
st_cite(ergo_cum_voluntas_sit_finis_non_erit_eorum_quae_sunt_ad_finem, 'Ergo, cum voluntas sit finis, non erit eorum quae sunt ad finem', 'Therefore, since volition is of the end, it is not of the means').
st_cite(in_rebus_naturalibus_per_eandem_potentiam_aliquid_pertransit_media_et_pertingit_ad_terminum, 'Sed contra est, quia in rebus naturalibus per eandem potentiam aliquid pertransit media, et pertingit ad terminum', 'In natural things, it is by the same power that a thing passes through the middle space, and arrives at the terminus').
st_cite(ea_quae_sunt_ad_finem_sunt_quaedam_media, 'Sed ea quae sunt ad finem, sunt quaedam media per quae pervenitur ad finem sicut ad terminum', 'But the means are a kind of middle space, through which one arrives at the end or terminus').
st_cite(si_voluntas_est_finis, 'Ergo, si voluntas est finis, ipsa etiam est eorum quae sunt ad finem', 'Therefore, if volition is of the end, it is also of the means').
st_cite(ratio_boni_invenitur_non_solum_in_fine_sed_etiam_in_his_quae_sunt_ad_finem, 'Ratio autem boni, quod est obiectum potentiae voluntatis, invenitur non solum in fine, sed etiam in his quae sunt ad finem', 'Now the aspect of good, which is the object of the power of the will, may be found not only in the end, but also in the means').
st_cite(ad_ea_se_extendit_unaquaeque_potentia_in_quibus_inveniri_potest_ratio_sui_obiecti, 'Ad ea enim se extendit unaquaeque potentia, in quibus inveniri potest quocumque modo ratio sui obiecti', 'For every power extends to those things in which may be considered the aspect of the object of that power in any way whatever').
st_cite(simplex_actus_potentiae_est_in_id_quod_est_secundum_se_obiectum_potentiae, 'Simplex autem actus potentiae est in id quod est secundum se obiectum potentiae', 'Now the simple act of a power is referred to that which is in itself the object of that power').
st_cite(id_quod_est_propter_se_bonum_et_volitum_est_finis, 'Id autem quod est propter se bonum et volitum, est finis. Unde voluntas proprie est ipsius finis', 'But that which is good and willed in itself is the end. Wherefore volition, properly speaking, is of the end itself').
st_cite(habitus_sunt_quaedam_determinationes_potentiarum_ad_aliquos_speciales_actus, 'habitus enim sunt quaedam determinationes potentiarum ad aliquos speciales actus', 'since habits are certain determinations of powers to certain special acts').
st_cite(implicitum_determinatio_potentiae_non_diversificat_potentiam, '(implicitum:) determinatio potentiae ad specialem actum non diversificat ipsam potentiam', '(implicit:) the determination of a power to a special act does not diversify the power itself').

%   ================================================================
%   a.3  Utrum eodem actu voluntas feratur in finem, et in id quod est
%        ad finem.

conclusio(st(i_ii, 8, 3), prop(o, actus_quo_vult_finem, actus_quo_vult_media)).
conclusio(st(i_ii, 8, 3), prop(a, actus_quo_vult_media, actus_quo_vult_finem)).

%   Obj 1: where one thing is for another, there is only one; and the
%   will wills the means only for the end.
ratio(st(i_ii, 8, 3), obj(1),
      [ ubi_est_unum_propter_alterum_ibi_est_unum_tantum - if(prop(a, actus_quo_vult_media, volens_propter_finem), prop(a, actus_quo_vult_finem, actus_quo_vult_media)),
        voluntas_non_vult_id_quod_est_ad_finem_nisi_propter_finem - prop(a, actus_quo_vult_media, volens_propter_finem) ],
      prop(a, actus_quo_vult_finem, actus_quo_vult_media)).
%   Obj 2: the end is the reason for willing the means, as light for
%   seeing colors; and light and color are seen by the same act.
ratio(st(i_ii, 8, 3), obj(2),
      [ eodem_actu_videtur_lumen_et_color - prop(a, visio_luminis, visio_coloris),
        finis_est_ratio_volendi_ea_quae_sunt_ad_finem_sicut_lumen_est_ratio_visionis_colorum - if(prop(a, visio_luminis, visio_coloris), prop(a, actus_quo_vult_finem, actus_quo_vult_media)) ],
      prop(a, actus_quo_vult_finem, actus_quo_vult_media)).
%   Obj 3: one and the same natural movement tends through the middle
%   to the term; the means are to the end as the middle to the term.
ratio(st(i_ii, 8, 3), obj(3),
      [ idem_numero_motus_naturalis_est_qui_per_media_tendit_ad_ultimum - prop(a, motus_naturalis_per_media_ad_ultimum, motus_unus_numero),
        ea_quae_sunt_ad_finem_comparantur_ad_finem_sicut_media_ad_ultimum - if(prop(a, motus_naturalis_per_media_ad_ultimum, motus_unus_numero), prop(a, actus_quo_vult_finem, actus_quo_vult_media)) ],
      prop(a, actus_quo_vult_finem, actus_quo_vult_media)).
%   The sed contra concludes "not by the same act to both"; ad 4: the
%   useful and the righteous are not species of good on an equal
%   footing, so the act can be directed to the end without the means,
%   but not conversely.  The ratio states what it proves, the particular
%   (as ad 4 reads its minor), conclusio_dicta what it says.
conclusio_dicta(st(i_ii, 8, 3), sed_contra, prop(e, actus_quo_vult_finem, actus_quo_vult_media), ad(4)).
ratio(st(i_ii, 8, 3), sed_contra,
      [ actus_diversificantur_secundum_obiecta - prop(e, actus_cuius_obiectum_est_alterius_speciei_boni, actus_quo_vult_media),
        diversae_species_boni_sunt_finis_et_id_quod_est_ad_finem - prop(i, actus_quo_vult_finem, actus_cuius_obiectum_est_alterius_speciei_boni) ],
      prop(o, actus_quo_vult_finem, actus_quo_vult_media)).
%   The will can be moved to the end without the means: to the end
%   absolutely it is moved by another act.
ratio(st(i_ii, 8, 3), respondeo(1),
      [ alius_actus_est_quod_fertur_in_ipsum_finem_absolute - prop(e, actus_quo_fertur_in_finem_absolute, actus_quo_vult_media),
        voluntas_in_ipsum_finem_fertur_uno_modo_absolute_secundum_se - prop(a, actus_quo_fertur_in_finem_absolute, actus_quo_vult_finem) ],
      prop(o, actus_quo_vult_finem, actus_quo_vult_media)).
%   The will cannot be moved to the means unless it is moved to the end,
%   as the reason for willing them, by one and the same movement.
ratio(st(i_ii, 8, 3), respondeo(2),
      [ unus_et_idem_motus_voluntatis_est_quo_fertur_in_finem_ut_rationem_volendi_et_in_ipsa_quae_sunt_ad_finem - prop(a, actus_quo_vult_media, actus_quo_fertur_in_finem_ut_rationem_volendi),
        voluntas_in_ipsum_finem_fertur_alio_modo_sicut_in_rationem_volendi - prop(a, actus_quo_fertur_in_finem_ut_rationem_volendi, actus_quo_vult_finem) ],
      prop(a, actus_quo_vult_media, actus_quo_vult_finem)).
%   Ad 1: the argument holds of the will moved to the end as the reason
%   for willing the means.
ratio(st(i_ii, 8, 3), ad(1),
      [ ratio_illa_procedit_secundum_quod_voluntas_fertur_in_finem_ut_est_ratio_volendi - prop(a, actus_quo_vult_media, actus_quo_fertur_in_finem_ut_rationem_volendi) ],
      prop(a, actus_quo_vult_media, actus_quo_fertur_in_finem_ut_rationem_volendi)).
%   Ad 3: in willing it is the reverse of execution: the will sometimes
%   wills the end and does not proceed to will the means.
ratio(st(i_ii, 8, 3), ad(3),
      [ voluntas_aliquando_vult_finem_et_tamen_non_procedit_ad_volendum_id_quod_est_ad_finem - prop(o, actus_quo_vult_finem, actus_quo_vult_media) ],
      prop(o, actus_quo_vult_finem, actus_quo_vult_media)).

solutio(st(i_ii, 8, 3), 1, distinguo(ubi_est_unum_propter_alterum_ibi_est_unum_tantum, sensus(quantum_ad_finem_ut_est_ratio_volendi_media), sensus(quantum_ad_finem_absolute))).
%   Ad 2: whenever color is seen, light is seen by the same act; but
%   light can be seen without color.
solutio(st(i_ii, 8, 3), 2, distinguo(eodem_actu_videtur_lumen_et_color, sensus(quando_videtur_color), sensus(quando_videtur_lumen))).
solutio(st(i_ii, 8, 3), 3, distinguo(ea_quae_sunt_ad_finem_comparantur_ad_finem_sicut_media_ad_ultimum, sensus(in_executione_operis), sensus(in_volendo_ubi_est_e_converso))).

st_cite(ubi_est_unum_propter_alterum_ibi_est_unum_tantum, 'Quia secundum philosophum, ubi est unum propter alterum, ibi est unum tantum', 'Because according to the Philosopher (Topic. iii, 2) "where one thing is on account of another there is only one."').
st_cite(voluntas_non_vult_id_quod_est_ad_finem_nisi_propter_finem, 'Sed voluntas non vult id quod est ad finem, nisi propter finem', 'But the will does not will the means save on account of the end').
st_cite(eodem_actu_videtur_lumen_et_color, 'Sed eodem actu videtur lumen et color', 'But light and colors are seen by the same act').
st_cite(finis_est_ratio_volendi_ea_quae_sunt_ad_finem_sicut_lumen_est_ratio_visionis_colorum, 'Praeterea, finis est ratio volendi ea quae sunt ad finem, sicut lumen est ratio visionis colorum', 'Further, the end is the reason for willing the means, just as light is the reason of seeing colors').
st_cite(idem_numero_motus_naturalis_est_qui_per_media_tendit_ad_ultimum, 'Praeterea, idem numero motus naturalis est qui per media tendit ad ultimum', 'Further, it is one and the same natural movement which tends through the middle space to the terminus').
st_cite(ea_quae_sunt_ad_finem_comparantur_ad_finem_sicut_media_ad_ultimum, 'Sed ea quae sunt ad finem, comparantur ad finem sicut media ad ultimum', 'But the means are in comparison to the end, as the middle space is to the terminus').
st_cite(actus_diversificantur_secundum_obiecta, 'Sed contra, actus diversificantur secundum obiecta', 'Acts are diversified according to their objects').
st_cite(diversae_species_boni_sunt_finis_et_id_quod_est_ad_finem, 'Sed diversae species boni sunt finis, et id quod est ad finem, quod dicitur utile', 'But the end is a different species of good from the means, which are a useful good').
st_cite(alius_actus_est_quod_fertur_in_ipsum_finem_absolute, 'Sed alius actus est quod fertur in ipsum finem absolute', 'But it is another act whereby the will is moved to the end absolutely').
st_cite(voluntas_in_ipsum_finem_fertur_uno_modo_absolute_secundum_se, 'Sic ergo voluntas in ipsum finem dupliciter fertur, uno modo, absolute secundum se', 'Accordingly the will is moved to the end in two ways: first, to the end absolutely and in itself').
st_cite(unus_et_idem_motus_voluntatis_est_quo_fertur_in_finem_ut_rationem_volendi_et_in_ipsa_quae_sunt_ad_finem, 'Manifestum est ergo quod unus et idem motus voluntatis est quo fertur in finem, secundum quod est ratio volendi ea quae sunt ad finem, et in ipsa quae sunt ad finem', 'Hence it is evident that the will is moved by one and the same movement, to the end, as the reason for willing the means; and to the means themselves').
st_cite(voluntas_in_ipsum_finem_fertur_alio_modo_sicut_in_rationem_volendi, 'alio modo, sicut in rationem volendi ea quae sunt ad finem', 'secondly, as the reason for willing the means').
st_cite(ratio_illa_procedit_secundum_quod_voluntas_fertur_in_finem_ut_est_ratio_volendi, 'Ad primum ergo dicendum quod ratio illa procedit secundum quod voluntas fertur in finem, ut est ratio volendi ea quae sunt ad finem', 'This argument holds in respect of the will being moved to the end as the reason for willing the means').
st_cite(voluntas_aliquando_vult_finem_et_tamen_non_procedit_ad_volendum_id_quod_est_ad_finem, 'Et similiter voluntas aliquando vult finem, et tamen non procedit ad volendum id quod est ad finem', 'And in like manner the will sometimes wills the end, and yet does not proceed to will the means').
