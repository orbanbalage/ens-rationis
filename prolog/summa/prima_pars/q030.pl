/*  summa/prima_pars/q030.pl -- I q.30, De pluralitate personarum in
    divinis: the arguments of the four articles.

    "Person" in God signifies relation as a thing subsisting in the
    divine nature, and there are several real relations: so there are
    several persons (a.1).  Real distinction among the relations is only
    by relative opposition: paternity and filiation, opposed, belong to
    two persons; spiration, opposed to neither, to both; procession to a
    third: so three persons only (a.2).  Numeral terms in God are taken
    from transcendental multitude, not from number as a species of
    quantity: they signify the things of which they are said and add
    only the negation of division (a.3).  "Person" is common to the
    three by a community of ratio, not as genus or species, but as a
    "vague individual" (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum sint plures personae in divinis.

conclusio(st(i, 30, 1), prop(a, god, having_several_persons)).

ratio(st(i, 30, 1), obj(1),
      [ sequitur_plures_substantiae - if(prop(a, god, having_several_persons), prop(a, god, having_several_substances)),
        quod_videtur_haereticum - prop(e, god, having_several_substances) ],
      prop(e, god, having_several_persons)).
ratio(st(i, 30, 1), obj(2),
      [ multo_minus_pluralitas_relationum - prop(e, a_plurality_of_relations, making_a_distinction_of_persons),
        non_alia_pluralitas_nisi_relationum - if(prop(e, a_plurality_of_relations, making_a_distinction_of_persons), prop(e, god, having_several_persons)) ],
      prop(e, god, having_several_persons)).
ratio(st(i, 30, 1), obj(3),
      [ in_quo_nullus_est_numerus - prop(e, god, having_number),
        pluralitas_importat_numerum - prop(a, having_several_persons, having_number) ],
      prop(e, god, having_several_persons)).
ratio(st(i, 30, 1), obj(4),
      [ ubi_numerus_totum_et_pars - prop(a, having_several_persons, having_whole_and_part),
        simplicitati_repugnat - prop(e, god, having_whole_and_part) ],
      prop(e, god, having_several_persons)).
ratio(st(i, 30, 1), sed_contra,
      [ alia_est_persona_patris_alia_filii - prop(a, god, having_several_persons) ],
      prop(a, god, having_several_persons)).
%   "Person" in God signifies relation as a thing subsisting in the
%   divine nature, and there are several real relations in God: so
%   several things subsisting in the divine nature, which is to be
%   several persons.
ratio(st(i, 30, 1), respondeo,
      [ plures_relationes_subsistentes - prop(a, god, having_several_things_subsisting_in_the_divine_nature),
        hoc_est_esse_plures_personas - prop(a, having_several_things_subsisting_in_the_divine_nature, having_several_persons) ],
      prop(a, god, having_several_persons)).
%   Ad 1: substance in the definition of person signifies the
%   suppositum, not the essence.
ratio(st(i, 30, 1), ad(1),
      [ substantia_ut_suppositum - prop(a, substantia_in_definitione_personae, signifying_the_suppositum_and_not_the_essence) ],
      prop(a, substantia_in_definitione_personae, signifying_the_suppositum_and_not_the_essence)).

solutio(st(i, 30, 1), 1, distinguo(sequitur_plures_substantiae, sensus(de_substantia_ut_significat_suppositum), sensus(de_substantia_ut_significat_essentiam))).
%   Ad 2: absolute properties in God do not subsist as several things,
%   and in creatures do not subsist; the relative properties in God
%   both subsist and are really distinct.
solutio(st(i, 30, 1), 2, distinguo(multo_minus_pluralitas_relationum, sensus(de_proprietatibus_quae_non_et_subsistunt_et_realiter_distinguuntur), sensus(de_proprietatibus_relativis_in_deo_quae_et_subsistunt_et_realiter_distinguuntur))).
%   Ad 3: from God is excluded every plurality of things said
%   absolutely, not the plurality of relations.
solutio(st(i, 30, 1), 3, distinguo(in_quo_nullus_est_numerus, sensus(de_pluralitate_absolute_dictorum), sensus(de_pluralitate_relationum))).
%   Ad 4: number taken absolutely is only in the intellect, and in
%   things numbered in creatures one is part of two; not so in God,
%   since the Father is as great as the whole Trinity.
solutio(st(i, 30, 1), 4, distinguo(ubi_numerus_totum_et_pars, sensus(de_numero_absoluto_vel_in_rebus_creatis_numeratis), sensus(de_numero_personarum_in_deo))).

st_cite(sequitur_plures_substantiae, 'persona enim est rationalis naturae individua substantia; si ergo sunt plures personae in divinis, sequitur quod sint plures substantiae', 'person is the individual substance of a rational nature; if then there are several persons in God, there must be several substances').
st_cite(quod_videtur_haereticum, 'quod videtur haereticum', 'which appears to be heretical').
st_cite(multo_minus_pluralitas_relationum, 'pluralitas proprietatum absolutarum non facit distinctionem personarum, neque in Deo neque in nobis, multo igitur minus pluralitas relationum', 'plurality of absolute properties does not make a distinction of persons, either in God, or in ourselves; much less therefore does a plurality of relations').
st_cite(non_alia_pluralitas_nisi_relationum, 'sed in Deo non est alia pluralitas nisi relationum, ut supra dictum est; ergo non potest dici quod in Deo sint plures personae', 'but in God there is no plurality but of relations; therefore it cannot be said that there are several persons in God').
st_cite(in_quo_nullus_est_numerus, 'Boetius dicit, de Deo loquens, quod hoc vere unum est, in quo nullus est numerus', 'Boethius says (De Trin. i), of God, this is truly one which has no number').
st_cite(pluralitas_importat_numerum, 'sed pluralitas importat numerum; ergo non sunt plures personae in divinis', 'but plurality implies number; therefore there are not several persons in God').
st_cite(ubi_numerus_totum_et_pars, 'ubicumque est numerus, ibi est totum et pars; si igitur in Deo sit numerus personarum, erit in Deo ponere totum et partem', 'where number is, there is whole and part; thus, if in God there exist a number of persons, there must be whole and part in God').
st_cite(simplicitati_repugnat, 'quod simplicitati divinae repugnat', 'which is inconsistent with the divine simplicity').
st_cite(alia_est_persona_patris_alia_filii, 'dicit Athanasius, alia est persona patris, alia filii, alia spiritus sancti; ergo pater et filius et spiritus sanctus sunt plures personae', 'Athanasius says: one is the person of the Father, another of the Son, another of the Holy Ghost; therefore the Father, and the Son, and the Holy Ghost are several persons').
st_cite(plures_relationes_subsistentes, 'ostensum est enim supra quod hoc nomen persona significat in divinis relationem, ut rem subsistentem in natura divina; supra autem habitum est quod sunt plures relationes reales in divinis; unde sequitur quod sint plures res subsistentes in divina natura', 'it was shown above that this word person signifies in God a relation as subsisting in the divine nature; it was also laid down that there are several real relations in God; hence it follows that there are also several realities subsistent in the divine nature').
st_cite(hoc_est_esse_plures_personas, 'et hoc est esse plures personas in divinis', 'which means that there are several persons in God').
st_cite(substantia_ut_suppositum, 'substantia non ponitur in definitione personae secundum quod significat essentiam, sed secundum quod significat suppositum, quod patet ex hoc quod additur individua', 'the word substance, which is signified in the definition of person as individual substance, means hypostasis, and not essence; which is clear from the fact that it is said individual').

%   ================================================================
%   a.2  Utrum sint plures personae quam tres in divinis.

conclusio(st(i, 30, 2), prop(e, god, having_more_than_three_persons)).
conclusio(st(i, 30, 2), prop(a, god, having_only_three_persons)).

ratio(st(i, 30, 2), obj(1),
      [ quatuor_sunt_relationes - prop(a, god, having_four_real_relations),
        pluralitas_secundum_proprietates - if(prop(a, god, having_four_real_relations), prop(a, god, having_more_than_three_persons)) ],
      prop(a, god, having_more_than_three_persons)).
ratio(st(i, 30, 2), obj(2),
      [ non_plus_differt_natura - if(prop(a, god, having_a_person_proceeding_by_way_of_will_besides_one_by_way_of_nature), prop(a, god, having_a_person_proceeding_by_way_of_intellect_besides_one_by_way_of_nature)),
        alia_per_modum_voluntatis - prop(a, god, having_a_person_proceeding_by_way_of_will_besides_one_by_way_of_nature),
        non_tantum_tres - if(prop(a, god, having_a_person_proceeding_by_way_of_intellect_besides_one_by_way_of_nature), prop(a, god, having_more_than_three_persons)) ],
      prop(a, god, having_more_than_three_persons)).
ratio(st(i, 30, 2), obj(3),
      [ excellentius_plures_operationes - if(prop(a, god, exceeding_every_creature_infinitely), prop(a, god, having_persons_proceeding_in_infinite_modes)),
        deus_in_infinitum_excedit - prop(a, god, exceeding_every_creature_infinitely),
        infinitae_personae - if(prop(a, god, having_persons_proceeding_in_infinite_modes), prop(a, god, having_more_than_three_persons)) ],
      prop(a, god, having_more_than_three_persons)).
ratio(st(i, 30, 2), obj(4),
      [ ex_infinita_bonitate_communicat - if(prop(a, spiritus_sanctus, having_infinite_goodness), prop(a, spiritus_sanctus, producing_a_divine_person)),
        in_spiritu_sancto_infinita_bonitas - prop(a, spiritus_sanctus, having_infinite_goodness),
        et_sic_in_infinitum - if(prop(a, spiritus_sanctus, producing_a_divine_person), prop(a, god, having_more_than_three_persons)) ],
      prop(a, god, having_more_than_three_persons)).
ratio(st(i, 30, 2), obj(5),
      [ sub_numero_mensuratum - prop(a, having_only_three_persons, having_persons_that_are_measured),
        immensus_pater - prop(e, god, having_persons_that_are_measured) ],
      prop(e, god, having_only_three_persons)).
ratio(st(i, 30, 2), sed_contra,
      [ tres_sunt_qui_testimonium_dant - prop(a, god, having_only_three_persons) ],
      prop(a, god, having_only_three_persons)).
%   Several persons are several subsisting relations, really distinct;
%   real distinction among the divine relations is only by relative
%   opposition: paternity and filiation belong to two persons,
%   spiration to both, procession to a third, the Holy Ghost.
ratio(st(i, 30, 2), respondeo,
      [ distinctio_in_ratione_oppositionis - prop(a, god, having_persons_only_as_relative_opposition_distinguishes_them),
        relinquitur_tantum_tres - prop(e, having_persons_only_as_relative_opposition_distinguishes_them, having_more_than_three_persons) ],
      prop(e, god, having_more_than_three_persons)).
ratio(st(i, 30, 2), respondeo(2),
      [ distinctio_in_ratione_oppositionis_2 - prop(a, god, having_persons_only_as_relative_opposition_distinguishes_them),
        tres_personas_patrem_et_filium - prop(a, having_persons_only_as_relative_opposition_distinguishes_them, having_only_three_persons) ],
      prop(a, god, having_only_three_persons)).
%   Ad 1: spiration belongs to both Father and Son, so it is a
%   relation but not a personal property.
ratio(st(i, 30, 2), ad(1),
      [ spiratio_non_separatur - prop(e, spiratio_communis, a_personal_property) ],
      prop(e, spiratio_communis, a_personal_property)).
%   Ad 2: what proceeds by way of intellect proceeds by likeness, as
%   what proceeds by way of nature; so the procession of the Word is
%   itself the generation by way of nature.
ratio(st(i, 30, 2), ad(2),
      [ verbum_secundum_rationem_similitudinis - prop(a, processio_verbi, a_procession_by_way_of_nature) ],
      prop(a, processio_verbi, a_procession_by_way_of_nature)).
%   Ad 3: man has more operations than other animals because his
%   perfection is by composition; in God in reality there is only one
%   operation, His essence.
ratio(st(i, 30, 2), ad(3),
      [ una_operatio_quae_est_essentia - prop(a, god, having_in_reality_only_one_operation_which_is_his_essence) ],
      prop(a, god, having_in_reality_only_one_operation_which_is_his_essence)).
%   Ad 4: the goodness of the Father and of the Holy Ghost is one; the
%   Holy Ghost has it as from another, and the opposition of relation
%   does not allow the relation of principle of a divine person to go
%   with His.
ratio(st(i, 30, 2), ad(4),
      [ oppositio_relationis_non_permittit - prop(e, spiritus_sanctus, producing_a_divine_person) ],
      prop(e, spiritus_sanctus, producing_a_divine_person)).

solutio(st(i, 30, 2), 1, distinguo(pluralitas_secundum_proprietates, sensus(si_omnis_relatio_esset_proprietas_personalis), sensus(cum_spiratio_conveniat_et_patri_et_filio))).
solutio(st(i, 30, 2), 2, nego(non_plus_differt_natura)).
solutio(st(i, 30, 2), 3, nego(excellentius_plures_operationes)).
solutio(st(i, 30, 2), 4, nego(ex_infinita_bonitate_communicat)).
%   Ad 5: determinate number, taken as simple number, is measured by
%   one; the number of the divine persons is not measured, as the three
%   have the same greatness.
solutio(st(i, 30, 2), 5, distinguo(sub_numero_mensuratum, sensus(de_numero_simplici_in_acceptione_intellectus), sensus(de_numero_rerum_in_divinis_personis))).

st_cite(quatuor_sunt_relationes, 'quatuor sunt relationes in divinis, ut supra dictum est, scilicet paternitas, filiatio, communis spiratio et processio', 'there are four relations in God as stated above, paternity, filiation, common spiration, and procession').
st_cite(pluralitas_secundum_proprietates, 'pluralitas enim personarum in divinis est secundum pluralitatem proprietatum relativarum, ut dictum est; ergo quatuor personae sunt in divinis', 'the plurality of persons in God arises from the plurality of the relative properties as stated above; therefore there are four persons in God').
st_cite(non_plus_differt_natura, 'non plus differt natura a voluntate in Deo, quam natura ab intellectu; sed in divinis est alia persona quae procedit per modum voluntatis, ut amor; et alia quae procedit per modum naturae, ut filius; ergo est etiam alia quae procedit per modum intellectus, ut verbum; et alia quae procedit per modum naturae, ut filius', 'the nature of God does not differ from His will more than from His intellect; but in God, one person proceeds from the will, as love; and another proceeds from His nature, as Son; therefore another proceeds from His intellect, as Word, besides the one who proceeds from His nature, as Son').
st_cite(alia_per_modum_voluntatis, 'in divinis est alia persona quae procedit per modum voluntatis, ut amor; et alia quae procedit per modum naturae, ut filius', 'in God, one person proceeds from the will, as love; and another proceeds from His nature, as Son').
st_cite(non_tantum_tres, 'et sic iterum sequitur quod non sunt tantum tres personae in divinis', 'thus again it follows that there are not only three persons in God').
st_cite(excellentius_plures_operationes, 'in rebus creatis quod excellentius est, plures habet operationes intrinsecas, sicut homo supra alia animalia habet intelligere et velle; ergo non solum est ibi persona procedens per modum voluntatis et per modum intellectus, sed infinitis aliis modis', 'the more perfect a creature is, the more interior operations it has; as a man has understanding and will beyond other animals; therefore in God not only is there a person proceeding from the will, and another from the intellect, but also in an infinite number of ways').
st_cite(deus_in_infinitum_excedit, 'sed Deus in infinitum excedit omnem creaturam', 'but God infinitely excels every creature').
st_cite(infinitae_personae, 'ergo sunt infinitae personae in divinis', 'therefore there are an infinite number of persons in God').
st_cite(ex_infinita_bonitate_communicat, 'ex infinita bonitate patris est, quod infinite seipsum communicet, producendo personam divinam; sed etiam in spiritu sancto est infinita bonitas; ergo spiritus sanctus producit divinam personam', 'it is from the infinite goodness of the Father that He communicates Himself infinitely in the production of a divine person; but also in the Holy Ghost is infinite goodness; therefore the Holy Ghost produces a divine person').
st_cite(in_spiritu_sancto_infinita_bonitas, 'sed etiam in spiritu sancto est infinita bonitas', 'but also in the Holy Ghost is infinite goodness').
st_cite(et_sic_in_infinitum, 'et illa aliam, et sic in infinitum', 'and that person another; and so to infinity').
st_cite(sub_numero_mensuratum, 'omne quod continetur sub determinato numero, est mensuratum, numerus enim mensura quaedam est', 'everything within a determinate number is measured, for number is a measure').
st_cite(immensus_pater, 'sed personae divinae sunt immensae, ut patet per Athanasium, immensus pater, immensus filius, immensus spiritus sanctus; non ergo sub numero ternario continentur', 'but the divine persons are immense, as we say in the Creed of Athanasius: the Father is immense, the Son is immense, the Holy Ghost is immense; therefore the persons are not contained within the number three').
st_cite(tres_sunt_qui_testimonium_dant, 'dicitur I Ioan. ult., tres sunt qui testimonium dant in caelo, pater, verbum et spiritus sanctus; quaerentibus autem, quid tres? respondetur, tres personae, ut Augustinus dicit; sunt igitur tres personae tantum in divinis', 'it is said: there are three who bear witness in heaven, the Father, the Word, and the Holy Ghost (1 Jn. 5:7); to those who ask, three what? we answer, with Augustine, three persons; therefore there are but only three persons in God').
st_cite(distinctio_in_ratione_oppositionis, 'plures personae sunt plures relationes subsistentes, ab invicem realiter distinctae; realis autem distinctio inter relationes divinas non est nisi in ratione oppositionis relativae', 'the several persons are the several subsisting relations really distinct from each other; but a real distinction between the divine relations can come only from relative opposition').
st_cite(relinquitur_tantum_tres, 'paternitas et filiatio ad duas personas ex necessitate pertinent; relinquitur ergo quod spiratio conveniat et personae patris et personae filii, et per consequens oportet quod conveniat processio alteri personae, quae dicitur persona spiritus sancti; relinquitur ergo tantum tres personas esse in divinis', 'paternity and filiation, as they are opposite relations, belong necessarily to two persons; it follows that spiration belongs to both the person of the Father and the person of the Son; consequently, procession belongs to the other person who is called the person of the Holy Ghost; hence it follows that only three persons exist in God').
st_cite(distinctio_in_ratione_oppositionis_2, 'realis autem distinctio inter relationes divinas non est nisi in ratione oppositionis relativae', 'a real distinction between the divine relations can come only from relative opposition').
st_cite(tres_personas_patrem_et_filium, 'relinquitur ergo tantum tres personas esse in divinis, scilicet patrem et filium et spiritum sanctum', 'hence it follows that only three persons exist in God, the Father, the Son, and the Holy Ghost').
st_cite(spiratio_non_separatur, 'licet sint quatuor relationes in divinis, tamen una earum, scilicet spiratio, non separatur a persona patris et filii, sed convenit utrique; et sic, licet sit relatio, non tamen dicitur proprietas, quia non convenit uni tantum personae, neque est relatio personalis, idest constituens personam', 'although there are four relations in God, one of them, spiration, is not separated from the person of the Father and of the Son, but belongs to both; thus, although it is a relation, it is not called a property, because it does not belong to only one person; nor is it a personal relation, that is, constituting a person').
st_cite(verbum_secundum_rationem_similitudinis, 'id quod procedit per modum intellectus, ut verbum, procedit secundum rationem similitudinis, sicut etiam id quod procedit per modum naturae, et ideo supra dictum est quod processio verbi divini est ipsa generatio per modum naturae', 'what proceeds by way of the intellect, as word, proceeds according to similitude, as also that which proceeds by way of nature; thus, as above explained, the procession of the divine Word is the very same as generation by way of nature').
st_cite(una_operatio_quae_est_essentia, 'homo, cum sit perfectior aliis animalibus, habet plures operationes intrinsecas quam alia animalia, quia eius perfectio est per modum compositionis; sed in Deo, secundum rem, non est nisi una operatio, quae est sua essentia', 'as man is more perfect than other animals, he has more intrinsic operations than other animals, because his perfection is something compounded; but in God there is only one real operation, His essence').
st_cite(oppositio_relationis_non_permittit, 'una et eadem bonitas patris est et spiritus sancti; oppositio autem relationis non permittit ut cum relatione spiritus sancti sit relatio principii respectu divinae personae, quia ipse procedit ab aliis personis quae in divinis esse possunt', 'the goodness of the Father is the same as that of the Holy Ghost; relative opposition does not allow the relation of the Holy Ghost to be coupled with the relation of principle of another divine person; because He Himself proceeds from all the other persons who are in God').

%   ================================================================
%   a.3  Utrum termini numerales ponant aliquid in divinis.

conclusio(st(i, 30, 3), prop(e, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).
conclusio(st(i, 30, 3), prop(a, a_numeral_term_said_of_god, signifying_the_things_of_which_it_is_said)).

ratio(st(i, 30, 3), obj(1),
      [ unitas_divina_essentia - prop(a, a_numeral_term_said_of_god, signifying_the_divine_essence),
        ergo_ponit_aliquid - prop(a, signifying_the_divine_essence, adding_something_positive_to_what_it_is_said_of) ],
      prop(a, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).
ratio(st(i, 30, 3), obj(2),
      [ termini_in_creaturis_ponunt - prop(a, a_numeral_term_said_of_creatures, adding_something_positive_to_what_it_is_said_of),
        eminentius_convenit_deo - if(prop(a, a_numeral_term_said_of_creatures, adding_something_positive_to_what_it_is_said_of), prop(a, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)) ],
      prop(a, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).
ratio(st(i, 30, 3), obj(3),
      [ circulatio_in_ratione - if(prop(e, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of), prop(a, a_numeral_term_said_of_god, removing_unity_by_plurality_and_plurality_by_unity)),
        quod_est_inconveniens_circulatio - prop(e, a_numeral_term_said_of_god, removing_unity_by_plurality_and_plurality_by_unity) ],
      prop(i, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).
%   Hilary and Ambrose: the names are brought in to remove, not to
%   posit.  St Thomas: the authorities do not sufficiently prove it, for
%   though plurality excludes solitude, and unity a plurality of gods,
%   it does not follow that these names signify only this (ad 3).
ratio(st(i, 30, 3), sed_contra,
      [ non_quantitatem_ponimus - prop(e, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of) ],
      prop(e, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).
conclusio_dicta(st(i, 30, 3), sed_contra, prop(e, a_numeral_term_said_of_god, signifying_the_things_of_which_it_is_said), ad(3)).
%   Numeral terms said of God are taken not from number as a species of
%   quantity, but from transcendental multitude, which adds nothing to
%   the many but the indivision of each, as the one convertible with
%   being adds only the negation of division.
ratio(st(i, 30, 3), respondeo,
      [ a_multitudine_transcendente - prop(a, a_numeral_term_said_of_god, taken_from_transcendental_multitude),
        nihil_addunt_nisi_negationem - prop(e, taken_from_transcendental_multitude, adding_something_positive_to_what_it_is_said_of) ],
      prop(e, a_numeral_term_said_of_god, adding_something_positive_to_what_it_is_said_of)).
ratio(st(i, 30, 3), respondeo(2),
      [ a_multitudine_transcendente_2 - prop(a, a_numeral_term_said_of_god, taken_from_transcendental_multitude),
        significant_illa_de_quibus_dicuntur - prop(a, taken_from_transcendental_multitude, signifying_the_things_of_which_it_is_said) ],
      prop(a, a_numeral_term_said_of_god, signifying_the_things_of_which_it_is_said)).
%   Ad 3: one does not remove multitude, but division, which is prior
%   in ratio; multitude removes the division of each of its units.
ratio(st(i, 30, 3), ad(3),
      [ unum_remotivum_divisionis - prop(a, a_numeral_term_said_of_god, removing_division_and_not_unity_or_multitude) ],
      prop(a, a_numeral_term_said_of_god, removing_division_and_not_unity_or_multitude)).

%   Ad 1: one and multitude, being transcendental, can stand in God
%   for substance or for relation, as befits what they are joined to,
%   yet add of their own signification a negation of division.
solutio(st(i, 30, 3), 1, distinguo(unitas_divina_essentia, sensus(ut_unum_stet_pro_substantia_vel_relatione_cui_adiungitur), sensus(ut_unum_ex_propria_significatione_addat_aliquid_supra_essentiam))).
%   Ad 2: the multitude that posits something in creatures is a species
%   of quantity, which is not transferred to God.
solutio(st(i, 30, 3), 2, distinguo(termini_in_creaturis_ponunt, sensus(de_multitudine_quae_est_species_quantitatis), sensus(de_multitudine_transcendente))).
solutio(st(i, 30, 3), 3, nego(circulatio_in_ratione)).

st_cite(unitas_divina_essentia, 'unitas enim divina est eius essentia; sed omnis numerus est unitas repetita; ergo omnis terminus numeralis in divinis significat essentiam', 'the divine unity is the divine essence; but every number is unity repeated; therefore every numeral term in God signifies the essence').
st_cite(ergo_ponit_aliquid, 'ergo ponit aliquid in Deo', 'and therefore it signifies something positive in God').
st_cite(termini_in_creaturis_ponunt, 'sed termini numerales in creaturis aliquid ponunt', 'but numeral terms denote something positive in creatures').
st_cite(eminentius_convenit_deo, 'quidquid dicitur de Deo et creaturis, eminentius convenit Deo quam creaturis; ergo multo magis in Deo', 'whatever is said of God and of creatures, belongs to God in a more eminent manner than to creatures; therefore much more so in God').
st_cite(circulatio_in_ratione, 'si termini numerales non ponunt aliquid in divinis, sed inducuntur ad removendum tantum, ut per pluralitatem removeatur unitas, et per unitatem pluralitas; sequitur quod sit circulatio in ratione, confundens intellectum et nihil certificans', 'if numeral terms do not denote anything positive in God, and are introduced simply to remove something, as plurality is employed to remove unity, and unity to remove plurality; it follows that a vicious circle results, confusing the mind and obscuring the truth').
st_cite(quod_est_inconveniens_circulatio, 'quod est inconveniens; relinquitur ergo quod termini numerales aliquid ponunt in divinis', 'and this ought not to be; therefore it must be said that numeral terms denote something positive in God').
st_cite(non_quantitatem_ponimus, 'Hilarius dicit, sustulit singularitatis ac solitudinis intelligentiam professio consortii, quod est professio pluralitatis; et Ambrosius dicit, cum unum Deum dicimus, unitas pluralitatem excludit deorum, non quantitatem in Deo ponimus; ex quibus videtur quod huiusmodi nomina sunt inducta in divinis ad removendum, non ad ponendum aliquid', 'Hilary says (De Trin. iv): if we admit companionship, that is, plurality, we exclude the idea of oneness and of solitude; and Ambrose says (De Fide i): when we say one God, unity excludes plurality of gods, and does not imply quantity in God; hence we see that these terms are applied to God in order to remove something; and not to denote anything positive').
st_cite(a_multitudine_transcendente, 'nos autem dicimus quod termini numerales, secundum quod veniunt in praedicationem divinam, non sumuntur a numero qui est species quantitatis, sed sumuntur a multitudine secundum quod est transcendens', 'we say that numeral terms predicated of God are not derived from number, a species of quantity, but from multitude as a transcendental').
st_cite(nihil_addunt_nisi_negationem, 'termini ergo numerales significant in divinis illa de quibus dicuntur, et super hoc nihil addunt nisi negationem', 'hence numeral terms in God signify the things of which they are said, and beyond this they add negation only').
st_cite(a_multitudine_transcendente_2, 'termini numerales non sumuntur a numero qui est species quantitatis, sed sumuntur a multitudine secundum quod est transcendens', 'numeral terms are not derived from number, a species of quantity, but from multitude as a transcendental').
st_cite(significant_illa_de_quibus_dicuntur, 'cum dicimus, personae sunt plures, significantur illae personae, et indivisio circa unamquamque earum', 'when we say the persons are many, we signify those persons, and their individual undividedness').
st_cite(unum_remotivum_divisionis, 'unum non est remotivum multitudinis, sed divisionis, quae est prior, secundum rationem, quam unum vel multitudo; multitudo autem non removet unitatem, sed removet divisionem circa unumquodque eorum ex quibus constat multitudo', 'one does not exclude multitude, but division, which logically precedes one or multitude; multitude does not remove unity, but division from each of the individuals which compose the multitude').

%   ================================================================
%   a.4  Utrum hoc nomen persona possit esse commune tribus personis.

conclusio(st(i, 30, 4), prop(a, nomen_personae, common_to_the_three_persons)).

ratio(st(i, 30, 4), obj(1),
      [ nihil_commune_nisi_essentia - prop(a, common_to_the_three_persons, signifying_the_essence_directly),
        non_significat_essentiam_in_recto - prop(e, nomen_personae, signifying_the_essence_directly) ],
      prop(e, nomen_personae, common_to_the_three_persons)).
ratio(st(i, 30, 4), obj(2),
      [ commune_opponitur_incommunicabili - prop(e, signifying_something_incommunicable, common_to_the_three_persons),
        de_ratione_personae_incommunicabilis - prop(a, nomen_personae, signifying_something_incommunicable) ],
      prop(e, nomen_personae, common_to_the_three_persons)).
ratio(st(i, 30, 4), obj(3),
      [ aut_secundum_rem_aut_secundum_rationem - prop(a, common_to_the_three_persons, common_either_in_reality_or_as_a_universal),
        neque_res_neque_universale - prop(e, nomen_personae, common_either_in_reality_or_as_a_universal) ],
      prop(e, nomen_personae, common_to_the_three_persons)).
ratio(st(i, 30, 4), sed_contra,
      [ commune_est_eis_id_quod_est_persona - prop(a, nomen_personae, common_to_the_three_persons) ],
      prop(a, nomen_personae, common_to_the_three_persons)).
%   "Person" is not imposed to signify the individual on the part of
%   the nature, but the thing subsisting in such a nature; and it is
%   common in ratio to all the divine persons that each subsists in the
%   divine nature, distinct from the others.
ratio(st(i, 30, 4), respondeo,
      [ rem_subsistentem_in_tali_natura - prop(a, nomen_personae, signifying_a_thing_subsisting_in_a_nature_distinct_from_others),
        commune_secundum_rationem - prop(a, signifying_a_thing_subsisting_in_a_nature_distinct_from_others, common_to_the_three_persons) ],
      prop(a, nomen_personae, common_to_the_three_persons)).

%   Ad 1: the argument proceeds of a community of reality.
solutio(st(i, 30, 4), 1, distinguo(nihil_commune_nisi_essentia, sensus(de_communitate_rei), sensus(de_communitate_rationis))).
%   Ad 2: though a person is incommunicable, the very mode of existing
%   incommunicably can be common to many.
solutio(st(i, 30, 4), 2, distinguo(commune_opponitur_incommunicabili, sensus(de_ipsa_persona_quae_est_incommunicabilis), sensus(de_modo_existendi_incommunicabiliter_qui_pluribus_communis_esse_potest))).
%   Ad 3: a community of ratio, not of reality, need not be that of
%   genus or species: not even in men is the community of person that
%   of genus or species; and the divine persons have one being.
solutio(st(i, 30, 4), 3, distinguo(aut_secundum_rem_aut_secundum_rationem, sensus(si_communitas_rationis_esset_semper_generis_vel_speciei), sensus(cum_communitas_rationis_sit_ut_individui_vagi))).

st_cite(nihil_commune_nisi_essentia, 'nihil enim est commune tribus personis nisi essentia', 'nothing is common to the three persons but the essence').
st_cite(non_significat_essentiam_in_recto, 'sed hoc nomen persona non significat essentiam in recto; ergo non est commune tribus', 'but this name person does not signify the essence directly; therefore it is not common to all three').
st_cite(commune_opponitur_incommunicabili, 'commune opponitur incommunicabili', 'the common is the opposite to the incommunicable').
st_cite(de_ratione_personae_incommunicabilis, 'sed de ratione personae est quod sit incommunicabilis, ut patet ex definitione Ricardi de s. Victore supra posita; ergo hoc nomen persona non est commune tribus', 'but the very meaning of person is that it is incommunicable; as appears from the definition given by Richard of St. Victor; therefore this word person is not common to all the three').
st_cite(aut_secundum_rem_aut_secundum_rationem, 'si est commune tribus, aut ista communitas attenditur secundum rem, aut secundum rationem', 'if the name person is common to the three, it is common either really, or logically').
st_cite(neque_res_neque_universale, 'sed non secundum rem, quia sic tres personae essent una persona; nec iterum secundum rationem tantum, quia sic persona esset universale, in divinis autem non est universale et particulare, neque genus neque species', 'but it is not so really; otherwise the three persons would be one person; nor again is it so logically; otherwise person would be a universal; but in God there is neither universal nor particular; neither genus nor species').
st_cite(commune_est_eis_id_quod_est_persona, 'dicit Augustinus, VII de Trin., quod cum quaereretur, quid tres? responsum est, tres personae; quia commune est eis id quod est persona', 'Augustine says (De Trin. vii) that when we ask, three what? we say, three persons, because what a person is, is common to them').
st_cite(rem_subsistentem_in_tali_natura, 'hoc autem nomen persona non est impositum ad significandum individuum ex parte naturae, sed ad significandum rem subsistentem in tali natura', 'this name person is not given to signify the individual on the part of the nature, but the reality subsisting in that nature').
st_cite(commune_secundum_rationem, 'hoc autem est commune secundum rationem omnibus personis divinis, ut unaquaeque earum subsistat in natura divina distincta ab aliis; et sic hoc nomen persona, secundum rationem, est commune tribus personis divinis', 'now this is common in idea to the divine persons, that each of them subsists distinctly from the others in the divine nature; and thus this name person is common in idea to the three divine persons').
