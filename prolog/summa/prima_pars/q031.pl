/*  summa/prima_pars/q031.pl -- I q.31, De his quae ad unitatem vel
    pluralitatem pertinent in divinis: the arguments of the four
    articles.

    "Trinity" signifies determinately the number of persons that
    plurality signifies indeterminately, so it is used of God, and the
    Trinity is in God (a.1).  "Other" (alius, masculine) implies only
    distinction of suppositum, so the Son is other than the Father,
    though not diverse, different, or alien, and not "another thing"
    (aliud) (a.2).  "Alone", taken syncategorematically, excludes every
    other suppositum from the predicate, and so can be joined to an
    essential term: "God alone is eternal" (a.3).  But joined to a
    personal term with a common predicate, in its proper sense it
    excludes another person (alium), and so is false: "the Father alone
    is God" (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in divinis sit Trinitas.

conclusio(st(i, 31, 1), prop(a, nomen_trinitatis, fittingly_said_of_god)).
conclusio(st(i, 31, 1), prop(a, trinitas, existing_in_god)).

ratio(st(i, 31, 1), obj(1),
      [ vel_substantiam_vel_relationem - prop(a, fittingly_said_of_god, a_name_signifying_substance_or_relation),
        trinitas_neutrum - prop(e, nomen_trinitatis, a_name_signifying_substance_or_relation) ],
      prop(e, nomen_trinitatis, fittingly_said_of_god)).
ratio(st(i, 31, 1), obj(2),
      [ nomen_collectivum - prop(a, nomen_trinitatis, a_collective_name),
        minima_unitas - prop(e, a_collective_name, fittingly_said_of_god) ],
      prop(e, nomen_trinitatis, fittingly_said_of_god)).
ratio(st(i, 31, 1), obj(3),
      [ omne_trinum_triplex - if(prop(a, trinitas, existing_in_god), prop(a, god, having_triplicity)),
        non_est_triplicitas - prop(e, god, having_triplicity) ],
      prop(e, trinitas, existing_in_god)).
ratio(st(i, 31, 1), obj(4),
      [ quidquid_in_unitate_essentiae - prop(a, existing_in_god, in_the_unity_of_the_divine_essence),
        tres_essentiales_unitates - if(prop(a, trinitas, in_the_unity_of_the_divine_essence), prop(a, god, having_three_essential_unities)),
        quod_est_haereticum_tres_unitates - prop(e, god, having_three_essential_unities) ],
      prop(e, trinitas, existing_in_god)).
ratio(st(i, 31, 1), obj(5),
      [ concretum_de_abstracto - if(prop(a, trinitas, existing_in_god), prop(a, trinitas, trine)),
        novem_res - prop(e, trinitas, trine) ],
      prop(e, trinitas, existing_in_god)).
ratio(st(i, 31, 1), sed_contra,
      [ trinitas_in_unitate_veneranda - prop(a, nomen_trinitatis, fittingly_said_of_god) ],
      prop(a, nomen_trinitatis, fittingly_said_of_god)).
%   "Trinity" signifies the determinate number of persons; as plurality
%   of persons is posited in God, so the name Trinity is to be used,
%   since it signifies determinately what plurality signifies
%   indeterminately.
ratio(st(i, 31, 1), respondeo,
      [ significat_determinate - prop(a, nomen_trinitatis, signifying_determinately_what_plurality_signifies_indeterminately),
        utendum_est_nomine_trinitatis - prop(a, signifying_determinately_what_plurality_signifies_indeterminately, fittingly_said_of_god) ],
      prop(a, nomen_trinitatis, fittingly_said_of_god)).
ratio(st(i, 31, 1), respondeo(2),
      [ determinatum_numerum_personarum - prop(a, trinitas, the_determinate_number_of_the_divine_persons),
        ponitur_pluralitas_personarum - prop(a, the_determinate_number_of_the_divine_persons, existing_in_god) ],
      prop(a, trinitas, existing_in_god)).
%   Ad 3: Trinity is said absolutely, the ternary number of persons;
%   triplicity signifies a proportion of inequality.
ratio(st(i, 31, 1), ad(3),
      [ trinitas_absolute_dicitur - prop(e, trinitas, a_proportion_of_inequality) ],
      prop(e, trinitas, a_proportion_of_inequality)).
%   Ad 4: in "the Trinity in unity" the numbered persons are placed in
%   the unity of nature, as supposita are in their nature; not the
%   number in the unity of essence, as if thrice one.
ratio(st(i, 31, 1), ad(4),
      [ personas_numeratas_in_unitate_naturae - prop(a, trinitas, in_the_unity_of_nature_as_supposita_in_their_nature) ],
      prop(a, trinitas, in_the_unity_of_nature_as_supposita_in_their_nature)).
%   Ad 5: "trine" implies a distinction in the supposita of that of
%   which it is said, so "the Trinity is trine" would give three
%   supposita of the Trinity.
ratio(st(i, 31, 1), ad(5),
      [ trinum_importat_distinctionem - prop(a, trine, implying_a_distinction_in_the_supposita_of_that_of_which_it_is_said) ],
      prop(a, trine, implying_a_distinction_in_the_supposita_of_that_of_which_it_is_said)).

%   Ad 1: "Trinity" signifies neither the essence (we cannot say "the
%   Father is the Trinity") nor the relations themselves, but the number
%   of persons related to one another; so by its name it is not
%   referred to another.
solutio(st(i, 31, 1), 1, distinguo(trinitas_neutrum, sensus(quod_non_significet_ipsam_essentiam_neque_ipsas_relationes), sensus(quod_non_significet_numerum_personarum_ad_invicem_relatarum_unius_essentiae))).
%   Ad 2: a collective name implies plurality of supposita and some
%   unity of order; in the Trinity there is besides unity of essence.
solutio(st(i, 31, 1), 2, distinguo(nomen_collectivum, sensus(quantum_ad_pluralitatem_suppositorum), sensus(quantum_ad_unitatem_ordinis_tantum))).
solutio(st(i, 31, 1), 3, distinguo(omne_trinum_triplex, sensus(si_trinitas_esset_proportio_inaequalitatis), sensus(cum_trinitas_significet_numerum_ternarium_absolute))).
solutio(st(i, 31, 1), 4, distinguo(tres_essentiales_unitates, sensus(si_numerus_poneretur_in_unitate_essentiae_quasi_ter_una), sensus(cum_personae_numeratae_ponantur_in_unitate_naturae))).
solutio(st(i, 31, 1), 5, distinguo(concretum_de_abstracto, sensus(in_nominibus_quae_non_important_distinctionem_suppositorum), sensus(in_nomine_trinum_quod_importat_distinctionem_suppositorum))).

st_cite(vel_substantiam_vel_relationem, 'omne enim nomen in divinis vel significat substantiam, vel relationem', 'every name in God signifies substance or relation').
st_cite(trinitas_neutrum, 'sed hoc nomen Trinitas non significat substantiam, praedicaretur enim de singulis personis; neque significat relationem, quia non dicitur secundum nomen ad aliud; ergo nomine Trinitatis non est utendum in divinis', 'but this name Trinity does not signify the substance; otherwise it would be predicated of each one of the persons: nor does it signify relation; for it does not express a name that refers to another; therefore the word Trinity is not to be applied to God').
st_cite(nomen_collectivum, 'hoc nomen Trinitas videtur esse nomen collectivum, cum significet multitudinem', 'this word trinity is a collective term, since it signifies multitude').
st_cite(minima_unitas, 'tale autem nomen non convenit in divinis, cum unitas importata per nomen collectivum sit minima unitas, in divinis autem est maxima unitas', 'but such a word does not apply to God; as the unity of a collective name is the least of unities, whereas in God there exists the greatest possible unity').
st_cite(omne_trinum_triplex, 'omne trinum est triplex', 'every trine is threefold').
st_cite(non_est_triplicitas, 'sed in Deo non est triplicitas, cum triplicitas sit species inaequalitatis; ergo nec Trinitas', 'but in God there is not triplicity; since triplicity is a kind of inequality; therefore neither is there trinity').
st_cite(quidquid_in_unitate_essentiae, 'quidquid est in Deo, est in unitate essentiae divinae, quia Deus est sua essentia', 'all that exists in God exists in the unity of the divine essence; because God is His own essence').
st_cite(tres_essentiales_unitates, 'si igitur Trinitas est in Deo, erit in unitate essentiae divinae; et sic in Deo erunt tres essentiales unitates', 'therefore, if Trinity exists in God, it exists in the unity of the divine essence; and thus in God there would be three essential unities').
st_cite(quod_est_haereticum_tres_unitates, 'quod est haereticum', 'which is heresy').
st_cite(concretum_de_abstracto, 'in omnibus quae dicuntur de Deo, concretum praedicatur de abstracto, deitas enim est Deus, et paternitas est pater', 'in all that is said of God, the concrete is predicated of the abstract, for Deity is God and paternity is the Father').
st_cite(novem_res, 'sed Trinitas non potest dici trina, quia sic essent novem res in divinis, quod est erroneum; ergo nomine Trinitatis non est utendum in divinis', 'but the Trinity cannot be called trine; otherwise there would be nine realities in God; which, of course, is erroneous; therefore the word trinity is not to be applied to God').
st_cite(trinitas_in_unitate_veneranda, 'Athanasius dicit, quod unitas in Trinitate, et Trinitas in unitate veneranda sit', 'Athanasius says: unity in Trinity; and Trinity in unity is to be revered').
st_cite(significat_determinate, 'hoc idem quod significat pluralitas indeterminate, significat hoc nomen Trinitas determinate', 'the same thing which plurality indicates in an indeterminate manner, the word trinity signifies in a determinate manner').
st_cite(utendum_est_nomine_trinitatis, 'sicut igitur ponitur pluralitas personarum in divinis, ita utendum est nomine Trinitatis', 'as, therefore, we admit plurality of persons in God, we can use the word trinity').
st_cite(determinatum_numerum_personarum, 'nomen Trinitatis in divinis significat determinatum numerum personarum', 'the name Trinity in God signifies the determinate number of persons').
st_cite(ponitur_pluralitas_personarum, 'sicut igitur ponitur pluralitas personarum in divinis', 'as, therefore, we admit plurality of persons in God').
st_cite(trinitas_absolute_dicitur, 'Trinitas absolute dicitur, significat enim numerum ternarium personarum; sed triplicitas significat proportionem inaequalitatis; et ideo non est in Deo triplicitas, sed Trinitas', 'Trinity is taken in an absolute sense; for it signifies the threefold number of persons; triplicity signifies a proportion of inequality; therefore in God there is not triplicity, but Trinity').
st_cite(personas_numeratas_in_unitate_naturae, 'cum ergo dicimus Trinitatem in unitate, non ponimus numerum in unitate essentiae, quasi sit ter una, sed personas numeratas ponimus in unitate naturae, sicut supposita alicuius naturae dicuntur esse in natura illa', 'when we say Trinity in unity, we do not place number in the unity of the essence, as if we meant three times one; but we place the persons numbered in the unity of nature; as the supposita of a nature are said to exist in that nature').
st_cite(trinum_importat_distinctionem, 'hoc quod dico trinum, importat distinctionem in suppositis illius de quo dicitur; et ideo non potest dici quod Trinitas sit trina, quia sequeretur quod tria essent supposita Trinitatis', 'the word trine imports a distinction in the supposita of that of which it is predicated; therefore we cannot say that the Trinity is trine; otherwise it follows that, if the Trinity be trine, there would be three supposita of the Trinity').

%   ================================================================
%   a.2  Utrum filius sit alius a patre.

conclusio(st(i, 31, 2), prop(a, filius, other_than_the_father)).
conclusio(st(i, 31, 2), prop(e, filius, alien_to_the_father)).
conclusio(st(i, 31, 2), prop(e, filius, diverse_from_the_father)).

ratio(st(i, 31, 2), obj(1),
      [ alius_relativum_diversitatis - prop(a, other_than_the_father, diverse_from_the_father),
        non_diversitatem_intelligere - prop(e, filius, diverse_from_the_father) ],
      prop(e, filius, other_than_the_father)).
ratio(st(i, 31, 2), obj(2),
      [ alii_aliquo_modo_differunt - prop(a, other_than_the_father, different_from_the_father),
        nec_substantiae_differentia - prop(e, filius, different_from_the_father) ],
      prop(e, filius, other_than_the_father)).
ratio(st(i, 31, 2), obj(3),
      [ ab_alio_alienum - prop(a, other_than_the_father, alien_to_the_father),
        nihil_alienum - prop(e, filius, alien_to_the_father) ],
      prop(e, filius, other_than_the_father)).
ratio(st(i, 31, 2), obj(4),
      [ alius_et_aliud_idem - if(prop(a, filius, other_than_the_father), prop(a, filius, another_thing_than_the_father)),
        non_aliud_pater_aliud_filius - prop(e, filius, another_thing_than_the_father) ],
      prop(e, filius, other_than_the_father)).
ratio(st(i, 31, 2), sed_contra,
      [ personaliter_alius - prop(a, filius, other_than_the_father) ],
      prop(a, filius, other_than_the_father)).
%   "Alius", taken in the masculine, implies only distinction of
%   suppositum; the Son is another suppositum of the divine nature, as
%   He is another person and another hypostasis.
ratio(st(i, 31, 2), respondeo,
      [ aliud_suppositum - prop(a, filius, another_suppositum_of_the_divine_nature_than_the_father),
        alius_masculine_distinctio_suppositi - prop(a, another_suppositum_of_the_divine_nature_than_the_father, other_than_the_father) ],
      prop(a, filius, other_than_the_father)).
%   To avoid taking away likeness, we must avoid the name "alien".
ratio(st(i, 31, 2), respondeo(2),
      [ ne_tollatur_similitudo - prop(a, filius, like_the_father),
        alienum_dissimile - prop(e, like_the_father, alien_to_the_father) ],
      prop(e, filius, alien_to_the_father)).
%   To avoid the error of Arius we must avoid the name of diversity,
%   lest the unity of essence be taken away: diversity requires
%   distinction of substance as essence (ad 1).
ratio(st(i, 31, 2), respondeo(3),
      [ ne_tollatur_unitas_essentiae - prop(a, filius, one_in_essence_with_the_father),
        diversitas_requirit_distinctionem_essentiae - prop(e, one_in_essence_with_the_father, diverse_from_the_father) ],
      prop(e, filius, diverse_from_the_father)).
%   Ad 4: the neuter signifies the common essence, the masculine a
%   determinate suppositum: the Father is other (alius) than the Son,
%   but not another thing (aliud).
ratio(st(i, 31, 2), ad(4),
      [ neutrum_genus_informe - prop(e, filius, another_thing_than_the_father) ],
      prop(e, filius, another_thing_than_the_father)).

%   Ad 1: "alius" is satisfied by distinction of substance as
%   hypostasis or person; diversity requires distinction of substance as
%   essence; so the Son is other, but not diverse.
solutio(st(i, 31, 2), 1, nego(alius_relativum_diversitatis)).
%   Ad 2: difference implies distinction of form, and in God there is
%   one form; Damascene uses "difference" for distinction.
solutio(st(i, 31, 2), 2, distinguo(alii_aliquo_modo_differunt, sensus(si_differentia_sumatur_pro_distinctione), sensus(cum_differentia_importet_distinctionem_formae))).
solutio(st(i, 31, 2), 3, nego(ab_alio_alienum)).
solutio(st(i, 31, 2), 4, nego(alius_et_aliud_idem)).

st_cite(alius_relativum_diversitatis, 'alius enim est relativum diversitatis substantiae; si igitur filius est alius a patre, videtur quod sit a patre diversus', 'other is a relative term implying diversity of substance; if, then, the Son is other than the Father, He must be different from the Father').
st_cite(non_diversitatem_intelligere, 'quod est contra Augustinum, VII de Trin., ubi dicit quod, cum dicimus tres personas, non diversitatem intelligere volumus', 'and this is contrary to what Augustine says (De Trin. vii), that when we speak of three persons, we do not mean to imply diversity').
st_cite(alii_aliquo_modo_differunt, 'quicumque sunt alii ab invicem, aliquo modo ab invicem differunt; si igitur filius est alius a patre, sequitur quod sit differens a patre', 'whatever things are other from one another, differ from one another in some way; therefore, if the Son is other than the Father, it follows that He differs from the Father').
st_cite(nec_substantiae_differentia, 'quod est contra Ambrosium, in I de fide, ubi ait, pater et filius deitate unum sunt, nec est ibi substantiae differentia, neque ulla diversitas', 'which is against what Ambrose says (De Fide i), that the Father and the Son are one in Godhead; nor is there any difference in substance between them, nor any diversity').
st_cite(ab_alio_alienum, 'ab alio alienum dicitur', 'the term alien is taken from alius (other)').
st_cite(nihil_alienum, 'sed filius non est alienus a patre, dicit enim Hilarius, in VII de Trin., quod in divinis personis nihil est diversum, nihil alienum, nihil separabile; ergo filius non est alius a patre', 'but the Son is not alien from the Father, for Hilary says (De Trin. vii) that in the divine persons there is nothing diverse, nothing alien, nothing separable; therefore the Son is not other than the Father').
st_cite(alius_et_aliud_idem, 'alius et aliud idem significant, sed sola generis consignificatione differunt; si ergo filius est alius a patre, videtur sequi quod filius sit aliud a patre', 'the terms other person and other thing have the same meaning, differing only in gender; so if the Son is another person from the Father, it follows that He is a thing apart from the Father').
st_cite(non_aliud_pater_aliud_filius, 'una est enim essentia patris et filii et spiritus sancti, in qua non est aliud pater, aliud filius, aliud spiritus sanctus (Augustinus, de fide ad Petrum)', 'there is one essence of the Father and Son and Holy Ghost, in which the Father is not one thing, the Son another, and the Holy Ghost another (Augustine, De Fide ad Petrum)').
st_cite(personaliter_alius, 'Augustinus dicit, in libro de fide ad Petrum, una est enim essentia patris et filii et spiritus sancti, in qua non est aliud pater, aliud filius, aliud spiritus sanctus; quamvis personaliter sit alius pater, alius filius, alius spiritus sanctus', 'Augustine says (De Fide ad Petrum): there is one essence of the Father and Son and Holy Ghost, in which the Father is not one thing, the Son another, and the Holy Ghost another; although the Father is one person, the Son another, and the Holy Ghost another').
st_cite(aliud_suppositum, 'unde convenienter dicere possumus quod filius est alius a patre, quia scilicet est aliud suppositum divinae naturae, sicut est alia persona, et alia hypostasis', 'therefore we can say that the Son is other than the Father, because He is another suppositum of the divine nature, as He is another person and another hypostasis').
st_cite(alius_masculine_distinctio_suppositi, 'hoc autem nomen alius, masculine sumptum, non importat nisi distinctionem suppositi', 'the term other, in the masculine sense, means only distinction of suppositum').
st_cite(ne_tollatur_similitudo, 'ne vero tollatur similitudo, vitandum est nomen alieni et discrepantis', 'lest we destroy similitude, we avoid the terms alien and discrepant').
st_cite(alienum_dissimile, 'alienum est quod est extraneum et dissimile; sed hoc non importatur cum dicitur alius (ad 3)', 'alien means what is extraneous and dissimilar; which is not expressed by the term other (ad 3)').
st_cite(ne_tollatur_unitas_essentiae, 'ad evitandum igitur errorem Arii, vitare debemus in divinis nomen diversitatis et differentiae, ne tollatur unitas essentiae', 'to avoid the Arian heresy we must shun the use of the terms diversity and difference in God, lest we take away the unity of essence').
st_cite(diversitas_requirit_distinctionem_essentiae, 'sed diversitas requirit distinctionem substantiae quae est essentia; et ideo non possumus dicere quod filius sit diversus a patre, licet sit alius (ad 1)', 'but diversity requires a distinct substance in the sense of essence; and so we cannot say that the Son is diverse from the Father, although He is another (ad 1)').
st_cite(neutrum_genus_informe, 'neutrum genus est informe, masculinum autem est formatum et distinctum; et ideo, quia in divinis distinctio est secundum personas, non autem secundum essentiam, dicimus quod pater est alius a filio, sed non aliud', 'the neuter gender is formless; whereas the masculine is formed and distinct; and so, because in God distinction is by the persons, and not by the essence, we say that the Father is other than the Son, but not something else').

%   ================================================================
%   a.3  Utrum dictio exclusiva solus sit addenda termino essentiali
%        in divinis.

conclusio(st(i, 31, 3), prop(a, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)).

ratio(st(i, 31, 3), obj(1),
      [ solus_qui_cum_alio_non_est - prop(a, dictio_solus, signifying_that_which_is_not_with_another),
        deus_cum_angelis - if(prop(a, dictio_solus, signifying_that_which_is_not_with_another), prop(e, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)) ],
      prop(e, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)).
ratio(st(i, 31, 3), obj(2),
      [ praedicari_de_qualibet_persona - prop(a, able_to_be_joined_to_an_essential_term_in_god, predicable_with_that_term_of_each_person),
        non_patrem_verum_deum_solum - prop(e, dictio_solus, predicable_with_that_term_of_each_person) ],
      prop(e, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)).
ratio(st(i, 31, 3), obj(3),
      [ aut_personalis_aut_essentialis - prop(a, able_to_be_joined_to_an_essential_term_in_god, joined_with_respect_to_a_personal_or_an_essential_predicate),
        neque_personalis_neque_essentialis - prop(e, dictio_solus, joined_with_respect_to_a_personal_or_an_essential_predicate) ],
      prop(e, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)).
ratio(st(i, 31, 3), sed_contra,
      [ regi_saeculorum_soli_deo - prop(a, dictio_solus, able_to_be_joined_to_an_essential_term_in_god) ],
      prop(a, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)).
%   Taken syncategorematically, "alone" orders the predicate to the
%   subject, excluding every other suppositum from fellowship in the
%   predicate; so nothing forbids joining it to an essential term:
%   "God alone is eternal".
ratio(st(i, 31, 3), respondeo,
      [ syncategorematica_excludit - prop(a, dictio_solus, excluding_every_other_suppositum_from_fellowship_in_the_predicate),
        nihil_prohibet_adiungere - prop(a, excluding_every_other_suppositum_from_fellowship_in_the_predicate, able_to_be_joined_to_an_essential_term_in_god) ],
      prop(a, dictio_solus, able_to_be_joined_to_an_essential_term_in_god)).
%   Ad 1: solitude is not taken away by the company of what is of
%   another nature, as one is alone in a garden with plants and animals.
ratio(st(i, 31, 3), ad(1),
      [ non_tollitur_solitudo - prop(e, consociatio_angelorum_et_animarum, excluding_solitude_from_god) ],
      prop(e, consociatio_angelorum_et_animarum, excluding_solitude_from_god)).

solutio(st(i, 31, 3), 1, nego(deus_cum_angelis)).
%   Ad 2: "alone" does not stand on the side of the predicate, taken
%   formally; it regards the suppositum, excluding another suppositum.
solutio(st(i, 31, 3), 2, distinguo(praedicari_de_qualibet_persona, sensus(de_his_quae_ponuntur_ex_parte_praedicati_formaliter), sensus(de_dictione_solus_quae_respicit_suppositum))).
%   Ad 3: "God alone is Father" is true of the person, false of the
%   relation only; "God alone creates" is true, and does not give "the
%   Father alone creates", since the exclusive word immobilizes its
%   term.
solutio(st(i, 31, 3), 3, distinguo(neque_personalis_neque_essentialis, sensus(si_pater_praedicet_relationem_tantum_et_fiat_descensus_sub_termino), sensus(si_pater_praedicet_personam_et_dictio_exclusiva_immobilitet_terminum))).

st_cite(solus_qui_cum_alio_non_est, 'secundum philosophum, in II Elench., solus est qui cum alio non est', 'according to the Philosopher (Elench. ii), he is alone who is not with another').
st_cite(deus_cum_angelis, 'sed Deus est cum Angelis et sanctis animabus; ergo non possumus dicere Deum solum', 'but God is with the angels and the souls of the saints; therefore we cannot say that God is alone').
st_cite(praedicari_de_qualibet_persona, 'quidquid adiungitur termino essentiali in divinis, potest praedicari de qualibet persona per se, et de omnibus simul; quia enim convenienter dicitur sapiens Deus, possumus dicere, pater est sapiens Deus, et Trinitas est sapiens Deus', 'whatever is joined to the essential term in God can be predicated of every person per se, and of all the persons together; for, as we can properly say that God is wise, we can say the Father is a wise God; and the Trinity is a wise God').
st_cite(non_patrem_verum_deum_solum, 'sed Augustinus, in VI de Trin., dicit, consideranda est illa sententia, qua dicitur non esse patrem verum Deum solum; ergo non potest dici solus Deus', 'but Augustine says (De Trin. vi): we must consider the opinion that the Father is not true God alone; therefore God cannot be said to be alone').
st_cite(aut_personalis_aut_essentialis, 'si haec dictio solus adiungitur termino essentiali, aut hoc erit respectu praedicati personalis, aut respectu praedicati essentialis', 'if this expression alone is joined to an essential term, it would be so joined as regards either the personal predicate or the essential predicate').
st_cite(neque_personalis_neque_essentialis, 'sed non respectu praedicati personalis, quia haec est falsa, solus Deus est pater, cum etiam homo sit pater; neque etiam respectu praedicati essentialis, quia si haec esset vera, solus Deus creat, videtur sequi quod haec esset vera, solus pater creat; haec autem est falsa, quia etiam filius est creator', 'but it cannot be as regards the personal predicate; as it is false to say, God alone is Father, since man also is a father; nor, again, can it be applied as regards the essential predicate; for, if it were true that God alone creates, it would follow that the Father alone creates; which is false, for the Son also creates').
st_cite(regi_saeculorum_soli_deo, 'dicitur I ad Tim. I, regi saeculorum immortali, invisibili, soli Deo', 'it is said (1 Tim. 1:17): to the King of ages, invisible, the only God').
st_cite(syncategorematica_excludit, 'dictio vero syncategorematica dicitur, quae importat ordinem praedicati ad subiectum; et similiter haec dictio solus, quia excludit omne aliud suppositum a consortio praedicati', 'a syncategorematical term imports the order of the predicate to the subject; and so too does the term alone, as excluding every other suppositum from the predicate').
st_cite(nihil_prohibet_adiungere, 'et per hunc modum nihil prohibet hanc dictionem solus adiungere alicui essentiali termino in divinis, inquantum excluduntur omnia alia a Deo a consortio praedicati, ut si dicamus, solus Deus est aeternus, quia nihil praeter Deum est aeternum', 'in this way nothing hinders the term alone being joined to any essential term in God, as excluding the predicate from all things but God; as if we said God alone is eternal, because nothing but God is eternal').
st_cite(non_tollitur_solitudo, 'non enim tollitur solitudo per associationem alicuius quod est extraneae naturae, dicitur enim aliquis solus esse in horto, quamvis sint ibi multae plantae et animalia; consociatio igitur Angelorum et animarum non excludit solitudinem absolutam a divinis', 'for solitude is not removed by association with anything of an extraneous nature; thus anyone is said to be alone in a garden, though many plants and animals are with him in the garden; so the companionship of angels and of souls does not take away absolute solitude from God').

%   ================================================================
%   a.4  Utrum dictio exclusiva possit adiungi termino personali, etiam
%        si praedicatum sit commune.

conclusio(st(i, 31, 4), prop(e, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).

ratio(st(i, 31, 4), obj(1),
      [ te_solum_deum_verum - prop(a, locutio_te_solum_deum_verum, said_to_the_father),
        solus_pater_deus_verus - if(prop(a, locutio_te_solum_deum_verum, said_to_the_father), prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)) ],
      prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).
ratio(st(i, 31, 4), obj(2),
      [ nemo_novit_filium - prop(a, locutio_nemo_novit_filium_nisi_pater, meaning_that_the_father_alone_knows_the_son),
        nosse_filium_commune - if(prop(a, locutio_nemo_novit_filium_nisi_pater, meaning_that_the_father_alone_knows_the_son), prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)) ],
      prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).
ratio(st(i, 31, 4), obj(3),
      [ non_excludit_de_intellectu - prop(e, an_exclusive_word, excluding_what_is_in_the_understanding_of_its_term),
        una_persona_in_intellectu_alterius - if(prop(e, an_exclusive_word, excluding_what_is_in_the_understanding_of_its_term), prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)) ],
      prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).
ratio(st(i, 31, 4), obj(4),
      [ tu_solus_altissimus - prop(a, cantus_tu_solus_altissimus, sung_by_the_church),
        cantatur_ab_ecclesia - if(prop(a, cantus_tu_solus_altissimus, sung_by_the_church), prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)) ],
      prop(i, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).
ratio(st(i, 31, 4), sed_contra,
      [ duas_expositivas - prop(e, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense) ],
      prop(e, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).
%   In its proper sense "alone" excludes from fellowship in the
%   predicate, and, as it regards the subject, rather another person
%   (alium) than another thing (aliud); so "the Father alone is God" is
%   false, since the Son is another than the Father, who is God.
ratio(st(i, 31, 4), respondeo,
      [ magis_ad_excludendum_alium - prop(a, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, excluding_another_person_from_the_predicate_in_its_proper_sense),
        filius_alius_qui_est_deus - prop(e, excluding_another_person_from_the_predicate_in_its_proper_sense, making_a_true_proposition_in_its_proper_sense) ],
      prop(e, an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, making_a_true_proposition_in_its_proper_sense)).
%   Ad 1: understood of the whole Trinity; or, if of the Father, the
%   other persons are not excluded, as "alone" excludes only aliud.
ratio(st(i, 31, 4), ad(1),
      [ non_excluduntur_aliae_personae - prop(a, locutio_te_solum_deum_verum, excluding_only_another_thing_and_not_another_person) ],
      prop(a, locutio_te_solum_deum_verum, excluding_only_another_thing_and_not_another_person)).
%   Ad 2: when something essential is said of the Father, the Son and
%   the Holy Ghost are not excluded.
ratio(st(i, 31, 4), ad(2),
      [ non_excluditur_filius - prop(a, locutio_nemo_novit_filium_nisi_pater, excluding_only_another_thing_and_not_another_person) ],
      prop(a, locutio_nemo_novit_filium_nisi_pater, excluding_only_another_thing_and_not_another_person)).
%   Ad 4: we do not say absolutely that the Son alone is Most High, but
%   that He alone is Most High with the Holy Ghost, in the glory of God
%   the Father.
ratio(st(i, 31, 4), ad(4),
      [ cum_spiritu_sancto_in_gloria - prop(a, cantus_tu_solus_altissimus, meaning_alone_most_high_with_the_holy_ghost_in_the_glory_of_the_father) ],
      prop(a, cantus_tu_solus_altissimus, meaning_alone_most_high_with_the_holy_ghost_in_the_glory_of_the_father)).

%   Ad 1: "Thee the only true God" is understood of the whole Trinity;
%   or, if of the Father, the other persons are not excluded, by the
%   unity of essence, "alone" excluding only another thing (aliud).
solutio(st(i, 31, 4), 1, distinguo(solus_pater_deus_verus, sensus(ut_solus_excludat_alias_personas), sensus(ut_solus_excludat_tantum_aliud_propter_unitatem_essentiae))).
%   Ad 2: likewise, when something essential is said of the Father, the
%   Son and Holy Ghost are not excluded; and "nemo" is taken for any
%   rational nature.
solutio(st(i, 31, 4), 2, distinguo(nosse_filium_commune, sensus(ut_excludantur_filius_et_spiritus_sanctus), sensus(ut_non_excludatur_filius_vel_spiritus_sanctus_propter_unitatem_essentiae))).
%   Ad 3: the exclusive word does not exclude what is in the
%   understanding of its term if it does not differ in suppositum, as
%   part and universal; the Son differs in suppositum from the Father.
solutio(st(i, 31, 4), 3, distinguo(non_excludit_de_intellectu, sensus(de_his_quae_non_differunt_secundum_suppositum_ut_pars_et_universale), sensus(de_his_quae_differunt_supposito_ut_filius_a_patre))).
solutio(st(i, 31, 4), 4, distinguo(cantatur_ab_ecclesia, sensus(si_diceretur_absolute_solum_filium_esse_altissimum), sensus(cum_dicatur_solus_altissimus_cum_spiritu_sancto_in_gloria_patris))).

st_cite(te_solum_deum_verum, 'dicit enim dominus, ad patrem loquens, Ioan. XVII, ut cognoscant te, solum Deum verum', 'our Lord, speaking to the Father, said: that they may know Thee, the only true God (Jn. 17:3)').
st_cite(solus_pater_deus_verus, 'ergo solus pater est Deus verus', 'therefore the Father alone is true God').
st_cite(nemo_novit_filium, 'Matth. XI dicitur, nemo novit filium nisi pater; quod idem significat ac si diceretur, solus pater novit filium', 'it is said (Mt. 11:27): no one knows the Son but the Father; which means that the Father alone knows the Son').
st_cite(nosse_filium_commune, 'sed nosse filium est commune; ergo idem quod prius', 'but to know the Son is common to the persons; therefore the same conclusion follows').
st_cite(non_excludit_de_intellectu, 'dictio exclusiva non excludit illud quod est de intellectu termini cui adiungitur, unde non excludit partem, neque universale', 'an exclusive term does not exclude what enters into the concept of the term to which it is joined; hence it does not exclude the part, nor the universal').
st_cite(una_persona_in_intellectu_alterius, 'sed una persona est in intellectu alterius, sicut pater in intellectu filii, et e converso; non ergo per hoc quod dicitur, solus pater est Deus, excluditur filius vel spiritus sanctus; et sic videtur haec locutio esse vera', 'but one person enters into the concept of another; as the Father into the concept of the Son, and conversely; therefore, when we say, the Father alone is God, we do not exclude the Son, nor the Holy Ghost; and so it seems that such a mode of speaking is true').
st_cite(tu_solus_altissimus, 'ab Ecclesia cantatur, tu solus altissimus, Iesu Christe', 'the Church sings: Thou alone art Most High, O Jesus Christ').
st_cite(cantatur_ab_ecclesia, '(implicitum:) quod ab Ecclesia cantatur, verum est; ergo dictio exclusiva adiungi potest termino personali cum praedicato communi', '(implied:) what the Church sings is true; therefore the exclusive term can be joined to a personal term with a common predicate').
st_cite(duas_expositivas, 'haec locutio, solus pater est Deus, habet duas expositivas, scilicet, pater est Deus, et, nullus alius a patre est Deus; sed haec secunda est falsa, quia filius alius est a patre, qui est Deus; ergo et haec est falsa, solus pater est Deus; et sic de similibus', 'this proposition the Father alone is God includes two assertions, namely, that the Father is God, and that no other besides the Father is God; but this second proposition is false, for the Son is another from the Father, and He is God; therefore this is false, the Father alone is God; and the same of the like sayings').
st_cite(magis_ad_excludendum_alium, 'secundum vero proprium sensum, excludit a consortio praedicati; sed quia haec dictio solus respicit proprie subiectum, magis se habet ad excludendum alium quam aliud', 'taken in its proper sense it excludes from fellowship in the predicate; but because this word alone properly regards the subject, it tends to exclude another person rather than other things').
st_cite(filius_alius_qui_est_deus, 'et sic haec propositio est falsa, si excludit alium masculine, quia filius est alius a patre; unde non est extendenda talis locutio, sed pie exponenda, sicubi inveniatur in authentica Scriptura', 'and in that sense the proposition is false if it excludes another person, for the Son is another person from the Father; hence such a way of speaking is not to be taken too literally, but it should be piously expounded, whenever we find it in an authentic work').
st_cite(non_excluduntur_aliae_personae, 'cum dicimus, te solum Deum verum, non intelligitur de persona patris, sed de tota Trinitate, ut Augustinus exponit; vel, si intelligatur de persona patris, non excluduntur aliae personae, propter essentiae unitatem, prout ly solus excludit tantum aliud', 'when we say, Thee the only true God, we do not understand it as referring to the person of the Father, but to the whole Trinity, as Augustine expounds; or, if understood of the person of the Father, the other persons are not excluded by reason of the unity of essence; in so far as the word only excludes another thing').
st_cite(non_excluditur_filius, 'cum enim aliquid essentiale dicitur de patre, non excluditur filius vel spiritus sanctus, propter essentiae unitatem', 'for when an essential term is applied to the Father, the Son or the Holy Ghost is not excluded, because of the unity of essence').
st_cite(cum_spiritu_sancto_in_gloria, 'non dicimus absolute quod solus filius sit altissimus, sed quod solus sit altissimus cum spiritu sancto, in gloria Dei patris', 'we do not say absolutely that the Son alone is Most High; but that He alone is Most High with the Holy Ghost, in the glory of God the Father').
