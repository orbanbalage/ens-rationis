/*  summa/prima_pars/q052.pl -- I q.52, De comparatione angelorum ad
    locum: the arguments of the three articles.

    An angel is in a place, though equivocally with a body: not by
    contact of dimensive quantity, but by the application of its power
    to a place (a.1).  Since that power is finite, it extends to one
    determined thing, so an angel is in one place only, whatever is
    immediately subject to its power counting as one place (a.2).  Two
    angels are not in the same place, since two complete causes cannot
    be immediate causes of one and the same thing (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angelus sit in loco.

conclusio(st(i, 52, 1), prop(a, angel, in_place)).

ratio(st(i, 52, 1), obj(1),
      [ incorporalia_in_loco_non_esse - prop(e, incorporeal, in_place),
        supra(st(i, 50, 1)) - prop(a, angel, incorporeal) ],
      prop(e, angel, in_place)).
ratio(st(i, 52, 1), obj(2),
      [ quod_in_loco_habet_situm - prop(a, in_place, having_position_in_the_continuous),
        habere_situm_non_convenit_angelo - prop(e, angel, having_position_in_the_continuous) ],
      prop(e, angel, in_place)).
ratio(st(i, 52, 1), obj(3),
      [ esse_in_loco_mensurari_et_contineri - prop(a, in_place, measured_and_contained_by_place),
        angelus_non_continetur_a_loco - prop(e, angel, measured_and_contained_by_place) ],
      prop(e, angel, in_place)).
ratio(st(i, 52, 1), sed_contra,
      [ angeli_habitantes_in_ea - prop(a, angel, in_place) ],
      prop(a, angel, in_place)).
%   A body is in place by contact of dimensive quantity, which angels
%   lack; they have virtual quantity, and by the application of the
%   angelic power to some place in any manner an angel is said to be in
%   a corporeal place.
ratio(st(i, 52, 1), respondeo,
      [ quantitas_virtualis_in_angelis - prop(a, angel, applying_its_power_to_some_place),
        per_applicationem_virtutis_in_loco - prop(a, applying_its_power_to_some_place, in_place) ],
      prop(a, angel, in_place)).

%   "Et per hoc patet responsio ad obiecta": commensuration, position in
%   the continuous and being contained belong to a body in place by
%   dimensive quantity; the incorporeal is in place by its power, and
%   contains rather than is contained.
solutio(st(i, 52, 1), 1, distinguo(incorporalia_in_loco_non_esse, sensus(de_esse_in_loco_per_contactum_quantitatis_dimensivae), sensus(de_esse_in_loco_per_applicationem_virtutis))).
solutio(st(i, 52, 1), 2, distinguo(quod_in_loco_habet_situm, sensus(de_esse_in_loco_per_contactum_quantitatis_dimensivae), sensus(de_esse_in_loco_per_applicationem_virtutis))).
solutio(st(i, 52, 1), 3, distinguo(esse_in_loco_mensurari_et_contineri, sensus(de_esse_in_loco_per_contactum_quantitatis_dimensivae), sensus(de_esse_in_loco_per_applicationem_virtutis))).

st_cite(incorporalia_in_loco_non_esse, 'dicit enim Boetius, in libro de Hebd., communis animi conceptio apud sapientes est, incorporalia in loco non esse; et Aristoteles, in IV Physic., dicit quod non omne quod est, est in loco, sed mobile corpus', 'for Boethius says (De Hebdom.): The common opinion of the learned is that things incorporeal are not in a place; and again, Aristotle observes (Phys. iv) that it is not everything existing which is in a place, but only a movable body').
st_cite(quod_in_loco_habet_situm, 'locus est quantitas positionem habens; omne ergo quod est in loco, habet aliquem situm', 'place is a quantity having position; therefore everything which is in a place has some position').
st_cite(habere_situm_non_convenit_angelo, 'sed habere situm non potest convenire Angelo, cum substantia sua sit immunis a quantitate, cuius propria differentia est positionem habere; ergo Angelus non est in loco', 'but to have a position cannot befit an angel, since his substance is devoid of quantity, the proper difference of which is to have a position; therefore an angel is not in a place').
st_cite(esse_in_loco_mensurari_et_contineri, 'esse in loco est mensurari loco et contineri a loco, ut patet per philosophum in IV Physic.', 'to be in a place is to be measured and to be contained by such place, as is evident from the Philosopher (Phys. iv)').
st_cite(angelus_non_continetur_a_loco, 'sed Angelus non potest mensurari neque contineri a loco, quia continens est formalius contento, sicut aer aqua, ut dicitur in IV Physic.; ergo Angelus non est in loco', 'but an angel can neither be measured nor contained by a place, because the container is more formal than the contained, as air with regard to water (Phys. iv); therefore an angel is not in a place').
st_cite(angeli_habitantes_in_ea, 'in collecta dicitur, Angeli tui sancti, habitantes in ea, nos in pace custodiant', 'it is said in the Collect: Let Thy holy angels who dwell herein, keep us in peace').
st_cite(quantitas_virtualis_in_angelis, 'corpus enim est in loco per hoc, quod applicatur loco secundum contactum dimensivae quantitatis; quae quidem in Angelis non est; sed est in eis quantitas virtualis', 'for a body is in a place in such a way that it is applied to such place according to the contact of dimensive quantity; but there is no such quantity in the angels, for theirs is a virtual one').
st_cite(per_applicationem_virtutis_in_loco, 'per applicationem igitur virtutis angelicae ad aliquem locum qualitercumque, dicitur Angelus esse in loco corporeo', 'consequently an angel is said to be in a corporeal place by application of the angelic power in any manner whatever to any place').

%   ================================================================
%   a.2  Utrum Angelus possit esse in pluribus locis simul.

conclusio(st(i, 52, 2), prop(e, angel, able_to_be_in_several_places_at_once)).

ratio(st(i, 52, 2), obj(1),
      [ angelus_non_minoris_virtutis - prop(a, angel, not_less_powerful_than_the_soul),
        anima_simul_in_pluribus_locis - prop(a, not_less_powerful_than_the_soul, able_to_be_in_several_places_at_once) ],
      prop(a, angel, able_to_be_in_several_places_at_once)).
ratio(st(i, 52, 2), obj(2),
      [ in_qualibet_parte_corporis_assumpti - prop(a, angel, in_every_part_of_its_assumed_body),
        partes_diversa_loca - prop(a, in_every_part_of_its_assumed_body, able_to_be_in_several_places_at_once) ],
      prop(a, angel, able_to_be_in_several_places_at_once)).
ratio(st(i, 52, 2), obj(3),
      [ ubi_angelus_operatur_ibi_est - prop(a, sometimes_operating_in_several_places_at_once, able_to_be_in_several_places_at_once),
        angelus_subvertens_sodomam - prop(a, angel, sometimes_operating_in_several_places_at_once) ],
      prop(a, angel, able_to_be_in_several_places_at_once)).
ratio(st(i, 52, 2), sed_contra,
      [ dum_sunt_in_caelo_non_in_terra - prop(e, angel, able_to_be_in_several_places_at_once) ],
      prop(e, angel, able_to_be_in_several_places_at_once)).
%   The angel's power and essence are finite; a finite power extends
%   not to all things but to one determined thing; since the angel is
%   in place by applying its power, it is in one place only.
ratio(st(i, 52, 2), respondeo,
      [ angelus_virtutis_finitae - prop(a, angel, in_place_by_applying_a_finite_power),
        virtus_finita_ad_unum_determinatum - prop(e, in_place_by_applying_a_finite_power, able_to_be_in_several_places_at_once) ],
      prop(e, angel, able_to_be_in_several_places_at_once)).

%   "Et per hoc patet de facili responsio ad obiecta": the whole to
%   which the angel's power is immediately applied counts as one place
%   of it, though it be continuous.
solutio(st(i, 52, 2), 1, distinguo(anima_simul_in_pluribus_locis, sensus(de_partibus_unius_totius_cui_virtus_immediate_applicatur), sensus(de_pluribus_locis_distinctis))).
solutio(st(i, 52, 2), 2, distinguo(partes_diversa_loca, sensus(de_partibus_unius_totius_cui_virtus_immediate_applicatur), sensus(de_pluribus_locis_distinctis))).
solutio(st(i, 52, 2), 3, distinguo(ubi_angelus_operatur_ibi_est, sensus(de_partibus_unius_totius_cui_virtus_immediate_applicatur), sensus(de_pluribus_locis_distinctis))).

st_cite(angelus_non_minoris_virtutis, 'Angelus enim non est minoris virtutis quam anima', 'for an angel is not less endowed with power than the soul').
st_cite(anima_simul_in_pluribus_locis, 'sed anima est simul in pluribus locis, quia est tota in qualibet parte corporis, ut Augustinus dicit; ergo Angelus potest esse in pluribus locis simul', 'but the soul is in several places at once, for it is entirely in every part of the body, as Augustine says; therefore an angel can be in several places at once').
st_cite(in_qualibet_parte_corporis_assumpti, 'Angelus est in corpore assumpto; et cum assumat corpus continuum, videtur quod sit in qualibet eius parte', 'an angel is in the body which he assumes; and, since the body which he assumes is continuous, it would appear that he is in every part thereof').
st_cite(partes_diversa_loca, 'sed secundum partes eius considerantur diversa loca; ergo Angelus est simul in pluribus locis', 'but according to the various parts there are various places; therefore the angel is at one time in various places').
st_cite(ubi_angelus_operatur_ibi_est, 'Damascenus dicit quod ubi Angelus operatur, ibi est', 'Damascene says (De Fide Orth. ii) that where the angel operates, there he is').
st_cite(angelus_subvertens_sodomam, 'sed aliquando operatur simul in pluribus locis, ut patet de Angelo subvertente Sodomam, Gen. XIX', 'but occasionally he operates in several places at one time, as is evident from the angel destroying Sodom (Gn. 19:25)').
st_cite(dum_sunt_in_caelo_non_in_terra, 'Damascenus dicit, quod Angeli, dum sunt in caelo, non sunt in terra', 'Damascene says (De Fide Orth. ii) that while the angels are in heaven, they are not on earth').
st_cite(angelus_virtutis_finitae, 'Angelus est virtutis et essentiae finitae; ... unde cum Angelus sit in loco per applicationem virtutis suae ad locum', 'an angel\'s power and nature are finite; ... hence, since the angel is in a place by the application of his power to the place').
st_cite(virtus_finita_ad_unum_determinatum, 'virtus autem Angeli, quia finita est, non se extendit ad omnia, sed ad aliquid unum determinatum; ... sequitur quod non sit ubique, nec in pluribus locis, sed in uno loco tantum', 'now since the angel\'s power is finite, it does not extend to all things, but to one determined thing; ... it follows that he is not everywhere, nor in several places, but in only one place').

%   ================================================================
%   a.3  Utrum plures Angeli possint simul esse in eodem loco.

conclusio(st(i, 52, 3), prop(e, plures_angeli, able_to_be_in_the_same_place_at_once)).

ratio(st(i, 52, 3), obj(1),
      [ corpora_replent_locum - if(prop(e, plures_angeli, filling_place), prop(a, plures_angeli, able_to_be_in_the_same_place_at_once)),
        angeli_non_replent_locum - prop(e, plures_angeli, filling_place) ],
      prop(a, plures_angeli, able_to_be_in_the_same_place_at_once)).
ratio(st(i, 52, 3), obj(2),
      [ plus_differt_angelus_et_corpus - if(prop(a, angelus_et_corpus, able_to_be_in_the_same_place_at_once), prop(a, plures_angeli, able_to_be_in_the_same_place_at_once)),
        angelus_et_corpus_simul - prop(a, angelus_et_corpus, able_to_be_in_the_same_place_at_once) ],
      prop(a, plures_angeli, able_to_be_in_the_same_place_at_once)).
ratio(st(i, 52, 3), obj(3),
      [ eadem_ratione_spirituales_substantiae - if(prop(a, anima_et_daemon, able_to_be_in_the_same_place_at_once), prop(a, plures_angeli, able_to_be_in_the_same_place_at_once)),
        anima_et_daemon_simul - prop(a, anima_et_daemon, able_to_be_in_the_same_place_at_once) ],
      prop(a, plures_angeli, able_to_be_in_the_same_place_at_once)).
ratio(st(i, 52, 3), sed_contra,
      [ pari_ratione_neque_duo_angeli - if(prop(e, duae_animae, able_to_be_in_the_same_body), prop(e, plures_angeli, able_to_be_in_the_same_place_at_once)),
        duae_animae_non_in_eodem_corpore - prop(e, duae_animae, able_to_be_in_the_same_body) ],
      prop(e, plures_angeli, able_to_be_in_the_same_place_at_once)).
%   Two complete causes cannot be immediate causes of one and the same
%   thing; an angel is in a place by its power immediately touching the
%   place as a perfect container; so there can be only one angel in one
%   place.
ratio(st(i, 52, 3), respondeo,
      [ angelus_continens_perfectum - if(prop(a, plures_angeli, able_to_be_in_the_same_place_at_once), prop(a, plures_angeli, several_complete_causes_immediately_of_one_thing)),
        impossibile_duas_causas_completas - prop(e, plures_angeli, several_complete_causes_immediately_of_one_thing) ],
      prop(e, plures_angeli, able_to_be_in_the_same_place_at_once)).
%   Ad 1: several angels are hindered from being in one place not by
%   filling the place, but for another cause.
ratio(st(i, 52, 3), ad(1),
      [ propter_aliam_causam - prop(e, plures_angeli, able_to_be_in_the_same_place_at_once) ],
      prop(e, plures_angeli, able_to_be_in_the_same_place_at_once)).
%   Ad 2: an angel and a body are not in a place in the same way.
ratio(st(i, 52, 3), ad(2),
      [ non_eodem_modo_in_loco - prop(e, angelus_et_corpus, in_place_in_the_same_way) ],
      prop(e, angelus_et_corpus, in_place_in_the_same_way)).
%   Ad 3: the soul and the demon are not related to the body by the
%   same relation of cause: the soul is its form, the demon is not.
ratio(st(i, 52, 3), ad(3),
      [ non_eadem_habitudo_causae - prop(e, anima_et_daemon, related_to_the_body_by_the_same_relation_of_cause) ],
      prop(e, anima_et_daemon, related_to_the_body_by_the_same_relation_of_cause)).

solutio(st(i, 52, 3), 1, nego(corpora_replent_locum)).
solutio(st(i, 52, 3), 2, nego(plus_differt_angelus_et_corpus)).
solutio(st(i, 52, 3), 3, nego(eadem_ratione_spirituales_substantiae)).

st_cite(corpora_replent_locum, 'plura enim corpora non possunt esse simul in eodem loco, quia replent locum; ... ergo plures Angeli possunt esse in uno loco', 'for several bodies cannot be at the same time in the same place, because they fill the place; ... therefore several angels can be in the one place').
st_cite(angeli_non_replent_locum, 'sed Angeli non replent locum, quia solum corpus replet locum, ut non sit vacuum, ut patet per philosophum, in IV Physic.', 'but the angels do not fill a place, because only a body fills a place, so that it be not empty, as appears from the Philosopher (Phys. iv)').
st_cite(plus_differt_angelus_et_corpus, 'plus differt Angelus et corpus quam duo Angeli; ... ergo multo magis duo Angeli possunt esse in eodem loco', 'there is a greater difference between an angel and a body than there is between two angels; ... much more, then, can two angels be in the same place').
st_cite(angelus_et_corpus_simul, 'sed Angelus et corpus sunt simul in eodem loco, quia nullus locus est qui non sit plenus sensibili corpore, ut probatur in IV Physic.', 'but an angel and a body are at the one time in the one place, because there is no place which is not filled with a sensible body, as we find proved in Phys. iv').
st_cite(eadem_ratione_spirituales_substantiae, '(implicitum:) si anima et Daemon sunt simul in eodem loco, ergo, eadem ratione, quaecumque aliae spirituales substantiae', '(implicit:) if the soul and the demon are at the one time in the same place, then for the same reason all other spiritual substances').
st_cite(anima_et_daemon_simul, 'anima est in qualibet parte corporis, secundum Augustinum; sed Daemones, licet non illabantur mentibus, illabuntur tamen interdum corporibus, et sic anima et Daemon sunt simul in eodem loco', 'the soul is in every part of the body, according to Augustine; but demons, although they do not obsess souls, do obsess bodies occasionally; and thus the soul and the demon are at the one time in the same place').
st_cite(duae_animae_non_in_eodem_corpore, 'duae animae non sunt in eodem corpore', 'there are not two souls in the same body').
st_cite(pari_ratione_neque_duo_angeli, 'ergo, pari ratione, neque duo Angeli in eodem loco', 'therefore for a like reason there are not two angels in the same place').
st_cite(angelus_continens_perfectum, 'cum Angelus dicatur esse in loco per hoc quod virtus eius immediate contingit locum per modum continentis perfecti, ut dictum est', 'since the angel is said to be in one place by the fact that his power touches the place immediately by way of a perfect container, as was said').
st_cite(impossibile_duas_causas_completas, 'impossibile est quod duae causae completae sint immediatae unius et eiusdem rei; quod patet in omni genere causarum, una enim est forma proxima unius rei, et unum est proximum movens, licet possint esse plures motores remoti', 'it is impossible for two complete causes to be the causes immediately of one and the same thing; this is evident in every class of causes: for there is one proximate form of one thing, and there is one proximate mover, although there may be several remote movers').
st_cite(propter_aliam_causam, 'plures Angelos esse in uno loco non impeditur propter impletionem loci, sed propter aliam causam, ut dictum est', 'several angels are not hindered from being in the same place because of their filling the place, but for another reason, as has been said').
st_cite(non_eodem_modo_in_loco, 'Angelus et corpus non eodem modo sunt in loco, unde ratio non sequitur', 'an angel and a body are not in a place in the same way; hence the conclusion does not follow').
st_cite(non_eadem_habitudo_causae, 'nec etiam Daemon et anima comparantur ad corpus secundum eandem habitudinem causae; cum anima sit forma, non autem Daemon; unde ratio non sequitur', 'not even a demon and a soul are compared to a body according to the same relation of causality; since the soul is its form, while the demon is not; hence the inference does not follow').
