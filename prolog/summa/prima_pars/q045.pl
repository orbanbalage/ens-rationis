/*  summa/prima_pars/q045.pl -- I q.45, De modo emanationis rerum a
    primo principio: the arguments of the eight articles.

    Creation is the emanation of all being from the universal cause,
    which presupposes no being: it is from nothing (a.1), and God can
    so produce things, since nothing in beings is not from Him (a.2).
    Without motion nothing remains of action and passion but relation:
    creation in the creature is a relation to the Creator (a.3).  What
    properly is created is what properly has being, the subsistent;
    forms and accidents are concreated (a.4).  Being absolutely is the
    proper effect of the first cause, to which no creature can dispose
    even as an instrument: God alone creates (a.5), by His essence,
    common to the three persons, though the processions are the ratio
    of the production of creatures (a.6).  Every creature, by its
    substance, form and order, bears a trace of the Trinity (a.7).  The
    forms of nature are not made but concreated: creation is not mixed
    in the works of nature, but presupposed to them (a.8).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum creare sit ex nihilo aliquid facere.

conclusio(st(i, 45, 1), prop(a, creatio, making_something_from_nothing)).
conclusio(st(i, 45, 1), prop(e, creatio, from_being_to_being)).

ratio(st(i, 45, 1), obj(1),
      [ creare_ex_eo_quod_erat - prop(a, creatio, constituting_something_from_what_already_was),
        constituere_ex_eo_quod_erat_non_ex_nihilo - prop(e, constituting_something_from_what_already_was, making_something_from_nothing) ],
      prop(e, creatio, making_something_from_nothing)).
ratio(st(i, 45, 1), obj(2),
      [ creatio_nobilissima_actio - prop(a, creatio, the_noblest_and_first_of_all_actions),
        nobilior_ex_ente_in_ens - prop(a, the_noblest_and_first_of_all_actions, from_being_to_being) ],
      prop(a, creatio, from_being_to_being)).
ratio(st(i, 45, 1), obj(3),
      [ ex_importat_causam_materialem - prop(a, making_something_from_nothing, having_nothing_as_its_material_cause),
        nihil_non_materia - prop(e, creatio, having_nothing_as_its_material_cause) ],
      prop(e, creatio, making_something_from_nothing)).
ratio(st(i, 45, 1), sed_contra,
      [ glossa_creare_ex_nihilo - prop(a, creatio, making_something_from_nothing) ],
      prop(a, creatio, making_something_from_nothing)).
%   Besides the emanation of a particular being from a particular
%   agent there is the emanation of all being from the universal cause,
%   which is called creation; what proceeds by a particular emanation
%   is not presupposed to it, so no being is presupposed to the
%   emanation of all being; and nothing is the same as no being.
ratio(st(i, 45, 1), respondeo,
      [ emanatio_totius_entis - prop(a, creatio, the_emanation_of_all_being_from_the_universal_cause),
        nullum_ens_praesupponitur - prop(a, the_emanation_of_all_being_from_the_universal_cause, making_something_from_nothing) ],
      prop(a, creatio, making_something_from_nothing)).
ratio(st(i, 45, 1), respondeo(2),
      [ creatio_ex_non_ente - prop(e, creatio, from_being_to_being) ],
      prop(e, creatio, from_being_to_being)).
%   Ad 3: "from" here designates order only, not the material cause;
%   or, if the negation includes the preposition, the material cause
%   is denied.
ratio(st(i, 45, 1), ad(3),
      [ ex_non_designat_causam_materialem - prop(e, making_something_from_nothing, having_nothing_as_its_material_cause) ],
      prop(e, making_something_from_nothing, having_nothing_as_its_material_cause)).

%   Ad 1: Augustine uses "creation" equivocally, of things reformed for
%   the better, as one is "created" a bishop.
solutio(st(i, 45, 1), 1, distinguo(creare_ex_eo_quod_erat, sensus(secundum_quod_creari_dicuntur_ea_quae_in_melius_reformantur), sensus(de_creatione_ut_est_emanatio_totius_esse))).
%   Ad 2: changes take their species and dignity not from the term
%   whence but from the term whither; the term of creation is the
%   whole substance of the thing.
solutio(st(i, 45, 1), 2, distinguo(nobilior_ex_ente_in_ens, sensus(si_dignitas_actionis_ex_termino_a_quo_consideraretur), sensus(cum_mutationes_dignitatem_accipiant_a_termino_ad_quem))).
solutio(st(i, 45, 1), 3, nego(ex_importat_causam_materialem)).

st_cite(creare_ex_eo_quod_erat, 'dicit enim Augustinus, contra adversarium legis et prophetarum, facere est quod omnino non erat, creare vero est ex eo quod iam erat educendo aliquid constituere', 'Augustine says (Contra Adv. Leg. et Proph. i): To make concerns what did not exist at all; but to create is to make something by bringing forth something from what was already').
st_cite(constituere_ex_eo_quod_erat_non_ex_nihilo, '(implicitum:) quod ex eo quod iam erat constituitur, non ex nihilo fit', '(implicit:) what is made from what was already is not made from nothing').
st_cite(creatio_nobilissima_actio, 'sed creatio videtur esse nobilissima actio, et prima inter omnes actiones', 'but creation appears to be the most noble action, and first among all actions').
st_cite(nobilior_ex_ente_in_ens, 'nobilitas actionis et motus ex terminis consideratur; nobilior igitur est actio quae ex bono in bonum est, et ex ente in ens, quam quae est ex nihilo in aliquid', 'the nobility of action and of motion is considered from their terms; action is therefore nobler from good to good, and from being to being, than from nothing to something').
st_cite(ex_importat_causam_materialem, 'haec praepositio ex importat habitudinem alicuius causae, et maxime materialis; sicut cum dicimus quod statua fit ex aere', 'the preposition from imports relation of some cause, and especially of the material cause; as when we say that a statue is made from brass').
st_cite(nihil_non_materia, 'sed nihil non potest esse materia entis, nec aliquo modo causa eius', 'but nothing cannot be the matter of being, nor in any way its cause').
st_cite(glossa_creare_ex_nihilo, 'super illud Gen. I, in principio creavit Deus caelum etc., dicit Glossa quod creare est aliquid ex nihilo facere', 'on the text of Gn. 1, In the beginning God created, etc., the gloss has, To create is to make something from nothing').
st_cite(emanatio_totius_entis, 'non solum oportet considerare emanationem alicuius entis particularis ab aliquo particulari agente, sed etiam emanationem totius entis a causa universali, quae est Deus, et hanc quidem emanationem designamus nomine creationis', 'we must consider not only the emanation of a particular being from a particular agent, but also the emanation of all being from the universal cause, which is God; and this emanation we designate by the name of creation').
st_cite(nullum_ens_praesupponitur, 'unde, si consideretur emanatio totius entis universalis a primo principio, impossibile est quod aliquod ens praesupponatur huic emanationi; idem autem est nihil quod nullum ens', 'hence if the emanation of the whole universal being from the first principle be considered, it is impossible that any being should be presupposed before this emanation; for nothing is the same as no being').
st_cite(creatio_ex_non_ente, 'sicut igitur generatio hominis est ex non ente quod est non homo, ita creatio, quae est emanatio totius esse, est ex non ente quod est nihil', 'therefore as the generation of a man is from the not-being which is not-man, so creation, which is the emanation of all being, is from the not-being which is nothing').
st_cite(ex_non_designat_causam_materialem, 'cum dicitur aliquid ex nihilo fieri, haec praepositio ex non designat causam materialem, sed ordinem tantum; ... secundo modo, importat habitudinem causae materialis, quae negatur', 'when anything is said to be made from nothing, this preposition from does not signify the material cause, but only order; ... in the second, it imports the relation of material cause, which relation is denied').

%   ================================================================
%   a.2  Utrum Deus possit aliquid creare.

conclusio(st(i, 45, 2), prop(a, factio_ex_nihilo, possible_to_god)).

ratio(st(i, 45, 2), obj(1),
      [ ex_nihilo_nihil_fit - prop(a, factio_ex_nihilo, contrary_to_a_first_principle),
        potentia_non_ad_contraria_principiorum - prop(e, contrary_to_a_first_principle, possible_to_god) ],
      prop(e, factio_ex_nihilo, possible_to_god)).
ratio(st(i, 45, 2), obj(2),
      [ creari_est_mutari - prop(a, factio_ex_nihilo, a_change_from_no_subject),
        omnis_mutatio_ex_subiecto - prop(e, a_change_from_no_subject, possible_to_god) ],
      prop(e, factio_ex_nihilo, possible_to_god)).
ratio(st(i, 45, 2), obj(3),
      [ fieri_praecedit_factum_esse - prop(a, factio_ex_nihilo, a_becoming_that_precedes_its_having_become),
        nisi_praeexistat_subiectum - prop(e, a_becoming_that_precedes_its_having_become, possible_to_god) ],
      prop(e, factio_ex_nihilo, possible_to_god)).
ratio(st(i, 45, 2), obj(4),
      [ infinita_distantia_inter_ens_et_nihil - prop(a, factio_ex_nihilo, a_crossing_of_an_infinite_distance),
        infinitam_distantiam_non_pertransire - prop(e, a_crossing_of_an_infinite_distance, possible_to_god) ],
      prop(e, factio_ex_nihilo, possible_to_god)).
ratio(st(i, 45, 2), sed_contra,
      [ in_principio_creavit - prop(a, factio_ex_nihilo, possible_to_god) ],
      prop(a, factio_ex_nihilo, possible_to_god)).
%   Whoever makes from something presupposes it, and does not produce
%   it by his action; if God acted only from something presupposed, it
%   would not be caused by Him; but nothing in beings is not from God,
%   the universal cause of all being.
ratio(st(i, 45, 2), respondeo,
      [ si_ex_aliquo_praesupposito - prop(a, factio_ex_nihilo, required_if_god_is_the_universal_cause_of_all_being),
        nihil_in_entibus_non_a_deo - prop(a, required_if_god_is_the_universal_cause_of_all_being, possible_to_god) ],
      prop(a, factio_ex_nihilo, possible_to_god)).
%   Ad 3: in what is made without motion, becoming and having become
%   are simultaneous; creation is without motion.
ratio(st(i, 45, 2), ad(3),
      [ simul_creatur_et_creatum_est - prop(e, factio_ex_nihilo, a_becoming_that_precedes_its_having_become) ],
      prop(e, factio_ex_nihilo, a_becoming_that_precedes_its_having_become)).
%   Ad 4: the objection proceeds from the false imagination of an
%   infinite medium between nothing and being.
ratio(st(i, 45, 2), ad(4),
      [ falsa_imaginatio_medii - prop(e, factio_ex_nihilo, a_crossing_of_an_infinite_distance) ],
      prop(e, factio_ex_nihilo, a_crossing_of_an_infinite_distance)).

%   Ad 1: the ancients considered only the emanation of particular
%   effects from particular causes, which presuppose something; this
%   has no place in the first emanation from the universal principle.
solutio(st(i, 45, 2), 1, distinguo(ex_nihilo_nihil_fit, sensus(de_emanatione_effectuum_particularium_a_causis_particularibus), sensus(de_prima_emanatione_ab_universali_rerum_principio))).
%   Ad 2: creation is a change only in our mode of understanding; in
%   reality, motion removed, there remain only diverse relations in
%   creator and creature.
solutio(st(i, 45, 2), 2, distinguo(creari_est_mutari, sensus(secundum_modum_intelligendi_et_significandi_tantum), sensus(secundum_rem_qua_nihil_idem_aliter_se_habet_nunc_et_prius))).
solutio(st(i, 45, 2), 3, nego(fieri_praecedit_factum_esse)).
solutio(st(i, 45, 2), 4, nego(infinita_distantia_inter_ens_et_nihil)).

st_cite(ex_nihilo_nihil_fit, 'secundum philosophum, I Physic., antiqui philosophi acceperunt ut communem conceptionem animi, ex nihilo nihil fieri', 'according to the Philosopher (Phys. i, text 34), the ancient philosophers considered it as a commonly received axiom that nothing is made from nothing').
st_cite(potentia_non_ad_contraria_principiorum, 'sed potentia Dei non se extendit ad contraria primorum principiorum; utpote quod Deus faciat quod totum non sit maius sua parte, vel quod affirmatio et negatio sint simul vera', 'but the power of God does not extend to the contraries of first principles; as, for instance, that God could make the whole to be less than its part, or that affirmation and negation are both true at the same time').
st_cite(creari_est_mutari, 'si creare est aliquid ex nihilo facere, ergo creari est aliquid fieri; sed omne fieri est mutari; ergo creatio est mutatio', 'if to create is to make something from nothing, to be created is to be made; but to be made is to be changed; therefore creation is change').
st_cite(omnis_mutatio_ex_subiecto, 'sed omnis mutatio est ex subiecto aliquo, ut patet per definitionem motus, nam motus est actus existentis in potentia', 'but every change occurs in some subject, as appears by the definition of movement: for movement is the act of what is in potentiality').
st_cite(fieri_praecedit_factum_esse, 'quod factum est, necesse est aliquando fieri; sed non potest dici quod illud quod creatur, simul fiat et factum sit; ... ergo, si aliquid fit, fieri eius praecedit factum esse', 'what has been made must have at some time been becoming; but it cannot be said that what is created, at the same time, is becoming and has been made; ... therefore, when anything is being made, its becoming precedes its having been made').
st_cite(nisi_praeexistat_subiectum, 'sed hoc non potest esse, nisi praeexistat subiectum in quo sustentetur ipsum fieri; ergo impossibile est aliquid fieri ex nihilo', 'but this is impossible, unless there is a subject in which the becoming is sustained; therefore it is impossible that anything should be made from nothing').
st_cite(infinita_distantia_inter_ens_et_nihil, 'sed infinita distantia est inter ens et nihil', 'but an infinite distance exists between being and nothing').
st_cite(infinitam_distantiam_non_pertransire, 'infinitam distantiam non est pertransire', 'infinite distance cannot be crossed').
st_cite(in_principio_creavit, 'dicitur Gen. I, in principio creavit Deus caelum et terram', 'it is said (Gn. 1:1): In the beginning God created heaven and earth').
st_cite(si_ex_aliquo_praesupposito, 'quicumque enim facit aliquid ex aliquo, illud ex quo facit praesupponitur actioni eius, et non producitur per ipsam actionem; ... si ergo Deus non ageret nisi ex aliquo praesupposito, sequeretur quod illud praesuppositum non esset causatum ab ipso', 'for whoever makes one thing from another, this latter thing from which he makes is presupposed to his action, and is not produced by his action; ... therefore if God did only act from something presupposed, it would follow that the thing presupposed would not be caused by Him').
st_cite(nihil_in_entibus_non_a_deo, 'ostensum est autem supra quod nihil potest esse in entibus quod non sit a Deo, qui est causa universalis totius esse; unde necesse est dicere quod Deus ex nihilo res in esse producit', 'now it has been shown above that nothing can be, unless it is from God, Who is the universal cause of all being; hence it is necessary to say that God brings things into being from nothing').
st_cite(simul_creatur_et_creatum_est, 'in his quae fiunt sine motu, simul est fieri et factum esse; ... unde, cum creatio sit sine motu, simul aliquid creatur et creatum est', 'in things which are made without movement, to become and to be already made are simultaneous; ... hence, since creation is without movement, a thing is being created and is already created at the same time').
st_cite(falsa_imaginatio_medii, 'obiectio illa procedit ex falsa imaginatione, ac si sit aliquod infinitum medium inter nihilum et ens, quod patet esse falsum', 'this objection proceeds from a false imagination, as if there were an infinite medium between nothing and being; which is plainly false').

%   ================================================================
%   a.3  Utrum creatio sit aliquid in creatura.

conclusio(st(i, 45, 3), prop(a, creatio_passive_accepta, something_in_the_creature)).
conclusio(st(i, 45, 3), prop(a, creatio_passive_accepta, a_relation_to_the_creator_as_principle_of_its_being)).

ratio(st(i, 45, 3), obj(1),
      [ sicut_activa_ita_passiva - if(prop(e, creatio_active_accepta, something_in_the_creator), prop(e, creatio_passive_accepta, something_in_the_creature)),
        activa_non_in_creatore - prop(e, creatio_active_accepta, something_in_the_creator) ],
      prop(e, creatio_passive_accepta, something_in_the_creature)).
ratio(st(i, 45, 3), obj(2),
      [ creatio_ut_medium - prop(a, creatio_passive_accepta, a_medium_between_creator_and_creature),
        nihil_medium - prop(e, a_medium_between_creator_and_creature, something_in_the_creature) ],
      prop(e, creatio_passive_accepta, something_in_the_creature)).
ratio(st(i, 45, 3), obj(3),
      [ si_accidens_idem_subiectum_et_terminus - if(prop(a, creatio_passive_accepta, something_in_the_creature), prop(a, res_creata, both_subject_and_term_of_creation)),
        subiectum_et_terminus_impossibile - prop(e, res_creata, both_subject_and_term_of_creation) ],
      prop(e, creatio_passive_accepta, something_in_the_creature)).
ratio(st(i, 45, 3), sed_contra,
      [ fit_secundum_totam_substantiam - prop(a, creatio_passive_accepta, a_making_according_to_the_whole_substance),
        multo_magis_aliquid_in_creato - prop(a, a_making_according_to_the_whole_substance, something_in_the_creature) ],
      prop(a, creatio_passive_accepta, something_in_the_creature)).
%   What is created is not made by motion or change, which is from
%   something pre-existing; motion removed from action and passion,
%   nothing remains but relation.
ratio(st(i, 45, 3), respondeo,
      [ producit_sine_motu - prop(a, creatio_passive_accepta, what_remains_of_action_and_passion_without_motion),
        nihil_remanet_nisi_relatio - prop(a, what_remains_of_action_and_passion_without_motion, a_relation_to_the_creator_as_principle_of_its_being) ],
      prop(a, creatio_passive_accepta, a_relation_to_the_creator_as_principle_of_its_being)).
ratio(st(i, 45, 3), respondeo(2),
      [ creatio_ponit_relationem - prop(a, a_relation_to_the_creator_as_principle_of_its_being, something_in_the_creature),
        creatio_in_creatura_relatio - prop(a, creatio_passive_accepta, a_relation_to_the_creator_as_principle_of_its_being) ],
      prop(a, creatio_passive_accepta, something_in_the_creature)).
%   Ad 1: creation actively signified is the divine action, God's
%   essence, with a relation to the creature that is of reason only;
%   the creature's relation to God is real.
ratio(st(i, 45, 3), ad(1),
      [ relatio_creaturae_realis - prop(a, creatio_passive_accepta, a_real_relation_of_the_creature_to_god) ],
      prop(a, creatio_passive_accepta, a_real_relation_of_the_creature_to_god)).

solutio(st(i, 45, 3), 1, nego(sicut_activa_ita_passiva)).
%   Ad 2: creation is signified as a medium because it is signified as
%   a change; yet creation taken passively is in the creature, and is
%   a creature.
solutio(st(i, 45, 3), 2, distinguo(creatio_ut_medium, sensus(secundum_quod_creatio_significatur_ut_mutatio), sensus(secundum_quod_creatio_passive_accepta_est_in_creatura))).
%   Ad 3: as creation is signified as a change, the creature is its
%   term; as it truly is a relation, the creature is its subject.
solutio(st(i, 45, 3), 3, distinguo(subiectum_et_terminus_impossibile, sensus(secundum_idem), sensus(secundum_diversa_ut_significatur_mutatio_et_ut_vere_est_relatio))).

st_cite(sicut_activa_ita_passiva, 'sicut enim creatio passive accepta attribuitur creaturae, ita creatio active accepta attribuitur creatori; ... ergo creatio passive accepta non est aliquid in creatura', 'as creation taken in a passive sense is attributed to the creature, so creation taken in an active sense is attributed to the Creator; ... therefore creation taken passively is not anything in the creature').
st_cite(activa_non_in_creatore, 'sed creatio active accepta non est aliquid in creatore, quia sic sequeretur quod in Deo esset aliquid temporale', 'but creation taken actively is not anything in the Creator, because otherwise it would follow that in God there would be something temporal').
st_cite(creatio_ut_medium, 'sed creatio significatur ut medium inter utrumque, non enim est creator, cum non sit aeterna; neque creatura, quia oporteret eadem ratione aliam ponere creationem qua ipsa crearetur, et sic in infinitum', 'but creation is signified as a medium between them both: since it is not the Creator, as it is not eternal; nor is it the creature, because in that case it would be necessary for the same reason to suppose another creation to create it, and so on to infinity').
st_cite(nihil_medium, 'nihil est medium inter creatorem et creaturam; ... creatio ergo non est aliquid', 'there is nothing intermediate between the Creator and the creature; ... therefore creation is not anything').
st_cite(si_accidens_idem_subiectum_et_terminus, 'si creatio est aliquid praeter substantiam creatam, oportet quod sit accidens eius; omne autem accidens est in subiecto; ergo res creata esset subiectum creationis; et sic idem esset subiectum creationis et terminus', 'if creation is anything besides the created substance, it must be an accident belonging to it; but every accident is in a subject; therefore the thing created would be the subject of creation, and so the same thing would be the subject and also the term of creation').
st_cite(subiectum_et_terminus_impossibile, 'quod est impossibile, quia subiectum prius est accidente, et conservat accidens; terminus autem posterius est actione et passione cuius est terminus', 'this is impossible, because the subject is before the accident, and preserves the accident; while the term is after the action and passion whose term it is').
st_cite(fit_secundum_totam_substantiam, 'maius est fieri aliquid secundum totam substantiam, quam secundum formam substantialem vel accidentalem; sed generatio simpliciter vel secundum quid ... est aliquid in generato', 'to be made according to the entire substance is something greater than to be made according to the substantial or accidental form; but generation taken absolutely, or relatively ... is something in the thing generated').
st_cite(multo_magis_aliquid_in_creato, 'ergo multo magis creatio, qua fit aliquid secundum totam substantiam, est aliquid in creato', 'therefore much more is creation, whereby a thing is made according to its whole substance, something in the thing created').
st_cite(producit_sine_motu, 'quod creatur, non fit per motum vel per mutationem; ... unde Deus, creando, producit res sine motu', 'what is created, is not made by movement, or by change; ... hence God by creation produces things without movement').
st_cite(nihil_remanet_nisi_relatio, 'subtracto autem motu ab actione et passione, nihil remanet nisi relatio; ... unde relinquitur quod creatio in creatura non sit nisi relatio quaedam ad creatorem, ut ad principium sui esse', 'now when movement is removed from action and passion, only relation remains; ... hence creation in the creature is only a certain relation to the Creator as to the principle of its being').
st_cite(creatio_ponit_relationem, 'creatio ponit aliquid in creato secundum relationem tantum', 'creation places something in the thing created according to relation only').
st_cite(creatio_in_creatura_relatio, '(implicitum:) creatio passive accepta est relatio creaturae ad creatorem, ut supra', '(implicit:) creation taken passively is the creature\'s relation to the Creator, as above').
st_cite(relatio_creaturae_realis, 'relatio in Deo ad creaturam non est realis, sed secundum rationem tantum; relatio vero creaturae ad Deum est relatio realis', 'the relation in God to the creature is not a real relation, but only a relation of reason; whereas the relation of the creature to God is a real relation').

%   ================================================================
%   a.4  Utrum creari sit proprium compositorum et subsistentium.

conclusio(st(i, 45, 4), prop(a, properly_created, subsisting)).
conclusio(st(i, 45, 4), prop(a, caelum_et_terra, properly_created)).

ratio(st(i, 45, 4), obj(1),
      [ prima_rerum_creatarum_esse - prop(a, esse_rei_creatae, properly_created),
        esse_non_subsistens - prop(e, esse_rei_creatae, subsisting) ],
      prop(o, properly_created, subsisting)).
ratio(st(i, 45, 4), obj(2),
      [ quod_creatur_ex_nihilo - prop(a, properly_created, from_nothing),
        composita_ex_componentibus - prop(e, caelum_et_terra, from_nothing) ],
      prop(e, caelum_et_terra, properly_created)).
ratio(st(i, 45, 4), obj(3),
      [ quod_supponitur_proprie_producitur - if(prop(a, materia_prima, presupposed_in_natural_generation), prop(e, caelum_et_terra, properly_created)),
        materia_supponitur - prop(a, materia_prima, presupposed_in_natural_generation) ],
      prop(e, caelum_et_terra, properly_created)).
ratio(st(i, 45, 4), sed_contra,
      [ caelum_et_terra_compositae - prop(a, caelum_et_terra, properly_created) ],
      prop(a, caelum_et_terra, properly_created)).
%   To be created is a becoming, and becoming is ordered to being;
%   being belongs properly to what has being, the subsistent in its
%   being, simple or composite; forms and accidents are coexistent
%   rather than beings, concreated rather than created.
ratio(st(i, 45, 4), respondeo,
      [ fieri_ad_esse - prop(a, properly_created, having_being_properly),
        habet_esse_subsistens - prop(a, having_being_properly, subsisting) ],
      prop(a, properly_created, subsisting)).
ratio(st(i, 45, 4), respondeo(2),
      [ composita_subsistentia - prop(a, caelum_et_terra, a_creature_to_which_being_properly_belongs),
        quibus_convenit_esse - prop(a, a_creature_to_which_being_properly_belongs, properly_created) ],
      prop(a, caelum_et_terra, properly_created)).
%   Ad 3: the argument proves not that matter alone is created, but
%   that matter is only by creation.
ratio(st(i, 45, 4), ad(3),
      [ materia_non_nisi_ex_creatione - prop(a, materia_prima, only_from_creation) ],
      prop(a, materia_prima, only_from_creation)).

%   Ad 1: "being" there does not import the created subject, but the
%   proper ratio of the object of creation, as the first visible is
%   colour, though what is properly seen is the coloured thing.
solutio(st(i, 45, 4), 1, distinguo(prima_rerum_creatarum_esse, sensus(ut_importat_propriam_rationem_obiecti_creationis), sensus(ut_importat_subiectum_creatum))).
%   Ad 2: creation does not mean the constitution of a composite from
%   pre-existing principles; the composite is created together with
%   all its principles.
solutio(st(i, 45, 4), 2, distinguo(composita_ex_componentibus, sensus(quasi_ex_principiis_praeexistentibus), sensus(ut_compositum_simul_cum_omnibus_suis_principiis_in_esse_producitur))).
solutio(st(i, 45, 4), 3, nego(quod_supponitur_proprie_producitur)).

st_cite(prima_rerum_creatarum_esse, 'dicitur enim in libro de causis, prima rerum creatarum est esse', 'it is said in the De Causis (prop. iv), The first of creatures is being').
st_cite(esse_non_subsistens, 'sed esse rei creatae non est subsistens; ergo creatio proprie non est subsistentis et compositi', 'but the being of a thing created is not subsisting; therefore creation properly speaking does not belong to the subsisting and composite thing').
st_cite(quod_creatur_ex_nihilo, 'quod creatur est ex nihilo', 'whatever is created is from nothing').
st_cite(composita_ex_componentibus, 'composita autem non sunt ex nihilo, sed ex suis componentibus', 'but composite things are not from nothing, but are the result of their own component parts').
st_cite(quod_supponitur_proprie_producitur, 'illud proprie producitur per primam emanationem, quod supponitur in secunda, sicut res naturalis per generationem naturalem, quae supponitur in operatione artis; ... ergo materia est quae proprie creatur, et non compositum', 'what is presupposed in the second emanation is properly produced by the first: as natural generation produces the natural thing, which is presupposed in the operation of art; ... therefore it is matter which is properly created, and not the composite thing').
st_cite(materia_supponitur, 'sed illud quod supponitur in generatione naturali, est materia', 'but the thing supposed in natural generation is matter').
st_cite(caelum_et_terra_compositae, 'dicitur Gen. I, in principio creavit Deus caelum et terram; caelum autem et terra sunt res compositae subsistentes; ergo horum proprie est creatio', 'it is said (Gn. 1:1): In the beginning God created heaven and earth; but heaven and earth are subsisting composite things; therefore creation belongs to them').
st_cite(fieri_ad_esse, 'creari est quoddam fieri, ut dictum est; fieri autem ordinatur ad esse rei', 'to be created is, in a manner, to be made, as was shown above; now, to be made is directed to the being of a thing').
st_cite(habet_esse_subsistens, 'illi enim proprie convenit esse, quod habet esse; et hoc est subsistens in suo esse', 'for being belongs to whatever has being, which is to subsist in its own being').
st_cite(composita_subsistentia, 'quod quidem convenit proprie subsistentibus, sive sint simplicia, sicut substantiae separatae; sive sint composita, sicut substantiae materiales', 'which properly belongs to subsisting things, whether they are simple things, as in the case of separate substances, or composite, as in the case of material substances').
st_cite(quibus_convenit_esse, 'unde illis proprie convenit fieri et creari, quibus convenit esse', 'hence to be made and to be created properly belong to whatever being belongs').
st_cite(materia_non_nisi_ex_creatione, 'ratio illa non probat quod sola materia creetur; sed quod materia non sit nisi ex creatione; nam creatio est productio totius esse, et non solum materiae', 'that reason does not prove that matter alone is created, but that matter does not exist except by creation; for creation is the production of the whole being, and not only matter').

%   ================================================================
%   a.5  Utrum solius Dei sit creare.

conclusio(st(i, 45, 5), prop(e, created, able_to_create)).

ratio(st(i, 45, 5), obj(1),
      [ immaterialis_facit_sibi_simile - prop(a, substantiae_immateriales, able_to_create),
        creaturae_immateriales - prop(a, substantiae_immateriales, created) ],
      prop(i, created, able_to_create)).
ratio(st(i, 45, 5), obj(2),
      [ maioris_virtutis_ex_contrario - prop(a, creaturae_facientes_ex_contrario, able_to_create),
        creatura_facit_ex_contrario - prop(a, creaturae_facientes_ex_contrario, created) ],
      prop(i, created, able_to_create)).
ratio(st(i, 45, 5), obj(3),
      [ virtus_finita_non_contra_creaturam - prop(a, created, having_finite_power),
        virtus_secundum_mensuram_facti - prop(a, having_finite_power, able_to_create) ],
      prop(a, created, able_to_create)).
ratio(st(i, 45, 5), sed_contra,
      [ neque_angeli_creatores - prop(e, created, able_to_create) ],
      prop(e, created, able_to_create)).
%   The more universal effects must be reduced to the more universal
%   causes; being itself is the most universal effect, proper to the
%   first cause; to produce being absolutely belongs to creation; and
%   nothing can dispose instrumentally to this effect, since creation
%   is from nothing presupposed.
ratio(st(i, 45, 5), respondeo,
      [ producere_esse_absolute - prop(a, able_to_create, producing_being_absolutely),
        nulla_creatura_dispositive - prop(e, created, producing_being_absolutely) ],
      prop(e, created, able_to_create)).
%   Ad 1: an immaterial substance cannot produce another like it as to
%   its being, but only as to some superadded perfection.
ratio(st(i, 45, 5), ad(1),
      [ non_quantum_ad_esse - prop(e, substantiae_immateriales, able_to_create) ],
      prop(e, substantiae_immateriales, able_to_create)).
%   Ad 2: much greater power is required to make something from
%   nothing than from its contrary.
ratio(st(i, 45, 5), ad(2),
      [ multo_maioris_virtutis_ex_nihilo - prop(e, creaturae_facientes_ex_contrario, able_to_create) ],
      prop(e, creaturae_facientes_ex_contrario, able_to_create)).
%   Ad 3: to create from nothing shows infinite power, for there is no
%   proportion between no potency and some potency.
ratio(st(i, 45, 5), ad(3),
      [ creare_ex_nihilo_potentiam_infinitam - prop(e, having_finite_power, able_to_create) ],
      prop(e, having_finite_power, able_to_create)).

solutio(st(i, 45, 5), 1, nego(immaterialis_facit_sibi_simile)).
solutio(st(i, 45, 5), 2, nego(maioris_virtutis_ex_contrario)).
solutio(st(i, 45, 5), 3, nego(virtus_secundum_mensuram_facti)).

st_cite(immaterialis_facit_sibi_simile, 'perfectum est quod potest sibi simile facere; sed creaturae immateriales sunt perfectiores creaturis materialibus, quae faciunt sibi simile; ... ergo substantia immaterialis potest facere substantiam sibi similem; sed substantia immaterialis non potest fieri nisi per creationem', 'what is perfect can make its own likeness; but immaterial creatures are more perfect than material creatures, which nevertheless can make their own likeness; ... therefore an immaterial substance can make a substance like to itself: but an immaterial substance can be made only by creation').
st_cite(creaturae_immateriales, '(implicitum:) substantiae immateriales sunt creaturae', '(implicit:) immaterial substances are creatures').
st_cite(maioris_virtutis_ex_contrario, 'quanto maior est resistentia ex parte facti, tanto maior virtus requiritur in faciente; sed plus resistit contrarium quam nihil; ergo maioris virtutis est aliquid facere ex contrario ... quam aliquid facere ex nihilo; multo magis igitur creatura hoc facere potest', 'the greater the resistance is on the part of the thing made, so much the greater power is required in the maker; but a contrary resists more than nothing; therefore it requires more power to make something from its contrary ... than to make a thing from nothing; much more therefore can a creature do this').
st_cite(creatura_facit_ex_contrario, 'quod tamen creatura facit', 'which nevertheless the creature does').
st_cite(virtus_finita_non_contra_creaturam, 'sed habere virtutem finitam non est contra rationem creaturae', 'but to possess a finite power is not contrary to the nature of a creature').
st_cite(virtus_secundum_mensuram_facti, 'virtus facientis consideratur secundum mensuram eius quod fit; sed ens creatum est finitum; ... ergo ad producendum per creationem aliquid creatum, non requiritur nisi virtus finita', 'the power of the maker is considered according to the measure of what is made; but created being is finite; ... therefore only a finite power is needed to produce a creature by creation').
st_cite(neque_angeli_creatores, 'Augustinus dicit, in III de Trin., quod neque boni neque mali Angeli possunt esse creatores alicuius rei; multo minus igitur aliae creaturae', 'Augustine says (De Trin. iii, 8) that neither good nor bad angels can create anything; much less therefore can any other creatures').
st_cite(producere_esse_absolute, 'inter omnes autem effectus, universalissimum est ipsum esse; unde oportet quod sit proprius effectus primae et universalissimae causae, quae est Deus; ... producere autem esse absolute, non inquantum est hoc vel tale, pertinet ad rationem creationis', 'among all effects the most universal is being itself: and hence it must be the proper effect of the first and most universal cause, and that is God; ... now to produce being absolutely, not as this or that being, belongs to creation').
st_cite(nulla_creatura_dispositive, 'illud autem quod est proprius effectus Dei creantis, est illud quod praesupponitur omnibus aliis, scilicet esse absolute; unde non potest aliquid operari dispositive et instrumentaliter ad hunc effectum; ... sic igitur impossibile est quod alicui creaturae conveniat creare, neque virtute propria, neque instrumentaliter sive per ministerium', 'now the proper effect of God creating is what is presupposed to all other effects, and that is absolute being; hence nothing else can act dispositively and instrumentally to this effect; ... so therefore it is impossible for any creature to create, either by its own power or instrumentally, that is, ministerially').
st_cite(non_quantum_ad_esse, 'igitur substantia immaterialis non potest producere aliam substantiam immaterialem sibi similem, quantum ad esse eius; sed quantum ad perfectionem aliquam superadditam', 'therefore an immaterial substance cannot produce another immaterial substance like to itself as regards its being, but only as regards some added perfection').
st_cite(multo_maioris_virtutis_ex_nihilo, 'unde multo maior potentia requiritur in agente, si nulla potentia praeexistat; sic ergo patet quod multo maioris virtutis est facere aliquid ex nihilo, quam ex contrario', 'hence a much greater power is required in the agent when there is no potentiality pre-existing; thus it appears that it is an act of much greater power to make a thing from nothing, than from its contrary').
st_cite(creare_ex_nihilo_potentiam_infinitam, 'quamvis igitur creare aliquem effectum finitum non demonstret potentiam infinitam, tamen creare ipsum ex nihilo demonstrat potentiam infinitam; ... relinquitur quod nulla creatura possit creare', 'therefore, although to create a finite effect does not show an infinite power, yet to create it from nothing does show an infinite power; ... it follows that no creature can create').

%   ================================================================
%   a.6  Utrum creare sit proprium alicuius personae.

conclusio(st(i, 45, 6), prop(a, actio_creandi, common_to_the_whole_trinity)).
conclusio(st(i, 45, 6), prop(e, actio_creandi, proper_to_a_person)).

ratio(st(i, 45, 6), obj(1),
      [ processiones_causa_processionis_rerum - prop(a, actio_creandi, caused_by_the_processions_of_the_divine_persons),
        ergo_proprium_personae - prop(a, caused_by_the_processions_of_the_divine_persons, proper_to_a_person) ],
      prop(a, actio_creandi, proper_to_a_person)).
ratio(st(i, 45, 6), obj(2),
      [ causalitas_diversimode_attribuitur - prop(a, actio_creandi, attributed_differently_to_the_divine_persons),
        quidquid_differenter_attribuitur - prop(a, attributed_differently_to_the_divine_persons, proper_to_a_person) ],
      prop(a, actio_creandi, proper_to_a_person)).
ratio(st(i, 45, 6), obj(3),
      [ nisi_distinguerentur_in_creando - if(prop(e, actio_creandi, reduced_to_one_essential_attribute_more_than_another), prop(a, actio_creandi, proper_to_a_person)),
        quilibet_effectus_a_quolibet_attributo - prop(e, actio_creandi, reduced_to_one_essential_attribute_more_than_another) ],
      prop(a, actio_creandi, proper_to_a_person)).
ratio(st(i, 45, 6), sed_contra,
      [ communia_omnia_causalia - prop(a, actio_creandi, common_to_the_whole_trinity) ],
      prop(a, actio_creandi, common_to_the_whole_trinity)).
%   To create is to cause the being of things; every agent makes its
%   like; so creating belongs to God by His being, His essence, which
%   is common to the three persons.
ratio(st(i, 45, 6), respondeo,
      [ creare_secundum_esse - prop(a, actio_creandi, belonging_to_god_by_his_essence),
        essentia_communis_tribus - prop(a, belonging_to_god_by_his_essence, common_to_the_whole_trinity) ],
      prop(a, actio_creandi, common_to_the_whole_trinity)).
ratio(st(i, 45, 6), respondeo(2),
      [ creare_non_proprium - prop(e, actio_creandi, proper_to_a_person) ],
      prop(e, actio_creandi, proper_to_a_person)).
ratio(st(i, 45, 6), ad(1),
      [ processiones_causa_sicut_dictum - prop(a, actio_creandi, caused_by_the_processions_of_the_divine_persons),
        creare_commune_non_proprium - prop(e, actio_creandi, proper_to_a_person) ],
      prop(o, caused_by_the_processions_of_the_divine_persons, proper_to_a_person)).
%   Ad 3: each effect is reduced to the attribute with which it agrees
%   by its proper ratio; creation, the production of the very
%   substance of a thing, to power.
ratio(st(i, 45, 6), ad(3),
      [ creatio_reducitur_ad_potentiam - prop(a, actio_creandi, reduced_to_one_essential_attribute_more_than_another) ],
      prop(a, actio_creandi, reduced_to_one_essential_attribute_more_than_another)).

%   Ad 1: the processions are the cause of creation as was said, as
%   they include the essential attributes, knowledge and will; so what
%   they cause need not be proper to a person.
solutio(st(i, 45, 6), 1, nego(ergo_proprium_personae)).
%   Ad 2: the power of creating, though common, belongs to the persons
%   in a certain order, as the nature does: the Son has it from the
%   Father, the Holy Ghost from both; or by appropriation of power,
%   wisdom and goodness.
solutio(st(i, 45, 6), 2, distinguo(quidquid_differenter_attribuitur, sensus(quantum_ad_ordinem_quo_virtus_creandi_communis_personis_convenit), sensus(quasi_virtus_creandi_non_sit_communis_tribus_personis))).
solutio(st(i, 45, 6), 3, nego(quilibet_effectus_a_quolibet_attributo)).

st_cite(processiones_causa_processionis_rerum, 'quod enim est prius, est causa eius quod est post; et perfectum imperfecti; sed processio divinae personae est prior quam processio creaturae, et magis perfecta; ... ergo processiones divinarum personarum sunt causa processionis rerum', 'what comes first is the cause of what is after; and what is perfect is the cause of what is imperfect; but the procession of the divine person is prior to the procession of the creature: and is more perfect; ... therefore the processions of the divine persons are the cause of the processions of things').
st_cite(ergo_proprium_personae, 'et sic creare est proprium personae', 'and so creation belongs to a person').
st_cite(causalitas_diversimode_attribuitur, 'sed causalitas creaturarum diversimode attribuitur divinis personis, nam in symbolo fidei patri attribuitur quod sit creator omnium visibilium et invisibilium; filio autem attribuitur quod per eum omnia facta sunt; sed spiritui sancto, quod sit dominus et vivificator', 'but the causality of the creature is diversely attributed to the divine persons; for in the Creed, to the Father is attributed that He is the Creator of all things visible and invisible; to the Son is attributed that by Him all things were made; and to the Holy Ghost is attributed that He is Lord and Life-giver').
st_cite(quidquid_differenter_attribuitur, 'personae divinae non distinguuntur ab invicem nisi per suas processiones et relationes; quidquid igitur differenter attribuitur divinis personis, hoc convenit eis secundum processiones et relationes personarum', 'the divine persons are distinguished from each other only by their processions and relations; therefore whatever is attributed to them differently belongs to them according to the processions and relations of the persons').
st_cite(nisi_distinguerentur_in_creando, 'non deberet ergo aliquis determinatus modus causalitatis attribui uni personae magis quam alii, nisi distinguerentur in creando secundum relationes et processiones', 'therefore a determinate mode of causality ought not to be attributed to one person more than to another, unless they are distinguished in creation by relation and procession').
st_cite(quilibet_effectus_a_quolibet_attributo, 'quilibet effectus divinus causatur a quolibet attributo essentiali, scilicet potentia, bonitate et sapientia, et sic non magis pertinet ad unum quam ad aliud', 'every divine effect is caused by every essential attribute, viz. by power, goodness and wisdom, and thus does not belong to one more than to another').
st_cite(communia_omnia_causalia, 'dicit Dionysius, II cap. de Div. Nom., quod communia totius divinitatis sunt omnia causalia', 'Dionysius says (Div. Nom. ii) that all things caused are the common work of the whole Godhead').
st_cite(creare_secundum_esse, 'creare est proprie causare sive producere esse rerum; cum autem omne agens agat sibi simile, principium actionis considerari potest ex actionis effectu; ... et ideo creare convenit Deo secundum suum esse', 'to create is, properly speaking, to cause or produce the being of things; and as every agent produces its like, the principle of action can be considered from the effect of the action; ... therefore to create belongs to God according to His being').
st_cite(essentia_communis_tribus, 'quod est eius essentia, quae est communis tribus personis', 'that is, His essence, which is common to the three persons').
st_cite(creare_non_proprium, 'unde creare non est proprium alicui personae, sed commune toti Trinitati', 'hence to create is not proper to any one person, but is common to the whole Trinity').
st_cite(processiones_causa_sicut_dictum, 'processiones divinarum personarum sunt causa creationis sicut dictum est', 'the processions of the divine persons are the cause of creation, as above explained').
st_cite(creare_commune_non_proprium, '(implicitum:) creare non est proprium alicui personae, ut in corpore', '(implicit:) to create is not proper to any one person, as in the body of the article').
st_cite(creatio_reducitur_ad_potentiam, 'licet quilibet effectus Dei procedat ex quolibet attributorum, tamen reducitur unusquisque effectus ad illud attributum, cum quo habet convenientiam secundum propriam rationem; ... creatio vero, quae est productio ipsius substantiae rei, reducitur ad potentiam', 'although every effect of God proceeds from each attribute, each effect is reduced to that attribute with which it is naturally connected; ... creation, which is the production of the very substance of a thing, is reduced to power').

%   ================================================================
%   a.7  Utrum in creaturis sit necesse inveniri vestigium Trinitatis.

conclusio(st(i, 45, 7), prop(a, created, bearing_a_trace_of_the_trinity)).

ratio(st(i, 45, 7), obj(1),
      [ per_vestigia_investigari - prop(a, bearing_a_trace_of_the_trinity, such_that_the_trinity_can_be_traced_from_it),
        trinitas_non_investigari - prop(e, created, such_that_the_trinity_can_be_traced_from_it) ],
      prop(e, created, bearing_a_trace_of_the_trinity)).
ratio(st(i, 45, 7), obj(2),
      [ vestigia_in_infinitum - if(prop(a, created, bearing_a_trace_of_the_trinity), prop(a, proprietates_creaturae, bearing_traces_of_the_trinity_to_infinity)),
        non_in_infinitum_proprietatum - prop(e, proprietates_creaturae, bearing_traces_of_the_trinity_to_infinity) ],
      prop(o, created, bearing_a_trace_of_the_trinity)).
ratio(st(i, 45, 7), obj(3),
      [ effectus_repraesentat_causam - prop(a, bearing_a_trace_of_the_trinity, caused_in_some_way_by_the_processions_of_the_persons),
        causalitas_ad_naturam_communem - prop(e, created, caused_in_some_way_by_the_processions_of_the_persons) ],
      prop(e, created, bearing_a_trace_of_the_trinity)).
ratio(st(i, 45, 7), sed_contra,
      [ vestigium_in_creatura_apparet - prop(a, created, bearing_a_trace_of_the_trinity) ],
      prop(a, created, bearing_a_trace_of_the_trinity)).
%   Every effect represents its cause, some as a trace, showing only
%   its causality, some as an image; every creature subsists in its
%   being, has a form determining its species, and has order to
%   something else, which must be reduced to the divine persons as
%   cause: Father, Word and Love.
ratio(st(i, 45, 7), respondeo,
      [ substantia_forma_ordo - prop(a, created, having_substance_form_and_order_reducible_to_the_divine_persons),
        repraesentatio_vestigii - prop(a, having_substance_form_and_order_reducible_to_the_divine_persons, bearing_a_trace_of_the_trinity) ],
      prop(a, created, bearing_a_trace_of_the_trinity)).
%   Ad 2: the creature is a subsisting thing in which the three are
%   found; they need not be found in each of the things in it.
ratio(st(i, 45, 7), ad(2),
      [ vestigium_rei_subsistenti - prop(e, proprietates_creaturae, bearing_traces_of_the_trinity_to_infinity) ],
      prop(e, proprietates_creaturae, bearing_traces_of_the_trinity_to_infinity)).
%   Ad 3: the processions of the persons are also in some way the
%   cause and ratio of creation.
ratio(st(i, 45, 7), ad(3),
      [ processiones_causa_aliquo_modo - prop(a, created, caused_in_some_way_by_the_processions_of_the_persons) ],
      prop(a, created, caused_in_some_way_by_the_processions_of_the_persons)).

%   Ad 1: the representation of a trace is by appropriated things, in
%   which way one can come from creatures to the Trinity.
solutio(st(i, 45, 7), 1, distinguo(trinitas_non_investigari, sensus(per_rationem_naturalem_ut_trinitas_demonstretur), sensus(secundum_appropriata_per_quae_ex_creaturis_in_trinitatem_veniri_potest))).
solutio(st(i, 45, 7), 2, nego(vestigia_in_infinitum)).
solutio(st(i, 45, 7), 3, nego(causalitas_ad_naturam_communem)).

st_cite(per_vestigia_investigari, 'per sua enim vestigia unumquodque investigari potest', 'anything can be traced through its traces').
st_cite(trinitas_non_investigari, 'sed Trinitas personarum non potest investigari ex creaturis, ut supra habitum est', 'but the trinity of persons cannot be traced from creatures, as was above stated').
st_cite(vestigia_in_infinitum, 'quidquid in creatura est, creatum est; si igitur vestigium Trinitatis invenitur in creatura secundum aliquas proprietates suas, et omne creatum habet vestigium Trinitatis, oportet in unaquaque illarum inveniri etiam vestigium Trinitatis, et sic in infinitum', 'whatever is in creatures is created; so if the trace of the Trinity is found in creatures according to some of their properties, and if everything created has a trace of the Trinity, it follows that we can find a trace of the Trinity in each of these, and so on to infinitude').
st_cite(non_in_infinitum_proprietatum, '(implicitum:) non est procedere in infinitum in proprietatibus creaturae', '(implicit:) there is no going on to infinity in the properties of a creature').
st_cite(effectus_repraesentat_causam, 'effectus non repraesentat nisi suam causam', 'the effect represents only its own cause').
st_cite(causalitas_ad_naturam_communem, 'sed causalitas creaturarum pertinet ad naturam communem, non autem ad relationes, quibus personae distinguuntur et numerantur; ergo in creatura non invenitur vestigium Trinitatis, sed solum unitatis essentiae', 'but the causality of creatures belongs to the common nature, and not to the relations whereby the persons are distinguished and numbered; therefore in the creature is to be found a trace not of the Trinity but of the unity of essence').
st_cite(vestigium_in_creatura_apparet, 'Augustinus dicit, VI de Trin., quod Trinitatis vestigium in creatura apparet', 'Augustine says (De Trin. vi, 10), that the trace of the Trinity appears in creatures').
st_cite(substantia_forma_ordo, 'sed in creaturis omnibus invenitur repraesentatio Trinitatis per modum vestigii, inquantum in qualibet creatura inveniuntur aliqua quae necesse est reducere in divinas personas sicut in causam; quaelibet enim creatura subsistit in suo esse, et habet formam per quam determinatur ad speciem, et habet ordinem ad aliquid aliud', 'but in all creatures there is found the trace of the Trinity, inasmuch as in every creature are found some things which are necessarily reduced to the divine persons as to their cause; for every creature subsists in its own being, and has a form, whereby it is determined to a species, and has relation to something else').
st_cite(repraesentatio_vestigii, 'nam aliquis effectus repraesentat solam causalitatem causae, non autem formam eius, sicut fumus repraesentat ignem, et talis repraesentatio dicitur esse repraesentatio vestigii', 'for some effects represent only the causality of the cause, but not its form; as smoke represents fire; such a representation is called a trace').
st_cite(vestigium_rei_subsistenti, 'creatura est res proprie subsistens, in qua est praedicta tria invenire; neque oportet quod in quolibet eorum quae ei insunt, haec tria inveniantur, sed secundum ea vestigium rei subsistenti attribuitur', 'a creature properly speaking is a thing self-subsisting; and in such are the three above-mentioned things to be found; nor is it necessary that these three things should be found in all that exists in the creature; but only to a subsisting being is the trace ascribed in regard to those three things').
st_cite(processiones_causa_aliquo_modo, 'etiam processiones personarum sunt causa et ratio creationis aliquo modo, ut dictum est', 'the processions of the persons are also in some way the cause and type of creation; as appears from the above').

%   ================================================================
%   a.8  Utrum creatio admisceatur in operibus naturae et artis.

conclusio(st(i, 45, 8), prop(e, operatio_naturae, mixed_with_creation)).

ratio(st(i, 45, 8), obj(1),
      [ forma_non_ex_aliquo - prop(a, operatio_naturae, producing_a_form_not_from_anything),
        ex_nihilo_creatio_est - prop(a, producing_a_form_not_from_anything, mixed_with_creation) ],
      prop(a, operatio_naturae, mixed_with_creation)).
ratio(st(i, 45, 8), obj(2),
      [ si_non_forma_substantialis - if(prop(e, operatio_naturae, producing_a_substantial_form), prop(a, operatio_naturae, mixed_with_creation)),
        non_agit_nisi_forma_accidentalis - prop(e, operatio_naturae, producing_a_substantial_form) ],
      prop(a, operatio_naturae, mixed_with_creation)).
ratio(st(i, 45, 8), obj(3),
      [ generata_non_a_simili - prop(a, generatio_animalium_ex_putrefactione, not_from_a_like_agent),
        natura_facit_sibi_simile - prop(a, not_from_a_like_agent, mixed_with_creation) ],
      prop(a, generatio_animalium_ex_putrefactione, mixed_with_creation)).
ratio(st(i, 45, 8), obj(4),
      [ non_creaturae_haereticum - if(prop(e, operatio_naturae, mixed_with_creation), prop(e, ea_quae_sunt_a_natura, called_creatures)),
        quod_est_haereticum_creaturae - prop(a, ea_quae_sunt_a_natura, called_creatures) ],
      prop(a, operatio_naturae, mixed_with_creation)).
ratio(st(i, 45, 8), sed_contra,
      [ opus_propagationis - prop(e, operatio_naturae, mixed_with_creation) ],
      prop(e, operatio_naturae, mixed_with_creation)).
%   The natural form of a body is not subsistent but that by which
%   something is; making and creating belong properly only to the
%   subsistent: forms are not made or created but concreated; what is
%   properly made by a natural agent is the composite, from matter.
ratio(st(i, 45, 8), respondeo,
      [ proprie_fit_compositum - prop(a, operatio_naturae, making_properly_a_composite_from_matter),
        creatio_praesupponitur - prop(e, making_properly_a_composite_from_matter, mixed_with_creation) ],
      prop(e, operatio_naturae, mixed_with_creation)).
%   Ad 2: the active qualities act in virtue of the substantial forms;
%   so the natural agent produces its like in species.
ratio(st(i, 45, 8), ad(2),
      [ qualitates_in_virtute_formarum - prop(a, operatio_naturae, producing_a_substantial_form) ],
      prop(a, operatio_naturae, producing_a_substantial_form)).
%   Ad 3: for the generation of imperfect animals the universal agent,
%   the heavenly power, suffices; their forms are not created by a
%   separate agent.
ratio(st(i, 45, 8), ad(3),
      [ sufficit_agens_universale - prop(e, generatio_animalium_ex_putrefactione, mixed_with_creation) ],
      prop(e, generatio_animalium_ex_putrefactione, mixed_with_creation)).
%   Ad 4: the operation of nature is only on the presupposition of
%   created principles; so natural things are called creatures.
ratio(st(i, 45, 8), ad(4),
      [ ex_praesuppositione_principiorum - prop(a, ea_quae_sunt_a_natura, called_creatures) ],
      prop(a, ea_quae_sunt_a_natura, called_creatures)).

%   Ad 1: forms begin to be in act when the composites are made, not
%   as made per se, but only per accidens.
solutio(st(i, 45, 8), 1, distinguo(forma_non_ex_aliquo, sensus(per_accidens_compositis_factis), sensus(quasi_formae_ipsae_per_se_fiant))).
solutio(st(i, 45, 8), 2, nego(non_agit_nisi_forma_accidentalis)).
solutio(st(i, 45, 8), 3, distinguo(natura_facit_sibi_simile, sensus(si_nullum_agens_naturale_sufficeret), sensus(cum_sufficiat_agens_universale_quod_est_virtus_caelestis))).
solutio(st(i, 45, 8), 4, nego(non_creaturae_haereticum)).

st_cite(forma_non_ex_aliquo, 'in qualibet enim operatione naturae et artis producitur aliqua forma; sed non producitur ex aliquo, cum non habeat materiam partem sui; ergo producitur ex nihilo', 'in every operation of nature and art some form is produced; but it is not produced from anything, since matter has no part in it; therefore it is produced from nothing').
st_cite(ex_nihilo_creatio_est, 'et sic in qualibet operatione naturae et artis est creatio', 'and thus in every operation of nature and art there is creation').
st_cite(si_non_forma_substantialis, 'effectus non est potior sua causa; ... non ergo per operationem naturae producitur forma substantialis; relinquitur igitur quod sit per creationem', 'the effect is not more powerful than its cause; ... therefore the substantial form is not produced by the operation of nature; and therefore it must be produced by creation').
st_cite(non_agit_nisi_forma_accidentalis, 'sed in rebus naturalibus non invenitur aliquid agens nisi forma accidentalis, quae est forma activa vel passiva', 'but in natural things the only agent is the accidental form, which is an active or a passive form').
st_cite(generata_non_a_simili, 'sed quaedam inveniuntur generata in natura non ab aliquo sibi simili, sicut patet in animalibus generatis per putrefactionem', 'but some things are found generated in nature by a thing unlike to them; as is evident in animals generated through putrefaction').
st_cite(natura_facit_sibi_simile, 'natura facit sibi simile; ... ergo eorum forma non est a natura, sed a creatione', 'nature begets its like; ... therefore the form of these is not from nature, but by creation').
st_cite(non_creaturae_haereticum, 'quod non creatur, non est creatura; si igitur in his quae sunt a natura non adiungatur creatio, sequitur quod ea quae sunt a natura, non sunt creaturae', 'what is not created, is not a creature; if therefore in nature\'s productions there were not creation, it would follow that nature\'s productions are not creatures').
st_cite(quod_est_haereticum_creaturae, '(implicitum:) ea quae sunt a natura sunt creaturae; contrarium enim est haereticum', '(implicit:) nature\'s productions are creatures, for the contrary is heretical').
st_cite(opus_propagationis, 'Augustinus, super Gen. ad Lit., distinguit opus propagationis, quod est opus naturae, ab opere creationis', 'Augustine (Super Gen. v, 6,14,15) distinguishes the work of propagation, which is a work of nature, from the work of creation').
st_cite(proprie_fit_compositum, 'non enim considerabant quod forma naturalis corporis non est subsistens, sed quo aliquid est; ... quod autem proprie fit ab agente naturali, est compositum, quod fit ex materia', 'they failed to observe that the natural form of the body is not subsisting, but is that by which a thing is; ... what is properly made by the natural agent is the composite, which is made from matter').
st_cite(creatio_praesupponitur, 'cum fieri et creari non conveniat proprie nisi rei subsistenti, ... formarum non est fieri neque creari, sed concreata esse; ... unde in operibus naturae non admiscetur creatio, sed praesupponitur ad operationem naturae', 'since to be made and to be created belong properly to a subsisting thing alone, ... forms are not made, nor created, but concreated; ... hence in the works of nature creation does not enter, but is presupposed to the work of nature').
st_cite(qualitates_in_virtute_formarum, 'qualitates activae in natura agunt in virtute formarum substantialium; et ideo agens naturale non solum producit sibi simile secundum qualitatem, sed secundum speciem', 'active qualities in nature act by virtue of substantial forms: and therefore the natural agent not only produces its like according to quality, but according to species').
st_cite(sufficit_agens_universale, 'ad generationem animalium imperfectorum sufficit agens universale, quod est virtus caelestis, cui assimilantur non secundum speciem, sed secundum analogiam quandam, neque oportet dicere quod eorum formae creantur ab agente separato', 'for the generation of imperfect animals, a universal agent suffices, and this is to be found in the celestial power to which they are assimilated, not in species, but according to a kind of analogy; nor is it necessary to say that their forms are created by a separate agent').
st_cite(ex_praesuppositione_principiorum, 'operatio naturae non est nisi ex praesuppositione principiorum creatorum, et sic ea quae per naturam fiunt, creaturae dicuntur', 'the operation of nature takes place only on the presupposition of created principles; and thus the products of nature are called creatures').
