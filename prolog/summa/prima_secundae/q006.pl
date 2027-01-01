/*  summa/prima_secundae/q006.pl -- I-II q.6, the voluntary and the
    involuntary.

    De voluntario et involuntario: human acts are voluntary (a.1); the
    acts of brutes are voluntary imperfectly, not perfectly (a.2); not
    willing and not acting can be voluntary (a.3); violence cannot be
    done to the will as to its own act (a.4); violence causes the
    involuntary (a.5); what is done through fear is voluntary simply,
    not involuntary simply (a.6); concupiscence does not cause the
    involuntary (a.7); ignorance causes it, antecedent ignorance simply
    (a.8).
    Texts are in summa/data/prima_secundae/q006.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum in humanis actibus inveniatur voluntarium.

conclusio(st(i_ii, 6, 1), prop(a, actus_humanus, voluntarium)).

%   Obj 1: the voluntary has its principle within; the principle of
%   human acts is outside, the appetible that moves the appetite.
ratio(st(i_ii, 6, 1), obj(1),
      [ voluntarium_est_cuius_principium_est_in_ipso - prop(a, voluntarium, cuius_principium_est_intra),
        principium_humanorum_actuum_non_est_in_ipso_homine - prop(e, actus_humanus, cuius_principium_est_intra) ],
      prop(e, actus_humanus, voluntarium)).
%   Obj 2: no new movement in animals arises that is not preceded by a
%   motion from without; and all human acts are new.
ratio(st(i_ii, 6, 1), obj(2),
      [ non_invenitur_in_animalibus_motus_novus_qui_non_praeveniatur_ab_alio_motu_exteriori - prop(e, motus_novus_animalis, cuius_principium_est_intra),
        omnes_actus_hominis_sunt_novi - prop(a, actus_humanus, motus_novus_animalis),
        implicitum_voluntarium_habet_principium_intra - prop(a, voluntarium, cuius_principium_est_intra) ],
      prop(e, actus_humanus, voluntarium)).
%   Obj 3: he that acts voluntarily can act of himself; not so man:
%   "Without Me you can do nothing."
ratio(st(i_ii, 6, 1), obj(3),
      [ qui_voluntarie_agit_per_se_agere_potest - prop(a, voluntarium, actus_quem_agens_per_se_agere_potest),
        sine_me_nihil_potestis_facere - prop(e, actus_humanus, actus_quem_agens_per_se_agere_potest) ],
      prop(e, actus_humanus, voluntarium)).
%   Sed contra: the voluntary is an act that is a rational operation;
%   and such are human acts.
ratio(st(i_ii, 6, 1), sed_contra,
      [ voluntarium_est_actus_qui_est_operatio_rationalis - prop(a, operatio_rationalis, voluntarium),
        tales_sunt_actus_humani - prop(a, actus_humanus, operatio_rationalis) ],
      prop(a, actus_humanus, voluntarium)).
%   The voluntary is what has its principle within, with knowledge of
%   the end; and man especially knows the end of his work and moves
%   himself.
ratio(st(i_ii, 6, 1), respondeo,
      [ homo_maxime_cognoscit_finem_sui_operis_et_movet_seipsum - prop(a, actus_humanus, a_principio_intrinseco_cum_cognitione_finis),
        voluntarium_est_cuius_principium_est_intra_cum_additione_scientiae - prop(a, a_principio_intrinseco_cum_cognitione_finis, voluntarium) ],
      prop(a, actus_humanus, voluntarium)).

%   Ad 1: not every principle is a first principle; the intrinsic
%   principle of the voluntary act may be moved from without.
solutio(st(i_ii, 6, 1), 1, distinguo(principium_humanorum_actuum_non_est_in_ipso_homine, sensus(quantum_ad_principium_primum_simpliciter), sensus(quantum_ad_principium_primum_in_genere_appetitivi_motus))).
%   Ad 2: the movements from without that precede the animal's new
%   movement are of another genus.
solutio(st(i_ii, 6, 1), 2, distinguo(non_invenitur_in_animalibus_motus_novus_qui_non_praeveniatur_ab_alio_motu_exteriori, sensus(quantum_ad_motiones_alterius_generis), sensus(quantum_ad_ipsum_motum_appetitivum))).
%   Ad 3: it is not against the voluntary that it be from God, Who moves
%   the will itself as First Mover.
solutio(st(i_ii, 6, 1), 3, distinguo(qui_voluntarie_agit_per_se_agere_potest, sensus(a_principio_intrinseco), sensus(absque_deo_sicut_primo_movente))).

st_cite(voluntarium_est_cuius_principium_est_in_ipso, 'Voluntarium enim est cuius principium est in ipso; ut patet per Gregorium Nyssenum, et Damascenum, et Aristotelem', 'For that is voluntary "which has its principle within itself"').
st_cite(principium_humanorum_actuum_non_est_in_ipso_homine, 'Sed principium humanorum actuum non est in ipso homine, sed est extra, nam appetitus hominis movetur ad agendum ab appetibili quod est extra', 'But the principle of human acts is not in man himself, but outside him: since man''s appetite is moved to act, by the appetible object which is outside him').
st_cite(non_invenitur_in_animalibus_motus_novus_qui_non_praeveniatur_ab_alio_motu_exteriori, 'philosophus in VIII Physic. probat quod non invenitur in animalibus aliquis motus novus, qui non praeveniatur ab alio motu exteriori', 'the Philosopher ... proves that in animals no new movement arises that is not preceded by a motion from without').
st_cite(omnes_actus_hominis_sunt_novi, 'Sed omnes actus hominis sunt novi, nullus enim actus hominis aeternus est', 'But all human acts are new, since none is eternal').
st_cite(implicitum_voluntarium_habet_principium_intra, '(implicitum:) voluntarium habet principium intra', '(implicit:) the voluntary has its principle within').
st_cite(qui_voluntarie_agit_per_se_agere_potest, 'qui voluntarie agit, per se agere potest', 'he that acts voluntarily, can act of himself').
st_cite(sine_me_nihil_potestis_facere, 'Sed hoc homini non convenit, dicitur enim Ioan. XV, sine me nihil potestis facere', 'But this is not true of man; for it is written (Jn. 15:5): "Without Me you can do nothing."').
st_cite(voluntarium_est_actus_qui_est_operatio_rationalis, 'Damascenus, in II libro, quod voluntarium est actus qui est operatio rationalis', 'Damascene says ... that "the voluntary is an act consisting in a rational operation."').
st_cite(tales_sunt_actus_humani, 'Tales autem sunt actus humani', 'Now such are human acts').
st_cite(homo_maxime_cognoscit_finem_sui_operis_et_movet_seipsum, 'Unde, cum homo maxime cognoscat finem sui operis et moveat seipsum, in eius actibus maxime voluntarium invenitur', 'Therefore, since man especially knows the end of his work, and moves himself, in his acts especially is the voluntary to be found').
st_cite(voluntarium_est_cuius_principium_est_intra_cum_additione_scientiae, 'voluntarium dicitur esse, secundum definitionem Aristotelis et Gregorii Nysseni et Damasceni, non solum cuius principium est intra, sed cum additione scientiae', 'according to the definitions of Aristotle, Gregory of Nyssa, and Damascene ... the voluntary is defined not only as having "a principle within" the agent, but also as implying "knowledge."').

%   ================================================================
%   a.2  Utrum inveniatur in animalibus brutis.

conclusio(st(i_ii, 6, 2), prop(a, actus_animalis_bruti, voluntarium)).
conclusio(st(i_ii, 6, 2), prop(e, actus_animalis_bruti, voluntarium_secundum_rationem_perfectam)).

%   Obj 1: the voluntary is named from the will; the will is in the
%   reason, not in brutes.
ratio(st(i_ii, 6, 2), obj(1),
      [ voluntarium_a_voluntate_dicitur - prop(a, voluntarium, procedens_a_voluntate),
        voluntas_cum_sit_in_ratione_non_potest_esse_in_brutis - prop(e, actus_animalis_bruti, procedens_a_voluntate) ],
      prop(e, actus_animalis_bruti, voluntarium)).
%   Obj 2: by voluntary acts man is master of his acts; brutes are not
%   masters of their acts.
ratio(st(i_ii, 6, 2), obj(2),
      [ secundum_quod_actus_humani_sunt_voluntarii_homo_est_dominus_suorum_actuum - prop(a, voluntarium, actus_cuius_agens_est_dominus),
        bruta_animalia_non_habent_dominium_sui_actus - prop(e, actus_animalis_bruti, actus_cuius_agens_est_dominus) ],
      prop(e, actus_animalis_bruti, voluntarium)).
%   Obj 3: praise and blame follow voluntary acts; none is due to the
%   acts of brutes.
ratio(st(i_ii, 6, 2), obj(3),
      [ actus_voluntarios_sequitur_laus_et_vituperium - prop(a, voluntarium, dignum_laude_vel_vituperio),
        actibus_brutorum_non_debetur_laus_neque_vituperium - prop(e, actus_animalis_bruti, dignum_laude_vel_vituperio) ],
      prop(e, actus_animalis_bruti, voluntarium)).
%   Sed contra: children and brutes share in the voluntary.
ratio(st(i_ii, 6, 2), sed_contra,
      [ pueri_et_bruta_animalia_communicant_voluntario - prop(a, actus_animalis_bruti, communicans_voluntario),
        implicitum_quod_communicat_voluntario_est_voluntarium - prop(a, communicans_voluntario, voluntarium) ],
      prop(a, actus_animalis_bruti, voluntarium)).
%   The voluntary requires an intrinsic principle with some knowledge of
%   the end; and brutes have imperfect knowledge of the end.
ratio(st(i_ii, 6, 2), respondeo,
      [ imperfecta_cognitio_finis_invenitur_in_brutis_animalibus - prop(a, actus_animalis_bruti, a_principio_intrinseco_cum_cognitione_finis),
        ad_rationem_voluntarii_requiritur_quod_principium_actus_sit_intra_cum_aliqua_cognitione_finis - prop(a, a_principio_intrinseco_cum_cognitione_finis, voluntarium) ],
      prop(a, actus_animalis_bruti, voluntarium)).
%   The perfect voluntary follows perfect knowledge of the end, which
%   belongs to the rational nature alone.
ratio(st(i_ii, 6, 2), respondeo(2),
      [ perfectam_cognitionem_finis_sequitur_voluntarium_secundum_rationem_perfectam - prop(a, voluntarium_secundum_rationem_perfectam, procedens_ex_perfecta_cognitione_finis),
        talis_cognitio_finis_competit_soli_rationali_naturae - prop(e, actus_animalis_bruti, procedens_ex_perfecta_cognitione_finis) ],
      prop(e, actus_animalis_bruti, voluntarium_secundum_rationem_perfectam)).

%   Ad 1-3: the will, mastery, and praise and blame belong to the
%   voluntary in its perfect notion; brutes have it imperfectly, by some
%   participation of will.
solutio(st(i_ii, 6, 2), 1, distinguo(voluntarium_a_voluntate_dicitur, sensus(de_voluntario_secundum_rationem_perfectam), sensus(de_voluntario_secundum_rationem_imperfectam))).
solutio(st(i_ii, 6, 2), 2, distinguo(secundum_quod_actus_humani_sunt_voluntarii_homo_est_dominus_suorum_actuum, sensus(de_voluntario_secundum_rationem_perfectam), sensus(de_voluntario_secundum_rationem_imperfectam))).
solutio(st(i_ii, 6, 2), 3, distinguo(actus_voluntarios_sequitur_laus_et_vituperium, sensus(de_voluntario_secundum_rationem_perfectam), sensus(de_voluntario_secundum_rationem_imperfectam))).

st_cite(voluntarium_a_voluntate_dicitur, 'Voluntarium enim a voluntate dicitur', 'For a thing is called "voluntary" from "voluntas"').
st_cite(voluntas_cum_sit_in_ratione_non_potest_esse_in_brutis, 'Voluntas autem, cum sit in ratione, ut dicitur in III de anima, non potest esse in brutis animalibus', 'Now since the will is in the reason ... it cannot be in irrational animals').
st_cite(secundum_quod_actus_humani_sunt_voluntarii_homo_est_dominus_suorum_actuum, 'secundum hoc quod actus humani sunt voluntarii, homo dicitur esse dominus suorum actuum', 'according as human acts are voluntary, man is said to be master of his actions').
st_cite(bruta_animalia_non_habent_dominium_sui_actus, 'Sed bruta animalia non habent dominium sui actus, non enim agunt, sed magis aguntur, ut Damascenus dicit', 'But irrational animals are not masters of their actions; for "they act not; rather are they acted upon," as Damascene says').
st_cite(actus_voluntarios_sequitur_laus_et_vituperium, 'Damascenus dicit quod actus voluntarios sequitur laus et vituperium', 'Damascene says ... that "voluntary acts lead to praise and blame."').
st_cite(actibus_brutorum_non_debetur_laus_neque_vituperium, 'Sed actibus brutorum animalium non debetur neque laus neque vituperium', 'But neither praise nor blame is due to the acts of irrational minds').
st_cite(pueri_et_bruta_animalia_communicant_voluntario, 'philosophus, in III Ethic., quod pueri et bruta animalia communicant voluntario', 'The Philosopher says ... that "both children and irrational animals participate in the voluntary."').
st_cite(implicitum_quod_communicat_voluntario_est_voluntarium, '(implicitum:) quod communicat voluntario, est voluntarium', '(implicit:) what participates in the voluntary is voluntary').
st_cite(imperfecta_cognitio_finis_invenitur_in_brutis_animalibus, 'Et talis cognitio finis invenitur in brutis animalibus, per sensum et aestimationem naturalem', 'Such knowledge of the end is exercised by irrational animals, through their senses and their natural estimative power').
st_cite(ad_rationem_voluntarii_requiritur_quod_principium_actus_sit_intra_cum_aliqua_cognitione_finis, 'ad rationem voluntarii requiritur quod principium actus sit intra, cum aliqua cognitione finis', 'it is essential to the voluntary act that its principle be within the agent, together with some knowledge of the end').
st_cite(perfectam_cognitionem_finis_sequitur_voluntarium_secundum_rationem_perfectam, 'Perfectam igitur cognitionem finis sequitur voluntarium secundum rationem perfectam', 'Consequently perfect knowledge of the end leads to the perfect voluntary').
st_cite(talis_cognitio_finis_competit_soli_rationali_naturae, 'Perfecta quidem finis cognitio est quando non solum apprehenditur res quae est finis sed etiam cognoscitur ratio finis ... Et talis cognitio finis competit soli rationali naturae', 'Perfect knowledge of the end consists in not only apprehending the thing which is the end, but also in knowing it under the aspect of end ... And such knowledge belongs to none but the rational nature').

%   ================================================================
%   a.3  Utrum voluntarium esse possit absque omni actu.

conclusio(st(i_ii, 6, 3), prop(a, non_velle_et_non_agere, voluntarium)).

%   Obj 1: the voluntary is what is from the will; nothing is from the
%   will except through some act.
ratio(st(i_ii, 6, 3), obj(1),
      [ voluntarium_dicitur_quod_est_a_voluntate - prop(a, voluntarium, a_voluntate_existens),
        nihil_potest_esse_a_voluntate_nisi_per_aliquem_actum - prop(e, non_velle_et_non_agere, a_voluntate_existens) ],
      prop(e, non_velle_et_non_agere, voluntarium)).
%   Obj 2: when the act of the will ceases one is said not to will; and
%   not willing causes the involuntary, opposed to the voluntary.
ratio(st(i_ii, 6, 3), obj(2),
      [ non_velle_involuntarium_causat - prop(a, non_velle_et_non_agere, causans_involuntarium),
        involuntarium_opponitur_voluntario - prop(e, causans_involuntarium, voluntarium) ],
      prop(e, non_velle_et_non_agere, voluntarium)).
%   Obj 3: knowledge belongs to the voluntary; and knowledge is through
%   some act.
ratio(st(i_ii, 6, 3), obj(3),
      [ de_ratione_voluntarii_est_cognitio - prop(a, voluntarium, cum_actu_cognitionis),
        cognitio_est_per_aliquem_actum - prop(e, non_velle_et_non_agere, cum_actu_cognitionis) ],
      prop(e, non_velle_et_non_agere, voluntarium)).
%   Sed contra: what we are masters of is voluntary; and we are masters
%   of not acting and not willing.
ratio(st(i_ii, 6, 3), sed_contra,
      [ illud_cuius_domini_sumus_dicitur_esse_voluntarium - prop(a, cuius_domini_sumus, voluntarium),
        nos_domini_sumus_eius_quod_est_non_agere_et_non_velle - prop(a, non_velle_et_non_agere, cuius_domini_sumus) ],
      prop(a, non_velle_et_non_agere, voluntarium)).
%   What follows from not acting is imputed to the agent when he can and
%   ought to act; and the will can, and sometimes ought to, hinder not
%   willing and not acting.
ratio(st(i_ii, 6, 3), respondeo,
      [ hoc_quod_est_non_velle_et_non_agere_imputatur_voluntati - prop(a, non_velle_et_non_agere, imputatum_voluntati_quasi_ab_ipsa_existens),
        voluntarium_dicitur_quod_est_a_voluntate_directe_vel_indirecte - prop(a, imputatum_voluntati_quasi_ab_ipsa_existens, voluntarium) ],
      prop(a, non_velle_et_non_agere, voluntarium)).

%   Ad 1: the voluntary is what proceeds from the will not only directly,
%   as from its action, but also indirectly, as from its inaction.
solutio(st(i_ii, 6, 3), 1, distinguo(nihil_potest_esse_a_voluntate_nisi_per_aliquem_actum, sensus(directe_sicut_ab_agente), sensus(indirecte_sicut_a_non_agente))).
%   Ad 2: "not to will" as one word ("nolo") causes the involuntary; as
%   a sentence, affirming no act of the will, it does not.
solutio(st(i_ii, 6, 3), 2, distinguo(non_velle_involuntarium_causat, sensus(non_velle_in_vi_unius_dictionis_ut_nolo), sensus(non_velle_in_vi_orationis))).
%   Ad 3: an act of knowledge is required as an act of will is, that it
%   be in one's power to consider.
solutio(st(i_ii, 6, 3), 3, distinguo(de_ratione_voluntarii_est_cognitio, sensus(ut_sit_in_potestate_alicuius_considerare), sensus(ut_actu_consideret))).

st_cite(voluntarium_dicitur_quod_est_a_voluntate, 'Voluntarium enim dicitur quod est a voluntate', 'For that is voluntary which proceeds from the will').
st_cite(nihil_potest_esse_a_voluntate_nisi_per_aliquem_actum, 'Sed nihil potest esse a voluntate nisi per aliquem actum, ad minus ipsius voluntatis', 'But nothing can proceed from the will, except through some act, at least an act of the will').
st_cite(non_velle_involuntarium_causat, 'sicut per actum voluntatis dicitur aliquis velle, ita cessante actu voluntatis dicitur non velle. Sed non velle involuntarium causat', 'just as one is said to wish by an act of the will, so when the act of the will ceases, one is said not to wish. But not to wish implies involuntariness').
st_cite(involuntarium_opponitur_voluntario, 'involuntarium ... quod opponitur voluntario', 'involuntariness, which is contrary to voluntariness').
st_cite(de_ratione_voluntarii_est_cognitio, 'de ratione voluntarii est cognitio, ut dictum est', 'knowledge is essential to the voluntary, as stated above').
st_cite(cognitio_est_per_aliquem_actum, 'Sed cognitio est per aliquem actum', 'But knowledge involves an act').
st_cite(illud_cuius_domini_sumus_dicitur_esse_voluntarium, 'illud cuius domini sumus, dicitur esse voluntarium', 'The word "voluntary" is applied to that of which we are masters').
st_cite(nos_domini_sumus_eius_quod_est_non_agere_et_non_velle, 'Sed nos domini sumus eius quod est agere et non agere, velle et non velle', 'Now we are masters in respect of to act and not to act, to will and not to will').
st_cite(hoc_quod_est_non_velle_et_non_agere_imputatur_voluntati, 'Quia igitur voluntas, volendo et agendo, potest impedire hoc quod est non velle et non agere, et aliquando debet; hoc quod est non velle et non agere, imputatur ei, quasi ab ipsa existens', 'Since, then, the will by willing and acting, is able, and sometimes ought, to hinder not-willing and not-acting; this not-willing and not-acting is imputed to, as though proceeding from, the will').
st_cite(voluntarium_dicitur_quod_est_a_voluntate_directe_vel_indirecte, 'voluntarium dicitur quod est a voluntate. Ab aliquo autem dicitur esse aliquid dupliciter. Uno modo, directe ... Alio modo, indirecte, ex hoc ipso quod non agit', 'Voluntary is what proceeds from the will. Now one thing proceeds from another in two ways. First, directly ... Secondly, indirectly; in which sense something proceeds from another through this other not acting').

%   ================================================================
%   a.4  Utrum voluntati possit violentia inferri.

conclusio(st(i_ii, 6, 4), prop(e, voluntas_humana, coactum)).
conclusio(st(i_ii, 6, 4), prop(a, actus_a_voluntate_imperatus, impedibile_per_violentiam)).

%   Obj 1: everything can be compelled by what is more powerful; and God
%   is more powerful than the human will.
ratio(st(i_ii, 6, 4), obj(1),
      [ unumquodque_potest_cogi_a_potentiori - prop(a, cui_aliquid_est_potentius, coactum),
        aliquid_est_humana_voluntate_potentius_scilicet_deus - prop(a, voluntas_humana, cui_aliquid_est_potentius) ],
      prop(a, voluntas_humana, coactum)).
%   Obj 2: every passive subject is compelled by its active principle
%   when changed by it; and the will is a passive force.
ratio(st(i_ii, 6, 4), obj(2),
      [ omne_passivum_cogitur_a_suo_activo_quando_immutatur_ab_eo - prop(a, potentia_passiva, coactum),
        voluntas_est_vis_passiva - prop(a, voluntas_humana, potentia_passiva) ],
      prop(a, voluntas_humana, coactum)).
%   Obj 3: violent movement is against nature; and the will's movement
%   to sin is against nature.
ratio(st(i_ii, 6, 4), obj(3),
      [ motus_violentus_est_qui_est_contra_naturam - prop(a, habens_motum_contra_naturam, coactum),
        motus_voluntatis_aliquando_est_contra_naturam - prop(a, voluntas_humana, habens_motum_contra_naturam) ],
      prop(a, voluntas_humana, coactum)).
%   Sed contra: what is done by the will is not done of necessity; and
%   whatever is compelled is done of necessity.
ratio(st(i_ii, 6, 4), sed_contra,
      [ omne_coactum_fit_ex_necessitate - prop(a, coactum, ex_necessitate_agens),
        si_aliquid_fit_voluntate_non_fit_ex_necessitate - prop(e, voluntas_humana, ex_necessitate_agens) ],
      prop(e, voluntas_humana, coactum)).
%   The act of the will is an inclination from an interior principle of
%   knowledge; and what is compelled is from an exterior principle.
ratio(st(i_ii, 6, 4), respondeo,
      [ actus_voluntatis_est_inclinatio_procedens_ab_interiori_principio_cognoscente - prop(a, voluntas_humana, potentia_cuius_actus_est_inclinatio_ab_interiori_principio),
        quod_est_coactum_est_ab_exteriori_principio - prop(e, potentia_cuius_actus_est_inclinatio_ab_interiori_principio, coactum) ],
      prop(e, voluntas_humana, coactum)).
%   As to commanded acts, executed by another power, the will can suffer
%   violence, in that the members can be hindered from executing them.
ratio(st(i_ii, 6, 4), respondeo(2),
      [ actus_imperatus_mediante_alia_potentia_exercetur - prop(a, actus_a_voluntate_imperatus, exercitus_mediante_alia_potentia),
        per_violentiam_exteriora_membra_impediri_possunt - prop(a, exercitus_mediante_alia_potentia, impedibile_per_violentiam) ],
      prop(a, actus_a_voluntate_imperatus, impedibile_per_violentiam)).

%   Ad 1: God can move the will; but if by violence, it would no longer
%   be with an act of the will.
solutio(st(i_ii, 6, 4), 1, distinguo(unumquodque_potest_cogi_a_potentiori, sensus(quantum_ad_id_quod_potentius_potest_ipsum_movere), sensus(quasi_voluntas_per_violentiam_moveretur))).
%   Ad 2: a movement is violent not whenever the passive is moved by its
%   active, but when against its interior inclination.
solutio(st(i_ii, 6, 4), 2, distinguo(omne_passivum_cogitur_a_suo_activo_quando_immutatur_ab_eo, sensus(quando_fit_contra_interiorem_inclinationem_passivi), sensus(quando_passivum_movetur_secundum_propriam_inclinationem))).
%   Ad 3: what the will tends to in sinning is evil in reality, but is
%   apprehended as good and suitable to nature.
solutio(st(i_ii, 6, 4), 3, distinguo(motus_voluntatis_aliquando_est_contra_naturam, sensus(secundum_rei_veritatem), sensus(secundum_quod_apprehenditur_ut_bonum_et_conveniens_naturae))).

st_cite(unumquodque_potest_cogi_a_potentiori, 'Unumquodque enim potest cogi a potentiori', 'For everything can be compelled by that which is more powerful').
st_cite(aliquid_est_humana_voluntate_potentius_scilicet_deus, 'Sed aliquid est humana voluntate potentius, scilicet Deus', 'But there is something, namely, God, that is more powerful than the human will').
st_cite(omne_passivum_cogitur_a_suo_activo_quando_immutatur_ab_eo, 'omne passivum cogitur a suo activo, quando immutatur ab eo', 'every passive subject is compelled by its active principle, when it is changed by it').
st_cite(voluntas_est_vis_passiva, 'Sed voluntas est vis passiva, est enim movens motum', 'But the will is a passive force: for it is a "mover moved"').
st_cite(motus_violentus_est_qui_est_contra_naturam, 'motus violentus est qui est contra naturam', 'violent movement is that which is contrary to nature').
st_cite(motus_voluntatis_aliquando_est_contra_naturam, 'Sed motus voluntatis aliquando est contra naturam; ut patet de motu voluntatis ad peccandum', 'But the movement of the will is sometimes contrary to nature; as is clear of the will''s movement to sin').
st_cite(omne_coactum_fit_ex_necessitate, 'Omne autem coactum fit ex necessitate', 'Now, whatever is done under compulsion is done of necessity').
st_cite(si_aliquid_fit_voluntate_non_fit_ex_necessitate, 'Augustinus dicit, in V de Civ. Dei, quod si aliquid fit voluntate, non fit ex necessitate', 'Augustine says ... that what is done by the will is not done of necessity').
st_cite(actus_voluntatis_est_inclinatio_procedens_ab_interiori_principio_cognoscente, 'actus voluntatis nihil est aliud quam inclinatio quaedam procedens ab interiori principio cognoscente', 'the act of the will is nothing else than an inclination proceeding from the interior principle of knowledge').
st_cite(quod_est_coactum_est_ab_exteriori_principio, 'Quod autem est coactum vel violentum, est ab exteriori principio. Unde contra rationem ipsius actus voluntatis est quod sit coactus vel violentus', 'Now what is compelled or violent is from an exterior principle. Consequently it is contrary to the nature of the will''s own act, that it should be subject to compulsion and violence').
st_cite(actus_imperatus_mediante_alia_potentia_exercetur, 'alius autem est actus voluntatis a voluntate imperatus, et mediante alia potentia exercitus, ut ambulare et loqui', 'the other is an act of the will commanded by it, and put into execution by means of some other power, such as "to walk" and "to speak"').
st_cite(per_violentiam_exteriora_membra_impediri_possunt, 'Quantum igitur ad actus a voluntate imperatos, voluntas violentiam pati potest, inquantum per violentiam exteriora membra impediri possunt ne imperium voluntatis exequantur', 'As regards the commanded acts of the will, then, the will can suffer violence, in so far as violence can prevent the exterior members from executing the will''s command').

%   ================================================================
%   a.5  Utrum violentia causet involuntarium.

conclusio(st(i_ii, 6, 5), prop(a, violentum, involuntarium)).

%   Obj 1: the voluntary and the involuntary are said in respect of the
%   will; and violence cannot be done to the will.
ratio(st(i_ii, 6, 5), obj(1),
      [ voluntarium_et_involuntarium_secundum_voluntatem_dicuntur - prop(a, involuntarium, illatum_voluntati),
        voluntati_violentia_inferri_non_potest - prop(e, violentum, illatum_voluntati) ],
      prop(e, violentum, involuntarium)).
%   Obj 2: the involuntary is with sorrow; and some suffer violence
%   without sorrow.
ratio(st(i_ii, 6, 5), obj(2),
      [ id_quod_est_involuntarium_est_cum_tristitia - prop(a, involuntarium, cum_tristitia_actum),
        aliquando_patitur_aliquis_violentiam_nec_tamen_inde_tristatur - prop(o, violentum, cum_tristitia_actum) ],
      prop(o, violentum, involuntarium)).
%   Obj 3: what is from the will cannot be involuntary; and some violent
%   things are from the will.
ratio(st(i_ii, 6, 5), obj(3),
      [ id_quod_est_a_voluntate_non_potest_esse_involuntarium - prop(e, a_voluntate_existens, involuntarium),
        aliqua_violenta_sunt_a_voluntate - prop(i, violentum, a_voluntate_existens) ],
      prop(o, violentum, involuntarium)).
%   Sed contra: the Philosopher and Damascene say that something is
%   involuntary through violence.
ratio(st(i_ii, 6, 5), sed_contra,
      [ aliquid_est_involuntarium_per_violentiam - prop(a, violentum, quod_philosophus_et_damascenus_involuntarium_dicunt),
        implicitum_quod_philosophus_et_damascenus_involuntarium_dicunt_est_involuntarium - prop(a, quod_philosophus_et_damascenus_involuntarium_dicunt, involuntarium) ],
      prop(a, violentum, involuntarium)).
%   In things endowed with knowledge violence makes something to be
%   against the will; and what is against the will is involuntary.
ratio(st(i_ii, 6, 5), respondeo,
      [ in_rebus_cognoscentibus_violentia_facit_aliquid_esse_contra_voluntatem - prop(a, violentum, contra_voluntatem),
        quod_est_contra_voluntatem_dicitur_esse_involuntarium - prop(a, contra_voluntatem, involuntarium) ],
      prop(a, violentum, involuntarium)).

%   Ad 1: violence cannot be done to the will's immediate act, but can
%   as to the commanded act, which it makes involuntary.
solutio(st(i_ii, 6, 5), 1, distinguo(voluntati_violentia_inferri_non_potest, sensus(quantum_ad_actum_qui_est_immediate_ipsius_voluntatis), sensus(quantum_ad_actum_a_voluntate_imperatum))).
%   Ad 2: when the will to suffer remains in the patient, there is not
%   violence simply.
solutio(st(i_ii, 6, 5), 2, distinguo(aliquando_patitur_aliquis_violentiam_nec_tamen_inde_tristatur, sensus(manente_in_patiente_voluntate_patiendi), sensus(de_violento_simpliciter))).
%   Ad 3: such movements are violent in a certain respect, as to the
%   limb, but not simply, as to the man himself.
solutio(st(i_ii, 6, 5), 3, distinguo(aliqua_violenta_sunt_a_voluntate, sensus(de_violento_secundum_quid_quantum_ad_membrum_particulare), sensus(de_violento_simpliciter))).

st_cite(voluntarium_et_involuntarium_secundum_voluntatem_dicuntur, 'Voluntarium enim et involuntarium secundum voluntatem dicuntur', 'For we speak of voluntariness and involuntariness in respect of the will').
st_cite(voluntati_violentia_inferri_non_potest, 'Sed voluntati violentia inferri non potest, ut ostensum est', 'But violence cannot be done to the will, as shown above').
st_cite(id_quod_est_involuntarium_est_cum_tristitia, 'id quod est involuntarium, est cum tristitia, ut Damascenus et philosophus dicunt', 'that which is done involuntarily is done with grief, as Damascene ... and the Philosopher ... say').
st_cite(aliquando_patitur_aliquis_violentiam_nec_tamen_inde_tristatur, 'Sed aliquando patitur aliquis violentiam, nec tamen inde tristatur', 'But sometimes a man suffers compulsion without being grieved thereby').
st_cite(id_quod_est_a_voluntate_non_potest_esse_involuntarium, 'id quod est a voluntate, non potest esse involuntarium', 'what is from the will cannot be involuntary').
st_cite(aliqua_violenta_sunt_a_voluntate, 'Sed aliqua violenta sunt a voluntate, sicut cum aliquis cum corpore gravi sursum ascendit', 'But some violent actions proceed from the will: for instance, when a man with a heavy body goes upwards').
st_cite(aliquid_est_involuntarium_per_violentiam, 'philosophus et Damascenus dicunt, quod aliquid est involuntarium per violentiam', 'The Philosopher ... and Damascene ... say that "things done under compulsion are involuntary."').
st_cite(implicitum_quod_philosophus_et_damascenus_involuntarium_dicunt_est_involuntarium, '(implicitum:) quod philosophus et Damascenus involuntarium dicunt, est involuntarium', '(implicit:) what the Philosopher and Damascene call involuntary is involuntary').
st_cite(in_rebus_cognoscentibus_violentia_facit_aliquid_esse_contra_voluntatem, 'sicut in rebus quae cognitione carent, violentia aliquid facit contra naturam; ita in rebus cognoscentibus facit aliquid esse contra voluntatem', 'just as in things devoid of knowledge, violence effects something against nature: so in things endowed with knowledge, it effects something against the will').
st_cite(quod_est_contra_voluntatem_dicitur_esse_involuntarium, 'et similiter quod est contra voluntatem, dicitur esse involuntarium', 'and in like manner that which is against the will is said to be "involuntary."').

%   ================================================================
%   a.6  Utrum metus causet involuntarium simpliciter.

conclusio(st(i_ii, 6, 6), prop(a, actum_per_metum, voluntarium_simpliciter)).
conclusio(st(i_ii, 6, 6), prop(e, actum_per_metum, involuntarium_simpliciter)).

%   Obj 1: as violence regards what is contrary to the will now, so fear
%   regards a future evil repugnant to it; and violence causes the
%   involuntary simply.
ratio(st(i_ii, 6, 6), obj(1),
      [ violentia_causat_involuntarium_simpliciter - prop(a, violentum, involuntarium_simpliciter),
        ergo_et_metus_involuntarium_simpliciter_causat - if(prop(a, violentum, involuntarium_simpliciter), prop(a, actum_per_metum, involuntarium_simpliciter)) ],
      prop(a, actum_per_metum, involuntarium_simpliciter)).
%   Obj 2: what is such of itself remains such whatever is added; and
%   what is done through fear is involuntary in itself.
ratio(st(i_ii, 6, 6), obj(2),
      [ quod_est_secundum_se_tale_quolibet_addito_remanet_tale - prop(a, secundum_se_involuntarium, involuntarium_simpliciter),
        illud_quod_per_metum_agitur_secundum_se_est_involuntarium - prop(a, actum_per_metum, secundum_se_involuntarium) ],
      prop(a, actum_per_metum, involuntarium_simpliciter)).
%   Obj 3: what is such without condition is such simply; and what is
%   done through fear is involuntary absolutely, voluntary only under a
%   condition.
ratio(st(i_ii, 6, 6), obj(3),
      [ quod_absque_conditione_est_tale_simpliciter_est_tale - prop(a, absque_conditione_involuntarium, involuntarium_simpliciter),
        id_quod_per_metum_agitur_est_involuntarium_absolute - prop(a, actum_per_metum, absque_conditione_involuntarium) ],
      prop(a, actum_per_metum, involuntarium_simpliciter)).
%   Sed contra: things done through fear are more voluntary than
%   involuntary.
ratio(st(i_ii, 6, 6), sed_contra,
      [ quae_per_metum_aguntur_sunt_magis_voluntaria_quam_involuntaria - prop(a, actum_per_metum, magis_voluntarium_quam_involuntarium),
        implicitum_quod_est_magis_voluntarium_quam_involuntarium_est_simpliciter_voluntarium - prop(a, magis_voluntarium_quam_involuntarium, voluntarium_simpliciter) ],
      prop(a, actum_per_metum, voluntarium_simpliciter)).
%   A thing is simply as it is in act, here and now; and what is done
%   through fear is voluntary here and now, as the cargo thrown overboard
%   in the storm.
ratio(st(i_ii, 6, 6), respondeo,
      [ hoc_quod_fit_per_metum_est_voluntarium_inquantum_est_hic_et_nunc - prop(a, actum_per_metum, voluntarium_prout_est_in_actu_hic_et_nunc),
        unumquodque_simpliciter_esse_dicitur_secundum_quod_est_in_actu - prop(a, voluntarium_prout_est_in_actu_hic_et_nunc, voluntarium_simpliciter) ],
      prop(a, actum_per_metum, voluntarium_simpliciter)).
%   As repugnant to the will, outside this case, it is so only in
%   consideration, and so involuntary in a certain respect.
ratio(st(i_ii, 6, 6), respondeo(2),
      [ prout_repugnat_voluntati_non_est_nisi_secundum_considerationem - prop(a, actum_per_metum, repugnans_voluntati_secundum_considerationem_tantum),
        et_ideo_est_involuntarium_secundum_quid - prop(e, repugnans_voluntati_secundum_considerationem_tantum, involuntarium_simpliciter) ],
      prop(e, actum_per_metum, involuntarium_simpliciter)).
%   Ad 1: in what is done through fear the will is moved towards it, for
%   the sake of avoiding the evil; and what is willed for the sake of
%   something else is voluntary.
ratio(st(i_ii, 6, 6), ad(1),
      [ id_quod_per_metum_agitur_fit_voluntarium_quia_motus_voluntatis_fertur_in_id - prop(a, actum_per_metum, volitum_propter_aliud),
        sufficit_ad_rationem_voluntarii_quod_sit_propter_aliud_voluntarium - prop(a, volitum_propter_aliud, voluntarium) ],
      prop(a, actum_per_metum, voluntarium)).
%   Ad 3: what is done through fear is voluntary without condition, as
%   it is actually done.
ratio(st(i_ii, 6, 6), ad(3),
      [ illud_quod_per_metum_agitur_absque_conditione_est_voluntarium - prop(a, actum_per_metum, absque_conditione_voluntarium),
        implicitum_quod_absque_conditione_est_voluntarium_non_est_absque_conditione_involuntarium - prop(e, absque_conditione_voluntarium, absque_conditione_involuntarium) ],
      prop(e, actum_per_metum, absque_conditione_involuntarium)).

solutio(st(i_ii, 6, 6), 1, nego(ergo_et_metus_involuntarium_simpliciter_causat)).
%   Ad 2: what is such absolutely remains such whatever is added; what
%   is such relatively varies, and the voluntary is said relatively too.
solutio(st(i_ii, 6, 6), 2, distinguo(quod_est_secundum_se_tale_quolibet_addito_remanet_tale, sensus(de_his_quae_absolute_dicuntur), sensus(de_his_quae_relative_dicuntur_sicut_voluntarium))).
solutio(st(i_ii, 6, 6), 3, nego(id_quod_per_metum_agitur_est_involuntarium_absolute)).

st_cite(violentia_causat_involuntarium_simpliciter, 'Sed violentia causat involuntarium simpliciter', 'But violence causes involuntariness simply').
st_cite(ergo_et_metus_involuntarium_simpliciter_causat, 'Sicut enim violentia est respectu eius quod contrariatur praesentialiter voluntati, ita metus est respectu mali futuri quod repugnat voluntati ... Ergo et metus involuntarium simpliciter causat', 'For just as violence regards that which is contrary to the will at the time, so fear regards a future evil which is repugnant to the will ... Therefore fear too causes involuntariness simply').
st_cite(quod_est_secundum_se_tale_quolibet_addito_remanet_tale, 'quod est secundum se tale, quolibet addito remanet tale, sicut quod secundum se est calidum, cuicumque coniungatur, nihilominus est calidum', 'that which is such of itself, remains such, whatever be added to it: thus what is hot of itself, as long as it remains, is still hot, whatever be added to it').
st_cite(illud_quod_per_metum_agitur_secundum_se_est_involuntarium, 'Sed illud quod per metum agitur, secundum se est involuntarium', 'But that which is done through fear, is involuntary in itself').
st_cite(quod_absque_conditione_est_tale_simpliciter_est_tale, 'quod sub conditione est tale, secundum quid est tale; quod autem absque conditione est tale, simpliciter est tale', 'that which is such, subject to a condition, is such in a certain respect; whereas what is such, without any condition, is such simply').
st_cite(id_quod_per_metum_agitur_est_involuntarium_absolute, 'Sed id quod per metum agitur, est involuntarium absolute, non est autem voluntarium nisi sub conditione, scilicet ut vitetur malum quod timetur', 'But that which is done through fear, is absolutely involuntary; and is not voluntary, save under a condition, namely, in order that the evil feared may be avoided').
st_cite(quae_per_metum_aguntur_sunt_magis_voluntaria_quam_involuntaria, 'Gregorius Nyssenus dicit, et etiam philosophus quod huiusmodi quae per metum aguntur, sunt magis voluntaria quam involuntaria', 'the Philosopher ... say that such things as are done through fear are "voluntary rather than involuntary."').
st_cite(implicitum_quod_est_magis_voluntarium_quam_involuntarium_est_simpliciter_voluntarium, '(implicitum:) quod est magis voluntarium quam involuntarium, est simpliciter voluntarium', '(implicit:) what is voluntary rather than involuntary is voluntary simply').
st_cite(hoc_quod_fit_per_metum_est_voluntarium_inquantum_est_hic_et_nunc, 'Sic autem hoc quod fit per metum, est voluntarium, inquantum scilicet est hic et nunc, prout scilicet in hoc casu est impedimentum maioris mali quod timebatur', 'And that which is done through fear is voluntary, inasmuch as it is here and now, that is to say, in so far as, under the circumstances, it hinders a greater evil which was feared').
st_cite(unumquodque_simpliciter_esse_dicitur_secundum_quod_est_in_actu, 'Unumquodque enim simpliciter esse dicitur secundum quod est in actu, secundum autem quod est in sola apprehensione, non est simpliciter, sed secundum quid', 'For a thing is said to be simply, according as it is in act; but according as it is only in apprehension, it is not simply, but in a certain respect').
st_cite(prout_repugnat_voluntati_non_est_nisi_secundum_considerationem, 'Sed quod accipiatur id quod per metum fit, ut extra hunc casum existens, prout repugnat voluntati, hoc non est nisi secundum considerationem tantum', 'But if we consider what is done through fear, as outside this particular case, and inasmuch as it is repugnant to the will, this is merely a consideration of the mind').
st_cite(et_ideo_est_involuntarium_secundum_quid, 'Et ideo est involuntarium secundum quid, idest prout consideratur extra hunc casum existens', 'And consequently what is done through fear is involuntary, considered in that respect, that is to say, outside the actual circumstances of the case').
st_cite(id_quod_per_metum_agitur_fit_voluntarium_quia_motus_voluntatis_fertur_in_id, 'sed id quod per metum agitur, fit voluntarium, ideo quia motus voluntatis fertur in id, licet non propter seipsum, sed propter aliud', 'whereas what is done through fear, becomes voluntary, because the will is moved towards it, albeit not for its own sake, but on account of something else').
st_cite(sufficit_ad_rationem_voluntarii_quod_sit_propter_aliud_voluntarium, 'Sufficit enim ad rationem voluntarii quod sit propter aliud voluntarium', 'For the conditions of a voluntary act are satisfied, if it be done on account of something else voluntary').
st_cite(illud_quod_per_metum_agitur_absque_conditione_est_voluntarium, 'illud quod per metum agitur, absque conditione est voluntarium, idest secundum quod actu agitur', 'That which is done through fear, is voluntary without any condition, that is to say, according as it is actually done').
st_cite(implicitum_quod_absque_conditione_est_voluntarium_non_est_absque_conditione_involuntarium, '(implicitum:) quod absque conditione est voluntarium, non est absque conditione involuntarium', '(implicit:) what is voluntary without condition is not involuntary without condition').

%   ================================================================
%   a.7  Utrum concupiscentia causet involuntarium.

conclusio(st(i_ii, 6, 7), prop(e, actum_per_concupiscentiam, involuntarium)).
conclusio(st(i_ii, 6, 7), prop(a, actum_per_concupiscentiam, voluntarium)).

%   Obj 1: concupiscence is a passion, as fear is; and fear causes the
%   involuntary in a way.
ratio(st(i_ii, 6, 7), obj(1),
      [ metus_causat_quodammodo_involuntarium - prop(a, actum_per_metum, quodammodo_involuntarium),
        ergo_etiam_concupiscentia_causat_involuntarium - if(prop(a, actum_per_metum, quodammodo_involuntarium), prop(a, actum_per_concupiscentiam, involuntarium)) ],
      prop(a, actum_per_concupiscentiam, involuntarium)).
%   Obj 2: the incontinent acts through concupiscence against his
%   purpose, as the timid through fear; and fear causes the involuntary
%   in a way.
ratio(st(i_ii, 6, 7), obj(2),
      [ timor_aliquo_modo_causat_involuntarium - prop(a, actum_per_metum, quodammodo_involuntarium),
        ergo_et_concupiscentia_per_quam_incontinens_agit_contra_propositum_causat_involuntarium - if(prop(a, actum_per_metum, quodammodo_involuntarium), prop(a, actum_per_concupiscentiam, involuntarium)) ],
      prop(a, actum_per_concupiscentiam, involuntarium)).
%   Obj 3: knowledge is required for the voluntary; and concupiscence
%   corrupts knowledge.  (It concludes that what is done through
%   concupiscence is not voluntary.)
ratio(st(i_ii, 6, 7), obj(3),
      [ ad_voluntarium_requiritur_cognitio - prop(a, voluntarium, cum_cognitione_actum),
        concupiscentia_corrumpit_cognitionem - prop(e, actum_per_concupiscentiam, cum_cognitione_actum) ],
      prop(e, actum_per_concupiscentiam, voluntarium)).
%   Sed contra: the involuntary deserves mercy and is done with sorrow;
%   neither fits what is done through concupiscence.
ratio(st(i_ii, 6, 7), sed_contra,
      [ involuntarium_est_misericordia_dignum_et_cum_tristitia_agitur - prop(a, involuntarium, misericordia_dignum_et_cum_tristitia_actum),
        neutrum_competit_ei_quod_per_concupiscentiam_agitur - prop(e, actum_per_concupiscentiam, misericordia_dignum_et_cum_tristitia_actum) ],
      prop(e, actum_per_concupiscentiam, involuntarium)).
%   A thing is voluntary because the will is moved to it; and
%   concupiscence inclines the will to will what is desired.
ratio(st(i_ii, 6, 7), respondeo,
      [ per_concupiscentiam_voluntas_inclinatur_ad_volendum_id_quod_concupiscitur - prop(a, actum_per_concupiscentiam, in_quod_voluntas_fertur),
        dicitur_aliquid_voluntarium_ex_eo_quod_voluntas_in_id_fertur - prop(a, in_quod_voluntas_fertur, voluntarium) ],
      prop(a, actum_per_concupiscentiam, voluntarium)).
%   And so concupiscence makes a thing voluntary rather than involuntary.
ratio(st(i_ii, 6, 7), respondeo(2),
      [ per_concupiscentiam_voluntas_inclinatur_ad_volendum_id_quod_concupiscitur - prop(a, actum_per_concupiscentiam, in_quod_voluntas_fertur),
        concupiscentia_magis_facit_ad_hoc_quod_aliquid_sit_voluntarium_quam_involuntarium - prop(e, in_quod_voluntas_fertur, involuntarium) ],
      prop(e, actum_per_concupiscentiam, involuntarium)).
%   Ad 1: fear regards evil, concupiscence good; and good harmonizes
%   with the will.
ratio(st(i_ii, 6, 7), ad(1),
      [ concupiscentia_respicit_bonum - prop(a, actum_per_concupiscentiam, respiciens_bonum),
        bonum_est_voluntati_consonum - prop(a, respiciens_bonum, consonum_voluntati) ],
      prop(a, actum_per_concupiscentiam, consonum_voluntati)).
%   Ad 2: he who acts from concupiscence does not keep his former will,
%   but wills now what he did before repudiate; and so it is nowise
%   involuntary.
ratio(st(i_ii, 6, 7), ad(2),
      [ in_eo_qui_agit_per_concupiscentiam_voluntas_mutatur_ad_volendum_id_quod_prius_repudiabat - prop(a, actum_per_concupiscentiam, quod_agens_nunc_vult),
        quod_per_concupiscentiam_agitur_nullo_modo_est_involuntarium - prop(e, quod_agens_nunc_vult, involuntarium) ],
      prop(e, actum_per_concupiscentiam, involuntarium)).

solutio(st(i_ii, 6, 7), 1, nego(ergo_etiam_concupiscentia_causat_involuntarium)).
solutio(st(i_ii, 6, 7), 2, nego(ergo_et_concupiscentia_per_quam_incontinens_agit_contra_propositum_causat_involuntarium)).
%   Ad 3: concupiscence does not take away the power of knowing, but
%   only the actual consideration of the particular act, and that is
%   itself voluntary.
solutio(st(i_ii, 6, 7), 3, distinguo(concupiscentia_corrumpit_cognitionem, sensus(quantum_ad_considerationem_actualem_in_particulari_agibili), sensus(quantum_ad_potestatem_cognoscendi))).

st_cite(metus_causat_quodammodo_involuntarium, 'Sed metus causat quodammodo involuntarium', 'But fear causes involuntariness to a certain extent').
st_cite(ergo_etiam_concupiscentia_causat_involuntarium, 'Sicut enim metus est quaedam passio, ita et concupiscentia ... Ergo etiam concupiscentia', 'For just as fear is a passion, so is concupiscence ... Therefore concupiscence does so too').
st_cite(timor_aliquo_modo_causat_involuntarium, 'Sed timor aliquo modo causat involuntarium', 'But fear causes involuntariness to a certain extent').
st_cite(ergo_et_concupiscentia_per_quam_incontinens_agit_contra_propositum_causat_involuntarium, 'sicut per timorem timidus agit contra id quod proponebat, ita incontinens propter concupiscentiam ... Ergo et concupiscentia', 'just as the timid man through fear acts counter to that which he proposed, so does the incontinent, through concupiscence ... Therefore concupiscence does so also').
st_cite(ad_voluntarium_requiritur_cognitio, 'ad voluntarium requiritur cognitio', 'knowledge is necessary for voluntariness').
st_cite(concupiscentia_corrumpit_cognitionem, 'Sed concupiscentia corrumpit cognitionem, dicit enim philosophus, in VI Ethic., quod delectatio, sive concupiscentia delectationis, corrumpit aestimationem prudentiae', 'But concupiscence impairs knowledge; for the Philosopher says ... that "delight," or the lust of pleasure, "destroys the judgment of prudence."').
st_cite(involuntarium_est_misericordia_dignum_et_cum_tristitia_agitur, 'Damascenus dicit, involuntarium est misericordia vel indulgentia dignum, et cum tristitia agitur', 'Damascene says ...: "The involuntary act deserves mercy or indulgence, and is done with regret."').
st_cite(neutrum_competit_ei_quod_per_concupiscentiam_agitur, 'Sed neutrum horum competit ei quod per concupiscentiam agitur', 'But neither of these can be said of that which is done out of concupiscence').
st_cite(per_concupiscentiam_voluntas_inclinatur_ad_volendum_id_quod_concupiscitur, 'Per concupiscentiam autem voluntas inclinatur ad volendum id quod concupiscitur', 'Now concupiscence inclines the will to desire the object of concupiscence').
st_cite(dicitur_aliquid_voluntarium_ex_eo_quod_voluntas_in_id_fertur, 'Dicitur enim aliquid voluntarium ex eo quod voluntas in id fertur', 'For a thing is said to be voluntary, from the fact that the will is moved to it').
st_cite(concupiscentia_magis_facit_ad_hoc_quod_aliquid_sit_voluntarium_quam_involuntarium, 'Et ideo concupiscentia magis facit ad hoc quod aliquid sit voluntarium, quam quod sit involuntarium', 'Therefore the effect of concupiscence is to make something to be voluntary rather than involuntary').
st_cite(concupiscentia_respicit_bonum, 'timor est de malo, concupiscentia autem respicit bonum', 'Fear regards evil, but concupiscence regards good').
st_cite(bonum_est_voluntati_consonum, 'Malum autem secundum se contrariatur voluntati, sed bonum est voluntati consonum', 'Now evil of itself is counter to the will, whereas good harmonizes with the will').
st_cite(in_eo_qui_agit_per_concupiscentiam_voluntas_mutatur_ad_volendum_id_quod_prius_repudiabat, 'Sed in eo qui agit aliquid per concupiscentiam, sicut est incontinens, non manet prior voluntas, qua repudiabat illud quod concupiscitur, sed mutatur ad volendum id quod prius repudiabat', 'But he that acts from concupiscence, e.g. an incontinent man, does not retain his former will whereby he repudiated the object of his concupiscence; for his will is changed so that he desires that which previously he repudiated').
st_cite(quod_per_concupiscentiam_agitur_nullo_modo_est_involuntarium, 'Et ideo quod per metum agitur, quodammodo est involuntarium, sed quod per concupiscentiam agitur, nullo modo', 'Accordingly, that which is done out of fear is involuntary, to a certain extent, but that which is done from concupiscence is nowise involuntary').

%   ================================================================
%   a.8  Utrum ignorantia causet involuntarium.

conclusio(st(i_ii, 6, 8), prop(a, ignorantia, causa_involuntarii)).
conclusio(st(i_ii, 6, 8), prop(a, ignorantia_antecedens, causa_involuntarii_simpliciter)).
conclusio(st(i_ii, 6, 8), prop(e, ignorantia_concomitans, causa_involuntarii)).
conclusio(st(i_ii, 6, 8), prop(e, ignorantia_consequens, causa_involuntarii_simpliciter)).

%   Obj 1: the involuntary deserves pardon; and sometimes what is done
%   through ignorance does not.
ratio(st(i_ii, 6, 8), obj(1),
      [ involuntarium_veniam_meretur - prop(a, causa_involuntarii, causa_eius_quod_veniam_meretur),
        interdum_quod_per_ignorantiam_agitur_veniam_non_meretur - prop(e, ignorantia, causa_eius_quod_veniam_meretur) ],
      prop(e, ignorantia, causa_involuntarii)).
%   Obj 2: every sin is with ignorance; so if ignorance caused the
%   involuntary every sin would be involuntary, against Augustine.
ratio(st(i_ii, 6, 8), obj(2),
      [ omne_peccatum_est_cum_ignorantia - prop(a, ignorantia, comes_omnis_peccati),
        si_ignorantia_involuntarium_causet_omne_peccatum_esset_involuntarium - prop(e, comes_omnis_peccati, causa_involuntarii) ],
      prop(e, ignorantia, causa_involuntarii)).
%   Obj 3: the involuntary is with sorrow; and some things are done in
%   ignorance without sorrow, as killing a foe thought to be a stag.
ratio(st(i_ii, 6, 8), obj(3),
      [ involuntarium_cum_tristitia_est - prop(a, causa_involuntarii, causa_actus_cum_tristitia),
        quaedam_ignoranter_aguntur_et_sine_tristitia - prop(e, ignorantia, causa_actus_cum_tristitia) ],
      prop(e, ignorantia, causa_involuntarii)).
%   Sed contra: Damascene and the Philosopher say that something is
%   involuntary through ignorance.
ratio(st(i_ii, 6, 8), sed_contra,
      [ involuntarium_quoddam_est_per_ignorantiam - prop(a, ignorantia, per_quod_est_quoddam_involuntarium),
        implicitum_per_quod_est_quoddam_involuntarium_est_causa_involuntarii - prop(a, per_quod_est_quoddam_involuntarium, causa_involuntarii) ],
      prop(a, ignorantia, causa_involuntarii)).
%   Ignorance causes the involuntary in so far as it deprives one of the
%   knowledge that the voluntary presupposes.
ratio(st(i_ii, 6, 8), respondeo,
      [ ignorantia_privat_cognitionem_quae_praeexigitur_ad_voluntarium - prop(a, ignorantia, privans_cognitionem_quae_praeexigitur_ad_voluntarium),
        ignorantia_habet_causare_involuntarium_ea_ratione_qua_privat_cognitionem - prop(a, privans_cognitionem_quae_praeexigitur_ad_voluntarium, causa_involuntarii) ],
      prop(a, ignorantia, causa_involuntarii)).
%   Antecedent ignorance, not voluntary, causes a man to will what he
%   would not otherwise will; it causes the involuntary simply.
ratio(st(i_ii, 6, 8), respondeo(2),
      [ ignorantia_antecedens_est_causa_volendi_quod_alias_homo_non_vellet - prop(a, ignorantia_antecedens, causa_volendi_quod_alias_homo_non_vellet),
        talis_ignorantia_causat_involuntarium_simpliciter - prop(a, causa_volendi_quod_alias_homo_non_vellet, causa_involuntarii_simpliciter) ],
      prop(a, ignorantia_antecedens, causa_involuntarii_simpliciter)).
%   Concomitant ignorance is of what would be done even if it were
%   known; it causes nothing repugnant to the will.
ratio(st(i_ii, 6, 8), respondeo(3),
      [ ignorantia_concomitans_est_de_eo_quod_etiam_si_sciretur_ageretur - prop(a, ignorantia_concomitans, ignorantia_eius_quod_etiam_si_sciretur_ageretur),
        talis_ignorantia_non_facit_involuntarium - prop(e, ignorantia_eius_quod_etiam_si_sciretur_ageretur, causa_involuntarii) ],
      prop(e, ignorantia_concomitans, causa_involuntarii)).
%   Consequent ignorance is itself voluntary, and so cannot cause the
%   involuntary simply.
ratio(st(i_ii, 6, 8), respondeo(4),
      [ ignorantia_consequens_est_voluntaria - prop(a, ignorantia_consequens, ignorantia_voluntaria),
        ignorantia_voluntaria_non_potest_causare_simpliciter_involuntarium - prop(e, ignorantia_voluntaria, causa_involuntarii_simpliciter) ],
      prop(e, ignorantia_consequens, causa_involuntarii_simpliciter)).

%   One reply to all: the first objection deals with ignorance of what
%   one is bound to know; the second with ignorance of choice, voluntary
%   in a way; the third with concomitant ignorance.
solutio(st(i_ii, 6, 8), 1, distinguo(interdum_quod_per_ignorantiam_agitur_veniam_non_meretur, sensus(de_ignorantia_eorum_quae_quis_tenetur_scire), sensus(de_ignorantia_antecedente_quae_non_est_voluntaria))).
solutio(st(i_ii, 6, 8), 2, distinguo(omne_peccatum_est_cum_ignorantia, sensus(de_ignorantia_electionis_quae_quodammodo_est_voluntaria), sensus(de_ignorantia_antecedente_quae_non_est_voluntaria))).
solutio(st(i_ii, 6, 8), 3, distinguo(quaedam_ignoranter_aguntur_et_sine_tristitia, sensus(de_ignorantia_quae_concomitanter_se_habet_ad_voluntatem), sensus(de_ignorantia_antecedente_quae_non_est_voluntaria))).

st_cite(involuntarium_veniam_meretur, 'Involuntarium enim veniam meretur, ut Damascenus dicit', 'For "the involuntary act deserves pardon," as Damascene says').
st_cite(interdum_quod_per_ignorantiam_agitur_veniam_non_meretur, 'Sed interdum quod per ignorantiam agitur, veniam non meretur; secundum illud I ad Cor. XIV, si quis ignorat, ignorabitur', 'But sometimes that which is done through ignorance does not deserve pardon, according to 1 Cor. 14:38: "If any man know not, he shall not be known."').
st_cite(omne_peccatum_est_cum_ignorantia, 'omne peccatum est cum ignorantia; secundum illud Prov. XIV, errant qui operantur malum', 'every sin implies ignorance; according to Prov. 14: 22: "They err, that work evil."').
st_cite(si_ignorantia_involuntarium_causet_omne_peccatum_esset_involuntarium, 'Si igitur ignorantia involuntarium causet, sequeretur quod omne peccatum esset involuntarium. Quod est contra Augustinum dicentem quod omne peccatum est voluntarium', 'If, therefore, ignorance causes involuntariness, it would follow that every sin is involuntary: which is opposed to the saying of Augustine, that "every sin is voluntary"').
st_cite(involuntarium_cum_tristitia_est, 'involuntarium cum tristitia est, ut Damascenus dicit', '"involuntariness is not without sadness," as Damascene says').
st_cite(quaedam_ignoranter_aguntur_et_sine_tristitia, 'Sed quaedam ignoranter aguntur, et sine tristitia, puta si aliquis occidit hostem quem quaerit occidere, putans occidere cervum', 'But some things are done out of ignorance, but without sadness: for instance, a man may kill a foe, whom he wishes to kill, thinking at the time that he is killing a stag').
st_cite(involuntarium_quoddam_est_per_ignorantiam, 'Damascenus et philosophus dicunt, quod involuntarium quoddam est per ignorantiam', 'Damascene ... and the Philosopher ... say that "what is done through ignorance is involuntary."').
st_cite(implicitum_per_quod_est_quoddam_involuntarium_est_causa_involuntarii, '(implicitum:) per quod est quoddam involuntarium, est causa involuntarii', '(implicit:) that through which something is involuntary is a cause of involuntariness').
st_cite(ignorantia_privat_cognitionem_quae_praeexigitur_ad_voluntarium, 'ignorantia ... privat cognitionem, quae praeexigitur ad voluntarium', 'ignorance ... deprives one of knowledge, which is a necessary condition of voluntariness').
st_cite(ignorantia_habet_causare_involuntarium_ea_ratione_qua_privat_cognitionem, 'ignorantia habet causare involuntarium ea ratione qua privat cognitionem', 'If ignorance causes involuntariness, it is in so far as it deprives one of knowledge').
st_cite(ignorantia_antecedens_est_causa_volendi_quod_alias_homo_non_vellet, 'Antecedenter autem se habet ad voluntatem ignorantia, quando non est voluntaria, et tamen est causa volendi quod alias homo non vellet', 'Ignorance is "antecedent" to the act of the will, when it is not voluntary, and yet is the cause of man''s willing what he would not will otherwise').
st_cite(talis_ignorantia_causat_involuntarium_simpliciter, 'Et talis ignorantia causat involuntarium simpliciter', 'Such ignorance causes involuntariness simply').
st_cite(ignorantia_concomitans_est_de_eo_quod_etiam_si_sciretur_ageretur, 'Concomitanter quidem, quando ignorantia est de eo quod agitur, tamen, etiam si sciretur, nihilominus ageretur', '"Concomitantly," when there is ignorance of what is done; but, so that even if it were known, it would be done').
st_cite(talis_ignorantia_non_facit_involuntarium, 'Et talis ignorantia non facit involuntarium, ut philosophus dicit, quia non causat aliquid quod sit repugnans voluntati', 'And ignorance of this kind, as the Philosopher states ..., does not cause involuntariness, since it is not the cause of anything that is repugnant to the will').
st_cite(ignorantia_consequens_est_voluntaria, 'Consequenter autem se habet ignorantia ad voluntatem, inquantum ipsa ignorantia est voluntaria', 'Ignorance is "consequent" to the act of the will, in so far as ignorance itself is voluntary').
st_cite(ignorantia_voluntaria_non_potest_causare_simpliciter_involuntarium, 'Cum autem ipsa ignorantia sit voluntaria aliquo istorum modorum, non potest causare simpliciter involuntarium', 'Accordingly, if in either of these ways, ignorance is voluntary, it cannot cause involuntariness simply').
