/*  summa/prima_pars/q096.pl -- I q.96, the mastership which belonged to
    man in the state of innocence.

    De dominio quod competebat homini in statu innocentiae: man was
    master over the animals (a.1); over every creature not made to the
    image of God, by command over the animals and by use over plants
    and inanimate things, but not over the angels (a.2); there would
    have been inequality among men (a.3); and man could have been
    master of man, not as of a slave, but as one who directs free men
    (a.4).  Texts are in summa/data/prima_pars/q096.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum Adam in statu innocentiae animalibus dominabatur.

conclusio(st(i, 96, 1), prop(a, homo_in_statu_innocentiae, master_over_the_animals)).

ratio(st(i, 96, 1), obj(1),
      [ ministerio_angelorum_animalia_sunt_adducta_ad_adam - prop(a, homo_in_statu_innocentiae, one_to_whom_the_animals_were_brought_by_the_ministry_of_angels),
        non_fuisset_necessarium_angelorum_ministerium - prop(e, one_to_whom_the_animals_were_brought_by_the_ministry_of_angels, master_over_the_animals) ],
      prop(e, homo_in_statu_innocentiae, master_over_the_animals)).
ratio(st(i, 96, 1), obj(2),
      [ multa_animalia_naturaliter_ad_invicem_discordant - prop(a, homo_in_statu_innocentiae, one_whose_subjects_would_include_animals_hostile_to_one_another),
        ea_quae_ad_invicem_discordant_non_recte_sub_uno_dominio_congregantur - prop(e, one_whose_subjects_would_include_animals_hostile_to_one_another, master_over_the_animals) ],
      prop(e, homo_in_statu_innocentiae, master_over_the_animals)).
ratio(st(i, 96, 1), obj(3),
      [ homini_ante_peccatum_non_indigenti - prop(e, homo_in_statu_innocentiae, in_need_of_the_animals),
        usus_dominii_supponit_indigentiam - prop(a, using_his_mastership_over_the_animals, in_need_of_the_animals) ],
      prop(e, homo_in_statu_innocentiae, using_his_mastership_over_the_animals)).
ratio(st(i, 96, 1), obj(4),
      [ proprium_domini_esse_videtur_praecipere - prop(a, master_over_the_animals, one_who_rightly_commands_the_animals),
        praeceptum_non_recte_fertur_nisi_ad_habentem_rationem - prop(e, homo_in_statu_innocentiae, one_who_rightly_commands_the_animals) ],
      prop(e, homo_in_statu_innocentiae, master_over_the_animals)).
ratio(st(i, 96, 1), sed_contra,
      [ praesit_piscibus_maris_et_volatilibus_caeli - prop(a, homo_in_statu_innocentiae, master_over_the_animals) ],
      prop(a, homo_in_statu_innocentiae, master_over_the_animals)).
%   Disobedience to man of what should be subject to him came as the
%   punishment of his disobedience to God; before it, nothing
%   naturally subject to him resisted him; and all animals are
%   naturally subject to man.
ratio(st(i, 96, 1), respondeo(1),
      [ nihil_ei_repugnabat_quod_naturaliter_deberet_ei_esse_subiectum - prop(a, homo_in_statu_innocentiae, one_whom_nothing_naturally_subject_to_him_disobeyed),
        omnia_animalia_sunt_homini_naturaliter_subiecta - prop(a, one_whom_nothing_naturally_subject_to_him_disobeyed, master_over_the_animals) ],
      prop(a, homo_in_statu_innocentiae, master_over_the_animals)).
%   The third proof: the other animals have a participated prudence for
%   particular acts, man a universal prudence; and what is by
%   participation is subject to what is by essence and universally.
ratio(st(i, 96, 1), respondeo(2),
      [ in_homine_invenitur_universalis_prudentia - prop(a, homo_in_statu_innocentiae, possessing_a_universal_prudence),
        omne_quod_est_per_participationem_subditur_ei_quod_est_per_essentiam - prop(a, possessing_a_universal_prudence, master_over_the_animals) ],
      prop(a, homo_in_statu_innocentiae, master_over_the_animals)).
%   Ad 1: a higher power can do in subjects what a lower cannot, such as
%   gathering all the animals at once; that does not take away man's
%   mastership.
ratio(st(i, 96, 1), ad(1),
      [ aliquis_effectus_poterat_fieri_virtute_angelica - prop(i, one_to_whom_the_animals_were_brought_by_the_ministry_of_angels, master_over_the_animals) ],
      prop(i, one_to_whom_the_animals_were_brought_by_the_ministry_of_angels, master_over_the_animals)).
%   Ad 2: there would have been natural antipathy between some animals,
%   yet they would not on that account be excepted from man's
%   mastership, as they are not now from God's.
ratio(st(i, 96, 1), ad(2),
      [ nec_tamen_propter_hoc_subtraherentur_dominio_hominis - prop(i, one_whose_subjects_would_include_animals_hostile_to_one_another, master_over_the_animals) ],
      prop(i, one_whose_subjects_would_include_animals_hostile_to_one_another, master_over_the_animals)).
%   Ad 3: man had no bodily need of animals, but needed them for an
%   experimental knowledge of their natures, signified by his naming
%   them.
ratio(st(i, 96, 1), ad(3),
      [ indigebant_eis_ad_experimentalem_cognitionem - prop(a, homo_in_statu_innocentiae, in_need_of_the_animals_for_experimental_knowledge_of_their_natures),
        deus_ad_eum_animalia_adduxit_ut_eis_nomina_imponeret - prop(a, in_need_of_the_animals_for_experimental_knowledge_of_their_natures, using_his_mastership_over_the_animals) ],
      prop(a, homo_in_statu_innocentiae, using_his_mastership_over_the_animals)).
%   Ad 4: the animals have a participation of prudence by natural
%   estimation, so all would have obeyed man of their own accord.
ratio(st(i, 96, 1), ad(4),
      [ omnia_animalia_per_seipsa_homini_obedivissent - prop(a, homo_in_statu_innocentiae, one_who_rightly_commands_the_animals) ],
      prop(a, homo_in_statu_innocentiae, one_who_rightly_commands_the_animals)).

solutio(st(i, 96, 1), 1, nego(non_fuisset_necessarium_angelorum_ministerium)).
solutio(st(i, 96, 1), 2, nego(ea_quae_ad_invicem_discordant_non_recte_sub_uno_dominio_congregantur)).
solutio(st(i, 96, 1), 3, distinguo(homini_ante_peccatum_non_indigenti, sensus(ad_necessitatem_corporalem), sensus(ad_experimentalem_cognitionem_de_naturis_eorum))).
solutio(st(i, 96, 1), 4, nego(praeceptum_non_recte_fertur_nisi_ad_habentem_rationem)).

st_cite(ministerio_angelorum_animalia_sunt_adducta_ad_adam, 'dicit enim Augustinus, IX super Gen. ad Litt., quod ministerio Angelorum animalia sunt adducta ad Adam, ut eis nomina imponeret', 'for Augustine says (Gen. ad lit. ix, 14), that the animals were brought to Adam, under the direction of the angels, to receive their names from him').
st_cite(non_fuisset_necessarium_angelorum_ministerium, 'non autem fuisset ibi necessarium Angelorum ministerium, si homo per seipsum animalibus dominabatur', 'but the angels need not have intervened thus, if man himself were master over the animals').
st_cite(multa_animalia_naturaliter_ad_invicem_discordant, 'sed multa animalia naturaliter ad invicem discordant, sicut ovis et lupus', 'but many animals are hostile to one another, as the sheep and the wolf').
st_cite(ea_quae_ad_invicem_discordant_non_recte_sub_uno_dominio_congregantur, 'ea quae ad invicem discordant, non recte sub uno dominio congregantur', 'it is unfitting that elements hostile to one another should be brought under the mastership of one').
st_cite(homini_ante_peccatum_non_indigenti, 'homini ante peccatum non indigenti, Deus animalium dominationem dedit', '"God gave man mastership over the animals, although before sin he had no need of them').
st_cite(usus_dominii_supponit_indigentiam, '(implicitum:) usus dominii super animalia non competit nisi indigenti', '(implicit:) the use of mastership over the animals belongs only to one in need of them').
st_cite(proprium_domini_esse_videtur_praecipere, 'proprium domini esse videtur praecipere', 'it is proper to a master to command').
st_cite(praeceptum_non_recte_fertur_nisi_ad_habentem_rationem, 'sed praeceptum non recte fertur nisi ad habentem rationem. Ergo homo non habebat dominium super animalia irrationalia', 'but a command is not given rightly save to a rational being. Therefore man had no mastership over the irrational animals').
st_cite(praesit_piscibus_maris_et_volatilibus_caeli, 'dicitur Gen. I, de homine, praesit piscibus maris, et volatilibus caeli, et bestiis terrae', 'it is written (Gn. 1:26): "Let him have dominion over the fishes of the sea, and the birds of the air, and the beasts of the earth"').
st_cite(nihil_ei_repugnabat_quod_naturaliter_deberet_ei_esse_subiectum, 'et ideo in statu innocentiae, ante inobedientiam praedictam, nihil ei repugnabat quod naturaliter deberet ei esse subiectum', 'therefore in the state of innocence, before man had disobeyed, nothing disobeyed him that was naturally subject to him').
st_cite(omnia_animalia_sunt_homini_naturaliter_subiecta, 'omnia autem animalia sunt homini naturaliter subiecta', 'now all animals are naturally subject to man').
st_cite(in_homine_invenitur_universalis_prudentia, 'in homine autem invenitur universalis prudentia, quae est ratio omnium agibilium', 'whereas man possesses a universal prudence as regards all practical matters').
st_cite(omne_quod_est_per_participationem_subditur_ei_quod_est_per_essentiam, 'omne autem quod est per participationem, subditur ei quod est per essentiam et universaliter. Unde patet quod naturalis est subiectio aliorum animalium ad hominem', 'now whatever is participated is subject to what is essential and universal. Therefore the subjection of other animals to man is proved to be natural').
st_cite(aliquis_effectus_poterat_fieri_virtute_angelica, 'unde aliquis effectus poterat fieri circa animalia virtute angelica, qui non poterat fieri potestate humana; scilicet quod statim omnia animalia congregarentur', 'therefore certain things in regard to animals could be done by angels, which could not be done by man; for instance, the rapid gathering together of all the animals').
st_cite(nec_tamen_propter_hoc_subtraherentur_dominio_hominis, 'nec tamen propter hoc subtraherentur dominio hominis; sicut nec nunc propter hoc subtrahuntur dominio Dei', 'they would not, however, on this account have been excepted from the mastership of man: as neither at present are they for that reason excepted from the mastership of God').
st_cite(indigebant_eis_ad_experimentalem_cognitionem, 'indigebant tamen eis ad experimentalem cognitionem sumendam de naturis eorum', 'but man needed animals in order to have experimental knowledge of their natures').
st_cite(deus_ad_eum_animalia_adduxit_ut_eis_nomina_imponeret, 'quod significatum est per hoc, quod Deus ad eum animalia adduxit, ut eis nomina imponeret, quae eorum naturas designant', 'this is signified by the fact that God led the animals to man, that he might give them names expressive of their respective natures').
st_cite(omnia_animalia_per_seipsa_homini_obedivissent, 'et sic tunc omnia animalia per seipsa homini obedivissent, sicut nunc quaedam domestica ei obediunt', 'so all animals would have obeyed man of their own accord, as in the present state some domestic animals obey him').

%   ================================================================
%   a.2  Utrum homo habuisset dominium super omnes alias creaturas.

%   Man contains all things in a certain sense, and is master of other
%   things as he is master of what is in himself: of reason, which
%   likens him to the angels, he is not master, it being the master in
%   him; of the sensitive powers by command; of the natural powers and
%   the body by use.
conclusio(st(i, 96, 2), prop(e, homo_in_statu_innocentiae, master_over_the_angels)).
conclusio(st(i, 96, 2), prop(a, homo_in_statu_innocentiae, master_over_the_animals_by_commanding_them)).
conclusio(st(i, 96, 2), prop(a, homo_in_statu_innocentiae, master_over_plants_and_inanimate_things)).
conclusio(st(i, 96, 2), prop(a, homo_in_statu_innocentiae, master_over_every_creature_not_made_to_the_image_of_god)).

ratio(st(i, 96, 2), obj(1),
      [ materia_corporalis_non_obedivisset_ad_nutum_etiam_sanctis_angelis - prop(e, homo_in_statu_innocentiae, one_whom_corporeal_matter_obeys_at_his_nod),
        implicitum_dominus_rerum_corporalium_habet_eas_obedientes_ad_nutum - prop(a, master_over_plants_and_inanimate_things, one_whom_corporeal_matter_obeys_at_his_nod) ],
      prop(e, homo_in_statu_innocentiae, master_over_plants_and_inanimate_things)).
ratio(st(i, 96, 2), obj(2),
      [ dominium_competit_homini_secundum_rationem - prop(a, master_over_plants_and_inanimate_things, one_whom_the_powers_of_plants_obey_as_obeying_reason),
        vires_plantarum_non_sunt_natae_obedire_rationi - prop(e, homo_in_statu_innocentiae, one_whom_the_powers_of_plants_obey_as_obeying_reason) ],
      prop(e, homo_in_statu_innocentiae, master_over_plants_and_inanimate_things)).
ratio(st(i, 96, 2), obj(3),
      [ quicumque_dominatur_alicui_rei_potest_illam_rem_mutare - prop(a, master_over_plants_and_inanimate_things, able_to_change_the_course_of_the_heavenly_bodies),
        homo_non_potuisset_mutare_cursum_caelestium_corporum - prop(e, homo_in_statu_innocentiae, able_to_change_the_course_of_the_heavenly_bodies) ],
      prop(e, homo_in_statu_innocentiae, master_over_plants_and_inanimate_things)).
%   St Thomas reads "every creature" as every creature not made to the
%   image of God.
ratio(st(i, 96, 2), sed_contra,
      [ praesit_universae_creaturae - prop(a, homo_in_statu_innocentiae, master_over_every_creature_not_made_to_the_image_of_god) ],
      prop(a, homo_in_statu_innocentiae, master_over_every_creature_not_made_to_the_image_of_god)).
ratio(st(i, 96, 2), respondeo(1),
      [ secundum_modum_quo_dominatur_his_quae_in_seipso_sunt - prop(a, homo_in_statu_innocentiae, master_over_other_things_as_over_what_is_in_himself),
        ratio_in_homine_habet_locum_dominantis - prop(e, master_over_other_things_as_over_what_is_in_himself, master_over_the_angels) ],
      prop(e, homo_in_statu_innocentiae, master_over_the_angels)).
ratio(st(i, 96, 2), respondeo(2),
      [ secundum_modum_quo_dominatur_his_quae_in_seipso_sunt - prop(a, homo_in_statu_innocentiae, master_over_other_things_as_over_what_is_in_himself),
        viribus_sensitivis_dominatur_anima_imperando - prop(a, master_over_other_things_as_over_what_is_in_himself, master_over_the_animals_by_commanding_them) ],
      prop(a, homo_in_statu_innocentiae, master_over_the_animals_by_commanding_them)).
ratio(st(i, 96, 2), respondeo(3),
      [ secundum_modum_quo_dominatur_his_quae_in_seipso_sunt - prop(a, homo_in_statu_innocentiae, master_over_other_things_as_over_what_is_in_himself),
        viribus_naturalibus_et_corpori_homo_dominatur_utendo - prop(a, master_over_other_things_as_over_what_is_in_himself, master_over_plants_and_inanimate_things) ],
      prop(a, homo_in_statu_innocentiae, master_over_plants_and_inanimate_things)).
ratio(st(i, 96, 2), respondeo(4),
      [ secundum_modum_quo_dominatur_his_quae_in_seipso_sunt - prop(a, homo_in_statu_innocentiae, master_over_other_things_as_over_what_is_in_himself),
        quod_dicitur_omni_creaturae_intelligitur_quae_non_est_ad_imaginem_dei - prop(a, master_over_other_things_as_over_what_is_in_himself, master_over_every_creature_not_made_to_the_image_of_god) ],
      prop(a, homo_in_statu_innocentiae, master_over_every_creature_not_made_to_the_image_of_god)).

%   One closing reply answers all three: man is master of plants and
%   inanimate things not by command or change, but by using them
%   without hindrance.
solutio(st(i, 96, 2), 1, distinguo(implicitum_dominus_rerum_corporalium_habet_eas_obedientes_ad_nutum, sensus(de_dominio_per_imperium), sensus(de_dominio_utendo_eorum_auxilio_absque_impedimento))).
solutio(st(i, 96, 2), 2, distinguo(dominium_competit_homini_secundum_rationem, sensus(de_dominio_imperando), sensus(de_dominio_utendo))).
solutio(st(i, 96, 2), 3, distinguo(quicumque_dominatur_alicui_rei_potest_illam_rem_mutare, sensus(de_dominio_per_immutationem), sensus(de_dominio_per_usum_absque_impedimento))).

st_cite(materia_corporalis_non_obedivisset_ad_nutum_etiam_sanctis_angelis, 'Angelus enim naturaliter est maioris potestatis quam homo. Sed, sicut dicit Augustinus III de Trin., materia corporalis non obedivisset ad nutum etiam sanctis Angelis. Ergo multo minus homini in statu innocentiae', 'for an angel naturally has a greater power than man. But, as Augustine says (De Trin. iii, 8), "corporeal matter would not have obeyed even the holy angels." Much less therefore would it have obeyed man in the state of innocence').
st_cite(implicitum_dominus_rerum_corporalium_habet_eas_obedientes_ad_nutum, '(implicitum:) cui materia corporalis non obedit ad nutum, ei non dominatur', '(implicit:) one whom corporeal matter does not obey is not its master').
st_cite(dominium_competit_homini_secundum_rationem, 'cum dominium competat homini secundum rationem', 'since it is by his reason that man is competent to have mastership').
st_cite(vires_plantarum_non_sunt_natae_obedire_rationi, 'in plantis non sunt de viribus animae nisi nutritiva et augmentativa et generativa. Hae autem non sunt natae obedire rationi', 'the only powers of the soul existing in plants are nutritive, augmentative, and generative. Now these doe not naturally obey reason').
st_cite(quicumque_dominatur_alicui_rei_potest_illam_rem_mutare, 'quicumque dominatur alicui rei, potest illam rem mutare', 'whosoever is master of a thing, can change it').
st_cite(homo_non_potuisset_mutare_cursum_caelestium_corporum, 'sed homo non potuisset mutare cursum caelestium corporum, hoc enim solius Dei est', 'but man could not have changed the course of the heavenly bodies; for this belongs to God alone').
st_cite(praesit_universae_creaturae, 'dicitur Gen. I, de homine, praesit universae creaturae', 'it is written (Gn. 1:26): "That he may have dominion over... every creature."').
st_cite(secundum_modum_quo_dominatur_his_quae_in_seipso_sunt, 'in homine quodammodo sunt omnia, et ideo secundum modum quo dominatur his quae in seipso sunt, secundum hunc modum competit ei dominari aliis', 'man in a certain sense contains all things; and so according as he is master of what is within himself, in the same way he can have mastership over other things').
st_cite(ratio_in_homine_habet_locum_dominantis, 'ratio autem in homine habet locum dominantis, et non subiecti dominio. Unde homo Angelis non dominabatur in primo statu', 'now in man reason has the position of a master and not of a subject. Wherefore man had no mastership over the angels in the primitive state').
st_cite(viribus_sensitivis_dominatur_anima_imperando, 'viribus autem sensitivis, sicut irascibili et concupiscibili, quae aliqualiter obediunt rationi, dominatur anima imperando. Unde et in statu innocentiae animalibus aliis per imperium dominabatur', 'over the sensitive powers, as the irascible and concupiscible, which obey reason in some degree, the soul has mastership by commanding. So in the state of innocence man had mastership over the animals by commanding them').
st_cite(viribus_naturalibus_et_corpori_homo_dominatur_utendo, 'viribus autem naturalibus, et ipsi corpori, homo dominatur non quidem imperando, sed utendo. Et sic etiam homo in statu innocentiae dominabatur plantis et rebus inanimatis', 'but of the natural powers and the body itself man is master not by commanding, but by using them. Thus also in the state of innocence man''s mastership over plants and inanimate things').
st_cite(quod_dicitur_omni_creaturae_intelligitur_quae_non_est_ad_imaginem_dei, 'et quod dicitur omni creaturae, intelligitur quae non est ad imaginem Dei', 'so when we read "all creatures," we must understand the creatures which are not made to God''s image').

%   ================================================================
%   a.3  Utrum homines in statu innocentiae fuissent aequales.

conclusio(st(i, 96, 3), prop(a, status_innocentiae, a_state_with_some_inequality_among_men)).

ratio(st(i, 96, 3), obj(1),
      [ in_statu_innocentiae_non_erat_delictum - prop(a, status_innocentiae, a_state_without_sin),
        ubi_non_delinquimus_omnes_pares_sumus - prop(e, a_state_without_sin, a_state_with_some_inequality_among_men) ],
      prop(e, status_innocentiae, a_state_with_some_inequality_among_men)).
ratio(st(i, 96, 3), obj(2),
      [ in_illo_statu_inter_homines_abundabat_dilectio - prop(a, status_innocentiae, a_state_abounding_in_mutual_love),
        similitudo_et_aequalitas_est_ratio_mutuae_dilectionis - prop(e, a_state_abounding_in_mutual_love, a_state_with_some_inequality_among_men) ],
      prop(e, status_innocentiae, a_state_with_some_inequality_among_men)).
ratio(st(i, 96, 3), obj(3),
      [ causae_inaequalitatis_in_primo_statu_non_fuissent - prop(a, status_innocentiae, a_state_without_reward_and_punishment_or_defect_of_nature),
        cessante_causa_cessat_effectus - prop(e, a_state_without_reward_and_punishment_or_defect_of_nature, a_state_with_some_inequality_among_men) ],
      prop(e, status_innocentiae, a_state_with_some_inequality_among_men)).
ratio(st(i, 96, 3), sed_contra,
      [ primus_status_decentissimus_fuisset - prop(a, status_innocentiae, a_most_orderly_state),
        ordo_maxime_videtur_in_disparitate_consistere - prop(a, a_most_orderly_state, a_state_with_some_inequality_among_men) ],
      prop(a, status_innocentiae, a_state_with_some_inequality_among_men)).
%   At least as to sex, for without it there would have been no
%   generation; and as to age.
ratio(st(i, 96, 3), respondeo(1),
      [ sine_diversitate_sexus_generatio_non_fuisset - prop(a, status_innocentiae, a_state_in_which_men_would_have_been_born_of_others),
        disparitas_quantum_ad_sexum_et_aetatem - prop(a, a_state_in_which_men_would_have_been_born_of_others, a_state_with_some_inequality_among_men) ],
      prop(a, status_innocentiae, a_state_with_some_inequality_among_men)).
%   As to the soul: man worked by free will, and so could apply himself
%   more or less, some advancing more in justice and knowledge.
ratio(st(i, 96, 3), respondeo(2),
      [ non_ex_necessitate_homo_operabatur_sed_per_liberum_arbitrium - prop(a, status_innocentiae, a_state_in_which_man_worked_by_free_will_and_not_of_necessity),
        quidam_magis_profecissent_in_iustitia_et_scientia - prop(a, a_state_in_which_man_worked_by_free_will_and_not_of_necessity, a_state_with_some_inequality_among_men) ],
      prop(a, status_innocentiae, a_state_with_some_inequality_among_men)).
%   As to the body: it was not wholly exempt from the laws of nature,
%   and so some could be born more robust, greater, more beautiful, yet
%   with no defect in those surpassed.
ratio(st(i, 96, 3), respondeo(3),
      [ non_erat_exemptum_corpus_humanum_totaliter_a_legibus_naturae - prop(a, status_innocentiae, a_state_in_which_the_body_was_not_wholly_exempt_from_the_laws_of_nature),
        aliqui_robustiores_corpore_generarentur_quam_alii - prop(a, a_state_in_which_the_body_was_not_wholly_exempt_from_the_laws_of_nature, a_state_with_some_inequality_among_men) ],
      prop(a, status_innocentiae, a_state_with_some_inequality_among_men)).
%   Ad 3: the cause of inequality could be on God's part, not to punish
%   or reward, but to exalt some more than others, that the beauty of
%   order might shine forth; and on the part of nature, without defect.
ratio(st(i, 96, 3), ad(3),
      [ non_quidem_ut_puniret_quosdam_et_quosdam_praemiaret - prop(a, status_innocentiae, a_state_without_reward_and_punishment_or_defect_of_nature),
        ut_quosdam_plus_quosdam_minus_sublimaret - prop(a, status_innocentiae, a_state_with_some_inequality_among_men) ],
      prop(i, a_state_without_reward_and_punishment_or_defect_of_nature, a_state_with_some_inequality_among_men)).

solutio(st(i, 96, 3), 1, distinguo(ubi_non_delinquimus_omnes_pares_sumus, sensus(de_disparitate_secundum_differentiam_iustitiae_et_peccati), sensus(de_omni_disparitate))).
solutio(st(i, 96, 3), 2, distinguo(similitudo_et_aequalitas_est_ratio_mutuae_dilectionis, sensus(quantum_ad_aequalitatem_mutuae_dilectionis), sensus(quantum_ad_magnitudinem_dilectionis))).
solutio(st(i, 96, 3), 3, nego(cessante_causa_cessat_effectus)).

st_cite(in_statu_innocentiae_non_erat_delictum, 'sed in statu innocentiae non erat delictum', 'but in the state of innocence there was no sin').
st_cite(ubi_non_delinquimus_omnes_pares_sumus, 'dicit enim Gregorius quod, ubi non delinquimus, omnes pares sumus', 'for Gregory says (Moral. xxi): "Where there is no sin, there is no inequality."').
st_cite(in_illo_statu_inter_homines_abundabat_dilectio, 'in illo autem statu inter homines abundabat dilectio, quae est vinculum pacis', 'now in that state there was among men an abundance of love, which is the bond of peace').
st_cite(similitudo_et_aequalitas_est_ratio_mutuae_dilectionis, 'similitudo et aequalitas est ratio mutuae dilectionis', 'likeness and equality are the basis of mutual love').
st_cite(causae_inaequalitatis_in_primo_statu_non_fuissent, 'sed causa inaequalitatis inter homines videtur nunc esse, ex parte quidem Dei, quod quosdam pro meritis praemiat, quosdam vero punit, ex parte vero naturae, quia propter naturae defectum quidam nascuntur debiles et orbati ... Quae in primo statu non fuissent', 'but the cause of present inequality among men seems to arise, on the part of God, from the fact that He rewards some and punishes others; and on the part of nature, from the fact that some, through a defect of nature, are born weak and deficient ... which would not have been the case in the primitive state').
st_cite(cessante_causa_cessat_effectus, 'cessante causa, cessat effectus', 'the cause ceasing, the effect also ceases').
st_cite(primus_status_decentissimus_fuisset, 'ergo in primo statu, qui decentissimus fuisset, disparitas inveniretur', 'therefore in the primitive state, which was most proper and orderly, inequality would have existed').
st_cite(ordo_maxime_videtur_in_disparitate_consistere, 'ordo autem maxime videtur in disparitate consistere', 'but order chiefly consists in inequality').
st_cite(sine_diversitate_sexus_generatio_non_fuisset, 'quia sine diversitate sexus, generatio non fuisset. Similiter etiam quantum ad aetatem, sic enim quidam ex aliis nascebantur', 'because generation depends upon diversity of sex: and likewise as regards age; for some would have been born of others').
st_cite(disparitas_quantum_ad_sexum_et_aetatem, 'necesse est dicere aliquam disparitatem in primo statu fuisse, ad minus quantum ad sexum', 'we must needs admit that in the primitive state there would have been some inequality, at least as regards sex').
st_cite(non_ex_necessitate_homo_operabatur_sed_per_liberum_arbitrium, 'non enim ex necessitate homo operabatur, sed per liberum arbitrium; ex quo homo habet quod possit magis et minus animum applicare ad aliquid faciendum vel volendum vel cognoscendum', 'for man worked not of necessity, but of his own free-will, by virtue of which man can apply himself, more or less, to action, desire, or knowledge').
st_cite(quidam_magis_profecissent_in_iustitia_et_scientia, 'unde quidam magis profecissent in iustitia et scientia quam alii', 'hence some would have made a greater advance in virtue and knowledge than others').
st_cite(non_erat_exemptum_corpus_humanum_totaliter_a_legibus_naturae, 'non enim erat exemptum corpus humanum totaliter a legibus naturae', 'for the human body was not entirely exempt from the laws of nature').
st_cite(aliqui_robustiores_corpore_generarentur_quam_alii, 'aliqui robustiores corpore generarentur quam alii, et maiores et pulchriores et melius complexionati. Ita tamen quod in illis qui excederentur, nullus esset defectus sive peccatum', 'some would have been born more robust in body than others, and also greater, and more beautiful, and all ways better disposed; so that, however, in those who were thus surpassed, there would have been no defect or fault').
st_cite(non_quidem_ut_puniret_quosdam_et_quosdam_praemiaret, 'causa disparitatis poterat esse et ex parte Dei, non quidem ut puniret quosdam et quosdam praemiaret', 'the cause of inequality could be on the part of God; not indeed that He would punish some and reward others').
st_cite(ut_quosdam_plus_quosdam_minus_sublimaret, 'sed ut quosdam plus, quosdam minus sublimaret, ut pulchritudo ordinis magis in hominibus reluceret', 'but that He would exalt some above others; so that the beauty of order would the more shine forth among men').

%   ================================================================
%   a.4  Utrum homo in statu innocentiae homini dominabatur.

conclusio(st(i, 96, 4), prop(e, homo_in_statu_innocentiae, master_of_another_man_as_of_a_slave)).
conclusio(st(i, 96, 4), prop(a, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).

ratio(st(i, 96, 4), obj(1),
      [ non_hominem_homini_sed_hominem_pecori - prop(e, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men) ],
      prop(e, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).
ratio(st(i, 96, 4), obj(2),
      [ hominem_subesse_homini_introductum_est_in_poenam_peccati - prop(a, able_to_be_master_of_men_by_directing_free_men, holding_a_mastership_brought_in_as_a_penalty_of_sin),
        quod_est_introductum_in_poenam_peccati_non_fuisset_in_statu_innocentiae - prop(e, homo_in_statu_innocentiae, holding_a_mastership_brought_in_as_a_penalty_of_sin) ],
      prop(e, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).
ratio(st(i, 96, 4), obj(3),
      [ libertas_in_statu_innocentiae_non_defuisset - prop(a, homo_in_statu_innocentiae, one_lacking_nothing_of_liberty),
        subiectio_libertati_opponitur - prop(e, one_lacking_nothing_of_liberty, able_to_be_master_of_men_by_directing_free_men) ],
      prop(e, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).
ratio(st(i, 96, 4), sed_contra,
      [ conditio_hominum_non_erat_dignior_quam_conditio_angelorum - prop(a, homo_in_statu_innocentiae, of_a_condition_not_more_exalted_than_that_of_the_angels),
        inter_angelos_quidam_aliis_dominantur - prop(a, of_a_condition_not_more_exalted_than_that_of_the_angels, able_to_be_master_of_men_by_directing_free_men) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).
%   Mastership is twofold: as opposed to slavery, when one refers the
%   other to his own use, which cannot be without pain to the subject;
%   and as directing free men to their own good or the common good.
ratio(st(i, 96, 4), respondeo(1),
      [ tale_dominium_non_potest_esse_sine_poena_subiectorum - prop(a, master_of_another_man_as_of_a_slave, one_whose_mastership_inflicts_pain_on_the_subject),
        in_statu_innocentiae_non_fuisset_tale_dominium - prop(e, homo_in_statu_innocentiae, one_whose_mastership_inflicts_pain_on_the_subject) ],
      prop(e, homo_in_statu_innocentiae, master_of_another_man_as_of_a_slave)).
%   First reason: man is naturally social, and a social life of many
%   cannot be unless one presides who intends the common good.
ratio(st(i, 96, 4), respondeo(2),
      [ homines_in_statu_innocentiae_socialiter_vixissent - prop(a, homo_in_statu_innocentiae, leading_a_social_life),
        socialis_vita_multorum_esse_non_posset_nisi_aliquis_praesideret - prop(a, leading_a_social_life, able_to_be_master_of_men_by_directing_free_men) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).
%   Second reason: one surpassing another in knowledge and justice
%   should use it for the benefit of others.
ratio(st(i, 96, 4), respondeo(3),
      [ unus_homo_habuisset_supereminentiam_scientiae_et_iustitiae - prop(a, homo_in_statu_innocentiae, one_who_could_surpass_another_in_knowledge_and_justice),
        inconveniens_fuisset_nisi_hoc_exequeretur_in_utilitatem_aliorum - prop(a, one_who_could_surpass_another_in_knowledge_and_justice, able_to_be_master_of_men_by_directing_free_men) ],
      prop(a, homo_in_statu_innocentiae, able_to_be_master_of_men_by_directing_free_men)).

%   One closing reply: the objections proceed of the first mode of
%   mastership, as opposed to slavery.
solutio(st(i, 96, 4), 1, distinguo(non_hominem_homini_sed_hominem_pecori, sensus(de_dominio_quod_opponitur_servituti), sensus(de_dominio_quo_quis_gubernat_et_dirigit_liberos))).
solutio(st(i, 96, 4), 2, distinguo(hominem_subesse_homini_introductum_est_in_poenam_peccati, sensus(de_subiectione_servili), sensus(de_subiectione_liberi_ad_dirigentem))).
solutio(st(i, 96, 4), 3, distinguo(subiectio_libertati_opponitur, sensus(de_subiectione_servi_qui_ordinatur_ad_alium), sensus(de_subiectione_liberi_qui_dirigitur_ad_proprium_bonum_vel_commune))).

st_cite(non_hominem_homini_sed_hominem_pecori, 'hominem rationalem, ad imaginem suam factum, non voluit Deus nisi irrationabilibus dominari; non hominem homini, sed hominem pecori', '"God willed that man, who was endowed with reason and made to His image, should rule over none but irrational creatures; not over men, but over cattle."').
st_cite(hominem_subesse_homini_introductum_est_in_poenam_peccati, 'sed hominem subesse homini, introductum est in poenam peccati, dictum est enim mulieri post peccatum, sub potestate viri eris', 'but man was made subject to man as a penalty; for after sin it was said to the woman (Gn. 3:16): "Thou shalt be under thy husband''s power."').
st_cite(quod_est_introductum_in_poenam_peccati_non_fuisset_in_statu_innocentiae, 'illud quod est introductum in poenam peccati, non fuisset in statu innocentiae', 'what came into the world as a penalty for sin would not have existed in the state of innocence').
st_cite(libertas_in_statu_innocentiae_non_defuisset, 'sed libertas est unum de praecipuis bonis, quod in statu innocentiae non defuisset', 'but liberty is one of the chief blessings, and would not have been lacking in the state of innocence').
st_cite(subiectio_libertati_opponitur, 'subiectio libertati opponitur', 'subjection is opposed to liberty').
st_cite(conditio_hominum_non_erat_dignior_quam_conditio_angelorum, 'conditio hominum in statu innocentiae non erat dignior quam conditio Angelorum', 'the condition of man in the state of innocence was not more exalted than the condition of the angels').
st_cite(inter_angelos_quidam_aliis_dominantur, 'sed inter Angelos quidam aliis dominantur, unde et unus ordo dominationum vocatur. Ergo non est contra dignitatem status innocentiae, quod homo homini dominaretur', 'but among the angels some rule over others; and so one order is called that of "Dominations." Therefore it was not beneath the dignity of the state of innocence that one man should be subject to another').
st_cite(tale_dominium_non_potest_esse_sine_poena_subiectorum, 'tunc ergo aliquis dominatur alicui ut servo, quando eum cui dominatur ad propriam utilitatem sui, scilicet dominantis, refert ... ideo tale dominium non potest esse sine poena subiectorum', 'so that one man is master of another as his slave when he refers the one whose master he is, to his own ... therefore such dominion implies of necessity a pain inflicted on the subject').
st_cite(in_statu_innocentiae_non_fuisset_tale_dominium, 'propter quod, in statu innocentiae non fuisset tale dominium hominis ad hominem', 'and consequently in the state of innocence such a mastership could not have existed between man and man').
st_cite(homines_in_statu_innocentiae_socialiter_vixissent, 'quia homo naturaliter est animal sociale, unde homines in statu innocentiae socialiter vixissent', 'because man is naturally a social being, and so in the state of innocence he would have led a social life').
st_cite(socialis_vita_multorum_esse_non_posset_nisi_aliquis_praesideret, 'socialis autem vita multorum esse non posset, nisi aliquis praesideret, qui ad bonum commune intenderet', 'now a social life cannot exist among a number of people unless under the presidency of one to look after the common good').
st_cite(unus_homo_habuisset_supereminentiam_scientiae_et_iustitiae, 'si unus homo habuisset super alium supereminentiam scientiae et iustitiae', 'if one man surpassed another in knowledge and virtue').
st_cite(inconveniens_fuisset_nisi_hoc_exequeretur_in_utilitatem_aliorum, 'inconveniens fuisset nisi hoc exequeretur in utilitatem aliorum', 'this would not have been fitting unless these gifts conduced to the benefit of others').
