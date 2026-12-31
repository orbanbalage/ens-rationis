/*  summa/prima_pars/q070.pl -- I q.70, De opere ornatus, quantum ad
    quartum diem: the arguments of the three articles.

    The work of adornment answers to the three days of distinction:
    what moves in the heaven, in the air and water, and on the earth.
    So the lights, which move in the heaven to adorn it, are fittingly
    produced on the fourth day, the first day of adornment (a.1).  The
    cause of their production is fittingly described, for Moses, to
    draw the people from idolatry, touched only their service to men:
    for sight, for the changes of the seasons, and as signs of the
    weather (a.2).  The heavenly bodies are not living beings as plants
    and animals are, but only equivocally: no operation of the soul
    needs such a body, and the spiritual substance that moves them is
    united to them by contact of power, as mover to moved (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum luminaria sint producta quarta die.

conclusio(st(i, 70, 1), prop(a, productio_luminarium, fittingly_placed_on_the_fourth_day)).

ratio(st(i, 70, 1), obj(1),
      [ si_quarta_die_tunc_formas_acceperunt - if(prop(a, productio_luminarium, fittingly_placed_on_the_fourth_day), prop(a, productio_luminarium, a_giving_of_substantial_forms_to_matter_existing_before)),
        eorum_materia_non_potest_esse_absque_formis - prop(e, productio_luminarium, a_giving_of_substantial_forms_to_matter_existing_before) ],
      prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)).
ratio(st(i, 70, 1), obj(2),
      [ luminaria_sunt_quasi_vasa_luminis - prop(a, productio_luminarium, the_production_of_light),
        lux_est_facta_prima_die - prop(a, the_production_of_light, owed_to_the_first_day),
        ergo_luminaria_fieri_debuerunt_prima_die - if(prop(a, productio_luminarium, owed_to_the_first_day), prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)) ],
      prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)).
ratio(st(i, 70, 1), obj(3),
      [ productio_plantarum_simul_describitur_cum_formatione_terrae - prop(a, productio_plantarum, described_with_the_formation_of_the_body_it_is_fixed_in),
        sicut_plantae_in_terra_ita_luminaria_in_firmamento - if(prop(a, productio_plantarum, described_with_the_formation_of_the_body_it_is_fixed_in), prop(a, productio_luminarium, described_with_the_firmament_made_on_the_second_day)),
        ergo_luminaria_secunda_die - if(prop(a, productio_luminarium, described_with_the_firmament_made_on_the_second_day), prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)) ],
      prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)).
ratio(st(i, 70, 1), obj(4),
      [ luminaria_sunt_causae_plantarum - prop(a, productio_luminarium, the_production_of_the_causes_of_plants),
        naturali_ordine_causa_praecedit_effectum - prop(a, the_production_of_the_causes_of_plants, owed_a_place_before_the_production_of_plants),
        ergo_luminaria_tertia_die_vel_ante - if(prop(a, productio_luminarium, owed_a_place_before_the_production_of_plants), prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)) ],
      prop(e, productio_luminarium, fittingly_placed_on_the_fourth_day)).
ratio(st(i, 70, 1), obj(5),
      [ multae_stellae_sunt_luna_maiores - prop(e, luna, one_of_the_two_greatest_lights),
        duo_magna_luminaria_sunt_maxima - prop(a, one_of_the_two_great_lights, one_of_the_two_greatest_lights) ],
      prop(e, luna, one_of_the_two_great_lights)).
ratio(st(i, 70, 1), sed_contra,
      [ sufficit_auctoritas_scripturae_de_luminaribus - prop(a, productio_luminarium, fittingly_placed_on_the_fourth_day) ],
      prop(a, productio_luminarium, fittingly_placed_on_the_fourth_day)).
%   Adornment is of what is distinct from the heaven and the earth, as
%   clothing is to a man; and since distinction is most manifest by local
%   movement, to adornment belongs the production of what moves in the
%   heaven and on the earth.  As the three things created were formed on
%   the three days of distinction, so on the first day of adornment, the
%   fourth, the lights are produced, which move in the heaven, to adorn
%   it.
ratio(st(i, 70, 1), respondeo,
      [ luminaria_moventur_in_caelo - prop(a, productio_luminarium, the_production_of_things_moving_in_the_heaven),
        ad_opus_ornatus_pertinet_productio_rerum_quae_habent_motum - prop(a, the_production_of_things_moving_in_the_heaven, the_adornment_of_the_heaven),
        primo_die_ornatus_qui_est_quartus - prop(a, the_adornment_of_the_heaven, fittingly_placed_on_the_fourth_day) ],
      prop(a, productio_luminarium, fittingly_placed_on_the_fourth_day)).
%   Ad 1: for Augustine there is no succession of time; for those who
%   make the heavenly bodies of the four elements, they were formed from
%   matter already existing; for those who hold them incorruptible by
%   nature, their substance was created at the beginning, formless, and
%   is now formed, not by a substantial form, but by the conferring of a
%   determinate power.
ratio(st(i, 70, 1), ad(1),
      [ formatur_per_collationem_determinatae_virtutis - prop(a, productio_luminarium, a_formation_by_the_conferring_of_a_determinate_power),
        non_quidem_forma_substantiali - prop(e, a_formation_by_the_conferring_of_a_determinate_power, a_giving_of_substantial_forms_to_matter_existing_before) ],
      prop(e, productio_luminarium, a_giving_of_substantial_forms_to_matter_existing_before)).
%   Ad 3: for Ptolemy the lights are not fixed in the spheres, and "He
%   set them" means He bade them be there (Chrysostom); for Aristotle
%   they are fixed, but Moses follows what appears to sense.  And if the
%   firmament of the second day is other than the one in which the stars
%   are set, the objection ceases: the lower part was made on the second
%   day, and on the fourth the stars were set in the higher.
ratio(st(i, 70, 1), ad(3),
      [ in_firmamento_posita_sunt_sidera_quantum_ad_superiorem_partem - prop(a, productio_luminarium, a_setting_of_the_stars_in_the_higher_firmament),
        firmamentum_factum_est_secunda_die_quantum_ad_inferiorem_partem - prop(e, a_setting_of_the_stars_in_the_higher_firmament, described_with_the_firmament_made_on_the_second_day) ],
      prop(e, productio_luminarium, described_with_the_firmament_made_on_the_second_day)).
%   Ad 5: they are called great not so much in quantity as in efficacy
%   and power; for though other stars are greater in bulk than the moon,
%   the moon's effect is more felt in this lower world.
ratio(st(i, 70, 1), ad(5),
      [ effectus_lunae_magis_sentitur_in_inferioribus - prop(a, luna, a_light_whose_effect_is_more_felt_in_this_lower_world),
        dicuntur_magna_efficacia_et_virtute - prop(a, a_light_whose_effect_is_more_felt_in_this_lower_world, one_of_the_two_great_lights) ],
      prop(a, luna, one_of_the_two_great_lights)).

solutio(st(i, 70, 1), 1, nego(si_quarta_die_tunc_formas_acceperunt)).
%   Ad 2: for Augustine the light of the first day was spiritual, this
%   is corporeal; or, if that was corporeal, it was light in its common
%   nature, and on the fourth day the lights received a determinate power
%   to determinate effects (Dionysius: the sun's light, at first
%   formless, was formed on the fourth day).
solutio(st(i, 70, 1), 2, distinguo(luminaria_sunt_quasi_vasa_luminis, sensus(ut_lux_determinatae_virtutis_ad_determinatos_effectus), sensus(ut_lux_secundum_communem_lucis_naturam))).
solutio(st(i, 70, 1), 3, nego(sicut_plantae_in_terra_ita_luminaria_in_firmamento)).
%   Ad 4: the plants are put before the lights to exclude idolatry, for
%   those who believe the lights gods say the plants have their first
%   origin from them (Basil); yet the lights cooperate in producing the
%   plants by their movements, as the husbandman does (Chrysostom).
solutio(st(i, 70, 1), 4, distinguo(luminaria_sunt_causae_plantarum, sensus(ut_causarum_cooperantium_sicut_agricola), sensus(ut_causarum_a_quibus_plantae_primordialem_originem_habent))).
solutio(st(i, 70, 1), 5, distinguo(multae_stellae_sunt_luna_maiores, sensus(secundum_quantitatem), sensus(secundum_efficaciam_et_virtutem))).

st_cite(si_quarta_die_tunc_formas_acceperunt, '(implicitum:) si luminaria quarta die facta sunt, eorum formae tunc materiae prius existenti datae sunt', '(implicitum:) if the lights were produced on the fourth day, their forms were then given to a matter that existed before').
st_cite(eorum_materia_non_potest_esse_absque_formis, 'luminaria enim sunt corpora incorruptibilia naturaliter. Ergo eorum materia non potest esse absque formis eorum. Sed eorum materia producta est in opere creationis, ante omnem diem. Ergo et eorum formae', 'for the heavenly luminaries are by nature incorruptible bodies: wherefore their matter cannot exist without their form. But as their matter was produced in the work of creation, before there was any day, so therefore were their forms').
st_cite(luminaria_sunt_quasi_vasa_luminis, 'luminaria sunt quasi vasa luminis', 'the luminaries are, as it were, vessels of light').
st_cite(lux_est_facta_prima_die, 'sed lux est facta prima die', 'but light was made on the first day').
st_cite(ergo_luminaria_fieri_debuerunt_prima_die, 'ergo luminaria fieri debuerunt prima die, et non quarta', 'the luminaries, therefore, should have been made on the first day, not on the fourth').
st_cite(productio_plantarum_simul_describitur_cum_formatione_terrae, 'sed productio plantarum simul describitur cum formatione terrae, cui inhaerent', 'but plants are described as produced when the earth, to which they are attached, received its form').
st_cite(sicut_plantae_in_terra_ita_luminaria_in_firmamento, 'sicut plantae fixae sunt in terra, ita luminaria fixa sunt in firmamento, unde Scriptura dicit quod posuit ea in firmamento', 'the lights are fixed in the firmament, as plants are fixed in the earth. For, the Scripture says: He set them in the firmament').
st_cite(ergo_luminaria_secunda_die, 'ergo et productio luminarium simul debuit poni, secunda die, cum productione firmamenti', 'the lights, therefore, should have been produced at the same time as the firmament, that is to say, on the second day').
st_cite(luminaria_sunt_causae_plantarum, 'sol et luna et alia luminaria sunt causae plantarum', 'plants are an effect of the sun, moon, and other heavenly bodies').
st_cite(naturali_ordine_causa_praecedit_effectum, 'sed naturali ordine causa praecedit effectum', 'now, cause precedes effect in the order of nature').
st_cite(ergo_luminaria_tertia_die_vel_ante, 'ergo luminaria non debuerunt fieri quarta die, sed tertia vel ante', 'the lights, therefore, ought not to have been produced on the fourth day, but on the third day').
st_cite(multae_stellae_sunt_luna_maiores, 'multae stellae, secundum astrologos, sunt luna maiores', 'as astronomers say, there are many stars larger than the moon').
st_cite(duo_magna_luminaria_sunt_maxima, '(implicitum:) quod est ex duobus magnis luminaribus unum, est ex duobus maximis unum; non ergo tantum sol et luna debuerunt poni duo magna luminaria', '(implicitum:) one of the two great lights is one of the two greatest; therefore the sun and the moon alone are not correctly described as the two great lights').
st_cite(sufficit_auctoritas_scripturae_de_luminaribus, 'sed in contrarium sufficit auctoritas Scripturae', 'suffices the authority of Scripture').
st_cite(luminaria_moventur_in_caelo, 'et similiter in opere ornatus, primo die, qui est quartus, producuntur luminaria, quae moventur in caelo, ad ornatum ipsius', 'so also is it in the work of adornment; on the first day of this work, which is the fourth of creation, are produced the lights, to adorn the heaven by their movements').
st_cite(ad_opus_ornatus_pertinet_productio_rerum_quae_habent_motum, 'ornatus vero ad ea quae sunt a caelo et terra distincta ... Distinctio autem aliquorum maxime manifestatur per motum localem, quo ab invicem separantur. Et ideo ad opus ornatus pertinet productio illarum rerum quae habent motum in caelo et in terra', 'but the adornment, those that are extrinsic ... Now just as distinction of certain things is made most evident by their local movement, as separating one from another; so the work of adornment is set forth by the production of things having movement in the heavens, and upon the earth').
st_cite(primo_die_ornatus_qui_est_quartus, 'de tribus fit mentio in creatione, scilicet de caelo et aqua et terra. Et haec tria etiam formantur per opus distinctionis tribus diebus ... Et similiter in opere ornatus, primo die, qui est quartus, producuntur luminaria', 'three things are recorded as created, namely, the heaven, the water, and the earth; and these three received their form from the three days work of distinction ... So also is it in the work of adornment; on the first day of this work, which is the fourth of creation, are produced the lights').
st_cite(formatur_per_collationem_determinatae_virtutis, 'oportet dicere quod substantia luminarium a principio fuit creata; sed prius erat informis, et nunc formatur', 'the answer must be that the lights were substantially created at the beginning, but that their substance, at first formless, is formed on this day').
st_cite(non_quidem_forma_substantiali, 'non quidem forma substantiali, sed per collationem determinatae virtutis', 'by receiving not its substantial form, but a determination of power').
st_cite(in_firmamento_posita_sunt_sidera_quantum_ad_superiorem_partem, 'in firmamento autem posita sunt sidera quarta die, quantum ad superiorem partem', 'and on the fourth the stars were fixed in the higher firmament').
st_cite(firmamentum_factum_est_secunda_die_quantum_ad_inferiorem_partem, 'nam firmamentum factum est secunda die, quantum ad inferiorem partem', 'if we admit a higher and a lower firmament, the lower will be that which was made on the second day').
st_cite(effectus_lunae_magis_sentitur_in_inferioribus, 'quia etsi aliae stellae sint maiores quantitate quam luna, tamen effectus lunae magis sentitur in istis inferioribus', 'for though the stars be of greater bulk than the moon, yet the influence of the moon is more perceptible to the senses in this lower world').
st_cite(dicuntur_magna_efficacia_et_virtute, 'dicuntur duo luminaria magna non tam quantitate, quam efficacia et virtute', 'the two lights are called great, not so much with regard to their dimensions as to their influence and power').

%   ================================================================
%   a.2  Utrum causa productionis luminarium convenienter describatur.

%   A corporeal creature may be made for its own act, for other
%   creatures, for the whole universe, or for the glory of God; Moses,
%   to recall the people from idolatry, touched only their usefulness to
%   men, which he explains as threefold.
conclusio(st(i, 70, 2), prop(a, causa_productionis_luminarium, fittingly_described)).
conclusio(st(i, 70, 2), prop(a, light_of_heaven, made_to_give_light_upon_the_earth)).
conclusio(st(i, 70, 2), prop(a, light_of_heaven, made_for_seasons_days_and_years)).
conclusio(st(i, 70, 2), prop(a, light_of_heaven, made_for_signs)).

ratio(st(i, 70, 2), obj(1),
      [ quod_in_signum_factum_est_timendum - prop(a, made_for_signs, to_be_feared_as_a_sign),
        a_signis_caeli_nolite_metuere - prop(e, light_of_heaven, to_be_feared_as_a_sign) ],
      prop(e, light_of_heaven, made_for_signs)).
ratio(st(i, 70, 2), obj(2),
      [ signum_contra_causam_dividitur - prop(e, a_cause_of_what_takes_place_here, made_for_signs),
        luminaria_sunt_causa_eorum_quae_hic_aguntur - prop(a, light_of_heaven, a_cause_of_what_takes_place_here) ],
      prop(e, light_of_heaven, made_for_signs)).
ratio(st(i, 70, 2), obj(3),
      [ distinctio_temporum_incoepit_a_primo_die - prop(a, distinctio_temporum, begun_on_the_first_day),
        non_ergo_facta_in_tempora - if(prop(a, distinctio_temporum, begun_on_the_first_day), prop(e, light_of_heaven, made_for_seasons_days_and_years)) ],
      prop(e, light_of_heaven, made_for_seasons_days_and_years)).
ratio(st(i, 70, 2), obj(4),
      [ nihil_fit_propter_vilius_se - prop(e, nobler_than_the_earth, made_to_give_light_upon_the_earth),
        luminaria_sunt_meliora_quam_terra - prop(a, light_of_heaven, nobler_than_the_earth) ],
      prop(e, light_of_heaven, made_to_give_light_upon_the_earth)).
ratio(st(i, 70, 2), obj(5),
      [ luna_non_praeest_nocti_quando_est_prima - if(prop(a, luna, made_new), prop(e, luna, made_to_rule_the_night)),
        probabile_luna_facta_prima - prop(a, luna, made_new) ],
      prop(e, luna, made_to_rule_the_night)).
ratio(st(i, 70, 2), sed_contra,
      [ in_contrarium_sufficit_auctoritas_scripturae - prop(a, causa_productionis_luminarium, fittingly_described) ],
      prop(a, causa_productionis_luminarium, fittingly_described)).
ratio(st(i, 70, 2), respondeo(1),
      [ moyses_illam_solam_causam_tetigit - prop(a, causa_productionis_luminarium, the_usefulness_of_the_lights_to_men),
        in_ministerium_cunctis_gentibus - prop(a, the_usefulness_of_the_lights_to_men, fittingly_described) ],
      prop(a, causa_productionis_luminarium, fittingly_described)).
ratio(st(i, 70, 2), respondeo(2),
      [ utilitas_quantum_ad_visum - prop(a, light_of_heaven, of_service_to_men_as_regards_sight),
        ut_luceant_et_illuminent_terram - prop(a, of_service_to_men_as_regards_sight, made_to_give_light_upon_the_earth) ],
      prop(a, light_of_heaven, made_to_give_light_upon_the_earth)).
ratio(st(i, 70, 2), respondeo(3),
      [ utilitas_quantum_ad_vicissitudines_temporum - prop(a, light_of_heaven, of_service_to_men_as_regards_the_changes_of_the_seasons),
        ut_sint_in_tempora_et_dies_et_annos - prop(a, of_service_to_men_as_regards_the_changes_of_the_seasons, made_for_seasons_days_and_years) ],
      prop(a, light_of_heaven, made_for_seasons_days_and_years)).
ratio(st(i, 70, 2), respondeo(4),
      [ utilitas_quantum_ad_opportunitatem_negotiorum - prop(a, light_of_heaven, of_service_to_men_as_signs_of_the_weather),
        ut_sint_in_signa - prop(a, of_service_to_men_as_signs_of_the_weather, made_for_signs) ],
      prop(a, light_of_heaven, made_for_signs)).
%   Ad 1: the lights are set for signs of bodily changes, not of those
%   that depend on free will; and such signs are not to be feared as the
%   heathens fear the signs of heaven.
ratio(st(i, 70, 2), ad(1),
      [ luminaria_sunt_in_signa_corporalium_transmutationum - prop(a, light_of_heaven, a_sign_of_bodily_changes_not_of_what_depends_on_free_will),
        signa_corporalium_transmutationum_non_timenda - prop(e, a_sign_of_bodily_changes_not_of_what_depends_on_free_will, to_be_feared_as_a_sign) ],
      prop(e, light_of_heaven, to_be_feared_as_a_sign)).
%   Ad 2: we are sometimes led by a sensible cause to know a hidden
%   effect, and conversely; so nothing prevents a sensible cause from
%   being a sign.  Moses says "signs" rather than "causes" to take away
%   the occasion of idolatry.
ratio(st(i, 70, 2), ad(2),
      [ nihil_prohibet_causam_sensibilem_esse_signum - prop(i, a_cause_of_what_takes_place_here, made_for_signs) ],
      prop(i, a_cause_of_what_takes_place_here, made_for_signs)).
%   Ad 5: the full moon rises in the evening and sets in the morning,
%   and so rules the night; and it is probable enough that it was made
%   full, as the plants were made yielding seed, and the animals and man
%   in their perfection: for the perfect is simply prior to the
%   imperfect.  Augustine does not assert this, holding it not unfitting
%   that God made things imperfect which He afterwards perfected.
ratio(st(i, 70, 2), ad(5),
      [ probabile_luna_facta_plena - prop(a, luna, made_full),
        luna_perfecta_praeest_nocti - prop(a, made_full, made_to_rule_the_night),
        luna_plena_non_prima - prop(e, made_full, made_new) ],
      prop(a, luna, made_to_rule_the_night)).

%   Ad 1: the lights are signs of bodily changes, not of what depends
%   on free will, which the heathens feared to read in them.
solutio(st(i, 70, 2), 1, nego(quod_in_signum_factum_est_timendum)).
solutio(st(i, 70, 2), 2, nego(signum_contra_causam_dividitur)).
%   Ad 3: the common distinction of time by day and night, by the
%   diurnal movement of the whole heaven, began on the first day; the
%   special distinctions of days, seasons and years, by the special
%   movements of the stars, may be understood to have begun on the
%   fourth.
solutio(st(i, 70, 2), 3, distinguo(distinctio_temporum_incoepit_a_primo_die, sensus(de_communi_distinctione_per_diem_et_noctem), sensus(de_specialibus_distinctionibus_dierum_et_temporum_et_annorum))).
%   Ad 4: the illumination of the earth is for man, who by his soul is
%   nobler than the bodies of the lights; nor is anything against a
%   nobler creature being made for a lower, not as considered in itself,
%   but as ordained to the integrity of the universe.
solutio(st(i, 70, 2), 4, distinguo(nihil_fit_propter_vilius_se, sensus(secundum_quod_in_se_consideratur), sensus(secundum_quod_ordinatur_ad_integritatem_universi))).
solutio(st(i, 70, 2), 5, nego(probabile_luna_facta_prima)).

st_cite(quod_in_signum_factum_est_timendum, '(implicitum:) signa caeli, quae gentes timent, timenda essent, si luminaria in signa facta essent', '(implicitum:) the signs of heaven which the heathens fear would be things to be feared, were the heavenly lights made to be signs').
st_cite(a_signis_caeli_nolite_metuere, 'dicitur enim Ierem. X, a signis caeli nolite metuere, quae gentes timent', 'for it is said (Jer. 10:2): Be not afraid of the signs of heaven, which the heathens fear').
st_cite(signum_contra_causam_dividitur, 'signum contra causam dividitur', 'sign is contradistinguished from cause').
st_cite(luminaria_sunt_causa_eorum_quae_hic_aguntur, 'sed luminaria sunt causa eorum quae hic aguntur', 'but the lights are the cause of what takes place upon the earth').
st_cite(distinctio_temporum_incoepit_a_primo_die, 'distinctio temporum et dierum incoepit a primo die', 'the distinction of seasons and days began from the first day').
st_cite(non_ergo_facta_in_tempora, 'non ergo facta sunt luminaria in tempora et dies et annos, idest in horum distinctionem', 'therefore the lights were not made for seasons, and days, and years, that is, in order to distinguish them').
st_cite(nihil_fit_propter_vilius_se, 'nihil fit propter vilius se, quia finis est melior iis quae sunt ad finem', 'nothing is made for the sake of that which is inferior to itself, since the end is better than the means').
st_cite(luminaria_sunt_meliora_quam_terra, 'sed luminaria sunt meliora quam terra', 'but the lights are nobler than the earth').
st_cite(luna_non_praeest_nocti_quando_est_prima, 'luna non praeest nocti quando est prima', 'the new moon cannot be said to rule the night').
st_cite(probabile_luna_facta_prima, 'probabile autem est quod luna facta fuerit prima, sic enim homines incipiunt computare', 'but such it probably did when first made; for men begin to count from the new moon').
st_cite(in_contrarium_sufficit_auctoritas_scripturae, 'in contrarium sufficit auctoritas Scripturae', 'suffices the authority of Scripture').
st_cite(moyses_illam_solam_causam_tetigit, 'sed Moyses, ut populum ab idololatria revocaret, illam solam causam tetigit, secundum quod sunt facta ad utilitatem hominum', 'of these reasons only that which points out the usefulness of these things to man, is touched upon by Moses, in order to withdraw his people from idolatry').
st_cite(in_ministerium_cunctis_gentibus, 'unde dicitur Deut. IV, ne forte, elevatis oculis ad caelum, videas solem et lunam et omnia astra caeli, et errore deceptus adores ea et colas, quae creavit dominus Deus in ministerium cunctis gentibus', 'hence it is written (Dt. 4:19): Lest perhaps lifting up thy eyes to heaven, thou see the sun and the moon and all the stars of heaven, and being deceived by error thou adore and serve them, which the Lord thy God created for the service of all nations').
st_cite(utilitas_quantum_ad_visum, 'primo enim provenit utilitas hominibus ex luminaribus quantum ad visum, qui est directivus in operibus, et maxime utilis ad cognoscendas res', 'first, the lights are of service to man, in regard to sight, which directs him in his works, and is most useful for perceiving objects').
st_cite(ut_luceant_et_illuminent_terram, 'et quantum ad hoc, dicit, ut luceant in firmamento, et illuminent terram', 'in reference to this he says: Let them shine in the firmament and give light to the earth').
st_cite(utilitas_quantum_ad_vicissitudines_temporum, 'secundo, quantum ad vicissitudines temporum, quibus et fastidium tollitur et valetudo conservatur, et necessaria victui oriuntur quae non essent, si semper esset aut aestas aut hiems', 'secondly, as regards the changes of the seasons, which prevent weariness, preserve health, and provide for the necessities of food; all of which things could not be secured if it were always summer or winter').
st_cite(ut_sint_in_tempora_et_dies_et_annos, 'et quantum ad hoc, dicit, ut sint in tempora et dies et annos', 'in reference to this he says: Let them be for seasons, and for days, and years').
st_cite(utilitas_quantum_ad_opportunitatem_negotiorum, 'tertio, quantum ad opportunitatem negotiorum et operum, inquantum ex luminaribus caeli accipitur significatio pluviosi temporis vel sereni quae sunt apta diversis negotiis', 'thirdly, as regards the convenience of business and work, in so far as the lights are set in the heavens to indicate fair or foul weather, as favorable to various occupations').
st_cite(ut_sint_in_signa, 'et quantum ad hoc dicit, ut sint in signa', 'and in this respect he says: Let them be for signs').
st_cite(luminaria_sunt_in_signa_corporalium_transmutationum, 'luminaria sunt in signa corporalium transmutationum, non autem eorum quae dependent ex libero arbitrio', 'the lights in the heaven are set for signs of changes effected in corporeal creatures, but not of those changes which depend upon the free-will').
st_cite(signa_corporalium_transmutationum_non_timenda, '(implicitum:) signa corporalium transmutationum non sunt ut signa timenda, sicut gentes signa caeli timent', '(implicitum:) signs of changes effected in corporeal creatures are not to be feared as the heathens fear the signs of heaven').
st_cite(nihil_prohibet_causam_sensibilem_esse_signum, 'per causam sensibilem quandoque ducimur in cognitionem effectus occulti, sicut et e converso. Unde nihil prohibet causam sensibilem esse signum', 'we are sometimes brought to the knowledge of hidden effects through their sensible causes, and conversely. Hence nothing prevents a sensible cause from being a sign').
st_cite(probabile_luna_facta_plena, 'et satis probabile est quod luna fuerit facta plena; sicut et herbae factae sunt in sua perfectione, facientes semen, et similiter animalia et homo', 'and it was probably made in its full perfection as were plants yielding seed, as also were animals and man himself').
st_cite(luna_perfecta_praeest_nocti, 'luna, quando est perfecta, oritur vespere et occidit mane, et sic praeest nocti', 'when the moon is at its perfection it rises in the evening and sets in the morning, and thus it rules the night').
st_cite(luna_plena_non_prima, '(implicitum:) luna plena facta non est facta prima', '(implicitum:) a moon made full was not made new').

%   ================================================================
%   a.3  Utrum luminaria caeli sint animata.

%   Thomas concludes that the heavenly bodies are not animate as plants
%   and animals are, but equivocally; between those who call them
%   animate and those who deny it there is little or no difference in
%   the thing, but only in the word.
conclusio(st(i, 70, 3), prop(e, light_of_heaven, animate_as_plants_and_animals)).
conclusio(st(i, 70, 3), prop(a, light_of_heaven, moved_by_an_apprehending_substance)).

ratio(st(i, 70, 3), obj(1),
      [ ea_quae_pertinent_ad_ornatum_inferiorum_sunt_animata - prop(a, adornment_of_the_lower_bodies, animate_as_plants_and_animals),
        superius_corpus_nobilioribus_ornamentis_ornari_debet - if(prop(a, adornment_of_the_lower_bodies, animate_as_plants_and_animals), prop(a, light_of_heaven, animate_as_plants_and_animals)) ],
      prop(a, light_of_heaven, animate_as_plants_and_animals)).
ratio(st(i, 70, 3), obj(2),
      [ luminaria_nobiliora_quam_corpora_plantarum - prop(a, light_of_heaven, nobler_than_the_bodies_of_plants_and_animals),
        nobilioris_corporis_nobilior_est_forma - prop(a, nobler_than_the_bodies_of_plants_and_animals, having_a_nobler_form_than_plants_and_animals),
        nobilissima_forma_est_anima - prop(a, having_a_nobler_form_than_plants_and_animals, animate_as_plants_and_animals) ],
      prop(a, light_of_heaven, animate_as_plants_and_animals)).
ratio(st(i, 70, 3), obj(3),
      [ luminaria_sunt_causa_vitae - prop(a, light_of_heaven, a_cause_of_life),
        causa_nobilior_est_effectu - prop(a, a_cause_of_life, animate_as_plants_and_animals) ],
      prop(a, light_of_heaven, animate_as_plants_and_animals)).
ratio(st(i, 70, 3), obj(4),
      [ motus_caelestium_corporum_sunt_naturales - prop(a, light_of_heaven, naturally_moved),
        motus_naturalis_est_a_principio_intrinseco - prop(a, naturally_moved, moved_by_an_intrinsic_principle),
        principium_apprehendens_est_intrinsecum - prop(a, moved_by_an_intrinsic_principle, animate_as_plants_and_animals) ],
      prop(a, light_of_heaven, animate_as_plants_and_animals)).
ratio(st(i, 70, 3), obj(5),
      [ primum_mobile_est_caelum - prop(a, light_of_heaven, belonging_to_the_first_of_movables),
        in_genere_mobilium_primum_est_movens_seipsum - prop(a, belonging_to_the_first_of_movables, moving_itself),
        sola_animata_movent_seipsa - prop(a, moving_itself, animate_as_plants_and_animals) ],
      prop(a, light_of_heaven, animate_as_plants_and_animals)).
ratio(st(i, 70, 3), sed_contra,
      [ nullus_animatos_caelos_vel_luminaria_aestimet - prop(e, light_of_heaven, animate_as_plants_and_animals) ],
      prop(e, light_of_heaven, animate_as_plants_and_animals)).
%   The soul is united to the body for its operations; but the heavenly
%   bodies, incorruptible by nature and not elemental, can have no
%   operation of the nutritive or of the sensitive soul; the intellect
%   needs a body only for the phantasms the senses supply; and to move
%   the body the soul need not be united to it as its form, but only by
%   contact of power, as mover to moved.
ratio(st(i, 70, 3), respondeo(1),
      [ unio_animae_et_corporis_propter_operationes - prop(a, animate_as_plants_and_animals, having_a_soul_united_to_it_for_operations_exercised_through_the_body),
        nulla_operatio_animae_requirit_corpus_caeleste - prop(e, light_of_heaven, having_a_soul_united_to_it_for_operations_exercised_through_the_body) ],
      prop(e, light_of_heaven, animate_as_plants_and_animals)).
%   Nature moves only to one end, and rests when it is reached; this does
%   not appear in the movement of the heavenly bodies, which are
%   therefore moved by some apprehending substance.
ratio(st(i, 70, 3), respondeo(2),
      [ quod_in_motu_corporum_caelestium_non_apparet - prop(a, light_of_heaven, moved_without_resting_in_an_end_attained),
        natura_non_movet_nisi_ad_unum - prop(a, moved_without_resting_in_an_end_attained, moved_by_an_apprehending_substance) ],
      prop(a, light_of_heaven, moved_by_an_apprehending_substance)).
%   Ad 1: certain things belong to adornment by their proper movement,
%   and in this the lights agree with the others, for they are moved by
%   a living substance.
ratio(st(i, 70, 3), ad(1),
      [ luminaria_moventur_a_substantia_vivente - prop(a, light_of_heaven, moved_by_a_living_substance),
        ad_ornatum_pertinent_aliqua_secundum_proprium_motum - prop(a, moved_by_a_living_substance, agreeing_with_the_other_adornments_by_its_proper_movement) ],
      prop(a, light_of_heaven, agreeing_with_the_other_adornments_by_its_proper_movement)).

solutio(st(i, 70, 3), 1, nego(superius_corpus_nobilioribus_ornamentis_ornari_debet)).
%   Ad 2: a thing may be nobler simply and not in some respect.  The
%   form of a heavenly body, though not simply nobler than the soul of an
%   animal, is nobler in the ratio of form, for it perfects its matter
%   wholly, so that it is not in potency to another form; and as to
%   movement, the heavenly bodies are moved by nobler movers.
solutio(st(i, 70, 3), 2, distinguo(nobilioris_corporis_nobilior_est_forma, sensus(quantum_ad_rationem_formae), sensus(simpliciter))).
%   Ad 3: a heavenly body, as a moved mover, has the nature of an
%   instrument acting in virtue of the principal agent; so by the power
%   of its mover, a living substance, it can cause life.
solutio(st(i, 70, 3), 3, distinguo(causa_nobilior_est_effectu, sensus(de_causa_principali), sensus(de_causa_instrumentali_quae_agit_in_virtute_principalis_agentis))).
%   Ad 4: the movement of a heavenly body is natural, not by reason of
%   its active principle, but of its passive principle: it has in its
%   nature an aptitude to be so moved by an intellect.
solutio(st(i, 70, 3), 4, distinguo(motus_naturalis_est_a_principio_intrinseco, sensus(de_principio_passivo), sensus(de_principio_activo))).
%   Ad 5: the heaven moves itself as composed of mover and moved, not as
%   of form and matter, but by contact of power; in this way its mover
%   too may be called an intrinsic principle, and its movement natural
%   on the side of the active principle, as voluntary movement is
%   natural to the animal as animal.
solutio(st(i, 70, 3), 5, distinguo(sola_animata_movent_seipsa, sensus(de_composito_ex_motore_et_mobili_sicut_ex_forma_et_materia), sensus(de_composito_ex_motore_et_mobili_secundum_contactum_virtutis))).

st_cite(ea_quae_pertinent_ad_ornatum_inferiorum_sunt_animata, 'sed ea quae pertinent ad ornatum inferiorum corporum, sunt animata; scilicet pisces, aves et terrestria animalia', 'but a body less noble than the heaven, is adorned with living beings, with fish, birds, and the beasts of the field').
st_cite(superius_corpus_nobilioribus_ornamentis_ornari_debet, 'superius enim corpus nobilioribus ornamentis ornari debet ... Ergo et luminaria, quae pertinent ad ornatum caeli', 'for the nobler a body is, the more nobly it should be adorned ... Therefore the lights of heaven, as pertaining to its adornment, should be living beings also').
st_cite(luminaria_nobiliora_quam_corpora_plantarum, 'sed sol et luna et alia luminaria sunt nobiliora quam corpora plantarum et animalium', 'but the sun, moon, and stars are nobler bodies than plants or animals').
st_cite(nobilioris_corporis_nobilior_est_forma, 'nobilioris corporis nobilior est forma', 'the nobler a body is, the nobler must be its form').
st_cite(nobilissima_forma_est_anima, 'nobilissima autem forma est anima, quae est principium vitae, quia, ut Augustinus dicit in libro de vera Relig., quaelibet substantia vivens naturae ordine praefertur substantiae non viventi', 'now the noblest of all forms is the soul, as being the first principle of life. Hence Augustine (De Vera Relig. xxix) says: Every living substance stands higher in the order of nature than one that has not life').
st_cite(luminaria_sunt_causa_vitae, 'sed sol et luna et alia luminaria sunt causa vitae, ut patet maxime in animalibus ex putrefactione generatis, quae virtute solis et stellarum vitam consequuntur', 'but the sun, moon, and stars are a cause of life, as is especially evidenced in the case of animals generated from putrefaction, which receive life from the power of the sun and stars').
st_cite(causa_nobilior_est_effectu, 'causa nobilior est effectu', 'a cause is nobler than its effect').
st_cite(motus_caelestium_corporum_sunt_naturales, 'motus caeli et caelestium corporum sunt naturales, ut patet in I de caelo', 'the movement of the heaven and the heavenly bodies are natural (De Coel. i, text. 7,8)').
st_cite(motus_naturalis_est_a_principio_intrinseco, 'motus autem naturalis est a principio intrinseco', 'and natural movement is from an intrinsic principle').
st_cite(principium_apprehendens_est_intrinsecum, 'cum igitur principium motus caelestium corporum sit aliqua substantia apprehensiva ... videtur quod principium apprehendens sit principium intrinsecum corporibus caelestibus', 'now the principle of movement in the heavenly bodies is a substance capable of apprehension ... therefore, seemingly, the apprehending principle is intrinsic to the heavenly bodies').
st_cite(primum_mobile_est_caelum, 'primum mobile est caelum', 'the first of movables is the heaven').
st_cite(in_genere_mobilium_primum_est_movens_seipsum, 'in genere autem mobilium, primum est movens seipsum, ut probatur in VIII Physic., quia quod est per se, prius est eo quod est per aliud', 'now, of all things that are endowed with movement the first moves itself, as is proved in Phys. viii, text. 34, because, what is such of itself precedes that which is by another').
st_cite(sola_animata_movent_seipsa, 'sola autem animata movent seipsa, ut in eodem libro ostenditur', 'but only beings that are living move themselves, as is shown in the same book (text. 27)').
st_cite(nullus_animatos_caelos_vel_luminaria_aestimet, 'sed contra est quod Damascenus dicit in libro II, nullus animatos caelos vel luminaria aestimet; inanimati enim sunt et insensibiles', 'Damascene says (De Fide Orth. ii), Let no one esteem the heavens or the heavenly bodies to be living things, for they have neither life nor sense').
st_cite(unio_animae_et_corporis_propter_operationes, 'unio animae et corporis non est propter corpus, sed propter animam ... Invenitur autem corpus necessarium ad aliquam operationem animae, quae mediante corpore exercetur; sicut patet in operibus animae sensitivae et nutritivae. Unde necesse est tales animas unitas esse corporibus propter suas operationes', 'the union of soul and body exists for the sake of the soul and not of the body ... Yet for some of these operations, as sensation and nutrition, our body is a necessary instrument. Hence it is clear that the sensitive and nutritive souls must be united to a body in order to exercise their functions').
st_cite(nulla_operatio_animae_requirit_corpus_caeleste, 'manifestum est autem quod anima caelestis corporis non potest habere operationes nutritivae animae ... Similiter etiam nec operationes animae sensitivae corpori caelesti conveniunt ... Sic igitur propter operationem intellectualem, anima caelesti corpori non uniretur. Relinquitur ergo quod propter solam motionem. Ad hoc autem quod moveat, non oportet quod uniatur ei ut forma; sed per contactum virtutis, sicut motor unitur mobili', 'it is not, however, possible that the functions of nutrition, growth, and generation ... can be exercised by the heavenly bodies ... Equally impossible is it that the functions of the sensitive soul can appertain to the heavenly body ... Accordingly, the union of a soul to a heavenly body cannot be for the purpose of the operations of the intellect. It remains, then, only to consider whether the movement of the heavenly bodies demands a soul as the motive power, not that the soul, in order to move the heavenly body, need be united to the latter as its form; but by contact of power, as a mover is united to that which he moves').
st_cite(quod_in_motu_corporum_caelestium_non_apparet, 'quod in motu corporum caelestium non apparet', 'this does not appear in the movement of heavenly bodies').
st_cite(natura_non_movet_nisi_ad_unum, 'patet ex hoc, quod natura non movet nisi ad unum, quo habito quiescit ... Unde relinquitur quod moventur ab aliqua substantia apprehendente', 'lies in the fact that whereas nature moves to one fixed end which having attained, it rests ... Hence it follows that they are moved by some intellectual substances').
st_cite(luminaria_moventur_a_substantia_vivente, 'luminaria caeli conveniunt cum aliis quae ad ornatum pertinent, quia moventur a substantia vivente', 'the heavenly luminaries agree with others that conduce to that adornment, for they are moved by a living substance').
st_cite(ad_ornatum_pertinent_aliqua_secundum_proprium_motum, 'ad ornatum pertinent aliqua secundum proprium motum', 'certain things belong to the adornment of the universe by reason of their proper movement').
