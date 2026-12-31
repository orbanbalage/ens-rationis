/*  summa/prima_pars/q053.pl -- I q.53, De motu locali angelorum: the
    arguments of the three articles.

    A blessed angel can move locally, though equivocally with a body:
    its movement is nothing but diverse contacts of its power with
    diverse places, successively (a.1).  If that movement is continuous
    it passes through the middle; if not, the angel can pass from
    extreme to extreme without the middle, being above place as what
    contains it (a.2).  The angel's movement is in time, continuous or
    not, since there are in it many nows succeeding one another, and it
    is not the term of another continuous movement, as instantaneous
    changes are (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angelus possit moveri localiter.

conclusio(st(i, 53, 1), prop(a, angelus_beatus, able_to_move_locally)).

ratio(st(i, 53, 1), obj(1),
      [ nullum_impartibile_movetur - prop(e, impartible, able_to_move_locally),
        angelus_impartibilis - prop(a, angelus_beatus, impartible) ],
      prop(e, angelus_beatus, able_to_move_locally)).
ratio(st(i, 53, 1), obj(2),
      [ motus_actus_imperfecti - prop(a, able_to_move_locally, imperfect_being),
        angelus_beatus_non_imperfectus - prop(e, angelus_beatus, imperfect_being) ],
      prop(e, angelus_beatus, able_to_move_locally)).
ratio(st(i, 53, 1), obj(3),
      [ motus_propter_indigentiam - prop(a, able_to_move_locally, in_need),
        sanctorum_angelorum_nulla_indigentia - prop(e, angelus_beatus, in_need) ],
      prop(e, angelus_beatus, able_to_move_locally)).
ratio(st(i, 53, 1), sed_contra,
      [ eiusdem_rationis_angelum_et_animam - if(prop(a, anima_beata, able_to_move_locally), prop(a, angelus_beatus, able_to_move_locally)),
        christus_secundum_animam_descendit - prop(a, anima_beata, able_to_move_locally) ],
      prop(a, angelus_beatus, able_to_move_locally)).
%   An angel is in place only by contact of power; so its movement in
%   place is nothing else than diverse contacts of diverse places,
%   successively and not at once.
ratio(st(i, 53, 1), respondeo,
      [ angelus_in_loco_secundum_contactum_virtutis - prop(a, angelus_beatus, applying_its_power_successively_to_diverse_places),
        motus_angeli_diversi_contactus - prop(a, applying_its_power_successively_to_diverse_places, able_to_move_locally) ],
      prop(a, angelus_beatus, able_to_move_locally)).

%   Ad 1: Aristotle's demonstration is of the indivisible in quantity,
%   to which an indivisible place answers, and of continuous movement;
%   the angel's power can be applied to something divisible.
solutio(st(i, 53, 1), 1, distinguo(nullum_impartibile_movetur, sensus(de_indivisibili_secundum_quantitatem_cui_respondet_locus_indivisibilis), sensus(de_angelo_cuius_virtus_applicari_potest_divisibili))).
%   Ad 2: the movement of what is in potency is the act of the
%   imperfect; movement by application of power is of what is in act.
solutio(st(i, 53, 1), 2, distinguo(motus_actus_imperfecti, sensus(de_motu_existentis_in_potentia), sensus(de_motu_secundum_applicationem_virtutis_existentis_in_actu))).
%   Ad 3: the movement of what is in act is not for its own need but
%   for another's; so the angel moves locally for our need.
solutio(st(i, 53, 1), 3, distinguo(motus_propter_indigentiam, sensus(de_motu_existentis_in_potentia), sensus(de_motu_existentis_in_actu_propter_indigentiam_alterius))).

st_cite(nullum_impartibile_movetur, 'ut enim probat philosophus in VI Physic., nullum impartibile movetur, quia dum aliquid est in termino a quo, non movetur; nec etiam dum est in termino ad quem, sed tunc mutatum est', 'for, as the Philosopher proves (Phys. vi), nothing which is devoid of parts is moved; because, while it is in the term wherefrom, it is not moved; nor while it is in the term whereto, for it is then already moved').
st_cite(angelus_impartibilis, 'sed Angelus est impartibilis; ergo Angelus non potest moveri localiter', 'but an angel is without parts; therefore an angel cannot be moved locally').
st_cite(motus_actus_imperfecti, 'motus est actus imperfecti, ut dicitur in III Physic.', 'movement is the act of something imperfect, as is said in Phys. iii').
st_cite(angelus_beatus_non_imperfectus, 'sed Angelus beatus non est imperfectus; ergo Angelus beatus non movetur localiter', 'but a beatified angel is not imperfect; consequently a beatified angel is not moved locally').
st_cite(motus_propter_indigentiam, 'motus non est nisi propter indigentiam', 'movement is simply because of want').
st_cite(sanctorum_angelorum_nulla_indigentia, 'sed sanctorum Angelorum nulla est indigentia; ergo sancti Angeli localiter non moventur', 'but the holy angels are not in want; therefore the holy angels are not moved locally').
st_cite(eiusdem_rationis_angelum_et_animam, 'eiusdem rationis est Angelum beatum moveri, et animam beatam moveri; ... ergo Angelus beatus movetur localiter', 'it is the same thing for a beatified angel to be moved as for a beatified soul to be moved; ... therefore a beatified angel is moved locally').
st_cite(christus_secundum_animam_descendit, 'sed necesse est dicere animam beatam localiter moveri, cum sit articulus fidei quod Christus secundum animam, descendit ad Inferos', 'but it must necessarily be said that a blessed soul is moved locally, because it is an article of faith that Christ\'s soul descended into Hell').
st_cite(angelus_in_loco_secundum_contactum_virtutis, 'quia enim Angelus non est in loco nisi secundum contactum virtutis, ut dictum est, necesse est quod motus Angeli in loco nihil aliud sit quam diversi contactus diversorum locorum successive et non simul', 'for since the angel is not in a place except by virtual contact, as was said above, it follows necessarily that the movement of an angel in a place is nothing else than the various contacts of various places successively, and not at once').
st_cite(motus_angeli_diversi_contactus, 'Angelus beatus potest moveri localiter; sed sicut esse in loco aequivoce convenit corpori et Angelo, ita etiam et moveri secundum locum', 'a blessed angel can be moved locally; but as to be in a place belongs equivocally to a body and to an angel, so likewise does local movement').

%   ================================================================
%   a.2  Utrum Angelus transeat per medium.

conclusio(st(i, 53, 2), prop(a, angel, passing_through_the_middle_when_moving_continuously)).
conclusio(st(i, 53, 2), prop(a, angel, able_to_pass_from_extreme_to_extreme_without_the_middle)).
conclusio(st(i, 53, 2), prop(e, angel, bound_always_to_pass_through_the_middle)).

ratio(st(i, 53, 2), obj(1),
      [ numeret_puncta_infinita - if(prop(a, angel, passing_through_the_middle_when_moving_continuously), prop(a, angel, numbering_infinite_points_by_its_motion)),
        numerare_puncta_infinita_impossibile - prop(e, angel, numbering_infinite_points_by_its_motion) ],
      prop(o, angel, passing_through_the_middle_when_moving_continuously)).
ratio(st(i, 53, 2), obj(2),
      [ multo_magis_angelus - if(prop(a, anima_humana, passing_in_thought_from_extreme_to_extreme_without_the_middle), prop(a, angel, able_to_pass_from_extreme_to_extreme_without_the_middle)),
        possum_cogitare_galliam_et_syriam - prop(a, anima_humana, passing_in_thought_from_extreme_to_extreme_without_the_middle),
        ergo_non_transit_per_medium - if(prop(a, angel, able_to_pass_from_extreme_to_extreme_without_the_middle), prop(e, angel, passing_through_the_middle_when_moving_continuously)) ],
      prop(e, angel, passing_through_the_middle_when_moving_continuously)).
%   The sed contra concludes that the angel must pass through the
%   middle; ad 3 grants this of continuous movement only.
ratio(st(i, 53, 2), sed_contra,
      [ ante_mutatum_esse_praecedit_mutari - prop(a, angel, moved_before_it_has_been_moved),
        movebatur_dum_erat_in_medio - prop(a, moved_before_it_has_been_moved, passing_through_the_middle_when_moving_continuously) ],
      prop(a, angel, passing_through_the_middle_when_moving_continuously)).
conclusio_dicta(st(i, 53, 2), sed_contra, prop(a, angel, bound_always_to_pass_through_the_middle), ad(3)).
%   If the movement is continuous, the angel cannot go from one extreme
%   to the other without passing through the middle, for the middle is
%   that into which what changes continuously comes first.
ratio(st(i, 53, 2), respondeo,
      [ motus_angeli_potest_esse_continuus - prop(a, angel, able_to_move_locally),
        medium_in_quod_prius_venit - prop(a, able_to_move_locally, passing_through_the_middle_when_moving_continuously) ],
      prop(a, angel, passing_through_the_middle_when_moving_continuously)).
%   If it is not continuous, it can pass without the middle: this befits
%   an angel and not a body, for the angel is above place as containing
%   it, and can apply itself to place as it wills.
ratio(st(i, 53, 2), respondeo(2),
      [ substantia_angeli_superior_loco - prop(a, angel, containing_place_rather_than_contained_by_it),
        in_potestate_applicare_se_loco - prop(a, containing_place_rather_than_contained_by_it, able_to_pass_from_extreme_to_extreme_without_the_middle) ],
      prop(a, angel, able_to_pass_from_extreme_to_extreme_without_the_middle)).
ratio(st(i, 53, 2), respondeo(3),
      [ non_pertransit_omnia_media - prop(e, angel, bound_always_to_pass_through_the_middle) ],
      prop(e, angel, bound_always_to_pass_through_the_middle)).
%   Ad 1: the angel's place answers to it by contact of power, so it can
%   be divisible and not always a point; the infinite middle places are
%   consumed by the continuity of the movement.
ratio(st(i, 53, 2), ad(1),
      [ consumuntur_per_continuitatem_motus - prop(a, angel, consuming_the_infinite_middle_places_by_continuity_of_motion) ],
      prop(a, angel, consuming_the_infinite_middle_places_by_continuity_of_motion)).
%   Ad 2: the angel's essence is applied to diverse places; the soul's
%   essence is not applied to the things it thinks, but these are in it.
ratio(st(i, 53, 2), ad(2),
      [ animae_essentia_non_applicatur - prop(e, anima_humana, applying_its_essence_to_the_things_it_thinks) ],
      prop(e, anima_humana, applying_its_essence_to_the_things_it_thinks)).

solutio(st(i, 53, 2), 1, nego(numeret_puncta_infinita)).
solutio(st(i, 53, 2), 2, nego(multo_magis_angelus)).

st_cite(numeret_puncta_infinita, 'omne enim quod pertransit medium, prius pertransit locum sibi aequalem, quam maiorem; locus autem aequalis Angeli, qui est indivisibilis, est locus punctalis; si ergo Angelus in suo motu pertransit medium, oportet quod numeret puncta infinita suo motu', 'for everything that passes through a middle space first travels along a place of its own dimensions, before passing through a greater; now the place responding to an angel, who is indivisible, is confined to a point; therefore if the angel passes through a middle space, he must reckon infinite points in his movement').
st_cite(numerare_puncta_infinita_impossibile, '(implicitum:) Angelus suo motu non numerat puncta infinita, quod est impossibile', '(implicit:) an angel does not reckon infinite points in his movement, which is impossible').
st_cite(multo_magis_angelus, 'Angelus est simplicioris substantiae quam anima nostra; ... ergo multo magis Angelus potest de uno extremo transire ad aliud, non per medium', 'an angel is of a simpler substance than our soul; ... much more, therefore, can an angel pass from one extreme to another without going through the middle').
st_cite(possum_cogitare_galliam_et_syriam, 'sed anima nostra sua cogitatione potest transire de uno extremo in aliud, non pertranseundo medium, possum enim cogitare Galliam et postea Syriam, nihil cogitando de Italia, quae est in medio', 'but our soul by thought can pass from one extreme to another without going through the middle: for I can think of France and afterwards of Syria, without ever thinking of Italy, which stands between them').
st_cite(ergo_non_transit_per_medium, '(implicitum:) videtur quod Angelus non transeat per medium', '(implicit:) it would seem that an angel does not pass through the middle').
st_cite(ante_mutatum_esse_praecedit_mutari, 'si Angelus movetur de uno loco ad alium, quando est in termino ad quem, non movetur, sed mutatus est; sed ante omne mutatum esse praecedit mutari, ergo alicubi existens movebatur', 'if the angel be moved from one place to another, then, when he is in the term whither, he is no longer in motion, but is moved; but a process of movement precedes every actual termination of movement; therefore he was being moved while existing in some place').
st_cite(movebatur_dum_erat_in_medio, 'sed non movebatur dum erat in termino a quo; movebatur ergo dum erat in medio; et ita oportet quod pertranseat medium', 'but he was not so moved while he was in the term whence; therefore, he was moved while he was in the mid-space: and so it was necessary for him to pass through the intervening space').
st_cite(motus_angeli_potest_esse_continuus, 'sicut supra dictum est, motus localis Angeli potest esse continuus, et non continuus', 'as was observed above, the local motion of an angel can be continuous, and non-continuous').
st_cite(medium_in_quod_prius_venit, 'si ergo sit continuus, non potest Angelus moveri de uno extremo in alterum, quin transeat per medium, quia, ut dicitur in V Physic., medium est in quod prius venit quod continue mutatur, quam in quod mutatur ultimum', 'if, then, it be continuous, the angel cannot pass from one extreme to another without passing through the mid-space; because, as is said by the Philosopher (Phys. v), the middle is that into which a thing which is continually moved comes, before arriving at the last into which it is moved').
st_cite(substantia_angeli_superior_loco, 'sed substantia Angeli non est subdita loco ut contenta, sed est superior eo ut continens', 'but an angel\'s substance is not subject to place as contained thereby, but is above it as containing it').
st_cite(in_potestate_applicare_se_loco, 'si autem motus Angeli non sit continuus, possibile est quod pertranseat de aliquo extremo in aliud, non pertransito medio; ... unde in potestate eius est applicare se loco prout vult, vel per medium vel sine medio', 'but if an angel\'s movement be not continuous, it is possible for him to pass from one extreme to another without going through the middle; ... hence it is under his control to apply himself to a place just as he wills, either through or without the intervening place').
st_cite(non_pertransit_omnia_media, 'sic igitur secundum quod motus Angeli non est continuus, non pertransit omnia media; hoc autem, scilicet moveri de extremo in extremum et non per medium, potest convenire Angelo sed non corpori', 'so, then, in so far as an angel\'s movement is not continuous, he does not pass through all the intermediate places; now, to move from one extreme to another without going through the mid-space is befitting an angel\'s nature, but not that of a body').
st_cite(consumuntur_per_continuitatem_motus, 'locus Angeli non accipitur ei aequalis secundum magnitudinem, sed secundum contactum virtutis, et sic locus Angeli potest esse divisibilis, et non semper punctalis; sed tamen loca media etiam divisibilia, sunt infinita, ut dictum est, sed consumuntur per continuitatem motus', 'an angel\'s place is not taken as equal to him in magnitude, but according to contact of his power: so that an angel\'s place can be divisible, and is not always a mere point; yet even the intermediate divisible places are infinite, as was said above, but they are consumed by the continuity of the movement').
st_cite(animae_essentia_non_applicatur, 'Angelus dum movetur localiter, applicatur eius essentia diversis locis, animae autem essentia non applicatur rebus quas cogitat, sed potius res cogitatae sunt in ipsa; et ideo non est simile', 'while an angel is being moved locally, his essence is applied to various places: but the essence of the soul is not applied to the things thought of, but rather the things thought of are in it; so there is no comparison').

%   ================================================================
%   a.3  Utrum motus Angeli sit in instanti.

conclusio(st(i, 53, 3), prop(a, motus_angeli, in_time)).
conclusio(st(i, 53, 3), prop(e, motus_angeli, in_an_instant)).

ratio(st(i, 53, 3), obj(1),
      [ quanto_virtus_motoris_fortior - prop(a, from_a_power_improportionably_exceeding_bodily_moving_power, in_an_instant),
        virtus_angeli_improportionabiliter_excedit - prop(a, motus_angeli, from_a_power_improportionably_exceeding_bodily_moving_power) ],
      prop(a, motus_angeli, in_an_instant)).
ratio(st(i, 53, 3), obj(2),
      [ multo_magis_motus_angeli_in_instanti - if(prop(a, illuminatio, in_an_instant), prop(a, motus_angeli, in_an_instant)),
        illuminatio_in_instanti - prop(a, illuminatio, in_an_instant) ],
      prop(a, motus_angeli, in_an_instant)).
ratio(st(i, 53, 3), obj(3),
      [ si_angelus_movetur_in_tempore - prop(a, motus_angeli, in_time),
        aut_partim_in_uno_aut_in_termino_a_quo - if(prop(a, motus_angeli, in_time), prop(a, motus_angeli, such_that_the_angel_is_in_the_terminus_a_quo_through_the_whole_preceding_time)),
        ergo_quiescit_ibi - if(prop(a, motus_angeli, such_that_the_angel_is_in_the_terminus_a_quo_through_the_whole_preceding_time), prop(a, motus_angeli, in_an_instant)) ],
      prop(a, motus_angeli, in_an_instant)).
ratio(st(i, 53, 3), sed_contra,
      [ in_omni_mutatione_prius_et_posterius - prop(a, motus_angeli, having_before_and_after),
        prius_et_posterius_numeratur_tempore - prop(a, having_before_and_after, in_time) ],
      prop(a, motus_angeli, in_time)).
%   In the angel's movement one must assign a now in which it was last
%   in the preceding place; where many nows succeed one another there
%   is time, which is the numbering of before and after in movement.
ratio(st(i, 53, 3), respondeo,
      [ oportet_assignare_nunc_ultimum - prop(a, motus_angeli, having_many_nows_succeeding_one_another),
        ubi_multa_nunc_ibi_tempus - prop(a, having_many_nows_succeeding_one_another, in_time) ],
      prop(a, motus_angeli, in_time)).
%   Instantaneous changes are terms of a continuous movement; the
%   angel's local movement is not the term of another continuous
%   movement, but is of itself.
ratio(st(i, 53, 3), respondeo(2),
      [ mutationes_instantaneae_termini - prop(a, in_an_instant, the_term_of_another_continuous_motion),
        motus_angeli_per_seipsum - prop(e, motus_angeli, the_term_of_another_continuous_motion) ],
      prop(e, motus_angeli, in_an_instant)).
%   Ad 2: illumination is the term of a movement, and an alteration, not
%   a local movement; the angel's movement is local and not a term.
ratio(st(i, 53, 3), ad(2),
      [ illuminatio_terminus_motus - prop(a, illuminatio, the_term_of_another_continuous_motion) ],
      prop(a, illuminatio, the_term_of_another_continuous_motion)).
%   Ad 3: the objection proceeds of continuous time; the time of the
%   angel's movement can be non-continuous; and if continuous, the angel
%   varies through infinite places in the whole time before the last
%   now, partly in one place and partly in another by its power.
ratio(st(i, 53, 3), ad(3),
      [ variatur_per_infinita_loca - prop(a, motus_angeli, such_that_in_continuous_time_the_angel_varies_through_infinite_places) ],
      prop(a, motus_angeli, such_that_in_continuous_time_the_angel_varies_through_infinite_places)).

%   Ad 1: the speed of the angel's movement follows not the quantity of
%   its power but the determination of its will.
solutio(st(i, 53, 3), 1, distinguo(quanto_virtus_motoris_fortior, sensus(si_velocitas_esset_secundum_quantitatem_virtutis), sensus(cum_velocitas_sit_secundum_determinationem_voluntatis))).
solutio(st(i, 53, 3), 2, nego(multo_magis_motus_angeli_in_instanti)).
solutio(st(i, 53, 3), 3, nego(aut_partim_in_uno_aut_in_termino_a_quo)).

st_cite(quanto_virtus_motoris_fortior, 'quanto enim virtus motoris fuerit fortior, et mobile minus resistens motori, tanto motus est velocior; ... proportio autem velocitatum est secundum minorationem temporis; omne autem tempus omni tempori proportionabile est; si igitur aliquod corpus movetur in tempore, Angelus movetur in instanti', 'for the greater the power of the mover, and the less the mover resists the moved, the more rapid is the movement; ... now the proportion of speed is according to the lessening of time; and between one length of time and any other length of time there is proportion; if therefore a body is moved in time, an angel is moved in an instant').
st_cite(virtus_angeli_improportionabiliter_excedit, 'sed virtus Angeli moventis seipsum, improportionabiliter excedit virtutem moventem aliquod corpus', 'but the power of an angel moving himself exceeds beyond all proportion the power which moves a body').
st_cite(multo_magis_motus_angeli_in_instanti, 'motus Angeli simplicior est quam aliqua mutatio corporalis; ... ergo multo magis motus Angeli est in instanti', 'the angel\'s movement is simpler than any bodily change; ... much more therefore is the angel\'s movement instantaneous').
st_cite(illuminatio_in_instanti, 'sed aliqua mutatio corporalis est in instanti, ut illuminatio, tum quia non illuminatur aliquid successive, sicut calefit successive; tum quia radius non prius pertingit ad propinquum quam ad remotum', 'but some bodily change is effected in an instant, such as illumination; both because the subject is not illuminated successively, as it gets hot successively; and because a ray does not reach sooner what is near than what is remote').
st_cite(si_angelus_movetur_in_tempore, 'si Angelus movetur in tempore de loco ad locum, manifestum est quod in ultimo instanti illius temporis est in termino ad quem', 'if the angel be moved from place to place in time, it is manifest that in the last instant of such time he is in the term whereto').
st_cite(aut_partim_in_uno_aut_in_termino_a_quo, 'in toto autem tempore praecedenti, aut est in loco immediate praecedenti, qui accipitur ut terminus a quo; aut partim in uno et partim in alio; si autem partim in uno et partim in alio, sequitur quod sit partibilis, quod est impossibile; ergo in toto tempore praecedenti est in termino a quo', 'but in the whole of the preceding time, he is either in the place immediately preceding, which is taken as the term whence; or else he is partly in the one, and partly in the other; if he is partly in the one and partly in the other, it follows that he is divisible, which is impossible; therefore during the whole of the preceding time he is in the term whence').
st_cite(ergo_quiescit_ibi, 'ergo quiescit ibi, cum quiescere sit in eodem esse nunc et prius, ut dictum est; et sic sequitur quod non moveatur nisi in ultimo instanti temporis', 'therefore he rests there: since to be at rest is to be in the same place now and previously, as was said above; therefore it follows that he is not moved except in the last instant of time').
st_cite(in_omni_mutatione_prius_et_posterius, 'in omni mutatione est prius et posterius', 'in every change there is a before and after').
st_cite(prius_et_posterius_numeratur_tempore, 'sed prius et posterius motus numeratur secundum tempus; ergo omnis motus est in tempore, etiam motus Angeli; cum in eo sit prius et posterius', 'now the before and after of movement is reckoned by time; consequently every movement, even of an angel, is in time, since there is a before and after in it').
st_cite(oportet_assignare_nunc_ultimum, 'unde impossibile est dicere quod in toto tempore sit in aliquo loco, et in ultimo nunc sit in alio loco; sed oportet assignare nunc in quo ultimo fuit in loco praecedenti', 'consequently it cannot be said that he is in some place during the whole time, and that in the last instant he is in another place; but some instant must be assigned in which he was last in the preceding place').
st_cite(ubi_multa_nunc_ibi_tempus, 'ubi autem sunt multa nunc sibi succedentia, ibi de necessitate est tempus, cum tempus nihil aliud sit quam numeratio prioris et posterioris in motu; unde relinquitur quod motus Angeli sit in tempore', 'but where there are many instants succeeding each other, there is necessarily time; since time is nothing else than the reckoning of before and after in movement; it follows, then, that the movement of an angel is in time').
st_cite(mutationes_instantaneae_termini, 'igitur omnes huiusmodi mutationes instantaneae sunt termini motus continui, sicut generatio est terminus alterationis materiae, et illuminatio terminus motus localis corporis illuminantis', 'consequently all such instantaneous changes are terms of a continuous movement: just as generation is the term of the alteration of matter, and illumination is the term of the local movement of the illuminating body').
st_cite(motus_angeli_per_seipsum, 'motus autem localis Angeli non est terminus alicuius alterius motus continui, sed est per seipsum, a nullo alio motu dependens', 'now the local movement of an angel is not the term of any other continuous movement, but is of itself, depending upon no other movement').
st_cite(illuminatio_terminus_motus, 'illuminatio est terminus motus; et est alteratio, non motus localis ut intelligatur lumen moveri prius ad propinquum, quam ad remotum; motus autem Angeli est localis, et non est terminus motus; unde non est simile', 'illumination is the term of a movement; and is an alteration, not a local movement, as though the light were understood to be moved to what is near, before being moved to what is remote; but the angel\'s movement is local, and, besides, it is not the term of movement; hence there is no comparison').
st_cite(variatur_per_infinita_loca, 'obiectio illa procedit de tempore continuo; tempus autem motus Angeli potest esse non continuum; ... si autem tempus motus Angeli sit continuum, Angelus in toto tempore praecedenti ultimum nunc, variatur per infinita loca; ... est tamen partim in uno locorum continuorum et partim in alio, non quod substantia illius sit partibilis; sed quia virtus sua applicatur ad partem primi loci et ad partem secundi', 'this objection is based on continuous time; but the time of an angel\'s movement can be non-continuous; ... but if the time of the angel\'s movement be continuous, the angel is changed through infinite places throughout the whole time which precedes the last now; ... yet he is partly in one of the continuous places, and partly in another, not because his substance is susceptible of parts, but because his power is applied to a part of the first place and to a part of the second').
