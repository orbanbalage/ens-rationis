/*  summa/prima_pars/q099.pl -- I q.99, the condition of the offspring
    as to the body.

    De conditione prolis generandae quantum ad corpus: children in the
    state of innocence would not have had at birth the strength to move
    their limbs for every kind of act, but only for the acts befitting
    infancy (a.1); and both sexes would have been begotten (a.2).  Texts
    are in summa/data/prima_pars/q099.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum pueri in statu innocentiae, mox nati, virtutem perfectam
%        habuissent ad motum membrorum.

conclusio(st(i, 99, 1), prop(a, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
conclusio(st(i, 99, 1), prop(a, puer_in_statu_innocentiae, having_strength_to_move_the_limbs_for_the_acts_befitting_infancy)).

%   Obj 1: Augustine, "this weakness of the body befits their weakness of
%   mind": so whoever is free of the weakness of mind is free of it.
ratio(st(i, 99, 1), obj(1),
      [ infirmitati_mentis_congruit_haec_infirmitas_corporis - prop(e, free_of_weakness_of_mind, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act),
        in_statu_innocentiae_nulla_fuisset_infirmitas_mentis - prop(a, puer_in_statu_innocentiae, free_of_weakness_of_mind) ],
      prop(e, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
ratio(st(i, 99, 1), obj(2),
      [ quaedam_animalia_statim_cum_nascuntur_habent_usum_membrorum - prop(e, animal_nobilius, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act),
        homo_est_nobilior_aliis_animalibus - prop(a, puer_in_statu_innocentiae, animal_nobilius) ],
      prop(e, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
ratio(st(i, 99, 1), obj(3),
      [ si_pueri_non_habuissent_virtutem_fuisset_in_eis_afflictio - prop(a, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act, afflicted_by_failing_to_obtain_a_pleasure_offered),
        afflictio_non_poterat_esse_ante_peccatum - prop(e, puer_in_statu_innocentiae, afflicted_by_failing_to_obtain_a_pleasure_offered) ],
      prop(e, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
%   Obj 4: the defect of old age corresponds to that of infancy, so
%   whoever is free of the one is free of the other.
ratio(st(i, 99, 1), obj(4),
      [ defectus_senectutis_correspondet_defectui_pueritiae - prop(e, free_of_the_defects_of_old_age, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act),
        in_statu_innocentiae_non_fuisset_defectus_senectutis - prop(a, puer_in_statu_innocentiae, free_of_the_defects_of_old_age) ],
      prop(e, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
%   Sed contra: what is generated is imperfect before it is perfected, in
%   size and in bodily power.
ratio(st(i, 99, 1), sed_contra,
      [ omne_generatum_prius_est_imperfectum_quam_perficiatur - prop(a, begotten_by_generation, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act),
        pueri_in_statu_innocentiae_fuissent_per_generationem_producti - prop(a, puer_in_statu_innocentiae, begotten_by_generation) ],
      prop(a, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
%   We follow the nature of things save where divine authority teaches
%   what is above nature; and by nature the great humidity of the brain
%   in children leaves the nerves unfit to move the limbs.
ratio(st(i, 99, 1), respondeo(1),
      [ propter_maximam_humiditatem_cerebri_in_pueris - prop(a, puer_in_statu_innocentiae, having_a_brain_of_great_humidity),
        nervi_non_sunt_idonei_ad_movendum_membra - prop(a, having_a_brain_of_great_humidity, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act) ],
      prop(a, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
%   Yet by the rectitude of the first state the limbs could not fail the
%   well-ordered will, and the ordered will tends to the acts befitting
%   each age: so children would have had strength for the acts of
%   infancy, such as suckling.
ratio(st(i, 99, 1), respondeo(2),
      [ membra_hominis_deficere_non_poterant_humanae_voluntati - prop(a, puer_in_statu_innocentiae, one_whose_limbs_could_not_fail_his_well_ordered_will),
        voluntas_ordinata_tendit_in_actus_sibi_convenientes - prop(a, one_whose_limbs_could_not_fail_his_well_ordered_will, having_strength_to_move_the_limbs_for_the_acts_befitting_infancy) ],
      prop(a, puer_in_statu_innocentiae, having_strength_to_move_the_limbs_for_the_acts_befitting_infancy)).
%   Ad 2: more perfect animals have not the use of their limbs at birth.
ratio(st(i, 99, 1), ad(2),
      [ quaedam_animalia_perfectiora_hoc_non_habeant - prop(i, animal_nobilius, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act) ],
      prop(i, animal_nobilius, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).
%   Ad 3: children in that state would have desired nothing save with an
%   ordered will; so lacking that strength they would not be afflicted.
ratio(st(i, 99, 1), ad(3),
      [ nihil_appetivissent_nisi_ordinata_voluntate - prop(e, puer_in_statu_innocentiae, afflicted_by_failing_to_obtain_a_pleasure_offered),
        ad_tertium_patet_solutio_per_ea_quae_dicta_sunt_in_corpore - prop(a, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act) ],
      prop(o, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act, afflicted_by_failing_to_obtain_a_pleasure_offered)).
%   Ad 4: man would have been generated but not corrupted; so there could
%   be childish defects, which follow generation, but not senile ones,
%   which are ordered to corruption.
ratio(st(i, 99, 1), ad(4),
      [ potuissent_esse_aliqui_defectus_pueriles_qui_consequuntur_generationem - prop(a, puer_in_statu_innocentiae, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act),
        non_autem_defectus_seniles_qui_ordinantur_ad_corruptionem - prop(a, puer_in_statu_innocentiae, free_of_the_defects_of_old_age) ],
      prop(i, free_of_the_defects_of_old_age, lacking_at_birth_strength_to_move_the_limbs_for_every_kind_of_act)).

solutio(st(i, 99, 1), 1, distinguo(infirmitati_mentis_congruit_haec_infirmitas_corporis, sensus(de_infirmitate_quae_nunc_apparet_etiam_quantum_ad_actus_pueritiae), sensus(de_defectu_virtutis_ad_quoslibet_actus))).
solutio(st(i, 99, 1), 2, nego(quaedam_animalia_statim_cum_nascuntur_habent_usum_membrorum)).
solutio(st(i, 99, 1), 3, nego(si_pueri_non_habuissent_virtutem_fuisset_in_eis_afflictio)).
solutio(st(i, 99, 1), 4, nego(defectus_senectutis_correspondet_defectui_pueritiae)).

st_cite(infirmitati_mentis_congruit_haec_infirmitas_corporis, 'dicit enim Augustinus, in libro de Bapt. Parvul., quod infirmitati mentis congruit haec infirmitas corporis, quae scilicet in pueris apparet', 'for Augustine says (De Pecc. Merit. et Remiss. i, 38): "This weakness of the body befits their weakness of mind."').
st_cite(in_statu_innocentiae_nulla_fuisset_infirmitas_mentis, 'sed in statu innocentiae nulla fuisset infirmitas mentis', 'but in the state of innocence there would have been no weakness of mind').
st_cite(quaedam_animalia_statim_cum_nascuntur_habent_usum_membrorum, 'quaedam animalia statim cum nascuntur, habent virtutem sufficientem ad usum membrorum', 'some animals at birth have sufficient strength to use their members').
st_cite(homo_est_nobilior_aliis_animalibus, 'sed homo est nobilior aliis animalibus', 'but man is nobler than other animals').
st_cite(si_pueri_non_habuissent_virtutem_fuisset_in_eis_afflictio, 'non posse consequi delectabile propositum, afflictionem inducit. Sed si pueri non habuissent virtutem ad movendum membra, frequenter accidisset quod non possent consequi aliquod delectabile eis propositum', 'inability to secure a proffered pleasure causes affliction. But if children had not full strength in the use of their limbs, they would often have been unable to procure something pleasurable offered to them').
st_cite(afflictio_non_poterat_esse_ante_peccatum, 'ergo fuisset in eis afflictio; quae non poterat esse ante peccatum', 'and so they would have been afflicted, which was not possible before sin').
st_cite(defectus_senectutis_correspondet_defectui_pueritiae, 'defectus senectutis videtur correspondere defectui pueritiae', 'the weakness of old age seems to correspond to that of infancy').
st_cite(in_statu_innocentiae_non_fuisset_defectus_senectutis, 'sed in statu innocentiae non fuisset defectus senectutis', 'but in the state of innocence there would have been no weakness of old age').
st_cite(omne_generatum_prius_est_imperfectum_quam_perficiatur, 'omne generatum prius est imperfectum quam perficiatur', 'everything generated is first imperfect').
st_cite(pueri_in_statu_innocentiae_fuissent_per_generationem_producti, 'sed pueri in statu innocentiae fuissent per generationem producti. Ergo a principio imperfecti fuissent et quantitate et virtute corporis', 'but in the state of innocence children would have been begotten by generation. Therefore from the first they would have been imperfect in bodily size and power').
st_cite(propter_maximam_humiditatem_cerebri_in_pueris, 'quia homo naturaliter habet cerebrum maius in quantitate, secundum proportionem sui corporis, quam cetera animalia. Unde naturale est quod, propter maximam humiditatem cerebri in pueris', 'because in proportion to other animals man has naturally a larger brain. Wherefore it is natural, on account of the considerable humidity of the brain in children').
st_cite(nervi_non_sunt_idonei_ad_movendum_membra, 'nervi, qui sunt instrumenta motus, non sunt idonei ad movendum membra', 'the nerves which are instruments of movement, should not be apt for moving the limbs').
st_cite(membra_hominis_deficere_non_poterant_humanae_voluntati, 'sicut ergo in primo statu non poterat esse in membris hominis aliquid quod repugnaret ordinatae hominis voluntati, ita membra hominis deficere non poterant humanae voluntati', 'as, therefore, in the primitive state it was impossible to find in the human limbs anything repugnant to man''s well-ordered will, so was it impossible for those limbs to fail in executing the will''s commands').
st_cite(voluntas_ordinata_tendit_in_actus_sibi_convenientes, 'voluntas autem hominis ordinata est quae tendit in actus sibi convenientes. Non sunt autem iidem actus convenientes homini secundum quamlibet aetatem', 'now the human will is well ordered when it tends to acts which are befitting to man. But the same acts are not befitting to man at every season of life').
st_cite(quaedam_animalia_perfectiora_hoc_non_habeant, 'hoc quod quaedam animalia statim nata habent usum membrorum, non est ex eorum nobilitate, cum quaedam animalia perfectiora hoc non habeant', 'the fact that some animals have the use of their limbs immediately after birth, is due, not to their superiority, since more perfect animals are not so endowed').
st_cite(nihil_appetivissent_nisi_ordinata_voluntate, 'vel potest dici quod nihil appetivissent, nisi ordinata voluntate convenisset res secundum statum suum', 'we may add that they would have desired nothing except with an ordinate will; and only what was befitting to their state of life').
st_cite(ad_tertium_patet_solutio_per_ea_quae_dicta_sunt_in_corpore, 'ad tertium patet solutio per ea quae dicta sunt in corpore', 'is clear from what we have said above').
st_cite(potuissent_esse_aliqui_defectus_pueriles_qui_consequuntur_generationem, 'homo in statu innocentiae generatus fuisset, sed non fuisset corruptus. Et ideo in statu illo potuissent esse aliqui defectus pueriles, qui consequuntur generationem', 'in the state of innocence man would have been born, yet not subject to corruption. Therefore in that state there could have been certain infantile defects which result from birth').
st_cite(non_autem_defectus_seniles_qui_ordinantur_ad_corruptionem, 'non autem defectus seniles, qui ordinantur ad corruptionem', 'but not senile defects leading to corruption').

%   ================================================================
%   a.2  Utrum in primo statu feminae natae fuissent.

conclusio(st(i, 99, 2), prop(a, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).

ratio(st(i, 99, 2), obj(1),
      [ femina_quasi_praeter_intentionem_naturae_proveniens - prop(a, begetting_offspring_of_both_sexes, producing_something_beside_the_intention_of_nature),
        nihil_evenisset_innaturale_in_hominis_generatione - prop(e, homo_in_statu_innocentiae, producing_something_beside_the_intention_of_nature) ],
      prop(e, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).
%   Obj 2: every agent begets its like unless hindered by defect of power
%   or indisposition of matter; the active power is in the male.
ratio(st(i, 99, 2), obj(2),
      [ omne_agens_generat_sibi_simile_nisi_impediatur - prop(e, free_of_defect_of_active_power_and_of_indisposition_of_matter, begetting_offspring_of_both_sexes),
        nullus_fuisset_defectus_virtutis_ex_parte_maris - prop(a, homo_in_statu_innocentiae, free_of_defect_of_active_power_and_of_indisposition_of_matter) ],
      prop(e, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).
%   Obj 3: generation was ordered to multiplication, which the first man
%   and woman, living for ever, would have sufficed for.
ratio(st(i, 99, 2), obj(3),
      [ generatio_ad_multiplicationem_hominum_ordinabatur - prop(e, sufficiently_multiplied_by_the_first_parents_alone, begetting_offspring_of_both_sexes),
        sufficienter_homines_multiplicari_potuissent_per_primum_hominem_et_primam_feminam - prop(a, homo_in_statu_innocentiae, sufficiently_multiplied_by_the_first_parents_alone) ],
      prop(e, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).
ratio(st(i, 99, 2), sed_contra,
      [ deus_instituit_marem_et_feminam_in_natura_humana - prop(a, homo_in_statu_innocentiae, one_whose_nature_god_established_male_and_female),
        sic_natura_processisset_in_generando_sicut_eam_deus_instituit - prop(a, one_whose_nature_god_established_male_and_female, begetting_offspring_of_both_sexes) ],
      prop(a, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).
%   Nothing belonging to the completeness of human nature would have been
%   lacking; and as diverse grades belong to the perfection of the
%   universe, so diversity of sex to the perfection of human nature.
ratio(st(i, 99, 2), respondeo,
      [ nihil_quae_ad_complementum_humanae_naturae_pertinent_defuisset - prop(a, homo_in_statu_innocentiae, lacking_nothing_belonging_to_the_completeness_of_human_nature),
        diversitas_sexus_est_ad_perfectionem_humanae_naturae - prop(a, lacking_nothing_belonging_to_the_completeness_of_human_nature, begetting_offspring_of_both_sexes) ],
      prop(a, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes)).
%   Ad 2: the sex of the offspring is also from an extrinsic cause or an
%   impression of the soul, so that in that state it might be by the
%   will of the parent.
ratio(st(i, 99, 2), ad(2),
      [ secundum_voluntatem_generantis_distingueretur_sexus_in_prole - prop(a, homo_in_statu_innocentiae, begetting_offspring_of_both_sexes),
        implicitum_in_statu_innocentiae_nullus_defectus_virtutis_activae - prop(a, homo_in_statu_innocentiae, free_of_defect_of_active_power_and_of_indisposition_of_matter) ],
      prop(i, free_of_defect_of_active_power_and_of_indisposition_of_matter, begetting_offspring_of_both_sexes)).
%   Ad 3: the offspring too would live an animal life, and generate; so
%   not the first parents alone would have generated.
ratio(st(i, 99, 2), ad(3),
      [ conveniebat_quod_omnes_generarent_et_non_solum_primi_parentes - prop(e, homo_in_statu_innocentiae, sufficiently_multiplied_by_the_first_parents_alone) ],
      prop(e, homo_in_statu_innocentiae, sufficiently_multiplied_by_the_first_parents_alone)).

solutio(st(i, 99, 2), 1, distinguo(femina_quasi_praeter_intentionem_naturae_proveniens, sensus(praeter_intentionem_naturae_particularis), sensus(praeter_intentionem_naturae_universalis))).
solutio(st(i, 99, 2), 2, nego(omne_agens_generat_sibi_simile_nisi_impediatur)).
solutio(st(i, 99, 2), 3, nego(sufficienter_homines_multiplicari_potuissent_per_primum_hominem_et_primam_feminam)).

st_cite(femina_quasi_praeter_intentionem_naturae_proveniens, 'dicit enim philosophus, in libro II de Generat. Animal., quod femina est mas occasionatus, quasi praeter intentionem naturae proveniens', 'for the Philosopher says (De Gener. Animal. ii, 3) that woman is a "misbegotten male," as though she were a product outside the purpose of nature').
st_cite(nihil_evenisset_innaturale_in_hominis_generatione, 'sed in statu illo nihil evenisset innaturale in hominis generatione', 'but in that state nothing would have been unnatural in human generation').
st_cite(omne_agens_generat_sibi_simile_nisi_impediatur, 'omne agens generat sibi simile, nisi impediatur vel propter defectum virtutis, vel propter indispositionem materiae ... In generatione autem vis activa est in mare', 'every agent produces its like, unless prevented by insufficient power or ineptness of matter ... But in generation the active force is in the male').
st_cite(nullus_fuisset_defectus_virtutis_ex_parte_maris, 'cum igitur in statu innocentiae nullus fuisset defectus virtutis ex parte maris, nec indispositio materiae ex parte feminae', 'since, therefore, in the state of innocence man''s active force was not subject to defect, nor was there inept matter on the part of the woman').
st_cite(generatio_ad_multiplicationem_hominum_ordinabatur, 'in statu innocentiae generatio ad multiplicationem hominum ordinabatur', 'in the state of innocence generation is ordered to the multiplication of the human race').
st_cite(sufficienter_homines_multiplicari_potuissent_per_primum_hominem_et_primam_feminam, 'sed sufficienter homines multiplicari potuissent per primum hominem et per primam feminam, ex quo in perpetuum victuri erant', 'but the race would have been sufficiently multiplied by the first man and woman, from the fact that they would have lived for ever').
st_cite(deus_instituit_marem_et_feminam_in_natura_humana, 'sed Deus instituit marem et feminam in natura humana, ut dicitur Gen. I et II', 'but established male and female in human nature, as it is written (Gn. 1,2)').
st_cite(sic_natura_processisset_in_generando_sicut_eam_deus_instituit, 'sic natura processisset in generando, sicut eam Deus instituit', 'nature''s process in generation would have been in harmony with the manner in which it was established by God').
st_cite(nihil_quae_ad_complementum_humanae_naturae_pertinent_defuisset, 'nihil eorum quae ad complementum humanae naturae pertinent, in statu innocentiae defuisset', 'nothing belonging to the completeness of human nature would have been lacking in the state of innocence').
st_cite(diversitas_sexus_est_ad_perfectionem_humanae_naturae, 'sicut autem ad perfectionem universi pertinent diversi gradus rerum, ita etiam diversitas sexus est ad perfectionem humanae naturae', 'and as different grades belong to the perfection of the universe, so also diversity of sex belongs to the perfection of human nature').
st_cite(secundum_voluntatem_generantis_distingueretur_sexus_in_prole, 'et praecipue in statu innocentiae hoc esse poterat, quando corpus magis erat animae subiectum; ut scilicet secundum voluntatem generantis, distingueretur sexus in prole', 'especially was this the case in the state of innocence, when the body was more subject to the soul; so that by the mere will of the parent the sex of the offspring might be diversified').
st_cite(implicitum_in_statu_innocentiae_nullus_defectus_virtutis_activae, '(implicitum:) in statu innocentiae nullus fuisset defectus virtutis activae nec indispositio materiae', '(implicit:) in the state of innocence there would have been no defect of the active force nor inept matter').
st_cite(conveniebat_quod_omnes_generarent_et_non_solum_primi_parentes, 'proles fuisset genita vivens vita animali, ad quam sicut pertinet alimento uti, sic etiam generare. Unde conveniebat quod omnes generarent, et non solum primi parentes', 'the offspring would have been begotten to an animal life, as to the use of food and generation. Hence it was fitting that all should generate, and not only the first parents').
