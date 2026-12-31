/*  summa/prima_pars/q097.pl -- I q.97, the preservation of the
    individual in the primitive state.

    De his quae pertinent ad conservationem individui secundum primum
    statum: man in the state of innocence was immortal, not by nature
    but by a supernatural power given to the soul (a.1); impassible in
    the proper sense of passion, passible in the general sense (a.2);
    he needed food (a.3); and the tree of life was in a certain way a
    cause of immortality, not absolutely (a.4).  Texts are in
    summa/data/prima_pars/q097.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homo in statu innocentiae esset immortalis.

conclusio(st(i, 97, 1), prop(a, homo_in_statu_innocentiae, immortal)).
conclusio(st(i, 97, 1), prop(e, homo_in_statu_innocentiae, immortal_by_nature)).

ratio(st(i, 97, 1), obj(1),
      [ mortale_ponitur_in_definitione_hominis - prop(a, homo_in_statu_innocentiae, mortal),
        remota_definitione_aufertur_definitum - prop(e, mortal, immortal) ],
      prop(e, homo_in_statu_innocentiae, immortal)).
ratio(st(i, 97, 1), obj(2),
      [ corruptibile_et_incorruptibile_genere_differunt - prop(a, immortal, one_who_could_not_pass_into_corruptibility),
        implicitum_homo_in_statu_isto_est_corruptibilis - prop(e, homo_in_statu_innocentiae, one_who_could_not_pass_into_corruptibility) ],
      prop(e, homo_in_statu_innocentiae, immortal)).
ratio(st(i, 97, 1), obj(3),
      [ non_per_naturam_quia_nunc_quoque_esset_immortalis - prop(e, homo_in_statu_innocentiae, immortal_by_nature),
        nec_per_gratiam_quia_immortalitatem_recuperasset - if(prop(e, homo_in_statu_innocentiae, immortal_by_nature), prop(e, homo_in_statu_innocentiae, immortal)) ],
      prop(e, homo_in_statu_innocentiae, immortal)).
ratio(st(i, 97, 1), obj(4),
      [ immortalitas_promittitur_homini_in_praemium - prop(a, immortal, in_the_state_of_reward),
        homo_non_fuit_conditus_in_statu_praemii - prop(e, homo_in_statu_innocentiae, in_the_state_of_reward) ],
      prop(e, homo_in_statu_innocentiae, immortal)).
ratio(st(i, 97, 1), sed_contra,
      [ per_peccatum_intravit_mors_in_mundum - prop(a, homo_in_statu_innocentiae, immortal) ],
      prop(a, homo_in_statu_innocentiae, immortal)).
%   A thing is incorruptible on the part of matter (by nature), of form
%   (by glory), or of the efficient cause; in this third way man was
%   immortal, his soul having a supernatural power to preserve the body
%   from all corruption while it remained subject to God.
ratio(st(i, 97, 1), respondeo(1),
      [ inerat_animae_vis_supernaturaliter_divinitus_data - prop(a, homo_in_statu_innocentiae, one_whose_soul_could_preserve_the_body_from_all_corruption),
        hoc_modo_homo_fuisset_incorruptibilis_et_immortalis - prop(a, one_whose_soul_could_preserve_the_body_from_all_corruption, immortal) ],
      prop(a, homo_in_statu_innocentiae, immortal)).
ratio(st(i, 97, 1), respondeo(2),
      [ incorruptibile_secundum_naturam_ex_parte_materiae - prop(a, immortal_by_nature, having_a_body_indissoluble_by_an_intrinsic_vigor_of_immortality),
        non_erat_corpus_indissolubile_per_vigorem_in_eo_existentem - prop(e, homo_in_statu_innocentiae, having_a_body_indissoluble_by_an_intrinsic_vigor_of_immortality) ],
      prop(e, homo_in_statu_innocentiae, immortal_by_nature)).
%   Ad 3: the power of preserving the body was by a gift of grace; grace
%   was recovered for the remission of guilt and the merit of glory, not
%   for the effect of the lost immortality, which was reserved to
%   Christ.
ratio(st(i, 97, 1), ad(3),
      [ vis_illa_praeservandi_corpus_erat_per_donum_gratiae - prop(a, homo_in_statu_innocentiae, immortal_by_a_gift_of_grace) ],
      prop(a, homo_in_statu_innocentiae, immortal_by_a_gift_of_grace)).

%   The reply to objections 1 and 2 is one: they proceed of natural
%   incorruptibility and immortality.
solutio(st(i, 97, 1), 1, distinguo(remota_definitione_aufertur_definitum, sensus(de_immortali_per_naturam), sensus(de_immortali_ex_parte_causae_efficientis))).
solutio(st(i, 97, 1), 2, distinguo(corruptibile_et_incorruptibile_genere_differunt, sensus(de_incorruptibili_per_naturam), sensus(de_incorruptibili_ex_parte_causae_efficientis))).
solutio(st(i, 97, 1), 3, nego(nec_per_gratiam_quia_immortalitatem_recuperasset)).
solutio(st(i, 97, 1), 4, distinguo(immortalitas_promittitur_homini_in_praemium, sensus(de_immortalitate_gloriae), sensus(de_immortalitate_collata_in_statu_innocentiae))).

st_cite(mortale_ponitur_in_definitione_hominis, 'mortale enim ponitur in definitione hominis', 'for the term "mortal" belongs to the definition of man').
st_cite(remota_definitione_aufertur_definitum, 'sed remota definitione, aufertur definitum. Ergo si homo erat, non poterat esse immortalis', 'but if you take away the definition, you take away the thing defined. Therefore as long as man was man he could not be immortal').
st_cite(corruptibile_et_incorruptibile_genere_differunt, 'corruptibile et incorruptibile genere differunt, ut dicitur in X Metaphys. Sed eorum quae differunt genere, non est transmutatio in invicem', 'corruptible and incorruptible are generically distinct, as the Philosopher says (Metaph. x, Did. ix, 10). But there can be no passing from one genus to another').
st_cite(implicitum_homo_in_statu_isto_est_corruptibilis, '(implicitum:) homo in statu isto est corruptibilis, quod non posset si primus homo fuisset incorruptibilis', '(implicit:) man is corruptible in the present state, which he could not be if the first man had been incorruptible').
st_cite(non_per_naturam_quia_nunc_quoque_esset_immortalis, 'sed non per naturam, quia, cum natura eadem maneat secundum speciem, nunc quoque esset immortalis', 'not to nature, for since nature does not change within the same species, he would also have been immortal now').
st_cite(nec_per_gratiam_quia_immortalitatem_recuperasset, 'similiter nec per gratiam, quia primus homo gratiam per poenitentiam recuperavit ... ergo immortalitatem recuperasset; quod patet esse falsum', 'likewise neither would this be owing to grace; for the first man recovered grace by repentance ... Hence he would have regained his immortality; which is clearly not the case').
st_cite(immortalitas_promittitur_homini_in_praemium, 'immortalitas promittitur homini in praemium; secundum illud Apoc. XXI, mors ultra non erit', 'immortality is promised to man as a reward, according to Apoc. 21:4: "Death shall be no more."').
st_cite(homo_non_fuit_conditus_in_statu_praemii, 'sed homo non fuit conditus in statu praemii, sed ut praemium mereretur', 'but man was not created in the state of reward, but that he might deserve the reward').
st_cite(per_peccatum_intravit_mors_in_mundum, 'dicitur ad Rom. V, quod per peccatum intravit mors in mundum. Ergo ante peccatum homo erat immortalis', 'it is written (Rm. 5:12): "By sin death came into the world." Therefore man was immortal before sin').
st_cite(inerat_animae_vis_supernaturaliter_divinitus_data, 'sed inerat animae vis quaedam supernaturaliter divinitus data, per quam poterat corpus ab omni corruptione praeservare, quandiu ipsa Deo subiecta mansisset', 'but by reason of a supernatural force given by God to the soul, whereby it was enabled to preserve the body from all corruption so long as it remained itself subject to God').
st_cite(hoc_modo_homo_fuisset_incorruptibilis_et_immortalis, 'tertio modo dicitur aliquid incorruptibile ex parte causae efficientis. Et hoc modo homo in statu innocentiae fuisset incorruptibilis et immortalis', 'thirdly, a thing may be incorruptible on the part of its efficient cause; in this sense man was incorruptible and immortal in the state of innocence').
st_cite(incorruptibile_secundum_naturam_ex_parte_materiae, 'uno modo, ex parte materiae, eo scilicet quod vel non habet materiam, sicut Angelus; vel habet materiam quae non est in potentia nisi ad unam formam, sicut corpus caeleste. Et hoc dicitur secundum naturam incorruptibile', 'first, on the part of matter ... either because it possesses no matter, like an angel; or because it possesses matter that is in potentiality to one form only, like the heavenly bodies. Such things as these are incorruptible by their very nature').
st_cite(non_erat_corpus_indissolubile_per_vigorem_in_eo_existentem, 'non enim corpus eius erat indissolubile per aliquem immortalitatis vigorem in eo existentem', 'for man''s body was indissoluble not by reason of any intrinsic vigor of immortality').
st_cite(vis_illa_praeservandi_corpus_erat_per_donum_gratiae, 'vis illa praeservandi corpus a corruptione, non erat animae humanae naturalis, sed per donum gratiae. Et quamvis gratiam recuperaverit ad remissionem culpae et meritum gloriae, non tamen ad amissae immortalitatis effectum', 'this power of preserving the body was not natural to the soul, but was the gift of grace. And though man recovered grace as regards remission of guilt and the merit of glory; yet he did not recover immortality').

%   ================================================================
%   a.2  Utrum homo in statu innocentiae fuisset passibilis.

conclusio(st(i, 97, 2), prop(e, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
conclusio(st(i, 97, 2), prop(a, homo_in_statu_innocentiae, passible_in_the_general_sense_of_any_change)).

ratio(st(i, 97, 2), obj(1),
      [ homo_in_statu_innocentiae_fuisset_sensibilis - prop(a, homo_in_statu_innocentiae, sensitive),
        sentire_est_pati_quoddam - prop(a, sensitive, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(a, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
ratio(st(i, 97, 2), obj(2),
      [ immisit_deus_soporem_in_adam - prop(a, homo_in_statu_innocentiae, one_who_slept),
        somnus_passio_quaedam_est - prop(a, one_who_slept, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(a, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
ratio(st(i, 97, 2), obj(3),
      [ tulit_unam_de_costis_eius - prop(a, homo_in_statu_innocentiae, one_from_whom_a_rib_was_taken),
        fuisset_passibilis_per_abscissionem_partis - prop(a, one_from_whom_a_rib_was_taken, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(a, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
ratio(st(i, 97, 2), obj(4),
      [ corpus_hominis_molle_fuit - prop(a, homo_in_statu_innocentiae, having_a_soft_body),
        molle_naturaliter_passivum_est_a_duro - prop(a, having_a_soft_body, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(a, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
ratio(st(i, 97, 2), sed_contra,
      [ si_fuit_passibilis_fuit_etiam_corruptibilis - if(prop(a, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition), prop(a, homo_in_statu_innocentiae, corruptible)),
        implicitum_homo_in_statu_innocentiae_non_fuit_corruptibilis - prop(e, homo_in_statu_innocentiae, corruptible) ],
      prop(e, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
%   Passion properly is being changed from one's natural disposition;
%   in this sense man was impassible, as he was immortal, for he could
%   curb passion as he could avoid death so long as he did not sin.
ratio(st(i, 97, 2), respondeo(1),
      [ proprie_pati_dicitur_quod_a_sua_naturali_dispositione_removetur - prop(a, passible_so_as_to_be_changed_from_his_natural_disposition, one_unable_to_curb_passion),
        poterat_passionem_prohibere_sicut_et_mortem - prop(e, homo_in_statu_innocentiae, one_unable_to_curb_passion) ],
      prop(e, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition)).
%   In the general sense, of any change, even one perfecting nature, as
%   understanding and sensing, man was passible in soul and body.
ratio(st(i, 97, 2), respondeo(2),
      [ homo_intelligebat_et_sentiebat - prop(a, homo_in_statu_innocentiae, understanding_and_sensing),
        intelligere_vel_sentire_dicitur_pati_quoddam - prop(a, understanding_and_sensing, passible_in_the_general_sense_of_any_change) ],
      prop(a, homo_in_statu_innocentiae, passible_in_the_general_sense_of_any_change)).
%   Ad 3: as the issue of seed does not change man from his natural
%   disposition, neither did the separation of the rib.
ratio(st(i, 97, 2), ad(3),
      [ ita_etiam_est_dicendum_de_separatione_illius_costae - prop(o, one_from_whom_a_rib_was_taken, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(o, one_from_whom_a_rib_was_taken, passible_so_as_to_be_changed_from_his_natural_disposition)).
%   Ad 4: the body could be preserved from injury by a hard body, partly
%   by reason, partly by divine providence.
ratio(st(i, 97, 2), ad(4),
      [ poterat_praeservari_ne_pateretur_laesionem_ab_aliquo_duro - prop(o, having_a_soft_body, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(o, having_a_soft_body, passible_so_as_to_be_changed_from_his_natural_disposition)).

%   The reply to objections 1 and 2 is one: sensation and sleep do not
%   remove man from his natural disposition, but are ordered to his
%   natural good.
solutio(st(i, 97, 2), 1, distinguo(sentire_est_pati_quoddam, sensus(de_passione_communiter_dicta), sensus(de_passione_proprie_dicta))).
solutio(st(i, 97, 2), 2, distinguo(somnus_passio_quaedam_est, sensus(de_passione_communiter_dicta_quae_ad_bonum_naturae_ordinatur), sensus(de_passione_quae_removet_a_naturali_dispositione))).
solutio(st(i, 97, 2), 3, nego(fuisset_passibilis_per_abscissionem_partis)).
solutio(st(i, 97, 2), 4, nego(molle_naturaliter_passivum_est_a_duro)).

st_cite(homo_in_statu_innocentiae_fuisset_sensibilis, 'sed homo in statu innocentiae fuisset sensibilis', 'but in the state of innocence man would have been sensitive').
st_cite(sentire_est_pati_quoddam, 'sentire enim est pati quoddam', 'for "sensation is a kind of passion."').
st_cite(immisit_deus_soporem_in_adam, 'sed homo in statu innocentiae dormivisset; secundum illud Gen. II, immisit Deus soporem in Adam', 'now, man slept in the state of innocence, according to Gn. 2:21, "God cast a deep sleep upon Adam."').
st_cite(somnus_passio_quaedam_est, 'somnus passio quaedam est', 'sleep is a kind of passion').
st_cite(tulit_unam_de_costis_eius, 'ibidem subditur quod tulit unam de costis eius', 'the same passage goes on to say that "He took a rib out of Adam."').
st_cite(fuisset_passibilis_per_abscissionem_partis, 'ergo fuisset passibilis etiam per abscissionem partis', 'therefore he was passible even to the degree of the cutting out of part of his body').
st_cite(corpus_hominis_molle_fuit, 'corpus hominis molle fuit', 'man''s body was soft').
st_cite(molle_naturaliter_passivum_est_a_duro, 'sed molle naturaliter passivum est a duro. Ergo si corpori primi hominis obvium fuisset aliquod corpus durum, ab eo passum fuisset', 'but a soft body is naturally passible as regards a hard body; therefore if a hard body had come in contact with the soft body of the first man, the latter would have suffered from the impact').
st_cite(si_fuit_passibilis_fuit_etiam_corruptibilis, 'si fuit passibilis, fuit etiam corruptibilis, quia passio, magis facta, abiicit a substantia', 'had man been passible, he would have been also corruptible, because, as the Philosopher says (Top. vi, 3): "Excessive suffering wastes the very substance."').
st_cite(implicitum_homo_in_statu_innocentiae_non_fuit_corruptibilis, '(implicitum:) homo in statu innocentiae non fuit corruptibilis', '(implicit:) man in the state of innocence was not corruptible').
st_cite(proprie_pati_dicitur_quod_a_sua_naturali_dispositione_removetur, 'uno modo, proprie, et sic pati dicitur quod a sua naturali dispositione removetur', 'first, in its proper sense, and thus a thing is said to suffer when changed from its natural disposition').
st_cite(poterat_passionem_prohibere_sicut_et_mortem, 'primo autem modo dicta passione, erat impassibilis et secundum animam et secundum corpus, sicut et immortalis, poterat enim passionem prohibere, sicut et mortem, si absque peccato perstitisset', 'in the first sense, man was impassible, both in soul and body, as he was likewise immortal; for he could curb his passion, as he could avoid death, so long as he refrained from sin').
st_cite(homo_intelligebat_et_sentiebat, '(implicitum:) homo in statu innocentiae intelligebat et sentiebat', '(implicit:) man in the state of innocence understood and sensed').
st_cite(intelligere_vel_sentire_dicitur_pati_quoddam, 'sicut intelligere vel sentire dicitur pati quoddam. Hoc igitur secundo modo, homo in statu innocentiae passibilis erat, et patiebatur, et secundum animam et secundum corpus', 'thus understanding and sensation are said to be passions. In this second sense, man was passible in the state of innocence, and was passive both in soul and body').
st_cite(ita_etiam_est_dicendum_de_separatione_illius_costae, 'sicut igitur decisio seminis non est cum passione quae removeat hominem a naturali dispositione, ita etiam est dicendum de separatione illius costae', 'hence as man does not suffer any natural deterioration by seminal issue; so neither did he through the separation of the rib').
st_cite(poterat_praeservari_ne_pateretur_laesionem_ab_aliquo_duro, 'corpus hominis in statu innocentiae poterat praeservari ne pateretur laesionem ab aliquo duro, partim quidem per propriam rationem, per quam poterat nociva vitare; partim etiam per divinam providentiam', 'man''s body in the state of innocence could be preserved from suffering injury from a hard body; partly by the use of his reason, whereby he could avoid what was harmful; and partly also by Divine Providence').

%   ================================================================
%   a.3  Utrum homo in statu innocentiae cibis indigeret.

conclusio(st(i, 97, 3), prop(a, homo_in_statu_innocentiae, needing_food)).

ratio(st(i, 97, 3), obj(1),
      [ cibus_necessarius_est_ad_restaurationem_deperditi - prop(a, needing_food, one_whose_body_loses_something),
        in_corpore_adae_nulla_fiebat_deperditio - prop(e, homo_in_statu_innocentiae, one_whose_body_loses_something) ],
      prop(e, homo_in_statu_innocentiae, needing_food)).
ratio(st(i, 97, 3), obj(2),
      [ nutritio_non_est_sine_passione - prop(a, needing_food, passible_so_as_to_be_changed_from_his_natural_disposition),
        corpus_hominis_erat_impassibile - prop(e, homo_in_statu_innocentiae, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(e, homo_in_statu_innocentiae, needing_food)).
ratio(st(i, 97, 3), obj(3),
      [ cibus_necessarius_ad_vitae_conservationem - prop(a, needing_food, one_who_could_preserve_his_life_only_by_food),
        adam_aliter_vitam_poterat_conservare - prop(e, homo_in_statu_innocentiae, one_who_could_preserve_his_life_only_by_food) ],
      prop(e, homo_in_statu_innocentiae, needing_food)).
ratio(st(i, 97, 3), obj(4),
      [ ad_sumptionem_cibi_sequitur_emissio_superfluitatum - prop(a, needing_food, one_who_voids_superfluities_with_unbecoming_indecency),
        turpitudo_non_conveniens_dignitati_primi_status - prop(e, homo_in_statu_innocentiae, one_who_voids_superfluities_with_unbecoming_indecency) ],
      prop(e, homo_in_statu_innocentiae, needing_food)).
%   God's command to eat of every tree of paradise shows that man in
%   that state took food.
ratio(st(i, 97, 3), sed_contra,
      [ de_omni_ligno_quod_est_in_paradiso_comedetis - prop(a, homo_in_statu_innocentiae, needing_food) ],
      prop(a, homo_in_statu_innocentiae, needing_food)).
%   In the first state the rational soul communicated to the body what
%   is its own as a soul, so the body was animal; and the first
%   principle of life here below is the vegetative soul, whose works
%   are to use food, generate and grow.
ratio(st(i, 97, 3), respondeo,
      [ homo_in_statu_innocentiae_habuit_vitam_animalem - prop(a, homo_in_statu_innocentiae, having_an_animal_life),
        vitam_animalem_cibis_indigentem - prop(a, having_an_animal_life, needing_food) ],
      prop(a, homo_in_statu_innocentiae, needing_food)).
%   Ad 1: immortality was by a power in the soul, not a disposition of
%   the body, so by the action of heat the body could lose some of its
%   humid.
ratio(st(i, 97, 3), ad(1),
      [ per_actionem_caloris_aliquid_de_humido_poterat_deperdi - prop(a, homo_in_statu_innocentiae, one_whose_body_loses_something) ],
      prop(a, homo_in_statu_innocentiae, one_whose_body_loses_something)).
%   Ad 2: the passion in nutrition is on the part of the food, not of
%   the body nourished.
ratio(st(i, 97, 3), ad(2),
      [ cibus_assumptus_erat_passibilis - prop(o, needing_food, passible_so_as_to_be_changed_from_his_natural_disposition) ],
      prop(o, needing_food, passible_so_as_to_be_changed_from_his_natural_disposition)).

solutio(st(i, 97, 3), 1, nego(in_corpore_adae_nulla_fiebat_deperditio)).
solutio(st(i, 97, 3), 2, nego(nutritio_non_est_sine_passione)).
solutio(st(i, 97, 3), 3, distinguo(adam_aliter_vitam_poterat_conservare, sensus(quantum_ad_hoc_quod_si_non_peccaret_non_moreretur), sensus(quasi_absque_cibo_cum_non_sumendo_cibum_peccasset))).
solutio(st(i, 97, 3), 4, distinguo(ad_sumptionem_cibi_sequitur_emissio_superfluitatum, sensus(quantum_ad_emissionem_superfluitatum), sensus(quantum_ad_indecentiam_quam_divinitus_provisum_fuisset_ne_esset))).

st_cite(cibus_necessarius_est_ad_restaurationem_deperditi, 'cibus enim necessarius est homini ad restaurationem deperditi', 'for food is necessary for man to restore what he has lost').
st_cite(in_corpore_adae_nulla_fiebat_deperditio, 'sed in corpore Adae, ut videtur, nulla fiebat deperditio, quia incorruptibile erat', 'but Adam''s body suffered no loss, as being incorruptible').
st_cite(nutritio_non_est_sine_passione, 'cibus est necessarius ad nutriendum. Sed nutritio non est sine passione', 'food is needed for nourishment. But nourishment involves passibility').
st_cite(corpus_hominis_erat_impassibile, 'cum ergo corpus hominis esset impassibile', 'since, then, man''s body was impassible').
st_cite(cibus_necessarius_ad_vitae_conservationem, 'cibus dicitur esse nobis necessarius ad vitae conservationem', 'we need food for the preservation of life').
st_cite(adam_aliter_vitam_poterat_conservare, 'sed Adam aliter vitam poterat conservare, quia si non peccaret, non moreretur', 'but Adam could preserve his life otherwise; for had he not sinned, he would not have died').
st_cite(ad_sumptionem_cibi_sequitur_emissio_superfluitatum, 'ad sumptionem cibi sequitur emissio superfluitatum', 'the consumption of food involves voiding of the surplus').
st_cite(turpitudo_non_conveniens_dignitati_primi_status, 'quae habent quandam turpitudinem non convenientem dignitati primi status', 'which seems unsuitable to the state of innocence').
st_cite(de_omni_ligno_quod_est_in_paradiso_comedetis, 'dicitur Gen. II, de omni ligno quod est in Paradiso, comedetis', 'it is written (Gn. 2:16): "Of every tree in paradise ye shall ... eat."').
st_cite(homo_in_statu_innocentiae_habuit_vitam_animalem, 'homo in statu innocentiae habuit vitam animalem', 'in the state of innocence man had an animal life').
st_cite(vitam_animalem_cibis_indigentem, 'primum autem principium vitae in istis inferioribus, ut dicitur in libro de anima, est anima vegetabilis, cuius opera sunt alimento uti et generare et augeri. Et ideo haec opera homini in primo statu competebant', 'now the first principle of life in these inferior creatures as the Philosopher says (De Anima ii, 4) is the vegetative soul: the operations of which are the use of food, generation, and growth. Wherefore such operations befitted man in the state of innocence').
st_cite(per_actionem_caloris_aliquid_de_humido_poterat_deperdi, 'unde per actionem caloris aliquid de humido illius corporis poterat deperdi; et ne totaliter consumeretur, necesse erat per assumptionem cibi homini subveniri', 'so that by the action of heat, the body might lose part of its humid qualities; and to prevent the entire consumption of the humor, man was obliged to take food').
st_cite(cibus_assumptus_erat_passibilis, 'unde ex hoc non potest concludi quod corpus hominis fuerit passibile, sed quod cibus assumptus erat passibilis', 'so we cannot thence conclude that man''s body was passible, but that the food taken was passible').

%   ================================================================
%   a.4  Utrum lignum vitae esset causa immortalitatis.

conclusio(st(i, 97, 4), prop(a, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption)).
conclusio(st(i, 97, 4), prop(e, lignum_vitae, a_cause_of_immortality_absolutely)).

%   Objection 1 concludes without qualification that the tree "could
%   not give incorruptibility or immortality"; the closing reply says
%   the argument proves only "not absolutely", so its axiom is granted
%   of absolute causality and denied of warding off corruption.
ratio(st(i, 97, 4), obj(1),
      [ lignum_vitae_erat_corruptibile - prop(a, lignum_vitae, corruptible),
        nihil_potest_agere_ultra_suam_speciem - prop(e, corruptible, a_cause_of_immortality_by_warding_off_corruption) ],
      prop(e, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption)).
ratio(st(i, 97, 4), obj(2),
      [ effectus_virtutum_plantarum_sunt_naturales - prop(a, a_cause_of_immortality_by_warding_off_corruption, a_cause_of_natural_immortality),
        implicitum_immortalitas_primi_status_non_erat_naturalis - prop(e, lignum_vitae, a_cause_of_natural_immortality) ],
      prop(e, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption)).
ratio(st(i, 97, 4), obj(3),
      [ hoc_videtur_redire_in_fabulas_antiquorum - prop(a, lignum_vitae, a_food_said_to_make_its_eater_immortal),
        quos_irridet_philosophus - prop(e, a_food_said_to_make_its_eater_immortal, a_cause_of_immortality_by_warding_off_corruption) ],
      prop(e, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption)).
ratio(st(i, 97, 4), sed_contra,
      [ gustus_arboris_vitae_corruptionem_corporis_inhibebat - prop(a, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption) ],
      prop(a, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption)).
%   Man had two remedies against two defects: food from the other trees
%   against the loss of humid, and the tree of life against the
%   weakening of the specific power by the admixture of what is
%   extraneous.
ratio(st(i, 97, 4), respondeo(1),
      [ habebat_virtutem_fortificandi_virtutem_speciei - prop(a, lignum_vitae, strengthening_the_power_of_the_species_against_extraneous_admixture),
        lignum_vitae_quodammodo_immortalitatem_causabat - prop(a, strengthening_the_power_of_the_species_against_extraneous_admixture, a_cause_of_immortality_by_warding_off_corruption) ],
      prop(a, lignum_vitae, a_cause_of_immortality_by_warding_off_corruption)).
%   It did not cause immortality absolutely: the soul's power was not
%   from it, and every bodily power is finite, so it preserved only for
%   a determined time.
ratio(st(i, 97, 4), respondeo(2),
      [ virtus_cuiuscumque_corporis_est_finita - prop(a, lignum_vitae, having_a_finite_power),
        non_poterat_dare_corpori_virtutem_durandi_tempore_infinito - prop(e, having_a_finite_power, a_cause_of_immortality_absolutely) ],
      prop(e, lignum_vitae, a_cause_of_immortality_absolutely)).

%   One closing reply: the first argument concludes that the tree did
%   not cause incorruptibility absolutely; the others, that it caused it
%   by warding off corruption.
solutio(st(i, 97, 4), 1, distinguo(nihil_potest_agere_ultra_suam_speciem, sensus(de_causa_incorruptibilitatis_simpliciter), sensus(de_causa_incorruptibilitatis_impediendo_corruptionem))).
solutio(st(i, 97, 4), 2, distinguo(effectus_virtutum_plantarum_sunt_naturales, sensus(quantum_ad_effectum_impediendi_corruptionem_secundum_virtutem_speciei), sensus(quantum_ad_immortalitatem_simpliciter))).
solutio(st(i, 97, 4), 3, distinguo(hoc_videtur_redire_in_fabulas_antiquorum, sensus(si_cibus_immortalem_simpliciter_faceret), sensus(si_corruptionem_impediret_ad_determinatum_tempus))).

st_cite(lignum_vitae_erat_corruptibile, 'sed lignum vitae erat corruptibile, alioquin non potuisset in nutrimentum assumi', 'but the tree of life was corruptible, otherwise it could not be taken as food').
st_cite(nihil_potest_agere_ultra_suam_speciem, 'nihil enim potest agere ultra suam speciem, effectus enim non excedit causam ... Ergo lignum vitae incorruptibilitatem seu immortalitatem conferre non poterat', 'for nothing can act beyond its own species; as an effect does not exceed its cause ... Therefore the tree of life could not give incorruptibility or immortality').
st_cite(effectus_virtutum_plantarum_sunt_naturales, 'effectus qui causantur a virtutibus plantarum et aliarum naturalium rerum, sunt naturales. Si ergo lignum vitae immortalitatem causasset, fuisset illa immortalitas naturalis', 'effects caused by the forces of plants and other natural agencies are natural. If therefore the tree of life caused immortality, this would have been natural immortality').
st_cite(implicitum_immortalitas_primi_status_non_erat_naturalis, '(implicitum:) immortalitas primi status non erat naturalis', '(implicit:) the immortality of the primitive state was not natural').
st_cite(hoc_videtur_redire_in_fabulas_antiquorum, 'hoc videtur redire in fabulas antiquorum, qui dixerunt quod dii qui comedebant de quodam cibo, facti sunt immortales', 'this would seem to be reduced to the ancient fable, that the gods, by eating a certain food, became immortal').
st_cite(quos_irridet_philosophus, 'quos irridet philosophus in III Metaphys.', 'which the Philosopher ridicules (Metaph. iii, Did. ii, 4)').
st_cite(gustus_arboris_vitae_corruptionem_corporis_inhibebat, 'gustus arboris vitae corruptionem corporis inhibebat, denique etiam post peccatum potuit insolubilis manere, si permissum esset illi edere de arbore vitae', '"A taste of the tree of life warded off corruption of the body; and even after sin man would have remained immortal, had he been allowed to eat of the tree of life."').
st_cite(habebat_virtutem_fortificandi_virtutem_speciei, 'et contra hunc defectum subveniebatur homini per lignum vitae, habebat enim virtutem fortificandi virtutem speciei contra debilitatem provenientem ex admixtione extranei', 'against this defect man was provided with a remedy in the tree of life; for its effect was to strengthen the force of the species against the weakness resulting from the admixture of extraneous nutriment').
st_cite(lignum_vitae_quodammodo_immortalitatem_causabat, 'lignum vitae quodammodo immortalitatem causabat, non autem simpliciter', 'the tree of life in a certain degree was the cause of immortality, but not absolutely').
st_cite(virtus_cuiuscumque_corporis_est_finita, 'quod ex hoc patet, quia virtus cuiuscumque corporis est finita', 'which is clear from the fact that every bodily power is finite').
st_cite(non_poterat_dare_corpori_virtutem_durandi_tempore_infinito, 'unde non poterat virtus ligni vitae ad hoc se extendere ut daret corpori virtutem Durandi tempore infinito, sed usque ad determinatum tempus', 'so the power of the tree of life could not go so far as to give the body the prerogative of living for an infinite time, but only for a definite time').
