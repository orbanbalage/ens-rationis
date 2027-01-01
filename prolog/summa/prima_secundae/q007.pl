/*  summa/prima_secundae/q007.pl -- I-II q.7, the circumstances of human
    acts.

    De circumstantiis humanorum actuum: the circumstances are accidents
    of human acts (a.1); the theologian must consider them (a.2); they
    are fittingly set forth in Ethic. iii (a.3); the most important are
    "why" and "what is done" (a.4).
    Texts are in summa/data/prima_secundae/q007.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum circumstantia sit accidens actus humani.

conclusio(st(i_ii, 7, 1), prop(a, circumstantia, accidens_actus_humani)).

%   Obj 1: a circumstance is that by which the orator strengthens his
%   argument; and he does this chiefly from what belongs to the essence
%   of a thing, which is no accident of it.
ratio(st(i_ii, 7, 1), obj(1),
      [ circumstantia_est_per_quam_oratio_argumentationi_firmamentum_adiungit - prop(a, circumstantia, per_quod_oratio_argumentationi_firmamentum_adiungit),
        oratio_dat_firmamentum_praecipue_ab_his_quae_sunt_de_substantia_rei - prop(a, per_quod_oratio_argumentationi_firmamentum_adiungit, de_substantia_rei),
        implicitum_quod_est_de_substantia_rei_non_est_accidens - prop(e, de_substantia_rei, accidens_actus_humani) ],
      prop(e, circumstantia, accidens_actus_humani)).
%   Obj 2: "to be in" is proper to an accident; what surrounds is not in
%   but outside.
ratio(st(i_ii, 7, 1), obj(2),
      [ accidentis_proprium_est_inesse - prop(a, accidens_actus_humani, inexistens_ei_cuius_est_accidens),
        quod_circumstat_non_inest_sed_magis_est_extra - prop(e, circumstantia, inexistens_ei_cuius_est_accidens) ],
      prop(e, circumstantia, accidens_actus_humani)).
%   Obj 3: an accident has no accident; human acts are accidents; so if
%   the circumstances were their accidents, accidents would have
%   accidents.
ratio(st(i_ii, 7, 1), obj(3),
      [ praeterea_accidentis_non_est_accidens - prop(e, accidens, habens_accidens),
        ipsi_humani_actus_sunt_quaedam_accidentia - prop(a, actus_humanus, accidens),
        implicitum_si_actus_humani_non_habent_accidentia_circumstantiae_non_sunt_eorum_accidentia - if(prop(e, actus_humanus, habens_accidens), prop(e, circumstantia, accidens_actus_humani)) ],
      prop(e, circumstantia, accidens_actus_humani)).
%   Sed contra: the particular conditions of a singular thing are its
%   individuating accidents; and the Philosopher calls the circumstances
%   particular things, the particular conditions of each act.
ratio(st(i_ii, 7, 1), sed_contra,
      [ particulares_conditiones_cuiuslibet_rei_singularis_dicuntur_accidentia_individuantia - prop(a, particularis_conditio_actus, accidens_actus_humani),
        philosophus_circumstantias_nominat_particularia - prop(a, circumstantia, particularis_conditio_actus) ],
      prop(a, circumstantia, accidens_actus_humani)).
%   The name is carried over from things in place: whatever conditions
%   are outside the substance of the act and yet touch it are called
%   circumstances; and what is outside a thing's substance and belongs
%   to it is its accident.
ratio(st(i_ii, 7, 1), respondeo,
      [ quaecumque_conditiones_sunt_extra_substantiam_actus_et_attingunt_actum_circumstantiae_dicuntur - prop(a, circumstantia, extra_substantiam_actus_ad_actum_pertinens),
        quod_est_extra_substantiam_rei_ad_rem_ipsam_pertinens_accidens_eius_dicitur - prop(a, extra_substantiam_actus_ad_actum_pertinens, accidens_actus_humani) ],
      prop(a, circumstantia, accidens_actus_humani)).

%   Ad 1: the orator strengthens his argument first from the substance
%   of the act, secondarily from the circumstances.
solutio(st(i_ii, 7, 1), 1, distinguo(oratio_dat_firmamentum_praecipue_ab_his_quae_sunt_de_substantia_rei, sensus(quantum_ad_id_ex_quo_oratio_primo_firmamentum_dat), sensus(quantum_ad_id_ex_quo_oratio_secundario_firmamentum_dat))).
%   Ad 2: a thing is an accident of another either by being in it, or
%   by being together with it in the same subject; circumstances are
%   accidents of acts in the second way.
solutio(st(i_ii, 7, 1), 2, distinguo(accidentis_proprium_est_inesse, sensus(de_accidente_quod_inest_ei_cuius_est_accidens), sensus(de_accidente_quod_est_simul_cum_eo_in_eodem_subiecto))).
%   Ad 3: an accident is said to be the accident of an accident by their
%   meeting in the same subject, with or without order; in both ways
%   circumstances stand to acts.
solutio(st(i_ii, 7, 1), 3, distinguo(praeterea_accidentis_non_est_accidens, sensus(ut_in_subiecto), sensus(propter_convenientiam_in_subiecto))).

st_cite(circumstantia_est_per_quam_oratio_argumentationi_firmamentum_adiungit, 'Dicit enim Tullius, in rhetoricis, quod circumstantia est per quam argumentationi auctoritatem et firmamentum adiungit oratio', 'For Tully says (De Invent. Rhetor. i) that a circumstance is that from "which an orator adds authority and strength to his argument."').
st_cite(oratio_dat_firmamentum_praecipue_ab_his_quae_sunt_de_substantia_rei, 'Sed oratio dat firmamentum argumentationi praecipue ab his quae sunt de substantia rei, ut definitio, genus, species, et alia huiusmodi', 'But oratorical arguments are derived principally from things pertaining to the essence of a thing, such as the definition, the genus, the species, and the like').
st_cite(implicitum_quod_est_de_substantia_rei_non_est_accidens, '(implicitum:) quod est de substantia rei non est accidens eius', '(implicit:) what pertains to the essence of a thing is not its accident').
st_cite(accidentis_proprium_est_inesse, 'Praeterea, accidentis proprium est inesse', 'Further, "to be in" is proper to an accident').
st_cite(quod_circumstat_non_inest_sed_magis_est_extra, 'Quod autem circumstat, non inest, sed magis est extra', 'But that which surrounds ... is rather out than in').
st_cite(praeterea_accidentis_non_est_accidens, 'Praeterea, accidentis non est accidens', 'Further, an accident has no accident').
st_cite(ipsi_humani_actus_sunt_quaedam_accidentia, 'Sed ipsi humani actus sunt quaedam accidentia', 'But human acts themselves are accidents').
st_cite(implicitum_si_actus_humani_non_habent_accidentia_circumstantiae_non_sunt_eorum_accidentia, '(implicitum:) si actus humani non habent accidentia, circumstantiae non sunt accidentia actuum', '(implicit:) if human acts have no accidents, the circumstances are not accidents of acts').
st_cite(particulares_conditiones_cuiuslibet_rei_singularis_dicuntur_accidentia_individuantia, 'Sed contra, particulares conditiones cuiuslibet rei singularis dicuntur accidentia individuantia ipsam', 'The particular conditions of any singular thing are called its individuating accidents').
st_cite(philosophus_circumstantias_nominat_particularia, 'Sed philosophus, in III Ethic., circumstantias nominat particularia, idest particulares singulorum actuum conditiones', 'the particular conditions of each act').
st_cite(quaecumque_conditiones_sunt_extra_substantiam_actus_et_attingunt_actum_circumstantiae_dicuntur, 'Et ideo quaecumque conditiones sunt extra substantiam actus, et tamen attingunt aliquo modo actum humanum, circumstantiae dicuntur', 'Accordingly, whatever conditions are outside the substance of an act, and yet in some way touch the human act, are called circumstances').
st_cite(quod_est_extra_substantiam_rei_ad_rem_ipsam_pertinens_accidens_eius_dicitur, 'Quod autem est extra substantiam rei ad rem ipsam pertinens, accidens eius dicitur', 'Now what is outside a thing''s substance, while it belongs to that thing, is called its accident').

%   ================================================================
%   a.2  Utrum circumstantiae humanorum actuum sint considerandae a
%        theologo.

conclusio(st(i_ii, 7, 2), prop(a, circumstantia, considerandum_a_theologo)).

%   Obj 1: the theologian considers acts only as they are good or evil;
%   but circumstances cannot make acts such, since nothing is qualified
%   by what is outside it.
ratio(st(i_ii, 7, 2), obj(1),
      [ non_considerantur_a_theologo_actus_humani_nisi_secundum_quod_sunt_boni_vel_mali - prop(a, considerandum_a_theologo, faciens_actum_aliqualem),
        circumstantiae_non_videntur_posse_facere_actus_aliquales - prop(e, circumstantia, faciens_actum_aliqualem) ],
      prop(e, circumstantia, considerandum_a_theologo)).
%   Obj 2: circumstances are accidents of acts; no art or science is
%   about accidental being; and theology is a science.
ratio(st(i_ii, 7, 2), obj(2),
      [ circumstantiae_sunt_accidentia_actuum - prop(a, circumstantia, accidens_actus_humani),
        nulla_ars_vel_scientia_est_circa_ens_per_accidens - prop(e, accidens_actus_humani, considerandum_ab_arte),
        implicitum_quod_theologus_considerat_cadit_sub_scientia - prop(a, considerandum_a_theologo, considerandum_ab_arte) ],
      prop(e, circumstantia, considerandum_a_theologo)).
%   Obj 3: the consideration of circumstances belongs to the orator;
%   and oratory is not a part of theology.
ratio(st(i_ii, 7, 2), obj(3),
      [ circumstantiarum_consideratio_pertinet_ad_rhetorem - prop(a, circumstantia, considerandum_a_rhetore),
        rhetorica_non_est_pars_theologiae - prop(e, considerandum_a_rhetore, considerandum_a_theologo) ],
      prop(e, circumstantia, considerandum_a_theologo)).
%   Sed contra: ignorance of circumstances causes the involuntary, which
%   excuses from sin, whose consideration belongs to the theologian.
ratio(st(i_ii, 7, 2), sed_contra,
      [ ignorantia_circumstantiarum_causat_involuntarium - prop(a, circumstantia, cuius_ignorantia_causat_involuntarium),
        involuntarium_excusat_a_culpa_cuius_consideratio_pertinet_ad_theologum - prop(a, cuius_ignorantia_causat_involuntarium, considerandum_a_theologo) ],
      prop(a, circumstantia, considerandum_a_theologo)).
%   First reason: the theologian considers acts as by them man is
%   directed to happiness, and acts are made proportionate to the end
%   through due circumstances.
ratio(st(i_ii, 7, 2), respondeo(1),
      [ actus_proportionantur_fini_per_debitas_circumstantias - prop(a, circumstantia, per_quod_actus_proportionatur_fini),
        theologus_considerat_actus_humanos_secundum_quod_per_eos_homo_ad_beatitudinem_ordinatur - prop(a, per_quod_actus_proportionatur_fini, considerandum_a_theologo) ],
      prop(a, circumstantia, considerandum_a_theologo)).
%   Second: he considers good and evil, better and worse in acts, and
%   these vary with the circumstances.
ratio(st(i_ii, 7, 2), respondeo(2),
      [ bonum_et_malum_in_actibus_diversificatur_secundum_circumstantias - prop(a, circumstantia, secundum_quod_diversificatur_bonum_et_malum_actus),
        theologus_considerat_actus_humanos_secundum_quod_in_eis_invenitur_bonum_et_malum - prop(a, secundum_quod_diversificatur_bonum_et_malum_actus, considerandum_a_theologo) ],
      prop(a, circumstantia, considerandum_a_theologo)).
%   Third: he considers acts as meritorious or demeritorious, which
%   requires that they be voluntary; and an act is judged voluntary or
%   involuntary by knowledge or ignorance of circumstances.
ratio(st(i_ii, 7, 2), respondeo(3),
      [ actus_iudicatur_voluntarius_secundum_cognitionem_circumstantiarum - prop(a, circumstantia, secundum_cuius_cognitionem_actus_iudicatur_voluntarius),
        theologus_considerat_actus_humanos_secundum_quod_sunt_meritorii_vel_demeritorii - prop(a, secundum_cuius_cognitionem_actus_iudicatur_voluntarius, considerandum_a_theologo) ],
      prop(a, circumstantia, considerandum_a_theologo)).
%   Ad 1 (the ground of the minor denied): the good of acts is their
%   usefulness to the end, a relation; and in relations a thing is
%   denominated also from what is extrinsic to it.
ratio(st(i_ii, 7, 2), ad(1),
      [ nihil_prohibet_actus_bonos_vel_malos_dici_secundum_proportionem_ad_ea_quae_exterius_adiacent - prop(a, per_quod_actus_proportionatur_fini, faciens_actum_aliqualem),
        actus_proportionantur_fini_per_debitas_circumstantias - prop(a, circumstantia, per_quod_actus_proportionatur_fini) ],
      prop(a, circumstantia, faciens_actum_aliqualem)).

solutio(st(i_ii, 7, 2), 1, nego(circumstantiae_non_videntur_posse_facere_actus_aliquales)).
%   Ad 2: accidents that are altogether accidental are left by every
%   art; but circumstances are not such; proper accidents come under
%   art.
solutio(st(i_ii, 7, 2), 2, distinguo(nulla_ars_vel_scientia_est_circa_ens_per_accidens, sensus(de_accidentibus_quae_omnino_per_accidens_se_habent), sensus(de_accidentibus_per_se))).
%   Ad 3: the theologian, whom all other arts serve, considers the
%   circumstances in all the ways the moralist, the politician and the
%   orator do.
solutio(st(i_ii, 7, 2), 3, distinguo(rhetorica_non_est_pars_theologiae, sensus(quantum_ad_rhetoricam_ipsam_quae_non_est_pars_theologiae), sensus(quantum_ad_ea_quae_theologus_considerat_cum_rhetore_et_politico))).

st_cite(non_considerantur_a_theologo_actus_humani_nisi_secundum_quod_sunt_boni_vel_mali, 'Non enim considerantur a theologo actus humani, nisi secundum quod sunt aliquales, idest boni vel mali', 'Because theologians do not consider human acts otherwise than according to their quality of good or evil').
st_cite(circumstantiae_non_videntur_posse_facere_actus_aliquales, 'Sed circumstantiae non videntur posse facere actus aliquales, quia nihil qualificatur, formaliter loquendo, ab eo quod est extra ipsum, sed ab eo quod in ipso est', 'But it seems that circumstances cannot give quality to human acts; for a thing is never qualified, formally speaking, by that which is outside it; but by that which is in it').
st_cite(circumstantiae_sunt_accidentia_actuum, 'Praeterea, circumstantiae sunt accidentia actuum', 'Further, circumstances are the accidents of acts').
st_cite(nulla_ars_vel_scientia_est_circa_ens_per_accidens, 'nulla ars vel scientia est circa ens per accidens, nisi sola sophistica', 'no art or science considers accidental being, except only the art of sophistry').
st_cite(implicitum_quod_theologus_considerat_cadit_sub_scientia, '(implicitum:) quod theologus considerat, sub scientia cadit', '(implicit:) what the theologian considers comes under a science').
st_cite(circumstantiarum_consideratio_pertinet_ad_rhetorem, 'Praeterea, circumstantiarum consideratio pertinet ad rhetorem', 'Further, the consideration of circumstances belongs to the orator').
st_cite(rhetorica_non_est_pars_theologiae, 'Rhetorica autem non est pars theologiae', 'But oratory is not a part of theology').
st_cite(ignorantia_circumstantiarum_causat_involuntarium, 'Sed contra, ignorantia circumstantiarum causat involuntarium, ut Damascenus et Gregorius Nyssenus dicunt', 'Ignorance of circumstances causes an act to be involuntary').
st_cite(involuntarium_excusat_a_culpa_cuius_consideratio_pertinet_ad_theologum, 'Sed involuntarium excusat a culpa, cuius consideratio pertinet ad theologum', 'But involuntariness excuses from sin, the consideration of which belongs to the theologian').
st_cite(actus_proportionantur_fini_per_debitas_circumstantias, 'Actus autem proportionantur fini secundum commensurationem quandam, quae fit per debitas circumstantias', 'But acts are made proportionate to an end by means of a certain commensurateness, which results from the due circumstances').
st_cite(theologus_considerat_actus_humanos_secundum_quod_per_eos_homo_ad_beatitudinem_ordinatur, 'quia theologus considerat actus humanos secundum quod per eos homo ad beatitudinem ordinatur. Omne autem quod ordinatur ad finem, oportet esse proportionatum fini', 'because the theologian considers human acts, inasmuch as man is thereby directed to Happiness. Now, everything that is directed to an end should be proportionate to that end').
st_cite(bonum_et_malum_in_actibus_diversificatur_secundum_circumstantias, 'et hoc diversificatur secundum circumstantias', 'and this diversity depends on circumstances').
st_cite(theologus_considerat_actus_humanos_secundum_quod_in_eis_invenitur_bonum_et_malum, 'Secundo, quia theologus considerat actus humanos secundum quod in eis invenitur bonum et malum, et melius et peius', 'Secondly, because the theologian considers human acts according as they are found to be good or evil, better or worse').
st_cite(actus_iudicatur_voluntarius_secundum_cognitionem_circumstantiarum, 'Actus autem humanus iudicatur voluntarius vel involuntarius, secundum cognitionem vel ignorantiam circumstantiarum', 'Now a human act is deemed to be voluntary or involuntary, according to knowledge or ignorance of circumstances').
st_cite(theologus_considerat_actus_humanos_secundum_quod_sunt_meritorii_vel_demeritorii, 'Tertio, quia theologus considerat actus humanos secundum quod sunt meritorii vel demeritorii, quod convenit actibus humanis; ad quod requiritur quod sint voluntarii', 'Thirdly, because the theologian considers human acts under the aspect of merit and demerit, which is proper to human acts; and for this it is requisite that they be voluntary').
st_cite(nihil_prohibet_actus_bonos_vel_malos_dici_secundum_proportionem_ad_ea_quae_exterius_adiacent, 'Et ideo, cum bonitas actuum sit inquantum sunt utiles ad finem, nihil prohibet eos bonos vel malos dici secundum proportionem ad aliqua quae exterius adiacent', 'Accordingly, since the goodness of acts consists in their utility to the end, nothing hinders their being called good or bad according to their proportion to extrinsic things that are adjacent to them').

%   ================================================================
%   a.3  Utrum convenienter numerentur circumstantiae in III Ethic.

conclusio(st(i_ii, 7, 3), prop(a, numeratio_circumstantiarum, fittingly_enumerated)).

%   Obj 1: a circumstance is what is outside the act; and such are time
%   and place; so there are only two, "when" and "where".
ratio(st(i_ii, 7, 3), obj(1),
      [ circumstantia_actus_dicitur_quod_exterius_se_habet_ad_actum - prop(a, circumstantia, exterius_se_habens_ad_actum),
        huiusmodi_autem_sunt_tempus_et_locus - prop(a, exterius_se_habens_ad_actum, tempus_vel_locus),
        implicitum_si_sola_tempus_et_locus_sunt_extra_actum_solae_duae_sunt_circumstantiae - if(prop(a, exterius_se_habens_ad_actum, tempus_vel_locus), prop(e, numeratio_circumstantiarum, fittingly_enumerated)) ],
      prop(e, numeratio_circumstantiarum, fittingly_enumerated)).
%   Obj 2: from the circumstances we judge whether a thing is well or
%   ill done; and this belongs to the mode of the act; so all are
%   included under one, the mode of acting.
ratio(st(i_ii, 7, 3), obj(2),
      [ ex_circumstantiis_accipitur_quid_bene_vel_male_fiat - prop(a, circumstantia, ex_quo_accipitur_quid_bene_vel_male_fiat),
        hoc_pertinet_ad_modum_actus - prop(a, ex_quo_accipitur_quid_bene_vel_male_fiat, pertinens_ad_modum_agendi),
        implicitum_si_hoc_pertinet_ad_modum_omnes_circumstantiae_concluduntur_sub_una - if(prop(a, ex_quo_accipitur_quid_bene_vel_male_fiat, pertinens_ad_modum_agendi), prop(e, numeratio_circumstantiarum, fittingly_enumerated)) ],
      prop(e, numeratio_circumstantiarum, fittingly_enumerated)).
%   Obj 3: circumstances are not of the substance of the act; its causes
%   are; so no circumstance is taken from the cause of the act, and
%   "who", "why" and "about what" are not circumstances.
ratio(st(i_ii, 7, 3), obj(3),
      [ circumstantiae_non_sunt_de_substantia_actus - prop(e, circumstantia, pertinens_ad_substantiam_actus),
        ad_substantiam_actus_pertinere_videntur_causae_ipsius_actus - prop(a, causa_actus, pertinens_ad_substantiam_actus),
        ergo_neque_quis_neque_propter_quid_neque_circa_quid_sunt_circumstantiae - if(prop(e, circumstantia, causa_actus), prop(e, numeratio_circumstantiarum, fittingly_enumerated)) ],
      prop(e, numeratio_circumstantiarum, fittingly_enumerated)).
%   Sed contra: the authority of the Philosopher.
ratio(st(i_ii, 7, 3), sed_contra,
      [ est_auctoritas_philosophi_in_iii_ethicorum - prop(a, numeratio_circumstantiarum, fittingly_enumerated) ],
      prop(a, numeratio_circumstantiarum, fittingly_enumerated)).
%   A circumstance touches the act from outside its substance in three
%   ways: the act itself (time, place, mode), its cause (why, about
%   what, who, by what aids), its effect (what); and the enumeration is
%   taken according to these.
ratio(st(i_ii, 7, 3), respondeo,
      [ ratio_huius_annumerationis_sic_accipi_potest - prop(a, numeratio_circumstantiarum, acceptum_secundum_omnes_modos_attingendi_actum),
        implicitum_numeratio_accepta_secundum_omnes_modos_attingendi_actum_est_conveniens - prop(a, acceptum_secundum_omnes_modos_attingendi_actum, fittingly_enumerated) ],
      prop(a, numeratio_circumstantiarum, fittingly_enumerated)).

%   Ad 1: time and place surround the act by way of measure; the others
%   touch it in any other way, being outside its substance.
solutio(st(i_ii, 7, 3), 1, distinguo(huiusmodi_autem_sunt_tempus_et_locus, sensus(quantum_ad_ea_quae_circumstant_actum_per_modum_mensurae), sensus(quantum_ad_ea_quae_attingunt_actum_quocumque_alio_modo))).
%   Ad 2: the mode "well" or "ill" is not a circumstance but results
%   from all; the mode that is a quality of the act is a special
%   circumstance.
solutio(st(i_ii, 7, 3), 2, distinguo(hoc_pertinet_ad_modum_actus, sensus(de_modo_qui_est_bene_vel_male), sensus(de_modo_qui_pertinet_ad_qualitatem_actus))).
%   Ad 3: the condition of the cause on which the substance of the act
%   depends is no circumstance; an additional condition is.
solutio(st(i_ii, 7, 3), 3, distinguo(ad_substantiam_actus_pertinere_videntur_causae_ipsius_actus, sensus(de_conditione_causae_ex_qua_substantia_actus_dependet), sensus(de_aliqua_conditione_causae_adiuncta))).

st_cite(circumstantia_actus_dicitur_quod_exterius_se_habet_ad_actum, 'Circumstantia enim actus dicitur quod exterius se habet ad actum', 'For a circumstance of an act is described as something outside the act').
st_cite(huiusmodi_autem_sunt_tempus_et_locus, 'Huiusmodi autem sunt tempus et locus', 'Now time and place answer to this description').
st_cite(implicitum_si_sola_tempus_et_locus_sunt_extra_actum_solae_duae_sunt_circumstantiae, 'Ergo solae duae sunt circumstantiae, scilicet quando et ubi', 'Therefore there are only two circumstances, to wit, "when" and "where."').
st_cite(ex_circumstantiis_accipitur_quid_bene_vel_male_fiat, 'Praeterea, ex circumstantiis accipitur quid bene vel male fiat', 'Further, we judge from the circumstances whether a thing is well or ill done').
st_cite(hoc_pertinet_ad_modum_actus, 'Sed hoc pertinet ad modum actus', 'But this belongs to the mode of an act').
st_cite(implicitum_si_hoc_pertinet_ad_modum_omnes_circumstantiae_concluduntur_sub_una, 'Ergo omnes circumstantiae concluduntur sub una, quae est modus agendi', 'Therefore all the circumstances are included under one, which is the "mode of acting."').
st_cite(circumstantiae_non_sunt_de_substantia_actus, 'Praeterea, circumstantiae non sunt de substantia actus', 'Further, circumstances are not part of the substance of an act').
st_cite(ad_substantiam_actus_pertinere_videntur_causae_ipsius_actus, 'Sed ad substantiam actus pertinere videntur causae ipsius actus', 'But the causes of an act seem to belong to its substance').
st_cite(ergo_neque_quis_neque_propter_quid_neque_circa_quid_sunt_circumstantiae, 'Sic ergo neque quis, neque propter quid, neque circa quid, sunt circumstantiae', 'Accordingly, neither "who," nor "why," nor "about what," are circumstances').
st_cite(est_auctoritas_philosophi_in_iii_ethicorum, 'Sed contra est auctoritas philosophi in III Ethicorum', 'On the contrary is the authority of the Philosopher in Ethic. iii, 1').
st_cite(ratio_huius_annumerationis_sic_accipi_potest, 'Et ratio huius annumerationis sic accipi potest. Nam circumstantia dicitur quod, extra substantiam actus existens, aliquo modo attingit ipsum. Contingit autem hoc fieri tripliciter', 'The reason of this enumeration may be set down as follows. For a circumstance is described as something outside the substance of the act, and yet in a way touching it. Now this happens in three ways').
st_cite(implicitum_numeratio_accepta_secundum_omnes_modos_attingendi_actum_est_conveniens, '(implicitum:) numeratio accepta secundum omnes modos quibus circumstantia attingit actum est conveniens', '(implicit:) an enumeration taken according to all the ways in which a circumstance touches the act is fitting').

%   ================================================================
%   a.4  Utrum sint principales circumstantiae propter quid, et ea in
%        quibus est operatio.

conclusio(st(i_ii, 7, 4), prop(a, circumstantia_cuius_gratia, principalissima_circumstantia)).
conclusio(st(i_ii, 7, 4), prop(a, circumstantia_quid_agitur, principalis_circumstantia)).
conclusio(st(i_ii, 7, 4), prop(e, modus_agendi, principalissima_circumstantia)).

%   Obj 1: those in which the act is are place and time, which are not
%   principal, being most extrinsic to the act.
ratio(st(i_ii, 7, 4), obj(1),
      [ ea_in_quibus_est_operatio_videntur_esse_locus_et_tempus - prop(a, circumstantia_quid_agitur, tempus_vel_locus),
        locus_et_tempus_non_videntur_esse_principalia_inter_circumstantias - prop(e, tempus_vel_locus, principalis_circumstantia) ],
      prop(e, circumstantia_quid_agitur, principalis_circumstantia)).
%   Obj 2: the end is extrinsic to the thing; so it is not the most
%   important circumstance.
ratio(st(i_ii, 7, 4), obj(2),
      [ finis_est_extrinsecus_rei - prop(a, circumstantia_cuius_gratia, extrinsecum_actui),
        implicitum_quod_est_extrinsecum_actui_non_est_principalissima_circumstantia - prop(e, extrinsecum_actui, principalissima_circumstantia) ],
      prop(e, circumstantia_cuius_gratia, principalissima_circumstantia)).
%   Obj 3: the foremost in each thing is its cause and its form; the
%   form of an act is its mode.  (The half about the person is answered
%   in the same reply: the person is principal inasmuch as moved by the
%   end.)
ratio(st(i_ii, 7, 4), obj(3),
      [ principalissimum_in_unoquoque_est_causa_eius_et_forma_ipsius - prop(a, forma_actus, principalissima_circumstantia),
        forma_actus_est_modus_ipsius - prop(a, modus_agendi, forma_actus) ],
      prop(a, modus_agendi, principalissima_circumstantia)).
%   Sed contra: Gregory of Nyssa (Nemesius).
ratio(st(i_ii, 7, 4), sed_contra,
      [ gregorius_nyssenus_dicit_principalissimas_circumstantias_esse_cuius_gratia_agitur_et_quid_agitur - prop(a, circumstantia_cuius_gratia, principalissima_circumstantia) ],
      prop(a, circumstantia_cuius_gratia, principalissima_circumstantia)).
%   Acts are human as voluntary; the motive and object of the will is
%   the end; so the circumstance touching the act on the part of the
%   end is the most important.
ratio(st(i_ii, 7, 4), respondeo(1),
      [ cuius_gratia_attingit_actum_ex_parte_finis - prop(a, circumstantia_cuius_gratia, attingens_actum_ex_parte_finis),
        voluntatis_motivum_et_obiectum_est_finis_ideo_principalissima_est_quae_attingit_ex_parte_finis - prop(a, attingens_actum_ex_parte_finis, principalissima_circumstantia) ],
      prop(a, circumstantia_cuius_gratia, principalissima_circumstantia)).
%   The second is that which touches the very substance of the act,
%   "what he did".
ratio(st(i_ii, 7, 4), respondeo(2),
      [ quid_fecit_attingit_ipsam_substantiam_actus - prop(a, circumstantia_quid_agitur, attingens_substantiam_actus),
        secundaria_est_quae_attingit_ipsam_substantiam_actus - prop(a, attingens_substantiam_actus, principalis_circumstantia) ],
      prop(a, circumstantia_quid_agitur, principalis_circumstantia)).
%   The most important is the one on the part of the end alone; the
%   mode touches the act as its quality (a.3), not on the part of the
%   end.
ratio(st(i_ii, 7, 4), respondeo(3),
      [ principalissima_omnium_circumstantiarum_est_illa_quae_attingit_actum_ex_parte_finis - prop(a, principalissima_circumstantia, attingens_actum_ex_parte_finis),
        implicitum_modus_agendi_non_attingit_actum_ex_parte_finis - prop(e, modus_agendi, attingens_actum_ex_parte_finis) ],
      prop(e, modus_agendi, principalissima_circumstantia)).
%   Ad 1: by "those in which the act is" the Philosopher means not time
%   and place but what is affixed to the act itself, "what is done".
ratio(st(i_ii, 7, 4), ad(1),
      [ philosophus_per_ea_in_quibus_est_operatio_intelligit_ea_quae_adiunguntur_ipsi_actui - prop(a, circumstantia_quid_agitur, adiunctum_ipsi_actui),
        implicitum_tempus_et_locus_non_adiunguntur_ipsi_actui - prop(e, adiunctum_ipsi_actui, tempus_vel_locus) ],
      prop(e, circumstantia_quid_agitur, tempus_vel_locus)).
%   Ad 2: the end, though not of the substance of the act, is its most
%   important cause, as moving the agent.
ratio(st(i_ii, 7, 4), ad(2),
      [ finis_non_est_de_substantia_actus - prop(a, circumstantia_cuius_gratia, extrinsecum_actui),
        finis_est_causa_actus_principalissima_inquantum_movet_ad_agendum - prop(a, circumstantia_cuius_gratia, principalissima_circumstantia) ],
      prop(i, extrinsecum_actui, principalissima_circumstantia)).

solutio(st(i_ii, 7, 4), 1, nego(ea_in_quibus_est_operatio_videntur_esse_locus_et_tempus)).
solutio(st(i_ii, 7, 4), 2, nego(implicitum_quod_est_extrinsecum_actui_non_est_principalissima_circumstantia)).
%   Ad 3: the mode is not the substantial form of the act, which depends
%   on the object and the end, but a kind of accidental quality.
solutio(st(i_ii, 7, 4), 3, distinguo(forma_actus_est_modus_ipsius, sensus(de_forma_quasi_qualitate_accidentali), sensus(de_forma_substantiali_actus))).

st_cite(ea_in_quibus_est_operatio_videntur_esse_locus_et_tempus, 'Ea enim in quibus est operatio, videntur esse locus et tempus', 'For those in which the act is seem to be place and time').
st_cite(locus_et_tempus_non_videntur_esse_principalia_inter_circumstantias, 'quae non videntur esse principalia inter circumstantias, cum sint maxime extrinseca ab actu', 'and these do not seem to be the most important of the circumstances, since, of them all, they are the most extrinsic to the act').
st_cite(finis_est_extrinsecus_rei, 'Praeterea, finis est extrinsecus rei', 'Further, the end of a thing is extrinsic to it').
st_cite(implicitum_quod_est_extrinsecum_actui_non_est_principalissima_circumstantia, '(implicitum:) quod est extrinsecum actui non est principalissima circumstantiarum', '(implicit:) what is extrinsic to the act is not the most important circumstance').
st_cite(principalissimum_in_unoquoque_est_causa_eius_et_forma_ipsius, 'Praeterea, principalissimum in unoquoque est causa eius et forma ipsius', 'Further, that which holds the foremost place in regard to each thing, is its cause and its form').
st_cite(forma_actus_est_modus_ipsius, 'forma autem actus est modus ipsius', 'while the form of an act is the manner in which it is done').
st_cite(gregorius_nyssenus_dicit_principalissimas_circumstantias_esse_cuius_gratia_agitur_et_quid_agitur, 'Sed contra est quod Gregorius Nyssenus dicit, quod principalissimae circumstantiae sunt cuius gratia agitur, et quid est quod agitur', 'says that "the most important circumstances" are "why it is done" and "what is done."').
st_cite(cuius_gratia_attingit_actum_ex_parte_finis, 'illa quae attingit actum ex parte finis, scilicet cuius gratia', 'which touches the act on the part of the end, viz. the circumstance "why"').
st_cite(voluntatis_motivum_et_obiectum_est_finis_ideo_principalissima_est_quae_attingit_ex_parte_finis, 'Voluntatis autem motivum et obiectum est finis. Et ideo principalissima est omnium circumstantiarum illa quae attingit actum ex parte finis', 'Now, the motive and object of the will is the end. Therefore that circumstance is the most important of all which touches the act on the part of the end').
st_cite(quid_fecit_attingit_ipsam_substantiam_actus, 'quae attingit ipsam substantiam actus, idest quid fecit', 'which touches the very substance of the act, viz. the circumstance "what he did."').
st_cite(secundaria_est_quae_attingit_ipsam_substantiam_actus, 'secundaria vero, quae attingit ipsam substantiam actus', 'and the second in importance, is that which touches the very substance of the act').
st_cite(principalissima_omnium_circumstantiarum_est_illa_quae_attingit_actum_ex_parte_finis, 'Et ideo principalissima est omnium circumstantiarum illa quae attingit actum ex parte finis', 'Therefore that circumstance is the most important of all which touches the act on the part of the end').
st_cite(implicitum_modus_agendi_non_attingit_actum_ex_parte_finis, '(implicitum:) modus agendi attingit actum per modum qualitatis, non ex parte finis', '(implicit:) the mode of acting touches the act by way of quality, not on the part of the end').
st_cite(philosophus_per_ea_in_quibus_est_operatio_intelligit_ea_quae_adiunguntur_ipsi_actui, 'Ad primum ergo dicendum quod per ea in quibus est operatio, philosophus non intelligit tempus et locum, sed ea quae adiunguntur ipsi actui', 'By those things "in which the act is" the Philosopher does not mean time and place, but those circumstances that are affixed to the act itself').
st_cite(implicitum_tempus_et_locus_non_adiunguntur_ipsi_actui, '(implicitum:) tempus et locus non sunt ea quae adiunguntur ipsi actui', '(implicit:) time and place are not what is affixed to the act itself').
st_cite(finis_non_est_de_substantia_actus, 'Ad secundum dicendum quod finis, etsi non sit de substantia actus', 'Although the end is not part of the substance of the act').
st_cite(finis_est_causa_actus_principalissima_inquantum_movet_ad_agendum, 'est tamen causa actus principalissima, inquantum movet ad agendum', 'yet it is the most important cause of the act, inasmuch as it moves the agent to act').
