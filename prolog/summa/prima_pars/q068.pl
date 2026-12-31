/*  summa/prima_pars/q068.pl -- I q.68, De opere secundae diei: the
    arguments of the four articles.

    The truth of Scripture is to be held without wavering, and no one
    exposition held so rigidly that, if it is shown to be false, the
    faith is mocked (a.1, after Augustine).  So the firmament was made on
    the second day: on any opinion of what it is, its formation belongs
    in some degree to that day, though on Aristotle's its substance
    belongs to the work of creation (a.1).  There are waters above the
    firmament, for the authority of Scripture is greater than all human
    wit; they are bodily waters, not spiritual substances as Origen
    held, and what they are depends on what the firmament is (a.2).  The
    firmament divides the waters from the waters, taking water for
    formless matter or for every transparent body, under which Moses
    included the air (a.3).  There is not one heaven only: in its proper
    sense the heaven, the body on high, luminous and incorruptible,
    contains three, the empyrean, the crystalline and the starry; the
    diversity between Chrysostom and Basil is more in word than in fact
    (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum firmamentum sit factum secunda die.

conclusio(st(i, 68, 1), prop(a, firmamentum, made_on_the_second_day)).

ratio(st(i, 68, 1), obj(1),
      [ vocavit_deus_firmamentum_caelum - prop(a, firmamentum, called_heaven_by_god),
        caelum_factum_ante_omnem_diem - prop(a, called_heaven_by_god, made_before_all_the_days),
        quod_ante_omnem_diem_non_secunda_die - prop(e, made_before_all_the_days, made_on_the_second_day) ],
      prop(e, firmamentum, made_on_the_second_day)).
ratio(st(i, 68, 1), obj(2),
      [ firmamentum_naturaliter_prius_aqua_et_terra - prop(a, firmamentum, naturally_prior_to_the_water_and_the_earth),
        non_conveniret_posterius_facere_quod_est_prius - prop(e, naturally_prior_to_the_water_and_the_earth, made_on_the_second_day) ],
      prop(e, firmamentum, made_on_the_second_day)).
ratio(st(i, 68, 1), obj(3),
      [ omne_factum_per_sex_dies_ex_materia_prius_creata - prop(a, made_on_the_second_day, formed_out_of_matter_created_before_all_the_days),
        firmamentum_non_ex_materia_praeexistente - prop(e, firmamentum, formed_out_of_matter_created_before_all_the_days) ],
      prop(e, firmamentum, made_on_the_second_day)).
ratio(st(i, 68, 1), sed_contra,
      [ dixit_deus_fiat_firmamentum - prop(a, firmamentum, said_by_scripture_to_be_made_on_the_second_day),
        quod_scriptura_dicit_verum_est - prop(a, said_by_scripture_to_be_made_on_the_second_day, made_on_the_second_day) ],
      prop(a, firmamentum, made_on_the_second_day)).
%   Two rules, after Augustine: hold the truth of Scripture without
%   wavering, and hold no exposition so rigidly as to defend it once it
%   is shown with certainty to be false.
ratio(st(i, 68, 1), respondeo(1),
      [ firmamentum_secunda_die_legitur_factum - prop(a, firmamentum, said_by_scripture_to_be_made_on_the_second_day),
        veritas_scripturae_inconcusse_teneatur - prop(a, said_by_scripture_to_be_made_on_the_second_day, made_on_the_second_day) ],
      prop(a, firmamentum, made_on_the_second_day)).
%   Of the starry firmament: on Empedocles' opinion it was made on the
%   second day even as to its substance; on Plato's and Aristotle's its
%   substance belongs to the work of creation, but some formation of it
%   to the second day, as the sun's light was formless for three days;
%   and if the days are an order of nature only, as Augustine holds, its
%   substantial formation belongs to the second day on any opinion.  Or
%   the firmament is the region of the air where the clouds gather, and
%   then no opinion is repugnant.
ratio(st(i, 68, 1), respondeo(2),
      [ aliqua_formatio_eius_pertinet_ad_secundam_diem - prop(a, firmamentum, formed_in_some_way_on_the_second_day),
        formatio_pertinet_ad_opus_secundae_diei - prop(a, formed_in_some_way_on_the_second_day, made_on_the_second_day) ],
      prop(a, firmamentum, made_on_the_second_day)).

%   Ad 1: with Chrysostom, the first verse says in sum what God made,
%   and the parts follow, so the heaven is not other; or, with Augustine
%   and others, the heaven of the first verse is other than the
%   firmament, which is called heaven equivocally ("vocavit Deus
%   firmamentum caelum", as "vocavit lucem diem").
solutio(st(i, 68, 1), 1, distinguo(vocavit_deus_firmamentum_caelum, sensus(aequivoce), sensus(univoce))).
%   Ad 2-3: "patet solutio ex supra dictis": the firmament's substance
%   belongs to the work of creation, its formation to the second day.
solutio(st(i, 68, 1), 2, distinguo(non_conveniret_posterius_facere_quod_est_prius, sensus(quantum_ad_substantiam), sensus(quantum_ad_aliquam_formationem))).
solutio(st(i, 68, 1), 3, distinguo(omne_factum_per_sex_dies_ex_materia_prius_creata, sensus(quantum_ad_substantiam), sensus(quantum_ad_aliquam_formationem))).

st_cite(vocavit_deus_firmamentum_caelum, 'dicitur enim Gen. I, vocavit Deus firmamentum caelum', 'for it is said (Gn. 1:8): God called the firmament heaven').
st_cite(caelum_factum_ante_omnem_diem, 'sed caelum factum est ante omnem diem, ut patet cum dicitur, in principio creavit Deus caelum et terram', 'but the heaven existed before days, as is clear from the words, In the beginning God created heaven and earth').
st_cite(quod_ante_omnem_diem_non_secunda_die, '(implicitum:) quod factum est ante omnem diem, non est factum secunda die', '(implicitum:) what was made before all the days was not made on the second day').
st_cite(firmamentum_naturaliter_prius_aqua_et_terra, 'firmamentum autem est naturaliter prius aqua et terra, de quibus tamen fit mentio ante formationem lucis, quae fuit prima die', 'but though the firmament naturally precedes the earth and the waters, these are mentioned before the formation of light, which was on the first day').
st_cite(non_conveniret_posterius_facere_quod_est_prius, 'opera sex dierum ordinantur secundum ordinem divinae sapientiae. Non conveniret autem divinae sapientiae, ut posterius faceret quod est naturaliter prius', 'the work of the six days is ordered conformably to the order of Divine wisdom; now it would ill become the Divine wisdom to make afterwards that which is naturally first').
st_cite(omne_factum_per_sex_dies_ex_materia_prius_creata, 'omne quod est factum per sex dies, formatum est ex materia prius creata ante omnem diem', 'all that was made in the six days was formed out of matter created before days began').
st_cite(firmamentum_non_ex_materia_praeexistente, 'sed firmamentum non potuit formari ex materia praeexistente, quia sic esset generabile et corruptibile', 'but the firmament cannot have been formed out of pre-existing matter, for if so it would be liable to generation and corruption').
st_cite(dixit_deus_fiat_firmamentum, 'dicitur Gen. I, dixit Deus, fiat firmamentum. Et postea sequitur, et factum est vespere et mane dies secundus', 'it is written (Gn. 1:6): God said: let there be a firmament, and further on (verse 8): And the evening and morning were the second day').
st_cite(quod_scriptura_dicit_verum_est, '(implicitum:) quod Scriptura dicit factum secunda die, factum est secunda die', '(implicitum:) what Scripture says was made on the second day was made on the second day').
st_cite(firmamentum_secunda_die_legitur_factum, 'hoc quod legitur firmamentum secunda die factum, dupliciter intelligi potest', 'the words which speak of the firmament as made on the second day can be understood in two senses').
st_cite(veritas_scripturae_inconcusse_teneatur, 'sicut Augustinus docet, in huiusmodi quaestionibus duo sunt observanda. Primo quidem, ut veritas Scripturae inconcusse teneatur', 'in discussing questions of this kind two rules are to be observed, as Augustine teaches; the first is, to hold the truth of Scripture without wavering').
st_cite(aliqua_formatio_eius_pertinet_ad_secundam_diem, 'sed aliqua formatio eius, secundum has duas opiniones, pertinet ad opus secundae diei, sicut etiam Dionysius dicit, IV cap. de Div. Nom., quod lumen solis fuit informe in primo triduo, et postea fuit in quarta die formatum', 'but its formation, in some degree, belongs to the second day, according to both opinions: for as Dionysius says (Div. Nom. iv), the light of the sun was without form during the first three days, and afterwards, on the fourth day, received its form').
st_cite(formatio_pertinet_ad_opus_secundae_diei, 'nam ad opus creationis pertinet producere ipsam elementorum substantiam, ad opus autem distinctionis et ornatus pertinet formare aliqua ex praeexistentibus elementis', 'for it is part of the work of creation to produce the substance of the elements, while it belongs to the work of distinction and adornment to give forms to the elements that pre-exist').

%   ================================================================
%   a.2  Utrum sint aquae supra firmamentum.

conclusio(st(i, 68, 2), prop(a, aquae_supra_firmamentum, existing_above_the_firmament)).
conclusio(st(i, 68, 2), prop(e, aquae_supra_firmamentum, rational_creatures)).

ratio(st(i, 68, 2), obj(1),
      [ aqua_naturaliter_gravis - prop(a, aquae_supra_firmamentum, heavy_by_nature),
        locus_gravis_non_sursum - prop(e, heavy_by_nature, existing_above_the_firmament) ],
      prop(e, aquae_supra_firmamentum, existing_above_the_firmament)).
ratio(st(i, 68, 2), obj(2),
      [ naturaliter_aqua_est_fluida - prop(a, aquae_supra_firmamentum, fluid_by_nature),
        fluidum_non_consistit_super_corpus_rotundum - prop(e, fluid_by_nature, existing_above_the_firmament) ],
      prop(e, aquae_supra_firmamentum, existing_above_the_firmament)).
ratio(st(i, 68, 2), obj(3),
      [ frustra_aqua_esset_supra_firmamentum - if(prop(a, aquae_supra_firmamentum, existing_above_the_firmament), prop(a, aquae_supra_firmamentum, there_in_vain)),
        nihil_in_operibus_dei_frustra - prop(e, aquae_supra_firmamentum, there_in_vain) ],
      prop(e, aquae_supra_firmamentum, existing_above_the_firmament)).
ratio(st(i, 68, 2), sed_contra,
      [ divisit_aquas_quae_erant_supra_firmamentum - prop(a, aquae_supra_firmamentum, divided_by_god_from_the_waters_under_the_firmament),
        quae_divisit_deus_sunt_supra - prop(a, divided_by_god_from_the_waters_under_the_firmament, existing_above_the_firmament) ],
      prop(a, aquae_supra_firmamentum, existing_above_the_firmament)).
%   The authority of this Scripture is greater than all the capacity of
%   human wit; so, whatever these waters are and however they are there,
%   we do not doubt that they are there.
ratio(st(i, 68, 2), respondeo(1),
      [ quomodo_et_quales_aquae_ibi_sint - prop(a, aquae_supra_firmamentum, affirmed_by_scripture_to_be_above_the_firmament),
        maior_est_scripturae_auctoritas - prop(a, affirmed_by_scripture_to_be_above_the_firmament, existing_above_the_firmament) ],
      prop(a, aquae_supra_firmamentum, existing_above_the_firmament)).
%   Against Origen, who took them for spiritual substances from Ps. 148
%   and Dan. 3: Basil answers that they are bidden to praise God because
%   their contemplation glorifies the Creator, as fire and hail are,
%   which are not rational creatures; so they are bodily waters.
ratio(st(i, 68, 2), respondeo(2),
      [ idem_dicitur_de_igne_et_grandine - prop(a, aquae_supra_firmamentum, bidden_to_praise_god_as_fire_and_hail_are),
        de_quibus_constat_quod_non_sunt_rationales - prop(e, bidden_to_praise_god_as_fire_and_hail_are, rational_creatures) ],
      prop(e, aquae_supra_firmamentum, rational_creatures)).
%   Ad 2: on the last two opinions the solution is plain; on the first,
%   Basil: the waters above the heavens are not fluid, but made firm
%   about the heaven as with the solidity of ice, the crystalline heaven.
ratio(st(i, 68, 2), ad(2),
      [ aquae_quasi_glaciali_soliditate_firmatae - prop(e, aquae_supra_firmamentum, fluid_by_nature) ],
      prop(e, aquae_supra_firmamentum, fluid_by_nature)).
%   Ad 3: on the third opinion they are raised as vapor for the rain; on
%   the second, they are the crystalline heaven, which some take for the
%   first movable that brings about by the daily movement the continuance
%   of generation; on the first, they temper the heat of the heavenly
%   bodies, as Basil says.
ratio(st(i, 68, 2), ad(3),
      [ propter_utilitatem_pluviarum_vel_ad_contemperandum_calorem - prop(a, aquae_supra_firmamentum, serving_for_rain_or_the_daily_movement_or_to_temper_the_heat_of_the_heavens),
        quod_ad_utilitatem_non_est_frustra - prop(e, serving_for_rain_or_the_daily_movement_or_to_temper_the_heat_of_the_heavens, there_in_vain) ],
      prop(e, aquae_supra_firmamentum, there_in_vain)).

%   Ad 1: not by a miracle of God's power holding up heavy waters, which
%   Augustine excludes; on the last two opinions they are not elemental
%   water; on the first, the waters about the heaven are rare, as those
%   about the earth are dense; or water stands for the matter of bodies.
solutio(st(i, 68, 2), 1, distinguo(aqua_naturaliter_gravis, sensus(de_aqua_elementari_spissa_circa_terram), sensus(de_aquis_tenuibus_circa_caelum_vel_de_materia_corporum))).
solutio(st(i, 68, 2), 2, nego(naturaliter_aqua_est_fluida)).
solutio(st(i, 68, 2), 3, nego(frustra_aqua_esset_supra_firmamentum)).

st_cite(aqua_naturaliter_gravis, 'aqua enim est naturaliter gravis', 'for water is heavy by nature').
st_cite(locus_gravis_non_sursum, 'locus autem proprius gravis non est esse sursum, sed solum deorsum', 'and heavy things tend naturally downwards, not upwards').
st_cite(naturaliter_aqua_est_fluida, 'naturaliter aqua est fluida', 'water is fluid by nature').
st_cite(fluidum_non_consistit_super_corpus_rotundum, 'sed quod est fluidum, non potest consistere super corpus rotundum, ut experimento patet. Ergo, cum firmamentum sit corpus rotundum', 'and fluids cannot rest on a sphere, as experience shows; since, therefore, the firmament is a sphere').
st_cite(frustra_aqua_esset_supra_firmamentum, 'aqua, cum sit elementum, ordinatur ad generationem corporis mixti; sicut imperfectum ordinatur ad perfectum. Sed supra firmamentum non est locus mixtionis, sed supra terram. Ergo frustra aqua esset supra firmamentum', 'water is an element, and appointed to the generation of composite bodies, according to the relation in which imperfect things stand towards perfect; but bodies of composite nature have their place upon the earth, and not above the firmament, so that water would be useless there').
st_cite(nihil_in_operibus_dei_frustra, 'nihil autem in operibus Dei est frustra', 'but none of God\'s works are useless').
st_cite(divisit_aquas_quae_erant_supra_firmamentum, 'dicitur Gen. I, quod divisit aquas quae erant supra firmamentum, ab his quae erant sub firmamento', 'it is written (Gn. 1:7): God divided the waters that were under the firmament, from those that were above the firmament').
st_cite(quae_divisit_deus_sunt_supra, '(implicitum:) aquae quas Deus divisit supra firmamentum, sunt supra firmamentum', '(implicitum:) the waters God divided above the firmament are above the firmament').
st_cite(quomodo_et_quales_aquae_ibi_sint, 'unde quomodo et quales aquae ibi sint, eas tamen ibi esse, minime dubitamus', 'hence, whatever these waters are, and whatever their mode of existence, we cannot for a moment doubt that they are there').
st_cite(maior_est_scripturae_auctoritas, 'sicut dicit Augustinus, II super Gen. ad Litt., maior est Scripturae huius auctoritas quam omnis humani ingenii capacitas', 'I answer with Augustine that these words of Scripture have more authority than the most exalted human intellect').
st_cite(idem_dicitur_de_igne_et_grandine, 'hoc non dicitur eo quod aquae sint rationales creaturae; sed quia consideratio earum, prudenter a sensum habentibus contemplata, glorificationem perficit creatoris. Unde ibidem dicitur idem de igne et grandine et huiusmodi', 'these words do not mean that these waters are rational creatures, but that the thoughtful contemplation of them by those who understand fulfils the glory of the Creator; hence in the same context, fire, hail, and other like creatures, are invoked in the same way').
st_cite(de_quibus_constat_quod_non_sunt_rationales, 'de quibus constat quod non sunt rationales creaturae. Dicendum est ergo quod sunt aquae corporales', 'though no one would attribute reason to these; we must hold, then, these waters to be material').
st_cite(aquae_quasi_glaciali_soliditate_firmatae, 'secundo, quia aquae quae sunt supra caelos, non sunt fluidae; sed quasi glaciali soliditate circa caelum firmatae. Unde et a quibusdam dicuntur caelum crystallinum', 'secondly, that the waters above the firmament are not fluid, but exist outside it in a solid state, as a mass of ice, and that this is the crystalline heaven of some writers').
st_cite(propter_utilitatem_pluviarum_vel_ad_contemperandum_calorem, 'secundum tertiam opinionem, aquae sunt supra firmamentum vaporabiliter elevatae propter utilitatem pluviarum ... secundum vero primam opinionem, aquae sunt ibi, ut Basilius dicit, ad contemperandum calorem caelestium corporum', 'according to the third opinion given, the waters above the firmament have been raised in the form of vapors, and serve to give rain to the earth ... but according to the first opinion these waters are set there to temper the heat of the celestial bodies, as Basil supposes').
st_cite(quod_ad_utilitatem_non_est_frustra, '(implicitum:) quod est propter aliquam utilitatem, non est frustra', '(implicitum:) what serves some use is not useless').

%   ================================================================
%   a.3  Utrum firmamentum dividat aquas ab aquis.

conclusio(st(i, 68, 3), prop(a, firmamentum, dividing_the_waters_from_the_waters)).

ratio(st(i, 68, 3), obj(1),
      [ unius_corporis_unus_locus_naturalis - prop(a, of_one_species, having_one_natural_place),
        omnis_aqua_eadem_specie - prop(a, aquae_supra_et_infra_firmamentum, of_one_species),
        non_distinguendae_secundum_locum - if(prop(a, aquae_supra_et_infra_firmamentum, having_one_natural_place), prop(e, firmamentum, dividing_the_waters_from_the_waters)) ],
      prop(e, firmamentum, dividing_the_waters_from_the_waters)).
ratio(st(i, 68, 3), obj(2),
      [ si_dicatur_alterius_speciei - prop(a, aquae_supra_et_infra_firmamentum, differing_in_species),
        firmamentum_eas_non_distinguit - if(prop(a, aquae_supra_et_infra_firmamentum, differing_in_species), prop(e, firmamentum, dividing_the_waters_from_the_waters)) ],
      prop(e, firmamentum, dividing_the_waters_from_the_waters)).
ratio(st(i, 68, 3), obj(3),
      [ quod_ex_utraque_parte_contingitur - prop(a, dividing_the_waters_from_the_waters, touched_by_waters_on_either_side),
        aquae_inferiores_non_pertingunt - prop(e, firmamentum, touched_by_waters_on_either_side) ],
      prop(e, firmamentum, dividing_the_waters_from_the_waters)).
ratio(st(i, 68, 3), sed_contra,
      [ fiat_firmamentum_in_medio_aquarum - prop(a, firmamentum, dividing_the_waters_from_the_waters) ],
      prop(a, firmamentum, dividing_the_waters_from_the_waters)).
%   Not as the ancients would have it, an infinite water above the
%   heaven; but Moses, speaking to an ignorant people, named only water
%   and earth, which all perceive to be bodies, and gave to understand
%   the air by the darkness over the face of the deep.  So whether the
%   firmament is the starry heaven or the cloudy air, it divides the
%   waters from the waters, taking water for formless matter or for all
%   transparent bodies: the starry heaven divides the lower transparent
%   bodies from the higher, the cloudy air the higher air from the lower.
ratio(st(i, 68, 3), respondeo,
      [ caelum_sidereum_distinguit_corpora_diaphana - prop(a, firmamentum, dividing_lower_transparent_bodies_from_higher),
        omnia_corpora_diaphana_sub_nomine_aquarum - prop(a, dividing_lower_transparent_bodies_from_higher, dividing_the_waters_from_the_waters) ],
      prop(a, firmamentum, dividing_the_waters_from_the_waters)).
%   Ad 2: if the waters differ in species, the firmament divides them
%   not as a cause making the division, but as the boundary of each.
ratio(st(i, 68, 3), ad(2),
      [ sicut_terminus_utrarumque_aquarum - prop(a, firmamentum, the_boundary_of_each_of_the_waters),
        terminus_dividit - prop(a, the_boundary_of_each_of_the_waters, dividing_the_waters_from_the_waters) ],
      prop(a, firmamentum, dividing_the_waters_from_the_waters)).
%   Ad 3: Moses comprehends the air and the like under the name of water,
%   so there are waters on either side of the firmament, however taken.
ratio(st(i, 68, 3), ad(3),
      [ ex_utraque_parte_firmamenti_sunt_aquae - prop(a, firmamentum, touched_by_waters_on_either_side) ],
      prop(a, firmamentum, touched_by_waters_on_either_side)).

%   Ad 1: if the firmament is the starry heaven, the waters above are not
%   of one species with those below; if it is the cloudy air, they are,
%   and two places are assigned them not for the same reason: the
%   higher, the place of their generation, the lower, of their rest.
solutio(st(i, 68, 3), 1, distinguo(unius_corporis_unus_locus_naturalis, sensus(eadem_ratione), sensus(non_eadem_ratione_sed_generationis_et_quietis))).
solutio(st(i, 68, 3), 2, nego(firmamentum_eas_non_distinguit)).
solutio(st(i, 68, 3), 3, nego(aquae_inferiores_non_pertingunt)).

st_cite(unius_corporis_unus_locus_naturalis, 'unius enim corporis secundum speciem, est unus locus naturalis', 'for bodies that are of one and the same species have naturally one and the same place').
st_cite(omnis_aqua_eadem_specie, 'sed omnis aqua omni aquae est eadem specie, ut dicit philosophus', 'but the Philosopher says: All water is the same species').
st_cite(non_distinguendae_secundum_locum, 'non ergo aquae ab aquis sunt distinguendae secundum locum', 'water therefore cannot be distinct from water by place').
st_cite(si_dicatur_alterius_speciei, 'si dicatur quod aquae illae quae sunt supra firmamentum, sunt alterius speciei ab aquis quae sunt sub firmamento', 'should it be said that the waters above the firmament differ in species from those under the firmament').
st_cite(firmamentum_eas_non_distinguit, 'contra, ea quae sunt secundum speciem diversa, non indigent aliquo alio distinguente', 'it may be argued, on the contrary, that things distinct in species need nothing else to distinguish them').
st_cite(quod_ex_utraque_parte_contingitur, 'illud videtur aquas ab aquis distinguere, quod ex utraque parte ab aquis contingitur; sicut si aliquis paries fabricetur in medio fluminis', 'it would appear that what distinguishes waters from waters must be something which is in contact with them on either side, as a wall standing in the midst of a river').
st_cite(aquae_inferiores_non_pertingunt, 'manifestum est autem quod aquae inferiores non pertingunt usque ad firmamentum', 'but it is evident that the waters below do not reach up to the firmament').
st_cite(fiat_firmamentum_in_medio_aquarum, 'dicitur Gen. I, fiat firmamentum in medio aquarum, et dividat aquas ab aquis', 'it is written (Gn. 1:6): Let there be a firmament made amidst the waters; and let it divide the waters from the waters').
st_cite(caelum_sidereum_distinguit_corpora_diaphana, 'sive per firmamentum intelligamus caelum in quo sunt sidera, sive spatium aeris nubilosum ... nam caelum sidereum distinguit corpora inferiora diaphana a superioribus. Aer vero nubilosus distinguit superiorem aeris partem ... ab inferiori parte aeris, quae aquae connectitur', 'whether, then, we understand by the firmament the starry heaven, or the cloudy region of the air ... for the starry heaven divides the lower transparent bodies from the higher, and the cloudy region divides that higher part of the air ... from the lower part, which is connected with the water').
st_cite(omnia_corpora_diaphana_sub_nomine_aquarum, 'convenienter dicitur quod firmamentum dividit aquas ab aquis, secundum quod per aquam materia informis significatur; vel secundum quod omnia corpora diaphana sub nomine aquarum intelliguntur', 'it is true to say that it divides the waters from the waters, according as we take water to denote formless matter, or any kind of transparent body, as fittingly designated under the name of waters').
st_cite(sicut_terminus_utrarumque_aquarum, 'si accipiantur aquae diversae secundum speciem, firmamentum dicitur dividere aquas ab aquis, non sicut causa faciens divisionem; sed sicut terminus utrarumque aquarum', 'if the waters are held to differ in species, the firmament cannot be said to divide the waters, as the cause of their destruction, but only as the boundary of each').
st_cite(terminus_dividit, '(implicitum:) quod est terminus utrarumque aquarum, dividit aquas ab aquis', '(implicitum:) what is the boundary of each of the waters divides the waters from the waters').
st_cite(ex_utraque_parte_firmamenti_sunt_aquae, 'Moyses, propter invisibilitatem aeris et similium corporum, omnia huiusmodi corpora sub aquae nomine comprehendit. Et sic manifestum est quod ex utraque parte firmamenti, qualitercumque accepti, sunt aquae', 'on account of the air and other similar bodies being invisible, Moses includes all such bodies under the name of water, and thus it is evident that waters are found on each side of the firmament, whatever be the sense in which the word is used').

%   ================================================================
%   a.4  Utrum sit unum caelum tantum.

conclusio(st(i, 68, 4), prop(e, caelum, one_only)).

ratio(st(i, 68, 4), obj(1),
      [ caelum_contra_terram_dividitur - if(prop(a, terra, one_only), prop(a, caelum, one_only)),
        terra_est_una_tantum - prop(a, terra, one_only) ],
      prop(a, caelum, one_only)).
ratio(st(i, 68, 4), obj(2),
      [ quod_constat_ex_tota_sua_materia_unum - prop(a, consisting_of_the_whole_of_its_matter, one_only),
        caelum_est_huiusmodi - prop(a, caelum, consisting_of_the_whole_of_its_matter) ],
      prop(a, caelum, one_only)).
ratio(st(i, 68, 4), obj(3),
      [ si_plures_caeli_ratio_communis - if(prop(e, caelum, one_only), prop(a, caelum, said_of_many_by_one_common_notion)),
        hanc_non_est_assignare - prop(e, caelum, said_of_many_by_one_common_notion) ],
      prop(a, caelum, one_only)).
ratio(st(i, 68, 4), sed_contra,
      [ laudate_eum_caeli_caelorum - prop(a, caelum, spoken_of_by_scripture_as_heavens_of_heavens),
        quod_dicitur_caeli_caelorum_non_unum - prop(e, spoken_of_by_scripture_as_heavens_of_heavens, one_only) ],
      prop(e, caelum, one_only)).
%   Chrysostom calls the one heaven the whole body above the earth and
%   the water; Basil, because there are many distinctions in that body,
%   posits many heavens, so the diversity is more in word than in fact.
%   In its proper and natural sense, the heaven is a body on high,
%   luminous actually or potentially and incorruptible by nature, and so
%   there are three heavens: the empyrean, the crystalline, and the
%   starry, divided into eight spheres.
ratio(st(i, 68, 4), respondeo,
      [ secundum_hoc_ponuntur_tres_caeli - prop(a, caelum, containing_several_distinct_heavens),
        in_isto_corpore_multae_distinctiones - prop(e, containing_several_distinct_heavens, one_only) ],
      prop(e, caelum, one_only)).
%   Ad 1: the earth stands to the heaven as a centre to a circumference,
%   and about one centre there may be many circumferences.
ratio(st(i, 68, 4), ad(1),
      [ terra_ut_centrum_ad_circumferentiam - prop(a, caelum, standing_to_the_earth_as_circumference_to_centre),
        circa_unum_centrum_multae_circumferentiae - prop(e, standing_to_the_earth_as_circumference_to_centre, made_one_by_the_oneness_of_its_centre) ],
      prop(e, caelum, made_one_by_the_oneness_of_its_centre)).
%   Ad 3: in all the heavens there is found in common sublimity and some
%   luminosity.
ratio(st(i, 68, 4), ad(3),
      [ in_omnibus_caelis_sublimitas_et_luminositas - prop(a, caelum, having_sublimity_and_some_luminosity_in_all_its_kinds),
        ratio_communis_caeli - prop(a, having_sublimity_and_some_luminosity_in_all_its_kinds, said_of_many_by_one_common_notion) ],
      prop(a, caelum, said_of_many_by_one_common_notion)).

solutio(st(i, 68, 4), 1, nego(caelum_contra_terram_dividitur)).
%   Ad 2: the argument holds of the heaven as it means the whole of
%   corporeal creatures; so there is one heaven only.
solutio(st(i, 68, 4), 2, distinguo(caelum_est_huiusmodi, sensus(secundum_quod_importat_universitatem_creaturarum_corporalium), sensus(secundum_quod_dicitur_proprie_et_naturaliter))).
solutio(st(i, 68, 4), 3, nego(hanc_non_est_assignare)).

st_cite(caelum_contra_terram_dividitur, 'caelum enim contra terram dividitur, cum dicitur, in principio creavit Deus caelum et terram', 'for the heaven is contrasted with the earth, in the words, In the beginning God created heaven and earth').
st_cite(terra_est_una_tantum, 'sed terra est una tantum', 'but there is only one earth').
st_cite(quod_constat_ex_tota_sua_materia_unum, 'omne quod constat ex tota sua materia est unum tantum', 'that which consists of the entire sum of its own matter, must be one').
st_cite(caelum_est_huiusmodi, 'sed caelum est huiusmodi, ut probat philosophus in I de caelo', 'and such is the heaven, as the Philosopher proves (De Coel. i)').
st_cite(si_plures_caeli_ratio_communis, 'quidquid dicitur de pluribus univoce, dicitur de eis secundum unam rationem communem. Sed si sunt plures caeli, caelum dicitur univoce de pluribus, quia si aequivoce, non proprie dicerentur plures caeli', 'whatever is predicated of many things univocally is predicated of them according to some common notion; but if there are more heavens than one, they are so called univocally, for if equivocally only, they could not properly be called many').
st_cite(hanc_non_est_assignare, 'hanc autem non est assignare', 'but this common notion cannot be assigned').
st_cite(laudate_eum_caeli_caelorum, 'dicitur in Psalmo CXLVIII, laudate eum, caeli caelorum', 'it is said (Ps. 148:4): Praise Him, ye heavens of heavens').
st_cite(quod_dicitur_caeli_caelorum_non_unum, '(implicitum:) ubi sunt caeli caelorum, non est unum caelum tantum', '(implicitum:) where there are heavens of heavens, there is not one heaven only').
st_cite(secundum_hoc_ponuntur_tres_caeli, 'quandoque enim dicitur proprie et naturaliter. Et sic dicitur caelum corpus aliquod sublime, et luminosum actu vel potentia, et incorruptibile per naturam. Et secundum hoc, ponuntur tres caeli', 'sometimes it uses the word in its proper and natural meaning, when it denotes that body on high which is luminous actually or potentially, and incorruptible by nature; in this body there are three heavens').
st_cite(in_isto_corpore_multae_distinctiones, 'sed quia in isto corpore sunt multae distinctiones, propter hoc Basilius posuit plures caelos', 'but since in this body there are many distinct parts, Basil said that there are more heavens than one').
st_cite(terra_ut_centrum_ad_circumferentiam, 'terra se habet ad caelum, ut centrum ad circumferentiam', 'the earth stands in relation to the heaven as the centre of a circle to its circumference').
st_cite(circa_unum_centrum_multae_circumferentiae, 'circa unum autem centrum possunt esse multae circumferentiae. Unde una terra existente, multi caeli ponuntur', 'but as one center may have many circumferences, so, though there is but one earth, there may be many heavens').
st_cite(in_omnibus_caelis_sublimitas_et_luminositas, 'in omnibus caelis invenitur communiter sublimitas et aliqua luminositas, ut ex dictis patet', 'all the heavens have in common sublimity and some degree of luminosity, as appears from what has been said').
st_cite(ratio_communis_caeli, 'secundo dicitur caelum per participationem alicuius proprietatis caelestis corporis, scilicet sublimitatis et luminositatis actu vel potentia', 'in the second place, the name heaven is applied to a body that participates in any property of the heavenly body, as sublimity and luminosity, actual or potential').
