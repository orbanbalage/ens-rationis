/*  summa/prima_pars/q073.pl -- I q.73, De his quae pertinent ad
    septimum diem: the arguments of the three articles.

    A thing's perfection is twofold: the first, its form, from the
    integrity of its parts; the second, its end.  The last perfection of
    the universe, the beatitude of the saints, will be at the end of the
    world; the first, the integrity of the universe, was at its first
    founding, and this is ascribed to the seventh day (a.1).  God rested
    on the seventh day both by ceasing to make new creatures and by
    resting in Himself, needing nothing He had made (a.2).  The seventh
    day is fittingly blessed, for blessing belongs to multiplication,
    which comes by the governing of creatures; and sanctified, for
    sanctification lies chiefly in resting in God (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum completio divinorum operum debeat attribui septimae diei.

conclusio(st(i, 73, 1), prop(a, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day)).

ratio(st(i, 73, 1), obj(1),
      [ consummatio_saeculi_erit_in_fine_mundi - prop(a, completio_divinorum_operum, a_completion_at_the_end_of_the_world_or_in_christ),
        non_ergo_competit_diei_septimo - prop(e, a_completion_at_the_end_of_the_world_or_in_christ, fittingly_ascribed_to_the_seventh_day) ],
      prop(e, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day)).
ratio(st(i, 73, 1), obj(2),
      [ quicumque_complet_opus_suum_aliquid_facit - if(prop(a, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day), prop(a, god, acting_on_the_seventh_day)),
        deus_non_legitur_septimo_die_aliquid_fecisse - prop(e, god, acting_on_the_seventh_day) ],
      prop(e, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day)).
ratio(st(i, 73, 1), obj(3),
      [ post_septimum_diem_multa_sunt_facta - prop(a, completio_divinorum_operum, a_completion_to_which_entirely_new_things_were_added_afterwards),
        non_dicitur_completum_cui_multa_superadduntur - prop(e, a_completion_to_which_entirely_new_things_were_added_afterwards, fittingly_ascribed_to_the_seventh_day) ],
      prop(e, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day)).
ratio(st(i, 73, 1), sed_contra,
      [ complevit_deus_die_septimo_opus_suum - prop(a, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day) ],
      prop(a, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day)).
%   The first perfection, the form of the whole from the integrity of
%   its parts, is the cause of the second, the end; the last perfection
%   of the universe is the beatitude of the saints at the consummation
%   of the world; the first, its integrity, was at the first founding of
%   things, and is ascribed to the seventh day.
ratio(st(i, 73, 1), respondeo,
      [ prima_perfectio_fuit_in_prima_rerum_institutione - prop(a, completio_divinorum_operum, the_completeness_of_the_universe_at_its_first_founding),
        haec_deputatur_septimo_diei - prop(a, the_completeness_of_the_universe_at_its_first_founding, fittingly_ascribed_to_the_seventh_day) ],
      prop(a, completio_divinorum_operum, fittingly_ascribed_to_the_seventh_day)).
%   Ad 2: on the seventh day God acted, not by founding a new creature,
%   but by governing creation and moving it to its proper operation,
%   which is a beginning of the second perfection.  (By another version
%   the completion is ascribed to the sixth day: both may stand, the
%   completion by integrity of parts to the sixth, by their operation to
%   the seventh.  Or: rest shows a movement consummated, and God ceased
%   on the seventh day to found new creatures.)
ratio(st(i, 73, 1), ad(2),
      [ creaturam_administrando_et_ad_propriam_operationem_movendo - prop(a, god, governing_his_creatures_and_moving_them_to_their_proper_operation),
        septima_die_deus_aliquid_operatus_est - prop(a, governing_his_creatures_and_moving_them_to_their_proper_operation, acting_on_the_seventh_day) ],
      prop(a, god, acting_on_the_seventh_day)).
%   Ad 3: nothing was afterwards made by God wholly new that did not in
%   some way go before in the works of the six days: materially (the
%   woman from Adam's rib), causally (individuals in the first of their
%   species, new species in active powers), or by likeness (the souls
%   now created, the Incarnation, the glory of the angels and of the
%   empyrean heaven).
ratio(st(i, 73, 1), ad(3),
      [ nihil_postmodum_factum_est_totaliter_novum - prop(a, completio_divinorum_operum, a_completion_in_which_all_later_works_preexisted_in_some_way),
        quod_praecessit_non_est_totaliter_novum - prop(e, a_completion_in_which_all_later_works_preexisted_in_some_way, a_completion_to_which_entirely_new_things_were_added_afterwards) ],
      prop(e, completio_divinorum_operum, a_completion_to_which_entirely_new_things_were_added_afterwards)).

%   Ad 1: the first perfection is the cause of the second; for
%   beatitude nature and grace are needed.  On the seventh day was the
%   consummation of nature, in the Incarnation that of grace, at the end
%   of the world that of glory.
solutio(st(i, 73, 1), 1, distinguo(consummatio_saeculi_erit_in_fine_mundi, sensus(de_consummatione_gratiae_et_gloriae), sensus(de_consummatione_naturae))).
solutio(st(i, 73, 1), 2, nego(deus_non_legitur_septimo_die_aliquid_fecisse)).
solutio(st(i, 73, 1), 3, nego(post_septimum_diem_multa_sunt_facta)).

st_cite(consummatio_saeculi_erit_in_fine_mundi, 'omnia enim quae in hoc saeculo aguntur, ad divina opera pertinent. Sed consummatio saeculi erit in fine mundi, ut habetur Matth. XIII. Tempus etiam incarnationis Christi est cuiusdam completionis tempus ... Et ipse Christus moriens dixit, consummatum est', 'for all things that are done in this world belong to the Divine works. But the consummation of the world will be at the end of the world (Mt. 13:39,40). Moreover, the time of Christ''s Incarnation is a time of completion ... And Christ Himself, at the moment of His death, cried out, It is consummated (Jn. 19:30)').
st_cite(non_ergo_competit_diei_septimo, '(implicitum:) completio quae est in fine mundi vel in Christo, non competit diei septimo', '(implicitum:) a completion at the end of the world or in Christ does not belong to the seventh day').
st_cite(quicumque_complet_opus_suum_aliquid_facit, 'quicumque complet opus suum, aliquid facit', 'the completion of a work is an act in itself').
st_cite(deus_non_legitur_septimo_die_aliquid_fecisse, 'sed Deus non legitur septimo die aliquid fecisse, quinimmo ab omni opere quievisse', 'but we do not read that God acted at all on the seventh day, but rather that He rested from all His work').
st_cite(post_septimum_diem_multa_sunt_facta, 'sed post septimum diem multa sunt facta, et productio multorum individuorum; et etiam quarumdam novarum specierum ... Quotidie etiam Deus novas animas creat. Novum etiam fuit incarnationis opus', 'but many things were made after the seventh day, as the production of many individual beings, and even of certain new species ... Also, God creates daily new souls. Again, the work of the Incarnation was a new work').
st_cite(non_dicitur_completum_cui_multa_superadduntur, 'non dicitur aliquid esse completum, cui multa superadduntur, nisi forte sint illa superflua, quia perfectum dicitur cui nihil deest eorum quae debet habere', 'nothing is said to be complete to which many things are added, unless they are merely superfluous, for a thing is called perfect to which nothing is wanting that it ought to possess').
st_cite(complevit_deus_die_septimo_opus_suum, 'sed contra est quod dicitur Gen. II, complevit Deus die septimo opus suum quod fecerat', 'it is said (Gn. 2:2): On the seventh day God ended His work which He had made').
st_cite(prima_perfectio_fuit_in_prima_rerum_institutione, 'duplex est rei perfectio, prima, et secunda ... Prima autem perfectio est causa secundae, quia forma est principium operationis ... Prima autem perfectio, quae est in integritate universi, fuit in prima rerum institutione', 'the perfection of a thing is twofold, the first perfection and the second perfection ... But the first perfection is the cause of the second, because the form is the principle of operation ... and the first perfection is the completeness of the universe at its first founding').
st_cite(haec_deputatur_septimo_diei, 'et haec deputatur septimo diei', 'and this is what is ascribed to the seventh day').
st_cite(creaturam_administrando_et_ad_propriam_operationem_movendo, 'non novam creaturam condendo, sed creaturam administrando, et ad propriam operationem eam movendo, quod iam aliqualiter pertinet ad inchoationem quandam secundae perfectionis', 'not by creating new creatures, but by directing and moving His creatures to the work proper to them, and thus He made some beginning of the second perfection').
st_cite(septima_die_deus_aliquid_operatus_est, 'septima die Deus aliquid operatus est', 'God did act on the seventh day').
st_cite(nihil_postmodum_factum_est_totaliter_novum, 'nihil postmodum a Deo factum est totaliter novum, quin aliqualiter in operibus sex dierum praecesserit', 'nothing entirely new was afterwards made by God, but all things subsequently made had in a sense been made before in the work of the six days').
st_cite(quod_praecessit_non_est_totaliter_novum, '(implicitum:) quod aliqualiter in operibus sex dierum praecessit, non est totaliter novum superadditum. Unde dicitur Eccle. I, nihil sub sole novum', '(implicitum:) what had in a sense gone before in the work of the six days is not something entirely new added. Hence it is written (Eccles. 1:10), Nothing under the sun is new').

%   ================================================================
%   a.2  Utrum Deus requievit die septimo ab omni opere suo.

conclusio(st(i, 73, 2), prop(a, god, resting_on_the_seventh_day_from_all_his_work)).

ratio(st(i, 73, 2), obj(1),
      [ pater_meus_usque_modo_operatur - prop(a, god, working_until_now),
        qui_operatur_non_requievit - prop(e, working_until_now, resting_on_the_seventh_day_from_all_his_work) ],
      prop(e, god, resting_on_the_seventh_day_from_all_his_work)).
ratio(st(i, 73, 2), obj(2),
      [ requies_motui_opponitur_vel_labori - prop(a, resting_on_the_seventh_day_from_all_his_work, ceasing_from_movement_or_labor),
        deus_immobiliter_et_absque_labore_produxit - prop(e, god, ceasing_from_movement_or_labor) ],
      prop(e, god, resting_on_the_seventh_day_from_all_his_work)).
ratio(st(i, 73, 2), obj(3),
      [ non_exponitur_quod_deus_hominem_fecit_creare - prop(e, expositio_creationis_per_hominem, a_fitting_explanation),
        requies_contraponitur_eius_operationi - if(prop(e, expositio_creationis_per_hominem, a_fitting_explanation), prop(e, expositio_requiei_per_hominem, a_fitting_explanation)) ],
      prop(e, expositio_requiei_per_hominem, a_fitting_explanation)).
ratio(st(i, 73, 2), sed_contra,
      [ requievit_deus_die_septimo - prop(a, god, resting_on_the_seventh_day_from_all_his_work) ],
      prop(a, god, resting_on_the_seventh_day_from_all_his_work)).
%   Rest is taken in two ways, for cessation from work and for the
%   fulfilment of desire, and in both God rested on the seventh day.
%   First, He ceased to found new creatures, making nothing afterwards
%   that did not in some way go before in the first works.
ratio(st(i, 73, 2), respondeo(1),
      [ die_septima_cessavit_novas_creaturas_condere - prop(a, god, ceasing_from_founding_new_creatures),
        requies_pro_cessatione_ab_operibus - prop(a, ceasing_from_founding_new_creatures, resting_on_the_seventh_day_from_all_his_work) ],
      prop(a, god, resting_on_the_seventh_day_from_all_his_work)).
%   Secondly, He needed nothing He had made, but is happy in the
%   fruition of Himself; He is said to rest not in His works but from
%   them, in Himself; and though He rested in Himself from eternity, His
%   rest in Himself after the works were made belongs to the seventh day.
ratio(st(i, 73, 2), respondeo(2),
      [ rebus_conditis_ipse_non_indigebat - prop(a, god, resting_in_himself_after_his_works_were_made),
        requies_pro_impletione_desiderii - prop(a, resting_in_himself_after_his_works_were_made, resting_on_the_seventh_day_from_all_his_work) ],
      prop(a, god, resting_on_the_seventh_day_from_all_his_work)).
%   Ad 3: as God rests in Himself alone and is happy in enjoying
%   Himself, so we are made happy by the enjoyment of God alone, and so
%   He makes us rest in Himself from His works and ours.  This is a
%   fitting explanation, though not the only one: the other is prior and
%   more principal.
ratio(st(i, 73, 2), ad(3),
      [ nos_per_solam_dei_fruitionem_beati_efficimur - prop(a, expositio_requiei_per_hominem, an_explanation_founded_on_our_rest_in_the_fruition_of_god),
        est_ergo_conveniens_expositio - prop(a, an_explanation_founded_on_our_rest_in_the_fruition_of_god, a_fitting_explanation) ],
      prop(a, expositio_requiei_per_hominem, a_fitting_explanation)).

%   Ad 1: God works until now by preserving and governing the creature
%   He has made, not by founding a new one.
solutio(st(i, 73, 2), 1, distinguo(qui_operatur_non_requievit, sensus(de_opere_novam_creaturam_condendi), sensus(de_opere_conservandi_et_administrandi_creaturam_conditam))).
%   Ad 2: rest here is not opposed to labour or movement, but to the
%   production of new things and to desire tending to something else.
solutio(st(i, 73, 2), 2, distinguo(requies_motui_opponitur_vel_labori, sensus(de_requie_proprie_dicta), sensus(de_requie_quae_opponitur_productioni_novarum_rerum_et_desiderio))).
solutio(st(i, 73, 2), 3, nego(requies_contraponitur_eius_operationi)).

st_cite(pater_meus_usque_modo_operatur, 'dicitur enim Ioan. V, pater meus usque modo operatur, et ego operor', 'for it is said (Jn. 5:17), My Father worketh until now, and I work').
st_cite(qui_operatur_non_requievit, '(implicitum:) qui usque modo operatur, non requievit ab omni opere. Non ergo septima die requievit ab omni opere', '(implicitum:) who works until now has not rested from all his work. God, then, did not rest on the seventh day from all His work').
st_cite(requies_motui_opponitur_vel_labori, 'requies motui opponitur; vel labori qui interdum causatur ex motu', 'rest is opposed to movement, or to labor, which movement causes').
st_cite(deus_immobiliter_et_absque_labore_produxit, 'sed Deus immobiliter, et absque labore sua opera produxit', 'but, as God produced His work without movement and without labor').
st_cite(non_exponitur_quod_deus_hominem_fecit_creare, 'sed quod dicitur, Deus creavit vel fecit hoc vel illud, non exponitur quod Deus hominem fecit creare aut facere', 'now the words God created or made this thing or the other cannot be explained to mean that He made man create or make these things').
st_cite(requies_contraponitur_eius_operationi, 'requies contraponitur eius operationi ... Ergo nec convenienter exponi potest, ut dicatur Deus requievisse, quia fecit hominem requiescere', 'rest is set down in contradistinction to His work ... Therefore the resting of God cannot be explained as His making man to rest').
st_cite(requievit_deus_die_septimo, 'sed contra est quod dicitur Gen. II, requievit Deus die septimo ab omni opere quod patrarat', 'it is said (Gn. 2:2): God rested on the seventh day from all the work which He had done').
st_cite(die_septima_cessavit_novas_creaturas_condere, 'primo quidem, quia die septima cessavit novas creaturas condere, nihil enim postea fecit, quod non aliquo modo praecesserit in primis operibus', 'first, because He ceased from creating new creatures on that day, for ... He made nothing afterwards that had not existed previously, in some degree, in the first works').
st_cite(requies_pro_cessatione_ab_operibus, 'unde et requies dupliciter accipitur, uno modo, pro cessatione ab operibus ... Et utroque modo dicitur Deus requievisse die septima', 'hence rest is taken in two senses, in one sense meaning a cessation from work ... Now, in either sense God is said to have rested on the seventh day').
st_cite(rebus_conditis_ipse_non_indigebat, 'alio modo, secundum quod rebus conditis ipse non indigebat, sed seipso fruendo beatus est ... Et quamvis ab aeterno in seipso requieverit, tamen quod post opera condita in seipso requievit, hoc pertinet ad septimum diem', 'secondly, because He Himself had no need of the things that He had made, but was happy in the fruition of Himself ... And even though from all eternity He rested in Himself, yet the rest in Himself, which He took after He had finished His works, is that rest which belongs to the seventh day').
st_cite(requies_pro_impletione_desiderii, 'alio modo, pro impletione desiderii ... quia ipse sufficit sibi et implet desiderium suum', 'in the other, the satisfying of desire ... as He suffices for Himself and fulfils His own desire').
st_cite(nos_per_solam_dei_fruitionem_beati_efficimur, 'sicut Deus in solo se requiescit, et se fruendo beatus est; ita et nos per solam Dei fruitionem beati efficimur. Et sic etiam facit nos a suis et nostris operibus in seipso requiescere', 'even as God rests in Himself alone and is happy in the enjoyment of Himself, so our own sole happiness lies in the enjoyment of God. Thus, also, He makes us find rest in Himself, both from His works and our own').
st_cite(est_ergo_conveniens_expositio, 'est ergo conveniens expositio, ut dicatur Deus requievisse, quia nos requiescere facit. Sed non est haec sola ponenda, sed alia expositio est principalior et prior', 'it is not, then, unreasonable to say that God rested in giving rest to us. Still, this explanation must not be set down as the only one, and the other is the first and principal explanation').

%   ================================================================
%   a.3  Utrum benedictio et sanctificatio debeatur diei septimae.

conclusio(st(i, 73, 3), prop(a, dies_septimus, fittingly_blessed)).
conclusio(st(i, 73, 3), prop(a, dies_septimus, fittingly_sanctified)).

ratio(st(i, 73, 3), obj(1),
      [ tempus_dicitur_sanctum_propter_aliquod_bonum - prop(a, fittingly_sanctified, a_time_in_which_some_good_accrues_or_some_evil_is_avoided),
        deo_nihil_accrescit_aut_deperit - prop(e, dies_septimus, a_time_in_which_some_good_accrues_or_some_evil_is_avoided) ],
      prop(e, dies_septimus, fittingly_sanctified)).
ratio(st(i, 73, 3), obj(2),
      [ benedictio_a_bonitate_dicitur - prop(a, fittingly_blessed, a_day_on_which_the_divine_goodness_is_communicated),
        dies_in_quo_a_producendis_creaturis_cessavit - prop(e, dies_septimus, a_day_on_which_the_divine_goodness_is_communicated) ],
      prop(e, dies_septimus, fittingly_blessed)).
ratio(st(i, 73, 3), obj(3),
      [ in_singulis_creaturis_benedictio_commemorata_est - prop(a, dies_septimus, a_day_following_works_each_of_which_was_already_blessed),
        non_oportuit_diem_septimam_benedici - prop(e, a_day_following_works_each_of_which_was_already_blessed, fittingly_blessed) ],
      prop(e, dies_septimus, fittingly_blessed)).
ratio(st(i, 73, 3), sed_contra,
      [ benedixit_deus_diei_septimo - prop(a, dies_septimus, fittingly_blessed) ],
      prop(a, dies_septimus, fittingly_blessed)).
%   God's rest on the seventh day is twofold.  As He ceased to found new
%   works while preserving and governing what He had made, blessing
%   befits the day: blessing belongs to multiplication ("increase and
%   multiply"), and things multiply by the governing of creatures, like
%   being generated from like.
ratio(st(i, 73, 3), respondeo(1),
      [ cessavit_a_novis_operibus_ita_tamen_quod_administrat - prop(a, dies_septimus, a_day_of_the_governing_of_creatures),
        multiplicatio_fit_per_administrationem_creaturae - prop(a, a_day_of_the_governing_of_creatures, a_day_of_the_multiplication_of_things),
        benedictio_ad_multiplicationem_pertinet - prop(a, a_day_of_the_multiplication_of_things, fittingly_blessed) ],
      prop(a, dies_septimus, fittingly_blessed)).
%   As after the works He rested in Himself, sanctification befits it,
%   for the sanctification of anything lies chiefly in its resting in
%   God; so things dedicated to God are called holy.
ratio(st(i, 73, 3), respondeo(2),
      [ post_opera_requievit_in_seipso - prop(a, dies_septimus, a_day_of_gods_rest_in_himself),
        sanctificatio_attenditur_in_hoc_quod_in_deo_requiescit - prop(a, a_day_of_gods_rest_in_himself, fittingly_sanctified) ],
      prop(a, dies_septimus, fittingly_sanctified)).

%   Ad 1: the seventh day is sanctified not because anything can accrue
%   to God or be lost to Him, but because something accrues to creatures
%   by multiplication and by rest in God.
solutio(st(i, 73, 3), 1, distinguo(deo_nihil_accrescit_aut_deperit, sensus(quantum_ad_deum), sensus(quantum_ad_creaturas_per_multiplicationem_et_quietem_in_deo))).
%   Ad 2: in the first six days things were produced in their first
%   causes; afterwards they are multiplied and preserved from them, and
%   this too belongs to the divine goodness, whose perfection is most
%   shown in that God rests in it alone, and we may rest in its
%   fruition.
solutio(st(i, 73, 3), 2, distinguo(dies_in_quo_a_producendis_creaturis_cessavit, sensus(quantum_ad_productionem_rerum_in_primis_causis), sensus(quantum_ad_multiplicationem_et_conservationem_rerum))).
%   Ad 3: the good recorded on each day belongs to the first institution
%   of nature; the blessing of the seventh day, to its propagation.
solutio(st(i, 73, 3), 3, distinguo(in_singulis_creaturis_benedictio_commemorata_est, sensus(de_bono_quod_pertinet_ad_primam_naturae_institutionem), sensus(de_benedictione_quae_pertinet_ad_naturae_propagationem))).

st_cite(tempus_dicitur_sanctum_propter_aliquod_bonum, 'tempus enim aliquod consuevit dici benedictum aut sanctum, propter aliquod bonum quod in illo tempore evenit; aut propter hoc quod aliquod malum vitatur', 'for it is usual to call a time blessed or holy for that some good thing has happened in it, or some evil been avoided').
st_cite(deo_nihil_accrescit_aut_deperit, 'sed Deo nihil accrescit aut deperit, sive operetur, sive ab operando cesset', 'but whether God works or ceases from work nothing accrues to Him or is lost to Him').
st_cite(benedictio_a_bonitate_dicitur, 'benedictio a bonitate dicitur. Sed bonum est diffusivum et communicativum sui, secundum Dionysium', 'the Latin benedictio is derived from bonitas. But it is the nature of good to spread and communicate itself, as Dionysius says (Div. Nom. iv)').
st_cite(dies_in_quo_a_producendis_creaturis_cessavit, 'ergo magis debuerunt benedici dies in quibus creaturas produxit, quam ille dies in quo a producendis creaturis cessavit', 'the days, therefore, in which God produced creatures deserved a blessing rather than the day on which He ceased producing them').
st_cite(in_singulis_creaturis_benedictio_commemorata_est, 'superius in singulis creaturis quaedam benedictio commemorata est, dum in singulis operibus dictum est, vidit Deus quod esset bonum', 'over each creature a blessing was pronounced, as upon each work it was said, God saw that it was good').
st_cite(non_oportuit_diem_septimam_benedici, 'non oportuit igitur quod post omnium productionem, dies septima benediceretur', 'therefore it was not necessary that after all had been produced, the seventh day should be blessed').
st_cite(benedixit_deus_diei_septimo, 'sed contra est quod dicitur Gen. II, benedixit Deus diei septimo, et sanctificavit illum, quia in illo cessaverat ab omni opere suo', 'it is written (Gn. 2:3), God blessed the seventh day and sanctified it, because in it He had rested from all His work').
st_cite(cessavit_a_novis_operibus_ita_tamen_quod_administrat, 'primo quidem, quantum ad hoc, quod cessavit a novis operibus condendis, ita tamen quod creaturam conditam conservat et administrat', 'first, in that He ceased from producing new works, though He still preserves and provides for the creatures He has made').
st_cite(multiplicatio_fit_per_administrationem_creaturae, 'multiplicatio autem rerum fit per administrationem creaturae, secundum quam ex similibus similia generantur', 'now, this increase is effected through God''s Providence over His creatures, securing the generation of like from like').
st_cite(benedictio_ad_multiplicationem_pertinet, 'quantum ergo ad primum, competit septimae diei benedictio. Quia, sicut supra dictum est, benedictio ad multiplicationem pertinet, unde dictum est creaturis quas benedixit, crescite et multiplicamini', 'according to the first meaning, then, a blessing befits the seventh day, since, as we explained, the blessing referred to the increase by multiplication; for which reason God said to the creatures which He blessed: Increase and multiply').
st_cite(post_opera_requievit_in_seipso, 'alio modo, secundum quod post opera requievit in seipso', 'secondly, in that after all His works He rested in Himself').
st_cite(sanctificatio_attenditur_in_hoc_quod_in_deo_requiescit, 'quantum vero ad secundum, competit septimae diei sanctificatio. Maxime enim sanctificatio cuiuslibet attenditur in hoc quod in Deo requiescit, unde et res Deo dedicatae sanctae dicuntur', 'and according to the second meaning, it is right that the seventh day should have been sanctified, since the special sanctification of every creature consists in resting in God. For this reason things dedicated to God are said to be sanctified').
