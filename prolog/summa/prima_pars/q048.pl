/*  summa/prima_pars/q048.pl -- I q.48, De distinctione rerum in
    speciali, de malo: the arguments of the six articles.

    Evil is not a nature but the absence of good (a.1); it is found in
    things, since the perfection of the universe requires things that
    can fail in goodness (a.2); its subject is good, for privation is
    in being in act or potency, which is good (a.3); it cannot wholly
    consume good, for the aptitude of the subject stays in its root
    (a.4); evil in voluntary things is either pain or fault (a.5); and
    fault has more of evil than pain (a.6).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum malum sit aliqua natura.

conclusio(st(i, 48, 1), prop(e, malum, a_nature)).
conclusio(st(i, 48, 1), prop(a, malum, signifying_an_absence_of_good)).

ratio(st(i, 48, 1), obj(1),
      [ omne_genus_natura - prop(a, a_genus, a_nature),
        malum_quoddam_genus - prop(a, malum, a_genus) ],
      prop(a, malum, a_nature)).
ratio(st(i, 48, 1), obj(2),
      [ differentia_constitutiva_natura - prop(a, a_difference_constituting_a_species, a_nature),
        malum_differentia_in_moralibus - prop(a, malum, a_difference_constituting_a_species) ],
      prop(a, malum, a_nature)).
ratio(st(i, 48, 1), obj(3),
      [ utrumque_contrariorum_natura - prop(a, an_extreme_of_two_contraries, a_nature),
        malum_et_bonum_contraria - prop(a, malum, an_extreme_of_two_contraries) ],
      prop(a, malum, a_nature)).
ratio(st(i, 48, 1), obj(4),
      [ malum_agit_corrumpit - prop(a, malum, acting_by_corrupting_good),
        quod_non_est_non_agit - prop(a, acting_by_corrupting_good, a_nature) ],
      prop(a, malum, a_nature)).
ratio(st(i, 48, 1), obj(5),
      [ ad_perfectionem_non_nisi_ens - prop(a, belonging_to_the_perfection_of_the_universe, a_nature),
        malum_pertinet_ad_perfectionem - prop(a, malum, belonging_to_the_perfection_of_the_universe) ],
      prop(a, malum, a_nature)).
ratio(st(i, 48, 1), sed_contra,
      [ malum_non_existens_neque_bonum - prop(e, malum, an_existing_being),
        natura_existens - prop(a, a_nature, an_existing_being) ],
      prop(e, malum, a_nature)).
%   Good is the appetible; every nature desires its being and
%   perfection, so the being and perfection of every nature is good;
%   so evil cannot signify being, form or nature, but the absence of
%   good.
ratio(st(i, 48, 1), respondeo,
      [ esse_naturae_rationem_bonitatis - prop(a, a_nature, having_the_nature_of_good),
        malum_non_significat_esse - prop(e, malum, having_the_nature_of_good) ],
      prop(e, malum, a_nature)).
ratio(st(i, 48, 1), respondeo(2),
      [ absentia_boni_significatur - prop(a, malum, signifying_an_absence_of_good) ],
      prop(a, malum, signifying_an_absence_of_good)).

%   Ad 1: Aristotle speaks after the Pythagoreans; or good and evil are
%   genera not simply but of contraries, as every privation as such
%   has the nature of evil.
solutio(st(i, 48, 1), 1, distinguo(malum_quoddam_genus, sensus(genus_contrariorum_non_simpliciter), sensus(genus_simpliciter))).
%   Ad 2: evil is a constitutive difference in morals not as evil but
%   by reason of the good joined to it.
solutio(st(i, 48, 1), 2, distinguo(malum_differentia_in_moralibus, sensus(ratione_boni_adiuncti), sensus(malum_inquantum_malum))).
%   Ad 3: the Philosopher speaks there of good and evil in morals.
solutio(st(i, 48, 1), 3, distinguo(malum_et_bonum_contraria, sensus(secundum_quod_inveniuntur_in_moralibus), sensus(de_quocumque_malo))).
%   Ad 4: evil acts formally, being itself the privation of good; it
%   does not act effectively or as an end of itself, but by the good
%   joined to it.
solutio(st(i, 48, 1), 4, distinguo(quod_non_est_non_agit, sensus(de_agente_effective_vel_per_modum_finis), sensus(de_agente_formaliter_ut_privatio_corrumpit))).
%   Ad 5: evil belongs to the perfection and order of the universe
%   only accidentally, by reason of the good joined to it.
solutio(st(i, 48, 1), 5, distinguo(malum_pertinet_ad_perfectionem, sensus(per_accidens_ratione_boni_adiuncti), sensus(per_se_ut_malum))).

st_cite(omne_genus_natura, 'omne genus est natura quaedam', 'every genus is a nature').
st_cite(malum_quoddam_genus, 'sed malum est quoddam genus, dicitur enim in praedicamentis, quod bonum et malum non sunt in genere, sed sunt genera aliorum', 'but evil is a genus; for the Philosopher says (Praedic. x) that good and evil are not in a genus, but are genera of other things').
st_cite(differentia_constitutiva_natura, 'omnis differentia constitutiva alicuius speciei est natura quaedam', 'every difference which constitutes a species is a nature').
st_cite(malum_differentia_in_moralibus, 'malum autem est differentia constitutiva in moralibus, differt enim specie malus habitus a bono, ut liberalitas ab illiberalitate', 'but evil is a difference constituting a species of morality; for a bad habit differs in species from a good habit, as liberality from illiberality').
st_cite(utrumque_contrariorum_natura, 'utrumque contrariorum est natura quaedam', 'each extreme of two contraries is a nature').
st_cite(malum_et_bonum_contraria, 'sed malum et bonum non opponuntur ut privatio et habitus, sed ut contraria, ut probat philosophus, in praedicamentis, per hoc quod inter bonum et malum est aliquid medium, et a malo potest fieri reditus ad bonum', 'but evil and good are not opposed as privation and habit, but as contraries, as the Philosopher shows (Praedic. x) by the fact that between good and evil there is a medium, and from evil there can be a return to good').
st_cite(malum_agit_corrumpit, 'sed malum agit, quia corrumpit bonum', 'but evil acts, for it corrupts good').
st_cite(quod_non_est_non_agit, 'quod non est, non agit; ... ergo malum est quoddam ens, et natura quaedam', 'what is not, acts not; ... therefore evil is a being and a nature').
st_cite(ad_perfectionem_non_nisi_ens, 'ad perfectionem universitatis rerum non pertinet nisi quod est ens et natura quaedam', 'nothing belongs to the perfection of the universe except what is a being and a nature').
st_cite(malum_pertinet_ad_perfectionem, 'sed malum pertinet ad perfectionem universitatis rerum, dicit enim Augustinus, in Enchirid., quod ex omnibus consistit universitatis admirabilis pulchritudo; in qua etiam illud quod malum dicitur, bene ordinatum, et suo loco positum, eminentius commendat bona', 'but evil belongs to the perfection of the universe of things; for Augustine says (Enchir. 10,11) that the admirable beauty of the universe is made up of all things, in which even what is called evil, well ordered and in its place, is the eminent commendation of what is good').
st_cite(malum_non_existens_neque_bonum, 'Dionysius dicit, IV cap. de Div. Nom., malum non est existens neque bonum', 'Dionysius says (Div. Nom. iv), Evil is neither a being nor a good').
st_cite(natura_existens, '(implicitum:) omnis natura est quoddam ens existens', '(implicit:) every nature is an existing being').
st_cite(esse_naturae_rationem_bonitatis, 'diximus autem supra quod bonum est omne id quod est appetibile, et sic, cum omnis natura appetat suum esse et suam perfectionem, necesse est dicere quod esse et perfectio cuiuscumque naturae rationem habeat bonitatis', 'now, we have said above that good is everything appetible; and thus, since every nature desires its own being and its own perfection, it must be said also that the being and the perfection of any nature is good').
st_cite(malum_non_significat_esse, 'unde non potest esse quod malum significet quoddam esse, aut quandam formam seu naturam', 'hence it cannot be that evil signifies being, or any form or nature').
st_cite(absentia_boni_significatur, 'relinquitur ergo quod nomine mali significetur quaedam absentia boni', 'therefore it must be that by the name of evil is signified the absence of good').

%   ================================================================
%   a.2  Utrum malum inveniatur in rebus.

conclusio(st(i, 48, 2), prop(a, malum, found_in_things)).

ratio(st(i, 48, 2), obj(1),
      [ quidquid_in_rebus_ens_vel_privatio - prop(a, found_in_things, a_being_or_a_privation_of_being),
        malum_distat_ab_existente - prop(e, malum, a_being_or_a_privation_of_being) ],
      prop(e, malum, found_in_things)).
ratio(st(i, 48, 2), obj(2),
      [ ens_et_res_convertuntur - if(prop(a, malum, found_in_things), prop(a, malum, a_thing)),
        malum_non_res_ex_praedictis - prop(e, malum, a_thing) ],
      prop(e, malum, found_in_things)).
ratio(st(i, 48, 2), obj(3),
      [ deus_semper_facit_melius - prop(a, god, always_making_what_is_better),
        melius_quod_malo_impermixtius - if(prop(a, god, always_making_what_is_better), prop(e, malum, found_in_things)) ],
      prop(e, malum, found_in_things)).
ratio(st(i, 48, 2), sed_contra,
      [ prohibitiones_et_poenae_malorum - prop(a, malum, found_in_things) ],
      prop(a, malum, found_in_things)).
%   The perfection of the universe requires inequality, so that there
%   be things that can fail in goodness, and so sometimes do fail; and
%   in this evil consists.
ratio(st(i, 48, 2), respondeo,
      [ ratio_mali_deficere_a_bono - prop(a, malum, the_failing_of_a_thing_in_goodness),
        perfectio_universi_requirit_deficientia - prop(a, the_failing_of_a_thing_in_goodness, found_in_things) ],
      prop(a, malum, found_in_things)).
%   Ad 2: in the sense of the truth of a proposition, evil can be
%   called a being.
ratio(st(i, 48, 2), ad(2),
      [ malum_ens_ut_veritas_propositionis - prop(a, malum, a_being_as_signifying_the_truth_of_a_proposition) ],
      prop(a, malum, a_being_as_signifying_the_truth_of_a_proposition)).
%   Ad 3: God makes what is best in the whole, not in every part; and
%   the whole is better if some things in it can fail.
ratio(st(i, 48, 2), ad(3),
      [ melius_in_toto_non_in_parte - prop(a, god, making_what_is_best_in_the_whole_not_in_every_part) ],
      prop(a, god, making_what_is_best_in_the_whole_not_in_every_part)).

%   Ad 1: evil is distant from simple being and from simple non-being,
%   being neither habit nor pure negation, but privation.
solutio(st(i, 48, 2), 1, distinguo(malum_distat_ab_existente, sensus(ab_ente_et_non_ente_simpliciter_ut_habitu_et_pura_negatione), sensus(a_privatione_entis))).
%   Ad 2: being as the entity of a thing is convertible with thing; as
%   the truth of a proposition it is not.
solutio(st(i, 48, 2), 2, distinguo(ens_et_res_convertuntur, sensus(de_ente_ut_significat_entitatem_rei), sensus(de_ente_ut_significat_veritatem_propositionis))).
solutio(st(i, 48, 2), 3, distinguo(melius_quod_malo_impermixtius, sensus(si_deus_faceret_melius_in_unaquaque_parte), sensus(cum_deus_faciat_melius_in_toto))).

st_cite(quidquid_in_rebus_ens_vel_privatio, 'quidquid enim invenitur in rebus, vel est ens aliquod, vel privatio entis alicuius, quod est non ens', 'for whatever is found in things, is either something, or a privation of something, that is a not-being').
st_cite(malum_distat_ab_existente, 'sed Dionysius dicit, IV cap. de Div. Nom., quod malum distat ab existente, et adhuc plus distat a non existente; ergo malum nullo modo invenitur in rebus', 'but Dionysius says (Div. Nom. iv) that evil is distant from existence, and even more distant from non-existence; therefore evil is not at all found in things').
st_cite(ens_et_res_convertuntur, 'ens et res convertuntur; si ergo malum est ens in rebus, sequitur quod malum sit res quaedam', 'being and thing are convertible; if therefore evil is a being in things, it follows that evil is a thing').
st_cite(malum_non_res_ex_praedictis, 'quod est contra praedicta', 'which is contrary to what has been said').
st_cite(deus_semper_facit_melius, 'sed Deus facit semper quod melius est, multo magis quam natura', 'but God makes always what is best, much more than nature does').
st_cite(melius_quod_malo_impermixtius, 'albius est quod est nigro impermixtius, ut dicitur in III libro Topic. Aristotelis; ergo et melius est quod est malo impermixtius; ... ergo in rebus a Deo conditis nihil malum invenitur', 'the white unmixed with black is the most white, as the Philosopher says (Topic. iii, 4); therefore also the good unmixed with evil is the greater good; ... therefore in things made by God there is no evil').
st_cite(prohibitiones_et_poenae_malorum, 'secundum hoc removerentur omnes prohibitiones et poenae, quae non sunt nisi malorum', 'on the above assumptions, all prohibitions and penalties would cease, for they exist only for evils').
st_cite(ratio_mali_deficere_a_bono, 'in hoc autem consistit ratio mali, ut scilicet aliquid deficiat a bono', 'now it is in this that evil consists, namely, in the fact that a thing fails in goodness').
st_cite(perfectio_universi_requirit_deficientia, 'ita perfectio universi requirit ut sint quaedam quae a bonitate deficere possint; ad quod sequitur ea interdum deficere; ... unde manifestum est quod in rebus malum invenitur, sicut et corruptio', 'so the perfection of the universe requires that there should be some which can fail in goodness, and thence it follows that sometimes they do fail; ... hence it is clear that evil is found in things, as corruption also is found').
st_cite(malum_ens_ut_veritas_propositionis, 'alio modo dicitur ens, quod significat veritatem propositionis, quae in compositione consistit, cuius nota est hoc verbum est; ... et hoc modo etiam malum dicitur ens', 'in another sense being conveys the truth of a proposition which unites together subject and attribute by a copula, notified by this word is; ... in this way even evil can be called a being').
st_cite(melius_in_toto_non_in_parte, 'Deus et natura, et quodcumque agens, facit quod melius est in toto; sed non quod melius est in unaquaque parte, nisi per ordinem ad totum; ... ipsum autem totum quod est universitas creaturarum, melius et perfectius est, si in eo sint quaedam quae a bono deficere possunt', 'God and nature and any other agent make what is best in the whole, but not what is best in every single part, except in order to the whole; ... and the whole itself, which is the universe of creatures, is all the better and more perfect if some things in it can fail in goodness').

%   ================================================================
%   a.3  Utrum bonum sit subiectum mali.

conclusio(st(i, 48, 3), prop(a, malum, in_good_as_in_its_subject)).

ratio(st(i, 48, 3), obj(1),
      [ omnia_bona_existentia - prop(a, in_good_as_in_its_subject, in_what_exists),
        malum_non_in_existentibus - prop(e, malum, in_what_exists) ],
      prop(e, malum, in_good_as_in_its_subject)).
ratio(st(i, 48, 3), obj(2),
      [ non_ens_non_requirit_ens - prop(e, a_non_being, requiring_a_being_as_its_subject),
        malum_non_ens - prop(a, malum, a_non_being) ],
      prop(e, malum, requiring_a_being_as_its_subject)).
ratio(st(i, 48, 3), obj(3),
      [ unum_contrariorum_non_subiectum - if(prop(a, bonum_et_malum, contraries), prop(e, malum, in_good_as_in_its_subject)),
        bonum_et_malum_sunt_contraria - prop(a, bonum_et_malum, contraries) ],
      prop(e, malum, in_good_as_in_its_subject)).
ratio(st(i, 48, 3), obj(4),
      [ subiectum_mali_malum - if(prop(a, malum, in_good_as_in_its_subject), prop(a, bonum_inquantum_bonum, evil)),
        vae_qui_dicitis_malum_bonum - prop(e, bonum_inquantum_bonum, evil) ],
      prop(e, malum, in_good_as_in_its_subject)).
ratio(st(i, 48, 3), sed_contra,
      [ malum_non_nisi_in_bono - prop(a, malum, in_good_as_in_its_subject) ],
      prop(a, malum, in_good_as_in_its_subject)).
%   Evil is the absence of good taken privatively; the subject of
%   privation and form is being in potency; every being in act, and
%   every being in potency as such, is a good; so the subject of evil
%   is good.
ratio(st(i, 48, 3), respondeo,
      [ remotio_boni_privative - prop(a, malum, a_privation_whose_subject_is_being_in_potency),
        omne_ens_in_potentia_bonum - prop(a, a_privation_whose_subject_is_being_in_potency, in_good_as_in_its_subject) ],
      prop(a, malum, in_good_as_in_its_subject)).
%   Ad 2: privation is negation in a subject, and such non-being is
%   evil.
ratio(st(i, 48, 3), ad(2),
      [ privatio_negatio_in_subiecto - prop(a, malum, requiring_a_being_as_its_subject) ],
      prop(a, malum, requiring_a_being_as_its_subject)).
%   Ad 3: evil is not in the good opposed to it, but in some other
%   good: the subject of blindness is not sight but the animal.
ratio(st(i, 48, 3), ad(3),
      [ subiectum_caecitatis_animal - prop(a, malum, in_a_good_other_than_the_good_opposed_to_it) ],
      prop(a, malum, in_a_good_other_than_the_good_opposed_to_it)).
%   Ad 4: it does not follow that good as such is evil.
ratio(st(i, 48, 3), ad(4),
      [ non_sequitur_bonum_esse_malum - prop(e, bonum_inquantum_bonum, evil) ],
      prop(e, bonum_inquantum_bonum, evil)).

%   Ad 1: Dionysius means evil is not in existing things as a part or
%   a natural property.
solutio(st(i, 48, 3), 1, distinguo(malum_non_in_existentibus, sensus(sicut_pars_aut_proprietas_naturalis), sensus(sicut_in_subiecto))).
solutio(st(i, 48, 3), 2, distinguo(non_ens_non_requirit_ens, sensus(de_non_ente_negative_accepto), sensus(de_privatione_quae_est_negatio_in_subiecto))).
solutio(st(i, 48, 3), 3, distinguo(unum_contrariorum_non_subiectum, sensus(de_bono_quod_malo_opponitur), sensus(de_quodam_alio_bono))).
solutio(st(i, 48, 3), 4, nego(subiectum_mali_malum)).

st_cite(omnia_bona_existentia, '(implicitum:) quod est in bono sicut in subiecto, est in existentibus; omnia enim bona sunt existentia', '(implicit:) what is in good as in its subject is in what exists; for good is something that exists').
st_cite(malum_non_in_existentibus, 'sed Dionysius dicit, IV cap. de Div. Nom., quod malum non est existens, neque in existentibus', 'but Dionysius says (Div. Nom. iv, 4) that evil does not exist, nor is it in that which exists').
st_cite(non_ens_non_requirit_ens, 'sed non ens non requirit ens, in quo sit sicut in subiecto', 'but non-being does not require being as its subject').
st_cite(malum_non_ens, 'malum non est ens, bonum vero est ens', 'evil is not a being; whereas good is a being').
st_cite(unum_contrariorum_non_subiectum, 'unum contrariorum non est subiectum alterius; ... ergo malum non est in bono sicut in subiecto', 'one contrary is not the subject of another; ... therefore, evil is not in good as in its subject').
st_cite(bonum_et_malum_sunt_contraria, 'sed bonum et malum sunt contraria', 'but good and evil are contraries').
st_cite(subiectum_mali_malum, 'id in quo est albedo sicut in subiecto, dicitur esse album; ergo et id in quo est malum sicut in subiecto, est malum; si ergo malum sit in bono sicut in subiecto, sequitur quod bonum sit malum', 'the subject of whiteness is called white; therefore also the subject of evil is evil; if, therefore, evil is in good as in its subject, it follows that good is evil').
st_cite(vae_qui_dicitis_malum_bonum, 'contra id quod dicitur Isai. V, vae, qui dicitis malum bonum, et bonum malum', 'against what is said (Is. 5:20): Woe to you who call evil good, and good evil').
st_cite(malum_non_nisi_in_bono, 'Augustinus dicit, in Enchirid., quod malum non est nisi in bono', 'Augustine says (Enchiridion 14) that evil exists only in good').
st_cite(remotio_boni_privative, 'sed remotio boni privative accepta, malum dicitur, sicut privatio visus caecitas dicitur; subiectum autem privationis et formae est unum et idem, scilicet ens in potentia', 'but the absence of good, taken in a privative sense, is an evil; as, for instance, the privation of sight is called blindness; now, the subject of privation and of form is one and the same, viz. being in potentiality').
st_cite(omne_ens_in_potentia_bonum, 'et sic omne ens in actu, bonum quoddam est; et similiter omne ens in potentia, inquantum huiusmodi, bonum quoddam est, secundum quod habet ordinem ad bonum; ... relinquitur ergo quod subiectum mali sit bonum', 'and thus every actual being is a good; and likewise every potential being, as such, is a good, as having a relation to good; ... therefore the subject of evil is good').
st_cite(privatio_negatio_in_subiecto, 'non ens negative acceptum non requirit subiectum; sed privatio est negatio in subiecto, ut dicitur in IV Metaphys., et tale non ens est malum', 'not-being, understood negatively, does not require a subject; but privation is negation in a subject, as the Philosopher says (Metaph. iv), and such not-being is an evil').
st_cite(subiectum_caecitatis_animal, 'malum non est sicut in subiecto in bono quod ei opponitur, sed in quodam alio bono, subiectum enim caecitatis non est visus, sed animal', 'evil is not in the good opposed to it as in its subject, but in some other good, for the subject of blindness is not sight, but animal').
st_cite(non_sequitur_bonum_esse_malum, 'propheta imprecatur vae illis qui dicunt id quod est bonum, secundum quod est bonum, esse malum; hoc autem non sequitur ex praemissis', 'the prophet invokes woe to those who say that good as such is evil; but this does not follow from what is said above').

%   ================================================================
%   a.4  Utrum malum corrumpat totaliter bonum.

conclusio(st(i, 48, 4), prop(e, malum, wholly_consuming_good)).

ratio(st(i, 48, 4), obj(1),
      [ unum_contrariorum_totaliter_corrumpitur - if(prop(a, bonum_et_malum, contraries), prop(a, malum, wholly_consuming_good)),
        bonum_et_malum_contraria_corrumpentia - prop(a, bonum_et_malum, contraries) ],
      prop(a, malum, wholly_consuming_good)).
ratio(st(i, 48, 4), obj(2),
      [ malum_nocet_adimendo - prop(a, malum, hurting_by_taking_away_good),
        bonum_sibi_simile_et_uniforme - prop(a, hurting_by_taking_away_good, wholly_consuming_good) ],
      prop(a, malum, wholly_consuming_good)).
ratio(st(i, 48, 4), obj(3),
      [ malum_quandiu_est_aufert - prop(a, malum, always_taking_away_from_a_finite_created_good),
        quod_semper_aufertur_consumitur - prop(a, always_taking_away_from_a_finite_created_good, wholly_consuming_good) ],
      prop(a, malum, wholly_consuming_good)).
ratio(st(i, 48, 4), sed_contra,
      [ malum_non_totaliter_consumit - prop(e, malum, wholly_consuming_good) ],
      prop(e, malum, wholly_consuming_good)).
%   Good is threefold: the good opposed to evil is wholly taken away;
%   the good that is its subject is neither taken away nor lessened;
%   the aptitude of the subject to act is lessened, but never wholly
%   taken away, for it stays in its root, the substance of the subject.
ratio(st(i, 48, 4), respondeo,
      [ habilitas_manet_in_radice - prop(a, malum, leaving_the_aptitude_of_the_subject_in_its_root),
        quod_relinquit_habilitatem - prop(e, leaving_the_aptitude_of_the_subject_in_its_root, wholly_consuming_good) ],
      prop(e, malum, wholly_consuming_good)).
%   Ad 1: the good opposed to evil is wholly taken away, other goods
%   are not.
ratio(st(i, 48, 4), ad(1),
      [ alia_bona_non_totaliter_tolluntur - prop(e, malum, wholly_consuming_good) ],
      prop(e, malum, wholly_consuming_good)).

solutio(st(i, 48, 4), 1, distinguo(unum_contrariorum_totaliter_corrumpitur, sensus(de_bono_quod_opponitur_malo), sensus(de_aliis_bonis))).
%   Ad 2: the aptitude is a medium between subject and act: where it
%   touches act it is lessened, where it holds to the subject it stays.
solutio(st(i, 48, 4), 2, distinguo(bonum_sibi_simile_et_uniforme, sensus(ex_parte_qua_attingit_actum), sensus(ex_parte_qua_tenet_se_cum_subiecto))).
%   Ad 3: the aptitude, though finite, is lessened infinitely, not per
%   se but per accidens, as contrary dispositions increase; it is not
%   lessened by subtraction as a quantity.
solutio(st(i, 48, 4), 3, distinguo(quod_semper_aufertur_consumitur, sensus(de_diminutione_per_subtractionem_ut_in_quantitate), sensus(de_diminutione_per_remissionem_ut_in_qualitatibus))).

st_cite(unum_contrariorum_totaliter_corrumpitur, 'unum enim contrariorum totaliter corrumpitur per alterum; ... ergo malum potest corrumpere totum bonum', 'for one contrary is wholly corrupted by another; ... therefore evil corrupts the whole good').
st_cite(bonum_et_malum_contraria_corrumpentia, 'sed bonum et malum sunt contraria; ergo malum potest corrumpere totum bonum', 'but good and evil are contraries; therefore evil corrupts the whole good').
st_cite(malum_nocet_adimendo, 'Augustinus dicit, in Enchirid., quod malum nocet inquantum adimit bonum', 'Augustine says (Enchiridion 12) that evil hurts inasmuch as it takes away good').
st_cite(bonum_sibi_simile_et_uniforme, 'sed bonum est sibi simile et uniforme; ergo totaliter tollitur per malum', 'but good is all of a piece and uniform; therefore it is wholly taken away by evil').
st_cite(malum_quandiu_est_aufert, 'malum, quandiu est, nocet et aufert bonum', 'evil, as long as it lasts, hurts, and takes away good').
st_cite(quod_semper_aufertur_consumitur, 'sed illud a quo semper aliquid aufertur, quandoque consumitur, nisi sit infinitum; quod non potest dici de aliquo bono creato; ergo malum consumit totaliter bonum', 'but that from which something is always being removed, is at some time consumed, unless it is infinite, which cannot be said of any created good; therefore evil wholly consumes good').
st_cite(malum_non_totaliter_consumit, 'Augustinus dicit, in Enchirid., quod malum non potest totaliter consumere bonum', 'Augustine says (Enchiridion 12) that evil cannot wholly consume good').
st_cite(habilitas_manet_in_radice, 'quoddam vero bonum est, quod diminuitur quidem per malum, sed non totaliter tollitur, et hoc bonum est habilitas subiecti ad actum; ... non tamen totaliter tollitur, quia semper manet in sua radice, quae est substantia subiecti', 'and there is also a kind of good which is diminished by evil, but is not wholly taken away; and this good is the aptitude of a subject to some actuality; ... yet it is not wholly taken away, because it always remains in its root, which is the substance of the subject').
st_cite(quod_relinquit_habilitatem, 'respondeo dicendum quod malum non potest totaliter consumere bonum; ... quoddam vero bonum est, quod nec totaliter tollitur per malum, nec diminuitur, scilicet bonum quod est subiectum mali', 'I answer that, evil cannot wholly consume good; ... another kind of good is neither wholly destroyed nor diminished by evil, and that is the good which is the subject of evil').
st_cite(alia_bona_non_totaliter_tolluntur, 'bonum quod opponitur malo, totaliter tollitur, sed alia bona non totaliter tolluntur, ut dictum est', 'the good which is opposed to evil is wholly taken away; but other goods are not wholly removed, as said above').

%   ================================================================
%   a.5  Utrum sufficienter dividatur malum per poenam et culpam.

conclusio(st(i, 48, 5), prop(a, malum_in_rebus_voluntariis, either_pain_or_fault)).
conclusio(st(i, 48, 5), prop(a, divisio_mali_per_poenam_et_culpam, a_fitting_division)).

ratio(st(i, 48, 5), obj(1),
      [ omnis_defectus_malum - prop(a, defectus_creaturae_se_in_esse_non_conservandi, an_evil),
        defectus_nec_poena_nec_culpa - prop(e, defectus_creaturae_se_in_esse_non_conservandi, either_pain_or_fault),
        non_ergo_sufficienter_dividitur - if(prop(o, an_evil, either_pain_or_fault), prop(e, divisio_mali_per_poenam_et_culpam, a_fitting_division)) ],
      prop(e, divisio_mali_per_poenam_et_culpam, a_fitting_division)).
ratio(st(i, 48, 5), obj(2),
      [ si_omne_malum_poena_vel_culpa - if(prop(a, divisio_mali_per_poenam_et_culpam, a_fitting_division), prop(a, corruptio_in_rebus_irrationalibus, either_pain_or_fault)),
        in_irrationalibus_nec_culpa_nec_poena - prop(e, corruptio_in_rebus_irrationalibus, either_pain_or_fault) ],
      prop(e, divisio_mali_per_poenam_et_culpam, a_fitting_division)).
ratio(st(i, 48, 5), obj(3),
      [ tentatio_quoddam_malum - if(prop(a, divisio_mali_per_poenam_et_culpam, a_fitting_division), prop(a, tentatio, either_pain_or_fault)),
        tentatio_nec_culpa_nec_poena - prop(e, tentatio, either_pain_or_fault) ],
      prop(e, divisio_mali_per_poenam_et_culpam, a_fitting_division)).
ratio(st(i, 48, 5), obj(4),
      [ malum_dicitur_quia_nocet - prop(a, malum_in_rebus_voluntariis, hurting),
        quod_nocet_poenale - prop(a, hurting, a_pain),
        divisio_superflua - if(prop(a, malum_in_rebus_voluntariis, a_pain), prop(e, divisio_mali_per_poenam_et_culpam, a_fitting_division)) ],
      prop(e, divisio_mali_per_poenam_et_culpam, a_fitting_division)).
%   Evil is the privation of good, which consists in act; act is first
%   (form and integrity) and second (operation); in voluntary things
%   the subtraction of form or integrity has the nature of pain, the
%   subtraction of due operation that of fault.
ratio(st(i, 48, 5), respondeo,
      [ subtractio_formae_vel_operationis - prop(a, malum_in_rebus_voluntariis, a_subtraction_of_form_and_integrity_or_of_due_operation),
        habet_rationem_poenae_vel_culpae - prop(a, a_subtraction_of_form_and_integrity_or_of_due_operation, either_pain_or_fault) ],
      prop(a, malum_in_rebus_voluntariis, either_pain_or_fault)).
ratio(st(i, 48, 5), respondeo(2),
      [ omne_malum_in_voluntariis_poena_vel_culpa - prop(a, divisio_mali_per_poenam_et_culpam, a_fitting_division) ],
      prop(a, divisio_mali_per_poenam_et_culpam, a_fitting_division)).
%   Ad 1: it is against the nature of a creature to be preserved in
%   being by itself; so this defect is not an evil of the creature.
ratio(st(i, 48, 5), ad(1),
      [ iste_defectus_non_malum - prop(e, defectus_creaturae_se_in_esse_non_conservandi, an_evil) ],
      prop(e, defectus_creaturae_se_in_esse_non_conservandi, an_evil)).
%   Ad 2: pain and fault divide, not evil absolutely, but evil in
%   voluntary things.
ratio(st(i, 48, 5), ad(2),
      [ non_dividunt_malum_simpliciter - prop(a, malum_in_rebus_voluntariis, either_pain_or_fault) ],
      prop(a, malum_in_rebus_voluntariis, either_pain_or_fault)).
%   Ad 3: temptation, as provocation to evil, is always an evil of
%   fault in the tempter.
ratio(st(i, 48, 5), ad(3),
      [ tentatio_culpa_in_tentante - prop(a, tentatio, either_pain_or_fault) ],
      prop(a, tentatio, either_pain_or_fault)).
%   Ad 4: pain hurts the agent in himself, fault hurts him in his
%   action; both are under evil as hurting.
ratio(st(i, 48, 5), ad(4),
      [ culpa_nocet_in_actione - prop(a, culpa, hurting),
        culpa_non_poena - prop(e, culpa, a_pain) ],
      prop(o, hurting, a_pain)).

solutio(st(i, 48, 5), 1, distinguo(omnis_defectus_malum, sensus(de_defectu_boni_quod_natum_est_et_debet_haberi), sensus(de_defectu_eius_quod_est_contra_rationem_rei))).
solutio(st(i, 48, 5), 2, distinguo(si_omne_malum_poena_vel_culpa, sensus(si_poena_et_culpa_dividerent_malum_simpliciter), sensus(cum_dividant_malum_in_rebus_voluntariis))).
solutio(st(i, 48, 5), 3, distinguo(tentatio_nec_culpa_nec_poena, sensus(in_eo_qui_tentatur_non_immutato), sensus(in_tentante_aut_in_tentato_immutato_ad_malum))).
solutio(st(i, 48, 5), 4, distinguo(quod_nocet_poenale, sensus(quod_nocet_agenti_in_seipso), sensus(quod_nocet_agenti_in_sua_actione))).

st_cite(omnis_defectus_malum, 'omnis enim defectus malum quoddam esse videtur; sed in omnibus creaturis est quidam defectus, quod se in esse conservare non possunt', 'for every defect is a kind of evil; but in all creatures there is the defect of not being able to preserve their own existence').
st_cite(non_ergo_sufficienter_dividitur, 'non ergo sufficienter malum dividitur per poenam et culpam', 'therefore evil is inadequately divided into pain and fault').
st_cite(omne_malum_in_voluntariis_poena_vel_culpa, 'sic igitur omne malum in rebus voluntariis consideratum vel est poena vel culpa', 'therefore every evil in voluntary things is to be looked upon as a pain or a fault').
st_cite(defectus_nec_poena_nec_culpa, 'qui tamen nec poena nec culpa est', 'which nevertheless is neither a pain nor a fault').
st_cite(si_omne_malum_poena_vel_culpa, '(implicitum:) si malum sufficienter dividitur per poenam et culpam, et corruptio in rebus irrationalibus, quae ad rationem mali pertinet, est poena vel culpa', '(implicit:) if evil is adequately divided into pain and fault, corruption in irrational things, which is an evil, is a pain or a fault').
st_cite(in_irrationalibus_nec_culpa_nec_poena, 'in rebus irrationalibus non invenitur culpa nec poena; invenitur tamen in eis corruptio et defectus, quae ad rationem mali pertinent; ergo non omne malum est poena vel culpa', 'in irrational creatures there is neither fault nor pain; but, nevertheless, they have corruption and defect, which are evils; therefore not every evil is a pain or a fault').
st_cite(tentatio_quoddam_malum, 'tentatio quoddam malum est; ... insufficienter ergo malum dividitur per poenam et culpam', 'temptation is an evil; ... therefore, evil is not sufficiently divided into pain and fault').
st_cite(tentatio_nec_culpa_nec_poena, 'nec tamen est culpa, quia tentatio cui non consentitur, non est peccatum, sed materia exercendae virtutis, ut dicitur in Glossa II Cor. XII; nec etiam poena, quia tentatio praecedit culpam, poena autem subsequitur', 'but it is not a fault; for temptation which involves no consent, is not a sin, but an occasion for the exercise of virtue, as is said in a gloss on 2 Cor. 12; nor is it a pain; because temptation precedes the fault, and the pain follows afterwards').
st_cite(malum_dicitur_quia_nocet, 'ut enim Augustinus dicit, in Enchirid., malum dicitur quia nocet', 'for, as Augustine says (Enchiridion 12), a thing is evil because it hurts').
st_cite(quod_nocet_poenale, 'quod autem nocet, poenale est', 'but whatever hurts is penal').
st_cite(divisio_superflua, 'sed contra, videtur quod divisio sit superflua; ... omne ergo malum sub poena continetur', 'on the contrary, it would seem that this division is superfluous; ... therefore every evil comes under pain').
st_cite(subtractio_formae_vel_operationis, 'actus quidem primus est forma et integritas rei, actus autem secundus est operatio; contingit ergo malum esse dupliciter; uno modo, per subtractionem formae, aut alicuius partis, quae requiritur ad integritatem rei; ... alio modo, per subtractionem debitae operationis', 'the first act is the form and integrity of a thing; the second act is its operation; therefore evil also is twofold; in one way it occurs by the subtraction of the form, or of any part required for the integrity of the thing; ... in another way evil exists by the withdrawal of the due operation').
st_cite(habet_rationem_poenae_vel_culpae, 'malum igitur quod est per subtractionem formae vel integritatis rei, habet rationem poenae; ... malum autem quod consistit in subtractione debitae operationis in rebus voluntariis, habet rationem culpae; ... sic igitur omne malum in rebus voluntariis consideratum vel est poena vel culpa', 'therefore the evil which comes from the withdrawal of the form and integrity of the thing, has the nature of a pain; ... but the evil which consists in the subtraction of the due operation in voluntary things has the nature of a fault; ... thus every evil in voluntary things is to be looked upon as a pain or a fault').
st_cite(iste_defectus_non_malum, 'similiter etiam contra rationem creaturae est, quod in esse conservetur a seipsa, quia idem dat esse et conservat; unde iste defectus non est malum creaturae', 'so, likewise, it is against the nature of a creature to be preserved in existence by itself, because existence and conservation come from one and the same source; hence this kind of defect is not an evil as regards a creature').
st_cite(non_dividunt_malum_simpliciter, 'poena et culpa non dividunt malum simpliciter; sed malum in rebus voluntariis', 'pain and fault do not divide evil absolutely considered, but evil that is found in voluntary things').
st_cite(tentatio_culpa_in_tentante, 'tentatio, prout importat provocationem ad malum, semper malum culpae est in tentante; ... secundum autem quod tentatus immutatur ad malum a tentante, incidit in culpam', 'temptation, as importing provocation to evil, is always an evil of fault in the tempter; ... and if the tempted is changed to evil by the tempter he falls into fault').
st_cite(culpa_nocet_in_actione, 'de ratione culpae est, quod noceat agenti in sua actione; et sic utrumque sub malo continetur, secundum quod habet rationem nocumenti', 'the idea of fault includes the idea of injury to the agent in his operation; and thus both are contained in evil, as including the idea of injury').
st_cite(culpa_non_poena, 'de ratione poenae est, quod noceat agenti in seipso', 'the very nature of pain includes the idea of injury to the agent in himself').

%   ================================================================
%   a.6  Utrum habeat plus de ratione mali poena quam culpa.

conclusio(st(i, 48, 6), prop(a, culpa, having_more_of_evil_than_pain)).
conclusio(st(i, 48, 6), prop(e, poena, having_more_of_evil_than_fault)).

ratio(st(i, 48, 6), obj(1),
      [ culpa_ad_poenam_ut_meritum - prop(a, poena, related_to_fault_as_reward_to_merit),
        praemium_plus_boni - prop(a, related_to_fault_as_reward_to_merit, having_more_of_evil_than_fault) ],
      prop(a, poena, having_more_of_evil_than_fault)).
ratio(st(i, 48, 6), obj(2),
      [ poena_opponitur_bono_agentis - prop(a, poena, opposed_to_the_good_of_the_agent),
        maius_malum_maiori_bono - prop(a, opposed_to_the_good_of_the_agent, having_more_of_evil_than_fault) ],
      prop(a, poena, having_more_of_evil_than_fault)).
ratio(st(i, 48, 6), obj(3),
      [ privatio_finis_poena - prop(a, poena, a_privation_of_the_end),
        culpa_privatio_ordinis_ad_finem - prop(a, a_privation_of_the_end, having_more_of_evil_than_fault) ],
      prop(a, poena, having_more_of_evil_than_fault)).
ratio(st(i, 48, 6), sed_contra,
      [ sapiens_artifex_minus_malum - prop(a, that_which_wisdom_inflicts_pain_to_avoid, having_more_of_evil_than_pain),
        sapientia_infert_poenam - prop(a, culpa, that_which_wisdom_inflicts_pain_to_avoid) ],
      prop(a, culpa, having_more_of_evil_than_pain)).
%   First reason: by the evil of fault one becomes evil, not by the
%   evil of pain, since good simply is in operation, the use of things
%   by the will.
ratio(st(i, 48, 6), respondeo,
      [ ex_malo_culpae_fit_malus - prop(a, culpa, that_by_which_one_becomes_evil),
        quo_fit_malus_plus_mali - prop(a, that_by_which_one_becomes_evil, having_more_of_evil_than_pain) ],
      prop(a, culpa, having_more_of_evil_than_pain)).
%   Second reason: God is the author of the evil of pain, not of the
%   evil of fault, which is properly opposed to the uncreated good.
ratio(st(i, 48, 6), respondeo(2),
      [ deus_auctor_mali_poenae - prop(a, poena, that_of_which_god_is_the_author),
        cuius_deus_auctor_non_peius - prop(e, that_of_which_god_is_the_author, having_more_of_evil_than_fault) ],
      prop(e, poena, having_more_of_evil_than_fault)).

%   Ad 1: fault ends in pain as merit in reward, but it is not
%   intended for the pain; rather pain is brought on to avoid fault.
solutio(st(i, 48, 6), 1, distinguo(culpa_ad_poenam_ut_meritum, sensus(quantum_ad_terminationem), sensus(quantum_ad_intentionem))).
%   Ad 2: the order of action, taken away by fault, is the more perfect
%   good of the agent (second perfection) than the good taken away by
%   pain (first perfection).
solutio(st(i, 48, 6), 2, distinguo(poena_opponitur_bono_agentis, sensus(bono_agentis_quod_est_perfectio_prima), sensus(perfectiori_bono_agentis_quod_est_ordo_actionis))).
%   Ad 3: fault and pain are not compared as end and order to the end:
%   both can be lost both by fault and by pain.
solutio(st(i, 48, 6), 3, distinguo(culpa_privatio_ordinis_ad_finem, sensus(si_culpa_privaret_tantum_ordine_ad_finem), sensus(cum_utrumque_privetur_et_per_culpam_et_per_poenam))).

st_cite(culpa_ad_poenam_ut_meritum, 'culpa enim se habet ad poenam, ut meritum ad praemium', 'for fault is to pain what merit is to reward').
st_cite(praemium_plus_boni, 'sed praemium habet plus de ratione boni quam meritum, cum sit finis eius; ergo poena plus habet de ratione mali quam culpa', 'but reward has more good than merit, as its end; therefore pain has more evil in it than fault has').
st_cite(poena_opponitur_bono_agentis, 'sed poena, sicut dictum est, opponitur bono agentis, culpa autem bono actionis', 'but pain, as was said above, is opposed to the good of the agent, while fault is opposed to the good of the action').
st_cite(maius_malum_maiori_bono, 'illud est maius malum, quod opponitur maiori bono; ... cum ergo melius sit agens quam actio, videtur quod peius sit poena quam culpa', 'that is the greater evil which is opposed to the greater good; ... therefore, since the agent is better than the action, it seems that pain is worse than fault').
st_cite(privatio_finis_poena, 'ipsa privatio finis poena quaedam est, quae dicitur carentia visionis divinae', 'the privation of the end is a pain consisting in forfeiting the vision of God').
st_cite(culpa_privatio_ordinis_ad_finem, 'malum autem culpae est per privationem ordinis ad finem; ergo poena est maius malum quam culpa', 'whereas the evil of fault is privation of the order to the end; therefore pain is a greater evil than fault').
st_cite(sapiens_artifex_minus_malum, 'sapiens artifex inducit minus malum ad vitandum maius; sicut medicus praecidit membrum, ne corrumpatur corpus', 'a wise workman chooses a less evil in order to prevent a greater, as the surgeon cuts off a limb to save the whole body').
st_cite(sapientia_infert_poenam, 'sed Dei sapientia infert poenam ad vitandam culpam; ergo culpa est maius malum quam poena', 'but divine wisdom inflicts pain to prevent fault; therefore fault is a greater evil than pain').
st_cite(ex_malo_culpae_fit_malus, 'prima quidem est, quia ex malo culpae fit aliquis malus, non autem ex malo poenae; secundum illud Dionysii, IV cap. de Div. Nom., puniri non est malum, sed fieri poena dignum', 'the first is that one becomes evil by the evil of fault, but not by the evil of pain, as Dionysius says (Div. Nom. iv): To be punished is not an evil; but it is an evil to be made worthy of punishment').
st_cite(quo_fit_malus_plus_mali, 'quia ergo culpa consistit in deordinato actu voluntatis, poena vero in privatione alicuius eorum quibus utitur voluntas; perfectius habet rationem mali culpa quam poena', 'therefore, because the fault itself consists in the disordered act of the will, and the pain consists in the privation of something used by the will, fault has more of evil in it than pain has').
st_cite(deus_auctor_mali_poenae, 'secunda ratio sumi potest ex hoc, quod Deus est auctor mali poenae, non autem mali culpae', 'the second reason can be taken from the fact that God is the author of the evil of pain, but not of the evil of fault').
st_cite(cuius_deus_auctor_non_peius, 'malum vero culpae opponitur proprie ipsi bono increato, contrariatur enim impletioni divinae voluntatis, et divino amori quo bonum divinum in seipso amatur; ... sic igitur patet quod culpa habet plus de ratione mali quam poena', 'whereas the evil of fault is properly opposed to the uncreated good; for it is opposed to the fulfilment of the divine will, and to divine love, whereby the divine good is loved for itself; ... so it is plain that fault has more evil in it than pain has').
