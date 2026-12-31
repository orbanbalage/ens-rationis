/*  summa/prima_pars/q085.pl -- I q.85, the mode and order of
    understanding.

    De modo et ordine intelligendi: our intellect understands material
    things by abstracting from the phantasms (a.1); the intelligible
    species is that by which it understands, not what it understands
    first (a.2); the more universal is known first (a.3); it does not
    understand many things at once as many (a.4); it understands by
    composing and dividing (a.5); it is not false about its proper
    object, the quiddity (a.6); one man can understand the same thing
    better than another (a.7); and the altogether indivisible is known
    after the divisible (a.8).  Texts are in summa/data/prima_pars/q085.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum intellectus noster intelligat res corporeas et
%   materiales per abstractionem a phantasmatibus.

conclusio(st(i, 85, 1), prop(a, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).

ratio(st(i, 85, 1), obj(1),
      [ formae_rerum_materialium_non_sunt_abstractae - prop(a, understanding_material_things_by_abstracting_from_the_phantasms, understanding_a_thing_otherwise_than_it_is),
        quicumque_intellectus_intelligit_rem_aliter_quam_sit_est_falsus - prop(a, understanding_a_thing_otherwise_than_it_is, false_in_understanding),
        intellectus_noster_non_est_falsus_in_intelligendo_materialia - prop(e, intellectus_noster, false_in_understanding) ],
      prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
ratio(st(i, 85, 1), obj(2),
      [ nihil_intelligi_potest_sine_eo_quod_cadit_in_definitione_eius - if(prop(a, res_materiales, having_matter_in_their_definition), prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)),
        in_definitione_rerum_naturalium_cadit_materia - prop(a, res_materiales, having_matter_in_their_definition) ],
      prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
ratio(st(i, 85, 1), obj(3),
      [ phantasmata_ad_animam_sicut_colores_ad_visum - if(prop(e, visus, seeing_by_abstracting_species_from_colours), prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)),
        visio_non_fit_per_abstractionem_specierum_a_coloribus - prop(e, visus, seeing_by_abstracting_species_from_colours) ],
      prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
ratio(st(i, 85, 1), obj(4),
      [ abstrahere_non_pertinet_ad_intellectum_possibilem - if(prop(e, intellectus_agens, abstracting_the_intelligible_species_from_the_phantasms), prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)),
        intellectus_agens_non_abstrahit_sed_influit_sicut_lumen - prop(e, intellectus_agens, abstracting_the_intelligible_species_from_the_phantasms) ],
      prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
ratio(st(i, 85, 1), obj(5),
      [ intelligere_species_in_phantasmatibus_non_est_abstrahere - prop(e, understanding_the_species_in_the_phantasms, understanding_material_things_by_abstracting_from_the_phantasms),
        intellectus_intelligit_species_in_phantasmatibus - prop(a, intellectus_noster, understanding_the_species_in_the_phantasms) ],
      prop(e, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
ratio(st(i, 85, 1), sed_contra,
      [ sicut_res_sunt_separabiles_a_materia_sic_circa_intellectum - prop(a, intellectus_noster, understanding_things_in_proportion_as_they_are_separable_from_matter),
        materialia_intelliguntur_inquantum_a_materia_abstrahuntur - prop(a, understanding_things_in_proportion_as_they_are_separable_from_matter, understanding_material_things_by_abstracting_from_the_phantasms) ],
      prop(a, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
%   The human intellect holds a middle place: it is no organ's act, but
%   is a power of the soul that is the form of a body; so it knows a
%   form existing in individual matter, but not as in such matter; and
%   that is to abstract the form from the individual matter which the
%   phantasms represent.
ratio(st(i, 85, 1), respondeo,
      [ intellectus_humanus_cognoscit_formam_non_prout_est_in_tali_materia - prop(a, intellectus_noster, knowing_a_form_existing_in_individual_matter_but_not_as_in_such_matter),
        cognoscere_non_prout_est_in_tali_materia_est_abstrahere - prop(a, knowing_a_form_existing_in_individual_matter_but_not_as_in_such_matter, understanding_material_things_by_abstracting_from_the_phantasms) ],
      prop(a, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms)).
%   Ad 2: the intellect abstracts the species of a natural thing from
%   individual sensible matter, not from common sensible matter.
ratio(st(i, 85, 1), ad(2),
      [ intellectus_abstrahit_a_materia_individuali_non_a_communi - prop(a, intellectus_noster, abstracting_the_species_from_individual_not_from_common_sensible_matter) ],
      prop(a, intellectus_noster, abstracting_the_species_from_individual_not_from_common_sensible_matter)).
%   Ad 3: colours have the same mode of being as sight, and so can
%   impress their likeness on it; the phantasms have not the same mode
%   of being as the human intellect.
ratio(st(i, 85, 1), ad(3),
      [ quod_imprimit_habet_eundem_modum_existendi - prop(a, able_of_themselves_to_impress_on_the_possible_intellect, having_the_same_mode_of_existence_as_the_human_intellect),
        phantasmata_non_habent_eundem_modum_existendi_quem_intellectus - prop(e, phantasmata, having_the_same_mode_of_existence_as_the_human_intellect) ],
      prop(e, phantasmata, able_of_themselves_to_impress_on_the_possible_intellect)).
%   Ad 4: the active intellect both illumines the phantasms and abstracts
%   from them, inasmuch as by its power we consider the specific natures
%   without the individual conditions.
ratio(st(i, 85, 1), ad(4),
      [ per_virtutem_intellectus_agentis_accipimus_naturas_sine_conditionibus_individualibus - prop(a, intellectus_agens, enabling_us_to_consider_the_specific_natures_without_individual_conditions),
        abstrahit_inquantum_accipimus_naturas_sine_conditionibus_individualibus - prop(a, enabling_us_to_consider_the_specific_natures_without_individual_conditions, abstracting_the_intelligible_species_from_the_phantasms) ],
      prop(a, intellectus_agens, abstracting_the_intelligible_species_from_the_phantasms)).
%   Ad 5: the intellect both abstracts the species and understands them
%   in the phantasms.
ratio(st(i, 85, 1), ad(5),
      [ intellectus_et_tamen_intelligit_eas_in_phantasmatibus - prop(a, intellectus_noster, understanding_the_species_in_the_phantasms),
        intellectus_et_abstrahit_species_inquantum_considerat_naturas_in_universali - prop(a, intellectus_noster, understanding_material_things_by_abstracting_from_the_phantasms) ],
      prop(i, understanding_the_species_in_the_phantasms, understanding_material_things_by_abstracting_from_the_phantasms)).

%   Ad 1: "otherwise" is true of the thing understood (to understand it
%   to be otherwise than it is), not of the mode of the one who
%   understands, which may differ from the thing's mode of being.
solutio(st(i, 85, 1), 1, distinguo(quicumque_intellectus_intelligit_rem_aliter_quam_sit_est_falsus, sensus(si_ly_aliter_referatur_ad_rem_intellectam), sensus(si_ly_aliter_accipiatur_ex_parte_intelligentis))).
solutio(st(i, 85, 1), 2, nego(nihil_intelligi_potest_sine_eo_quod_cadit_in_definitione_eius)).
solutio(st(i, 85, 1), 3, nego(phantasmata_ad_animam_sicut_colores_ad_visum)).
solutio(st(i, 85, 1), 4, nego(intellectus_agens_non_abstrahit_sed_influit_sicut_lumen)).
solutio(st(i, 85, 1), 5, nego(intelligere_species_in_phantasmatibus_non_est_abstrahere)).

st_cite(formae_rerum_materialium_non_sunt_abstractae, 'formae autem rerum materialium non sunt abstractae a particularibus, quorum similitudines sunt phantasmata', 'now the forms of material things do not exist as abstracted from the particular things represented by the phantasms').
st_cite(quicumque_intellectus_intelligit_rem_aliter_quam_sit_est_falsus, 'quicumque enim intellectus intelligit rem aliter quam sit, est falsus', 'for the intellect is false if it understands an object otherwise than as it really is').
st_cite(intellectus_noster_non_est_falsus_in_intelligendo_materialia, '(implicitum:) non est autem falsitas in intellectu nostro cum intelligit res materiales', '(implicit:) but there is no error in our intellect when it understands material things').
st_cite(nihil_intelligi_potest_sine_eo_quod_cadit_in_definitione_eius, 'sed nihil potest intelligi sine eo quod cadit in definitione eius ... sed materia est individuationis principium', 'but nothing can be understood apart from that which enters into its definition ... now matter is the principle of individualization').
st_cite(in_definitione_rerum_naturalium_cadit_materia, 'res materiales sunt res naturales, in quarum definitione cadit materia', 'material things are those natural things which include matter in their definition').
st_cite(phantasmata_ad_animam_sicut_colores_ad_visum, 'in III de anima dicitur quod phantasmata se habent ad animam intellectivam sicut colores ad visum', 'the Philosopher says (De Anima iii, 7) that the phantasm is to the intellectual soul what color is to the sight').
st_cite(visio_non_fit_per_abstractionem_specierum_a_coloribus, 'sed visio non fit per abstractionem aliquarum specierum a coloribus, sed per hoc quod colores imprimunt in visum', 'but seeing is not caused by abstraction of species from color, but by color impressing itself on the sight').
st_cite(abstrahere_non_pertinet_ad_intellectum_possibilem, 'in intellectiva anima sunt duo, scilicet intellectus possibilis, et agens. Sed abstrahere a phantasmatibus species intelligibiles non pertinet ad intellectum possibilem, sed recipere species iam abstractas', 'there are two things in the intellectual soul, the passive intellect and the active intellect. But it does not belong to the passive intellect to abstract the intelligible species from the phantasm, but to receive them when abstracted').
st_cite(intellectus_agens_non_abstrahit_sed_influit_sicut_lumen, 'sed nec etiam videtur pertinere ad intellectum agentem, qui se habet ad phantasmata sicut lumen ad colores, quod non abstrahit aliquid a coloribus, sed magis eis influit', 'neither does it seem to be the function of the active intellect, which is related to the phantasm, as light is to color; since light does not abstract anything from color, but rather streams on to it').
st_cite(intelligere_species_in_phantasmatibus_non_est_abstrahere, '(implicitum:) intelligere species in phantasmatibus non est eas abstrahendo intelligere', '(implicit:) to understand the species in the phantasm is not to understand by abstraction').
st_cite(intellectus_intelligit_species_in_phantasmatibus, 'philosophus, in III de anima, dicit quod intellectus intelligit species in phantasmatibus', 'the Philosopher (De Anima iii, 7) says that "the intellect understands the species in the phantasm"').
st_cite(sicut_res_sunt_separabiles_a_materia_sic_circa_intellectum, 'dicitur in III de anima, quod sicut res sunt separabiles a materia, sic circa intellectum sunt', 'the Philosopher says (De Anima iii, 4) that "things are intelligible in proportion as they are separate from matter"').
st_cite(materialia_intelliguntur_inquantum_a_materia_abstrahuntur, '(implicitum:) quod intelligit res secundum quod sunt separabiles a materia, intelligit materialia inquantum a materia abstrahuntur, et a similitudinibus materialibus, quae sunt phantasmata', '(implicit:) what understands things in proportion as they are separate from matter understands material things according as they are abstracted from matter and from material images, namely, phantasms').
st_cite(intellectus_humanus_cognoscit_formam_non_prout_est_in_tali_materia, 'intellectus autem humanus medio modo se habet ... et ideo proprium eius est cognoscere formam in materia quidem corporali individualiter existentem, non tamen prout est in tali materia', 'but the human intellect holds a middle place ... and therefore it is proper to it to know a form existing individually in corporeal matter, but not as existing in this individual matter').
st_cite(cognoscere_non_prout_est_in_tali_materia_est_abstrahere, 'cognoscere vero id quod est in materia individuali, non prout est in tali materia, est abstrahere formam a materia individuali, quam repraesentant phantasmata', 'but to know what is in individual matter, not as existing in such matter, is to abstract the form from individual matter which is represented by the phantasms').
st_cite(intellectus_abstrahit_a_materia_individuali_non_a_communi, 'intellectus igitur abstrahit speciem rei naturalis a materia sensibili individuali, non autem a materia sensibili communi', 'the intellect therefore abstracts the species of a natural thing from the individual sensible matter, but not from the common sensible matter').
st_cite(quod_imprimit_habet_eundem_modum_existendi, 'colores habent eundem modum existendi prout sunt in materia corporali individuali, sicut et potentia visiva, et ideo possunt imprimere suam similitudinem in visum', 'colors, as being in individual corporeal matter, have the same mode of existence as the power of sight: therefore they can impress their own image on the eye').
st_cite(phantasmata_non_habent_eundem_modum_existendi_quem_intellectus, 'sed phantasmata, cum sint similitudines individuorum, et existant in organis corporeis, non habent eundem modum existendi quem habet intellectus humanus', 'but phantasms, since they are images of individuals, and exist in corporeal organs, have not the same mode of existence as the human intellect').
st_cite(per_virtutem_intellectus_agentis_accipimus_naturas_sine_conditionibus_individualibus, 'per virtutem intellectus agentis accipere possumus in nostra consideratione naturas specierum sine individualibus conditionibus', 'by the power of the active intellect we are able to disregard the conditions of individuality, and to take into our consideration the specific nature').
st_cite(abstrahit_inquantum_accipimus_naturas_sine_conditionibus_individualibus, 'abstrahit autem intellectus agens species intelligibiles a phantasmatibus, inquantum', 'furthermore, the active intellect abstracts the intelligible species from the phantasm, forasmuch as').
st_cite(intellectus_et_tamen_intelligit_eas_in_phantasmatibus, 'et tamen intelligit eas in phantasmatibus, quia non potest intelligere etiam ea quorum species abstrahit, nisi convertendo se ad phantasmata', 'and, nevertheless, understands these natures in the phantasms since it cannot understand even the things of which it abstracts the species, without turning to the phantasms').
st_cite(intellectus_et_abstrahit_species_inquantum_considerat_naturas_in_universali, 'intellectus noster et abstrahit species intelligibiles a phantasmatibus, inquantum considerat naturas rerum in universali', 'our intellect both abstracts the intelligible species from the phantasms, inasmuch as it considers the natures of things in universal').

%   ================================================================
%   a.2  Utrum species intelligibiles abstractae a phantasmatibus se
%   habeant ad intellectum nostrum ut id quod intelligitur.

conclusio(st(i, 85, 2), prop(e, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
conclusio(st(i, 85, 2), prop(a, species_intelligibiles_nostri_intellectus, that_by_which_the_intellect_understands)).

ratio(st(i, 85, 2), obj(1),
      [ intellectum_in_actu_est_in_intelligente - prop(a, what_alone_of_the_thing_understood_is_in_the_intellect, that_which_is_primarily_understood),
        nihil_de_re_intellecta_est_in_intellectu_nisi_species - prop(a, species_intelligibiles_nostri_intellectus, what_alone_of_the_thing_understood_is_in_the_intellect) ],
      prop(a, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
ratio(st(i, 85, 2), obj(2),
      [ intellectum_in_actu_oportet_in_aliquo_esse - if(prop(e, res_materiales, containing_what_is_actually_understood), prop(a, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)),
        in_re_materiali_nihil_potest_esse_intellectum_in_actu - prop(e, res_materiales, containing_what_is_actually_understood) ],
      prop(a, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
ratio(st(i, 85, 2), obj(3),
      [ voces_sunt_notae_passionum_animae - prop(a, species_intelligibiles_nostri_intellectus, what_words_signify),
        voces_significant_res_intellectas - prop(a, what_words_signify, that_which_is_primarily_understood) ],
      prop(a, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
ratio(st(i, 85, 2), sed_contra,
      [ species_intelligibilis_ad_intellectum_sicut_sensibilis_ad_sensum - if(prop(e, species_sensibiles, that_which_is_sensed), prop(e, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)),
        species_sensibilis_non_est_illud_quod_sentitur - prop(e, species_sensibiles, that_which_is_sensed) ],
      prop(e, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
%   First, the things we understand are those about which the sciences
%   are; so if we understood only the species, the sciences would not be
%   about things outside the soul.
ratio(st(i, 85, 2), respondeo(1),
      [ si_intelligeremus_solum_species_scientiae_non_essent_de_rebus_extra_animam - if(prop(a, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood), prop(e, scientiae, about_things_outside_the_soul)),
        scientiae_sunt_de_rebus_extra_animam - prop(a, scientiae, about_things_outside_the_soul) ],
      prop(e, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
%   Secondly, it would follow that whatever seems is true, and so that
%   contradictories are true at once.
ratio(st(i, 85, 2), respondeo(2),
      [ sequeretur_contradictorias_esse_simul_veras - if(prop(a, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood), prop(a, contradictoriae, true_at_once)),
        contradictoriae_non_sunt_simul_verae - prop(e, contradictoriae, true_at_once) ],
      prop(e, species_intelligibiles_nostri_intellectus, that_which_is_primarily_understood)).
%   The form by which an immanent action proceeds is a likeness of the
%   object; and the intelligible species is the likeness of the thing
%   understood.
ratio(st(i, 85, 2), respondeo(3),
      [ similitudo_rei_intellectae_quae_est_species_intelligibilis - prop(a, species_intelligibiles_nostri_intellectus, the_likeness_of_the_thing_understood),
        similitudo_est_forma_secundum_quam_intellectus_intelligit - prop(a, the_likeness_of_the_thing_understood, that_by_which_the_intellect_understands) ],
      prop(a, species_intelligibiles_nostri_intellectus, that_by_which_the_intellect_understands)).
%   Ad 3: words signify not the species but what the intellect forms for
%   itself to judge of external things.
ratio(st(i, 85, 2), ad(3),
      [ voces_significant_ea_quae_intellectus_sibi_format - prop(a, what_words_signify, formed_by_the_intellect_for_itself_to_judge_of_external_things),
        species_non_est_quod_intellectus_sibi_format - prop(e, species_intelligibiles_nostri_intellectus, formed_by_the_intellect_for_itself_to_judge_of_external_things) ],
      prop(e, species_intelligibiles_nostri_intellectus, what_words_signify)).

%   Ad 1: the thing understood is in the intellect by its likeness; so
%   the species is the likeness of what is understood, not what is
%   understood.
solutio(st(i, 85, 2), 1, distinguo(intellectum_in_actu_est_in_intelligente, sensus(per_modum_similitudinis_rei_intellectae), sensus(per_modum_ipsius_rei_intellectae))).
%   Ad 2: the nature which is understood is only in singulars; its being
%   understood, abstracted or universal is in the intellect.
solutio(st(i, 85, 2), 2, distinguo(in_re_materiali_nihil_potest_esse_intellectum_in_actu, sensus(quantum_ad_hoc_ipsum_quod_est_intelligi), sensus(quantum_ad_ipsam_naturam_cui_accidit_intelligi))).
solutio(st(i, 85, 2), 3, nego(voces_sunt_notae_passionum_animae)).

st_cite(intellectum_in_actu_est_in_intelligente, 'intellectum enim in actu est in intelligente, quia intellectum in actu est ipse intellectus in actu', 'for the understood in act is in the one who understands: since the understood in act is the intellect itself in act').
st_cite(nihil_de_re_intellecta_est_in_intellectu_nisi_species, 'sed nihil de re intellecta est in intellectu actu intelligente, nisi species intelligibilis abstracta', 'but nothing of what is understood is in the intellect actually understanding, save the abstracted intelligible species').
st_cite(intellectum_in_actu_oportet_in_aliquo_esse, 'intellectum in actu oportet in aliquo esse, alioquin nihil esset ... relinquitur ergo quod intellectum in actu sit in intellectu', 'what is actually understood must be in something; else it would be nothing ... therefore what is actually understood is in the intellect').
st_cite(in_re_materiali_nihil_potest_esse_intellectum_in_actu, 'sed non est in re quae est extra animam, quia, cum res extra animam sit materialis, nihil quod est in ea, potest esse intellectum in actu', 'but it is not in something outside the soul: for, since what is outside the soul is material, nothing therein can be actually understood').
st_cite(voces_sunt_notae_passionum_animae, 'philosophus dicit, in I Periherm., quod voces sunt notae earum quae sunt in anima passionum ... ipsae passiones animae, scilicet species intelligibiles', 'the Philosopher says (1 Peri Herm. i) that "words are signs of the passions in the soul" ... these passions of the soul, viz. the intelligible species').
st_cite(voces_significant_res_intellectas, 'sed voces significant res intellectas, id enim voce significamus quod intelligimus', 'but words signify the things understood, for we express by word what we understand').
st_cite(species_intelligibilis_ad_intellectum_sicut_sensibilis_ad_sensum, 'species intelligibilis se habet ad intellectum, sicut species sensibilis ad sensum', 'the intelligible species is to the intellect what the sensible image is to the sense').
st_cite(species_sensibilis_non_est_illud_quod_sentitur, 'sed species sensibilis non est illud quod sentitur, sed magis id quo sensus sentit', 'but the sensible image is not what is perceived, but rather that by which sense perceives').
st_cite(si_intelligeremus_solum_species_scientiae_non_essent_de_rebus_extra_animam, 'eadem sunt quae intelligimus, et de quibus sunt scientiae. Si igitur ea quae intelligimus essent solum species quae sunt in anima, sequeretur quod scientiae omnes non essent de rebus quae sunt extra animam', 'the things we understand are the objects of science; therefore if what we understand is merely the intelligible species in the soul, it would follow that every science would not be concerned with objects outside the soul').
st_cite(scientiae_sunt_de_rebus_extra_animam, '(implicitum:) scientiae sunt de rebus quae sunt extra animam', '(implicit:) the sciences are concerned with objects outside the soul').
st_cite(sequeretur_contradictorias_esse_simul_veras, 'secundo, quia sequeretur error antiquorum dicentium quod omne quod videtur est verum; et sic quod contradictoriae essent simul verae', 'secondly, it is untrue, because it would lead to the opinion of the ancients who maintained that "whatever seems, is true," and that consequently contradictories are true simultaneously').
st_cite(contradictoriae_non_sunt_simul_verae, '(implicitum:) contradictoriae non sunt simul verae', '(implicit:) contradictories are not true simultaneously').
st_cite(similitudo_rei_intellectae_quae_est_species_intelligibilis, 'similitudo rei intellectae, quae est species intelligibilis', 'the likeness of the thing understood, that is, the intelligible species').
st_cite(similitudo_est_forma_secundum_quam_intellectus_intelligit, 'forma secundum quam provenit actio manens in agente, est similitudo obiecti ... et similitudo rei intellectae ... est forma secundum quam intellectus intelligit', 'the form from which proceeds an action remaining in the agent is the likeness of the object ... and the likeness of the thing understood ... is the form by which the intellect understands').
st_cite(voces_significant_ea_quae_intellectus_sibi_format, 'non ergo voces significant ipsas species intelligibiles; sed ea quae intellectus sibi format ad iudicandum de rebus exterioribus', 'words do not therefore signify the intelligible species themselves; but that which the intellect forms for itself for the purpose of judging of external things').
st_cite(species_non_est_quod_intellectus_sibi_format, '(implicitum:) species intelligibilis non est quod intellectus sibi format, sed qua informatus format definitionem vel compositionem', '(implicit:) the intelligible species is not what the intellect forms for itself, but that by which, informed, it forms a definition or a composition').

%   ================================================================
%   a.3  Utrum magis universalia sint priora in nostra cognitione
%   intellectuali.

conclusio(st(i, 85, 3), prop(a, magis_universalia, known_first_by_us)).
conclusio(st(i, 85, 3), prop(a, cognitio_singularium, prior_as_regards_us_to_the_knowledge_of_universals)).

ratio(st(i, 85, 3), obj(1),
      [ priora_secundum_naturam_sunt_posteriora_secundum_nos - prop(e, prior_by_nature, known_first_by_us),
        universalia_sunt_priora_secundum_naturam - prop(a, magis_universalia, prior_by_nature) ],
      prop(e, magis_universalia, known_first_by_us)).
ratio(st(i, 85, 3), obj(2),
      [ composita_sunt_priora_quoad_nos_quam_simplicia - prop(e, simpler_than_what_they_are_compared_with, known_first_by_us),
        universalia_sunt_simpliciora - prop(a, magis_universalia, simpler_than_what_they_are_compared_with) ],
      prop(e, magis_universalia, known_first_by_us)).
ratio(st(i, 85, 3), obj(3),
      [ definitum_prius_cadit_in_cognitione_quam_partes_definitionis - prop(e, parts_of_the_definition_of_the_less_universal, known_first_by_us),
        universaliora_sunt_partes_definitionis_minus_universalium - prop(a, magis_universalia, parts_of_the_definition_of_the_less_universal) ],
      prop(e, magis_universalia, known_first_by_us)).
ratio(st(i, 85, 3), obj(4),
      [ per_effectus_devenimus_in_causas_et_principia - prop(e, principles, known_first_by_us),
        universalia_sunt_quaedam_principia - prop(a, magis_universalia, principles) ],
      prop(e, magis_universalia, known_first_by_us)).
ratio(st(i, 85, 3), sed_contra,
      [ ex_universalibus_in_singularia_oportet_devenire - prop(a, magis_universalia, known_first_by_us) ],
      prop(a, magis_universalia, known_first_by_us)).
%   The intellect goes from potency to act, and reaches the incomplete
%   act, confused knowledge, before the perfect; and to know the more
%   universal is to know confusedly what it contains.
ratio(st(i, 85, 3), respondeo(1),
      [ cognoscere_animal_indistincte_est_cognoscere_animal_inquantum_animal - prop(a, magis_universalia, known_by_the_incomplete_act_of_the_intellect),
        prius_pervenit_ad_actum_incompletum_quam_ad_perfectum - prop(a, known_by_the_incomplete_act_of_the_intellect, known_first_by_us) ],
      prop(a, magis_universalia, known_first_by_us)).
%   Intellectual knowledge takes its rise from sense, and sense is of
%   singulars.
ratio(st(i, 85, 3), respondeo(2),
      [ sensus_est_singularium - prop(a, cognitio_singularium, proper_to_sense),
        cognitio_intellectiva_a_sensitiva_primordium_sumit - prop(a, proper_to_sense, prior_as_regards_us_to_the_knowledge_of_universals) ],
      prop(a, cognitio_singularium, prior_as_regards_us_to_the_knowledge_of_universals)).
%   Ad 4: not every principle is known after, since at times we know
%   unknown effects through sensible causes; and the universal is in a
%   way a principle of knowing.
ratio(st(i, 85, 3), ad(4),
      [ universale_est_quodammodo_principium_cognoscendi - prop(a, magis_universalia, principles),
        prius_occurrit_intellectui_cognoscere_animal_quam_hominem - prop(a, magis_universalia, known_first_by_us) ],
      prop(i, principles, known_first_by_us)).

%   Ad 1: in the order of generation and time the imperfect and the
%   more common come first by nature; in the order of perfection the
%   less common does.
solutio(st(i, 85, 3), 1, distinguo(universalia_sunt_priora_secundum_naturam, sensus(secundum_viam_generationis_et_temporis), sensus(secundum_ordinem_perfectionis_sive_intentionis_naturae))).
%   Ad 2: the more common is compared to the less common as part and
%   as whole: as part (of the notion of man) it is simpler; as a whole
%   containing more in potency it is not, and is known first.
solutio(st(i, 85, 3), 2, distinguo(universalia_sunt_simpliciora, sensus(ut_pars_rationis_minus_communis), sensus(ut_totum_in_quo_minus_commune_continetur_in_potentia))).
%   Ad 3: the parts of a definition, as parts, are known after the
%   defined; absolutely considered, before it.
solutio(st(i, 85, 3), 3, distinguo(definitum_prius_cadit_in_cognitione_quam_partes_definitionis, sensus(secundum_quod_sunt_partes_definitionis), sensus(absolute_considerata))).
solutio(st(i, 85, 3), 4, nego(per_effectus_devenimus_in_causas_et_principia)).

st_cite(priora_secundum_naturam_sunt_posteriora_secundum_nos, 'ea quae sunt priora et notiora secundum naturam, sunt posteriora et minus nota secundum nos', 'what is first and more known in its own nature, is secondarily and less known in relation to ourselves').
st_cite(universalia_sunt_priora_secundum_naturam, 'sed universalia sunt priora secundum naturam, quia prius est a quo non convertitur subsistendi consequentia', 'but universals come first as regards their nature, because "that is first which does not involve the existence of its correlative"').
st_cite(composita_sunt_priora_quoad_nos_quam_simplicia, 'composita sunt priora quoad nos quam simplicia', 'the composition precedes the simple in relation to us').
st_cite(universalia_sunt_simpliciora, 'sed universalia sunt simpliciora', 'but universals are the more simple').
st_cite(definitum_prius_cadit_in_cognitione_quam_partes_definitionis, 'philosophus dicit, in I Physic. quod definitum prius cadit in cognitione nostra quam partes definitionis', 'the Philosopher says (Phys. i, 1), that the object defined comes in our knowledge before the parts of its definition').
st_cite(universaliora_sunt_partes_definitionis_minus_universalium, 'sed universaliora sunt partes definitionis minus universalium, sicut animal est pars definitionis hominis', 'but the more universal is part of the definition of the less universal, as "animal" is part of the definition of "man"').
st_cite(per_effectus_devenimus_in_causas_et_principia, 'per effectus devenimus in causas et principia', 'we know causes and principles by their effects').
st_cite(universalia_sunt_quaedam_principia, 'sed universalia sunt quaedam principia', 'but universals are principles').
st_cite(ex_universalibus_in_singularia_oportet_devenire, 'dicitur in I Physic., quod ex universalibus in singularia oportet devenire', '"we must proceed from the universal to the singular and individual" (Phys. i, 1)').
st_cite(cognoscere_animal_indistincte_est_cognoscere_animal_inquantum_animal, 'sicut cognoscere animal indistincte, est cognoscere animal inquantum est animal ... et eadem ratio est si comparemus quodcumque magis universale ad minus universale', 'as to know "animal" indistinctly is to know it as "animal" ... and the same reason holds in comparing any more universal idea with the less universal').
st_cite(prius_pervenit_ad_actum_incompletum_quam_ad_perfectum, 'omne autem quod procedit de potentia in actum, prius pervenit ad actum incompletum, qui est medius inter potentiam et actum, quam ad actum perfectum', 'and every power thus proceeding from potentiality to actuality comes first to an incomplete act, which is the medium between potentiality and actuality, before accomplishing the perfect act').
st_cite(sensus_est_singularium, 'et quia sensus est singularium, intellectus autem universalium', 'and, because sense has singular and individual things for its object, and intellect has the universal for its object').
st_cite(cognitio_intellectiva_a_sensitiva_primordium_sumit, 'cognitio intellectiva aliquo modo a sensitiva primordium sumit', 'intellectual knowledge in some degree arises from sensible knowledge').
st_cite(universale_est_quodammodo_principium_cognoscendi, 'universale, secundum quod accipitur cum intentione universalitatis, est quidem quodammodo principium cognoscendi', 'the universal, as understood with the intention of universality, is, indeed, in a way, a principle of knowledge').
st_cite(prius_occurrit_intellectui_cognoscere_animal_quam_hominem, 'prius igitur occurrit intellectui nostro cognoscere animal quam cognoscere hominem', 'therefore our intellect knows "animal" before it knows man').

%   ================================================================
%   a.4  Utrum possimus multa simul intelligere.
%
%   "Many at once" is taken as St Thomas answers it: as many, by many
%   intelligible species (the intellect can understand many as one, by
%   one species, at once).

conclusio(st(i, 85, 4), prop(e, intellectus_noster, understanding_many_things_at_once)).
conclusio(st(i, 85, 4), prop(a, intellectus_noster, understanding_at_once_whatever_it_understands_under_one_species)).

ratio(st(i, 85, 4), obj(1),
      [ prius_et_posterius_ad_tempus_pertinent - prop(a, above_time, understanding_many_things_at_once),
        intellectus_est_supra_tempus - prop(a, intellectus_noster, above_time) ],
      prop(a, intellectus_noster, understanding_many_things_at_once)).
ratio(st(i, 85, 4), obj(2),
      [ nihil_prohibet_diversas_formas_non_oppositas_simul_inesse - prop(a, forms_not_opposed_to_each_other, able_to_be_at_once_in_act_in_the_same_subject),
        species_intelligibiles_non_sunt_oppositae - prop(a, species_intelligibiles_nostri_intellectus, forms_not_opposed_to_each_other),
        et_sic_potest_multa_simul_intelligere - if(prop(a, species_intelligibiles_nostri_intellectus, able_to_be_at_once_in_act_in_the_same_subject), prop(a, intellectus_noster, understanding_many_things_at_once)) ],
      prop(a, intellectus_noster, understanding_many_things_at_once)).
ratio(st(i, 85, 4), obj(3),
      [ in_quolibet_toto_continentur_multae_partes - prop(a, understanding_a_whole_at_once, understanding_many_things_at_once),
        intellectus_simul_intelligit_aliquod_totum - prop(a, intellectus_noster, understanding_a_whole_at_once) ],
      prop(a, intellectus_noster, understanding_many_things_at_once)).
ratio(st(i, 85, 4), obj(4),
      [ non_cognoscitur_differentia_nisi_simul_utrumque_apprehendatur - prop(a, knowing_the_difference_and_comparison_of_one_thing_with_another, understanding_many_things_at_once),
        intellectus_cognoscit_differentiam_et_comparationem - prop(a, intellectus_noster, knowing_the_difference_and_comparison_of_one_thing_with_another) ],
      prop(a, intellectus_noster, understanding_many_things_at_once)).
ratio(st(i, 85, 4), sed_contra,
      [ intelligere_est_unum_solum_scire_vero_multa - prop(e, intellectus_noster, understanding_many_things_at_once) ],
      prop(e, intellectus_noster, understanding_many_things_at_once)).
%   One subject cannot be perfected at once by many forms of one genus
%   and diverse species; and all intelligible species are of one genus.
ratio(st(i, 85, 4), respondeo(1),
      [ intellectus_non_potest_simul_perfici_diversis_speciebus - prop(a, intellectus_noster, perfectible_at_once_by_only_one_form_of_one_genus),
        quae_per_diversas_species_intelligit_non_simul_intelligit - prop(e, perfectible_at_once_by_only_one_form_of_one_genus, understanding_many_things_at_once) ],
      prop(e, intellectus_noster, understanding_many_things_at_once)).
%   The mode of every action follows the form which is its principle.
ratio(st(i, 85, 4), respondeo(2),
      [ modus_actionis_consequitur_formam_quae_est_actionis_principium - prop(a, intellectus_noster, acting_after_the_mode_of_the_form_that_is_the_principle_of_its_action),
        quaecumque_sub_una_specie_simul_intelligere_potest - prop(a, acting_after_the_mode_of_the_form_that_is_the_principle_of_its_action, understanding_at_once_whatever_it_understands_under_one_species) ],
      prop(a, intellectus_noster, understanding_at_once_whatever_it_understands_under_one_species)).
%   Ad 2: not only opposite forms, but no forms of the same genus can be
%   in one subject at once; and the intelligible species, though not
%   opposed, are of one genus.
ratio(st(i, 85, 4), ad(2),
      [ impossibile_est_idem_intellectum_simul_perfici_diversis_speciebus - prop(e, species_intelligibiles_nostri_intellectus, able_to_be_at_once_in_act_in_the_same_subject),
        species_intelligibiles_licet_non_sint_oppositae - prop(a, species_intelligibiles_nostri_intellectus, forms_not_opposed_to_each_other) ],
      prop(o, forms_not_opposed_to_each_other, able_to_be_at_once_in_act_in_the_same_subject)).

%   Ad 1: the intellect is above the time that numbers corporeal
%   movement, not above the succession of intelligible operations that
%   the plurality of species causes.
solutio(st(i, 85, 4), 1, distinguo(intellectus_est_supra_tempus, sensus(supra_tempus_quod_est_numerus_motus_corporalium), sensus(supra_vicissitudinem_intelligibilium_operationum))).
solutio(st(i, 85, 4), 2, nego(nihil_prohibet_diversas_formas_non_oppositas_simul_inesse)).
%   Ad 3: the parts are known at once confusedly, through the one form
%   of the whole; distinctly, each by its own species, not at once.
solutio(st(i, 85, 4), 3, distinguo(in_quolibet_toto_continentur_multae_partes, sensus(sub_quadam_confusione_per_unam_formam_totius), sensus(cognitione_distincta_per_suam_cuiusque_speciem))).
%   Ad 4: both things compared are known under the aspect of the one
%   comparison or difference.
solutio(st(i, 85, 4), 4, distinguo(non_cognoscitur_differentia_nisi_simul_utrumque_apprehendatur, sensus(sub_ratione_ipsius_comparationis_vel_differentiae), sensus(per_modum_multorum_per_diversas_species))).

st_cite(prius_et_posterius_ad_tempus_pertinent, 'sed prius et posterius ad tempus pertinent', 'whereas the succession of before and after belongs to time').
st_cite(intellectus_est_supra_tempus, 'intellectus enim est supra tempus', 'for intellect is above time').
st_cite(nihil_prohibet_diversas_formas_non_oppositas_simul_inesse, 'nihil prohibet diversas formas non oppositas simul eidem actu inesse, sicut odorem et colorem pomo', 'there is nothing to prevent different forms not opposed to each other from actually being in the same subject, as, for instance, color and smell are in the apple').
st_cite(species_intelligibiles_non_sunt_oppositae, 'sed species intelligibiles non sunt oppositae', 'but intelligible species are not opposed to each other').
st_cite(et_sic_potest_multa_simul_intelligere, 'ergo nihil prohibet intellectum unum simul fieri in actu secundum diversas species intelligibiles et sic potest multa simul intelligere', 'therefore there is nothing to prevent the same intellect being in act as regards different intelligible species, and thus it can understand many things at the same time').
st_cite(in_quolibet_toto_continentur_multae_partes, 'sed in quolibet toto continentur multae partes', 'but a whole contains many parts').
st_cite(intellectus_simul_intelligit_aliquod_totum, 'intellectus simul intelligit aliquod totum, ut hominem vel domum', 'the intellect understands a whole at the same time, such as a man or a house').
st_cite(non_cognoscitur_differentia_nisi_simul_utrumque_apprehendatur, 'non potest cognosci differentia unius ad alterum, nisi simul utrumque apprehendatur ... et eadem ratio est de quacumque alia comparatione', 'we cannot know the difference between two things unless we know both at the same time, and the same is to be said of any other comparison').
st_cite(intellectus_cognoscit_differentiam_et_comparationem, 'sed intellectus noster cognoscit differentiam et comparationem unius ad alterum', 'but our intellect knows the difference and comparison between one thing and another').
st_cite(intelligere_est_unum_solum_scire_vero_multa, 'dicitur in libro Topic., quod intelligere est unum solum, scire vero multa', 'it is said (Topic. ii, 10) that "understanding is of one thing only, knowledge is of many"').
st_cite(intellectus_non_potest_simul_perfici_diversis_speciebus, 'impossibile est idem subiectum perfici simul pluribus formis unius generis et diversarum specierum ... omnes autem species intelligibiles sunt unius generis', 'it is impossible for one and the same subject to be perfected at the same time by many forms of one genus and diverse species ... now all intelligible species belong to one genus').
st_cite(quae_per_diversas_species_intelligit_non_simul_intelligit, 'quaecumque vero intellectus per diversas species intelligit, non simul intelligit', 'but whatever things the intellect understands under different species, it does not understand at the same time').
st_cite(modus_actionis_consequitur_formam_quae_est_actionis_principium, 'nam modus cuiusque actionis consequitur formam quae est actionis principium', 'for the mode of every action follows the form which is the principle of that action').
st_cite(quaecumque_sub_una_specie_simul_intelligere_potest, 'quaecumque ergo intellectus potest intelligere sub una specie, simul intelligere potest', 'therefore whatever things the intellect can understand under one species, it can understand at the same time').
st_cite(impossibile_est_idem_intellectum_simul_perfici_diversis_speciebus, 'impossibile est ergo quod idem intellectus simul perficiatur diversis speciebus intelligibilibus, ad intelligendum diversa in actu', 'therefore it is impossible for one and the same intellect to be perfected at the same time by different intelligible species so as actually to understand different things').
st_cite(species_intelligibiles_licet_non_sint_oppositae, 'non solum oppositae formae non possunt esse simul in eodem subiecto, sed nec quaecumque formae eiusdem generis, licet non sint oppositae', 'not only is it impossible for opposite forms to exist at the same time in the same subject, but neither can any forms belonging to the same genus, although they be not opposed to one another').

%   ================================================================
%   a.5  Utrum intellectus noster intelligat componendo et dividendo.

conclusio(st(i, 85, 5), prop(a, intellectus_noster, understanding_by_composing_and_dividing)).

ratio(st(i, 85, 5), obj(1),
      [ compositio_et_divisio_non_est_nisi_multorum - prop(a, understanding_by_composing_and_dividing, understanding_many_things_at_once),
        intellectus_non_potest_simul_multa_intelligere - prop(e, intellectus_noster, understanding_many_things_at_once) ],
      prop(e, intellectus_noster, understanding_by_composing_and_dividing)).
ratio(st(i, 85, 5), obj(2),
      [ omni_compositioni_adiungitur_tempus - prop(a, understanding_by_composing_and_dividing, involving_time),
        intellectus_abstrahit_a_tempore - prop(e, intellectus_noster, involving_time) ],
      prop(e, intellectus_noster, understanding_by_composing_and_dividing)).
ratio(st(i, 85, 5), obj(3),
      [ intellectus_intelligit_per_assimilationem_ad_res - if(prop(e, res_materiales, having_composition_and_division_in_themselves), prop(e, intellectus_noster, understanding_by_composing_and_dividing)),
        compositio_et_divisio_nihil_est_in_rebus - prop(e, res_materiales, having_composition_and_division_in_themselves) ],
      prop(e, intellectus_noster, understanding_by_composing_and_dividing)).
ratio(st(i, 85, 5), sed_contra,
      [ voces_significant_conceptiones_intellectus - if(prop(a, voces, having_composition_and_division_in_themselves), prop(a, intellectus_noster, understanding_by_composing_and_dividing)),
        in_vocibus_est_compositio_et_divisio - prop(a, voces, having_composition_and_division_in_themselves) ],
      prop(a, intellectus_noster, understanding_by_composing_and_dividing)).
%   Going from potency to act, the human intellect, like generable
%   things, does not have its perfection at once: it first apprehends
%   the quiddity, and then the properties and relations about it, and so
%   must compose and divide.
ratio(st(i, 85, 5), respondeo,
      [ intellectus_humanus_non_statim_capit_perfectam_rei_cognitionem - prop(a, intellectus_noster, not_grasping_perfect_knowledge_of_a_thing_in_its_first_apprehension),
        necesse_habet_unum_apprehensum_alii_componere_vel_dividere - prop(a, not_grasping_perfect_knowledge_of_a_thing_in_its_first_apprehension, understanding_by_composing_and_dividing) ],
      prop(a, intellectus_noster, understanding_by_composing_and_dividing)).
%   Ad 3: in a material thing there is a twofold composition, of form
%   with matter and of accident with subject, to which the composition
%   of the intellect corresponds.
ratio(st(i, 85, 5), ad(3),
      [ invenitur_duplex_compositio_in_re_materiali - prop(a, res_materiales, having_composition_and_division_in_themselves) ],
      prop(a, res_materiales, having_composition_and_division_in_themselves)).

%   Ad 1: the intellect composes and divides by knowing the difference or
%   comparison of things (a.4 ad 4).
solutio(st(i, 85, 5), 1, distinguo(compositio_et_divisio_non_est_nisi_multorum, sensus(sub_ratione_ipsius_comparationis_vel_differentiae), sensus(per_modum_multorum_per_diversas_species))).
%   Ad 2: the intellect abstracts from the phantasms, yet understands
%   only by turning to them, and on that side time attaches to its
%   composition and division.
solutio(st(i, 85, 5), 2, distinguo(intellectus_abstrahit_a_tempore, sensus(inquantum_abstrahit_a_phantasmatibus), sensus(ex_ea_parte_qua_se_ad_phantasmata_convertit))).
solutio(st(i, 85, 5), 3, nego(compositio_et_divisio_nihil_est_in_rebus)).

st_cite(compositio_et_divisio_non_est_nisi_multorum, 'compositio enim et divisio non est nisi multorum', 'for composition and division are only of many').
st_cite(intellectus_non_potest_simul_multa_intelligere, 'sed intellectus non potest simul multa intelligere', 'whereas the intellect cannot understand many things at the same time').
st_cite(omni_compositioni_adiungitur_tempus, 'omni compositioni et divisioni adiungitur tempus praesens, praeteritum vel futurum', 'every composition and division implies past, present, or future time').
st_cite(intellectus_abstrahit_a_tempore, 'sed intellectus abstrahit a tempore, sicut etiam ab aliis particularibus conditionibus', 'but the intellect abstracts from time, as also from other individual conditions').
st_cite(intellectus_intelligit_per_assimilationem_ad_res, 'intellectus intelligit per assimilationem ad res', 'the intellect understands things by a process of assimilation to them').
st_cite(compositio_et_divisio_nihil_est_in_rebus, 'sed compositio et divisio nihil est in rebus, nihil enim invenitur in rebus nisi res quae significatur per praedicatum et subiectum, quae est una et eadem si compositio est vera', 'but composition and division are not in things, for nothing is in things but what is signified by the predicate and the subject, and which is one and the same, provided that the composition be true').
st_cite(voces_significant_conceptiones_intellectus, 'voces significant conceptiones intellectus, ut dicit philosophus in I Periherm.', 'words signify the conceptions of the intellect, as the Philosopher says (Peri Herm. i)').
st_cite(in_vocibus_est_compositio_et_divisio, 'sed in vocibus est compositio et divisio; ut patet in propositionibus affirmativis et negativis', 'but in words we find composition and division, as appears in affirmative and negative propositions').
st_cite(intellectus_humanus_non_statim_capit_perfectam_rei_cognitionem, 'et similiter intellectus humanus non statim in prima apprehensione capit perfectam rei cognitionem; sed primo apprehendit aliquid de ipsa, puta quidditatem ipsius rei ... et deinde intelligit proprietates et accidentia et habitudines circumstantes rei essentiam', 'so likewise the human intellect does not acquire perfect knowledge by the first act of apprehension; but it first apprehends something about its object, such as its quiddity ... and then it understands the properties, accidents, and the various relations of the essence').
st_cite(necesse_habet_unum_apprehensum_alii_componere_vel_dividere, 'et secundum hoc, necesse habet unum apprehensum alii componere vel dividere', 'thus it necessarily compares one thing with another by composition or division').
st_cite(invenitur_duplex_compositio_in_re_materiali, 'compositioni et divisioni intellectus respondet quidem aliquid ex parte rei ... invenitur autem duplex compositio in re materiali. Prima quidem, formae ad materiam ... secunda vero compositio est accidentis ad subiectum', 'something on the part of the thing corresponds to the composition and division of the intellect ... now in a material thing there is a twofold composition. First, there is the composition of form with matter ... the second comparison is of accident with subject').

%   ================================================================
%   a.6  Utrum intellectus possit esse falsus.
%
%   "False" is taken as St Thomas answers it: of the intellect as such,
%   about its proper object, the quiddity of a thing.  About what
%   surrounds the essence, in composing, dividing and reasoning, it can
%   err (second conclusion), and the replies grant the objections there.

conclusio(st(i, 85, 6), prop(e, intellectus_noster, able_to_be_false)).
conclusio(st(i, 85, 6), prop(a, intellectus_noster, able_to_err_about_what_surrounds_the_essence_of_a_thing)).

ratio(st(i, 85, 6), obj(1),
      [ verum_et_falsum_sunt_in_mente - prop(a, the_same_as_the_mind, able_to_be_false),
        mens_et_intellectus_idem_sunt - prop(a, intellectus_noster, the_same_as_the_mind) ],
      prop(a, intellectus_noster, able_to_be_false)).
ratio(st(i, 85, 6), obj(2),
      [ in_opinione_et_ratiocinatione_invenitur_falsitas - prop(a, having_opinion_and_reasoning, able_to_be_false),
        opinio_et_ratiocinatio_ad_intellectum_pertinent - prop(a, intellectus_noster, having_opinion_and_reasoning) ],
      prop(a, intellectus_noster, able_to_be_false)).
ratio(st(i, 85, 6), obj(3),
      [ peccatum_cum_falsitate_est - prop(a, the_seat_of_sin, able_to_be_false),
        peccatum_in_parte_intellectiva_est - prop(a, intellectus_noster, the_seat_of_sin) ],
      prop(a, intellectus_noster, able_to_be_false)).
ratio(st(i, 85, 6), sed_contra,
      [ intellectus_semper_est_rectus - prop(a, intellectus_noster, always_right),
        omnis_qui_fallitur_id_in_quo_fallitur_non_intelligit - prop(e, always_right, able_to_be_false) ],
      prop(e, intellectus_noster, able_to_be_false)).
%   Every faculty is ordered per se to its proper object, and while the
%   faculty remains its judgment about that object does not fail; the
%   proper object of the intellect is the quiddity of a thing.
ratio(st(i, 85, 6), respondeo(1),
      [ obiectum_proprium_intellectus_est_quidditas_rei - prop(a, intellectus_noster, ordered_per_se_to_the_quiddity_of_a_thing_as_to_its_proper_object),
        manente_potentia_non_deficit_iudicium_circa_proprium_obiectum - prop(e, ordered_per_se_to_the_quiddity_of_a_thing_as_to_its_proper_object, able_to_be_false) ],
      prop(e, intellectus_noster, able_to_be_false)).
%   About what surrounds the essence it can err, while it orders one
%   thing to another by composing, dividing or reasoning.
ratio(st(i, 85, 6), respondeo(2),
      [ intellectus_unum_ordinat_ad_aliud_componendo_vel_dividendo - prop(a, intellectus_noster, ordering_one_thing_to_another_by_composing_dividing_or_reasoning),
        circa_ea_quae_circumstant_essentiam_intellectus_potest_falli - prop(a, ordering_one_thing_to_another_by_composing_dividing_or_reasoning, able_to_err_about_what_surrounds_the_essence_of_a_thing) ],
      prop(a, intellectus_noster, able_to_err_about_what_surrounds_the_essence_of_a_thing)).

%   Ad 1-3: falsity is in the mind as to composition and division (and
%   so in opinion and reasoning), and the sinner errs in applying to the
%   appetible; in the absolute consideration of the quiddity the
%   intellect is never deceived.
solutio(st(i, 85, 6), 1, distinguo(verum_et_falsum_sunt_in_mente, sensus(secundum_compositionem_et_divisionem), sensus(in_absoluta_consideratione_quidditatis_rei))).
solutio(st(i, 85, 6), 2, distinguo(in_opinione_et_ratiocinatione_invenitur_falsitas, sensus(secundum_compositionem_et_divisionem), sensus(in_absoluta_consideratione_quidditatis_rei))).
solutio(st(i, 85, 6), 3, distinguo(peccatum_cum_falsitate_est, sensus(in_applicatione_ad_appetibile), sensus(in_absoluta_consideratione_quidditatis_rei))).

st_cite(verum_et_falsum_sunt_in_mente, 'dicit enim philosophus, in VI Metaphys., quod verum et falsum sunt in mente', 'for the Philosopher says (Metaph. vi) that "truth and falsehood are in the mind"').
st_cite(mens_et_intellectus_idem_sunt, 'mens autem et intellectus idem sunt', 'but the mind and intellect are the same').
st_cite(in_opinione_et_ratiocinatione_invenitur_falsitas, 'sed in utraque istarum invenitur falsitas', 'but falsehood exists in both').
st_cite(opinio_et_ratiocinatio_ad_intellectum_pertinent, 'opinio et ratiocinatio ad intellectum pertinent', 'opinion and reasoning belong to the intellect').
st_cite(peccatum_cum_falsitate_est, 'sed peccatum cum falsitate est, errant enim qui operantur malum, ut dicitur Prov. XIV', 'but sin involves falsehood: for "those err that work evil" (Prov. 14:22)').
st_cite(peccatum_in_parte_intellectiva_est, 'peccatum in parte intellectiva est', 'sin is in the intellectual faculty').
st_cite(intellectus_semper_est_rectus, 'et philosophus dicit, in libro de anima, quod intellectus semper est rectus', 'and the Philosopher says (De Anima iii, 10), that "the intellect is always true"').
st_cite(omnis_qui_fallitur_id_in_quo_fallitur_non_intelligit, 'dicit Augustinus, in libro octoginta trium quaest., quod omnis qui fallitur, id in quo fallitur non intelligit', 'Augustine says (Questions. 83, qu. 32), that "everyone who is deceived, does not rightly understand that wherein he is deceived"').
st_cite(obiectum_proprium_intellectus_est_quidditas_rei, 'obiectum autem proprium intellectus est quidditas rei. Unde circa quidditatem rei, per se loquendo, intellectus non fallitur', 'now the proper object of the intellect is the "quiddity" of a material thing; and hence, properly speaking, the intellect is not at fault concerning this quiddity').
st_cite(manente_potentia_non_deficit_iudicium_circa_proprium_obiectum, 'quia ad proprium obiectum unaquaeque potentia per se ordinatur, secundum quod ipsa ... unde manente potentia, non deficit eius iudicium circa proprium obiectum', 'for every faculty, as such, is "per se" directed to its proper object ... hence, as long as the faculty exists, its judgment concerning its own proper object does not fail').
st_cite(intellectus_unum_ordinat_ad_aliud_componendo_vel_dividendo, 'dum unum ordinat ad aliud, vel componendo vel dividendo vel etiam ratiocinando', 'in referring one thing to another, as regards composition or division, or also in the process of reasoning').
st_cite(circa_ea_quae_circumstant_essentiam_intellectus_potest_falli, 'sed circa ea quae circumstant rei essentiam vel quidditatem, intellectus potest falli', 'whereas it may go astray as regards the surroundings of the thing in its essence or quiddity').

%   ================================================================
%   a.7  Utrum unam et eandem rem unus alio melius intelligere possit.

conclusio(st(i, 85, 7), prop(a, unus_homo, able_to_understand_the_same_thing_better_than_another)).
conclusio(st(i, 85, 7), prop(e, unus_homo, understanding_the_same_thing_more_than_another_on_the_part_of_the_thing_understood)).

ratio(st(i, 85, 7), obj(1),
      [ nec_eam_posse_alium_alio_plus_intelligere - prop(e, unus_homo, able_to_understand_the_same_thing_better_than_another) ],
      prop(e, unus_homo, able_to_understand_the_same_thing_better_than_another)).
ratio(st(i, 85, 7), obj(2),
      [ intellectus_intelligendo_verus_est - prop(a, able_to_understand_the_same_thing_better_than_another, having_more_truth_than_another),
        veritas_non_recipit_magis_et_minus - prop(e, unus_homo, having_more_truth_than_another) ],
      prop(e, unus_homo, able_to_understand_the_same_thing_better_than_another)).
ratio(st(i, 85, 7), obj(3),
      [ si_unus_homo_magis_alio_intelligit_non_sunt_unius_speciei - if(prop(a, unus_homo, able_to_understand_the_same_thing_better_than_another), prop(a, unus_homo, of_a_different_species_from_another_man)),
        homines_sunt_unius_speciei - prop(e, unus_homo, of_a_different_species_from_another_man) ],
      prop(e, unus_homo, able_to_understand_the_same_thing_better_than_another)).
ratio(st(i, 85, 7), sed_contra,
      [ per_experimentum_inveniuntur_aliqui_aliis_profundius_intelligentes - prop(a, unus_homo, able_to_understand_the_same_thing_better_than_another) ],
      prop(a, unus_homo, able_to_understand_the_same_thing_better_than_another)).
%   If "more" determines the act on the part of the thing understood:
%   to understand it otherwise than it is would be to be deceived, and
%   not to understand, as Augustine argues.
ratio(st(i, 85, 7), respondeo(1),
      [ si_intelligeret_eam_aliter_esse_quam_sit_falleretur - prop(a, understanding_the_same_thing_more_than_another_on_the_part_of_the_thing_understood, deceived_about_what_he_understands),
        intelligens_rem_non_fallitur_circa_eam - prop(e, unus_homo, deceived_about_what_he_understands) ],
      prop(e, unus_homo, understanding_the_same_thing_more_than_another_on_the_part_of_the_thing_understood)).
%   On the part of the one understanding: first, from the intellect
%   itself, since a better-disposed body is allotted a soul of greater
%   power of understanding.
ratio(st(i, 85, 7), respondeo(2),
      [ quidam_habentes_corpus_melius_dispositum_sortiuntur_animam_maioris_virtutis - prop(a, unus_homo, having_a_greater_power_of_understanding_than_another),
        unus_alio_melius_intelligit_quia_est_melioris_virtutis - prop(a, having_a_greater_power_of_understanding_than_another, able_to_understand_the_same_thing_better_than_another) ],
      prop(a, unus_homo, able_to_understand_the_same_thing_better_than_another)).
%   Secondly, from the lower powers the intellect needs for its
%   operation.
ratio(st(i, 85, 7), respondeo(3),
      [ in_quibusdam_virtus_imaginativa_et_cogitativa_melius_disposita - prop(a, unus_homo, having_the_imaginative_cogitative_and_memorative_powers_better_disposed),
        sunt_melius_dispositi_ad_intelligendum - prop(a, having_the_imaginative_cogitative_and_memorative_powers_better_disposed, able_to_understand_the_same_thing_better_than_another) ],
      prop(a, unus_homo, able_to_understand_the_same_thing_better_than_another)).
%   Ad 3: a difference of form due only to the diverse disposition of
%   matter makes a difference in number, not in species.
ratio(st(i, 85, 7), ad(3),
      [ differentia_formae_ex_dispositione_materiae_non_facit_diversitatem_speciei - prop(a, differing_in_form_from_another_only_by_the_disposition_of_matter, differing_from_another_only_in_number),
        unus_homo_differt_forma_ex_dispositione_materiae - prop(a, unus_homo, differing_in_form_from_another_only_by_the_disposition_of_matter) ],
      prop(a, unus_homo, differing_from_another_only_in_number)).

%   Ad 1-2: Augustine's words, and the equality of truth, hold of
%   "more" on the part of the thing understood, not on the part of the
%   one understanding.
solutio(st(i, 85, 7), 1, distinguo(nec_eam_posse_alium_alio_plus_intelligere, sensus(ex_parte_rei_intellectae), sensus(ex_parte_ipsius_intelligentis))).
solutio(st(i, 85, 7), 2, distinguo(intellectus_intelligendo_verus_est, sensus(ex_parte_rei_intellectae), sensus(ex_parte_ipsius_intelligentis))).
solutio(st(i, 85, 7), 3, nego(si_unus_homo_magis_alio_intelligit_non_sunt_unius_speciei)).

st_cite(nec_eam_posse_alium_alio_plus_intelligere, 'dicit enim Augustinus ... quisquis ullam rem aliter quam est intelligit non eam intelligit. Quare non est dubitandum esse perfectam intelligentiam, qua praestantior esse non possit; et ideo ... nec eam posse alium alio plus intelligere', 'for Augustine says, "Whoever understands a thing otherwise than as it is, does not understand it at all. Hence it is clear that there is a perfect understanding, than which none other is more perfect ... nor can one person understand a thing better than another can"').
st_cite(intellectus_intelligendo_verus_est, 'intellectus intelligendo verus est ... (implicitum:) unde qui melius intelligeret, magis verus esset', 'the intellect is true in its act of understanding ... (implicit:) so he who understood better would be more true').
st_cite(veritas_non_recipit_magis_et_minus, 'veritas autem, cum sit aequalitas quaedam intellectus et rei, non recipit magis et minus', 'but truth, being a certain equality between thought and thing, is not subject to more or less').
st_cite(si_unus_homo_magis_alio_intelligit_non_sunt_unius_speciei, 'intellectus est id quod est formalissimum in homine. Sed differentia formae causat differentiam speciei. Si igitur unus homo magis alio intelligit, videtur quod non sint unius speciei', 'the intellect is the most formal of all that is in man. But different forms cause different species. Therefore if one man understands better than another, it would seem that they do not belong to the same species').
st_cite(homines_sunt_unius_speciei, '(implicitum:) unus homo non est alterius speciei quam alius', '(implicit:) one man does not belong to a different species from another').
st_cite(per_experimentum_inveniuntur_aliqui_aliis_profundius_intelligentes, 'per experimentum inveniuntur aliqui aliis profundius intelligentes', 'experience shows that some understand more profoundly than do others').
st_cite(si_intelligeret_eam_aliter_esse_quam_sit_falleretur, 'et sic non potest unus eandem rem magis intelligere quam alius, quia si intelligeret eam aliter esse quam sit, vel melius vel peius, falleretur', 'and thus, one cannot understand the same thing more than another, because to understand it otherwise than as it is, either better or worse, would entail being deceived').
st_cite(intelligens_rem_non_fallitur_circa_eam, '(implicitum:) et non intelligeret ut arguit Augustinus', '(implicit:) and such a one would not understand it, as Augustine argues').
st_cite(quidam_habentes_corpus_melius_dispositum_sortiuntur_animam_maioris_virtutis, 'unde cum etiam in hominibus quidam habeant corpus melius dispositum, sortiuntur animam maioris virtutis in intelligendo', 'thus because some men have bodies of better disposition, their souls have a greater power of understanding').
st_cite(unus_alio_melius_intelligit_quia_est_melioris_virtutis, 'et sic unus alio potest eandem rem melius intelligere, quia est melioris virtutis in intelligendo', 'and so one may understand the same thing better than someone else, through having a greater power of understanding').
st_cite(in_quibusdam_virtus_imaginativa_et_cogitativa_melius_disposita, 'illi enim in quibus virtus imaginativa et cogitativa et memorativa est melius disposita', 'for those in whom the imaginative, cogitative, and memorative powers are of better disposition').
st_cite(sunt_melius_dispositi_ad_intelligendum, 'sunt melius dispositi ad intelligendum', 'are better disposed to understand').
st_cite(differentia_formae_ex_dispositione_materiae_non_facit_diversitatem_speciei, 'differentia formae quae non provenit nisi ex diversa dispositione materiae, non facit diversitatem secundum speciem, sed solum secundum numerum', 'the difference of form which is due only to the different disposition of matter, causes not a specific but only a numerical difference').
st_cite(unus_homo_differt_forma_ex_dispositione_materiae, 'manifestum est enim quod quanto corpus est melius dispositum, tanto meliorem sortitur animam', 'for it is plain that the better the disposition of a body, the better the soul allotted to it').

%   ================================================================
%   a.8  Utrum intellectus noster per prius cognoscat indivisibile quam
%   divisibile.

conclusio(st(i, 85, 8), prop(e, indivisibile_omnino, known_by_us_before_the_divisible)).
conclusio(st(i, 85, 8), prop(a, indivisibile_continuum, known_by_us_before_its_division)).
conclusio(st(i, 85, 8), prop(a, indivisibile_secundum_speciem, known_by_us_before_its_division)).

ratio(st(i, 85, 8), obj(1),
      [ intelligimus_ex_principiorum_et_elementorum_cognitione - prop(a, principles_and_elements_of_the_divisible, known_by_us_before_the_divisible),
        indivisibilia_sunt_principia_et_elementa_divisibilium - prop(a, indivisibile_omnino, principles_and_elements_of_the_divisible) ],
      prop(a, indivisibile_omnino, known_by_us_before_the_divisible)).
ratio(st(i, 85, 8), obj(2),
      [ quod_ponitur_in_definitione_per_prius_cognoscitur - prop(a, placed_in_the_definition_of_the_divisible, known_by_us_before_the_divisible),
        indivisibile_ponitur_in_definitione_divisibilis - prop(a, indivisibile_omnino, placed_in_the_definition_of_the_divisible) ],
      prop(a, indivisibile_omnino, known_by_us_before_the_divisible)).
ratio(st(i, 85, 8), obj(3),
      [ simile_simili_cognoscitur_indivisibile - prop(a, more_like_to_the_intellect_than_the_divisible, known_by_us_before_the_divisible),
        indivisibile_est_magis_simile_intellectui - prop(a, indivisibile_omnino, more_like_to_the_intellect_than_the_divisible) ],
      prop(a, indivisibile_omnino, known_by_us_before_the_divisible)).
ratio(st(i, 85, 8), sed_contra,
      [ indivisibile_monstratur_sicut_privatio - prop(a, indivisibile_omnino, shown_as_a_privation),
        privatio_per_posterius_cognoscitur - prop(e, shown_as_a_privation, known_by_us_before_the_divisible) ],
      prop(e, indivisibile_omnino, known_by_us_before_the_divisible)).
%   The continuous, undivided in act though divisible in potency, is
%   known before its division, because confused knowledge is prior to
%   distinct.
ratio(st(i, 85, 8), respondeo(1),
      [ continuum_est_indivisum_in_actu - prop(a, indivisibile_continuum, known_by_confused_knowledge),
        cognitio_confusa_est_prior_quam_distincta - prop(a, known_by_confused_knowledge, known_by_us_before_its_division) ],
      prop(a, indivisibile_continuum, known_by_us_before_its_division)).
%   The indivisible in species, as the notion of man, is understood of
%   itself as the proper object, and what is known first and of itself
%   is the proper object.
ratio(st(i, 85, 8), respondeo(2),
      [ huiusmodi_indivisibile_intellectus_secundum_se_intelligit - prop(a, indivisibile_secundum_speciem, understood_by_the_intellect_of_itself_as_its_proper_object),
        id_quod_est_primo_et_per_se_cognitum_est_proprium_obiectum - prop(a, understood_by_the_intellect_of_itself_as_its_proper_object, known_by_us_before_its_division) ],
      prop(a, indivisibile_secundum_speciem, known_by_us_before_its_division)).
%   The altogether indivisible, as a point and unity, is known through
%   the privation of the divisible ...
ratio(st(i, 85, 8), respondeo(3),
      [ indivisibile_omnino_cognoscitur_per_privationem_divisibilis - prop(a, indivisibile_omnino, known_through_the_privation_of_the_divisible),
        quod_per_privationem_cognoscitur_per_posterius_cognoscitur - prop(e, known_through_the_privation_of_the_divisible, known_by_us_before_the_divisible) ],
      prop(e, indivisibile_omnino, known_by_us_before_the_divisible)).
%   ... because it has a certain opposition to the corporeal thing, whose
%   quiddity the intellect first and of itself receives.
ratio(st(i, 85, 8), respondeo(4),
      [ tale_indivisibile_habet_oppositionem_ad_rem_corporalem - prop(a, indivisibile_omnino, having_a_certain_opposition_to_the_corporeal_thing),
        quidditatem_rei_corporalis_intellectus_primo_accipit - prop(e, having_a_certain_opposition_to_the_corporeal_thing, known_by_us_before_the_divisible) ],
      prop(e, indivisibile_omnino, known_by_us_before_the_divisible)).
%   Ad 2: a point is not in the definition of a line in general, nor
%   unity in the definition of the divisible, but rather conversely.
ratio(st(i, 85, 8), ad(2),
      [ unitas_non_ponitur_in_definitione_divisibilis - prop(e, indivisibile_omnino, placed_in_the_definition_of_the_divisible) ],
      prop(e, indivisibile_omnino, placed_in_the_definition_of_the_divisible)).
%   Ad 3: a thing is known first not by its natural likeness to the
%   power, but by its fitness to the power's object.
ratio(st(i, 85, 8), ad(3),
      [ non_secundum_similitudinem_naturae_ad_potentiam_est_aliquid_prius_cognitum - prop(e, indivisibile_omnino, known_by_us_before_the_divisible),
        indivisibile_magis_simile_intellectui_concessum - prop(a, indivisibile_omnino, more_like_to_the_intellect_than_the_divisible) ],
      prop(o, more_like_to_the_intellect_than_the_divisible, known_by_us_before_the_divisible)).

%   Ad 1: principles and elements are always first in the completion of
%   science, not always in acquiring it.
solutio(st(i, 85, 8), 1, distinguo(intelligimus_ex_principiorum_et_elementorum_cognitione, sensus(in_complemento_scientiae), sensus(in_accipiendo_scientiam))).
solutio(st(i, 85, 8), 2, nego(indivisibile_ponitur_in_definitione_divisibilis)).
solutio(st(i, 85, 8), 3, nego(simile_simili_cognoscitur_indivisibile)).

st_cite(intelligimus_ex_principiorum_et_elementorum_cognitione, 'dicit enim philosophus, in I Physic., quod intelligimus et scimus ex principiorum et elementorum cognitione', 'for the Philosopher says (Phys. i, 1) that "we understand and know from the knowledge of principles and elements"').
st_cite(indivisibilia_sunt_principia_et_elementa_divisibilium, 'sed indivisibilia sunt principia et elementa divisibilium', 'but principles are indivisible, and elements are of divisible things').
st_cite(quod_ponitur_in_definitione_per_prius_cognoscitur, 'id quod ponitur in definitione alicuius, per prius cognoscitur a nobis, quia definitio est ex prioribus et notioribus', 'the definition of a thing contains what is known previously, for a definition "proceeds from the first and more known"').
st_cite(indivisibile_ponitur_in_definitione_divisibilis, 'sed indivisibile ponitur in definitione divisibilis, sicut linea enim, ut Euclides dicit, est longitudo sine latitudine, cuius extremitates sunt duo puncta. Et unitas ponitur in definitione numeri', 'but the indivisible is part of the definition of the divisible; as a point comes into the definition of a line; for as Euclid says, "a line is length without breadth, the extremities of which are points"; also unity comes into the definition of number').
st_cite(simile_simili_cognoscitur_indivisibile, 'simile simili cognoscitur', '"like is known by like"').
st_cite(indivisibile_est_magis_simile_intellectui, 'sed indivisibile est magis simile intellectui quam divisibile, quia intellectus est simplex', 'but the indivisible is more like to the intellect than is the divisible; because "the intellect is simple"').
st_cite(indivisibile_monstratur_sicut_privatio, 'dicitur in III de anima, quod indivisibile monstratur sicut privatio', 'it is said (De Anima iii, 6) that "the indivisible is expressed as a privation"').
st_cite(privatio_per_posterius_cognoscitur, 'sed privatio per posterius cognoscitur', 'but privation is known secondarily').
st_cite(continuum_est_indivisum_in_actu, 'uno modo, sicut continuum est indivisibile, quia est indivisum in actu, licet sit divisibile in potentia', 'first, the continuous is indivisible, since actually it is undivided, although potentially divisible').
st_cite(cognitio_confusa_est_prior_quam_distincta, 'et huiusmodi indivisibile prius est intellectum a nobis quam eius divisio, quae est in partes, quia cognitio confusa est prior quam distincta', 'and this indivisible is known to us before its division, which is a division into parts: because confused knowledge is prior to distinct knowledge').
st_cite(huiusmodi_indivisibile_intellectus_secundum_se_intelligit, 'alio modo dicitur indivisibile secundum speciem, sicut ratio hominis est quoddam indivisibile ... huiusmodi duplex indivisibile intellectus secundum se intelligit, sicut proprium obiectum', 'secondly, the indivisible is so called in relation to species, as man''s reason is something indivisible ... both these kinds of indivisible are understood by the intellect of itself, as being its proper object').
st_cite(id_quod_est_primo_et_per_se_cognitum_est_proprium_obiectum, 'id quod est primo et per se cognitum a virtute cognoscitiva, est proprium eius obiectum', 'that which is known first and of itself by our cognitive power is its proper object').
st_cite(indivisibile_omnino_cognoscitur_per_privationem_divisibilis, 'tertio modo dicitur indivisibile quod est omnino indivisibile, ut punctus et unitas ... et huiusmodi indivisibile per posterius cognoscitur, per privationem divisibilis', 'the third kind of indivisible is what is altogether indivisible, as a point and unity ... and this indivisible is known secondarily, through the privation of divisibility').
st_cite(quod_per_privationem_cognoscitur_per_posterius_cognoscitur, '(implicitum:) quod per privationem divisibilis cognoscitur, per posterius cognoscitur quam divisibile', '(implicit:) what is known through the privation of divisibility is known after the divisible').
st_cite(tale_indivisibile_habet_oppositionem_ad_rem_corporalem, 'et huius ratio est, quia tale indivisibile habet quandam oppositionem ad rem corporalem', 'and the reason of this is that this indivisible has a certain opposition to a corporeal being').
st_cite(quidditatem_rei_corporalis_intellectus_primo_accipit, 'cuius quidditatem primo et per se intellectus accipit', 'the quiddity of which is the primary and proper object of the intellect').
st_cite(unitas_non_ponitur_in_definitione_divisibilis, 'punctum non ponitur in definitione lineae communiter sumptae ... unitas ... non autem ponitur in definitione divisibilis, sed magis e converso', 'a point is not included in the definition of a line in general ... unity ... is not included in the definition of the divisible, but rather conversely').
st_cite(non_secundum_similitudinem_naturae_ad_potentiam_est_aliquid_prius_cognitum, 'non secundum similitudinem naturae ad potentiam cognoscitivam est aliquid prius cognitum, sed per convenientiam ad obiectum ... (implicitum:) indivisibile autem omnino oppositionem habet ad obiectum intellectus, unde per posterius cognoscitur', 'a thing is known first, not on account of its natural likeness to the cognitive power, but on account of the power''s aptitude for the object ... (implicit:) but the altogether indivisible is opposed to the object of the intellect, and so is known secondarily').
st_cite(indivisibile_magis_simile_intellectui_concessum, '(implicitum:) esto quod indivisibile sit magis simile intellectui', '(implicit:) granted that the indivisible is more like to the intellect').
