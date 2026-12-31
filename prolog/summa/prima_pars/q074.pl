/*  summa/prima_pars/q074.pl -- I q.74, De omnibus septem diebus in
    communi: the arguments of the three articles.

    The days are sufficiently enumerated: the parts of the world had
    first to be distinguished and then adorned, the three parts on the
    first three days and their adornment on the next three (the other
    holy writers); or the works answer to the perfection of the number
    six, one day for the spiritual creature, two for the corporeal and
    three for adornment (Augustine) (a.1).  Whether the seven days are
    one day presented sevenfold to the angelic mind (Augustine) or seven
    days in succession (the others), St Thomas does not decide; both
    distinguish the days by an order, and he answers the reasons of each
    side (a.2).  The words of Scripture for the works of the six days are
    fitting; the article has no sed contra or respondeo, and each of the
    seven objections is answered by itself (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum isti dies sufficienter enumerentur.

%   The Leonine has no sed contra here: objections 4-5, introduced by
%   "Sed contra", argue the other way, that some days are superfluous.
conclusio(st(i, 74, 1), prop(a, enumeratio_septem_dierum, fittingly_made)).

ratio(st(i, 74, 1), obj(1),
      [ non_minus_distinguitur_opus_creationis - prop(a, opus_creationis, a_work_as_distinct_from_the_others_as_they_are_from_each_other),
        ergo_alii_dies_debent_assignari_creationi - if(prop(a, opus_creationis, a_work_as_distinct_from_the_others_as_they_are_from_each_other), prop(e, enumeratio_septem_dierum, fittingly_made)) ],
      prop(e, enumeratio_septem_dierum, fittingly_made)).
ratio(st(i, 74, 1), obj(2),
      [ aer_et_ignis_sunt_nobiliora_elementa - prop(a, distinctio_ignis_et_aeris, the_distinction_of_elements_nobler_than_earth_and_water),
        ergo_alii_dies_distinctioni_ignis_et_aeris - if(prop(a, distinctio_ignis_et_aeris, the_distinction_of_elements_nobler_than_earth_and_water), prop(e, enumeratio_septem_dierum, fittingly_made)) ],
      prop(e, enumeratio_septem_dierum, fittingly_made)).
ratio(st(i, 74, 1), obj(3),
      [ non_minus_distant_volucres_et_pisces - prop(a, productio_avium_et_hominis, a_production_of_animals_differing_from_the_others_as_much_as_they_differ_from_each_other),
        ergo_alius_dies_avium_et_alius_hominis - if(prop(a, productio_avium_et_hominis, a_production_of_animals_differing_from_the_others_as_much_as_they_differ_from_each_other), prop(e, enumeratio_septem_dierum, fittingly_made)) ],
      prop(e, enumeratio_septem_dierum, fittingly_made)).
ratio(st(i, 74, 1), obj(4),
      [ lumen_ad_luminaria_ut_accidens_ad_subiectum - prop(a, productio_lucis_et_luminarium, the_production_of_an_accident_and_of_its_subject),
        simul_producitur_subiectum_cum_proprio_accidente - if(prop(a, productio_lucis_et_luminarium, the_production_of_an_accident_and_of_its_subject), prop(e, enumeratio_septem_dierum, fittingly_made)) ],
      prop(e, enumeratio_septem_dierum, fittingly_made)).
ratio(st(i, 74, 1), obj(5),
      [ in_septima_die_nihil_primitus_est_institutum - prop(a, dies_septimus, a_day_on_which_nothing_was_first_instituted),
        septima_dies_non_debet_aliis_connumerari - if(prop(a, dies_septimus, a_day_on_which_nothing_was_first_instituted), prop(e, enumeratio_septem_dierum, fittingly_made)) ],
      prop(e, enumeratio_septem_dierum, fittingly_made)).
%   The parts of the world had first to be distinguished, and then each
%   adorned, filled as it were with its inhabitants.  For the other
%   holy writers the parts are three, heaven, water and earth (as for
%   the Pythagoreans perfection is in three, beginning, middle and end):
%   distinguished on the first three days, adorned on the next three.
ratio(st(i, 74, 1), respondeo(1),
      [ oportuit_primo_distingui_partes_mundi_postmodum_ornari - prop(a, enumeratio_septem_dierum, an_enumeration_by_which_each_part_of_the_world_is_first_distinguished_and_then_adorned),
        prima_pars_distinguitur_prima_die_et_ornatur_quarta - prop(a, an_enumeration_by_which_each_part_of_the_world_is_first_distinguished_and_then_adorned, fittingly_made) ],
      prop(a, enumeratio_septem_dierum, fittingly_made)).
%   For Augustine the first day forms the spiritual creature, the next
%   two the higher and the lower bodies; and so the perfection of the
%   works answers to that of the number six, the sum of its aliquot
%   parts, one, two and three.
ratio(st(i, 74, 1), respondeo(2),
      [ perfectio_divinorum_operum_respondet_perfectioni_senarii - prop(a, enumeratio_septem_dierum, an_enumeration_answering_to_the_perfection_of_the_number_six),
        una_dies_spirituali_duae_corporali_tres_ornatui - prop(a, an_enumeration_answering_to_the_perfection_of_the_number_six, fittingly_made) ],
      prop(a, enumeratio_septem_dierum, fittingly_made)).
%   Ad 1: for Augustine creation is of formless matter and the formless
%   spiritual nature, both outside time, and so set before every day;
%   for the others, distinction and adornment are changes measured by
%   time, while creation is the divine action producing the substance in
%   an instant, and so is said to be "in the beginning", something
%   indivisible.
ratio(st(i, 74, 1), ad(1),
      [ creatio_dicitur_facta_in_principio - prop(a, opus_creationis, a_work_done_in_an_instant_and_not_in_a_day),
        quod_fit_in_instanti_non_in_die - prop(e, a_work_done_in_an_instant_and_not_in_a_day, owed_a_day_of_its_own) ],
      prop(e, opus_creationis, owed_a_day_of_its_own)).
%   Ad 2: fire and air, not distinguished by the unlettered, are not
%   named by Moses, but reckoned with the water as to the lower air, and
%   with the heaven as to the higher.
ratio(st(i, 74, 1), ad(2),
      [ computantur_cum_medio_vel_cum_caelo - prop(a, distinctio_ignis_et_aeris, reckoned_with_the_water_or_with_the_heaven),
        quod_cum_aliis_computatur_non_habet_proprium_diem - prop(e, reckoned_with_the_water_or_with_the_heaven, owed_a_day_of_its_own) ],
      prop(e, distinctio_ignis_et_aeris, owed_a_day_of_its_own)).
%   Ad 3: the production of the animals is told as they adorn the parts
%   of the world, and the days are separated or united as they agree or
%   differ in adorning a part.
ratio(st(i, 74, 1), ad(3),
      [ productio_animalium_recitatur_secundum_ornatum_partium - prop(a, productio_avium_et_hominis, a_production_adorning_a_part_adorned_by_others_on_the_same_day),
        dies_uniuntur_secundum_convenientiam_in_ornando - prop(e, a_production_adorning_a_part_adorned_by_others_on_the_same_day, owed_a_day_of_its_own) ],
      prop(e, productio_avium_et_hominis, owed_a_day_of_its_own)).
%   Ad 5: for Augustine, something is attributed to the seventh day
%   after all the six, God's rest in Himself from His works; for the
%   others, on the seventh day the world had a new state, that nothing
%   would be added to it anew.
ratio(st(i, 74, 1), ad(5),
      [ septimae_diei_deputatur_quod_deus_in_seipso_requiescit - prop(a, dies_septimus, a_day_to_which_gods_rest_in_himself_is_attributed),
        oportuit_post_sex_dies_fieri_mentionem_de_septimo - prop(a, a_day_to_which_gods_rest_in_himself_is_attributed, fittingly_numbered_with_the_others) ],
      prop(a, dies_septimus, fittingly_numbered_with_the_others)).

solutio(st(i, 74, 1), 1, nego(ergo_alii_dies_debent_assignari_creationi)).
solutio(st(i, 74, 1), 2, nego(ergo_alii_dies_distinctioni_ignis_et_aeris)).
solutio(st(i, 74, 1), 3, nego(ergo_alius_dies_avium_et_alius_hominis)).
%   Ad 4: the nature of light, in some subject, was made on the first
%   day; on the fourth the lights are said to be made, not because their
%   substance was produced anew, but because they were formed in a way
%   they were not before.
solutio(st(i, 74, 1), 4, distinguo(lumen_ad_luminaria_ut_accidens_ad_subiectum, sensus(quantum_ad_naturam_lucis_in_aliquo_subiecto), sensus(quantum_ad_formationem_luminarium_quarto_die))).
solutio(st(i, 74, 1), 5, nego(septima_dies_non_debet_aliis_connumerari)).

st_cite(non_minus_distinguitur_opus_creationis, 'non minus enim distinguitur opus creationis ab operibus distinctionis et ornatus, quam haec duo opera ab invicem', 'for the work of creation is no less distinct from the works of distinction and adornment than these two works are from one another').
st_cite(ergo_alii_dies_debent_assignari_creationi, 'sed alii dies deputantur distinctioni, et alii ornatui. Ergo etiam alii dies debent assignari creationi', 'but separate days are assigned to distinction and to adornment, and therefore separate days should be assigned to creation').
st_cite(aer_et_ignis_sunt_nobiliora_elementa, 'aer et ignis sunt nobiliora elementa quam terra et aqua', 'air and fire are nobler elements than earth and water').
st_cite(ergo_alii_dies_distinctioni_ignis_et_aeris, 'sed unus dies deputatur distinctioni aquae, et alius distinctioni terrae. Ergo alii dies debent deputari distinctioni ignis et aeris', 'but one day is assigned to the distinction of water, and another to the distinction of the land. Therefore, other days ought to be devoted to the distinction of fire and air').
st_cite(non_minus_distant_volucres_et_pisces, 'non minus distant volucres et pisces, quam volucres et terrestria animalia. Homo etiam plus distat ab aliis animalibus, quam alia quaecumque animalia ab invicem', 'fish differ from birds as much as birds differ from the beasts of the earth, whereas man differs more from other animals than all animals whatsoever differ from each other').
st_cite(ergo_alius_dies_avium_et_alius_hominis, 'sed alius dies deputatur productioni piscium maris, et alius productioni animalium terrae. Ergo et alius dies debet deputari productioni avium caeli, et alius productioni hominis', 'but one day is devoted to the production of fishes, and another to that of the beast of the earth. Another day, then, ought to be assigned to the production of birds and another to that of man').
st_cite(lumen_ad_luminaria_ut_accidens_ad_subiectum, 'lumen enim ad luminaria se habet ut accidens ad subiectum', 'light, for instance, stands to the luminaries in the relation of accident to subject').
st_cite(simul_producitur_subiectum_cum_proprio_accidente, 'simul autem producitur subiectum cum proprio accidente. Non ergo alia die debuit produci lux, et alia luminaria', 'but the subject is produced at the same time as the accident proper to it. The light and the luminaries, therefore, ought not to have been produced on different days').
st_cite(in_septima_die_nihil_primitus_est_institutum, 'sed in septima die nihil primitus est institutum', 'but as on the seventh day nothing was instituted').
st_cite(septima_dies_non_debet_aliis_connumerari, 'dies isti deputantur primae institutioni mundi ... Ergo septima dies non debet aliis connumerari', 'these days are devoted to the first instituting of the world ... that day ought not to be enumerated with the others').
st_cite(oportuit_primo_distingui_partes_mundi_postmodum_ornari, 'oportuit enim primo distingui partes mundi; et postmodum singulas partes ornari, per hoc quod quasi suis habitatoribus replentur', 'namely, that the parts of the world had first to be distinguished, and then each part adorned and filled, as it were, by the beings that inhabit it').
st_cite(prima_pars_distinguitur_prima_die_et_ornatur_quarta, 'secundum ergo alios sanctos, in creatura corporali tres partes designantur ... Prima ergo pars distinguitur prima die, et ornatur quarta; media distinguitur secunda die, et ornatur quinta; infima distinguitur tertia die, et ornatur sexta', 'now the parts into which the corporeal creation is divided are three, according to some holy writers ... The first part, then, is distinguished on the first day, and adorned on the fourth, the middle part distinguished on the middle day, and adorned on the fifth, and the third part distinguished on the third day, and adorned on the sixth').
st_cite(perfectio_divinorum_operum_respondet_perfectioni_senarii, 'et sic perfectio divinorum operum respondet perfectioni senarii numeri, qui consurgit ex suis partibus aliquotis simul iunctis; quae quidem partes sunt unum, duo, tria', 'thus, then, the perfection of the Divine works corresponds to the perfection of the number six, which is the sum of its aliquot parts, one, two, three').
st_cite(una_dies_spirituali_duae_corporali_tres_ornatui, 'una enim dies deputatur formationi creaturae spiritualis, duae formationi creaturae corporalis, et tres ornatui', 'since one day is assigned to the forming of spiritual creatures, two to that of corporeal creatures, and three to the work of adornment').
st_cite(creatio_dicitur_facta_in_principio, 'opus autem creationis consistit in sola divina actione in instanti rerum substantiam producentis. Et ideo quodlibet opus distinctionis et ornatus dicitur factum in die, creatio autem dicitur facta in principio, quod sonat aliquid indivisibile', 'whereas the work of creation lies only in the Divine act producing the substance of beings instantaneously. For this reason, therefore, every work of distinction and adornment is said to take place in a day, but creation in the beginning which denotes something indivisible').
st_cite(quod_fit_in_instanti_non_in_die, '(implicitum:) quod in instanti fit, non in die, non requirit proprium diem', '(implicitum:) what is done in an instant and not in a day needs no day of its own').
st_cite(computantur_cum_medio_vel_cum_caelo, 'ignis et aer, quia non distinguuntur a vulgo, inter partes mundi non sunt expresse nominata a Moyse; sed computantur cum medio, scilicet aqua, maxime quantum ad inferiorem aeris partem; quantum vero ad superiorem, computantur cum caelo', 'fire and air, as not distinctly known by the unlettered, are not expressly named by Moses among the parts of the world, but reckoned with the intermediate part, or water, especially as regards the lowest part of the air; or with the heaven, to which the higher region of air approaches').
st_cite(quod_cum_aliis_computatur_non_habet_proprium_diem, '(implicitum:) quod cum alia parte mundi computatur, non habet proprium diem distinctionis', '(implicitum:) what is reckoned with another part of the world has no day of distinction of its own').
st_cite(productio_animalium_recitatur_secundum_ornatum_partium, 'productio animalium recitatur secundum quod sunt in ornatum partium mundi', 'the production of animals is recorded with reference to their adorning the various parts of the world').
st_cite(dies_uniuntur_secundum_convenientiam_in_ornando, 'et ideo dies productionis animalium distinguuntur vel uniuntur, secundum hanc convenientiam vel differentiam, qua conveniunt vel differunt in ornando aliquam partem mundi', 'and therefore the days of their production are separated or united according as the animals adorn the same parts of the world, or different parts').
st_cite(septimae_diei_deputatur_quod_deus_in_seipso_requiescit, 'septimae diei, secundum Augustinum, deputatur aliquid post omnia quae sex diebus attribuuntur, scilicet quod Deus a suis operibus in seipso requiescit', 'according to Augustine, after all that has been recorded that is assigned to the six days, something distinct is attributed to the seventh, namely, that on it God rested in Himself from His works').
st_cite(oportuit_post_sex_dies_fieri_mentionem_de_septimo, 'et ideo oportuit post sex dies fieri mentionem de septimo', 'and for this reason it was right that the seventh day should be mentioned after the six').

%   ================================================================
%   a.2  Utrum omnes isti dies sint unus dies.

%   St Thomas leaves the question open: "ut neutri sententiae
%   praeiudicetur, utriusque rationibus respondendum est".  What both
%   opinions hold is that the days are distinguished as first, second
%   and third by some order: for Augustine, the natural order of the
%   things known by the angelic mind; for the others, a succession of
%   time and of production.  That is the conclusio; the objections are
%   read as denying it, and ad 5 answers the sed contra's "not one day
%   only" on Augustine's side, which needs no solutio here.
conclusio(st(i, 74, 2), prop(a, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).

ratio(st(i, 74, 2), obj(1),
      [ in_die_quo_fecit_caelum_et_terram_et_omne_virgultum - prop(a, opus_sex_dierum, a_work_done_in_the_one_day_in_which_god_made_heaven_earth_and_every_plant),
        unus_est_primus_dies_et_tertius - prop(e, a_work_done_in_the_one_day_in_which_god_made_heaven_earth_and_every_plant, distinguished_as_first_second_and_third_day_by_some_order) ],
      prop(e, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
ratio(st(i, 74, 2), obj(2),
      [ qui_vivit_in_aeternum_creavit_omnia_simul - prop(a, opus_sex_dierum, a_work_in_which_god_created_all_things_together),
        plures_dies_non_sunt_simul - prop(e, a_work_in_which_god_created_all_things_together, distinguished_as_first_second_and_third_day_by_some_order) ],
      prop(e, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
ratio(st(i, 74, 2), obj(3),
      [ si_septima_dies_est_alia_illam_non_fecerit - if(prop(a, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order), prop(e, god, maker_of_the_seventh_day)),
        quod_deus_non_fecerit_diem_septimum_est_inconveniens - prop(a, god, maker_of_the_seventh_day) ],
      prop(e, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
ratio(st(i, 74, 2), obj(4),
      [ totum_opus_unius_diei_in_instanti_perfecit - prop(a, opus_sex_dierum, a_work_each_part_of_which_was_perfected_in_an_instant),
        in_residua_parte_diei_cessasset_quod_esset_superfluum - prop(e, a_work_each_part_of_which_was_perfected_in_an_instant, distinguished_as_first_second_and_third_day_by_some_order) ],
      prop(e, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
ratio(st(i, 74, 2), sed_contra,
      [ factum_est_vespere_et_mane_dies_secundus - prop(a, opus_sex_dierum, a_work_whose_days_scripture_calls_second_and_third),
        secundum_et_tertium_dici_non_potest_ubi_est_unum_tantum - prop(a, a_work_whose_days_scripture_calls_second_and_third, distinguished_as_first_second_and_third_day_by_some_order) ],
      prop(a, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
%   For Augustine the days are the knowledge of the angelic mind, which
%   knows many things at once in the Word; so the days are distinguished
%   by the natural order of the things known, not by a succession of
%   knowing or of producing.
ratio(st(i, 74, 2), respondeo(1),
      [ distinguitur_dies_secundum_naturalem_ordinem_rerum_cognitarum - prop(a, opus_sex_dierum, a_work_whose_days_are_distinguished_by_the_natural_order_of_the_things_known),
        primus_dies_cognitio_primi_operis - prop(a, a_work_whose_days_are_distinguished_by_the_natural_order_of_the_things_known, distinguished_as_first_second_and_third_day_by_some_order) ],
      prop(a, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
%   For the others the days show a succession both of temporal days and
%   of the production of things.
ratio(st(i, 74, 2), respondeo(2),
      [ per_istos_dies_ostenditur_successio_dierum_temporalium - prop(a, opus_sex_dierum, a_work_whose_days_show_a_succession_of_time_and_of_production),
        successio_dierum_ostendit_ordinem - prop(a, a_work_whose_days_show_a_succession_of_time_and_of_production, distinguished_as_first_second_and_third_day_by_some_order) ],
      prop(a, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).
%   Ad 3: on the seventh day God ceased to found new works, but not to
%   propagate some from others, and to this propagation belongs that
%   other days follow the first.
ratio(st(i, 74, 2), ad(3),
      [ non_cessavit_a_propagandis_quibusdam_ex_aliis - prop(a, god, not_ceasing_on_the_seventh_day_from_the_propagation_of_things),
        ad_propagationem_pertinet_quod_alii_dies_succedunt - prop(a, not_ceasing_on_the_seventh_day_from_the_propagation_of_things, maker_of_the_seventh_day) ],
      prop(a, god, maker_of_the_seventh_day)).
%   Ad 4: it is not from God's want of power, as needing time to work,
%   that all things were not distinguished and adorned at once, but that
%   order might be kept; so different days served different states of
%   the world, each following work adding a new state of perfection.
ratio(st(i, 74, 2), ad(4),
      [ ut_ordo_servaretur_diversis_statibus_diversi_dies - prop(a, opus_sex_dierum, a_work_in_which_different_days_serve_different_states_of_the_world),
        semper_per_sequens_opus_novus_status_additus - prop(a, a_work_in_which_different_days_serve_different_states_of_the_world, distinguished_as_first_second_and_third_day_by_some_order),
        non_ex_impotentia_dei_indigentis_tempore - prop(a, opus_sex_dierum, a_work_each_part_of_which_was_perfected_in_an_instant) ],
      prop(a, opus_sex_dierum, distinguished_as_first_second_and_third_day_by_some_order)).

%   Ad 1: on the day God created heaven and earth He created every plant
%   of the field, not in act, but "before it sprang up", in potency;
%   which Augustine ascribes to the third day, the others to the first
%   institution.
solutio(st(i, 74, 2), 1, distinguo(in_die_quo_fecit_caelum_et_terram_et_omne_virgultum, sensus(quantum_ad_productionem_virgultorum_potentialiter), sensus(quantum_ad_productionem_virgultorum_in_actu))).
%   Ad 2: God created all things together as to their substance,
%   formless in some way, but not as to their formation by distinction
%   and adornment; hence the word "created" is chosen.
solutio(st(i, 74, 2), 2, distinguo(qui_vivit_in_aeternum_creavit_omnia_simul, sensus(quantum_ad_rerum_substantiam_quodammodo_informem), sensus(quantum_ad_formationem_per_distinctionem_et_ornatum))).
solutio(st(i, 74, 2), 3, nego(si_septima_dies_est_alia_illam_non_fecerit)).
solutio(st(i, 74, 2), 4, nego(in_residua_parte_diei_cessasset_quod_esset_superfluum)).

st_cite(in_die_quo_fecit_caelum_et_terram_et_omne_virgultum, 'dicitur enim Gen. II, istae sunt generationes caeli et terrae, quando creata sunt, in die quo fecit dominus caelum et terram, et omne virgultum agri, antequam oriretur in terra. Unus ergo est dies in quo fecit caelum et terram et omne virgultum agri', 'for it is written (Gn. 2:4,5): These are the generations of the heaven and the earth, when they were created, in the day that the Lord made the heaven and the earth, and every plant of the field, before it sprang up in the earth. Therefore the day in which God made the heaven and the earth, and every plant of the field, is one and the same day').
st_cite(unus_est_primus_dies_et_tertius, 'sed caelum et terram fecit in prima die, vel potius ante omnem diem; virgultum autem agri, tertia die. Ergo unus est primus dies et tertius, et pari ratione, omnes alii', 'but He made the heaven and the earth on the first day, or rather before there was any day, but the plant of the field He made on the third day. Therefore the first and third days are but one day, and for a like reason all the rest').
st_cite(qui_vivit_in_aeternum_creavit_omnia_simul, 'Eccli. XVIII, dicitur, qui vivit in aeternum, creavit omnia simul', 'it is said (Ecclus. 18:1): He that liveth for ever, created all things together').
st_cite(plures_dies_non_sunt_simul, 'sed hoc non esset, si dies horum operum essent plures, quia plures dies non sunt simul', 'but this would not be the case if the days of these works were more than one').
st_cite(si_septima_dies_est_alia_illam_non_fecerit, 'die septimo cessavit Deus a novis operibus condendis. Si ergo septima dies est alia ab aliis diebus, sequitur quod illam diem non fecerit', 'on the seventh day God ceased from all new works. If, then, the seventh day is distinct from the other days, it follows that He did not make that day').
st_cite(quod_deus_non_fecerit_diem_septimum_est_inconveniens, '(implicitum:) Deus fecit diem septimum; aliter enim sequeretur quod est inconveniens', '(implicitum:) God made the seventh day; otherwise there would follow what is not admissible').
st_cite(totum_opus_unius_diei_in_instanti_perfecit, 'totum opus quod uni diei adscribitur, in instanti perfecit, cum in singulis operibus dicatur, dixit, et factum est', 'the entire work ascribed to one day God perfected in an instant, for with each work are the words (God) said, and it was done').
st_cite(in_residua_parte_diei_cessasset_quod_esset_superfluum, 'si igitur sequens opus in diem alium reservasset, sequeretur quod in residua parte illius diei cessasset ab opere, quod esset superfluum', 'if, then, He had kept back His next work to another day, it would follow that for the remainder of a day He would have ceased from working and left it vacant, which would be superfluous').
st_cite(factum_est_vespere_et_mane_dies_secundus, 'sed contra est quod Gen. I dicitur, factum est vespere et mane dies secundus, et dies tertius, et sic de aliis', 'it is written (Gn. 1), The evening and the morning were the second day, the third day, and so on').
st_cite(secundum_et_tertium_dici_non_potest_ubi_est_unum_tantum, 'secundum autem et tertium dici non potest, ubi est unum tantum', 'but where there is a second and third there are more than one').
st_cite(distinguitur_dies_secundum_naturalem_ordinem_rerum_cognitarum, 'nam secundum Augustinum, per diem intelligitur cognitio mentis angelicae ... Et sic distinguitur dies secundum naturalem ordinem rerum cognitarum, non secundum successionem cognitionis, aut secundum successionem productionis rerum', 'for Augustine understands by the word day, the knowledge in the mind of the angels ... So the distinction of days denotes the natural order of the things known, and not a succession in the knowledge acquired, or in the things produced').
st_cite(primus_dies_cognitio_primi_operis, 'ut sic primus dies sit cognito primi divini operis, secundus dies cognitio secundi operis, et sic de aliis', 'and hence, according to him, the first day denotes their knowledge of the first of the Divine works, the second day their knowledge of the second work, and similarly with the rest').
st_cite(per_istos_dies_ostenditur_successio_dierum_temporalium, 'secundum vero alios, per istos dies et successio dierum temporalium ostenditur, et successio productionis rerum', 'in the opinion of the others, however, the days signify a succession both in time, and in the things produced').
st_cite(successio_dierum_ostendit_ordinem, '(implicitum:) ubi est successio dierum, dies ordine distinguuntur ut primus, secundus et tertius', '(implicitum:) where there is a succession of days, the days are distinguished in order as first, second and third').
st_cite(non_cessavit_a_propagandis_quibusdam_ex_aliis, 'in die septimo cessavit Deus a novis operibus condendis, non autem a propagandis quibusdam ex aliis', 'on the seventh day God ceased from making new things, but not from providing for their increase').
st_cite(ad_propagationem_pertinet_quod_alii_dies_succedunt, 'ad quam propagationem pertinet quod post primum diem alii succedunt', 'and to this latter work it belongs that the first day is succeeded by other days').
st_cite(ut_ordo_servaretur_diversis_statibus_diversi_dies, 'non est ex impotentia Dei, quasi indigentis tempore ad operandum, quod omnia non sunt simul distincta et ornata, sed ut ordo servaretur in rerum institutione. Et ideo oportuit ut diversis statibus mundi diversi dies deservirent', 'all things were not distinguished and adorned together, not from a want of power on God''s part, as requiring time in which to work, but that due order might be observed in the instituting of the world. Hence it was fitting that different days should be assigned to the different states of the world').
st_cite(semper_per_sequens_opus_novus_status_additus, 'semper autem per sequens opus novus perfectionis status mundo est additus', 'as each succeeding work added to the world a fresh state of perfection').
st_cite(non_ex_impotentia_dei_indigentis_tempore, '(implicitum:) totum opus quod uni diei adscribitur, Deus in instanti perfecit', '(implicitum:) the entire work ascribed to one day God perfected in an instant').

%   ================================================================
%   a.3  Utrum Scriptura utatur convenientibus verbis ad exprimendum
%        opera sex dierum.

%   No sed contra and no respondeo: St Thomas answers the seven
%   objections one by one ("Respondeo dicendum ad primum"), so each
%   reply carries its own argument.

ratio(st(i, 74, 3), obj(1),
      [ omnia_per_ipsum_facta_sunt - prop(a, descriptio_creationis, an_account_of_a_work_made_by_the_word_of_god),
        debuit_fieri_mentio_de_verbo_dei - prop(e, an_account_of_a_work_made_by_the_word_of_god, fitting_without_the_words_god_said) ],
      prop(e, descriptio_creationis, fitting_without_the_words_god_said)).
ratio(st(i, 74, 3), obj(2),
      [ aqua_creata_non_commemoratur - prop(a, descriptio_creationis, an_account_not_naming_the_creation_of_water),
        insufficienter_rerum_creatio_describitur - prop(e, an_account_not_naming_the_creation_of_water, sufficiently_described_in_scripture) ],
      prop(e, descriptio_creationis, sufficiently_described_in_scripture)).
ratio(st(i, 74, 3), obj(3),
      [ vidit_deus_cuncta_quae_fecerat - prop(a, descriptio_creationis_et_secundae_diei, an_account_of_works_god_saw_to_be_very_good),
        in_singulis_operibus_debuit_dici_vidit_deus - prop(e, an_account_of_works_god_saw_to_be_very_good, fitting_without_the_words_god_saw_that_it_was_good) ],
      prop(e, descriptio_creationis_et_secundae_diei, fitting_without_the_words_god_saw_that_it_was_good)).
ratio(st(i, 74, 3), obj(4),
      [ spiritus_dei_est_deus - prop(a, spiritus_dei, a_spirit_that_is_god),
        deo_non_competit_ferri_nec_situm_habere - prop(e, a_spirit_that_is_god, fittingly_said_to_be_borne_over_the_waters) ],
      prop(e, spiritus_dei, fittingly_said_to_be_borne_over_the_waters)).
ratio(st(i, 74, 3), obj(5),
      [ postquam_dictum_est_factum_est_subditur_fecit - prop(a, additio_verbi_fecit, a_saying_that_god_made_what_was_already_made),
        nullus_facit_quod_iam_factum_est - prop(e, a_saying_that_god_made_what_was_already_made, fittingly_made) ],
      prop(e, additio_verbi_fecit, fittingly_made)).
ratio(st(i, 74, 3), obj(6),
      [ sunt_plures_partes_diei - prop(a, divisio_diei_per_vespere_et_mane, a_division_leaving_out_other_parts_of_the_day),
        vespere_et_mane_non_sufficienter_dividunt_diem - prop(e, a_division_leaving_out_other_parts_of_the_day, fittingly_made) ],
      prop(e, divisio_diei_per_vespere_et_mane, fittingly_made)).
ratio(st(i, 74, 3), obj(7),
      [ secundo_et_tertio_non_correspondet_unum - prop(a, dictio_dies_unus, a_word_not_answering_to_second_and_third),
        debuit_dici_dies_primus - prop(e, a_word_not_answering_to_second_and_third, fittingly_used) ],
      prop(e, dictio_dies_unus, fittingly_used)).
%   Ad 1: for Augustine the Son is named in creation too, but as the
%   Principle, "in principio creavit Deus", creation being the
%   production of formless matter; in distinction and adornment, which
%   are formation, as the Word, like the form of art in the artificer's
%   mind.  For Basil, "God said" imports a command, and the creature to
%   obey had first to be produced.
ratio(st(i, 74, 3), ad(1),
      [ in_creatione_commemoratur_filius_ut_principium - prop(a, descriptio_creationis, an_account_naming_the_son_as_the_principle_in_which_god_created),
        prius_oportuit_produci_creaturam_quae_obediret - prop(a, an_account_naming_the_son_as_the_principle_in_which_god_created, fitting_without_the_words_god_said),
        persona_filii_commemoratur_in_prima_creatione - prop(a, descriptio_creationis, an_account_of_a_work_made_by_the_word_of_god) ],
      prop(a, descriptio_creationis, fitting_without_the_words_god_said)).
%   Ad 2: for Augustine "heaven" is the formless spiritual nature and
%   "earth" the formless matter of all bodies, so no creature is left
%   out; for Basil heaven and earth are the extremes, from which the
%   means are understood; for others "earth" commonly comprehends all
%   four elements in Scripture.
ratio(st(i, 74, 3), ad(2),
      [ nulla_creatura_est_praetermissa - prop(a, descriptio_creationis, an_account_in_which_no_creature_is_left_out),
        ubi_nulla_creatura_praetermittitur_sufficienter_describitur - prop(a, an_account_in_which_no_creature_is_left_out, sufficiently_described_in_scripture) ],
      prop(a, descriptio_creationis, sufficiently_described_in_scripture)).
%   Ad 3: in the work of creation something answers to "God saw that it
%   was good": the Holy Ghost is love, and God loves His creature that
%   it may be and that it may endure; that it might be, the Spirit was
%   borne over the water, that it might endure, "God saw that it was
%   good".  On the second day it is not said, since the distinction of
%   the waters begun then is finished on the third; or because it is not
%   manifest to the people; or because the firmament is the cloudy air,
%   not a lasting part of the universe (Rabbi Moses's three reasons).
ratio(st(i, 74, 3), ad(3),
      [ in_opere_creationis_ponitur_aliquid_correspondens - prop(a, descriptio_creationis_et_secundae_diei, an_account_in_which_the_approval_is_answered_by_the_spirit_or_given_with_the_third_day),
        quod_ponitur_in_tertia_die_refertur_etiam_ad_secundam - prop(a, an_account_in_which_the_approval_is_answered_by_the_spirit_or_given_with_the_third_day, fitting_without_the_words_god_saw_that_it_was_good),
        vidit_deus_cuncta_conceditur - prop(a, descriptio_creationis_et_secundae_diei, an_account_of_works_god_saw_to_be_very_good) ],
      prop(a, descriptio_creationis_et_secundae_diei, fitting_without_the_words_god_saw_that_it_was_good)).
%   Ad 4: Rabbi Moses takes the spirit of the Lord for the air or wind;
%   for the saints it is the Holy Ghost, borne over the water, the
%   formless matter (Augustine), not in place but by surpassing power,
%   lest God be thought to love His works from need; or, for Basil,
%   cherishing the nature of the waters, as a hen broods.
ratio(st(i, 74, 3), ad(4),
      [ non_superfertur_loco_sed_praeexcellente_potentia - prop(a, spiritus_dei, borne_over_not_in_place_but_by_surpassing_power),
        ne_deus_propter_indigentiam_amare_putaretur - prop(a, borne_over_not_in_place_but_by_surpassing_power, fittingly_said_to_be_borne_over_the_waters) ],
      prop(a, spiritus_dei, fittingly_said_to_be_borne_over_the_waters)).
%   Ad 5: for Augustine "let it be made", "it was made" and "He made"
%   mark the being of things in the Word, in the angelic mind and in
%   their own nature; for the others, "it was made" imports the
%   completion of the work, and it had to be added how it was made,
%   chiefly against those who said that all visible things were made by
%   the angels: so it is added that God Himself made it.
ratio(st(i, 74, 3), ad(5),
      [ oportuit_ut_subderetur_quomodo_factum_fuit - prop(a, additio_verbi_fecit, a_saying_how_the_work_was_done),
        subditur_quod_ipse_deus_fecit - prop(a, a_saying_how_the_work_was_done, fittingly_made),
        dicere_quomodo_factum_sit_non_est_facere_iam_factum - prop(e, a_saying_how_the_work_was_done, a_saying_that_god_made_what_was_already_made) ],
      prop(a, additio_verbi_fecit, fittingly_made)).
%   Ad 6: for Augustine evening and morning are the evening and morning
%   knowledge of the angels; for Basil the whole time is named from its
%   chief part, the day, and evening and morning are put as the terms of
%   the day, or as the beginnings of night and day; and where the first
%   distinction of things is told, it was fitting that only the
%   beginnings of times be marked.
ratio(st(i, 74, 3), ad(6),
      [ vespere_et_mane_ponuntur_ut_termini_diei - prop(a, divisio_diei_per_vespere_et_mane, a_naming_of_the_terms_or_beginnings_of_the_day),
        congruum_fuit_ut_sola_principia_temporum_designarentur - prop(a, a_naming_of_the_terms_or_beginnings_of_the_day, fittingly_made) ],
      prop(a, divisio_diei_per_vespere_et_mane, fittingly_made)).
%   Ad 7: "one day" is said at the first institution of the day to mark
%   that the space of twenty-four hours makes one day, prefiguring the
%   measure of the natural day; or that the day is completed by the sun's
%   return to one and the same point; or that after seven days there is
%   a return to the first, which is one with the eighth (Basil's three
%   reasons).
ratio(st(i, 74, 3), ad(7),
      [ per_hoc_quod_dicitur_unus_praefigitur_mensura_diei - prop(a, dictio_dies_unus, a_word_prefiguring_the_measure_of_the_natural_day),
        has_tres_rationes_basilius_assignat - prop(a, a_word_prefiguring_the_measure_of_the_natural_day, fittingly_used) ],
      prop(a, dictio_dies_unus, fittingly_used)).

solutio(st(i, 74, 3), 1, nego(debuit_fieri_mentio_de_verbo_dei)).
solutio(st(i, 74, 3), 2, distinguo(aqua_creata_non_commemoratur, sensus(expresse_sub_proprio_nomine), sensus(sub_nomine_caeli_et_terrae_implicite))).
solutio(st(i, 74, 3), 3, nego(in_singulis_operibus_debuit_dici_vidit_deus)).
solutio(st(i, 74, 3), 4, distinguo(deo_non_competit_ferri_nec_situm_habere, sensus(ferri_secundum_locum_vel_situm), sensus(superferri_praeexcellente_potentia))).
solutio(st(i, 74, 3), 5, nego(postquam_dictum_est_factum_est_subditur_fecit)).
solutio(st(i, 74, 3), 6, distinguo(vespere_et_mane_non_sufficienter_dividunt_diem, sensus(si_ponantur_ut_partes_diei_enumerandae), sensus(si_ponantur_ut_termini_vel_principia_temporum))).
solutio(st(i, 74, 3), 7, distinguo(debuit_dici_dies_primus, sensus(si_solus_ordo_dierum_designaretur), sensus(si_designetur_mensura_diei_naturalis))).

st_cite(omnia_per_ipsum_facta_sunt, 'sicut enim lux et firmamentum et huiusmodi opera per Dei verbum sunt facta, ita caelum et terra, quia omnia per ipsum facta sunt, ut dicitur Ioan. I', 'for as light, the firmament, and other similar works were made by the Word of God, so were the heaven and the earth. For all things were made by Him (Jn. 1:3)').
st_cite(debuit_fieri_mentio_de_verbo_dei, 'ergo in creatione caeli et terrae debuit fieri mentio de verbo Dei, sicut in aliis operibus', 'therefore in the creation of heaven and earth, as in the other works, mention should have been made of the Word of God').
st_cite(aqua_creata_non_commemoratur, 'aqua est creata a Deo, quae tamen creata non commemoratur', 'the water was created by God, yet its creation is not mentioned').
st_cite(insufficienter_rerum_creatio_describitur, 'insufficienter ergo rerum creatio describitur', 'therefore the creation of the world is not sufficiently described').
st_cite(vidit_deus_cuncta_quae_fecerat, 'sicut dicitur Gen. I, vidit Deus cuncta quae fecerat, et erant valde bona', 'it is said (Gn. 1:31): God saw all the things that He had made, and they were very good').
st_cite(in_singulis_operibus_debuit_dici_vidit_deus, 'in singulis ergo operibus debuit dici, vidit Deus quod esset bonum. Inconvenienter ergo praetermittitur in opere creationis, et in opere secundae diei', 'it ought, then, to have been said of each work, God saw that it was good. The omission, therefore, of these words in the work of creation and in that of the second day, is not fitting').
st_cite(spiritus_dei_est_deus, 'spiritus Dei est Deus', 'the Spirit of God is God Himself').
st_cite(deo_non_competit_ferri_nec_situm_habere, 'Deo autem non competit ferri, nec situm habere. Inconvenienter ergo dicitur quod spiritus Dei ferebatur super aquas', 'but it does not befit God to move and to occupy place. Therefore the words, The Spirit of God moved over the waters, are unbecoming').
st_cite(postquam_dictum_est_factum_est_subditur_fecit, 'postquam dictum est, dixit Deus, fiat firmamentum, et factum est ita, subditur, et fecit Deus firmamentum. Et similiter in aliis operibus', 'to the words, God said: Let the firmament be made ... and it was so, it is superfluous to add, God made the firmament. And the like is to be said of other works').
st_cite(nullus_facit_quod_iam_factum_est, 'nullus facit quod iam factum est', 'what is already made is not made over again').
st_cite(sunt_plures_partes_diei, 'cum sint plures partes diei', 'since the day has many parts').
st_cite(vespere_et_mane_non_sufficienter_dividunt_diem, 'vespere et mane non sufficienter dividunt diem ... Ergo inconvenienter dicitur quod factum est vespere et mane dies secundus, vel tertius', 'evening and morning do not sufficiently divide the day ... Therefore the words, The evening and morning were the second day or, the third day, are not suitable').
st_cite(secundo_et_tertio_non_correspondet_unum, 'secundo et tertio non convenienter correspondet unum, sed primum', 'first, not one, corresponds to second and third').
st_cite(debuit_dici_dies_primus, 'debuit ergo dici, factum est vespere et mane dies primus, ubi dicitur dies unus', 'it should therefore have been said that, The evening and the morning were the first day, rather than one day').
st_cite(in_creatione_commemoratur_filius_ut_principium, 'in creatione autem commemoratur filius ut principium, cum dicitur, in principio creavit Deus, quia per creationem intelligitur productio informis materiae', 'in the creation the Son is mentioned as the beginning, by the words, In the beginning God created, since by creation is understood the production of formless matter').
st_cite(prius_oportuit_produci_creaturam_quae_obediret, 'Basilius enim dicit quod per hoc quod dicitur, dixit Deus, importatur divinum imperium. Prius autem oportuit produci creaturam quae obediret, quam fieri mentionem de divino imperio', 'and therefore Basil says (Hom. ii, iii in Hexaem.) that the words, God said, signify a Divine command. Such a command, however, could not have been given before creatures had been produced that could obey it').
st_cite(persona_filii_commemoratur_in_prima_creatione, 'secundum Augustinum, persona filii commemoratur tam in prima rerum creatione, quam in rerum distinctione et ornatu; aliter tamen et aliter', 'according to Augustine (Gen. ad lit. i, 4), the person of the Son is mentioned both in the first creation of the world, and in its distinction and adornment, but differently in either place').
st_cite(nulla_creatura_est_praetermissa, 'secundum Augustinum, per caelum intelligitur spiritualis natura informis; per terram autem materia informis omnium corporum. Et sic nulla creatura est praetermissa', 'according to Augustine (De Civ. Dei ix, 33), by the heaven is understood the formless spiritual nature, and by the earth, the formless matter of all corporeal things, and thus no creature is omitted').
st_cite(ubi_nulla_creatura_praetermittitur_sufficienter_describitur, '(implicitum:) ubi nulla creatura praetermittitur, sufficienter rerum creatio describitur; alii vero dicunt quod sub nomine terrae comprehendere solet Scriptura omnia quatuor elementa', '(implicitum:) where no creature is omitted, the creation of things is sufficiently described; and others say that under the word, earth, Scripture is accustomed to include all the four elements').
st_cite(in_opere_creationis_ponitur_aliquid_correspondens, 'in opere creationis ponitur aliquid correspondens ei quod dicitur in opere distinctionis et ornatus, vidit Deus hoc vel illud esse bonum ... In opere vero secundae diei non ponitur, vidit Deus quod esset bonum, quia opus distinctionis aquarum tunc inchoatur, et in tertio die perficitur', 'in the account of the creation there is found something to correspond to the words, God saw that it was good, used in the work of distinction and adornment ... And if the words, God saw that it was good, are not said of the work of the second day, this is because the work of distinguishing the waters was only begun on that day, but perfected on the third').
st_cite(quod_ponitur_in_tertia_die_refertur_etiam_ad_secundam, 'unde quod ponitur in tertia die, refertur etiam ad secundam', 'hence these words, that are said of the third day, refer also to the second').
st_cite(vidit_deus_cuncta_conceditur, '(implicitum:) vidit Deus cuncta quae fecerat, et erant valde bona', '(implicitum:) God saw all the things that He had made, and they were very good').
st_cite(non_superfertur_loco_sed_praeexcellente_potentia, 'secundum sanctos, per spiritum domini intelligitur spiritus sanctus. Qui dicitur superferri aquae ... non enim superfertur loco, sed praeexcellente potentia, ut Augustinus dicit', 'but according to the holy writers, the Spirit of the Lord signifies the Holy Ghost, Who is said to move over the water ... since that movement is not one of place, but of pre-eminent power, as Augustine says (Gen. ad lit. i, 7)').
st_cite(ne_deus_propter_indigentiam_amare_putaretur, 'ne facienda opera sua propter indigentiae necessitatem putaretur Deus amare, indigentiae enim amor rebus quas diligit subiicitur', 'lest it should be supposed that God loved of necessity the works He was to produce, as though He stood in need of them. For love of that kind is subject to, not superior to, the object of love').
st_cite(oportuit_ut_subderetur_quomodo_factum_fuit, 'oportuit autem ut subderetur quomodo factum fuit, praecipue propter illos qui dixerunt omnia visibilia per Angelos facta', 'but as it was necessary, for the sake of those especially who have asserted that all visible things were made by the angels, to mention how things were made').
st_cite(subditur_quod_ipse_deus_fecit, 'et ideo ad hoc removendum, subditur quod ipse Deus fecit', 'it is added, in order to remove that error, that God Himself made them').
st_cite(dicere_quomodo_factum_sit_non_est_facere_iam_factum, '(implicitum:) quod subditur quomodo factum fuit, non dicit Deum facere quod iam factum est, cum per hoc quod dicit, factum est, importetur complementum operis', '(implicitum:) what is added to tell how it was made does not say that God made what was already made, since the words it was made signify the completion of the work').
st_cite(vespere_et_mane_ponuntur_ut_termini_diei, 'vespere autem et mane ponuntur ut termini diei; cuius mane est principium, sed vespere finis. Vel quia per vespere designatur principium noctis, per mane principium diei', 'but the evening and the morning are mentioned as being the ends of the day, since day begins with morning and ends with evening, or because evening denotes the beginning of night, and morning the beginning of day').
st_cite(congruum_fuit_ut_sola_principia_temporum_designarentur, 'congruum autem fuit, ut ubi commemoratur prima distinctio rerum, sola principia temporum designarentur', 'it seems fitting, also, that where the first distinction of creatures is described, divisions of time should be denoted only by what marks their beginning').
st_cite(per_hoc_quod_dicitur_unus_praefigitur_mensura_diei, 'dicitur unus dies in prima diei institutione, ad designandum quod viginti quatuor horarum spatia pertinent ad unum diem. Unde per hoc quod dicitur unus, praefigitur mensura diei naturalis', 'the words one day are used when day is first instituted, to denote that one day is made up of twenty-four hours. Hence, by mentioning one, the measure of a natural day is fixed').
st_cite(has_tres_rationes_basilius_assignat, 'vel propter hoc, ut significaret diem consummari per reditum solis ad unum et idem punctum. Vel quia completo septenario dierum, reditur ad primum diem, qui est unus cum octavo. Et has tres rationes Basilius assignat', 'another reason may be to signify that a day is completed by the return of the sun to the point from which it commenced its course. And yet another, because at the completion of a week of seven days, the first day returns which is one with the eighth day. The three reasons assigned above are those given by Basil').
