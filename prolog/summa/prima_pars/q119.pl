/*  summa/prima_pars/q119.pl -- I q.119, the propagation of man as to
    the body.

    De propagatione hominis quantum ad corpus: food is really changed
    into true human nature, taking the specific form of flesh and bone
    (a.1); the semen is from the surplus food, being potentially the
    whole, not something cut off from the actual whole (a.2).  Texts are
    in summa/data/prima_pars/q119.pl.  This ends the Prima Pars.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum aliquid de alimento convertatur in veritatem humanae
%        naturae.

conclusio(st(i, 119, 1), prop(a, alimentum, changed_into_true_human_nature)).

%   Obj 1: whatever enters the mouth is cast out into the privy; and what
%   is cast out is not changed into true human nature.
ratio(st(i, 119, 1), obj(1),
      [ quod_emittitur_non_transit_in_veritatem_humanae_naturae - prop(e, cast_out_into_the_privy, changed_into_true_human_nature),
        omne_quod_in_os_intrat_per_secessum_emittitur - prop(a, alimentum, cast_out_into_the_privy) ],
      prop(e, alimentum, changed_into_true_human_nature)).
%   Obj 2: what belongs to true human nature belongs to the species; and
%   what is formed from food comes and goes, and so is flesh as to the
%   matter, not as to the species.
ratio(st(i, 119, 1), obj(2),
      [ quod_pertinet_ad_veritatem_humanae_naturae_pertinet_ad_speciem - prop(a, changed_into_true_human_nature, changed_into_flesh_belonging_to_the_species),
        id_in_quod_alimentum_convertitur_est_caro_secundum_materiam - prop(e, alimentum, changed_into_flesh_belonging_to_the_species) ],
      prop(e, alimentum, changed_into_true_human_nature)).
%   Obj 3: the radical humour, once lost, cannot be recovered; and it
%   could be, if food were changed into it.
ratio(st(i, 119, 1), obj(3),
      [ posset_restitui_humidum_si_alimentum_converteretur_in_ipsum - if(prop(a, alimentum, changed_into_true_human_nature), prop(a, humidum_radicale, able_to_be_recovered_once_lost)),
        humidum_radicale_si_deperdatur_restitui_non_potest - prop(e, humidum_radicale, able_to_be_recovered_once_lost) ],
      prop(e, alimentum, changed_into_true_human_nature)).
%   Obj 4: then whatever is lost could be restored, and man could insure
%   himself against death for ever by taking food.
ratio(st(i, 119, 1), obj(4),
      [ homo_posset_per_sumptionem_alimenti_in_perpetuum_se_contra_mortem_tueri - if(prop(a, alimentum, changed_into_true_human_nature), prop(i, man, able_to_insure_himself_against_death_for_ever_by_taking_food)),
        implicitum_nullus_homo_potest_se_contra_mortem_in_perpetuum_tueri - prop(e, man, able_to_insure_himself_against_death_for_ever_by_taking_food) ],
      prop(e, alimentum, changed_into_true_human_nature)).
%   Obj 5: then nothing of what was in a man at the beginning would be
%   left in him at the end, and he would not be numerically the same man
%   throughout his life; which is incongruous.
ratio(st(i, 119, 1), obj(5),
      [ non_esset_idem_homo_numero_per_totam_vitam_suam - if(prop(a, alimentum, changed_into_true_human_nature), prop(o, man, numerically_the_same_throughout_his_life)),
        implicitum_homo_est_idem_numero_per_totam_vitam - prop(a, man, numerically_the_same_throughout_his_life) ],
      prop(e, alimentum, changed_into_true_human_nature)).
%   Sed contra: Augustine: bodily food, having lost its form, is changed
%   into the texture of the members; and this belongs to true human
%   nature.
ratio(st(i, 119, 1), sed_contra,
      [ fabrica_membrorum_pertinet_ad_veritatem_humanae_naturae - prop(a, changed_into_the_texture_of_the_members, changed_into_true_human_nature),
        alimenta_carnis_corrupta_in_membrorum_fabricam_migrant - prop(a, alimentum, changed_into_the_texture_of_the_members) ],
      prop(a, alimentum, changed_into_true_human_nature)).
%   Food is really changed into true human nature, by assuming the
%   specific form of flesh and bone.
ratio(st(i, 119, 1), respondeo(1),
      [ alimentum_vere_convertitur_in_veritatem_humanae_naturae - prop(a, alimentum, changed_into_true_human_nature) ],
      prop(a, alimentum, changed_into_true_human_nature)).
%   The human body is multiplied only by food being changed into true
%   human nature: not by rarefaction, nor by creation of new matter.
ratio(st(i, 119, 1), respondeo(2),
      [ multiplicatio_corporis_humani_non_fit_nisi_per_conversionem_alimenti - prop(a, corpus_humanum, multiplied_only_by_the_change_of_food_into_it) ],
      prop(a, corpus_humanum, multiplied_only_by_the_change_of_food_into_it)).
%   There would be no renewal unless what is formed from food took the
%   place of what is lost; so as what was there before, it belongs to
%   true human nature.
ratio(st(i, 119, 1), respondeo(3),
      [ unde_sicut_id_quod_primo_inerat_ita_id_quod_ex_alimento_generatur - prop(a, taking_the_place_of_what_is_lost, belonging_to_true_human_nature),
        non_esset_restauratio_nisi_quod_ex_alimento_generatur_succederet - prop(a, quod_ex_alimento_generatur, taking_the_place_of_what_is_lost) ],
      prop(a, quod_ex_alimento_generatur, belonging_to_true_human_nature)).
%   Ad 1: not the whole, but something from every kind of food, is cast
%   out.
ratio(st(i, 119, 1), ad(1),
      [ dominus_non_dicit_quod_totum_per_secessum_emittatur - prop(e, alimentum, cast_out_into_the_privy) ],
      prop(e, alimentum, cast_out_into_the_privy)).
%   Ad 2: the distinction is of the same flesh under different
%   considerations: what is added and that to which it is added are made
%   one nature by mixing.
ratio(st(i, 119, 1), ad(2),
      [ non_potest_alia_esse_natura_eius_quod_advenit_et_eius_cui_advenit - prop(a, alimentum, changed_into_flesh_belonging_to_the_species) ],
      prop(a, alimentum, changed_into_flesh_belonging_to_the_species)).
%   Ad 3: the radical humour is whatever the virtue of the species is
%   founded on, and cannot be renewed once taken away, as a hand
%   amputated.
ratio(st(i, 119, 1), ad(3),
      [ humidum_radicale_si_subtrahatur_restitui_non_potest - prop(e, humidum_radicale, able_to_be_recovered_once_lost) ],
      prop(e, humidum_radicale, able_to_be_recovered_once_lost)).
%   Ad 4: every virtue of a passible body is weakened by continuous
%   action, and when it fails altogether the animal dies.
ratio(st(i, 119, 1), ad(4),
      [ deficiente_virtute_conversiva_totaliter_animal_moritur - prop(e, man, able_to_insure_himself_against_death_for_ever_by_taking_food) ],
      prop(e, man, able_to_insure_himself_against_death_for_ever_by_taking_food)).
%   Ad 5: as the same fire remains when wood is laid on, so the living
%   body renewed by nourishment.
ratio(st(i, 119, 1), ad(5),
      [ semper_remanet_idem_ignis_numero_et_similiter_in_corporibus_viventibus - prop(a, man, numerically_the_same_throughout_his_life) ],
      prop(a, man, numerically_the_same_throughout_his_life)).

%   Ad 1: "all" is said, not "the whole": something of every food.
solutio(st(i, 119, 1), 1, distinguo(omne_quod_in_os_intrat_per_secessum_emittitur, sensus(de_aliquo_impuro_cuiuslibet_cibi), sensus(de_toto_quod_in_os_intrat))).
solutio(st(i, 119, 1), 2, nego(id_in_quod_alimentum_convertitur_est_caro_secundum_materiam)).
solutio(st(i, 119, 1), 3, nego(posset_restitui_humidum_si_alimentum_converteretur_in_ipsum)).
solutio(st(i, 119, 1), 4, nego(homo_posset_per_sumptionem_alimenti_in_perpetuum_se_contra_mortem_tueri)).
solutio(st(i, 119, 1), 5, nego(non_esset_idem_homo_numero_per_totam_vitam_suam)).

st_cite(quod_emittitur_non_transit_in_veritatem_humanae_naturae, 'Sed quod emittitur, non transit in veritatem humanae naturae', 'But what is cast out is not changed into the reality of human nature').
st_cite(omne_quod_in_os_intrat_per_secessum_emittitur, 'Dicitur enim Matth. XV, omne quod in os intrat, in ventrem vadit, et per secessum emittitur', 'For it is written ...: "Whatsoever entereth into the mouth, goeth into the belly, and is cast out into the privy."').
st_cite(quod_pertinet_ad_veritatem_humanae_naturae_pertinet_ad_speciem, 'Sed hoc pertinet ad veritatem humanae naturae, quod pertinet ad speciem eius', 'But what belongs to true human nature belongs to the species').
st_cite(id_in_quod_alimentum_convertitur_est_caro_secundum_materiam, 'Quod autem ex alimento generatur, advenit et recedit. Ergo id in quod alimentum convertitur, est caro secundum materiam, non autem caro secundum speciem', 'Now what is formed from food comes and goes. Therefore what is produced from food is flesh belonging to matter, not to the species').
st_cite(posset_restitui_humidum_si_alimentum_converteretur_in_ipsum, 'ad veritatem humanae naturae pertinere videtur humidum radicale ... Posset autem restitui, si alimentum converteretur in ipsum humidum', 'the "radical humor" seems to belong to the reality of human nature ... But it could be recovered if the food were changed into the humor').
st_cite(humidum_radicale_si_deperdatur_restitui_non_potest, 'humidum radicale; quod si deperdatur, restitui non potest, ut medici dicunt', 'if it be lost, it cannot be recovered, according to physicians').
st_cite(homo_posset_per_sumptionem_alimenti_in_perpetuum_se_contra_mortem_tueri, 'si alimentum transiret in veritatem humanae naturae, quidquid in homine deperditur, restaurari posset. Sed mors hominis non accidit nisi per deperditionem alicuius. Posset igitur homo per sumptionem alimenti in perpetuum se contra mortem tueri', 'if the food were changed into true human nature, whatever is lost in man could be restored. But man''s death is due only to the loss of something. Therefore man would be able by taking food to insure himself against death in perpetuity').
st_cite(implicitum_nullus_homo_potest_se_contra_mortem_in_perpetuum_tueri, '(implicitum:) nullus homo potest per sumptionem alimenti in perpetuum se contra mortem tueri', '(implicit:) no man can by taking food insure himself against death in perpetuity').
st_cite(non_esset_idem_homo_numero_per_totam_vitam_suam, 'si alimentum in veritatem humanae naturae transiret ... Si ergo homo diu viveret, sequeretur quod nihil quod in eo fuit materialiter in principio suae generationis, finaliter remaneret in ipso. Et sic non esset idem homo numero per totam vitam suam', 'if the food is changed into true human nature ... If therefore a man lived long enough, it would follow that in the end nothing would be left in him of what belonged to him at the beginning. Consequently he would not be numerically the same man throughout his life').
st_cite(implicitum_homo_est_idem_numero_per_totam_vitam, '(implicitum:) Hoc autem est inconveniens, scilicet quod homo non sit idem numero per totam vitam suam', '(implicit:) But this is incongruous, namely that a man should not be numerically the same throughout his life').
st_cite(fabrica_membrorum_pertinet_ad_veritatem_humanae_naturae, 'Sed fabrica membrorum pertinet ad veritatem humanae naturae', 'But the texture of the members belongs to true human nature').
st_cite(alimenta_carnis_corrupta_in_membrorum_fabricam_migrant, 'dicit Augustinus, in libro de vera Relig., alimenta carnis corrupta, idest amittentia formam suam, in membrorum fabricam migrant', 'Augustine says ...: "The bodily food when corrupted, that is, having lost its form, is changed into the texture of the members."').
st_cite(alimentum_vere_convertitur_in_veritatem_humanae_naturae, 'dicendum est quod alimentum vere convertitur in veritatem humanae naturae, inquantum vere accipit speciem carnis et ossis et huiusmodi partium', 'it must be said that the food is really changed into the true human nature by reason of its assuming the specific form of flesh, bones and such like parts').
st_cite(multiplicatio_corporis_humani_non_fit_nisi_per_conversionem_alimenti, 'Unde relinquitur quod multiplicatio corporis humani non fit nisi per hoc, quod alimentum convertitur in veritatem humani corporis', 'Consequently the multiplication of the human body can only be the result of the food being changed into the true human nature').
st_cite(unde_sicut_id_quod_primo_inerat_ita_id_quod_ex_alimento_generatur, 'Unde sicut id quod primo inerat, est de veritate humanae naturae, ita et id quod ex alimento generatur', 'Wherefore just as that which was there previously belonged to true human nature, so also does that which is formed from the food').
st_cite(non_esset_restauratio_nisi_quod_ex_alimento_generatur_succederet, 'Non autem esset restauratio, nisi id quod ex alimento generatur, succederet in locum deperditi', 'But there would be no renewal, unless what is formed from the food, took the place of what is lost').
st_cite(dominus_non_dicit_quod_totum_per_secessum_emittatur, 'dominus non dicit quod totum quod in os intrat, per secessum emittatur, sed omne, quia de quolibet cibo aliquid impurum per secessum emittitur', 'Our Lord does not say that the "whole" of what enters into the mouth, but "all" ... because something from every kind of food is cast out into the privy').
st_cite(non_potest_alia_esse_natura_eius_quod_advenit_et_eius_cui_advenit, 'non potest alia esse natura eius quod advenit, et eius cui advenit, cum iam sit factum unum per veram mixtionem ... haec distinctio philosophi non est secundum diversas carnes, sed est eiusdem carnis secundum diversam considerationem', 'that which is added, and that to which it is added, cannot be different natures, since they are already made one by being mixed together ... this distinction of the Philosopher is not of different kinds of flesh, but of the same flesh considered from different points of view').
st_cite(humidum_radicale_si_subtrahatur_restitui_non_potest, 'ad humidum radicale intelligitur pertinere totum id in quo fundatur virtus speciei. Quod si subtrahatur, restitui non potest, sicut si amputetur manus aut pes', 'The "radical humor" is said to comprise whatever the virtue of the species is founded on. If this be taken away it cannot be renewed; as when a man''s hand or foot is amputated').
st_cite(deficiente_virtute_conversiva_totaliter_animal_moritur, 'omnis virtus in corpore passibili per continuam actionem debilitatur ... Deinde, deficiente huiusmodi virtute totaliter, animal moritur', 'Every virtue of a passible body is weakened by continuous action ... In fine, when this virtue fails altogether, the animal dies').
st_cite(semper_remanet_idem_ignis_numero_et_similiter_in_corporibus_viventibus, 'semper remanet idem ignis numero, quia semper quod additur, transit in praeexistens. Et similiter est intelligendum in corporibus viventibus', 'the same identical fire will remain all the time: because that which is added passes into what pre-existed. It is the same with living bodies').

%   ================================================================
%   a.2  Utrum semen, quod est humanae generationis principium, sit de
%        superfluo alimenti.

conclusio(st(i, 119, 2), prop(a, semen, produced_from_the_surplus_food)).

%   Obj 1: Damascene: generation produces from the substance of the
%   begetter that which is begotten; and what is generated is produced
%   from the semen.
ratio(st(i, 119, 2), obj(1),
      [ generatio_est_opus_naturae_ex_substantia_generantis - prop(a, that_from_which_the_begotten_is_produced, from_the_substance_of_the_begetter),
        id_quod_generatur_generatur_ex_semine - prop(a, semen, that_from_which_the_begotten_is_produced) ],
      prop(a, semen, from_the_substance_of_the_begetter)).
%   Obj 2: the son is like his father in what he receives from him; and
%   if the semen were from the surplus food, a man would receive nothing
%   from his grandfather, and be no more like him than other men.
ratio(st(i, 119, 2), obj(2),
      [ non_assimilaretur_aliquis_avo_magis_quam_aliis_hominibus - if(prop(a, semen, produced_from_the_surplus_food), prop(e, man, more_like_to_his_grandfather_than_to_other_men)),
        implicitum_aliquis_assimilatur_avo_magis_quam_aliis - prop(i, man, more_like_to_his_grandfather_than_to_other_men) ],
      prop(e, semen, produced_from_the_surplus_food)).
%   Obj 3: the begetter's food is sometimes the flesh of cows and pigs;
%   so the man begotten would be more akin to them than to his father.
ratio(st(i, 119, 2), obj(3),
      [ homo_generatus_maiorem_affinitatem_haberet_cum_bove_quam_cum_patre - if(prop(a, semen, produced_from_the_surplus_food), prop(i, man, more_akin_to_the_cow_than_to_his_father)),
        implicitum_nullus_homo_est_magis_affinis_bovi_quam_patri - prop(e, man, more_akin_to_the_cow_than_to_his_father) ],
      prop(e, semen, produced_from_the_surplus_food)).
%   Obj 4: Augustine: we were in Adam not only by seminal virtue but also
%   in the very substance of the body; which would not be, if the semen
%   were from the surplus food.
ratio(st(i, 119, 2), obj(4),
      [ hoc_non_esset_si_semen_esset_ex_superfluo_alimenti - if(prop(a, semen, produced_from_the_surplus_food), prop(o, homo_ex_virili_semine_genitus, in_adam_by_seminal_virtue_and_in_the_substance_of_the_body)),
        nos_fuimus_in_adam_secundum_seminalem_rationem_et_corpulentam_substantiam - prop(a, homo_ex_virili_semine_genitus, in_adam_by_seminal_virtue_and_in_the_substance_of_the_body) ],
      prop(e, semen, produced_from_the_surplus_food)).
%   Sed contra: the Philosopher proves in many ways that the semen is
%   surplus food.
ratio(st(i, 119, 2), sed_contra,
      [ philosophus_probat_multipliciter_quod_semen_est_superfluum_alimenti - prop(a, semen, produced_from_the_surplus_food) ],
      prop(a, semen, produced_from_the_surplus_food)).
%   The semen is the whole potentially; and what is potentially the whole
%   is what is generated from food before it is changed into the
%   substance of the members.
ratio(st(i, 119, 2), respondeo(1),
      [ quod_est_in_potentia_ad_totum_generatur_ex_alimento - prop(a, potentially_the_whole, produced_from_the_surplus_food),
        semen_magis_est_in_potentia_totum - prop(a, semen, potentially_the_whole) ],
      prop(a, semen, produced_from_the_surplus_food)).
%   The semen cannot be a solution from what is already changed into the
%   substance of the members: it is not separated from the actual whole.
ratio(st(i, 119, 2), respondeo(2),
      [ semen_non_est_decisum_ab_eo_quod_erat_actu_totum - prop(e, semen, from_the_substance_of_the_begetter) ],
      prop(e, semen, from_the_substance_of_the_begetter)).
%   Ad 2: likeness is from the form of the agent: there is in the semen a
%   virtue derived from the soul of the grandfather through the father.
ratio(st(i, 119, 2), ad(2),
      [ in_semine_est_virtus_derivata_ab_anima_avi_mediante_patre - prop(i, man, more_like_to_his_grandfather_than_to_other_men) ],
      prop(i, man, more_like_to_his_grandfather_than_to_other_men)).
%   Ad 3: kinship is not in relation to matter, but to the derivation of
%   the forms.
ratio(st(i, 119, 2), ad(3),
      [ affinitas_non_attenditur_secundum_materiam - prop(e, man, more_akin_to_the_cow_than_to_his_father) ],
      prop(e, man, more_akin_to_the_cow_than_to_his_father)).
%   Ad 4: both the seminal virtue and the corporeal substance were in
%   Adam as in principle, even though the semen is from the surplus food.
ratio(st(i, 119, 2), ad(4),
      [ utrumque_fuit_in_adam_secundum_originem - prop(a, homo_ex_virili_semine_genitus, in_adam_by_seminal_virtue_and_in_the_substance_of_the_body) ],
      prop(a, homo_ex_virili_semine_genitus, in_adam_by_seminal_virtue_and_in_the_substance_of_the_body)).

%   Ad 1: generation is from the begetter's substance inasmuch as the
%   semen owes its virtue to his form and is in potentiality to his
%   substance; not as something cut off from it.
solutio(st(i, 119, 2), 1, distinguo(generatio_est_opus_naturae_ex_substantia_generantis, sensus(inquantum_semen_habet_virtutem_ex_forma_generantis), sensus(quasi_decisum_a_substantia_generantis))).
solutio(st(i, 119, 2), 2, nego(non_assimilaretur_aliquis_avo_magis_quam_aliis_hominibus)).
solutio(st(i, 119, 2), 3, nego(homo_generatus_maiorem_affinitatem_haberet_cum_bove_quam_cum_patre)).
solutio(st(i, 119, 2), 4, nego(hoc_non_esset_si_semen_esset_ex_superfluo_alimenti)).

st_cite(generatio_est_opus_naturae_ex_substantia_generantis, 'Dicit enim Damascenus quod generatio est opus naturae ex substantia generantis producens quod generatur', 'For Damascene says ... that "generation is a work of nature, producing, from the substance of the begetter, that which is begotten."').
st_cite(id_quod_generatur_generatur_ex_semine, 'Sed id quod generatur, generatur ex semine', 'But that which is generated is produced from the semen').
st_cite(non_assimilaretur_aliquis_avo_magis_quam_aliis_hominibus, 'si semen ex quo aliquid generatur, sit de superfluo alimenti; nihil acciperet aliquis ab avo et praecedentibus, in quibus hoc alimentum nullo modo fuit. Ergo non assimilaretur aliquis avo et praecedentibus, magis quam aliis hominibus', 'if the semen from which something is generated, is produced from the surplus food, a man would receive nothing from his grandfather and his ancestors in whom the food never existed. Therefore a man would not be more like to his grandfather or ancestors, than to any other men').
st_cite(implicitum_aliquis_assimilatur_avo_magis_quam_aliis, '(implicitum:) secundum hoc filius assimilatur patri, quod ab eo aliquid accipit; et aliquis assimilatur avo magis quam aliis hominibus', '(implicit:) the son is like his father, in respect of that which he receives from him; and some man is more like to his grandfather than to other men').
st_cite(homo_generatus_maiorem_affinitatem_haberet_cum_bove_quam_cum_patre, 'alimentum hominis generantis quandoque est ex carnibus bovis, vel porci ... Si igitur semen esset de superfluo alimenti, homo generatus ex semine maiorem affinitatem haberet cum bove et porco, quam cum patre et aliis consanguineis', 'the food of the generator is sometimes the flesh of cows, pigs and suchlike. If therefore, the semen were produced from surplus food, the man begotten of such semen would be more akin to the cow and the pig, than to his father or other relations').
st_cite(implicitum_nullus_homo_est_magis_affinis_bovi_quam_patri, '(implicitum:) nullus homo maiorem affinitatem habet cum bove et porco quam cum patre', '(implicit:) no man is more akin to the cow and the pig than to his father').
st_cite(hoc_non_esset_si_semen_esset_ex_superfluo_alimenti, 'Hoc autem non esset, si semen esset ex superfluo alimenti', 'But this would not be, if the semen were produced from surplus food').
st_cite(nos_fuimus_in_adam_secundum_seminalem_rationem_et_corpulentam_substantiam, 'Augustinus dicit, X super Gen. ad Litt., quod nos fuimus in Adam non solum secundum seminalem rationem, sed etiam secundum corpulentam substantiam', 'Augustine says ... that we were in Adam "not only by seminal virtue, but also in the very substance of the body."').
st_cite(philosophus_probat_multipliciter_quod_semen_est_superfluum_alimenti, 'philosophus probat multipliciter, in libro de Generat. Animal., quod semen est superfluum alimenti', 'The Philosopher proves in many ways ... that "the semen is surplus food."').
st_cite(quod_est_in_potentia_ad_totum_generatur_ex_alimento, 'Hoc autem quod est in potentia ad totum, est illud quod generatur ex alimento, antequam convertatur in substantiam membrorum', 'Now that which is in potentiality to the whole, is that which is generated from the food, before it is transformed into the substance of the members').
st_cite(semen_magis_est_in_potentia_totum, 'semen ... magis sit in potentia totum, habens virtutem ad productionem totius corporis', 'rather is it the whole, though potentially, having the power ... to produce the whole body').
st_cite(semen_non_est_decisum_ab_eo_quod_erat_actu_totum, 'Relinquitur ergo quod semen non sit decisum ab eo quod erat actu totum', 'It remains to be said, therefore, that the semen is not something separated from what was before the actual whole').
st_cite(in_semine_est_virtus_derivata_ab_anima_avi_mediante_patre, 'non oportet ad hoc quod aliquis assimiletur avo, quod materia corporalis seminis fuerit in avo; sed quod sit in semine aliqua virtus derivata ab anima avi, mediante patre', 'in order for a man to be like his grandfather, there is no need that the corporeal seminal matter should have been in the grandfather; but that there be in the semen a virtue derived from the soul of the grandfather through the father').
st_cite(affinitas_non_attenditur_secundum_materiam, 'affinitas non attenditur secundum materiam, sed magis secundum derivationem formae', 'kinship is not in relation to matter, but rather to the derivation of the forms').
st_cite(utrumque_fuit_in_adam_secundum_originem, 'verbum Augustini non est sic intelligendum, quasi in Adam actu fuerit aut seminalis ratio huius hominis propinqua, aut corpulenta eius substantia, sed utrumque fuit in Adam secundum originem', 'These words of Augustine are not to be understood as though the immediate seminal virtue, or the corporeal substance from which this individual was formed were actually in Adam: but so that both were in Adam as in principle').
