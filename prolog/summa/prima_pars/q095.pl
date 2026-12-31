/*  summa/prima_pars/q095.pl -- I q.95, what belongs to the will of the
    first man, his grace and justice.

    De his quae pertinent ad voluntatem primi hominis, scilicet de
    gratia et iustitia: the first man was created in grace (a.1); in
    the state of innocence he had passions of the soul, but only those
    of good and consequent on the judgment of reason (a.2); he had in
    some way all the virtues (a.3); and his works were more efficacious
    for merit than ours as to grace and the absolute quantity of the
    work, less as to its proportional quantity (a.4).  Texts are in
    summa/data/prima_pars/q095.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum primus homo fuerit creatus in gratia.

conclusio(st(i, 95, 1), prop(a, primus_homo, created_in_grace)).

ratio(st(i, 95, 1), obj(1),
      [ factus_est_primus_adam_in_animam_viventem - prop(e, primus_homo, made_into_a_quickening_spirit),
        vivificatio_spiritus_est_per_gratiam - prop(a, created_in_grace, made_into_a_quickening_spirit) ],
      prop(e, primus_homo, created_in_grace)).
ratio(st(i, 95, 1), obj(2),
      [ adam_non_habuit_spiritum_sanctum - prop(e, primus_homo, possessing_the_holy_ghost),
        quicumque_habet_gratiam_habet_spiritum_sanctum - prop(a, created_in_grace, possessing_the_holy_ghost) ],
      prop(e, primus_homo, created_in_grace)).
ratio(st(i, 95, 1), obj(3),
      [ prius_ostenderet_quid_posset_liberum_arbitrium - prop(a, primus_homo, one_in_whom_god_first_showed_what_free_will_could_do),
        primo_condidit_hominem_in_sola_naturali_arbitrii_libertate - prop(e, one_in_whom_god_first_showed_what_free_will_could_do, created_in_grace) ],
      prop(e, primus_homo, created_in_grace)).
ratio(st(i, 95, 1), obj(4),
      [ datum_est_auxilium_per_quod_stare_poterat_sed_non_proficere - prop(e, primus_homo, able_to_advance_by_merit),
        quicumque_habet_gratiam_potest_proficere_per_meritum - prop(a, created_in_grace, able_to_advance_by_merit) ],
      prop(e, primus_homo, created_in_grace)).
ratio(st(i, 95, 1), obj(5),
      [ requiritur_consensus_ex_parte_recipientis - prop(a, created_in_grace, consenting_to_grace_in_the_first_instant_of_his_creation),
        non_potuit_consentire_gratiae_in_primo_instanti - prop(e, primus_homo, consenting_to_grace_in_the_first_instant_of_his_creation) ],
      prop(e, primus_homo, created_in_grace)).
ratio(st(i, 95, 1), obj(6),
      [ in_homine_gratia_praecessit_gloriam - prop(a, primus_homo, having_grace_before_glory),
        multo_magis_natura_praecessit_gratiam - if(prop(a, primus_homo, having_grace_before_glory), prop(e, primus_homo, created_in_grace)) ],
      prop(e, primus_homo, created_in_grace)).
ratio(st(i, 95, 1), sed_contra,
      [ angelus_est_creatus_in_gratia - prop(a, angel, created_in_grace),
        homo_et_angelus_aequaliter_ordinantur_ad_gratiam - if(prop(a, angel, created_in_grace), prop(a, primus_homo, created_in_grace)) ],
      prop(a, primus_homo, created_in_grace)).
%   God made man right: reason subject to God, the lower powers to
%   reason, the body to the soul.  The second and third subjections were
%   not natural, or they would have remained after sin; so neither was
%   the first, which caused them, the effect not being greater than the
%   cause: it was by a supernatural gift of grace.
ratio(st(i, 95, 1), respondeo,
      [ deus_fecit_hominem_rectum_in_rectitudine_primi_status - prop(a, primus_homo, made_in_the_rectitude_of_the_first_state),
        rectitudo_primi_status_erat_secundum_donum_gratiae - prop(a, made_in_the_rectitude_of_the_first_state, created_in_grace) ],
      prop(a, primus_homo, created_in_grace)).
%   Ad 3: God first showed what free will could do before confirmation,
%   and what was gained after by confirming grace; that is no priority
%   of creation without grace.
ratio(st(i, 95, 1), ad(3),
      [ prius_ostendit_quid_posset_liberum_arbitrium_ante_confirmationem - prop(a, primus_homo, one_in_whom_god_first_showed_what_free_will_could_do),
        etsi_homo_fuerit_creatus_in_gratia - prop(a, primus_homo, created_in_grace) ],
      prop(i, one_in_whom_god_first_showed_what_free_will_could_do, created_in_grace)).
%   Ad 5: the motion of the will is not continuous, so nothing prevents
%   the first man consenting to grace in the first instant.
ratio(st(i, 95, 1), ad(5),
      [ nihil_prohibet_in_primo_instanti_gratiae_consensisse - prop(a, primus_homo, consenting_to_grace_in_the_first_instant_of_his_creation) ],
      prop(a, primus_homo, consenting_to_grace_in_the_first_instant_of_his_creation)).
%   Ad 6: we merit glory by an act of grace, but not grace by an act of
%   nature; so the comparison fails.
ratio(st(i, 95, 1), ad(6),
      [ non_gratiam_meremur_per_actum_naturae - prop(e, primus_homo, meriting_grace_by_an_act_of_nature) ],
      prop(e, primus_homo, meriting_grace_by_an_act_of_nature)).

solutio(st(i, 95, 1), 1, distinguo(factus_est_primus_adam_in_animam_viventem, sensus(secundum_corpus), sensus(secundum_animam))).
solutio(st(i, 95, 1), 2, distinguo(adam_non_habuit_spiritum_sanctum, sensus(sicut_nunc_est_in_fidelibus_qui_statim_post_mortem_admittuntur), sensus(aliquo_modo_sicut_in_aliis_iustis))).
solutio(st(i, 95, 1), 3, nego(primo_condidit_hominem_in_sola_naturali_arbitrii_libertate)).
solutio(st(i, 95, 1), 4, distinguo(datum_est_auxilium_per_quod_stare_poterat_sed_non_proficere, sensus(ex_creatione_naturae), sensus(ex_superadditione_gratiae))).
%   Ad 5 grants that consent presupposes an existing subject, and denies
%   only that it must come after the first instant: the will's motion is
%   not continuous.  So what is denied is the step to "not in the first
%   instant", named for it.
solutio(st(i, 95, 1), 5, nego(non_potuit_consentire_gratiae_in_primo_instanti)).
solutio(st(i, 95, 1), 6, nego(multo_magis_natura_praecessit_gratiam)).

st_cite(factus_est_primus_adam_in_animam_viventem, 'apostolus enim, I Cor. XV, distinguens Adam a Christo, dicit, factus est primus Adam in animam viventem; novissimus autem in spiritum vivificantem', 'for the Apostle, distinguishing between Adam and Christ, says (1 Cor. 15:45): "The first Adam was made into a living soul; the last Adam into a quickening spirit."').
st_cite(vivificatio_spiritus_est_per_gratiam, 'sed vivificatio spiritus est per gratiam', 'but the spirit is quickened by grace').
st_cite(adam_non_habuit_spiritum_sanctum, 'Augustinus dicit, in libro de quaestionibus veteris et novi testamenti, quod Adam non habuit spiritum sanctum', '"Adam did not possess the Holy Ghost."').
st_cite(quicumque_habet_gratiam_habet_spiritum_sanctum, 'sed quicumque habet gratiam, habet spiritum sanctum', 'but whoever possesses grace has the Holy Ghost').
st_cite(prius_ostenderet_quid_posset_liberum_arbitrium, 'Deus sic ordinavit Angelorum et hominum vitam, ut prius in eis ostenderet quid posset eorum liberum arbitrium, deinde quid posset suae gratiae beneficium', '"God so ordered the life of the angels and men, as to show first what they could do by free-will, then what they could do by His grace"').
st_cite(primo_condidit_hominem_in_sola_naturali_arbitrii_libertate, 'primo ergo condidit hominem et Angelum in sola naturali arbitrii libertate, et postmodum eis gratiam contulit', 'God thus first created men and angels in the state of natural free-will only; and afterwards bestowed grace on them').
st_cite(datum_est_auxilium_per_quod_stare_poterat_sed_non_proficere, 'Magister dicit, in XXIV distinctione libri II Sent., quod homini in creatione datum est auxilium per quod stare poterat, sed non poterat proficere', 'the Master says (Sent. ii, D, xxiv): "When man was created he was given sufficient help to stand, but not sufficient to advance."').
st_cite(quicumque_habet_gratiam_potest_proficere_per_meritum, 'quicumque autem habet gratiam, potest proficere per meritum', 'but whoever has grace can advance by merit').
st_cite(requiritur_consensus_ex_parte_recipientis, 'ad hoc quod aliquis accipiat gratiam, requiritur consensus ex parte recipientis', 'the reception of grace requires the consent of the recipient').
st_cite(non_potuit_consentire_gratiae_in_primo_instanti, 'sed consensus in gratiam esse non potest nisi prius existentis. Ergo homo non accepit gratiam in primo instanti suae creationis', 'but consent presupposes existence. Therefore man did not receive grace in the first moment of his creation').
st_cite(in_homine_gratia_praecessit_gloriam, 'sed in homine gratia praecessit gloriam', 'but in man grace precedes glory').
st_cite(multo_magis_natura_praecessit_gratiam, 'natura plus distat a gratia quam gratia a gloria ... Ergo multo magis natura praecessit gratiam', 'nature is more distant from grace than grace is from glory ... Therefore much more did nature precede grace').
st_cite(angelus_est_creatus_in_gratia, 'sed Angelus est creatus in gratia, dicit enim Augustinus, XII de Civ. Dei, quod Deus simul erat in eis condens naturam et largiens gratiam', 'but the angels were created in grace, for Augustine says (De Civ. Dei xii, 9): "God at the same time fashioned their nature and endowed them with grace."').
st_cite(homo_et_angelus_aequaliter_ordinantur_ad_gratiam, 'homo et Angelus aequaliter ordinantur ad gratiam ... Ergo et homo creatus fuit in gratia', 'man and angel are both ordained to grace ... Therefore man also was created in grace').
st_cite(deus_fecit_hominem_rectum_in_rectitudine_primi_status, 'ipsa rectitudo primi status, in qua Deus hominem fecit, secundum illud Eccle. VII, Deus fecit hominem rectum', 'the very rectitude of the primitive state, wherewith man was endowed by God ... according to Eccles. 7:30, "God made man right."').
st_cite(rectitudo_primi_status_erat_secundum_donum_gratiae, 'unde manifestum est quod et illa prima subiectio, qua ratio Deo subdebatur, non erat solum secundum naturam, sed secundum supernaturale donum gratiae, non enim potest esse quod effectus sit potior quam causa', 'hence it is clear that also the primitive subjection by virtue of which reason was subject to God, was not a merely natural gift, but a supernatural endowment of grace; for it is not possible that the effect should be of greater efficiency than the cause').
st_cite(prius_ostendit_quid_posset_liberum_arbitrium_ante_confirmationem, 'sed quod prius ostendit quid in eis posset liberum arbitrium ante confirmationem', 'but that God shows first what their free-will could do before being confirmed in grace').
st_cite(etsi_homo_fuerit_creatus_in_gratia, 'etsi homo fuerit creatus in gratia, non tamen habuit ex creatione naturae quod posset proficere per meritum, sed ex superadditione gratiae', 'though man was created in grace, yet it was not by virtue of the nature wherein he was created that he could advance by merit, but by virtue of the grace which was added').
st_cite(nihil_prohibet_in_primo_instanti_gratiae_consensisse, 'cum motus voluntatis non sit continuus, nihil prohibet etiam in primo instanti suae creationis primum hominem gratiae consensisse', 'as the motion of the will is not continuous there is nothing against the first man having consented to grace even in the first moment of his existence').
st_cite(non_gratiam_meremur_per_actum_naturae, 'gloriam meremur per actum gratiae, non autem gratiam per actum naturae. Unde non est similis ratio', 'we merit glory by an act of grace; but we do not merit grace by an act of nature; hence the comparison fails').

%   ================================================================
%   a.2  Utrum in primo homine fuerint passiones animae.

conclusio(st(i, 95, 2), prop(a, primus_homo, having_passions_of_the_soul)).
conclusio(st(i, 95, 2), prop(e, primus_homo, having_passions_with_evil_as_their_object)).
conclusio(st(i, 95, 2), prop(a, primus_homo, having_passions_only_consequent_on_the_judgment_of_reason)).

ratio(st(i, 95, 2), obj(1),
      [ secundum_passiones_caro_concupiscit_adversus_spiritum - prop(a, having_passions_of_the_soul, one_whose_flesh_lusts_against_the_spirit),
        hoc_non_erat_in_statu_innocentiae - prop(e, primus_homo, one_whose_flesh_lusts_against_the_spirit) ],
      prop(e, primus_homo, having_passions_of_the_soul)).
ratio(st(i, 95, 2), obj(2),
      [ corpus_adae_fuit_impassibile - prop(a, corpus_primi_hominis, impassible),
        anima_adae_erat_nobilior_quam_corpus - if(prop(a, corpus_primi_hominis, impassible), prop(e, primus_homo, having_passions_of_the_soul)) ],
      prop(e, primus_homo, having_passions_of_the_soul)).
ratio(st(i, 95, 2), obj(3),
      [ in_adam_fuit_virtus_moralis_perfecta - prop(a, primus_homo, having_perfect_moral_virtue),
        per_virtutem_moralem_comprimuntur_passiones - prop(e, having_perfect_moral_virtue, having_passions_of_the_soul) ],
      prop(e, primus_homo, having_passions_of_the_soul)).
ratio(st(i, 95, 2), sed_contra,
      [ erat_in_eis_amor_imperturbatus_in_deum - prop(a, primus_homo, having_passions_of_the_soul) ],
      prop(a, primus_homo, having_passions_of_the_soul)).
%   The passions are in the sensual appetite, whose object is good and
%   evil.  The passions regarding present good, as joy and love, and
%   future good to be had in its time, as desire and hope, were in the
%   state of innocence.
ratio(st(i, 95, 2), respondeo(1),
      [ illae_passiones_quae_possunt_esse_boni_praesentis_fuerunt - prop(a, primus_homo, having_love_and_joy_of_present_good),
        passiones_animae_ordinantur_ad_bonum_ut_amor_et_gaudium - prop(a, having_love_and_joy_of_present_good, having_passions_of_the_soul) ],
      prop(a, primus_homo, having_passions_of_the_soul)).
%   In the first state no evil was present or imminent; so the passions
%   regarding evil, as fear and sorrow, were not in Adam.
ratio(st(i, 95, 2), respondeo(2),
      [ passiones_quaedam_ordinantur_ad_malum - prop(a, having_passions_with_evil_as_their_object, one_to_whom_some_evil_is_present_or_imminent),
        in_primo_statu_nullum_malum_aderat_nec_imminebat - prop(e, primus_homo, one_to_whom_some_evil_is_present_or_imminent) ],
      prop(e, primus_homo, having_passions_with_evil_as_their_object)).
%   In us the sensual appetite is not wholly subject to reason, so the
%   passions sometimes forestall its judgment; in the state of
%   innocence it was wholly subject.
ratio(st(i, 95, 2), respondeo(3),
      [ inferior_appetitus_erat_rationi_totaliter_subiectus - prop(a, primus_homo, having_the_lower_appetite_wholly_subject_to_reason),
        non_erant_passiones_nisi_ex_rationis_iudicio_consequentes - prop(a, having_the_lower_appetite_wholly_subject_to_reason, having_passions_only_consequent_on_the_judgment_of_reason) ],
      prop(a, primus_homo, having_passions_only_consequent_on_the_judgment_of_reason)).
%   Ad 3: perfect moral virtue does not wholly take away the passions,
%   but regulates them.
ratio(st(i, 95, 2), ad(3),
      [ in_adam_fuit_virtus_moralis_perfecta - prop(a, primus_homo, having_perfect_moral_virtue),
        perfecta_virtus_moralis_non_totaliter_tollit_passiones - prop(a, primus_homo, having_passions_of_the_soul) ],
      prop(i, having_perfect_moral_virtue, having_passions_of_the_soul)).

solutio(st(i, 95, 2), 1, distinguo(secundum_passiones_caro_concupiscit_adversus_spiritum, sensus(de_passionibus_rationi_repugnantibus), sensus(de_passionibus_ex_iudicio_rationis_consequentibus))).
solutio(st(i, 95, 2), 2, distinguo(corpus_adae_fuit_impassibile, sensus(quantum_ad_passiones_quae_removent_dispositionem_naturalem), sensus(quantum_ad_omnem_passionem))).
solutio(st(i, 95, 2), 3, nego(per_virtutem_moralem_comprimuntur_passiones)).

st_cite(secundum_passiones_caro_concupiscit_adversus_spiritum, 'secundum enim passiones animae contingit quod caro concupiscit adversus spiritum', 'for by the passions of the soul "the flesh lusteth against the spirit"').
st_cite(hoc_non_erat_in_statu_innocentiae, 'sed hoc non erat in statu innocentiae', 'but this did not happen in the state of innocence').
st_cite(corpus_adae_fuit_impassibile, 'sed corpus Adae fuit impassibile', 'but his body was impassible').
st_cite(anima_adae_erat_nobilior_quam_corpus, 'anima Adae erat nobilior quam corpus ... Ergo nec in anima eius fuerunt passiones', 'Adam''s soul was nobler than his body ... Therefore no passions were in his soul').
st_cite(in_adam_fuit_virtus_moralis_perfecta, 'sed in Adam fuit virtus moralis perfecta', 'but in Adam the moral virtues were perfect').
st_cite(per_virtutem_moralem_comprimuntur_passiones, 'per virtutem moralem comprimuntur animae passiones ... Ergo totaliter passiones excludebantur ab eo', 'the passions of the soul are restrained by the moral virtues ... Therefore the passions were entirely excluded from him').
st_cite(erat_in_eis_amor_imperturbatus_in_deum, 'dicit Augustinus, XIV de Civ. Dei, quod erat in eis amor imperturbatus in Deum, et quaedam aliae animae passiones', 'Augustine says (De Civ. Dei xiv, 10) that "in our first parents there was undisturbed love of God," and other passions of the soul').
st_cite(illae_passiones_quae_possunt_esse_boni_praesentis_fuerunt, 'illae vero passiones quae possunt esse boni praesentis, ut gaudium et amor; vel quae sunt futuri boni ut suo tempore habendi, ut desiderium et spes non affligens; fuerunt in statu innocentiae', 'but those passions which regard present good, as joy and love; or which regard future good to be had at the proper time, as desire and hope that casteth not down, existed in the state of innocence').
st_cite(passiones_animae_ordinantur_ad_bonum_ut_amor_et_gaudium, 'passiones animae sunt in appetitu sensuali, cuius obiectum est bonum et malum. Unde omnium passionum animae quaedam ordinantur ad bonum, ut amor et gaudium', 'the passions of the soul are in the sensual appetite, the object of which is good and evil. Wherefore some passions of the soul are directed to what is good, as love and joy').
st_cite(passiones_quaedam_ordinantur_ad_malum, 'quaedam ad malum, ut timor et dolor', 'others to what is evil, as fear and sorrow').
st_cite(in_primo_statu_nullum_malum_aderat_nec_imminebat, 'et quia in primo statu nullum malum aderat nec imminebat ... omnes illae passiones quae respiciunt malum, in Adam non erant ut timor et dolor et huiusmodi', 'and since in the primitive state, evil was neither present nor imminent ... therefore Adam had no passion with evil as its object; such as fear, sorrow, and the like').
st_cite(inferior_appetitus_erat_rationi_totaliter_subiectus, 'in statu vero innocentiae inferior appetitus erat rationi totaliter subiectus', 'but in the state of innocence the inferior appetite was wholly subject to reason').
st_cite(non_erant_passiones_nisi_ex_rationis_iudicio_consequentes, 'unde non erant in eo passiones animae, nisi ex rationis iudicio consequentes', 'so that in that state the passions of the soul existed only as consequent upon the judgment of reason').
st_cite(perfecta_virtus_moralis_non_totaliter_tollit_passiones, 'perfecta virtus moralis non totaliter tollit passiones, sed ordinat eas', 'perfection of moral virtue does not wholly take away the passions, but regulates them').

%   ================================================================
%   a.3  Utrum Adam habuerit omnes virtutes.

conclusio(st(i, 95, 3), prop(a, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
conclusio(st(i, 95, 3), prop(a, primus_homo, having_penance_and_mercy_in_habit_but_not_in_act)).

%   Objections 1-3 argue from the absence of what some virtues are about
%   to the absence of those virtues, and so of all the virtues; St
%   Thomas denies that step.
ratio(st(i, 95, 3), obj(1),
      [ immoderantia_passionum_non_erat_in_statu_innocentiae - prop(e, primus_homo, having_immoderate_passions),
        ergo_nec_temperantia_et_fortitudo - if(prop(e, primus_homo, having_immoderate_passions), prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)) ],
      prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
ratio(st(i, 95, 3), obj(2),
      [ tales_passiones_non_erant_in_statu_innocentiae - prop(e, primus_homo, having_passions_with_evil_as_their_object),
        ergo_nec_mansuetudo_et_fortitudo - if(prop(e, primus_homo, having_passions_with_evil_as_their_object), prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)) ],
      prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
ratio(st(i, 95, 3), obj(3),
      [ in_statu_innocentiae_non_erat_peccatum_nec_miseria - prop(e, primus_homo, one_in_whom_there_is_sin_or_unhappiness),
        ergo_neque_poenitentia_et_misericordia - if(prop(e, primus_homo, one_in_whom_there_is_sin_or_unhappiness), prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)) ],
      prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
ratio(st(i, 95, 3), obj(4),
      [ perseverantia_est_quaedam_virtus - prop(a, possessing_all_the_virtues_in_a_certain_sense, having_perseverance),
        hanc_adam_non_habuit - prop(e, primus_homo, having_perseverance) ],
      prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
ratio(st(i, 95, 3), obj(5),
      [ fides_quaedam_virtus_est - prop(a, possessing_all_the_virtues_in_a_certain_sense, having_faith),
        haec_in_statu_innocentiae_non_fuit - prop(e, primus_homo, having_faith) ],
      prop(e, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
ratio(st(i, 95, 3), sed_contra,
      [ pudicitia_armatum_temperantia_compositum - prop(a, primus_homo, possessing_all_the_virtues_in_a_certain_sense) ],
      prop(a, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
%   The rectitude of the first state was that reason was subject to God
%   and the lower powers to reason; and the virtues are the perfections
%   by which reason is directed to God and the lower powers regulated by
%   reason.
ratio(st(i, 95, 3), respondeo(1),
      [ ratio_erat_deo_subiecta_inferiores_vires_rationi - prop(a, primus_homo, one_in_whom_reason_was_subject_to_god_and_the_lower_powers_to_reason),
        rectitudo_primi_status_exigebat_omnes_virtutes - prop(a, one_in_whom_reason_was_subject_to_god_and_the_lower_powers_to_reason, possessing_all_the_virtues_in_a_certain_sense) ],
      prop(a, primus_homo, possessing_all_the_virtues_in_a_certain_sense)).
%   Virtues whose imperfection is incompatible with the first state, as
%   penance and mercy, which are sorrow for sin and for another's
%   unhappiness, were in it as habit and not as act.
ratio(st(i, 95, 3), respondeo(2),
      [ erat_primus_homo_sic_dispositus_ut_doleret - prop(a, primus_homo, so_disposed_as_to_grieve_for_sin_or_unhappiness_if_there_were_any),
        huiusmodi_virtutes_erant_secundum_habitum_non_secundum_actum - prop(a, so_disposed_as_to_grieve_for_sin_or_unhappiness_if_there_were_any, having_penance_and_mercy_in_habit_but_not_in_act) ],
      prop(a, primus_homo, having_penance_and_mercy_in_habit_but_not_in_act)).
%   Ad 1: it is accidental to temperance and fortitude to subdue
%   superabundant passion; per se they moderate the passions.
ratio(st(i, 95, 3), ad(1),
      [ per_se_convenit_huiusmodi_virtutibus_passiones_moderari - prop(a, primus_homo, having_virtues_competent_per_se_to_moderate_the_passions) ],
      prop(a, primus_homo, having_virtues_competent_per_se_to_moderate_the_passions)).
%   Ad 2: passions regarding evil in another are compatible with the
%   first state: man could hate the demons' malice.
ratio(st(i, 95, 3), ad(2),
      [ poterat_homo_habere_odio_malitiam_daemonum - prop(a, primus_homo, able_to_hate_the_malice_of_the_demons) ],
      prop(a, primus_homo, able_to_hate_the_malice_of_the_demons)).
%   Ad 3 refers to the respondeo: penance and mercy were in him as
%   habit.
ratio(st(i, 95, 3), ad(3),
      [ virtutes_erant_in_primo_homine_secundum_habitum - prop(a, primus_homo, having_penance_and_mercy_in_habit_but_not_in_act) ],
      prop(a, primus_homo, having_penance_and_mercy_in_habit_but_not_in_act)).
%   Ad 5 refers to the respondeo: the perfection of the first state did
%   not extend to the vision of the divine essence, so faith could be
%   there in habit and act.
ratio(st(i, 95, 3), ad(5),
      [ fides_et_spes_esse_poterant_in_primo_statu - prop(a, primus_homo, having_faith) ],
      prop(a, primus_homo, having_faith)).

solutio(st(i, 95, 3), 1, nego(ergo_nec_temperantia_et_fortitudo)).
solutio(st(i, 95, 3), 2, nego(ergo_nec_mansuetudo_et_fortitudo)).
solutio(st(i, 95, 3), 3, nego(ergo_neque_poenitentia_et_misericordia)).
solutio(st(i, 95, 3), 4, distinguo(hanc_adam_non_habuit, sensus(prout_perseverantia_est_circumstantia_virtutis), sensus(prout_perseverantia_est_quaedam_virtus))).
solutio(st(i, 95, 3), 5, nego(haec_in_statu_innocentiae_non_fuit)).

st_cite(immoderantia_passionum_non_erat_in_statu_innocentiae, 'sed immoderantia passionum non erat in statu innocentiae', 'but in the state of innocence no immoderation existed in the passions').
st_cite(ergo_nec_temperantia_et_fortitudo, 'quaedam enim virtutes ordinantur ad refraenandam immoderantiam passionum; sicut per temperantiam refraenatur immoderata concupiscentia, et per fortitudinem immoderatus timor ... Ergo nec dictae virtutes', 'for some virtues are directed to curb passions: thus immoderate concupiscence is restrained by temperance, and immoderate fear by fortitude ... Therefore neither did these virtues then exist').
st_cite(tales_passiones_non_erant_in_statu_innocentiae, 'sed tales passiones non erant in statu innocentiae, ut dictum est', 'but these passions did not exist in the state of innocence, as stated above').
st_cite(ergo_nec_mansuetudo_et_fortitudo, 'quaedam virtutes sunt circa passiones respicientes malum; ut mansuetudo circa iras, et fortitudo circa timores ... Ergo nec huiusmodi virtutes', 'some virtues are concerned with the passions which have evil as their object; as meekness with anger; fortitude with fear ... Therefore neither did those virtues exist then').
st_cite(in_statu_innocentiae_non_erat_peccatum_nec_miseria, 'sed in statu innocentiae non erat peccatum nec miseria', 'but in the state of innocence neither sin nor unhappiness existed').
st_cite(ergo_neque_poenitentia_et_misericordia, 'poenitentia est quaedam virtus respiciens peccatum prius commissum. Misericordia etiam est quaedam virtus respiciens miseriam ... Ergo neque huiusmodi virtutes', 'penance is a virtue that regards sin committed. Mercy, too, is a virtue concerned with unhappiness ... Therefore neither did those virtues exist').
st_cite(perseverantia_est_quaedam_virtus, 'perseverantia est quaedam virtus', 'perseverance is a virtue').
st_cite(hanc_adam_non_habuit, 'sed hanc Adam non habuit; ut sequens peccatum ostendit', 'but Adam possessed it not; as proved by his subsequent sin').
st_cite(fides_quaedam_virtus_est, 'fides quaedam virtus est', 'faith is a virtue').
st_cite(haec_in_statu_innocentiae_non_fuit, 'sed haec in statu innocentiae non fuit, importat enim aenigmaticam cognitionem, quae perfectioni primi status repugnare videtur', 'but it did not exist in the state of innocence; for it implies an obscurity of knowledge which seems to be incompatible with the perfection of the primitive state').
st_cite(pudicitia_armatum_temperantia_compositum, 'princeps vitiorum devicit Adam de limo terrae ad imaginem Dei factum, pudicitia armatum, temperantia compositum, claritate splendidum', '"The prince of sin overcame Adam who was made from the slime of the earth to the image of God, adorned with modesty, restrained by temperance, refulgent with brightness."').
st_cite(ratio_erat_deo_subiecta_inferiores_vires_rationi, 'talis erat rectitudo primi status, quod ratio erat Deo subiecta, inferiores autem vires rationi', 'such was the rectitude of the primitive state, that reason was subject to God, and the lower powers to reason').
st_cite(rectitudo_primi_status_exigebat_omnes_virtutes, 'virtutes autem nihil aliud sunt quam perfectiones quaedam, quibus ratio ordinatur in Deum, et inferiores vires disponuntur secundum regulam rationis ... Unde rectitudo primi status exigebat ut homo aliqualiter omnes virtutes haberet', 'now the virtues are nothing but those perfections whereby reason is directed to God, and the inferior powers regulated according to the dictate of reason ... Wherefore the rectitude of the primitive state required that man should in a sense possess every virtue').
st_cite(erat_primus_homo_sic_dispositus_ut_doleret, 'erat enim primus homo sic dispositus, ut si peccatum praecessisset, doleret; et similiter si miseriam in alio videret, eam pro posse repelleret', 'for he was so disposed that he would repent, if there had been a sin to repent for; and had he seen unhappiness in his neighbor, he would have done his best to remedy it').
st_cite(huiusmodi_virtutes_erant_secundum_habitum_non_secundum_actum, 'perfectioni enim primi status repugnat tam dolor, quam culpa et miseria. Unde huiusmodi virtutes erant in primo homine secundum habitum, sed non secundum actum', 'because sorrow, guilt, and unhappiness are incompatible with the perfection of the primitive state. Wherefore such virtues existed as habits in the first man, but not as to their acts').
st_cite(per_se_convenit_huiusmodi_virtutibus_passiones_moderari, 'accidit temperantiae et fortitudini quod superabundantiam passionum repellat, inquantum invenit passiones superabundantes in subiecto. Sed per se convenit huiusmodi virtutibus passiones moderari', 'it is accidental to temperance and fortitude to subdue superabundant passion, in so far as they are in a subject which happens to have superabundant passions, and yet those virtues are ''per se'' competent to moderate the passions').
st_cite(poterat_homo_habere_odio_malitiam_daemonum, 'poterat enim homo in primo statu habere odio malitiam Daemonum, sicut et diligere bonitatem Dei', 'for in that state man could hate the demons'' malice, as he could love God''s goodness').
st_cite(virtutes_erant_in_primo_homine_secundum_habitum, 'unde huiusmodi virtutes erant in primo homine secundum habitum, sed non secundum actum', 'wherefore such virtues existed as habits in the first man, but not as to their acts').
st_cite(fides_et_spes_esse_poterant_in_primo_statu, 'unde fides et spes esse poterant in primo statu, et quantum ad habitum et quantum ad actum', 'hence faith and hope could exist in the primitive state, both as to habit and as to act').

%   ================================================================
%   a.4  Utrum opera primi hominis fuerint minus efficacia ad merendum
%        quam opera nostra.

conclusio(st(i, 95, 4), prop(a, opera_primi_hominis, more_meritorious_than_ours_as_to_grace)).
conclusio(st(i, 95, 4), prop(a, opera_primi_hominis, more_meritorious_than_ours_as_to_the_absolute_degree_of_the_work)).
conclusio(st(i, 95, 4), prop(a, opera_primi_hominis, less_meritorious_than_ours_as_to_the_proportionate_degree_of_the_work)).

ratio(st(i, 95, 4), obj(1),
      [ nos_indigemus_magis_gratia_quam_primus_homo - prop(a, opera_primi_hominis, works_of_one_less_in_need_of_grace_than_we),
        gratia_magis_indigentibus_subvenit_magis - prop(e, works_of_one_less_in_need_of_grace_than_we, more_meritorious_than_ours_as_to_grace) ],
      prop(e, opera_primi_hominis, more_meritorious_than_ours_as_to_grace)).
ratio(st(i, 95, 4), obj(2),
      [ nunc_est_maior_pugna_et_difficultas - prop(a, opera_primi_hominis, works_done_with_less_strife_and_difficulty_than_ours),
        ad_meritum_requiritur_pugna_et_difficultas - prop(e, works_done_with_less_strife_and_difficulty_than_ours, more_meritorious_than_ours_as_to_grace) ],
      prop(e, opera_primi_hominis, more_meritorious_than_ours_as_to_grace)).
ratio(st(i, 95, 4), obj(3),
      [ homo_non_meruisset_tentationi_resistendo - prop(a, opera_primi_hominis, works_in_which_resisting_temptation_would_not_have_been_meritorious),
        nunc_meretur_qui_tentationi_resistit - prop(e, works_in_which_resisting_temptation_would_not_have_been_meritorious, more_meritorious_than_ours_as_to_grace) ],
      prop(e, opera_primi_hominis, more_meritorious_than_ours_as_to_grace)).
ratio(st(i, 95, 4), sed_contra,
      [ homo_esset_melioris_conditionis_post_peccatum - if(prop(e, opera_primi_hominis, more_meritorious_than_ours_as_to_grace), prop(a, homo_post_peccatum, better_off_than_in_the_state_of_innocence)),
        implicitum_homo_non_est_melioris_conditionis_post_peccatum - prop(e, homo_post_peccatum, better_off_than_in_the_state_of_innocence) ],
      prop(a, opera_primi_hominis, more_meritorious_than_ours_as_to_grace)).
%   Merit is gauged by its root, grace and charity, and by the degree of
%   the work, absolute or proportional.  As to grace, man's works were
%   more meritorious in innocence, grace being more copious, meeting no
%   obstacle in human nature.
ratio(st(i, 95, 4), respondeo(1),
      [ gratia_tunc_copiosior_fuisset - prop(a, opera_primi_hominis, works_proceeding_from_a_grace_that_met_no_obstacle_in_human_nature),
        quantitas_meriti_ex_radice_caritatis_et_gratiae - prop(a, works_proceeding_from_a_grace_that_met_no_obstacle_in_human_nature, more_meritorious_than_ours_as_to_grace) ],
      prop(a, opera_primi_hominis, more_meritorious_than_ours_as_to_grace)).
%   As to the absolute degree: having greater virtue, he would have done
%   greater works.
ratio(st(i, 95, 4), respondeo(2),
      [ cum_homo_esset_maioris_virtutis - prop(a, opera_primi_hominis, works_of_a_man_of_greater_virtue),
        maiora_opera_fecisset - prop(a, works_of_a_man_of_greater_virtue, more_meritorious_than_ours_as_to_the_absolute_degree_of_the_work) ],
      prop(a, opera_primi_hominis, more_meritorious_than_ours_as_to_the_absolute_degree_of_the_work)).
%   As to the proportionate degree, a greater reason of merit is found
%   after sin, for man's weakness: a small deed exceeds more the power of
%   one working with difficulty than a great deed that of one working
%   without it.
ratio(st(i, 95, 4), respondeo(3),
      [ primus_homo_sine_difficultate_operatur - prop(a, opera_primi_hominis, works_of_one_who_works_without_difficulty),
        magis_excedit_parvum_opus_potestatem_eius_qui_cum_difficultate_operatur - prop(a, works_of_one_who_works_without_difficulty, less_meritorious_than_ours_as_to_the_proportionate_degree_of_the_work) ],
      prop(a, opera_primi_hominis, less_meritorious_than_ours_as_to_the_proportionate_degree_of_the_work)).

solutio(st(i, 95, 4), 1, distinguo(nos_indigemus_magis_gratia_quam_primus_homo, sensus(quantum_ad_plura_ad_quae_indigemus_gratia), sensus(quantum_ad_principalem_necessitatem_gratiae_ad_vitam_aeternam))).
solutio(st(i, 95, 4), 2, distinguo(ad_meritum_requiritur_pugna_et_difficultas, sensus(quantum_ad_quantitatem_operis_proportionalem), sensus(quantum_ad_radicem_caritatis_et_gratiae))).
solutio(st(i, 95, 4), 3, distinguo(homo_non_meruisset_tentationi_resistendo, sensus(secundum_opinionem_ponentium_quod_gratiam_non_haberet), sensus(si_gratiam_habuit))).

st_cite(nos_indigemus_magis_gratia_quam_primus_homo, 'sed nos indigemus magis gratia quam primus homo in statu innocentiae', 'now we are more in need of grace than was man in the state of innocence').
st_cite(gratia_magis_indigentibus_subvenit_magis, 'gratia enim ex Dei misericordia datur, quae magis indigentibus subvenit magis ... Quae cum sit radix meriti, opera nostra efficaciora ad merendum redduntur', 'for grace is given to us through the mercy of God, Who succors most those who are most in need ... and since grace is the source of merit, our actions are more meritorious').
st_cite(nunc_est_maior_pugna_et_difficultas, 'sed nunc est maior pugna et difficultas', 'but there is more strife and difficulty now').
st_cite(ad_meritum_requiritur_pugna_et_difficultas, 'ad meritum requiritur pugna quaedam et difficultas ... Ergo et maior efficacia ad merendum', 'struggle and difficulty are required for merit ... Therefore there is greater efficacy for merit').
st_cite(homo_non_meruisset_tentationi_resistendo, 'Magister dicit, XXIV distinctione II libri Sent., quod homo non meruisset, tentationi resistendo', 'the Master says (Sent. ii., D, xxiv) that "man would not have merited in resisting temptation').
st_cite(nunc_meretur_qui_tentationi_resistit, 'nunc autem meretur qui tentationi resistit. Ergo efficaciora sunt opera nostra ad merendum quam in primo statu', 'whereas he does merit now, when he resists." Therefore our actions are more meritorious than in the primitive state').
st_cite(homo_esset_melioris_conditionis_post_peccatum, 'quia secundum hoc, homo esset melioris conditionis post peccatum', 'if such were the case, man would be better off after sinning').
st_cite(implicitum_homo_non_est_melioris_conditionis_post_peccatum, '(implicitum:) homo non est melioris conditionis post peccatum', '(implicit:) man is not better off after sinning').
st_cite(gratia_tunc_copiosior_fuisset, 'si attendatur quantitas meriti ex parte gratiae; quae tunc copiosior fuisset, nullo obstaculo in natura humana invento', 'if we consider the degree of merit on the part of grace, which would have been more copious as meeting with no obstacle in human nature').
st_cite(quantitas_meriti_ex_radice_caritatis_et_gratiae, 'quantitas meriti ex duobus potest pensari. Uno modo, ex radice caritatis et gratiae', 'merit as regards degree may be gauged in two ways. First, in its root, which is grace and charity').
st_cite(cum_homo_esset_maioris_virtutis, 'si consideretur absoluta quantitas operis, quia, cum homo esset maioris virtutis', 'if we consider the absolute degree of the work done; because, as man would have had greater virtue').
st_cite(maiora_opera_fecisset, 'maiora opera fecisset', 'he would have performed greater works').
st_cite(primus_homo_sine_difficultate_operatur, '(implicitum:) homo in statu innocentiae sine difficultate operabatur', '(implicit:) man in the state of innocence worked without difficulty').
st_cite(magis_excedit_parvum_opus_potestatem_eius_qui_cum_difficultate_operatur, 'sed si consideretur quantitas proportionalis, maior invenitur ratio meriti post peccatum, propter hominis imbecillitatem, magis enim excedit parvum opus potestatem eius qui cum difficultate operatur illud, quam opus magnum potestatem eius qui sine difficultate operatur', 'but if we consider the proportionate degree, a greater reason for merit exists after sin, on account of man''s weakness; because a small deed is more beyond the capacity of one who works with difficulty than a great deed is beyond one who performs it easily').
