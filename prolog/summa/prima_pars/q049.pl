/*  summa/prima_pars/q049.pl -- I q.49, De causa mali: the arguments of
    the three articles.

    Every evil has a cause, and only good can be a cause, since nothing
    causes except as a being; but good causes evil only per accidens
    (a.1).  The evil that consists in a defect of action is not reduced
    to God, in whom there is no defect; the evil of pain is, as the
    order of justice in the universe requires, but not the evil of
    fault (a.2).  There is no supreme evil, first principle of evils,
    for evil never wholly consumes good, so nothing can be wholly evil
    (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum bonum possit esse causa mali.

conclusio(st(i, 49, 1), prop(a, malum, caused_by_good)).
conclusio(st(i, 49, 1), prop(e, malum, having_a_cause_per_se)).

ratio(st(i, 49, 1), obj(1),
      [ non_potest_arbor_bona - prop(e, malum, caused_by_good) ],
      prop(e, malum, caused_by_good)).
ratio(st(i, 49, 1), obj(2),
      [ unum_contrariorum_non_causa_alterius - if(prop(a, bonum_et_malum, contraries), prop(e, malum, caused_by_good)),
        malum_contrarium_bono - prop(a, bonum_et_malum, contraries) ],
      prop(e, malum, caused_by_good)).
ratio(st(i, 49, 1), obj(3),
      [ effectus_deficiens_a_causa_deficiente - prop(a, malum, from_a_deficient_cause),
        omne_deficiens_malum_est - prop(e, from_a_deficient_cause, caused_by_good) ],
      prop(e, malum, caused_by_good)).
ratio(st(i, 49, 1), obj(4),
      [ malum_non_habet_causam - prop(e, malum, having_a_cause),
        quod_a_bono_causatur_causam_habet - prop(a, caused_by_good, having_a_cause) ],
      prop(e, malum, caused_by_good)).
ratio(st(i, 49, 1), sed_contra,
      [ non_unde_oriri_nisi_ex_bono - prop(a, malum, caused_by_good) ],
      prop(a, malum, caused_by_good)).
%   Evil is the defect of a due good, which can come only from some
%   cause drawing the thing out of its due disposition; only good can
%   be a cause, for nothing causes except as a being, and every being
%   as such is good.
ratio(st(i, 49, 1), respondeo,
      [ omne_malum_aliqualiter_causam_habet - prop(a, malum, having_a_cause_drawing_a_thing_out_of_its_due_disposition),
        esse_causam_non_nisi_bono - prop(a, having_a_cause_drawing_a_thing_out_of_its_due_disposition, caused_by_good) ],
      prop(a, malum, caused_by_good)).
%   Evil has no formal or final cause, and an agent cause only per
%   accidens; so it has no cause per se.
ratio(st(i, 49, 1), respondeo(2),
      [ malum_nullo_modo_nisi_per_accidens - prop(e, malum, having_a_cause_per_se) ],
      prop(e, malum, having_a_cause_per_se)).
%   Ad 2: good causes, not the evil contrary to it, but some other
%   evil, and that per accidens: the goodness of fire causes evil to
%   water.
ratio(st(i, 49, 1), ad(2),
      [ bonitas_ignis_causat_malum_aquae - prop(a, malum, caused_per_accidens_by_a_good_other_than_its_contrary) ],
      prop(a, malum, caused_per_accidens_by_a_good_other_than_its_contrary)).

%   Ad 1: the evil tree is the evil will; a good will does not produce
%   a morally evil act; yet the movement of the evil will is caused by
%   the rational creature, which is good.
solutio(st(i, 49, 1), 1, distinguo(non_potest_arbor_bona, sensus(de_voluntate_bona_quae_non_producit_actum_moralem_malum), sensus(de_creatura_rationali_quae_bona_est))).
solutio(st(i, 49, 1), 2, distinguo(unum_contrariorum_non_causa_alterius, sensus(de_malo_quod_est_bono_contrarium), sensus(de_quodam_alio_malo_per_accidens))).
%   Ad 3: in natural things the defect of the effect presupposes an
%   evil in agent or matter; in voluntary things the defect of action
%   comes from the will not subjecting itself to its rule, which defect
%   is not yet fault; and being deficient befalls a good.
solutio(st(i, 49, 1), 3, distinguo(omne_deficiens_malum_est, sensus(si_ipse_defectus_esset_culpa_vel_malum_per_se), sensus(cum_esse_deficiens_accidat_bono_cui_per_se_competit_agere))).
solutio(st(i, 49, 1), 4, distinguo(malum_non_habet_causam, sensus(causam_per_se), sensus(causam_per_accidens))).

st_cite(non_potest_arbor_bona, 'dicitur enim Matth. VII, non potest arbor bona malos fructus facere', 'for it is said (Mt. 7:18): A good tree cannot bring forth evil fruit').
st_cite(unum_contrariorum_non_causa_alterius, 'unum contrariorum non potest esse causa alterius; ... ergo bonum non potest esse causa mali', 'one contrary cannot be the cause of another; ... therefore good cannot be the cause of evil').
st_cite(malum_contrarium_bono, 'malum autem est contrarium bono', 'but evil is the contrary to good').
st_cite(effectus_deficiens_a_causa_deficiente, 'effectus deficiens non procedit nisi a causa deficiente; sed malum, si causam habeat, est effectus deficiens; ergo habet causam deficientem', 'a deficient effect can proceed only from a deficient cause; but evil is a deficient effect; therefore its cause, if it has one, is deficient').
st_cite(omne_deficiens_malum_est, 'sed omne deficiens malum est; ergo causa mali non est nisi malum', 'but everything deficient is an evil; therefore the cause of evil can only be evil').
st_cite(malum_non_habet_causam, 'Dionysius dicit, IV cap. de Div. Nom., quod malum non habet causam', 'Dionysius says (Div. Nom. iv) that evil has no cause').
st_cite(quod_a_bono_causatur_causam_habet, '(implicitum:) quod a bono causatur, causam habet; ergo bonum non est causa mali', '(implicit:) what is caused by good has a cause; therefore good is not the cause of evil').
st_cite(non_unde_oriri_nisi_ex_bono, 'Augustinus dicit, contra Iulianum, non fuit omnino unde oriri posset malum, nisi ex bono', 'Augustine says (Contra Julian. i, 9): There is no possible source of evil except good').
st_cite(omne_malum_aliqualiter_causam_habet, 'necesse est dicere quod omne malum aliqualiter causam habeat; malum enim est defectus boni quod natum est et debet haberi; quod autem aliquid deficiat a sua naturali et debita dispositione, non potest provenire nisi ex aliqua causa trahente rem extra suam dispositionem', 'it must be said that every evil in some way has a cause; for evil is the absence of the good, which is natural and due to a thing; but that anything fail from its natural and due disposition can come only from some cause drawing it out of its proper disposition').
st_cite(esse_causam_non_nisi_bono, 'esse autem causam non potest convenire nisi bono, quia nihil potest esse causa nisi inquantum est ens; omne autem ens, inquantum huiusmodi, bonum est', 'but only good can be a cause; because nothing can be a cause except inasmuch as it is a being, and every being, as such, is good').
st_cite(malum_nullo_modo_nisi_per_accidens, 'causam autem formalem malum non habet, ... nec causam finalem; ... causam autem per modum agentis habet malum, non autem per se, sed per accidens; ... unde verum est quod malum secundum nullum modum habet causam nisi per accidens', 'but evil has no formal cause, ... neither has it a final cause; ... evil, however, has a cause by way of an agent, not directly, but accidentally; ... hence it is true that evil in no way has any but an accidental cause').
st_cite(bonitas_ignis_causat_malum_aquae, 'bonum non causat illud malum quod est sibi contrarium, sed quoddam aliud, sicut bonitas ignis causat malum aquae; ... et hoc ipsum per accidens est', 'good does not cause that evil which is contrary to itself, but some other evil: thus the goodness of the fire causes evil to the water; ... and this is by accident').

%   ================================================================
%   a.2  Utrum summum bonum, quod est Deus, sit causa mali.

conclusio(st(i, 49, 2), prop(e, malum_culpae, reduced_to_god_as_its_cause)).
conclusio(st(i, 49, 2), prop(a, malum_poenae, reduced_to_god_as_its_cause)).

ratio(st(i, 49, 2), obj(1),
      [ creans_tenebras_et_malum - prop(a, an_evil, reduced_to_god_as_its_cause),
        culpa_malum_quoddam_1 - prop(a, malum_culpae, an_evil) ],
      prop(a, malum_culpae, reduced_to_god_as_its_cause)).
ratio(st(i, 49, 2), obj(2),
      [ effectus_secundae_in_primam - prop(a, an_evil, reduced_to_god_as_its_cause),
        culpa_malum_quoddam_2 - prop(a, malum_culpae, an_evil) ],
      prop(a, malum_culpae, reduced_to_god_as_its_cause)).
ratio(st(i, 49, 2), obj(3),
      [ idem_causa_salutis_et_periculi - if(prop(a, god, the_cause_of_the_safety_of_all_things), prop(a, malum_culpae, reduced_to_god_as_its_cause)),
        deus_causa_salutis_omnium - prop(a, god, the_cause_of_the_safety_of_all_things) ],
      prop(a, malum_culpae, reduced_to_god_as_its_cause)).
ratio(st(i, 49, 2), sed_contra,
      [ deus_non_auctor_mali - prop(e, malum_culpae, reduced_to_god_as_its_cause) ],
      prop(e, malum_culpae, reduced_to_god_as_its_cause)).
%   The evil that consists in a defect of action is always caused by a
%   defect of the agent; in God there is no defect; so such evil is not
%   reduced to God.
ratio(st(i, 49, 2), respondeo,
      [ in_deo_nullus_defectus - prop(e, reduced_to_god_as_its_cause, caused_by_a_defect_of_the_agent),
        malum_culpae_ex_defectu_agentis - prop(a, malum_culpae, caused_by_a_defect_of_the_agent) ],
      prop(e, malum_culpae, reduced_to_god_as_its_cause)).
%   God causes the good of the order of the universe, which requires
%   the order of justice, that penalty be inflicted on sinners.
ratio(st(i, 49, 2), respondeo(2),
      [ ordo_iustitiae_requirit_poenam - prop(a, malum_poenae, required_by_the_order_of_justice_in_the_universe),
        deus_causat_bonum_ordinis_universi - prop(a, required_by_the_order_of_justice_in_the_universe, reduced_to_god_as_its_cause) ],
      prop(a, malum_poenae, reduced_to_god_as_its_cause)).
%   Ad 3: God does not fail in doing what is necessary for the safety
%   of all; so there is no parity with the sailor.
ratio(st(i, 49, 2), ad(3),
      [ deus_non_deficit_ab_agendo - prop(e, god, failing_to_do_what_is_necessary_for_safety) ],
      prop(e, god, failing_to_do_what_is_necessary_for_safety)).

%   Ad 1: these passages refer to the evil of pain, not of fault.
solutio(st(i, 49, 2), 1, distinguo(creans_tenebras_et_malum, sensus(de_malo_poenae), sensus(de_malo_culpae))).
%   Ad 2: the effect of a deficient second cause is reduced to the
%   first, non-deficient cause as to its being and perfection, not as
%   to its defect.
solutio(st(i, 49, 2), 2, distinguo(effectus_secundae_in_primam, sensus(quantum_ad_id_quod_habet_entitatis_et_perfectionis), sensus(quantum_ad_id_quod_habet_de_defectu))).
solutio(st(i, 49, 2), 3, nego(idem_causa_salutis_et_periculi)).

st_cite(creans_tenebras_et_malum, 'dicitur enim Isai. XLV, ego dominus, et non est alter Deus, formans lucem et creans tenebras, faciens pacem et creans malum; et Amos III, si erit malum in civitate, quod dominus non fecerit', 'for it is said (Is. 45:5,7): I am the Lord, and there is no other God, forming the light, and creating darkness, making peace, and creating evil; and Amos 3:6, Shall there be evil in a city, which the Lord hath not done?').
st_cite(culpa_malum_quoddam_1, '(implicitum:) malum culpae est malum quoddam', '(implicit:) the evil of fault is an evil').
st_cite(effectus_secundae_in_primam, 'effectus causae secundae reducitur in causam primam; bonum autem est causa mali, ut dictum est; cum igitur omnis boni causa sit Deus, ut supra ostensum est, sequitur quod etiam omne malum sit a Deo', 'the effect of the secondary cause is reduced to the first cause; but good is the cause of evil, as was said above; therefore, since God is the cause of every good, as was shown above, it follows that also every evil is from God').
st_cite(culpa_malum_quoddam_2, '(implicitum:) et malum culpae est malum quoddam', '(implicit:) and the evil of fault is an evil').
st_cite(idem_causa_salutis_et_periculi, 'sicut dicitur in II Physic., idem est causa salutis navis, et periculi; ... ergo est ipse causa omnis perditionis et mali', 'as is said by the Philosopher (Phys. ii), the cause of both safety and danger of the ship is the same; ... therefore He is the cause of all perdition and of all evil').
st_cite(deus_causa_salutis_omnium, 'sed Deus est causa salutis omnium rerum', 'but God is the cause of the safety of all things').
st_cite(deus_non_auctor_mali, 'Augustinus, in libro octoginta trium quaest., quod Deus non est auctor mali, quia non est causa tendendi ad non esse', 'Augustine says (QQ. 83, qu. 21), that God is not the author of evil because He is not the cause of tending to not-being').
st_cite(in_deo_nullus_defectus, 'in Deo autem nullus defectus est, sed summa perfectio, ut supra ostensum est; unde malum quod in defectu actionis consistit, vel quod ex defectu agentis causatur, non reducitur in Deum sicut in causam', 'but in God there is no defect, but the highest perfection, as was shown above; hence, the evil which consists in defect of action, or which is caused by defect of the agent, is not reduced to God as to its cause').
st_cite(malum_culpae_ex_defectu_agentis, 'malum quod in defectu actionis consistit, semper causatur ex defectu agentis; ... Deus est auctor mali quod est poena, non autem mali quod est culpa, ratione supra dicta', 'the evil which consists in the defect of action is always caused by the defect of the agent; ... God is the author of the evil which is penalty, but not of the evil which is fault, by reason of what is said above').
st_cite(ordo_iustitiae_requirit_poenam, 'ad ordinem autem universi pertinet etiam ordo iustitiae, qui requirit ut peccatoribus poena inferatur', 'nevertheless the order of justice belongs to the order of the universe; and this requires that penalty should be dealt out to sinners').
st_cite(deus_causat_bonum_ordinis_universi, 'manifestum est autem quod forma quam principaliter Deus intendit in rebus creatis, est bonum ordinis universi; ... et secundum hoc, Deus est auctor mali quod est poena', 'but it is manifest that the form which God chiefly intends in things created is the good of the order of the universe; ... and so God is the author of the evil which is penalty').
st_cite(deus_non_deficit_ab_agendo, 'submersio navis attribuitur nautae ut causae, ex eo quod non agit quod requiritur ad salutem navis; sed Deus non deficit ab agendo quod est necessarium ad salutem; unde non est simile', 'the sinking of a ship is attributed to the sailor as the cause, from the fact that he does not fulfil what the safety of the ship requires; but God does not fail in doing what is necessary for the safety of all; hence there is no parity').

%   ================================================================
%   a.3  Utrum sit unum summum malum, quod sit causa omnis mali.

conclusio(st(i, 49, 3), prop(e, summum_malum, existing_as_first_cause_of_every_evil)).

ratio(st(i, 49, 3), obj(1),
      [ contrariorum_effectuum_contrariae_causae - if(prop(a, bonum_et_malum, contraries), prop(a, summum_malum, existing_as_first_cause_of_every_evil)),
        contra_malum_bonum_est - prop(a, bonum_et_malum, contraries) ],
      prop(a, summum_malum, existing_as_first_cause_of_every_evil)).
ratio(st(i, 49, 3), obj(2),
      [ si_unum_contrariorum_et_reliquum - if(prop(a, summum_bonum, existing_as_cause_of_every_good), prop(a, summum_malum, existing_as_first_cause_of_every_evil)),
        summum_bonum_in_rerum_natura - prop(a, summum_bonum, existing_as_cause_of_every_good) ],
      prop(a, summum_malum, existing_as_first_cause_of_every_evil)).
ratio(st(i, 49, 3), obj(3),
      [ bonum_et_melius_ad_optimum - if(prop(a, malum_et_peius, said_by_access_to_a_supreme_term), prop(a, summum_malum, existing_as_first_cause_of_every_evil)),
        sicut_bonum_et_melius_ita_malum_et_peius - prop(a, malum_et_peius, said_by_access_to_a_supreme_term) ],
      prop(a, summum_malum, existing_as_first_cause_of_every_evil)).
ratio(st(i, 49, 3), obj(4),
      [ participatum_ad_essentiale - if(prop(a, res_malae_apud_nos, evil_by_participation), prop(a, summum_malum, existing_as_first_cause_of_every_evil)),
        res_malae_per_participationem - prop(a, res_malae_apud_nos, evil_by_participation) ],
      prop(a, summum_malum, existing_as_first_cause_of_every_evil)).
ratio(st(i, 49, 3), obj(5),
      [ per_accidens_ad_per_se - if(prop(a, malum, caused_by_good), prop(a, summum_malum, existing_as_first_cause_of_every_evil)),
        bonum_causa_mali_per_accidens - prop(a, malum, caused_by_good) ],
      prop(a, summum_malum, existing_as_first_cause_of_every_evil)).
ratio(st(i, 49, 3), obj(6),
      [ malum_effectus_ad_malum_causae - if(prop(e, causae_mali, proceeding_to_infinity), prop(a, summum_malum, existing_as_first_cause_of_every_evil)),
        non_est_procedere_in_infinitum - prop(e, causae_mali, proceeding_to_infinity) ],
      prop(a, summum_malum, existing_as_first_cause_of_every_evil)).
ratio(st(i, 49, 3), sed_contra,
      [ summum_bonum_causa_omnis_entis - prop(a, summum_bonum, the_cause_of_every_being),
        non_principium_ei_oppositum - if(prop(a, summum_bonum, the_cause_of_every_being), prop(e, summum_malum, existing_as_first_cause_of_every_evil)) ],
      prop(e, summum_malum, existing_as_first_cause_of_every_evil)).
%   First reason: the first principle of good is good by essence; but
%   nothing can be evil by essence, since every being as such is good
%   and evil is only in good as in its subject (q.48 a.3).
ratio(st(i, 49, 3), respondeo(2),
      [ supra(st(i, 48, 3)) - prop(a, malum, in_good_as_in_its_subject),
        nihil_per_essentiam_malum - if(prop(a, malum, in_good_as_in_its_subject), prop(e, summum_malum, existing_as_first_cause_of_every_evil)) ],
      prop(e, summum_malum, existing_as_first_cause_of_every_evil)).
%   Third reason: the nature of evil is against that of a first
%   principle, since every evil is caused by good (a.1), and evil is
%   a cause only per accidens.
ratio(st(i, 49, 3), respondeo(3),
      [ supra(st(i, 49, 1)) - prop(a, malum, caused_by_good),
        ratio_mali_repugnat_primo_principio - if(prop(a, malum, caused_by_good), prop(e, summum_malum, existing_as_first_cause_of_every_evil)) ],
      prop(e, summum_malum, existing_as_first_cause_of_every_evil)).
%   Second reason: there cannot be a supreme evil, since evil never
%   wholly consumes good (q.48 a.4), so nothing can be wholly evil.
ratio(st(i, 49, 3), respondeo,
      [ supra(st(i, 48, 4)) - prop(e, malum, wholly_consuming_good),
        semper_remanente_bono - if(prop(e, malum, wholly_consuming_good), prop(e, summum_malum, existing_as_first_cause_of_every_evil)) ],
      prop(e, summum_malum, existing_as_first_cause_of_every_evil)).
%   Ad 1: contraries agree in the nature of being; though they have
%   contrary particular causes, we come to one first common cause.
ratio(st(i, 49, 3), ad(1),
      [ contraria_conveniunt_in_ratione_essendi - prop(a, bonum_et_malum, reduced_to_one_first_common_cause) ],
      prop(a, bonum_et_malum, reduced_to_one_first_common_cause)).
%   Ad 2: evil, privation of good, is opposed to the good that has some
%   potency, not to the supreme good, pure act.
ratio(st(i, 49, 3), ad(2),
      [ non_opponitur_summo_bono - prop(e, summum_bonum, having_a_privation_opposed_to_it) ],
      prop(e, summum_bonum, having_a_privation_opposed_to_it)).
%   Ad 3: privation and evil are intensified by receding from the
%   perfect term, not by access to a supreme evil.
ratio(st(i, 49, 3), ad(3),
      [ per_recessum_a_termino - prop(e, malum_et_peius, said_by_access_to_a_supreme_term) ],
      prop(e, malum_et_peius, said_by_access_to_a_supreme_term)).
%   Ad 4: no being is called evil by participation, but by privation of
%   participation.
ratio(st(i, 49, 3), ad(4),
      [ per_privationem_participationis - prop(e, res_malae_apud_nos, evil_by_participation) ],
      prop(e, res_malae_apud_nos, evil_by_participation)).
%   Ad 5: evil can have only an accidental cause, so reduction to a per
%   se cause of evil is impossible.
ratio(st(i, 49, 3), ad(5),
      [ supra(st(i, 49, 1)) - prop(e, malum, having_a_cause_per_se) ],
      prop(e, malum, having_a_cause_per_se)).
%   Ad 6: all evils are reduced to some good cause, whence evil follows
%   per accidens.
ratio(st(i, 49, 3), ad(6),
      [ reducere_omnia_mala_in_causam_bonam - prop(a, causae_mali, reduced_to_some_good_cause) ],
      prop(a, causae_mali, reduced_to_some_good_cause)).

solutio(st(i, 49, 3), 1, distinguo(contrariorum_effectuum_contrariae_causae, sensus(quantum_ad_causas_particulares), sensus(quantum_ad_primam_causam_communem))).
solutio(st(i, 49, 3), 2, distinguo(si_unum_contrariorum_et_reliquum, sensus(de_bono_cui_adiungitur_potentia), sensus(de_summo_bono_quod_est_actus_purus))).
solutio(st(i, 49, 3), 3, nego(sicut_bonum_et_melius_ita_malum_et_peius)).
solutio(st(i, 49, 3), 4, nego(res_malae_per_participationem)).
solutio(st(i, 49, 3), 5, nego(per_accidens_ad_per_se)).
solutio(st(i, 49, 3), 6, nego(malum_effectus_ad_malum_causae)).

st_cite(contrariorum_effectuum_contrariae_causae, 'contrariorum enim effectuum contrariae sunt causae; ... ergo sunt contraria principia, unum boni, et aliud mali', 'for contrary effects have contrary causes; ... therefore there are many contrary principles, one of good, the other of evil').
st_cite(contra_malum_bonum_est, 'sed in rebus invenitur contrarietas, secundum illud Eccli. XXXIII, contra malum bonum est, et contra vitam mors', 'but contrariety is found in things, according to Ecclus. 33:15: Good is set against evil, and life against death').
st_cite(si_unum_contrariorum_et_reliquum, 'si unum contrariorum est in rerum natura, et reliquum, ut dicitur in II de caelo et mundo; ... ergo est et summum malum ei oppositum, causa omnis mali', 'if one contrary is in nature, so is the other; ... therefore, also, there is a supreme evil opposed to it as the cause of every evil').
st_cite(summum_bonum_in_rerum_natura, 'sed summum bonum est in rerum natura, quod est causa omnis boni, ut supra ostensum est', 'but the supreme good is in nature, and is the cause of every good, as was shown above').
st_cite(bonum_et_melius_ad_optimum, 'sed bonum et melius dicuntur per respectum ad optimum; ergo malum et peius dicuntur per respectum ad aliquod summum malum', 'but good and better are so considered in relation to what is best; therefore evil and worse are so considered in relation to some supreme evil').
st_cite(sicut_bonum_et_melius_ita_malum_et_peius, 'sicut in rebus invenitur bonum et melius, ita malum et peius', 'as we find good and better things, so we find evil and worse').
st_cite(participatum_ad_essentiale, 'omne quod est per participationem, reducitur ad illud quod est per essentiam; ... ergo est invenire aliquod summum malum per essentiam, quod est causa omnis mali', 'everything participated is reduced to what is essential; ... therefore we must seek for some supreme essential evil, which is the cause of every evil').
st_cite(res_malae_per_participationem, 'sed res quae sunt malae apud nos, non sunt malae per essentiam, sed per participationem', 'but things which are evil among us are evil not essentially, but by participation').
st_cite(per_accidens_ad_per_se, 'omne quod est per accidens, reducitur ad illud quod est per se; ... ergo oportet ponere aliquod summum malum, quod sit causa malorum per se', 'whatever is accidental is reduced to that which is per se; ... therefore, we must suppose some supreme evil which is the per se cause of evils').
st_cite(bonum_causa_mali_per_accidens, 'sed bonum est causa mali per accidens', 'but good is the accidental cause of evil').
st_cite(malum_effectus_ad_malum_causae, 'malum effectus reducitur ad malum causae, quia effectus deficiens est a causa deficiente, sicut supra dictum est; ... ergo oportet ponere unum primum malum, quod sit causa omnis mali', 'the evil of the effect is reduced to the evil of the cause; because the deficient effect comes from the deficient cause, as was said above; ... therefore, we must suppose one first evil as the cause of every evil').
st_cite(non_est_procedere_in_infinitum, 'sed hoc non est procedere in infinitum', 'but we cannot proceed to infinity in this matter').
st_cite(summum_bonum_causa_omnis_entis, 'summum bonum est causa omnis entis, ut supra ostensum est', 'the supreme good is the cause of every being, as was shown above').
st_cite(non_principium_ei_oppositum, 'ergo non potest esse aliquod principium ei oppositum, quod sit causa malorum', 'therefore there cannot be any principle opposed to it as the cause of evils').
st_cite(nihil_per_essentiam_malum, 'primo quidem, quia primum principium bonorum est per essentiam bonum, ut supra ostensum est; nihil autem potest esse per suam essentiam malum, ostensum est enim quod omne ens, inquantum est ens, bonum est; et quod malum non est nisi in bono ut in subiecto', 'first, indeed, because the first principle of good is essentially good, as was shown above; but nothing can be essentially bad; for it was shown above that every being, as such, is good; and that evil can exist only in good as in its subject').
st_cite(ratio_mali_repugnat_primo_principio, 'tertio, quia ratio mali repugnat rationi primi principii; tum quia omne malum causatur ex bono, ut supra ostensum est; tum quia malum non potest esse causa nisi per accidens, et sic non potest esse prima causa', 'thirdly, because the very nature of evil is against the idea of a first principle; both because every evil is caused by good, as was shown above, and because evil can be only an accidental cause, and thus it cannot be the first cause').
st_cite(semper_remanente_bono, 'summum autem malum esse non potest, quia, sicut ostensum est, etsi malum semper diminuat bonum, nunquam tamen illud potest totaliter consumere; et sic, semper remanente bono, non potest esse aliquid integre et perfecte malum', 'but there cannot be a supreme evil; because, as was shown above, although evil always lessens good, yet it never wholly consumes it; and thus, while good ever remains, nothing can be wholly and perfectly bad').
st_cite(contraria_conveniunt_in_ratione_essendi, 'contraria conveniunt in genere uno, et etiam conveniunt in ratione essendi; et ideo, licet habeant causas particulares contrarias, tamen oportet devenire ad unam primam causam communem', 'contraries agree in one genus, and they also agree in the nature of being; and therefore, although they have contrary particular cause, nevertheless we must come at last to one first common cause').
st_cite(non_opponitur_summo_bono, 'unde, cum malum sit privatio boni, ut ex dictis patet, illi bono opponitur cui adiungitur potentia, non autem summo bono, quod est actus purus', 'hence, since evil is privation of good, as appears from what was said above, it is opposed to that good which has some potentiality, but not to the supreme good, who is pure act').
st_cite(per_recessum_a_termino, 'omnis forma et perfectio et bonum per accessum ad terminum perfectum intenditur, privatio autem et malum per recessum a termino; unde non dicitur malum et peius per accessum ad summum malum', 'every form, perfection, and good is intensified by approach to the perfect term; but privation and evil by receding from that term; hence a thing is not said to be evil and worse, by reason of access to the supreme evil').
st_cite(per_privationem_participationis, 'nullum ens dicitur malum per participationem, sed per privationem participationis; unde non oportet fieri reductionem ad aliquid quod sit per essentiam malum', 'no being is called evil by participation, but by privation of participation; hence it is not necessary to reduce it to any essential evil').
st_cite(reducere_omnia_mala_in_causam_bonam, 'in causis mali non est procedere in infinitum, sed est reducere omnia mala in aliquam causam bonam, ex qua sequitur malum per accidens', 'in the causes of evil we do not proceed to infinity, but reduce all evils to some good cause, whence evil follows accidentally').
