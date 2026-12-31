/*  summa/prima_pars/q067.pl -- I q.67, De opere distinctionis secundum
    se: the arguments of the four articles.

    The name "light", in its first imposition, signifies what makes
    manifest to the sight, and so is said of spiritual things only
    metaphorically; as extended by use to whatever makes manifest in any
    knowledge, it is said of them properly (a.1).  Light is not a body,
    as is shown from place, from movement, and from generation and
    corruption (a.2).  It has not merely intentional being, nor is it
    the substantial form of the sun, but it is a sensible quality, an
    active quality following the substantial form of a self-luminous
    body, as heat follows the form of fire (a.3).  Its production was
    fittingly placed on the first day, since it is the quality of the
    first body, the most common, that by which all else is made
    manifest, and that without which there is no day (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum lux proprie in spiritualibus dicatur.

conclusio(st(i, 67, 1), prop(a, nomen_lucis, said_properly_of_spiritual_things_as_extended_by_use)).
conclusio(st(i, 67, 1), prop(e, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)).

%   Each objection proves that light is said properly of spiritual
%   things; it would conclude against St Thomas only if taken of the
%   name in its first imposition, which the tacit last premiss supplies.
ratio(st(i, 67, 1), obj(1),
      [ in_spiritualibus_melior_et_certior_lux - prop(a, nomen_lucis, said_properly_of_spiritual_things),
        lux_proprie_secundum_primam_impositionem_1 - if(prop(a, nomen_lucis, said_properly_of_spiritual_things), prop(a, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)) ],
      prop(a, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)).
ratio(st(i, 67, 1), obj(2),
      [ lumen_inter_nomina_intelligibilia - prop(a, nomen_lucis, an_intelligible_name_of_god),
        nomina_intelligibilia_proprie_in_spiritualibus - prop(a, an_intelligible_name_of_god, said_properly_of_spiritual_things),
        lux_proprie_secundum_primam_impositionem_2 - if(prop(a, nomen_lucis, said_properly_of_spiritual_things), prop(a, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)) ],
      prop(a, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)).
ratio(st(i, 67, 1), obj(3),
      [ omne_quod_manifestatur_lumen_est - prop(a, nomen_lucis, signifying_whatever_makes_manifest),
        manifestatio_magis_proprie_in_spiritualibus - prop(a, signifying_whatever_makes_manifest, said_properly_of_spiritual_things),
        lux_proprie_secundum_primam_impositionem_3 - if(prop(a, nomen_lucis, said_properly_of_spiritual_things), prop(a, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)) ],
      prop(a, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)).
ratio(st(i, 67, 1), sed_contra,
      [ ambrosius_splendorem_metaphorice - prop(a, nomen_lucis, among_the_names_said_metaphorically_of_god),
        quod_metaphorice_dicitur_non_proprie - prop(e, among_the_names_said_metaphorically_of_god, said_properly_of_spiritual_things_in_its_first_imposition) ],
      prop(e, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)).
%   A name may be taken by its first imposition or by its use, as
%   "vision", first imposed for the act of sight, is extended to all
%   knowledge of the senses and of the intellect.  So "light" was first
%   imposed for what makes manifest to the sight, and afterwards
%   extended to whatever makes manifest in any knowledge.
ratio(st(i, 67, 1), respondeo(1),
      [ lux_extensa_ad_omnem_manifestationem - prop(a, nomen_lucis, extended_by_use_to_whatever_makes_manifest_in_any_knowledge),
        sic_proprie_in_spiritualibus - prop(a, extended_by_use_to_whatever_makes_manifest_in_any_knowledge, said_properly_of_spiritual_things_as_extended_by_use) ],
      prop(a, nomen_lucis, said_properly_of_spiritual_things_as_extended_by_use)).
ratio(st(i, 67, 1), respondeo(2),
      [ lux_primo_instituta_ad_visum - prop(a, nomen_lucis, first_imposed_to_signify_what_makes_manifest_to_the_sight),
        secundum_primam_impositionem_metaphorice - prop(e, first_imposed_to_signify_what_makes_manifest_to_the_sight, said_properly_of_spiritual_things_in_its_first_imposition) ],
      prop(e, nomen_lucis, said_properly_of_spiritual_things_in_its_first_imposition)).

%   "Et per hoc patet responsio ad obiecta": each authority speaks of
%   light as extended by use to all manifestation, not by its first
%   imposition.
solutio(st(i, 67, 1), 1, distinguo(in_spiritualibus_melior_et_certior_lux, sensus(secundum_usum_loquentium), sensus(secundum_primam_impositionem))).
solutio(st(i, 67, 1), 2, distinguo(lumen_inter_nomina_intelligibilia, sensus(secundum_usum_loquentium), sensus(secundum_primam_impositionem))).
solutio(st(i, 67, 1), 3, distinguo(omne_quod_manifestatur_lumen_est, sensus(secundum_usum_loquentium), sensus(secundum_primam_impositionem))).

st_cite(in_spiritualibus_melior_et_certior_lux, 'dicit enim Augustinus, IV super Gen. ad Litt., quod in spiritualibus melior et certior lux est, et quod Christus non sic dicitur lux quo modo lapis, sed illud proprie, hoc figurative', 'for Augustine says (Gen. ad lit. iv, 28) that in spiritual things light is better and surer: and that Christ is not called Light in the same sense as He is called the Stone; the former is to be taken literally, and the latter metaphorically').
st_cite(lux_proprie_secundum_primam_impositionem_1, '(implicitum:) si lux proprie in spiritualibus dicitur, dicitur proprie secundum primam eius impositionem', '(implicitum:) if light is said properly of spiritual things, it is said properly in its first imposition').
st_cite(lumen_inter_nomina_intelligibilia, 'Dionysius, IV cap. de Div. Nom., ponit lumen inter nomina intelligibilia Dei', 'Dionysius (Div. Nom. iv) includes light among the intellectual names of God').
st_cite(nomina_intelligibilia_proprie_in_spiritualibus, 'nomina autem intelligibilia proprie dicuntur in spiritualibus', 'but such names are used in their proper sense in spiritual things').
st_cite(lux_proprie_secundum_primam_impositionem_2, '(implicitum:) si lux proprie in spiritualibus dicitur, dicitur proprie secundum primam eius impositionem', '(implicitum:) if light is said properly of spiritual things, it is said properly in its first imposition').
st_cite(omne_quod_manifestatur_lumen_est, 'apostolus dicit, ad Ephes. V, omne quod manifestatur, lumen est', 'the Apostle says (Eph. 5:13): All that is made manifest is light').
st_cite(manifestatio_magis_proprie_in_spiritualibus, 'sed manifestatio magis proprie est in spiritualibus quam in corporalibus', 'but to be made manifest belongs more properly to spiritual things than to corporeal').
st_cite(lux_proprie_secundum_primam_impositionem_3, '(implicitum:) si lux proprie in spiritualibus dicitur, dicitur proprie secundum primam eius impositionem', '(implicitum:) if light is said properly of spiritual things, it is said properly in its first imposition').
st_cite(ambrosius_splendorem_metaphorice, 'Ambrosius, in libro de fide, ponit splendorem inter ea quae de Deo metaphorice dicuntur', 'Ambrose (De Fide ii) says that splendor is among those things which are said of God metaphorically').
st_cite(quod_metaphorice_dicitur_non_proprie, 'si ergo accipiatur nomen luminis secundum suam primam impositionem, metaphorice in spiritualibus dicitur, ut Ambrosius dicit', 'if, then, the word is taken in its strict and primary meaning, it is to be understood metaphorically when applied to spiritual things, as Ambrose says (De Fide ii)').
st_cite(lux_extensa_ad_omnem_manifestationem, 'postmodum autem extensum est ad significandum omne illud quod facit manifestationem secundum quamcumque cognitionem', 'afterwards it was extended to that which makes manifest to cognition of any kind').
st_cite(sic_proprie_in_spiritualibus, 'si autem accipiatur secundum quod est in usu loquentium ad omnem manifestationem extensum, sic proprie in spiritualibus dicitur', 'but if taken in its common and extended use, as applied to manifestation of every kind, it may properly be applied to spiritual things').
st_cite(lux_primo_instituta_ad_visum, 'nam primo quidem est institutum ad significandum id quod facit manifestationem in sensu visus', 'in its primary meaning it signifies that which makes manifest to the sense of sight').
st_cite(secundum_primam_impositionem_metaphorice, 'de aliquo nomine dupliciter convenit loqui, uno modo, secundum primam eius impositionem; alio modo, secundum usum nominis ... si ergo accipiatur nomen luminis secundum suam primam impositionem, metaphorice in spiritualibus dicitur', 'any word may be used in two ways, that is to say, either in its original application or in its more extended meaning ... if, then, the word is taken in its strict and primary meaning, it is to be understood metaphorically when applied to spiritual things').

%   ================================================================
%   a.2  Utrum lux sit corpus.

conclusio(st(i, 67, 2), prop(e, lux, body)).

ratio(st(i, 67, 2), obj(1),
      [ lux_in_corporibus_primum_tenet_locum - prop(a, lux, holding_the_first_place_among_bodies),
        quod_tenet_locum_in_corporibus_est_corpus - prop(a, holding_the_first_place_among_bodies, body) ],
      prop(a, lux, body)).
ratio(st(i, 67, 2), obj(2),
      [ lumen_est_species_ignis - prop(a, lux, a_species_of_fire),
        ignis_est_corpus - prop(a, a_species_of_fire, body) ],
      prop(a, lux, body)).
ratio(st(i, 67, 2), obj(3),
      [ ferri_intersecari_reflecti_corporum - prop(a, carried_intersected_and_reflected, body),
        haec_attribuuntur_lumini - prop(a, lux, carried_intersected_and_reflected) ],
      prop(a, lux, body)).
ratio(st(i, 67, 2), sed_contra,
      [ duo_corpora_non_simul_in_eodem_loco - prop(e, body, in_the_same_place_as_the_air),
        lumen_est_simul_cum_aere - prop(a, lux, in_the_same_place_as_the_air) ],
      prop(e, lux, body)).
%   First, from place: two bodies cannot by nature be in the same place,
%   whatever they are, for contiguity requires distinction of site.
ratio(st(i, 67, 2), respondeo(1),
      [ locus_cuiuslibet_corporis_alius - prop(e, body, in_the_same_place_as_the_air),
        lumen_in_eodem_loco_cum_aere - prop(a, lux, in_the_same_place_as_the_air) ],
      prop(e, lux, body)).
%   Second, from movement: if light were a body, illumination would be
%   the local movement of a body; but no local movement of a body is in
%   an instant, and illumination is in an instant, nor in an
%   imperceptible time, since the whole hemisphere is lit at once.
ratio(st(i, 67, 2), respondeo(2),
      [ illuminatio_esset_motus_localis - if(prop(a, lux, body), prop(a, illuminatio, a_local_movement_of_a_body)),
        nullus_motus_localis_corporis_in_instanti - prop(e, a_local_movement_of_a_body, made_in_an_instant),
        illuminatio_fit_in_instanti - prop(a, illuminatio, made_in_an_instant) ],
      prop(e, lux, body)).
%   Third, from generation and corruption: when the air grows dark, the
%   body of light would be corrupted and its matter take another form,
%   which does not appear; nor from what matter so great a body would
%   be generated daily.
ratio(st(i, 67, 2), respondeo(3),
      [ corpus_luminis_corrumperetur - if(prop(a, lux, body), prop(a, lux, corrupted_when_the_air_grows_dark)),
        quod_non_apparet - prop(e, lux, corrupted_when_the_air_grows_dark) ],
      prop(e, lux, body)).

%   Ad 1: Augustine takes light for a body actually luminous, fire, the
%   noblest of the four elements.
solutio(st(i, 67, 2), 1, distinguo(lux_in_corporibus_primum_tenet_locum, sensus(pro_corpore_lucido_in_actu), sensus(pro_ipsa_luce))).
%   Ad 2: Aristotle calls light fire in its own matter, as fire in airy
%   matter is called flame; and his examples in the logical books are
%   given as probable, on the opinion of others.
solutio(st(i, 67, 2), 2, distinguo(lumen_est_species_ignis, sensus(pro_igne_in_propria_materia), sensus(pro_ipsa_luce))).
%   Ad 3: all these are attributed to light metaphorically, as they
%   might be to heat; we use names of local movement for all movements.
solutio(st(i, 67, 2), 3, distinguo(haec_attribuuntur_lumini, sensus(metaphorice), sensus(proprie))).

st_cite(lux_in_corporibus_primum_tenet_locum, 'dicit enim Augustinus, in libro de Lib. Arbit., quod lux in corporibus primum tenet locum', 'for Augustine says (De Lib. Arb. iii, 5) that light takes the first place among bodies').
st_cite(quod_tenet_locum_in_corporibus_est_corpus, '(implicitum:) quod in corporibus locum tenet, est corpus', '(implicitum:) what takes a place among bodies is a body').
st_cite(lumen_est_species_ignis, 'philosophus dicit quod lumen est species ignis', 'the Philosopher says (Topic. v, 2) that light is a species of fire').
st_cite(ignis_est_corpus, 'sed ignis est corpus', 'but fire is a body').
st_cite(ferri_intersecari_reflecti_corporum, 'ferri, intersecari, et reflecti est proprie corporum', 'the powers of movement, intersection, reflection, belong properly to bodies').
st_cite(haec_attribuuntur_lumini, 'haec autem omnia attribuuntur lumini vel radio. Coniunguntur etiam diversi radii et separantur, ut Dionysius dicit', 'and all these are attributes of light and its rays; moreover, different rays of light, as Dionysius says (Div. Nom. ii) are united and separated').
st_cite(duo_corpora_non_simul_in_eodem_loco, 'duo corpora non possunt simul esse in eodem loco', 'two bodies cannot occupy the same place simultaneously').
st_cite(lumen_est_simul_cum_aere, 'sed lumen est simul cum aere', 'but this is the case with light and air').
st_cite(locus_cuiuslibet_corporis_alius, 'primo quidem, ex parte loci. Nam locus cuiuslibet corporis est alius a loco alterius corporis, nec est possibile, secundum naturam, duo corpora esse simul in eodem loco, qualiacumque corpora sint; quia contiguum requirit distinctionem in situ', 'first, on the part of place; for the place of any one body is different from that of any other, nor is it possible, naturally speaking, for any two bodies of whatever nature, to exist simultaneously in the same place; since contiguity requires distinction of place').
st_cite(lumen_in_eodem_loco_cum_aere, '(implicitum, ex sed contra:) lumen est simul cum aere', '(implicitum, from the sed contra:) this is the case with light and air').
st_cite(illuminatio_esset_motus_localis, 'secundo, apparet idem ex ratione motus. Si enim lumen esset corpus, illuminatio esset motus localis corporis', 'the second reason is from movement; for if light were a body, its diffusion would be the local movement of a body').
st_cite(nullus_motus_localis_corporis_in_instanti, 'nullus autem motus localis corporis potest esse in instanti, quia omne quod movetur localiter, necesse est quod prius perveniat ad medium magnitudinis quam ad extremum', 'now no local movement of a body can be instantaneous, as everything that moves from one place to another must pass through the intervening space before reaching the end').
st_cite(illuminatio_fit_in_instanti, 'illuminatio autem fit in instanti. Nec potest dici quod fiat in tempore imperceptibili ... statim enim cum sol est in puncto orientis, illuminatur totum hemisphaerium usque ad punctum oppositum', 'whereas the diffusion of light is instantaneous; nor can it be argued that the time required is too short to be perceived ... yet as soon as the sun is at the horizon, the whole hemisphere is illuminated from end to end').
st_cite(corpus_luminis_corrumperetur, 'tertio, apparet idem ex parte generationis et corruptionis. Si enim lumen esset corpus, quando aer obtenebrescit per absentiam luminaris, sequeretur quod corpus luminis corrumperetur, et quod materia eius acciperet aliam formam', 'the third reason is from generation and corruption; for if light were a body, it would follow that whenever the air is darkened by the absence of the luminary, the body of light would be corrupted, and its matter would receive a new form').
st_cite(quod_non_apparet, 'quod non apparet, nisi aliquis dicat etiam tenebras esse corpus. Nec etiam apparet ex qua materia tantum corpus, quod replet medium hemisphaerium, quotidie generetur', 'but unless we are to say that darkness is a body, this does not appear to be the case; neither does it appear from what matter a body can be daily generated large enough to fill the intervening hemisphere').

%   ================================================================
%   a.3  Utrum lux sit qualitas.

conclusio(st(i, 67, 3), prop(e, lux, having_only_intentional_being)).
conclusio(st(i, 67, 3), prop(e, lux, a_substantial_form)).
conclusio(st(i, 67, 3), prop(a, lux, a_sensible_quality)).

ratio(st(i, 67, 3), obj(1),
      [ omnis_qualitas_permanet_in_subiecto - prop(a, a_sensible_quality, remaining_in_its_subject_after_the_agent_has_gone),
        lumen_non_remanet_in_aere - prop(e, lux, remaining_in_its_subject_after_the_agent_has_gone) ],
      prop(e, lux, a_sensible_quality)).
ratio(st(i, 67, 3), obj(2),
      [ omnis_qualitas_sensibilis_habet_contrarium - prop(a, a_sensible_quality, having_a_contrary),
        lumini_nihil_est_contrarium - prop(e, lux, having_a_contrary) ],
      prop(e, lux, a_sensible_quality)).
ratio(st(i, 67, 3), obj(3),
      [ lux_causat_formas_substantiales - prop(a, lux, causing_substantial_forms_in_lower_things),
        causa_est_potior_effectu - prop(a, causing_substantial_forms_in_lower_things, a_substantial_form) ],
      prop(a, lux, a_substantial_form)).
ratio(st(i, 67, 3), sed_contra,
      [ damascenus_lux_est_qualitas - prop(a, lux, a_sensible_quality) ],
      prop(a, lux, a_sensible_quality)).
%   Not intentional being only, as the likeness of color in the air: for
%   light denominates the air, which is made luminous in act, while
%   color does not (the air is not called colored).
ratio(st(i, 67, 3), respondeo(1),
      [ color_non_denominat_aerem - prop(e, having_only_intentional_being, denominating_the_air),
        lumen_denominat_aerem - prop(a, lux, denominating_the_air) ],
      prop(e, lux, having_only_intentional_being)).
%   And light has an effect in nature, for bodies are heated by the
%   sun's rays; but intentions cause no natural changes.
ratio(st(i, 67, 3), respondeo(2),
      [ intentiones_non_causant_transmutationes - prop(e, having_only_intentional_being, causing_natural_changes),
        per_radios_solis_calefiunt_corpora - prop(a, lux, causing_natural_changes) ],
      prop(e, lux, having_only_intentional_being)).
%   Not the substantial form of the sun: no substantial form is sensible
%   of itself, for what a thing is is the object of the intellect; but
%   light is visible of itself.
ratio(st(i, 67, 3), respondeo(3),
      [ nulla_forma_substantialis_per_se_sensibilis - prop(e, a_substantial_form, sensible_of_itself),
        lux_secundum_se_visibilis - prop(a, lux, sensible_of_itself) ],
      prop(e, lux, a_substantial_form)).
%   And what is the substantial form of one thing cannot be an
%   accidental form in another; but light is not the substantial form of
%   the air, or the air would be corrupted when light departs.
ratio(st(i, 67, 3), respondeo(4),
      [ forma_substantialis_in_uno_non_accidentalis_in_alio - if(prop(a, lux, a_substantial_form), prop(a, lux, the_substantial_form_of_the_air_it_is_in)),
        lux_non_est_forma_substantialis_aeris - prop(e, lux, the_substantial_form_of_the_air_it_is_in) ],
      prop(e, lux, a_substantial_form)).
%   As heat is an active quality following the substantial form of fire,
%   so light is an active quality following the substantial form of the
%   sun, or of any other self-luminous body; a sign is that the rays of
%   different stars have different effects, according to the natures of
%   the bodies.
ratio(st(i, 67, 3), respondeo(5),
      [ radii_diversarum_stellarum - prop(a, lux, having_diverse_effects_according_to_the_natures_of_the_bodies_it_is_from),
        sicut_calor_ita_lux - prop(a, having_diverse_effects_according_to_the_natures_of_the_bodies_it_is_from, an_active_quality_following_the_substantial_form_of_a_body),
        qualitas_activa_sicut_calor - prop(a, an_active_quality_following_the_substantial_form_of_a_body, a_sensible_quality) ],
      prop(a, lux, a_sensible_quality)).

%   Ad 1: a quality following the substantial form stays firmly when the
%   form is perfectly received, for a while when it is received
%   imperfectly, as heat in heated water; but illumination is no change
%   of matter towards a substantial form, so light stays only while the
%   agent is present.
solutio(st(i, 67, 3), 1, distinguo(omnis_qualitas_permanet_in_subiecto, sensus(cum_subiectum_transmutatur_ad_formam), sensus(cum_non_fit_transmutatio_materiae))).
%   Ad 2: it is accidental to light to have no contrary, being the
%   natural quality of the first body that causes alteration, which is
%   removed from contrariety.
solutio(st(i, 67, 3), 2, distinguo(omnis_qualitas_sensibilis_habet_contrarium, sensus(de_qualitatibus_corporum_contrarietati_subiectorum), sensus(de_qualitate_primi_corporis_alterantis))).
%   Ad 3: as heat acts towards the form of fire instrumentally, by the
%   power of the substantial form, so light acts instrumentally by the
%   power of the heavenly bodies.
solutio(st(i, 67, 3), 3, distinguo(causa_est_potior_effectu, sensus(de_causa_principali), sensus(de_causa_instrumentali))).

st_cite(omnis_qualitas_permanet_in_subiecto, 'omnis enim qualitas permanet in subiecto etiam postquam agens discesserit; sicut calor in aqua postquam removetur ab igne', 'for every quality remains in its subject, though the active cause of the quality be removed, as heat remains in water removed from the fire').
st_cite(lumen_non_remanet_in_aere, 'sed lumen non remanet in aere recedente luminari', 'but light does not remain in the air when the source of light is withdrawn').
st_cite(omnis_qualitas_sensibilis_habet_contrarium, 'omnis qualitas sensibilis habet contrarium; sicut calido contrariatur frigidum, et albo nigrum', 'every sensible quality has its opposite, as cold is opposed to heat, blackness to whiteness').
st_cite(lumini_nihil_est_contrarium, 'sed lumini nihil est contrarium, tenebra enim est privatio luminis', 'but this is not the case with light, since darkness is merely a privation of light').
st_cite(lux_causat_formas_substantiales, 'sed lux caelestium corporum causat formas substantiales in istis inferioribus. Dat etiam esse spirituale coloribus, quia facit eos visibiles actu', 'but the light of the heavenly bodies is a cause of substantial forms of earthly bodies, and also gives to colors their immaterial being, by making them actually visible').
st_cite(causa_est_potior_effectu, 'causa est potior effectu', 'a cause is more potent than its effect').
st_cite(damascenus_lux_est_qualitas, 'Damascenus dicit, in libro I, quod lux est quaedam qualitas', 'Damascene (De Fide Orth. i) says that light is a species of quality').
st_cite(color_non_denominat_aerem, 'color vero non denominat ipsum, non enim dicitur aer coloratus', 'but color does not do this, for we do not speak of the air as colored').
st_cite(lumen_denominat_aerem, 'primo quidem, quia lumen denominat aerem, fit enim aer luminosus in actu', 'first, because light gives a name to the air, since by it the air becomes actually luminous').
st_cite(intentiones_non_causant_transmutationes, 'intentiones autem non causant transmutationes naturales', 'and natural changes cannot be brought about by mere intentions').
st_cite(per_radios_solis_calefiunt_corpora, 'secundo, quia lumen habet effectum in natura, quia per radios solis calefiunt corpora', 'secondly, because light produces natural effects, for by the rays of the sun bodies are warmed').
st_cite(nulla_forma_substantialis_per_se_sensibilis, 'nulla forma substantialis est per se sensibilis, quia quod quid est est obiectum intellectus, ut dicitur in III de anima', 'substantial forms are not of themselves objects of the senses; for the object of the intellect is what a thing is, as is said De Anima iii').
st_cite(lux_secundum_se_visibilis, 'lux autem est secundum se visibilis', 'whereas light is visible of itself').
st_cite(forma_substantialis_in_uno_non_accidentalis_in_alio, 'impossibile est ut id quod est forma substantialis in uno, sit forma accidentalis in alio, quia formae substantiali per se convenit constituere in specie; unde semper et in omnibus adest ei', 'it is impossible that what is the substantial form of one thing should be the accidental form of another, since substantial forms of their very nature constitute species; wherefore the substantial form always and everywhere accompanies the species').
st_cite(lux_non_est_forma_substantialis_aeris, 'lux autem non est forma substantialis aeris, alioquin, ea recedente, corrumperetur', 'but light is not the substantial form of air, for if it were, the air would be destroyed when light is withdrawn').
st_cite(radii_diversarum_stellarum, 'cuius signum est, quod radii diversarum stellarum habent diversos effectus, secundum diversas naturas corporum', 'a proof of this is that the rays of different stars produce different effects according to the diverse natures of bodies').
st_cite(sicut_calor_ita_lux, 'dicendum est ergo quod, sicut calor est qualitas activa consequens formam substantialem ignis, ita lux est qualitas activa consequens formam substantialem solis, vel cuiuscumque alterius corporis a se lucentis', 'we must say, then, that as heat is an active quality consequent on the substantial form of fire, so light is an active quality consequent on the substantial form of the sun, or of another body that is of itself luminous').
st_cite(qualitas_activa_sicut_calor, '(implicitum:) qualitas activa consequens formam substantialem, sicut calor, est qualitas sensibilis', '(implicitum:) an active quality consequent on a substantial form, as heat, is a sensible quality').

%   ================================================================
%   a.4  Utrum convenienter lucis productio in prima die ponatur.

%   On the opinion that Moses passed over the production of the
%   spiritual creature (Basil, Chrysostom); on Augustine's, the light of
%   the first day is the formation of the spiritual nature (ad 4).
conclusio(st(i, 67, 4), prop(a, productio_lucis, fittingly_placed_on_the_first_day)).

ratio(st(i, 67, 4), obj(1),
      [ lux_est_qualitas - prop(a, productio_lucis, the_production_of_an_accident),
        qualitas_non_habet_rationem_primi - prop(e, the_production_of_an_accident, fittingly_placed_on_the_first_day) ],
      prop(e, productio_lucis, fittingly_placed_on_the_first_day)).
ratio(st(i, 67, 4), obj(2),
      [ per_lucem_distinguitur_nox_a_die - if(prop(a, productio_lucis, fittingly_placed_on_the_first_day), prop(a, sol, made_on_the_first_day)),
        sol_factus_die_quarta - prop(e, sol, made_on_the_first_day) ],
      prop(e, productio_lucis, fittingly_placed_on_the_first_day)).
ratio(st(i, 67, 4), obj(3),
      [ nox_et_dies_per_motum_circularem - if(prop(a, productio_lucis, fittingly_placed_on_the_first_day), prop(a, motus_circularis_caeli, instituted_on_the_first_day)),
        motus_circularis_proprius_firmamenti - prop(e, motus_circularis_caeli, instituted_on_the_first_day) ],
      prop(e, productio_lucis, fittingly_placed_on_the_first_day)).
ratio(st(i, 67, 4), obj(4),
      [ ergo_erant_in_principio_tenebrae_spirituales - if(prop(a, productio_lucis, fittingly_placed_on_the_first_day), prop(a, tenebrae_spirituales, existing_in_the_beginning)),
        daemones_a_principio_boni - prop(e, tenebrae_spirituales, existing_in_the_beginning) ],
      prop(e, productio_lucis, fittingly_placed_on_the_first_day)).
ratio(st(i, 67, 4), sed_contra,
      [ id_sine_quo_non_potest_esse_dies - prop(a, the_production_of_that_without_which_there_can_be_no_day, fittingly_placed_on_the_first_day),
        sine_luce_non_potest_esse_dies - prop(a, productio_lucis, the_production_of_that_without_which_there_can_be_no_day) ],
      prop(a, productio_lucis, fittingly_placed_on_the_first_day)).
%   The formlessness of darkness had to be removed first by the
%   production of light: first, because light is the quality of the
%   first body, so by it the world was first to be formed.
ratio(st(i, 67, 4), respondeo(1),
      [ lux_est_qualitas_primi_corporis - prop(a, productio_lucis, the_production_of_the_quality_of_the_first_body),
        secundum_eam_primo_mundus_formandus - prop(a, the_production_of_the_quality_of_the_first_body, fittingly_placed_on_the_first_day) ],
      prop(a, productio_lucis, fittingly_placed_on_the_first_day)).
%   Secondly, because light is common to the lower bodies and the
%   higher, and as knowledge, so operation proceeds from the more common.
ratio(st(i, 67, 4), respondeo(2),
      [ propter_communitatem_lucis - prop(a, productio_lucis, the_production_of_what_is_common_to_the_lower_and_higher_bodies),
        in_operatione_proceditur_a_communioribus - prop(a, the_production_of_what_is_common_to_the_lower_and_higher_bodies, fittingly_placed_on_the_first_day) ],
      prop(a, productio_lucis, fittingly_placed_on_the_first_day)).
%   Basil's third reason: all other things are made manifest by light.
ratio(st(i, 67, 4), respondeo(3),
      [ per_lucem_omnia_alia_manifestantur - prop(a, productio_lucis, the_production_of_that_by_which_all_other_things_are_made_manifest),
        quod_alia_manifestat_primo_producendum - prop(a, the_production_of_that_by_which_all_other_things_are_made_manifest, fittingly_placed_on_the_first_day) ],
      prop(a, productio_lucis, fittingly_placed_on_the_first_day)).
%   A fourth, touched on in the sed contra: there can be no day without
%   light.
ratio(st(i, 67, 4), respondeo(4),
      [ dies_non_potest_esse_sine_luce - prop(a, productio_lucis, the_production_of_that_without_which_there_can_be_no_day),
        oportuit_in_prima_die_fieri_lucem - prop(a, the_production_of_that_without_which_there_can_be_no_day, fittingly_placed_on_the_first_day) ],
      prop(a, productio_lucis, fittingly_placed_on_the_first_day)).
%   Ad 4: on Augustine's view, the light is the formation of the
%   spiritual creature by grace, and the division is from the
%   formlessness of the other creature not yet formed; or, if all was
%   formed at once, from the spiritual darkness that God foresaw, not
%   that then was.
ratio(st(i, 67, 4), ad(4),
      [ divisio_a_tenebris_praevisis - prop(a, productio_lucis, a_division_from_a_darkness_not_then_existing_but_foreseen_or_from_unformed_creatures) ],
      prop(a, productio_lucis, a_division_from_a_darkness_not_then_existing_but_foreseen_or_from_unformed_creatures)).

%   Ad 1: on the opinion that formlessness preceded formation in
%   duration, matter was created first under substantial forms, and
%   afterwards formed as to accidental conditions, among which light
%   holds the first place.
solutio(st(i, 67, 4), 1, distinguo(qualitas_non_habet_rationem_primi, sensus(inter_omnia_creata), sensus(inter_formationes_accidentales))).
%   Ad 2: that light was the light of the sun, but still formless: the
%   substance of the sun was already there, with illuminative power in
%   general; afterwards a special and determinate power was given it.
solutio(st(i, 67, 4), 2, distinguo(sol_factus_die_quarta, sensus(quantum_ad_specialem_et_determinatam_virtutem), sensus(quantum_ad_substantiam_solis))).
%   Ad 3: there is a twofold movement in the heaven: one common to the
%   whole heaven, which makes day and night, instituted the first day;
%   the other diversified by the different bodies, by which days,
%   months and years differ.
solutio(st(i, 67, 4), 3, distinguo(motus_circularis_proprius_firmamenti, sensus(de_motibus_propriis_diversorum_corporum), sensus(de_motu_communi_toti_caelo))).
solutio(st(i, 67, 4), 4, nego(ergo_erant_in_principio_tenebrae_spirituales)).

st_cite(lux_est_qualitas, 'est enim lux qualitas quaedam, ut dictum est', 'for light, as stated above, is a quality').
st_cite(qualitas_non_habet_rationem_primi, 'qualitas autem, cum sit accidens, non habet rationem primi, sed magis rationem postremi', 'but qualities are accidents, and as such should have, not the first, but a subordinate place').
st_cite(per_lucem_distinguitur_nox_a_die, 'per lucem distinguitur nox a die. Hoc autem fit per solem', 'it is light that distinguishes night from day; and this is effected by the sun').
st_cite(sol_factus_die_quarta, 'qui ponitur factus die quarta', 'which is recorded as having been made on the fourth day').
st_cite(nox_et_dies_per_motum_circularem, 'nox et dies fit per circularem motum corporis lucidi', 'night and day are brought about by the circular movement of a luminous body').
st_cite(motus_circularis_proprius_firmamenti, 'sed circularis motus est proprius firmamenti, quod legitur factum die secunda', 'but movement of this kind is an attribute of the firmament, and we read that the firmament was made on the second day').
st_cite(ergo_erant_in_principio_tenebrae_spirituales, 'si dicatur quod intelligitur de luce spirituali, contra, lux quae legitur facta prima die, facit distinctionem a tenebris', 'if it be said that spiritual light is here spoken of, it may be replied that the light made on the first day dispels the darkness').
st_cite(daemones_a_principio_boni, 'sed non erant in principio spirituales tenebrae, quia etiam Daemones fuerunt a principio boni, ut supra dictum est', 'but in the beginning spiritual darkness was not, for even the demons were in the beginning good, as has been shown').
st_cite(id_sine_quo_non_potest_esse_dies, 'id sine quo non potest esse dies, oportuit fieri in prima die', 'that without which there could not be day, must have been made on the first day').
st_cite(sine_luce_non_potest_esse_dies, 'sed sine luce non potest esse dies', 'but there can be no day without light').
st_cite(lux_est_qualitas_primi_corporis, 'primo quidem, quia lux, ut dictum est, est qualitas primi corporis', 'in the first place because light is a quality of the first body').
st_cite(secundum_eam_primo_mundus_formandus, 'unde secundum eam primo fuit mundus formandus', 'and thus by means of light it was fitting that the world should first receive its form').
st_cite(propter_communitatem_lucis, 'secundo, propter communitatem lucis, communicant enim in ea inferiora corpora cum superioribus', 'the second reason is because light is a common quality; for light is common to terrestrial and celestial bodies').
st_cite(in_operatione_proceditur_a_communioribus, 'sicut autem in cognitione proceditur a communioribus, ita etiam in operatione, nam prius generatur vivum quam animal, et animal quam homo', 'but as in knowledge we proceed from general principles, so do we in work of every kind; for the living thing is generated before the animal, and the animal before the man').
st_cite(per_lucem_omnia_alia_manifestantur, 'Basilius autem ponit tertiam rationem, quia per lucem omnia alia manifestantur', 'Basil, indeed, adds a third reason: that all other things are made manifest by light').
st_cite(quod_alia_manifestat_primo_producendum, 'sic ergo oportuit ordinem divinae sapientiae manifestari, ut primo inter opera distinctionis produceretur lux', 'it was fitting, then, as an evidence of the Divine wisdom, that among the works of distinction the production of light should take first place').
st_cite(dies_non_potest_esse_sine_luce, 'potest et quarta ratio addi, quae in obiiciendo est tacta, quia dies non potest esse sine luce', 'and there is yet a fourth, already touched upon in the objections; that day cannot be unless light exists').
st_cite(oportuit_in_prima_die_fieri_lucem, 'unde oportuit in prima die fieri lucem', 'which was made therefore on the first day').
st_cite(divisio_a_tenebris_praevisis, 'per hanc ergo lucem facta est divisio a tenebris, idest ab informitate alterius creaturae non formatae. Vel, si tota creatura simul formata fuit, facta est distinctio a tenebris spiritualibus, non quae tunc essent (quia Diabolus non fuit creatus malus); sed quas Deus futuras praevidit', 'thus the division of light from darkness will denote the distinction of the spiritual creature from other created things as yet without form; but if all created things received their form at the same time, the darkness must be held to mean the spiritual darkness of the wicked, not as existing from the beginning but such as God foresaw would exist').
