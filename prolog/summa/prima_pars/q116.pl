/*  summa/prima_pars/q116.pl -- I q.116, fate.

    De fato: fate is something, as the ordering of what happens here
    below by divine providence (a.1); it is in the created causes as
    ordered by God (a.2); considered in the second causes it is
    changeable, as subject to providence unchangeable with conditional
    necessity (a.3); not all things are subject to it, but only what is
    subject to second causes (a.4).  Texts are in
    summa/data/prima_pars/q116.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  An fatum sit.

conclusio(st(i, 116, 1), prop(a, fatum, something_real)).

%   Obj 1: Gregory: far be it from the faithful to say that fate is
%   anything.
ratio(st(i, 116, 1), obj(1),
      [ gregorius_absit_ut_fatum_esse_aliquid_dicant - prop(e, fatum, something_real) ],
      prop(e, fatum, something_real)).
%   Obj 2: what happens by fate is foreseen, and what is foreseen is
%   neither by luck nor by chance; so fate would exclude chance, which
%   there is in things here below.
ratio(st(i, 116, 1), obj(2),
      [ si_res_fato_aguntur_excludetur_casus_et_fortuna_a_rebus - if(prop(a, fatum, something_real), prop(e, res_inferior, fortuitous_or_by_chance)),
        implicitum_in_rebus_inferioribus_quaedam_sunt_fortuita - prop(i, res_inferior, fortuitous_or_by_chance) ],
      prop(e, fatum, something_real)).
%   Sed contra: what is not is not defined; and Boethius defines fate.
ratio(st(i, 116, 1), sed_contra,
      [ boetius_definit_fatum - prop(a, fatum, defined),
        quod_non_est_non_definitur - prop(a, defined, something_real) ],
      prop(a, fatum, something_real)).
%   Inasmuch as all that happens here below is subject to divine
%   providence, as preordained and as it were "fore-spoken", we can
%   admit fate.
ratio(st(i, 116, 1), respondeo(1),
      [ inquantum_omnia_divinae_providentiae_subduntur_fatum_ponere_possumus - prop(a, fatum, something_real) ],
      prop(a, fatum, something_real)).
%   Fate is not the disposition of the stars: a heavenly body acts after
%   the manner of a natural principle, and nothing accidental is the per
%   se effect of a natural principle.
ratio(st(i, 116, 1), respondeo(2),
      [ impossibile_est_quod_per_accidens_sit_effectus_per_se_naturalis_principii - prop(e, acting_after_the_manner_of_a_natural_principle, causing_per_se_what_happens_here_by_accident),
        corpus_caeleste_agit_per_modum_naturalis_principii - prop(a, heavenly_body, acting_after_the_manner_of_a_natural_principle) ],
      prop(e, heavenly_body, causing_per_se_what_happens_here_by_accident)).
%   What happens here by accident is reduced to a preordaining cause,
%   divine providence.
ratio(st(i, 116, 1), respondeo(3),
      [ ea_quae_per_accidens_aguntur_reducuntur_in_providentiam_divinam - prop(a, quod_hic_per_accidens_agitur, reduced_to_divine_providence) ],
      prop(a, quod_hic_per_accidens_agitur, reduced_to_divine_providence)).
%   Ad 2: things are by luck or chance as compared to their proximate
%   causes, not as compared to divine providence.
ratio(st(i, 116, 1), ad(2),
      [ nihil_prohibet_aliqua_esse_fortuita_per_comparationem_ad_causas_proximas - prop(i, res_inferior, fortuitous_or_by_chance) ],
      prop(i, res_inferior, fortuitous_or_by_chance)).

%   Ad 1 ("Unde patet solutio ad primum"): Gregory denies fate as the
%   force of the position of the stars, not as the ordering of divine
%   providence.
solutio(st(i, 116, 1), 1, distinguo(gregorius_absit_ut_fatum_esse_aliquid_dicant, sensus(fatum_ut_vis_positionis_siderum), sensus(fatum_ut_ordinatio_providentiae))).
solutio(st(i, 116, 1), 2, nego(si_res_fato_aguntur_excludetur_casus_et_fortuna_a_rebus)).

st_cite(gregorius_absit_ut_fatum_esse_aliquid_dicant, 'Dicit enim Gregorius, in homilia Epiphaniae, absit a fidelium cordibus ut fatum esse aliquid dicant', 'For Gregory says in a homily for the Epiphany ...: "Far be it from the hearts of the faithful to think that fate is anything real"').
st_cite(si_res_fato_aguntur_excludetur_casus_et_fortuna_a_rebus, 'ea quae fato aguntur, non sunt improvisa ... Quae autem sunt provisa, non sunt fortuita neque casualia. Si igitur res fato aguntur, excludetur casus et fortuna a rebus', 'what happens by fate is not unforeseen ... Now what is foreseen is neither lucky nor chance-like. If therefore things happen by fate, there will be neither luck nor chance in the world').
st_cite(implicitum_in_rebus_inferioribus_quaedam_sunt_fortuita, '(implicitum:) in rebus inferioribus quaedam sunt fortuita vel casualia', '(implicit:) among things here below some are by luck or by chance').
st_cite(boetius_definit_fatum, 'Sed Boetius, in IV de Consol., definit fatum, dicens quod fatum est inhaerens rebus mobilibus dispositio, per quam providentia suis quaeque nectit ordinibus', 'But Boethius (De Consol. iv) defines fate thus: "Fate is a disposition inherent to changeable things, by which Providence connects each one with its proper order"').
st_cite(quod_non_est_non_definitur, 'quod non est, non definitur', 'What does not exist cannot be defined').
st_cite(inquantum_omnia_divinae_providentiae_subduntur_fatum_ponere_possumus, 'inquantum omnia quae hic aguntur, divinae providentiae subduntur, tanquam per eam praeordinata et quasi praelocuta, fatum ponere possumus', 'inasmuch as all that happens here below is subject to Divine Providence, as being pre-ordained, and as it were "fore-spoken," we can admit the existence of fate').
st_cite(impossibile_est_quod_per_accidens_sit_effectus_per_se_naturalis_principii, 'impossibile est quod id quod est per accidens, sit effectus per se alicuius naturalis principii agentis', 'it is impossible for that which is accidental to be the proper effect of an active natural principle').
st_cite(corpus_caeleste_agit_per_modum_naturalis_principii, 'Manifestum est autem quod corpus caeleste agit per modum naturalis principii, unde et effectus eius in hoc mundo sunt naturales', 'Now it is manifest that a heavenly body acts after the manner of a natural principle: wherefore its effects in this world are natural').
st_cite(ea_quae_per_accidens_aguntur_reducuntur_in_providentiam_divinam, 'ea quae hic per accidens aguntur, sive in rebus naturalibus sive in rebus humanis, reducuntur in aliquam causam praeordinantem, quae est providentia divina', 'what happens here by accident, both in natural things and in human affairs, is reduced to a preordaining cause, which is Divine Providence').
st_cite(nihil_prohibet_aliqua_esse_fortuita_per_comparationem_ad_causas_proximas, 'nihil prohibet aliqua esse fortuita vel casualia per comparationem ad causas proximas, non tamen per comparationem ad divinam providentiam', 'Nothing hinders certain things happening by luck or by chance, if compared to their proximate causes: but not if compared to Divine Providence').

%   ================================================================
%   a.2  In quo sit.

conclusio(st(i, 116, 2), prop(a, fatum, in_the_created_causes)).

%   Obj 1: Augustine: the divine will or power is called fate; and it is
%   not in creatures but in God.
ratio(st(i, 116, 2), obj(1),
      [ voluntas_et_potestas_dei_non_est_in_creaturis - prop(e, voluntas_vel_potestas_dei, in_the_created_causes),
        dei_voluntas_vel_potestas_fati_nomine_appellatur - prop(a, fatum, voluntas_vel_potestas_dei) ],
      prop(e, fatum, in_the_created_causes)).
%   Obj 2: fate is compared to what happens by fate as its cause; and the
%   universal per se cause of what happens here by accident is God
%   alone.
ratio(st(i, 116, 2), obj(2),
      [ causa_universalis_per_se_eorum_quae_per_accidens_aguntur_est_solus_deus - prop(e, causing_what_happens_by_fate, in_the_created_causes),
        fatum_comparatur_ad_ea_quae_ex_fato_aguntur_ut_causa - prop(a, fatum, causing_what_happens_by_fate) ],
      prop(e, fatum, in_the_created_causes)).
%   Obj 3: whatever is in creatures is multiplied with them; and fate
%   seems to be one only.
ratio(st(i, 116, 2), obj(3),
      [ si_fatum_est_in_creaturis_oportet_quod_multiplicetur - prop(a, in_the_created_causes, multiplied_according_to_the_number_of_creatures),
        fatum_videtur_esse_unum_tantum - prop(e, fatum, multiplied_according_to_the_number_of_creatures) ],
      prop(e, fatum, in_the_created_causes)).
%   Sed contra: Boethius: fate is a disposition inherent to changeable
%   things.
ratio(st(i, 116, 2), sed_contra,
      [ boetius_fatum_est_dispositio_rebus_mobilibus_inhaerens - prop(a, fatum, in_the_created_causes) ],
      prop(a, fatum, in_the_created_causes)).
%   The ordering of effects considered in the mediate causes ordered by
%   God has the nature of fate; so fate is in the created causes.
ratio(st(i, 116, 2), respondeo,
      [ ordinatio_in_mediis_causis_habet_rationem_fati - prop(a, fatum, ordo_causarum_secundarum),
        implicitum_ordo_causarum_secundarum_est_in_ipsis_causis_creatis - prop(a, ordo_causarum_secundarum, in_the_created_causes) ],
      prop(a, fatum, in_the_created_causes)).
%   Ad 1: essentially fate is the very disposition or series of second
%   causes, which is not the divine will or power.
ratio(st(i, 116, 2), ad(1),
      [ essentialiter_fatum_est_ordo_causarum_secundarum - prop(a, fatum, ordo_causarum_secundarum),
        implicitum_ordo_causarum_secundarum_non_est_voluntas_dei - prop(e, ordo_causarum_secundarum, voluntas_vel_potestas_dei) ],
      prop(e, fatum, voluntas_vel_potestas_dei)).
%   Ad 2: fate has the nature of a cause just as much as the second
%   causes themselves, whose ordering is called fate.
ratio(st(i, 116, 2), ad(2),
      [ fatum_est_in_ipsis_causis_creatis - prop(a, fatum, in_the_created_causes),
        fatum_comparatur_ad_ea_quae_ex_fato_aguntur_ut_causa - prop(a, fatum, causing_what_happens_by_fate) ],
      prop(i, causing_what_happens_by_fate, in_the_created_causes)).

%   Ad 1: causally the divine power or will can be called fate,
%   essentially not.
solutio(st(i, 116, 2), 1, distinguo(dei_voluntas_vel_potestas_fati_nomine_appellatur, sensus(fatum_causaliter_acceptum), sensus(fatum_essentialiter_acceptum))).
%   Ad 2: God alone is the first and universal cause; fate is a cause
%   as the second causes are.
solutio(st(i, 116, 2), 2, distinguo(causa_universalis_per_se_eorum_quae_per_accidens_aguntur_est_solus_deus, sensus(ut_causa_prima_et_universalis), sensus(ut_causae_secundae_quarum_ordinatio_fatum_vocatur))).
%   Ad 3: fate is an order, a relation, one as compared to its
%   principle, multiplied as compared to its effects or mediate causes.
solutio(st(i, 116, 2), 3, distinguo(fatum_videtur_esse_unum_tantum, sensus(per_comparationem_ad_principium), sensus(per_comparationem_ad_effectus_vel_causas_medias))).

st_cite(voluntas_et_potestas_dei_non_est_in_creaturis, 'Sed voluntas et potestas Dei non est in creaturis, sed in Deo', 'But the Divine will or power is not in creatures, but in God').
st_cite(dei_voluntas_vel_potestas_fati_nomine_appellatur, 'Dicit enim Augustinus, V de Civ. Dei, quod ipsa Dei voluntas vel potestas fati nomine appellatur', 'For Augustine says (De Civ. Dei v, 1) that the "Divine will or power is called fate"').
st_cite(causa_universalis_per_se_eorum_quae_per_accidens_aguntur_est_solus_deus, 'Sed causa universalis per se eorum quae hic per accidens aguntur, est solus Deus', 'But the universal cause that of itself effects what takes place by accident here below, is God alone').
st_cite(fatum_comparatur_ad_ea_quae_ex_fato_aguntur_ut_causa, 'fatum comparatur ad ea quae ex fato aguntur, ut causa; ut ipse modus loquendi ostendit', 'fate is compared to things that happen by fate, as their cause; as the very use of the word proves').
st_cite(si_fatum_est_in_creaturis_oportet_quod_multiplicetur, 'si fatum est in creaturis, aut est substantia, aut accidens, et quodcumque horum detur, oportet quod multiplicetur secundum creaturarum multitudinem', 'if fate is in creatures, it is either a substance or an accident: and whichever it is it must be multiplied according to the number of creatures').
st_cite(fatum_videtur_esse_unum_tantum, 'Cum ergo fatum videatur esse unum tantum', 'Since, therefore, fate seems to be one thing only').
st_cite(boetius_fatum_est_dispositio_rebus_mobilibus_inhaerens, 'Boetius dicit, in IV de Consol. quod fatum est dispositio rebus mobilibus inhaerens', 'Boethius says (De Consol. iv): "Fate is a disposition inherent to changeable things"').
st_cite(ordinatio_in_mediis_causis_habet_rationem_fati, 'Secundum vero quod praedicta ordinatio consideratur in mediis causis a Deo ordinatis ad aliquos effectus producendos, sic habet rationem fati', 'But if we consider this ordering as being in the mediate causes ordered by God to the production of certain effects, thus it has the nature of fate').
st_cite(implicitum_ordo_causarum_secundarum_est_in_ipsis_causis_creatis, '(implicitum:) ordo causarum secundarum est in ipsis causis creatis', '(implicit:) the order of second causes is in the created causes themselves').
st_cite(essentialiter_fatum_est_ordo_causarum_secundarum, 'Essentialiter vero fatum est ipsa dispositio seu series, idest ordo, causarum secundarum', 'But essentially fate is the very disposition or "series," i.e. order, of second causes').
st_cite(implicitum_ordo_causarum_secundarum_non_est_voluntas_dei, '(implicitum:) ordo causarum secundarum non est ipsa Dei voluntas vel potestas, sed ab ea dependet', '(implicit:) the order of second causes is not the Divine will or power itself, but depends on it').
st_cite(fatum_est_in_ipsis_causis_creatis, 'Sic ergo est manifestum quod fatum est in ipsis causis creatis, inquantum sunt ordinatae a Deo ad effectus producendos', 'It is therefore manifest that fate is in the created causes themselves, as ordered by God to the production of their effects').

%   ================================================================
%   a.3  Utrum sit immobile.

conclusio(st(i, 116, 3), prop(a, fatum, unchangeable_as_subject_to_divine_providence)).

%   Obj 1: Boethius: the chain of fate is changeable as compared to the
%   stable simplicity of providence.
ratio(st(i, 116, 3), obj(1),
      [ ita_est_fati_series_mobilis_ad_providentiae_stabilem_simplicitatem - prop(e, fatum, unchangeable_as_subject_to_divine_providence) ],
      prop(e, fatum, unchangeable_as_subject_to_divine_providence)).
%   Obj 2: when we are moved, what is in us is moved; and fate is a
%   disposition inherent to changeable things.
ratio(st(i, 116, 3), obj(2),
      [ motis_nobis_moventur_ea_quae_in_nobis_sunt - prop(e, inhering_in_changeable_things, unchangeable_as_subject_to_divine_providence),
        fatum_est_dispositio_inhaerens_rebus_mobilibus - prop(a, fatum, inhering_in_changeable_things) ],
      prop(e, fatum, unchangeable_as_subject_to_divine_providence)).
%   Obj 3: if fate were unchangeable, what is subject to it would happen
%   of necessity; but what is ascribed to fate is above all contingent.
ratio(st(i, 116, 3), obj(3),
      [ si_fatum_est_immobile_ea_quae_subduntur_fato_ex_necessitate_eveniunt - prop(a, unchangeable_as_subject_to_divine_providence, imposing_necessity_on_what_is_subject_to_it),
        talia_maxime_videntur_esse_contingentia_quae_fato_attribuuntur - prop(e, fatum, imposing_necessity_on_what_is_subject_to_it) ],
      prop(e, fatum, unchangeable_as_subject_to_divine_providence)).
%   Sed contra: Boethius: fate is an unchangeable disposition.
ratio(st(i, 116, 3), sed_contra,
      [ boetius_fatum_est_immobilis_dispositio - prop(a, fatum, unchangeable_as_subject_to_divine_providence) ],
      prop(a, fatum, unchangeable_as_subject_to_divine_providence)).
%   As subject to divine providence fate has a certain unchangeableness,
%   not of absolute but of conditional necessity.
ratio(st(i, 116, 3), respondeo(1),
      [ secundum_quod_subest_divinae_providentiae_immobilitatem_sortitur - prop(a, fatum, unchangeable_as_subject_to_divine_providence) ],
      prop(a, fatum, unchangeable_as_subject_to_divine_providence)).
%   So something inherent in changeable things, fate itself, is
%   unchangeable as subject to providence.
ratio(st(i, 116, 3), respondeo(2),
      [ secundum_quod_subest_divinae_providentiae_immobilitatem_sortitur - prop(a, fatum, unchangeable_as_subject_to_divine_providence),
        fatum_est_dispositio_inhaerens_rebus_mobilibus - prop(a, fatum, inhering_in_changeable_things) ],
      prop(i, inhering_in_changeable_things, unchangeable_as_subject_to_divine_providence)).
%   Considered in regard to the second causes, fate is changeable.
ratio(st(i, 116, 3), respondeo(3),
      [ fatum_secundum_considerationem_secundarum_causarum_mobile_est - prop(a, fatum, changeable_as_considered_in_the_second_causes) ],
      prop(a, fatum, changeable_as_considered_in_the_second_causes)).

%   "Et per hoc patet responsio ad obiecta": each objection is answered
%   by the distinction of the respondeo.
solutio(st(i, 116, 3), 1, distinguo(ita_est_fati_series_mobilis_ad_providentiae_stabilem_simplicitatem, sensus(secundum_considerationem_causarum_secundarum), sensus(secundum_quod_subest_divinae_providentiae))).
solutio(st(i, 116, 3), 2, distinguo(motis_nobis_moventur_ea_quae_in_nobis_sunt, sensus(secundum_considerationem_causarum_secundarum_2), sensus(secundum_quod_subest_divinae_providentiae_2))).
solutio(st(i, 116, 3), 3, distinguo(si_fatum_est_immobile_ea_quae_subduntur_fato_ex_necessitate_eveniunt, sensus(de_immobilitate_absolutae_necessitatis), sensus(de_immobilitate_necessitatis_conditionatae))).

st_cite(ita_est_fati_series_mobilis_ad_providentiae_stabilem_simplicitatem, 'uti est ad intellectum ratiocinatio, ad id quod est id quod gignitur, ad aeternitatem tempus, ad punctum medium circulus; ita est fati series mobilis ad providentiae stabilem simplicitatem', '"As reasoning is to the intellect, as the begotten is to that which is, as time to eternity, as the circle to its centre; so is the fickle chain of fate to the unwavering simplicity of Providence"').
st_cite(motis_nobis_moventur_ea_quae_in_nobis_sunt, 'sicut philosophus dicit in II Topic., motis nobis, moventur ea quae in nobis sunt', 'the Philosopher says (Topic. ii, 7): "If we be moved, what is in us is moved"').
st_cite(fatum_est_dispositio_inhaerens_rebus_mobilibus, 'Sed fatum est dispositio inhaerens rebus mobilibus, ut Boetius dicit', 'But fate is a "disposition inherent to changeable things," as Boethius says').
st_cite(si_fatum_est_immobile_ea_quae_subduntur_fato_ex_necessitate_eveniunt, 'si fatum est immobile, ea quae subduntur fato, immobiliter et ex necessitate eveniunt', 'if fate is unchangeable, what is subject to fate happens unchangeably and of necessity').
st_cite(talia_maxime_videntur_esse_contingentia_quae_fato_attribuuntur, 'Sed talia maxime videntur esse contingentia, quae fato attribuuntur', 'But things ascribed to fate seem principally to be contingencies').
st_cite(boetius_fatum_est_immobilis_dispositio, 'Boetius dicit, quod fatum est immobilis dispositio', 'Boethius says (De Consol. iv) that fate is an unchangeable disposition').
st_cite(secundum_quod_subest_divinae_providentiae_immobilitatem_sortitur, 'secundum quod subest divinae providentiae, immobilitatem sortitur, non quidem absolutae necessitatis, sed conditionatae', 'as subject to Divine Providence, it derives a certain unchangeableness, not of absolute but of conditional necessity').
st_cite(fatum_secundum_considerationem_secundarum_causarum_mobile_est, 'fatum, secundum considerationem secundarum causarum, mobile est', 'fate, considered in regard to second causes, is changeable').

%   ================================================================
%   a.4  Utrum omnia subsint fato.

conclusio(st(i, 116, 4), prop(o, creature, subject_to_fate)).

%   Obj 1: Boethius: the chain of fate moves the heaven and the stars,
%   tempers the elements, renews all that is born and dies, and binds
%   the acts and fortunes of men.
ratio(st(i, 116, 4), obj(1),
      [ series_fati_caelum_et_sidera_movet_et_actus_hominum_constringit - prop(a, creature, subject_to_fate) ],
      prop(a, creature, subject_to_fate)).
%   Obj 2: fate is something as referred to the divine will and power;
%   and the divine will is the cause of all that happens.
ratio(st(i, 116, 4), obj(2),
      [ fatum_aliquid_est_secundum_quod_ad_voluntatem_dei_refertur - prop(a, subject_to_the_divine_will, subject_to_fate),
        voluntas_dei_est_causa_omnium_quae_fiunt - prop(a, creature, subject_to_the_divine_will) ],
      prop(a, creature, subject_to_fate)).
%   Obj 3: fate is a disposition inherent to changeable things, and all
%   creatures are changeable.
ratio(st(i, 116, 4), obj(3),
      [ fatum_secundum_boetium_est_dispositio_rebus_mobilibus_inhaerens - prop(a, changeable, subject_to_fate),
        omnes_creaturae_sunt_mutabiles - prop(a, creature, changeable) ],
      prop(a, creature, subject_to_fate)).
%   Sed contra: Boethius: some things placed under providence are above
%   the series of fate.
ratio(st(i, 116, 4), sed_contra,
      [ quaedam_quae_sub_providentia_locata_sunt_fati_seriem_superant - prop(o, creature, subject_to_fate) ],
      prop(o, creature, subject_to_fate)).
%   What is done immediately by God, not being subject to second causes,
%   is not subject to fate.
ratio(st(i, 116, 4), respondeo(1),
      [ quae_immediate_a_deo_fiunt_non_subduntur_fato - prop(e, creatura_immediate_a_deo_facta, subject_to_fate),
        implicitum_quod_immediate_a_deo_fit_est_creatura - prop(a, creatura_immediate_a_deo_facta, creature) ],
      prop(o, creature, subject_to_fate)).
%   Whatever is subject to second causes is subject also to fate.
ratio(st(i, 116, 4), respondeo(2),
      [ quaecumque_causis_secundis_subduntur_subduntur_et_fato - prop(a, subject_to_second_causes, subject_to_fate) ],
      prop(a, subject_to_second_causes, subject_to_fate)).
%   Ad 2: fate refers to the divine will as its first principle, so not
%   whatever is subject to the divine will is subject to fate.
ratio(st(i, 116, 4), ad(2),
      [ quae_immediate_a_deo_fiunt_non_subduntur_fato - prop(e, creatura_immediate_a_deo_facta, subject_to_fate),
        implicitum_quod_immediate_a_deo_fit_subiicitur_voluntati_divinae - prop(a, creatura_immediate_a_deo_facta, subject_to_the_divine_will) ],
      prop(o, subject_to_the_divine_will, subject_to_fate)).
%   Ad 3: though all creatures are in some way changeable, some do not
%   proceed from changeable created causes, and are not subject to fate.
ratio(st(i, 116, 4), ad(3),
      [ quae_immediate_a_deo_fiunt_non_subduntur_fato - prop(e, creatura_immediate_a_deo_facta, subject_to_fate),
        quamvis_omnes_creaturae_sint_mutabiles_aliquae_non_procedunt_a_causis_mutabilibus - prop(a, creatura_immediate_a_deo_facta, changeable) ],
      prop(o, changeable, subject_to_fate)).

%   Ad 1: all the things named there are done by God through second
%   causes; not so with everything else.
solutio(st(i, 116, 4), 1, distinguo(series_fati_caelum_et_sidera_movet_et_actus_hominum_constringit, sensus(de_his_quae_fiunt_mediantibus_causis_secundis), sensus(de_his_quae_immediate_a_deo_fiunt))).
solutio(st(i, 116, 4), 2, nego(fatum_aliquid_est_secundum_quod_ad_voluntatem_dei_refertur)).
solutio(st(i, 116, 4), 3, nego(fatum_secundum_boetium_est_dispositio_rebus_mobilibus_inhaerens)).

st_cite(series_fati_caelum_et_sidera_movet_et_actus_hominum_constringit, 'Dicit enim Boetius, in IV de Consol., series fati caelum et sidera movet, elementa in se invicem temperat ... haec actus fortunasque hominum indissolubili causarum connexione constringit', 'For Boethius says (De Consol. iv): "The chain of fate moves the heaven and the stars, tempers the elements to one another ... By fate all things that are born into the world and perish are renewed in a uniform progression of offspring and seed"').
st_cite(fatum_aliquid_est_secundum_quod_ad_voluntatem_dei_refertur, 'Augustinus dicit, in V de Civ. Dei, quod fatum aliquid est, secundum quod ad voluntatem et potestatem Dei refertur', 'Augustine says (De Civ. Dei v, 1) that fate is something real, as referred to the Divine will and power').
st_cite(voluntas_dei_est_causa_omnium_quae_fiunt, 'Sed voluntas Dei est causa omnium quae fiunt, ut Augustinus dicit in III de Trin.', 'But the Divine will is cause of all things that happen, as Augustine says').
st_cite(fatum_secundum_boetium_est_dispositio_rebus_mobilibus_inhaerens, 'fatum, secundum Boetium, est dispositio rebus mobilibus inhaerens', 'Boethius says (De Consol. iv) that fate "is a disposition inherent to changeable things"').
st_cite(omnes_creaturae_sunt_mutabiles, 'Sed omnes creaturae sunt mutabiles, et solus Deus vere immutabilis', 'But all creatures are changeable, and God alone is truly unchangeable').
st_cite(quaedam_quae_sub_providentia_locata_sunt_fati_seriem_superant, 'Boetius dicit, in IV de Consol., quod quaedam quae sub providentia locata sunt, fati seriem superant', 'Boethius says (De Consol. iv) that "some things subject to Providence are above the ordering of fate"').
st_cite(quae_immediate_a_deo_fiunt_non_subduntur_fato, 'Si qua vero sunt quae immediate a Deo fiunt, cum non subdantur secundis causis, non subduntur fato', 'But whatever is done immediately by God, since it is not subject to second causes, neither is it subject to fate').
st_cite(implicitum_quod_immediate_a_deo_fit_est_creatura, '(implicitum:) creatura quae immediate a Deo fit, sicut in glorificatione spiritualium substantiarum, est creatura', '(implicit:) a creature made immediately by God, as in the glorification of spiritual substances, is a creature').
st_cite(quaecumque_causis_secundis_subduntur_subduntur_et_fato, 'Quaecumque igitur causis secundis subduntur, ea subduntur et fato', 'Whatever, therefore, is subject to second causes, is subject also to fate').
st_cite(implicitum_quod_immediate_a_deo_fit_subiicitur_voluntati_divinae, '(implicitum:) quod immediate a Deo fit, voluntati divinae subiicitur', '(implicit:) what is done immediately by God is subject to the Divine will').
st_cite(quamvis_omnes_creaturae_sint_mutabiles_aliquae_non_procedunt_a_causis_mutabilibus, 'quamvis omnes creaturae sint aliquo modo mutabiles, tamen aliquae earum non procedunt a causis creatis mutabilibus', 'Although all creatures are in some way changeable, yet some of them do not proceed from changeable created causes').
