/*  summa/prima_pars/q115.pl -- I q.115, the action of bodies.

    De actione corporalis creaturae: some bodies are active (a.1); there
    are seminal virtues in corporeal matter (a.2); the heavenly bodies
    cause the movements of bodies here below (a.3), but not human actions
    (a.4); the demons are not subject to their action (a.5); not all their
    effects result of necessity (a.6).  Texts are in
    summa/data/prima_pars/q115.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum aliquod corpus sit activum.

conclusio(st(i, 115, 1), prop(i, body, active)).

%   Obj 1: Augustine: bodies are acted upon and do not act.
ratio(st(i, 115, 1), obj(1),
      [ augustinus_corpora_sunt_acta_et_non_agentia - prop(e, body, active) ],
      prop(e, body, active)).
%   Obj 2: every agent but the first needs a subject susceptible of its
%   action; and there is no substance below the corporeal.
ratio(st(i, 115, 1), obj(2),
      [ infra_substantiam_corporalem_non_est_substantia_susceptibilis_suae_actionis - prop(e, body, having_a_body_below_it_susceptible_of_its_action),
        ergo_substantia_corporalis_non_est_activa - if(prop(e, body, having_a_body_below_it_susceptible_of_its_action), prop(e, body, active)) ],
      prop(e, body, active)).
%   Obj 3: every corporeal substance is enclosed by quantity, which
%   hinders substance from movement and action.
ratio(st(i, 115, 1), obj(3),
      [ omnis_substantia_corporalis_concluditur_quantitate - prop(a, body, enclosed_by_quantity),
        quantitas_impedit_substantiam_a_motu_et_actione - prop(e, enclosed_by_quantity, active) ],
      prop(e, body, active)).
%   Obj 4: the power to act is from nearness to the first active cause,
%   from which bodies are the most remote.
ratio(st(i, 115, 1), obj(4),
      [ a_primo_activo_remotissima_sunt_corpora - prop(a, body, most_distant_from_the_first_active_cause),
        omne_agens_habet_virtutem_agendi_ex_propinquitate_ad_primum_activum - prop(e, most_distant_from_the_first_active_cause, active) ],
      prop(e, body, active)).
%   Obj 5: a body would act either to a substantial or to an accidental
%   form, and it can do neither.
ratio(st(i, 115, 1), obj(5),
      [ corpus_non_agit_ad_formam_substantialem_neque_ad_accidentalem - prop(e, body, acting_to_a_substantial_or_an_accidental_form),
        si_aliquod_corpus_est_agens_aut_agit_ad_formam_substantialem_aut_accidentalem - if(prop(e, body, acting_to_a_substantial_or_an_accidental_form), prop(e, body, active)) ],
      prop(e, body, active)).
%   Sed contra: Dionysius: corporeal fire shows itself active and powerful.
ratio(st(i, 115, 1), sed_contra,
      [ ignis_corporeus_manifestat_se_activum_et_potentem - prop(a, ignis_corporeus, active),
        implicitum_ignis_corporeus_est_corpus - prop(a, ignis_corporeus, body) ],
      prop(i, body, active)).
%   It is apparent to the senses that some bodies are active.
ratio(st(i, 115, 1), respondeo(1),
      [ sensibiliter_apparet_aliqua_corpora_esse_activa - prop(i, body, active) ],
      prop(i, body, active)).
%   The form of fire in this matter is the cause of this ignition: a
%   body acts inasmuch as it is in act, not as a universal agent.
ratio(st(i, 115, 1), respondeo(2),
      [ haec_forma_ignis_est_causa_huius_ignitionis - prop(a, ignis_corporeus, active),
        implicitum_ignis_corporeus_est_corpus - prop(a, ignis_corporeus, body) ],
      prop(i, body, active)).
%   Ad 1: one body is below another, as in potency to what the other has
%   in act.
ratio(st(i, 115, 1), ad(1),
      [ unum_corpus_est_infra_alterum - prop(i, body, having_a_body_below_it_susceptible_of_its_action) ],
      prop(i, body, having_a_body_below_it_susceptible_of_its_action)).
%   Ad 2: "per hoc patet solutio ad secundum"; a body is composed of
%   potency and act, and so is both agent and patient.
ratio(st(i, 115, 1), ad(2),
      [ corpus_componitur_ex_potentia_et_actu_et_ideo_est_agens - prop(a, body, composed_of_potency_and_act) ],
      prop(a, body, composed_of_potency_and_act)).
%   Ad 3: quantity does not hinder the corporeal form from all action,
%   but from being a universal agent; so this fire, which is enclosed by
%   quantity, acts.
ratio(st(i, 115, 1), ad(3),
      [ haec_forma_ignis_est_causa_huius_ignitionis - prop(a, ignis_corporeus, active),
        implicitum_ignis_corporeus_concluditur_quantitate - prop(a, ignis_corporeus, enclosed_by_quantity) ],
      prop(i, enclosed_by_quantity, active)).
%   Ad 4: a body is not what is most distant from God; prime matter is.
ratio(st(i, 115, 1), ad(4),
      [ corpus_non_est_id_quod_maxime_distat_a_deo - prop(e, body, most_distant_from_the_first_active_cause) ],
      prop(e, body, most_distant_from_the_first_active_cause)).
%   Ad 5: a body acts both to an accidental and to a substantial form.
ratio(st(i, 115, 1), ad(5),
      [ corpus_agit_et_ad_formam_accidentalem_et_ad_formam_substantialem - prop(i, body, acting_to_a_substantial_or_an_accidental_form) ],
      prop(i, body, acting_to_a_substantial_or_an_accidental_form)).

solutio(st(i, 115, 1), 1, distinguo(augustinus_corpora_sunt_acta_et_non_agentia, sensus(de_tota_natura_corporali_simul_accepta), sensus(de_uno_corpore_respectu_alterius))).
solutio(st(i, 115, 1), 2, nego(infra_substantiam_corporalem_non_est_substantia_susceptibilis_suae_actionis)).
solutio(st(i, 115, 1), 3, distinguo(quantitas_impedit_substantiam_a_motu_et_actione, sensus(ne_sit_agens_universale), sensus(omnino_ab_actione))).
solutio(st(i, 115, 1), 4, nego(a_primo_activo_remotissima_sunt_corpora)).
solutio(st(i, 115, 1), 5, nego(corpus_non_agit_ad_formam_substantialem_neque_ad_accidentalem)).

st_cite(augustinus_corpora_sunt_acta_et_non_agentia, 'Dicit enim Augustinus quod in rebus invenitur aliquid actum et non agens, sicut sunt corpora', 'For Augustine says (De Civ. Dei v, 9): "There are things that are acted upon, but do not act; such are bodies"').
st_cite(infra_substantiam_corporalem_non_est_substantia_susceptibilis_suae_actionis, 'Sed infra substantiam corporalem non est substantia quae sit susceptibilis suae actionis, quia haec substantia tenet infimum gradum in entibus', 'But there is not substance below the corporeal substance which can be susceptible of the latter''s action; since it belongs to the lowest degree of beings').
st_cite(ergo_substantia_corporalis_non_est_activa, 'omne agens, excepto primo agente, in suo opere indiget subiecto quod sit susceptibile suae actionis ... Ergo substantia corporalis non est activa', 'every agent except the first agent requires in its work a subject susceptible of its action ... Therefore corporeal substance is not active').
st_cite(omnis_substantia_corporalis_concluditur_quantitate, 'omnis substantia corporalis concluditur quantitate', 'every corporeal substance is limited by quantity').
st_cite(quantitas_impedit_substantiam_a_motu_et_actione, 'Sed quantitas impedit substantiam a motu et actione, quia comprehendit eam, et mergitur in ea', 'But quantity hinders substance from movement and action, because it surrounds it and penetrates it').
st_cite(a_primo_activo_remotissima_sunt_corpora, 'Sed a primo activo, quod est simplicissimum, remotissima sunt corpora, quae sunt maxime composita', 'But bodies, being most composite, are most remote from the first active cause, which is most simple').
st_cite(omne_agens_habet_virtutem_agendi_ex_propinquitate_ad_primum_activum, 'omne agens habet virtutem agendi ex propinquitate ad primum activum', 'the power of action in every agent is according to its propinquity to the first active cause').
st_cite(corpus_non_agit_ad_formam_substantialem_neque_ad_accidentalem, 'Sed non ad formam substantialem, quia non invenitur in corporibus principium actionis nisi aliqua qualitas activa, quae est accidens ... Similiter etiam neque ad formam accidentalem, quia accidens non se extendit ultra suum subiectum', 'But it is not a substantial form; for it is not possible to find in a body any principle of action, save an active quality, which is an accident ... Likewise, neither is it an accidental form, for "an accident does not extend beyond its subject"').
st_cite(si_aliquod_corpus_est_agens_aut_agit_ad_formam_substantialem_aut_accidentalem, 'si aliquod corpus est agens, aut agit ad formam substantialem; aut ad formam accidentalem', 'if a body is an agent, the term of its action is either a substantial, or an accidental form').
st_cite(ignis_corporeus_manifestat_se_activum_et_potentem, 'Dionysius, XV cap. Cael. Hier., inter ceteras proprietates corporei ignis, dicit quod ad susceptas materias manifestat sui ipsius magnitudinem activus et potens', 'Dionysius says (Coel. Hier. xv) that among other qualities of corporeal fire, "it shows its greatness in its action and power on that of which it lays hold"').
st_cite(implicitum_ignis_corporeus_est_corpus, '(implicitum:) ignis corporeus est corpus', '(implicit:) corporeal fire is a body').
st_cite(sensibiliter_apparet_aliqua_corpora_esse_activa, 'sensibiliter apparet aliqua corpora esse activa', 'It is apparent to the senses that some bodies are active').
st_cite(haec_forma_ignis_est_causa_huius_ignitionis, 'Sed haec forma ignis quae est in hac materia corporali, est causa huius ignitionis quae est ab hoc corpore in hoc corpus', 'But this form of fire which is in this corporeal matter, is the cause of this ignition which passes from this body to that').
st_cite(unum_corpus_est_infra_alterum, 'Sed tamen unum corpus est infra alterum, inquantum est in potentia ad id quod habet aliud in actu', 'Nevertheless one body is inferior to another, forasmuch as it is in potentiality to that which the other has in act').
st_cite(corpus_componitur_ex_potentia_et_actu_et_ideo_est_agens, 'Corpus autem componitur ex potentia et actu, et ideo est agens et patiens', 'Now a body is composed of potentiality and act; and therefore it is both active and passive').
st_cite(implicitum_ignis_corporeus_concluditur_quantitate, '(implicitum:) ignis corporeus, ut omnis substantia corporalis, concluditur quantitate', '(implicit:) corporeal fire, like every corporeal substance, is limited by quantity').
st_cite(corpus_non_est_id_quod_maxime_distat_a_deo, 'corpus non est id quod maxime distat a Deo, participat enim aliquid de similitudine divini esse, secundum formam quam habet', 'A body is not that which is most distant from God; for it participates something of a likeness to the Divine Being, forasmuch as it has a form').
st_cite(corpus_agit_et_ad_formam_accidentalem_et_ad_formam_substantialem, 'corpus agit et ad formam accidentalem, et ad formam substantialem', 'The term of a body''s action is both an accidental form and a substantial form').

%   ================================================================
%   a.2  Utrum in corporibus sint aliquae seminales rationes.

conclusio(st(i, 115, 2), prop(a, materia_corporalis, having_seminal_virtues)).

%   Obj 1: a ratio implies spiritual being, and in corporeal matter
%   nothing is spiritually.
ratio(st(i, 115, 2), obj(1),
      [ ratio_importat_aliquid_secundum_esse_spirituale - prop(a, having_seminal_virtues, having_something_in_spiritual_being),
        in_materia_corporali_non_est_aliquid_spiritualiter - prop(e, materia_corporalis, having_something_in_spiritual_being) ],
      prop(e, materia_corporalis, having_seminal_virtues)).
%   Obj 2: the demons employ seeds by local movement; but what is
%   employed by local movement are bodies, not rationes.
ratio(st(i, 115, 2), obj(2),
      [ ea_quae_per_motum_localem_adhibentur_sunt_corpora_non_rationes - prop(e, applied_by_local_movement, having_seminal_virtues),
        daemones_adhibent_occultis_motibus_quaedam_semina - prop(a, semen_quod_daemones_adhibent, applied_by_local_movement) ],
      prop(e, semen_quod_daemones_adhibent, having_seminal_virtues)).
%   Obj 3: a seed is an active principle, and there is no active
%   principle in corporeal matter.
ratio(st(i, 115, 2), obj(3),
      [ semen_est_principium_activum - prop(a, having_seminal_virtues, having_an_active_principle),
        in_materia_corporali_non_est_aliquod_principium_activum - prop(e, materia_corporalis, having_an_active_principle) ],
      prop(e, materia_corporalis, having_seminal_virtues)).
%   Obj 4: the causal virtues suffice, and the seminal virtues are other
%   than the causal.
ratio(st(i, 115, 2), obj(4),
      [ seminales_rationes_sunt_aliae_a_causalibus - prop(e, ratio_seminalis, ratio_causalis),
        ergo_inconvenienter_dicitur_quod_seminales_rationes_sunt_in_materia_corporali - if(prop(e, ratio_seminalis, ratio_causalis), prop(e, materia_corporalis, having_seminal_virtues)) ],
      prop(e, materia_corporalis, having_seminal_virtues)).
%   Sed contra: Augustine: hidden seeds lie in the corporeal elements of
%   this world.
ratio(st(i, 115, 2), sed_contra,
      [ occulta_quaedam_semina_in_corporeis_mundi_elementis_latent - prop(a, materia_corporalis, having_seminal_virtues) ],
      prop(a, materia_corporalis, having_seminal_virtues)).
%   Augustine fittingly calls all the active and passive virtues that are
%   the principles of natural generation and movement seminal virtues;
%   and these are in the elements of the world as in universal causes.
ratio(st(i, 115, 2), respondeo,
      [ virtutes_activae_et_passivae_sunt_in_elementis_mundi - prop(a, materia_corporalis, having_the_active_and_passive_principles_of_natural_generation),
        augustinus_omnes_virtutes_activas_et_passivas_seminales_rationes_vocat - prop(a, having_the_active_and_passive_principles_of_natural_generation, having_seminal_virtues) ],
      prop(a, materia_corporalis, having_seminal_virtues)).
%   Ad 2: these virtues are in certain bodily parts; when those are
%   applied by local movement, the demons are said to employ seeds.
ratio(st(i, 115, 2), ad(2),
      [ virtutes_sunt_in_partibus_corporalibus_quae_adhibentur_per_motum_localem - prop(a, semen_quod_daemones_adhibent, having_seminal_virtues),
        daemones_adhibent_occultis_motibus_quaedam_semina - prop(a, semen_quod_daemones_adhibent, applied_by_local_movement) ],
      prop(i, applied_by_local_movement, having_seminal_virtues)).
%   Ad 4: the seminal virtues are also causal virtues.
ratio(st(i, 115, 2), ad(4),
      [ rationes_seminales_sunt_etiam_rationes_causales - prop(a, ratio_seminalis, ratio_causalis) ],
      prop(a, ratio_seminalis, ratio_causalis)).

%   Ad 1: they cannot be called rationes as they are in corporeal
%   matter, but can by comparison with their origin, the ideal rationes.
solutio(st(i, 115, 2), 1, distinguo(ratio_importat_aliquid_secundum_esse_spirituale, sensus(rationes_proprie_dictae), sensus(rationes_per_comparationem_ad_originem))).
solutio(st(i, 115, 2), 2, nego(ea_quae_per_motum_localem_adhibentur_sunt_corpora_non_rationes)).
%   Ad 3: the seed of the male is the active principle; but what the
%   female contributes, the passive principle, can also be called seed.
solutio(st(i, 115, 2), 3, distinguo(semen_est_principium_activum, sensus(de_semine_maris), sensus(de_semine_comprehendente_vires_passivas))).
solutio(st(i, 115, 2), 4, nego(seminales_rationes_sunt_aliae_a_causalibus)).

st_cite(ratio_importat_aliquid_secundum_esse_spirituale, 'Ratio enim importat aliquid secundum esse spirituale', 'For virtue ... implies something of a spiritual order').
st_cite(in_materia_corporali_non_est_aliquid_spiritualiter, 'Sed in materia corporali non est aliquid spiritualiter, sed materialiter tantum', 'But in corporeal matter nothing exists spiritually, but only materially').
st_cite(ea_quae_per_motum_localem_adhibentur_sunt_corpora_non_rationes, 'Sed ea quae per motum localem adhibentur, sunt corpora, non rationes', 'But bodies, not virtues, can be employed with local movement').
st_cite(daemones_adhibent_occultis_motibus_quaedam_semina, 'Augustinus dicit, III de Trin., quod Daemones quaedam opera faciunt adhibendo occultis motibus quaedam semina, quae in elementis cognoscunt', 'Augustine (De Trin. iii, 8,9) says that demons produce certain results by employing with a hidden movement certain seeds, which they know to exist in matter').
st_cite(semen_est_principium_activum, 'semen est principium activum', 'seeds are active principles').
st_cite(in_materia_corporali_non_est_aliquod_principium_activum, 'Sed in materia corporali non est aliquod principium activum, cum materiae non competat agere', 'But there are no active principles in corporeal matter; since ... matter is not competent to act').
st_cite(seminales_rationes_sunt_aliae_a_causalibus, 'Sed seminales rationes sunt aliae a causalibus, quia praeter seminales rationes fiunt miracula, non autem praeter causales', 'But seminal virtues are not causal virtues: for miracles are outside the scope of seminal virtues, but not of causal virtues').
st_cite(ergo_inconvenienter_dicitur_quod_seminales_rationes_sunt_in_materia_corporali, 'in materia corporali dicuntur esse quaedam causales rationes, quae videntur sufficere ad rerum productionem ... Ergo inconvenienter dicitur quod seminales rationes sunt in materia corporali', 'there are said to be certain "causal virtues" ... which seem to suffice for the production of things ... Therefore it is unreasonable to say that there are seminal virtues in corporeal matter').
st_cite(occulta_quaedam_semina_in_corporeis_mundi_elementis_latent, 'omnium rerum quae corporaliter visibiliterque nascuntur, occulta quaedam semina in istis corporeis mundi huius elementis latent', '"Of all the things which are generated in a corporeal and visible fashion, certain seeds lie hidden in the corporeal things of this world"').
st_cite(virtutes_activae_et_passivae_sunt_in_elementis_mundi, 'Secundo vero, sunt in elementis mundi, ubi simul a principio productae sunt, sicut in universalibus causis', 'Secondly, they are in the elements of the world, where they were produced altogether at the beginning, as in "universal causes"').
st_cite(augustinus_omnes_virtutes_activas_et_passivas_seminales_rationes_vocat, 'convenienter Augustinus omnes virtutes activas et passivas quae sunt principia generationum et motuum naturalium, seminales rationes vocat', 'Augustine fittingly gave the name of "seminal virtues" ... to all those active and passive virtues which are the principles of natural generation and movement').
st_cite(virtutes_sunt_in_partibus_corporalibus_quae_adhibentur_per_motum_localem, 'huiusmodi virtutes activae vel passivae sunt in aliquibus partibus corporalibus; quae dum adhibentur per motum localem ad aliquos effectus complendos, dicuntur semina adhiberi per Daemones', 'These active and passive virtues are in certain parts of corporeal things: and when they are employed with local movement for the production of certain results, we speak of the demons as employing seeds').
st_cite(rationes_seminales_sunt_etiam_rationes_causales, 'ipsae rationes seminales sunt etiam rationes causales, sicut et semen est quaedam causa', 'they are also causal virtues, just as seed is a kind of cause').

%   ================================================================
%   a.3  Utrum corpora caelestia sint causa eorum quae hic per inferiora
%        corpora fiunt.

conclusio(st(i, 115, 3), prop(a, heavenly_body, causing_the_movements_of_bodies_here_below)).

%   Obj 1: Damascene: they are not the cause of generation or
%   corruption, but signs.
ratio(st(i, 115, 3), obj(1),
      [ damascenus_corpora_caelestia_non_sunt_causa_eorum_quae_fiunt - prop(e, heavenly_body, causing_the_movements_of_bodies_here_below) ],
      prop(e, heavenly_body, causing_the_movements_of_bodies_here_below)).
%   Obj 2: agent and matter suffice, and here below there are passive
%   matter and contrary agents.
ratio(st(i, 115, 3), obj(2),
      [ in_istis_inferioribus_invenitur_materia_patiens_et_contraria_agentia - prop(a, corpus_inferius, having_both_passive_matter_and_contrary_agents),
        ergo_non_est_necessarium_causalitatem_caelestibus_corporibus_attribuere - if(prop(a, corpus_inferius, having_both_passive_matter_and_contrary_agents), prop(e, heavenly_body, causing_the_movements_of_bodies_here_below)) ],
      prop(e, heavenly_body, causing_the_movements_of_bodies_here_below)).
%   Obj 3: the agent produces its like, and the qualities by which things
%   here below are altered are not in the heavenly bodies.
ratio(st(i, 115, 3), obj(3),
      [ agens_agit_sibi_simile - prop(a, causing_the_movements_of_bodies_here_below, having_the_qualities_by_which_things_here_below_are_altered),
        qualitates_non_inveniuntur_in_corporibus_caelestibus - prop(e, heavenly_body, having_the_qualities_by_which_things_here_below_are_altered) ],
      prop(e, heavenly_body, causing_the_movements_of_bodies_here_below)).
%   Obj 4: nothing is more corporeal than sex, and sex is not caused by
%   the heavenly bodies, as twins show.
ratio(st(i, 115, 3), obj(4),
      [ nihil_est_magis_corporeum_quam_corporis_sexus - prop(a, causing_the_movements_of_bodies_here_below, causing_the_sex_of_the_body),
        corporis_sexus_non_causatur_ex_corporibus_caelestibus - prop(e, heavenly_body, causing_the_sex_of_the_body) ],
      prop(e, heavenly_body, causing_the_movements_of_bodies_here_below)).
%   Sed contra: Augustine: grosser and lower bodies are ruled in order by
%   the subtler and more powerful.
ratio(st(i, 115, 3), sed_contra,
      [ corpora_crassiora_per_subtiliora_reguntur - prop(a, heavenly_body, causing_the_movements_of_bodies_here_below) ],
      prop(a, heavenly_body, causing_the_movements_of_bodies_here_below)).
%   All movement proceeds from the immovable, and the more immovable a
%   thing is, the more it causes the more movable; the heavenly bodies
%   are the most immovable of bodies, moved only locally.
ratio(st(i, 115, 3), respondeo,
      [ corpora_caelestia_sunt_inter_alia_corpora_magis_immobilia - prop(a, heavenly_body, most_immovable_of_bodies),
        quanto_aliqua_sunt_immobiliora_tanto_sunt_magis_causa_mobilium - prop(a, most_immovable_of_bodies, causing_the_movements_of_bodies_here_below) ],
      prop(a, heavenly_body, causing_the_movements_of_bodies_here_below)).
%   Ad 2: the active qualities of the elements are only material
%   dispositions to the substantial forms, and matter does not suffice
%   to act.
ratio(st(i, 115, 3), ad(2),
      [ huiusmodi_accidentia_se_habent_sicut_materiales_dispositiones - prop(a, qualitas_activa_elementorum, dispositio_materialis),
        materia_non_sufficit_ad_agendum - prop(a, dispositio_materialis, insufficient_of_itself_to_act) ],
      prop(a, qualitas_activa_elementorum, insufficient_of_itself_to_act)).

%   Ad 1: Damascene denies that they are the first cause.
solutio(st(i, 115, 3), 1, distinguo(damascenus_corpora_caelestia_non_sunt_causa_eorum_quae_fiunt, sensus(ut_prima_causa), sensus(ut_causa_mota_a_primo))).
solutio(st(i, 115, 3), 2, nego(ergo_non_est_necessarium_causalitatem_caelestibus_corporibus_attribuere)).
%   Ad 3: they are not like the bodies here below by likeness of species,
%   but contain by their universal power whatever is generated in them.
solutio(st(i, 115, 3), 3, distinguo(agens_agit_sibi_simile, sensus(similitudine_speciei), sensus(virtute_universali))).
%   Ad 4: their action is received according to the disposition of
%   matter, which is not always wholly disposed to the male sex.
solutio(st(i, 115, 3), 4, distinguo(corporis_sexus_non_causatur_ex_corporibus_caelestibus, sensus(absque_dispositione_materiae), sensus(secundum_diversam_materiae_dispositionem))).

st_cite(damascenus_corpora_caelestia_non_sunt_causa_eorum_quae_fiunt, 'Dicit enim Damascenus, nos autem dicimus quoniam ipsa, scilicet corpora caelestia, non sunt causa alicuius eorum quae fiunt, neque corruptionis eorum quae corrumpuntur', 'For Damascene says (De Fide Orth. ii, 7): "We say that they"—namely, the heavenly bodies—"are not the cause of generation or corruption"').
st_cite(in_istis_inferioribus_invenitur_materia_patiens_et_contraria_agentia, 'Sed in istis inferioribus invenitur materia patiens, inveniuntur etiam contraria agentia, scilicet calidum et frigidum et huiusmodi', 'But in things here below there is passive matter; and there are contrary agents—heat and cold, and the like').
st_cite(ergo_non_est_necessarium_causalitatem_caelestibus_corporibus_attribuere, 'ad faciendum aliquid, sufficit agens et materia ... Ergo non est necessarium, ad causandum ea quae hic inferius fiunt, causalitatem caelestibus corporibus attribuere', 'for the production of anything, an agent and matter suffice ... Therefore for the production of things here below, there is no need to ascribe causality to the heavenly bodies').
st_cite(agens_agit_sibi_simile, 'agens agit sibi simile', 'the agent produces its like').
st_cite(qualitates_non_inveniuntur_in_corporibus_caelestibus, 'omnia quae fiunt hic inferius, fiunt per hoc quod calefiunt et frigidantur, et humectantur et desiccantur, et aliis huiusmodi qualitatibus alterantur, quae non inveniuntur in corporibus caelestibus', 'everything which is produced here below is produced through the action of heat and cold, moisture and dryness, and other such qualities, which do not exist in heavenly bodies').
st_cite(nihil_est_magis_corporeum_quam_corporis_sexus, 'sicut Augustinus dicit V de Civ. Dei, nihil est magis corporeum quam corporis sexus', 'Augustine says (De Civ. Dei v, 6): "Nothing is more corporeal than sex"').
st_cite(corporis_sexus_non_causatur_ex_corporibus_caelestibus, 'Sed corporis sexus non causatur ex corporibus caelestibus, cuius signum esse videtur, quod duorum geminorum sub una constellatione natorum, unus est masculus et alter est femina', 'But sex is not caused by the heavenly bodies: a sign of this is that of twins born under the same constellation, one may be male, the other female').
st_cite(corpora_crassiora_per_subtiliora_reguntur, 'Augustinus dicit, III de Trin., quod corpora crassiora et inferiora per subtiliora et potentiora quodam ordine reguntur', 'Augustine says (De Trin. iii, 4): "Bodies of a grosser and inferior nature are ruled in a certain order by those of a more subtle and powerful nature"').
st_cite(corpora_caelestia_sunt_inter_alia_corpora_magis_immobilia, 'Corpora autem caelestia sunt inter alia corpora magis immobilia, non enim moventur nisi motu locali', 'Now the heavenly bodies are of all bodies the most immovable, for they are not moved save locally').
st_cite(quanto_aliqua_sunt_immobiliora_tanto_sunt_magis_causa_mobilium, 'Et ideo quanto aliqua sunt immobiliora, tanto sunt magis causa eorum quae sunt magis mobilia', 'Therefore the more immovable certain things are, the more are they the cause of those things which are most movable').
st_cite(huiusmodi_accidentia_se_habent_sicut_materiales_dispositiones, 'huiusmodi accidentia se habent sicut materiales dispositiones ad formas substantiales naturalium corporum', 'those accidents are merely material dispositions in regard to the substantial forms of natural bodies').
st_cite(materia_non_sufficit_ad_agendum, 'Materia autem non sufficit ad agendum', 'Now matter is not of itself sufficient to act').

%   ================================================================
%   a.4  Utrum corpora caelestia sint causa humanorum actuum.

conclusio(st(i, 115, 4), prop(e, heavenly_body, causing_human_actions)).

%   Obj 1: they act as instruments of the spiritual substances that move
%   them, which are above our souls.
ratio(st(i, 115, 4), obj(1),
      [ corpora_caelestia_agunt_in_virtute_substantiarum_spiritualium - prop(a, heavenly_body, instrument_of_spiritual_substances_superior_to_our_souls),
        ergo_possunt_imprimere_in_animas_nostras_et_causare_actus_humanos - if(prop(a, heavenly_body, instrument_of_spiritual_substances_superior_to_our_souls), prop(a, heavenly_body, causing_human_actions)) ],
      prop(a, heavenly_body, causing_human_actions)).
%   Obj 2: every multiform is reduced to a uniform principle, and human
%   actions are multiform.
ratio(st(i, 115, 4), obj(2),
      [ actus_humani_sunt_varii_et_multiformes - prop(a, actus_humanus, multiform),
        ergo_reducuntur_in_uniformes_motus_caelestium_corporum - if(prop(a, actus_humanus, multiform), prop(a, heavenly_body, causing_human_actions)) ],
      prop(a, heavenly_body, causing_human_actions)).
%   Obj 3: astrologers often foretell the truth about wars and other
%   human actions.
ratio(st(i, 115, 4), obj(3),
      [ astrologi_frequenter_vera_annuntiant - prop(a, astrologus, often_foretelling_the_truth_about_human_actions),
        sunt_ergo_corpora_caelestia_humanorum_actuum_causa - if(prop(a, astrologus, often_foretelling_the_truth_about_human_actions), prop(a, heavenly_body, causing_human_actions)) ],
      prop(a, heavenly_body, causing_human_actions)).
%   Sed contra: Damascene.
ratio(st(i, 115, 4), sed_contra,
      [ damascenus_corpora_caelestia_humanorum_actuum_nequaquam_sunt_causa - prop(e, heavenly_body, causing_human_actions) ],
      prop(e, heavenly_body, causing_human_actions)).
%   The will is the proximate cause of human actions; the heavenly bodies
%   act directly only on bodies and on the powers that are acts of bodily
%   organs, and intellect and will are not such acts.
ratio(st(i, 115, 4), respondeo(1),
      [ voluntas_est_proxima_causa_humanorum_actuum - prop(a, causing_human_actions, acting_directly_on_the_will),
        intellectus_et_voluntas_non_sunt_actus_organorum_corporeorum - prop(e, heavenly_body, acting_directly_on_the_will) ],
      prop(e, heavenly_body, causing_human_actions)).
%   Indirectly and accidentally their impressions can reach the intellect
%   and the will, through the lower powers.
ratio(st(i, 115, 4), respondeo(2),
      [ indirecte_impressiones_corporum_caelestium_ad_intellectum_et_voluntatem_pertingunt - prop(a, heavenly_body, reaching_the_intellect_and_will_indirectly) ],
      prop(a, heavenly_body, reaching_the_intellect_and_will_indirectly)).
%   Ad 1: the spiritual substances that move the heavens act on bodies
%   through them, but on the human intellect immediately, by enlightening
%   it; and they cannot change the will.
ratio(st(i, 115, 4), ad(1),
      [ substantiae_moventes_caelos_agunt_in_intellectum_immediate_illuminando - prop(a, substantia_movens_caelestia_corpora, acting_on_the_human_intellect_immediately) ],
      prop(a, substantia_movens_caelestia_corpora, acting_on_the_human_intellect_immediately)).
%   Ad 2: the multiform actions of intellect and will are reduced to the
%   uniform principle that is the divine intellect and will.
ratio(st(i, 115, 4), ad(2),
      [ multiformitas_actuum_reducitur_in_intellectum_et_voluntatem_divinam - prop(a, actus_humanus, reduced_to_the_divine_intellect_and_will) ],
      prop(a, actus_humanus, reduced_to_the_divine_intellect_and_will)).
%   Ad 3: most men follow their passions, with which the heavens can
%   cooperate; but nothing prevents a man from resisting them by free
%   will.
ratio(st(i, 115, 4), ad(3),
      [ nihil_prohibet_hominem_per_liberum_arbitrium_passionibus_resistere - prop(a, man, able_to_resist_his_passions_by_free_will) ],
      prop(a, man, able_to_resist_his_passions_by_free_will)).

solutio(st(i, 115, 4), 1, nego(ergo_possunt_imprimere_in_animas_nostras_et_causare_actus_humanos)).
solutio(st(i, 115, 4), 2, nego(ergo_reducuntur_in_uniformes_motus_caelestium_corporum)).
solutio(st(i, 115, 4), 3, nego(sunt_ergo_corpora_caelestia_humanorum_actuum_causa)).

st_cite(corpora_caelestia_agunt_in_virtute_substantiarum_spiritualium, 'Corpora enim caelestia, cum moveantur a spiritualibus substantiis, sicut supra dictum est, agunt in virtute earum quasi instrumenta. Sed illae substantiae spirituales sunt superiores animabus nostris', 'For since the heavenly bodies are moved by spiritual substances, as stated above ..., they act by virtue thereof as their instruments. But those spiritual substances are superior to our souls').
st_cite(ergo_possunt_imprimere_in_animas_nostras_et_causare_actus_humanos, 'Ergo videtur quod possint imprimere in animas nostras, et sic causare actus humanos', 'Therefore it seems that they can cause impressions on our souls, and thereby cause human actions').
st_cite(actus_humani_sunt_varii_et_multiformes, 'Sed actus humani sunt varii et multiformes', 'But human actions are various and multiform').
st_cite(ergo_reducuntur_in_uniformes_motus_caelestium_corporum, 'omne multiforme reducitur in aliquod uniforme principium ... Ergo videtur quod reducantur in uniformes motus caelestium corporum, sicut in sua principia', 'every multiform is reducible to a uniform principle ... Therefore it seems that they are reducible to the uniform movements of heavenly bodies, as to their principles').
st_cite(astrologi_frequenter_vera_annuntiant, 'astrologi frequenter vera annuntiant de eventibus bellorum, et aliis humanis actibus, quorum principia sunt intellectus et voluntas', 'astrologers often foretell the truth concerning the outcome of wars, and other human actions, of which the intellect and will are the principles').
st_cite(sunt_ergo_corpora_caelestia_humanorum_actuum_causa, 'Quod facere non possent secundum caelestia corpora, nisi essent humanorum actuum causa. Sunt ergo corpora caelestia humanorum actuum causa', 'But they could not do this by means of the heavenly bodies, unless these were the cause of human actions. Therefore the heavenly bodies are the cause of human actions').
st_cite(damascenus_corpora_caelestia_humanorum_actuum_nequaquam_sunt_causa, 'Damascenus dicit, quod corpora caelestia humanorum actuum nequaquam sunt causa', 'Damascene says (De Fide Orth. ii, 7) that "the heavenly bodies are by no means the cause of human actions"').
st_cite(voluntas_est_proxima_causa_humanorum_actuum, 'voluntatem, quae est proxima causa humanorum actuum', 'the will, which is the proximate cause of human actions').
st_cite(intellectus_et_voluntas_non_sunt_actus_organorum_corporeorum, 'corpora caelestia in corpora quidem imprimunt directe et per se ... Quia ergo constat intellectum et voluntatem non esse actus organorum corporeorum, impossibile est quod corpora caelestia sint causa humanorum actuum', 'The heavenly bodies can directly and of themselves act on bodies ... Since, therefore, it is manifest that intellect and will are not acts of corporeal organs, it is impossible that heavenly bodies be the cause of human actions').
st_cite(indirecte_impressiones_corporum_caelestium_ad_intellectum_et_voluntatem_pertingunt, 'indirecte et per accidens impressiones corporum caelestium ad intellectum et voluntatem pertingere possunt; inquantum scilicet tam intellectus quam voluntas aliquo modo ab inferioribus viribus accipiunt', 'indirectly and accidentally, the impressions of heavenly bodies can reach the intellect and will, forasmuch, namely, as both intellect and will receive something from the inferior powers').
st_cite(substantiae_moventes_caelos_agunt_in_intellectum_immediate_illuminando, 'spirituales substantiae quae caelestia corpora movent, in corporalia quidem agunt mediantibus caelestibus corporibus, sed in intellectum humanum agunt immediate illuminando', 'The spiritual substances, that move the heavenly bodies, do indeed act on corporeal things by means of the heavenly bodies; but they act immediately on the human intellect by enlightening it').
st_cite(multiformitas_actuum_reducitur_in_intellectum_et_voluntatem_divinam, 'multiformitas actuum qui sunt ab intellectu et voluntate, reducitur in principium uniforme quod est intellectus et voluntas divina', 'the multiformity of actions proceeding from the intellect and the will is reduced to a uniform principle which is the Divine intellect and will').
st_cite(nihil_prohibet_hominem_per_liberum_arbitrium_passionibus_resistere, 'nihil prohibet aliquem hominem per liberum arbitrium passionibus resistere', 'nothing prevents man resisting his passions by his free-will').

%   ================================================================
%   a.5  Utrum eorum actionibus Daemones subdantur.

conclusio(st(i, 115, 5), prop(e, demon, subject_to_the_action_of_heavenly_bodies)).

%   Obj 1: demons harass men according to the phases of the moon.
ratio(st(i, 115, 5), obj(1),
      [ daemones_secundum_augmenta_lunae_homines_vexant - prop(a, demon, harassing_men_according_to_the_phases_of_the_moon),
        quod_non_esset_nisi_corporibus_caelestibus_subiacerent - if(prop(a, demon, harassing_men_according_to_the_phases_of_the_moon), prop(a, demon, subject_to_the_action_of_heavenly_bodies)) ],
      prop(a, demon, subject_to_the_action_of_heavenly_bodies)).
%   Obj 2: necromancers observe certain constellations to invoke them.
ratio(st(i, 115, 5), obj(2),
      [ necromantici_observant_constellationes_ad_invocandos_daemones - prop(a, demon, invoked_under_certain_constellations),
        non_invocarentur_per_corpora_caelestia_si_non_eis_subiacerent - if(prop(a, demon, invoked_under_certain_constellations), prop(a, demon, subject_to_the_action_of_heavenly_bodies)) ],
      prop(a, demon, subject_to_the_action_of_heavenly_bodies)).
%   Obj 3: the demons are confined by herbs, stones and the like; much
%   more then are they subject to the more powerful heavenly bodies.
ratio(st(i, 115, 5), obj(3),
      [ quibusdam_inferioribus_corporibus_daemones_arcentur - prop(a, demon, confined_by_certain_inferior_bodies),
        ergo_multo_magis_daemones_subduntur_actioni_caelestium_corporum - if(prop(a, demon, confined_by_certain_inferior_bodies), prop(a, demon, subject_to_the_action_of_heavenly_bodies)) ],
      prop(a, demon, subject_to_the_action_of_heavenly_bodies)).
%   Sed contra: the demons are above the heavenly bodies in the order of
%   nature, and the agent is above the patient.
ratio(st(i, 115, 5), sed_contra,
      [ agens_est_superius_patiente - prop(a, subject_to_the_action_of_heavenly_bodies, inferior_to_heavenly_bodies),
        daemones_sunt_superiores_ordine_naturae_quam_corpora_caelestia - prop(e, demon, inferior_to_heavenly_bodies) ],
      prop(e, demon, subject_to_the_action_of_heavenly_bodies)).
%   The demons are intellectual substances not united to bodies, and so
%   are subject to the heavenly bodies neither essentially nor
%   accidentally (the reason of a.4 that the intellect and will are not
%   acts of bodily organs, applied to them).
ratio(st(i, 115, 5), respondeo,
      [ implicitum_substantia_intellectualis_non_unita_non_subditur_corporibus_caelestibus - prop(e, substantia_intellectualis_non_unita, subject_to_the_action_of_heavenly_bodies),
        daemones_sunt_substantiae_intellectuales_corporibus_non_unitae - prop(a, demon, substantia_intellectualis_non_unita) ],
      prop(e, demon, subject_to_the_action_of_heavenly_bodies)).
%   Ad 1: they do so to defame God's creature, the moon, and because they
%   work through natural forces and so consider the aptitude of bodies.
ratio(st(i, 115, 5), ad(1),
      [ daemones_in_suis_operibus_considerant_corporum_aptitudines - prop(a, demon, considering_the_aptitude_of_bodies_for_the_intended_effects) ],
      prop(a, demon, considering_the_aptitude_of_bodies_for_the_intended_effects)).
%   Ad 2: they come to lead men into the error of thinking there is some
%   divinity in the stars.
ratio(st(i, 115, 5), ad(2),
      [ daemones_veniunt_ut_homines_in_errorem_inducant - prop(a, demon, coming_when_summoned_to_lead_men_into_error) ],
      prop(a, demon, coming_when_summoned_to_lead_men_into_error)).
%   Ad 3: they are enticed by these things not as animals by food, but as
%   spirits by signs.
ratio(st(i, 115, 5), ad(3),
      [ daemones_alliciuntur_non_ut_animalia_cibis_sed_ut_spiritus_signis - prop(a, demon, enticed_as_a_spirit_by_signs) ],
      prop(a, demon, enticed_as_a_spirit_by_signs)).

solutio(st(i, 115, 5), 1, nego(quod_non_esset_nisi_corporibus_caelestibus_subiacerent)).
solutio(st(i, 115, 5), 2, nego(non_invocarentur_per_corpora_caelestia_si_non_eis_subiacerent)).
solutio(st(i, 115, 5), 3, nego(ergo_multo_magis_daemones_subduntur_actioni_caelestium_corporum)).

st_cite(daemones_secundum_augmenta_lunae_homines_vexant, 'Daemones enim secundum certa augmenta lunae aliquos homines vexant, qui et propter hoc lunatici dicuntur', 'For the demons, according to certain phases of the moon, can harass men, who on that account are called lunatics').
st_cite(quod_non_esset_nisi_corporibus_caelestibus_subiacerent, 'Sed hoc non esset, nisi corporibus caelestibus subiacerent. Ergo Daemones subiacent actionibus caelestium corporum', 'But this would not be if they were not subject to the heavenly bodies. Therefore the demons are subject to them').
st_cite(necromantici_observant_constellationes_ad_invocandos_daemones, 'necromantici observant certas constellationes ad invocandos Daemones', 'necromancers observe certain constellations in order to invoke the demons').
st_cite(non_invocarentur_per_corpora_caelestia_si_non_eis_subiacerent, 'Non autem per corpora caelestia invocarentur, si non eis subiacerent', 'But these would not be invoked through the heavenly bodies unless they were subject to them').
st_cite(quibusdam_inferioribus_corporibus_daemones_arcentur, 'Sed quibusdam inferioribus corporibus Daemones arcentur, scilicet herbis et lapidibus et animantibus', 'But the demons are confined to certain inferior bodies, namely, "herbs, stones, animals"').
st_cite(ergo_multo_magis_daemones_subduntur_actioni_caelestium_corporum, 'corpora caelestia virtuosiora sunt quam corpora inferiora ... Ergo multo magis Daemones subduntur actioni caelestium corporum', 'heavenly bodies are more powerful than inferior bodies ... Much more therefore are the demons subject to the action of heavenly bodies').
st_cite(agens_est_superius_patiente, 'Agens autem est superius patiente, ut Augustinus dicit XII super Gen. ad Litt.', 'But the "agent is superior to the patient," as Augustine says (Gen. ad lit. xii, 16)').
st_cite(daemones_sunt_superiores_ordine_naturae_quam_corpora_caelestia, 'Daemones sunt superiores ordine naturae quam corpora caelestia', 'The demons are superior in the order of nature, to the heavenly bodies').
st_cite(implicitum_substantia_intellectualis_non_unita_non_subditur_corporibus_caelestibus, '(implicitum:) nulla substantia intellectualis corporibus non unita subditur actioni caelestium corporum', '(implicit:) no intellectual substance not united to a body is subject to the action of heavenly bodies').
st_cite(daemones_sunt_substantiae_intellectuales_corporibus_non_unitae, 'dicimus enim Daemones esse substantias intellectuales corporibus non unitas', 'for we hold that demons are spiritual substances not united to bodies').
st_cite(daemones_in_suis_operibus_considerant_corporum_aptitudines, 'cum non possint operari nisi mediantibus naturalibus virtutibus, ut supra dictum est; in suis operibus considerant corporum aptitudines ad effectus intentos', 'as they are unable to effect anything save by means of the natural forces, as stated above ... they take into account the aptitude of bodies for the intended result').
st_cite(daemones_veniunt_ut_homines_in_errorem_inducant, 'Primo quidem, ut homines in hunc errorem inducant, quod credant aliquod numen esse in stellis', 'Firstly, in order to lead man into the error of believing that there is some Divine power in the stars').
st_cite(daemones_alliciuntur_non_ut_animalia_cibis_sed_ut_spiritus_signis, 'Daemones alliciuntur per varia genera lapidum, herbarum, lignorum, animalium, carminum, rituum, non ut animalia cibis, sed ut spiritus signis', 'the "demons are enticed through various kinds of stones, herbs, trees, animals, songs, rites, not as an animal is enticed by food, but as a spirit by signs"').

%   ================================================================
%   a.6  Utrum caelestia corpora imponant necessitatem his quae eorum
%        actionibus subduntur.

conclusio(st(i, 115, 6), prop(o, effectus_corporis_caelestis, resulting_of_necessity)).

%   Obj 1: given a sufficient cause, the effect follows of necessity; and
%   the heavenly bodies, necessary beings, are sufficient causes.
ratio(st(i, 115, 6), obj(1),
      [ corpora_caelestia_sunt_sufficiens_causa_suorum_effectuum - prop(a, effectus_corporis_caelestis, effectus_causae_sufficientis),
        causa_sufficienti_posita_necesse_est_effectum_poni - prop(a, effectus_causae_sufficientis, resulting_of_necessity) ],
      prop(a, effectus_corporis_caelestis, resulting_of_necessity)).
%   Obj 2: the effect follows of necessity when the agent can subject the
%   matter to itself entirely; and all lower matter is subject to the
%   heavenly power.
ratio(st(i, 115, 6), obj(2),
      [ tota_materia_inferiorum_corporum_subiicitur_virtuti_caelestium_corporum - prop(a, effectus_corporis_caelestis, effectus_agentis_materiam_totaliter_subiicientis),
        effectus_agentis_ex_necessitate_sequitur_quando_possit_sibi_subiicere_totaliter_materiam - prop(a, effectus_agentis_materiam_totaliter_subiicientis, resulting_of_necessity) ],
      prop(a, effectus_corporis_caelestis, resulting_of_necessity)).
%   Obj 3: any hindering cause is reducible to a heavenly principle,
%   which is necessary; so the hindrance too is necessary.
ratio(st(i, 115, 6), obj(3),
      [ quamlibet_causam_impedientem_necesse_est_reduci_in_aliquod_caeleste_principium - prop(a, causa_impediens_effectum_caelestem, reducible_to_a_necessary_heavenly_principle),
        et_sic_omnia_quae_hic_contingunt_ex_necessitate_eveniunt - if(prop(a, causa_impediens_effectum_caelestem, reducible_to_a_necessary_heavenly_principle), prop(a, effectus_corporis_caelestis, resulting_of_necessity)) ],
      prop(a, effectus_corporis_caelestis, resulting_of_necessity)).
%   Sed contra: the Philosopher: many of the signs observed in bodies,
%   as of rain and wind, are not fulfilled.
ratio(st(i, 115, 6), sed_contra,
      [ inconveniens_non_est_multa_signa_caelestia_non_evenire - prop(o, effectus_corporis_caelestis, resulting_of_necessity) ],
      prop(o, effectus_corporis_caelestis, resulting_of_necessity)).
%   What follows from the accidental clash of a hindering cause with a
%   cause ordered to its effect in the majority of cases is not reduced
%   to a pre-existing cause from which it follows of necessity.
ratio(st(i, 115, 6), respondeo(1),
      [ id_quod_ex_concursu_per_accidens_sequitur_non_sequitur_ex_necessitate - prop(e, effectus_caelestis_cum_causa_impediente_concurrens, resulting_of_necessity),
        implicitum_effectus_caelestis_cum_causa_impediente_est_effectus_caelestis - prop(a, effectus_caelestis_cum_causa_impediente_concurrens, effectus_corporis_caelestis) ],
      prop(o, effectus_corporis_caelestis, resulting_of_necessity)).
%   Nothing prevents the effect of the heavenly bodies from being
%   hindered by the action of the will.
ratio(st(i, 115, 6), respondeo(2),
      [ nihil_prohibet_per_voluntariam_actionem_impediri_effectum_caelestium_corporum - prop(i, effectus_corporis_caelestis, able_to_be_hindered_by_voluntary_action) ],
      prop(i, effectus_corporis_caelestis, able_to_be_hindered_by_voluntary_action)).
%   Ad 1: the heavenly bodies cause effects here below through particular
%   lower causes that can fail in the minority of cases.
ratio(st(i, 115, 6), ad(1),
      [ corpora_caelestia_sunt_causa_mediantibus_causis_quae_deficere_possunt - prop(e, effectus_caelestis_mediante_causa_deficiente, effectus_causae_sufficientis),
        implicitum_effectus_caelestis_mediante_causa_deficiente_est_effectus_caelestis - prop(a, effectus_caelestis_mediante_causa_deficiente, effectus_corporis_caelestis) ],
      prop(o, effectus_corporis_caelestis, effectus_causae_sufficientis)).
%   Ad 2: the power of a heavenly body is not infinite and needs a
%   determinate disposition of matter; grossness of matter and the like
%   can hinder its effect.
ratio(st(i, 115, 6), ad(2),
      [ grossities_materiae_impedire_potest_effectum_corporis_caelestis - prop(e, effectus_caelestis_in_materia_indisposita, effectus_agentis_materiam_totaliter_subiicientis),
        implicitum_effectus_caelestis_in_materia_indisposita_est_effectus_caelestis - prop(a, effectus_caelestis_in_materia_indisposita, effectus_corporis_caelestis) ],
      prop(o, effectus_corporis_caelestis, effectus_agentis_materiam_totaliter_subiicientis)).
%   Ad 3: the clash of the two causes, being accidental, is not reduced
%   to a heavenly cause.
ratio(st(i, 115, 6), ad(3),
      [ concursus_duarum_causarum_non_reducitur_in_causam_caelestem - prop(e, concursus_duarum_causarum, reduced_to_a_heavenly_cause) ],
      prop(e, concursus_duarum_causarum, reduced_to_a_heavenly_cause)).

%   Ad 1: the minor is denied: a heavenly body is not by itself a
%   sufficient cause of effects that come about through failing causes.
solutio(st(i, 115, 6), 1, nego(corpora_caelestia_sunt_sufficiens_causa_suorum_effectuum)).
solutio(st(i, 115, 6), 2, nego(tota_materia_inferiorum_corporum_subiicitur_virtuti_caelestium_corporum)).
%   Ad 3: St Thomas grants that the hindering cause is reducible to a
%   heavenly body, and denies that the effect then follows of necessity.
solutio(st(i, 115, 6), 3, nego(et_sic_omnia_quae_hic_contingunt_ex_necessitate_eveniunt)).

st_cite(corpora_caelestia_sunt_sufficiens_causa_suorum_effectuum, 'Sed corpora caelestia sunt sufficiens causa suorum effectuum', 'But heavenly bodies are a sufficient cause of their effects').
st_cite(causa_sufficienti_posita_necesse_est_effectum_poni, 'Causa enim sufficienti posita, necesse est effectum poni', 'For given a sufficient cause, the effect follows of necessity').
st_cite(tota_materia_inferiorum_corporum_subiicitur_virtuti_caelestium_corporum, 'Sed tota materia inferiorum corporum subiicitur virtuti caelestium corporum, tanquam excellentiori', 'But the entire matter of inferior bodies is subject to the power of heavenly bodies, since this is a higher power than theirs').
st_cite(effectus_agentis_ex_necessitate_sequitur_quando_possit_sibi_subiicere_totaliter_materiam, 'effectus agentis ex necessitate sequitur in materia, quando virtus agentis tanta fuerit quod possit sibi subiicere totaliter materiam', 'an agent''s effect results of necessity in matter, when the power of the agent is such that it can subject the matter to itself entirely').
st_cite(quamlibet_causam_impedientem_necesse_est_reduci_in_aliquod_caeleste_principium, 'Sed quamlibet causam corpoream quae impedire posset effectum caelestis corporis, necesse est reduci in aliquod caeleste principium', 'But any corporeal cause, that might possibly hinder the effect of a heavenly body, must of necessity be reducible to some heavenly principle').
st_cite(et_sic_omnia_quae_hic_contingunt_ex_necessitate_eveniunt, 'Ergo, cum et illud caeleste principium sit necessarium, sequitur quod necesse sit impediri effectum alterius corporis caelestis. Et sic omnia quae hic contingunt, ex necessitate eveniunt', 'Therefore, since also that heavenly principle is necessary, it follows that the effect of the heavenly body is necessarily hindered. Consequently it would follow that all that takes place here below happens of necessity').
st_cite(inconveniens_non_est_multa_signa_caelestia_non_evenire, 'neque eorum quae in corporibus sunt signorum caelestium, velut aquarum et ventorum, inconveniens est multa non evenire', '"It is not incongruous that many of the signs observed in bodies, of occurrences in the heavens, such as rain and wind, should not be fulfilled"').
st_cite(id_quod_ex_concursu_per_accidens_sequitur_non_sequitur_ex_necessitate, 'id quod ex tali concursu sequitur, non reducitur in aliquam causam praeexistentem, ex qua ex necessitate sequatur', 'what results from this clashing of causes is not to be reduced to a further pre-existing cause, from which it follows of necessity').
st_cite(implicitum_effectus_caelestis_cum_causa_impediente_est_effectus_caelestis, '(implicitum:) effectus corporis caelestis cui causa impediens per accidens concurrit est effectus corporis caelestis', '(implicit:) an effect of a heavenly body with which a hindering cause clashes by accident is an effect of a heavenly body').
st_cite(nihil_prohibet_per_voluntariam_actionem_impediri_effectum_caelestium_corporum, 'nihil prohibet per voluntariam actionem impediri effectum caelestium corporum, non solum in ipso homine, sed etiam in aliis rebus ad quas hominum operatio se extendit', 'there is nothing to prevent the effect of heavenly bodies being hindered by the action of the will, not only in man himself, but also in other things to which human action extends').
st_cite(corpora_caelestia_sunt_causa_mediantibus_causis_quae_deficere_possunt, 'corpora caelestia sunt causa inferiorum effectuum mediantibus causis particularibus inferioribus, quae deficere possunt in minori parte', 'The heavenly bodies are causes of effects that take place here below, through the means of particular inferior causes, which can fail in their effects in the minority of cases').
st_cite(implicitum_effectus_caelestis_mediante_causa_deficiente_est_effectus_caelestis, '(implicitum:) effectus corporis caelestis mediante causa particulari quae deficere potest est effectus corporis caelestis', '(implicit:) an effect of a heavenly body through a particular cause that can fail is an effect of a heavenly body').
st_cite(grossities_materiae_impedire_potest_effectum_corporis_caelestis, 'virtus corporis caelestis non est infinita. Unde requirit determinatam dispositionem in materia ad inducendum suum effectum ... ita et grossities materiae, vel frigiditas aut caliditas, aut alia huiusmodi dispositio, impedire potest effectum corporis caelestis', 'The power of a heavenly body is not infinite. Wherefore it requires a determinate disposition in matter ... in order to produce its effect ... so the grossness of matter, its low or high temperature or other such disposition, can hinder the effect of a heavenly body').
st_cite(implicitum_effectus_caelestis_in_materia_indisposita_est_effectus_caelestis, '(implicitum:) effectus corporis caelestis in materia non disposita est effectus corporis caelestis', '(implicit:) an effect of a heavenly body in matter not disposed is an effect of a heavenly body').
st_cite(concursus_duarum_causarum_non_reducitur_in_causam_caelestem, 'concursus duarum causarum, cum sit per accidens, non reducitur in causam caelestem', 'the clashing of two causes, being accidental, is not reduced to the causality of a heavenly body').
