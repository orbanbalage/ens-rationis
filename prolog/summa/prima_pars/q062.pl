/*  summa/prima_pars/q062.pl -- I q.62, De perfectione angelorum in esse
    gratiae et gloriae: the arguments of the nine articles.

    The angels were created blessed with the beatitude their nature can
    reach, not with the last, which is the end of nature (a.1).  They
    needed grace to turn to God as the object of beatitude (a.2), and
    were created in sanctifying grace, the more probable opinion (a.3).
    The blessed angel merited its beatitude by grace had before it (a.4),
    and was blessed at once after one act of charity (a.5).  The angels
    received grace and glory according to the degree of their natural
    gifts (a.6).  Natural knowledge and love remain in the blessed
    angels (a.7); they cannot sin (a.8), nor advance in beatitude (a.9).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angeli fuerint creati beati.

conclusio(st(i, 62, 1), prop(e, angel, created_in_the_last_beatitude)).
conclusio(st(i, 62, 1), prop(a, angel, created_blessed_with_the_beatitude_its_nature_can_reach)).

ratio(st(i, 62, 1), obj(1),
      [ in_qua_creati_sunt_beatitudine - prop(a, angel, created_in_the_last_beatitude) ],
      prop(a, angel, created_in_the_last_beatitude)).
ratio(st(i, 62, 1), obj(2),
      [ nec_angelicam_informem - prop(a, angel, created_formed_and_perfect_from_the_beginning),
        formatio_per_beatitudinem - prop(a, created_formed_and_perfect_from_the_beginning, created_in_the_last_beatitude) ],
      prop(a, angel, created_in_the_last_beatitude)).
ratio(st(i, 62, 1), obj(3),
      [ statim_cognoverunt_verbum - prop(a, angel, knowing_the_word_and_things_in_the_word_from_the_beginning),
        beati_per_hoc_quod_verbum_vident - prop(a, knowing_the_word_and_things_in_the_word_from_the_beginning, created_in_the_last_beatitude) ],
      prop(a, angel, created_in_the_last_beatitude)).
ratio(st(i, 62, 1), sed_contra,
      [ de_ratione_beatitudinis_stabilitas - prop(a, created_in_the_last_beatitude, confirmed_in_good_from_its_creation),
        casus_quorundam_ostendit - prop(e, angel, confirmed_in_good_from_its_creation) ],
      prop(e, angel, created_in_the_last_beatitude)).
%   The last beatitude, which exceeds nature, is not something of nature
%   but its end, and so was not had at once from the beginning.
ratio(st(i, 62, 1), respondeo,
      [ beatitudo_naturae_finis - prop(a, angel, having_the_last_beatitude_as_the_end_of_its_nature_not_as_something_of_it),
        non_statim_debuerunt_habere - prop(e, having_the_last_beatitude_as_the_end_of_its_nature_not_as_something_of_it, created_in_the_last_beatitude) ],
      prop(e, angel, created_in_the_last_beatitude)).
%   The first beatitude, which the angel could reach by its nature, it
%   had at once, not by any discursive movement, by the dignity of its
%   nature.
ratio(st(i, 62, 1), respondeo(2),
      [ statim_ei_adest - prop(a, angel, having_its_natural_perfection_at_once_by_the_dignity_of_its_nature),
        quantum_ad_primam_beatitudinem - prop(a, having_its_natural_perfection_at_once_by_the_dignity_of_its_nature, created_blessed_with_the_beatitude_its_nature_can_reach) ],
      prop(a, angel, created_blessed_with_the_beatitude_its_nature_can_reach)).

%   Ad 1: beatitude is taken there for the natural perfection the angel
%   had in the state of innocence.
solutio(st(i, 62, 1), 1, distinguo(in_qua_creati_sunt_beatitudine, sensus(pro_perfectione_naturali_in_statu_innocentiae), sensus(pro_ultima_beatitudine))).
%   Ad 2: as the corporeal creature had not at once the perfection it was
%   to reach by operation, so the angel had at once the perfection of its
%   nature, not that to which it was to come by its operation; so the
%   minor is distinguished.
solutio(st(i, 62, 1), 2, distinguo(nec_angelicam_informem, sensus(de_perfectione_naturae), sensus(de_perfectione_ad_quam_per_operationem_pervenire_debebat))).
%   Ad 3: the angel knows the Word naturally, by its likeness shining in
%   its nature, and by glory, through its essence; the first it had from
%   the beginning, not the second.
solutio(st(i, 62, 1), 3, distinguo(statim_cognoverunt_verbum, sensus(cognitione_naturali_per_similitudinem_verbi), sensus(cognitione_gloriae_per_essentiam_verbi))).

st_cite(in_qua_creati_sunt_beatitudine, 'dicitur enim in libro de ecclesiasticis dogmatibus, quod Angeli qui in illa in qua creati sunt beatitudine perseverant, non natura possident bonum quod habent; sunt ergo Angeli creati in beatitudine', 'for it is stated (De Eccl. Dogmat. xxix) that the angels who continue in the beatitude wherein they were created, do not of their nature possess the excellence they have; therefore the angels were created in beatitude').
st_cite(nec_angelicam_informem, 'natura angelica est nobilior quam creatura corporalis; sed creatura corporalis statim in principio suae creationis fuit creata formata et perfecta; ... ergo nec naturam angelicam creavit Deus informem et imperfectam', 'the angelic nature is nobler than the corporeal creature; but the corporeal creature straightway from its creation was made perfect and complete; ... therefore neither did God create the angelic nature imperfect and incomplete').
st_cite(formatio_per_beatitudinem, 'sed eius formatio et perfectio est per beatitudinem, secundum quod fruitur Deo; ergo fuit creata beata', 'but its formation and perfection are derived from its beatitude, whereby it enjoys God; therefore it was created in beatitude').
st_cite(statim_cognoverunt_verbum, 'secundum Augustinum, super Gen. ad Litt., ea quae leguntur facta in operibus sex dierum, simul facta fuerunt; ... sed in illis sex diebus, secundum eius expositionem, mane fuit cognitio angelica secundum quam cognoverunt verbum et res in verbo; ergo statim a principio creationis cognoverunt verbum et res in verbo', 'according to Augustine (Gen. ad lit. iv), the things which we read of as being made in the works of the six days, were made together at one time; ... but, according to his exposition, the angelic knowledge was the morning of those six days, according to which they knew the Word and things in the Word; therefore straightway from their creation they knew the Word, and things in the Word').
st_cite(beati_per_hoc_quod_verbum_vident, 'sed Angeli beati sunt per hoc quod verbum vident; ergo statim a principio suae creationis Angeli fuerunt beati', 'but the bliss of the angels comes of seeing the Word; consequently the angels were in beatitude straightway from the very beginning of their creation').
st_cite(de_ratione_beatitudinis_stabilitas, 'de ratione beatitudinis est stabilitas sive confirmatio in bono', 'to be established or confirmed in good is of the nature of beatitude').
st_cite(casus_quorundam_ostendit, 'sed Angeli non statim ut creati sunt, fuerunt confirmati in bono, quod casus quorundam ostendit; non ergo Angeli in sua creatione fuerunt beati', 'but the angels were not confirmed in good as soon as they were created; the fall of some of them shows this; therefore the angels were not in beatitude from their creation').
st_cite(beatitudo_naturae_finis, 'sed ultimam beatitudinem, quae facultatem naturae excedit, Angeli non statim in principio suae creationis habuerunt, quia haec beatitudo non est aliquid naturae, sed naturae finis', 'but the angels did not have from the beginning of their creation that ultimate beatitude which is beyond the power of nature; because such beatitude is no part of their nature, but its end').
st_cite(non_statim_debuerunt_habere, 'et ideo non statim eam a principio debuerunt habere', 'and consequently they ought not to have it immediately from the beginning').
st_cite(statim_ei_adest, 'quia perfectionem huiusmodi Angelus non acquirit per aliquem motum discursivum, sicut homo, sed statim ei adest propter suae naturae dignitatem, ut supra dictum est', 'because an angel does not acquire such beatitude by any progressive action, as man does, but, as was observed above, is straightway in possession thereof, owing to his natural dignity').
st_cite(quantum_ad_primam_beatitudinem, 'sic igitur dicendum est quod, quantum ad primam beatitudinem, quam Angelus assequi virtute suae naturae potuit, fuit creatus beatus', 'accordingly it must be said that, as regards this first beatitude, which the angel could procure by his natural power, he was created already blessed').

%   ================================================================
%   a.2  Utrum Angelus indiguerit gratia ad hoc quod converteretur in
%        Deum.

conclusio(st(i, 62, 2), prop(a, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude)).

ratio(st(i, 62, 2), obj(1),
      [ ad_naturalia_non_indigemus_gratia - prop(e, turning_to_god_naturally, needing_grace_to_turn_to_god_as_the_object_of_beatitude),
        naturaliter_convertitur_in_deum - prop(a, angel, turning_to_god_naturally) ],
      prop(e, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude)).
ratio(st(i, 62, 2), obj(2),
      [ auxilio_ad_difficilia - prop(a, needing_grace_to_turn_to_god_as_the_object_of_beatitude, finding_it_difficult_to_turn_to_god),
        non_difficile_angelo - prop(e, angel, finding_it_difficult_to_turn_to_god) ],
      prop(e, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude)).
ratio(st(i, 62, 2), obj(3),
      [ converti_est_se_praeparare - if(prop(a, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude), prop(a, angel, needing_habitual_grace_to_prepare_itself_for_grace)),
        sic_abire_in_infinitum - prop(e, angel, needing_habitual_grace_to_prepare_itself_for_grace) ],
      prop(o, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude)).
ratio(st(i, 62, 2), sed_contra,
      [ per_conversionem_ad_beatitudinem - prop(a, angel, reaching_beatitude_by_turning_to_god),
        gratia_dei_vita_aeterna - prop(a, reaching_beatitude_by_turning_to_god, needing_grace_to_turn_to_god_as_the_object_of_beatitude) ],
      prop(a, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude)).
%   The will cannot be borne to what is above nature unless helped by a
%   supernatural principle; to see God by essence is above the nature of
%   every created intellect; so no rational creature can have a movement
%   of will ordered to it unless moved by a supernatural agent, grace.
ratio(st(i, 62, 2), respondeo,
      [ videre_deum_supra_naturam - prop(a, angel, a_creature_whose_last_beatitude_is_above_its_nature),
        nisi_mota_a_supernaturali_agente - prop(a, a_creature_whose_last_beatitude_is_above_its_nature, needing_grace_to_turn_to_god_as_the_object_of_beatitude) ],
      prop(a, angel, needing_grace_to_turn_to_god_as_the_object_of_beatitude)).
%   Ad 3: for the conversion that merits beatitude habitual grace is
%   required; for the preparation for grace, only God's operation.
ratio(st(i, 62, 2), ad(3),
      [ ad_meritum_requiritur_habitualis_gratia - prop(a, angel, needing_habitual_grace_for_the_conversion_that_merits_beatitude) ],
      prop(a, angel, needing_habitual_grace_for_the_conversion_that_merits_beatitude)).

%   Ad 1: the angel naturally loves God as the principle of natural
%   being; here the conversion is to God as beatifying by the vision of
%   His essence.
solutio(st(i, 62, 2), 1, distinguo(naturaliter_convertitur_in_deum, sensus(inquantum_deus_est_principium_naturalis_esse), sensus(inquantum_deus_est_beatificans_per_suae_essentiae_visionem))).
%   Ad 2: it is difficult for the angel only because it is supernatural,
%   not by any impediment.
solutio(st(i, 62, 2), 2, distinguo(non_difficile_angelo, sensus(ex_aliquo_impedimento_potentiae_adiuncto), sensus(propter_hoc_quod_est_supernaturale))).
%   Ad 3: the conversion by which one prepares for grace needs no
%   habitual grace, so there is no infinite regress.
solutio(st(i, 62, 2), 3, distinguo(converti_est_se_praeparare, sensus(de_conversione_qua_quis_se_praeparat_ad_gratiam), sensus(de_conversione_quae_est_meritum_vel_fruitio))).

st_cite(ad_naturalia_non_indigemus_gratia, 'ad ea enim quae naturaliter possumus, gratia non indigemus', 'for, we have no need of grace for what we can accomplish naturally').
st_cite(naturaliter_convertitur_in_deum, 'sed naturaliter Angelus convertitur in Deum, quia naturaliter Deum diligit, ut ex supra dictis patet; ergo Angelus non indiguit gratia ad hoc quod converteretur in Deum', 'but the angel naturally turns to God: because he loves God naturally, as is clear from what has been said; therefore an angel did not need grace in order to turn to God').
st_cite(auxilio_ad_difficilia, 'ad ea tantum videmur indigere auxilio, quae sunt difficilia', 'seemingly we need help only for difficult tasks').
st_cite(non_difficile_angelo, 'sed converti ad Deum non erat difficile Angelo; cum nihil esset in eo quod huic conversioni repugnaret; ergo Angelus non indiguit auxilio gratiae ad hoc quod converteretur in Deum', 'now it was not a difficult task for the angel to turn to God; because there was no obstacle in him to such turning; therefore the angel had no need of grace in order to turn to God').
st_cite(converti_est_se_praeparare, 'converti ad Deum est se ad gratiam praeparare, unde Zach. I, dicitur, convertimini ad me, et ego convertar ad vos', 'to turn oneself to God is to dispose oneself for grace; hence it is said (Zach. 1:3): Turn ye to Me, and I will turn to you').
st_cite(sic_abire_in_infinitum, 'sed nos non indigemus gratia ad hoc quod nos ad gratiam praeparemus, quia sic esset abire in infinitum; ergo non indiguit gratia Angelus ad hoc quod converteretur in Deum', 'but we do not stand in need of grace to prepare us for grace: for thus we should go on to infinity; therefore the angel did not need grace to turn to God').
st_cite(per_conversionem_ad_beatitudinem, 'per conversionem ad Deum Angelus pervenit ad beatitudinem', 'it was by turning to God that the angel reached to beatitude').
st_cite(gratia_dei_vita_aeterna, 'si igitur non indiguisset gratia ad hoc quod converteretur in Deum, sequeretur quod non indigeret gratia ad habendam vitam aeternam; quod est contra illud apostoli, Rom. VI, gratia Dei vita aeterna', 'if, then, he had needed no grace in order to turn to God, it would follow that he did not require grace in order to possess everlasting life; but this is contrary to the saying of the Apostle (Rom. 6:23): The grace of God is life everlasting').
st_cite(videre_deum_supra_naturam, 'ostensum est autem supra, cum de Dei cognitione ageretur, quod videre Deum per essentiam, in quo ultima beatitudo rationalis creaturae consistit, est supra naturam cuiuslibet intellectus creati', 'now it has been shown above, when we were treating of God\'s knowledge, that to see God in His essence, wherein the ultimate beatitude of the rational creature consists, is beyond the nature of every created intellect').
st_cite(nisi_mota_a_supernaturali_agente, 'unde nulla creatura rationalis potest habere motum voluntatis ordinatum ad illam beatitudinem, nisi mota a supernaturali agente; et hoc dicimus auxilium gratiae', 'consequently no rational creature can have the movement of the will directed towards such beatitude, except it be moved thereto by a supernatural agent; this is what we call the help of grace').
st_cite(ad_meritum_requiritur_habitualis_gratia, 'alia conversio est, quae est meritum beatitudinis; et ad hanc requiritur habitualis gratia, quae est merendi principium; tertia conversio est, per quam aliquis praeparat se ad gratiam habendam; et ad hanc non exigitur aliqua habitualis gratia, sed operatio Dei ad se animam convertentis', 'another conversion is that which merits beatitude; and for this there is required habitual grace, which is the principle of merit; the third conversion is that whereby a man disposes himself so that he may have grace; for this no habitual grace is required; but the operation of God, Who draws the soul towards Himself').

%   ================================================================
%   a.3  Utrum Angeli sint creati in gratia.

%   St Thomas holds this as the more probable opinion, more consonant
%   with the sayings of the saints.
conclusio(st(i, 62, 3), prop(a, angel, created_in_sanctifying_grace)).

ratio(st(i, 62, 3), obj(1),
      [ primo_informiter_creata - prop(a, angel, created_formless_and_afterwards_formed),
        formatio_per_gratiam - prop(e, created_formless_and_afterwards_formed, created_in_sanctifying_grace) ],
      prop(e, angel, created_in_sanctifying_grace)).
ratio(st(i, 62, 3), obj(2),
      [ gratia_inclinat_in_deum - if(prop(a, angel, created_in_sanctifying_grace), prop(e, daemones, turned_away_from_god)),
        daemones_aversi - prop(a, daemones, turned_away_from_god) ],
      prop(o, angel, created_in_sanctifying_grace)).
ratio(st(i, 62, 3), obj(3),
      [ supra(st(i, 62, 1)) - prop(e, angel, created_in_the_last_beatitude),
        gratia_medium_inter_naturam_et_gloriam - if(prop(e, angel, created_in_the_last_beatitude), prop(e, angel, created_in_sanctifying_grace)) ],
      prop(e, angel, created_in_sanctifying_grace)).
ratio(st(i, 62, 3), sed_contra,
      [ simul_condens_naturam_et_largiens_gratiam - prop(a, angel, created_in_sanctifying_grace) ],
      prop(a, angel, created_in_sanctifying_grace)).
%   What is produced in time by providence was produced in the first
%   creation in its seminal reasons; sanctifying grace is to beatitude as
%   a seminal reason to its natural effect; so the angels were created in
%   grace from the beginning.
ratio(st(i, 62, 3), respondeo,
      [ gratia_semen_dei - prop(a, angel, ordered_to_a_beatitude_whose_seed_is_grace),
        seminales_rationes_in_prima_conditione - prop(a, ordered_to_a_beatitude_whose_seed_is_grace, created_in_sanctifying_grace) ],
      prop(a, angel, created_in_sanctifying_grace)).
%   Ad 2: every form inclines its subject according to its nature; the
%   intellectual nature is borne freely, so one having grace can fail to
%   use it, and sin.
ratio(st(i, 62, 3), ad(2),
      [ inclinatio_gratiae_non_imponit_necessitatem - prop(a, angel, able_while_having_grace_not_to_use_it_and_to_sin) ],
      prop(a, angel, able_while_having_grace_not_to_use_it_and_to_sin)).
%   Ad 3: glory is the end of nature's operation helped by grace, and so
%   not given with nature in time; grace is the principle of good
%   operation, and so fittingly given at once with nature.
ratio(st(i, 62, 3), ad(3),
      [ gratia_principium_bene_operandi - prop(a, angel, receiving_grace_with_its_nature_as_the_principle_of_good_operation) ],
      prop(a, angel, receiving_grace_with_its_nature_as_the_principle_of_good_operation)).

%   Ad 1: the formlessness preceded in time the formation of glory, but
%   the formation of grace only in the order of nature.
solutio(st(i, 62, 3), 1, distinguo(primo_informiter_creata, sensus(per_comparationem_ad_formationem_gloriae), sensus(per_comparationem_ad_formationem_gratiae))).
solutio(st(i, 62, 3), 2, nego(gratia_inclinat_in_deum)).
solutio(st(i, 62, 3), 3, nego(gratia_medium_inter_naturam_et_gloriam)).

st_cite(primo_informiter_creata, 'dicit enim Augustinus, II super Gen. ad Litt., quod angelica natura primo erat informiter creata, et caelum dicta, postmodum vero formata est, et lux appellata', 'for Augustine says (Gen. ad lit. ii) that the angelic nature was first made without form, and was called heaven: but afterwards it received its form, and was then called light').
st_cite(formatio_per_gratiam, 'sed haec formatio est per gratiam; ergo non sunt creati in gratia', 'but such formation comes from grace; therefore they were not created in grace').
st_cite(gratia_inclinat_in_deum, 'gratia inclinat creaturam rationalem in Deum; si igitur Angelus in gratia creatus fuisset nullus Angelus fuisset a Deo aversus', 'grace turns the rational creature towards God; if, therefore, the angel had been created in grace, no angel would ever have turned away from God').
st_cite(daemones_aversi, '(implicitum:) Daemones a Deo aversi sunt', '(implicit:) the demons turned away from God').
st_cite(gratia_medium_inter_naturam_et_gloriam, 'gratia medium est inter naturam et gloriam; sed Angeli non fuerunt beati in sua creatione; ergo videtur quod nec etiam creati sint in gratia, sed primo in natura tantum; postea autem adepti sunt gratiam; et ultimo facti sunt beati', 'grace comes midway between nature and glory; but the angels were not beatified in their creation; therefore it seems that they were not created in grace; but that they were first created in nature only, then received grace, and that last of all they were beatified').
st_cite(simul_condens_naturam_et_largiens_gratiam, 'Augustinus dicit, XII de Civ. Dei, bonam voluntatem quis fecit in Angelis, nisi ille qui eos cum sua voluntate, idest cum amore casto quo illi adhaerent, creavit, simul in eis condens naturam et largiens gratiam?', 'Augustine says (De Civ. Dei xii), Who wrought the good will of the angels? Who, save Him Who created them with His will, that is, with the pure love wherewith they cling to Him; at the same time building up their nature and bestowing grace on them?').
st_cite(gratia_semen_dei, 'manifestum est autem quod gratia gratum faciens hoc modo comparatur ad beatitudinem, sicut ratio seminalis in natura ad effectum naturalem, unde I Ioan. III, gratia semen Dei nominatur', 'now it is clear that sanctifying grace bears the same relation to beatitude as the seedlike form in nature does to the natural effect; hence (1 Jn. 3:9) grace is called the seed of God').
st_cite(seminales_rationes_in_prima_conditione, 'omnia quae processu temporis per opus divinae providentiae, creatura sub Deo operante, sunt producta, in prima rerum conditione producta sunt secundum quasdam seminales rationes; ... sicut igitur ... statim in prima creatione corporalis creaturae inditae sunt ei seminales rationes omnium naturalium effectuum, ita statim a principio sunt Angeli creati in gratia', 'all things which, in the process of time, being created by the work of Divine Providence, the creature operating under God\'s guidance, were produced in the first fashioning of things according to seed-like forms; ... as, then, ... the seedlike forms of all natural effects were implanted in the creature when corporeally created, so straightway from the beginning the angels were created in grace').
st_cite(inclinatio_gratiae_non_imponit_necessitatem, 'omnis forma inclinat suum subiectum secundum modum naturae eius; modus autem naturalis intellectualis naturae est, ut libere feratur in ea quae vult; et ideo inclinatio gratiae non imponit necessitatem, sed habens gratiam potest ea non uti, et peccare', 'every form inclines the subject after the mode of the subject\'s nature; now it is the mode of an intellectual nature to be inclined freely towards the objects it desires; consequently the movement of grace does not impose necessity; but he who has grace can fail to make use of it, and can sin').
st_cite(gratia_principium_bene_operandi, 'gloria ... est finis operationis ipsius naturae per gratiam adiutae; gratia autem non se habet ut finis operationis, quia non est ex operibus; sed ut principium bene operandi; et ideo statim cum natura gratiam dare conveniens fuit', 'glory ... is the end of the operation of nature helped by grace; but grace stands not as the end of operation, because it is not of works, but as the principle of right operation; therefore it was fitting for grace to be given straightway with nature').

%   ================================================================
%   a.4  Utrum Angelus beatus suam beatitudinem meruerit.

conclusio(st(i, 62, 4), prop(a, angelus_beatus, having_merited_its_beatitude)).
conclusio(st(i, 62, 4), prop(a, angelus_beatus, having_grace_before_it_was_blessed)).

ratio(st(i, 62, 4), obj(1),
      [ meritum_ex_difficultate - prop(a, having_merited_its_beatitude, having_difficulty_in_acting_well),
        nullam_difficultatem_angelus - prop(e, angelus_beatus, having_difficulty_in_acting_well) ],
      prop(e, angelus_beatus, having_merited_its_beatitude)).
ratio(st(i, 62, 4), obj(2),
      [ naturalibus_non_meremur - prop(e, turning_to_god_naturally, having_merited_its_beatitude),
        naturale_angelo_converti - prop(a, angelus_beatus, turning_to_god_naturally) ],
      prop(e, angelus_beatus, having_merited_its_beatitude)).
ratio(st(i, 62, 4), obj(3),
      [ aut_ante_aut_post - if(prop(a, angelus_beatus, having_merited_its_beatitude), prop(a, angelus_beatus, having_grace_before_it_was_blessed)),
        ante_non_habuit_gratiam - prop(e, angelus_beatus, having_grace_before_it_was_blessed) ],
      prop(e, angelus_beatus, having_merited_its_beatitude)).
ratio(st(i, 62, 4), sed_contra,
      [ mensura_angeli_mensura_hominis - if(prop(a, homines, reaching_beatitude_only_by_merit), prop(a, angelus_beatus, having_merited_its_beatitude)),
        homo_nonnisi_per_meritum - prop(a, homines, reaching_beatitude_only_by_merit) ],
      prop(a, angelus_beatus, having_merited_its_beatitude)).
%   The last beatitude exceeds the angelic and human nature; an operation
%   leading to an end that exceeds the agent's power is meritorious of it.
ratio(st(i, 62, 4), respondeo,
      [ beatitudo_ultima_excedit_naturam_angelicam - prop(a, angelus_beatus, reaching_by_its_operation_an_end_exceeding_its_power),
        operatio_meritoria_finis - prop(a, reaching_by_its_operation_an_end_exceeding_its_power, having_merited_its_beatitude) ],
      prop(a, angelus_beatus, having_merited_its_beatitude)).
%   Merit cannot be after beatitude, nor merit and fruition in one act;
%   so it is better said that the angel had grace before it was blessed,
%   by which it merited beatitude.
ratio(st(i, 62, 4), respondeo(2),
      [ melius_gratiam_habuit_antequam_beatus - prop(a, angelus_beatus, having_grace_before_it_was_blessed) ],
      prop(a, angelus_beatus, having_grace_before_it_was_blessed)).

%   Ad 1: the difficulty of acting well is in the angels not from any
%   contrariety or impediment, but because the good work is above nature.
solutio(st(i, 62, 4), 1, distinguo(nullam_difficultatem_angelus, sensus(ex_aliqua_contrarietate_vel_impedimento), sensus(ex_hoc_quod_opus_est_supra_virtutem_naturae))).
%   Ad 2: the angel merited beatitude not by natural conversion, but by
%   the conversion of charity, which is through grace.
solutio(st(i, 62, 4), 2, distinguo(naturale_angelo_converti, sensus(de_conversione_naturali), sensus(de_conversione_caritatis_quae_est_per_gratiam))).
%   Ad 3 ("patet ex dictis"): the angel had grace before it was blessed.
solutio(st(i, 62, 4), 3, nego(ante_non_habuit_gratiam)).

st_cite(meritum_ex_difficultate, 'meritum enim est ex difficultate actus meritorii', 'for merit arises from the difficulty of the meritorious act').
st_cite(nullam_difficultatem_angelus, 'sed nullam difficultatem Angelus habuit ad bene operandum; ergo bona operatio non fuit ei meritoria', 'but the angel experienced no difficulty in acting rightly; therefore righteous action was not meritorious for him').
st_cite(naturalibus_non_meremur, 'naturalibus non meremur; ... ergo per hoc non meruit beatitudinem', 'we do not merit by merely natural operations; ... therefore he did not thereby merit beatitude').
st_cite(naturale_angelo_converti, 'sed naturale fuit Angelo quod converteretur ad Deum', 'but it was quite natural for the angel to turn to God').
st_cite(aut_ante_aut_post, 'si Angelus beatus beatitudinem suam meruit, aut ergo antequam eam haberet, aut post; ... nec etiam post, quia sic etiam modo mereretur, quod videtur esse falsum', 'if a beatified angel merited his beatitude, he did so either before he had it, or else afterwards; ... nor could it be afterwards, because thus he would be meriting now also; which is clearly false').
st_cite(ante_non_habuit_gratiam, 'sed non ante, quia, ut multis videtur, ante non habuit gratiam, sine qua nullum est meritum', 'but it was not before; because, in the opinion of many, he had no grace before whereby to merit it').
st_cite(mensura_angeli_mensura_hominis, 'Apoc. XXI, dicitur quod mensura Angeli, in illa caelesti Ierusalem, est mensura hominis; ... ergo neque Angelus', 'it is stated (Apoc. 21:17) that the measure of the angel in the heavenly Jerusalem is the measure of a man; ... therefore neither can the angel').
st_cite(homo_nonnisi_per_meritum, 'sed homo ad beatitudinem pertingere non potest nisi per meritum', 'but man can only reach beatitude by merit').
st_cite(beatitudo_ultima_excedit_naturam_angelicam, 'beatitudo autem ultima excedit et naturam angelicam et humanam, ut ex dictis patet', 'but ultimate beatitude exceeds both the angelic and the human nature, as is evident from what has been said').
st_cite(operatio_meritoria_finis, 'quaelibet autem res ad ultimum finem per suam operationem pertingit; quae quidem operatio in finem ducens ... vel est meritoria finis, quando finis excedit virtutem operantis propter finem; ... unde relinquitur quod tam homo quam Angelus suam beatitudinem meruerit', 'now everything attains its last end by its operation; such operation leading to the end ... is meritorious of the end, when the end is beyond the capability of the agent striving to attain it; ... it remains, then, that both man and angel merited their beatitude').
st_cite(melius_gratiam_habuit_antequam_beatus, 'unde non videtur esse possibile quod simul fruatur, et suam fruitionem mereatur; et ideo melius dicendum est quod gratiam habuit Angelus antequam esset beatus, per quam beatitudinem meruit', 'hence it does not appear possible for anyone to enjoy beatitude and to merit it at the same time; consequently it is better to say that the angel had grace before being admitted to beatitude, and that by such grace he merited beatitude').

%   ================================================================
%   a.5  Utrum Angelus statim post unum actum meritorium beatitudinem
%        habuerit.

conclusio(st(i, 62, 5), prop(a, angelus_beatus, blessed_at_once_after_one_act_of_charity)).

ratio(st(i, 62, 5), obj(1),
      [ homo_non_praemiatur_statim - prop(e, homines, rewarded_at_once_after_one_act),
        difficilius_homini_bene_operari - if(prop(e, homines, rewarded_at_once_after_one_act), prop(e, angelus_beatus, blessed_at_once_after_one_act_of_charity)) ],
      prop(e, angelus_beatus, blessed_at_once_after_one_act_of_charity)).
ratio(st(i, 62, 5), obj(2),
      [ actum_in_primo_instanti - if(prop(a, angelus_beatus, blessed_at_once_after_one_act_of_charity), prop(a, angelus_beatus, blessed_in_the_first_instant_of_its_creation)),
        non_beatus_in_primo_instanti - prop(e, angelus_beatus, blessed_in_the_first_instant_of_its_creation) ],
      prop(e, angelus_beatus, blessed_at_once_after_one_act_of_charity)).
ratio(st(i, 62, 5), obj(3),
      [ status_multum_distat - prop(a, angelus_beatus, reaching_beatitude_from_a_state_far_distant_from_it),
        inter_multum_distantia_multa_media - prop(a, reaching_beatitude_from_a_state_far_distant_from_it, reaching_beatitude_through_many_meritorious_acts),
        per_multa_media_non_statim - prop(e, reaching_beatitude_through_many_meritorious_acts, blessed_at_once_after_one_act_of_charity) ],
      prop(e, angelus_beatus, blessed_at_once_after_one_act_of_charity)).
ratio(st(i, 62, 5), sed_contra,
      [ pari_ratione_et_angelus - if(prop(a, anima_separata_habens_meritum, reaching_beatitude_at_once_without_impediment), prop(a, angelus_beatus, blessed_at_once_after_one_act_of_charity)),
        anima_separata_statim_beatitudinem - prop(a, anima_separata_habens_meritum, reaching_beatitude_at_once_without_impediment) ],
      prop(a, angelus_beatus, blessed_at_once_after_one_act_of_charity)).
%   Grace perfects nature according to its mode; it is proper to the
%   angelic nature to have its perfection at once, not by discursion; and
%   beatitude can be merited by one act informed by charity.
ratio(st(i, 62, 5), respondeo,
      [ gratia_perficit_naturam_secundum_modum - prop(a, angelus_beatus, perfected_by_grace_in_a_nature_that_has_its_perfection_at_once),
        statim_post_meritum_beatitudo - prop(a, perfected_by_grace_in_a_nature_that_has_its_perfection_at_once, blessed_at_once_after_one_act_of_charity) ],
      prop(a, angelus_beatus, blessed_at_once_after_one_act_of_charity)).
%   Ad 1: man is not by nature apt to attain his last perfection at once,
%   as the angel is; so a longer way is given him.
ratio(st(i, 62, 5), ad(1),
      [ homini_longior_via - prop(a, angelus_beatus, apt_by_nature_to_attain_its_last_perfection_at_once) ],
      prop(a, angelus_beatus, apt_by_nature_to_attain_its_last_perfection_at_once)).
%   Ad 2: the meritorious act and the act of beatitude, fruition, could
%   not be at once, being of imperfect and of consummate grace; so the
%   angel merited in one instant and was blessed in another.
ratio(st(i, 62, 5), ad(2),
      [ diversa_instantia - prop(a, angelus_beatus, meriting_in_one_instant_and_blessed_in_another) ],
      prop(a, angelus_beatus, meriting_in_one_instant_and_blessed_in_another)).

solutio(st(i, 62, 5), 1, nego(difficilius_homini_bene_operari)).
solutio(st(i, 62, 5), 2, nego(actum_in_primo_instanti)).
%   Ad 3: it is of the angel's nature to attain at once the perfection to
%   which it is ordered; so one meritorious act suffices, which can be
%   called a mean.
solutio(st(i, 62, 5), 3, distinguo(inter_multum_distantia_multa_media, sensus(in_natura_quae_non_statim_perfectionem_consequitur), sensus(in_natura_angelica_quae_statim_perfectionem_consequitur))).

st_cite(homo_non_praemiatur_statim, 'sed homo non praemiatur statim post unum actum', 'but man is not rewarded after the first act').
st_cite(difficilius_homini_bene_operari, 'difficilius enim est homini bene operari quam Angelo; ... ergo neque Angelus', 'for it is more difficult for a man to do well than for an angel; ... therefore neither was the angel').
st_cite(actum_in_primo_instanti, 'Angelus statim in principio suae creationis, et in instanti, actum aliquem habere potuit; ... si ergo Angelus per unum motum suae voluntatis beatitudinem meruit, in primo instanti suae creationis meruit beatitudinem; si ergo eorum beatitudo non retardatur, statim in primo instanti fuerunt beati', 'an angel could act at once, and in an instant, at the very outset of his creation; ... therefore, if the angel merited beatitude by one movement of his will, he merited it in the first instant of his creation; so, if their beatitude was not retarded, then the angels were in beatitude in the first instant').
st_cite(non_beatus_in_primo_instanti, '(implicitum:) Angelus non fuit beatus in primo instanti suae creationis', '(implicit:) the angel was not in beatitude in the first instant of his creation').
st_cite(status_multum_distat, 'sed status beatitudinis Angelorum multum distat a statu naturae eorum, medium autem inter utrumque est meritum', 'but the beatific state of the angels is very far remote from their natural state: while merit comes midway between them').
st_cite(inter_multum_distantia_multa_media, 'inter multum distantia oportet esse multa media', 'there must be many intervening steps between things which are far apart').
st_cite(per_multa_media_non_statim, 'oportuit igitur quod per multa media Angelus ad beatitudinem perveniret', 'therefore the angel would have to pass through many stages of merit in order to reach beatitude').
st_cite(pari_ratione_et_angelus, 'anima hominis et Angelus similiter ad beatitudinem ordinantur, unde sanctis promittitur aequalitas Angelorum Luc. XX; ... ergo pari ratione et Angelus; sed statim in primo actu caritatis habuit meritum beatitudinis; ergo, cum in eo non esset aliquod impedimentum, statim ad beatitudinem pervenit per solum unum actum meritorium', 'man\'s soul and an angel are ordained alike for beatitude: consequently equality with angels is promised to the saints (Lk. 20:36); ... therefore, by a like reason, an angel; now an angel instantly, in his first act of charity, had the merit of beatitude; therefore, since there was no obstacle within him, he passed at once into beatitude by only one meritorious act').
st_cite(anima_separata_statim_beatitudinem, 'sed anima a corpore separata, si habeat meritum beatitudinis, statim beatitudinem consequitur, nisi aliud sit impedimentum', 'now the soul separated from the body, if it has merit deserving beatitude, enters at once into beatitude, unless there be some obstacle').
st_cite(gratia_perficit_naturam_secundum_modum, 'gratia perficit naturam secundum modum naturae, sicut et omnis perfectio recipitur in perfectibili secundum modum eius; est autem hoc proprium naturae angelicae, quod naturalem perfectionem non per discursum acquirat, sed statim per naturam habeat', 'grace perfects nature according to the manner of the nature; as every perfection is received in the subject capable of perfection, according to its mode; now it is proper to the angelic nature to receive its natural perfection not by passing from one stage to another; but to have it at once naturally').
st_cite(statim_post_meritum_beatitudo, 'et ita statim post meritum in Angelo fuit beatitudo consecuta; meritum autem beatitudinis ... per unicum actum esse potest, quia quolibet actu caritate informato homo beatitudinem meretur; unde relinquitur quod statim post unum actum caritate informatum, Angelus beatus fuit', 'and so in the angel, beatitude followed instantly upon merit; but the merit of beatitude ... can arise from just one act; because man merits beatitude by every act informed by charity; hence it remains that an angel was beatified straightway after one act of charity').
st_cite(homini_longior_via, 'homo secundum suam naturam non statim natus est ultimam perfectionem adipisci, sicut Angelus; et ideo homini longior via data est ad merendum beatitudinem, quam Angelo', 'man was not intended to secure his ultimate perfection at once, like the angel; hence a longer way was assigned to man than to the angel for securing beatitude').
st_cite(diversa_instantia, 'non autem potuit simul in eis esse actus meritorius beatitudinis, et actus beatitudinis, qui est fruitio; cum unus sit gratiae imperfectae, et alius gratiae consummatae; unde relinquitur quod oportet diversa instantia accipi, in quorum uno meruerit beatitudinem, et in alio fuerit beatus', 'now it was not possible for the meritorious act and the act of fruition, which constitutes beatitude, to be in the angels at the same time, since the one belongs to imperfect grace, and the other to consummated grace; consequently, it remains for different instants to be conceived, in one of which the angel merited beatitude, and in another was beatified').

%   ================================================================
%   a.6  Utrum Angeli sint consecuti gratiam et gloriam secundum
%        quantitatem suorum naturalium.

conclusio(st(i, 62, 6), prop(a, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).

ratio(st(i, 62, 6), obj(1),
      [ gratia_ex_mera_dei_voluntate - prop(a, angel, receiving_grace_from_the_mere_will_of_god),
        quantitas_gratiae_ex_voluntate - prop(e, receiving_grace_from_the_mere_will_of_god, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts) ],
      prop(e, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
ratio(st(i, 62, 6), obj(2),
      [ gratia_non_ex_operibus - prop(e, angel, receiving_grace_according_to_its_works),
        multo_minus_secundum_naturalia - if(prop(e, angel, receiving_grace_according_to_its_works), prop(e, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)) ],
      prop(e, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
ratio(st(i, 62, 6), obj(3),
      [ homini_non_plus_gratiae - prop(e, homines, receiving_grace_according_to_the_degree_of_their_natural_gifts),
        homo_et_angelus_pariter_ordinantur - if(prop(e, homines, receiving_grace_according_to_the_degree_of_their_natural_gifts), prop(e, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)) ],
      prop(e, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
ratio(st(i, 62, 6), sed_contra,
      [ maioribus_gratiae_muneribus_praediti - prop(a, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts) ],
      prop(a, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
%   First, on God's part: by the order of His wisdom He ordered the
%   degrees of the angelic nature to diverse degrees of grace and glory,
%   as a builder the better-polished stones to the nobler part of the
%   house.
ratio(st(i, 62, 6), respondeo,
      [ gradus_naturae_ad_gradus_gratiae - prop(a, angel, having_a_degree_of_nature_ordered_by_god_to_a_degree_of_grace_and_glory),
        sicut_aedificator_lapides - prop(a, having_a_degree_of_nature_ordered_by_god_to_a_degree_of_grace_and_glory, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts) ],
      prop(a, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
%   Second, on the angel's part: it is not composed of diverse natures
%   impeding one another, so it moves with its whole power, and the
%   better nature turned to God more strongly; and grace and glory are
%   given according to the intensity of the conversion.
ratio(st(i, 62, 6), respondeo(2),
      [ non_compositus_ex_diversis_naturis - prop(a, angel, turning_to_god_with_the_whole_power_of_its_nature),
        secundum_intensionem_conversionis - prop(a, turning_to_god_with_the_whole_power_of_its_nature, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts) ],
      prop(a, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
%   Ad 1: as grace is of God's mere will, so is the angel's nature, and
%   His will ordered the degrees of nature to the degrees of grace.
ratio(st(i, 62, 6), ad(1),
      [ sicut_gratia_ita_natura - prop(a, angel, receiving_grace_from_the_mere_will_of_god),
        ita_et_gradus_naturae - prop(a, angel, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts) ],
      prop(i, receiving_grace_from_the_mere_will_of_god, receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts)).
%   Ad 2: the acts of the rational creature are from itself, but its
%   nature is immediately from God.
ratio(st(i, 62, 6), ad(2),
      [ natura_immediate_a_deo - prop(a, angel, having_its_nature_immediately_from_god) ],
      prop(a, angel, having_its_nature_immediately_from_god)).
%   Ad 3: the angels differ in species, for the sake of the end; men only
%   in number, by matter; and in man something can impede the movement
%   of the intellectual nature.
ratio(st(i, 62, 6), ad(3),
      [ angeli_differunt_specie - prop(a, angel, differing_from_the_other_angels_in_species_not_in_number_only) ],
      prop(a, angel, differing_from_the_other_angels_in_species_not_in_number_only)).

solutio(st(i, 62, 6), 1, nego(quantitas_gratiae_ex_voluntate)).
solutio(st(i, 62, 6), 2, nego(multo_minus_secundum_naturalia)).
solutio(st(i, 62, 6), 3, nego(homo_et_angelus_pariter_ordinantur)).

st_cite(gratia_ex_mera_dei_voluntate, 'gratia enim ex mera Dei voluntate datur', 'for grace is bestowed of God\'s simple will').
st_cite(quantitas_gratiae_ex_voluntate, 'ergo et quantitas gratiae dependet ex voluntate Dei, et non ex quantitate naturalium', 'therefore the degree of grace depends on God\'s will, and not on the degree of their natural gifts').
st_cite(gratia_non_ex_operibus, 'sed gratia non est ex operibus, ut dicitur Rom. XI', 'but grace is not of works, as is said Rom. 11:6').
st_cite(multo_minus_secundum_naturalia, 'magis propinquum videtur ad gratiam actus humanus quam natura, quia actus humanus praeparatorius est ad gratiam; ... multo igitur minus quantitas gratiae in Angelis est secundum quantitatem naturalium', 'the moral act seems to be more closely allied with grace than nature is; because the moral act is preparatory to grace; ... therefore much less does the degree of grace depend upon the degree of their natural gifts').
st_cite(homini_non_plus_gratiae, 'sed homini non datur plus de gratia secundum gradum naturalium', 'but in man the degree of grace is not according to the degree of his natural gifts').
st_cite(homo_et_angelus_pariter_ordinantur, 'homo et Angelus pariter ordinantur ad beatitudinem vel gratiam; ... ergo nec Angelo', 'man and angel are equally ordained for beatitude or grace; ... therefore neither is it in the angel').
st_cite(maioribus_gratiae_muneribus_praediti, 'Magister dicit, III dist. II Sent., quod Angeli qui natura magis subtiles, et sapientia amplius perspicaces creati sunt, hi etiam maioribus gratiae muneribus praediti sunt', 'the Master of the Sentences says (Sent. ii, D, 3) that those angels who were created with more subtle natures and of keener intelligence in wisdom, were likewise endowed with greater gifts of grace').
st_cite(gradus_naturae_ad_gradus_gratiae, 'primo quidem ex parte ipsius Dei, qui per ordinem suae sapientiae diversos gradus in angelica natura constituit; sicut autem natura angelica facta est a Deo ad gratiam et beatitudinem consequendam, ita etiam gradus naturae angelicae ad diversos gradus gratiae et gloriae ordinari videntur', 'first, on the part of God, Who, in the order of His wisdom, established various degrees in the angelic nature; and as the angelic nature was made by God for attaining grace and beatitude, so likewise the grades of the angelic nature seem to be ordained for the various degrees of grace and glory').
st_cite(sicut_aedificator_lapides, 'ut puta, si aedificator lapides polit ad construendam domum, ex hoc ipso quod aliquos pulchrius et decentius aptat, videtur eos ad honoratiorem partem domus ordinare; sic igitur videtur quod Deus Angelos quos altioris naturae fecit, ad maiora gratiarum dona et ampliorem beatitudinem ordinaverit', 'just as when, for instance, the builder chisels the stones for building a house, from the fact that he prepares some more artistically and more fittingly than others, it is clear that he is setting them apart for the more ornate part of the house; so it seems that God destined those angels for greater gifts of grace and fuller beatitude, whom He made of a higher nature').
st_cite(non_compositus_ex_diversis_naturis, 'non enim Angelus est compositus ex diversis naturis, ut inclinatio unius naturae impetum alterius impediat aut retardet; ... et ideo rationabile est quod Angeli qui meliorem naturam habuerunt, etiam fortius et efficacius ad Deum sint conversi', 'for the angel is not compounded of different natures, so that the inclination of the one thwarts or retards the tendency of the other; ... therefore it is reasonable that the angels who had a higher nature, were turned to God more mightily and efficaciously').
st_cite(secundum_intensionem_conversionis, 'hoc autem etiam in hominibus contingit, quod secundum intensionem conversionis in Deum datur maior gratia et gloria; unde videtur quod Angeli qui habuerunt meliora naturalia, habuerunt plus de gratia et gloria', 'the same thing happens in men, since greater grace and glory are bestowed according to the greater earnestness of their turning to God; hence it appears that the angels who had the greater natural powers, had the more grace and glory').
st_cite(sicut_gratia_ita_natura, 'sicut gratia est ex mera Dei voluntate, ita etiam et natura Angeli', 'as grace comes of God\'s will alone, so likewise does the nature of the angel').
st_cite(ita_et_gradus_naturae, 'et sicut naturam Dei voluntas ordinavit ad gratiam ita et gradus naturae ad gradus gratiae', 'and as God\'s will ordained nature for grace, so did it ordain the various degrees of nature to the various degrees of grace').
st_cite(natura_immediate_a_deo, 'actus rationalis creaturae sunt ab ipsa; sed natura est immediate a Deo; unde magis videtur quod gratia detur secundum gradum naturae, quam ex operibus', 'the acts of the rational creature are from the creature itself; whereas nature is immediately from God; accordingly it would seem rather that grace is bestowed according to degree of nature than according to works').
st_cite(angeli_differunt_specie, 'diversitas naturalium aliter est in Angelis, qui differunt specie; et aliter in hominibus, qui differunt solo numero; ... in homine etiam est aliquid quod potest impedire vel retardare motum intellectivae naturae, non autem in Angelis; unde non est eadem ratio de utroque', 'diversity of natural gifts is in one way in the angels, who are themselves different specifically; and in another way in men, who differ only numerically; ... in man there is something which can thwart or impede the progress of the intellectual nature; but not in the angels; consequently the argument is not the same for both').

%   ================================================================
%   a.7  Utrum in Angelis beatis remaneat cognitio et dilectio
%        naturalis.

conclusio(st(i, 62, 7), prop(a, angelus_beatus, retaining_natural_knowledge_and_love)).

ratio(st(i, 62, 7), obj(1),
      [ naturalis_imperfecta_respectu_beatae - prop(a, angelus_beatus, having_natural_knowledge_and_love_imperfect_compared_with_that_of_glory),
        evacuabitur_quod_ex_parte - prop(e, having_natural_knowledge_and_love_imperfect_compared_with_that_of_glory, retaining_natural_knowledge_and_love) ],
      prop(e, angelus_beatus, retaining_natural_knowledge_and_love)).
ratio(st(i, 62, 7), obj(2),
      [ sufficit_cognitio_gloriae - prop(a, angelus_beatus, having_sufficient_knowledge_and_love_of_glory),
        ubi_unum_sufficit_aliud_superflue - prop(e, having_sufficient_knowledge_and_love_of_glory, retaining_natural_knowledge_and_love) ],
      prop(e, angelus_beatus, retaining_natural_knowledge_and_love)).
ratio(st(i, 62, 7), obj(3),
      [ semper_in_actu_beatae - prop(a, angelus_beatus, always_in_the_act_of_the_knowledge_and_love_of_glory),
        eadem_potentia_non_duos_actus - prop(e, always_in_the_act_of_the_knowledge_and_love_of_glory, retaining_natural_knowledge_and_love) ],
      prop(e, angelus_beatus, retaining_natural_knowledge_and_love)).
ratio(st(i, 62, 7), sed_contra,
      [ beatitudo_non_tollit_naturam - prop(a, angelus_beatus, retaining_its_nature_in_beatitude),
        manet_natura_manet_operatio - prop(a, retaining_its_nature_in_beatitude, retaining_natural_knowledge_and_love) ],
      prop(a, angelus_beatus, retaining_natural_knowledge_and_love)).
%   Nature is to beatitude as first to second, beatitude being added to
%   nature; the first is always preserved in the second, and so the act
%   of nature in the act of beatitude.
ratio(st(i, 62, 7), respondeo,
      [ beatitudo_naturae_additur - prop(a, angelus_beatus, having_a_beatitude_added_to_its_nature),
        primum_salvatur_in_secundo - prop(a, having_a_beatitude_added_to_its_nature, retaining_natural_knowledge_and_love) ],
      prop(a, angelus_beatus, retaining_natural_knowledge_and_love)).

%   Ad 1: a perfection takes away the imperfection opposed to it; the
%   imperfection of nature is not opposed to the perfection of
%   beatitude, but underlies it.
solutio(st(i, 62, 7), 1, distinguo(evacuabitur_quod_ex_parte, sensus(de_imperfecto_quod_perfecto_opponitur), sensus(de_imperfecto_quod_perfecto_non_opponitur))).
%   Ad 2: what belongs to beatitude suffices of itself, but presupposes
%   what belongs to nature, since no beatitude subsists of itself but the
%   uncreated.
solutio(st(i, 62, 7), 2, distinguo(ubi_unum_sufficit_aliud_superflue, sensus(si_beatitudo_esset_per_se_subsistens), sensus(cum_ea_quae_sunt_beatitudinis_praeexigant_ea_quae_sunt_naturae))).
%   Ad 3: two operations can be at once in one power when one is ordered
%   to the other; natural knowledge and love are ordered to those of
%   glory.
solutio(st(i, 62, 7), 3, distinguo(eadem_potentia_non_duos_actus, sensus(de_operationibus_quarum_una_ad_aliam_non_ordinatur), sensus(de_operationibus_quarum_una_ad_aliam_ordinatur))).

st_cite(naturalis_imperfecta_respectu_beatae, 'sed dilectio et cognitio naturalis est imperfecta respectu cognitionis et dilectionis beatae', 'but natural love and knowledge are imperfect in comparison with beatified knowledge and love').
st_cite(evacuabitur_quod_ex_parte, 'ut dicitur I Cor. XIII, cum venerit quod perfectum est, evacuabitur quod ex parte est; ... ergo adveniente beatitudine, naturalis cognitio et dilectio cessat', 'as is said, 1 Cor. 13:10: When that which is perfect is come, then that which is in part shall be done away; ... therefore, when beatitude comes, natural knowledge and love cease').
st_cite(sufficit_cognitio_gloriae, 'sed sufficit in Angelis beatis cognitio et dilectio gloriae', 'but the knowledge and love of glory suffice for the beatified angels').
st_cite(ubi_unum_sufficit_aliud_superflue, 'ubi unum sufficit, aliud superflue existit; ... superfluum ergo esset quod remaneret in eis cognitio et dilectio naturalis', 'where one suffices, another is superfluous; ... therefore it would be superfluous for their own natural knowledge and love to remain in them').
st_cite(semper_in_actu_beatae, 'sed Angeli beati sunt semper in actu cognitionis et dilectionis beatae, felicitas enim non est secundum habitum, sed secundum actum, ut dicitur in I Ethic.', 'but the beatified angels are always exercising beatified knowledge and love; for, as is said Ethic. i, 8, happiness consists not in habit, but in act').
st_cite(eadem_potentia_non_duos_actus, 'eadem potentia non habet simul duos actus; sicut nec una linea terminatur ex eadem parte ad duo puncta; ... ergo nunquam in Angelis potest esse cognitio et dilectio naturalis', 'the same faculty has not two acts at the same time, just as the one line cannot, at the same point, be terminated in two points; ... therefore there can never be natural love and knowledge in the angels').
st_cite(beatitudo_non_tollit_naturam, 'sed beatitudo non tollit naturam; cum sit perfectio eius', 'but beatitude does not destroy nature, since it is its perfection').
st_cite(manet_natura_manet_operatio, 'quandiu manet natura aliqua, manet operatio eius; ... ergo non tollit naturalem cognitionem et dilectionem', 'so long as a nature endures, its operation remains; ... therefore it does not take away natural knowledge and love').
st_cite(beatitudo_naturae_additur, 'manifestum est autem quod natura ad beatitudinem comparatur sicut primum ad secundum, quia beatitudo naturae additur', 'now it is manifest that nature is to beatitude as first to second; because beatitude is superadded to nature').
st_cite(primum_salvatur_in_secundo, 'semper autem oportet salvari primum in secundo; unde oportet quod natura salvetur in beatitudine; et similiter oportet quod in actu beatitudinis salvetur actus naturae', 'but the first must ever be preserved in the second; consequently nature must be preserved in beatitude: and in like manner the act of nature must be preserved in the act of beatitude').

%   ================================================================
%   a.8  Utrum Angelus beatus peccare possit.

conclusio(st(i, 62, 8), prop(e, angelus_beatus, able_to_sin)).

ratio(st(i, 62, 8), obj(1),
      [ naturae_creatae_quod_possit_deficere - prop(a, angelus_beatus, having_a_created_nature_that_can_fail),
        quod_deficere_potest_peccare_potest - prop(a, having_a_created_nature_that_can_fail, able_to_sin) ],
      prop(a, angelus_beatus, able_to_sin)).
ratio(st(i, 62, 8), obj(2),
      [ voluntas_angeli_beati_rationalis - prop(a, angelus_beatus, having_a_rational_will),
        potestates_rationales_ad_opposita - prop(a, having_a_rational_will, able_to_sin) ],
      prop(a, angelus_beatus, able_to_sin)).
ratio(st(i, 62, 8), obj(3),
      [ libertas_non_minuitur - prop(a, angelus_beatus, having_undiminished_free_choice),
        ad_libertatem_eligere_bonum_et_malum - prop(a, having_undiminished_free_choice, able_to_sin) ],
      prop(a, angelus_beatus, able_to_sin)).
ratio(st(i, 62, 8), sed_contra,
      [ natura_quae_peccare_non_potest - prop(e, angelus_beatus, able_to_sin) ],
      prop(e, angelus_beatus, able_to_sin)).
%   The blessed angel sees God's essence, which is the essence of
%   goodness, and is to God as one not seeing Him is to the common ratio
%   of good; none can will or act save attending to good; so the blessed
%   angel can will or act only attending to God, and so cannot sin.
ratio(st(i, 62, 8), respondeo,
      [ non_potest_velle_nisi_attendens_ad_deum - prop(a, angelus_beatus, willing_and_acting_only_as_attending_to_god),
        sic_volens_non_potest_peccare - prop(e, willing_and_acting_only_as_attending_to_god, able_to_sin) ],
      prop(e, angelus_beatus, able_to_sin)).
%   Ad 3: to choose diverse things keeping the order of the end belongs
%   to the perfection of freedom; to choose by turning from it, which is
%   to sin, to its defect; so there is greater freedom in the angels, who
%   cannot sin.
ratio(st(i, 62, 8), ad(3),
      [ maior_libertas_in_angelis - prop(a, angelus_beatus, having_undiminished_free_choice),
        qui_peccare_non_possunt - prop(e, angelus_beatus, able_to_sin) ],
      prop(o, having_undiminished_free_choice, able_to_sin)).

%   Ad 1: created good considered in itself can fail; but by its perfect
%   union with the uncreated good, in beatitude, it cannot sin; so the
%   minor is distinguished.
solutio(st(i, 62, 8), 1, distinguo(naturae_creatae_quod_possit_deficere, sensus(de_bono_creato_in_se_considerato), sensus(ex_coniunctione_perfecta_ad_bonum_increatum))).
%   Ad 2: rational powers are to opposites in what they are not naturally
%   ordered to, but not as to God, whom they see to be goodness itself.
solutio(st(i, 62, 8), 2, distinguo(potestates_rationales_ad_opposita, sensus(quantum_ad_ea_ad_quae_non_naturaliter_ordinantur), sensus(quantum_ad_ipsum_deum_quem_vident_esse_essentiam_bonitatis))).
solutio(st(i, 62, 8), 3, nego(ad_libertatem_eligere_bonum_et_malum)).

st_cite(naturae_creatae_quod_possit_deficere, 'beatitudo enim non tollit naturam, ut dictum est; sed de ratione naturae creatae est quod possit deficere', 'for, as was stated above, beatitude does not do away with nature; but it is of the very notion of created nature, that it can fail').
st_cite(quod_deficere_potest_peccare_potest, '(implicitum:) quod deficere potest, peccare potest; ergo Angelus beatus potest peccare', '(implicit:) what can fail can sin; therefore an angel can sin').
st_cite(voluntas_angeli_beati_rationalis, 'sed voluntas Angeli beati non desinit esse rationalis', 'but the will of the angel in beatitude does not cease to be rational').
st_cite(potestates_rationales_ad_opposita, 'potestates rationales sunt ad opposita, ut philosophus dicit; ... ergo se habet ad bonum et malum', 'the rational powers are referred to opposites, as the Philosopher observes (Metaph. iv, text. 3); ... therefore it is inclined towards good and evil').
st_cite(libertas_non_minuitur, 'sed libertas arbitrii non minuitur in Angelis beatis', 'but the freedom of will is not lessened in the beatified angels').
st_cite(ad_libertatem_eligere_bonum_et_malum, 'ad libertatem arbitrii pertinet quod homo possit eligere bonum et malum; ... ergo possunt peccare', 'it belongs to the liberty of free-will for man to be able to choose good or evil; ... therefore they can sin').
st_cite(natura_quae_peccare_non_potest, 'Augustinus dicit, XI super Gen. ad Litt., quod illa natura quae peccare non potest in sanctis Angelis est; ergo sancti Angeli peccare non possunt', 'Augustine says (Gen. ad lit. xi) that there is in the holy angels that nature which cannot sin; therefore the holy angels cannot sin').
st_cite(non_potest_velle_nisi_attendens_ad_deum, 'eorum beatitudo in hoc consistit, quod per essentiam Deum vident; essentia autem Dei est ipsa essentia bonitatis; ... impossibile est autem quod aliquis quidquam velit vel operetur, nisi attendens ad bonum; ... Angelus igitur beatus non potest velle vel agere, nisi attendens ad Deum', 'their beatitude consists in seeing God through His essence; now, God\'s essence is the very essence of goodness; ... but it is impossible for any man either to will or to do anything except aiming at what is good; ... therefore the beatified angel can neither will nor act, except as aiming towards God').
st_cite(sic_volens_non_potest_peccare, 'sic autem volens vel agens non potest peccare; unde Angelus beatus nullo modo peccare potest', 'now whoever wills or acts in this manner cannot sin; consequently the beatified angel cannot sin').
st_cite(maior_libertas_in_angelis, 'unde quod liberum arbitrium diversa eligere possit servato ordine finis, hoc pertinet ad perfectionem libertatis eius, sed quod eligat aliquid divertendo ab ordine finis, quod est peccare, hoc pertinet ad defectum libertatis', 'hence it belongs to the perfection of its liberty for the free-will to be able to choose between opposite things, keeping the order of the end in view; but it comes of the defect of liberty for it to choose anything by turning away from the order of the end; and this is to sin').
st_cite(qui_peccare_non_possunt, 'unde maior libertas arbitrii est in Angelis, qui peccare non possunt, quam in nobis, qui peccare possumus', 'hence there is greater liberty of will in the angels, who cannot sin, than there is in ourselves, who can sin').

%   ================================================================
%   a.9  Utrum Angeli beati in beatitudine proficere possint.

conclusio(st(i, 62, 9), prop(e, angelus_beatus, able_to_advance_in_beatitude)).

ratio(st(i, 62, 9), obj(1),
      [ in_angelis_caritas_perfecta - prop(a, angelus_beatus, having_perfect_charity),
        caritas_principium_merendi - prop(a, having_perfect_charity, able_to_merit),
        crescente_merito_praemium_crescit - prop(a, able_to_merit, able_to_advance_in_beatitude) ],
      prop(a, angelus_beatus, able_to_advance_in_beatitude)).
ratio(st(i, 62, 9), obj(2),
      [ deus_utitur_angelis - prop(a, angelus_beatus, used_by_god_in_ministries_for_its_own_profit),
        non_ad_eorum_utilitatem_nisi_proficerent - prop(a, used_by_god_in_ministries_for_its_own_profit, able_to_advance_in_beatitude) ],
      prop(a, angelus_beatus, able_to_advance_in_beatitude)).
ratio(st(i, 62, 9), obj(3),
      [ angeli_non_in_summo - prop(e, angelus_beatus, in_the_highest_degree_of_beatitude),
        ad_imperfectionem_non_proficere - if(prop(e, angelus_beatus, in_the_highest_degree_of_beatitude), prop(a, angelus_beatus, able_to_advance_in_beatitude)) ],
      prop(a, angelus_beatus, able_to_advance_in_beatitude)).
ratio(st(i, 62, 9), sed_contra,
      [ proficere_ad_statum_viae - prop(a, able_to_advance_in_beatitude, a_wayfarer),
        angeli_comprehensores - prop(e, angelus_beatus, a_wayfarer) ],
      prop(e, angelus_beatus, able_to_advance_in_beatitude)).
%   Each rational creature is led by God to the end of beatitude, to a
%   determinate degree of it by God's predestination; that degree
%   reached, it cannot pass to a higher.
ratio(st(i, 62, 9), respondeo,
      [ ad_determinatum_gradum_ex_praedestinatione - prop(a, angelus_beatus, having_reached_the_degree_of_beatitude_determined_for_it_by_predestination),
        ad_altiorem_transire_non_potest - prop(e, having_reached_the_degree_of_beatitude_determined_for_it_by_predestination, able_to_advance_in_beatitude) ],
      prop(e, angelus_beatus, able_to_advance_in_beatitude)).
%   Ad 1: to merit belongs to imperfect charity, of the way; perfect
%   charity does not merit, but rather enjoys the reward.
ratio(st(i, 62, 9), ad(1),
      [ caritatis_perfectae_non_est_mereri - prop(e, having_perfect_charity, able_to_merit) ],
      prop(e, having_perfect_charity, able_to_merit)).
%   Ad 3: the blessed angel is not in the highest degree simply, but in
%   the last for itself, by divine predestination.
ratio(st(i, 62, 9), ad(3),
      [ in_ultimo_quantum_ad_seipsum - prop(a, angelus_beatus, in_its_last_degree_of_beatitude_by_divine_predestination) ],
      prop(a, angelus_beatus, in_its_last_degree_of_beatitude_by_divine_predestination)).

solutio(st(i, 62, 9), 1, nego(caritas_principium_merendi)).
%   Ad 2: a thing is useful as a way to the end, as merit is; or as a
%   part to the whole; so the ministries are useful to the blessed
%   angels, as a part of their beatitude.
solutio(st(i, 62, 9), 2, distinguo(non_ad_eorum_utilitatem_nisi_proficerent, sensus(de_utili_sicut_quod_est_in_via_ad_finem), sensus(de_utili_sicut_pars_ad_totum))).
solutio(st(i, 62, 9), 3, distinguo(ad_imperfectionem_non_proficere, sensus(si_non_esset_in_ultimo_quantum_ad_seipsum), sensus(cum_sit_in_ultimo_quantum_ad_seipsum_secundum_praedestinationem))).

st_cite(in_angelis_caritas_perfecta, 'sed in Angelis est perfecta caritas', 'but there is perfect charity in the angels').
st_cite(caritas_principium_merendi, 'caritas enim est principium merendi; ... ergo Angeli beati possunt mereri', 'for charity is the principle of merit; ... therefore they can merit').
st_cite(crescente_merito_praemium_crescit, 'crescente autem merito, et praemium beatitudinis crescit; ergo Angeli beati in beatitudine proficere possunt', 'now as merit increases, the reward of beatitude increases; therefore the beatified angels can progress in beatitude').
st_cite(deus_utitur_angelis, 'Augustinus dicit, in libro de Doctr. Christ., quod Deus utitur nobis ad nostram utilitatem, et ad suam bonitatem; et similiter Angelis, quibus utitur in ministeriis spiritualibus', 'Augustine says (De Doctr. Christ. i) that God makes use of us for our own gain, and for His own goodness; the same thing happens to the angels, whom He uses for spiritual ministrations').
st_cite(non_ad_eorum_utilitatem_nisi_proficerent, 'non autem hoc esset ad eorum utilitatem, si per hoc non mererentur nec in beatitudine proficerent; relinquitur ergo quod Angeli beati et mereri, et in beatitudine proficere possunt', 'but this would not be for their profit were they not to merit thereby, nor advance to beatitude; it remains, then, that the beatified angels can merit, and can advance in beatitude').
st_cite(angeli_non_in_summo, 'sed Angeli non sunt in summo', 'but the angels are not at the summit').
st_cite(ad_imperfectionem_non_proficere, 'ad imperfectionem pertinet quod ille qui non est in summo, non possit proficere; ... si ergo ad maius proficere non possunt, videtur quod in eis sit imperfectio et defectus; quod est inconveniens', 'it argues imperfection for anyone not occupying the highest place not to be able to advance; ... therefore if they cannot advance, it would appear that there is imperfection and defect in them; which is not admissible').
st_cite(proficere_ad_statum_viae, 'mereri et proficere pertinent ad statum viae', 'merit and progress belong to this present condition of life').
st_cite(angeli_comprehensores, 'sed Angeli non sunt viatores, sed comprehensores; ergo Angeli beati non possunt mereri, nec in beatitudine proficere', 'but angels are not wayfarers travelling towards beatitude, they are already in possession of beatitude; consequently the beatified angels can neither merit nor advance in beatitude').
st_cite(ad_determinatum_gradum_ex_praedestinatione, 'sic igitur unaquaeque creatura rationalis a Deo perducitur ad finem beatitudinis, ut etiam ad determinatum gradum beatitudinis perducatur ex praedestinatione Dei', 'thus every rational creature is so led by God to the end of its beatitude, that from God\'s predestination it is brought even to a determinate degree of beatitude').
st_cite(ad_altiorem_transire_non_potest, 'unde consecuto illo gradu, ad altiorem transire non potest', 'consequently, when that degree is once secured, it cannot pass to a higher degree').
st_cite(caritatis_perfectae_non_est_mereri, 'unde caritatis imperfectae, quae est viae, est mereri, caritatis autem perfectae non est mereri, sed potius praemio frui', 'hence it belongs to imperfect charity of the present life to merit; while perfect charity does not merit but rather enjoys the reward').
st_cite(in_ultimo_quantum_ad_seipsum, 'licet Angelus beatus non sit in summo gradu beatitudinis simpliciter, est tamen in ultimo quantum ad seipsum, secundum praedestinationem divinam', 'although a beatified angel is not absolutely in the highest degree of beatitude, yet, in his own regard he is in the highest degree, according to Divine predestination').
