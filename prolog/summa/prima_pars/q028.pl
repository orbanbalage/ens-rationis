/*  summa/prima_pars/q028.pl -- I q.28, De relationibus divinis: the
    arguments of the four articles.

    When something proceeds from a principle of the same nature, both
    agree in one order and have real respects to each other; the divine
    processions are in identity of nature, so the relations taken by
    them, paternity first, are real (a.1).  What has accidental being in
    creatures has substantial being in God, so a relation really in God
    is the same in reality as the essence, differing only in the ratio
    of the respect to its opposite (a.2).  A relation implies relative
    opposition, which includes distinction: so the relations are really
    distinct from one another, not by the absolute thing, the essence,
    but by the relative (a.3).  Real relations in God are founded only
    on the two inward processions, each giving two opposed relations:
    paternity, filiation, spiration, procession, and no more nor fewer
    (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum sint aliquae relationes reales in Deo.

conclusio(st(i, 28, 1), prop(a, a_relation_taken_according_to_the_divine_processions, real_in_god)).
conclusio(st(i, 28, 1), prop(a, paternitas, real_in_god)).

ratio(st(i, 28, 1), obj(1),
      [ ad_aliquid_non_praedicatur - prop(e, a_relation_taken_according_to_the_divine_processions, predicated_of_god),
        quidquid_realiter_praedicatur - prop(a, real_in_god, predicated_of_god) ],
      prop(e, a_relation_taken_according_to_the_divine_processions, real_in_god)).
ratio(st(i, 28, 1), obj(2),
      [ ut_eius_quod_est_idem - prop(a, a_relation_taken_according_to_the_divine_processions, like_the_relation_of_the_same_to_the_same),
        relatio_identitatis_rationis - prop(e, like_the_relation_of_the_same_to_the_same, real_in_god) ],
      prop(e, a_relation_taken_according_to_the_divine_processions, real_in_god)).
ratio(st(i, 28, 1), obj(3),
      [ paternitas_relatio_principii - prop(a, paternitas, a_relation_of_principle),
        deus_principium_non_realis - prop(e, a_relation_of_principle, real_in_god) ],
      prop(e, paternitas, real_in_god)).
ratio(st(i, 28, 1), obj(4),
      [ paternitas_secundum_processionem_verbi - prop(a, paternitas, a_relation_following_an_operation_of_the_intellect),
        relationes_consequentes_intellectum - prop(e, a_relation_following_an_operation_of_the_intellect, real_in_god) ],
      prop(e, paternitas, real_in_god)).
ratio(st(i, 28, 1), sed_contra,
      [ pater_a_paternitate - if(prop(e, paternitas, real_in_god), prop(e, god, really_father)),
        haeresis_sabelliana - prop(a, god, really_father) ],
      prop(a, paternitas, real_in_god)).
%   When something proceeds from a principle of the same nature, both
%   agree in one order and have real respects to each other; the divine
%   processions are in identity of nature.
ratio(st(i, 28, 1), respondeo,
      [ processiones_in_identitate_naturae - prop(a, a_relation_taken_according_to_the_divine_processions, a_relation_between_a_proceeding_one_and_its_principle_of_the_same_nature),
        oportet_reales_respectus - prop(a, a_relation_between_a_proceeding_one_and_its_principle_of_the_same_nature, real_in_god) ],
      prop(a, a_relation_taken_according_to_the_divine_processions, real_in_god)).
ratio(st(i, 28, 1), respondeo(2),
      [ paternitas_secundum_generationem - prop(a, paternitas, a_relation_taken_according_to_the_divine_processions),
        relationes_secundum_processiones_reales - prop(a, a_relation_taken_according_to_the_divine_processions, real_in_god) ],
      prop(a, paternitas, real_in_god)).

%   Ad 1: Boethius means that relation is not predicated of God by way
%   of inherence, according to its proper ratio, but as referred to
%   another; not that relation is not in God.
solutio(st(i, 28, 1), 1, distinguo(ad_aliquid_non_praedicatur, sensus(per_modum_inhaerentis_secundum_propriam_rationem_relationis), sensus(per_modum_ad_aliud_se_habentis))).
%   Ad 2: Boethius likens the divine relations to that of identity not
%   in all respects, but only in this, that they do not diversify the
%   substance.
solutio(st(i, 28, 1), 2, distinguo(ut_eius_quod_est_idem, sensus(quantum_ad_hoc_quod_non_diversificatur_substantia), sensus(quantum_ad_omnia))).
%   Ad 3: God's relation to creatures is not real, as creatures proceed
%   from Him in diversity of nature; the divine processions are in the
%   same nature.
solutio(st(i, 28, 1), 3, distinguo(deus_principium_non_realis, sensus(de_principio_procedentis_in_diversitate_naturae), sensus(de_principio_procedentis_in_eadem_natura))).
%   Ad 4: relations that follow the operation of the intellect only in
%   the things understood are of reason; those between the word
%   proceeding and that from which it proceeds are real.
solutio(st(i, 28, 1), 4, distinguo(relationes_consequentes_intellectum, sensus(quae_consequuntur_solam_operationem_intellectus_in_rebus_intellectis), sensus(quae_sunt_inter_verbum_procedens_et_id_a_quo_procedit))).

st_cite(ad_aliquid_non_praedicatur, 'dicit enim Boetius, in libro de Trin., quod cum quis praedicamenta in divinam vertit praedicationem, cuncta mutantur in substantiam quae praedicari possunt; ad aliquid vero omnino non potest praedicari', 'Boethius says (De Trin. iv): if we attribute the predicaments to God, all that can be predicated of Him becomes substance, but relation cannot be predicated at all').
st_cite(quidquid_realiter_praedicatur, 'sed quidquid est realiter in Deo, de ipso praedicari potest', 'but whatever really exists in God can be predicated of Him').
st_cite(ut_eius_quod_est_idem, 'dicit Boetius in eodem libro, quod similis est relatio in Trinitate patris ad filium, et utriusque ad spiritum sanctum, ut eius quod est idem, ad id quod est idem', 'Boethius says (De Trin.) that the relation in the Trinity of the Father to the Son, and of both to the Holy Ghost, is the relation of the same to the same').
st_cite(relatio_identitatis_rationis, 'sed huiusmodi relatio est rationis tantum, quia omnis relatio realis exigit duo extrema realiter', 'but a relation of this kind is only a logical one; for every real relation requires and implies in reality two terms').
st_cite(paternitas_relatio_principii, 'relatio paternitatis est relatio principii', 'the relation of paternity is the relation of a principle').
st_cite(deus_principium_non_realis, 'sed cum dicitur, Deus est principium creaturarum, non importatur aliqua relatio realis, sed rationis tantum', 'but to say that God is the principle of creatures does not import any real relation, but only a logical one').
st_cite(paternitas_secundum_processionem_verbi, 'generatio in divinis est secundum intelligibilis verbi processionem; paternitas et filiatio dicuntur in divinis secundum generationem', 'the divine generation proceeds by way of an intelligible word; paternity and filiation are described in God from generation').
st_cite(relationes_consequentes_intellectum, 'sed relationes quae consequuntur operationem intellectus, sunt relationes rationis', 'but the relations following upon the operation of the intellect are logical relations').
st_cite(pater_a_paternitate, 'pater non dicitur nisi a paternitate, et filius a filiatione; si igitur paternitas et filiatio non sunt in Deo realiter, sequitur quod Deus non sit realiter pater aut filius, sed secundum rationem intelligentiae tantum', 'the Father is denominated only from paternity; and the Son from filiation; therefore, if no real paternity or filiation existed in God, it would follow that God is not really Father or Son, but only in our manner of understanding').
st_cite(haeresis_sabelliana, '(implicitum:) Deus est realiter pater; aliter enim, quod est haeresis Sabelliana', '(implied:) God is really Father; to deny it is the Sabellian heresy').
st_cite(processiones_in_identitate_naturae, 'cum autem aliquid procedit a principio eiusdem naturae, necesse est quod ambo, scilicet procedens et id a quo procedit, in eodem ordine conveniant; cum igitur processiones in divinis sint in identitate naturae, ut ostensum est', 'when something proceeds from a principle of the same nature, then both the one proceeding and the source of procession agree in the same order; since the divine processions are in the identity of the same nature, as above explained').
st_cite(oportet_reales_respectus, 'et sic oportet quod habeant reales respectus ad invicem', 'and then they have real relations with each other').
st_cite(paternitas_secundum_generationem, 'relatio autem principii generationis in viventibus perfectis dicitur paternitas (I q.28 a.4)', 'the relation of the principle of generation in perfect living beings is called paternity (I q.28 a.4)').
st_cite(relationes_secundum_processiones_reales, 'necesse est quod relationes quae secundum processiones divinas accipiuntur, sint relationes reales', 'it is necessary that the relations, which are taken according to the divine processions, are real relations').

%   ================================================================
%   a.2  Utrum relatio in Deo sit idem quod sua essentia.

conclusio(st(i, 28, 2), prop(a, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)).

ratio(st(i, 28, 2), obj(1),
      [ non_secundum_substantiam - prop(e, a_relation_really_existing_in_god, said_according_to_substance),
        essentia_secundum_substantiam - prop(a, identical_in_reality_with_the_divine_essence, said_according_to_substance) ],
      prop(e, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)).
ratio(st(i, 28, 2), obj(2),
      [ aliquid_excepto_relativo - prop(a, a_relation_really_existing_in_god, having_the_essence_as_something_other_besides_it),
        aliud_non_idem - prop(e, having_the_essence_as_something_other_besides_it, identical_in_reality_with_the_divine_essence) ],
      prop(e, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)).
ratio(st(i, 28, 2), obj(3),
      [ esse_relativi_ad_aliud - prop(a, a_relation_really_existing_in_god, having_its_being_towards_another),
        esse_divinum_absolutum - prop(e, identical_in_reality_with_the_divine_essence, having_its_being_towards_another) ],
      prop(e, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)).
ratio(st(i, 28, 2), sed_contra,
      [ omnis_res_non_essentia_creatura - if(prop(o, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence), prop(i, a_relation_really_existing_in_god, creature)),
        adoretur_aequalitas - prop(e, a_relation_really_existing_in_god, creature) ],
      prop(a, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)).
%   Whatever has accidental being in creatures has, transferred to God,
%   substantial being: nothing is in God as accident in a subject, but
%   whatever is in God is His essence.
ratio(st(i, 28, 2), respondeo,
      [ relatio_in_deo_existens - prop(a, a_relation_really_existing_in_god, existing_in_god),
        quidquid_in_deo_est_eius_essentia - prop(a, existing_in_god, identical_in_reality_with_the_divine_essence) ],
      prop(a, a_relation_really_existing_in_god, identical_in_reality_with_the_divine_essence)).

%   Ad 1: Augustine means not that the relation is not the essence in
%   its being, but that it is not predicated by way of substance, as
%   existing in that of which it is said, but as referred to another.
solutio(st(i, 28, 2), 1, distinguo(non_secundum_substantiam, sensus(non_praedicatur_per_modum_substantiae_ut_existens_in_eo_de_quo_dicitur), sensus(secundum_esse_suum_non_est_idem_divinae_essentiae))).
%   Ad 2: in God what is besides the relation is not another thing, but
%   one and the same, not fully expressed by the relative name; so it is
%   other only by the ratio of the names.
solutio(st(i, 28, 2), 2, distinguo(aliquid_excepto_relativo, sensus(considerata_nominum_ratione), sensus(secundum_rem))).
%   Ad 3: the being would be imperfect only if the divine perfection
%   contained nothing more than the relative name signifies.
solutio(st(i, 28, 2), 3, distinguo(esse_relativi_ad_aliud, sensus(quantum_ad_id_quod_significat_nomen_relativum), sensus(quasi_nihil_plus_contineatur_in_perfectione_divina))).

st_cite(non_secundum_substantiam, 'dicit enim Augustinus, in V de Trin., quod non omne quod dicitur in Deo, dicitur secundum substantiam; dicitur enim ad aliquid, sicut pater ad filium, sed haec non secundum substantiam dicuntur', 'Augustine says (De Trin. v) that not all that is said of God is said of His substance, for we say some things relatively, as Father in respect of the Son: but such things do not refer to the substance').
st_cite(essentia_secundum_substantiam, '(implicitum:) quod est idem divinae essentiae, dicitur secundum substantiam', '(implied:) what is the same as the divine essence is said according to substance').
st_cite(aliquid_excepto_relativo, 'Augustinus dicit, VII de Trin., omnis res quae relative dicitur, est etiam aliquid excepto relativo; si igitur relationes aliquae sunt in Deo, oportet esse in Deo aliquid aliud praeter relationes; sed hoc aliud non potest esse nisi essentia', 'Augustine says (De Trin. vii) that, every relative expression is something beside the relation expressed; so if there are relations in God, there must be something else besides relation in God; and this can only be His essence').
st_cite(aliud_non_idem, '(implicitum:) quod habet essentiam ut aliud praeter se, non est idem essentiae', '(implied:) that which has the essence as something else besides it is not the same as the essence').
st_cite(esse_relativi_ad_aliud, 'esse relativi est ad aliud se habere, ut dicitur in praedicamentis', 'the essence of relation is the being referred to another, as the Philosopher says (Praedic. v)').
st_cite(esse_divinum_absolutum, 'quod repugnat perfectioni divini esse, quod est maxime absolutum et per se subsistens, ut supra ostensum est', 'which is repugnant to the perfection of the divine being, which is supremely absolute and self-subsisting, as was shown above').
st_cite(omnis_res_non_essentia_creatura, 'omnis res quae non est divina essentia, est creatura; sed relatio realiter competit Deo; si ergo non est divina essentia, erit creatura', 'everything which is not the divine essence is a creature; but relation really belongs to God; and if it is not the divine essence, it is a creature').
st_cite(adoretur_aequalitas, 'et ita ei non erit adoratio latriae exhibenda, contra quod in praefatione cantatur, ut in personis proprietas, et in maiestate adoretur aequalitas', 'and it cannot claim the adoration of latria; contrary to what is sung in the Preface: let us adore the distinction of the Persons, and the equality of their Majesty').
st_cite(relatio_in_deo_existens, '(implicitum:) relatio realiter existens in Deo est in Deo', '(implied:) a relation really existing in God is in God').
st_cite(quidquid_in_deo_est_eius_essentia, 'nihil enim est in Deo ut accidens in subiecto, sed quidquid est in Deo, est eius essentia; sic igitur ex ea parte qua relatio in rebus creatis habet esse accidentale in subiecto, relatio realiter existens in Deo habet esse essentiae divinae, idem omnino ei existens', 'for there is no accident in God; since all in Him is His essence; so, in so far as in creatures relation has accidental existence in the subject, relation really existing in God has the existence of the divine essence in no way distinct therefrom').

%   ================================================================
%   a.3  Utrum relationes quae sunt in Deo, realiter ab invicem
%        distinguantur.

conclusio(st(i, 28, 3), prop(a, a_relation_really_existing_in_god, really_distinct_from_its_opposite_relation)).
conclusio(st(i, 28, 3), prop(a, paternitas, really_distinct_from_its_opposite_relation)).

ratio(st(i, 28, 3), obj(1),
      [ ex(st(i, 28, 2)) - prop(a, paternitas, identical_in_reality_with_the_divine_essence),
        uni_et_eidem_eadem - prop(e, identical_in_reality_with_the_divine_essence, really_distinct_from_its_opposite_relation) ],
      prop(e, paternitas, really_distinct_from_its_opposite_relation)).
ratio(st(i, 28, 3), obj(2),
      [ secundum_nominis_rationem - prop(a, paternitas, distinguished_from_the_essence_only_by_the_ratio_of_the_name),
        sicut_bonitas_et_potentia - prop(e, distinguished_from_the_essence_only_by_the_ratio_of_the_name, really_distinct_from_its_opposite_relation) ],
      prop(e, paternitas, really_distinct_from_its_opposite_relation)).
ratio(st(i, 28, 3), obj(3),
      [ non_nisi_secundum_originem - prop(a, really_distinct_from_its_opposite_relation, distinct_by_origin_from_it),
        una_non_oritur_ex_alia - prop(e, paternitas, distinct_by_origin_from_it) ],
      prop(e, paternitas, really_distinct_from_its_opposite_relation)).
ratio(st(i, 28, 3), sed_contra,
      [ relatio_multiplicat_trinitatem - if(prop(e, paternitas, really_distinct_from_its_opposite_relation), prop(e, trinitas, real_and_not_of_reason_only)),
        sabelliani_erroris - prop(a, trinitas, real_and_not_of_reason_only) ],
      prop(a, paternitas, really_distinct_from_its_opposite_relation)).
%   What belongs to the ratio of relation is the respect of one to
%   another, by which it is relatively opposed; since relation is really
%   in God, so is opposition; and relative opposition includes
%   distinction.
ratio(st(i, 28, 3), respondeo,
      [ relatio_realiter_in_deo - prop(a, paternitas, a_relation_really_existing_in_god),
        realiter_oppositio - prop(a, a_relation_really_existing_in_god, really_opposed_relatively_to_another),
        oppositio_includit_distinctionem - prop(a, really_opposed_relatively_to_another, really_distinct_from_its_opposite_relation) ],
      prop(a, paternitas, really_distinct_from_its_opposite_relation)).

%   Ad 1: the axiom holds of things the same in reality and in ratio,
%   not of things that differ in ratio, as action and passion with
%   motion; paternity and filiation imply opposite respects.
solutio(st(i, 28, 3), 1, distinguo(uni_et_eidem_eadem, sensus(in_his_quae_sunt_idem_re_et_ratione), sensus(in_his_quae_differunt_ratione_et_oppositos_respectus_important))).
%   Ad 2: power and goodness imply no opposition in their ratio.
solutio(st(i, 28, 3), 2, distinguo(sicut_bonitas_et_potentia, sensus(in_his_quae_non_important_in_suis_rationibus_oppositionem), sensus(in_his_quae_important_oppositionem_relativam))).
%   Ad 3: relations, properly speaking, do not arise from one another,
%   but are taken by opposition according to the procession of one from
%   another.
solutio(st(i, 28, 3), 3, distinguo(una_non_oritur_ex_alia, sensus(proprie_loquendo_ut_relatio_oriatur_ex_relatione), sensus(ut_accipiuntur_per_oppositum_secundum_processionem_alicuius_ab_alio))).

st_cite(uni_et_eidem_eadem, 'quaecumque enim uni et eidem sunt eadem, sibi invicem sunt eadem; sed omnis relatio in Deo existens est idem secundum rem cum divina essentia', 'for things which are identified with the same are identified with each other; but every relation in God is really the same as the divine essence').
st_cite(secundum_nominis_rationem, 'sicut paternitas et filiatio secundum nominis rationem distinguuntur ab essentia divina, ita et bonitas et potentia', 'as paternity and filiation are by name distinguished from the divine essence, so likewise are goodness and power').
st_cite(sicut_bonitas_et_potentia, 'sed propter huiusmodi rationis distinctionem non est aliqua realis distinctio bonitatis et potentiae divinae; ergo neque paternitatis et filiationis', 'but this kind of logical distinction does not make any real distinction of the divine goodness and power; therefore neither does it make any real distinction of paternity and filiation').
st_cite(non_nisi_secundum_originem, 'in divinis non est distinctio realis nisi secundum originem', 'in God there is no real distinction but that of origin').
st_cite(una_non_oritur_ex_alia, 'sed una relatio non videtur oriri ex alia', 'but one relation does not seem to arise from another').
st_cite(relatio_multiplicat_trinitatem, 'dicit Boetius, in libro de Trin., quod substantia in divinis continet unitatem, relatio multiplicat Trinitatem; si ergo relationes non distinguuntur ab invicem realiter, non erit in divinis Trinitas realis, sed rationis tantum', 'Boethius says (De Trin.) that in God the substance contains the unity; and relation multiplies the trinity; hence, if the relations were not really distinguished from each other, there would be in God no real trinity, but only an ideal trinity').
st_cite(sabelliani_erroris, '(implicitum:) Trinitas est realis, non rationis tantum; aliter enim, quod est Sabelliani erroris', '(implied:) the Trinity is real, not ideal only; to deny it is the error of Sabellius').
st_cite(relatio_realiter_in_deo, '(implicitum:) paternitas est relatio realiter in Deo existens (I q.28 a.1)', '(implied:) paternity is a relation really existing in God (I q.28 a.1)').
st_cite(realiter_oppositio, 'de ratione autem relationis est respectus unius ad alterum, secundum quem aliquid alteri opponitur relative; cum igitur in Deo realiter sit relatio, ut dictum est, oportet quod realiter sit ibi oppositio', 'the idea of relation, however, necessarily means regard of one to another, according as one is relatively opposed to another; so as in God there is a real relation, there must also be a real opposition').
st_cite(oppositio_includit_distinctionem, 'relativa autem oppositio in sui ratione includit distinctionem; unde oportet quod in Deo sit realis distinctio, non quidem secundum rem absolutam, quae est essentia, sed secundum rem relativam', 'the very nature of relative opposition includes distinction; hence, there must be real distinction in God, not, indeed, according to that which is absolute, namely, essence, but according to that which is relative').

%   ================================================================
%   a.4  Utrum in Deo sint tantum quatuor relationes reales, scilicet
%        paternitas, filiatio, spiratio et processio.

conclusio(st(i, 28, 4), prop(e, god, having_more_than_four_real_relations)).
conclusio(st(i, 28, 4), prop(e, god, having_fewer_than_four_real_relations)).

ratio(st(i, 28, 4), obj(1),
      [ intelligentis_ad_intellectum - prop(a, god, having_real_relations_of_knower_to_known_and_willer_to_willed),
        neque_sub_praedictis - if(prop(a, god, having_real_relations_of_knower_to_known_and_willer_to_willed), prop(a, god, having_more_than_four_real_relations)) ],
      prop(a, god, having_more_than_four_real_relations)).
ratio(st(i, 28, 4), obj(2),
      [ secundum_processionem_intelligibilem - prop(a, god, having_real_relations_according_to_the_intelligible_procession_of_the_word),
        multiplicantur_in_infinitum - prop(a, having_real_relations_according_to_the_intelligible_procession_of_the_word, having_more_than_four_real_relations) ],
      prop(a, god, having_more_than_four_real_relations)).
ratio(st(i, 28, 4), obj(3),
      [ ideae_ab_aeterno - prop(a, god, having_eternal_ideas_distinguished_by_respect_to_things),
        multo_plures_relationes - prop(a, having_eternal_ideas_distinguished_by_respect_to_things, having_more_than_four_real_relations) ],
      prop(a, god, having_more_than_four_real_relations)).
ratio(st(i, 28, 4), obj(4),
      [ aequalitas_relatio_quaedam - prop(a, aequalitas_et_similitudo_in_deo, a_relation_in_god_from_eternity_besides_the_four),
        plures_ab_aeterno - if(prop(a, aequalitas_et_similitudo_in_deo, a_relation_in_god_from_eternity_besides_the_four), prop(a, god, having_more_than_four_real_relations)) ],
      prop(a, god, having_more_than_four_real_relations)).
ratio(st(i, 28, 4), obj(5),
      [ eadem_via_athenis_thebas - prop(a, paternitas, the_same_relation_as_filiation),
        non_sunt_quatuor - if(prop(a, paternitas, the_same_relation_as_filiation), prop(a, god, having_fewer_than_four_real_relations)) ],
      prop(a, god, having_fewer_than_four_real_relations)).
%   Real relation in God can be founded only on action, and not on an
%   action by which something proceeds outside Him; so only on the two
%   inward processions; according to each there are two opposed
%   relations, of the one proceeding and of the principle.
ratio(st(i, 28, 4), respondeo,
      [ relationes_secundum_processiones_intra - prop(a, god, having_real_relations_only_according_to_two_processions_each_giving_two_opposed_relations),
        secundum_quamlibet_duas_oppositas - prop(e, having_real_relations_only_according_to_two_processions_each_giving_two_opposed_relations, having_more_than_four_real_relations) ],
      prop(e, god, having_more_than_four_real_relations)).
ratio(st(i, 28, 4), respondeo(2),
      [ relationes_secundum_processiones_duae - prop(a, god, having_real_relations_only_according_to_two_processions_each_giving_two_opposed_relations),
        quatuor_nomina - prop(e, having_real_relations_only_according_to_two_processions_each_giving_two_opposed_relations, having_fewer_than_four_real_relations) ],
      prop(e, god, having_fewer_than_four_real_relations)).

%   Ad 1: in God intellect and understood, will and willed, are wholly
%   the same, so these relations are not real; the relation to the word
%   is real, as the word proceeds by intelligible action.
solutio(st(i, 28, 4), 1, distinguo(intelligentis_ad_intellectum, sensus(de_relatione_ad_verbum_ut_procedens_per_actionem_intelligibilem), sensus(de_relatione_ad_rem_intellectam_vel_volitam))).
%   Ad 2: in us intelligible relations are multiplied to infinity, by
%   many acts; not in God, who understands all by one act.
solutio(st(i, 28, 4), 2, distinguo(multiplicantur_in_infinitum, sensus(in_nobis), sensus(in_deo_qui_uno_actu_tantum_omnia_intelligit))).
%   Ad 3: the ideal respects are as understood by God: their plurality
%   means that God knows many relations, not that there are many in Him.
solutio(st(i, 28, 4), 3, distinguo(multo_plures_relationes, sensus(ut_deus_cognoscat_plures_relationes), sensus(ut_sint_plures_relationes_in_deo))).
%   Ad 4: equality and likeness in God are relations of reason only.
solutio(st(i, 28, 4), 4, distinguo(aequalitas_relatio_quaedam, sensus(de_relatione_rationis_tantum), sensus(de_relatione_reali))).
%   Ad 5: the way is the same either way, but the respects are diverse;
%   it could be concluded of something absolute, if it were midway.
solutio(st(i, 28, 4), 5, distinguo(eadem_via_athenis_thebas, sensus(de_aliquo_absoluto_medio_inter_patrem_et_filium), sensus(de_ipsis_respectibus_patris_ad_filium_et_e_converso))).

st_cite(intelligentis_ad_intellectum, 'est enim considerare in Deo relationes intelligentis ad intellectum, et volentis ad volitum, quae videntur esse relationes reales', 'it must be remembered that in God there exist the relations of the intelligent agent to the object understood; and of the one willing to the object willed; which are real relations').
st_cite(neque_sub_praedictis, 'neque sub praedictis continentur; non ergo sunt solum quatuor relationes reales in Deo', 'not comprised under those above specified; therefore there are not only four real relations in God').
st_cite(secundum_processionem_intelligibilem, 'relationes reales accipiuntur in Deo secundum processionem intelligibilem verbi', 'real relations in God are understood from the intelligible procession of the Word').
st_cite(multiplicantur_in_infinitum, 'sed relationes intelligibiles multiplicantur in infinitum, ut Avicenna dicit; ergo in Deo sunt infinitae relationes reales', 'but intelligible relations are infinitely multiplied, as Avicenna says; therefore in God there exists an infinite series of real relations').
st_cite(ideae_ab_aeterno, 'ideae sunt in Deo ab aeterno, ut supra dictum est; non autem distinguuntur ab invicem nisi secundum respectum ad res, ut supra dictum est', 'ideas in God are eternal, as shown above; and are only distinguished from each other by reason of their regard to things, as above stated').
st_cite(multo_plures_relationes, 'ergo in Deo sunt multo plures relationes aeternae', 'therefore in God there are many more eternal relations').
st_cite(aequalitas_relatio_quaedam, 'aequalitas et similitudo et identitas sunt relationes quaedam; et sunt in Deo ab aeterno', 'equality, and likeness, and identity are relations: and they are in God from eternity').
st_cite(plures_ab_aeterno, 'ergo plures relationes sunt ab aeterno in Deo, quam quae dictae sunt', 'therefore several more relations are eternal in God than the above named').
st_cite(eadem_via_athenis_thebas, 'secundum philosophum, in III Physic., eadem via est de Athenis ad Thebas, et de Thebis ad Athenas; ergo videtur quod pari ratione eadem sit relatio de patre ad filium, quae dicitur paternitas, et de filio ad patrem, quae dicitur filiatio', 'according to the Philosopher (Phys. iii), it is the same way from Athens to Thebes, as from Thebes to Athens; by the same way of reasoning there is the same relation from the Father to the Son, that of paternity, and from the Son to the Father, that of filiation').
st_cite(non_sunt_quatuor, 'et sic non sunt quatuor relationes in Deo', 'and thus there are not four relations in God').
st_cite(relationes_secundum_processiones_intra, 'relinquitur quod relationes reales in Deo non possunt accipi, nisi secundum actiones secundum quas est processio in Deo, non extra, sed intra; huiusmodi autem processiones sunt duae tantum, ut supra dictum est', 'it follows that real relations in God can be understood only in regard to those actions according to which there are internal, and not external, processions in God; these processions are two only, as above explained').
st_cite(secundum_quamlibet_duas_oppositas, 'secundum quamlibet autem processionem oportet duas accipere relationes oppositas, quarum una sit procedentis a principio, et alia ipsius principii', 'in each procession two opposite relations arise; one of which is the relation of the person proceeding from the principle; the other is the relation of the principle himself').
st_cite(relationes_secundum_processiones_duae, 'quarum una accipitur secundum actionem intellectus, quae est processio verbi; alia secundum actionem voluntatis, quae est processio amoris', 'one derived from the action of the intellect, the procession of the Word; and the other from the action of the will, the procession of love').
st_cite(quatuor_nomina, 'relatio autem principii generationis dicitur paternitas, relatio vero procedentis a principio dicitur filiatio; vocatur relatio principii huius processionis spiratio; relatio autem procedentis, processio', 'the relation of the principle of generation is called paternity; and the relation of the one proceeding from the principle is called filiation; the relation of the principle of this procession is called spiration; and the relation of the person proceeding is called procession').
