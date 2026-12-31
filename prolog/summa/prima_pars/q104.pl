/*  summa/prima_pars/q104.pl -- I q.104, the preservation of things.

    De conservatione rerum: creatures need to be kept in being by God
    (a.1); He keeps some of them in being through intermediate causes
    (a.2); He can reduce any of them to nothing (a.3), and yet nothing
    is reduced to nothing (a.4).  Texts are in
    summa/data/prima_pars/q104.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum creaturae indigeant ut a Deo conserventur in esse.

conclusio(st(i, 104, 1), prop(a, creature, kept_in_being_by_god)).
conclusio(st(i, 104, 1), prop(a, creature, needing_to_be_kept_in_being_by_god)).

%   Obj 1: what cannot not-be need not be kept in being, and some
%   creatures, the heavenly bodies (whose matter is in potency to one
%   form only), cannot by their nature not-be.
ratio(st(i, 104, 1), obj(1),
      [ quod_non_potest_non_esse_non_indiget_ut_conservetur_in_esse - prop(e, unable_not_to_be, needing_to_be_kept_in_being_by_god),
        corpora_caelestia_secundum_suam_naturam_non_possunt_non_esse - prop(a, heavenly_body, unable_not_to_be) ],
      prop(e, heavenly_body, needing_to_be_kept_in_being_by_god)).
%   Obj 2: a created agent can give its effect to last when it ceases to
%   act, as the house stands when the builder stops; much more God.
ratio(st(i, 104, 1), obj(2),
      [ multo_magis_deus_potest_creaturae_conferre_quod_conservetur_sua_operatione_cessante - if(prop(i, effectus_agentis_creati, kept_in_being_when_the_operation_of_its_agent_ceases), prop(a, creature, able_to_be_given_by_god_to_be_kept_in_being_when_his_operation_ceases)),
        cessante_actione_aedificatoris_remanet_domus - prop(i, effectus_agentis_creati, kept_in_being_when_the_operation_of_its_agent_ceases) ],
      prop(a, creature, able_to_be_given_by_god_to_be_kept_in_being_when_his_operation_ceases)).
%   Obj 3: a creature tends to not-being only through an agent of
%   corruption, and nothing can corrupt the heavenly bodies.
ratio(st(i, 104, 1), obj(3),
      [ nulla_creatura_potest_tendere_in_non_esse_nisi_aliquo_agente_ad_corruptionem - prop(a, tending_to_not_being_when_gods_operation_ceases, subject_to_some_agent_of_corruption),
        ad_corruptionem_corporum_caelestium_nihil_agere_potest - prop(e, heavenly_body, subject_to_some_agent_of_corruption) ],
      prop(e, heavenly_body, tending_to_not_being_when_gods_operation_ceases)).
%   Obj 4: if God kept things in being, something would be made in them
%   by His action; but neither their being nor anything added is made.
ratio(st(i, 104, 1), obj(4),
      [ per_actionem_dei_conservantis_oportet_quod_aliquid_fiat_in_creatura - prop(a, kept_in_being_by_god, one_in_which_something_is_made_by_gods_preserving_action),
        non_fit_ipsum_esse_creaturae_neque_aliquid_superadditum - prop(e, creature, one_in_which_something_is_made_by_gods_preserving_action) ],
      prop(e, creature, kept_in_being_by_god)).
ratio(st(i, 104, 1), sed_contra,
      [ portans_omnia_verbo_virtutis_suae - prop(a, creature, kept_in_being_by_god) ],
      prop(a, creature, kept_in_being_by_god)).
%   Both faith and reason: creatures are kept in being by God.
ratio(st(i, 104, 1), respondeo(1),
      [ necesse_est_dicere_quod_creaturae_conservantur_in_esse_a_deo - prop(a, creature, kept_in_being_by_god) ],
      prop(a, creature, kept_in_being_by_god)).
%   God alone is being by His essence; every creature is being by
%   participation, and so is to God as the lit air to the sun: He is the
%   cause not only of its becoming but of its being.
ratio(st(i, 104, 1), respondeo(2),
      [ omnis_creatura_est_ens_participative - prop(a, creature, being_by_participation),
        sicut_aer_fit_luminosus_participando_lumen_a_sole_ita_creatura_ens_participative - prop(a, being_by_participation, caused_by_god_not_only_as_to_becoming_but_as_to_being) ],
      prop(a, creature, caused_by_god_not_only_as_to_becoming_but_as_to_being)).
%   And as the becoming of a thing does not remain when the cause of its
%   becoming ceases to act, so neither does its being when the cause of
%   its being ceases: so every creature needs God to keep it in being.
ratio(st(i, 104, 1), respondeo(3),
      [ sic_se_habet_omnis_creatura_ad_deum_sicut_aer_ad_solem_illuminantem - prop(a, creature, caused_by_god_not_only_as_to_becoming_but_as_to_being),
        nec_esse_rei_potest_remanere_cessante_actione_causae_essendi - prop(a, caused_by_god_not_only_as_to_becoming_but_as_to_being, needing_to_be_kept_in_being_by_god) ],
      prop(a, creature, needing_to_be_kept_in_being_by_god)).
%   Ad 1: being follows the form supposing God's influx; the potency to
%   not-being of the heavenly bodies is in God, Who can withdraw it.
ratio(st(i, 104, 1), ad(1),
      [ potentia_ad_non_esse_in_corporibus_caelestibus_magis_est_in_deo - prop(a, heavenly_body, tending_to_not_being_when_gods_operation_ceases),
        esse_cuiuslibet_creaturae_dependet_a_deo_ut_in_nihilum_redigeretur_nisi_conservaretur - prop(a, tending_to_not_being_when_gods_operation_ceases, needing_to_be_kept_in_being_by_god) ],
      prop(a, heavenly_body, needing_to_be_kept_in_being_by_god)).
%   Ad 2: God cannot give a creature to be kept in being when His
%   operation ceases, as He cannot give it not to have its being from
%   Him; the builder is cause of becoming only.
ratio(st(i, 104, 1), ad(2),
      [ deus_non_potest_communicare_creaturae_ut_conservetur_sua_operatione_cessante - prop(e, creature, able_to_be_given_by_god_to_be_kept_in_being_when_his_operation_ceases) ],
      prop(e, creature, able_to_be_given_by_god_to_be_kept_in_being_when_his_operation_ceases)).
%   Ad 3: the argument holds of preservation by removing what corrupts.
%   What the objection grants of the heavenly bodies, with ad 1, shows
%   that tending to not-being when God's operation ceases is not always
%   through an agent of corruption.
ratio(st(i, 104, 1), ad(3),
      [ ad_corruptionem_corporum_caelestium_nihil_agere_potest - prop(e, heavenly_body, subject_to_some_agent_of_corruption),
        potentia_ad_non_esse_in_corporibus_caelestibus_magis_est_in_deo - prop(a, heavenly_body, tending_to_not_being_when_gods_operation_ceases) ],
      prop(o, tending_to_not_being_when_gods_operation_ceases, subject_to_some_agent_of_corruption)).
%   Ad 4: preservation is not a new action but the continuation of the
%   action by which God gives being.
ratio(st(i, 104, 1), ad(4),
      [ conservatio_rerum_est_per_continuationem_actionis_qua_dat_esse - prop(a, creature, kept_in_being_by_the_continuation_of_the_action_by_which_god_gives_being) ],
      prop(a, creature, kept_in_being_by_the_continuation_of_the_action_by_which_god_gives_being)).

solutio(st(i, 104, 1), 1, distinguo(corpora_caelestia_secundum_suam_naturam_non_possunt_non_esse, sensus(secundum_naturam_supposito_influxu_dei), sensus(etiam_subtracto_influxu_dei))).
solutio(st(i, 104, 1), 2, nego(multo_magis_deus_potest_creaturae_conferre_quod_conservetur_sua_operatione_cessante)).
solutio(st(i, 104, 1), 3, nego(nulla_creatura_potest_tendere_in_non_esse_nisi_aliquo_agente_ad_corruptionem)).
solutio(st(i, 104, 1), 4, distinguo(non_fit_ipsum_esse_creaturae_neque_aliquid_superadditum, sensus(per_aliquam_novam_actionem), sensus(per_continuationem_actionis_qua_deus_dat_esse))).

st_cite(quod_non_potest_non_esse_non_indiget_ut_conservetur_in_esse, 'quod enim non potest non esse, non indiget ut conservetur in esse, sicut quod non potest abscedere, non indiget ut conservetur ne abscedat', 'for what cannot not-be, does not need to be kept in being; just as that which cannot depart, does not need to be kept from departing').
st_cite(corpora_caelestia_secundum_suam_naturam_non_possunt_non_esse, 'sed quaedam creaturae sunt quae secundum sui naturam non possunt non esse ... Et eadem ratio est de illis quorum materia non est in potentia nisi ad unam formam, sicut supra dictum est de corporibus caelestibus', 'but some creatures by their very nature cannot not-be ... The same reasoning applies to those creatures whose matter is in potentiality to one form only, as above explained of heavenly bodies').
st_cite(multo_magis_deus_potest_creaturae_conferre_quod_conservetur_sua_operatione_cessante, 'Deus est potentior quolibet creato agente ... Ergo multo magis Deus potest suae creaturae conferre quod conservetur in esse, sua operatione cessante', 'God is more powerful than any created agent ... Much more, therefore, can God cause His creature to be kept in being, after He has ceased to create it').
st_cite(cessante_actione_aedificatoris_remanet_domus, 'sed aliquod creatum agens potest communicare suo effectui ut conservetur in esse, etiam eius operatione cessante, sicut cessante actione aedificatoris, remanet domus', 'but a created agent, even after ceasing to act, can cause its effect to be preserved in being; thus the house continues to stand after the builder has ceased to build').
st_cite(nulla_creatura_potest_tendere_in_non_esse_nisi_aliquo_agente_ad_corruptionem, 'nullum violentum potest contingere absque aliqua causa agente. Sed tendere ad non esse est innaturale et violentum cuilibet creaturae ... Ergo nulla creatura potest tendere in non esse, nisi aliquo agente ad corruptionem', 'nothing violent can occur, except there be some active cause thereof. But tendency to not-being is unnatural and violent to any creature ... Therefore no creature can tend to not-being, except through some active cause of corruption').
st_cite(ad_corruptionem_corporum_caelestium_nihil_agere_potest, 'sed quaedam sunt ad quorum corruptionem nihil agere potest; sicut spirituales substantiae, et corpora caelestia', 'now there are creatures of such a nature that nothing can cause them to corrupt; such are spiritual substances and heavenly bodies').
st_cite(per_actionem_dei_conservantis_oportet_quod_aliquid_fiat_in_creatura, 'si Deus conservat res in esse, hoc erit per aliquam actionem. Per quamlibet autem actionem agentis, si sit efficax, aliquid fit in effectu. Oportet igitur quod per actionem Dei conservantis aliquid fiat in creatura', 'if God keeps creatures in being, this is done by some action. Now every action of an agent, if that action be efficacious, produces something in the effect. Therefore the preserving power of God must produce something in the creature').
st_cite(non_fit_ipsum_esse_creaturae_neque_aliquid_superadditum, 'sed hoc non videtur. Non enim per huiusmodi actionem fit ipsum esse creaturae, quia quod iam est, non fit. Neque iterum aliquid aliud superadditum', 'but this is not so; because this action does not give being to the creature, since being is not given to that which already is: nor does it add anything new to the creature').
st_cite(portans_omnia_verbo_virtutis_suae, 'dicitur Heb. I, portans omnia verbo virtutis suae', 'it is written (Heb. 1:3): "Upholding all things by the word of His power."').
st_cite(necesse_est_dicere_quod_creaturae_conservantur_in_esse_a_deo, 'necesse est dicere, et secundum fidem et secundum rationem, quod creaturae conservantur in esse a Deo', 'both reason and faith bind us to say that creatures are kept in being by God').
st_cite(omnis_creatura_est_ens_participative, 'ita solus Deus est ens per essentiam suam, quia eius essentia est suum esse; omnis autem creatura est ens participative, non quod sua essentia sit eius esse', 'so God alone is Being in virtue of His own Essence, since His Essence is His existence; whereas every creature has being by participation, so that its essence is not its existence').
st_cite(sicut_aer_fit_luminosus_participando_lumen_a_sole_ita_creatura_ens_participative, 'sicut enim sol est lucens per suam naturam, aer autem fit luminosus participando lumen a sole, non tamen participando naturam solis', 'for as the sun possesses light by its nature, and as the air is enlightened by sharing the sun''s nature').
st_cite(sic_se_habet_omnis_creatura_ad_deum_sicut_aer_ad_solem_illuminantem, 'sic autem se habet omnis creatura ad Deum, sicut aer ad solem illuminantem', 'now every creature may be compared to God, as the air is to the sun which enlightens it').
st_cite(nec_esse_rei_potest_remanere_cessante_actione_causae_essendi, 'sicut igitur fieri rei non potest remanere, cessante actione agentis quod est causa effectus secundum fieri; ita nec esse rei potest remanere, cessante actione agentis quod est causa effectus non solum secundum fieri, sed etiam secundum esse', 'therefore as the becoming of a thing cannot continue when that action of the agent ceases which causes the "becoming" of the effect: so neither can the "being" of a thing continue after that action of the agent has ceased, which is the cause of the effect not only in "becoming" but also in "being."').
st_cite(potentia_ad_non_esse_in_corporibus_caelestibus_magis_est_in_deo, 'unde potentia ad non esse in spiritualibus creaturis et corporibus caelestibus, magis est in Deo, qui potest subtrahere suum influxum, quam in forma vel in materia talium creaturarum', 'wherefore the potentiality to not-being in spiritual creatures and heavenly bodies is rather something in God, Who can withdraw His influence, than in the form or matter of those creatures').
st_cite(esse_cuiuslibet_creaturae_dependet_a_deo_ut_in_nihilum_redigeretur_nisi_conservaretur, 'et hoc modo omnes creaturae indigent divina conservatione. Dependet enim esse cuiuslibet creaturae a Deo, ita quod nec ad momentum subsistere possent, sed in nihilum redigerentur, nisi operatione divinae virtutis conservarentur in esse', 'in this manner all creatures need to be preserved by God. For the being of every creature depends on God, so that not for a moment could it subsist, but would fall into nothingness were it not kept in being by the operation of the Divine power').
st_cite(deus_non_potest_communicare_creaturae_ut_conservetur_sua_operatione_cessante, 'Deus non potest communicare alicui creaturae ut conservetur in esse, sua operatione cessante; sicut non potest ei communicare quod non sit causa esse illius', 'God cannot grant to a creature to be preserved in being after the cessation of the Divine influence: as neither can He make it not to have received its being from Himself').
st_cite(conservatio_rerum_est_per_continuationem_actionis_qua_dat_esse, 'conservatio rerum a Deo non est per aliquam novam actionem; sed per continuationem actionis qua dat esse, quae quidem actio est sine motu et tempore', 'the preservation of things by God is a continuation of that action whereby He gives existence, which action is without either motion or time').

%   ================================================================
%   a.2  Utrum Deus immediate omnem creaturam conservet.

conclusio(st(i, 104, 2), prop(a, effectus_in_ordine_causarum, kept_in_being_by_god_through_intermediate_causes)).
conclusio(st(i, 104, 2), prop(o, creature, kept_in_being_by_god_without_any_intermediate_cause)).

%   Obj 1: God creates and preserves by the same action, and He created
%   all things immediately.
ratio(st(i, 104, 2), obj(1),
      [ eadem_actione_deus_est_conservator_qua_creator - prop(a, created_by_god_immediately, kept_in_being_by_god_without_any_intermediate_cause),
        deus_immediate_est_creator_omnium - prop(a, creature, created_by_god_immediately) ],
      prop(a, creature, kept_in_being_by_god_without_any_intermediate_cause)).
%   Obj 2: a thing is nearer to itself than to another, and no creature
%   can be given to preserve itself; much less another.
ratio(st(i, 104, 2), obj(2),
      [ multo_minus_potest_creaturae_communicari_quod_conservet_aliam - if(prop(e, creature, able_to_keep_itself_in_being), prop(e, creature, able_to_keep_another_in_being)),
        non_potest_communicari_alicui_creaturae_quod_conservet_seipsam - prop(e, creature, able_to_keep_itself_in_being) ],
      prop(e, creature, able_to_keep_another_in_being)).
%   Obj 3: what keeps its effects in being is the cause of their being,
%   and created causes cause only their becoming, by moving.
ratio(st(i, 104, 2), obj(3),
      [ effectus_conservatur_ab_eo_quod_est_causa_eius_secundum_esse - prop(a, keeping_its_effects_in_being, a_cause_of_its_effects_as_to_being),
        causae_creatae_non_sunt_causae_suorum_effectuum_nisi_secundum_fieri - prop(e, causa_creata, a_cause_of_its_effects_as_to_being) ],
      prop(e, causa_creata, keeping_its_effects_in_being)).
%   Sed contra: a thing is kept in being by that which gives it being,
%   and God gives being through intermediate causes.
ratio(st(i, 104, 2), sed_contra,
      [ per_idem_conservatur_res_per_quod_habet_esse - prop(a, given_being_by_god_through_intermediate_causes, kept_in_being_by_god_through_intermediate_causes),
        deus_dat_esse_rebus_mediantibus_aliquibus_causis_mediis - prop(a, effectus_in_ordine_causarum, given_being_by_god_through_intermediate_causes) ],
      prop(a, effectus_in_ordine_causarum, kept_in_being_by_god_through_intermediate_causes)).
%   Where there are many ordered causes, the effect depends first and
%   principally on the first cause, secondarily on all the middle
%   causes; so the first cause preserves it principally, the middle
%   causes secondarily.
ratio(st(i, 104, 2), respondeo(1),
      [ cum_sunt_multae_causae_ordinatae_effectus_dependet_secundario_ab_omnibus_causis_mediis - prop(a, effectus_in_ordine_causarum, depending_secondarily_on_all_the_middle_causes),
        secundario_omnes_mediae_causae_sunt_effectus_conservativae - prop(a, depending_secondarily_on_all_the_middle_causes, kept_in_being_by_god_through_intermediate_causes) ],
      prop(a, effectus_in_ordine_causarum, kept_in_being_by_god_through_intermediate_causes)).
%   So God keeps certain things in being through certain causes, and
%   such effects are creatures: not every creature is kept in being by
%   Him without an intermediate cause.
ratio(st(i, 104, 2), respondeo(2),
      [ deus_conservat_res_quasdam_in_esse_mediantibus_aliquibus_causis - prop(e, effectus_in_ordine_causarum, kept_in_being_by_god_without_any_intermediate_cause),
        implicitum_effectus_causarum_ordinatarum_est_creatura - prop(a, effectus_in_ordine_causarum, creature) ],
      prop(o, creature, kept_in_being_by_god_without_any_intermediate_cause)).
%   In both ways, indirectly (salt keeps meat from putrefying) and per
%   se, some created thing preserves another.
ratio(st(i, 104, 2), respondeo(3),
      [ utroque_modo_aliqua_res_creata_invenitur_esse_alterius_conservativa - prop(i, causa_creata, keeping_its_effects_in_being) ],
      prop(i, causa_creata, keeping_its_effects_in_being)).
ratio(st(i, 104, 2), respondeo(4),
      [ ab_aliqua_creatura_dependet_aliquis_effectus_secundum_suum_esse - prop(i, causa_creata, a_cause_of_its_effects_as_to_being) ],
      prop(i, causa_creata, a_cause_of_its_effects_as_to_being)).
%   Ad 1: God created all things immediately, but in creating them He
%   set an order among them, by which some are preserved through others.
ratio(st(i, 104, 2), ad(1),
      [ in_ipsa_rerum_creatione_ordinem_instituit_ut_quaedam_per_alias_conservarentur - prop(e, effectus_in_ordine_causarum, kept_in_being_by_god_without_any_intermediate_cause),
        deus_immediate_omnia_creavit - prop(a, effectus_in_ordine_causarum, created_by_god_immediately) ],
      prop(o, created_by_god_immediately, kept_in_being_by_god_without_any_intermediate_cause)).
%   Ad 2: as no effect can be its own cause but can be the cause of
%   another, so none can preserve itself, but it can preserve another.
ratio(st(i, 104, 2), ad(2),
      [ potest_effectui_praestari_quod_sit_conservativus_alterius - prop(i, creature, able_to_keep_another_in_being) ],
      prop(i, creature, able_to_keep_another_in_being)).

solutio(st(i, 104, 2), 1, nego(eadem_actione_deus_est_conservator_qua_creator)).
solutio(st(i, 104, 2), 2, nego(multo_minus_potest_creaturae_communicari_quod_conservet_aliam)).
%   Ad 3 grants that a creature gives a new form only by some change,
%   but it keeps the form, once given, without any change (light in the
%   air): so created causes are not causes of becoming only.
solutio(st(i, 104, 2), 3, nego(causae_creatae_non_sunt_causae_suorum_effectuum_nisi_secundum_fieri)).

st_cite(eadem_actione_deus_est_conservator_qua_creator, 'eadem enim actione Deus est conservator rerum, qua et creator', 'for God creates and preserves things by the same action').
st_cite(deus_immediate_est_creator_omnium, 'sed Deus immediate est creator omnium', 'but God created all things immediately').
st_cite(multo_minus_potest_creaturae_communicari_quod_conservet_aliam, 'unaquaeque res magis est proxima sibi, quam rei alteri ... Ergo multo minus potest ei communicari quod conservet aliam', 'a thing is nearer to itself than to another ... much less therefore can it be given to a creature to preserve another').
st_cite(non_potest_communicari_alicui_creaturae_quod_conservet_seipsam, 'sed non potest communicari alicui creaturae quod conservet seipsam', 'but it cannot be given to a creature to preserve itself').
st_cite(effectus_conservatur_ab_eo_quod_est_causa_eius_secundum_esse, 'effectus conservatur in esse ab eo quod est causa eius non solum secundum fieri, sed etiam secundum esse', 'an effect is kept in being by the cause, not only of its "becoming," but also of its being').
st_cite(causae_creatae_non_sunt_causae_suorum_effectuum_nisi_secundum_fieri, 'sed omnes causae creatae, ut videtur, non sunt causae suorum effectuum nisi secundum fieri, non sunt enim causae nisi movendo', 'but all created causes do not seem to cause their effects except in their "becoming," for they cause only by moving').
st_cite(per_idem_conservatur_res_per_quod_habet_esse, 'per idem conservatur res, per quod habet esse', 'a thing is kept in being by that which gives it being').
st_cite(deus_dat_esse_rebus_mediantibus_aliquibus_causis_mediis, 'sed Deus dat esse rebus mediantibus aliquibus causis mediis', 'but God gives being by means of certain intermediate causes').
st_cite(cum_sunt_multae_causae_ordinatae_effectus_dependet_secundario_ab_omnibus_causis_mediis, 'cum enim sunt multae causae ordinatae, necesse est quod effectus dependeat primo quidem et principaliter a causa prima; secundario vero ab omnibus causis mediis', 'for when we have a series of causes depending on one another, it necessarily follows that, while the effect depends first and principally on the first cause, it also depends in a secondary way on all the middle causes').
st_cite(secundario_omnes_mediae_causae_sunt_effectus_conservativae, 'et ideo principaliter quidem prima causa est effectus conservativa; secundario vero omnes mediae causae', 'therefore the first cause is the principal cause of the preservation of the effect which is to be referred to the middle causes in a secondary way').
st_cite(deus_conservat_res_quasdam_in_esse_mediantibus_aliquibus_causis, 'sic igitur dicendum est quod Deus conservat res quasdam in esse, mediantibus aliquibus causis', 'so we conclude that God keeps certain things in being, by means of certain causes').
st_cite(implicitum_effectus_causarum_ordinatarum_est_creatura, '(implicitum:) effectus qui a causis creatis ordinatis dependet, creatura est', '(implicit:) an effect that depends on a series of created causes is a creature').
st_cite(utroque_modo_aliqua_res_creata_invenitur_esse_alterius_conservativa, 'utroque autem modo aliqua res creata invenitur esse alterius conservativa', 'and in both ways a created thing keeps another in being').
st_cite(ab_aliqua_creatura_dependet_aliquis_effectus_secundum_suum_esse, 'invenitur etiam quod ab aliqua creatura dependet aliquis effectus secundum suum esse', 'it happens also that an effect depends on a creature as to its being').
st_cite(in_ipsa_rerum_creatione_ordinem_instituit_ut_quaedam_per_alias_conservarentur, 'sed in ipsa rerum creatione ordinem in rebus instituit, ut quaedam ab aliis dependerent, per quas secundario conservarentur in esse', 'but in the creation itself He established an order among things, so that some depend on others, by which they are preserved in being').
st_cite(deus_immediate_omnia_creavit, 'Deus immediate omnia creavit', 'God created all things immediately').
st_cite(potest_effectui_praestari_quod_sit_conservativus_alterius, 'ita etiam nulli effectui praestari potest quod sit sui ipsius conservativus, potest tamen ei praestari quod sit conservativus alterius', 'so no effect can be endowed with the power of self-preservation, but only with the power of preserving another').

%   ================================================================
%   a.3  Utrum Deus possit aliquid in nihilum redigere.

conclusio(st(i, 104, 3), prop(a, creature, able_to_be_reduced_to_nothing_by_god)).

%   Obj 1: God is not the cause of tending to not-being (Augustine), and
%   He would be, if He reduced a creature to nothing.
ratio(st(i, 104, 3), obj(1),
      [ hoc_contingeret_si_aliquam_creaturam_redigeret_in_nihilum - prop(a, able_to_be_reduced_to_nothing_by_god, one_whose_tending_to_not_being_is_caused_by_god),
        deus_non_est_causa_tendendi_in_non_esse - prop(e, creature, one_whose_tending_to_not_being_is_caused_by_god) ],
      prop(e, creature, able_to_be_reduced_to_nothing_by_god)).
%   Obj 2: God causes things to be by His goodness, and He cannot cease
%   to be good.
ratio(st(i, 104, 3), obj(2),
      [ deus_est_causa_rerum_ut_sint_per_suam_bonitatem - prop(a, creature, caused_to_be_by_the_goodness_of_god),
        deus_non_potest_non_esse_bonus_ergo_non_potest_facere_ut_res_non_sint - prop(e, caused_to_be_by_the_goodness_of_god, able_to_be_reduced_to_nothing_by_god) ],
      prop(e, creature, able_to_be_reduced_to_nothing_by_god)).
%   Obj 3: it would be by some action, and every action ends in a being.
ratio(st(i, 104, 3), obj(3),
      [ si_deus_in_nihilum_aliqua_redigeret_oporteret_quod_fieret_per_aliquam_actionem - prop(a, able_to_be_reduced_to_nothing_by_god, able_to_be_reduced_to_nothing_by_some_action_of_god),
        omnis_actio_terminatur_ad_aliquod_ens - prop(e, creature, able_to_be_reduced_to_nothing_by_some_action_of_god) ],
      prop(e, creature, able_to_be_reduced_to_nothing_by_god)).
ratio(st(i, 104, 3), sed_contra,
      [ ne_forte_ad_nihilum_redigas_me - prop(a, creature, able_to_be_reduced_to_nothing_by_god) ],
      prop(a, creature, able_to_be_reduced_to_nothing_by_god)).
%   God gave being to things not by necessity of nature but by His free
%   will, and keeps them in being only by continually pouring in being:
%   as He could not have given it, so He can cease to give it.
ratio(st(i, 104, 3), respondeo,
      [ hoc_quod_deus_creaturae_esse_communicat_ex_dei_voluntate_dependet - prop(a, creature, receiving_being_from_god_by_his_will),
        sicut_potuit_eis_non_communicare_esse_ita_potest_eis_non_influere_esse - prop(a, receiving_being_from_god_by_his_will, able_to_be_reduced_to_nothing_by_god) ],
      prop(a, creature, able_to_be_reduced_to_nothing_by_god)).
%   Ad 2: God's goodness causes things by free will, and without
%   detriment to it He can cease to keep them in being.
ratio(st(i, 104, 3), ad(2),
      [ absque_detrimento_suae_bonitatis_potest_res_in_esse_non_conservare - prop(i, caused_to_be_by_the_goodness_of_god, able_to_be_reduced_to_nothing_by_god) ],
      prop(i, caused_to_be_by_the_goodness_of_god, able_to_be_reduced_to_nothing_by_god)).
%   Ad 3: it would be not by an action but by ceasing to act.
ratio(st(i, 104, 3), ad(3),
      [ hoc_non_esset_per_aliquam_actionem_sed_per_hoc_quod_ab_agendo_cessaret - prop(o, able_to_be_reduced_to_nothing_by_god, able_to_be_reduced_to_nothing_by_some_action_of_god) ],
      prop(o, able_to_be_reduced_to_nothing_by_god, able_to_be_reduced_to_nothing_by_some_action_of_god)).

solutio(st(i, 104, 3), 1, distinguo(deus_non_est_causa_tendendi_in_non_esse, sensus(per_se_causa_tendendi_in_non_esse), sensus(per_accidens_subtrahendo_suam_actionem))).
solutio(st(i, 104, 3), 2, nego(deus_non_potest_non_esse_bonus_ergo_non_potest_facere_ut_res_non_sint)).
solutio(st(i, 104, 3), 3, nego(si_deus_in_nihilum_aliqua_redigeret_oporteret_quod_fieret_per_aliquam_actionem)).

st_cite(hoc_contingeret_si_aliquam_creaturam_redigeret_in_nihilum, 'hoc autem contingeret, si aliquam creaturam redigeret in nihilum', 'but He would be such a cause if He were to annihilate anything').
st_cite(deus_non_est_causa_tendendi_in_non_esse, 'dicit enim Augustinus, in libro octoginta trium quaest., quod Deus non est causa tendendi in non esse', 'for Augustine says (Questions. 83, qu. 21) that "God is not the cause of anything tending to non-existence."').
st_cite(deus_est_causa_rerum_ut_sint_per_suam_bonitatem, 'Deus est causa rerum ut sint, per suam bonitatem, quia, ut Augustinus dicit in libro de Doct. Christ., inquantum Deus bonus est, sumus', 'by His goodness God is the cause why things exist, since, as Augustine says (De Doctr. Christ. i, 32): "Because God is good, we exist."').
st_cite(deus_non_potest_non_esse_bonus_ergo_non_potest_facere_ut_res_non_sint, 'sed Deus non potest non esse bonus. Ergo non potest facere ut res non sint', 'but God cannot cease to be good. Therefore He cannot cause things to cease to exist').
st_cite(si_deus_in_nihilum_aliqua_redigeret_oporteret_quod_fieret_per_aliquam_actionem, 'si Deus in nihilum aliqua redigeret, oporteret quod hoc fieret per aliquam actionem', 'if God were to annihilate anything it would be by His action').
st_cite(omnis_actio_terminatur_ad_aliquod_ens, 'sed hoc non potest esse, quia omnis actio terminatur ad aliquod ens', 'but this cannot be; because the term of every action is existence').
st_cite(ne_forte_ad_nihilum_redigas_me, 'dicitur Ierem. X, corripe me, domine, verumtamen in iudicio, et non in furore tuo, ne forte ad nihilum redigas me', 'it is written (Jer. 10:24): "Correct me, O Lord, but yet with judgment; and not in Thy fury, lest Thou bring me to nothing."').
st_cite(hoc_quod_deus_creaturae_esse_communicat_ex_dei_voluntate_dependet, 'Deum res libera voluntate produxisse in esse ... Hoc igitur quod Deus creaturae esse communicat, ex Dei voluntate dependet', 'God created things of His own free-will ... Therefore that God gives existence to a creature depends on His will').
st_cite(sicut_potuit_eis_non_communicare_esse_ita_potest_eis_non_influere_esse, 'sicut ergo antequam res essent, potuit eis non communicare esse, et sic eas non facere; ita postquam iam factae sunt, potest eis non influere esse, et sic esse desisterent. Quod est eas in nihilum redigere', 'therefore, just as before things existed, God was free not to give them existence, and not to make them; so after they are made, He is free not to continue their existence; and thus they would cease to exist; and this would be to annihilate them').
st_cite(absque_detrimento_suae_bonitatis_potest_res_in_esse_non_conservare, 'bonitas Dei est causa rerum, non quasi ex necessitate naturae ... sed per liberam voluntatem. Unde sicut potuit sine praeiudicio bonitatis suae, res non producere in esse; ita absque detrimento suae bonitatis, potest res in esse non conservare', 'God''s goodness is the cause of things, not as though by natural necessity ... but by His free-will. Wherefore, as without prejudice to His goodness, He might not have produced things into existence, so, without prejudice to His goodness, He might not preserve things in existence').
st_cite(hoc_non_esset_per_aliquam_actionem_sed_per_hoc_quod_ab_agendo_cessaret, 'si Deus rem aliquam redigeret in nihilum, hoc non esset per aliquam actionem; sed per hoc quod ab agendo cessaret', 'if God were to annihilate anything, this would not imply an action on God''s part; but a mere cessation of His action').

%   ================================================================
%   a.4  Utrum aliquid in nihilum redigatur.

conclusio(st(i, 104, 4), prop(e, creature, reduced_to_nothing)).

%   Obj 1: the end answers to the beginning, and in the beginning there
%   was nothing but God.
ratio(st(i, 104, 4), obj(1),
      [ finis_respondet_principio_rerum - prop(a, creature, one_whose_end_answers_to_its_beginning),
        a_principio_nihil_erat_nisi_deus_ergo_res_perducentur_ut_nihil_sit_nisi_deus - prop(a, one_whose_end_answers_to_its_beginning, reduced_to_nothing) ],
      prop(a, creature, reduced_to_nothing)).
%   Obj 2: every creature has a finite power, and no finite power
%   extends to the infinite.
ratio(st(i, 104, 4), obj(2),
      [ omnis_creatura_habet_potentiam_finitam - prop(a, creature, having_a_finite_power),
        potentia_finita_non_potest_durare_in_infinitum_et_ita_quandoque_in_nihilum_redigetur - prop(a, having_a_finite_power, reduced_to_nothing) ],
      prop(a, creature, reduced_to_nothing)).
%   Obj 3: forms and accidents have no matter as part of themselves,
%   and at some time they cease to be.
ratio(st(i, 104, 4), obj(3),
      [ forma_et_accidentia_non_habent_materiam_partem_sui_et_desinunt_esse - prop(a, forma_vel_accidens, having_no_matter_as_part_and_at_some_time_ceasing_to_be),
        implicitum_quod_materiam_partem_sui_non_habet_si_desinit_esse_in_nihilum_redigitur - prop(a, having_no_matter_as_part_and_at_some_time_ceasing_to_be, reduced_to_nothing) ],
      prop(a, forma_vel_accidens, reduced_to_nothing)).
ratio(st(i, 104, 4), sed_contra,
      [ omnia_opera_quae_fecit_deus_perseverant_in_aeternum - prop(a, creature, lasting_for_ever),
        implicitum_quod_perseverat_in_aeternum_in_nihilum_non_redigitur - prop(e, lasting_for_ever, reduced_to_nothing) ],
      prop(e, creature, reduced_to_nothing)).
%   What God does in creatures is either according to the natural course
%   of things or miraculous; neither the natures of creatures nor the
%   manifestation of grace calls for any to be reduced to nothing.
ratio(st(i, 104, 4), respondeo(1),
      [ eorum_quae_a_deo_fiunt_quaedam_secundum_naturalem_cursum_quaedam_miraculose - prop(a, reduced_to_nothing, reduced_to_nothing_either_by_the_natural_course_of_things_or_by_miracle),
        nec_naturae_creaturarum_nec_gratiae_manifestatio_hoc_requirunt - prop(e, creature, reduced_to_nothing_either_by_the_natural_course_of_things_or_by_miracle) ],
      prop(e, creature, reduced_to_nothing)).
%   The natures: either immaterial, with no potency to not-being, or
%   material, remaining at least in their matter, which is incorruptible.
ratio(st(i, 104, 4), respondeo(2),
      [ vel_sunt_immateriales_vel_remanent_semper_secundum_materiam - prop(e, creature, reduced_to_nothing_by_the_natural_course_of_things) ],
      prop(e, creature, reduced_to_nothing_by_the_natural_course_of_things)).
%   Grace: God's power and goodness are shown rather by keeping things
%   in being.
ratio(st(i, 104, 4), respondeo(3),
      [ redigere_in_nihilum_non_pertinet_ad_gratiae_manifestationem - prop(e, creature, reduced_to_nothing_by_miracle_for_the_manifestation_of_grace) ],
      prop(e, creature, reduced_to_nothing_by_miracle_for_the_manifestation_of_grace)).
%   Ad 1: bringing things from not-being into being shows the power of
%   their maker, and reducing them to nothing would hinder that, since
%   His power is shown most in keeping them in being.  The end of
%   creatures, which answers to their beginning, is not their return to
%   nothing.
ratio(st(i, 104, 4), ad(1),
      [ quod_in_nihilum_redigerentur_huiusmodi_manifestationem_impediret - prop(e, creature, reduced_to_nothing),
        finis_respondet_principio_rerum - prop(a, creature, one_whose_end_answers_to_its_beginning) ],
      prop(o, one_whose_end_answers_to_its_beginning, reduced_to_nothing)).
%   Ad 2: the creature's power to be is receptive only; the active power
%   is God's.  Things that have no contrary, though their power is
%   finite, last for ever.
ratio(st(i, 104, 4), ad(2),
      [ ea_quae_non_habent_contrarium_perseverant_in_aeternum - prop(e, quod_non_habet_contrarium, reduced_to_nothing),
        ea_quae_non_habent_contrarium_habent_finitam_virtutem - prop(a, quod_non_habet_contrarium, having_a_finite_power) ],
      prop(o, having_a_finite_power, reduced_to_nothing)).
%   Ad 3: forms and accidents are not complete beings, and they are not
%   wholly reduced to nothing: no part of them remains, but they remain
%   in the potency of the matter or of the subject.
ratio(st(i, 104, 4), ad(3),
      [ formae_et_accidentia_non_omnino_in_nihilum_rediguntur - prop(e, forma_vel_accidens, reduced_to_nothing),
        forma_et_accidentia_non_habent_materiam_partem_sui_et_desinunt_esse - prop(a, forma_vel_accidens, having_no_matter_as_part_and_at_some_time_ceasing_to_be) ],
      prop(o, having_no_matter_as_part_and_at_some_time_ceasing_to_be, reduced_to_nothing)).

solutio(st(i, 104, 4), 1, nego(a_principio_nihil_erat_nisi_deus_ergo_res_perducentur_ut_nihil_sit_nisi_deus)).
solutio(st(i, 104, 4), 2, nego(potentia_finita_non_potest_durare_in_infinitum_et_ita_quandoque_in_nihilum_redigetur)).
solutio(st(i, 104, 4), 3, nego(implicitum_quod_materiam_partem_sui_non_habet_si_desinit_esse_in_nihilum_redigitur)).

st_cite(finis_respondet_principio_rerum, 'finis enim respondet principio', 'for the end corresponds to the beginning').
st_cite(a_principio_nihil_erat_nisi_deus_ergo_res_perducentur_ut_nihil_sit_nisi_deus, 'sed a principio nihil erat nisi Deus. Ergo ad hunc finem res perducentur, ut nihil sit nisi Deus', 'but in the beginning there was nothing but God. Therefore all things must tend to this end, that there shall be nothing but God').
st_cite(omnis_creatura_habet_potentiam_finitam, 'omnis creatura habet potentiam finitam', 'every creature has a finite power').
st_cite(potentia_finita_non_potest_durare_in_infinitum_et_ita_quandoque_in_nihilum_redigetur, 'sed nulla potentia finita se extendit ad infinitum ... Ergo nulla creatura potest durare in infinitum. Et ita quandoque in nihilum redigetur', 'but no finite power extends to the infinite ... Therefore a creature cannot last for an infinite duration; and so at some time it will be reduced to nothing').
st_cite(forma_et_accidentia_non_habent_materiam_partem_sui_et_desinunt_esse, 'forma et accidentia non habent materiam partem sui. Sed quandoque desinunt esse', 'forms and accidents have no matter as part of themselves. But at some time they cease to exist').
st_cite(implicitum_quod_materiam_partem_sui_non_habet_si_desinit_esse_in_nihilum_redigitur, '(implicitum:) quod materiam partem sui non habet, si desinit esse, in nihilum redigitur', '(implicit:) what has no matter as part of itself, if it ceases to exist, is reduced to nothing').
st_cite(omnia_opera_quae_fecit_deus_perseverant_in_aeternum, 'dicitur Eccle. III. Didici quod omnia opera quae fecit Deus, perseverant in aeternum', 'it is written (Eccles. 3:14): "I have learned that all the works that God hath made continue for ever."').
st_cite(implicitum_quod_perseverat_in_aeternum_in_nihilum_non_redigitur, '(implicitum:) quod perseverat in aeternum, in nihilum non redigitur', '(implicit:) what continues for ever is not reduced to nothing').
st_cite(eorum_quae_a_deo_fiunt_quaedam_secundum_naturalem_cursum_quaedam_miraculose, 'eorum quae a Deo fiunt circa creaturam, quaedam proveniunt secundum naturalem cursum rerum; quaedam vero miraculose operatur praeter ordinem naturalem creaturis inditum', 'some of those things which God does in creatures occur in accordance with the natural course of things; others happen miraculously, and not in accordance with the natural order').
st_cite(nec_naturae_creaturarum_nec_gratiae_manifestatio_hoc_requirunt, 'creaturarum autem naturae hoc demonstrant, ut nulla earum in nihilum redigatur ... Redigere etiam aliquid in nihilum, non pertinet ad gratiae manifestationem', 'now the nature of creatures shows that none of them is annihilated ... Moreover, the annihilation of things does not pertain to the manifestation of grace').
st_cite(vel_sunt_immateriales_vel_remanent_semper_secundum_materiam, 'quia vel sunt immateriales, et sic in eis non est potentia ad non esse; vel sunt materiales, et sic saltem remanent semper secundum materiam, quae incorruptibilis est, utpote subiectum existens generationis et corruptionis', 'for, either they are immaterial, and therefore have no potentiality to non-existence; or they are material, and then they continue to exist, at least in matter, which is incorruptible, since it is the subject of generation and corruption').
st_cite(redigere_in_nihilum_non_pertinet_ad_gratiae_manifestationem, 'redigere etiam aliquid in nihilum, non pertinet ad gratiae manifestationem, cum magis per hoc divina potentia et bonitas ostendatur, quod res in esse conservat', 'moreover, the annihilation of things does not pertain to the manifestation of grace; since rather the power and goodness of God are manifested by the preservation of things in existence').
st_cite(quod_in_nihilum_redigerentur_huiusmodi_manifestationem_impediret, 'sed quod in nihilum redigerentur, huiusmodi manifestationem impediret, cum Dei potentia in hoc maxime ostendatur, quod res in esse conservat', 'but that they should be reduced to nothing would hinder that manifestation, since the power of God is conspicuously shown in His preserving all things in existence').
st_cite(ea_quae_non_habent_contrarium_perseverant_in_aeternum, 'et ideo ea quae non habent contrarium, quamvis habeant finitam virtutem, perseverant in aeternum', 'so things which have no contrary, although they have a finite power, continue to exist for ever').
st_cite(ea_quae_non_habent_contrarium_habent_finitam_virtutem, 'ea quae non habent contrarium, quamvis habeant finitam virtutem', 'things which have no contrary, although they have a finite power').
st_cite(formae_et_accidentia_non_omnino_in_nihilum_rediguntur, 'et tamen eo modo quo sunt, non omnino in nihilum rediguntur; non quia aliqua pars eorum remaneat, sed remanent in potentia materiae vel subiecti', 'yet so far as their mode of existence is concerned, they are not entirely reduced to nothingness; not that any part of them survives, but that they remain in the potentiality of the matter, or of the subject').
