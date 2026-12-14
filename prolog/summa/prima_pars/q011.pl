/*  summa/prima_pars/q011.pl -- I q.11, De unitate Dei: the arguments of
    the four articles.

    "Unum non addit supra ens rem aliquam, sed tantum negationem
    divisionis, unum enim nihil aliud significat quam ens indivisum"
    (a.1).  `one` is the adjective of the Logic (unus, una, unum); a.3
    proves "Deus est unus" three ways, from simplicity (q.3 a.3), from
    the infinity of His perfection (q.4 a.2) and from the unity of the
    world.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum unum addat aliquid supra ens.

conclusio(st(i, 11, 1), prop(e, one, adding_a_thing_to_being)).
conclusio(st(i, 11, 1), prop(a, being, one)).

ratio(st(i, 11, 1), obj(1),
      [ in_genere_determinato - prop(a, in_a_determinate_genus, adding_a_thing_to_being),
        principium_numeri - prop(a, one, in_a_determinate_genus) ],
      prop(a, one, adding_a_thing_to_being)).
ratio(st(i, 11, 1), obj(2),
      [ dividit_commune - prop(a, dividing_something_common, adding_a_thing_to_being),
        ens_dividitur - prop(a, one, dividing_something_common) ],
      prop(a, one, adding_a_thing_to_being)).
ratio(st(i, 11, 1), obj(3),
      [ nugatio - if(prop(e, one, adding_a_thing_to_being), prop(a, saying_being_one, nugatory)),
        non_nugatio - prop(e, saying_being_one, nugatory) ],
      prop(i, one, adding_a_thing_to_being)).
ratio(st(i, 11, 1), sed_contra,
      [ nihil_non_participans_uno - prop(a, being, one),
        quod_non_esset - if(prop(a, being, one), prop(e, one, adding_a_thing_to_being)) ],
      prop(e, one, adding_a_thing_to_being)).
%   One adds to being no thing, but only the negation of division: one
%   means undivided being.  Every being is simple or composite; the
%   simple is undivided in act and potency, the composite has no being
%   while its parts are divided.  So the being of each thing consists
%   in indivision, and one is convertible with being.
ratio(st(i, 11, 1), respondeo,
      [ ens_indivisum - prop(a, one, adding_only_the_negation_of_division),
        subintellecta - prop(e, adding_only_the_negation_of_division, adding_a_thing_to_being),
        esse_in_indivisione - prop(a, being, undivided),
        unum_significat - prop(a, undivided, one) ],
      prop(e, one, adding_a_thing_to_being)).
%   Ad 3: it is not nugatory, because one adds something to being in
%   idea.
ratio(st(i, 11, 1), ad(3),
      [ addit_secundum_rationem - prop(a, one, adding_something_in_idea_to_being) ],
      prop(a, one, adding_something_in_idea_to_being)).

%   Ad 1: the one convertible with being and the one that is the
%   principle of number were confused by Pythagoras and Plato, and by
%   Avicenna.
solutio(st(i, 11, 1), 1, distinguo(principium_numeri, sensus(unum_principium_numeri), sensus(unum_convertibile_cum_ente))).
%   Ad 2: what is divided one way may be undivided another; the
%   division of being by one and many is not by an added thing.
solutio(st(i, 11, 1), 2, distinguo(dividit_commune, sensus(dividens_per_rem), sensus(dividens_per_rationem))).
solutio(st(i, 11, 1), 3, nego(nugatio)).

st_cite(in_genere_determinato, 'omne quod est in aliquo genere determinato, se habet ex additione ad ens',
        'everything in a determinate genus is so by addition to being').
st_cite(principium_numeri, 'unum est in genere determinato, est enim principium numeri',
        'one is in a determinate genus, for it is the principle of number').
st_cite(dividit_commune, 'quod dividit aliquod commune, se habet ex additione ad illud',
        'what divides a common thing is an addition to it').
st_cite(ens_dividitur, 'ens dividitur per unum et multa', 'being is divided by one and many').
st_cite(nugatio, 'si unum non addit supra ens, idem esset dicere unum et ens; nugatorie dicitur ens ens',
        'if one adds nothing to being, one and being would be the same; it is nugatory to say being being').
st_cite(non_nugatio, 'nugatio esset dicere ens unum, quod falsum est', 'it would be nugatory to say being one, which is false').
st_cite(nihil_non_participans_uno, 'Dionysius, Div. Nom. ult.: nihil est existentium non participans uno',
        'Dionysius, Div. Nom., last chapter: nothing that exists is not in some way one').
st_cite(quod_non_esset, 'quod non esset, si unum adderet supra ens quod contraheret ipsum',
        'which would be false, if one were an addition to being in the sense of limiting it').
st_cite(ens_indivisum, 'unum non addit supra ens rem aliquam, sed tantum negationem divisionis',
        'one does not add any reality to being, but is only a negation of division').
st_cite(esse_in_indivisione, 'esse cuiuslibet rei consistit in indivisione', 'the being of everything consists in indivision').
st_cite(unum_significat, 'unum nihil aliud significat quam ens indivisum', 'one means undivided being').
st_cite(addit_secundum_rationem, 'unum addit aliquid secundum rationem supra ens', 'one adds an idea to being').

%   ================================================================
%   a.2  Utrum unum et multa opponantur.

conclusio(st(i, 11, 2), prop(a, one, opposed_to_many)).

ratio(st(i, 11, 2), obj(1),
      [ nullum_oppositum_praedicatur - prop(e, predicated_of_multitude, opposed_to_many),
        omnis_multitudo_unum - prop(a, one, predicated_of_multitude) ],
      prop(e, one, opposed_to_many)).
ratio(st(i, 11, 2), obj(2),
      [ nullum_oppositum_constituit - prop(e, constituting_multitude, opposed_to_many),
        unum_constituit - prop(a, one, constituting_multitude) ],
      prop(e, one, opposed_to_many)).
ratio(st(i, 11, 2), obj(3),
      [ unum_uni - if(prop(a, few, opposed_to_many), prop(e, one, opposed_to_many)),
        multo_paucum - prop(a, few, opposed_to_many) ],
      prop(e, one, opposed_to_many)).
ratio(st(i, 11, 2), obj(4),
      [ privatio_habitui - if(prop(a, one, opposed_to_many), prop(a, one, defined_by_multitude)),
        circulus - prop(e, one, defined_by_multitude) ],
      prop(o, one, opposed_to_many)).
ratio(st(i, 11, 2), sed_contra,
      [ rationes_oppositae - prop(a, having_a_notion_opposed_to_multitude, opposed_to_many),
        ratio_unius - prop(a, one, having_a_notion_opposed_to_multitude) ],
      prop(a, one, opposed_to_many)).
%   The one that is the principle of number is opposed to the multitude
%   that is number as measure to measured; the one convertible with
%   being is opposed to multitude by way of privation, as the undivided
%   to the divided.
ratio(st(i, 11, 2), respondeo,
      [ ut_indivisum_diviso - prop(a, one, opposed_to_many) ],
      prop(a, one, opposed_to_many)).
%   Ad 3: "many" taken absolutely is opposed to one; as implying
%   excess, to few.
ratio(st(i, 11, 2), ad(3),
      [ multum_absolute - prop(a, one, opposed_to_many) ],
      prop(a, one, opposed_to_many)).
%   Ad 4: division is prior to unity not simply, but in the order of
%   our apprehension.
ratio(st(i, 11, 2), ad(4),
      [ secundum_apprehensionem - prop(e, one, defined_by_multitude) ],
      prop(e, one, defined_by_multitude)).

%   Ad 1: no privation takes away being entirely; in being, by reason of
%   its universality, the privation of being is founded in being.
solutio(st(i, 11, 2), 1, distinguo(nullum_oppositum_praedicatur, sensus(privationes_formarum_specialium), sensus(privatio_entis))).
%   Ad 2: a homogeneous whole is made of parts having the form of the
%   whole; a heterogeneous whole, as a house, of parts that have not;
%   so multitude is made of unities, which are not multitude.
solutio(st(i, 11, 2), 2, distinguo(nullum_oppositum_constituit, sensus(totum_homogeneum), sensus(totum_heterogeneum))).
solutio(st(i, 11, 2), 3, nego(unum_uni)).
solutio(st(i, 11, 2), 4, nego(privatio_habitui)).

st_cite(nullum_oppositum_praedicatur, 'nullum oppositum praedicatur de suo opposito', 'no opposite thing is predicated of its opposite').
st_cite(omnis_multitudo_unum, 'omnis multitudo est quodammodo unum', 'every multitude is in a certain way one').
st_cite(nullum_oppositum_constituit, 'nullum oppositum constituitur ex suo opposito', 'no opposite thing is constituted by its opposite').
st_cite(unum_constituit, 'unum constituit multitudinem', 'multitude is constituted by one').
st_cite(unum_uni, 'unum uni est oppositum', 'one is opposed to one').
st_cite(multo_paucum, 'multo opponitur paucum', 'few is opposed to many').
st_cite(privatio_habitui, 'si unum opponitur multitudini, opponitur ei ut privatio habitui, et definitur per eam',
        'if one is opposed to multitude, it is opposed as privation to habit, and is defined by it').
st_cite(circulus, 'multitudo definitur per unum; erit circulus in definitione', 'multitude is defined by one; there would be a vicious circle in definition').
st_cite(rationes_oppositae, 'quorum rationes sunt oppositae, ipsa sunt opposita', 'things whose ideas are opposed are themselves opposed').
st_cite(ratio_unius, 'ratio unius consistit in indivisibilitate, ratio multitudinis divisionem continet',
        'the idea of one consists in indivisibility, the idea of multitude contains division').
st_cite(ut_indivisum_diviso, 'unum quod convertitur cum ente, opponitur multitudini per modum privationis, ut indivisum diviso',
        'the one convertible with being is opposed to multitude by way of privation, as the undivided to the divided').
st_cite(multum_absolute, 'multum absolute opponitur uni; secundum quod importat excessum, opponitur pauco',
        'many taken absolutely is opposed to one; as implying excess, it is opposed to few').
st_cite(secundum_apprehensionem, 'divisio est prior unitate non simpliciter, sed secundum rationem nostrae apprehensionis',
        'division is prior to unity, not absolutely, but in our way of apprehension').

%   ================================================================
%   a.3  Utrum Deus sit unus.

conclusio(st(i, 11, 3), prop(a, god, one)).

ratio(st(i, 11, 3), obj(1),
      [ i_cor_8_5 - prop(e, god, one) ],
      prop(e, god, one)).
ratio(st(i, 11, 3), obj(2),
      [ unum_numeri_non - if(prop(e, god, one_convertible_with_being), prop(e, god, one)),
        importat_privationem - prop(e, god, one_convertible_with_being) ],
      prop(e, god, one)).
ratio(st(i, 11, 3), sed_contra,
      [ deuteronomium_6_4 - prop(a, god, one) ],
      prop(a, god, one)).
%   First, from His simplicity: that whereby a singular is "this" is
%   communicable to no other; God is His own nature, so by the same He
%   is God and this God.
ratio(st(i, 11, 3), respondeo(1),
      [ supra(st(i, 3, 3)) - prop(a, god, deitas),
        idem_deus_et_hic_deus - if(prop(a, god, deitas), prop(a, god, one)) ],
      prop(a, god, one)).
%   Second, from the infinity of His perfection: if there were many
%   gods they would differ, and something would belong to one which
%   did not to another.
ratio(st(i, 11, 3), respondeo(2),
      [ supra(st(i, 4, 2)) - prop(a, god, having_all_perfections),
        si_plures_dii - if(prop(a, god, having_all_perfections), prop(a, god, one)) ],
      prop(a, god, one)).
%   Third, from the unity of the world: all things are ordered to each
%   other, and what is first must be one.
ratio(st(i, 11, 3), respondeo(3),
      [ ordo_mundi - prop(a, world, ordered_to_one),
        primum_unum - if(prop(a, world, ordered_to_one), prop(a, god, one)) ],
      prop(a, god, one)).
%   Ad 2: the one convertible with being is predicated of God, being
%   metaphysical and not dependent on matter; the privation is only in
%   our way of apprehending.
ratio(st(i, 11, 3), ad(2),
      [ unum_metaphysicum - prop(a, god, one_convertible_with_being) ],
      prop(a, god, one_convertible_with_being)).

%   Ad 1: many gods are spoken of by the error of those who worshipped
%   many; "nobis autem unus Deus".
solutio(st(i, 11, 3), 1, distinguo(i_cor_8_5, sensus(secundum_errorem_colentium), sensus(secundum_veritatem))).
solutio(st(i, 11, 3), 2, nego(importat_privationem)).

st_cite(i_cor_8_5, 'I Cor. VIII, 5: sunt dii multi et domini multi', '1 Cor. 8:5: there be gods many and lords many').
st_cite(unum_numeri_non, 'unum quod est principium numeri non praedicatur de Deo, cum nulla quantitas de Deo praedicetur',
        'the one that is the principle of number cannot be predicated of God, since no quantity is predicated of Him').
st_cite(importat_privationem, 'nec unum quod convertitur cum ente, quia importat privationem, quae Deo non competit',
        'nor the one convertible with being, because it imports privation, which does not befit God').
st_cite(deuteronomium_6_4, 'Deut. VI, 4: audi, Israel, Dominus Deus tuus unus est', 'Dt. 6:4: Hear, O Israel, the Lord our God is one Lord').
st_cite(idem_deus_et_hic_deus, 'Deus est sua natura; secundum idem est Deus et hic Deus; impossibile est esse plures deos',
        'God is His own nature; therefore in the very same way He is God and this God; it is impossible that many Gods should exist').
st_cite(si_plures_dii, 'si essent plures dii, oporteret eos differre, et aliquid conveniret uni quod non alteri',
        'if many gods existed, they would necessarily differ, and something would belong to one which did not belong to another').
st_cite(ordo_mundi, 'omnia quae sunt, inveniuntur esse ordinata ad invicem', 'all things that exist are seen to be ordered to each other').
st_cite(primum_unum, 'quod est primum, oportet esse unum', 'what is first must be one').
st_cite(unum_metaphysicum, 'unum quod convertitur cum ente, est de metaphysicis, quae non dependent a materia in esse',
        'the one convertible with being is a metaphysical entity and does not depend on matter in its being').

%   ================================================================
%   a.4  Utrum Deus sit maxime unus.

conclusio(st(i, 11, 4), prop(a, god, maximally_one)).

ratio(st(i, 11, 4), obj(1),
      [ privatio_non_recipit - prop(e, said_by_privation, admitting_more_and_less),
        unum_privatio - prop(a, one, said_by_privation),
        non_magis_unus - if(prop(e, one, admitting_more_and_less), prop(e, god, maximally_one)) ],
      prop(e, god, maximally_one)).
ratio(st(i, 11, 4), obj(2),
      [ punctus_et_unitas - prop(a, point_and_unit, maximally_one),
        non_magis_quam_punctus - if(prop(a, point_and_unit, maximally_one), prop(e, god, maximally_one)) ],
      prop(e, god, maximally_one)).
ratio(st(i, 11, 4), obj(3),
      [ per_essentiam_unum - prop(a, one_by_essence, maximally_one),
        philosophus_iv_metaph - prop(a, being, one_by_essence),
        non_magis_quam_alia - if(prop(a, being, maximally_one), prop(e, god, maximally_one)) ],
      prop(e, god, maximally_one)).
ratio(st(i, 11, 4), sed_contra,
      [ bernardus - prop(a, god, maximally_one) ],
      prop(a, god, maximally_one)).
%   One is undivided being; to be maximally one a thing must be both
%   maximally being and maximally undivided.  God is maximally being,
%   as subsistent esse itself, undetermined in every way; and maximally
%   undivided, as in every way simple.
ratio(st(i, 11, 4), respondeo,
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        omnibus_modis_indeterminatum - prop(a, subsistent_esse, maximally_being),
        supra(st(i, 3, 7)) - prop(e, god, composite),
        omnibus_modis_simplex - if(prop(e, god, composite), prop(a, god, maximally_undivided)),
        maxime_ens_et_indivisum - if(and([ prop(a, god, maximally_being),
                                           prop(a, god, maximally_undivided) ]),
                                     prop(a, god, maximally_one)) ],
      prop(a, god, maximally_one)).
%   Ad 2: point and unity are not maximally beings, as they have being
%   only in a subject; so neither is maximally one.
ratio(st(i, 11, 4), ad(2),
      [ non_maxime_entia - prop(e, point_and_unit, maximally_being),
        neutrum_maxime_unum - if(prop(e, point_and_unit, maximally_being), prop(e, point_and_unit, maximally_one)) ],
      prop(e, point_and_unit, maximally_one)).

%   Ad 1: though privation of itself admits not of more and less, it
%   does so as its opposite does.
solutio(st(i, 11, 4), 1, distinguo(privatio_non_recipit, sensus(privatio_secundum_se), sensus(secundum_quod_oppositum_recipit))).
solutio(st(i, 11, 4), 2, nego(punctus_et_unitas)).
%   Ad 3: every being is one by its substance, but not every substance
%   is equally the cause of unity: some are composed of many.
solutio(st(i, 11, 4), 3, distinguo(per_essentiam_unum, sensus(substantia_simplex), sensus(substantia_ex_multis_composita))).

st_cite(privatio_non_recipit, 'privatio non recipit magis et minus', 'privation cannot be greater or less').
st_cite(unum_privatio, 'unum dicitur secundum privationem divisionis', 'one is so called from the privation of division').
st_cite(non_magis_unus, 'Deus non dicitur magis unus quam alia quae sunt unum', 'God is not more one than other things that are called one').
st_cite(punctus_et_unitas, 'nihil est magis indivisibile quam punctus et unitas', 'nothing is more indivisible than the point and unity').
st_cite(non_magis_quam_punctus, 'Deus non est magis unum quam unitas et punctus', 'God is not more one than unity and the point').
st_cite(per_essentiam_unum, 'quod est per essentiam suam unum, est maxime unum', 'what is essentially one is supremely one').
st_cite(non_magis_quam_alia, 'Deus igitur non est magis unum quam alia entia', 'God is not more one than other beings').
st_cite(bernardus, 'Bernardus: inter omnia quae unum dicuntur, arcem tenet unitas divinae Trinitatis',
        'Bernard: among all things called one, the unity of the Divine Trinity holds the first place').
st_cite(omnibus_modis_indeterminatum, 'ipsum esse subsistens, omnibus modis indeterminatum, est maxime ens',
        'subsistent being itself, in every way undetermined, is supremely being').
st_cite(omnibus_modis_simplex, 'neque dividitur actu neque potentia, cum sit omnibus modis simplex',
        'He is divided neither actually nor potentially, being altogether simple').
st_cite(maxime_ens_et_indivisum, 'ad hoc quod aliquid sit maxime unum, oportet quod sit et maxime ens et maxime indivisum',
        'for a thing to be supremely one it must be supremely being and supremely undivided').
st_cite(non_maxime_entia, 'punctus et unitas non sunt maxime entia, cum non habeant esse nisi in subiecto',
        'point and unity are not supremely being, as they have being only in a subject').
st_cite(neutrum_maxime_unum, 'unde neutrum eorum est maxime unum', 'hence neither of them can be supremely one').
