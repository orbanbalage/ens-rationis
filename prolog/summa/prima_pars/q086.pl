/*  summa/prima_pars/q086.pl -- I q.86, what our intellect knows in
    material things.

    Quid intellectus noster in rebus materialibus cognoscat: the singular
    not directly but by reflection on the phantasms (a.1); the infinite
    not actually or habitually but only potentially (a.2); contingent
    things directly by sense, indirectly by the intellect, which knows
    their universal and necessary reasons (a.3); and future things not in
    themselves but in their causes (a.4).  Texts are in
    summa/data/prima_pars/q086.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum intellectus noster cognoscat singularia.
%
%   "Knows material singulars" is taken as St Thomas denies it: directly
%   and primarily.  Indirectly, by reflection on the phantasms, it knows
%   them (second conclusion), and the replies grant the objections there.

conclusio(st(i, 86, 1), prop(e, intellectus_noster, knowing_material_singulars)).
conclusio(st(i, 86, 1), prop(a, intellectus_noster, knowing_material_singulars_indirectly_by_reflection)).

ratio(st(i, 86, 1), obj(1),
      [ quicumque_cognoscit_compositionem_cognoscit_extrema - prop(a, knowing_the_composition_socrates_is_a_man, knowing_material_singulars),
        intellectus_cognoscit_hanc_compositionem_socrates_est_homo - prop(a, intellectus_noster, knowing_the_composition_socrates_is_a_man) ],
      prop(a, intellectus_noster, knowing_material_singulars)).
ratio(st(i, 86, 1), obj(2),
      [ actus_sunt_circa_singularia - prop(a, directing_to_action, knowing_material_singulars),
        intellectus_practicus_dirigit_ad_agendum - prop(a, intellectus_noster, directing_to_action) ],
      prop(a, intellectus_noster, knowing_material_singulars)).
ratio(st(i, 86, 1), obj(3),
      [ qui_cognoscit_singulare_quod_est_ipse_cognoscit_singularia - prop(a, understanding_itself_which_is_a_singular, knowing_material_singulars),
        intellectus_intelligit_seipsum_qui_est_quoddam_singulare - prop(a, intellectus_noster, understanding_itself_which_is_a_singular) ],
      prop(a, intellectus_noster, knowing_material_singulars)).
ratio(st(i, 86, 1), obj(4),
      [ quidquid_potest_virtus_inferior_potest_superior - prop(a, a_higher_power_than_sense, knowing_material_singulars),
        intellectus_est_virtus_superior_sensu_qui_cognoscit_singulare - prop(a, intellectus_noster, a_higher_power_than_sense) ],
      prop(a, intellectus_noster, knowing_material_singulars)).
ratio(st(i, 86, 1), sed_contra,
      [ universale_secundum_rationem_singulare_secundum_sensum - prop(e, intellectus_noster, knowing_material_singulars) ],
      prop(e, intellectus_noster, knowing_material_singulars)).
%   The principle of singularity in material things is individual matter,
%   and our intellect understands by abstracting the species from such
%   matter; what is abstracted from individual matter is the universal.
ratio(st(i, 86, 1), respondeo(1),
      [ quod_a_materia_individuali_abstrahitur_est_universale - prop(e, understanding_by_abstracting_the_species_from_individual_matter, knowing_material_singulars),
        intellectus_intelligit_abstrahendo_speciem_ab_huiusmodi_materia - prop(a, intellectus_noster, understanding_by_abstracting_the_species_from_individual_matter) ],
      prop(e, intellectus_noster, knowing_material_singulars)).
%   Indirectly, and as it were by reflection: even after abstracting the
%   species it understands actually only by turning to the phantasms, in
%   which it understands the species, and the phantasms are of
%   singulars.
ratio(st(i, 86, 1), respondeo(2),
      [ non_potest_actu_intelligere_nisi_convertendo_se_ad_phantasmata - prop(a, intellectus_noster, understanding_the_species_only_by_turning_to_the_phantasms),
        indirecte_autem_singularia_quorum_sunt_phantasmata - prop(a, understanding_the_species_only_by_turning_to_the_phantasms, knowing_material_singulars_indirectly_by_reflection) ],
      prop(a, intellectus_noster, knowing_material_singulars_indirectly_by_reflection)).
%   Ad 3: the singular is repugnant to intelligibility not as singular
%   but as material, for nothing is understood save immaterially; an
%   immaterial singular such as the intellect is intelligible.
ratio(st(i, 86, 1), ad(3),
      [ singulare_repugnat_intelligibilitati_inquantum_est_materiale - prop(e, intellectus_noster, knowing_material_singulars),
        si_sit_aliquod_singulare_immateriale_sicut_intellectus - prop(a, intellectus_noster, understanding_itself_which_is_a_singular) ],
      prop(o, understanding_itself_which_is_a_singular, knowing_material_singulars)).

%   Ad 1: it knows Socrates indirectly, through the phantasm, and so
%   forms the proposition (respondeo).
solutio(st(i, 86, 1), 1, distinguo(quicumque_cognoscit_compositionem_cognoscit_extrema, sensus(indirecte_per_reflexionem_ad_phantasmata), sensus(directe_et_primo))).
%   Ad 2: the universal reason of the practical intellect moves only
%   through the particular apprehension of the sensitive part.
solutio(st(i, 86, 1), 2, distinguo(actus_sunt_circa_singularia, sensus(mediante_particulari_apprehensione_sensitivae_partis), sensus(per_solam_rationem_universalem_intellectus_practici))).
solutio(st(i, 86, 1), 3, nego(qui_cognoscit_singulare_quod_est_ipse_cognoscit_singularia)).
%   Ad 4: the higher power can do what the lower can, but in a more
%   eminent way: what sense knows materially and concretely (the
%   singular), the intellect knows immaterially and abstractly (the
%   universal).
solutio(st(i, 86, 1), 4, distinguo(quidquid_potest_virtus_inferior_potest_superior, sensus(eminentiori_modo_immaterialiter_et_abstracte), sensus(eodem_modo_materialiter_et_concrete))).

st_cite(quicumque_cognoscit_compositionem_cognoscit_extrema, 'quicumque enim cognoscit compositionem, cognoscit extrema compositionis', 'for whoever knows composition, knows the terms of composition').
st_cite(intellectus_cognoscit_hanc_compositionem_socrates_est_homo, 'sed intellectus noster cognoscit hanc compositionem. Socrates est homo, eius enim est propositionem formare', 'but our intellect knows this composition; "Socrates is a man": for it belongs to the intellect to form a proposition').
st_cite(actus_sunt_circa_singularia, 'sed actus sunt circa singularia', 'but action has relation to singular things').
st_cite(intellectus_practicus_dirigit_ad_agendum, 'intellectus practicus dirigit ad agendum', 'the practical intellect directs to action').
st_cite(qui_cognoscit_singulare_quod_est_ipse_cognoscit_singularia, '(implicitum:) qui cognoscit aliquod singulare, cognoscit singularia', '(implicit:) what knows some singular knows singulars').
st_cite(intellectus_intelligit_seipsum_qui_est_quoddam_singulare, 'intellectus noster intelligit seipsum. Ipse autem est quoddam singulare, alioquin non haberet aliquem actum; actus enim singularium sunt', 'our intellect understands itself. But in itself it is a singular, otherwise it would have no action of its own; for actions belong to singulars').
st_cite(quidquid_potest_virtus_inferior_potest_superior, 'quidquid potest virtus inferior, potest superior. Sed sensus cognoscit singulare', 'a superior power can do whatever is done by an inferior power. But sense knows the singular').
st_cite(intellectus_est_virtus_superior_sensu_qui_cognoscit_singulare, '(implicitum:) intellectus est virtus superior sensu', '(implicit:) the intellect is a power superior to sense').
st_cite(universale_secundum_rationem_singulare_secundum_sensum, 'dicit philosophus, in I Physic., quod universale secundum rationem est notum, singulare autem secundum sensum', 'the Philosopher says (Phys. i, 5), that "the universal is known by reason; and the singular is known by sense"').
st_cite(quod_a_materia_individuali_abstrahitur_est_universale, 'principium singularitatis in rebus materialibus est materia individualis ... quod autem a materia individuali abstrahitur, est universale', 'the principle of singularity in material things is individual matter ... now what is abstracted from individual matter is the universal').
st_cite(intellectus_intelligit_abstrahendo_speciem_ab_huiusmodi_materia, 'intellectus autem noster, sicut supra dictum est, intelligit abstrahendo speciem intelligibilem ab huiusmodi materia', 'whereas our intellect, as we have said above, understands by abstracting the intelligible species from such matter').
st_cite(non_potest_actu_intelligere_nisi_convertendo_se_ad_phantasmata, 'etiam postquam species intelligibiles abstraxit, non potest secundum eas actu intelligere nisi convertendo se ad phantasmata, in quibus species intelligibiles intelligit', 'even after abstracting the intelligible species, the intellect, in order to understand, needs to turn to the phantasms in which it understands the species').
st_cite(indirecte_autem_singularia_quorum_sunt_phantasmata, 'sic igitur ipsum universale per speciem intelligibilem directe intelligit; indirecte autem singularia, quorum sunt phantasmata', 'therefore it understands the universal directly through the intelligible species, and indirectly the singular represented by the phantasm').
st_cite(singulare_repugnat_intelligibilitati_inquantum_est_materiale, 'singulare non repugnat intelligibilitati inquantum est singulare, sed inquantum est materiale, quia nihil intelligitur nisi immaterialiter', 'intelligibility is incompatible with the singular not as such, but as material, for nothing can be understood otherwise than immaterially').
st_cite(si_sit_aliquod_singulare_immateriale_sicut_intellectus, 'et ideo si sit aliquod singulare immateriale, sicut est intellectus, hoc non repugnat intelligibilitati', 'therefore if there be an immaterial singular such as the intellect, there is no reason why it should not be intelligible').

%   ================================================================
%   a.2  Utrum intellectus noster possit cognoscere infinita.
%
%   "Can know the infinite" is taken as St Thomas denies it: actually or
%   habitually.  Potentially, taking one after another, it can (second
%   conclusion).

conclusio(st(i, 86, 2), prop(e, intellectus_noster, able_to_know_the_infinite)).
conclusio(st(i, 86, 2), prop(a, intellectus_noster, knowing_the_infinite_potentially)).

ratio(st(i, 86, 2), obj(1),
      [ deus_excedit_omnia_infinita - if(prop(a, intellectus_noster, able_to_know_god), prop(a, intellectus_noster, able_to_know_the_infinite)),
        intellectus_noster_potest_cognoscere_deum - prop(a, intellectus_noster, able_to_know_god) ],
      prop(a, intellectus_noster, able_to_know_the_infinite)).
ratio(st(i, 86, 2), obj(2),
      [ quorundam_generum_sunt_infinitae_species - prop(a, apt_by_nature_to_know_genera_and_species, able_to_know_the_infinite),
        intellectus_natus_est_cognoscere_genera_et_species - prop(a, intellectus_noster, apt_by_nature_to_know_genera_and_species) ],
      prop(a, intellectus_noster, able_to_know_the_infinite)).
ratio(st(i, 86, 2), obj(3),
      [ si_unum_corpus_non_impediret_aliud_infinita_corpora_in_uno_loco - if(prop(a, species_intelligibiles_nostri_intellectus, not_hindering_one_another_in_the_same_intellect), prop(a, intellectus_noster, able_to_know_the_infinite)),
        una_species_intelligibilis_non_prohibet_aliam - prop(a, species_intelligibiles_nostri_intellectus, not_hindering_one_another_in_the_same_intellect) ],
      prop(a, intellectus_noster, able_to_know_the_infinite)).
ratio(st(i, 86, 2), obj(4),
      [ virtus_infinita_potest_super_infinita - prop(a, infinite_in_power, able_to_know_the_infinite),
        intellectus_videtur_esse_potentia_infinita - prop(a, intellectus_noster, infinite_in_power) ],
      prop(a, intellectus_noster, able_to_know_the_infinite)).
ratio(st(i, 86, 2), sed_contra,
      [ infinitum_inquantum_est_infinitum_est_ignotum - prop(e, intellectus_noster, able_to_know_the_infinite) ],
      prop(e, intellectus_noster, able_to_know_the_infinite)).
%   Not actually, for the intellect knows actually at once only what it
%   knows by one species, and the infinite has no one species; nor
%   habitually, for in us habitual knowledge is caused by actual
%   consideration, and all the infinite would have to be counted.
ratio(st(i, 86, 2), respondeo(1),
      [ intellectus_non_potest_simul_actu_cognoscere_nisi_per_unam_speciem - prop(a, intellectus_noster, knowing_actually_only_through_one_species_and_habitually_only_from_actual_consideration),
        infinitum_non_habet_unam_speciem - prop(e, knowing_actually_only_through_one_species_and_habitually_only_from_actual_consideration, able_to_know_the_infinite) ],
      prop(e, intellectus_noster, able_to_know_the_infinite)).
%   Potentially, taking one after another: it never understands so many
%   that it cannot understand more.
ratio(st(i, 86, 2), respondeo(2),
      [ nunquam_intellectus_tot_intelligit_quin_possit_plura - prop(a, intellectus_noster, never_understanding_so_many_things_that_it_cannot_understand_more),
        in_intellectu_invenitur_infinitum_in_potentia - prop(a, never_understanding_so_many_things_that_it_cannot_understand_more, knowing_the_infinite_potentially) ],
      prop(a, intellectus_noster, knowing_the_infinite_potentially)).
%   Ad 1: God is infinite as a form unlimited by matter, and so knowable
%   in himself; in material things the infinite is so by privation of
%   formal termination, and matter without form is unknown.
ratio(st(i, 86, 2), ad(1),
      [ materia_sine_forma_ignota - prop(e, infinite_by_privation_of_formal_termination, knowable_in_itself),
        in_rebus_materialibus_infinitum_per_privationem_formalis_terminationis - prop(a, infinitum_materiale, infinite_by_privation_of_formal_termination) ],
      prop(e, infinitum_materiale, knowable_in_itself)).
%   Ad 3: the intelligible species enter our intellect successively, so
%   they are numbered and not infinite.
ratio(st(i, 86, 2), ad(3),
      [ oportet_numeratas_et_non_infinitas_species_esse - prop(e, entering_our_intellect_successively, infinite_in_number),
        species_intelligibiles_ingrediuntur_intellectum_successive - prop(a, species_intelligibiles_nostri_intellectus, entering_our_intellect_successively) ],
      prop(e, species_intelligibiles_nostri_intellectus, infinite_in_number)).

solutio(st(i, 86, 2), 1, nego(deus_excedit_omnia_infinita)).
%   Ad 2: species of numbers and figures not imagined are known only in
%   genus and in universal principles, potentially and confusedly.
solutio(st(i, 86, 2), 2, distinguo(quorundam_generum_sunt_infinitae_species, sensus(in_potentia_et_confuse_in_genere_et_principiis_universalibus), sensus(actu_vel_habitu_secundum_distinctam_cognitionem))).
solutio(st(i, 86, 2), 3, nego(si_unum_corpus_non_impediret_aliud_infinita_corpora_in_uno_loco)).
%   Ad 4: as the intellect is infinite in power, not being terminated by
%   corporeal matter, so it knows the infinite: the universal it knows
%   extends of itself to infinite individuals.
solutio(st(i, 86, 2), 4, distinguo(virtus_infinita_potest_super_infinita, sensus(secundum_quod_universale_ad_infinita_individua_se_extendit), sensus(actu_vel_habitu_secundum_distinctam_cognitionem))).

st_cite(deus_excedit_omnia_infinita, 'deus enim excedit omnia infinita ... ergo multo magis potest cognoscere omnia alia infinita', 'for God excels all infinite things ... much more, therefore, can our intellect know all other infinite things').
st_cite(intellectus_noster_potest_cognoscere_deum, 'sed intellectus noster potest cognoscere Deum, ut supra dictum est', 'but our intellect can know God, as we have said above').
st_cite(quorundam_generum_sunt_infinitae_species, 'sed quorundam generum sunt infinitae species, sicut numeri, proportionis et figurae', 'but there is an infinity of species in some genera, as in number, proportion, and figure').
st_cite(intellectus_natus_est_cognoscere_genera_et_species, 'intellectus noster natus est cognoscere genera et species', 'our intellect can naturally know "genera" and "species"').
st_cite(si_unum_corpus_non_impediret_aliud_infinita_corpora_in_uno_loco, 'si unum corpus non impediret aliud ab existendo in uno et eodem loco, nihil prohiberet infinita corpora in uno loco esse', 'if one body can coexist with another in the same place, there is nothing to prevent an infinite number of bodies being in one place').
st_cite(una_species_intelligibilis_non_prohibet_aliam, 'sed una species intelligibilis non prohibet aliam ab existendo simul in eodem intellectu, contingit enim multa scire in habitu', 'but one intelligible species can exist with another in the same intellect, for many things can be habitually known at the same time').
st_cite(virtus_infinita_potest_super_infinita, 'sed virtus infinita potest super infinita', 'but an infinite power has a capacity for an infinite object').
st_cite(intellectus_videtur_esse_potentia_infinita, 'intellectus, cum non sit virtus materiae corporalis, ut supra dictum est, videtur esse potentia infinita', 'as the intellect is not a corporeal faculty, as we have said, it appears to be an infinite power').
st_cite(infinitum_inquantum_est_infinitum_est_ignotum, 'dicitur in I Physic., quod infinitum, inquantum est infinitum, est ignotum', 'it is said (Phys. i, 4) that "the infinite, considered as such, is unknown"').
st_cite(intellectus_non_potest_simul_actu_cognoscere_nisi_per_unam_speciem, 'intellectus noster non potest simul actu cognoscere nisi quod per unam speciem cognoscit ... in nobis enim habitualis cognitio causatur ex actuali consideratione', 'our intellect cannot know actually at the same time, except what it knows through one species ... because in us habitual knowledge results from actual consideration').
st_cite(infinitum_non_habet_unam_speciem, 'infinitum autem non habet unam speciem ... et sic infinitum cognosci non posset actu, nisi omnes partes eius numerarentur, quod est impossibile ... unde non possemus habere habitum infinitorum secundum distinctam cognitionem, nisi consideravissemus omnia infinita', 'but the infinite is not represented by one species ... thus the infinite could not be known actually, unless all its parts were counted: which is impossible ... wherefore it would not be possible for us to have a habit of an infinity of things distinctly known, unless we had already considered the entire infinity thereof').
st_cite(nunquam_intellectus_tot_intelligit_quin_possit_plura, 'quia nunquam intellectus noster tot intelligit, quin possit plura intelligere', 'because never does our intellect understand so many things, that it cannot understand more').
st_cite(in_intellectu_invenitur_infinitum_in_potentia, 'et ideo in intellectu nostro invenitur infinitum in potentia, in accipiendo scilicet unum post aliud', 'therefore infinity is potentially in our mind through its considering successively one thing after another').
st_cite(materia_sine_forma_ignota, 'et quia forma secundum se nota est, materia autem sine forma ignota, inde est quod infinitum materiale est secundum se ignotum', 'and form being known in itself, whereas matter cannot be known without form, it follows that the material infinite is in itself unknowable').
st_cite(in_rebus_materialibus_infinitum_per_privationem_formalis_terminationis, 'Deus dicitur infinitus sicut forma quae non est terminata per aliquam materiam, in rebus autem materialibus aliquid dicitur infinitum per privationem formalis terminationis', 'God is called infinite, because He is a form unlimited by matter; whereas in material things, the term "infinite" is applied to that which is deprived of any formal term').
st_cite(oportet_numeratas_et_non_infinitas_species_esse, 'et ideo oportet numeratas, et non infinitas species esse in intellectu nostro', 'and therefore there must be a definite and not an infinite number of species in our intellect').
st_cite(species_intelligibiles_ingrediuntur_intellectum_successive, 'sed species intelligibiles ingrediuntur intellectum nostrum successive, quia non multa simul actu intelliguntur', 'on the other hand, the intelligible species enter into our intellect successively; since many things cannot be actually understood at the same time').

%   ================================================================
%   a.3  Utrum intellectus sit cognoscitivus contingentium.

conclusio(st(i, 86, 3), prop(a, intellectus_noster, knowing_contingent_things)).
conclusio(st(i, 86, 3), prop(a, intellectus_noster, knowing_the_universal_and_necessary_reasons_of_contingent_things)).

ratio(st(i, 86, 3), obj(1),
      [ intellectus_sapientia_et_scientia_non_sunt_contingentium - prop(a, intellectus_noster, of_necessary_things_only),
        quod_est_necessariorum_tantum_non_cognoscit_contingentia - prop(e, of_necessary_things_only, knowing_contingent_things) ],
      prop(e, intellectus_noster, knowing_contingent_things)).
ratio(st(i, 86, 3), obj(2),
      [ quae_quandoque_sunt_et_quandoque_non_tempore_mensurantur - prop(a, knowing_contingent_things, knowing_what_is_measured_by_time),
        intellectus_a_tempore_abstrahit - prop(e, intellectus_noster, knowing_what_is_measured_by_time) ],
      prop(e, intellectus_noster, knowing_contingent_things)).
ratio(st(i, 86, 3), sed_contra,
      [ omnis_scientia_est_in_intellectu - prop(a, intellectus_noster, the_subject_of_all_science),
        quaedam_scientiae_sunt_de_contingentibus - prop(a, the_subject_of_all_science, knowing_contingent_things) ],
      prop(a, intellectus_noster, knowing_contingent_things)).
%   Contingent things as such are singulars, known directly by sense and
%   indirectly by the intellect.
ratio(st(i, 86, 3), respondeo(1),
      [ sensus_singularium_quorum_indirecte_est_intellectus - prop(a, intellectus_noster, knowing_material_singulars_indirectly_by_reflection),
        contingentia_prout_sunt_contingentia_cognoscuntur_indirecte_ab_intellectu - prop(a, knowing_material_singulars_indirectly_by_reflection, knowing_contingent_things) ],
      prop(a, intellectus_noster, knowing_contingent_things)).
%   Contingency is from matter, necessity from form, and the universal
%   is taken by abstracting the form from particular matter; the
%   intellect is of itself and directly of universals.
ratio(st(i, 86, 3), respondeo(2),
      [ per_se_et_directe_intellectus_est_universalium - prop(a, intellectus_noster, of_universals_of_itself_and_directly),
        rationes_universales_et_necessariae_contingentium_cognoscuntur_per_intellectum - prop(a, of_universals_of_itself_and_directly, knowing_the_universal_and_necessary_reasons_of_contingent_things) ],
      prop(a, intellectus_noster, knowing_the_universal_and_necessary_reasons_of_contingent_things)).

%   Ad obiecta: understanding and science are of necessary things as to
%   the universal reasons of what they know, not as to the things
%   themselves; and the intellect abstracts from time as to what it
%   knows directly, but knows contingent things indirectly.
solutio(st(i, 86, 3), 1, distinguo(intellectus_sapientia_et_scientia_non_sunt_contingentium, sensus(quantum_ad_rationes_universales_scibilium), sensus(quantum_ad_ipsas_res))).
solutio(st(i, 86, 3), 2, distinguo(intellectus_a_tempore_abstrahit, sensus(quantum_ad_ea_quae_directe_cognoscit), sensus(quantum_ad_ea_quae_indirecte_cognoscit))).

st_cite(intellectus_sapientia_et_scientia_non_sunt_contingentium, 'ut dicitur in VI Ethic., intellectus et sapientia et scientia non sunt contingentium, sed necessariorum', 'as the Philosopher says (Ethic. vi, 6), the objects of understanding, wisdom and knowledge are not contingent, but necessary things').
st_cite(quod_est_necessariorum_tantum_non_cognoscit_contingentia, '(implicitum:) quod non est contingentium, sed necessariorum, non est cognoscitivum contingentium', '(implicit:) what is not of contingent but of necessary things does not know contingent things').
st_cite(quae_quandoque_sunt_et_quandoque_non_tempore_mensurantur, 'ea quae quandoque sunt et quandoque non sunt, tempore mensurantur ... proprium contingentium sit quandoque esse et quandoque non esse', '"what sometimes is and sometimes is not, is measured by time" ... it is proper to a contingent thing sometime to be and sometime not to be').
st_cite(intellectus_a_tempore_abstrahit, 'intellectus autem a tempore abstrahit, sicut et ab aliis conditionibus materiae', 'now the intellect abstracts from time, and from other material conditions').
st_cite(omnis_scientia_est_in_intellectu, 'omnis scientia est in intellectu', 'all knowledge is in the intellect').
st_cite(quaedam_scientiae_sunt_de_contingentibus, 'sed quaedam scientiae sunt de contingentibus; sicut scientiae morales ... et etiam scientiae naturales, quantum ad partem quae tractat de generabilibus et corruptibilibus', 'but some sciences are of the contingent things, as the moral sciences ... and again, the natural sciences in as far as they relate to things generated and corruptible').
st_cite(sensus_singularium_quorum_indirecte_est_intellectus, 'sensus autem singularium, quorum etiam indirecte quodammodo est intellectus', 'while the object of sense is the singular, which in a certain way is the indirect object of the intellect').
st_cite(contingentia_prout_sunt_contingentia_cognoscuntur_indirecte_ab_intellectu, 'sic igitur contingentia, prout sunt contingentia, cognoscuntur directe quidem sensu, indirecte autem ab intellectu', 'therefore the contingent, considered as such, is known directly by sense and indirectly by the intellect').
st_cite(per_se_et_directe_intellectus_est_universalium, 'dictum autem est supra quod per se et directe intellectus est universalium', 'moreover it was laid down above that the intellect of itself and directly has the universal for its object').
st_cite(rationes_universales_et_necessariae_contingentium_cognoscuntur_per_intellectum, 'necessitas autem consequitur rationem formae ... ratio autem universalis accipitur secundum abstractionem formae a materia particulari ... rationes autem universales et necessariae contingentium cognoscuntur per intellectum', 'whereas necessity results from form ... whereas the universal comes from the abstraction of the form from the particular matter ... while the universal and necessary principles of contingent things are known only by the intellect').

%   ================================================================
%   a.4  Utrum intellectus noster cognoscat futura.
%
%   "Knows the future" is taken as St Thomas denies it: in itself, which
%   belongs to God alone.  In their causes future things can be known by
%   us (second conclusion).

conclusio(st(i, 86, 4), prop(e, intellectus_noster, knowing_future_things)).
conclusio(st(i, 86, 4), prop(a, intellectus_noster, knowing_future_things_in_their_causes)).

ratio(st(i, 86, 4), obj(1),
      [ species_se_habent_indifferenter_ad_omne_tempus - prop(a, knowing_by_species_indifferent_to_all_time, knowing_future_things),
        intellectus_cognoscit_per_species_quae_abstrahunt_ab_hic_et_nunc - prop(a, intellectus_noster, knowing_by_species_indifferent_to_all_time) ],
      prop(a, intellectus_noster, knowing_future_things)).
ratio(st(i, 86, 4), obj(2),
      [ homo_alienatus_a_sensibus_futura_cognoscit - prop(a, more_vigorous_when_withdrawn_from_the_senses, knowing_future_things),
        quando_alienatur_a_sensibus_magis_viget_intellectu - prop(a, intellectus_noster, more_vigorous_when_withdrawn_from_the_senses) ],
      prop(a, intellectus_noster, knowing_future_things)).
ratio(st(i, 86, 4), obj(3),
      [ quaedam_animalia_cognoscunt_quaedam_futura - prop(a, more_efficacious_in_knowing_than_any_brute, knowing_future_things),
        cognitio_intellectiva_efficacior_quam_brutorum - prop(a, intellectus_noster, more_efficacious_in_knowing_than_any_brute) ],
      prop(a, intellectus_noster, knowing_future_things)).
ratio(st(i, 86, 4), sed_contra,
      [ futura_nullo_potest_scire_nuntio - prop(e, intellectus_noster, knowing_future_things) ],
      prop(e, intellectus_noster, knowing_future_things)).
%   Future things in themselves are known by God alone, to whom they are
%   present, since his eternal glance is borne over the whole course of
%   time at once.
ratio(st(i, 86, 4), respondeo(1),
      [ in_seipsis_futura_cognosci_non_possunt_nisi_a_deo - prop(e, lacking_an_eternal_glance_over_the_whole_course_of_time, knowing_future_things),
        intellectus_noster_non_habet_aeternum_intuitum - prop(a, intellectus_noster, lacking_an_eternal_glance_over_the_whole_course_of_time) ],
      prop(e, intellectus_noster, knowing_future_things)).
%   In their causes we can know them: with certainty where they follow
%   of necessity, by conjecture where they follow for the most part.
ratio(st(i, 86, 4), respondeo(2),
      [ rationes_futurorum_possunt_esse_universales_et_intellectu_perceptibiles - prop(a, intellectus_noster, perceiving_the_universal_reasons_of_future_things),
        prout_sunt_in_suis_causis_cognosci_possunt_a_nobis - prop(a, perceiving_the_universal_reasons_of_future_things, knowing_future_things_in_their_causes) ],
      prop(a, intellectus_noster, knowing_future_things_in_their_causes)).
%   Ad 3: brute animals have nothing above the imagination to order the
%   phantasms, so their imagination follows the heavenly impression
%   wholly; what is more efficacious in knowing does not therefore know
%   the future in itself.
ratio(st(i, 86, 4), ad(3),
      [ futura_in_seipsis_non_cognoscuntur_ab_intellectu_humano - prop(e, intellectus_noster, knowing_future_things),
        cognitio_intellectiva_hominis_efficacior_concessa - prop(a, intellectus_noster, more_efficacious_in_knowing_than_any_brute) ],
      prop(o, more_efficacious_in_knowing_than_any_brute, knowing_future_things)).

%   Ad 1: the argument holds of the knowledge through the universal
%   reasons of the causes.
solutio(st(i, 86, 4), 1, distinguo(species_se_habent_indifferenter_ad_omne_tempus, sensus(per_rationes_universales_causarum), sensus(in_seipsis))).
%   Ad 2: withdrawn from the senses the soul knows the future not by its
%   own nature but by the impression of higher causes, spiritual and
%   corporeal.
solutio(st(i, 86, 4), 2, distinguo(homo_alienatus_a_sensibus_futura_cognoscit, sensus(per_impressionem_aliquarum_causarum_superiorum), sensus(secundum_naturam_animae))).
solutio(st(i, 86, 4), 3, nego(quaedam_animalia_cognoscunt_quaedam_futura)).

st_cite(species_se_habent_indifferenter_ad_omne_tempus, 'et ita se habent indifferenter ad omne tempus. Sed potest cognoscere praesentia. Ergo potest cognoscere futura', 'and related indifferently to all time. But it can know the present. Therefore it can know the future').
st_cite(intellectus_cognoscit_per_species_quae_abstrahunt_ab_hic_et_nunc, 'intellectus enim noster cognoscit per species intelligibiles, quae abstrahunt ab hic et nunc', 'for our intellect knows by means of intelligible species abstracted from the "here" and "now"').
st_cite(homo_alienatus_a_sensibus_futura_cognoscit, 'homo quando alienatur a sensibus, aliqua futura cognoscere potest; ut patet in dormientibus et phreneticis', 'man, while his senses are in suspense, can know some future things, as in sleep, and in frenzy').
st_cite(quando_alienatur_a_sensibus_magis_viget_intellectu, 'sed quando alienatur a sensibus, magis viget intellectu', 'but the intellect is freer and more vigorous when removed from sense').
st_cite(quaedam_animalia_cognoscunt_quaedam_futura, 'sed quaedam animalia sunt quae cognoscunt quaedam futura; sicut corniculae frequenter crocitantes significant pluviam mox futuram. Ergo multo magis', 'but some animals know the future; thus crows by their frequent cawing foretell rain. Therefore much more').
st_cite(cognitio_intellectiva_efficacior_quam_brutorum, 'cognitio intellectiva hominis efficacior est quam cognitio quaecumque brutorum animalium', 'the intellectual knowledge of man is superior to any knowledge of brutes').
st_cite(futura_nullo_potest_scire_nuntio, 'dicitur Eccle. VIII, multa hominis afflictio, qui ignorat praeterita, et futura nullo potest scire nuntio', 'it is written (Eccles. 8:6,7), "There is a great affliction for man, because he is ignorant of things past; and things to come he cannot know by any messenger"').
st_cite(in_seipsis_futura_cognosci_non_possunt_nisi_a_deo, 'in seipsis quidem futura cognosci non possunt nisi a Deo; cui etiam sunt praesentia dum in cursu rerum sunt futura, inquantum eius aeternus intuitus simul fertur supra totum temporis cursum', 'the future cannot be known in itself save by God alone; to Whom even that is present which in the course of events is future, forasmuch as from eternity His glance embraces the whole course of time').
st_cite(intellectus_noster_non_habet_aeternum_intuitum, '(implicitum:) intellectus humanus non habet aeternum intuitum qui simul fertur supra totum temporis cursum', '(implicit:) the human intellect has no eternal glance embracing the whole course of time').
st_cite(rationes_futurorum_possunt_esse_universales_et_intellectu_perceptibiles, 'rationes autem futurorum possunt esse universales, et intellectu perceptibiles, et de eis etiam possunt esse scientiae', 'but the principles of future things may be universal; and thus they may enter the domain of the intellect and become the objects of science').
st_cite(prout_sunt_in_suis_causis_cognosci_possunt_a_nobis, 'sed prout sunt in suis causis, cognosci possunt etiam a nobis', 'but forasmuch as it exists in its cause, the future can be known by us also').
st_cite(futura_in_seipsis_non_cognoscuntur_ab_intellectu_humano, '(implicitum:) intellectus humanus futura in seipsis non cognoscit, sed animalia bruta non habent aliquid supra phantasiam quod ordinet phantasmata ... et ideo phantasia brutorum animalium totaliter sequitur impressionem caelestem', '(implicit:) the human intellect does not know the future in itself; but brute animals have no power above the imagination wherewith to regulate it ... and therefore their imagination follows entirely the influence of the heavenly bodies').
st_cite(cognitio_intellectiva_hominis_efficacior_concessa, '(implicitum:) esto quod cognitio intellectiva hominis efficacior sit quam cognitio brutorum', '(implicit:) granted that the intellectual knowledge of man is superior to that of brutes').
