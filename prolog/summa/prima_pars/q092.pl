/*  summa/prima_pars/q092.pl -- I q.92, the production of the woman.

    De productione mulieris: the woman was fittingly made in the first
    production of things (a.1), from man (a.2), from his rib (a.3), and
    immediately by God (a.4).  Texts are in
    summa/data/prima_pars/q092.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum mulier debuerit produci in prima rerum productione.

conclusio(st(i, 92, 1), prop(a, mulier, fittingly_made_in_the_first_production_of_things)).

ratio(st(i, 92, 1), obj(1),
      [ femina_est_mas_occasionatus - prop(a, mulier, misbegotten_and_defective),
        nihil_occasionatum_debuit_esse_in_prima_institutione - prop(e, misbegotten_and_defective, fittingly_made_in_the_first_production_of_things) ],
      prop(e, mulier, fittingly_made_in_the_first_production_of_things)).
ratio(st(i, 92, 1), obj(2),
      [ mulier_naturaliter_est_minoris_virtutis_et_dignitatis - prop(a, mulier, naturally_of_less_strength_and_dignity_than_man),
        subiectio_et_minoratio_ex_peccato_est_subsecuta - prop(e, naturally_of_less_strength_and_dignity_than_man, fittingly_made_in_the_first_production_of_things) ],
      prop(e, mulier, fittingly_made_in_the_first_production_of_things)).
ratio(st(i, 92, 1), obj(3),
      [ deus_praescivit_mulierem_futuram_occasionem_peccati - prop(a, mulier, foreseen_as_an_occasion_of_sin_to_man),
        occasiones_peccatorum_sunt_amputandae - prop(e, foreseen_as_an_occasion_of_sin_to_man, fittingly_made_in_the_first_production_of_things) ],
      prop(e, mulier, fittingly_made_in_the_first_production_of_things)).
ratio(st(i, 92, 1), sed_contra,
      [ faciamus_ei_adiutorium_simile_sibi - prop(a, mulier, fittingly_made_in_the_first_production_of_things) ],
      prop(a, mulier, fittingly_made_in_the_first_production_of_things)).
%   The woman was made as a helper to man, not in other works, where a
%   man is better helped by another man, but in generation.  In perfect
%   animals the active power of generation is in the male, the passive
%   in the female; and man, ordered further to the nobler work of
%   understanding, needed the two powers the more distinct, the female
%   produced apart from the male, though joined in one flesh.
ratio(st(i, 92, 1), respondeo,
      [ necessarium_fuit_feminam_fieri_in_adiutorium_generationis - prop(a, mulier, a_helper_of_man_in_the_work_of_generation),
        homo_ordinatur_ad_nobilius_opus_vitae_quod_est_intelligere - prop(a, a_helper_of_man_in_the_work_of_generation, fittingly_made_in_the_first_production_of_things) ],
      prop(a, mulier, fittingly_made_in_the_first_production_of_things)).
%   Ad 1: as regards the particular nature, the female is defective and
%   misbegotten; as regards nature in general, she is intended by nature
%   for the work of generation, and that intention depends on God, the
%   universal author of nature.
ratio(st(i, 92, 1), ad(1),
      [ femina_est_de_intentione_naturae - prop(a, mulier, included_in_the_intention_of_universal_nature),
        instituendo_naturam_etiam_feminam_produxit - prop(a, included_in_the_intention_of_universal_nature, fittingly_made_in_the_first_production_of_things) ],
      prop(a, mulier, fittingly_made_in_the_first_production_of_things)).
%   Ad 2: subjection is twofold: servile, for the good of the one who
%   rules, which came after sin; and economic or civil, for the good of
%   the subjects, which would have been before sin, and by which the
%   woman is naturally subject to man, discretion of reason abounding
%   more in man.
ratio(st(i, 92, 1), ad(2),
      [ femina_subiecta_est_viro_subiectione_oeconomica - prop(a, mulier, subject_to_man_by_economic_or_civil_subjection) ],
      prop(a, mulier, subject_to_man_by_economic_or_civil_subjection)).
%   Ad 3: had God taken from the world everything from which man took
%   occasion of sin, the universe would have been imperfect; the common
%   good is not to be taken away to avoid a particular evil, God being
%   able to order any evil to good.
ratio(st(i, 92, 1), ad(3),
      [ remansisset_universum_imperfectum - prop(a, mulier, a_good_whose_removal_would_leave_the_universe_imperfect) ],
      prop(a, mulier, a_good_whose_removal_would_leave_the_universe_imperfect)).

solutio(st(i, 92, 1), 1, distinguo(femina_est_mas_occasionatus, sensus(per_respectum_ad_naturam_particularem), sensus(per_comparationem_ad_naturam_universalem))).
solutio(st(i, 92, 1), 2, distinguo(subiectio_et_minoratio_ex_peccato_est_subsecuta, sensus(de_subiectione_servili), sensus(de_subiectione_oeconomica_vel_civili))).
solutio(st(i, 92, 1), 3, distinguo(occasiones_peccatorum_sunt_amputandae, sensus(si_occasio_tolli_possit_sine_detrimento_boni_communis), sensus(si_ea_subtracta_universum_remaneret_imperfectum))).

st_cite(femina_est_mas_occasionatus, 'dicit enim philosophus, in libro de Generat. Animal., quod femina est mas occasionatus', 'for the Philosopher says (De Gener. ii, 3), that "the female is a misbegotten male"').
st_cite(nihil_occasionatum_debuit_esse_in_prima_institutione, 'sed nihil occasionatum et deficiens debuit esse in prima rerum institutione', 'but nothing misbegotten or defective should have been in the first production of things').
st_cite(mulier_naturaliter_est_minoris_virtutis_et_dignitatis, 'sed mulier naturaliter est minoris virtutis et dignitatis quam vir, semper enim honorabilius est agens patiente', 'but woman is naturally of less strength and dignity than man; "for the agent is always more honorable than the patient"').
st_cite(subiectio_et_minoratio_ex_peccato_est_subsecuta, 'subiectio et minoratio ex peccato est subsecuta, nam, ad mulierem dictum est post peccatum, Gen. III, sub viri potestate eris', 'subjection and limitation were a result of sin, for to the woman was it said after sin (Gn. 3:16): "Thou shalt be under the man''s power"').
st_cite(deus_praescivit_mulierem_futuram_occasionem_peccati, 'sed Deus praescivit quod mulier esset futura viro in occasionem peccati', 'but God foresaw that the woman would be an occasion of sin to man').
st_cite(occasiones_peccatorum_sunt_amputandae, 'occasiones peccatorum sunt amputandae', 'occasions of sin should be cut off').
st_cite(faciamus_ei_adiutorium_simile_sibi, 'non est bonum hominem esse solum; faciamus ei adiutorium simile sibi', 'it is not good for man to be alone; let us make him a helper like to himself').
st_cite(necessarium_fuit_feminam_fieri_in_adiutorium_generationis, 'necessarium fuit feminam fieri, sicut Scriptura dicit, in adiutorium viri ... sed in adiutorium generationis', 'it was necessary for woman to be made, as the Scripture says, as a "helper" to man ... but as a helper in the work of generation').
st_cite(homo_ordinatur_ad_nobilius_opus_vitae_quod_est_intelligere, 'homo autem adhuc ordinatur ad nobilius opus vitae, quod est intelligere. Et ideo adhuc in homine debuit esse maiori ratione distinctio utriusque virtutis, ut seorsum produceretur femina a mare', 'but man is yet further ordered to a still nobler vital action, and that is intellectual operation. Therefore there was greater reason for the distinction of these two forces in man; so that the female should be produced separately from the male').
st_cite(femina_est_de_intentione_naturae, 'sed per comparationem ad naturam universalem, femina non est aliquid occasionatum, sed est de intentione naturae ad opus generationis ordinata', 'on the other hand, as regards human nature in general, woman is not misbegotten, but is included in nature''s intention as directed to the work of generation').
st_cite(instituendo_naturam_etiam_feminam_produxit, 'intentio autem naturae universalis dependet ex Deo, qui est universalis auctor naturae. Et ideo instituendo naturam, non solum marem, sed etiam feminam produxit', 'now the general intention of nature depends on God, Who is the universal Author of nature. Therefore, in producing nature, God formed not only the male but also the female').
st_cite(femina_subiecta_est_viro_subiectione_oeconomica, 'et sic ex tali subiectione naturaliter femina subiecta est viro, quia naturaliter in homine magis abundat discretio rationis', 'so by such a kind of subjection woman is naturally subject to man, because in man the discretion of reason predominates').
st_cite(remansisset_universum_imperfectum, 'si omnia ex quibus homo sumpsit occasionem peccandi, Deus subtraxisset a mundo, remansisset universum imperfectum', 'if God had deprived the world of all those things which proved an occasion of sin, the universe would have been imperfect').

%   ================================================================
%   a.2  Utrum mulier debuerit fieri ex viro.

conclusio(st(i, 92, 2), prop(a, mulier, fittingly_made_from_man)).

ratio(st(i, 92, 2), obj(1),
      [ sexus_communis_est_homini_et_aliis_animalibus - prop(a, mulier, the_female_of_a_kind_whose_sex_is_common_to_other_animals),
        in_aliis_animalibus_feminae_non_sunt_factae_ex_maribus - prop(e, the_female_of_a_kind_whose_sex_is_common_to_other_animals, fittingly_made_from_man) ],
      prop(e, mulier, fittingly_made_from_man)).
ratio(st(i, 92, 2), obj(2),
      [ mas_et_femina_sunt_eiusdem_speciei - prop(a, mulier, of_the_same_species_as_man),
        eorum_quae_sunt_eiusdem_speciei_eadem_est_materia - prop(e, of_the_same_species_as_man, fittingly_made_from_man) ],
      prop(e, mulier, fittingly_made_from_man)).
ratio(st(i, 92, 2), obj(3),
      [ mulier_facta_est_in_adiutorium_viro_ad_generationem - prop(a, mulier, a_helper_of_man_in_the_work_of_generation),
        nimia_propinquitas_reddit_personam_ineptam - prop(e, a_helper_of_man_in_the_work_of_generation, fittingly_made_from_man) ],
      prop(e, mulier, fittingly_made_from_man)).
ratio(st(i, 92, 2), sed_contra,
      [ creavit_ex_ipso_adiutorium_sibi_simile - prop(a, mulier, fittingly_made_from_man) ],
      prop(a, mulier, fittingly_made_from_man)).
%   Four reasons why it was fitting, more than in the other animals.
%   First, the dignity of the first man: as God is the principle of the
%   whole universe, so he, in likeness to God, is the principle of his
%   whole species.
ratio(st(i, 92, 2), respondeo(1),
      [ ut_primo_homini_dignitas_servaretur - prop(a, mulier, formed_so_that_the_first_man_might_be_the_principle_of_his_whole_species),
        deus_fecit_ex_uno_omne_genus_hominum - prop(a, formed_so_that_the_first_man_might_be_the_principle_of_his_whole_species, fittingly_made_from_man) ],
      prop(a, mulier, fittingly_made_from_man)).
%   Second, that man might love the woman more, knowing her made from
%   himself; most needed in the human species, where male and female
%   live together for life.
ratio(st(i, 92, 2), respondeo(2),
      [ ut_vir_magis_diligeret_mulierem - prop(a, mulier, formed_that_man_might_love_her_more_knowing_her_made_from_himself),
        mas_et_femina_commanent_per_totam_vitam - prop(a, formed_that_man_might_love_her_more_knowing_her_made_from_himself, fittingly_made_from_man) ],
      prop(a, mulier, fittingly_made_from_man)).
%   Third, man and woman are joined not only for generation but for
%   domestic life, in which the man is the head of the woman; so she is
%   fittingly formed from him as from her principle.
ratio(st(i, 92, 2), respondeo(3),
      [ coniunguntur_propter_domesticam_vitam - prop(a, mulier, joined_to_man_in_a_domestic_life_of_which_man_is_the_head),
        convenienter_ex_viro_formata_est_sicut_ex_suo_principio - prop(a, joined_to_man_in_a_domestic_life_of_which_man_is_the_head, fittingly_made_from_man) ],
      prop(a, mulier, fittingly_made_from_man)).
%   Fourth, the sacramental reason: it figures that the Church takes her
%   origin from Christ.
ratio(st(i, 92, 2), respondeo(4),
      [ figuratur_quod_ecclesia_a_christo_sumit_principium - prop(a, mulier, formed_as_a_figure_of_the_church_taking_her_origin_from_christ),
        sacramentum_hoc_magnum_est - prop(a, formed_as_a_figure_of_the_church_taking_her_origin_from_christ, fittingly_made_from_man) ],
      prop(a, mulier, fittingly_made_from_man)).
%   Ad 1 is clear from the respondeo ("magis quam in aliis animalibus").
%   Ad 2: created nature, determined to one, produces a determinate
%   species from determinate matter; the divine power, being infinite,
%   can make the same species from any matter, a man from the slime of
%   the earth and a woman from man.
ratio(st(i, 92, 2), ad(2),
      [ virtus_divina_potest_idem_secundum_speciem_ex_quacumque_materia_facere - prop(a, mulier, made_by_the_divine_power_that_can_make_the_same_species_from_any_matter) ],
      prop(a, mulier, made_by_the_divine_power_that_can_make_the_same_species_from_any_matter)).
%   Ad 3: the affinity that impedes matrimony comes from natural
%   generation; the woman was produced from man not by it but by the
%   divine power alone, and Eve is not called the daughter of Adam.
ratio(st(i, 92, 2), ad(3),
      [ mulier_non_est_producta_per_naturalem_generationem - prop(a, mulier, produced_from_man_by_the_divine_power_alone) ],
      prop(a, mulier, produced_from_man_by_the_divine_power_alone)).

solutio(st(i, 92, 2), 1, distinguo(in_aliis_animalibus_feminae_non_sunt_factae_ex_maribus, sensus(in_aliis_animalibus), sensus(in_homine_propter_rationes_ei_proprias))).
solutio(st(i, 92, 2), 2, distinguo(eorum_quae_sunt_eiusdem_speciei_eadem_est_materia, sensus(quantum_ad_naturam_creatam), sensus(quantum_ad_virtutem_divinam_infinitam))).
solutio(st(i, 92, 2), 3, distinguo(nimia_propinquitas_reddit_personam_ineptam, sensus(de_propinquitate_ex_naturali_generatione), sensus(de_productione_sola_virtute_divina))).

st_cite(sexus_communis_est_homini_et_aliis_animalibus, 'sexus enim communis est homini et aliis animalibus', 'for sex belongs both to man and animals').
st_cite(in_aliis_animalibus_feminae_non_sunt_factae_ex_maribus, 'sed in aliis animalibus feminae non sunt factae ex maribus', 'but in the other animals the female was not made from the male').
st_cite(mas_et_femina_sunt_eiusdem_speciei, 'sed mas et femina sunt eiusdem speciei', 'but male and female are of the same species').
st_cite(eorum_quae_sunt_eiusdem_speciei_eadem_est_materia, 'eorum quae sunt eiusdem speciei, eadem est materia ... Cum igitur vir fuerit factus ex limo terrae, ex eodem debuit fieri femina, et non ex viro', 'things of the same species are of the same matter ... Therefore, as man was made of the slime of the earth, so woman should have been made of the same, and not from man').
st_cite(mulier_facta_est_in_adiutorium_viro_ad_generationem, 'mulier facta est in adiutorium viro ad generationem', 'woman was made to be a helpmate to man in the work of generation').
st_cite(nimia_propinquitas_reddit_personam_ineptam, 'sed nimia propinquitas reddit personam ad hoc ineptam, unde personae propinquae a matrimonio excluduntur', 'but close relationship makes a person unfit for that office; hence near relations are debarred from intermarriage').
st_cite(creavit_ex_ipso_adiutorium_sibi_simile, 'creavit ex ipso, scilicet viro, adiutorium sibi simile, idest mulierem', '"He created of him," that is, out of man, "a helpmate like to himself," that is, woman').
st_cite(ut_primo_homini_dignitas_servaretur, 'ut in hoc quaedam dignitas primo homini servaretur, ut, secundum Dei similitudinem, esset ipse principium totius suae speciei, sicut Deus est principium totius universi', 'in order thus to give the first man a certain dignity consisting in this, that as God is the principle of the whole universe, so the first man, in likeness to God, was the principle of the whole human race').
st_cite(deus_fecit_ex_uno_omne_genus_hominum, 'unde et Paulus dicit, Act. XVII, quod Deus fecit ex uno omne genus hominum', 'wherefore Paul says that "God made the whole human race from one"').
st_cite(ut_vir_magis_diligeret_mulierem, 'ut vir magis diligeret mulierem, et ei inseparabilius inhaereret, dum cognosceret eam ex se esse productam', 'that man might love woman all the more, and cleave to her more closely, knowing her to be fashioned from himself').
st_cite(mas_et_femina_commanent_per_totam_vitam, 'et hoc maxime necessarium fuit in specie humana, in qua mas et femina commanent per totam vitam, quod non contingit in aliis animalibus', 'this was most necessary as regards the human race, in which the male and female live together for life; which is not the case with other animals').
st_cite(coniunguntur_propter_domesticam_vitam, 'mas et femina coniunguntur in hominibus non solum propter necessitatem generationis, ut in aliis animalibus; sed etiam propter domesticam vitam, in qua sunt alia opera viri et feminae, et in qua vir est caput mulieris', 'the human male and female are united, not only for generation, as with other animals, but also for the purpose of domestic life, in which each has his or her particular duty, and in which the man is the head of the woman').
st_cite(convenienter_ex_viro_formata_est_sicut_ex_suo_principio, 'unde convenienter ex viro formata est femina, sicut ex suo principio', 'wherefore it was suitable for the woman to be made out of man, as out of her principle').
st_cite(figuratur_quod_ecclesia_a_christo_sumit_principium, 'quarto est ratio sacramentalis; figuratur enim per hoc quod Ecclesia a Christo sumit principium', 'fourthly, there is a sacramental reason for this. For by this is signified that the Church takes her origin from Christ').
st_cite(sacramentum_hoc_magnum_est, 'unde apostolus dicit, ad Ephes. V, sacramentum hoc magnum est, ego autem dico in Christo et in Ecclesia', 'wherefore the Apostle says (Eph. 5:32): "This is a great sacrament; but I speak in Christ and in the Church."').
st_cite(virtus_divina_potest_idem_secundum_speciem_ex_quacumque_materia_facere, 'sed virtus divina, cum sit infinita, potest idem secundum speciem ex quacumque materia facere; sicut virum ex limo terrae, et mulierem ex viro', 'on the other hand, the Divine Power, being infinite, can produce things of the same species out of any matter, such as a man from the slime of the earth, and a woman from out of man').
st_cite(mulier_non_est_producta_per_naturalem_generationem, 'sed mulier non est producta a viro per naturalem generationem, sed sola virtute divina, unde Eva non dicitur filia Adae', 'woman, however, was not produced from man by natural generation, but by the Divine Power alone. Wherefore Eve is not called the daughter of Adam').

%   ================================================================
%   a.3  Utrum mulier debuerit formari de costa viri.

conclusio(st(i, 92, 3), prop(a, mulier, fittingly_formed_from_the_rib_of_man)).

ratio(st(i, 92, 3), obj(1),
      [ costa_viri_fuit_multo_minor_quam_corpus_mulieris - prop(a, mulier, one_whose_body_could_come_from_the_rib_only_by_addition),
        magis_ex_illo_addito_mulier_formata_diceretur - prop(e, one_whose_body_could_come_from_the_rib_only_by_addition, fittingly_formed_from_the_rib_of_man) ],
      prop(e, mulier, fittingly_formed_from_the_rib_of_man)).
ratio(st(i, 92, 3), obj(2),
      [ costa_adae_fuit_de_perfectione_corporis_eius - prop(a, mulier, formed_from_a_rib_belonging_to_the_perfection_of_adam),
        ea_subtracta_remansit_imperfectum - prop(e, formed_from_a_rib_belonging_to_the_perfection_of_adam, fittingly_formed_from_the_rib_of_man) ],
      prop(e, mulier, fittingly_formed_from_the_rib_of_man)).
ratio(st(i, 92, 3), obj(3),
      [ mulier_formata_est_de_costa_a_viro_separata - prop(a, mulier, formed_from_a_rib_taken_from_man),
        costa_non_potest_separari_sine_dolore - prop(e, formed_from_a_rib_taken_from_man, fittingly_formed_from_the_rib_of_man) ],
      prop(e, mulier, fittingly_formed_from_the_rib_of_man)).
ratio(st(i, 92, 3), sed_contra,
      [ aedificavit_dominus_deus_costam_in_mulierem - prop(a, mulier, fittingly_formed_from_the_rib_of_man) ],
      prop(a, mulier, fittingly_formed_from_the_rib_of_man)).
%   First, to signify the social union of man and woman: she is not to
%   rule over man, so not made from his head, nor to be despised by him
%   as a slave, so not made from his feet.
ratio(st(i, 92, 3), respondeo(1),
      [ neque_mulier_debet_dominari_neque_despici - prop(a, mulier, one_who_should_neither_rule_over_man_nor_be_despised_by_him_as_a_slave),
        ad_significandum_socialem_coniunctionem - prop(a, one_who_should_neither_rule_over_man_nor_be_despised_by_him_as_a_slave, fittingly_formed_from_the_rib_of_man) ],
      prop(a, mulier, fittingly_formed_from_the_rib_of_man)).
%   Second, for the sacrament: from the side of Christ sleeping on the
%   Cross flowed blood and water, the sacraments by which the Church was
%   established.
ratio(st(i, 92, 3), respondeo(2),
      [ de_latere_christi_fluxerunt_sacramenta - prop(a, mulier, formed_as_a_figure_of_the_church_established_from_the_side_of_christ),
        conveniens_fuit_mulierem_formari_de_costa_propter_sacramentum - prop(a, formed_as_a_figure_of_the_church_established_from_the_side_of_christ, fittingly_formed_from_the_rib_of_man) ],
      prop(a, mulier, fittingly_formed_from_the_rib_of_man)).
%   Ad 1: matter cannot be multiplied without addition unless it is
%   rarefied, and no rarefaction appears; so matter was added, by
%   creation or, more probably, by conversion, as with the five loaves.
%   Yet the woman is said to be made from the rib, because the addition
%   was made to the matter of the rib already there.
ratio(st(i, 92, 3), ad(1),
      [ necesse_est_ponere_additionem_materiae - prop(a, mulier, one_whose_body_could_come_from_the_rib_only_by_addition),
        dicitur_ex_costa_mulierem_formasse - prop(a, mulier, fittingly_formed_from_the_rib_of_man) ],
      prop(i, one_whose_body_could_come_from_the_rib_only_by_addition, fittingly_formed_from_the_rib_of_man)).
%   Ad 2: the rib belonged to Adam's perfection, not as an individual,
%   but as the principle of the species, as the seed to the begetter's;
%   so much more could the divine power form the woman's body from it
%   without pain.  Ad 3 is clear from this.
ratio(st(i, 92, 3), ad(2),
      [ costa_fuit_de_perfectione_adae_prout_erat_principium_speciei - prop(a, mulier, formed_from_a_rib_belonging_to_adam_as_the_principle_of_the_species) ],
      prop(a, mulier, formed_from_a_rib_belonging_to_adam_as_the_principle_of_the_species)).

solutio(st(i, 92, 3), 1, nego(magis_ex_illo_addito_mulier_formata_diceretur)).
solutio(st(i, 92, 3), 2, distinguo(ea_subtracta_remansit_imperfectum, sensus(si_costa_esset_de_perfectione_adae_ut_individui), sensus(si_costa_esset_de_perfectione_adae_ut_principii_speciei))).
solutio(st(i, 92, 3), 3, distinguo(costa_non_potest_separari_sine_dolore, sensus(si_costa_naturali_operatione_separaretur), sensus(si_costa_virtute_divina_separaretur))).

st_cite(costa_viri_fuit_multo_minor_quam_corpus_mulieris, 'costa enim viri fuit multo minor quam corpus mulieris. Sed ex minori non potest fieri maius, nisi vel per additionem ... vel etiam per rarefactionem ... Non autem invenitur corpus mulieris rarius quam viri', 'for the rib was much smaller than the woman''s body. Now from a smaller thing a larger thing can be made only ... either by addition ... or by rarefaction ... But the woman''s body is not more rarefied than man''s').
st_cite(magis_ex_illo_addito_mulier_formata_diceretur, 'quod si fuisset, magis ex illo addito mulier formata diceretur quam de costa', 'and then the woman ought to have been described as made out of that which was added, rather than out of the rib itself').
st_cite(costa_adae_fuit_de_perfectione_corporis_eius, 'in operibus primo creatis non fuit aliquid superfluum. Costa ergo Adae fuit de perfectione corporis eius', 'in those things which were first created there was nothing superfluous. Therefore a rib of Adam belonged to the integrity of his body').
st_cite(ea_subtracta_remansit_imperfectum, 'ergo, ea subtracta, remansit imperfectum. Quod videtur inconveniens', 'so, if a rib was removed, his body remained imperfect; which is unreasonable to suppose').
st_cite(mulier_formata_est_de_costa_a_viro_separata, '(implicitum:) mulier formata est de costa a viro separata', '(implicit:) the woman was formed from a rib taken from the man').
st_cite(costa_non_potest_separari_sine_dolore, 'costa non potest separari ab homine sine dolore. Sed dolor non fuit ante peccatum', 'a rib cannot be removed from man without pain. But there was no pain before sin').
st_cite(aedificavit_dominus_deus_costam_in_mulierem, 'aedificavit dominus Deus costam quam tulerat de Adam, in mulierem', 'God built the rib, which He took from Adam, into a woman').
st_cite(neque_mulier_debet_dominari_neque_despici, 'neque enim mulier debet dominari in virum, et ideo non est formata de capite. Neque debet a viro despici, tanquam serviliter subiecta, et ideo non est formata de pedibus', 'for the woman should neither "use authority over man," and so she was not made from his head; nor was it right for her to be subject to man''s contempt as his slave, and so she was not made from his feet').
st_cite(ad_significandum_socialem_coniunctionem, 'primo quidem, ad significandum quod inter virum et mulierem debet esse socialis coniunctio', 'first, to signify the social union of man and woman').
st_cite(de_latere_christi_fluxerunt_sacramenta, 'quia de latere Christi dormientis in cruce fluxerunt sacramenta, idest sanguis et aqua, quibus est Ecclesia instituta', 'for from the side of Christ sleeping on the Cross the Sacraments flowed').
st_cite(conveniens_fuit_mulierem_formari_de_costa_propter_sacramentum, 'conveniens fuit mulierem formari de costa viri ... Secundo, propter sacramentum', 'it was right for the woman to be made from a rib of man ... Secondly, for the sacramental signification').
st_cite(necesse_est_ponere_additionem_materiae, 'unde, cum non appareat rarefactio in talibus multiplicationibus, necesse est ponere additionem materiae, vel per creationem; vel, quod probabilius est, per conversionem', 'wherefore, as no rarefaction is apparent in such multiplication of matter, we must admit an addition of matter: either by creation, or which is more probable, by conversion').
st_cite(dicitur_ex_costa_mulierem_formasse, 'dicitur tamen vel ex quinque panibus turbas pavisse, vel ex costa mulierem formasse, quia additio facta est ad materiam praeexistentem costae vel panum', 'nevertheless, we say that the crowds were fed with five loaves, or that woman was made from the rib, because an addition was made to the already existing matter of the loaves and of the rib').
st_cite(costa_fuit_de_perfectione_adae_prout_erat_principium_speciei, 'costa illa fuit de perfectione Adae, non prout erat individuum quoddam, sed prout erat principium speciei, sicut semen est de perfectione generantis', 'the rib belonged to the integral perfection of Adam, not as an individual, but as the principle of the human race; just as the semen belongs to the perfection of the begetter').

%   ================================================================
%   a.4  Utrum mulier sit immediate formata a Deo.

conclusio(st(i, 92, 4), prop(a, mulier, produced_immediately_by_god)).

ratio(st(i, 92, 4), obj(1),
      [ mulier_facta_est_de_viro_eiusdem_speciei - prop(a, mulier, made_from_one_like_it_in_species),
        nullum_individuum_ex_simili_productum_fit_immediate_a_deo - prop(e, made_from_one_like_it_in_species, produced_immediately_by_god) ],
      prop(e, mulier, produced_immediately_by_god)).
ratio(st(i, 92, 4), obj(2),
      [ corpus_mulieris_ex_materia_corporali_est_formatum - prop(a, mulier, formed_of_corporeal_matter),
        corporalia_dispensantur_a_deo_per_angelos - prop(e, formed_of_corporeal_matter, produced_immediately_by_god) ],
      prop(e, mulier, produced_immediately_by_god)).
ratio(st(i, 92, 4), obj(3),
      [ corpus_mulieris_secundum_causales_rationes_productum_fuit - prop(a, mulier, preexisting_in_the_causal_virtues_of_the_corporeal_creature),
        quae_praeextiterunt_secundum_rationes_causales_producuntur_virtute_creaturae - prop(e, preexisting_in_the_causal_virtues_of_the_corporeal_creature, produced_immediately_by_god) ],
      prop(e, mulier, produced_immediately_by_god)).
ratio(st(i, 92, 4), sed_contra,
      [ formare_costam_ut_mulier_esset_non_potuit_nisi_deus - prop(a, mulier, produced_immediately_by_god) ],
      prop(a, mulier, produced_immediately_by_god)).
%   The natural generation of each species is from determinate matter,
%   for man the human seed; from any other matter a human individual
%   cannot be generated naturally; and God alone, the author of nature,
%   can produce things outside the order of nature.
ratio(st(i, 92, 4), respondeo,
      [ mulier_formata_est_de_costa_viri_non_ex_semine - prop(a, mulier, a_human_individual_formed_from_matter_other_than_human_seed),
        ex_alia_materia_individuum_humanum_generari_non_potest_naturaliter - prop(a, a_human_individual_formed_from_matter_other_than_human_seed, produced_outside_the_order_of_nature),
        solus_deus_potest_praeter_naturae_ordinem_producere - prop(a, produced_outside_the_order_of_nature, produced_immediately_by_god) ],
      prop(a, mulier, produced_immediately_by_god)).
%   Ad 1 holds of an individual begotten from its like in species by
%   natural generation.
%   Ad 2: whether the angels ministered in forming the woman we do not
%   know; but it is certain that, as the man's body was not formed by
%   the angels from the slime, so neither the woman's from the rib.
ratio(st(i, 92, 4), ad(2),
      [ nec_corpus_mulieris_formatum_fuit_per_angelos - prop(e, mulier, formed_by_the_angels) ],
      prop(e, mulier, formed_by_the_angels)).
%   Ad 3: the first condition of things did not require that the woman
%   be made so, only that she could be; her body pre-existed in causal
%   virtues in passive potentiality only, ordered to the active power of
%   the Creator.
ratio(st(i, 92, 4), ad(3),
      [ corpus_mulieris_praeextitit_secundum_potentiam_passivam_tantum - prop(a, mulier, preexisting_in_causal_virtues_in_passive_potentiality_only) ],
      prop(a, mulier, preexisting_in_causal_virtues_in_passive_potentiality_only)).

solutio(st(i, 92, 4), 1, distinguo(nullum_individuum_ex_simili_productum_fit_immediate_a_deo, sensus(generatione_naturali), sensus(praeter_naturae_ordinem_sola_virtute_divina))).
solutio(st(i, 92, 4), 2, distinguo(corporalia_dispensantur_a_deo_per_angelos, sensus(quantum_ad_ministerium_angelorum_circa_corpora), sensus(quantum_ad_omnia_quae_deus_in_creatura_corporea_facit))).
solutio(st(i, 92, 4), 3, distinguo(quae_praeextiterunt_secundum_rationes_causales_producuntur_virtute_creaturae, sensus(secundum_potentiam_activam_et_passivam), sensus(secundum_potentiam_passivam_tantum))).

st_cite(mulier_facta_est_de_viro_eiusdem_speciei, 'sed mulier facta est de viro, qui est eiusdem speciei cum ipsa', 'but the woman was made from a man who is of the same species').
st_cite(nullum_individuum_ex_simili_productum_fit_immediate_a_deo, 'nullum enim individuum ex simili secundum speciem productum, fit immediate a Deo', 'for no individual is produced immediately by God from another individual alike in species').
st_cite(corpus_mulieris_ex_materia_corporali_est_formatum, 'sed corpus mulieris ex materia corporali est formatum', 'but the woman''s body was formed from corporeal matter').
st_cite(corporalia_dispensantur_a_deo_per_angelos, 'Augustinus dicit, III de Trin., quod corporalia dispensantur a Deo per Angelos', 'Augustine (De Trin. iii, 4) says that corporeal things are governed by God through the angels').
st_cite(corpus_mulieris_secundum_causales_rationes_productum_fuit, 'sed secundum causales rationes corpus mulieris in primis operibus productum fuit', 'but the woman''s body was produced in its causal virtues among the first created works').
st_cite(quae_praeextiterunt_secundum_rationes_causales_producuntur_virtute_creaturae, 'ea quae praeextiterunt in creaturis secundum rationes causales, producuntur virtute alicuius creaturae, et non immediate a Deo', 'those things which pre-exist in creatures as to their causal virtues are produced by the power of some creature, and not immediately by God').
st_cite(formare_costam_ut_mulier_esset_non_potuit_nisi_deus, 'formare vel aedificare costam ut mulier esset, non potuit nisi Deus, a quo universa natura subsistit', 'God alone, to Whom all nature owes its existence, could form or build up the woman from the man''s rib').
st_cite(mulier_formata_est_de_costa_viri_non_ex_semine, '(implicitum:) mulier formata est de costa viri, non ex semine humano', '(implicit:) the woman was formed from the rib of man, not from human semen').
st_cite(ex_alia_materia_individuum_humanum_generari_non_potest_naturaliter, 'materia autem ex qua naturaliter generatur homo, est semen humanum viri vel feminae. Unde ex alia quacumque materia individuum humanae speciei generari non potest naturaliter', 'now the matter whence man is naturally begotten is the human semen of man or woman. Wherefore from any other matter an individual of the human species cannot naturally be generated').
st_cite(solus_deus_potest_praeter_naturae_ordinem_producere, 'solus autem Deus, qui est naturae institutor, potest praeter naturae ordinem res in esse producere', 'now God alone, the Author of nature, can produce an effect into existence outside the ordinary course of nature').
st_cite(nec_corpus_mulieris_formatum_fuit_per_angelos, 'certum tamen est quod, sicut corpus viri de limo non fuit formatum per Angelos, ita nec corpus mulieris de costa viri', 'but it is certain that, as the body of man was not formed by the angels from the slime of the earth, so neither was the body of the woman formed by them from the man''s rib').
st_cite(corpus_mulieris_praeextitit_secundum_potentiam_passivam_tantum, 'et ideo secundum causales rationes praeextitit corpus mulieris in primis operibus, non secundum potentiam activam, sed secundum potentiam passivam tantum, in ordine ad potentiam activam creatoris', 'therefore the body of the woman did indeed pre-exist in these causal virtues, in the things first created; not as regards active potentiality, but as regards a potentiality passive in relation to the active potentiality of the Creator').
