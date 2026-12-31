/*  summa/prima_pars/q069.pl -- I q.69, De opere tertiae diei: the
    arguments of the two articles.

    The gathering of the waters is fittingly said to be the work of the
    third day: for Augustine, whose days are an order of nature only, it
    is the impression of the forms of the elements on formless matter,
    third after the spiritual forms and those of the heavenly bodies;
    for the other holy writers, it is the formation of the lowest body,
    the earth, by its uncovering (a.1).  The production of plants is
    fittingly placed on the third day, for it removes the second
    formlessness of the earth, its want of the comeliness the plants
    give it; whether produced in act (the others) or in their causes
    (Augustine) (a.2).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum convenienter dicatur congregatio aquarum facta tertia die.

conclusio(st(i, 69, 1), prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).

ratio(st(i, 69, 1), obj(1),
      [ ergo_debuit_exprimi_verbo_factionis - if(prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day), prop(a, congregatio_aquarum, expressed_by_the_word_of_making)),
        non_solum_verbo_congregationis - prop(e, congregatio_aquarum, expressed_by_the_word_of_making) ],
      prop(e, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).
ratio(st(i, 69, 1), obj(2),
      [ si_congregatae_erat_locus - if(prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day), prop(a, congregatio_aquarum, having_a_place_on_the_earth_to_gather_into)),
        non_erat_locus_super_terram - prop(e, congregatio_aquarum, having_a_place_on_the_earth_to_gather_into) ],
      prop(e, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).
ratio(st(i, 69, 1), obj(3),
      [ quae_non_sunt_continuata_non_habent_unum_locum - prop(a, gathered_into_one_place, continuous_with_one_another),
        non_omnes_aquae_continuae - prop(e, omnes_aquae, continuous_with_one_another) ],
      prop(e, omnes_aquae, gathered_into_one_place)).
ratio(st(i, 69, 1), obj(4),
      [ motus_naturalis_non_indiget_divino_praecepto - prop(a, a_local_movement_natural_to_the_waters, needing_no_divine_command),
        aquae_naturaliter_ad_mare_currentes - prop(a, congregatio_aquarum, a_local_movement_natural_to_the_waters) ],
      prop(a, congregatio_aquarum, needing_no_divine_command)).
ratio(st(i, 69, 1), obj(5),
      [ terra_nominatur_in_principio - prop(a, terra, named_at_the_beginning_of_creation),
        inconvenienter_tertia_die_nomen_impositum - if(prop(a, terra, named_at_the_beginning_of_creation), prop(e, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)) ],
      prop(e, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).
ratio(st(i, 69, 1), sed_contra,
      [ sufficit_auctoritas_scripturae - prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day) ],
      prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).
%   For Augustine the order is of nature only: first the formation of
%   the spiritual nature (light), then of the higher bodies (the
%   firmament), and third the impression of the forms of the elements on
%   formless matter, the substantial form of water, by which it has such
%   movement, and of earth, by which it so appears.
ratio(st(i, 69, 1), respondeo(1),
      [ impressio_formarum_elementarium - prop(a, congregatio_aquarum, the_impression_of_the_forms_of_water_and_earth_on_formless_matter),
        tertio_loco_ponitur - prop(a, the_impression_of_the_forms_of_water_and_earth_on_formless_matter, fittingly_said_to_be_made_on_the_third_day) ],
      prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).
%   For the others, with an order of duration and formlessness as the
%   want of due distinction and beauty: the highest body was formed on
%   the first day, the middle one, water, on the second, and on the
%   third the lowest, the earth, by its uncovering, with the distinction
%   of land and sea.
ratio(st(i, 69, 1), respondeo(2),
      [ formatum_est_ultimum_corpus - prop(a, congregatio_aquarum, the_formation_of_the_lowest_body_by_its_uncovering),
        tertio_die_formatum_est_ultimum_corpus - prop(a, the_formation_of_the_lowest_body_by_its_uncovering, fittingly_said_to_be_made_on_the_third_day) ],
      prop(a, congregatio_aquarum, fittingly_said_to_be_made_on_the_third_day)).
%   Ad 1: for Augustine, the word of making is not used, to show that
%   the lower forms are imperfect and mobile; for the others, the work
%   of the third day was perfected by local movement only.
ratio(st(i, 69, 1), ad(1),
      [ opus_perfectum_secundum_solum_motum_localem - prop(a, congregatio_aquarum, a_work_perfected_by_local_movement_only),
        non_oportuit_uti_verbo_factionis - prop(e, a_work_perfected_by_local_movement_only, expressed_by_the_word_of_making) ],
      prop(e, congregatio_aquarum, expressed_by_the_word_of_making)).
%   Ad 2: for Augustine the waters were produced in the gathering, not
%   first spread over the earth; for the others, most probably the
%   waters were raised higher where they were gathered, as the sea is
%   found higher than the land.
ratio(st(i, 69, 1), ad(2),
      [ aquae_in_maiorem_altitudinem_elevatae - prop(a, congregatio_aquarum, having_a_place_on_the_earth_to_gather_into) ],
      prop(a, congregatio_aquarum, having_a_place_on_the_earth_to_gather_into)).
%   Ad 3: all waters have one term, the sea, into which they flow by
%   channels manifest or hidden; or "one place" is said in comparison
%   with the dry land, apart from it.
ratio(st(i, 69, 1), ad(3),
      [ omnes_aquae_unum_terminum_habent - prop(a, omnes_aquae, gathered_into_one_place) ],
      prop(a, omnes_aquae, gathered_into_one_place)).
%   Ad 4: the command of God gives bodies their natural movement, so
%   that by their natural movements they are said to fulfil His word;
%   or else it would be natural for water to be all about the earth, and
%   that some part was uncovered, for the plants and animals, Scripture
%   attributes to God's power.
ratio(st(i, 69, 1), ad(4),
      [ iussio_dei_naturalem_motum_praebet - prop(e, a_local_movement_natural_to_the_waters, needing_no_divine_command) ],
      prop(e, a_local_movement_natural_to_the_waters, needing_no_divine_command)).

solutio(st(i, 69, 1), 1, nego(ergo_debuit_exprimi_verbo_factionis)).
%   Ad 2: on the others' reading the earth was covered, but the waters
%   were heaped higher where they were gathered; what is denied is that
%   there was no place for them.
solutio(st(i, 69, 1), 2, nego(non_erat_locus_super_terram)).
solutio(st(i, 69, 1), 3, distinguo(quae_non_sunt_continuata_non_habent_unum_locum, sensus(si_unus_locus_accipiatur_simpliciter), sensus(si_unus_locus_sit_unus_terminus_vel_seorsum_a_terra))).
%   Ad 4: St Thomas grants that the waters flow naturally to the sea,
%   and denies that a natural movement needs no command of God.
solutio(st(i, 69, 1), 4, nego(motus_naturalis_non_indiget_divino_praecepto)).
%   Ad 5: for Augustine the earth first named is prime matter, now the
%   element; for Basil, first by its nature, now by its chief property,
%   dryness; for Rabbi Moses, "vocavit" marks an equivocal name: the dry
%   land, as distinguished from the sea.
solutio(st(i, 69, 1), 5, distinguo(terra_nominatur_in_principio, sensus(pro_materia_prima_vel_secundum_suam_naturam), sensus(pro_arida_prout_distinguitur_contra_mare))).

st_cite(ergo_debuit_exprimi_verbo_factionis, 'ea enim quae facta sunt prima et secunda die, verbo factionis exprimuntur ... sed tertia dies condividitur duabus primis. Ergo opus tertiae diei debuit exprimi verbo factionis', 'for what was made on the first and second days is expressly said to have been made ... but the third day is contradistinguished from the first and the second days; therefore the work of the third day should have been described as a making').
st_cite(non_solum_verbo_congregationis, '(implicitum:) opus tertiae diei non exprimitur verbo factionis, sed verbo congregationis', '(implicitum:) the work of the third day is described not as a making but as a gathering together').
st_cite(si_congregatae_erat_locus, '(implicitum:) si aquae tertia die congregatae sunt, erat aliquis locus super terram, in quo congregari possent', '(implicitum:) if the waters were gathered together on the third day, there was some place on the earth to which they could be gathered').
st_cite(non_erat_locus_super_terram, 'terra prius undique erat aquis cooperta, propter hoc enim invisibilis dicebatur. Non erat ergo aliquis locus super terram, in quo aquae congregari possent', 'the earth hitherto had been completely covered by the waters, wherefore it was described as invisible; there was then no place on the earth to which the waters could be gathered together').
st_cite(quae_non_sunt_continuata_non_habent_unum_locum, 'quae non sunt continuata ad invicem, non habent unum locum', 'things which are not in continuous contact cannot occupy one place').
st_cite(non_omnes_aquae_continuae, 'sed non omnes aquae habent ad invicem continuitatem', 'but not all the waters are in continuous contact').
st_cite(motus_naturalis_non_indiget_divino_praecepto, '(implicitum:) motus aquis naturalis non indiget divino praecepto; unde non ergo fuit necessarium ad hoc divinum praeceptum adhiberi', '(implicitum:) a movement natural to the waters needs no Divine command; whence, a Divine precept of this kind was unnecessary').
st_cite(aquae_naturaliter_ad_mare_currentes, 'congregatio ad motum localem pertinet. Sed aquae naturaliter videntur fluentes, et ad mare currentes', 'a gathering together is a mode of local movement; but the waters flow naturally, and take their course towards the sea').
st_cite(terra_nominatur_in_principio, 'terra etiam in principio suae creationis nominatur, cum dicitur, in principio creavit Deus caelum et terram', 'the earth is given its name at its first creation by the words, In the beginning God created heaven and earth').
st_cite(inconvenienter_tertia_die_nomen_impositum, 'inconvenienter ergo dicitur tertia die nomen terrae impositum', 'therefore the imposition of its name on the third day seems to be recorded without necessity').
st_cite(sufficit_auctoritas_scripturae, 'sed in contrarium sufficit auctoritas Scripturae', 'the authority of Scripture suffices').
st_cite(impressio_formarum_elementarium, 'tertio vero loco ponitur impressio formarum elementarium in materiam informem, non tempore, sed origine praecedentem. Unde per hoc quod dicitur, congregentur aquae, et appareat arida, intelligitur quod materiae corporali impressa est forma substantialis aquae, per quam competit sibi talis motus; et forma substantialis terrae, per quam competit sibi sic videri', 'but in the third place the impression of elemental forms on formless matter is recorded, also with a priority of origin only; therefore the words, Let the waters be gathered together, and the dry land appear, mean that corporeal matter was impressed with the substantial form of water, so as to have such movement, and with the substantial form of earth, so as to have such an appearance').
st_cite(tertio_loco_ponitur, 'secundum quem ordinem necesse fuit ut primo poneretur formatio supremae naturae, scilicet spiritualis ... sicut autem spiritualis natura praeeminet corporali, ita superiora corpora praeeminent inferioribus', 'agreeably, then, to this order, the formation of the highest or spiritual nature is recorded in the first place ... for as the spiritual nature is higher than the corporeal, so the higher bodies are nobler than the lower').
st_cite(formatum_est_ultimum_corpus, 'tertio vero die formatum est ultimum corpus, scilicet terra, per hoc quod discooperta est aquis; et facta est distinctio in infimo, quae dicitur terrae et maris', 'on the third day the earth, the lowest body, received its form by the withdrawal of the waters, and there resulted the distinction in the lowest body, namely, of land and sea').
st_cite(tertio_die_formatum_est_ultimum_corpus, 'sic igitur formatio supremi corporis facta est prima die ... secundo vero die formatum est medium corpus, scilicet aqua ... unde satis congrue, sicut informitatem terrae expresserat dicens quod terra erat invisibilis vel inanis, ita eius formationem exprimit per hoc quod dicit, et appareat arida', 'thus, then, the formation of the highest body took place on the first day ... on the second day the intermediate body, water, was formed ... hence Scripture clearly expresses the manner in which it received its form by the equally suitable words, Let the dry land appear').
st_cite(opus_perfectum_secundum_solum_motum_localem, 'secundum vero alios, dicendum est quod opus tertiae diei est perfectum secundum solum motum localem', 'others, again, hold that the work of the third day was perfected on that day only as regards movement from place to place').
st_cite(non_oportuit_uti_verbo_factionis, 'et ideo non oportuit quod Scriptura uteretur verbo factionis', 'and that for this reason Scripture had no reason to speak of it as made').
st_cite(aquae_in_maiorem_altitudinem_elevatae, 'uno modo, ut aquae in maiorem altitudinem sint elevatae in loco ubi sunt congregatae. Nam mare esse altius terra experimento compertum est in mari rubro, ut Basilius dicit ... inter quas prima videtur probabilior', 'the first supposes that the waters are heaped up to a greater height at the place where they were gathered together, for it has been proved in regard to the Red Sea, that the sea is higher than the land, as Basil remarks ... of the above the first seems the most probable').
st_cite(omnes_aquae_unum_terminum_habent, 'omnes aquae unum terminum habent, scilicet mare, in quod confluunt vel manifestis vel occultis meatibus. Et propter hoc dicuntur aquae congregari in unum locum', 'all the waters have the sea as their goal, into which they flow by channels hidden or apparent, and this may be the reason why they are said to be gathered together into one place').
st_cite(iussio_dei_naturalem_motum_praebet, 'iussio Dei naturalem motum corporibus praebet. Unde dicitur quod suis naturalibus motibus faciunt verbum eius', 'the Divine command gives bodies their natural movement and by these natural movements they are said to fulfill His word').

%   ================================================================
%   a.2  Utrum plantarum productio convenienter tertia die legatur.

%   Whether the plants were produced in act in their species (the other
%   commentators, by the surface of the letter) or in their causes, the
%   earth receiving the power to produce them (Augustine).
conclusio(st(i, 69, 2), prop(a, productio_plantarum, fittingly_placed_on_the_third_day)).

ratio(st(i, 69, 2), obj(1),
      [ plantae_habent_vitam_sicut_animalia - prop(a, productio_plantarum, the_production_of_living_things),
        productio_animalium_pertinet_ad_ornatum - prop(e, the_production_of_living_things, fittingly_placed_on_the_third_day) ],
      prop(e, productio_plantarum, fittingly_placed_on_the_third_day)).
ratio(st(i, 69, 2), obj(2),
      [ productio_quarundam_plantarum_ad_maledictionem - prop(a, productio_spinarum_et_tribulorum, belonging_to_the_curse_of_the_earth),
        quod_pertinet_ad_maledictionem_non_cum_formatione - prop(e, belonging_to_the_curse_of_the_earth, fittingly_placed_on_the_third_day),
        ergo_productio_plantarum_universaliter_non - if(prop(e, productio_spinarum_et_tribulorum, fittingly_placed_on_the_third_day), prop(e, productio_plantarum, fittingly_placed_on_the_third_day)) ],
      prop(e, productio_plantarum, fittingly_placed_on_the_third_day)).
ratio(st(i, 69, 2), obj(3),
      [ sicut_plantae_ita_lapides_et_metalla - if(prop(a, productio_plantarum, fittingly_placed_on_the_third_day), prop(a, productio_mineralium, mentioned_in_the_formation_of_the_earth)),
        non_fit_mentio_de_lapidibus - prop(e, productio_mineralium, mentioned_in_the_formation_of_the_earth) ],
      prop(e, productio_plantarum, fittingly_placed_on_the_third_day)).
ratio(st(i, 69, 2), sed_contra,
      [ protulit_terra_herbam_virentem - prop(a, productio_plantarum, said_by_scripture_to_be_on_the_third_day),
        quod_scriptura_dicit_tertia_die - prop(a, said_by_scripture_to_be_on_the_third_day, fittingly_placed_on_the_third_day) ],
      prop(a, productio_plantarum, fittingly_placed_on_the_third_day)).
%   On the third day the formlessness of the earth is removed, which was
%   twofold: covered by the waters, and without the comeliness the plants
%   give it, clothing it as it were; the first is removed by the
%   gathering of the waters, the second by the green herb.
ratio(st(i, 69, 2), respondeo,
      [ alia_informitas_incomposita_sive_vacua - prop(a, productio_plantarum, the_removal_of_the_earths_want_of_comeliness),
        in_tertia_die_informitas_terrae_removetur - prop(a, the_removal_of_the_earths_want_of_comeliness, fittingly_placed_on_the_third_day) ],
      prop(a, productio_plantarum, fittingly_placed_on_the_third_day)).
%   Ad 3: Moses put forward only what is manifest; minerals have a
%   hidden generation in the bowels of the earth, and no manifest
%   distinction from it, but seem kinds of earth.
ratio(st(i, 69, 2), ad(3),
      [ mineralia_generationem_occultam_habent - prop(a, productio_mineralium, hidden_and_not_manifestly_distinct_from_the_earth),
        moyses_ea_tantum_proposuit_quae_in_manifesto - prop(e, hidden_and_not_manifestly_distinct_from_the_earth, mentioned_in_the_formation_of_the_earth) ],
      prop(e, productio_mineralium, mentioned_in_the_formation_of_the_earth)).

%   Ad 1: life in plants is hidden, for they lack local movement and
%   sense, by which the animate is chiefly distinguished from the
%   inanimate; fixed immovably in the earth, their production is placed
%   as a formation of the earth.
solutio(st(i, 69, 2), 1, distinguo(productio_animalium_pertinet_ad_ornatum, sensus(de_vita_manifesta_per_motum_et_sensum), sensus(de_vita_occulta_plantarum))).
%   Ad 2: even before the curse thorns and thistles were produced,
%   virtually or actually, but not for man's punishment: "germinabit
%   tibi".
solutio(st(i, 69, 2), 2, distinguo(productio_quarundam_plantarum_ad_maledictionem, sensus(ut_homini_in_poenam_germinantium), sensus(secundum_se_productarum))).
solutio(st(i, 69, 2), 3, nego(sicut_plantae_ita_lapides_et_metalla)).

st_cite(plantae_habent_vitam_sicut_animalia, 'plantae enim habent vitam sicut et animalia', 'for plants have life, as animals have').
st_cite(productio_animalium_pertinet_ad_ornatum, 'sed productio animalium non ponitur inter opera distinctionis, sed pertinet ad opus ornatus. Ergo nec productio plantarum commemorari debuit in tertia die, quae pertinet ad opus distinctionis', 'but the production of animals belongs to the work, not of distinction, but of adornment; therefore the production of plants ought not to be recorded as taking place on the third day, which is devoted to the work of distinction').
st_cite(productio_quarundam_plantarum_ad_maledictionem, 'sed productio quarundam plantarum pertinet ad maledictionem terrae; secundum illud Gen. III, maledicta terra in opere tuo, spinas et tribulos germinabit tibi', 'but the words of Gn. 3:17, Cursed is the earth in thy work, thorns and thistles shall it bring forth to thee, show that by the production of certain plants the earth was accursed').
st_cite(quod_pertinet_ad_maledictionem_non_cum_formatione, 'illud quod pertinet ad maledictionem terrae, non debuit commemorari cum formatione terrae', 'a work by which the earth is accursed should have been recorded apart from the work by which it receives its form').
st_cite(ergo_productio_plantarum_universaliter_non, 'ergo productio plantarum universaliter non debuit commemorari in tertia die, quae pertinet ad formationem terrae', 'therefore the production of plants in general should not have been recorded on the third day, which is concerned with the work of formation').
st_cite(sicut_plantae_ita_lapides_et_metalla, 'sicut plantae adhaerent terrae, ita etiam lapides et metalla', 'as plants are firmly fixed to the earth, so are stones and metals').
st_cite(non_fit_mentio_de_lapidibus, 'et tamen non fit mentio de eis in terrae formatione', 'which are, nevertheless, not mentioned in the work of formation').
st_cite(protulit_terra_herbam_virentem, 'dicitur Gen. I, protulit terra herbam virentem; et postea sequitur, factum est vespere et mane dies tertius', 'it is said (Gn. 1:12): The earth brought forth the green herb, after which there follows, The evening and the morning were the third day').
st_cite(quod_scriptura_dicit_tertia_die, '(implicitum:) quod Scriptura tertia die factum dicit, convenienter tertia die ponitur', '(implicitum:) what Scripture says was done on the third day is fittingly placed on the third day').
st_cite(alia_informitas_incomposita_sive_vacua, 'alia, quod erat incomposita sive vacua, idest non habens debitum decorem, qui acquiritur terrae ex plantis eam quodammodo vestientibus ... secunda vero, per hoc quod protulit terra herbam virentem', 'on the other hand, it was shapeless or empty, that is, without that comeliness which it owes to the plants that clothe it, as it were, with a garment ... secondly, when the earth brought forth the green herb').
st_cite(in_tertia_die_informitas_terrae_removetur, 'sicut supra dictum est, in tertia die informitas terrae removetur', 'on the third day, as said, the formless state of the earth comes to an end').
st_cite(mineralia_generationem_occultam_habent, 'corpora autem mineralia habent generationem occultam in visceribus terrae. Et iterum, non habent manifestam distinctionem a terra, sed quaedam terrae species videntur', 'but minerals are generated in hidden ways within the bowels of the earth; moreover they seem hardly specifically distinct from earth, and would seem to be species thereof').
st_cite(moyses_ea_tantum_proposuit_quae_in_manifesto, 'Moyses ea tantum proposuit quae in manifesto apparent, sicut iam dictum est', 'Moses put before the people such things only as were manifest to their senses, as we have said').
