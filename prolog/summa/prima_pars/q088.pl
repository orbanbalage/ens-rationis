/*  summa/prima_pars/q088.pl -- I q.88, how the human soul knows what is
    above itself.

    Quomodo anima humana cognoscat ea quae supra se sunt: in the present
    state of life our intellect cannot understand immaterial substances
    in themselves (a.1), nor perfectly through material things (a.2);
    and God is not the first thing known by us, but the quiddity of a
    material thing is (a.3).  Texts are in summa/data/prima_pars/q088.pl.
*/

:- encoding(utf8).

%   The subject is named as St Thomas names it: our intellect "secundum
%   statum praesentis vitae".

%   ================================================================
%   a.1  Utrum anima humana, secundum statum praesentis vitae, possit
%   intelligere substantias immateriales per seipsas.

conclusio(st(i, 88, 1), prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).

ratio(st(i, 88, 1), obj(1),
      [ mens_incorporearum_rerum_notitias_colligit_per_semetipsam - prop(a, intellectus_noster_in_praesenti_vita, gaining_from_itself_the_knowledge_of_incorporeal_things),
        huiusmodi_autem_sunt_substantiae_immateriales - prop(a, gaining_from_itself_the_knowledge_of_incorporeal_things, understanding_immaterial_substances_in_themselves) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
ratio(st(i, 88, 1), obj(2),
      [ simile_simili_cognoscitur_res_immateriales - prop(a, more_akin_to_immaterial_than_to_material_things, understanding_immaterial_substances_in_themselves),
        magis_assimilatur_mens_humana_rebus_immaterialibus - prop(a, intellectus_noster_in_praesenti_vita, more_akin_to_immaterial_than_to_material_things) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
ratio(st(i, 88, 1), obj(3),
      [ excellentiae_intelligibilium_non_corrumpunt_intellectum - prop(a, intellectus_noster_in_praesenti_vita, understanding_most_what_is_most_intelligible_in_itself),
        magis_sunt_secundum_se_intelligibiles_substantiae_immateriales - prop(a, understanding_most_what_is_most_intelligible_in_itself, understanding_immaterial_substances_in_themselves) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
ratio(st(i, 88, 1), obj(4),
      [ si_substantiae_abstractae_non_possent_intelligi_natura_otiose_egisset - if(prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves), prop(a, natura, acting_in_vain)),
        nihil_est_otiosum_sive_frustra_in_natura - prop(e, natura, acting_in_vain) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
ratio(st(i, 88, 1), obj(5),
      [ sicut_sensus_ad_sensibilia_ita_intellectus_ad_intelligibilia - if(prop(a, visus_noster, able_to_see_all_bodies_superior_and_inferior), prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)),
        visus_noster_potest_videre_omnia_corpora - prop(a, visus_noster, able_to_see_all_bodies_superior_and_inferior) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
ratio(st(i, 88, 1), sed_contra,
      [ in_caelis_dicuntur_huiusmodi_substantiae_esse - prop(a, understanding_immaterial_substances_in_themselves, searching_out_the_things_that_are_in_heaven),
        quae_in_caelis_sunt_quis_investigabit - prop(e, intellectus_noster_in_praesenti_vita, searching_out_the_things_that_are_in_heaven) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
%   Aristotle's opinion, which experience corroborates: in this life our
%   intellect understands nothing save by turning to the phantasms, and
%   immaterial substances fall under neither sense nor imagination.
ratio(st(i, 88, 1), respondeo(1),
      [ intellectus_noster_nihil_intelligit_nisi_convertendo_se_ad_phantasmata - prop(a, intellectus_noster_in_praesenti_vita, understanding_only_by_turning_to_the_phantasms),
        substantias_immateriales_quae_sub_sensu_non_cadunt_intelligere_non_possumus - prop(e, understanding_only_by_turning_to_the_phantasms, understanding_immaterial_substances_in_themselves) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
%   Against Averroes's union with a separate active intellect, the sixth
%   reason: both our intellects, the passive and the active, extend in
%   this life to material things only.
ratio(st(i, 88, 1), respondeo(2),
      [ uterque_intellectus_se_extendit_ad_materialia_sola - prop(a, intellectus_noster_in_praesenti_vita, extending_by_both_its_intellects_to_material_things_only),
        neque_per_intellectum_possibilem_neque_per_agentem_possumus_intelligere_substantias_immateriales - prop(e, extending_by_both_its_intellects_to_material_things_only, understanding_immaterial_substances_in_themselves) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves)).
%   Ad 2: likeness of nature is not enough for knowledge; the likeness
%   of the thing known must be in the knower as its form, and our
%   passive intellect is informed by likenesses of material things.
ratio(st(i, 88, 1), ad(2),
      [ intellectus_possibilis_natus_est_informari_similitudinibus_rerum_materialium - prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_in_themselves),
        mens_ipsa_est_immaterialis - prop(a, intellectus_noster_in_praesenti_vita, more_akin_to_immaterial_than_to_material_things) ],
      prop(o, more_akin_to_immaterial_than_to_material_things, understanding_immaterial_substances_in_themselves)).
%   Ad 3: excellent sensibles escape the sense not only because they
%   corrupt the organ but because they are improportionate to it; and
%   so immaterial substances are improportionate to our intellect.
ratio(st(i, 88, 1), ad(3),
      [ requiritur_aliqua_proportio_obiecti_ad_potentiam_cognoscitivam - prop(e, having_its_highest_objects_improportionate_to_it, understanding_most_what_is_most_intelligible_in_itself),
        substantiae_immateriales_sunt_improportionatae_intellectui_nostro - prop(a, intellectus_noster_in_praesenti_vita, having_its_highest_objects_improportionate_to_it) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_most_what_is_most_intelligible_in_itself)).
%   Ad 4: separate substances are understood by themselves and by one
%   another, and to be understood by us is not their end.
ratio(st(i, 88, 1), ad(4),
      [ intelliguntur_enim_a_seipsis_et_a_se_invicem - prop(a, substantiae_separatae, understood_by_themselves_and_by_one_another) ],
      prop(a, substantiae_separatae, understood_by_themselves_and_by_one_another)).
%   Ad 5: sense knows higher and lower bodies in the same way, but we do
%   not understand material and immaterial substances in the same way.
ratio(st(i, 88, 1), ad(5),
      [ non_eodem_modo_intelliguntur_substantiae_materiales_et_immateriales - prop(e, intellectus_noster_in_praesenti_vita, understanding_material_and_immaterial_substances_in_the_same_way) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_material_and_immaterial_substances_in_the_same_way)).

%   Ad 1: from Augustine's words it follows that what the mind can know
%   of incorporeal things it knows by itself, knowing itself; not that
%   it knows them simply and perfectly.
solutio(st(i, 88, 1), 1, distinguo(mens_incorporearum_rerum_notitias_colligit_per_semetipsam, sensus(quantum_ad_aliquam_cognitionem_qualem_eam_contingit_habere), sensus(quantum_ad_cognitionem_simpliciter_et_perfectam))).
solutio(st(i, 88, 1), 2, nego(simile_simili_cognoscitur_res_immateriales)).
solutio(st(i, 88, 1), 3, nego(excellentiae_intelligibilium_non_corrumpunt_intellectum)).
solutio(st(i, 88, 1), 4, nego(si_substantiae_abstractae_non_possent_intelligi_natura_otiose_egisset)).
solutio(st(i, 88, 1), 5, nego(sicut_sensus_ad_sensibilia_ita_intellectus_ad_intelligibilia)).

st_cite(mens_incorporearum_rerum_notitias_colligit_per_semetipsam, 'dicit enim Augustinus, in IX de Trin., mens ipsa, sicut corporearum rerum notitias per sensus corporis colligit, sic incorporearum rerum per semetipsam', 'for Augustine (De Trin. ix, 3) says: "As the mind itself acquires the knowledge of corporeal things by means of the corporeal senses, so it gains from itself the knowledge of incorporeal things"').
st_cite(huiusmodi_autem_sunt_substantiae_immateriales, 'huiusmodi autem sunt substantiae immateriales', 'but these are the immaterial substances').
st_cite(simile_simili_cognoscitur_res_immateriales, 'simile simili cognoscitur ... cum ergo mens nostra intelligat res materiales, multo magis intelligit res immateriales', 'like is known by like ... since then our mind understands material things, much more is it able to understand immaterial things').
st_cite(magis_assimilatur_mens_humana_rebus_immaterialibus, 'sed magis assimilatur mens humana rebus immaterialibus quam materialibus, cum ipsa mens sit immaterialis', 'but the human mind is more akin to immaterial than to material things; since its own nature is immaterial').
st_cite(excellentiae_intelligibilium_non_corrumpunt_intellectum, 'sed excellentiae intelligibilium non corrumpunt intellectum, ut dicitur in III de anima. Ergo ea quae sunt secundum se maxime intelligibilia, sunt etiam maxime intelligibilia nobis', 'but the intellect is not subject to such a corrupting influence from its object, as is stated De Anima iii, 4. Therefore things which are in themselves in the highest degree of intelligibility, are likewise to us most intelligible').
st_cite(magis_sunt_secundum_se_intelligibiles_substantiae_immateriales, 'manifestum est quod magis sint secundum se intelligibiles substantiae quae secundum suam naturam sunt immateriales', 'it is clear that those substances are more intelligible in themselves whose nature is immaterial').
st_cite(si_substantiae_abstractae_non_possent_intelligi_natura_otiose_egisset, 'Commentator dicit, in II Metaphys., quod si substantiae abstractae non possent intelligi a nobis, tunc natura otiose egisset, quia fecit illud quod est naturaliter in se intellectum, non intellectum ab aliquo', 'the Commentator says (Metaph. ii) that "nature would be frustrated in its end" were we unable to understand abstract substances, "because it would have made what in itself is naturally intelligible not to be understood at all"').
st_cite(nihil_est_otiosum_sive_frustra_in_natura, 'sed nihil est otiosum sive frustra in natura', 'but in nature nothing is idle or purposeless').
st_cite(sicut_sensus_ad_sensibilia_ita_intellectus_ad_intelligibilia, 'sicut se habet sensus ad sensibilia, ita se habet intellectus ad intelligibilia', 'as sense is to the sensible, so is intellect to the intelligible').
st_cite(visus_noster_potest_videre_omnia_corpora, 'sed visus noster potest videre omnia corpora, sive sint superiora et incorruptibilia, sive sint inferiora et corruptibilia', 'but our sight can see all things corporeal, whether superior and incorruptible; or lower and corruptible').
st_cite(in_caelis_dicuntur_huiusmodi_substantiae_esse, 'in caelis autem dicuntur huiusmodi substantiae esse; secundum illud Matth. XVIII, Angeli eorum in caelis', 'but these substances are said to be in heaven, according to Mt. 18:10, "Their angels in heaven"').
st_cite(quae_in_caelis_sunt_quis_investigabit, 'dicitur Sap. IX, quae in caelis sunt, quis investigabit?', 'it is written (Wis. 9:16): "The things that are in heaven, who shall search out?"').
st_cite(intellectus_noster_nihil_intelligit_nisi_convertendo_se_ad_phantasmata, 'secundum Aristotelis sententiam, quam magis experimur, intellectus noster, secundum statum praesentis vitae, naturalem respectum habet ad naturas rerum materialium; unde nihil intelligit nisi convertendo se ad phantasmata', 'in Aristotle''s opinion, which experience corroborates, our intellect in its present state of life has a natural relationship to the natures of material things; and therefore it can only understand by turning to the phantasms').
st_cite(substantias_immateriales_quae_sub_sensu_non_cadunt_intelligere_non_possumus, 'et sic manifestum est quod substantias immateriales, quae sub sensu et imaginatione non cadunt, primo et per se, secundum modum cognitionis nobis expertum, intelligere non possumus', 'thus it clearly appears that immaterial substances which do not fall under sense and imagination, cannot first and "per se" be known by us, according to the mode of knowledge which experience proves us to have').
st_cite(uterque_intellectus_se_extendit_ad_materialia_sola, 'uterque ergo intellectus se extendit, secundum statum praesentis vitae, ad materialia sola; quae intellectus agens facit intelligibilia actu, et recipiuntur in intellectu possibili', 'therefore both intellects, according to the present state of life, extend to material things only, which are made actually intelligible by the active intellect, and are received in the passive intellect').
st_cite(neque_per_intellectum_possibilem_neque_per_agentem_possumus_intelligere_substantias_immateriales, 'unde secundum statum praesentis vitae, neque per intellectum possibilem, neque per intellectum agentem, possumus intelligere substantias immateriales secundum seipsas', 'hence in the present state of life we cannot understand separate immaterial substances in themselves, either by the passive or by the active intellect').
st_cite(intellectus_possibilis_natus_est_informari_similitudinibus_rerum_materialium, 'intellectus autem noster possibilis, secundum statum praesentis vitae, est natus informari similitudinibus rerum materialium a phantasmatibus abstractis, et ideo cognoscit magis materialia quam substantias immateriales', 'now our passive intellect, in the present state of life, is such that it can be informed with similitudes abstracted from phantasms: and therefore it knows material things rather than immaterial substances').
st_cite(mens_ipsa_est_immaterialis, '(implicitum:) ipsa mens est immaterialis, et sic magis assimilatur rebus immaterialibus secundum naturam; sed similitudo naturae non est ratio sufficiens ad cognitionem', '(implicit:) the mind is itself immaterial, and so more akin by nature to immaterial things; but the likeness of nature is not a sufficient cause of knowledge').
st_cite(requiritur_aliqua_proportio_obiecti_ad_potentiam_cognoscitivam, 'requiritur aliqua proportio obiecti ad potentiam cognoscitivam, ut activi ad passivum, et perfectionis ad perfectibile. Unde quod excellentia sensibilia non capiantur a sensu, non sola ratio est quia corrumpunt organa sensibilia; sed etiam quia sunt improportionata potentiis sensitivis', 'there must needs be some proportion between the object and the faculty of knowledge; such as of the active to the passive, and of perfection to the perfectible. Hence that sensible objects of great power are not grasped by the senses, is due not merely to the fact that they corrupt the organ, but also to their being improportionate to the sensitive power').
st_cite(substantiae_immateriales_sunt_improportionatae_intellectui_nostro, 'et hoc modo substantiae immateriales sunt improportionatae intellectui nostro, secundum praesentem statum, ut non possint ab eo intelligi', 'and thus it is that immaterial substances are improportionate to our intellect, in our present state of life, so that it cannot understand them').
st_cite(intelliguntur_enim_a_seipsis_et_a_se_invicem, 'non sequitur quod, si substantiae separatae non intelliguntur a nobis, non intelligantur ab aliquo intellectu, intelliguntur enim a seipsis, et a se invicem. Secundo, quia non est finis substantiarum separatarum ut intelligantur a nobis', 'if separate substances are not understood by us, it does not follow that they are not understood by any intellect; for they are understood by themselves, and by one another. Secondly, to be understood by us is not the end of separate substances').
st_cite(non_eodem_modo_intelliguntur_substantiae_materiales_et_immateriales, 'non autem eodem modo intelliguntur a nobis substantiae materiales, quae intelliguntur per modum abstractionis; et substantiae immateriales, quae non possunt sic a nobis intelligi, quia non sunt earum aliqua phantasmata', 'but we do not understand material and immaterial substances in the same way. The former we understand by a process of abstraction, which is impossible in the case of the latter, for there are no phantasms of what is immaterial').

%   ================================================================
%   a.2  Utrum intellectus noster per cognitionem rerum materialium
%   possit pervenire ad intelligendum substantias immateriales.

conclusio(st(i, 88, 2), prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).

ratio(st(i, 88, 2), obj(1),
      [ humana_mens_materiali_manuductione_utitur - prop(a, intellectus_noster_in_praesenti_vita, led_by_material_guidance_to_the_contemplation_of_immaterial_things),
        per_materialia_manuduci_possumus_ad_intelligendum_substantias_immateriales - prop(a, led_by_material_guidance_to_the_contemplation_of_immaterial_things, understanding_immaterial_substances_perfectly_through_material_things) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
ratio(st(i, 88, 2), obj(2),
      [ scientiae_et_definitiones_sunt_de_substantiis_immaterialibus - prop(a, intellectus_noster_in_praesenti_vita, having_sciences_and_definitions_of_immaterial_substances),
        scientia_est_in_intellectu - prop(a, having_sciences_and_definitions_of_immaterial_substances, understanding_immaterial_substances_perfectly_through_material_things) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
ratio(st(i, 88, 2), obj(3),
      [ ergo_et_aliae_substantiae_immateriales_intelligi_possunt_per_suos_effectus - if(prop(a, anima_humana, understood_by_us_through_its_act_by_which_it_understands_material_things), prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)),
        anima_intelligi_potest_a_nobis_per_actum_suum - prop(a, anima_humana, understood_by_us_through_its_act_by_which_it_understands_material_things) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
ratio(st(i, 88, 2), obj(4),
      [ ergo_aliae_substantiae_immateriales_creatae_intelligi_possunt_per_res_materiales - if(prop(e, substantiae_immateriales_creatae, infinitely_distant_from_their_effects), prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)),
        in_infinitum_distare_a_suis_effectibus_solius_dei_est_proprium - prop(e, substantiae_immateriales_creatae, infinitely_distant_from_their_effects) ],
      prop(a, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
ratio(st(i, 88, 2), sed_contra,
      [ qui_per_materialia_immaterialia_intelligit_corporalibus_incorporalia_apprehendit - prop(a, understanding_immaterial_substances_perfectly_through_material_things, apprehending_incorporeal_things_through_corporeal_things),
        corporalibus_incorporalia_apprehendi_non_possunt - prop(e, intellectus_noster_in_praesenti_vita, apprehending_incorporeal_things_through_corporeal_things) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
%   Against Avempace: abstraction from material quiddities would reach
%   immaterial substances only if these were the forms and species of
%   material things, as the Platonists held; but they are of another
%   nature altogether.
ratio(st(i, 88, 2), respondeo,
      [ intellectus_noster_natus_est_abstrahere_quidditatem_rei_materialis - prop(a, intellectus_noster_in_praesenti_vita, abstracting_the_quiddities_of_material_things_which_are_of_another_nature_than_immaterial_substances),
        quantumcumque_intellectus_abstrahat_nunquam_perveniet_ad_aliquid_simile_substantiae_immateriali - prop(e, abstracting_the_quiddities_of_material_things_which_are_of_another_nature_than_immaterial_substances, understanding_immaterial_substances_perfectly_through_material_things) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
%   Ad 3: the soul knows itself by its own proper act, which shows its
%   power and nature perfectly; neither this nor anything else in
%   material things is adequate to the power of immaterial substances.
ratio(st(i, 88, 2), ad(3),
      [ huiusmodi_non_adaequant_virtutes_substantiarum_immaterialium - prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things) ],
      prop(e, intellectus_noster_in_praesenti_vita, understanding_immaterial_substances_perfectly_through_material_things)).
%   Ad 4: created immaterial substances agree with material ones in the
%   logical genus, being in the predicament of substance; God in no
%   genus.  So something can be known affirmatively of the angels
%   according to a common notion, though not according to the species.
ratio(st(i, 88, 2), ad(4),
      [ conveniunt_cum_substantiis_materialibus_in_genere_logico - prop(a, substantiae_immateriales_creatae, agreeing_with_material_substances_in_the_logical_genus),
        aliquid_affirmative_potest_cognosci_de_angelis_secundum_rationem_communem - prop(a, agreeing_with_material_substances_in_the_logical_genus, known_by_us_according_to_a_common_notion_but_not_according_to_the_species) ],
      prop(a, substantiae_immateriales_creatae, known_by_us_according_to_a_common_notion_but_not_according_to_the_species)).

%   Ad 1: from material things we rise to some knowledge of immaterial
%   things, not to perfect knowledge.
solutio(st(i, 88, 2), 1, distinguo(humana_mens_materiali_manuductione_utitur, sensus(ad_aliqualem_cognitionem_immaterialium_rerum), sensus(ad_perfectam_cognitionem_immaterialium_rerum))).
%   Ad 2: the sciences treat of them by way of remotion and of some
%   relation to material things, not so that we apprehend their
%   quiddities.
solutio(st(i, 88, 2), 2, distinguo(scientiae_et_definitiones_sunt_de_substantiis_immaterialibus, sensus(per_viam_remotionis_et_alicuius_habitudinis_ad_res_materiales), sensus(ut_earum_quidditates_apprehendamus))).
solutio(st(i, 88, 2), 3, nego(ergo_et_aliae_substantiae_immateriales_intelligi_possunt_per_suos_effectus)).
%   Ad 4: the angels can be known through material things according to
%   a common notion, not according to the notion of their species.
solutio(st(i, 88, 2), 4, distinguo(ergo_aliae_substantiae_immateriales_creatae_intelligi_possunt_per_res_materiales, sensus(secundum_rationem_communem), sensus(secundum_rationem_speciei))).

st_cite(humana_mens_materiali_manuductione_utitur, 'dicit enim Dionysius, I cap. Cael. Hier., quod non est possibile humanae menti ad immaterialem illam sursum excitari caelestium hierarchiarum contemplationem, nisi secundum se materiali manuductione utatur', 'for Dionysius says (Coel. Hier. i) that "the human mind cannot be raised up to immaterial contemplation of the heavenly hierarchies, unless it is led thereto by material guidance according to its own nature"').
st_cite(per_materialia_manuduci_possumus_ad_intelligendum_substantias_immateriales, 'relinquitur ergo quod per materialia manuduci possumus ad intelligendum substantias immateriales', 'therefore we can be led by material things to know immaterial substances').
st_cite(scientiae_et_definitiones_sunt_de_substantiis_immaterialibus, 'sed scientiae et definitiones sunt de substantiis immaterialibus, definit enim Damascenus Angelum; et de Angelis aliqua documenta traduntur tam in theologicis quam in philosophicis disciplinis', 'but there are sciences and definitions of immaterial substances; for Damascene defines an angel (De Fide Orth. ii, 3); and we find angels treated of both in theology and philosophy').
st_cite(scientia_est_in_intellectu, 'scientia est in intellectu', 'science resides in the intellect').
st_cite(ergo_et_aliae_substantiae_immateriales_intelligi_possunt_per_suos_effectus, 'anima humana est de genere substantiarum immaterialium ... ergo et aliae substantiae immateriales intelligi possunt a nobis per suos effectus in rebus materialibus', 'the human soul belongs to the genus of immaterial substances ... therefore also other material substances can be understood by us, through their material effects').
st_cite(anima_intelligi_potest_a_nobis_per_actum_suum, 'sed ipsa intelligi potest a nobis per actum suum, quo intelligit materialia', 'but it can be understood by us through its act by which it understands material things').
st_cite(ergo_aliae_substantiae_immateriales_creatae_intelligi_possunt_per_res_materiales, 'illa sola causa per suos effectus comprehendi non potest, quae in infinitum distat a suis effectibus ... ergo aliae substantiae immateriales creatae intelligi possunt a nobis per res materiales', 'the only cause which cannot be comprehended through its effects is that which is infinitely distant from them ... therefore other created immaterial substances can be understood by us through material things').
st_cite(in_infinitum_distare_a_suis_effectibus_solius_dei_est_proprium, 'hoc autem solius Dei est proprium', 'and this belongs to God alone').
st_cite(qui_per_materialia_immaterialia_intelligit_corporalibus_incorporalia_apprehendit, '(implicitum:) qui per res materiales substantias immateriales intelligit, corporalibus incorporalia apprehendit', '(implicit:) whoever understands immaterial substances through material things understands the incorporeal through the corporeal').
st_cite(corporalibus_incorporalia_apprehendi_non_possunt, 'Dionysius dicit, I cap. de Div. Nom., quod sensibilibus intelligibilia, et compositis simplicia, et corporalibus incorporalia apprehendi non possunt', 'Dionysius says (Div. Nom. i) that "intelligible things cannot be understood through sensible things, nor composite things through simple, nor incorporeal through corporeal"').
st_cite(intellectus_noster_natus_est_abstrahere_quidditatem_rei_materialis, 'intellectus noster natus sit abstrahere quidditatem rei materialis a materia ... supposito quod substantiae immateriales sint omnino alterius rationis a quidditatibus materialium rerum', 'the nature of our intellect is to abstract the quiddity of material things from matter ... supposing, on the contrary, that immaterial substances differ altogether from the quiddity of material things').
st_cite(quantumcumque_intellectus_abstrahat_nunquam_perveniet_ad_aliquid_simile_substantiae_immateriali, 'quantumcumque intellectus noster abstrahat quidditatem rei materialis a materia, nunquam perveniet ad aliquid simile substantiae immateriali. Et ideo per substantias materiales non possumus perfecte substantias immateriales intelligere', 'however much our intellect abstract the quiddity of material things from matter, it could never arrive at anything akin to immaterial substance. Therefore we are not able perfectly to understand immaterial substances through material substances').
st_cite(huiusmodi_non_adaequant_virtutes_substantiarum_immaterialium, 'anima humana intelligit seipsam per suum intelligere, quod est actus proprius eius, perfecte demonstrans virtutem eius et naturam. Sed neque per hoc, neque per alia quae in rebus materialibus inveniuntur, perfecte cognosci potest immaterialium substantiarum virtus et natura, quia huiusmodi non adaequant earum virtutes', 'the human soul understands itself through its own act of understanding, which is proper to it, showing perfectly its power and nature. But the power and nature of immaterial substances cannot be perfectly known through such act, nor through any other material thing, because there is no proportion between the latter and the power of the former').
st_cite(conveniunt_cum_substantiis_materialibus_in_genere_logico, 'substantiae immateriales creatae in genere quidem naturali non conveniunt cum substantiis materialibus ... conveniunt tamen cum eis in genere logico, quia etiam substantiae immateriales sunt in praedicamento substantiae', 'created immaterial substances are not in the same natural genus as material substances ... but they belong to the same logical genus, because even immaterial substances are in the predicament of substance').
st_cite(aliquid_affirmative_potest_cognosci_de_angelis_secundum_rationem_communem, 'unde per similitudines rerum materialium aliquid affirmative potest cognosci de Angelis secundum rationem communem, licet non secundum rationem speciei', 'hence through the likeness derived from material things we can know something positive concerning the angels, according to some common notion, though not according to the specific nature').

%   ================================================================
%   a.3  Utrum Deus sit primum quod a mente humana cognoscitur.

conclusio(st(i, 88, 3), prop(e, god, first_known_by_us_in_this_life)).
conclusio(st(i, 88, 3), prop(a, quidditas_rei_materialis, first_known_by_us_in_this_life)).

ratio(st(i, 88, 3), obj(1),
      [ illud_in_quo_omnia_alia_cognoscuntur_est_primo_cognitum - prop(a, that_in_which_all_others_are_known_and_by_which_we_judge_others, first_known_by_us_in_this_life),
        omnia_in_luce_primae_veritatis_cognoscimus - prop(a, god, that_in_which_all_others_are_known_and_by_which_we_judge_others) ],
      prop(a, god, first_known_by_us_in_this_life)).
ratio(st(i, 88, 3), obj(2),
      [ propter_quod_unumquodque_et_illud_magis_primo_cognitum - prop(a, the_cause_of_all_our_knowledge, first_known_by_us_in_this_life),
        deus_est_causa_omnis_nostrae_cognitionis - prop(a, god, the_cause_of_all_our_knowledge) ],
      prop(a, god, first_known_by_us_in_this_life)).
ratio(st(i, 88, 3), obj(3),
      [ id_quod_primo_cognoscitur_in_imagine_est_exemplar - prop(a, the_exemplar_of_the_image_in_our_mind, first_known_by_us_in_this_life),
        in_mente_nostra_est_dei_imago - prop(a, god, the_exemplar_of_the_image_in_our_mind) ],
      prop(a, god, first_known_by_us_in_this_life)).
ratio(st(i, 88, 3), sed_contra,
      [ quod_primo_cognoscitur_a_nobis_videtur - prop(a, first_known_by_us_in_this_life, seen_by_man),
        deum_nemo_vidit_unquam - prop(e, god, seen_by_man) ],
      prop(e, god, first_known_by_us_in_this_life)).
%   If in this life we cannot understand created immaterial substances,
%   much less the essence of the uncreated substance: rather we come to
%   know God through creatures (Rom. 1:20).
ratio(st(i, 88, 3), respondeo(1),
      [ deus_est_substantia_increata - prop(a, god, an_uncreated_substance_whose_essence_we_understand_still_less_than_created_immaterial_substances),
        multo_minus_potest_intelligere_essentiam_substantiae_increatae - prop(e, an_uncreated_substance_whose_essence_we_understand_still_less_than_created_immaterial_substances, first_known_by_us_in_this_life) ],
      prop(e, god, first_known_by_us_in_this_life)).
ratio(st(i, 88, 3), respondeo(2),
      [ primum_quod_intelligitur_est_quidditas_rei_materialis - prop(a, quidditas_rei_materialis, the_proper_object_of_our_intellect),
        obiectum_intellectus_primo_intelligitur - prop(a, the_proper_object_of_our_intellect, first_known_by_us_in_this_life) ],
      prop(a, quidditas_rei_materialis, first_known_by_us_in_this_life)).

%   Ad 1: we understand all things in the light of the first truth
%   inasmuch as the light of our intellect is an impression of it; and
%   that light is not what is understood but that by which.
solutio(st(i, 88, 3), 1, distinguo(omnia_in_luce_primae_veritatis_cognoscimus, sensus(ut_id_quo_intelligitur), sensus(ut_id_quod_intelligitur))).
%   Ad 2: the axiom holds of things of one order; other things are known
%   on account of God not as the first thing known, but as the first
%   cause of the knowing power.
solutio(st(i, 88, 3), 2, distinguo(propter_quod_unumquodque_et_illud_magis_primo_cognitum, sensus(in_his_quae_sunt_unius_ordinis), sensus(in_his_quae_sunt_diversorum_ordinum))).
%   Ad 3: it would follow were the image in our mind perfect, as the Son
%   is the perfect image of the Father; but it is imperfect.
solutio(st(i, 88, 3), 3, distinguo(id_quod_primo_cognoscitur_in_imagine_est_exemplar, sensus(in_imagine_perfecta), sensus(in_imagine_imperfecta))).

st_cite(illud_in_quo_omnia_alia_cognoscuntur_est_primo_cognitum, 'illud enim in quo omnia alia cognoscuntur, et per quod de aliis iudicamus, est primo cognitum a nobis; sicut lux ab oculo, et principia prima ab intellectu', 'for that object in which all others are known, and by which we judge others, is the first thing known to us; as light is to the eye, and first principles to the intellect').
st_cite(omnia_in_luce_primae_veritatis_cognoscimus, 'sed omnia in luce primae veritatis cognoscimus, et per eam de omnibus iudicamus; ut dicit Augustinus in libro de Trin., et in libro de vera Relig.', 'but we know all things in the light of the first truth, and thereby judge of all things, as Augustine says (De Trin. xii, 2; De Vera Relig. xxxi)').
st_cite(propter_quod_unumquodque_et_illud_magis_primo_cognitum, 'propter quod unumquodque, et illud magis', 'whatever causes a thing to be such is more so').
st_cite(deus_est_causa_omnis_nostrae_cognitionis, 'sed Deus est causa omnis nostrae cognitionis, ipse enim est lux vera, quae illuminat omnem hominem venientem in hunc mundum, ut dicitur Ioan. I', 'but God is the cause of all our knowledge; for He is "the true light which enlighteneth every man that cometh into this world" (Jn. 1:9)').
st_cite(id_quod_primo_cognoscitur_in_imagine_est_exemplar, 'id quod primo cognoscitur in imagine, est exemplar quo imago formatur', 'what is first known in the image is the exemplar to which it is made').
st_cite(in_mente_nostra_est_dei_imago, 'sed in mente nostra est Dei imago, ut Augustinus dicit', 'but in our mind is the image of God, as Augustine says').
st_cite(quod_primo_cognoscitur_a_nobis_videtur, '(implicitum:) quod primo a nobis cognoscitur, ab homine videtur', '(implicit:) what is first known by us is seen by man').
st_cite(deum_nemo_vidit_unquam, 'dicitur Ioan. I, Deum nemo vidit unquam', '"No man hath seen God at any time" (Jn. 1:18)').
st_cite(deus_est_substantia_increata, 'cum intellectus humanus, secundum statum praesentis vitae, non possit intelligere substantias immateriales creatas, ut dictum est; multo minus potest intelligere essentiam substantiae increatae', 'since the human intellect in the present state of life cannot understand even immaterial created substances, much less can it understand the essence of the uncreated substance').
st_cite(multo_minus_potest_intelligere_essentiam_substantiae_increatae, 'unde simpliciter dicendum est quod Deus non est primum quod a nobis cognoscitur; sed magis per creaturas in Dei cognitionem pervenimus', 'hence it must be said simply that God is not the first object of our knowledge. Rather do we know God through creatures').
st_cite(primum_quod_intelligitur_est_quidditas_rei_materialis, 'quidditas rei materialis, quae est nostri intellectus obiectum, ut multoties supra dictum est', 'the "quiddity of a material thing," which is the proper object of our intellect, as appears above in many passages').
st_cite(obiectum_intellectus_primo_intelligitur, 'primum autem quod intelligitur a nobis secundum statum praesentis vitae, est quidditas rei materialis', 'while the first object of our knowledge in this life is the "quiddity of a material thing"').
