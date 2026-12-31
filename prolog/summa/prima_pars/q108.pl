/*  summa/prima_pars/q108.pl -- I q.108, the hierarchies and orders of
    the angels.

    De ordinatione Angelorum secundum hierarchias et ordines: the angels
    are not one hierarchy on the part of the multitude, though under one
    Prince with men and every creature (a.1); each hierarchy has several
    orders (a.2); in one order, as we know them, are many angels (a.3);
    the orders are distinguished by gifts of nature as well as of grace
    (a.4); the orders are fittingly named (a.5) and ranked, both as
    Dionysius and as Gregory place them (a.6); the orders remain after the
    Day of Judgment (a.7); men can be taken up into the orders of the
    angels (a.8).  Texts are in summa/data/prima_pars/q108.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum omnes Angeli sint unius hierarchiae.

%   "Hierarchy" is taken here on the part of the multitude, as Dionysius
%   counts the hierarchies; on the part of the Prince there is one for
%   angels and men (respondeo(2)).
conclusio(st(i, 108, 1), prop(e, angeli, of_one_hierarchy)).

%   Obj 1: the angels are ordered for the best, and the best ordering of
%   a multitude is under one principality.
ratio(st(i, 108, 1), obj(1),
      [ optima_dispositio_est_multitudinis_secundum_quod_continetur_sub_uno_principatu - prop(a, multitudo_optime_disposita, of_one_hierarchy),
        angeli_cum_sint_supremi_inter_creaturas_sunt_optime_dispositi - prop(a, angeli, multitudo_optime_disposita) ],
      prop(a, angeli, of_one_hierarchy)).
%   Obj 2: hierarchy is order, knowledge and action, and all the angels
%   agree in one order towards God.
ratio(st(i, 108, 1), obj(2),
      [ hierarchia_est_ordo_scientia_et_actio - prop(a, multitudo_conveniens_in_uno_ordine_ad_deum, of_one_hierarchy),
        omnes_angeli_conveniunt_in_uno_ordine_ad_deum - prop(a, angeli, multitudo_conveniens_in_uno_ordine_ad_deum) ],
      prop(a, angeli, of_one_hierarchy)).
%   Obj 3: hierarchy is found among men and angels, and all men are of
%   one hierarchy.
ratio(st(i, 108, 1), obj(3),
      [ ergo_etiam_omnes_angeli_sunt_unius_hierarchiae - if(prop(a, homines, of_one_hierarchy), prop(a, angeli, of_one_hierarchy)),
        omnes_homines_sunt_unius_hierarchiae - prop(a, homines, of_one_hierarchy) ],
      prop(a, angeli, of_one_hierarchy)).
ratio(st(i, 108, 1), sed_contra,
      [ dionysius_distinguit_tres_hierarchias_angelorum - prop(e, angeli, of_one_hierarchy) ],
      prop(e, angeli, of_one_hierarchy)).
%   On the part of the multitude, those that cannot be governed in one
%   way belong to different principalities; and the angels receive the
%   divine enlightenments in three grades of universality.
ratio(st(i, 108, 1), respondeo(1),
      [ quae_non_possunt_secundum_eundem_modum_gubernari_ad_diversos_principatus_pertinent - prop(e, multitudo_non_uno_modo_gubernationem_principis_recipiens, of_one_hierarchy),
        universalis_acceptio_cognitionis_secundum_tres_gradus_in_angelis_distingui_potest - prop(a, angeli, multitudo_non_uno_modo_gubernationem_principis_recipiens) ],
      prop(e, angeli, of_one_hierarchy)).
%   On the part of the Prince, one God rules angels, men and every
%   creature.
ratio(st(i, 108, 1), respondeo(2),
      [ ex_parte_principis_una_est_hierarchia_totius_rationalis_creaturae - prop(a, multitudo_sub_uno_deo_principe, of_one_principality_on_the_part_of_the_prince),
        unus_est_deus_princeps_non_solum_omnium_angelorum_sed_etiam_hominum - prop(a, angeli, multitudo_sub_uno_deo_principe) ],
      prop(a, angeli, of_one_principality_on_the_part_of_the_prince)).
%   Ad 3: all men are of one species with one connatural mode of
%   understanding; not so the angels.
ratio(st(i, 108, 1), ad(3),
      [ omnes_homines_sunt_unius_speciei_non_sic_autem_est_in_angelis - prop(e, angeli, of_one_species) ],
      prop(e, angeli, of_one_species)).

%   Ad 1: the argument holds of principality on the part of the prince.
solutio(st(i, 108, 1), 1, distinguo(optima_dispositio_est_multitudinis_secundum_quod_continetur_sub_uno_principatu, sensus(de_principatu_ex_parte_principis), sensus(de_principatu_ex_parte_multitudinis))).
%   Ad 2: as to knowing God Himself, Whom all see by essence, there is no
%   distinction of hierarchies; as to the types of created things, there
%   is.
solutio(st(i, 108, 1), 2, distinguo(omnes_angeli_conveniunt_in_uno_ordine_ad_deum, sensus(quantum_ad_cognitionem_ipsius_dei), sensus(quantum_ad_rationes_rerum_creatarum))).
%   Ad 3: the principality is granted of both; the parity fails, for all
%   men are of one species and the angels are not.
solutio(st(i, 108, 1), 3, nego(ergo_etiam_omnes_angeli_sunt_unius_hierarchiae)).

st_cite(optima_dispositio_est_multitudinis_secundum_quod_continetur_sub_uno_principatu, 'sed optima dispositio est multitudinis secundum quod continetur sub uno principatu ... Cum ergo hierarchia nihil sit aliud quam sacer principatus', 'but the best ordering of a multitude is for it to be governed by one authority ... Therefore as a hierarchy is nothing but a sacred principality').
st_cite(angeli_cum_sint_supremi_inter_creaturas_sunt_optime_dispositi, 'cum enim Angeli sint supremi inter creaturas, oportet dicere quod sint optime dispositi', 'for since the angels are supreme among creatures, it is evident that they are ordered for the best').
st_cite(hierarchia_est_ordo_scientia_et_actio, 'Dionysius dicit, in III cap. Cael. Hier., quod hierarchia est ordo, scientia et actio', 'Dionysius says (Coel. Hier. iii) that "hierarchy is order, knowledge, and action."').
st_cite(omnes_angeli_conveniunt_in_uno_ordine_ad_deum, 'sed omnes Angeli conveniunt in uno ordine ad Deum, quem cognoscunt, et a quo in suis actionibus regulantur', 'but all the angels agree in one order towards God, Whom they know, and by Whom in their actions they are ruled').
st_cite(ergo_etiam_omnes_angeli_sunt_unius_hierarchiae, 'sacer principatus, qui dicitur hierarchia, invenitur in hominibus et Angelis ... Ergo etiam omnes Angeli sunt unius hierarchiae', 'the sacred principality called hierarchy is to be found among men and angels ... Therefore likewise all the angels are of one hierarchy').
st_cite(omnes_homines_sunt_unius_hierarchiae, 'sed omnes homines sunt unius hierarchiae', 'but all men are of one hierarchy').
st_cite(dionysius_distinguit_tres_hierarchias_angelorum, 'Dionysius, VI cap. Cael. Hier., distinguit tres hierarchias Angelorum', 'Dionysius (Coel. Hier. vi) distinguishes three hierarchies of angels').
st_cite(quae_non_possunt_secundum_eundem_modum_gubernari_ad_diversos_principatus_pertinent, 'quae vero non possunt secundum eundem modum gubernari a principe, ad diversos principatus pertinent', 'and those that cannot be governed in the same way by a prince belong to different principalities').
st_cite(universalis_acceptio_cognitionis_secundum_tres_gradus_in_angelis_distingui_potest, 'superiores Angeli habent universaliorem cognitionem veritatis quam inferiores. Huiusmodi autem universalis acceptio cognitionis secundum tres gradus in Angelis distingui potest', 'the superior angels have a more universal knowledge of the truth than the inferior angels. This universal knowledge has three grades among the angels').
st_cite(ex_parte_principis_una_est_hierarchia_totius_rationalis_creaturae, 'ideo non solum omnium Angelorum, sed etiam totius rationalis creaturae, quae sacrorum particeps esse potest, una est hierarchia', 'so there is one hierarchy, not only of all the angels, but also of all rational creatures, who can be participators of sacred things').
st_cite(unus_est_deus_princeps_non_solum_omnium_angelorum_sed_etiam_hominum, 'quia igitur unus est Deus princeps non solum omnium Angelorum, sed etiam hominum, et totius creaturae', 'therefore because there is one God, the Prince not only of all the angels but also of men and all creatures').
st_cite(omnes_homines_sunt_unius_speciei_non_sic_autem_est_in_angelis, 'omnes homines sunt unius speciei, et unus modus intelligendi est eis connaturalis, non sic autem est in Angelis', 'all men are of one species, and have one connatural mode of understanding; which is not the case in the angels').

%   ================================================================
%   a.2  Utrum in una hierarchia sit unus tantum ordo.

conclusio(st(i, 108, 2), prop(a, hierarchia_angelica, containing_several_orders)).

%   Obj 1: when a definition is multiplied, so is the thing defined; and
%   hierarchy is order: so many orders would make many hierarchies.
ratio(st(i, 108, 2), obj(1),
      [ multiplicata_definitione_multiplicatur_et_definitum - prop(a, containing_several_orders, many_hierarchies),
        implicitum_una_hierarchia_non_est_multae_hierarchiae - prop(e, hierarchia_angelica, many_hierarchies) ],
      prop(e, hierarchia_angelica, containing_several_orders)).
%   Obj 2: different orders are different grades, constituted by
%   different spiritual gifts; but among the angels all spiritual gifts
%   are common.
ratio(st(i, 108, 2), obj(2),
      [ diversi_ordines_sunt_diversi_gradus_secundum_diversa_dona_spiritualia - prop(a, containing_several_orders, having_diverse_spiritual_gifts),
        in_angelis_omnia_dona_spiritualia_sunt_communia - prop(e, hierarchia_angelica, having_diverse_spiritual_gifts) ],
      prop(e, hierarchia_angelica, containing_several_orders)).
%   Obj 3: in the ecclesiastical hierarchy the orders are distinguished
%   by cleansing, enlightening and perfecting; but every angel does all
%   three.
ratio(st(i, 108, 2), obj(3),
      [ in_ecclesiastica_hierarchia_distinguuntur_ordines_secundum_purgare_illuminare_et_perficere - prop(a, containing_several_orders, having_orders_distinguished_by_cleansing_enlightening_and_perfecting),
        quilibet_angelus_purgat_illuminat_et_perficit - prop(e, hierarchia_angelica, having_orders_distinguished_by_cleansing_enlightening_and_perfecting) ],
      prop(e, hierarchia_angelica, containing_several_orders)).
ratio(st(i, 108, 2), sed_contra,
      [ deus_constituit_christum_supra_omnem_principatum_et_potestatem_et_virtutem_et_dominationem - prop(a, hierarchia_angelica, containing_several_orders) ],
      prop(a, hierarchia_angelica, containing_several_orders)).
%   One hierarchy is one multitude ordered under the rule of a prince;
%   and a multitude without different orders would be confused, not
%   ordered.
ratio(st(i, 108, 2), respondeo(1),
      [ una_hierarchia_est_una_multitudo_ordinata_uno_modo_sub_principis_gubernatione - prop(a, hierarchia_angelica, multitudo_ordinata_sub_principis_gubernatione),
        non_esset_multitudo_ordinata_sed_confusa_si_diversi_ordines_non_essent - prop(a, multitudo_ordinata_sub_principis_gubernatione, containing_several_orders) ],
      prop(a, hierarchia_angelica, containing_several_orders)).
%   Every perfect multitude has a beginning, middle and end; so in each
%   hierarchy the orders are reduced to three.
ratio(st(i, 108, 2), respondeo(2),
      [ in_qualibet_hierarchia_angelica_omnis_diversitas_ordinum_ad_tria_reducitur - prop(a, hierarchia_angelica, having_its_orders_reduced_to_three) ],
      prop(a, hierarchia_angelica, having_its_orders_reduced_to_three)).
%   Ad 3: the lowest angel can cleanse, enlighten and perfect, and more
%   highly than our orders; so the heavenly orders are not distinguished
%   by these, but by other differences of action.
ratio(st(i, 108, 2), ad(3),
      [ secundum_distinctionem_harum_actionum_non_distinguuntur_caelestes_ordines - prop(e, hierarchia_angelica, having_orders_distinguished_by_cleansing_enlightening_and_perfecting),
        sed_secundum_alias_differentias_actionum - prop(a, hierarchia_angelica, containing_several_orders) ],
      prop(o, containing_several_orders, having_orders_distinguished_by_cleansing_enlightening_and_perfecting)).

%   Ad 1: order is twofold: the ordering comprising different grades,
%   and so hierarchy is an order; or one grade, and so there are several
%   orders of one hierarchy.
solutio(st(i, 108, 2), 1, distinguo(multiplicata_definitione_multiplicatur_et_definitum, sensus(ordo_ut_ordinatio_comprehendens_diversos_gradus), sensus(ordo_ut_gradus_unus))).
%   Ad 2: all is possessed in common, but some things more excellently
%   by some.
solutio(st(i, 108, 2), 2, distinguo(in_angelis_omnia_dona_spiritualia_sunt_communia, sensus(quantum_ad_communem_possessionem), sensus(quantum_ad_excellentiam_habendi))).
solutio(st(i, 108, 2), 3, nego(in_ecclesiastica_hierarchia_distinguuntur_ordines_secundum_purgare_illuminare_et_perficere)).

st_cite(multiplicata_definitione_multiplicatur_et_definitum, 'multiplicata enim definitione, multiplicatur et definitum. Sed hierarchia, ut Dionysius dicit, est ordo. Si ergo sunt multi ordines, non erit una hierarchia, sed multae', 'for when a definition is multiplied, the thing defined is also multiplied. But hierarchy is order, as Dionysius says (Coel. Hier. iii). Therefore, if there are many orders, there is not one hierarchy only, but many').
st_cite(implicitum_una_hierarchia_non_est_multae_hierarchiae, '(implicitum:) una hierarchia non est multae hierarchiae', '(implicit:) one hierarchy is not many hierarchies').
st_cite(diversi_ordines_sunt_diversi_gradus_secundum_diversa_dona_spiritualia, 'diversi ordines sunt diversi gradus. Sed gradus in spiritualibus constituuntur secundum diversa dona spiritualia', 'different orders are different grades, and grades among spirits are constituted by different spiritual gifts').
st_cite(in_angelis_omnia_dona_spiritualia_sunt_communia, 'sed in Angelis omnia dona spiritualia sunt communia, quia nihil ibi singulariter possidetur', 'but among the angels all the spiritual gifts are common to all, for "nothing is possessed individually"').
st_cite(in_ecclesiastica_hierarchia_distinguuntur_ordines_secundum_purgare_illuminare_et_perficere, 'in ecclesiastica hierarchia distinguuntur ordines secundum purgare, illuminare et perficere', 'in the ecclesiastical hierarchy the orders are distinguished according to the actions of "cleansing," "enlightening," and "perfecting."').
st_cite(quilibet_angelus_purgat_illuminat_et_perficit, 'sed quilibet Angelus purgat, illuminat et perficit', 'but each of the angels cleanses, enlightens, and perfects').
st_cite(deus_constituit_christum_supra_omnem_principatum_et_potestatem_et_virtutem_et_dominationem, 'Deus constituit Christum hominem supra omnem principatum et potestatem et virtutem et dominationem; qui sunt diversi ordines Angelorum, et quidam eorum ad unam hierarchiam pertinent', '"God has set the Man Christ above all principality and power, and virtue, and dominion": which are the various orders of the angels, and some of them belong to one hierarchy').
st_cite(una_hierarchia_est_una_multitudo_ordinata_uno_modo_sub_principis_gubernatione, 'una hierarchia est unus principatus, idest una multitudo ordinata uno modo sub principis gubernatione', 'one hierarchy is one principality—that is, one multitude ordered in one way under the rule of a prince').
st_cite(non_esset_multitudo_ordinata_sed_confusa_si_diversi_ordines_non_essent, 'non autem esset multitudo ordinata, sed confusa, si in multitudine diversi ordines non essent. Ipsa ergo ratio hierarchiae requirit ordinum diversitatem', 'now such a multitude would not be ordered, but confused, if there were not in it different orders. So the nature of a hierarchy requires diversity of orders').
st_cite(in_qualibet_hierarchia_angelica_omnis_diversitas_ordinum_ad_tria_reducitur, 'sic igitur et in qualibet hierarchia angelica ordines distinguuntur secundum diversos actus et officia; et omnis ista diversitas ad tria reducitur, scilicet ad summum, medium et infimum', 'in the same way we find in each angelic hierarchy the orders distinguished according to their actions and offices, and all this diversity is reduced to three—namely, to the summit, the middle, and the base').
st_cite(secundum_distinctionem_harum_actionum_non_distinguuntur_caelestes_ordines, 'et sic secundum distinctionem harum actionum non distinguuntur caelestes ordines', 'thus the heavenly orders are not distinguished by reason of these').
st_cite(sed_secundum_alias_differentias_actionum, 'sed secundum alias differentias actionum', 'but by reason of other different acts').

%   ================================================================
%   a.3  Utrum in uno ordine sint plures Angeli.

%   As we know them, in a general way; known perfectly, each angel would
%   have his own order (respondeo(2)).
conclusio(st(i, 108, 3), prop(a, ordo_angelorum_in_communi_distinctus, containing_many_angels)).

%   Obj 1: all the angels are unequal, and equals belong to one order.
ratio(st(i, 108, 3), obj(1),
      [ unius_ordinis_esse_dicuntur_quae_sunt_aequalia - prop(a, containing_many_angels, containing_equal_angels),
        omnes_angeli_inaequales_sunt_ad_invicem - prop(e, ordo_angelorum_in_communi_distinctus, containing_equal_angels) ],
      prop(e, ordo_angelorum_in_communi_distinctus, containing_many_angels)).
%   Obj 2: what one can do sufficiently it is superfluous for many to
%   do, and one angel suffices for one angelic office.
ratio(st(i, 108, 3), obj(2),
      [ quod_pertinet_ad_unum_officium_angelicum_sufficienter_potest_fieri_per_unum_angelum - prop(a, containing_many_angels, containing_many_angels_for_an_office_one_could_fulfil),
        quod_potest_sufficienter_fieri_per_unum_superfluum_est_quod_fiat_per_multa - prop(e, ordo_angelorum_in_communi_distinctus, containing_many_angels_for_an_office_one_could_fulfil) ],
      prop(e, ordo_angelorum_in_communi_distinctus, containing_many_angels)).
%   Obj 3: the lowest of a higher order will be more akin to the highest
%   of the lower than to the highest of his own.
ratio(st(i, 108, 3), obj(3),
      [ non_videtur_quod_magis_sit_unius_ordinis_cum_hoc_quam_cum_illo - prop(a, containing_many_angels, containing_angels_more_akin_among_themselves_than_to_others),
        infimus_superioris_ordinis_magis_conveniet_cum_supremo_inferioris - prop(e, ordo_angelorum_in_communi_distinctus, containing_angels_more_akin_among_themselves_than_to_others) ],
      prop(e, ordo_angelorum_in_communi_distinctus, containing_many_angels)).
ratio(st(i, 108, 3), sed_contra,
      [ sunt_plures_angeli_in_uno_ordine_seraphim - prop(a, ordo_angelorum_in_communi_distinctus, containing_many_angels) ],
      prop(a, ordo_angelorum_in_communi_distinctus, containing_many_angels)).
%   We know the angels imperfectly, and so distinguish their offices and
%   orders only in a general way; and so distinguished, many angels are
%   in one order.
ratio(st(i, 108, 3), respondeo(1),
      [ non_possumus_distinguere_officia_et_ordines_angelorum_nisi_in_communi - prop(a, ordo_angelorum_in_communi_distinctus, distinguished_by_fewer_differences),
        qui_cognoscit_imperfecte_non_potest_distinguere_nisi_in_universali_per_pauciora - prop(a, distinguished_by_fewer_differences, containing_many_angels) ],
      prop(a, ordo_angelorum_in_communi_distinctus, containing_many_angels)).
%   Known perfectly, each angel has his own office and his own order.
ratio(st(i, 108, 3), respondeo(2),
      [ quilibet_angelus_habet_suum_proprium_officium_et_suum_proprium_ordinem - prop(a, angel, having_its_own_office_and_order) ],
      prop(a, angel, having_its_own_office_and_order)).
%   Ad 2: the special distinction by which each angel has his own office
%   is unknown to us; so the angels of an order, as we distinguish it,
%   are not many for one office.
ratio(st(i, 108, 3), ad(2),
      [ quod_potest_sufficienter_fieri_per_unum_superfluum_est_quod_fiat_per_multa - prop(e, ordo_angelorum_in_communi_distinctus, containing_many_angels_for_an_office_one_could_fulfil),
        illa_specialis_distinctio_ordinum_et_officiorum_est_nobis_ignota - prop(a, ordo_angelorum_in_communi_distinctus, containing_many_angels) ],
      prop(o, containing_many_angels, containing_many_angels_for_an_office_one_could_fulfil)).

%   Ad 1: the angels of one order are in some way equal, in the common
%   likeness by which they are in that order, but not simply.
solutio(st(i, 108, 3), 1, distinguo(omnes_angeli_inaequales_sunt_ad_invicem, sensus(simpliciter_loquendo), sensus(quantum_ad_communem_similitudinem_secundum_quam_constituuntur_in_uno_ordine))).
solutio(st(i, 108, 3), 2, nego(quod_pertinet_ad_unum_officium_angelicum_sufficienter_potest_fieri_per_unum_angelum)).
%   Ad 3: angels on the boundary of two orders are more akin in nature,
%   less in fitness for like offices.
solutio(st(i, 108, 3), 3, distinguo(infimus_superioris_ordinis_magis_conveniet_cum_supremo_inferioris, sensus(secundum_propinquitatem_naturae), sensus(secundum_idoneitatem_ad_similia_officia))).

st_cite(unius_ordinis_esse_dicuntur_quae_sunt_aequalia, 'sed unius ordinis esse dicuntur quae sunt aequalia', 'but equals belong to one order').
st_cite(omnes_angeli_inaequales_sunt_ad_invicem, 'dictum est enim supra omnes Angelos inaequales esse ad invicem', 'for it was shown above ... that all the angels are unequal').
st_cite(quod_pertinet_ad_unum_officium_angelicum_sufficienter_potest_fieri_per_unum_angelum, 'sed illud quod pertinet ad unum officium angelicum, sufficienter potest fieri per unum Angelum', 'but that which belongs to one angelic office can be done sufficiently by one angel').
st_cite(quod_potest_sufficienter_fieri_per_unum_superfluum_est_quod_fiat_per_multa, 'quod potest sufficienter fieri per unum, superfluum est quod fiat per multa', 'it is superfluous for a thing to be done by many, which can be done sufficiently by one').
st_cite(non_videtur_quod_magis_sit_unius_ordinis_cum_hoc_quam_cum_illo, 'et sic non videtur quod magis sit unius ordinis cum hoc, quam cum illo', 'and thus he does not seem to be more of one order with the latter than with the former').
st_cite(infimus_superioris_ordinis_magis_conveniet_cum_supremo_inferioris, 'infimus superioris ordinis magis conveniet cum supremo inferioris quam cum supremo sui ordinis', 'the lowest one of the superior order will be more akin to the highest of the inferior order than with the highest of his own order').
st_cite(sunt_plures_angeli_in_uno_ordine_seraphim, 'Isaiae VI dicitur, quod Seraphim clamabant alter ad alterum. Sunt ergo plures Angeli in uno ordine Seraphim', 'it is written: "The Seraphim cried to one another" (Is. 6:3). Therefore there are many angels in the one order of the Seraphim').
st_cite(non_possumus_distinguere_officia_et_ordines_angelorum_nisi_in_communi, 'nos autem imperfecte Angelos cognoscimus, et eorum officia ... Unde non possumus distinguere officia et ordines Angelorum, nisi in communi', 'now our knowledge of the angels is imperfect ... Hence we can only distinguish the angelic offices and orders in a general way').
st_cite(qui_cognoscit_imperfecte_non_potest_distinguere_nisi_in_universali_per_pauciora, 'qui autem cognoscit eas imperfecte, non potest distinguere nisi in universali, quae quidem distinctio fit per pauciora', 'whereas he who knows a thing in an imperfect manner can only distinguish it in a general way, and only as regards a few points').
st_cite(quilibet_angelus_habet_suum_proprium_officium_et_suum_proprium_ordinem, 'si autem perfecte cognosceremus officia Angelorum, et eorum distinctiones, perfecte sciremus quod quilibet Angelus habet suum proprium officium et suum proprium ordinem in rebus', 'but if we knew the offices and distinctions of the angels perfectly, we should know perfectly that each angel has his own office and his own order among things').
st_cite(illa_specialis_distinctio_ordinum_et_officiorum_est_nobis_ignota, 'illa specialis distinctio ordinum et officiorum secundum quam quilibet Angelus habet proprium officium et ordinem, est nobis ignota', 'that special distinction of orders and offices wherein each angel has his own office and order, is hidden from us').

%   ================================================================
%   a.4  Utrum distinctio hierarchiarum et ordinum sit a natura.

conclusio(st(i, 108, 4), prop(a, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts)).

%   Obj 1: hierarchy is a sacred principality approaching likeness to
%   God, and sanctity and deiformity are in the angels by grace.
ratio(st(i, 108, 4), obj(1),
      [ sanctitas_et_deiformitas_est_in_angelis_per_gratiam_non_per_naturam - prop(e, made_according_to_sanctity_and_deiformity, made_also_according_to_natural_gifts),
        hierarchia_dicitur_sacer_principatus_qui_deiforme_similat - prop(a, distinctio_ordinum_in_angelis, made_according_to_sanctity_and_deiformity) ],
      prop(e, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts)).
%   Obj 2: the Seraphim are called burning, which belongs to charity,
%   which is from grace.
ratio(st(i, 108, 4), obj(2),
      [ caritas_non_est_a_natura_sed_a_gratia - prop(e, made_according_to_charity, made_also_according_to_natural_gifts),
        seraphim_dicuntur_ardentes_vel_incendentes - prop(a, distinctio_ordinum_in_angelis, made_according_to_charity) ],
      prop(e, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts)).
%   Obj 3: the ecclesiastical hierarchy is copied from the heavenly, and
%   the orders among men are by grace, not by nature.
ratio(st(i, 108, 4), obj(3),
      [ ordines_in_hominibus_non_sunt_per_naturam_sed_per_donum_gratiae - prop(e, an_order_like_those_of_the_ecclesiastical_hierarchy, made_also_according_to_natural_gifts),
        hierarchia_ecclesiastica_exemplatur_a_caelesti - prop(a, distinctio_ordinum_in_angelis, an_order_like_those_of_the_ecclesiastical_hierarchy) ],
      prop(e, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts)).
ratio(st(i, 108, 4), sed_contra,
      [ distinctio_ordinum_est_non_solum_secundum_dona_gratuita_sed_etiam_naturalia - prop(a, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts) ],
      prop(a, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts)).
%   The order of government is taken from the end; and the end of the
%   angels is twofold, one according to the faculty of their nature, by
%   which the orders are distinguished by natural gifts.
ratio(st(i, 108, 4), respondeo(1),
      [ ordo_gubernationis_attenditur_per_respectum_ad_finem - prop(a, distinctio_ordinum_in_angelis, ordo_attentus_per_respectum_ad_finem_angelorum),
        secundum_respectum_ad_finem_naturalem_distinguuntur_ordines_secundum_naturalia_dona - prop(a, ordo_attentus_per_respectum_ad_finem_angelorum, made_also_according_to_natural_gifts) ],
      prop(a, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts)).
%   As to the supernatural end, the orders are distinguished completively
%   by gifts of grace, dispositively by gifts of nature, since grace is
%   given to the angels according to their natural capacity.
ratio(st(i, 108, 4), respondeo(2),
      [ ordines_distinguuntur_completive_secundum_dona_gratuita_dispositive_secundum_naturalia - prop(a, distinctio_ordinum_in_angelis, made_completively_according_to_gifts_of_grace) ],
      prop(a, distinctio_ordinum_in_angelis, made_completively_according_to_gifts_of_grace)).
%   Hence the sanctity and the charity by which the orders are
%   distinguished go with natural gifts (answering objections 1 and 2).
ratio(st(i, 108, 4), respondeo(3),
      [ angelis_data_sunt_dona_gratuita_secundum_capacitatem_naturalium - prop(a, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts),
        hierarchia_dicitur_sacer_principatus_qui_deiforme_similat - prop(a, distinctio_ordinum_in_angelis, made_according_to_sanctity_and_deiformity) ],
      prop(i, made_according_to_sanctity_and_deiformity, made_also_according_to_natural_gifts)).
ratio(st(i, 108, 4), respondeo(4),
      [ angelis_data_sunt_dona_gratuita_secundum_capacitatem_naturalium - prop(a, distinctio_ordinum_in_angelis, made_also_according_to_natural_gifts),
        seraphim_dicuntur_ardentes_vel_incendentes - prop(a, distinctio_ordinum_in_angelis, made_according_to_charity) ],
      prop(i, made_according_to_charity, made_also_according_to_natural_gifts)).

%   "Et per hoc patet responsio ad obiecta."
solutio(st(i, 108, 4), 1, distinguo(sanctitas_et_deiformitas_est_in_angelis_per_gratiam_non_per_naturam, sensus(completive_secundum_dona_gratuita), sensus(dispositive_secundum_dona_naturalia))).
solutio(st(i, 108, 4), 2, distinguo(caritas_non_est_a_natura_sed_a_gratia, sensus(caritas_ut_donum_gratiae_completivum), sensus(caritas_data_secundum_capacitatem_naturalium))).
%   Among men, unlike the angels, grace is not given according to
%   natural capacity.
solutio(st(i, 108, 4), 3, distinguo(hierarchia_ecclesiastica_exemplatur_a_caelesti, sensus(quantum_ad_rationem_ordinis_in_communi), sensus(quantum_ad_dona_gratuita_secundum_capacitatem_naturalium_data))).

st_cite(sanctitas_et_deiformitas_est_in_angelis_per_gratiam_non_per_naturam, 'sed sanctitas et deiformitas est in Angelis per gratiam, non per naturam', 'but sanctity and resemblance to God is in the angels by grace, and not by nature').
st_cite(hierarchia_dicitur_sacer_principatus_qui_deiforme_similat, 'hierarchia enim dicitur sacer principatus, et in definitione eius Dionysius ponit quod deiforme, quantum possibile est, similat', 'for hierarchy is "a sacred principality," and Dionysius places in its definition that it "approaches a resemblance to God, as far as may be"').
st_cite(caritas_non_est_a_natura_sed_a_gratia, 'hoc autem videtur ad caritatem pertinere, quae non est a natura, sed a gratia', 'this belongs to charity which comes not from nature but from grace').
st_cite(seraphim_dicuntur_ardentes_vel_incendentes, 'Seraphim dicuntur ardentes, vel incendentes, ut Dionysius dicit VII cap. Cael. Hier.', 'the Seraphim are called "burning" or "kindling," as Dionysius says (Coel. Hier. vii)').
st_cite(ordines_in_hominibus_non_sunt_per_naturam_sed_per_donum_gratiae, 'sed ordines in hominibus non sunt per naturam, sed per donum gratiae', 'but the orders among men are not from nature, but by the gift of grace').
st_cite(hierarchia_ecclesiastica_exemplatur_a_caelesti, 'hierarchia ecclesiastica exemplatur a caelesti', 'the ecclesiastical hierarchy is copied from the heavenly').
st_cite(distinctio_ordinum_est_non_solum_secundum_dona_gratuita_sed_etiam_naturalia, 'distinctio ergo ordinum in Angelis est non solum secundum dona gratuita, sed etiam secundum dona naturalia', 'therefore the distinction of orders among the angels is not only by gifts of grace, but also by gifts of nature').
st_cite(ordo_gubernationis_attenditur_per_respectum_ad_finem, 'ordo gubernationis, qui est ordo multitudinis sub principatu existentis, attenditur per respectum ad finem', 'the order of government, which is the order of a multitude under authority, is derived from its end').
st_cite(secundum_respectum_ad_finem_naturalem_distinguuntur_ordines_secundum_naturalia_dona, 'uno modo, secundum facultatem suae naturae, ut scilicet cognoscant et ament Deum naturali cognitione et amore. Et secundum respectum ad hunc finem, distinguuntur ordines Angelorum secundum naturalia dona', 'first, according to the faculty of nature, so that they may know and love God by natural knowledge and love; and according to their relation to this end the orders of the angels are distinguished by natural gifts').
st_cite(ordines_distinguuntur_completive_secundum_dona_gratuita_dispositive_secundum_naturalia, 'ordines distinguuntur in Angelis completive quidem secundum dona gratuita, dispositive autem secundum dona naturalia', 'the orders in the angels are adequately distinguished by the gifts of grace, but dispositively by natural gifts').
st_cite(angelis_data_sunt_dona_gratuita_secundum_capacitatem_naturalium, 'quia Angelis data sunt dona gratuita secundum capacitatem naturalium, quod non est in hominibus', 'forasmuch as to the angels are given gratuitous gifts according to the capacity of their natural gifts; which is not the case with men').

%   ================================================================
%   a.5  De nominibus et proprietatibus singulorum ordinum.

conclusio(st(i, 108, 5), prop(a, nominatio_ordinum_angelorum, fitting)).

%   Obj 1: all the heavenly spirits are called angels and heavenly
%   virtues, and common names should not be appropriated to some.
ratio(st(i, 108, 5), obj(1),
      [ nomina_communia_inconvenienter_aliquibus_appropriantur - prop(e, a_naming_that_appropriates_common_names_to_some, fitting),
        omnes_caelestes_spiritus_dicuntur_et_angeli_et_virtutes_caelestes - prop(a, nominatio_ordinum_angelorum, a_naming_that_appropriates_common_names_to_some) ],
      prop(e, nominatio_ordinum_angelorum, fitting)).
%   Obj 2: to be Lord is proper to God.
ratio(st(i, 108, 5), obj(2),
      [ esse_dominum_est_proprium_dei - prop(e, a_naming_that_gives_creatures_what_is_proper_to_god, fitting),
        implicitum_unus_ordo_caelestium_spirituum_dominationes_vocatur - prop(a, nominatio_ordinum_angelorum, a_naming_that_gives_creatures_what_is_proper_to_god) ],
      prop(e, nominatio_ordinum_angelorum, fitting)).
%   Obj 3: "Dominations", "Principalities" and "Powers" all seem to
%   belong to government.
ratio(st(i, 108, 5), obj(3),
      [ implicitum_tribus_ordinibus_nomina_idem_significantia_inconvenienter_imponuntur - prop(e, a_naming_of_three_orders_by_names_belonging_to_government, fitting),
        nomen_dominationis_principatuum_et_potestatum_ad_gubernationem_pertinet - prop(a, nominatio_ordinum_angelorum, a_naming_of_three_orders_by_names_belonging_to_government) ],
      prop(e, nominatio_ordinum_angelorum, fitting)).
%   Obj 4: archangels are as it were angel princes, a name that belongs
%   only to the Principalities.
ratio(st(i, 108, 5), obj(4),
      [ non_debet_hoc_nomen_imponi_alii_ordini_quam_ordini_principatuum - prop(e, a_naming_that_calls_another_order_than_the_principalities_angel_princes, fitting),
        archangeli_dicuntur_quasi_principes_angeli - prop(a, nominatio_ordinum_angelorum, a_naming_that_calls_another_order_than_the_principalities_angel_princes) ],
      prop(e, nominatio_ordinum_angelorum, fitting)).
%   Obj 5: "Seraphim" comes from ardor, "Cherubim" from knowledge, and
%   charity and knowledge are common to all the angels.
ratio(st(i, 108, 5), obj(5),
      [ implicitum_a_donis_communibus_non_debent_esse_nomina_specialium_ordinum - prop(e, a_naming_of_particular_orders_from_common_gifts, fitting),
        caritas_et_scientia_sunt_dona_communia_omnibus_angelis - prop(a, nominatio_ordinum_angelorum, a_naming_of_particular_orders_from_common_gifts) ],
      prop(e, nominatio_ordinum_angelorum, fitting)).
%   Obj 6: God sits in the rational creature by being known and loved;
%   so there ought to be no order of Thrones besides the Cherubim and
%   Seraphim.
ratio(st(i, 108, 5), obj(6),
      [ non_debet_esse_alius_ordo_thronorum_ab_ordine_cherubim_et_seraphim - prop(e, a_naming_that_distinguishes_the_thrones_from_the_cherubim_and_seraphim, fitting),
        implicitum_nominatio_ordinum_ponit_ordinem_thronorum_ab_ordine_cherubim_et_seraphim - prop(a, nominatio_ordinum_angelorum, a_naming_that_distinguishes_the_thrones_from_the_cherubim_and_seraphim) ],
      prop(e, nominatio_ordinum_angelorum, fitting)).
ratio(st(i, 108, 5), sed_contra,
      [ auctoritas_sacrae_scripturae_quae_sic_eos_nominat - prop(a, nominatio_ordinum_angelorum, fitting) ],
      prop(a, nominatio_ordinum_angelorum, fitting)).
%   The proper name of each order designates its property; and a thing
%   is properly named not from what it participates imperfectly, nor from
%   what it has in excess, but from what is coequal to it.
ratio(st(i, 108, 5), respondeo,
      [ propria_nomina_singulorum_ordinum_proprietates_eorum_designant - prop(a, nominatio_ordinum_angelorum, a_naming_from_the_property_of_each_order),
        aliquid_nominari_debet_ab_eo_quod_est_sibi_quasi_coaequatum - prop(a, a_naming_from_the_property_of_each_order, fitting) ],
      prop(a, nominatio_ordinum_angelorum, fitting)).
%   Ad 6: the Thrones excel the lower orders in knowing immediately in
%   God the types of the divine works; and this excellence does not
%   include the other two.
ratio(st(i, 108, 5), ad(6),
      [ in_excellentia_thronorum_non_includuntur_aliae_duae - prop(a, a_naming_that_distinguishes_the_thrones_from_the_cherubim_and_seraphim, a_naming_from_the_property_of_each_order),
        aliquid_nominari_debet_ab_eo_quod_est_sibi_quasi_coaequatum - prop(a, a_naming_from_the_property_of_each_order, fitting) ],
      prop(a, a_naming_that_distinguishes_the_thrones_from_the_cherubim_and_seraphim, fitting)).

%   Ad 1: the common name remains as it were proper to the lowest order,
%   which adds no excellence to the common manifestation; and "virtue"
%   names an order as meaning a certain excess of strength.
solutio(st(i, 108, 5), 1, distinguo(omnes_caelestes_spiritus_dicuntur_et_angeli_et_virtutes_caelestes, sensus(nomina_communia_secundum_aliam_significationem_propria), sensus(nomina_communia_secundum_communem_significationem_appropriata))).
%   Ad 2: dominion is in God singularly by excess, in the angels by
%   participation.
solutio(st(i, 108, 5), 2, distinguo(esse_dominum_est_proprium_dei, sensus(dominium_per_excessum_singulariter_in_deo), sensus(dominium_per_participationem))).
%   Ad 3: the three names belong to government in different ways.
solutio(st(i, 108, 5), 3, distinguo(nomen_dominationis_principatuum_et_potestatum_ad_gubernationem_pertinet, sensus(diversimode_ad_gubernationem_pertinentia), sensus(eodem_modo_ad_gubernationem_pertinentia))).
%   Ad 4: the Archangels are princes with respect to the Angels, angels
%   with respect to the Principalities.
solutio(st(i, 108, 5), 4, distinguo(non_debet_hoc_nomen_imponi_alii_ordini_quam_ordini_principatuum, sensus(principes_simpliciter), sensus(principes_respectu_angelorum))).
%   Ad 5: "Seraphim" is named not from charity only, but from its excess;
%   "Cherubim" from an excess of knowledge.
solutio(st(i, 108, 5), 5, distinguo(caritas_et_scientia_sunt_dona_communia_omnibus_angelis, sensus(a_donis_communibus), sensus(a_donis_communibus_secundum_communem_mensuram))).
solutio(st(i, 108, 5), 6, nego(non_debet_esse_alius_ordo_thronorum_ab_ordine_cherubim_et_seraphim)).

st_cite(nomina_communia_inconvenienter_aliquibus_appropriantur, 'sed nomina communia inconvenienter aliquibus appropriantur', 'but common names should not be appropriated to individuals').
st_cite(omnes_caelestes_spiritus_dicuntur_et_angeli_et_virtutes_caelestes, 'omnes enim caelestes spiritus dicuntur et Angeli et virtutes caelestes', 'for all the heavenly spirits are called angels and heavenly virtues').
st_cite(esse_dominum_est_proprium_dei, 'esse dominum est proprium Dei; secundum illud Psal. XCIX scitote quoniam dominus ipse est Deus', 'it belongs to God alone to be Lord, according to the words, "Know ye that the Lord He is God" (Ps. 99:3)').
st_cite(implicitum_unus_ordo_caelestium_spirituum_dominationes_vocatur, '(implicitum:) unus ordo caelestium spirituum dominationes vocatur', '(implicit:) one order of the heavenly spirits is called "Dominations"').
st_cite(implicitum_tribus_ordinibus_nomina_idem_significantia_inconvenienter_imponuntur, '(implicitum:) tribus ordinibus nomina idem significantia inconvenienter imponuntur', '(implicit:) names signifying the same are not properly applied to three orders').
st_cite(nomen_dominationis_principatuum_et_potestatum_ad_gubernationem_pertinet, 'nomen dominationis ad gubernationem pertinere videtur. Similiter autem et nomen principatuum, et potestatum', 'the name "Domination" seems to imply government and likewise the names "Principalities" and "Powers."').
st_cite(non_debet_hoc_nomen_imponi_alii_ordini_quam_ordini_principatuum, 'non ergo hoc nomen debet imponi alii ordini quam ordini principatuum', 'therefore this name ought not to be given to any other order than to the "Principalities."').
st_cite(archangeli_dicuntur_quasi_principes_angeli, 'Archangeli dicuntur quasi principes Angeli', 'archangels are as it were angel princes').
st_cite(implicitum_a_donis_communibus_non_debent_esse_nomina_specialium_ordinum, '(implicitum:) a donis communibus omnibus Angelis non debent esse nomina specialium ordinum', '(implicit:) gifts common to all the angels ought not to give names to particular orders').
st_cite(caritas_et_scientia_sunt_dona_communia_omnibus_angelis, 'nomen Seraphim imponitur ab ardore qui ad caritatem pertinet, nomen autem Cherubim imponitur a scientia. Caritas autem et scientia sunt dona communia omnibus Angelis', 'the name "Seraphim" is derived from ardor, which pertains to charity; and the name "Cherubim" from knowledge. But charity and knowledge are gifts common to all the angels').
st_cite(non_debet_esse_alius_ordo_thronorum_ab_ordine_cherubim_et_seraphim, 'throni dicuntur sedes. Sed ex hoc ipso Deus in creatura rationali sedere dicitur, quod ipsum cognoscit et amat. Non ergo debet esse alius ordo thronorum ab ordine Cherubim et Seraphim', 'Thrones are seats. But from the fact that God knows and loves the rational creature He is said to sit within it. Therefore there ought not to be any order of "Thrones" besides the "Cherubim" and "Seraphim."').
st_cite(implicitum_nominatio_ordinum_ponit_ordinem_thronorum_ab_ordine_cherubim_et_seraphim, '(implicitum:) in nominatione ordinum ponitur ordo thronorum alius ab ordine Cherubim et Seraphim', '(implicit:) the naming of the orders sets an order of "Thrones" besides the "Cherubim" and "Seraphim"').
st_cite(auctoritas_sacrae_scripturae_quae_sic_eos_nominat, 'sed contra est auctoritas sacrae Scripturae, quae sic eos nominat', 'on the contrary is the authority of Holy Scripture wherein they are so named').
st_cite(propria_nomina_singulorum_ordinum_proprietates_eorum_designant, 'propria nomina singulorum ordinum proprietates eorum designant, ut Dionysius dicit VII cap. Cael. Hier.', 'the proper name of each order expresses its property').
st_cite(aliquid_nominari_debet_ab_eo_quod_est_sibi_quasi_coaequatum, 'si ergo aliquid nominari debeat nomine designante proprietatem ipsius, non debet nominari ab eo quod imperfecte participat, neque ab eo quod excedenter habet; sed ab eo quod est sibi quasi coaequatum', 'therefore, if anything is to be called by a name designating its property, it ought not to be named from what it participates imperfectly, nor from that which it possesses in excess, but from that which is adequate thereto').
st_cite(in_excellentia_thronorum_non_includuntur_aliae_duae, 'ordo thronorum habet excellentiam prae inferioribus ordinibus in hoc, quod immediate in Deo rationes divinorum operum cognoscere possunt ... non tamen in illa quae est thronorum, includuntur aliae duae', 'the order of the "Thrones" excels the inferior orders as having an immediate knowledge of the types of the Divine works ... yet the gift belonging to the "Thrones" does not include the other two').

%   ================================================================
%   a.6  De comparatione ordinum ad invicem.

conclusio(st(i, 108, 6), prop(a, assignatio_ordinum_secundum_dionysium, fitting)).
conclusio(st(i, 108, 6), prop(a, assignatio_ordinum_secundum_gregorium, fitting)).

%   Obj 1: the order of prelates is the highest, and the Dominations,
%   Principalities and Powers by their names imply prelacy.
ratio(st(i, 108, 6), obj(1),
      [ ordo_praelatorum_videtur_esse_supremus - prop(e, a_ranking_of_the_orders_named_from_conversion_to_god_above_those_named_from_prelacy, fitting),
        implicitum_dionysius_ponit_ordines_nominatos_a_conversione_ad_deum_supra_nominatos_a_praelatione - prop(a, assignatio_ordinum_secundum_dionysium, a_ranking_of_the_orders_named_from_conversion_to_god_above_those_named_from_prelacy) ],
      prop(e, assignatio_ordinum_secundum_dionysium, fitting)).
%   Obj 2: the nearer an order is to God the higher it is, and the
%   Thrones are nearest, as nothing is nearer the sitter than his seat.
ratio(st(i, 108, 6), obj(2),
      [ ordo_thronorum_videtur_esse_deo_propinquissimus - prop(e, a_ranking_of_the_thrones_below_the_cherubim_and_seraphim, fitting),
        implicitum_dionysius_ponit_thronos_ut_ultimos_primae_hierarchiae - prop(a, assignatio_ordinum_secundum_dionysium, a_ranking_of_the_thrones_below_the_cherubim_and_seraphim) ],
      prop(e, assignatio_ordinum_secundum_dionysium, fitting)).
%   Obj 3: knowledge comes before love, and intellect is higher than
%   will.
ratio(st(i, 108, 6), obj(3),
      [ scientia_est_prior_quam_amor - prop(e, a_ranking_of_the_seraphim_above_the_cherubim, fitting),
        implicitum_dionysius_ponit_seraphim_ut_primos_cherubim_ut_medios - prop(a, assignatio_ordinum_secundum_dionysium, a_ranking_of_the_seraphim_above_the_cherubim) ],
      prop(e, assignatio_ordinum_secundum_dionysium, fitting)).
%   Obj 4: Gregory places the Principalities above the Powers, not
%   immediately above the Archangels.
ratio(st(i, 108, 6), obj(4),
      [ gregorius_ponit_principatus_supra_potestates - prop(e, a_ranking_of_the_principalities_immediately_above_the_archangels, fitting),
        principatus_collocantur_immediate_supra_archangelos_ut_dionysius_dicit - prop(a, assignatio_ordinum_secundum_dionysium, a_ranking_of_the_principalities_immediately_above_the_archangels) ],
      prop(e, assignatio_ordinum_secundum_dionysium, fitting)).
ratio(st(i, 108, 6), sed_contra,
      [ dionysius_ponit_in_prima_hierarchia_seraphim_cherubim_thronos - prop(a, assignatio_ordinum_secundum_dionysium, fitting) ],
      prop(a, assignatio_ordinum_secundum_dionysium, fitting)).
%   Dionysius's placing: the highest of a lower order always has
%   affinity with the lowest of the higher, and so it is in his order:
%   the Seraphim with the Holy Ghost, the Thrones with the Dominations,
%   the Powers with the Principalities.
ratio(st(i, 108, 6), respondeo(1),
      [ semper_summum_inferioris_ordinis_affinitatem_habet_cum_ultimo_superioris - prop(a, an_order_in_which_the_highest_of_the_lower_is_akin_to_the_lowest_of_the_higher, fitting),
        in_assignatione_dionysii_supremus_ordo_primae_hierarchiae_affinitatem_habet_cum_spiritu_sancto - prop(a, assignatio_ordinum_secundum_dionysium, an_order_in_which_the_highest_of_the_lower_is_akin_to_the_lowest_of_the_higher) ],
      prop(a, assignatio_ordinum_secundum_dionysium, fitting)).
%   Gregory's placing: the orders under the Dominations are disposed
%   according to those on whom the divine ministries are exercised.
ratio(st(i, 108, 6), respondeo(2),
      [ dispositio_ordinum_quam_gregorius_ponit_congruitatem_habet - prop(a, an_order_disposed_according_to_those_on_whom_the_divine_ministries_are_exercised, fitting),
        ordines_dominationibus_subiecti_disponuntur_secundum_dispositionem_eorum_in_quos_ministeria_exercentur - prop(a, assignatio_ordinum_secundum_gregorium, an_order_disposed_according_to_those_on_whom_the_divine_ministries_are_exercised) ],
      prop(a, assignatio_ordinum_secundum_gregorium, fitting)).
%   Ad 1: the angels are more subject to God than they preside over
%   lower things, and the latter derives from the former.
ratio(st(i, 108, 6), ad(1),
      [ ordines_nominati_a_praelatione_non_sunt_supremi_sed_magis_nominati_a_conversione_ad_deum - prop(a, a_ranking_of_the_orders_named_from_conversion_to_god_above_those_named_from_prelacy, fitting) ],
      prop(a, a_ranking_of_the_orders_named_from_conversion_to_god_above_those_named_from_prelacy, fitting)).
%   Ad 2: the nearness to God named by "Thrones" belongs also to the
%   Cherubim and Seraphim, and more excellently.
ratio(st(i, 108, 6), ad(2),
      [ propinquitas_ad_deum_quae_designatur_nomine_thronorum_convenit_excellentius_cherubim_et_seraphim - prop(a, a_ranking_of_the_thrones_below_the_cherubim_and_seraphim, fitting) ],
      prop(a, a_ranking_of_the_thrones_below_the_cherubim_and_seraphim, fitting)).
%   Ad 3: of lower things knowledge excels love; of higher things, and
%   above all of God, love excels knowledge.
ratio(st(i, 108, 6), ad(3),
      [ superiorum_dilectio_et_praecipue_dei_praeeminet_cognitioni - prop(a, a_ranking_of_the_seraphim_above_the_cherubim, fitting) ],
      prop(a, a_ranking_of_the_seraphim_above_the_cherubim, fitting)).
%   Ad 4: the placings of Dionysius and Gregory differ little or nothing
%   in reality.
ratio(st(i, 108, 6), ad(4),
      [ principatus_collocantur_immediate_supra_archangelos_ut_dionysius_dicit - prop(a, assignatio_ordinum_secundum_dionysium, a_ranking_of_the_principalities_immediately_above_the_archangels),
        dispositiones_ordinum_secundum_dionysium_et_gregorium_parum_vel_nihil_differunt - prop(a, assignatio_ordinum_secundum_dionysium, fitting) ],
      prop(i, a_ranking_of_the_principalities_immediately_above_the_archangels, fitting)).

solutio(st(i, 108, 6), 1, nego(ordo_praelatorum_videtur_esse_supremus)).
solutio(st(i, 108, 6), 2, nego(ordo_thronorum_videtur_esse_deo_propinquissimus)).
solutio(st(i, 108, 6), 3, nego(scientia_est_prior_quam_amor)).
%   Ad 4: Gregory's "Principalities", who preside over good spirits, are
%   Dionysius's "Virtues"; his "Virtues", who work miracles, are
%   Dionysius's "Principalities".
solutio(st(i, 108, 6), 4, distinguo(gregorius_ponit_principatus_supra_potestates, sensus(principatus_ut_gregorius_nomen_exponit), sensus(principatus_ut_dionysius_nomen_exponit))).

st_cite(ordo_praelatorum_videtur_esse_supremus, 'ordo enim praelatorum videtur esse supremus. Sed dominationes, principatus et potestates ex ipsis nominibus praelationem quandam habent', 'for the order of prelates is the highest. But the names of "Dominations," "Principalities," and "Powers" of themselves imply prelacy').
st_cite(implicitum_dionysius_ponit_ordines_nominatos_a_conversione_ad_deum_supra_nominatos_a_praelatione, '(implicitum:) Dionysius ponit ordines nominatos a conversione ad Deum supra ordines nominatos a praelatione', '(implicit:) Dionysius places the orders named from their relation to God above those named from prelacy').
st_cite(ordo_thronorum_videtur_esse_deo_propinquissimus, 'quanto aliquis ordo est Deo propinquior, tanto est superior. Sed ordo thronorum videtur esse Deo propinquissimus, nihil enim coniungitur propinquius sedenti, quam sua sedes', 'the nearer an order is to God, the higher it is. But the order of "Thrones" is the nearest to God; for nothing is nearer to the sitter than the seat').
st_cite(implicitum_dionysius_ponit_thronos_ut_ultimos_primae_hierarchiae, '(implicitum:) Dionysius ponit thronos ut ultimos in prima hierarchia, infra Cherubim et Seraphim', '(implicit:) Dionysius places the "Thrones" last in the first hierarchy, below the "Cherubim" and "Seraphim"').
st_cite(scientia_est_prior_quam_amor, 'scientia est prior quam amor; et intellectus videtur esse altior quam voluntas', 'knowledge comes before love, and intellect is higher than will').
st_cite(implicitum_dionysius_ponit_seraphim_ut_primos_cherubim_ut_medios, '(implicitum:) Dionysius ponit Seraphim ut primos, Cherubim ut medios', '(implicit:) Dionysius places the "Seraphim" first and the "Cherubim" in the middle').
st_cite(gregorius_ponit_principatus_supra_potestates, 'Gregorius ponit principatus supra potestates', 'Gregory ... places the "Principalities" above the "Powers."').
st_cite(principatus_collocantur_immediate_supra_archangelos_ut_dionysius_dicit, 'non ergo collocantur immediate supra Archangelos, ut Dionysius dicit', 'these therefore are not placed immediately above the Archangels, as Dionysius says').
st_cite(dionysius_ponit_in_prima_hierarchia_seraphim_cherubim_thronos, 'Dionysius ponit, in prima quidem hierarchia. Seraphim ut primos, Cherubim ut medios, thronos ut ultimos; in media vero, dominationes ut primos, virtutes ut medios, potestates ut ultimos; in ultima, principatus ut primos, Archangelos ut medios, Angelos ut ultimos', 'Dionysius ..., places in the highest hierarchy the "Seraphim" as the first, the "Cherubim" as the middle, the "Thrones" as the last; in the middle hierarchy he places the "Dominations," as the first, the "Virtues" in the middle, the "Powers" last; in the lowest hierarchy the "Principalities" first, then the "Archangels," and lastly the "Angels."').
st_cite(semper_summum_inferioris_ordinis_affinitatem_habet_cum_ultimo_superioris, 'invenitur autem congrua haec ordinum assignatio. Nam semper summum inferioris ordinis affinitatem habet cum ultimo superioris', 'this explanation of the orders is quite a reasonable one. For the highest in an inferior order always has affinity to the lowest in the higher order').
st_cite(in_assignatione_dionysii_supremus_ordo_primae_hierarchiae_affinitatem_habet_cum_spiritu_sancto, 'primus autem ordo est divinarum personarum, qui terminatur ad spiritum sanctum, qui est amor procedens, cum quo affinitatem habet supremus ordo primae hierarchiae, ab incendio amoris denominatus', 'now the first order is that of the Divine Persons, which terminates in the Holy Ghost, Who is Love proceeding, with Whom the highest order of the first hierarchy has affinity, denominated as it is from the fire of love').
st_cite(dispositio_ordinum_quam_gregorius_ponit_congruitatem_habet, 'dispositio etiam ordinum quam Gregorius ponit, congruitatem habet', 'the disposition of the orders which is mentioned by Gregory is also reasonable').
st_cite(ordines_dominationibus_subiecti_disponuntur_secundum_dispositionem_eorum_in_quos_ministeria_exercentur, 'nam cum dominationes sint definientes et praecipientes ea quae ad divina ministeria pertinent, ordines eis subiecti disponuntur secundum dispositionem eorum in quos divina ministeria exercentur', 'for since the "Dominations" appoint and order what belongs to the Divine ministrations, the orders subject to them are arranged according to the disposition of those things in which the Divine ministrations are effected').
st_cite(ordines_nominati_a_praelatione_non_sunt_supremi_sed_magis_nominati_a_conversione_ad_deum, 'in Angelis potius est quod subiiciuntur Deo, quam quod inferioribus praesident, et hoc derivatur ex illo. Et ideo ordines nominati a praelatione non sunt supremi, sed magis ordines nominati a conversione ad Deum', 'the angel''s subjection to God is greater than their presiding over inferior things; and the latter is derived from the former. Thus the orders which derive their name from presiding are not the first and highest; but rather the orders deriving their name from their nearness and relation to God').
st_cite(propinquitas_ad_deum_quae_designatur_nomine_thronorum_convenit_excellentius_cherubim_et_seraphim, 'illa propinquitas ad Deum quae designatur nomine thronorum, convenit etiam Cherubim et Seraphim, et excellentius', 'the nearness to God designated by the name of the "Thrones," belongs also to the "Cherubim" and "Seraphim," and in a more excellent way').
st_cite(superiorum_dilectio_et_praecipue_dei_praeeminet_cognitioni, 'et ideo inferiorum quidem cognitio praeeminet dilectioni, superiorum autem dilectio, et praecipue Dei, praeeminet cognitioni', 'therefore to know lower things is better than to love them; and to love the higher things, God above all, is better than to know them').
st_cite(dispositiones_ordinum_secundum_dionysium_et_gregorium_parum_vel_nihil_differunt, 'si quis diligenter consideret dispositiones ordinum secundum Dionysium et Gregorium, parum vel nihil differunt, si ad rem referantur', 'a careful comparison will show that little or no difference exists in reality between the dispositions of the orders according to Dionysius and Gregory').

%   ================================================================
%   a.7  Utrum ordines durent post diem iudicii.

conclusio(st(i, 108, 7), prop(a, ordo_angelicus, remaining_after_the_day_of_judgment)).

%   Obj 1: Christ will bring to naught all principality and power; by
%   parity all the other orders.
ratio(st(i, 108, 7), obj(1),
      [ pari_ratione_omnes_alii_ordines_evacuabuntur - if(prop(e, principatus_et_potestas, remaining_after_the_day_of_judgment), prop(e, ordo_angelicus, remaining_after_the_day_of_judgment)),
        christus_evacuabit_omnem_principatum_et_potestatem - prop(e, principatus_et_potestas, remaining_after_the_day_of_judgment) ],
      prop(e, ordo_angelicus, remaining_after_the_day_of_judgment)).
%   Obj 2: the office of the orders is to cleanse, enlighten and perfect,
%   and after the Judgment no angel will enlighten another.
ratio(st(i, 108, 7), obj(2),
      [ post_diem_iudicii_unus_angelus_non_illuminabit_alium - prop(e, ordered_to_cleansing_enlightening_and_perfecting, remaining_after_the_day_of_judgment),
        ad_officium_angelicorum_ordinum_pertinet_purgare_illuminare_et_perficere - prop(a, ordo_angelicus, ordered_to_cleansing_enlightening_and_perfecting) ],
      prop(e, ordo_angelicus, remaining_after_the_day_of_judgment)).
%   Obj 3: the angelic offices are ordered to leading men to salvation,
%   and all the elect reach it by the Day of Judgment.
ratio(st(i, 108, 7), obj(3),
      [ omnes_electi_usque_ad_diem_iudicii_salutem_consequuntur - prop(e, ordered_to_leading_men_to_salvation, remaining_after_the_day_of_judgment),
        officia_angelorum_ordinantur_ad_hoc_quod_homines_ad_salutem_adducantur - prop(a, ordo_angelicus, ordered_to_leading_men_to_salvation) ],
      prop(e, ordo_angelicus, remaining_after_the_day_of_judgment)).
ratio(st(i, 108, 7), sed_contra,
      [ stellae_manentes_in_ordine_et_cursu_suo - prop(a, ordo_angelicus, remaining_after_the_day_of_judgment) ],
      prop(a, ordo_angelicus, remaining_after_the_day_of_judgment)).
%   The distinction of grades is by the difference of grace and nature,
%   and both differences will always remain.
ratio(st(i, 108, 7), respondeo(1),
      [ distinctio_graduum_est_in_angelis_secundum_differentiam_gratiae_et_naturae - prop(a, ordo_angelicus, a_distinction_of_grades_by_grace_and_nature),
        utraque_differentia_semper_in_angelis_remanebit - prop(a, a_distinction_of_grades_by_grace_and_nature, remaining_after_the_day_of_judgment) ],
      prop(a, ordo_angelicus, remaining_after_the_day_of_judgment)).
%   The execution of the offices will cease as ordered to leading others
%   to the end, and remain as befitting the end attained.
ratio(st(i, 108, 7), respondeo(2),
      [ executio_officiorum_cessabit_secundum_quod_ordinantur_ad_perducendum_aliquos_ad_finem - prop(o, executio_officii_angelici, remaining_after_the_day_of_judgment) ],
      prop(o, executio_officii_angelici, remaining_after_the_day_of_judgment)).
ratio(st(i, 108, 7), respondeo(3),
      [ executio_officiorum_remanebit_secundum_quod_convenit_in_ultima_finis_consecutione - prop(i, executio_officii_angelici, remaining_after_the_day_of_judgment) ],
      prop(i, executio_officii_angelici, remaining_after_the_day_of_judgment)).
%   Ad 1: principalities and powers will come to an end as to leading
%   others to the end.
ratio(st(i, 108, 7), ad(1),
      [ principatus_et_potestates_evacuabuntur_quantum_ad_hoc_quod_alios_ad_finem_perducant - prop(a, principatus_et_potestas, ceasing_as_to_leading_others_to_the_end) ],
      prop(a, principatus_et_potestas, ceasing_as_to_leading_others_to_the_end)).
%   Ad 2: the lower angels' knowledge depends on the light of the higher
%   for its preserving too; so they will still be enlightened by them.
ratio(st(i, 108, 7), ad(2),
      [ non_excluditur_quin_a_superioribus_illuminentur - prop(a, ordered_to_cleansing_enlightening_and_perfecting, remaining_after_the_day_of_judgment) ],
      prop(a, ordered_to_cleansing_enlightening_and_perfecting, remaining_after_the_day_of_judgment)).

%   Ad 1: the Apostle's words are of the office of leading others to the
%   end, not of the distinction of grades, which remains.
solutio(st(i, 108, 7), 1, nego(pari_ratione_omnes_alii_ordines_evacuabuntur)).
solutio(st(i, 108, 7), 2, nego(post_diem_iudicii_unus_angelus_non_illuminabit_alium)).
%   Ad 3: those already saved will still be enlightened through the
%   angelic ministry.
solutio(st(i, 108, 7), 3, distinguo(officia_angelorum_ordinantur_ad_hoc_quod_homines_ad_salutem_adducantur, sensus(inter_alia_ad_salutem_adducendos), sensus(tantum_ad_salutem_adducendos))).

st_cite(pari_ratione_omnes_alii_ordines_evacuabuntur, 'pari ergo ratione, in illo statu omnes alii ordines evacuabuntur', 'therefore for the same reason all others will be abolished in that state').
st_cite(christus_evacuabit_omnem_principatum_et_potestatem, 'dicit enim apostolus, I ad Cor. XV, quod Christus evacuabit omnem principatum et potestatem, cum tradiderit regnum Deo et patri, quod erit in ultima consummatione', 'for the Apostle says (1 Cor. 15:24), that Christ will "bring to naught all principality and power, when He shall have delivered up the kingdom to God and the Father," and this will be in the final consummation').
st_cite(post_diem_iudicii_unus_angelus_non_illuminabit_alium, 'sed post diem iudicii unus Angelus non purgabit aut illuminabit aut perficiet alium, quia non proficient amplius in scientia', 'but after the Day of Judgment one angel will not cleanse, enlighten, or perfect another, because they will not advance any more in knowledge').
st_cite(ad_officium_angelicorum_ordinum_pertinet_purgare_illuminare_et_perficere, 'ad officium angelicorum ordinum pertinet purgare, illuminare et perficere', 'to the office of the angelic orders it belongs to cleanse, enlighten, and perfect').
st_cite(omnes_electi_usque_ad_diem_iudicii_salutem_consequuntur, 'sed omnes electi usque ad diem iudicii salutem consequuntur', 'but all the elect are in pursuit of salvation until the Day of Judgment').
st_cite(officia_angelorum_ordinantur_ad_hoc_quod_homines_ad_salutem_adducantur, 'ex quo patet quod officia Angelorum ordinantur ad hoc, quod homines ad salutem adducantur', 'whence it appears that the angelic offices are ordered for the purpose of leading men to salvation').
st_cite(stellae_manentes_in_ordine_et_cursu_suo, 'dicitur Iudic. V, stellae manentes in ordine et cursu suo, quod exponitur de Angelis. Ergo Angeli semper in suis ordinibus remanebunt', 'it is written (Judges 5:20): "Stars remaining in their order and courses," which is applied to the angels. Therefore the angels will ever remain in their orders').
st_cite(distinctio_graduum_est_in_angelis_secundum_differentiam_gratiae_et_naturae, 'distinctio autem graduum est in Angelis secundum differentiam gratiae et naturae, ut supra dictum est', 'the distinction of grades among the angels takes place according to the difference of grace and nature, as above explained').
st_cite(utraque_differentia_semper_in_angelis_remanebit, 'et utraque differentia semper in Angelis remanebit', 'and these differences will ever remain in the angels').
st_cite(executio_officiorum_cessabit_secundum_quod_ordinantur_ad_perducendum_aliquos_ad_finem, 'cessabit quidem, secundum quod eorum officia ordinantur ad perducendum aliquos ad finem', 'it will cease accordingly as their offices are directed towards leading others to their end').
st_cite(executio_officiorum_remanebit_secundum_quod_convenit_in_ultima_finis_consecutione, 'remanebit autem, secundum quod convenit in ultima finis consecutione', 'but it will remain, accordingly as it agrees with the attainment of the end').
st_cite(principatus_et_potestates_evacuabuntur_quantum_ad_hoc_quod_alios_ad_finem_perducant, 'principatus et potestates evacuabuntur in illa finali consummatione quantum ad hoc, quod alios ad finem perducant', 'the principalities and powers will come to an end in that final consummation as regards their office of leading others to their end').
st_cite(non_excluditur_quin_a_superioribus_illuminentur, 'licet ergo post iudicium non proficiant inferiores Angeli in cognitione aliquarum rerum, non tamen propter hoc excluditur quin a superioribus illuminentur', 'so, although after the Judgment the inferior angels will not progress in the knowledge of some things, still this will not prevent their being enlightened by the superior angels').

%   ================================================================
%   a.8  Utrum homines assumantur ad ordines Angelorum.

conclusio(st(i, 108, 8), prop(a, man, able_to_be_taken_up_into_the_orders_of_the_angels)).

%   Obj 1: the angels of the lowest hierarchy are never transferred to
%   the middle or the first; so neither are men to the angelic orders.
ratio(st(i, 108, 8), obj(1),
      [ hierarchia_humana_continetur_sub_infima_hierarchiarum_caelestium - if(prop(e, angelus_inferior, able_to_be_transferred_to_a_higher_order), prop(e, man, able_to_be_taken_up_into_the_orders_of_the_angels)),
        angeli_infimae_hierarchiae_nunquam_transferentur_in_mediam_aut_in_primam - prop(e, angelus_inferior, able_to_be_transferred_to_a_higher_order) ],
      prop(e, man, able_to_be_taken_up_into_the_orders_of_the_angels)).
%   Obj 2: the orders have offices, to guard, to work miracles, to
%   coerce the demons, which do not belong to the souls of the saints.
ratio(st(i, 108, 8), obj(2),
      [ ordinibus_angelorum_aliqua_officia_competunt - prop(a, able_to_be_taken_up_into_the_orders_of_the_angels, exercising_the_offices_of_the_angelic_orders),
        quae_non_videntur_convenire_animabus_sanctorum - prop(e, man, exercising_the_offices_of_the_angelic_orders) ],
      prop(e, man, able_to_be_taken_up_into_the_orders_of_the_angels)).
%   Obj 3: as the good angels lead to good, the demons lead to evil; and
%   it is erroneous to say that the souls of bad men become demons.
ratio(st(i, 108, 8), obj(3),
      [ sicut_boni_angeli_inducunt_ad_bonum_ita_daemones_ad_malum - if(prop(e, anima_hominis_mali, changed_into_a_demon), prop(e, man, able_to_be_taken_up_into_the_orders_of_the_angels)),
        erroneum_est_dicere_quod_animae_hominum_malorum_convertantur_in_daemones - prop(e, anima_hominis_mali, changed_into_a_demon) ],
      prop(e, man, able_to_be_taken_up_into_the_orders_of_the_angels)).
ratio(st(i, 108, 8), sed_contra,
      [ erunt_sicut_angeli_dei_in_caelo - prop(a, man, able_to_be_taken_up_into_the_orders_of_the_angels) ],
      prop(a, man, able_to_be_taken_up_into_the_orders_of_the_angels)).
%   By the gift of grace men can merit glory so great as to equal the
%   angels in each of their grades; and this is to be taken up into the
%   orders of the angels.
ratio(st(i, 108, 8), respondeo(1),
      [ per_donum_gratiae_homines_mereri_possunt_tantam_gloriam_ut_angelis_aequentur - prop(a, man, able_by_grace_to_merit_glory_equal_to_the_angels),
        quod_est_homines_ad_ordines_angelorum_assumi - prop(a, able_by_grace_to_merit_glory_equal_to_the_angels, able_to_be_taken_up_into_the_orders_of_the_angels) ],
      prop(a, man, able_to_be_taken_up_into_the_orders_of_the_angels)).
%   As to the grade of nature alone, men can in no way be taken up, for
%   the natural distinction will always remain.
ratio(st(i, 108, 8), respondeo(2),
      [ quantum_ad_gradum_naturae_homines_nullo_modo_assumi_possunt - prop(e, man, able_to_be_raised_to_the_natural_grade_of_the_angels) ],
      prop(e, man, able_to_be_raised_to_the_natural_grade_of_the_angels)).
%   Ad 1: grace is given to the angels in proportion to their nature,
%   not so to men; so men can ascend to the grade of grace, though not of
%   nature.
ratio(st(i, 108, 8), ad(1),
      [ homines_possunt_ad_gratuitum_conscendere_sed_non_ad_naturalem - prop(a, man, able_to_ascend_to_the_angelic_grade_of_grace) ],
      prop(a, man, able_to_ascend_to_the_angelic_grade_of_grace)).
%   Ad 3: it is not erroneous to say that men are transferred to the
%   penalty of the demons; the error was that demons are nothing but
%   souls of the dead.
ratio(st(i, 108, 8), ad(3),
      [ homines_ad_poenam_daemonum_transferri_non_est_erroneum - prop(i, anima_hominis_mali, transferred_to_the_penalty_of_the_demons) ],
      prop(i, anima_hominis_mali, transferred_to_the_penalty_of_the_demons)).

solutio(st(i, 108, 8), 1, nego(hierarchia_humana_continetur_sub_infima_hierarchiarum_caelestium)).
%   Ad 2: by the common law the saints do not exercise these offices,
%   though by a special dispensation some sometimes do.
solutio(st(i, 108, 8), 2, distinguo(quae_non_videntur_convenire_animabus_sanctorum, sensus(secundum_legem_communem), sensus(ex_speciali_dispensatione))).
solutio(st(i, 108, 8), 3, nego(sicut_boni_angeli_inducunt_ad_bonum_ita_daemones_ad_malum)).

st_cite(hierarchia_humana_continetur_sub_infima_hierarchiarum_caelestium, 'hierarchia enim humana continetur sub infima hierarchiarum caelestium, sicut infima sub media, et media sub prima', 'for the human hierarchy is stationed beneath the lowest heavenly hierarchy, as the lowest under the middle hierarchy and the middle beneath the first').
st_cite(angeli_infimae_hierarchiae_nunquam_transferentur_in_mediam_aut_in_primam, 'sed Angeli infimae hierarchiae nunquam transferentur in mediam aut in primam', 'but the angels of the lowest hierarchy are never transferred into the middle, or the first').
st_cite(ordinibus_angelorum_aliqua_officia_competunt, 'ordinibus Angelorum aliqua officia competunt, utpote custodire, miracula facere, Daemones arcere, et huiusmodi', 'certain offices belong to the orders of the angels, as to guard, to work miracles, to coerce the demons, and the like').
st_cite(quae_non_videntur_convenire_animabus_sanctorum, 'quae non videntur convenire animabus sanctorum', 'which do not appear to belong to the souls of the saints').
st_cite(sicut_boni_angeli_inducunt_ad_bonum_ita_daemones_ad_malum, 'sicut boni Angeli inducunt ad bonum, ita Daemones inducunt ad malum', 'as the good angels lead on to good, so do the demons to what is evil').
st_cite(erroneum_est_dicere_quod_animae_hominum_malorum_convertantur_in_daemones, 'sed erroneum est dicere quod animae hominum malorum convertantur in Daemones, hoc enim Chrysostomus reprobat, super Matth.', 'but it is erroneous to say that the souls of bad men are changed into demons; for Chrysostom rejects this').
st_cite(erunt_sicut_angeli_dei_in_caelo, 'dominus dicit, Matth. XXII, de sanctis, quod erunt sicut Angeli Dei in caelo', 'the Lord says of the saints that, "they will be as the angels of God" (Mt. 22:30)').
st_cite(per_donum_gratiae_homines_mereri_possunt_tantam_gloriam_ut_angelis_aequentur, 'et ideo per donum gratiae homines mereri possunt tantam gloriam, ut Angelis aequentur secundum singulos Angelorum gradus', 'therefore by the gift of grace men can merit glory in such a degree as to be equal to the angels, in each of the angelic grades').
st_cite(quod_est_homines_ad_ordines_angelorum_assumi, 'quod est homines ad ordines Angelorum assumi', 'and this implies that men are taken up into the orders of the angels').
st_cite(quantum_ad_gradum_naturae_homines_nullo_modo_assumi_possunt, 'si ergo considerentur Angelorum ordines solum quantum ad gradum naturae, sic homines nullo modo assumi possunt ad ordines Angelorum, quia semper remanebit naturarum distinctio', 'considered only as regards the grade of nature, men can in no way be assumed into the angelic orders; for the natural distinction will always remain').
st_cite(homines_possunt_ad_gratuitum_conscendere_sed_non_ad_naturalem, 'homines vero possunt ad gratuitum conscendere, sed non ad naturalem', 'whereas men can ascend to the grade of grace, but not of nature').
st_cite(homines_ad_poenam_daemonum_transferri_non_est_erroneum, 'homines ad poenam Daemonum transferri, non est erroneum, sed quidam erronee posuerunt Daemones nihil aliud esse quam animas defunctorum', 'it is not erroneous to say that men are transferred to the penalty of demons; but some erroneously stated that the demons are nothing but souls of the dead').
