/*  summa/prima_pars/q071.pl -- I q.71, De opere quintae diei: the
    arguments of its one article.

    The work of adornment answers to the work of distinction in order:
    as the middle day of distinction, the second, was given to the
    middle body, water, so the middle day of adornment, the fifth, is
    given to the adornment of the middle body, by the production of
    birds and fishes; and Moses names the waters and the firmament to
    show that the fifth day answers to the second.  The others say the
    fishes and birds were produced on the fifth day in act; Augustine,
    that the nature of the waters produced them then in potency.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum convenienter describatur opus quintae diei.

conclusio(st(i, 71, 1), prop(a, productio_piscium_et_avium, fittingly_placed_on_the_fifth_day)).
conclusio(st(i, 71, 1), prop(a, productio_piscium_et_avium, fittingly_described)).

ratio(st(i, 71, 1), obj(1),
      [ illud_aquae_producunt_ad_cuius_productionem_sufficit_virtus_aquae - prop(a, fittingly_said_to_be_brought_forth_by_the_waters, a_production_for_which_the_power_of_water_suffices),
        virtus_aquae_non_sufficit_ad_productionem_omnium_piscium - prop(e, productio_piscium_et_avium, a_production_for_which_the_power_of_water_suffices) ],
      prop(e, productio_piscium_et_avium, fittingly_said_to_be_brought_forth_by_the_waters)).
ratio(st(i, 71, 1), obj(2),
      [ in_eorum_compositione_terra_dominatur - prop(a, productio_piscium_et_avium, a_production_of_bodies_in_which_earth_predominates),
        non_ergo_ex_aqua_produci - prop(e, a_production_of_bodies_in_which_earth_predominates, fittingly_said_to_be_brought_forth_by_the_waters) ],
      prop(e, productio_piscium_et_avium, fittingly_said_to_be_brought_forth_by_the_waters)).
ratio(st(i, 71, 1), obj(3),
      [ aves_habent_motum_in_aere - prop(a, productio_avium, a_production_of_things_moving_in_the_air),
        aves_non_ex_aquis_sed_ex_aere - prop(e, a_production_of_things_moving_in_the_air, fittingly_said_to_be_brought_forth_by_the_waters) ],
      prop(e, productio_avium, fittingly_said_to_be_brought_forth_by_the_waters)).
ratio(st(i, 71, 1), obj(4),
      [ non_omnes_pisces_reptant_in_aquis - prop(a, productio_piscium, a_production_including_animals_that_walk_on_land),
        non_sufficienter_designatur_per_reptile - prop(e, a_production_including_animals_that_walk_on_land, sufficiently_described_in_scripture) ],
      prop(e, productio_piscium, sufficiently_described_in_scripture)).
ratio(st(i, 71, 1), obj(5),
      [ animalia_terrestria_sunt_perfectiora - prop(a, productio_piscium_et_avium, a_production_of_animals_less_perfect_than_land_animals),
        perfectiora_praecedunt_in_ordine_naturae - prop(a, a_production_of_animals_less_perfect_than_land_animals, owed_a_place_after_the_production_of_land_animals),
        non_ergo_quinta_die_ante_animalia_terrestria - if(prop(a, productio_piscium_et_avium, owed_a_place_after_the_production_of_land_animals), prop(e, productio_piscium_et_avium, fittingly_placed_on_the_fifth_day)) ],
      prop(e, productio_piscium_et_avium, fittingly_placed_on_the_fifth_day)).
ratio(st(i, 71, 1), sed_contra,
      [ in_contrarium_sufficit_auctoritas_scripturae_de_piscibus - prop(a, productio_piscium_et_avium, fittingly_described) ],
      prop(a, productio_piscium_et_avium, fittingly_described)).
%   As the middle day of distinction, the second, was given to the
%   distinction of the middle body, water, so the middle day of
%   adornment, the fifth, is given to the adornment of the middle body.
ratio(st(i, 71, 1), respondeo(1),
      [ quinta_deputatur_ad_ornatum_medii_corporis - prop(a, productio_piscium_et_avium, the_adornment_of_the_intermediate_body),
        opus_ornatus_respondet_ordini_distinctionis - prop(a, the_adornment_of_the_intermediate_body, fittingly_placed_on_the_fifth_day) ],
      prop(a, productio_piscium_et_avium, fittingly_placed_on_the_fifth_day)).
%   As Moses names the lights and the light on the fourth day, to show
%   that it answers to the first, so on the fifth he names the waters
%   and the firmament, to show that it answers to the second.
ratio(st(i, 71, 1), respondeo(2),
      [ facit_mentionem_de_aquis_et_de_firmamento - prop(a, productio_piscium_et_avium, described_with_mention_of_the_waters_and_the_firmament),
        ut_designet_quod_quinta_dies_respondet_secundae - prop(a, described_with_mention_of_the_waters_and_the_firmament, fittingly_described) ],
      prop(a, productio_piscium_et_avium, fittingly_described)).
%   Ad 1: against Avicenna, what is naturally generated from seed cannot
%   be naturally generated without it.  At the first institution the
%   active principle was the Word of God, producing the animals from
%   elemental matter, in act (the others) or virtually (Augustine); not
%   that water or earth has in itself the power to produce all animals,
%   but that animals can be produced from elemental matter by the power
%   of seed or of the stars is from the power first given to the
%   elements.
ratio(st(i, 71, 1), ad(1),
      [ principium_activum_fuit_verbum_dei - prop(a, productio_piscium_et_avium, a_production_from_elemental_matter_by_the_word_of_god),
        ex_virtute_primitus_elementis_data - prop(a, a_production_from_elemental_matter_by_the_word_of_god, fittingly_said_to_be_brought_forth_by_the_waters),
        non_quod_aqua_habeat_virtutem_producendi_omnia_animalia - prop(e, productio_piscium_et_avium, a_production_for_which_the_power_of_water_suffices) ],
      prop(a, productio_piscium_et_avium, fittingly_said_to_be_brought_forth_by_the_waters)).
%   Ad 3: the air, being imperceptible, is not numbered by itself, but
%   its lower part, thickened by the exhalations of water, with the
%   water; and the birds move in the lower part of the air.
ratio(st(i, 71, 1), ad(3),
      [ aves_motum_habent_in_inferiori_parte_aeris - prop(a, productio_avium, a_production_of_things_moving_in_the_lower_air),
        aer_inferior_connumeratur_cum_aqua - prop(a, a_production_of_things_moving_in_the_lower_air, fittingly_said_to_be_brought_forth_by_the_waters),
        pars_inferior_aeris_est_aer - prop(a, a_production_of_things_moving_in_the_lower_air, a_production_of_things_moving_in_the_air) ],
      prop(a, productio_avium, fittingly_said_to_be_brought_forth_by_the_waters)).
%   Ad 4: nature passes from one extreme to the other through means, so
%   there are animals between land and water animals, reckoned with
%   those with which they have more in common; and to include all that
%   have something special among the fishes, Scripture adds, "God
%   created great whales".
ratio(st(i, 71, 1), ad(4),
      [ media_computantur_cum_illis_cum_quibus_magis_communicant - prop(a, productio_piscium, a_production_including_animals_that_walk_on_land),
        subiungit_creavit_deus_cete_grandia - prop(a, productio_piscium, described_also_by_the_words_god_created_great_whales),
        ut_includantur_omnia_huiusmodi - prop(a, described_also_by_the_words_god_created_great_whales, sufficiently_described_in_scripture) ],
      prop(a, productio_piscium, sufficiently_described_in_scripture)).

solutio(st(i, 71, 1), 1, nego(illud_aquae_producunt_ad_cuius_productionem_sufficit_virtus_aquae)).
%   Ad 2: considered in themselves, the earthly element must
%   predominate in their bodies, for the least active element must
%   abound for the mixture to be tempered; but considered as made to
%   move with such movements, they have an affinity with the bodies in
%   which they move, and so their generation is described.
solutio(st(i, 71, 1), 2, distinguo(in_eorum_compositione_terra_dominatur, sensus(si_corpora_considerentur_secundum_se), sensus(si_considerentur_secundum_quod_sunt_nata_moveri_talibus_motibus))).
solutio(st(i, 71, 1), 3, nego(aves_non_ex_aquis_sed_ex_aere)).
solutio(st(i, 71, 1), 4, nego(non_sufficienter_designatur_per_reptile)).
%   Ad 5: the production of these animals is ordered by the order of the
%   bodies they adorn rather than by their own dignity; and in the way of
%   generation the more perfect is reached from the less perfect.
solutio(st(i, 71, 1), 5, distinguo(perfectiora_praecedunt_in_ordine_naturae, sensus(secundum_propriam_dignitatem), sensus(secundum_ordinem_corporum_quae_eis_ornantur))).

st_cite(illud_aquae_producunt_ad_cuius_productionem_sufficit_virtus_aquae, 'illud enim aquae producunt, ad cuius productionem sufficit virtus aquae', 'for the waters produce that which the power of water suffices to produce').
st_cite(virtus_aquae_non_sufficit_ad_productionem_omnium_piscium, 'sed virtus aquae non sufficit ad productionem omnium piscium et avium, cum videamus plura eorum generari ex semine', 'but the power of water does not suffice for the production of every kind of fishes and birds since we find that many of them are generated from seed').
st_cite(in_eorum_compositione_terra_dominatur, 'pisces et aves non tantum producuntur ex aqua, sed in eorum compositione videtur magis terra dominari quam aqua, quia corpora eorum naturaliter moventur ad terram; unde et in terra quiescunt', 'fishes and birds are not produced from water only, but earth seems to predominate over water in their composition, as is shown by the fact that their bodies tend naturally to the earth and rest upon it').
st_cite(non_ergo_ex_aqua_produci, 'non ergo convenienter dicitur pisces et aves ex aqua produci', 'it is not, then, fittingly that fishes and birds are produced from water').
st_cite(aves_habent_motum_in_aere, 'sicut pisces habent motum in aquis, ita et aves in aere', 'fishes move in the waters, and birds in the air').
st_cite(aves_non_ex_aquis_sed_ex_aere, 'si ergo pisces ex aquis producuntur, aves non deberent produci ex aquis, sed ex aere', 'if, then, fishes are produced from the waters, birds ought to be produced from the air, and not from the waters').
st_cite(non_omnes_pisces_reptant_in_aquis, 'non omnes pisces reptant in aquis, cum quidem habeant pedes, quibus gradiuntur in terra, sicut vituli marini', 'not all fishes creep through the waters, for some, as seals, have feet and walk on land').
st_cite(non_sufficienter_designatur_per_reptile, '(implicitum:) productio eorum quae pedibus gradiuntur in terra non sufficienter designatur in hoc quod dicitur, producant aquae reptile animae viventis', '(implicitum:) the production of those that walk on land is not sufficiently described by the words, Let the waters bring forth the creeping creature having life').
st_cite(animalia_terrestria_sunt_perfectiora, 'animalia terrestria sunt perfectiora avibus et piscibus. Quod patet ex hoc quod habent membra magis distincta, et perfectiorem generationem, generant enim animalia, sed pisces et aves generant ova', 'land animals are more perfect than birds and fishes which appears from the fact that they have more distinct limbs, and generation of a higher order. For they bring forth living beings, whereas birds and fishes bring forth eggs').
st_cite(perfectiora_praecedunt_in_ordine_naturae, 'perfectiora autem praecedunt in ordine naturae', 'but the more perfect has precedence in the order of nature').
st_cite(non_ergo_quinta_die_ante_animalia_terrestria, 'non ergo quinta die debuerunt fieri pisces et aves, ante animalia terrestria', 'therefore fishes and birds ought not to have been produced on the fifth day, before land animals').
st_cite(in_contrarium_sufficit_auctoritas_scripturae_de_piscibus, 'in contrarium sufficit auctoritas Scripturae', 'suffices the authority of Scripture').
st_cite(quinta_deputatur_ad_ornatum_medii_corporis, 'ita inter tres dies deputatos ad opus ornatus, media, idest quinta, deputatur ad ornatum medii corporis, per productionem avium et piscium', 'so in the three days of the work of adornment, the middle day, which is the fifth, is assigned to the adornment of the intermediate body, by the production of birds and fishes').
st_cite(opus_ornatus_respondet_ordini_distinctionis, 'opus ornatus per ordinem respondet ordini distinctionis. Unde sicut inter tres dies distinctioni deputatos, media, quae est secunda, deputatur distinctioni medii corporis, scilicet aquae', 'the order of the work of adornment corresponds to the order of the work of distinction. Hence, as among the three days assigned to the work of distinction, the middle, or second, day is devoted to the work of distinction of water, which is the intermediate body').
st_cite(facit_mentionem_de_aquis_et_de_firmamento, 'ita in hac quinta die facit mentionem de aquis et de firmamento caeli', 'so on this fifth day he mentions the waters and the firmament of heaven').
st_cite(ut_designet_quod_quinta_dies_respondet_secundae, 'sicut Moyses in quarta die nominat luminaria et lucem, ut designet quod quarta dies respondet primae ... ita ... ut designet quod quinta dies respondet secundae', 'as, then, Moses makes mention of the lights and the light on the fourth day, to show that the fourth day corresponds to the first ... so ... to show that the fifth day corresponds to the second').
st_cite(principium_activum_fuit_verbum_dei, 'in prima autem rerum institutione, fuit principium activum verbum Dei, quod ex materia elementari produxit animalia vel in actu, secundum alios sanctos; vel virtute, secundum Augustinum', 'but at the first beginning of the world the active principle was the Word of God, which produced animals from material elements, either in act, as some holy writers say, or virtually, as Augustine teaches').
st_cite(ex_virtute_primitus_elementis_data, 'sed quia hoc ipsum quod ex materia elementari, virtute seminis vel stellarum, possunt animalia produci, est ex virtute primitus elementis data', 'but in the power originally given to the elements of producing them from elemental matter by the power of seed or the influence of the stars').
st_cite(non_quod_aqua_habeat_virtutem_producendi_omnia_animalia, 'non quod aqua aut terra habeat in se virtutem producendi omnia animalia, ut Avicenna posuit', 'not as though the power possessed by water or earth of producing all animals resides in the earth and the water themselves, as Avicenna held').
st_cite(aves_motum_habent_in_inferiori_parte_aeris, 'aves autem motum habent in inferiori parte aeris, et ideo sub firmamento caeli volare dicuntur', 'but birds move in the lower part of the air, and so are said to fly beneath the firmament').
st_cite(aer_inferior_connumeratur_cum_aqua, 'aer, quia insensibilis est, non per seipsum connumeratur, sed cum aliis, partim quidem cum aqua, quantum ad inferiorem partem, quae exhalationibus aquae ingrossatur ... Et ideo productio avium aquae adscribitur', 'the air, as not being so apparent to the senses, is not enumerated by itself, but with other things: partly with the water, because the lower region of the air is thickened by watery exhalations ... Hence the production of birds is ascribed to the water').
st_cite(pars_inferior_aeris_est_aer, '(implicitum:) quod motum habet in inferiori parte aeris, motum habet in aere', '(implicitum:) what moves in the lower part of the air moves in the air').
st_cite(media_computantur_cum_illis_cum_quibus_magis_communicant, 'natura de uno extremo ad aliud transit per media. Et ideo inter terrestria et aquatica animalia sunt quaedam media, quae communicant cum utrisque; et computantur cum illis cum quibus magis communicant', 'nature passes from one extreme to another through the medium; and therefore there are creatures of intermediate type between the animals of the air and those of the water, having something in common with both; and they are reckoned as belonging to that class to which they are most allied').
st_cite(subiungit_creavit_deus_cete_grandia, 'subiungit, postquam dixerat, producant aquae reptile animae viventis, creavit Deus cete grandia, et cetera', 'the words, Let the waters bring forth the creeping creature having life, are followed by these: God created great whales, etc.').
st_cite(ut_includantur_omnia_huiusmodi, 'tamen, ut includantur omnia huiusmodi quae habent aliquid speciale inter pisces', 'but in order to include among fishes all such intermediate forms as have special characters like to theirs').
