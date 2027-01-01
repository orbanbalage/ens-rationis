/*  summa/prima_secundae/q010.pl -- I-II q.10, the manner in which the
    will is moved.

    De modo quo voluntas movetur: the will wills something naturally,
    good in general (a.1); as to the exercise of its act no object moves
    it of necessity, as to its specification happiness does and
    particular goods do not (a.2); it is not moved of necessity by a
    passion of the lower appetite (a.3); nor by God, who moves it
    according to its nature, except to what it wills naturally (a.4).
    Texts are in summa/data/prima_secundae/q010.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum voluntas ad aliquid naturaliter moveatur.

conclusio(st(i_ii, 10, 1), prop(a, voluntas, volens_aliquid_naturaliter)).

%   Obj 1: the natural agent is condivided with the voluntary.
ratio(st(i_ii, 10, 1), obj(1),
      [ agens_naturale_dividitur_contra_agens_voluntarium - prop(e, agens_voluntarium, volens_aliquid_naturaliter),
        implicitum_voluntas_est_agens_voluntarium - prop(a, voluntas, agens_voluntarium) ],
      prop(e, voluntas, volens_aliquid_naturaliter)).
%   Obj 2: what is natural is always in a thing; no movement is always in
%   the will.
ratio(st(i_ii, 10, 1), obj(2),
      [ id_quod_est_naturale_inest_alicui_semper - prop(a, volens_aliquid_naturaliter, semper_actu_volens),
        nullus_motus_inest_voluntati_semper - prop(e, voluntas, semper_actu_volens) ],
      prop(e, voluntas, volens_aliquid_naturaliter)).
%   Obj 3: nature is determinate to one; the will is referred to
%   opposites.
ratio(st(i_ii, 10, 1), obj(3),
      [ natura_est_determinata_ad_unum - prop(a, volens_aliquid_naturaliter, determinatum_ad_unum),
        sed_voluntas_se_habet_ad_opposita - prop(e, voluntas, determinatum_ad_unum) ],
      prop(e, voluntas, volens_aliquid_naturaliter)).
%   Sed contra: the movement of the will follows the act of the
%   intellect, which understands some things naturally.
ratio(st(i_ii, 10, 1), sed_contra,
      [ motus_voluntatis_sequitur_actum_intellectus - if(prop(a, intellectus, intelligens_aliquid_naturaliter), prop(a, voluntas, volens_aliquid_naturaliter)),
        intellectus_aliqua_intelligit_naturaliter - prop(a, intellectus, intelligens_aliquid_naturaliter) ],
      prop(a, voluntas, volens_aliquid_naturaliter)).
%   Taking nature for the substance, the principle of what belongs to a
%   thing is natural; so the principle of voluntary movements must be
%   something naturally willed: good in general, the last end, and all
%   that befits the willer according to his nature.
ratio(st(i_ii, 10, 1), respondeo,
      [ principium_motuum_voluntariorum_oportet_esse_aliquid_naturaliter_volitum - prop(a, voluntas, cuius_motuum_principium_est_aliquid_naturaliter_volitum),
        hoc_est_bonum_in_communi_in_quod_voluntas_naturaliter_tendit - prop(a, cuius_motuum_principium_est_aliquid_naturaliter_volitum, volens_aliquid_naturaliter) ],
      prop(a, voluntas, volens_aliquid_naturaliter)).

%   Ad 1: the will is distinguished from nature as one cause from
%   another; but, founded on a nature, it shares the movement proper to
%   nature.
solutio(st(i_ii, 10, 1), 1, distinguo(agens_naturale_dividitur_contra_agens_voluntarium, sensus(quantum_ad_modum_causandi_proprium_voluntatis), sensus(quantum_ad_motum_naturae_participatum_in_voluntate))).
%   Ad 2: what is natural as following the form is always in act; what
%   belongs to movement is not.
solutio(st(i_ii, 10, 1), 2, distinguo(id_quod_est_naturale_inest_alicui_semper, sensus(de_naturali_consequente_formam_tantum), sensus(de_naturali_quod_pertinet_ad_motum))).
%   Ad 3: to the will, an immaterial power, corresponds naturally one
%   general thing, the good; to none of the particular goods under it is
%   it determined.
solutio(st(i_ii, 10, 1), 3, distinguo(sed_voluntas_se_habet_ad_opposita, sensus(quantum_ad_particularia_bona), sensus(quantum_ad_unum_commune_scilicet_bonum))).

st_cite(agens_naturale_dividitur_contra_agens_voluntarium, 'Agens enim naturale dividitur contra agens voluntarium, ut patet in principio II Physic.', 'For the natural agent is condivided with the voluntary agent, as stated at the beginning of Phys. ii, 1').
st_cite(implicitum_voluntas_est_agens_voluntarium, '(implicitum:) voluntas est agens voluntarium', '(implicit:) the will is a voluntary agent').
st_cite(id_quod_est_naturale_inest_alicui_semper, 'Praeterea, id quod est naturale, inest alicui semper; sicut igni esse calidum', 'Further, that which is natural is in a thing always: as "being hot" is in fire').
st_cite(nullus_motus_inest_voluntati_semper, 'Sed nullus motus inest voluntati semper', 'But no movement is always in the will').
st_cite(natura_est_determinata_ad_unum, 'Praeterea, natura est determinata ad unum', 'Further, nature is determinate to one thing').
st_cite(sed_voluntas_se_habet_ad_opposita, 'Sed voluntas se habet ad opposita', 'whereas the will is referred to opposites').
st_cite(motus_voluntatis_sequitur_actum_intellectus, 'Sed contra est quod motus voluntatis sequitur actum intellectus', 'The movement of the will follows the movement of the intellect').
st_cite(intellectus_aliqua_intelligit_naturaliter, 'Sed intellectus aliqua intelligit naturaliter', 'But the intellect understands some things naturally').
st_cite(principium_motuum_voluntariorum_oportet_esse_aliquid_naturaliter_volitum, 'Similiter etiam principium motuum voluntariorum oportet esse aliquid naturaliter volitum', 'In like manner the principle of voluntary movements must be something naturally willed').
st_cite(hoc_est_bonum_in_communi_in_quod_voluntas_naturaliter_tendit, 'Hoc autem est bonum in communi, in quod voluntas naturaliter tendit, sicut etiam quaelibet potentia in suum obiectum', 'Now this is good in general, to which the will tends naturally, as does each power to its object').

%   ================================================================
%   a.2  Utrum voluntas moveatur de necessitate a suo obiecto.

conclusio(st(i_ii, 10, 2), prop(e, obiectum_voluntatis, movens_voluntatem_ex_necessitate_quantum_ad_exercitium)).
conclusio(st(i_ii, 10, 2), prop(a, beatitudo_hominis, movens_voluntatem_ex_necessitate)).
conclusio(st(i_ii, 10, 2), prop(o, obiectum_voluntatis, movens_voluntatem_ex_necessitate)).
conclusio(st(i_ii, 10, 2), prop(a, voluntas, non_motum_ex_necessitate_ad_alterum_oppositorum)).

%   Obj 1: the object is to the will as mover to movable; and a
%   sufficient mover moves the movable of necessity.
ratio(st(i_ii, 10, 2), obj(1),
      [ obiectum_voluntatis_comparatur_ad_ipsam_sicut_motivum_ad_mobile - prop(a, obiectum_voluntatis, motivum_sufficiens_voluntatis),
        motivum_si_sit_sufficiens_ex_necessitate_movet_mobile - prop(a, motivum_sufficiens_voluntatis, movens_voluntatem_ex_necessitate) ],
      prop(a, obiectum_voluntatis, movens_voluntatem_ex_necessitate)).
%   Obj 2: the will, like the intellect, is an immaterial power ordered
%   to a universal object; and the intellect is moved of necessity by its
%   object.
ratio(st(i_ii, 10, 2), obj(2),
      [ intellectus_ex_necessitate_movetur_a_suo_obiecto - prop(a, intellectus, motum_ex_necessitate_a_suo_obiecto),
        sicut_voluntas_est_vis_immaterialis_ita_et_intellectus - if(prop(a, intellectus, motum_ex_necessitate_a_suo_obiecto), prop(a, obiectum_voluntatis, movens_voluntatem_ex_necessitate)) ],
      prop(a, obiectum_voluntatis, movens_voluntatem_ex_necessitate)).
%   Obj 3: whatever one wills is the end or ordained to it; the end one
%   wills necessarily, like a principle; and the end is the reason for
%   willing the means.
ratio(st(i_ii, 10, 2), obj(3),
      [ omne_quod_quis_vult_aut_est_finis_aut_aliquid_ordinatum_ad_finem - prop(a, obiectum_voluntatis, finis_vel_ordinatum_ad_finem),
        finem_aliquis_ex_necessitate_vult_et_sic_etiam_ea_quae_sunt_ad_finem - prop(a, finis_vel_ordinatum_ad_finem, movens_voluntatem_ex_necessitate) ],
      prop(a, obiectum_voluntatis, movens_voluntatem_ex_necessitate)).
%   Sed contra: the rational powers are directed to opposites, and the
%   will is a rational power.
ratio(st(i_ii, 10, 2), sed_contra,
      [ potentiae_rationales_sunt_ad_opposita - prop(a, potentia_rationalis, non_motum_ex_necessitate_ad_alterum_oppositorum),
        voluntas_est_potentia_rationalis_est_enim_in_ratione - prop(a, voluntas, potentia_rationalis) ],
      prop(a, voluntas, non_motum_ex_necessitate_ad_alterum_oppositorum)).
%   As to the exercise, no object moves the will of necessity, since one
%   can not think of it.
ratio(st(i_ii, 10, 2), respondeo(1),
      [ potest_aliquis_de_quocumque_obiecto_non_cogitare - prop(a, obiectum_voluntatis, de_quo_aliquis_potest_non_cogitare),
        et_per_consequens_neque_actu_velle_illud - prop(e, de_quo_aliquis_potest_non_cogitare, movens_voluntatem_ex_necessitate_quantum_ad_exercitium) ],
      prop(e, obiectum_voluntatis, movens_voluntatem_ex_necessitate_quantum_ad_exercitium)).
%   As to the specification: an object good from every point of view the
%   will wills of necessity; such is happiness alone, the perfect good.
ratio(st(i_ii, 10, 2), respondeo(2),
      [ illud_solum_bonum_quod_est_perfectum_et_cui_nihil_deficit_est_beatitudo - prop(a, beatitudo_hominis, bonum_perfectum_cui_nihil_deficit),
        si_proponatur_obiectum_quod_sit_universaliter_bonum_ex_necessitate_voluntas_in_illud_tendet - prop(a, bonum_perfectum_cui_nihil_deficit, movens_voluntatem_ex_necessitate) ],
      prop(a, beatitudo_hominis, movens_voluntatem_ex_necessitate)).
%   Particular goods, lacking some good, can be set aside or approved.
ratio(st(i_ii, 10, 2), respondeo(3),
      [ si_proponatur_obiectum_quod_non_secundum_quamlibet_considerationem_sit_bonum_non_ex_necessitate_voluntas_feretur - prop(e, bonum_particulare_deficiens, movens_voluntatem_ex_necessitate),
        alia_particularia_bona_possunt_repudiari_vel_approbari_a_voluntate - prop(a, bonum_particulare_deficiens, obiectum_voluntatis) ],
      prop(o, obiectum_voluntatis, movens_voluntatem_ex_necessitate)).
%   The will can tend to one and the same thing from various points of
%   view.
ratio(st(i_ii, 10, 2), respondeo(4),
      [ voluntas_potest_in_idem_ferri_secundum_diversas_considerationes - prop(a, voluntas, non_motum_ex_necessitate_ad_alterum_oppositorum) ],
      prop(a, voluntas, non_motum_ex_necessitate_ad_alterum_oppositorum)).
%   Ad 3: other things, without which the end can be gained, are not
%   willed of necessity by one who wills the end.
ratio(st(i_ii, 10, 2), ad(3),
      [ alia_sine_quibus_finis_haberi_potest_non_ex_necessitate_vult_qui_vult_finem - prop(e, ordinatum_ad_finem_sine_quo_finis_haberi_potest, movens_voluntatem_ex_necessitate),
        implicitum_quod_est_ad_finem_est_aliquid_ordinatum_ad_finem - prop(a, ordinatum_ad_finem_sine_quo_finis_haberi_potest, finis_vel_ordinatum_ad_finem) ],
      prop(o, finis_vel_ordinatum_ad_finem, movens_voluntatem_ex_necessitate)).

%   Ad 1: the sufficient mover is only the object that in every respect
%   has the aspect of the mover.
solutio(st(i_ii, 10, 2), 1, distinguo(obiectum_voluntatis_comparatur_ad_ipsam_sicut_motivum_ad_mobile, sensus(de_obiecto_quod_totaliter_habet_rationem_motivi), sensus(de_obiecto_quod_in_aliquo_deficit))).
%   Ad 2: the intellect is moved of necessity by what is always and
%   necessarily true, not by the contingent.
solutio(st(i_ii, 10, 2), 2, distinguo(intellectus_ex_necessitate_movetur_a_suo_obiecto, sensus(a_tali_obiecto_quod_est_semper_et_ex_necessitate_verum), sensus(ab_eo_quod_potest_esse_verum_et_falsum))).
%   Ad 3: the last end, the perfect good, moves of necessity, and what it
%   cannot be had without; not the rest.
solutio(st(i_ii, 10, 2), 3, distinguo(finem_aliquis_ex_necessitate_vult_et_sic_etiam_ea_quae_sunt_ad_finem, sensus(de_fine_ultimo_et_his_sine_quibus_finis_haberi_non_potest), sensus(de_his_sine_quibus_finis_haberi_potest))).

st_cite(obiectum_voluntatis_comparatur_ad_ipsam_sicut_motivum_ad_mobile, 'Obiectum enim voluntatis comparatur ad ipsam sicut motivum ad mobile, ut patet in III de anima', 'For the object of the will is compared to the will as mover to movable, as stated in De Anima iii, 10').
st_cite(motivum_si_sit_sufficiens_ex_necessitate_movet_mobile, 'Sed motivum, si sit sufficiens, ex necessitate movet mobile', 'But a mover, if it be sufficient, moves the movable of necessity').
st_cite(intellectus_ex_necessitate_movetur_a_suo_obiecto, 'Sed intellectus ex necessitate movetur a suo obiecto', 'But the intellect is moved, of necessity, by its object').
st_cite(sicut_voluntas_est_vis_immaterialis_ita_et_intellectus, 'Praeterea, sicut voluntas est vis immaterialis, ita et intellectus, et utraque potentia ad obiectum universale ordinatur', 'Further, just as the will is an immaterial power, so is the intellect: and both powers are ordained to a universal object').
st_cite(omne_quod_quis_vult_aut_est_finis_aut_aliquid_ordinatum_ad_finem, 'Praeterea, omne quod quis vult, aut est finis, aut aliquid ordinatum ad finem', 'Further, whatever one wills, is either the end, or something ordained to an end').
st_cite(finem_aliquis_ex_necessitate_vult_et_sic_etiam_ea_quae_sunt_ad_finem, 'Sed finem aliquis ex necessitate vult, ut videtur, quia est sicut principium in speculativis, cui ex necessitate assentimus. Finis autem est ratio volendi ea quae sunt ad finem, et sic videtur quod etiam ea quae sunt ad finem, ex necessitate velimus', 'But, seemingly, one wills an end necessarily: because it is like the principle in speculative matters, to which principle one assents of necessity. Now the end is the reason for willing the means; and so it seems that we will the means also necessarily').
st_cite(potentiae_rationales_sunt_ad_opposita, 'Sed contra est quod potentiae rationales, secundum philosophum, sunt ad opposita', 'The rational powers, according to the Philosopher (Metaph. ix, 2) are directed to opposites').
st_cite(voluntas_est_potentia_rationalis_est_enim_in_ratione, 'Sed voluntas est potentia rationalis, est enim in ratione, ut dicitur in III de anima', 'But the will is a rational power, since it is in the reason, as stated in De Anima iii, 9').
st_cite(potest_aliquis_de_quocumque_obiecto_non_cogitare, 'Primo ergo modo, voluntas a nullo obiecto ex necessitate movetur, potest enim aliquis de quocumque obiecto non cogitare', 'As to the first way, no object moves the will necessarily, for no matter what the object be, it is in man''s power not to think of it').
st_cite(et_per_consequens_neque_actu_velle_illud, 'et per consequens neque actu velle illud', 'and consequently not to will it actually').
st_cite(illud_solum_bonum_quod_est_perfectum_et_cui_nihil_deficit_est_beatitudo, 'ideo illud solum bonum quod est perfectum et cui nihil deficit, est tale bonum quod voluntas non potest non velle, quod est beatitudo', 'consequently, that good alone which is perfect and lacking in nothing, is such a good that the will cannot not-will it: and this is Happiness').
st_cite(si_proponatur_obiectum_quod_sit_universaliter_bonum_ex_necessitate_voluntas_in_illud_tendet, 'Unde si proponatur aliquod obiectum voluntati quod sit universaliter bonum et secundum omnem considerationem, ex necessitate voluntas in illud tendet, si aliquid velit', 'Wherefore if the will be offered an object which is good universally and from every point of view, the will tends to it of necessity, if it wills anything at all').
st_cite(si_proponatur_obiectum_quod_non_secundum_quamlibet_considerationem_sit_bonum_non_ex_necessitate_voluntas_feretur, 'Si autem proponatur sibi aliquod obiectum quod non secundum quamlibet considerationem sit bonum, non ex necessitate voluntas feretur in illud', 'If, on the other hand, the will is offered an object that is not good from every point of view, it will not tend to it of necessity').
st_cite(alia_particularia_bona_possunt_repudiari_vel_approbari_a_voluntate, 'Alia autem quaelibet particularia bona, inquantum deficiunt ab aliquo bono, possunt accipi ut non bona, et secundum hanc considerationem, possunt repudiari vel approbari a voluntate', 'Whereas any other particular goods, in so far as they are lacking in some good, can be regarded as non-goods: and from this point of view, they can be set aside or approved by the will').
st_cite(voluntas_potest_in_idem_ferri_secundum_diversas_considerationes, 'quae potest in idem ferri secundum diversas considerationes', 'which can tend to one and the same thing from various points of view').
st_cite(alia_sine_quibus_finis_haberi_potest_non_ex_necessitate_vult_qui_vult_finem, 'Alia vero, sine quibus finis haberi potest, non ex necessitate vult qui vult finem', 'But other things without which the end can be gained, are not necessarily willed by one who wills the end').
st_cite(implicitum_quod_est_ad_finem_est_aliquid_ordinatum_ad_finem, '(implicitum:) id quod est ad finem est aliquid ordinatum ad finem', '(implicit:) what is for the end is something ordained to the end').

%   ================================================================
%   a.3  Utrum voluntas moveatur de necessitate ab appetitu inferiori.

conclusio(st(i_ii, 10, 3), prop(e, voluntas, motum_ex_necessitate_a_passione)).

%   Obj 1: "The evil which I will not, that I do", said by reason of
%   concupiscence, a passion.
ratio(st(i_ii, 10, 3), obj(1),
      [ quod_odi_malum_illud_facio - prop(a, voluntas, faciens_malum_quod_odit),
        implicitum_quod_facit_malum_quod_odit_ex_necessitate_movetur_a_passione - prop(a, faciens_malum_quod_odit, motum_ex_necessitate_a_passione) ],
      prop(a, voluntas, motum_ex_necessitate_a_passione)).
%   Obj 2: "according as a man is, such does the end seem to him"; and it
%   is not in the will's power to cast aside a passion at once.
ratio(st(i_ii, 10, 3), obj(2),
      [ non_est_in_potestate_voluntatis_quod_statim_passionem_abiiciat - prop(a, voluntas, non_potens_statim_passionem_abiicere),
        praeterea_qualis_unusquisque_est_talis_finis_videtur_ei - prop(a, non_potens_statim_passionem_abiicere, motum_ex_necessitate_a_passione) ],
      prop(a, voluntas, motum_ex_necessitate_a_passione)).
%   Obj 3: a universal cause is applied to a particular effect only
%   through a particular cause; as universal reason to particular
%   estimation, so the will to the sensitive appetite.
ratio(st(i_ii, 10, 3), obj(3),
      [ sicut_se_habet_ratio_universalis_ad_aestimationem_particularem_ita_voluntas_ad_appetitum_sensitivum - prop(a, voluntas, motum_ad_particulare_solum_mediante_appetitu_sensitivo),
        si_appetitus_sensitivus_sit_per_passionem_dispositus_voluntas_non_poterit_in_contrarium_moveri - prop(a, motum_ad_particulare_solum_mediante_appetitu_sensitivo, motum_ex_necessitate_a_passione) ],
      prop(a, voluntas, motum_ex_necessitate_a_passione)).
%   Sed contra: Gen. 4:7.
ratio(st(i_ii, 10, 3), sed_contra,
      [ subter_te_erit_appetitus_tuus_et_tu_dominaberis_illius - prop(e, voluntas, motum_ex_necessitate_a_passione) ],
      prop(e, voluntas, motum_ex_necessitate_a_passione)).
%   Either reason is wholly bound, and then there is no movement of the
%   will at all, as in brutes; or reason remains free in part, and so far
%   the will's movement does not tend of necessity whither the passion
%   inclines.
ratio(st(i_ii, 10, 3), respondeo,
      [ aliquando_ratio_non_totaliter_absorbetur_a_passione_et_remanet_aliquid_de_motu_voluntatis - prop(a, voluntas, potentia_cuius_motus_manet_cum_iudicio_rationis_libero),
        inquantum_ratio_manet_libera_motus_voluntatis_non_ex_necessitate_tendit_ad_id_ad_quod_passio_inclinat - prop(e, potentia_cuius_motus_manet_cum_iudicio_rationis_libero, motum_ex_necessitate_a_passione) ],
      prop(e, voluntas, motum_ex_necessitate_a_passione)).
%   Ad 3: the will is moved also by good apprehended by sense, and so to
%   a particular good without passion.
ratio(st(i_ii, 10, 3), ad(3),
      [ potest_moveri_ad_aliquod_particulare_bonum_absque_passione - prop(e, voluntas, motum_ad_particulare_solum_mediante_appetitu_sensitivo) ],
      prop(e, voluntas, motum_ad_particulare_solum_mediante_appetitu_sensitivo)).

%   Ad 1: the will cannot prevent concupiscence from arising, but it can
%   not will to desire, or not consent.
solutio(st(i_ii, 10, 3), 1, distinguo(quod_odi_malum_illud_facio, sensus(quantum_ad_motum_concupiscentiae_insurgentem), sensus(quantum_ad_consensum_concupiscentiae))).
%   Ad 2: where something of reason remains free, man can repel the
%   passion or hold himself back from following it.
solutio(st(i_ii, 10, 3), 2, distinguo(praeterea_qualis_unusquisque_est_talis_finis_videtur_ei, sensus(quando_homo_est_aliqualis_uniformiter_secundum_totam_animam), sensus(quando_remanet_aliquid_rationis_liberum))).
solutio(st(i_ii, 10, 3), 3, nego(sicut_se_habet_ratio_universalis_ad_aestimationem_particularem_ita_voluntas_ad_appetitum_sensitivum)).

st_cite(quod_odi_malum_illud_facio, 'Dicit enim apostolus, Rom. VII, non enim quod volo bonum, hoc ago; sed quod odi malum, illud facio, quod dicitur propter concupiscentiam, quae est passio quaedam', 'For the Apostle says (Rm. 7:19): "The good which I will I do not; but the evil which I will not, that I do": and this is said by reason of concupiscence, which is a passion').
st_cite(implicitum_quod_facit_malum_quod_odit_ex_necessitate_movetur_a_passione, '(implicitum:) qui facit malum quod odit, ex necessitate movetur a passione', '(implicit:) he who does the evil he hates is moved of necessity by a passion').
st_cite(non_est_in_potestate_voluntatis_quod_statim_passionem_abiiciat, 'Sed non est in potestate voluntatis quod statim passionem abiiciat', 'But it is not in man''s power to cast aside a passion once').
st_cite(praeterea_qualis_unusquisque_est_talis_finis_videtur_ei, 'Praeterea, sicut dicitur in III Ethic., qualis unusquisque est, talis finis videtur ei', 'Further, as stated in Ethic. iii, 5, "according as a man is, such does the end seem to him."').
st_cite(sicut_se_habet_ratio_universalis_ad_aestimationem_particularem_ita_voluntas_ad_appetitum_sensitivum, 'Sed sicut se habet ratio universalis ad aestimationem particularem, ita se habet voluntas ad appetitum sensitivum. Ergo ad aliquod particulare volendum non movetur voluntas nisi mediante appetitu sensitivo', 'But as the universal reason is to the particular estimation, so is the will to the sensitive appetite. Therefore the will is not moved to will something particular, except through the sensitive appetite').
st_cite(si_appetitus_sensitivus_sit_per_passionem_dispositus_voluntas_non_poterit_in_contrarium_moveri, 'Ergo si appetitus sensitivus sit per aliquam passionem ad aliquid dispositus, voluntas non poterit in contrarium moveri', 'Therefore, if the sensitive appetite happen to be disposed to something, by reason of a passion, the will cannot be moved in a contrary sense').
st_cite(subter_te_erit_appetitus_tuus_et_tu_dominaberis_illius, 'Sed contra est quod dicitur Gen. IV, subter te erit appetitus tuus, et tu dominaberis illius', 'shall be under thee, and thou shalt have dominion over it').
st_cite(aliquando_ratio_non_totaliter_absorbetur_a_passione_et_remanet_aliquid_de_motu_voluntatis, 'Aliquando autem ratio non totaliter absorbetur a passione, sed remanet quantum ad aliquid iudicium rationis liberum. Et secundum hoc remanet aliquid de motu voluntatis', 'Sometimes, however, the reason is not entirely engrossed by the passion, so that the judgment of reason retains, to a certain extent, its freedom: and thus the movement of the will remains in a certain degree').
st_cite(inquantum_ratio_manet_libera_motus_voluntatis_non_ex_necessitate_tendit_ad_id_ad_quod_passio_inclinat, 'Inquantum ergo ratio manet libera et passioni non subiecta, intantum voluntatis motus qui manet, non ex necessitate tendit ad hoc ad quod passio inclinat', 'Accordingly in so far as the reason remains free, and not subject to the passion, the will''s movement, which also remains, does not tend of necessity to that whereto the passion inclines it').
st_cite(potest_moveri_ad_aliquod_particulare_bonum_absque_passione, 'Et ideo potest moveri ad aliquod particulare bonum absque passione appetitus sensitivi', 'Wherefore he can be moved to some particular good independently of a passion of the sensitive appetite').

%   ================================================================
%   a.4  Utrum voluntas moveatur de necessitate ab exteriori motivo
%        quod est Deus.

conclusio(st(i_ii, 10, 4), prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)).
conclusio(st(i_ii, 10, 4), prop(o, id_ad_quod_deus_movet_voluntatem, volitum_ex_necessitate)).

%   Obj 1: every agent that cannot be resisted moves of necessity; and
%   God, being of infinite power, cannot be resisted.
ratio(st(i_ii, 10, 4), obj(1),
      [ deo_cum_sit_infinitae_virtutis_resisti_non_potest - prop(a, god, agens_cui_resisti_non_potest),
        omne_agens_cui_resisti_non_potest_ex_necessitate_movet - if(prop(a, god, agens_cui_resisti_non_potest), prop(a, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)) ],
      prop(a, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)).
%   Obj 2: the will is moved of necessity to what it wills naturally; and
%   whatever God does in a thing is natural to it.
ratio(st(i_ii, 10, 4), obj(2),
      [ hoc_est_unicuique_rei_naturale_quod_deus_in_ea_operatur - prop(a, id_ad_quod_deus_movet_voluntatem, naturale_voluntati),
        voluntas_ex_necessitate_movetur_in_illa_quae_naturaliter_vult - prop(a, naturale_voluntati, volitum_ex_necessitate) ],
      prop(a, id_ad_quod_deus_movet_voluntatem, volitum_ex_necessitate)).
%   Obj 3: the possible is that from whose supposition nothing impossible
%   follows; and if the will did not will what God moves it to, His
%   operation would be ineffectual.
ratio(st(i_ii, 10, 4), obj(3),
      [ sequitur_impossibile_si_voluntas_non_velit_hoc_ad_quod_deus_eam_movet - prop(a, id_ad_quod_deus_movet_voluntatem, cuius_non_velle_est_impossibile),
        possibile_est_quo_posito_non_sequitur_impossibile - prop(a, cuius_non_velle_est_impossibile, volitum_ex_necessitate) ],
      prop(a, id_ad_quod_deus_movet_voluntatem, volitum_ex_necessitate)).
%   Sed contra: Ecclus. 15:14.
ratio(st(i_ii, 10, 4), sed_contra,
      [ deus_reliquit_hominem_in_manu_consilii_sui - prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum) ],
      prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)).
%   Providence preserves the nature of things and moves each according to
%   its condition; the will is an active principle not determinate to
%   one; so God does not determine it of necessity to one.
ratio(st(i_ii, 10, 4), respondeo(1),
      [ voluntas_est_activum_principium_non_determinatum_ad_unum - prop(a, voluntas, principium_activum_non_determinatum_ad_unum),
        ad_providentiam_divinam_non_pertinet_naturam_rerum_corrumpere_sed_servare - prop(e, principium_activum_non_determinatum_ad_unum, determinatum_a_deo_ex_necessitate_ad_unum) ],
      prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)).
%   Its movement remains contingent, except in what it is moved to
%   naturally.
ratio(st(i_ii, 10, 4), respondeo(2),
      [ remanet_motus_eius_contingens_et_non_necessarius_nisi_in_his_ad_quae_naturaliter_movetur - prop(e, id_ad_quod_deus_movet_voluntatem_non_naturaliter, volitum_ex_necessitate),
        implicitum_deus_movet_voluntatem_ad_aliqua_non_naturaliter - prop(a, id_ad_quod_deus_movet_voluntatem_non_naturaliter, id_ad_quod_deus_movet_voluntatem) ],
      prop(o, id_ad_quod_deus_movet_voluntatem, volitum_ex_necessitate)).
%   Ad 1: the divine will extends to a thing's being done in the way that
%   befits its nature; necessity would be more repugnant to the divine
%   motion.
ratio(st(i_ii, 10, 4), ad(1),
      [ magis_repugnaret_divinae_motioni_si_voluntas_ex_necessitate_moveretur - prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum) ],
      prop(e, voluntas, determinatum_a_deo_ex_necessitate_ad_unum)).
%   Ad 2: God does not will that whatever He works in things be natural
%   to them, as that the dead should rise.
ratio(st(i_ii, 10, 4), ad(2),
      [ non_vult_quod_quidquid_operatur_in_rebus_sit_eis_naturale - prop(o, id_ad_quod_deus_movet_voluntatem, naturale_voluntati) ],
      prop(o, id_ad_quod_deus_movet_voluntatem, naturale_voluntati)).

solutio(st(i_ii, 10, 4), 1, nego(omne_agens_cui_resisti_non_potest_ex_necessitate_movet)).
solutio(st(i_ii, 10, 4), 2, nego(hoc_est_unicuique_rei_naturale_quod_deus_in_ea_operatur)).
%   Ad 3: if God moves the will to something, its not being moved is
%   incompatible with this supposition, but not impossible simply.
solutio(st(i_ii, 10, 4), 3, distinguo(sequitur_impossibile_si_voluntas_non_velit_hoc_ad_quod_deus_eam_movet, sensus(ex_suppositione_divinae_motionis), sensus(simpliciter))).

st_cite(deo_cum_sit_infinitae_virtutis_resisti_non_potest, 'Sed Deo, cum sit infinitae virtutis, resisti non potest, unde dicitur Rom. IX, voluntati eius quis resistit?', 'But God cannot be resisted, because His power is infinite; wherefore it is written (Rm. 9:19): "Who resisteth His will?"').
st_cite(omne_agens_cui_resisti_non_potest_ex_necessitate_movet, 'Omne enim agens cui resisti non potest, ex necessitate movet', 'For every agent that cannot be resisted moves of necessity').
st_cite(hoc_est_unicuique_rei_naturale_quod_deus_in_ea_operatur, 'Sed hoc est unicuique rei naturale, quod Deus in ea operatur, ut Augustinus dicit, XXVI contra Faustum', 'But "whatever God does in a thing is natural to it," as Augustine says (Contra Faust. xxvi, 3)').
st_cite(voluntas_ex_necessitate_movetur_in_illa_quae_naturaliter_vult, 'Praeterea, voluntas ex necessitate movetur in illa quae naturaliter vult, ut dictum est', 'Further, the will is moved of necessity to whatever it wills naturally').
st_cite(sequitur_impossibile_si_voluntas_non_velit_hoc_ad_quod_deus_eam_movet, 'Sequitur autem impossibile, si ponatur quod voluntas non velit hoc ad quod Deus eam movet, quia secundum hoc, operatio Dei esset inefficax', 'But something impossible follows from the supposition that the will does not will that to which God moves it: because in that case God''s operation would be ineffectual').
st_cite(possibile_est_quo_posito_non_sequitur_impossibile, 'Praeterea, possibile est quo posito non sequitur impossibile', 'Further, a thing is possible, if nothing impossible follows from its being supposed').
st_cite(deus_reliquit_hominem_in_manu_consilii_sui, 'Sed contra est quod dicitur Eccli. XV, Deus ab initio constituit hominem, et reliquit eum in manu consilii sui', '"God made man from the beginning, and left him in the hand of his own counsel."').
st_cite(voluntas_est_activum_principium_non_determinatum_ad_unum, 'Quia igitur voluntas est activum principium non determinatum ad unum, sed indifferenter se habens ad multa', 'Since, therefore, the will is an active principle, not determinate to one thing, but having an indifferent relation to many things').
st_cite(ad_providentiam_divinam_non_pertinet_naturam_rerum_corrumpere_sed_servare, 'ad providentiam divinam non pertinet naturam rerum corrumpere, sed servare. Unde omnia movet secundum eorum conditionem', 'it belongs to Divine providence, not to destroy but to preserve the nature of things. Wherefore it moves all things in accordance with their conditions').
st_cite(remanet_motus_eius_contingens_et_non_necessarius_nisi_in_his_ad_quae_naturaliter_movetur, 'sed remanet motus eius contingens et non necessarius, nisi in his ad quae naturaliter movetur', 'but its movement remains contingent and not necessary, except in those things to which it is moved naturally').
st_cite(implicitum_deus_movet_voluntatem_ad_aliqua_non_naturaliter, '(implicitum:) ad id ad quod Deus movet voluntatem non naturaliter, Deus eam movet', '(implicit:) God moves the will also to things to which it is not moved naturally').
st_cite(magis_repugnaret_divinae_motioni_si_voluntas_ex_necessitate_moveretur, 'Et ideo magis repugnaret divinae motioni, si voluntas ex necessitate moveretur, quod suae naturae non competit; quam si moveretur libere, prout competit suae naturae', 'And therefore it would be more repugnant to the Divine motion, for the will to be moved of necessity, which is not fitting to its nature; than for it to be moved freely, which is becoming to its nature').
st_cite(non_vult_quod_quidquid_operatur_in_rebus_sit_eis_naturale, 'Non autem vult quod quidquid operatur in rebus, sit eis naturale, puta quod mortui resurgant', 'Now He does not wish that whatever He works in things should be natural to them, for instance, that the dead should rise again').
