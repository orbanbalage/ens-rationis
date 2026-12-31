/*  summa/prima_pars/q066.pl -- I q.66, De ordine creationis ad
    distinctionem: the arguments of the four articles.

    Prime matter was not formless before its formation in time, for to
    be before in duration is to be in act, and act is form: matter
    without form would be a being in act without act; nor was it created
    under one common form, or the forms that followed would be accidents
    (a.1).  Heavenly bodies have not the same matter as the elements,
    for matter is in potency to the forms of all the things whose common
    matter it is, and so would be in potency to a corruptible form (a.2).
    The empyrean heaven was created with formless matter, that bodily
    glory might begin from the beginning, as spiritual glory began in
    the angels (a.3).  Time was created with formless matter, on the
    opinion of the holy writers who hold that formlessness preceded
    formation in duration, for that duration had to have a measure (a.4).

    In aa.1 and 4 St Thomas sets the opinion of Augustine beside that of
    Basil, Ambrose and Chrysostom, and says they differ little, since
    they take formlessness differently.  a.1 is encoded in Augustine's
    sense, formlessness as the lack of all form, which St Thomas proves
    impossible; a.4 in the others', on which the common count of four
    first-created things proceeds.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum informitas materiae tempore praecesserit formationem eius.

conclusio(st(i, 66, 1), prop(e, materia_prima, formless_before_its_formation_in_time)).
conclusio(st(i, 66, 1), prop(e, materia_prima, created_under_one_common_form)).

ratio(st(i, 66, 1), obj(1),
      [ terra_inanis_designat_informitatem - prop(a, materia_prima, signified_by_the_earth_void_and_empty),
        ergo_materia_fuit_aliquando_informis - if(prop(a, materia_prima, signified_by_the_earth_void_and_empty), prop(a, materia_prima, formless_before_its_formation_in_time)) ],
      prop(a, materia_prima, formless_before_its_formation_in_time)).
ratio(st(i, 66, 1), obj(2),
      [ in_operatione_naturae_informitas_praecedit - prop(a, a_work_of_nature, formless_before_its_formation_in_time),
        ergo_et_in_operatione_dei - if(prop(a, a_work_of_nature, formless_before_its_formation_in_time), prop(a, materia_prima, formless_before_its_formation_in_time)) ],
      prop(a, materia_prima, formless_before_its_formation_in_time)).
ratio(st(i, 66, 1), obj(3),
      [ deus_potest_facere_accidens_sine_subiecto - prop(a, the_accident_in_the_sacrament_of_the_altar, existing_without_a_subject_by_the_power_of_god),
        ergo_potuit_facere_materiam_sine_forma - if(prop(a, the_accident_in_the_sacrament_of_the_altar, existing_without_a_subject_by_the_power_of_god), prop(a, materia_prima, able_to_be_made_by_god_to_be_in_act_without_form)) ],
      prop(a, materia_prima, able_to_be_made_by_god_to_be_in_act_without_form)).
%   The sed contra concludes what St Thomas proves in Augustine's sense;
%   its two arguments are answered (ad 4-5) on the other saints'
%   reading, for which formlessness is the lack of the beauty that now
%   appears in bodies: that it preceded was from God's wisdom, not His
%   want of power, and Scripture puts much distinction before the work
%   of distinction.
ratio(st(i, 66, 1), sed_contra,
      [ materia_opus_dei - prop(a, materia_prima, made_by_god),
        dei_perfecta_sunt_opera - prop(e, made_by_god, an_effect_proving_imperfection_in_its_agent),
        imperfectio_effectus_attestatur_imperfectioni_agentis - prop(a, formless_before_its_formation_in_time, an_effect_proving_imperfection_in_its_agent) ],
      prop(e, materia_prima, formless_before_its_formation_in_time)).
%   Formlessness taken, with Augustine, for the lack of all form: matter
%   that preceded in duration would be in act, since duration implies
%   act and the term of creation is being in act; but what is act is
%   form; so it would be a being in act without act, a contradiction.
ratio(st(i, 66, 1), respondeo(1),
      [ duratio_importat_actum - prop(a, formless_before_its_formation_in_time, a_being_in_act_without_act),
        quod_implicat_contradictionem - prop(e, materia_prima, a_being_in_act_without_act) ],
      prop(e, materia_prima, formless_before_its_formation_in_time)).
%   Nor under one common form, as the ancient naturalists held: that
%   form would make it a this something, the forms that followed would
%   make it not being in act simply but being in act thus, and so would
%   be accidents, by which there is alteration, not generation.
ratio(st(i, 66, 1), respondeo(2),
      [ sequentes_formae_essent_accidentia - prop(a, created_under_one_common_form, such_that_the_forms_that_follow_are_accidents),
        non_attenditur_generatio_sed_alteratio - prop(e, materia_prima, such_that_the_forms_that_follow_are_accidents) ],
      prop(e, materia_prima, created_under_one_common_form)).
%   Ad 1: for Augustine "earth" there signifies prime matter, called
%   invisible or void because matter is known by form and its potency
%   is filled by form; the others take it for the element.
ratio(st(i, 66, 1), ad(1),
      [ materia_per_formam_cognoscitur - prop(a, materia_prima, called_invisible_or_void_as_considered_in_itself) ],
      prop(a, materia_prima, called_invisible_or_void_as_considered_in_itself)).
%   Ad 2: nature produces being in act from being in potency, so in its
%   working potency precedes act in time; God produces being in act from
%   nothing, and so can at once produce a perfect thing.
ratio(st(i, 66, 1), ad(2),
      [ deus_producit_ens_actu_ex_nihilo - prop(a, god, producing_being_in_act_out_of_nothing),
        statim_potest_producere_rem_perfectam - prop(a, producing_being_in_act_out_of_nothing, able_to_produce_a_perfect_thing_at_once) ],
      prop(a, god, able_to_produce_a_perfect_thing_at_once)).
%   Ad 3: an accident, being a form, is a kind of act; matter, by what it
%   is, is being in potency; so it is more repugnant to matter to be in
%   act without form than to an accident to be without a subject.
ratio(st(i, 66, 1), ad(3),
      [ materia_secundum_id_quod_est_ens_in_potentia - prop(a, materia_prima, a_being_in_potency_by_what_it_is),
        magis_repugnat_esse_in_actu_materiae_sine_forma - prop(e, a_being_in_potency_by_what_it_is, able_to_be_made_by_god_to_be_in_act_without_form) ],
      prop(e, materia_prima, able_to_be_made_by_god_to_be_in_act_without_form)).

solutio(st(i, 66, 1), 1, nego(ergo_materia_fuit_aliquando_informis)).
solutio(st(i, 66, 1), 2, nego(ergo_et_in_operatione_dei)).
solutio(st(i, 66, 1), 3, nego(ergo_potuit_facere_materiam_sine_forma)).

st_cite(terra_inanis_designat_informitatem, 'dicitur enim Gen. I, terra erat inanis et vacua, sive invisibilis et incomposita, secundum aliam litteram; per quod designatur informitas materiae, ut Augustinus dicit', 'for it is said (Gn. 1:2): The earth was void and empty, or invisible and shapeless, according to another version; by which is understood the formlessness of matter, as Augustine says').
st_cite(ergo_materia_fuit_aliquando_informis, '(implicitum:) si terra inanis et vacua informitatem materiae designat, materia fuit aliquando informis, antequam formaretur', '(implicitum:) if the earth void and empty means the formlessness of matter, matter was formless until it received its form').
st_cite(in_operatione_naturae_informitas_praecedit, 'sed in operatione naturae informitas tempore praecedit formationem', 'but in the working of nature formlessness precedes form in time').
st_cite(ergo_et_in_operatione_dei, 'natura in sua operatione Dei operationem imitatur; sicut causa secunda imitatur causam primam', 'nature in its working imitates the working of God, as a secondary cause imitates a first cause').
st_cite(deus_potest_facere_accidens_sine_subiecto, 'sed Deus potest facere quod accidens sit sine subiecto; ut patet in sacramento altaris', 'but God can effect that accident exist without substance, as in the Sacrament of the Altar').
st_cite(ergo_potuit_facere_materiam_sine_forma, 'materia potior est accidente, quia materia est pars substantiae', 'matter is higher than accident, for matter is part of substance').
st_cite(materia_opus_dei, '(implicitum:) materia prima est opus a Deo creatum', '(implicitum:) prime matter is a work created by God').
st_cite(dei_perfecta_sunt_opera, 'sed Deus est agens perfectissimum, unde de eo dicitur, Deut. XXXII, Dei perfecta sunt opera', 'but God is an agent absolutely perfect; wherefore it is said of Him (Dt. 32:4): The works of God are perfect').
st_cite(imperfectio_effectus_attestatur_imperfectioni_agentis, 'imperfectio effectus attestatur imperfectioni agentis', 'an imperfect effect proves imperfection in the agent').
st_cite(duratio_importat_actum, 'si enim materia informis praecessit duratione, haec erat iam in actu, hoc enim duratio importat, creationis enim terminus est ens actu. Ipsum autem quod est actus, est forma. Dicere igitur materiam praecedere sine forma, est dicere ens actu sine actu', 'for if formless matter preceded in duration, it already existed in act, for this is implied by duration, since the term of creation is being in act; but that which is act is form; to say then that matter preceded without form is to say that there was being in act without act').
st_cite(quod_implicat_contradictionem, 'quod implicat contradictionem', 'which implies a contradiction').
st_cite(sequentes_formae_essent_accidentia, 'quia cum illa forma praecedens daret esse in actu in genere substantiae, et faceret esse hoc aliquid; sequebatur quod superveniens forma non faceret simpliciter ens actu, sed ens actu hoc, quod est proprium formae accidentalis; et sic sequentes formae essent accidentia', 'for since that preceding form would give being in act in the genus of substance, and make it this something, the supervening form would make not being in act simply, but being in act thus, which is proper to an accidental form; and so the forms that followed would be accidents').
st_cite(non_attenditur_generatio_sed_alteratio, 'accidentia, secundum quae non attenditur generatio, sed alteratio; ex quo sequebatur quod fieri non esset nisi alterari ... unde oportet dicere quod materia prima neque fuit creata omnino sine forma, neque sub forma una communi, sed sub formis distinctis', 'accidents, which give rise not to generation but to alteration; whence it followed that to become would be nothing but to be altered ... hence we must say that prime matter was created neither wholly without form, nor under one common form, but under distinct forms').
st_cite(materia_per_formam_cognoscitur, 'dicitur terra inanis et vacua, vel invisibilis et incomposita, quia materia per formam cognoscitur (unde in se considerata dicitur invisibilis vel inanis), et eius potentia per formam repletur', 'the earth is said to be void and empty, or invisible and shapeless, because matter is known by means of form; hence, considered in itself, it is called invisible or void, and its potentiality is completed by form').
st_cite(deus_producit_ens_actu_ex_nihilo, 'sed Deus producit ens actu ex nihilo', 'but God produces being in act out of nothing').
st_cite(statim_potest_producere_rem_perfectam, 'et ideo statim potest producere rem perfectam, secundum magnitudinem suae virtutis', 'and can, therefore, produce a perfect thing in an instant, according to the greatness of His power').
st_cite(materia_secundum_id_quod_est_ens_in_potentia, 'materia autem secundum id quod est, est ens in potentia', 'whereas matter, as such, is essentially being in potentiality').
st_cite(magis_repugnat_esse_in_actu_materiae_sine_forma, 'accidens, cum sit forma, est actus quidam ... unde magis repugnat esse in actu materiae sine forma, quam accidenti sine subiecto', 'accident, inasmuch as it is a form, is a kind of act ... hence it is more repugnant that matter should be in act without form, than for accident to be without subject').

%   ================================================================
%   a.2  Utrum sit una materia informis omnium corporalium.

conclusio(st(i, 66, 2), prop(e, heavenly_body, having_the_same_matter_as_the_elements)).
conclusio(st(i, 66, 2), prop(e, heavenly_body, wholly_form_and_act)).

ratio(st(i, 66, 2), obj(1),
      [ duo_reperio_quae_fecisti - prop(a, materia_informis, one_matter_of_all_corporeal_things),
        ergo_una_est_materia_omnium_corporalium - if(prop(a, materia_informis, one_matter_of_all_corporeal_things), prop(a, heavenly_body, having_the_same_matter_as_the_elements)) ],
      prop(a, heavenly_body, having_the_same_matter_as_the_elements)).
ratio(st(i, 66, 2), obj(2),
      [ quae_sunt_unum_genere_sunt_unum_materia - prop(a, one_in_genus_with_the_elements, having_the_same_matter_as_the_elements),
        omnia_corporalia_conveniunt_in_genere_corporis - prop(a, heavenly_body, one_in_genus_with_the_elements) ],
      prop(a, heavenly_body, having_the_same_matter_as_the_elements)).
ratio(st(i, 66, 2), obj(3),
      [ unus_actus_in_una_potentia - prop(a, having_the_same_form_of_corporeity_as_the_elements, having_the_same_matter_as_the_elements),
        omnium_corporum_una_forma_corporeitas - prop(a, heavenly_body, having_the_same_form_of_corporeity_as_the_elements) ],
      prop(a, heavenly_body, having_the_same_matter_as_the_elements)).
ratio(st(i, 66, 2), obj(4),
      [ materia_in_se_solum_in_potentia - prop(a, matter_considered_in_itself, only_in_potency),
        ergo_materia_in_se_una_omnium_corporalium - if(prop(a, matter_considered_in_itself, only_in_potency), prop(a, heavenly_body, having_the_same_matter_as_the_elements)) ],
      prop(a, heavenly_body, having_the_same_matter_as_the_elements)).
ratio(st(i, 66, 2), sed_contra,
      [ quaecumque_conveniunt_in_materia_agunt_ad_invicem - prop(a, having_the_same_matter_as_the_elements, acting_and_acted_upon_mutually_with_the_elements),
        corpora_caelestia_et_inferiora_non_sic - prop(e, heavenly_body, acting_and_acted_upon_mutually_with_the_elements) ],
      prop(e, heavenly_body, having_the_same_matter_as_the_elements)).
%   Matter, by what it is, is in potency to the form of all the things
%   whose common matter it is; so under the form of an incorruptible
%   body it would still be in potency to a corruptible form, and so be
%   under form and privation, which is the disposition of a corruptible
%   body; but the heavenly body is by its nature incorruptible.
ratio(st(i, 66, 2), respondeo(1),
      [ materia_in_potentia_ad_formam_omnium - prop(a, having_the_same_matter_as_the_elements, having_matter_in_potency_to_the_form_of_a_corruptible_body),
        simul_sub_forma_et_privatione - prop(a, having_matter_in_potency_to_the_form_of_a_corruptible_body, corruptible_by_nature),
        corpus_caeleste_incorruptibile - prop(e, heavenly_body, corruptible_by_nature) ],
      prop(e, heavenly_body, having_the_same_matter_as_the_elements)).
%   Against Averroes, who made the heavenly body itself the matter of
%   the heaven, with a separate substance as its form: what has no form
%   is wholly form and act, and all such is understood in act; but the
%   heavenly body is sensible.
ratio(st(i, 66, 2), respondeo(2),
      [ omne_tale_est_intellectum_in_actu - prop(a, wholly_form_and_act, understood_in_act),
        corpus_caeleste_sensibile - prop(e, heavenly_body, understood_in_act) ],
      prop(e, heavenly_body, wholly_form_and_act)).
%   Ad 3: the form of corporeity is no other than the forms by which
%   bodies are distinguished.
ratio(st(i, 66, 2), ad(3),
      [ forma_corporeitatis_non_alia_a_formis_distinguentibus - prop(a, having_the_same_form_of_corporeity_as_the_elements, having_the_same_specific_form_as_the_elements),
        corpus_caeleste_habet_aliam_naturam - prop(e, heavenly_body, having_the_same_specific_form_as_the_elements) ],
      prop(e, heavenly_body, having_the_same_form_of_corporeity_as_the_elements)).
%   Ad 4: potency is said in relation to act, so a being in potency is
%   diverse by being ordered to a diverse act; the matter of the heavenly
%   body is not in potency to the form of an element.
ratio(st(i, 66, 2), ad(4),
      [ ens_in_potentia_diversum_ex_ordine_ad_actum - prop(a, having_the_same_matter_as_the_elements, having_matter_in_potency_to_the_form_of_an_element),
        materia_caelestis_non_in_potentia_ad_formam_elementi - prop(e, heavenly_body, having_matter_in_potency_to_the_form_of_an_element) ],
      prop(e, heavenly_body, having_the_same_matter_as_the_elements)).

%   Ad 1: Augustine follows Plato, who does not posit a fifth essence;
%   or formless matter is one with the unity of order, as all bodies are
%   one in the order of corporeal creation.
solutio(st(i, 66, 2), 1, distinguo(duo_reperio_quae_fecisti, sensus(unitate_ordinis), sensus(unitate_materiae))).
%   Ad 2: logically there is one genus of all bodies, by the one notion
%   of corporeity; physically, corruptible and incorruptible things are
%   not in the same genus.
solutio(st(i, 66, 2), 2, distinguo(omnia_corporalia_conveniunt_in_genere_corporis, sensus(secundum_logicam_considerationem), sensus(si_genus_consideretur_physice))).
solutio(st(i, 66, 2), 3, nego(omnium_corporum_una_forma_corporeitas)).
solutio(st(i, 66, 2), 4, nego(ergo_materia_in_se_una_omnium_corporalium)).

st_cite(duo_reperio_quae_fecisti, 'dicit enim Augustinus, XII Confess., duo reperio quae fecisti, unum quod erat formatum, alterum quod erat informe; et hoc dicit esse terram invisibilem et incompositam, per quam dicit significari materiam rerum corporalium', 'for Augustine says (Confess. xii, 12): I find two things Thou hast made, one formed, the other formless; and he says that the latter was the earth invisible and shapeless, whereby, he says, the matter of all corporeal things is designated').
st_cite(ergo_una_est_materia_omnium_corporalium, '(implicitum:) si una est materia informis omnium corporalium, eadem est materia corporum caelestium et elementorum', '(implicitum:) if the formless matter of all corporeal things is one, the heavenly bodies and the elements have the same matter').
st_cite(quae_sunt_unum_genere_sunt_unum_materia, 'philosophus dicit, in V Metaphys., quod illa quae sunt unum in genere, sunt unum in materia', 'the Philosopher says (Metaph. v): Things that are one in genus are one in matter').
st_cite(omnia_corporalia_conveniunt_in_genere_corporis, 'sed omnia corporalia conveniunt in genere corporis', 'but all corporeal things are in the same genus of body').
st_cite(unus_actus_in_una_potentia, 'diversus actus fit in diversa potentia, et unus in una', 'different acts befit different potentialities, and the same act befits the same potentiality').
st_cite(omnium_corporum_una_forma_corporeitas, 'sed omnium corporum est una forma, scilicet corporeitas', 'but all bodies have the same form, corporeity').
st_cite(materia_in_se_solum_in_potentia, 'materia in se considerata, est solum in potentia', 'matter, considered in itself, is only in potentiality').
st_cite(ergo_materia_in_se_una_omnium_corporalium, 'sed distinctio est per formas', 'but distinction is due to form').
st_cite(quaecumque_conveniunt_in_materia_agunt_ad_invicem, 'quaecumque conveniunt in materia, sunt transmutabilia ad invicem, et agunt et patiuntur ab invicem, ut dicitur in I de Gen.', 'things of which the matter is the same are mutually interchangeable and mutually active or passive, as is said (De Gener. i)').
st_cite(corpora_caelestia_et_inferiora_non_sic, 'sed corpora caelestia et inferiora non sic se habent ad invicem', 'but heavenly and earthly bodies do not act upon each other mutually').
st_cite(materia_in_potentia_ad_formam_omnium, 'materia enim, secundum id quod est, est in potentia ad formam. Oportet ergo quod materia, secundum se considerata, sit in potentia ad formam omnium illorum quorum est materia communis ... sic ergo materia, secundum quod est sub forma incorruptibilis corporis, erit adhuc in potentia ad formam corruptibilis corporis', 'for matter, by what it is, is in potency to form; matter, considered in itself, must then be in potency to the form of all those things of which it is the common matter ... so matter, as it is under the form of an incorruptible body, will still be in potency to the form of a corruptible body').
st_cite(simul_sub_forma_et_privatione, 'et cum non habeat eam in actu, erit simul sub forma et privatione, quia carentia formae in eo quod est in potentia ad formam, est privatio. Haec autem dispositio est corruptibilis corporis', 'and since it has not that form in act, it will be at once under form and privation, for the lack of a form in what is in potency to it is privation; and this is the disposition of a corruptible body').
st_cite(corpus_caeleste_incorruptibile, 'sequitur quod secundum suam naturam corpus caeleste sit incorruptibile, elementa vero sunt corruptibilia', 'it follows that by its nature the heavenly body is incorruptible, while the elements are corruptible').
st_cite(omne_tale_est_intellectum_in_actu, 'si corpus caeleste non est habens formam, quod est componi ex forma et subiecto formae, sequitur quod sit totum forma et actus. Omne autem tale est intellectum in actu', 'if the heavenly body is not such as to have a form, that is, to be composed of form and the subject of form, it follows that it is wholly form and act; but every such thing is understood in act').
st_cite(corpus_caeleste_sensibile, 'quod de corpore caelesti dici non potest, cum sit sensibile', 'which cannot be said of the heavenly body, since it is sensible').
st_cite(forma_corporeitatis_non_alia_a_formis_distinguentibus, 'forma corporeitatis non est una in omnibus corporibus, cum non sit alia a formis quibus corpora distinguuntur', 'the form of corporeity is not one and the same in all bodies, being no other than the various forms by which bodies are distinguished').
st_cite(corpus_caeleste_habet_aliam_naturam, 'cum enim corpus caeleste habeat naturalem motum diversum a naturali motu elementorum, sequitur quod eius natura sit alia a natura quatuor elementorum', 'for since the heavenly body has a natural movement other than the natural movement of the elements, it follows that its nature is other than that of the four elements').
st_cite(ens_in_potentia_diversum_ex_ordine_ad_actum, 'cum potentia dicatur ad actum, ens in potentia est diversum ex hoc ipso quod ordinatur ad diversum actum; sicut visus ad colorem, et auditus ad sonum', 'as potentiality is directed towards act, potential beings are differentiated by their different acts, as sight is by color, hearing by sound').
st_cite(materia_caelestis_non_in_potentia_ad_formam_elementi, 'unde ex hoc ipso materia caelestis corporis est alia a materia elementi, quia non est in potentia ad formam elementi', 'therefore for this reason the matter of the celestial bodies is different from that of the elemental, because the matter of the celestial is not in potentiality to an elemental form').

%   ================================================================
%   a.3  Utrum caelum Empyreum sit concreatum materiae informi.

conclusio(st(i, 66, 3), prop(a, caelum_empyreum, created_together_with_formless_matter)).

ratio(st(i, 66, 3), obj(1),
      [ omne_corpus_sensibile_mobile - prop(a, a_sensible_body, movable),
        caelum_empyreum_non_mobile - prop(e, caelum_empyreum, movable),
        caelum_empyreum_si_est_aliquid_corpus_sensibile - if(prop(e, caelum_empyreum, a_sensible_body), prop(e, caelum_empyreum, created_together_with_formless_matter)) ],
      prop(e, caelum_empyreum, created_together_with_formless_matter)).
ratio(st(i, 66, 3), obj(2),
      [ nullum_corpus_movet_nisi_motum - prop(a, having_influence_on_the_lower_bodies, moved),
        caelum_empyreum_ponitur_immobile - prop(e, caelum_empyreum, moved),
        inferiora_corpora_per_superiora_reguntur - if(prop(e, caelum_empyreum, having_influence_on_the_lower_bodies), prop(e, caelum_empyreum, created_together_with_formless_matter)) ],
      prop(e, caelum_empyreum, created_together_with_formless_matter)).
ratio(st(i, 66, 3), obj(3),
      [ contemplatio_mentem_supra_corporalia_elevat - prop(e, a_bodily_place, assigned_to_contemplation),
        si_dicatur_locus_contemplationis - if(prop(e, a_bodily_place, assigned_to_contemplation), prop(e, caelum_empyreum, created_together_with_formless_matter)) ],
      prop(e, caelum_empyreum, created_together_with_formless_matter)).
ratio(st(i, 66, 3), obj(4),
      [ oportet_quod_sit_totum_lucidum - if(prop(a, caelum_empyreum, created_together_with_formless_matter), prop(a, caelum_empyreum, wholly_luminous)),
        sic_continue_aer_illuminaretur - if(prop(a, caelum_empyreum, wholly_luminous), prop(a, caelum_empyreum, shining_so_as_to_light_the_air_always)),
        nec_unquam_nox_esset - prop(e, caelum_empyreum, shining_so_as_to_light_the_air_always) ],
      prop(e, caelum_empyreum, created_together_with_formless_matter)).
ratio(st(i, 66, 3), sed_contra,
      [ strabus_caelum_empyreum - prop(a, caelum_empyreum, the_heaven_god_created_in_the_beginning),
        in_principio_creavit_deus_caelum - prop(a, the_heaven_god_created_in_the_beginning, created_together_with_formless_matter) ],
      prop(a, caelum_empyreum, created_together_with_formless_matter)).
%   The reasons of Strabus, Bede and Basil are not very cogent; a more
%   fitting one is taken from glory: spiritual glory began from the
%   beginning in the beatitude of the angels, so it was fitting that
%   bodily glory should also begin from the beginning in some body, free
%   from corruption and change and wholly luminous.
ratio(st(i, 66, 3), respondeo,
      [ conveniens_fuit_corporalem_gloriam_inchoari - prop(a, caelum_empyreum, the_body_in_which_bodily_glory_began_from_the_beginning),
        a_principio_absque_servitute_corruptionis - prop(a, the_body_in_which_bodily_glory_began_from_the_beginning, created_together_with_formless_matter) ],
      prop(a, caelum_empyreum, created_together_with_formless_matter)).
%   Ad 4: either its light is not condensed so as to send out rays, like
%   the sun's, but more subtle; or it has the brightness of glory, which
%   is not like natural brightness.
ratio(st(i, 66, 3), ad(4),
      [ lucem_non_condensatam_ut_radios_emittat - prop(e, caelum_empyreum, shining_so_as_to_light_the_air_always) ],
      prop(e, caelum_empyreum, shining_so_as_to_light_the_air_always)).

%   Ad 1: sensible bodies are movable in the present state of the world,
%   by whose movement the elect are multiplied; in the final
%   consummation of glory movement will cease, and such was the empyrean
%   from the beginning.
solutio(st(i, 66, 3), 1, distinguo(omne_corpus_sensibile_mobile, sensus(secundum_statum_mundi), sensus(in_ultima_consummatione_gloriae))).
%   Ad 2: "more probable": as the highest angels, who assist, influence
%   those who are sent though they are not sent, so the empyrean
%   influences the moved bodies though it is not moved, not by something
%   that comes and goes by movement, but by something fixed and stable.
solutio(st(i, 66, 3), 2, distinguo(nullum_corpus_movet_nisi_motum, sensus(influendo_aliquid_transiens_per_motum), sensus(influendo_aliquid_fixum_et_stabile))).
%   Ad 3: a bodily place is assigned to contemplation not of necessity
%   but of congruity, that the brightness without may answer to that
%   within.
solutio(st(i, 66, 3), 3, distinguo(contemplatio_mentem_supra_corporalia_elevat, sensus(propter_necessitatem), sensus(propter_congruitatem))).
%   St Thomas grants that the empyrean is wholly luminous ("totaliter
%   lucidum", in the respondeo) and denies that it would then light the
%   air constantly.
solutio(st(i, 66, 3), 4, nego(sic_continue_aer_illuminaretur)).

st_cite(omne_corpus_sensibile_mobile, 'caelum enim Empyreum, si est aliquid, oportet quod sit corpus sensibile. Omne autem corpus sensibile est mobile', 'for the empyrean, if it is anything at all, must be a sensible body; but all sensible bodies are movable').
st_cite(caelum_empyreum_non_mobile, 'caelum autem Empyreum non est mobile, quia motus eius deprehenderetur per motum alicuius corporis apparentis; quod minime apparet', 'and the empyrean heaven is not movable, for if it were so, its movement would be ascertained by the movement of some visible body, which is not the case').
st_cite(caelum_empyreum_si_est_aliquid_corpus_sensibile, '(implicitum:) si caelum Empyreum non est corpus sensibile, non est aliquid materiae informi concreatum', '(implicitum:) if the empyrean heaven is not a sensible body, it is not something created together with formless matter').
st_cite(nullum_corpus_movet_nisi_motum, 'sed hoc non videtur, praesertim si ponatur immobile, cum nullum corpus moveat nisi motum', 'but this does not seem to be the case, especially as it is presumed to be without movement; for one body cannot move another unless itself also be moved').
st_cite(caelum_empyreum_ponitur_immobile, '(implicitum:) caelum Empyreum ponitur immobile', '(implicitum:) the empyrean heaven is presumed to be without movement').
st_cite(inferiora_corpora_per_superiora_reguntur, 'Augustinus dicit, in III de Trin., quod inferiora corpora per superiora quodam ordine reguntur. Si ergo caelum Empyreum est quoddam supremum corpus, oportet quod habeat aliquam influentiam in haec inferiora corpora', 'Augustine says (De Trin. iii, 4) that the lower bodies are governed by the higher in a certain order; if, therefore, the empyrean heaven is the highest of bodies, it must necessarily exercise some influence on bodies below it').
st_cite(contemplatio_mentem_supra_corporalia_elevat, 'Augustinus dicit, in IV de Trin., quod nos, secundum quod mente aliquid aeternum capimus, non in hoc mundo sumus; ex quo patet quod contemplatio mentem supra corporalia elevat. Non ergo contemplationi locus corporeus deputatur', 'Augustine says (De Trin. iv, 20): In so far as we mentally apprehend eternal things, so far are we not of this world; from which it is clear that contemplation lifts the mind above the things of this world; corporeal place, therefore, cannot be the seat of contemplation').
st_cite(si_dicatur_locus_contemplationis, 'si dicatur quod caelum Empyreum est locus contemplationis, non ordinatum ad naturales effectus', 'if it is held that the empyrean heaven is the place of contemplation, and not ordained to natural effects').
st_cite(oportet_quod_sit_totum_lucidum, 'inter corpora caelestia invenitur aliquod corpus partim diaphanum et partim lucidum, scilicet caelum sidereum. Invenitur etiam aliquod caelum totum diaphanum ... si ergo est aliud superius caelum, oportet quod sit totum lucidum', 'among the heavenly bodies exists a body, partly transparent and partly luminous, which we call the sidereal heaven; there exists also a heaven wholly transparent ... if, then, there exists a still higher heaven, it must be wholly luminous').
st_cite(sic_continue_aer_illuminaretur, 'quia sic continue aer illuminaretur', 'for then the air would be constantly illuminated').
st_cite(nec_unquam_nox_esset, 'sed hoc esse non potest ... nec unquam nox esset', 'but this cannot be ... and there would be no night').
st_cite(strabus_caelum_empyreum, 'Strabus dicit, quod cum dicitur, in principio creavit Deus caelum et terram, caelum dicit non visibile firmamentum, sed Empyreum, idest igneum', 'Strabus says that in the passage, In the beginning God created heaven and earth, heaven denotes not the visible firmament, but the empyrean or fiery heaven').
st_cite(in_principio_creavit_deus_caelum, '(implicitum:) caelum quod in principio creavit Deus, concreatum est materiae informi, quae per terram significatur', '(implicitum:) the heaven God created in the beginning was created together with formless matter, which is signified by the earth').
st_cite(conveniens_fuit_corporalem_gloriam_inchoari, 'inchoata est autem spiritualis gloria ab ipso mundi principio in beatitudine Angelorum ... unde conveniens fuit ut etiam a principio corporalis gloria inchoaretur in aliquo corpore ... et ideo illud caelum dicitur Empyreum, idest igneum, non ab ardore, sed a splendore', 'now spiritual glory began from the very beginning of the world in the beatitude of the angels ... hence it was fitting that bodily glory also should begin from the beginning in some body ... and so that heaven is called empyrean, that is, fiery, not from its heat, but from its brightness').
st_cite(a_principio_absque_servitute_corruptionis, 'quod etiam a principio fuerit absque servitute corruptionis et mutabilitatis, et totaliter lucidum', 'which also from the beginning was free from the servitude of corruption and change, and wholly luminous').
st_cite(lucem_non_condensatam_ut_radios_emittat, 'potest aliter dici quod habet lucem caelum Empyreum non condensatam, ut radios emittat, sicut corpus solis, sed magis subtilem. Vel habet claritatem gloriae, quae non est conformis cum claritate naturali', 'it may be said otherwise that the empyrean heaven has light not condensed so as to send out rays, like the body of the sun, but more subtle; or it has the brightness of glory, which is not like natural brightness').

%   ================================================================
%   a.4  Utrum tempus sit concreatum materiae informi.

%   On the opinion of the holy writers who hold that formlessness
%   preceded formation in duration, on which the common count of four
%   first-created things (the angelic nature, the empyrean heaven,
%   formless corporeal matter, and time) proceeds.  On Augustine's,
%   time cannot be counted with them, for they precede it by nature.
conclusio(st(i, 66, 4), prop(a, tempus, created_together_with_formless_matter)).

ratio(st(i, 66, 4), obj(1),
      [ duo_reperio_carentia_temporibus - prop(a, materia_informis, created_before_time),
        ergo_tempus_non_concreatum - if(prop(a, materia_informis, created_before_time), prop(e, tempus, created_together_with_formless_matter)) ],
      prop(e, tempus, created_together_with_formless_matter)).
ratio(st(i, 66, 4), obj(2),
      [ ergo_a_principio_divisum_per_diem_et_noctem - if(prop(a, tempus, created_together_with_formless_matter), prop(a, tempus, divided_by_day_and_night_from_the_beginning)),
        a_principio_nec_nox_nec_dies - prop(e, tempus, divided_by_day_and_night_from_the_beginning) ],
      prop(e, tempus, created_together_with_formless_matter)).
ratio(st(i, 66, 4), obj(3),
      [ tempus_est_numerus_motus_firmamenti - prop(a, tempus, the_measure_of_the_movement_of_the_firmament),
        firmamentum_factum_secundo_die - prop(e, the_measure_of_the_movement_of_the_firmament, created_together_with_formless_matter) ],
      prop(e, tempus, created_together_with_formless_matter)).
ratio(st(i, 66, 4), obj(4),
      [ magis_numerari_deberet_motus - if(prop(a, tempus, created_together_with_formless_matter), prop(a, motus, counted_among_the_first_created_things)),
        motus_non_numeratur_inter_primo_creata - prop(e, motus, counted_among_the_first_created_things) ],
      prop(e, tempus, created_together_with_formless_matter)).
ratio(st(i, 66, 4), obj(5),
      [ non_magis_tempus_quam_locus - if(prop(a, tempus, created_together_with_formless_matter), prop(a, locus, counted_among_the_first_created_things)),
        locus_non_numeratur_inter_primo_creata - prop(e, locus, counted_among_the_first_created_things) ],
      prop(e, tempus, created_together_with_formless_matter)).
ratio(st(i, 66, 4), sed_contra,
      [ creatura_creata_in_principio_temporis - prop(a, materia_informis, created_at_the_beginning_of_time),
        ergo_tempus_concreatum - if(prop(a, materia_informis, created_at_the_beginning_of_time), prop(a, tempus, created_together_with_formless_matter)) ],
      prop(a, tempus, created_together_with_formless_matter)).
%   On the others' opinion, formlessness preceded formation in duration,
%   and for that duration some time must be posited, or no measure of
%   the duration could be had.
ratio(st(i, 66, 4), respondeo,
      [ pro_illa_duratione_tempus - prop(a, tempus, the_measure_of_the_duration_of_formless_matter),
        mensura_durationis_concreata - prop(a, the_measure_of_the_duration_of_formless_matter, created_together_with_formless_matter) ],
      prop(a, tempus, created_together_with_formless_matter)).
%   Ad 2: as matter, on the others' opinion, was in a way formless and
%   afterwards formed, so time was in a way formless, and afterwards
%   formed and distinguished by day and night.
ratio(st(i, 66, 4), ad(2),
      [ tempus_quodammodo_informe - prop(a, tempus, formless_in_a_way_and_afterwards_formed_and_distinguished),
        postmodum_formatum_et_distinctum - prop(e, formless_in_a_way_and_afterwards_formed_and_distinguished, divided_by_day_and_night_from_the_beginning) ],
      prop(e, tempus, divided_by_day_and_night_from_the_beginning)).
%   Ad 4: among the first created are counted the things that have a
%   general relation to things: time, as a common measure, not movement,
%   which is related only to its movable subject.
ratio(st(i, 66, 4), ad(4),
      [ computantur_habentia_generalem_habitudinem - prop(a, counted_among_the_first_created_things, having_a_general_relation_to_things),
        motus_comparatur_solum_ad_subiectum_mobile - prop(e, motus, having_a_general_relation_to_things) ],
      prop(e, motus, counted_among_the_first_created_things)).
%   Ad 5: place is understood in the empyrean heaven, which contains all;
%   and since place is of permanent things, it was concreated whole at
%   once; time, not being permanent, was concreated in its beginning.
ratio(st(i, 66, 4), ad(5),
      [ locus_intelligitur_in_caelo_empyreo - prop(a, locus, understood_in_the_empyrean_heaven_containing_all),
        caelum_empyreum_inter_primo_creata - prop(a, understood_in_the_empyrean_heaven_containing_all, counted_among_the_first_created_things) ],
      prop(a, locus, counted_among_the_first_created_things)).

%   Ad 1: Augustine says this because the angelic nature and formless
%   matter precede time by origin or nature.
solutio(st(i, 66, 4), 1, distinguo(duo_reperio_carentia_temporibus, sensus(origine_seu_natura), sensus(duratione))).
solutio(st(i, 66, 4), 2, nego(ergo_a_principio_divisum_per_diem_et_noctem)).
%   Ad 3: it is accidental to time to be the measure of the firmament's
%   movement, in so far as that is the first movement; if another was
%   first, time measured it, at least the succession of concepts and
%   affections in the angelic mind.
solutio(st(i, 66, 4), 3, distinguo(tempus_est_numerus_motus_firmamenti, sensus(inquantum_hic_motus_est_primus_motuum), sensus(per_se))).
solutio(st(i, 66, 4), 4, nego(magis_numerari_deberet_motus)).
solutio(st(i, 66, 4), 5, nego(locus_non_numeratur_inter_primo_creata)).

st_cite(duo_reperio_carentia_temporibus, 'dicit enim Augustinus, XII Confess., ad Deum loquens, duo reperio quae fecisti carentia temporibus, scilicet materiam primam corporalem, et naturam angelicam', 'for Augustine says (Confess. xii, 12): I find two things that Thou didst create before time was, the primary corporeal matter, and the angelic nature').
st_cite(ergo_tempus_non_concreatum, '(implicitum:) quod caret temporibus, non habet tempus sibi concreatum', '(implicitum:) what was created before time was has not time created with it').
st_cite(ergo_a_principio_divisum_per_diem_et_noctem, 'tempus dividitur per diem et noctem', 'time is divided by day and night').
st_cite(a_principio_nec_nox_nec_dies, 'sed a principio nec nox nec dies erat, sed postmodum, cum divisit Deus lucem a tenebris', 'but in the beginning there was neither day nor night, for these began when God divided the light from the darkness').
st_cite(tempus_est_numerus_motus_firmamenti, 'tempus est numerus motus firmamenti', 'time is the measure of the firmament\'s movement').
st_cite(firmamentum_factum_secundo_die, 'quod legitur factum secundo die', 'and the firmament is said to have been made on the second day').
st_cite(magis_numerari_deberet_motus, 'motus est prior tempore. Magis igitur deberet numerari inter primo creata motus, quam tempus', 'movement precedes time, and therefore should be reckoned among the first things created, rather than time').
st_cite(motus_non_numeratur_inter_primo_creata, '(implicitum:) motus non numeratur inter primo creata', '(implicitum:) movement is not reckoned among the first things created').
st_cite(non_magis_tempus_quam_locus, 'sicut tempus est mensura extrinseca, ita et locus. Non ergo magis debet computari inter primo creata tempus, quam locus', 'as time is the extrinsic measure of created things, so is place; place, then, as truly as time, must be reckoned among the things first created').
st_cite(locus_non_numeratur_inter_primo_creata, '(implicitum:) locus non computatur inter primo creata', '(implicitum:) place is not reckoned among the things first created').
st_cite(creatura_creata_in_principio_temporis, 'Augustinus dicit, super Gen. ad Litt., quod spiritualis et corporalis creatura est creata in principio temporis', 'Augustine says (Gen. ad lit. i, 3): Both spiritual and corporeal creatures were created at the beginning of time').
st_cite(ergo_tempus_concreatum, '(implicitum:) si creatura corporalis creata est in principio temporis, tempus ei concreatum est', '(implicitum:) if corporeal creatures were created at the beginning of time, time was created with them').
st_cite(pro_illa_duratione_tempus, 'secundum opinionem aliorum sanctorum, ponentium quod informitas materiae duratione praecessit formationem, et tunc pro illa duratione necesse est ponere tempus aliquod; aliter enim mensura durationis accipi non posset', 'on the opinion of the other holy writers, who hold that the formlessness of matter preceded its formation in duration; and then for that duration some time must be posited, for otherwise no measure of the duration could be had').
st_cite(mensura_durationis_concreata, 'communiter dicitur quatuor esse primo creata, scilicet naturam angelicam, caelum Empyreum, materiam corporalem informem, et tempus', 'it is commonly said that four things were created first, namely the angelic nature, the empyrean heaven, formless corporeal matter, and time').
st_cite(tempus_quodammodo_informe, 'sicut, secundum alios sanctos, materia erat quodammodo informis, et postea fuit formata; ita tempus quodammodo fuit informe', 'as in the opinion of some holy writers matter was in some measure formless before it received its full form, so time was in a manner formless').
st_cite(postmodum_formatum_et_distinctum, 'et postmodum formatum, et distinctum per diem et noctem', 'before it was fully formed and distinguished into day and night').
st_cite(computantur_habentia_generalem_habitudinem, 'inter primo creata computantur ea quae habent generalem habitudinem ad res. Et ideo computari debuit tempus, quod habet rationem communis mensurae', 'among the first created things are to be reckoned those which have a general relationship to things; and, therefore, among these time must be included, as having the nature of a common measure').
st_cite(motus_comparatur_solum_ad_subiectum_mobile, 'non autem motus, qui comparatur solum ad subiectum mobile', 'but not movement, which is related only to the movable subject').
st_cite(locus_intelligitur_in_caelo_empyreo, 'locus intelligitur in caelo Empyreo omnia continente. Et quia locus est de permanentibus, concreatus est totus simul', 'place is implied as existing in the empyrean heaven, this being the boundary of the universe; and since place has reference to things permanent, it was created at once in its totality').
st_cite(caelum_empyreum_inter_primo_creata, 'quatuor esse primo creata, scilicet naturam angelicam, caelum Empyreum, materiam corporalem informem, et tempus', 'four things were created first, namely the angelic nature, the empyrean heaven, formless corporeal matter, and time').
