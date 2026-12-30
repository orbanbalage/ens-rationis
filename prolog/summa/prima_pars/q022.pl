/*  summa/prima_pars/q022.pl -- I q.22, De providentia Dei: the
    arguments of the four articles.

    God causes things by His intellect, so the ratio of the order of
    things to their end pre-exists in His mind; and that ratio is
    providence (a.1).  God's causality extends to all beings, not only
    as to their species but as to their individual principles, so all
    that has being in any way is ordered by Him to an end, that is,
    subject to His providence (a.2).  As to the ratio of order He
    provides for all things immediately; as to its execution, which is
    government, He governs lower things through higher (a.3).  He has
    prepared necessary causes for some effects and contingent causes for
    others, so providence imposes necessity on some things, not on all
    (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum providentia Deo conveniat.

conclusio(st(i, 22, 1), prop(a, god, having_providence)).

ratio(st(i, 22, 1), obj(1),
      [ providentia_pars_prudentiae - prop(a, having_providence, having_prudence),
        prudentia_bene_consiliativa - prop(a, having_prudence, taking_counsel),
        deus_non_consiliatur - prop(e, god, taking_counsel) ],
      prop(e, god, having_providence)).
ratio(st(i, 22, 1), obj(2),
      [ quidquid_in_deo_aeternum - if(prop(a, god, having_providence), prop(a, providentia_dei, eternal)),
        providentia_circa_existentia - prop(e, providentia_dei, eternal) ],
      prop(e, god, having_providence)).
ratio(st(i, 22, 1), obj(3),
      [ nullum_compositum_in_deo - if(prop(a, god, having_providence), prop(e, providentia_dei, composite)),
        providentia_composita - prop(a, providentia_dei, composite) ],
      prop(e, god, having_providence)).
ratio(st(i, 22, 1), sed_contra,
      [ gubernas_omnia_providentia - prop(a, god, having_providence) ],
      prop(a, god, having_providence)).
%   The good of order in created things, to their end and above all to
%   the last end, the divine goodness, is created by God; and since God
%   is the cause of things by His intellect, the ratio of every effect
%   must pre-exist in Him.  So the ratio of the order of things to their
%   end pre-exists in the divine mind; and the ratio of things to be
%   ordered to an end is, properly, providence.
ratio(st(i, 22, 1), respondeo,
      [ ratio_ordinis_praeexistit - prop(a, god, having_in_mind_the_ratio_of_the_order_of_things_to_their_end),
        ratio_ordinandorum_providentia - prop(a, having_in_mind_the_ratio_of_the_order_of_things_to_their_end, having_providence) ],
      prop(a, god, having_providence)).

%   Ad 1: counsel as inquiry into doubtful things does not befit God;
%   but the very ratio of things to be done is called counsel in Him, not
%   by reason of inquiry but of the certainty of knowledge that those who
%   take counsel reach by inquiring.
solutio(st(i, 22, 1), 1, distinguo(deus_non_consiliatur, sensus(consilium_ut_inquisitio_de_dubiis), sensus(consilium_ut_certitudo_cognitionis))).
%   Ad 2: to care belong the ratio of order, called providence and
%   disposition, which is eternal, and the execution of order, called
%   government, which is temporal.
solutio(st(i, 22, 1), 2, distinguo(providentia_circa_existentia, sensus(quantum_ad_executionem_ordinis), sensus(quantum_ad_rationem_ordinis))).
%   Ad 3: providence is in the intellect, presupposing the will of the
%   end; and even if it regarded the divine will and intellect equally,
%   that would not hurt the divine simplicity, as they are the same in
%   God.
solutio(st(i, 22, 1), 3, distinguo(providentia_composita, sensus(si_voluntas_et_intellectus_differrent), sensus(cum_voluntas_et_intellectus_sint_idem))).

st_cite(providentia_pars_prudentiae, 'providentia enim, secundum Tullium, est pars prudentiae', 'providence, according to Tully (De Invent. ii), is a part of prudence').
st_cite(prudentia_bene_consiliativa, 'prudentia autem, cum sit bene consiliativa, secundum philosophum in VI Ethic.', 'prudence, according to the Philosopher (Ethic. vi), gives good counsel').
st_cite(deus_non_consiliatur, 'Deo competere non potest, qui nullum dubium habet, unde eum consiliari oporteat; ergo providentia Deo non competit', 'this cannot belong to God, Who never has any doubt for which He should take counsel; therefore providence cannot belong to God').
st_cite(quidquid_in_deo_aeternum, 'quidquid est in Deo, est aeternum', 'whatever is in God, is eternal').
st_cite(providentia_circa_existentia, 'sed providentia non est aliquid aeternum, est enim circa existentia, quae non sunt aeterna, secundum Damascenum; ergo providentia non est in Deo', 'but providence is not anything eternal, for it is concerned with existing things that are not eternal, according to Damascene; therefore there is no providence in God').
st_cite(nullum_compositum_in_deo, 'nullum compositum est in Deo', 'there is nothing composite in God').
st_cite(providentia_composita, 'sed providentia videtur esse aliquid compositum, quia includit in se voluntatem et intellectum; ergo providentia non est in Deo', 'but providence seems to be something composite, because it includes both the intellect and the will; therefore providence is not in God').
st_cite(gubernas_omnia_providentia, 'dicitur Sap. XIV: tu autem, pater, gubernas omnia providentia', 'it is said (Wis. 14:3): but Thou, Father, governest all things by providence').
st_cite(ratio_ordinis_praeexistit, 'cum autem Deus sit causa rerum per suum intellectum, et sic cuiuslibet sui effectus oportet rationem in ipso praeexistere; necesse est quod ratio ordinis rerum in finem in mente divina praeexistat',
        'since God is the cause of things by His intellect, and thus it behoves that the type of every effect should pre-exist in Him, it is necessary that the type of the order of things towards their end should pre-exist in the divine mind').
st_cite(ratio_ordinandorum_providentia, 'ratio autem ordinandorum in finem, proprie providentia est; ipsa igitur ratio ordinis rerum in finem, providentia in Deo nominatur', 'the type of things ordered towards an end is, properly speaking, providence; therefore the type of the order of things towards an end is in God called providence').

%   ================================================================
%   a.2  Utrum omnia sint subiecta divinae providentiae.

conclusio(st(i, 22, 2), prop(a, having_being_in_any_way, subject_to_divine_providence)).

ratio(st(i, 22, 2), obj(1),
      [ nullum_provisum_fortuitum - prop(e, subject_to_divine_providence, fortuitous),
        perit_casus_et_fortuna - prop(i, having_being_in_any_way, fortuitous) ],
      prop(o, having_being_in_any_way, subject_to_divine_providence)).
%   (The objection's other horn, that God then would not be omnipotent,
%   is left aside: the reply answers the care of all.)
ratio(st(i, 22, 2), obj(2),
      [ sapiens_provisor_excludit_malum - prop(e, subject_to_divine_providence, suffering_defect_or_evil),
        multa_mala_in_rebus - prop(i, having_being_in_any_way, suffering_defect_or_evil) ],
      prop(o, having_being_in_any_way, subject_to_divine_providence)).
ratio(st(i, 22, 2), obj(3),
      [ necessaria_providentiam_non_requirunt - prop(e, coming_about_of_necessity, subject_to_divine_providence),
        multa_ex_necessitate - prop(i, having_being_in_any_way, coming_about_of_necessity) ],
      prop(o, having_being_in_any_way, subject_to_divine_providence)).
ratio(st(i, 22, 2), obj(4),
      [ dimissus_sibi_non_subest - prop(e, left_to_itself, subject_to_divine_providence),
        homines_dimittuntur - prop(i, having_being_in_any_way, left_to_itself) ],
      prop(o, having_being_in_any_way, subject_to_divine_providence)).
ratio(st(i, 22, 2), obj(5),
      [ non_est_cura_de_bobus - prop(e, irrational_creature, subject_to_divine_providence),
        subintellecta - prop(i, having_being_in_any_way, irrational_creature) ],
      prop(o, having_being_in_any_way, subject_to_divine_providence)).
ratio(st(i, 22, 2), sed_contra,
      [ disponit_omnia_suaviter - prop(a, having_being_in_any_way, subject_to_divine_providence) ],
      prop(a, having_being_in_any_way, subject_to_divine_providence)).
%   Every agent acts for an end, and the ordering of effects to the end
%   extends as far as the causality of the first agent; God's causality
%   extends to all beings, not only as to the principles of the species
%   but as to individual principles, of corruptible things also.  So all
%   that has being in any way is ordered by God to an end; and
%   providence is nothing else than the ratio of that order.
ratio(st(i, 22, 2), respondeo,
      [ causalitas_dei_ad_omnia - prop(a, having_being_in_any_way, within_the_causality_of_god),
        ordinatio_quantum_causalitas - prop(a, within_the_causality_of_god, ordered_by_god_to_an_end),
        providentia_ratio_ordinis - prop(a, ordered_by_god_to_an_end, subject_to_divine_providence) ],
      prop(a, having_being_in_any_way, subject_to_divine_providence)).

%   Ad 1: an effect that escapes the order of a particular cause is
%   called fortuitous with respect to it, but with respect to the
%   universal cause it is provided; as two servants meeting by chance,
%   sent by their master to one place.
solutio(st(i, 22, 2), 1, distinguo(nullum_provisum_fortuitum, sensus(fortuitum_respectu_causae_universalis), sensus(fortuitum_respectu_causae_particularis))).
%   Ad 2: a particular provider excludes defect as far as he can; the
%   universal provider permits some defect in a particular thing, lest
%   the good of the whole be hindered.
solutio(st(i, 22, 2), 2, distinguo(sapiens_provisor_excludit_malum, sensus(de_provisore_particulari), sensus(de_provisore_universali))).
%   Ad 3: human providence does not extend to necessary things, which
%   come from nature; the providence of God, the author of nature, does.
solutio(st(i, 22, 2), 3, distinguo(necessaria_providentiam_non_requirunt, sensus(de_providentia_humana), sensus(de_providentia_auctoris_naturae))).
%   Ad 4: man "left in the hand of his own counsel" is not excluded from
%   providence; no operative power determined to one is fixed for him,
%   and the act of free choice is traced to God as its cause.  The
%   wicked are "let go" as He does not draw them back from sin, not as
%   wholly excluded, else they would fall into nothing.
solutio(st(i, 22, 2), 4, distinguo(dimissus_sibi_non_subest, sensus(totaliter_a_providentia_exclusus), sensus(relictus_in_manu_consilii_sui))).
%   Ad 5: the Apostle removes God's care from oxen as to imputing fault
%   or merit, not as if individual irrational creatures did not belong
%   to His providence.
solutio(st(i, 22, 2), 5, distinguo(non_est_cura_de_bobus, sensus(quantum_ad_culpam_et_meritum), sensus(quantum_ad_individua))).

st_cite(nullum_provisum_fortuitum, 'nullum enim provisum est fortuitum', 'nothing foreseen can happen by chance').
st_cite(perit_casus_et_fortuna, 'si ergo omnia sunt provisa a Deo, nihil erit fortuitum, et sic perit casus et fortuna; quod est contra communem opinionem', 'if then everything was foreseen by God, nothing would happen by chance; and hazard and luck would disappear; which is against common opinion').
st_cite(sapiens_provisor_excludit_malum, 'omnis sapiens provisor excludit defectum et malum, quantum potest, ab his quorum curam gerit', 'a wise provider excludes any defect or evil, as far as he can, from those over whom he has a care').
st_cite(multa_mala_in_rebus, 'videmus autem multa mala in rebus esse; aut igitur Deus non potest ea impedire, et sic non est omnipotens, aut non de omnibus curam habet', 'but we see many evils existing; either, then, God cannot hinder these, and thus is not omnipotent; or else He does not have care for everything').
st_cite(necessaria_providentiam_non_requirunt, 'quae ex necessitate eveniunt, providentiam seu prudentiam non requirunt, unde, secundum philosophum in VI Ethic., prudentia est recta ratio contingentium, de quibus est consilium et electio', 'whatever happens of necessity does not require providence or prudence; hence, according to the Philosopher (Ethic. vi), prudence is the right reason of things contingent concerning which there is counsel and choice').
st_cite(multa_ex_necessitate, 'cum igitur multa in rebus ex necessitate eveniant, non omnia providentiae subduntur', 'since, then, many things happen from necessity, everything cannot be subject to providence').
st_cite(dimissus_sibi_non_subest, 'quicumque dimittitur sibi, non subest providentiae alicuius gubernantis', 'whatsoever is left to itself cannot be subject to the providence of a governor').
st_cite(homines_dimittuntur, 'homines sibi ipsis dimittuntur a Deo, secundum illud Eccli. XV: Deus ab initio constituit hominem, et reliquit eum in manu consilii sui; et specialiter mali, secundum illud: dimisit illos secundum desideria cordis eorum',
        'men are left to themselves by God in accordance with the words (Ecclus. 15:14): God made man from the beginning, and left him in the hand of his own counsel; and particularly in reference to the wicked: I let them go according to the desires of their heart (Ps. 80:13)').
st_cite(non_est_cura_de_bobus, 'apostolus, I Cor. IX, dicit quod non est Deo cura de bobus, et eadem ratione, de aliis creaturis irrationalibus', 'Paul says (1 Cor. 9:9): God doth not care for oxen; and he says the same of other irrational creatures').
st_cite(disponit_omnia_suaviter, 'dicitur Sap. VIII, de divina sapientia, quod attingit a fine usque ad finem fortiter, et disponit omnia suaviter', 'it is said (Wis. 8:1) of divine wisdom: she reacheth from end to end mightily, and ordereth all things sweetly').
st_cite(causalitas_dei_ad_omnia, 'causalitas autem Dei, qui est primum agens, se extendit usque ad omnia entia, non solum quantum ad principia speciei, sed etiam quantum ad individualia principia, non solum incorruptibilium, sed etiam corruptibilium', 'the causality of God, Who is the first agent, extends to all being, not only as to constituent principles of species, but also as to the individualizing principles; not only of things incorruptible, but also of things corruptible').
st_cite(ordinatio_quantum_causalitas, 'cum enim omne agens agat propter finem, tantum se extendit ordinatio effectuum in finem, quantum se extendit causalitas primi agentis; unde necesse est omnia quae habent quocumque modo esse, ordinata esse a Deo in finem', 'since every agent acts for an end, the ordering of effects towards that end extends as far as the causality of the first agent extends; hence all things that exist in whatsoever manner are necessarily directed by God towards some end').
st_cite(providentia_ratio_ordinis, 'cum ergo nihil aliud sit Dei providentia quam ratio ordinis rerum in finem, necesse est omnia, inquantum participant esse, intantum subdi divinae providentiae', 'since, therefore, the providence of God is nothing less than the type of the order of things towards an end, it necessarily follows that all things, inasmuch as they participate in existence, must likewise be subject to divine providence').

%   ================================================================
%   a.3  Utrum Deus immediate omnibus provideat.

conclusio(st(i, 22, 3), prop(a, god, providing_for_all_things_immediately)).
conclusio(st(i, 22, 3), prop(a, god, governing_lower_things_through_higher)).

ratio(st(i, 22, 3), obj(1),
      [ dignitas_regis_ministros - prop(a, god, having_ministers_through_whom_he_provides),
        mediantibus_ministris - prop(e, having_ministers_through_whom_he_provides, providing_for_all_things_immediately) ],
      prop(e, god, providing_for_all_things_immediately)).
ratio(st(i, 22, 3), obj(2),
      [ subtrahuntur_causae_secundae - if(prop(a, god, providing_for_all_things_immediately), prop(e, secondary_cause, cause_of_an_effect_of_providence)),
        quaelibet_causa_effectus_providentiae - prop(i, secondary_cause, cause_of_an_effect_of_providence) ],
      prop(e, god, providing_for_all_things_immediately)).
ratio(st(i, 22, 3), obj(3),
      [ quod_melius_deo_attribuendum - prop(a, god, having_whatever_is_better),
        melius_quaedam_nescire - prop(a, having_whatever_is_better, not_knowing_vile_things),
        non_immediate_vilium - prop(e, not_knowing_vile_things, providing_for_all_things_immediately) ],
      prop(e, god, providing_for_all_things_immediately)).
ratio(st(i, 22, 3), sed_contra,
      [ mundum_per_seipsum_regit - prop(a, god, providing_for_all_things_immediately) ],
      prop(a, god, providing_for_all_things_immediately)).
%   To providence belong the ratio of the order of things provided to
%   their end, and its execution, government.  As to the first, God
%   provides for all immediately: He has in His intellect the ratio of
%   all things, even the least.
ratio(st(i, 22, 3), respondeo(1),
      [ rationem_omnium_etiam_minimorum - prop(a, god, having_in_his_intellect_the_ratio_of_all_things_even_the_least),
        ordinem_effectuum_praehabuit - prop(a, having_in_his_intellect_the_ratio_of_all_things_even_the_least, providing_for_all_things_immediately) ],
      prop(a, god, providing_for_all_things_immediately)).
%   As to the second there are intermediaries: He governs lower things
%   through higher, not from defect of power but from abundance of
%   goodness, to give creatures also the dignity of causality.
ratio(st(i, 22, 3), respondeo(2),
      [ inferiora_per_superiora - prop(a, god, governing_lower_things_through_higher) ],
      prop(a, god, governing_lower_things_through_higher)).
%   Ad 2: secondary causes are not excluded by God's immediate
%   providence: they are the executors of its order.
ratio(st(i, 22, 3), ad(2),
      [ causae_secundae_executrices - prop(a, secondary_cause, executor_of_the_order_of_providence) ],
      prop(a, secondary_cause, executor_of_the_order_of_providence)).

%   Ad 1: to have ministers as executors of his providence belongs to
%   the dignity of a king; not to have the ratio of what is done through
%   them is a defect.
solutio(st(i, 22, 3), 1, distinguo(mediantibus_ministris, sensus(quantum_ad_executionem_ordinis), sensus(quantum_ad_rationem_ordinis))).
solutio(st(i, 22, 3), 2, nego(subtrahuntur_causae_secundae)).
%   Ad 3: it is better for us not to know evil and vile things, as they
%   hinder us from better things and may pervert the will; not so in
%   God, who sees all at once and whose will cannot be turned to evil.
solutio(st(i, 22, 3), 3, distinguo(melius_quaedam_nescire, sensus(in_nobis), sensus(in_deo))).

st_cite(dignitas_regis_ministros, 'quidquid enim est dignitatis, Deo est attribuendum; sed ad dignitatem alicuius regis pertinet, quod habeat ministros, quibus mediantibus subditis provideat', 'whatever is contained in the notion of dignity must be attributed to God; but it belongs to the dignity of a king that he should have ministers through whose mediation he provides for his subjects').
st_cite(mediantibus_ministris, 'ergo multo magis Deus non immediate omnibus providet', 'therefore much less has God Himself immediate providence over all things').
st_cite(subtrahuntur_causae_secundae, 'si igitur Deus omnibus immediate providet, subtrahuntur omnes causae secundae', 'if God were to have immediate providence over all things, all secondary causes would be withdrawn').
st_cite(quaelibet_causa_effectus_providentiae, 'ad providentiam pertinet res in finem ordinare; ad quamlibet autem causam pertinet effectum suum perducere ad bonum; quaelibet igitur causa agens est causa effectus providentiae', 'it belongs to providence to order things towards an end; but it belongs to every cause to direct its effect to the good; therefore every active cause is a cause of the effect of providence').
st_cite(quod_melius_deo_attribuendum, 'sed omne quod est melius, Deo est attribuendum', 'but whatever is the better must be attributed to God').
st_cite(melius_quaedam_nescire, 'Augustinus dicit, in Enchirid., quod melius est quaedam nescire quam scire, ut vilia, et idem dicit philosophus, in XII Metaphys.', 'Augustine says (Enchir. 17) that it is better to be ignorant of some things than to know them, for example, vile things; and the Philosopher says the same (Metaph. xii)').
st_cite(non_immediate_vilium, 'ergo Deus non habet immediate providentiam quorundam vilium et malorum', 'therefore God has not immediate providence over bad and vile things').
st_cite(mundum_per_seipsum_regit, 'dicitur Iob XXXIV: quem constituit alium super terram? aut quem posuit super orbem quem fabricatus est? super quo dicit Gregorius: mundum per seipsum regit, quem per seipsum condidit', 'it is said (Job 34:13): what other hath He appointed over the earth? or whom hath He set over the world which He made? on which passage Gregory says (Moral. xxiv): Himself He ruleth the world which He Himself hath made').
st_cite(rationem_omnium_etiam_minimorum, 'quia in suo intellectu habet rationem omnium, etiam minimorum', 'because He has in His intellect the types of everything, even the smallest').
st_cite(ordinem_effectuum_praehabuit, 'quantum igitur ad primum horum, Deus immediate omnibus providet; quascumque causas aliquibus effectibus praefecit, dedit eis virtutem ad illos effectus producendos; unde oportet quod ordinem illorum effectuum in sua ratione praehabuerit',
        'as to the first of these, God has immediate providence over everything; whatsoever causes He assigns to certain effects, He gives them the power to produce those effects; whence it must be that He has beforehand the type of those effects in His mind').
st_cite(inferiora_per_superiora, 'quantum autem ad secundum, sunt aliqua media divinae providentiae; quia inferiora gubernat per superiora; non propter defectum suae virtutis, sed propter abundantiam suae bonitatis, ut dignitatem causalitatis etiam creaturis communicet',
        'as to the second, there are certain intermediaries of God\'s providence; for He governs things inferior by superior, not on account of any defect in His power, but by reason of the abundance of His goodness; so that He imparts to creatures also the dignity of causality').
st_cite(causae_secundae_executrices, 'per hoc quod Deus habet immediate providentiam de rebus omnibus, non excluduntur causae secundae, quae sunt executrices huius ordinis', 'since God has immediate providence over everything, this does not exclude the action of secondary causes, which are the executors of His order').

%   ================================================================
%   a.4  Utrum providentia divina imponat rebus provisis necessitatem.

conclusio(st(i, 22, 4), prop(i, provided_by_god, coming_about_of_necessity)).
conclusio(st(i, 22, 4), prop(o, provided_by_god, coming_about_of_necessity)).

ratio(st(i, 22, 4), obj(1),
      [ effectus_causae_per_se - prop(a, effect_of_an_existing_per_se_cause_that_it_follows_necessarily, coming_about_of_necessity),
        providentia_non_frustratur - prop(a, provided_by_god, effect_of_an_existing_per_se_cause_that_it_follows_necessarily) ],
      prop(a, provided_by_god, coming_about_of_necessity)).
ratio(st(i, 22, 4), obj(2),
      [ provisor_stabilit_opus - prop(a, provided_by_a_most_powerful_provider, coming_about_of_necessity),
        deus_summe_potens - prop(a, provided_by_god, provided_by_a_most_powerful_provider) ],
      prop(a, provided_by_god, coming_about_of_necessity)).
ratio(st(i, 22, 4), obj(3),
      [ fatum_constringit - prop(a, provided_by_god, coming_about_of_necessity) ],
      prop(a, provided_by_god, coming_about_of_necessity)).
ratio(st(i, 22, 4), sed_contra,
      [ quarundam_natura_contingentia - prop(i, provided_by_god, contingent_by_nature),
        corrumpere_naturam_non_est_providentiae - prop(e, contingent_by_nature, coming_about_of_necessity) ],
      prop(o, provided_by_god, coming_about_of_necessity)).
%   The perfection of the universe, the chief good in things after the
%   divine goodness, requires that all grades of being be found in
%   things; so providence prepared necessary causes for some effects,
%   that they might happen of necessity, and contingent causes for
%   others, that they might happen contingently.
ratio(st(i, 22, 4), respondeo(1),
      [ quibusdam_causas_contingentes - prop(i, provided_by_god, having_contingent_causes_prepared_by_god),
        ut_evenirent_contingenter - prop(e, having_contingent_causes_prepared_by_god, coming_about_of_necessity) ],
      prop(o, provided_by_god, coming_about_of_necessity)).
ratio(st(i, 22, 4), respondeo(2),
      [ quibusdam_causas_necessarias - prop(i, provided_by_god, having_necessary_causes_prepared_by_god),
        ut_necessario_evenirent - prop(a, having_necessary_causes_prepared_by_god, coming_about_of_necessity) ],
      prop(i, provided_by_god, coming_about_of_necessity)).

%   Ad 1: the effect of providence is not only that something happen,
%   but that it happen contingently or necessarily; what providence
%   disposes to happen infallibly and necessarily happens so, what it
%   disposes to happen contingently happens contingently.
solutio(st(i, 22, 4), 1, distinguo(providentia_non_frustratur, sensus(evenire_infallibiliter_eo_modo_quo_providetur), sensus(evenire_ex_necessitate))).
%   Ad 2: the order of providence is unchangeable and certain in this,
%   that all things it provides happen in the way it provides, whether
%   necessarily or contingently.
solutio(st(i, 22, 4), 2, distinguo(provisor_stabilit_opus, sensus(ut_eveniat_eo_modo_quo_providet), sensus(ut_omnia_necessario_eveniant))).
%   Ad 3: the indissolubility Boethius speaks of belongs to the
%   certainty of providence, not to the necessity of its effects.
solutio(st(i, 22, 4), 3, distinguo(fatum_constringit, sensus(quantum_ad_certitudinem_providentiae), sensus(quantum_ad_necessitatem_effectuum))).

st_cite(effectus_causae_per_se, 'omnis enim effectus qui habet aliquam causam per se, quae iam est vel fuit, ad quam de necessitate sequitur, provenit ex necessitate, ut philosophus probat in VI Metaphys.', 'every effect that has a per se cause, either present or past, which it necessarily follows, happens from necessity, as the Philosopher proves (Metaph. vi)').
st_cite(providentia_non_frustratur, 'sed providentia Dei, cum sit aeterna, praeexistit; et ad eam sequitur effectus de necessitate; non enim potest divina providentia frustrari', 'but the providence of God, since it is eternal, pre-exists; and the effect flows from it of necessity, for divine providence cannot be frustrated').
st_cite(provisor_stabilit_opus, 'unusquisque provisor stabilit opus suum quantum potest, ne deficiat', 'every provider makes his work as stable as he can, that it may not fail').
st_cite(deus_summe_potens, 'sed Deus est summe potens; ergo necessitatis firmitatem rebus a se provisis tribuit', 'but God is most powerful; therefore He assigns the stability of necessity to things provided').
st_cite(fatum_constringit, 'Boetius dicit, IV de Consol., quod fatum, ab immobilis providentiae proficiscens exordiis, actus fortunasque hominum indissolubili causarum connexione constringit', 'Boethius says (De Consol. iv): fate from the immutable source of providence binds together human acts and fortunes by the indissoluble connection of causes').
st_cite(quarundam_natura_contingentia, 'hoc autem habet quarundam rerum natura, quod sint contingentia', 'the very nature of some things is to be contingent').
st_cite(corrumpere_naturam_non_est_providentiae, 'dicit Dionysius, IV cap. de Div. Nom., quod corrumpere naturam non est providentiae; non igitur divina providentia necessitatem rebus imponit, contingentiam excludens', 'Dionysius says (Div. Nom. iv) that to corrupt nature is not the work of providence; divine providence does not therefore so impose any necessity upon things as to destroy their contingency').
st_cite(quibusdam_causas_contingentes, 'quibusdam vero causas contingentes, ut evenirent contingenter, secundum conditionem proximarum causarum', 'for others contingent causes, that they may happen by contingency, according to the nature of their proximate causes').
st_cite(ut_evenirent_contingenter, 'ut evenirent contingenter', 'that they may happen by contingency').
st_cite(quibusdam_causas_necessarias, 'et ideo quibusdam effectibus praeparavit causas necessarias, ut necessario evenirent', 'and thus it has prepared for some things necessary causes, so that they happen of necessity').
st_cite(ut_necessario_evenirent, 'ut necessario evenirent', 'so that they happen of necessity').
