/*  summa/prima_pars/q037.pl -- I q.37, De nomine amoris: the
    arguments of the two articles.

    "Love" may be taken in God essentially or personally; as we use
    "love" and "to love", for want of words, to express the relation of
    the one proceeding by way of love to its principle, "Love" is the
    name of a person, proper to the Holy Ghost, as "Word" to the Son
    (a.1).  "To love" taken notionally is to spirate love, as "to say"
    is to produce a word and "to flower" to produce flowers; as a tree
    is said to flower with flowers, the Father and the Son are said to
    love each other, and us, by the Holy Ghost, the Love proceeding
    (a.2).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum amor sit proprium nomen spiritus sancti.

conclusio(st(i, 37, 1), prop(a, nomen_amoris, the_proper_name_of_the_holy_ghost)).

ratio(st(i, 37, 1), obj(1),
      [ caritas_una_omnes - prop(a, nomen_amoris, predicated_of_each_person_and_of_all_together_in_the_singular),
        nullum_tale_proprium - prop(e, predicated_of_each_person_and_of_all_together_in_the_singular, the_proper_name_of_the_holy_ghost) ],
      prop(e, nomen_amoris, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 37, 1), obj(2),
      [ spiritus_persona_subsistens - prop(a, the_proper_name_of_the_holy_ghost, signifying_a_subsisting_person),
        amor_ut_actio_transiens - prop(e, nomen_amoris, signifying_a_subsisting_person) ],
      prop(e, nomen_amoris, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 37, 1), obj(3),
      [ spiritus_procedit_ab_utroque - prop(a, the_proper_name_of_the_holy_ghost, signifying_one_proceeding_from_the_father_and_the_son),
        nexus_medium_non_procedens - prop(e, nomen_amoris, signifying_one_proceeding_from_the_father_and_the_son) ],
      prop(e, nomen_amoris, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 37, 1), obj(4),
      [ cuiuslibet_amantis_amor - prop(a, loving, having_a_love_proceeding_from_him),
        spiritus_est_amans - prop(a, spiritus_sanctus, loving),
        amor_amoris - if(prop(a, spiritus_sanctus, having_a_love_proceeding_from_him), prop(e, nomen_amoris, the_proper_name_of_the_holy_ghost)) ],
      prop(e, nomen_amoris, the_proper_name_of_the_holy_ghost)).
ratio(st(i, 37, 1), sed_contra,
      [ ipse_spiritus_amor - prop(a, nomen_amoris, the_proper_name_of_the_holy_ghost) ],
      prop(a, nomen_amoris, the_proper_name_of_the_holy_ghost)).
%   As from understanding comes a conception, the word, so from loving
%   comes an impression of the thing loved in the affection of the
%   lover; for want of words we use "love" and "to love" for the
%   relation of what proceeds by way of love to its principle, and so
%   "Love" is the name of a person, as "Word" is.
ratio(st(i, 37, 1), respondeo,
      [ propter_vocabulorum_inopiam - prop(a, nomen_amoris, used_to_express_the_relation_of_the_one_proceeding_by_way_of_love_to_its_principle),
        sic_amor_nomen_personae - prop(a, used_to_express_the_relation_of_the_one_proceeding_by_way_of_love_to_its_principle, the_proper_name_of_the_holy_ghost) ],
      prop(a, nomen_amoris, the_proper_name_of_the_holy_ghost)).

%   Ad 1: Augustine speaks of charity taken essentially.
solutio(st(i, 37, 1), 1, distinguo(caritas_una_omnes, sensus(secundum_quod_amor_essentialiter_sumitur), sensus(secundum_quod_amor_personaliter_sumitur))).
%   Ad 2: to understand, will and love, though signified as actions
%   passing to their objects, remain in the agent; love in us abides in
%   the lover, but in God, where there is no accident, love subsists.
solutio(st(i, 37, 1), 2, distinguo(amor_ut_actio_transiens, sensus(de_amore_in_nobis_qui_manet_in_amante_ut_accidens), sensus(de_amore_in_deo_qui_est_subsistens))).
%   Ad 3: as to origin the Holy Ghost is not the middle, but the third
%   person; as to the relation of lover and beloved He is the middle
%   bond of the two, proceeding from both, since their mutual love must
%   proceed from both: so the minor is denied outright.
ratio(st(i, 37, 1), ad(3),
      [ mutuus_amor_ab_utroque - prop(a, nomen_amoris, signifying_the_mutual_love_of_the_father_and_the_son),
        oportet_ab_utroque_procedat - prop(a, signifying_the_mutual_love_of_the_father_and_the_son, signifying_one_proceeding_from_the_father_and_the_son) ],
      prop(a, nomen_amoris, signifying_one_proceeding_from_the_father_and_the_son)).
solutio(st(i, 37, 1), 3, nego(nexus_medium_non_procedens)).
%   Ad 4: as the Son understands but does not produce a word, since
%   understanding belongs to Him as the Word proceeding, so the Holy
%   Ghost loves essentially, as the Love proceeding, not as that from
%   which love proceeds.
solutio(st(i, 37, 1), 4, distinguo(cuiuslibet_amantis_amor, sensus(de_amante_ut_a_quo_procedit_amor), sensus(de_amante_essentialiter_ut_amor_procedens))).

st_cite(caritas_una_omnes, 'dicit enim Augustinus, XV de Trin., nescio cur, sicut sapientia dicitur et pater et filius et spiritus sanctus, et simul omnes non tres sed una sapientia, non ita et caritas dicatur pater et filius et spiritus sanctus, et simul omnes una caritas', 'Augustine says (De Trin. xv, 17): as the Father, Son and Holy Ghost are called Wisdom, and are not three Wisdoms, but one; I know not why the Father, Son and Holy Ghost should not be called Charity, and all together one Charity').
st_cite(nullum_tale_proprium, 'sed nullum nomen quod de singulis personis praedicatur et de omnibus in communi singulariter, est nomen proprium alicuius personae; ergo hoc nomen amor non est proprium spiritus sancti', 'but no name which is predicated in the singular of each person and of all together, is a proper name of a person; therefore this name, Love, is not proper to the Holy Ghost').
st_cite(spiritus_persona_subsistens, 'spiritus sanctus est persona subsistens', 'the Holy Ghost is a subsisting person').
st_cite(amor_ut_actio_transiens, 'sed amor non significatur ut persona subsistens, sed ut actio quaedam ab amante transiens in amatum; ergo amor non est proprium nomen spiritus sancti', 'but love is not used to signify a subsisting person, but rather an action passing from the lover to the beloved; therefore Love is not the proper name of the Holy Ghost').
st_cite(spiritus_procedit_ab_utroque, 'cum igitur spiritus sanctus procedat a patre et filio, sicut ostensum est', 'therefore, since the Holy Ghost proceeds from the Father and the Son, as above explained').
st_cite(nexus_medium_non_procedens, 'amor est nexus amantium, quia secundum Dionysium, IV cap. de Div. Nom., est quaedam vis unitiva; sed nexus est medium inter ea quae connectit, non autem aliquid ab eis procedens; videtur quod non sit amor aut nexus patris et filii', 'love is the bond between lovers, for as Dionysius says (Div. Nom. iv): love is a uniting force; but a bond is a medium between what it joins together, not something proceeding from them; it seems that He is not the Love or the bond of the Father and the Son').
st_cite(mutuus_amor_ab_utroque, 'spiritus sanctus dicitur esse nexus patris et filii, inquantum est amor, quia, cum pater amet unica dilectione se et filium, et e converso, importatur in spiritu sancto, prout est amor, habitudo patris ad filium, et e converso, ut amantis ad amatum', 'the Holy Ghost is said to be the bond of the Father and Son, inasmuch as He is Love; because, since the Father loves Himself and the Son with one Love, and conversely, there is expressed in the Holy Ghost, as Love, the relation of the Father to the Son, and conversely, as that of the lover to the beloved').
st_cite(oportet_ab_utroque_procedat, 'sed ex hoc ipso quod pater et filius se mutuo amant, oportet quod mutuus amor, qui est spiritus sanctus, ab utroque procedat; secundum igitur originem, spiritus sanctus non est medius, sed tertia in Trinitate persona; secundum vero praedictam habitudinem, est medius nexus duorum, ab utroque procedens', 'but from the fact that the Father and the Son mutually love one another, it necessarily follows that this mutual Love, the Holy Ghost, proceeds from both; as regards origin, therefore, the Holy Ghost is not the medium, but the third person in the Trinity; whereas as regards the aforesaid relation He is the bond between the two persons, as proceeding from both').
st_cite(cuiuslibet_amantis_amor, 'cuiuslibet amantis est aliquis amor', 'love belongs to every lover').
st_cite(spiritus_est_amans, 'sed spiritus sanctus est amans; ergo eius est aliquis amor', 'but the Holy Ghost is a lover; therefore He loves').
st_cite(amor_amoris, 'si igitur spiritus sanctus est amor, erit amor amoris, et spiritus a spiritu; quod est inconveniens', 'so if the Holy Ghost is Love, He must be love of love, and spirit from spirit; which is not admissible').
st_cite(ipse_spiritus_amor, 'Gregorius dicit, in homilia Pentecostes, ipse spiritus sanctus est amor', 'Gregory says (Hom. in Pentecost. xxx): the Holy Ghost Himself is Love').
st_cite(propter_vocabulorum_inopiam, 'et ideo, propter vocabulorum inopiam, huiusmodi habitudines significamus vocabulis amoris et dilectionis; inquantum vero his vocabulis utimur ad exprimendam habitudinem eius rei quae procedit per modum amoris, ad suum principium, et e converso; ita quod per amorem intelligatur amor procedens', 'and therefore, by reason of the poverty of our vocabulary, we express these relations by the words love and dilection; but so far as we use these words to express the relation to its principle, of what proceeds by way of love, and the relation of the principle to what proceeds, so that by love is understood the love proceeding').
st_cite(sic_amor_nomen_personae, 'nomen amoris in divinis sumi potest et essentialiter et personaliter; et secundum quod personaliter sumitur, est proprium nomen spiritus sancti; sicut verbum est proprium nomen filii', 'the name Love in God can be taken essentially and personally; if taken personally it is the proper name of the Holy Ghost; as Word is the proper name of the Son').

%   ================================================================
%   a.2  Utrum pater et filius diligant se spiritu sancto.

conclusio(st(i, 37, 2), prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)).

ratio(st(i, 37, 2), obj(1),
      [ sicut_sapientia_genita - if(prop(e, locutio_pater_sapiens_sapientia_genita, a_true_locution), prop(e, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)),
        augustinus_probat - prop(e, locutio_pater_sapiens_sapientia_genita, a_true_locution) ],
      prop(e, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)).
ratio(st(i, 37, 2), obj(2),
      [ pari_ratione_spirant_spiritu - if(prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution), prop(a, locutio_pater_spirat_spiritu_sancto, a_true_locution)),
        non_spirant_spiritu - prop(e, locutio_pater_spirat_spiritu_sancto, a_true_locution) ],
      prop(e, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)).
ratio(st(i, 37, 2), obj(3),
      [ eodem_amore_se_et_nos - if(prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution), prop(a, persona_patris, loving_himself_by_the_holy_ghost)),
        nullus_actus_reflectitur - prop(e, persona_patris, loving_himself_by_the_holy_ghost) ],
      prop(e, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)).
ratio(st(i, 37, 2), sed_contra,
      [ quo_genitus_diligitur - prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution) ],
      prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)).
%   A thing is named from what proceeds from it, not only as agent by
%   its action, but by the term of the action, when the effect is
%   included in the understanding of the action ("the tree flowers with
%   flowers"); taken notionally, "to love" is to spirate love: so the
%   Father and the Son are said to love by the Holy Ghost, the Love
%   proceeding.
ratio(st(i, 37, 2), respondeo,
      [ diligere_notionaliter - prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, naming_the_lovers_from_the_love_proceeding_with_to_love_taken_notionally),
        sicut_arbor_florens_floribus - prop(a, naming_the_lovers_from_the_love_proceeding_with_to_love_taken_notionally, a_true_locution) ],
      prop(a, locutio_pater_et_filius_diligunt_se_spiritu_sancto, a_true_locution)).
%   Ad 1: to be wise or understanding is said in God only essentially;
%   "to love" also notionally.
ratio(st(i, 37, 2), ad(1),
      [ sapiens_non_nisi_essentialiter - prop(a, verbum_diligere, taken_notionally_as_well_as_essentially_unlike_to_be_wise) ],
      prop(a, verbum_diligere, taken_notionally_as_well_as_essentially_unlike_to_be_wise)).
%   Ad 2: when a determinate effect is included in the understanding of
%   an action, the principle may be named from the action and from the
%   effect; "spirate" and "beget" import the notional act only, but "to
%   love", notionally, is to produce love.
ratio(st(i, 37, 2), ad(2),
      [ determinatus_effectus - prop(a, verbum_diligere, including_a_determinate_effect_from_which_its_principle_is_named) ],
      prop(a, verbum_diligere, including_a_determinate_effect_from_which_its_principle_is_named)).
%   Ad 3: the Father loves not only the Son but Himself and us by the
%   Holy Ghost, who proceeds as the love of the first goodness by which
%   He loves Himself and every creature.
ratio(st(i, 37, 2), ad(3),
      [ se_et_nos_spiritu_sancto - prop(a, persona_patris, loving_himself_by_the_holy_ghost) ],
      prop(a, persona_patris, loving_himself_by_the_holy_ghost)).

solutio(st(i, 37, 2), 1, nego(sicut_sapientia_genita)).
solutio(st(i, 37, 2), 2, nego(pari_ratione_spirant_spiritu)).
solutio(st(i, 37, 2), 3, nego(nullus_actus_reflectitur)).

st_cite(sicut_sapientia_genita, 'sed sicut filius est sapientia genita, ita spiritus sanctus est amor procedens, ut dictum est; ergo pater et filius non diligunt se amore procedente, qui est spiritus sanctus', 'but as the Son is Wisdom begotten, so the Holy Ghost is the Love proceeding; therefore the Father and the Son do not love Themselves by the Love proceeding, which is the Holy Ghost').
st_cite(augustinus_probat, 'Augustinus enim, in VII de Trin., probat quod pater non est sapiens sapientia genita', 'Augustine (De Trin. vii, 1) proves that the Father is not wise by the Wisdom begotten').
st_cite(pari_ratione_spirant_spiritu, 'cum dicitur, pater et filius diligunt se spiritu sancto, hoc verbum diligere aut sumitur essentialiter, aut notionaliter; sed non potest esse vera secundum quod sumitur essentialiter, quia pari ratione posset dici quod pater intelligit filio; neque etiam secundum quod sumitur notionaliter, quia pari ratione posset dici quod pater et filius spirant spiritu sancto, vel quod pater generat filio', 'when we say, the Father and the Son love each other by the Holy Ghost, the word love is taken either essentially or notionally; but it cannot be true if taken essentially, for in the same way we might say that the Father understands by the Son; nor, again, if it is taken notionally, for then, in like manner, it might be said that the Father and the Son spirate by the Holy Ghost, or that the Father generates by the Son').
st_cite(non_spirant_spiritu, '(implicitum:) non est vera haec, pater et filius spirant spiritu sancto; ergo nullo modo haec est vera, pater et filius diligunt se spiritu sancto', '(implied:) it is not true that the Father and the Son spirate by the Holy Ghost; therefore in no way is this proposition true: the Father and the Son love each other by the Holy Ghost').
st_cite(eodem_amore_se_et_nos, 'eodem amore pater diligit filium, et se, et nos', 'by the same love the Father loves the Son, and Himself, and us').
st_cite(nullus_actus_reflectitur, 'sed pater non diligit se spiritu sancto; quia nullus actus notionalis reflectitur super principium actus, non enim potest dici quod pater generat se, vel spirat se; ergo et haec est falsa, pater diligit filium spiritu sancto', 'but the Father does not love Himself by the Holy Ghost; for no notional act is reflected back on the principle of the act; since it cannot be said that the Father begets Himself, or spirates Himself; therefore this is false: the Father loves the Son by the Holy Ghost').
st_cite(quo_genitus_diligitur, 'Augustinus dicit, VI de Trin., quod spiritus sanctus est quo genitus a generante diligitur, genitoremque suum diligit', 'Augustine says (De Trin. vi, 5): the Holy Ghost is He whereby the Begotten is loved by the one begetting and loves His Begetter').
st_cite(diligere_notionaliter, 'secundum vero quod notionaliter sumitur, sic diligere nihil est aliud quam spirare amorem; sicut dicere est producere verbum, et florere est producere flores; et pater et filius dicuntur diligentes spiritu sancto, vel amore procedente, et se et nos', 'but if the word love be taken in a notional sense it means nothing else than to spirate love; just as to speak is to produce a word, and to flower is to produce flowers; and the Father and the Son are said to love each other and us by the Holy Ghost, or by Love proceeding').
st_cite(sicut_arbor_florens_floribus, 'contingit autem aliquid denominari per id quod ab ipso procedit, non solum sicut agens actione; sed etiam sicut ipso termino actionis, qui est effectus, quando ipse effectus in intellectu actionis includitur; dicimus enim quod arbor est florens floribus, quamvis flores non sint forma arboris, sed quidam effectus ab ipsa procedentes', 'now a thing may be denominated from that which proceeds from it, not only as an agent is from its action, but likewise as from the term itself of the action, which is the effect, when the effect itself is included in the idea of the action; for we say that a tree flowers with flowers, although the flowers are not the form of the tree, but are effects proceeding from it').
st_cite(sapiens_non_nisi_essentialiter, 'esse sapientem vel intelligentem in divinis non sumitur nisi essentialiter, et ideo non potest dici quod pater sit sapiens vel intelligens filio; sed diligere sumitur non solum essentialiter, sed etiam notionaliter', 'to be wise or intelligent is taken only essentially in God, and therefore we cannot say that the Father is wise or intelligent by the Son; but to love is taken not only essentially, but also in a notional sense').
st_cite(determinatus_effectus, 'quando in intellectu alicuius actionis importatur determinatus effectus, potest denominari principium actionis et ab actione et ab effectu; in hoc igitur quod dico spirat vel generat, importatur actus notionalis tantum; et similiter diligere, prout notionaliter sumitur, est producere amorem', 'when the idea of an action includes a determined effect, the principle of the action may be denominated both from the action, and from the effect; but in the words to spirate or to beget, there is imported only a notional act; and in like manner, to love, taken in a notional sense, means to produce love').
st_cite(se_et_nos_spiritu_sancto, 'pater non solum filium, sed etiam se et nos diligit spiritu sancto; ita diligit se et omnem creaturam spiritu sancto, inquantum spiritus sanctus procedit ut amor bonitatis primae, secundum quam pater amat se et omnem creaturam', 'the Father loves not only the Son, but also Himself and us, by the Holy Ghost; so He loves Himself and every creature by the Holy Ghost, inasmuch as the Holy Ghost proceeds as the love of the primal goodness whereby the Father loves Himself and every creature').
