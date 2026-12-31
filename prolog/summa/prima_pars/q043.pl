/*  summa/prima_pars/q043.pl -- I q.43, De missione divinarum
    personarum: the arguments of the eight articles.

    Mission implies procession of origin from the sender and a new mode
    of existing in something; so it can belong to a divine person
    (a.1), only temporally (a.2), and invisibly only by sanctifying
    grace, in which the person Himself is given (a.3).  The Father, who
    is not from another, is not sent (a.4); the Son and the Holy Ghost,
    who indwell by grace and are from another, are both sent invisibly
    (a.5).  The invisible mission is made to all who share in grace,
    in whom are indwelling and renewal (a.6); the Holy Ghost is sent
    visibly, as the sign of sanctification (a.7).  If the sender is the
    principle of the person sent, only the Father sends the Son; if of
    the effect, the whole Trinity sends (a.8).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum alicui divinae personae conveniat mitti.

conclusio(st(i, 43, 1), prop(a, missio_divinae_personae, to_be_admitted_in_god)).

ratio(st(i, 43, 1), obj(1),
      [ missus_minor_mittente - prop(a, missio_divinae_personae, implying_that_the_one_sent_is_less_than_the_sender),
        una_persona_non_minor_alia - prop(e, implying_that_the_one_sent_is_less_than_the_sender, to_be_admitted_in_god) ],
      prop(e, missio_divinae_personae, to_be_admitted_in_god)).
ratio(st(i, 43, 1), obj(2),
      [ quod_mittitur_separatur - prop(a, missio_divinae_personae, implying_separation_from_the_sender),
        nihil_separabile_in_personis - prop(e, implying_separation_from_the_sender, to_be_admitted_in_god) ],
      prop(e, missio_divinae_personae, to_be_admitted_in_god)).
ratio(st(i, 43, 1), obj(3),
      [ missus_a_loco_discedit - prop(a, missio_divinae_personae, implying_departure_from_one_place_to_another),
        persona_divina_ubique - prop(e, implying_departure_from_one_place_to_another, to_be_admitted_in_god) ],
      prop(e, missio_divinae_personae, to_be_admitted_in_god)).
ratio(st(i, 43, 1), sed_contra,
      [ qui_misit_me_pater - prop(a, missio_divinae_personae, to_be_admitted_in_god) ],
      prop(a, missio_divinae_personae, to_be_admitted_in_god)).
%   Mission imports the relation of the one sent to the sender, a
%   procession by command, counsel or origin, and to the term, a new
%   mode of being there; a divine person can be sent as it imports
%   procession of origin and a new mode of existing in something.
ratio(st(i, 43, 1), respondeo,
      [ in_ratione_missionis_duo - prop(a, missio_divinae_personae, implying_procession_of_origin_and_a_new_mode_of_existing),
        missio_convenire_potest - prop(a, implying_procession_of_origin_and_a_new_mode_of_existing, to_be_admitted_in_god) ],
      prop(a, missio_divinae_personae, to_be_admitted_in_god)).

%   Ad 1: mission implies inferiority in the one sent when it is by
%   command or counsel; in God it implies only procession of origin,
%   which is according to equality.
solutio(st(i, 43, 1), 1, distinguo(missus_minor_mittente, sensus(de_missione_secundum_imperium_aut_consilium), sensus(de_missione_secundum_solam_processionem_originis))).
%   Ad 2: what is sent so as to begin to be where it was in no way
%   before is moved locally and separated; the divine person sent
%   neither begins to be where He was not, nor ceases to be where He
%   was: the mission is without separation, with distinction of origin.
solutio(st(i, 43, 1), 2, distinguo(quod_mittitur_separatur, sensus(de_eo_quod_mittitur_ut_incipiat_esse_ubi_prius_nullo_modo_erat), sensus(de_missione_divinae_personae_quae_habet_solam_distinctionem_originis))).
%   Ad 3: the objection is of mission by local motion, which has no
%   place in God.
solutio(st(i, 43, 1), 3, distinguo(missus_a_loco_discedit, sensus(de_missione_quae_fit_secundum_motum_localem), sensus(de_missione_quae_est_in_divinis))).

st_cite(missus_minor_mittente, 'missus enim minor est mittente', 'the one sent is less than the sender').
st_cite(una_persona_non_minor_alia, 'sed una persona divina non est minor alia', 'but one divine person is not less than another').
st_cite(quod_mittitur_separatur, 'omne quod mittitur, separatur a mittente; unde Hieronymus dicit, super Ezechiel., quod coniunctum est, et in corpore uno copulatum, mitti non potest', 'what is sent is separated from the sender; hence Jerome says, commenting on Ezechiel 16:53: What is joined and tied in one body cannot be sent').
st_cite(nihil_separabile_in_personis, 'sed in divinis personis nihil est separabile, ut Hilarius dicit', 'but in the divine persons there is nothing that is separable, as Hilary says (De Trin. vii)').
st_cite(missus_a_loco_discedit, 'quicumque mittitur, ab aliquo loco discedit, et ad aliquem locum de novo vadit', 'whoever is sent, departs from one place and comes anew into another').
st_cite(persona_divina_ubique, 'hoc autem divinae personae non convenit, cum ubique sit', 'but this does not apply to a divine person, Who is everywhere').
st_cite(qui_misit_me_pater, 'dicitur Ioan. VIII, non sum ego solus, sed ego et qui misit me, pater', 'it is said (Jn. 8:16): I am not alone, but I and the Father that sent Me').
st_cite(in_ratione_missionis_duo, 'in ratione missionis duo importantur, quorum unum est habitudo missi ad eum a quo mittitur; aliud est habitudo missi ad terminum ad quem mittitur', 'the notion of mission includes two things: the habitude of the one sent to the sender; and that of the one sent to the end whereto he is sent').
st_cite(missio_convenire_potest, 'missio igitur divinae personae convenire potest, secundum quod importat ex una parte processionem originis a mittente; et secundum quod importat ex alia parte novum modum existendi in aliquo', 'thus the mission of a divine person is a fitting thing, as meaning in one way the procession of origin from the sender, and as meaning a new way of existing in another').

%   ================================================================
%   a.2  Utrum missio sit aeterna, vel temporalis tantum.

conclusio(st(i, 43, 2), prop(a, missio_divinae_personae, temporal_only)).

ratio(st(i, 43, 2), obj(1),
      [ si_eo_mittitur_quo_generatur - if(prop(a, locutio_eo_mittitur_filius_quo_generatur, a_true_locution), prop(e, missio_divinae_personae, temporal_only)),
        eo_mittitur_quo_generatur - prop(a, locutio_eo_mittitur_filius_quo_generatur, a_true_locution) ],
      prop(e, missio_divinae_personae, temporal_only)).
ratio(st(i, 43, 2), obj(2),
      [ temporaliter_mutatur - prop(a, temporal_only, implying_a_change_in_the_divine_person),
        persona_divina_non_mutatur - prop(e, missio_divinae_personae, implying_a_change_in_the_divine_person) ],
      prop(e, missio_divinae_personae, temporal_only)).
ratio(st(i, 43, 2), obj(3),
      [ missio_processionem_importat - prop(a, missio_divinae_personae, implying_procession),
        processio_aeterna - prop(e, implying_procession, temporal_only) ],
      prop(e, missio_divinae_personae, temporal_only)).
ratio(st(i, 43, 2), sed_contra,
      [ plenitudo_temporis - prop(a, missio_divinae_personae, temporal_only) ],
      prop(a, missio_divinae_personae, temporal_only)).
%   Of the words that import origin, some import only the relation to
%   the principle (procession, going forth), some determine an eternal
%   term (generation, spiration), some a temporal term (mission,
%   giving); for a divine person to be had by a creature, or to exist
%   in it in a new mode, is something temporal.
ratio(st(i, 43, 2), respondeo,
      [ terminum_temporalem - prop(a, missio_divinae_personae, determining_a_temporal_term_of_the_procession),
        missio_temporaliter_tantum - prop(a, determining_a_temporal_term_of_the_procession, temporal_only) ],
      prop(a, missio_divinae_personae, temporal_only)).
%   Ad 1: the Son has it from being eternally begotten that He can be
%   sent.
ratio(st(i, 43, 2), ad(1),
      [ ex_hoc_potest_mitti - prop(a, filius, able_to_be_sent_because_eternally_begotten) ],
      prop(a, filius, able_to_be_sent_because_eternally_begotten)).

%   Ad 1: Gregory speaks of the Son's temporal generation, from His
%   mother, not from the Father.
solutio(st(i, 43, 2), 1, distinguo(eo_mittitur_quo_generatur, sensus(de_generatione_temporali_filii_a_matre), sensus(de_generatione_aeterna_filii_a_patre))).
%   Ad 2: a divine person is in a new mode in something, or had by it
%   temporally, not by a change in the person, but in the creature, as
%   God is called Lord temporally.
solutio(st(i, 43, 2), 2, distinguo(temporaliter_mutatur, sensus(de_mutatione_creaturae), sensus(de_mutatione_ipsius_personae_divinae))).
%   Ad 3: mission not only imports procession from the principle but
%   determines a temporal term; or it includes the eternal procession
%   and adds a temporal effect.
solutio(st(i, 43, 2), 3, distinguo(processio_aeterna, sensus(de_eo_quod_importat_solam_habitudinem_ad_principium), sensus(de_eo_quod_cum_processione_determinat_terminum_temporalem))).

st_cite(si_eo_mittitur_quo_generatur, '(implicitum:) si eo mittitur filius quo generatur, cum generatio filii sit aeterna, et missio aeterna est; ergo non temporalis tantum', '(implicit:) if the Son is sent whereby He is begotten, since the generation of the Son is eternal, so also is mission; and so it is not temporal only').
st_cite(eo_mittitur_quo_generatur, 'dicit enim Gregorius, eo mittitur filius, quo generatur', 'Gregory says (Hom. xxvi, in Ev.): The Son is sent as He is begotten').
st_cite(temporaliter_mutatur, 'cuicumque convenit aliquid temporaliter, illud mutatur', 'what belongs to anything temporally, changes it').
st_cite(persona_divina_non_mutatur, 'sed persona divina non mutatur', 'but a divine person is not changed').
st_cite(missio_processionem_importat, 'missio processionem importat', 'mission implies procession').
st_cite(processio_aeterna, 'sed processio divinarum personarum est aeterna', 'but the procession of the divine persons is eternal').
st_cite(plenitudo_temporis, 'dicitur Galat. IV, cum venit plenitudo temporis, misit Deus filium suum', 'it is said (Gal. 4:4): When the fulness of the time was come, God sent His Son').
st_cite(terminum_temporalem, 'quaedam vero, cum habitudine ad principium, important terminum temporalem, sicut missio et datio; mittitur enim aliquid ad hoc ut sit in aliquo, et datur ad hoc quod habeatur', 'others, while including the relation to the principle, include a temporal term, as mission and giving; for a thing is sent that it may be in something else, and is given that it may be possessed').
st_cite(missio_temporaliter_tantum, 'personam autem divinam haberi ab aliqua creatura, vel esse novo modo existendi in ea, est quoddam temporale; unde missio et datio in divinis dicuntur temporaliter tantum', 'but that a divine person be possessed by any creature, or exist in it in a new mode, is temporal; hence mission and giving have only a temporal significance in God').
st_cite(ex_hoc_potest_mitti, 'vel, quia ex hoc ipso filius habet quod possit mitti, quod est ab aeterno genitus', 'or, because from the fact of His eternal generation, the Son has the power of being sent').

%   ================================================================
%   a.3  Utrum missio invisibilis divinae personae sit solum secundum
%        donum gratiae gratum facientis.

conclusio(st(i, 43, 3), prop(a, missio_invisibilis, according_to_sanctifying_grace_only)).
conclusio(st(i, 43, 3), prop(a, spiritus_sanctus, himself_given_and_sent)).

ratio(st(i, 43, 3), obj(1),
      [ non_donabitur_ipsa_persona - if(prop(a, missio_invisibilis, according_to_sanctifying_grace_only), prop(e, spiritus_sanctus, himself_given_and_sent)),
        error_dicentium_dona - prop(a, spiritus_sanctus, himself_given_and_sent) ],
      prop(e, missio_invisibilis, according_to_sanctifying_grace_only)).
ratio(st(i, 43, 3), obj(2),
      [ secundum_denotat_causam - prop(a, according_to_sanctifying_grace_only, having_the_gift_of_grace_as_its_cause),
        persona_causa_doni - prop(e, missio_invisibilis, having_the_gift_of_grace_as_its_cause) ],
      prop(e, missio_invisibilis, according_to_sanctifying_grace_only)).
ratio(st(i, 43, 3), obj(3),
      [ cum_mente_percipitur - prop(a, missio_invisibilis, according_to_every_gift_by_which_the_son_is_known),
        per_gratiam_gratis_datam - prop(e, according_to_every_gift_by_which_the_son_is_known, according_to_sanctifying_grace_only) ],
      prop(e, missio_invisibilis, according_to_sanctifying_grace_only)).
ratio(st(i, 43, 3), obj(4),
      [ si_datus_ad_miracula - if(prop(a, locutio_spiritus_datus_apostolis_ad_operationem_miraculorum, a_true_locution), prop(e, missio_invisibilis, according_to_sanctifying_grace_only)),
        datus_ad_miracula - prop(a, locutio_spiritus_datus_apostolis_ad_operationem_miraculorum, a_true_locution) ],
      prop(e, missio_invisibilis, according_to_sanctifying_grace_only)).
ratio(st(i, 43, 3), sed_contra,
      [ procedit_ad_sanctificandam - prop(a, missio_invisibilis, a_temporal_procession_to_sanctify_the_creature),
        sanctificatio_per_gratiam - prop(a, a_temporal_procession_to_sanctify_the_creature, according_to_sanctifying_grace_only) ],
      prop(a, missio_invisibilis, according_to_sanctifying_grace_only)).
%   Above the common mode by which God is in all things by essence,
%   power and presence, there is a special mode proper to the rational
%   creature, as the known in the knower and the beloved in the lover,
%   and in this He dwells in it as in His temple; no effect but
%   sanctifying grace can be the reason why a divine person is in the
%   rational creature in a new mode.
ratio(st(i, 43, 3), respondeo,
      [ novo_modo_existit - prop(a, missio_invisibilis, by_which_a_divine_person_exists_in_a_new_mode_in_the_rational_creature),
        nullus_alius_effectus - prop(a, by_which_a_divine_person_exists_in_a_new_mode_in_the_rational_creature, according_to_sanctifying_grace_only) ],
      prop(a, missio_invisibilis, according_to_sanctifying_grace_only)).
%   And in the gift of sanctifying grace the Holy Ghost Himself is had
%   and dwells in man: so He Himself is given and sent.
ratio(st(i, 43, 3), respondeo(2),
      [ spiritus_habetur_et_inhabitat - prop(a, spiritus_sanctus, had_and_indwelling_in_the_gift_of_sanctifying_grace),
        ipsemet_datur - prop(a, had_and_indwelling_in_the_gift_of_sanctifying_grace, himself_given_and_sent) ],
      prop(a, spiritus_sanctus, himself_given_and_sent)).
%   Ad 1: by the gift of sanctifying grace the rational creature is
%   perfected so as to enjoy the divine person Himself.
ratio(st(i, 43, 3), ad(1),
      [ ut_ipsa_persona_fruatur - prop(a, missio_invisibilis, according_to_a_gift_by_which_the_divine_person_himself_is_enjoyed) ],
      prop(a, missio_invisibilis, according_to_a_gift_by_which_the_divine_person_himself_is_enjoyed)).
%   Ad 4: the working of miracles manifests sanctifying grace; the
%   apostles received sanctifying grace with a manifesting sign.
ratio(st(i, 43, 3), ad(4),
      [ manifestativa_gratiae - prop(a, operatio_miraculorum, manifesting_sanctifying_grace) ],
      prop(a, operatio_miraculorum, manifesting_sanctifying_grace)).

solutio(st(i, 43, 3), 1, nego(non_donabitur_ipsa_persona)).
%   Ad 2: sanctifying grace disposes the soul to have the divine person,
%   and this is meant by saying the Holy Ghost is given according to
%   the gift of grace; yet the gift itself is from the Holy Ghost.
solutio(st(i, 43, 3), 2, distinguo(secundum_denotat_causam, sensus(de_causa_disponente_animam_ad_habendam_divinam_personam), sensus(de_causa_a_qua_est_ipsum_donum_gratiae))).
%   Ad 3: though the Son can be known by us through some effects, He
%   does not dwell in us, nor is had by us, through them.
solutio(st(i, 43, 3), 3, distinguo(cum_mente_percipitur, sensus(de_cognitione_secundum_quam_filius_nos_inhabitat_et_habetur), sensus(de_cognitione_per_quoslibet_effectus))).
solutio(st(i, 43, 3), 4, nego(si_datus_ad_miracula)).

st_cite(non_donabitur_ipsa_persona, 'si igitur divina persona mittitur solum secundum dona gratiae gratum facientis, non donabitur ipsa persona divina, sed solum dona eius', 'if therefore the divine person is sent only according to the gifts of sanctifying grace, the divine person Himself will not be given, but only His gifts').
st_cite(error_dicentium_dona, 'divinam enim personam mitti, est ipsam donari; ... quod est error dicentium spiritum sanctum non dari, sed eius dona', 'to send a divine person means to grant it; ... and this is the error of those who say that the Holy Ghost is not given, but that His gifts are given').
st_cite(secundum_denotat_causam, 'haec praepositio secundum denotat habitudinem alicuius causae', 'this preposition according to denotes the habitude of some cause').
st_cite(persona_causa_doni, 'sed persona divina est causa quod habeatur donum gratiae gratum facientis, et non e converso; secundum illud Rom. V, caritas Dei diffusa est in cordibus nostris per spiritum sanctum, qui datus est nobis', 'but the divine person is the cause why the gift of sanctifying grace is possessed, and not conversely, according to Rom. 5:5, the charity of God is poured forth in our hearts by the Holy Ghost, Who is given to us').
st_cite(cum_mente_percipitur, 'Augustinus dicit, IV de Trin., quod filius, cum ex tempore mente percipitur, mitti dicitur', 'Augustine says (De Trin. iv, 20) that the Son, when temporally perceived by the mind, is said to be sent').
st_cite(per_gratiam_gratis_datam, 'sed filius cognoscitur non solum per gratiam gratum facientem, sed etiam per gratiam gratis datam, sicut per fidem et per scientiam', 'but the Son is known not only by sanctifying grace, but also by gratuitous grace, as by faith and knowledge').
st_cite(si_datus_ad_miracula, '(implicitum:) si spiritus sanctus datus est apostolis ad operationem miraculorum, quae non est donum gratiae gratum facientis, sed gratiae gratis datae, persona divina non solum datur secundum gratiam gratum facientem', '(implicit:) if the Holy Ghost was given to the apostles for the working of miracles, which is not a gift of sanctifying grace but of gratuitous grace, the divine person is not given only according to sanctifying grace').
st_cite(datus_ad_miracula, 'Rabanus dicit quod spiritus sanctus datus est apostolis ad operationem miraculorum', 'Rabanus says that the Holy Ghost was given to the apostles for the working of miracles').
st_cite(procedit_ad_sanctificandam, 'Augustinus dicit, XV de Trin., quod spiritus sanctus procedit temporaliter ad sanctificandam creaturam; missio autem est temporalis processio', 'Augustine says (De Trin. xv, 27) that, the Holy Ghost proceeds temporally for the creature\'s sanctification; but mission is a temporal procession').
st_cite(sanctificatio_per_gratiam, 'cum igitur sanctificatio creaturae non sit nisi per gratiam gratum facientem, sequitur quod missio divinae personae non sit nisi per gratiam gratum facientem', 'since then the creature\'s sanctification is by sanctifying grace, it follows that the mission of the divine person is only by sanctifying grace').
st_cite(novo_modo_existit, 'divinae personae convenit mitti, secundum quod novo modo existit in aliquo; ... super istum modum autem communem, est unus specialis, qui convenit creaturae rationali, in qua Deus dicitur esse sicut cognitum in cognoscente et amatum in amante', 'the divine person is fittingly sent in the sense that He exists newly in any one; ... above and beyond this common mode, however, there is one special mode belonging to the rational nature wherein God is said to be present as the object known is in the knower, and the beloved in the lover').
st_cite(nullus_alius_effectus, 'sic igitur nullus alius effectus potest esse ratio quod divina persona sit novo modo in rationali creatura, nisi gratia gratum faciens; unde secundum solam gratiam gratum facientem, mittitur et procedit temporaliter persona divina', 'thus no other effect can be put down as the reason why the divine person is in the rational creature in a new mode, except sanctifying grace; hence, the divine person is sent, and proceeds temporally only according to sanctifying grace').
st_cite(spiritus_habetur_et_inhabitat, 'sed tamen in ipso dono gratiae gratum facientis, spiritus sanctus habetur, et inhabitat hominem', 'nevertheless, in the gift of sanctifying grace the Holy Ghost is possessed, and dwells within man').
st_cite(ipsemet_datur, 'unde ipsemet spiritus sanctus datur et mittitur', 'hence the Holy Ghost Himself is given and sent').
st_cite(ut_ipsa_persona_fruatur, 'per donum gratiae gratum facientis perficitur creatura rationalis, ad hoc quod libere non solum ipso dono creato utatur, sed ut ipsa divina persona fruatur', 'by the gift of sanctifying grace the rational creature is perfected so that it can freely use not only the created gift itself, but enjoy also the divine person Himself').
st_cite(manifestativa_gratiae, 'operatio miraculorum est manifestativa gratiae gratum facientis, sicut et donum prophetiae, et quaelibet gratia gratis data; ... data est eis gratia gratum faciens cum signo manifestante', 'the working of miracles manifests sanctifying grace as also does the gift of prophecy and any other gratuitous graces; ... sanctifying grace was given to them with the outward sign').

%   ================================================================
%   a.4  Utrum patri conveniat mitti.

conclusio(st(i, 43, 4), prop(e, persona_patris, such_as_can_be_sent)).
conclusio(st(i, 43, 4), prop(a, filius_et_spiritus_sanctus, such_as_can_be_sent)).

ratio(st(i, 43, 4), obj(1),
      [ mitti_est_dari - prop(a, given_in_god, such_as_can_be_sent),
        pater_dat_seipsum - prop(a, persona_patris, given_in_god) ],
      prop(a, persona_patris, such_as_can_be_sent)).
ratio(st(i, 43, 4), obj(2),
      [ mittitur_secundum_inhabitationem - prop(a, indwelling_by_grace, such_as_can_be_sent),
        tota_trinitas_inhabitat - prop(a, persona_patris, indwelling_by_grace) ],
      prop(a, persona_patris, such_as_can_be_sent)).
ratio(st(i, 43, 4), obj(3),
      [ praeter_notiones_et_personas - if(prop(e, missio_divinae_personae, signifying_a_notion_or_a_person), prop(a, persona_patris, such_as_can_be_sent)),
        missio_non_notio - prop(e, missio_divinae_personae, signifying_a_notion_or_a_person) ],
      prop(a, persona_patris, such_as_can_be_sent)).
ratio(st(i, 43, 4), sed_contra,
      [ solus_pater_nunquam_missus - prop(e, persona_patris, such_as_can_be_sent) ],
      prop(e, persona_patris, such_as_can_be_sent)).
%   Mission imports procession from another, in God by origin; the
%   Father is not from another.
ratio(st(i, 43, 4), respondeo,
      [ missio_ab_alio - prop(a, such_as_can_be_sent, proceeding_from_another),
        pater_non_ab_alio - prop(e, persona_patris, proceeding_from_another) ],
      prop(e, persona_patris, such_as_can_be_sent)).
%   It belongs only to the Son and the Holy Ghost, who are from another.
ratio(st(i, 43, 4), respondeo(2),
      [ filius_et_spiritus_ab_alio - prop(a, filius_et_spiritus_sanctus, proceeding_from_another),
        quibus_convenit_esse_ab_alio - prop(a, proceeding_from_another, such_as_can_be_sent) ],
      prop(a, filius_et_spiritus_sanctus, such_as_can_be_sent)).

%   Ad 1: if "to give" imports liberal communication, the Father gives
%   Himself; if it imports the authority of the giver over what is
%   given, only a person from another is given, as only such is sent.
solutio(st(i, 43, 4), 1, distinguo(pater_dat_seipsum, sensus(si_dare_importet_liberalem_communicationem), sensus(si_dare_importet_auctoritatem_dantis_respectu_eius_quod_datur))).
%   Ad 2: the Father too dwells by grace, but since He is not from
%   another, He is not said to be sent.
solutio(st(i, 43, 4), 2, distinguo(mittitur_secundum_inhabitationem, sensus(de_persona_quae_inhabitat_et_est_ab_alio), sensus(de_persona_quae_inhabitat_nec_est_ab_alio))).
%   Ad 3: mission, as it imports procession from the sender, includes
%   a notion, not in special but in general, as being from another is
%   common to two notions.
solutio(st(i, 43, 4), 3, distinguo(missio_non_notio, sensus(de_notione_in_speciali), sensus(de_notione_in_generali_prout_esse_ab_alio_est_commune_duabus_notionibus))).

st_cite(mitti_est_dari, 'mitti enim divinam personam est ipsam dari', 'for a divine person to be sent means that He is given').
st_cite(pater_dat_seipsum, 'sed pater dat seipsum, cum haberi non possit, nisi se ipso donante', 'but the Father gives Himself, as He can be possessed only by His giving Himself').
st_cite(mittitur_secundum_inhabitationem, 'persona divina mittitur secundum inhabitationem gratiae', 'the divine person is sent according to the indwelling of grace').
st_cite(tota_trinitas_inhabitat, 'sed per gratiam tota Trinitas inhabitat in nobis, secundum illud Ioan. XIV, ad eum veniemus, et mansionem apud eum faciemus', 'but by grace the whole Trinity dwells in us according to Jn. 14:23: We will come to him and make Our abode with him').
st_cite(praeter_notiones_et_personas, 'quidquid convenit alicui personae, convenit omnibus, praeter notiones et personas', 'whatever belongs to one person, belongs to them all, except the notions and persons').
st_cite(missio_non_notio, 'sed missio non significat aliquam personam, neque etiam notionem, cum sint tantum quinque notiones, ut supra dictum est', 'but mission does not signify any person; nor even a notion, since there are only five notions, as stated above').
st_cite(solus_pater_nunquam_missus, 'Augustinus dicit, in II libro de Trin., quod solus pater nunquam legitur missus', 'Augustine says (De Trin. ii, 3) that the Father alone is never described as being sent').
st_cite(missio_ab_alio, 'missio in sui ratione importat processionem ab alio; et in divinis, secundum originem, ut supra dictum est', 'the very idea of mission means procession from another, and in God it means procession according to origin, as above expounded').
st_cite(pater_non_ab_alio, 'unde, cum pater non sit ab alio, nullo modo convenit sibi mitti', 'hence, as the Father is not from another, in no way is it fitting for Him to be sent').
st_cite(filius_et_spiritus_ab_alio, '(implicitum:) filius et spiritus sanctus sunt ab alio', '(implicit:) the Son and the Holy Ghost are from another').
st_cite(quibus_convenit_esse_ab_alio, 'sed solum filio et spiritui sancto, quibus convenit esse ab alio', 'but this can only belong to the Son and to the Holy Ghost, to Whom it belongs to be from another').

%   ================================================================
%   a.5  Utrum filio conveniat invisibiliter mitti.

conclusio(st(i, 43, 5), prop(a, filius, such_as_to_be_sent_invisibly)).

ratio(st(i, 43, 5), obj(1),
      [ missio_secundum_dona - prop(a, such_as_to_be_sent_invisibly, one_to_whom_the_gifts_of_grace_pertain),
        omnia_dona_spiritui - prop(e, filius, one_to_whom_the_gifts_of_grace_pertain) ],
      prop(e, filius, such_as_to_be_sent_invisibly)).
ratio(st(i, 43, 5), obj(2),
      [ filius_ut_verbum_intellectus - prop(a, filius, sent_according_to_a_gift_of_the_intellect),
        dona_intellectus_sine_caritate - prop(e, sent_according_to_a_gift_of_the_intellect, such_as_to_be_sent_invisibly) ],
      prop(e, filius, such_as_to_be_sent_invisibly)).
ratio(st(i, 43, 5), obj(3),
      [ altera_superflueret - if(prop(a, filius, such_as_to_be_sent_invisibly), prop(a, missiones_filii_et_spiritus_sancti, such_that_one_of_them_is_superfluous)),
        nihil_superfluum - prop(e, missiones_filii_et_spiritus_sancti, such_that_one_of_them_is_superfluous) ],
      prop(e, filius, such_as_to_be_sent_invisibly)).
ratio(st(i, 43, 5), sed_contra,
      [ mitte_illam - prop(a, filius, such_as_to_be_sent_invisibly) ],
      prop(a, filius, such_as_to_be_sent_invisibly)).
%   By sanctifying grace the whole Trinity dwells in the mind; to be
%   sent invisibly signifies a new mode of indwelling and origin from
%   another; both belong to the Son and the Holy Ghost.
ratio(st(i, 43, 5), respondeo,
      [ filio_convenit_inhabitare_et_ab_alio - prop(a, filius, indwelling_by_grace_and_from_another),
        mitti_significat_inhabitationem_et_originem - prop(a, indwelling_by_grace_and_from_another, such_as_to_be_sent_invisibly) ],
      prop(a, filius, such_as_to_be_sent_invisibly)).
%   Ad 3: the two missions are distinguished as to origin, and as to
%   grace share one root but differ in its effects, illumination of
%   the intellect and kindling of the affection; neither is without
%   the other.
ratio(st(i, 43, 5), ad(3),
      [ distinguuntur_in_effectibus - prop(a, missiones_filii_et_spiritus_sancti, distinguished_in_the_effects_of_grace_and_inseparable) ],
      prop(a, missiones_filii_et_spiritus_sancti, distinguished_in_the_effects_of_grace_and_inseparable)).

%   Ad 1: all gifts, as gifts, are attributed to the Holy Ghost, as the
%   first gift; some by their proper ratio are appropriated to the Son,
%   those that pertain to the intellect.
solutio(st(i, 43, 5), 1, distinguo(omnia_dona_spiritui, sensus(de_donis_inquantum_dona_sunt), sensus(de_donis_secundum_proprias_rationes_quae_filio_appropriantur))).
%   Ad 2: the Son is the Word breathing forth love; He is sent not by
%   any perfection of the intellect, but by an instruction of it that
%   breaks forth into love.
solutio(st(i, 43, 5), 2, distinguo(dona_intellectus_sine_caritate, sensus(de_quacumque_perfectione_intellectus), sensus(de_instructione_intellectus_qua_prorumpat_in_affectum_amoris))).
solutio(st(i, 43, 5), 3, nego(altera_superflueret)).

st_cite(missio_secundum_dona, 'missio enim invisibilis divinae personae attenditur secundum dona gratiae', 'the invisible mission of the divine person is according to the gift of grace').
st_cite(omnia_dona_spiritui, 'sed omnia dona gratiae pertinent ad spiritum sanctum, secundum illud I Cor. XII, omnia operatur unus atque idem spiritus', 'but all gifts of grace belong to the Holy Ghost, according to 1 Cor. 12:11: One and the same Spirit worketh all things').
st_cite(filius_ut_verbum_intellectus, 'cum ergo filius procedat ut verbum intellectus', 'since the Son proceeds as the word of the intellect').
st_cite(dona_intellectus_sine_caritate, 'missio divinae personae fit secundum gratiam gratum facientem; sed dona quae pertinent ad perfectionem intellectus, non sunt dona gratiae gratum facientis, cum sine caritate possint haberi', 'the mission of the divine person is by reason of sanctifying grace; but the gifts belonging to the perfection of the intellect are not gifts of sanctifying grace, since they can be held without the gift of charity').
st_cite(altera_superflueret, 'missio divinae personae est quaedam processio; ... sed alia est processio filii, alia spiritus sancti; ergo et alia missio, si uterque mittitur; et sic altera earum superflueret', 'the mission of a divine person is a procession; ... but the procession of the Son differs from that of the Holy Ghost; therefore they are distinct missions if both are sent; and then one of them would be superfluous').
st_cite(nihil_superfluum, 'cum una sit sufficiens ad sanctificandam creaturam', 'since one would suffice for the creature\'s sanctification').
st_cite(mitte_illam, 'Sap. IX dicitur de divina sapientia, mitte illam de caelis sanctis tuis, et a sede magnitudinis tuae', 'it is said of divine Wisdom (Wis. 9:10): Send her from heaven to Thy Saints, and from the seat of Thy greatness').
st_cite(filio_convenit_inhabitare_et_ab_alio, 'unde, cum tam filio quam spiritui sancto conveniat et inhabitare per gratiam et ab alio esse, utrique convenit invisibiliter mitti', 'hence, since it belongs to both the Son and the Holy Ghost to dwell in the soul by grace, and to be from another, it therefore belongs to both of them to be invisibly sent').
st_cite(mitti_significat_inhabitationem_et_originem, 'mitti autem personam divinam ad aliquem per invisibilem gratiam, significat novum modum inhabitandi illius personae, et originem eius ab alia', 'but that a divine person be sent to anyone by invisible grace signifies both that this person dwells in a new way within him and that He has His origin from another').
st_cite(distinguuntur_in_effectibus, 'si autem quantum ad effectum gratiae, sic communicant duae missiones in radice gratiae, sed distinguuntur in effectibus gratiae, qui sunt illuminatio intellectus, et inflammatio affectus; et sic manifestum est quod una non potest esse sine alia', 'if as regards the effect of grace, both missions agree in the root which is grace, but are distinguished in the effects of grace, which consist in the illumination of the intellect and the kindling of the affection; thus it is manifest that one mission cannot be without the other').

%   ================================================================
%   a.6  Utrum missio invisibilis fiat ad omnes qui sunt participes
%        gratiae.

conclusio(st(i, 43, 6), prop(a, sharing_in_grace, receiving_the_invisible_mission)).

ratio(st(i, 43, 6), obj(1),
      [ patres_participes_gratiae - prop(a, patres_veteris_testamenti, sharing_in_grace),
        nondum_erat_spiritus_datus - prop(e, patres_veteris_testamenti, receiving_the_invisible_mission) ],
      prop(o, sharing_in_grace, receiving_the_invisible_mission)).
ratio(st(i, 43, 6), obj(2),
      [ profectus_per_gratiam - prop(a, progressing_in_virtue, sharing_in_grace),
        non_secundum_profectum - prop(e, progressing_in_virtue, receiving_the_invisible_mission) ],
      prop(o, sharing_in_grace, receiving_the_invisible_mission)).
ratio(st(i, 43, 6), obj(3),
      [ christus_et_beati_plenissime - prop(a, christus_et_beati, sharing_in_grace),
        missio_ad_distans - prop(e, christus_et_beati, receiving_the_invisible_mission) ],
      prop(o, sharing_in_grace, receiving_the_invisible_mission)).
ratio(st(i, 43, 6), obj(4),
      [ sacramenta_continent_gratiam - prop(a, sacramenta_novae_legis, sharing_in_grace),
        non_ad_sacramenta - prop(e, sacramenta_novae_legis, receiving_the_invisible_mission) ],
      prop(o, sharing_in_grace, receiving_the_invisible_mission)).
ratio(st(i, 43, 6), sed_contra,
      [ habens_gratiam_sanctificatur - prop(a, sharing_in_grace, sanctified),
        missio_ad_sanctificandam - prop(a, sanctified, receiving_the_invisible_mission) ],
      prop(a, sharing_in_grace, receiving_the_invisible_mission)).
%   In the one to whom the mission is made are the indwelling of grace
%   and a renewal by grace; the mission is made to all in whom these
%   two are found.
ratio(st(i, 43, 6), respondeo,
      [ in_participe_inhabitatio_et_innovatio - prop(a, sharing_in_grace, having_the_indwelling_of_grace_and_a_renewal_by_grace),
        ad_omnes_in_quibus_haec_duo - prop(a, having_the_indwelling_of_grace_and_a_renewal_by_grace, receiving_the_invisible_mission) ],
      prop(a, sharing_in_grace, receiving_the_invisible_mission)).
%   Ad 1: the invisible mission was made to the Fathers of the Old
%   Testament; "the Spirit was not yet given" means the giving with a
%   visible sign at Pentecost.
ratio(st(i, 43, 6), ad(1),
      [ facta_ad_patres - prop(a, patres_veteris_testamenti, receiving_the_invisible_mission) ],
      prop(a, patres_veteris_testamenti, receiving_the_invisible_mission)).
%   Ad 2: the invisible mission is made also by progress in virtue or
%   increase of grace, chiefly when one advances to a new act or state
%   of grace.
ratio(st(i, 43, 6), ad(2),
      [ etiam_secundum_profectum - prop(a, progressing_in_virtue, receiving_the_invisible_mission) ],
      prop(a, progressing_in_virtue, receiving_the_invisible_mission)).
%   Ad 3: to the blessed at the beginning of beatitude, and afterwards
%   by the revelation of mysteries; to Christ at His conception.
ratio(st(i, 43, 6), ad(3),
      [ ad_beatos_et_christum - prop(a, christus_et_beati, receiving_the_invisible_mission) ],
      prop(a, christus_et_beati, receiving_the_invisible_mission)).

solutio(st(i, 43, 6), 1, nego(nondum_erat_spiritus_datus)).
solutio(st(i, 43, 6), 2, nego(non_secundum_profectum)).
solutio(st(i, 43, 6), 3, nego(missio_ad_distans)).
%   Ad 4: grace is in the sacraments instrumentally, as the form of the
%   thing made is in the instruments of art; mission is only to the
%   term, those who receive grace through the sacraments.
solutio(st(i, 43, 6), 4, distinguo(sacramenta_continent_gratiam, sensus(instrumentaliter_sicut_forma_artificiati_in_instrumentis_artis), sensus(sicut_in_termino_ad_quem_fit_missio))).

st_cite(patres_participes_gratiae, 'patres enim veteris testamenti gratiae participes fuerunt', 'the fathers of the Old Testament had their share of grace').
st_cite(nondum_erat_spiritus_datus, 'sed ad illos non videtur fuisse facta missio invisibilis, dicitur enim Ioan. VII, nondum erat spiritus datus, quia nondum erat Iesus glorificatus', 'yet to them was made no invisible mission; for it is said (Jn. 7:39): The Spirit was not yet given, because Jesus was not yet glorified').
st_cite(profectus_per_gratiam, 'profectus in virtute non est nisi per gratiam', 'progress in virtue is only by grace').
st_cite(non_secundum_profectum, 'sed missio invisibilis non videtur attendi secundum profectum virtutis, quia profectus virtutis videtur esse continuus, cum caritas semper aut proficiat aut deficiat; et sic missio esset continua', 'but the invisible mission is not according to the progress in virtue; because progress in virtue is continuous, since charity ever increases or decreases; and thus the mission would be continuous').
st_cite(christus_et_beati_plenissime, 'Christus et beati plenissime habent gratiam', 'Christ and the blessed have fulness of grace').
st_cite(missio_ad_distans, 'sed ad eos non videtur fieri missio, quia missio fit ad aliquid distans; Christus autem, secundum quod homo, et omnes beati perfecte sunt uniti Deo', 'but mission is not to them, for mission implies distance, whereas Christ, as man, and all the blessed are perfectly united to God').
st_cite(sacramenta_continent_gratiam, 'sacramenta novae legis continent gratiam', 'the Sacraments of the New Law contain grace').
st_cite(non_ad_sacramenta, 'nec tamen ad ea dicitur fieri missio invisibilis', 'and it is not said that the invisible mission is sent to them').
st_cite(habens_gratiam_sanctificatur, 'omnis autem creatura habens gratiam sanctificatur', 'but every creature that has grace is sanctified').
st_cite(missio_ad_sanctificandam, 'secundum Augustinum, missio invisibilis fit ad sanctificandam creaturam', 'according to Augustine (De Trin. xv, 27), the invisible mission is for the creature\'s sanctification').
st_cite(in_participe_inhabitatio_et_innovatio, 'sic ergo in eo ad quem fit missio, oportet duo considerare, scilicet inhabitationem gratiae, et innovationem quandam per gratiam', 'thus, as regards the one to whom the mission is made, two things must be considered: the indwelling of grace, and a certain renewal by grace').
st_cite(ad_omnes_in_quibus_haec_duo, 'ad omnes ergo fit missio invisibilis, in quibus haec duo inveniuntur', 'thus the invisible mission is sent to all in whom are to be found these two conditions').
st_cite(facta_ad_patres, 'missio invisibilis est facta ad patres veteris testamenti; ... quod ergo dicitur, nondum erat datus spiritus, intelligitur de illa datione cum signo visibili, quae facta est in die Pentecostes', 'the invisible mission was directed to the Old Testament Fathers; ... so the words, The Spirit was not yet given, refer to that giving accompanied with a visible sign which took place on the day of Pentecost').
st_cite(etiam_secundum_profectum, 'etiam secundum profectum virtutis, aut augmentum gratiae, fit missio invisibilis', 'the invisible mission takes place also as regards progress in virtue or increase of grace').
st_cite(ad_beatos_et_christum, 'ad beatos est facta missio invisibilis in ipso principio beatitudinis; ... ad Christum autem fuit facta invisibilis missio in principio suae conceptionis', 'the invisible mission is directed to the blessed at the very beginning of their beatitude; ... the invisible mission was sent to Christ at the first moment of His conception').

%   ================================================================
%   a.7  Utrum spiritui sancto conveniat visibiliter mitti.

conclusio(st(i, 43, 7), prop(a, spiritus_sanctus, sent_visibly)).

ratio(st(i, 43, 7), obj(1),
      [ visibiliter_missus_minor - prop(a, sent_visibly, less_than_the_father),
        spiritus_nunquam_minor - prop(e, spiritus_sanctus, less_than_the_father) ],
      prop(e, spiritus_sanctus, sent_visibly)).
ratio(st(i, 43, 7), obj(2),
      [ secundum_creaturam_assumptam - prop(a, sent_visibly, having_assumed_a_visible_creature),
        spiritus_non_assumpsit - prop(e, spiritus_sanctus, having_assumed_a_visible_creature) ],
      prop(e, spiritus_sanctus, sent_visibly)).
ratio(st(i, 43, 7), obj(3),
      [ si_magis_mittitur - if(prop(a, spiritus_sanctus, sent_visibly), prop(a, creaturae_visibiles_illae, showing_one_person_more_than_another)),
        demonstrans_totam_trinitatem - prop(e, creaturae_visibiles_illae, showing_one_person_more_than_another) ],
      prop(e, spiritus_sanctus, sent_visibly)).
ratio(st(i, 43, 7), obj(4),
      [ debuit_secundum_rationales - if(prop(a, spiritus_sanctus, sent_visibly), prop(a, spiritus_sanctus, sent_in_a_rational_creature)),
        non_in_rationali - prop(e, spiritus_sanctus, sent_in_a_rational_creature) ],
      prop(e, spiritus_sanctus, sent_visibly)).
ratio(st(i, 43, 7), obj(5),
      [ per_ministerium_angelorum - prop(a, creaturae_visibiles_illae, formed_by_the_ministry_of_angels),
        angeli_mittuntur - if(prop(a, creaturae_visibiles_illae, formed_by_the_ministry_of_angels), prop(e, spiritus_sanctus, sent_visibly)) ],
      prop(e, spiritus_sanctus, sent_visibly)).
ratio(st(i, 43, 7), obj(6),
      [ ad_manifestandum_invisibilem - if(prop(a, spiritus_sanctus, sent_visibly), prop(a, receiving_the_invisible_mission, receiving_a_visible_mission)),
        quod_patet_esse_falsum - prop(o, receiving_the_invisible_mission, receiving_a_visible_mission) ],
      prop(e, spiritus_sanctus, sent_visibly)).
ratio(st(i, 43, 7), sed_contra,
      [ in_specie_columbae - prop(a, spiritus_sanctus, sent_visibly) ],
      prop(a, spiritus_sanctus, sent_visibly)).
%   God provides for each according to its mode; it is connatural to
%   man to be led by the visible to the invisible; so it was fitting
%   that the invisible missions be manifested by visible creatures:
%   the Son as the author of sanctification, the Holy Ghost as its
%   sign.
ratio(st(i, 43, 7), respondeo,
      [ conveniens_manifestari - prop(a, spiritus_sanctus, fittingly_manifested_by_visible_creatures_as_the_sign_of_sanctification),
        sanctificationis_indicium - prop(a, fittingly_manifested_by_visible_creatures_as_the_sign_of_sanctification, sent_visibly) ],
      prop(a, spiritus_sanctus, sent_visibly)).
%   Ad 2: the Holy Ghost did not assume a creature into unity of person,
%   yet is said to be sent visibly, as shown in creatures made as signs
%   specially for this.
ratio(st(i, 43, 7), ad(2),
      [ non_assumpsit_in_unitatem - prop(e, spiritus_sanctus, having_assumed_a_visible_creature),
        monstratus_in_signis - prop(a, spiritus_sanctus, sent_visibly) ],
      prop(o, sent_visibly, having_assumed_a_visible_creature)).
%   Ad 4: the sign of sanctification could be any creature.
ratio(st(i, 43, 7), ad(4),
      [ indicium_quaecumque_creatura - prop(a, spiritus_sanctus, able_to_be_shown_as_the_sign_of_sanctification_by_any_creature) ],
      prop(a, spiritus_sanctus, able_to_be_shown_as_the_sign_of_sanctification_by_any_creature)).
%   Ad 5: those creatures were formed by angels, but to signify the
%   person of the Holy Ghost.
ratio(st(i, 43, 7), ad(5),
      [ ad_significandam_personam_spiritus - prop(a, creaturae_visibiles_illae, signifying_the_person_of_the_holy_ghost) ],
      prop(a, creaturae_visibiles_illae, signifying_the_person_of_the_holy_ghost)).
%   Ad 6: the invisible mission need not always be manifested by a
%   visible sign; this is given for the utility of the Church.
ratio(st(i, 43, 7), ad(6),
      [ non_de_necessitate - prop(o, receiving_the_invisible_mission, receiving_a_visible_mission) ],
      prop(o, receiving_the_invisible_mission, receiving_a_visible_mission)).

%   Ad 1: the Son assumed the visible creature into unity of person, and
%   so by reason of the nature assumed is less than the Father; the
%   Holy Ghost did not.
solutio(st(i, 43, 7), 1, distinguo(visibiliter_missus_minor, sensus(de_eo_qui_creaturam_visibilem_in_unitatem_personae_assumpsit), sensus(de_eo_qui_creaturam_visibilem_in_unitatem_personae_non_assumpsit))).
solutio(st(i, 43, 7), 2, nego(secundum_creaturam_assumptam)).
%   Ad 3: the whole Trinity wrought those creatures, yet they were made
%   to show specially this or that person.
solutio(st(i, 43, 7), 3, distinguo(demonstrans_totam_trinitatem, sensus(quantum_ad_operationem_qua_tota_trinitas_eas_operata_est), sensus(quantum_ad_id_ad_quod_demonstrandum_specialiter_factae_sunt))).
solutio(st(i, 43, 7), 4, nego(debuit_secundum_rationales)).
solutio(st(i, 43, 7), 5, nego(angeli_mittuntur)).
solutio(st(i, 43, 7), 6, nego(ad_manifestandum_invisibilem)).

st_cite(visibiliter_missus_minor, 'filius enim, secundum quod visibiliter missus est in mundum, dicitur esse minor patre', 'the Son as visibly sent to the world is said to be less than the Father').
st_cite(spiritus_nunquam_minor, 'sed nunquam legitur spiritus sanctus minor patre', 'but the Holy Ghost is never said to be less than the Father').
st_cite(secundum_creaturam_assumptam, 'missio visibilis attenditur secundum aliquam creaturam visibilem assumptam, sicut missio filii secundum carnem', 'the visible mission takes place by way of union to a visible creature, as the Son\'s mission according to the flesh').
st_cite(spiritus_non_assumpsit, 'sed spiritus sanctus non assumpsit aliquam creaturam visibilem', 'but the Holy Ghost did not assume any visible creature').
st_cite(si_magis_mittitur, '(implicitum:) si per illas creaturas visibiles mittitur spiritus sanctus, per eas magis demonstratur una persona quam alia', '(implicit:) if the Holy Ghost is sent by those visible creatures, they show one person more than another').
st_cite(demonstrans_totam_trinitatem, 'quaelibet creatura visibilis est effectus demonstrans totam Trinitatem', 'every visible creature is an effect showing forth the whole Trinity').
st_cite(debuit_secundum_rationales, 'filius visibiliter est missus secundum dignissimam visibilium creaturarum, scilicet secundum naturam humanam; si igitur spiritus sanctus visibiliter mittitur, debuit mitti secundum aliquas creaturas rationales', 'the Son was visibly sent in the most excellent kind of visible creatures, namely, in the human nature; therefore if the Holy Ghost is visibly sent, He ought to be sent in rational creatures').
st_cite(non_in_rationali, '(implicitum:) spiritus sanctus non est missus secundum aliquam creaturam rationalem', '(implicit:) the Holy Ghost was not sent in any rational creature').
st_cite(per_ministerium_angelorum, 'quae visibiliter fiunt divinitus, dispensantur per ministerium Angelorum, ut Augustinus dicit, III de Trin.; si ergo aliquae species visibiles apparuerunt, hoc factum fuit per Angelos', 'whatever is done visibly by God is dispensed by the ministry of the angels, as Augustine says (De Trin. iii, 4,5,9); so if any visible appearances have taken place, this came about by means of the angels').
st_cite(angeli_mittuntur, '(implicitum:) si illae species per Angelos factae sunt, ipsi Angeli mittuntur, et non spiritus sanctus', '(implicit:) if those appearances came about by the angels, the angels are sent, and not the Holy Ghost').
st_cite(ad_manifestandum_invisibilem, 'si spiritus sanctus visibiliter mittatur, hoc non est nisi ad manifestandum invisibilem missionem, quia invisibilia per visibilia manifestantur; ergo ... ad omnes ad quos fit missio invisibilis, sive in novo sive in veteri testamento, missio visibilis fieri debet', 'if the Holy Ghost is sent visibly, this is only for the purpose of manifesting the invisible mission; as invisible things are made known by the visible; so ... to all to whom the invisible mission is sent, whether under the New or Old Testament, the visible mission ought also to be sent').
st_cite(quod_patet_esse_falsum, 'quod patet esse falsum', 'and this is clearly false').
st_cite(in_specie_columbae, 'dicitur Matth. III, quod spiritus sanctus descendit super dominum baptizatum in specie columbae', 'it is stated (Mt. 3:16) that, the Holy Ghost descended upon our Lord at His baptism in the shape of a dove').
st_cite(conveniens_manifestari, 'est autem modus connaturalis hominis, ut per visibilia ad invisibilia manuducatur; ... ita conveniens fuit ut etiam invisibiles missiones divinarum personarum secundum aliquas visibiles creaturas manifestarentur; ... spiritui sancto, inquantum procedit ut amor, competit esse sanctificationis donum', 'now the nature of man requires that he be led to the invisible by visible things; ... so it was fitting that the invisible missions also of the divine persons should be made manifest by some visible creatures; ... for to the Holy Ghost, as He is love, belongs the gift of sanctification').
st_cite(sanctificationis_indicium, 'et ideo filius visibiliter missus est tanquam sanctificationis auctor, sed spiritus sanctus tanquam sanctificationis indicium', 'thus the Son has been visibly sent as the author of sanctification; the Holy Ghost as the sign of sanctification').
st_cite(non_assumpsit_in_unitatem, 'sed spiritus sanctus non assumpsit creaturam visibilem in qua apparuit, in unitatem personae, ut quod illi convenit, de illo praedicetur', 'but the Holy Ghost did not assume the visible creature in which He appeared, into the unity of His person; so that what is said of it cannot be predicated of Him').
st_cite(monstratus_in_signis, 'sed spiritus sanctus visibiliter dicitur esse missus, inquantum fuit monstratus in quibusdam creaturis, sicut in signis, ad hoc specialiter factis', 'but the Holy Ghost is said to be sent visibly, forasmuch as He was shown in certain creatures as in signs especially made for that purpose').
st_cite(indicium_quaecumque_creatura, 'indicium autem sanctificationis esse potuit quaecumque alia creatura', 'whereas any other creature could be the sign of sanctification').
st_cite(ad_significandam_personam_spiritus, 'illae creaturae visibiles formatae sunt ministerio Angelorum, non tamen ad significandum personam Angeli, sed ad significandam personam spiritus sancti', 'those visible creatures were formed by the ministry of the angels, not to signify the person of an angel, but to signify the person of the Holy Ghost').
st_cite(non_de_necessitate, 'non est de necessitate invisibilis missionis, ut semper manifestetur per aliquod signum visibile exterius', 'it is not necessary that the invisible mission should always be made manifest by some visible external sign').

%   ================================================================
%   a.8  Utrum aliqua persona mittatur nisi ab ea a qua procedit
%        aeternaliter.

conclusio(st(i, 43, 8), prop(a, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god)).
conclusio(st(i, 43, 8), prop(a, filius, sent_by_the_father_alone_as_principle_of_his_person)).

ratio(st(i, 43, 8), obj(1),
      [ pater_a_nullo_mittitur - prop(a, to_be_admitted_in_god, a_mission_by_one_from_whom_the_person_sent_is),
        missio_ab_eo_non_ab_eo_est - prop(e, missio_ab_eo_a_quo_non_est, a_mission_by_one_from_whom_the_person_sent_is) ],
      prop(e, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god)).
ratio(st(i, 43, 8), obj(2),
      [ mittens_habet_auctoritatem - prop(a, to_be_admitted_in_god, a_mission_whose_sender_has_authority_over_the_one_sent),
        auctoritas_secundum_originem - prop(e, missio_ab_eo_a_quo_non_est, a_mission_whose_sender_has_authority_over_the_one_sent) ],
      prop(e, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god)).
ratio(st(i, 43, 8), obj(3),
      [ daretur_ab_homine - prop(a, missio_ab_eo_a_quo_non_est, such_that_the_holy_ghost_could_be_given_by_man),
        contra_augustinum - prop(e, such_that_the_holy_ghost_could_be_given_by_man, to_be_admitted_in_god) ],
      prop(e, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god)).
ratio(st(i, 43, 8), sed_contra,
      [ misit_me_et_spiritus_eius - prop(a, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god) ],
      prop(a, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god)).
%   Both opinions are in a way true: if the sender is understood as
%   the principle of the effect by which the mission is, the whole
%   Trinity sends the person sent.
ratio(st(i, 43, 8), respondeo,
      [ principium_effectus - prop(a, missio_ab_eo_a_quo_non_est, understood_of_the_sender_as_principle_of_the_effect),
        tota_trinitas_mittit - prop(a, understood_of_the_sender_as_principle_of_the_effect, to_be_admitted_in_god) ],
      prop(a, missio_ab_eo_a_quo_non_est, to_be_admitted_in_god)).
%   If the sender is designated as the principle of the person sent,
%   the Son is sent only by the Father.
ratio(st(i, 43, 8), respondeo(2),
      [ filius_mittitur_tantum_a_patre - prop(a, filius, sent_by_the_father_alone_as_principle_of_his_person) ],
      prop(a, filius, sent_by_the_father_alone_as_principle_of_his_person)).
%   Not on that account does man give the Holy Ghost, for he cannot
%   even cause the effect of grace.
ratio(st(i, 43, 8), respondeo(3),
      [ homo_non_dat_spiritum - prop(e, missio_ab_eo_a_quo_non_est, such_that_the_holy_ghost_could_be_given_by_man) ],
      prop(e, missio_ab_eo_a_quo_non_est, such_that_the_holy_ghost_could_be_given_by_man)).

%   "Per hoc patet solutio ad obiecta": the sender as principle of the
%   person sent, against the sender as principle of the effect.
solutio(st(i, 43, 8), 1, distinguo(pater_a_nullo_mittitur, sensus(si_mittens_designetur_ut_principium_personae_quae_mittitur), sensus(si_mittens_intelligatur_principium_effectus_secundum_quem_attenditur_missio))).
solutio(st(i, 43, 8), 2, distinguo(mittens_habet_auctoritatem, sensus(si_mittens_designetur_ut_principium_personae_quae_mittitur), sensus(si_mittens_intelligatur_principium_effectus_secundum_quem_attenditur_missio))).
solutio(st(i, 43, 8), 3, nego(daretur_ab_homine)).

st_cite(pater_a_nullo_mittitur, 'sicut dicit Augustinus, IV de Trin., pater a nullo mittitur, quia a nullo est; si ergo aliqua persona divina mittitur ab alia, oportet quod sit ab illa', 'as Augustine says (De Trin. iv), the Father is sent by no one because He is from no one; therefore if a divine person is sent by another, He must be from that other').
st_cite(missio_ab_eo_non_ab_eo_est, '(implicitum:) persona quae mittitur ab eo a quo non est, non mittitur ab eo a quo est', '(implicit:) a person sent by one from whom He is not, is not sent by one from whom He is').
st_cite(mittens_habet_auctoritatem, 'mittens habet auctoritatem respectu missi', 'the sender has authority over the one sent').
st_cite(auctoritas_secundum_originem, 'sed respectu divinae personae non potest haberi auctoritas nisi secundum originem', 'but there can be no authority as regards a divine person except from origin').
st_cite(daretur_ab_homine, 'si persona divina potest mitti ab eo a quo non est, nihil prohibebit dicere quod spiritus sanctus detur ab homine, quamvis non sit ab eo', 'if a divine person can be sent by one from whom He does not proceed, nothing prevents the Holy Ghost being given by a man, although He proceeds not from him').
st_cite(contra_augustinum, 'quod est contra Augustinum, XV de Trin.', 'which is contrary to what Augustine says (De Trin. xv)').
st_cite(misit_me_et_spiritus_eius, 'filius mittitur a spiritu sancto, secundum illud Isaiae XLVIII, et nunc misit me dominus Deus, et spiritus eius; filius autem non est a spiritu sancto; ergo persona divina mittitur ab ea a qua non est', 'the Son is sent by the Holy Ghost, according to Is. 48:16, Now the Lord God hath sent Me and His Spirit; but the Son is not from the Holy Ghost; therefore a divine person is sent by one from Whom He does not proceed').
st_cite(principium_effectus, 'quia cum dicitur aliqua persona mitti, designatur et ipsa persona ab alio existens, et effectus visibilis aut invisibilis, secundum quem missio divinae personae attenditur', 'for when a person is described as being sent, the person Himself existing from another is designated, with the visible or invisible effect, applicable to the mission of the divine person').
st_cite(tota_trinitas_mittit, 'si vero persona mittens intelligatur esse principium effectus secundum quem attenditur missio, sic tota Trinitas mittit personam missam', 'but if the sending person is understood as the principle of the effect implied in the mission, in that sense the whole Trinity sends the person sent').
st_cite(filius_mittitur_tantum_a_patre, 'si igitur mittens designetur ut principium personae quae mittitur, sic non quaelibet persona mittit, sed solum illa cui convenit esse principium illius personae; et sic filius mittitur tantum a patre, spiritus sanctus autem a patre et filio', 'thus if the sender be designated as the principle of the person sent, in this sense not each person sends, but that person only Who is the principle of that person who is sent; and thus the Son is sent only by the Father; and the Holy Ghost by the Father and the Son').
st_cite(homo_non_dat_spiritum, 'non autem propter hoc homo dat spiritum sanctum, quia nec effectum gratiae potest causare', 'it does not thereby follow that a man can give the Holy Ghost, forasmuch as he cannot cause the effect of grace').
