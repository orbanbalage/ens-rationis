/*  summa/prima_pars/q110.pl -- I q.110, how angels act on bodies.

    De praesidentia Angelorum super creaturam corporalem: the corporeal
    creature is governed by the angels (a.1); matter does not obey them
    at will, since they cannot give it form immediately (a.2); they can
    move bodies locally by their own power (a.3); they cannot work
    miracles, which God alone works (a.4).  Texts are in
    summa/data/prima_pars/q110.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum creatura corporalis administretur per Angelos.

conclusio(st(i, 110, 1), prop(a, creatura_corporalis, governed_by_the_angels)).

%   Obj 1: what has a determinate mode of acting needs no governor, and
%   bodies have actions determined by their natures.
ratio(st(i, 110, 1), obj(1),
      [ res_quae_habent_determinatum_modum_operandi_non_indigent_gubernari - prop(a, governed_by_the_angels, lacking_a_determinate_mode_of_acting),
        res_corporales_habent_determinatas_actiones_ex_naturis_sibi_divinitus_datis - prop(e, creatura_corporalis, lacking_a_determinate_mode_of_acting) ],
      prop(e, creatura_corporalis, governed_by_the_angels)).
%   Obj 2: lower bodies are governed by the higher, so they need not be
%   governed by angels.
ratio(st(i, 110, 1), obj(2),
      [ implicitum_quae_per_corpora_superiora_gubernantur_non_indigent_gubernari_per_angelos - prop(e, governed_by_higher_bodies, governed_by_the_angels),
        inferiora_igitur_gubernantur_per_superiora - prop(a, corpus_inferius, governed_by_higher_bodies) ],
      prop(e, corpus_inferius, governed_by_the_angels)).
%   Obj 3: there would be as many angelic offices, and so orders, as
%   species of things, against what was said.
ratio(st(i, 110, 1), obj(3),
      [ tot_erunt_ordines_angelorum_quot_sunt_species_rerum - if(prop(a, creatura_corporalis, governed_by_the_angels), prop(a, numerus_ordinum_angelorum, equal_to_the_number_of_species_of_things)),
        quod_est_contra_supra_dicta - prop(e, numerus_ordinum_angelorum, equal_to_the_number_of_species_of_things) ],
      prop(o, creatura_corporalis, governed_by_the_angels)).
ratio(st(i, 110, 1), sed_contra,
      [ omnia_corpora_reguntur_per_spiritum_vitae_rationalem - prop(a, creatura_corporalis, governed_by_the_angels) ],
      prop(a, creatura_corporalis, governed_by_the_angels)).
%   Every particular power is ruled by a universal one; and the power of
%   any body is more particular than that of a spiritual substance, every
%   corporeal form being individuated by matter.
ratio(st(i, 110, 1), respondeo,
      [ virtus_cuiuslibet_corporis_est_magis_particularis_quam_virtus_spiritualis_substantiae - prop(a, creatura_corporalis, having_a_power_more_particular_than_that_of_a_spiritual_substance),
        potestas_particularis_gubernatur_et_regitur_a_potestate_universali - prop(a, having_a_power_more_particular_than_that_of_a_spiritual_substance, governed_by_the_angels) ],
      prop(a, creatura_corporalis, governed_by_the_angels)).
%   Ad 1: bodies exercise their determinate actions only as moved, so a
%   corporeal creature must be moved by a spiritual one.
ratio(st(i, 110, 1), ad(1),
      [ res_corporales_habent_determinatas_actiones_ex_naturis_sibi_divinitus_datis - prop(e, creatura_corporalis, lacking_a_determinate_mode_of_acting),
        oportet_quod_creatura_corporalis_a_spirituali_moveatur - prop(a, creatura_corporalis, governed_by_the_angels) ],
      prop(o, governed_by_the_angels, lacking_a_determinate_mode_of_acting)).
%   Ad 2: the argument follows Aristotle, who knew only natural actions
%   in lower bodies; but many things are done in them besides, and so
%   the angels preside immediately over the lower bodies too.
ratio(st(i, 110, 1), ad(2),
      [ inferiora_igitur_gubernantur_per_superiora - prop(a, corpus_inferius, governed_by_higher_bodies),
        angeli_habent_immediatam_praesidentiam_etiam_supra_corpora_inferiora - prop(a, corpus_inferius, governed_by_the_angels) ],
      prop(i, governed_by_higher_bodies, governed_by_the_angels)).
%   Ad 3: the orders are distinguished by their general offices, so
%   there are not more than nine.
ratio(st(i, 110, 1), ad(3),
      [ nec_sequitur_quod_sint_plures_ordines_angelorum_quam_novem - prop(e, numerus_ordinum_angelorum, equal_to_the_number_of_species_of_things) ],
      prop(e, numerus_ordinum_angelorum, equal_to_the_number_of_species_of_things)).

solutio(st(i, 110, 1), 1, nego(res_quae_habent_determinatum_modum_operandi_non_indigent_gubernari)).
solutio(st(i, 110, 1), 2, nego(implicitum_quae_per_corpora_superiora_gubernantur_non_indigent_gubernari_per_angelos)).
solutio(st(i, 110, 1), 3, nego(tot_erunt_ordines_angelorum_quot_sunt_species_rerum)).

st_cite(res_quae_habent_determinatum_modum_operandi_non_indigent_gubernari, 'res enim quae habent determinatum modum operandi, non indigent gubernari ab aliquo praesidente, ideo enim indigemus gubernari, ne aliter operemur quam oporteat', 'for whatever possesses a determinate mode of action, needs not to be governed by any superior power; for we require to be governed lest we do what we ought not').
st_cite(res_corporales_habent_determinatas_actiones_ex_naturis_sibi_divinitus_datis, 'sed res corporales habent determinatas actiones ex naturis sibi divinitus datis', 'but corporeal things have their actions determined by the nature divinely bestowed upon them').
st_cite(implicitum_quae_per_corpora_superiora_gubernantur_non_indigent_gubernari_per_angelos, '(implicitum:) quae per corpora superiora gubernantur, non indigent gubernari per Angelos', '(implicit:) what is ruled by the superior bodies need not be governed by the angels').
st_cite(inferiora_igitur_gubernantur_per_superiora, 'inferiora in entibus gubernantur per superiora. Sed in corporibus quaedam dicuntur inferiora, quaedam superiora. Inferiora igitur gubernantur per superiora', 'the lowest things are ruled by the superior. But some corporeal things are inferior, and others are superior').
st_cite(tot_erunt_ordines_angelorum_quot_sunt_species_rerum, 'sed si creaturae corporales administrantur per Angelos, tot erunt officia Angelorum, quot sunt species rerum. Ergo etiam tot erunt ordines Angelorum, quot sunt species rerum', 'but if corporeal creatures were ruled by the angels, there would be as many angelic offices as there are species of things. So also there would be as many orders of angels as there are species of things').
st_cite(quod_est_contra_supra_dicta, 'quod est contra supra dicta', 'which is against what is laid down above').
st_cite(omnia_corpora_reguntur_per_spiritum_vitae_rationalem, 'Augustinus dicit, III de Trin., quod omnia corpora reguntur per spiritum vitae rationalem', 'Augustine says (De Trin. iii, 4) that "all bodies are ruled by the rational spirit of life"').
st_cite(virtus_cuiuslibet_corporis_est_magis_particularis_quam_virtus_spiritualis_substantiae, 'manifestum est autem quod virtus cuiuslibet corporis est magis particularis quam virtus spiritualis substantiae, nam omnis forma corporalis est forma individuata per materiam, et determinata ad hic et nunc', 'now it is manifest that the power of any individual body is more particular than the power of any spiritual substance; for every corporeal form is a form individualized by matter, and determined to the "here and now"').
st_cite(potestas_particularis_gubernatur_et_regitur_a_potestate_universali, 'tam in rebus humanis quam in rebus naturalibus, hoc communiter invenitur, quod potestas particularis gubernatur et regitur a potestate universali', 'it is generally found both in human affairs and in natural things that every particular power is governed and ruled by the universal power').
st_cite(oportet_quod_creatura_corporalis_a_spirituali_moveatur, 'has actiones non exercent nisi secundum quod moventur, quia proprium corporis est quod non agat nisi motum. Et ideo oportet quod creatura corporalis a spirituali moveatur', 'but they exercise such actions only according as they are moved; because it belongs to a body not to act unless moved. Hence a corporeal creature must be moved by a spiritual creature').
st_cite(angeli_habent_immediatam_praesidentiam_etiam_supra_corpora_inferiora, 'necesse est ponere quod Angeli habeant immediatam praesidentiam non solum supra caelestia corpora, sed etiam supra corpora inferiora', 'we must assert that the angels possess an immediate presidency not only over the heavenly bodies, but also over the inferior bodies').
st_cite(nec_sequitur_quod_sint_plures_ordines_angelorum_quam_novem, 'nec tamen propter hoc sequitur quod sint plures ordines Angelorum quam novem, quia, sicut supra dictum est, ordines distinguuntur secundum generalia officia', 'nor does it follow that there are more than nine orders of angels, because, as above expounded ..., the orders are distinguished by their general offices').

%   ================================================================
%   a.2  Utrum creatura corporalis obediat Angelis ad nutum.

conclusio(st(i, 110, 2), prop(e, angel, able_to_give_form_to_matter_immediately)).

%   Obj 1: an angel's power exceeds the soul's, and bodily matter obeys a
%   conception of the soul.
ratio(st(i, 110, 2), obj(1),
      [ maior_est_virtus_angeli_quam_virtus_animae - prop(a, angel, having_a_power_greater_than_the_soul),
        conceptioni_animae_obedit_materia_corporalis - prop(a, having_a_power_greater_than_the_soul, able_to_give_form_to_matter_immediately) ],
      prop(a, angel, able_to_give_form_to_matter_immediately)).
%   Obj 2: whatever a lower power can do, a higher can; and a body can
%   change matter to a form, as fire begets fire.
ratio(st(i, 110, 2), obj(2),
      [ virtus_angeli_est_superior_quam_virtus_corporalis - prop(a, angel, having_a_power_higher_than_corporeal_power),
        quidquid_potest_virtus_inferior_potest_virtus_superior - prop(a, having_a_power_higher_than_corporeal_power, able_to_give_form_to_matter_immediately) ],
      prop(a, angel, able_to_give_form_to_matter_immediately)).
%   Obj 3: bodies are as instruments to the angels, and what is chief in
%   an effect, here the substantial form, is from the principal agent.
ratio(st(i, 110, 2), obj(3),
      [ corpora_se_habent_ad_angelos_sicut_instrumenta - prop(a, angel, a_principal_agent_using_bodies_as_instruments),
        quod_est_principalius_in_effectu_est_ex_virtute_principalis_agentis - prop(a, a_principal_agent_using_bodies_as_instruments, able_to_give_form_to_matter_immediately) ],
      prop(a, angel, able_to_give_form_to_matter_immediately)).
ratio(st(i, 110, 2), sed_contra,
      [ non_est_putandum_transgressoribus_angelis_ad_nutum_servire_materiam_sed_soli_deo - prop(e, angel, able_to_give_form_to_matter_immediately) ],
      prop(e, angel, able_to_give_form_to_matter_immediately)).
%   What is made properly is the composite, and the maker is like the
%   made: so what makes natural things either is composite, or has the
%   whole composite in its power, which is proper to God; and an angel is
%   neither.
ratio(st(i, 110, 2), respondeo,
      [ id_quod_facit_res_naturales_habet_similitudinem_cum_composito - prop(a, able_to_give_form_to_matter_immediately, having_a_likeness_to_the_composite),
        implicitum_angelus_neque_est_compositus_neque_totum_compositum_est_in_virtute_eius - prop(e, angel, having_a_likeness_to_the_composite) ],
      prop(e, angel, able_to_give_form_to_matter_immediately)).
%   Ad 1: our soul is united to the body as its form; an angel is not so
%   related to natural bodies.
ratio(st(i, 110, 2), ad(1),
      [ angelus_non_sic_se_habet_ad_corpora_naturalia - prop(e, angel, able_to_give_form_to_matter_immediately),
        maior_est_virtus_angeli_quam_virtus_animae - prop(a, angel, having_a_power_greater_than_the_soul) ],
      prop(o, having_a_power_greater_than_the_soul, able_to_give_form_to_matter_immediately)).
%   Ad 2: the higher power can do it not in the same but in a more
%   excellent way: an angel changes matter by moving the corporeal agents
%   as a higher cause.
ratio(st(i, 110, 2), ad(2),
      [ angelus_transmutat_materiam_movendo_ipsa_agentia_corporalia - prop(e, angel, able_to_give_form_to_matter_immediately),
        virtus_angeli_est_superior_quam_virtus_corporalis - prop(a, angel, having_a_power_higher_than_corporeal_power) ],
      prop(o, having_a_power_higher_than_corporeal_power, able_to_give_form_to_matter_immediately)).
%   Ad 3: effects beyond corporeal agents may follow from angelic power,
%   as a cook's dish from the fire; but to bring matter to the act of a
%   substantial form does not exceed a corporeal agent.
ratio(st(i, 110, 2), ad(3),
      [ hoc_non_est_obedire_materiam_angelis_ad_nutum - prop(e, angel, able_to_give_form_to_matter_immediately),
        corpora_se_habent_ad_angelos_sicut_instrumenta - prop(a, angel, a_principal_agent_using_bodies_as_instruments) ],
      prop(o, a_principal_agent_using_bodies_as_instruments, able_to_give_form_to_matter_immediately)).

solutio(st(i, 110, 2), 1, nego(conceptioni_animae_obedit_materia_corporalis)).
solutio(st(i, 110, 2), 2, nego(quidquid_potest_virtus_inferior_potest_virtus_superior)).
solutio(st(i, 110, 2), 3, nego(quod_est_principalius_in_effectu_est_ex_virtute_principalis_agentis)).

st_cite(maior_est_virtus_angeli_quam_virtus_animae, 'maior est enim virtus Angeli quam virtus animae', 'for the power of an angel excels the power of the soul').
st_cite(conceptioni_animae_obedit_materia_corporalis, 'sed conceptioni animae obedit materia corporalis, immutatur enim corpus hominis ex conceptione animae, ad calorem et frigus, et quandoque usque ad sanitatem et aegritudinem', 'but corporeal matter obeys a conception of the soul; for the body of man is changed by a conception of the soul as regards heat and cold, and sometimes even as regards health and sickness').
st_cite(virtus_angeli_est_superior_quam_virtus_corporalis, 'sed virtus Angeli est superior quam virtus corporalis', 'now the power of an angel is superior to corporeal power').
st_cite(quidquid_potest_virtus_inferior_potest_virtus_superior, 'quidquid potest virtus inferior, potest virtus superior ... Corpus autem sua virtute potest transmutare materiam corporalem ad formam aliquam; sicut cum ignis generat ignem', 'whatever can be done by an inferior power, can be done by a superior power ... But a body by its power is able to transform corporeal matter; as appears when fire begets fire').
st_cite(corpora_se_habent_ad_angelos_sicut_instrumenta, 'tota natura corporalis administratur per Angelos, ut dictum est, et sic videtur quod corpora se habet ad Angelos sicut instrumenta', 'all corporeal nature is under angelic administration, as appears above ..., and thus it appears that bodies are as instruments to the angels').
st_cite(quod_est_principalius_in_effectu_est_ex_virtute_principalis_agentis, 'sed in effectibus aliquid invenitur ex virtute principalium agentium, quod non potest esse per virtutem instrumenti; et hoc est id quod est principalius in effectu ... Ergo forma substantialis, quae est principalius in effectibus corporalibus, est ex virtute Angelorum', 'now in effects there is something that is due to the power of their principal agents, and which cannot be due to the power of the instrument; and this it is that takes the principal place in the effect ... Therefore the substantial form which takes the principal place in the corporeal effects, is due to the angelic power').
st_cite(non_est_putandum_transgressoribus_angelis_ad_nutum_servire_materiam_sed_soli_deo, 'non est putandum istis transgressoribus Angelis ad nutum servire hanc visibilium rerum materiam, sed soli Deo', '"It is not to be thought, that this visible matter obeys these rebel angels; for it obeys God alone."').
st_cite(id_quod_facit_res_naturales_habet_similitudinem_cum_composito, 'et ideo id quod facit res naturales, habet similitudinem cum composito, vel quia est compositum, sicut ignis generat ignem; vel quia totum compositum, et quantum ad materiam et quantum ad formam, est in virtute ipsius; quod est proprium Dei', 'so whatever makes natural things, has a likeness to the composite; either because it is composite itself, as when fire begets fire, or because the whole "composite" as to both matter and form is within its power; and this belongs to God alone').
st_cite(implicitum_angelus_neque_est_compositus_neque_totum_compositum_est_in_virtute_eius, '(implicitum:) Angelus neque est compositus ex materia et forma, neque totum compositum est in virtute eius', '(implicit:) an angel is neither composite of matter and form, nor is the whole composite within his power').
st_cite(angelus_non_sic_se_habet_ad_corpora_naturalia, 'Angelus autem non sic se habet ad corpora naturalia. Unde ratio non sequitur', 'an angel, however, has not the same connection with natural bodies; and hence the argument does not hold').
st_cite(angelus_transmutat_materiam_movendo_ipsa_agentia_corporalia, 'et sic Angelus excellentiori modo transmutat materiam corporalem quam agentia corporalia, scilicet movendo ipsa agentia corporalia, tanquam causa superior', 'so an angel can change corporeal matter in a more excellent way than can corporeal agents, that is by moving the corporeal agents themselves, as being the superior cause').
st_cite(hoc_non_est_obedire_materiam_angelis_ad_nutum, 'sed hoc non est obedire materiam Angelis ad nutum ... cum reducere materiam in actum formae substantialis, non excedat virtutem corporalis agentis', 'this, however, is not to obey an angel''s will ... since to reduce matter to the act of the substantial form does not exceed the power of a corporeal agent').

%   ================================================================
%   a.3  Utrum Angeli sua virtute possint immediate movere corpora
%   localiter.

conclusio(st(i, 110, 3), prop(a, angel, able_to_move_bodies_locally_by_its_own_power)).
conclusio(st(i, 110, 3), prop(a, corpus_naturale, apt_to_be_moved_locally_by_a_spiritual_nature)).

%   Obj 1: the local motion of natural bodies follows their forms, and
%   angels do not cause those forms.
ratio(st(i, 110, 3), obj(1),
      [ motus_localis_corporum_naturalium_sequitur_formas_eorum - prop(a, able_to_move_bodies_locally_by_its_own_power, able_to_cause_the_forms_of_natural_bodies),
        angeli_non_causant_formas_corporum_naturalium - prop(e, angel, able_to_cause_the_forms_of_natural_bodies) ],
      prop(e, angel, able_to_move_bodies_locally_by_its_own_power)).
%   Obj 2: local motion is the first of motions, and angels cannot cause
%   the others by changing matter formally.
ratio(st(i, 110, 3), obj(2),
      [ motus_localis_est_primus_motuum - prop(a, able_to_move_bodies_locally_by_its_own_power, able_to_cause_other_motions_by_changing_matter_formally),
        angeli_non_possunt_causare_alios_motus_transmutando_materiam_formaliter - prop(e, angel, able_to_cause_other_motions_by_changing_matter_formally) ],
      prop(e, angel, able_to_move_bodies_locally_by_its_own_power)).
%   Obj 3: the members obey the soul in local motion as having a
%   principle of life, which natural bodies lack.
ratio(st(i, 110, 3), obj(3),
      [ membra_obediunt_animae_ad_motum_localem_inquantum_habent_principium_vitae - prop(a, apt_to_be_moved_locally_by_a_spiritual_nature, having_in_itself_a_principle_of_life),
        in_corporibus_naturalibus_non_est_aliquod_principium_vitae - prop(e, corpus_naturale, having_in_itself_a_principle_of_life) ],
      prop(e, corpus_naturale, apt_to_be_moved_locally_by_a_spiritual_nature)).
%   The angels use corporeal seeds to produce effects, which they cannot
%   do but by moving them locally.
ratio(st(i, 110, 3), sed_contra,
      [ angeli_adhibent_semina_corporalia_ad_aliquos_effectus_producendos - prop(a, angel, applying_corporeal_seeds_to_produce_effects),
        hoc_non_possunt_facere_nisi_localiter_movendo - prop(a, applying_corporeal_seeds_to_produce_effects, able_to_move_bodies_locally_by_its_own_power) ],
      prop(a, angel, able_to_move_bodies_locally_by_its_own_power)).
%   The lower nature is touched at its highest by the higher; local
%   motion is the most perfect of bodily motions; so bodily nature is
%   apt to be moved locally by the spiritual immediately.
ratio(st(i, 110, 3), respondeo(1),
      [ natura_corporalis_est_infra_naturam_spiritualem - prop(a, angel, of_a_spiritual_nature_above_the_corporeal),
        natura_inferior_in_sui_supremo_attingitur_a_natura_superiori - prop(a, of_a_spiritual_nature_above_the_corporeal, able_to_move_bodies_locally_by_its_own_power) ],
      prop(a, angel, able_to_move_bodies_locally_by_its_own_power)).
ratio(st(i, 110, 3), respondeo(2),
      [ natura_corporalis_nata_est_moveri_immediate_a_natura_spirituali_secundum_locum - prop(a, corpus_naturale, apt_to_be_moved_locally_by_a_spiritual_nature) ],
      prop(a, corpus_naturale, apt_to_be_moved_locally_by_a_spiritual_nature)).
%   Ad 1: there are local motions in bodies besides those that follow
%   their forms, as the tides follow the moon.
ratio(st(i, 110, 3), ad(1),
      [ angeli_non_causant_formas_corporum_naturalium - prop(e, angel, able_to_cause_the_forms_of_natural_bodies),
        aliqui_motus_locales_consequi_possunt_virtutem_spiritualium_substantiarum - prop(a, angel, able_to_move_bodies_locally_by_its_own_power) ],
      prop(o, able_to_move_bodies_locally_by_its_own_power, able_to_cause_the_forms_of_natural_bodies)).
%   Ad 2: by causing local motion, the angels cause other motions by
%   applying corporeal agents, as a smith uses fire to soften iron.
ratio(st(i, 110, 3), ad(2),
      [ angeli_non_possunt_causare_alios_motus_transmutando_materiam_formaliter - prop(e, angel, able_to_cause_other_motions_by_changing_matter_formally),
        angeli_causando_motum_localem_per_eum_causare_possunt_alios_motus - prop(a, angel, able_to_move_bodies_locally_by_its_own_power) ],
      prop(o, able_to_move_bodies_locally_by_its_own_power, able_to_cause_other_motions_by_changing_matter_formally)).
%   Ad 3: the soul's motive power is limited to the body it vivifies; an
%   angel's power is not limited to any body.
ratio(st(i, 110, 3), ad(3),
      [ in_corporibus_naturalibus_non_est_aliquod_principium_vitae - prop(e, corpus_naturale, having_in_itself_a_principle_of_life),
        virtus_angeli_potest_corpora_non_coniuncta_localiter_movere - prop(a, corpus_naturale, apt_to_be_moved_locally_by_a_spiritual_nature) ],
      prop(o, apt_to_be_moved_locally_by_a_spiritual_nature, having_in_itself_a_principle_of_life)).

solutio(st(i, 110, 3), 1, nego(motus_localis_corporum_naturalium_sequitur_formas_eorum)).
solutio(st(i, 110, 3), 2, nego(motus_localis_est_primus_motuum)).
solutio(st(i, 110, 3), 3, nego(membra_obediunt_animae_ad_motum_localem_inquantum_habent_principium_vitae)).

st_cite(motus_localis_corporum_naturalium_sequitur_formas_eorum, 'motus enim localis corporum naturalium sequitur formas eorum', 'for the local motion of natural bodies follows on their forms').
st_cite(angeli_non_causant_formas_corporum_naturalium, 'sed Angeli non causant formas corporum naturalium, ut dictum est', 'but the angels do not cause the forms of natural bodies, as stated above').
st_cite(motus_localis_est_primus_motuum, 'in VIII Physic. probatur quod motus localis est primus motuum', 'the Philosopher (Phys. viii, 7) proves that local motion is the first of all movements').
st_cite(angeli_non_possunt_causare_alios_motus_transmutando_materiam_formaliter, 'sed Angeli non possunt causare alios motus, transmutando materiam formaliter', 'but the angels cannot cause other movements by a formal change of the matter').
st_cite(membra_obediunt_animae_ad_motum_localem_inquantum_habent_principium_vitae, 'membra corporalia obediunt conceptioni animae ad motum localem, inquantum habent in seipsis aliquod principium vitae', 'the corporeal members obey the concept of the soul as regards local movement, as having in themselves some principle of life').
st_cite(in_corporibus_naturalibus_non_est_aliquod_principium_vitae, 'in corporibus autem naturalibus non est aliquod principium vitae', 'in natural bodies, however, there is not vital principle').
st_cite(angeli_adhibent_semina_corporalia_ad_aliquos_effectus_producendos, 'Augustinus dicit, III de Trin., quod Angeli adhibent semina corporalia ad aliquos effectus producendos', 'Augustine says (De Trin. iii, 8,9) that the angels use corporeal seed to produce certain effects').
st_cite(hoc_non_possunt_facere_nisi_localiter_movendo, 'sed hoc non possunt facere nisi localiter movendo', 'but they cannot do this without causing local movement').
st_cite(natura_corporalis_est_infra_naturam_spiritualem, 'natura autem corporalis est infra naturam spiritualem', 'now corporeal nature is below the spiritual nature').
st_cite(natura_inferior_in_sui_supremo_attingitur_a_natura_superiori, 'divina sapientia coniungit fines primorum principiis secundorum, ex quo patet quod natura inferior in sui supremo attingitur a natura superiori ... Inter omnes autem motus corporeos perfectior est motus localis', '"Divine wisdom has joined the ends of the first to the principles of the second." Hence it is clear that the inferior nature at its highest point is in conjunction with superior nature ... But among all corporeal movements the most perfect is local motion').
st_cite(natura_corporalis_nata_est_moveri_immediate_a_natura_spirituali_secundum_locum, 'et ideo natura corporalis nata est moveri immediate a natura spirituali secundum locum', 'therefore the corporeal nature has a natural aptitude to be moved immediately by the spiritual nature as regards place').
st_cite(aliqui_motus_locales_consequi_possunt_virtutem_spiritualium_substantiarum, 'in corporibus sunt alii motus locales praeter eos qui consequuntur formas ... Et multo magis aliqui motus locales consequi possunt virtutem spiritualium substantiarum', 'there are in bodies other local movements besides those which result from the forms ... and much more can local movements result from the power of spiritual substances').
st_cite(angeli_causando_motum_localem_per_eum_causare_possunt_alios_motus, 'Angeli, causando motum localem tanquam priorem, per eum causare possunt alios motus, adhibendo scilicet agentia corporalia ad huiusmodi effectus producendos', 'the angels, by causing local motion, as the first motion, can thereby cause other movements; that is, by employing corporeal agents to produce these effects').
st_cite(virtus_angeli_potest_corpora_non_coniuncta_localiter_movere, 'sed virtus Angeli non est contracta ad aliquod corpus. Unde potest corpora non coniuncta localiter movere', 'but an angel''s power is not limited to any body; hence it can move locally bodies not joined to it').

%   ================================================================
%   a.4  Utrum Angeli boni vel mali possint facere miracula.

conclusio(st(i, 110, 4), prop(e, angel, able_to_work_miracles)).

%   Obj 1: those spirits are called Virtues by whom signs and miracles
%   are done.
ratio(st(i, 110, 4), obj(1),
      [ virtutes_vocantur_illi_spiritus_per_quos_signa_et_miracula_frequentius_fiunt - prop(a, angelus_ordinis_virtutum, one_through_whom_miracles_are_done),
        implicitum_per_quem_miracula_fiunt_potest_miracula_facere - prop(a, one_through_whom_miracles_are_done, able_to_work_miracles) ],
      prop(a, angelus_ordinis_virtutum, able_to_work_miracles)).
%   Obj 2: magicians work miracles by private contracts, and they do so
%   by being heard by the demons: so the demons can work miracles.
ratio(st(i, 110, 4), obj(2),
      [ magi_faciunt_miracula_per_hoc_quod_exaudiuntur_a_daemonibus - prop(a, demon, one_through_whom_magicians_work_miracles),
        magi_faciunt_miracula_per_privatos_contractus - prop(a, one_through_whom_magicians_work_miracles, able_to_work_miracles) ],
      prop(a, demon, able_to_work_miracles)).
%   Obj 3: all visible things may be done by the lower powers of the air,
%   and an effect of natural causes produced without the order of the
%   natural cause is a miracle.
ratio(st(i, 110, 4), obj(3),
      [ omnia_quae_visibiliter_fiunt_per_inferiores_potestates_aeris_fieri_posse_creduntur - prop(a, angel, producing_natural_effects_without_the_order_of_their_natural_cause),
        effectus_naturalium_causarum_productus_absque_ordine_naturalis_causae_est_miraculum - prop(a, producing_natural_effects_without_the_order_of_their_natural_cause, able_to_work_miracles) ],
      prop(a, angel, able_to_work_miracles)).
%   Obj 4: a higher power is not subject to the order of a lower cause,
%   and corporeal nature is below the angel.
ratio(st(i, 110, 4), obj(4),
      [ virtus_superior_non_subditur_ordini_inferioris_causae - prop(a, angel, able_to_act_outside_the_order_of_corporeal_agents),
        quod_est_miracula_facere - prop(a, able_to_act_outside_the_order_of_corporeal_agents, able_to_work_miracles) ],
      prop(a, angel, able_to_work_miracles)).
ratio(st(i, 110, 4), sed_contra,
      [ qui_facit_mirabilia_magna_solus - prop(e, angel, able_to_work_miracles) ],
      prop(e, angel, able_to_work_miracles)).
%   A miracle is what is done outside the order of the whole created
%   nature; and whatever an angel or any other creature does by its own
%   power is according to that order.
ratio(st(i, 110, 4), respondeo(1),
      [ aliquid_dicitur_esse_miraculum_quod_fit_praeter_ordinem_totius_naturae_creatae - prop(e, acting_by_its_own_power_only_according_to_the_order_of_created_nature, able_to_work_miracles),
        quidquid_facit_angelus_propria_virtute_fit_secundum_ordinem_naturae_creatae - prop(a, angel, acting_by_its_own_power_only_according_to_the_order_of_created_nature) ],
      prop(e, angel, able_to_work_miracles)).
ratio(st(i, 110, 4), respondeo(2),
      [ aliquid_dicitur_esse_miraculum_quod_fit_praeter_ordinem_totius_naturae_creatae - prop(e, acting_by_its_own_power_only_according_to_the_order_of_created_nature, able_to_work_miracles),
        quaecumque_alia_creatura_propria_virtute_facit_fit_secundum_ordinem_naturae_creatae - prop(a, demon, acting_by_its_own_power_only_according_to_the_order_of_created_nature) ],
      prop(e, demon, able_to_work_miracles)).
ratio(st(i, 110, 4), respondeo(3),
      [ aliquid_dicitur_esse_miraculum_quod_fit_praeter_ordinem_totius_naturae_creatae - prop(e, acting_by_its_own_power_only_according_to_the_order_of_created_nature, able_to_work_miracles),
        implicitum_etiam_angeli_ordinis_virtutum_propria_virtute_agunt_secundum_ordinem_naturae_creatae - prop(a, angelus_ordinis_virtutum, acting_by_its_own_power_only_according_to_the_order_of_created_nature) ],
      prop(e, angelus_ordinis_virtutum, able_to_work_miracles)).
%   Ad 3: spiritual powers do what is visibly done in this world by
%   applying corporeal seeds through local motion.
ratio(st(i, 110, 4), ad(3),
      [ spirituales_potestates_faciunt_ea_quae_visibiliter_fiunt_adhibendo_corporalia_semina - prop(e, angel, producing_natural_effects_without_the_order_of_their_natural_cause) ],
      prop(e, angel, producing_natural_effects_without_the_order_of_their_natural_cause)).
%   Ad 4: angels can act outside the order of corporeal nature, but not
%   outside the order of the whole creature, which a miracle requires.
ratio(st(i, 110, 4), ad(4),
      [ non_possunt_aliquid_facere_praeter_ordinem_totius_creaturae - prop(e, angel, able_to_work_miracles),
        licet_angeli_possint_aliquid_facere_praeter_ordinem_naturae_corporalis - prop(a, angel, able_to_act_outside_the_order_of_corporeal_agents) ],
      prop(o, able_to_act_outside_the_order_of_corporeal_agents, able_to_work_miracles)).

%   Ad 1: angels are said to work miracles because God works them at
%   their desire, or because they minister in them.
solutio(st(i, 110, 4), 1, distinguo(implicitum_per_quem_miracula_fiunt_potest_miracula_facere, sensus(ad_cuius_desiderium_vel_ministerio_miracula_fiunt), sensus(propria_virtute_miracula_faciens))).
%   Ad 2: what demons do by their natural power is a miracle not simply
%   but as regards us.
solutio(st(i, 110, 4), 2, distinguo(magi_faciunt_miracula_per_privatos_contractus, sensus(miracula_quoad_nos), sensus(miracula_simpliciter))).
solutio(st(i, 110, 4), 3, nego(omnia_quae_visibiliter_fiunt_per_inferiores_potestates_aeris_fieri_posse_creduntur)).
solutio(st(i, 110, 4), 4, nego(quod_est_miracula_facere)).

st_cite(virtutes_vocantur_illi_spiritus_per_quos_signa_et_miracula_frequentius_fiunt, 'dicit enim Gregorius, virtutes vocantur illi spiritus, per quos signa et miracula frequentius fiunt', 'for Gregory says (Hom. xxxiv in Evang.): "Those spirits are called virtues by whom signs and miracles are usually done."').
st_cite(implicitum_per_quem_miracula_fiunt_potest_miracula_facere, '(implicitum:) per quem miracula fiunt, potest miracula facere', '(implicit:) one by whom miracles are done can work miracles').
st_cite(magi_faciunt_miracula_per_hoc_quod_exaudiuntur_a_daemonibus, 'sed magi faciunt miracula per hoc quod exaudiuntur a Daemonibus, ut ipse alibi in eodem libro dicit', 'but magicians work miracles because they are "heard by the demons," as he says elsewhere in the same work').
st_cite(magi_faciunt_miracula_per_privatos_contractus, 'Augustinus dicit, in libro octoginta trium quaestionum, quod magi faciunt miracula per privatos contractus, boni Christiani per publicam iustitiam, mali Christiani per signa publicae iustitiae', 'Augustine says (Questions. 83, qu. 79) that "magicians work miracles by private contracts; good Christians by public justice, bad Christians by the signs of public justice."').
st_cite(omnia_quae_visibiliter_fiunt_per_inferiores_potestates_aeris_fieri_posse_creduntur, 'Augustinus in eodem libro dicit quod omnia quae visibiliter fiunt, etiam per inferiores potestates aeris huius non absurde fieri posse creduntur', 'Augustine says in the same work ... that "it is not absurd to believe that all the things we see happen may be brought about by the lower powers that dwell in our atmosphere."').
st_cite(effectus_naturalium_causarum_productus_absque_ordine_naturalis_causae_est_miraculum, 'sed quando effectus aliquis naturalium causarum producitur absque ordine naturalis causae, hoc dicimus esse miraculum; puta cum aliquis sanatur a febre, non per operationem naturae', 'but when an effect of natural causes is produced outside the order of the natural cause, we call it a miracle, as, for instance, when anyone is cured of a fever without the operation of nature').
st_cite(virtus_superior_non_subditur_ordini_inferioris_causae, 'virtus superior non subditur ordini inferioris causae. Sed natura corporalis est inferior Angelo. Ergo Angelus potest operari praeter ordinem corporalium agentium', 'superior power is not subject to the order of an inferior cause. But corporeal nature is inferior to an angel. Therefore an angel can work outside the order of corporeal agents').
st_cite(quod_est_miracula_facere, 'quod est miracula facere', 'which is to work miracles').
st_cite(qui_facit_mirabilia_magna_solus, 'de Deo dicitur in Psalmo, qui facit mirabilia magna solus', 'it is written of God (Ps. 135:4): "Who alone doth great wonders."').
st_cite(aliquid_dicitur_esse_miraculum_quod_fit_praeter_ordinem_totius_naturae_creatae, 'ex hoc ergo aliquid dicitur esse miraculum, quod fit praeter ordinem totius naturae creatae', 'so for a miracle is required that it be against the order of the whole created nature').
st_cite(quidquid_facit_angelus_propria_virtute_fit_secundum_ordinem_naturae_creatae, 'quidquid facit Angelus ... propria virtute, hoc fit secundum ordinem naturae creatae; et sic non est miraculum', 'whatever an angel ... does by its own power, is according to the order of created nature; and thus it is not a miracle').
st_cite(quaecumque_alia_creatura_propria_virtute_facit_fit_secundum_ordinem_naturae_creatae, 'quidquid facit ... quaecumque alia creatura, propria virtute, hoc fit secundum ordinem naturae creatae', 'whatever ... any other creature does by its own power, is according to the order of created nature').
st_cite(implicitum_etiam_angeli_ordinis_virtutum_propria_virtute_agunt_secundum_ordinem_naturae_creatae, '(implicitum:) etiam Angeli ordinis virtutum propria virtute non agunt nisi secundum ordinem naturae creatae', '(implicit:) the angels of the order of Virtues too act by their own power only according to the order of created nature').
st_cite(spirituales_potestates_faciunt_ea_quae_visibiliter_fiunt_adhibendo_corporalia_semina, 'spirituales potestates possunt facere ea quae visibiliter fiunt in hoc mundo, adhibendo corporalia semina per motum localem', 'spiritual powers are able to effect whatever happens in this visible world, by employing corporeal seeds by local movement').
st_cite(non_possunt_aliquid_facere_praeter_ordinem_totius_creaturae, 'non tamen possunt aliquid facere praeter ordinem totius creaturae, quod exigitur ad rationem miraculi', 'yet they cannot do anything outside the whole created order, which is essential to a miracle').
st_cite(licet_angeli_possint_aliquid_facere_praeter_ordinem_naturae_corporalis, 'licet Angeli possint aliquid facere praeter ordinem naturae corporalis', 'although the angels can do something which is outside the order of corporeal nature').
