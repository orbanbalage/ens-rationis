/*  summa/prima_pars/q105.pl -- I q.105, the change of creatures by God.

    De mutatione creaturarum a Deo: God can move matter immediately to
    the form (a.1) and move any body immediately (a.2); He moves the
    created intellect (a.3) and the created will (a.4); He works in
    every agent, and things keep their own operation (a.5); He can act
    outside the order of secondary causes, but not against the order as
    it depends on Himself (a.6); what He does outside the causes known
    to us is a miracle (a.7), and one miracle is greater than another
    (a.8).  Texts are in summa/data/prima_pars/q105.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum Deus possit immediate movere materiam ad formam.

conclusio(st(i, 105, 1), prop(a, god, able_to_move_matter_to_form_immediately)).

%   Obj 1: only a form in matter makes a form in this matter, since like
%   makes like; and God is not a form in matter.
ratio(st(i, 105, 1), obj(1),
      [ formam_in_hac_materia_nihil_facere_potest_nisi_forma_quae_est_in_materia - prop(a, able_to_move_matter_to_form_immediately, a_form_existing_in_matter),
        deus_non_est_forma_in_materia - prop(e, god, a_form_existing_in_matter) ],
      prop(e, god, able_to_move_matter_to_form_immediately)).
%   Obj 2: an agent related to many produces none of them unless
%   determined by another; the divine power is the universal cause.
ratio(st(i, 105, 1), obj(2),
      [ agens_quod_se_habet_ad_multa_nullum_producet_nisi_determinetur - prop(e, universal_cause_of_all_things, able_to_imprint_a_determinate_form_on_matter),
        virtus_divina_est_universalis_causa_omnium - prop(a, god, universal_cause_of_all_things) ],
      prop(e, god, able_to_imprint_a_determinate_form_on_matter)).
%   Obj 3: determinate being depends on determinate particular causes,
%   and the determinate being of a thing is by its proper form.
ratio(st(i, 105, 1), obj(3),
      [ esse_determinatum_per_propriam_formam_dependet_a_causis_particularibus - prop(a, able_to_produce_determinate_effects_by_himself, a_particular_cause),
        esse_commune_dependet_a_prima_causa_universali - prop(e, god, a_particular_cause) ],
      prop(e, god, able_to_produce_determinate_effects_by_himself)).
ratio(st(i, 105, 1), sed_contra,
      [ formavit_deus_hominem_de_limo_terrae_immediate_movens_materiam - prop(a, god, able_to_move_matter_to_form_immediately) ],
      prop(a, god, able_to_move_matter_to_form_immediately)).
%   What is in passive potency can be brought to act by the active
%   power that contains it under its power; and matter, produced by God,
%   is under the divine power.  To bring it to act is to move it to the
%   form, for the form is the act of matter.
ratio(st(i, 105, 1), respondeo,
      [ materia_continetur_sub_potestate_divina_utpote_a_deo_producta - prop(a, god, an_active_power_containing_matter_under_its_power),
        ens_in_potentia_passiva_reduci_potest_in_actum_a_potentia_activa_quae_eam_continet - prop(a, an_active_power_containing_matter_under_its_power, able_to_move_matter_to_form_immediately) ],
      prop(a, god, able_to_move_matter_to_form_immediately)).
%   Ad 1: the effect is like its cause either in species or by virtual
%   containment; God's power extends to matter and form, so, like the
%   generating composite, He can move matter to the form, though He is no
%   form in matter.
ratio(st(i, 105, 1), ad(1),
      [ deus_non_est_forma_in_materia - prop(e, god, a_form_existing_in_matter),
        sicut_compositum_generans_potest_movere_materiam_ad_formam_ita_et_deus - prop(a, god, able_to_move_matter_to_form_immediately) ],
      prop(o, able_to_move_matter_to_form_immediately, a_form_existing_in_matter)).
%   Ad 2: the argument would hold if God acted by natural necessity; but
%   He acts by intellect and will, knowing the proper natures of all
%   forms, so He can imprint this or that form.
ratio(st(i, 105, 1), ad(2),
      [ virtus_divina_est_universalis_causa_omnium - prop(a, god, universal_cause_of_all_things),
        deus_potest_determinate_hanc_vel_illam_formam_materiae_imprimere - prop(a, god, able_to_imprint_a_determinate_form_on_matter) ],
      prop(i, universal_cause_of_all_things, able_to_imprint_a_determinate_form_on_matter)).
%   Ad 3: that secondary causes are ordered to determinate effects is
%   from God; so He can also produce such effects by Himself.
ratio(st(i, 105, 1), ad(3),
      [ esse_commune_dependet_a_prima_causa_universali - prop(e, god, a_particular_cause),
        deus_potest_etiam_determinatos_effectus_producere_per_seipsum - prop(a, god, able_to_produce_determinate_effects_by_himself) ],
      prop(o, able_to_produce_determinate_effects_by_himself, a_particular_cause)).

solutio(st(i, 105, 1), 1, nego(formam_in_hac_materia_nihil_facere_potest_nisi_forma_quae_est_in_materia)).
solutio(st(i, 105, 1), 2, nego(agens_quod_se_habet_ad_multa_nullum_producet_nisi_determinetur)).
solutio(st(i, 105, 1), 3, nego(esse_determinatum_per_propriam_formam_dependet_a_causis_particularibus)).

st_cite(formam_in_hac_materia_nihil_facere_potest_nisi_forma_quae_est_in_materia, 'sicut enim probat philosophus in VII Metaphys., formam in hac materia nihil facere potest nisi forma quae est in materia, quia simile facit sibi simile', 'for as the Philosopher proves (Metaph. vii, Did. vi, 8), nothing can bring a form into any particular matter, except that form which is in matter; because, like begets like').
st_cite(deus_non_est_forma_in_materia, 'sed Deus non est forma in materia', 'but God is not a form in matter').
st_cite(agens_quod_se_habet_ad_multa_nullum_producet_nisi_determinetur, 'si aliquod agens se habeat ad multa, nullum eorum producet, nisi determinetur ad ipsum per aliquid aliud ... Ergo non potest producere aliquam particularem formam, nisi mediante aliquo particulari agente', 'any agent inclined to several effects will produce none of them, unless it is determined to a particular one by some other cause ... Therefore it cannot produce any particular form, except by means of a particular agent').
st_cite(virtus_divina_est_universalis_causa_omnium, 'sed virtus divina est universalis causa omnium', 'but the Divine power is the universal cause of all things').
st_cite(esse_determinatum_per_propriam_formam_dependet_a_causis_particularibus, 'ita esse determinatum dependet a determinatis causis particularibus, ut supra habitum est. Sed determinatum esse alicuius rei est per propriam eius formam', 'so determinate being depends on determinate particular causes; as we have seen above ... But the determinate being of a particular thing is from its own form').
st_cite(esse_commune_dependet_a_prima_causa_universali, 'sicut esse commune dependet a prima causa universali', 'as universal being depends on the first universal cause').
st_cite(formavit_deus_hominem_de_limo_terrae_immediate_movens_materiam, 'dicitur Gen. II, formavit Deus hominem de limo terrae', 'it is written (Gn. 2:7): "God formed man of the slime of the earth."').
st_cite(materia_continetur_sub_potestate_divina_utpote_a_deo_producta, 'cum igitur materia contineatur sub potestate divina, utpote a Deo producta, potest reduci in actum per divinam potentiam', 'therefore, since the Divine power extends over matter, as produced by God, it can be reduced to act by the Divine power').
st_cite(ens_in_potentia_passiva_reduci_potest_in_actum_a_potentia_activa_quae_eam_continet, 'quia ens in potentia passiva reduci potest in actum, a potentia activa quae eam sub sua potestate continet ... Et hoc est moveri materiam ad formam, quia forma nihil aliud est quam actus materiae', 'because whatever is in passive potentiality can be reduced to act by the active power which extends over that potentiality ... and this is what is meant by matter being moved to a form; for a form is nothing else but the act of matter').
st_cite(sicut_compositum_generans_potest_movere_materiam_ad_formam_ita_et_deus, 'virtus autem Dei se extendit ad formam et materiam ... Unde sicut compositum generans potest movere materiam ad formam generando compositum sibi simile, ita et Deus', 'now the power of God extends to both matter and form ... Therefore just as the composite generator can move matter to a form by generating a composite thing like itself; so also can God').
st_cite(deus_potest_determinate_hanc_vel_illam_formam_materiae_imprimere, 'sed quia agit per voluntatem et intellectum, qui cognoscit rationes proprias omnium formarum, et non solum universales; inde est quod potest determinate hanc vel illam formam materiae imprimere', 'but since He acts by His will and intellect, which knows the particular and not only the universal natures of all forms, it follows that He can determinately imprint this or that form on matter').
st_cite(deus_potest_etiam_determinatos_effectus_producere_per_seipsum, 'hoc ipsum quod causae secundae ordinantur ad determinatos effectus est illis a Deo. Unde Deus, quia alias causas ordinat ad determinatos effectus, potest etiam determinatos effectus producere per seipsum', 'the fact that secondary causes are ordered to determinate effects is due to God; wherefore since God ordains other causes to certain effects He can also produce certain effects by Himself without any other cause').

%   ================================================================
%   a.2  Utrum Deus possit movere corpus immediate.

conclusio(st(i, 105, 2), prop(a, god, able_to_move_any_body_immediately)).

%   Obj 1: mover and moved must be together, so in contact; and there is
%   no contact with God (Dionysius).
ratio(st(i, 105, 2), obj(1),
      [ oportet_esse_contactum_quendam_moventis_et_moti - prop(a, able_to_move_any_body_immediately, touching_the_body_it_moves),
        dei_non_est_aliquis_tactus - prop(e, god, touching_the_body_it_moves) ],
      prop(e, god, able_to_move_any_body_immediately)).
%   Obj 2: God, the unmoved mover, moves as the apprehended desirable,
%   which only an intellect apprehends, and a body is no intellect.
ratio(st(i, 105, 2), obj(2),
      [ movet_deus_sicut_desideratum_et_apprehensum - prop(a, god, moving_only_as_desired_and_apprehended_by_what_it_moves),
        non_apprehenditur_nisi_ab_intellectu_qui_non_est_corpus - prop(e, moving_only_as_desired_and_apprehended_by_what_it_moves, able_to_move_any_body_immediately) ],
      prop(e, god, able_to_move_any_body_immediately)).
%   Obj 3: an infinite power moves in an instant, and no body can be
%   moved in an instant; and God's power is infinite.
ratio(st(i, 105, 2), obj(3),
      [ potentia_dei_est_infinita - prop(a, god, having_an_infinite_power),
        corpus_non_potest_immediate_moveri_a_potentia_infinita - prop(e, having_an_infinite_power, able_to_move_any_body_immediately) ],
      prop(e, god, able_to_move_any_body_immediately)).
ratio(st(i, 105, 2), sed_contra,
      [ opera_sex_dierum_in_quibus_continetur_motus_corporum_deus_fecit_immediate - prop(a, god, able_to_move_any_body_immediately) ],
      prop(a, god, able_to_move_any_body_immediately)).
%   It belongs to the same cause to imprint a form, to dispose to it and
%   to give the movement that follows it; and God can imprint the form
%   in matter immediately (a.1).
ratio(st(i, 105, 2), respondeo,
      [ cum_deus_possit_immediate_formam_materiae_imprimere - prop(a, god, able_to_move_matter_to_form_immediately),
        eiusdem_est_imprimere_formam_et_disponere_ad_formam_et_dare_motum - prop(a, able_to_move_matter_to_form_immediately, able_to_move_any_body_immediately) ],
      prop(a, god, able_to_move_any_body_immediately)).
%   Ad 3: the Philosopher's argument holds of an infinite power in a
%   magnitude, which moves by necessity of nature; a power not in a
%   magnitude is an intelligent one, which works in its effects as befits
%   them, and so moves a body in time.
ratio(st(i, 105, 2), ad(3),
      [ potentia_dei_est_infinita - prop(a, god, having_an_infinite_power),
        virtus_quae_non_est_in_magnitudine_operatur_in_effectibus_secundum_quod_eis_convenit - prop(a, god, able_to_move_any_body_immediately) ],
      prop(i, having_an_infinite_power, able_to_move_any_body_immediately)).
%   Ad 2: God moves as desired and known, but not always as desired and
%   understood by what is moved: as desired and known by Himself.
ratio(st(i, 105, 2), ad(2),
      [ non_oportet_quod_semper_moveat_sicut_desideratum_ab_eo_quod_movetur - prop(e, god, moving_only_as_desired_and_apprehended_by_what_it_moves) ],
      prop(e, god, moving_only_as_desired_and_apprehended_by_what_it_moves)).

solutio(st(i, 105, 2), 1, distinguo(dei_non_est_aliquis_tactus, sensus(tactu_corporali_vel_ut_tangatur), sensus(tactu_virtuali_tangendo_movendo_creaturas))).
solutio(st(i, 105, 2), 2, nego(movet_deus_sicut_desideratum_et_apprehensum)).
solutio(st(i, 105, 2), 3, nego(corpus_non_potest_immediate_moveri_a_potentia_infinita)).

st_cite(oportet_esse_contactum_quendam_moventis_et_moti, 'cum enim movens et motum oporteat esse simul, ut probatur in VII Physic., oportet esse contactum quendam moventis et moti', 'for as the mover and the moved must exist simultaneously, as the Philosopher says (Phys. vii, 2), it follows that there must be some contact between the mover and moved').
st_cite(dei_non_est_aliquis_tactus, 'sed non potest esse contactus Dei, et corporis alicuius, dicit enim Dionysius, in I cap. de Div. Nom., quod Dei non est aliquis tactus', 'but there can be no contact between God and a body; for Dionysius says (Div. Nom. 1): "There is no contact with God."').
st_cite(movet_deus_sicut_desideratum_et_apprehensum, 'Deus est movens non motum. Tale autem est appetibile apprehensum. Movet igitur Deus sicut desideratum et apprehensum', 'God is the mover unmoved. But such also is the desirable object when apprehended. Therefore God moves as the object of desire and apprehension').
st_cite(non_apprehenditur_nisi_ab_intellectu_qui_non_est_corpus, 'sed non apprehenditur nisi ab intellectu, qui non est corpus, nec virtus corporis', 'but He cannot be apprehended except by the intellect, which is neither a body nor a corporeal power').
st_cite(potentia_dei_est_infinita, 'potentia autem Dei est infinita', 'but God''s power is infinite').
st_cite(corpus_non_potest_immediate_moveri_a_potentia_infinita, 'philosophus probat in VIII Physic., quod potentia infinita movet in instanti. Sed impossibile est aliquod corpus in instanti moveri ... Ergo corpus non potest immediate moveri a potentia infinita', 'the Philosopher proves (Phys. viii, 10) that an infinite power moves instantaneously. But it is impossible for a body to be moved in one instant ... Therefore a body cannot be moved immediately by an infinite power').
st_cite(opera_sex_dierum_in_quibus_continetur_motus_corporum_deus_fecit_immediate, 'opera sex dierum Deus fecit immediate; in quibus continetur motus corporum, ut patet per hoc quod dicitur Gen. I, congregentur aquae in locum unum. Ergo Deus immediate potest movere corpus', 'God produced the works of the six days immediately among which is included the movements of bodies, as is clear from Gn. 1:9 "Let the waters be gathered together into one place."').
st_cite(cum_deus_possit_immediate_formam_materiae_imprimere, 'cum igitur Deus possit immediate formam materiae imprimere', 'therefore, as God can imprint form immediately in matter').
st_cite(eiusdem_est_imprimere_formam_et_disponere_ad_formam_et_dare_motum, 'eiusdem autem est imprimere formam, et disponere ad formam, et dare motum consequentem formam ... Cum igitur Deus possit immediate formam materiae imprimere, consequens est ut possit, secundum quemcumque motum, corpus quodcumque movere', 'now it belongs to the same cause, to imprint a form, to dispose to that form, and to give the movement which results from that form ... Therefore, as God can imprint form immediately in matter, it follows that He can move any body whatever in respect of any movement whatever').
st_cite(virtus_quae_non_est_in_magnitudine_operatur_in_effectibus_secundum_quod_eis_convenit, 'sed virtus quae non est in magnitudine, est virtus alicuius intelligentis, qui operatur in effectibus secundum quod eis convenit. Et ideo, cum corpori non possit esse conveniens moveri in non tempore, non sequitur quod moveat in non tempore', 'on the other hand, a power which is not in bulk is the power of an intelligent being, which operates in its effects according to what is fitting to them; and therefore, since it cannot be fitting for a body to be moved without time, it does not follow that it moves without time').
st_cite(non_oportet_quod_semper_moveat_sicut_desideratum_ab_eo_quod_movetur, 'movet Deus sicut desideratum et intellectum. Sed non oportet quod semper moveat sicut desideratum et intellectum ab eo quod movetur; sed sicut desideratum et notum a seipso', 'God moves as the object of desire and apprehension; but it does not follow that He always moves as being desired and apprehended by that which is moved; but as being desired and known by Himself').

%   ================================================================
%   a.3  Utrum Deus moveat immediate intellectum creatum.

conclusio(st(i, 105, 3), prop(a, created_intellect, moved_by_god)).

%   Obj 1: the action of the intellect is from the intellect it is in,
%   and the action of what is moved by another is from the mover.
ratio(st(i, 105, 3), obj(1),
      [ actio_intellectus_est_ab_eo_in_quo_est - prop(a, created_intellect, one_whose_action_is_from_that_in_which_it_is),
        actio_eius_quod_movetur_ab_alio_non_est_ab_eo_in_quo_est - prop(e, one_whose_action_is_from_that_in_which_it_is, moved_by_god) ],
      prop(e, created_intellect, moved_by_god)).
%   Obj 2: what has in itself a sufficient principle of its motion is not
%   moved by another, and the intelligible light is such a principle.
ratio(st(i, 105, 3), obj(2),
      [ id_quod_habet_in_se_principium_sufficiens_sui_motus_non_movetur_ab_alio - prop(e, having_in_itself_a_sufficient_principle_of_its_motion, moved_by_god),
        sufficiens_principium_intelligendi_est_lumen_intelligibile_inditum_intellectui - prop(a, created_intellect, having_in_itself_a_sufficient_principle_of_its_motion) ],
      prop(e, created_intellect, moved_by_god)).
%   Obj 3: the intellect is moved by the intelligible, as the sense by
%   the sensible; and God is not intelligible to us.
ratio(st(i, 105, 3), obj(3),
      [ sicut_sensus_movetur_a_sensibili_ita_intellectus_ab_intelligibili - prop(a, moved_by_god, one_to_which_god_is_intelligible),
        deus_non_est_intelligibilis_nobis_sed_nostrum_intellectum_excedit - prop(e, created_intellect, one_to_which_god_is_intelligible) ],
      prop(e, created_intellect, moved_by_god)).
%   Sed contra: the teacher moves the intellect of the learner, and God
%   teaches man knowledge.
ratio(st(i, 105, 3), sed_contra,
      [ docens_movet_intellectum_addiscentis - prop(a, taught_by_god, moved_by_god),
        deus_docet_hominem_scientiam - prop(a, created_intellect, taught_by_god) ],
      prop(a, created_intellect, moved_by_god)).
%   To move the intellect is to give it the power of understanding or to
%   imprint on it the likeness of the thing understood; and God, the
%   first intelligent, gives every intellect its power.
ratio(st(i, 105, 3), respondeo(1),
      [ ab_ipso_est_omnis_virtus_intelligendi - prop(a, created_intellect, receiving_from_god_the_power_of_understanding),
        dicitur_aliquid_movere_intellectum_sive_det_virtutem_sive_imprimat_similitudinem - prop(a, receiving_from_god_the_power_of_understanding, moved_by_god) ],
      prop(a, created_intellect, moved_by_god)).
%   And the intelligible types of all things exist first in God and are
%   derived from Him into other intellects: He imprints the species.
ratio(st(i, 105, 3), respondeo(2),
      [ deus_imprimit_intellectui_creato_species_intelligibiles - prop(a, created_intellect, receiving_intelligible_species_from_god),
        dicitur_aliquid_movere_intellectum_quod_imprimit_ei_similitudinem_rei_intellectae - prop(a, receiving_intelligible_species_from_god, moved_by_god) ],
      prop(a, created_intellect, moved_by_god)).
%   Ad 3: God moves the created intellect, and yet is not intelligible to
%   it, for the likenesses He imprints do not suffice to know Him through
%   His essence.
ratio(st(i, 105, 3), ad(3),
      [ deus_non_est_intelligibilis_nobis_sed_nostrum_intellectum_excedit - prop(e, created_intellect, one_to_which_god_is_intelligible),
        movet_intellectum_creatum_cum_tamen_non_sit_ei_intelligibilis - prop(a, created_intellect, moved_by_god) ],
      prop(o, moved_by_god, one_to_which_god_is_intelligible)).

solutio(st(i, 105, 3), 1, distinguo(actio_intellectus_est_ab_eo_in_quo_est, sensus(sicut_a_causa_secunda), sensus(ita_quod_non_sit_a_deo_sicut_a_causa_prima))).
solutio(st(i, 105, 3), 2, distinguo(sufficiens_principium_intelligendi_est_lumen_intelligibile_inditum_intellectui, sensus(principium_sufficiens_secundarium_a_primo_dependens), sensus(principium_a_nullo_dependens))).
solutio(st(i, 105, 3), 3, nego(sicut_sensus_movetur_a_sensibili_ita_intellectus_ab_intelligibili)).

st_cite(actio_intellectus_est_ab_eo_in_quo_est, 'actio enim intellectus est ab eo in quo est, non enim transit in exteriorem materiam', 'for the action of the intellect is governed by its own subject; since it does not pass into external matter').
st_cite(actio_eius_quod_movetur_ab_alio_non_est_ab_eo_in_quo_est, 'actio autem eius quod movetur ab alio, non est ab eo in quo est, sed a movente. Non ergo intellectus movetur ab alio. Et ita videtur quod Deus non possit movere intellectum', 'but the action of what is moved by another does not proceed from that wherein it is; but from the mover. Therefore the intellect is not moved by another; and so apparently God cannot move the created intellect').
st_cite(id_quod_habet_in_se_principium_sufficiens_sui_motus_non_movetur_ab_alio, 'id quod habet in se principium sufficiens sui motus, non movetur ab alio', 'anything which in itself is a sufficient principle of movement, is not moved by another').
st_cite(sufficiens_principium_intelligendi_est_lumen_intelligibile_inditum_intellectui, 'sed motus intellectus est ipsum intelligere eius ... Sufficiens autem principium intelligendi est lumen intelligibile inditum intellectui', 'but the movement of the intellect is its act of understanding ... But the intellectual light which is natural to the soul, is a sufficient principle of understanding').
st_cite(sicut_sensus_movetur_a_sensibili_ita_intellectus_ab_intelligibili, 'sicut sensus movetur a sensibili, ita intellectus ab intelligibili', 'as the senses are moved by the sensible, so the intellect is moved by the intelligible').
st_cite(deus_non_est_intelligibilis_nobis_sed_nostrum_intellectum_excedit, 'sed Deus non est intelligibilis nobis, sed nostrum intellectum excedit', 'but God is not intelligible to us, and exceeds the capacity of our intellect').
st_cite(docens_movet_intellectum_addiscentis, 'docens movet intellectum addiscentis', 'the teacher moves the intellect of the one taught').
st_cite(deus_docet_hominem_scientiam, 'sed Deus docet hominem scientiam, sicut dicitur in Psalmo', 'but it is written (Ps. 93:10) that God "teaches man knowledge."').
st_cite(ab_ipso_est_omnis_virtus_intelligendi, 'unde cum primum in quolibet ordine sit causa eorum quae consequuntur, sequitur quod ab ipso sit omnis virtus intelligendi', 'therefore since in each order the first is the cause of all that follows, we must conclude that from Him proceeds all intellectual power').
st_cite(dicitur_aliquid_movere_intellectum_sive_det_virtutem_sive_imprimat_similitudinem, 'dicitur ergo aliquid movere intellectum, sive det intelligenti virtutem ad intelligendum, sive imprimat ei similitudinem rei intellectae', 'so a thing is said to move the intellect, whether it gives to him who understands the power of understanding; or impresses on him the likeness of the thing understood').
st_cite(deus_imprimit_intellectui_creato_species_intelligibiles, 'sicut enim omnes rationes rerum intelligibiles primo existunt in Deo ... et inquantum imprimit ei species intelligibiles', 'for as the intelligible types of everything exist first of all in God, and are derived from Him by other intellects in order that these may actually understand ... and impresses on the created intellect the intelligible species').
st_cite(dicitur_aliquid_movere_intellectum_quod_imprimit_ei_similitudinem_rei_intellectae, 'dicitur ergo aliquid movere intellectum ... sive imprimat ei similitudinem rei intellectae', 'so a thing is said to move the intellect ... or impresses on him the likeness of the thing understood').
st_cite(movet_intellectum_creatum_cum_tamen_non_sit_ei_intelligibilis, 'sed similitudines quas Deus imprimit intellectui creato, non sufficiunt ad ipsum Deum intelligendum per essentiam ... Unde movet intellectum creatum, cum tamen non sit ei intelligibilis', 'but the likenesses which God impresses on the created intellect are not sufficient to enable the created intellect to understand Him through His Essence ... Hence He moves the created intellect, and yet He cannot be intelligible to it').

%   ================================================================
%   a.4  Utrum Deus possit movere voluntatem creatam.

conclusio(st(i, 105, 4), prop(a, voluntas_creata, moved_by_god)).

%   Obj 1: whatever is moved from without is forced, and the will cannot
%   be forced.
ratio(st(i, 105, 4), obj(1),
      [ omne_quod_movetur_ab_extrinseco_cogitur - prop(a, moved_by_another, forced),
        voluntas_non_potest_cogi - prop(e, voluntas_creata, forced) ],
      prop(e, voluntas_creata, moved_by_another)).
%   Obj 2: to be moved voluntarily is to be moved of oneself and not by
%   another; God cannot make contradictories true together.
ratio(st(i, 105, 4), obj(2),
      [ voluntas_movetur_voluntarie - prop(a, voluntas_creata, moved_of_itself),
        voluntarie_moveri_est_ex_se_moveri_et_non_ab_alio - prop(e, moved_of_itself, moved_by_another) ],
      prop(e, voluntas_creata, moved_by_another)).
%   Obj 3: movement is ascribed to the mover rather than to the moved;
%   if God moved the will, voluntary works would not be imputed for
%   merit or demerit, which is false.
ratio(st(i, 105, 4), obj(3),
      [ si_deus_moveat_voluntatem_opera_voluntaria_non_imputentur_ad_meritum - if(prop(a, voluntas_creata, moved_by_god), prop(a, voluntas_creata, one_whose_works_are_not_imputed_for_merit_or_demerit)),
        hoc_autem_est_falsum_quod_opera_voluntaria_non_imputentur - prop(e, voluntas_creata, one_whose_works_are_not_imputed_for_merit_or_demerit) ],
      prop(o, voluntas_creata, moved_by_god)).
ratio(st(i, 105, 4), sed_contra,
      [ deus_est_qui_operatur_in_nobis_velle_et_perficere - prop(a, voluntas_creata, moved_by_god) ],
      prop(a, voluntas_creata, moved_by_god)).
%   The passive power of the will extends to the universal good, and God
%   alone is the universal good: He alone fills the will and moves it
%   sufficiently as its object.
ratio(st(i, 105, 4), respondeo(1),
      [ obiectum_voluntatis_est_bonum_universale - prop(a, voluntas_creata, one_whose_object_is_the_universal_good),
        solus_deus_est_bonum_universale_unde_ipse_solus_sufficienter_movet_voluntatem_ut_obiectum - prop(a, one_whose_object_is_the_universal_good, moved_sufficiently_as_by_its_object_by_god_alone) ],
      prop(a, voluntas_creata, moved_sufficiently_as_by_its_object_by_god_alone)).
%   And to will is to be inclined to the universal good, and to incline
%   to it belongs to the first mover: so God moves the will, chiefly by
%   inclining it from within.
ratio(st(i, 105, 4), respondeo(2),
      [ velle_nihil_aliud_est_quam_inclinatio_in_bonum_universale - prop(a, voluntas_creata, inclined_to_the_universal_good),
        inclinare_in_bonum_universale_est_primi_moventis - prop(a, inclined_to_the_universal_good, moved_by_god) ],
      prop(a, voluntas_creata, moved_by_god)).
%   Ad 1: what is moved by another is forced only if against its own
%   inclination; God, giving the will its own inclination, does not
%   force it.
ratio(st(i, 105, 4), ad(1),
      [ voluntas_non_potest_cogi - prop(e, voluntas_creata, forced),
        deus_movendo_voluntatem_non_cogit_ipsam_quia_dat_ei_propriam_inclinationem - prop(a, voluntas_creata, moved_by_another) ],
      prop(o, moved_by_another, forced)).
%   Ad 2: to be moved of oneself is to be moved by an intrinsic
%   principle, which may be from an extrinsic one.
ratio(st(i, 105, 4), ad(2),
      [ voluntas_movetur_voluntarie - prop(a, voluntas_creata, moved_of_itself),
        principium_intrinsecum_potest_esse_ab_alio_principio_extrinseco - prop(a, voluntas_creata, moved_by_another) ],
      prop(i, moved_of_itself, moved_by_another)).
%   Ad 3: being moved by another does not exclude being moved of itself,
%   so merit and demerit remain.
ratio(st(i, 105, 4), ad(3),
      [ per_hoc_quod_movetur_ab_alio_non_excluditur_quin_moveatur_ex_se - prop(a, voluntas_creata, moved_of_itself) ],
      prop(a, voluntas_creata, moved_of_itself)).

solutio(st(i, 105, 4), 1, nego(omne_quod_movetur_ab_extrinseco_cogitur)).
solutio(st(i, 105, 4), 2, nego(voluntarie_moveri_est_ex_se_moveri_et_non_ab_alio)).
solutio(st(i, 105, 4), 3, nego(si_deus_moveat_voluntatem_opera_voluntaria_non_imputentur_ad_meritum)).

st_cite(omne_quod_movetur_ab_extrinseco_cogitur, 'omne enim quod movetur ab extrinseco, cogitur', 'for whatever is moved from without, is forced').
st_cite(voluntas_non_potest_cogi, 'sed voluntas non potest cogi', 'but the will cannot be forced').
st_cite(voluntas_movetur_voluntarie, 'nam voluntarie moveri est ex se moveri', 'for to be voluntarily moved means to be moved from within').
st_cite(voluntarie_moveri_est_ex_se_moveri_et_non_ab_alio, 'voluntarie moveri est ex se moveri, et non ab alio', 'to be voluntarily moved means to be moved from within, and not by another').
st_cite(si_deus_moveat_voluntatem_opera_voluntaria_non_imputentur_ad_meritum, 'motus magis attribuitur moventi quam mobili ... Si igitur Deus moveat voluntatem, sequitur quod opera voluntaria non imputentur homini ad meritum vel demeritum', 'movement is attributed to the mover rather than to the one moved ... Therefore, if God moves the will, it follows that voluntary actions are not imputed to man for reward or blame').
st_cite(hoc_autem_est_falsum_quod_opera_voluntaria_non_imputentur, 'hoc autem est falsum', 'but this is false').
st_cite(deus_est_qui_operatur_in_nobis_velle_et_perficere, 'dicitur ad Philipp. II, Deus est qui operatur in nobis velle et perficere', 'it is written (Phil. 2:13): "It is God who worketh in us').
st_cite(obiectum_voluntatis_est_bonum_universale, 'virtus autem passiva voluntatis se extendit ad bonum in universali, est enim eius obiectum bonum universale', 'now the potentiality of the will extends to the universal good; for its object is the universal good').
st_cite(solus_deus_est_bonum_universale_unde_ipse_solus_sufficienter_movet_voluntatem_ut_obiectum, 'quodlibet autem bonum creatum est quoddam particulare bonum, solus autem Deus est bonum universale. Unde ipse solus implet voluntatem, et sufficienter eam movet ut obiectum', 'but every created good is some particular good; God alone is the universal good. Whereas He alone fills the capacity of the will, and moves it sufficiently as its object').
st_cite(velle_nihil_aliud_est_quam_inclinatio_in_bonum_universale, 'velle enim nihil aliud est quam inclinatio quaedam in obiectum voluntatis, quod est bonum universale', 'for to will is nothing but to be inclined towards the object of the will, which is universal good').
st_cite(inclinare_in_bonum_universale_est_primi_moventis, 'inclinare autem in bonum universale est primi moventis cui proportionatur ultimus finis ... Unde utroque modo proprium est Dei movere voluntatem, sed maxime secundo modo, interius eam inclinando', 'but to incline towards the universal good belongs to the First Mover, to Whom the ultimate end is proportionate ... Wherefore in both ways it belongs to God to move the will; but especially in the second way by an interior inclination of the will').
st_cite(deus_movendo_voluntatem_non_cogit_ipsam_quia_dat_ei_propriam_inclinationem, 'illud quod movetur ab altero dicitur cogi, si moveatur contra inclinationem propriam ... Sic igitur Deus, movendo voluntatem, non cogit ipsam, quia dat ei eius propriam inclinationem', 'a thing moved by another is forced if moved against its natural inclination ... In like manner God, while moving the will, does not force it, because He gives the will its own natural inclination').
st_cite(principium_intrinsecum_potest_esse_ab_alio_principio_extrinseco, 'moveri voluntarie est moveri ex se, idest a principio intrinseco, sed illud principium intrinsecum potest esse ab alio principio extrinseco', 'to be moved voluntarily, is to be moved from within, that is, by an interior principle: yet this interior principle may be caused by an exterior principle').
st_cite(per_hoc_quod_movetur_ab_alio_non_excluditur_quin_moveatur_ex_se, 'sed quia per hoc quod movetur ab alio, non excluditur quin moveatur ex se, ut dictum est; ideo per consequens non tollitur ratio meriti vel demeriti', 'but since its being moved by another does not prevent its being moved from within itself, as we have stated (ad 2), it does not thereby forfeit the motive for merit or demerit').

%   ================================================================
%   a.5  Utrum Deus operetur in omni operante.

conclusio(st(i, 105, 5), prop(a, agens_creatum, one_in_whose_operation_god_works)).
conclusio(st(i, 105, 5), prop(a, agens_creatum, having_its_own_operation)).

%   Obj 1: no insufficiency is to be ascribed to God; if He works in
%   every agent He works sufficiently, and the created agent's work would
%   be superfluous.
ratio(st(i, 105, 5), obj(1),
      [ si_deus_operatur_in_omni_operante_superfluum_esset_quod_agens_creatum_operaretur - prop(a, one_in_whose_operation_god_works, one_whose_own_operation_would_be_superfluous),
        implicitum_operatio_agentis_creati_non_est_superflua - prop(e, agens_creatum, one_whose_own_operation_would_be_superfluous) ],
      prop(e, agens_creatum, one_in_whose_operation_god_works)).
%   Obj 2: one operation is not from two operators at once; if the
%   creature's operation is from God working in it, it is not from the
%   creature.
ratio(st(i, 105, 5), obj(2),
      [ una_operatio_non_est_simul_a_duobus_operantibus - prop(e, one_in_whose_operation_god_works, having_its_own_operation),
        si_operatio_creaturae_est_a_deo_in_creatura_operante - prop(a, agens_creatum, one_in_whose_operation_god_works) ],
      prop(e, agens_creatum, having_its_own_operation)).
%   Obj 3: the maker causes the operation of what it made by giving it
%   its form, and that is at the beginning, when He makes it.
ratio(st(i, 105, 5), obj(3),
      [ faciens_est_causa_operationis_facti_inquantum_dat_ei_formam_et_hoc_est_a_principio - prop(a, agens_creatum, one_whose_operation_god_causes_only_by_giving_it_its_power_when_he_makes_it),
        ergo_ulterius_non_operatur_in_creatura_operante - prop(e, one_whose_operation_god_causes_only_by_giving_it_its_power_when_he_makes_it, one_in_whose_operation_god_works) ],
      prop(e, agens_creatum, one_in_whose_operation_god_works)).
ratio(st(i, 105, 5), sed_contra,
      [ omnia_opera_nostra_operatus_es_in_nobis_domine - prop(a, agens_creatum, one_in_whose_operation_god_works) ],
      prop(a, agens_creatum, one_in_whose_operation_god_works)).
%   Against those who held that God alone works in things: everything
%   is for its operation, as matter for form and form for operation; so
%   created things would be in vain if they had no operation of their own.
ratio(st(i, 105, 5), respondeo(1),
      [ omnis_res_est_propter_suam_operationem - prop(a, agens_creatum, existing_for_the_sake_of_its_operation),
        res_creatae_viderentur_esse_frustra_si_propria_operatione_destituerentur - prop(a, existing_for_the_sake_of_its_operation, having_its_own_operation) ],
      prop(a, agens_creatum, having_its_own_operation)).
%   God works in every agent as the end: every operation is for some
%   good, and nothing is good except by likeness to the highest good.
ratio(st(i, 105, 5), respondeo(2),
      [ omnis_operatio_est_propter_aliquod_bonum_verum_vel_apparens - prop(a, agens_creatum, operating_for_some_good),
        nihil_est_bonum_nisi_secundum_quod_participat_similitudinem_summi_boni - prop(a, operating_for_some_good, one_of_whose_operation_god_is_the_cause_as_its_end) ],
      prop(a, agens_creatum, one_of_whose_operation_god_is_the_cause_as_its_end)).
%   As the first agent: where agents are ordered the second acts by the
%   power of the first, and so all act by the power of God.
ratio(st(i, 105, 5), respondeo(3),
      [ omnia_agunt_in_virtute_ipsius_dei - prop(a, agens_creatum, acting_by_the_power_of_god),
        ita_ipse_est_causa_actionum_omnium_agentium - prop(a, acting_by_the_power_of_god, one_in_whose_operation_god_works) ],
      prop(a, agens_creatum, one_in_whose_operation_god_works)).
%   As giving and preserving the form, the principle of action, as the
%   sun gives and keeps the light by which colours are seen; and since He
%   causes being, innermost in all things, He works in all intimately.
ratio(st(i, 105, 5), respondeo(4),
      [ deus_dat_formam_creaturis_agentibus_et_eas_tenet_in_esse - prop(a, agens_creatum, one_whose_form_god_gives_and_keeps_in_being),
        est_causa_actionum_sicut_conservans_formas_et_virtutes_rerum - prop(a, one_whose_form_god_gives_and_keeps_in_being, one_in_whose_operation_god_works) ],
      prop(a, agens_creatum, one_in_whose_operation_god_works)).
%   Ad 1: God works sufficiently as first agent, and the operation of
%   second agents is not superfluous.
ratio(st(i, 105, 5), ad(1),
      [ nec_propter_hoc_superfluit_operatio_secundorum_agentium - prop(e, agens_creatum, one_whose_own_operation_would_be_superfluous),
        deus_sufficienter_operatur_in_rebus_ad_modum_primi_agentis - prop(a, agens_creatum, one_in_whose_operation_god_works) ],
      prop(o, one_in_whose_operation_god_works, one_whose_own_operation_would_be_superfluous)).
%   Ad 2: one action is not from two agents of one order; but nothing
%   prevents one action from proceeding from a first and a second agent.
ratio(st(i, 105, 5), ad(2),
      [ eadem_actio_procedit_a_primo_agente - prop(a, agens_creatum, one_in_whose_operation_god_works),
        eadem_actio_procedit_a_secundo_agente - prop(a, agens_creatum, having_its_own_operation) ],
      prop(i, one_in_whose_operation_god_works, having_its_own_operation)).
%   Ad 3: God not only gives things their forms, but keeps them in
%   being, applies them to act and is the end of all actions.
ratio(st(i, 105, 5), ad(3),
      [ deus_non_solum_dat_formas_sed_conservat_et_applicat_ad_agendum - prop(e, agens_creatum, one_whose_operation_god_causes_only_by_giving_it_its_power_when_he_makes_it) ],
      prop(e, agens_creatum, one_whose_operation_god_causes_only_by_giving_it_its_power_when_he_makes_it)).

solutio(st(i, 105, 5), 1, nego(si_deus_operatur_in_omni_operante_superfluum_esset_quod_agens_creatum_operaretur)).
solutio(st(i, 105, 5), 2, nego(una_operatio_non_est_simul_a_duobus_operantibus)).
solutio(st(i, 105, 5), 3, nego(faciens_est_causa_operationis_facti_inquantum_dat_ei_formam_et_hoc_est_a_principio)).

st_cite(si_deus_operatur_in_omni_operante_superfluum_esset_quod_agens_creatum_operaretur, 'nulla enim insufficientia est Deo attribuenda. Si igitur Deus operatur in omni operante, sufficienter in quolibet operatur. Superfluum igitur esset quod agens creatum aliquid operaretur', 'for we must not attribute any insufficiency to God. If therefore God works in every agent, He works sufficiently in each one. Hence it would be superfluous for the created agent to work at all').
st_cite(implicitum_operatio_agentis_creati_non_est_superflua, '(implicitum:) operatio agentis creati superflua non est', '(implicit:) the operation of a created agent is not superfluous').
st_cite(una_operatio_non_est_simul_a_duobus_operantibus, 'una operatio non est simul a duobus operantibus, sicut nec unus numero motus potest esse duorum mobilium ... non potest esse simul a creatura', 'the same work cannot proceed at the same time from two sources; as neither can one and the same movement belong to two movable things ... it cannot at the same time proceed from the creature').
st_cite(si_operatio_creaturae_est_a_deo_in_creatura_operante, 'si igitur operatio creaturae est a Deo in creatura operante', 'therefore if the creature''s operation is from God operating in the creature').
st_cite(faciens_est_causa_operationis_facti_inquantum_dat_ei_formam_et_hoc_est_a_principio, 'faciens dicitur esse causa operationis facti, inquantum dat ei formam qua operatur. Si igitur Deus est causa operationis rerum factarum ab ipso, hoc erit inquantum dat eis virtutem operandi. Sed hoc est a principio, quando rem facit', 'the maker is the cause of the operation of the thing made, as giving it the form whereby it operates. Therefore, if God is the cause of the operation of things made by Him, this would be inasmuch as He gives them the power of operating. But this is in the beginning, when He makes them').
st_cite(ergo_ulterius_non_operatur_in_creatura_operante, 'ergo videtur quod ulterius non operetur in creatura operante', 'thus it seems that God does not operate any further in the operating creature').
st_cite(omnia_opera_nostra_operatus_es_in_nobis_domine, 'dicitur Isaiae XXVI, omnia opera nostra operatus es in nobis, domine', 'it is written (Is. 26:12): "Lord, Thou hast wrought all our works').
st_cite(omnis_res_est_propter_suam_operationem, 'cum omnis res sit propter suam operationem. Semper enim imperfectum est propter perfectius ... et sic operatio est finis rei creatae', 'since the purpose of everything is its operation. For the less perfect is always for the sake of the more perfect ... and thus operation is the end of the creature').
st_cite(res_creatae_viderentur_esse_frustra_si_propria_operatione_destituerentur, 'quinimmo omnes res creatae viderentur quodammodo esse frustra, si propria operatione destituerentur', 'indeed, all things created would seem, in a way, to be purposeless, if they lacked an operation proper to them').
st_cite(omnis_operatio_est_propter_aliquod_bonum_verum_vel_apparens, 'cum enim omnis operatio sit propter aliquod bonum verum vel apparens', 'for since every operation is for the sake of some good, real or apparent').
st_cite(nihil_est_bonum_nisi_secundum_quod_participat_similitudinem_summi_boni, 'nihil autem est vel apparet bonum, nisi secundum quod participat aliquam similitudinem summi boni, quod est Deus; sequitur quod ipse Deus sit cuiuslibet operationis causa ut finis', 'and nothing is good either really or apparently, except in as far as it participates in a likeness to the Supreme Good, which is God; it follows that God Himself is the cause of every operation as its end').
st_cite(omnia_agunt_in_virtute_ipsius_dei, 'si sint multa agentia ordinata, semper secundum agens agit in virtute primi, nam primum agens movet secundum ad agendum. Et secundum hoc, omnia agunt in virtute ipsius Dei', 'where there are several agents in order, the second always acts in virtue of the first; for the first agent moves the second to act. And thus all agents act in virtue of God Himself').
st_cite(ita_ipse_est_causa_actionum_omnium_agentium, 'et ita ipse est causa actionum omnium agentium', 'and therefore He is the cause of action in every agent').
st_cite(deus_dat_formam_creaturis_agentibus_et_eas_tenet_in_esse, 'sed etiam dat formam creaturis agentibus, et eas tenet in esse', 'but He also gives created agents their forms and preserves them in being').
st_cite(est_causa_actionum_sicut_conservans_formas_et_virtutes_rerum, 'unde non solum est causa actionum inquantum dat formam quae est principium actionis ... sed etiam sicut conservans formas et virtutes rerum', 'therefore He is the cause of action not only by giving the form which is the principle of action ... but also as preserving the forms and powers of things').
st_cite(nec_propter_hoc_superfluit_operatio_secundorum_agentium, 'nec propter hoc superfluit operatio secundorum agentium', 'but it does not follow from this that the operation of secondary agents is superfluous').
st_cite(deus_sufficienter_operatur_in_rebus_ad_modum_primi_agentis, 'Deus sufficienter operatur in rebus ad modum primi agentis', 'God works sufficiently in things as First Agent').
st_cite(eadem_actio_procedit_a_primo_agente, 'nihil prohibet quin una et eadem actio procedat a primo et secundo agente', 'but nothing hinders the same action from proceeding from a primary and a secondary agent').
st_cite(eadem_actio_procedit_a_secundo_agente, 'una actio non procedit a duobus agentibus unius ordinis, sed nihil prohibet quin una et eadem actio procedat a primo et secundo agente', 'one action does not proceed from two agents of the same order. But nothing hinders the same action from proceeding from a primary and a secondary agent').
st_cite(deus_non_solum_dat_formas_sed_conservat_et_applicat_ad_agendum, 'Deus non solum dat formas rebus, sed etiam conservat eas in esse, et applicat eas ad agendum, et est finis omnium actionum', 'God not only gives things their form, but He also preserves them in existence, and applies them to act, and is moreover the end of every action').

%   ================================================================
%   a.6  Utrum Deus possit facere aliquid praeter ordinem rebus inditum.

conclusio(st(i, 105, 6), prop(a, god, able_to_act_outside_the_order_of_secondary_causes)).
conclusio(st(i, 105, 6), prop(e, god, able_to_act_against_the_order_of_things_as_it_depends_on_the_first_cause)).

%   Obj 1: God does nothing against nature (Augustine), and what is
%   outside the order put in things seems to be against nature.
ratio(st(i, 105, 6), obj(1),
      [ hoc_videtur_esse_contra_naturam_quod_est_praeter_ordinem_naturaliter_rebus_inditum - prop(a, able_to_act_outside_the_order_of_secondary_causes, acting_against_nature),
        deus_conditor_omnium_naturarum_nihil_contra_naturam_facit - prop(e, god, acting_against_nature) ],
      prop(e, god, able_to_act_outside_the_order_of_secondary_causes)).
%   Obj 2: the order of nature is from God as is the order of justice,
%   and He can do nothing outside the order of justice.
ratio(st(i, 105, 6), obj(2),
      [ sicut_ordo_iustitiae_est_a_deo_ita_et_ordo_naturae - if(prop(e, god, able_to_act_outside_the_order_of_justice), prop(e, god, able_to_act_outside_the_order_of_secondary_causes)),
        deus_non_potest_facere_aliquid_praeter_ordinem_iustitiae - prop(e, god, able_to_act_outside_the_order_of_justice) ],
      prop(e, god, able_to_act_outside_the_order_of_secondary_causes)).
%   Obj 3: God established the order of nature; acting outside it, He
%   would seem changeable.
ratio(st(i, 105, 6), obj(3),
      [ si_praeter_ordinem_naturae_deus_aliquid_faciat_videtur_quod_sit_mutabilis - prop(a, able_to_act_outside_the_order_of_secondary_causes, mutable),
        quod_deus_sit_mutabilis_est_inconveniens - prop(e, god, mutable) ],
      prop(e, god, able_to_act_outside_the_order_of_secondary_causes)).
ratio(st(i, 105, 6), sed_contra,
      [ deus_aliquando_aliquid_facit_contra_solitum_cursum_naturae - prop(a, god, able_to_act_outside_the_order_of_secondary_causes) ],
      prop(a, god, able_to_act_outside_the_order_of_secondary_causes)).
%   The order of secondary causes is subject to God, proceeding from Him
%   not by necessity of nature but by the choice of His will; so He can
%   act outside it when He wills.
ratio(st(i, 105, 6), respondeo(1),
      [ ordini_secundarum_causarum_ipse_non_est_subiectus_sed_talis_ordo_ei_subiicitur - prop(a, god, a_cause_to_which_the_order_of_secondary_causes_is_subject),
        causa_superior_non_continetur_sub_ordine_causae_inferioris - prop(a, a_cause_to_which_the_order_of_secondary_causes_is_subject, able_to_act_outside_the_order_of_secondary_causes) ],
      prop(a, god, able_to_act_outside_the_order_of_secondary_causes)).
%   Against the order as it depends on the first cause He cannot act,
%   for He would act against His foreknowledge, will or goodness.
ratio(st(i, 105, 6), respondeo(2),
      [ contra_ordinem_prout_dependet_a_prima_causa_deus_facere_non_potest - prop(e, god, able_to_act_against_the_order_of_things_as_it_depends_on_the_first_cause) ],
      prop(e, god, able_to_act_against_the_order_of_things_as_it_depends_on_the_first_cause)).
%   Ad 1: what happens outside nature by the action of the agent on whom
%   the natural inclination depends is not against nature, as the tides;
%   so what God does outside the order He put in things is not against
%   nature.
ratio(st(i, 105, 6), ad(1),
      [ deus_conditor_omnium_naturarum_nihil_contra_naturam_facit - prop(e, god, acting_against_nature),
        si_deus_quid_praeter_hunc_ordinem_faciat_non_est_contra_naturam - prop(a, god, able_to_act_outside_the_order_of_secondary_causes) ],
      prop(o, able_to_act_outside_the_order_of_secondary_causes, acting_against_nature)).
%   Ad 2: the order of justice is by relation to the first cause, the
%   rule of all justice; so not alike.
ratio(st(i, 105, 6), ad(2),
      [ ordo_iustitiae_est_secundum_relationem_ad_causam_primam - prop(a, ordo_iustitiae, an_order_by_relation_to_the_first_cause) ],
      prop(a, ordo_iustitiae, an_order_by_relation_to_the_first_cause)).
%   Ad 3: God so put a certain order in things that He reserved to
%   Himself what He would sometimes do otherwise; so acting outside it He
%   does not change.
ratio(st(i, 105, 6), ad(3),
      [ quod_deus_sit_mutabilis_est_inconveniens - prop(e, god, mutable),
        deus_sic_rebus_ordinem_indidit_ut_sibi_reservaret_quid_aliter_esset_facturus - prop(a, god, able_to_act_outside_the_order_of_secondary_causes) ],
      prop(o, able_to_act_outside_the_order_of_secondary_causes, mutable)).

solutio(st(i, 105, 6), 1, nego(hoc_videtur_esse_contra_naturam_quod_est_praeter_ordinem_naturaliter_rebus_inditum)).
solutio(st(i, 105, 6), 2, nego(sicut_ordo_iustitiae_est_a_deo_ita_et_ordo_naturae)).
solutio(st(i, 105, 6), 3, nego(si_praeter_ordinem_naturae_deus_aliquid_faciat_videtur_quod_sit_mutabilis)).

st_cite(hoc_videtur_esse_contra_naturam_quod_est_praeter_ordinem_naturaliter_rebus_inditum, 'sed hoc videtur esse contra naturam, quod est praeter ordinem naturaliter rebus inditum', 'but that which is outside the natural order seems to be against nature').
st_cite(deus_conditor_omnium_naturarum_nihil_contra_naturam_facit, 'dicit enim Augustinus, XXVI contra Faustum, Deus, conditor et creator omnium naturarum, nihil contra naturam facit', 'for Augustine (Contra Faust. xxvi, 3) says: "God the Maker and Creator of each nature, does nothing against nature."').
st_cite(sicut_ordo_iustitiae_est_a_deo_ita_et_ordo_naturae, 'sicut ordo iustitiae est a Deo, ita et ordo naturae ... Ergo non potest facere aliquid praeter ordinem naturae', 'as the order of justice is from God, so is the order of nature ... Therefore He cannot do anything outside the order of nature').
st_cite(deus_non_potest_facere_aliquid_praeter_ordinem_iustitiae, 'sed Deus non potest facere aliquid praeter ordinem iustitiae, faceret enim tunc aliquid iniustum', 'but God cannot do anything outside the order of justice; for then He would do something unjust').
st_cite(si_praeter_ordinem_naturae_deus_aliquid_faciat_videtur_quod_sit_mutabilis, 'ordinem naturae Deus instituit. Si igitur praeter ordinem naturae Deus aliquid faciat, videtur quod ipse sit mutabilis', 'God established the order of nature. Therefore it God does anything outside the order of nature, it would seem that He is changeable').
st_cite(quod_deus_sit_mutabilis_est_inconveniens, 'quod est inconveniens', 'which cannot be said').
st_cite(deus_aliquando_aliquid_facit_contra_solitum_cursum_naturae, 'Augustinus dicit, XXVI contra Faustum, quod Deus aliquando aliquid facit contra solitum cursum naturae', 'Augustine says (Contra Faust. xxvi, 3): "God sometimes does things which are contrary to the ordinary course of nature."').
st_cite(ordini_secundarum_causarum_ipse_non_est_subiectus_sed_talis_ordo_ei_subiicitur, 'quia ordini secundarum causarum ipse non est subiectus, sed talis ordo ei subiicitur, quasi ab eo procedens non per necessitatem naturae, sed per arbitrium voluntatis', 'for He is not subject to the order of secondary causes; but, on the contrary, this order is subject to Him, as proceeding from Him, not by a natural necessity, but by the choice of His own will').
st_cite(causa_superior_non_continetur_sub_ordine_causae_inferioris, 'unde causa superior non continetur sub ordine causae inferioris, sed e converso ... Unde et potest praeter hunc ordinem institutum agere, cum voluerit', 'wherefore a higher cause is not subjected to a cause of a lower order; but conversely ... Wherefore God can do something outside this order created by Him, when He chooses').
st_cite(contra_ordinem_prout_dependet_a_prima_causa_deus_facere_non_potest, 'si ergo ordo rerum consideretur prout dependet a prima causa, sic contra rerum ordinem Deus facere non potest, sic enim si faceret, faceret contra suam praescientiam aut voluntatem aut bonitatem', 'if therefore we consider the order of things depending on the first cause, God cannot do anything against this order; for, if He did so, He would act against His foreknowledge, or His will, or His goodness').
st_cite(si_deus_quid_praeter_hunc_ordinem_faciat_non_est_contra_naturam, 'cum igitur naturae ordo sit a Deo rebus inditus, si quid praeter hunc ordinem faciat, non est contra naturam', 'therefore since the order of nature is given to things by God; if He does anything outside this order, it is not against nature').
st_cite(ordo_iustitiae_est_secundum_relationem_ad_causam_primam, 'ordo iustitiae est secundum relationem ad causam primam, quae est regula omnis iustitiae', 'the order of justice arises by relation to the First Cause, Who is the rule of all justice').
st_cite(deus_sic_rebus_ordinem_indidit_ut_sibi_reservaret_quid_aliter_esset_facturus, 'Deus sic rebus certum ordinem indidit, ut tamen sibi reservaret quid ipse aliquando aliter ex causa esset facturus. Unde cum praeter hunc ordinem agit, non mutatur', 'God fixed a certain order in things in such a way that at the same time He reserved to Himself whatever he intended to do otherwise than by a particular cause. So when He acts outside this order, He does not change').

%   ================================================================
%   a.7  Utrum omnia quae Deus facit praeter ordinem naturalem rerum
%        sint miracula.

conclusio(st(i, 105, 7), prop(a, done_by_god_outside_the_order_of_nature, a_miracle)).

%   Obj 1: creation, the creation of souls and the justification of the
%   ungodly are done by God outside the natural order, and are not called
%   miracles.
ratio(st(i, 105, 7), obj(1),
      [ haec_miracula_non_dicuntur - prop(e, creatio_vel_iustificatio_impii, a_miracle),
        creatio_et_iustificatio_impii_fiunt_a_deo_praeter_ordinem_naturalem - prop(a, creatio_vel_iustificatio_impii, done_by_god_outside_the_order_of_nature) ],
      prop(o, done_by_god_outside_the_order_of_nature, a_miracle)).
%   Obj 2: a miracle is something arduous and unusual, above the faculty
%   of nature and the hope of the one who wonders; and the healing of
%   the sick is none of these.
ratio(st(i, 105, 7), obj(2),
      [ miraculum_dicitur_aliquid_arduum_et_insolitum_supra_facultatem_naturae_et_spem - prop(a, a_miracle, arduous_and_unusual_above_the_faculty_of_nature_and_the_hope_of_the_wonderer),
        quaedam_fiunt_praeter_naturae_ordinem_quae_tamen_non_sunt_ardua - prop(e, sanatio_aegrorum, arduous_and_unusual_above_the_faculty_of_nature_and_the_hope_of_the_wonderer) ],
      prop(e, sanatio_aegrorum, a_miracle)).
%   Obj 3: miracle is named from wonder, which is of things manifest to
%   the senses; and the knowledge of the apostles was not manifest.
ratio(st(i, 105, 7), obj(3),
      [ admiratio_est_de_rebus_sensui_manifestis - prop(a, a_miracle, manifest_to_the_senses),
        scientia_apostolorum_non_est_sensui_manifesta - prop(e, scientia_apostolorum, manifest_to_the_senses) ],
      prop(e, scientia_apostolorum, a_miracle)).
ratio(st(i, 105, 7), sed_contra,
      [ cum_deus_aliquid_facit_contra_cursum_solitum_naturae_mirabilia_nominantur - prop(a, done_by_god_outside_the_order_of_nature, a_miracle) ],
      prop(a, done_by_god_outside_the_order_of_nature, a_miracle)).
%   Wonder arises when the effect is manifest and the cause hidden; a
%   miracle is what has a cause hidden simply and from all, and this is
%   God: so what God does outside the causes known to us is a miracle.
ratio(st(i, 105, 7), respondeo,
      [ illa_quae_a_deo_fiunt_praeter_causas_nobis_notas_habent_causam_omnibus_occultam - prop(a, done_by_god_outside_the_order_of_nature, having_a_cause_hidden_simply_and_from_all),
        miraculum_dicitur_quasi_admiratione_plenum_quod_habet_causam_omnibus_occultam - prop(a, having_a_cause_hidden_simply_and_from_all, a_miracle) ],
      prop(a, done_by_god_outside_the_order_of_nature, a_miracle)).
%   Ad 1: creation and the justification of the ungodly are not apt to
%   be done by other causes, so they are not outside the order of nature,
%   to which they do not belong.
ratio(st(i, 105, 7), ad(1),
      [ creatio_et_iustificatio_non_contingunt_praeter_ordinem_naturae - prop(e, creatio_vel_iustificatio_impii, done_by_god_outside_the_order_of_nature) ],
      prop(e, creatio_vel_iustificatio_impii, done_by_god_outside_the_order_of_nature)).
%   Ad 2: arduous because it exceeds the faculty of nature, not for the
%   dignity of the thing; unusual because outside the natural custom,
%   not because rare; above nature by the mode and order of the doing;
%   above the hope of nature, not of grace.  So the healing of the sick
%   done outside the order of nature is all these, and a miracle.
ratio(st(i, 105, 7), ad(2),
      [ arduum_dicitur_miraculum_quia_excedit_facultatem_naturae - prop(a, sanatio_aegrorum, arduous_and_unusual_above_the_faculty_of_nature_and_the_hope_of_the_wonderer),
        implicitum_quod_est_arduum_et_insolitum_supra_facultatem_naturae_miraculum_est - prop(a, arduous_and_unusual_above_the_faculty_of_nature_and_the_hope_of_the_wonderer, a_miracle) ],
      prop(a, sanatio_aegrorum, a_miracle)).
%   Ad 3: the knowledge of the apostles, though not manifest in itself,
%   was made manifest in its effects, from which it appeared wonderful.
ratio(st(i, 105, 7), ad(3),
      [ scientia_apostolorum_manifestabatur_in_effectibus_ex_quibus_mirabilis_apparebat - prop(a, scientia_apostolorum, a_miracle) ],
      prop(a, scientia_apostolorum, a_miracle)).

solutio(st(i, 105, 7), 1, nego(creatio_et_iustificatio_impii_fiunt_a_deo_praeter_ordinem_naturalem)).
solutio(st(i, 105, 7), 2, distinguo(quaedam_fiunt_praeter_naturae_ordinem_quae_tamen_non_sunt_ardua, sensus(arduum_propter_dignitatem_rei_insolitum_quia_raro_eveniat), sensus(arduum_quia_excedit_facultatem_naturae_insolitum_quia_praeter_naturalem_consuetudinem))).
solutio(st(i, 105, 7), 3, distinguo(scientia_apostolorum_non_est_sensui_manifesta, sensus(secundum_se), sensus(in_effectibus_suis))).

st_cite(haec_miracula_non_dicuntur, 'et tamen haec miracula non dicuntur', 'yet these things are not called miracles').
st_cite(creatio_et_iustificatio_impii_fiunt_a_deo_praeter_ordinem_naturalem, 'creatio enim mundi, et etiam animarum, et iustificatio impii fiunt a Deo praeter ordinem naturalem, non enim fiunt per actionem alicuius causae naturalis', 'for the creation of the world, and of souls, and the justification of the unrighteous, are done by God outside the natural order; as not being accomplished by the action of any natural cause').
st_cite(miraculum_dicitur_aliquid_arduum_et_insolitum_supra_facultatem_naturae_et_spem, 'miraculum dicitur aliquid arduum et insolitum supra facultatem naturae et spem admirantis proveniens', 'a miracle is "something difficult, which seldom occurs, surpassing the faculty of nature, and going so far beyond our hopes as to compel our astonishment"').
st_cite(quaedam_fiunt_praeter_naturae_ordinem_quae_tamen_non_sunt_ardua, 'sed quaedam fiunt praeter naturae ordinem, quae tamen non sunt ardua, sunt enim in minimis rebus, sicut in restauratione gemmarum, vel sanatione aegrorum', 'but some things outside the order of nature are not arduous; for they occur in small things, such as the recovery and healing of the sick').
st_cite(admiratio_est_de_rebus_sensui_manifestis, 'miraculi nomen ab admiratione sumitur. Sed admiratio est de rebus sensui manifestis', 'the word miracle is derived from admiration. Now admiration concerns things manifest to the senses').
st_cite(scientia_apostolorum_non_est_sensui_manifesta, 'sed quandoque aliqua accidunt praeter ordinem naturalem in rebus sensui non manifestis, sicut cum apostoli facti sunt scientes, neque invenientes neque discentes', 'but sometimes things happen outside the order of nature, which are not manifest to the senses; as when the Apostles were endowed with knowledge without studying or being taught').
st_cite(cum_deus_aliquid_facit_contra_cursum_solitum_naturae_mirabilia_nominantur, 'Augustinus dicit, XXVI contra Faustum, quod cum Deus aliquid facit contra cognitum nobis cursum solitumque naturae, magnalia, vel mirabilia nominantur', 'Augustine says (Contra Faust. xxvi, 3): "Where God does anything against that order of nature which we know and are accustomed to observe, we call it a miracle."').
st_cite(illa_quae_a_deo_fiunt_praeter_causas_nobis_notas_habent_causam_omnibus_occultam, 'haec autem est Deus. Unde illa quae a Deo fiunt praeter causas nobis notas, miracula dicuntur', 'and this cause is God. Wherefore those things which God does outside those causes which we know, are called miracles').
st_cite(miraculum_dicitur_quasi_admiratione_plenum_quod_habet_causam_omnibus_occultam, 'miraculum autem dicitur quasi admiratione plenum, quod scilicet habet causam simpliciter et omnibus occultam', 'now a miracle is so called as being full of wonder; as having a cause absolutely hidden from all').
st_cite(creatio_et_iustificatio_non_contingunt_praeter_ordinem_naturae, 'quia non sunt nata fieri per alias causas, et ita non contingunt praeter ordinem naturae, cum haec ad ordinem naturae non pertineant', 'because they are not of a nature to proceed from any other cause; so they do not occur outside the order of nature, since they do not belong to that order').
st_cite(arduum_dicitur_miraculum_quia_excedit_facultatem_naturae, 'arduum dicitur miraculum, non propter dignitatem rei in qua fit; sed quia excedit facultatem naturae. Similiter etiam insolitum dicitur, non quia frequenter non eveniat sed quia est praeter naturalem consuetudinem', 'an arduous thing is called a miracle, not on account of the excellence of the thing wherein it is done, but because it surpasses the faculty of nature: likewise a thing is called unusual, not because it does not often happen, but because it is outside the usual natural course of things').
st_cite(implicitum_quod_est_arduum_et_insolitum_supra_facultatem_naturae_miraculum_est, '(implicitum:) quod est arduum et insolitum supra facultatem naturae et spem admirantis, miraculum est', '(implicit:) what is arduous and unusual, surpassing the faculty of nature and the hope of the one who wonders, is a miracle').
st_cite(scientia_apostolorum_manifestabatur_in_effectibus_ex_quibus_mirabilis_apparebat, 'scientia apostolorum, quamvis secundum se non fuerit manifesta, manifestabatur tamen in effectibus, ex quibus mirabilis apparebat', 'the knowledge of the Apostles, although not manifest in itself, yet was made manifest in its effect, from which it was shown to be wonderful').

%   ================================================================
%   a.8  Utrum unum miraculum sit maius alio.

conclusio(st(i, 105, 8), prop(i, a_miracle, greater_than_another_miracle)).

%   Obj 1: in miraculous deeds the whole measure of the deed is the power
%   of the doer (Augustine), and all miracles are by the same power.
ratio(st(i, 105, 8), obj(1),
      [ eadem_potentia_scilicet_dei_fiunt_omnia_miracula - prop(a, a_miracle, done_by_the_power_of_god),
        in_rebus_mirabiliter_factis_tota_ratio_facti_est_potentia_facientis - prop(e, done_by_the_power_of_god, greater_than_another_miracle) ],
      prop(e, a_miracle, greater_than_another_miracle)).
%   Obj 2: God's power is infinite, and the infinite exceeds every finite
%   beyond proportion: one effect is no more to be wondered at than
%   another.
ratio(st(i, 105, 8), obj(2),
      [ potentia_dei_qua_miracula_fiunt_est_infinita - prop(a, a_miracle, done_by_the_infinite_power_of_god),
        infinitum_improportionabiliter_excedit_omne_finitum - prop(e, done_by_the_infinite_power_of_god, greater_than_another_miracle) ],
      prop(e, a_miracle, greater_than_another_miracle)).
ratio(st(i, 105, 8), sed_contra,
      [ opera_quae_ego_facio_et_ipse_faciet_et_maiora_horum_faciet - prop(i, a_miracle, greater_than_another_miracle) ],
      prop(i, a_miracle, greater_than_another_miracle)).
%   Nothing is called a miracle by comparison with the divine power, but
%   by comparison with the faculty of nature it exceeds; the more it
%   exceeds it, the greater the miracle.  What exceeds it in the
%   substance of the deed (two bodies together, the sun going back, a
%   glorified human body) holds the highest rank.
ratio(st(i, 105, 8), respondeo(1),
      [ excedit_facultatem_naturae_quantum_ad_substantiam_facti - prop(a, miraculum_quantum_ad_substantiam_facti, a_miracle),
        ista_tenent_summum_gradum_in_miraculis - prop(a, miraculum_quantum_ad_substantiam_facti, greater_than_another_miracle) ],
      prop(i, a_miracle, greater_than_another_miracle)).
%   The objections argue from the divine power: even the highest miracle
%   is done by the same, infinite, power of God, and yet is greater than
%   another.
ratio(st(i, 105, 8), respondeo(2),
      [ implicitum_miraculum_quantum_ad_substantiam_facti_fit_potentia_dei - prop(a, miraculum_quantum_ad_substantiam_facti, done_by_the_power_of_god),
        ista_tenent_summum_gradum_in_miraculis - prop(a, miraculum_quantum_ad_substantiam_facti, greater_than_another_miracle) ],
      prop(i, done_by_the_power_of_god, greater_than_another_miracle)).
ratio(st(i, 105, 8), respondeo(3),
      [ implicitum_miraculum_quantum_ad_substantiam_facti_fit_potentia_dei_infinita - prop(a, miraculum_quantum_ad_substantiam_facti, done_by_the_infinite_power_of_god),
        ista_tenent_summum_gradum_in_miraculis - prop(a, miraculum_quantum_ad_substantiam_facti, greater_than_another_miracle) ],
      prop(i, done_by_the_infinite_power_of_god, greater_than_another_miracle)).

%   "Et per hoc patet solutio ad obiecta, quae procedunt ex parte divinae
%   potentiae."
solutio(st(i, 105, 8), 1, nego(in_rebus_mirabiliter_factis_tota_ratio_facti_est_potentia_facientis)).
solutio(st(i, 105, 8), 2, nego(infinitum_improportionabiliter_excedit_omne_finitum)).

st_cite(eadem_potentia_scilicet_dei_fiunt_omnia_miracula, 'sed eadem potentia, scilicet Dei, fiunt omnia miracula', 'but by the same power of God all miracles are done').
st_cite(in_rebus_mirabiliter_factis_tota_ratio_facti_est_potentia_facientis, 'dicit enim Augustinus, in epistola ad Volusianum, in rebus mirabiliter factis tota ratio facti est potentia facientis', 'for Augustine says (Epist. ad Volusian. cxxxvii): "In miraculous deeds, the whole measure of the deed is the power of the doer."').
st_cite(potentia_dei_qua_miracula_fiunt_est_infinita, 'potentia Dei est infinita', 'the power of God is infinite').
st_cite(infinitum_improportionabiliter_excedit_omne_finitum, 'sed infinitum improportionabiliter excedit omne finitum. Ergo non magis est mirandum quod faciat hunc effectum, quam illum', 'but the infinite exceeds the finite beyond all proportion; and therefore no more reason exists to wonder at one effect thereof than at another').
st_cite(opera_quae_ego_facio_et_ipse_faciet_et_maiora_horum_faciet, 'dominus dicit, Ioan. XIV, de operibus miraculosis loquens, opera quae ego facio, et ipse faciet, et maiora horum faciet', 'the Lord says, speaking of miraculous works (Jn. 14:12): "The works that I do, he also shall do, and greater than these shall he do."').
st_cite(excedit_facultatem_naturae_quantum_ad_substantiam_facti, 'uno modo, quantum ad substantiam facti, sicut quod duo corpora sint simul, vel quod sol retrocedat, aut quod corpus humanum glorificetur; quod nullo modo natura facere potest', 'firstly, in the substance of the deed, for instance, if two bodies occupy the same place, or if the sun goes backwards; or if a human body is glorified: such things nature is absolutely unable to do').
st_cite(ista_tenent_summum_gradum_in_miraculis, 'et ideo secundum quod magis excedit facultatem naturae, secundum hoc maius miraculum dicitur ... Et ista tenent summum gradum in miraculis', 'so the more the power of nature is surpassed, the greater the miracle ... and these hold the highest rank among miracles').
st_cite(implicitum_miraculum_quantum_ad_substantiam_facti_fit_potentia_dei, '(implicitum:) etiam quod excedit facultatem naturae quantum ad substantiam facti, eadem Dei potentia fit', '(implicit:) even what surpasses the power of nature in the substance of the deed is done by the same power of God').
st_cite(implicitum_miraculum_quantum_ad_substantiam_facti_fit_potentia_dei_infinita, '(implicitum:) etiam quod excedit facultatem naturae quantum ad substantiam facti, potentia Dei infinita fit', '(implicit:) even what surpasses the power of nature in the substance of the deed is done by the infinite power of God').
