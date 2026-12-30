/*  summa/prima_pars/q036.pl -- I q.36, De persona spiritus sancti:
    the arguments of the four articles.

    The procession by way of love has no proper name, so neither has
    the person so proceeding; Scripture has accommodated to Him the name
    "Holy Ghost", fitting both from its community and from its
    signification, impulse and holiness (a.1).  The divine persons are
    distinguished only by opposed relations of origin; so either the Son
    is from the Holy Ghost, which none says, or the Holy Ghost is from
    the Son, which we confess (a.2).  As the Son has from the Father
    that the Holy Ghost proceeds from Him, the Father spirates through
    the Son (a.3).  The Father and the Son are one in all wherein
    relative opposition does not distinguish them, and they are not
    opposed in being principle of the Holy Ghost: so they are one
    principle of the Holy Ghost (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum hoc nomen spiritus sanctus sit proprium nomen alicuius
%        divinae personae.

conclusio(st(i, 36, 1), prop(a, nomen_spiritus_sancti, properly_the_name_of_a_divine_person)).

ratio(st(i, 36, 1), obj(1),
      [ nullum_commune_proprium - prop(e, common_to_the_three_persons, properly_the_name_of_a_divine_person),
        spiritus_commune_tribus - prop(a, nomen_spiritus_sancti, common_to_the_three_persons) ],
      prop(e, nomen_spiritus_sancti, properly_the_name_of_a_divine_person)).
ratio(st(i, 36, 1), obj(2),
      [ nomina_ad_aliquid - prop(a, properly_the_name_of_a_divine_person, said_relatively_in_god),
        spiritus_non_ad_aliquid - prop(e, nomen_spiritus_sancti, said_relatively_in_god) ],
      prop(e, nomen_spiritus_sancti, properly_the_name_of_a_divine_person)).
ratio(st(i, 36, 1), obj(3),
      [ non_filius_huius - prop(e, said_as_belonging_to_this_or_that_man, properly_the_name_of_a_divine_person),
        spiritus_huius_hominis - prop(a, nomen_spiritus_sancti, said_as_belonging_to_this_or_that_man) ],
      prop(e, nomen_spiritus_sancti, properly_the_name_of_a_divine_person)).
ratio(st(i, 36, 1), sed_contra,
      [ tres_qui_testimonium_dant - prop(a, nomen_spiritus_sancti, naming_one_of_the_three_who_give_testimony_in_heaven),
        tres_personae - prop(a, naming_one_of_the_three_who_give_testimony_in_heaven, properly_the_name_of_a_divine_person) ],
      prop(a, nomen_spiritus_sancti, properly_the_name_of_a_divine_person)).
%   The procession by way of love has no proper name, nor the person so
%   proceeding; but as "procession" and "spiration" are accommodated to
%   signify the relations, so "Holy Ghost" is accommodated by Scripture
%   to signify the person proceeding by way of love.
ratio(st(i, 36, 1), respondeo,
      [ accommodatum_ex_usu_scripturae - prop(a, nomen_spiritus_sancti, accommodated_to_signify_the_person_proceeding_by_way_of_love),
        convenienter_nominatur - prop(a, accommodated_to_signify_the_person_proceeding_by_way_of_love, properly_the_name_of_a_divine_person) ],
      prop(a, nomen_spiritus_sancti, properly_the_name_of_a_divine_person)).

%   Ad 1: taken as two words, "holy spirit" is common to the Trinity:
%   "spirit" signifies the immateriality of the divine substance,
%   "holy" the purity of the divine goodness; taken as one word, it is
%   accommodated by the Church's usage to one person.
solutio(st(i, 36, 1), 1, distinguo(spiritus_commune_tribus, sensus(prout_sumitur_in_virtute_duarum_dictionum), sensus(in_vi_unius_dictionis_ex_usu_ecclesiae))).
%   Ad 2: though not said relatively, it is put for a relative, being
%   accommodated to signify a person distinguished by relation alone;
%   and a relation may be understood if "spiritus" is taken as
%   "spiratus".
solutio(st(i, 36, 1), 2, distinguo(nomina_ad_aliquid, sensus(prout_nomen_relative_dicitur_vel_pro_relativo_ponitur), sensus(prout_nomen_secundum_modum_significandi_relative_dicitur))).
%   Ad 3: in "Son" only the relation of what is from a principle is
%   understood; in "Father", and in "Spirit" as implying a moving force,
%   the relation of principle; no creature is principle of a divine
%   person, but conversely: so "our Father", "our Spirit", not "our
%   Son".
solutio(st(i, 36, 1), 3, distinguo(non_filius_huius, sensus(de_nominibus_quae_important_solam_relationem_eius_qui_est_a_principio), sensus(de_nominibus_quae_important_relationem_principii_ut_pater_et_spiritus))).

st_cite(nullum_commune_proprium, 'nullum enim nomen commune tribus personis, est proprium alicuius personae', 'no name which is common to the three persons is the proper name of any one of them').
st_cite(spiritus_commune_tribus, 'sed hoc nomen spiritus sanctus est commune tribus personis; ostendit enim Hilarius, VIII de Trin., in spiritu Dei aliquando significari patrem; aliquando significari filium; aliquando spiritum sanctum; ergo hoc nomen spiritus sanctus non est proprium alicuius divinae personae', 'but this name of Holy Ghost is common to the three persons; for Hilary (De Trin. viii) shows that the Spirit of God sometimes means the Father, sometimes the Son, sometimes the Holy Ghost; therefore this name Holy Ghost is not the proper name of any of the divine persons').
st_cite(nomina_ad_aliquid, 'nomina divinarum personarum ad aliquid dicuntur, ut Boetius dicit, in libro de Trin.', 'the names of the divine persons are relative terms, as Boethius says (De Trin.)').
st_cite(spiritus_non_ad_aliquid, 'sed hoc nomen spiritus sanctus non dicitur ad aliquid; ergo hoc nomen non est proprium divinae personae', 'but this name Holy Ghost is not a relative term; therefore this name is not the proper name of a divine person').
st_cite(non_filius_huius, 'quia filius est nomen alicuius divinae personae, non potest dici filius huius vel illius', 'because the Son is the name of a divine person, He cannot be called the Son of this or of that').
st_cite(spiritus_huius_hominis, 'dicitur autem spiritus huius vel illius hominis; ut enim habetur Num. XI, dixit dominus ad Moysen, auferam de spiritu tuo, tradamque eis; ergo spiritus sanctus non videtur esse proprium nomen alicuius divinae personae', 'but the spirit is spoken of as of this or that man, as appears in the words, The Lord said to Moses, I will take of thy spirit and will give to them (Num. 11:17); therefore Holy Ghost does not seem to be the proper name of a divine person').
st_cite(tres_qui_testimonium_dant, 'dicitur I Ioan. ult., tres sunt qui testimonium dant in caelo, pater, verbum et spiritus sanctus', 'it is said (1 John 5:7): there are three who bear witness in heaven, the Father, the Word, and the Holy Ghost').
st_cite(tres_personae, 'ut autem Augustinus dicit, VII de Trin., cum quaeritur, quid tres? Dicimus, tres personae; ergo spiritus sanctus est nomen divinae personae', 'as Augustine says (De Trin. vii, 4): when we ask, three what? we say, three persons; therefore the Holy Ghost is the name of a divine person').
st_cite(accommodatum_ex_usu_scripturae, 'ita ad significandum divinam personam quae procedit per modum amoris, accommodatum est, ex usu Scripturae, hoc nomen spiritus sanctus', 'so to signify the divine person, Who proceeds by way of love, this name Holy Ghost is by the use of scriptural speech accommodated to Him').
st_cite(convenienter_nominatur, 'cum sint duae processiones in divinis, altera earum, quae est per modum amoris, non habet proprium nomen; propter quod et nomen personae hoc modo procedentis, eadem ratione, non habet proprium nomen; quia igitur persona divina procedit per modum amoris quo Deus amatur, convenienter spiritus sanctus nominatur', 'while there are two processions in God, one of these, the procession of love, has no proper name of its own; hence the person proceeding in that manner has not a proper name; because the divine person proceeds by way of the love whereby God is loved, that person is most properly named the Holy Ghost').

%   ================================================================
%   a.2  Utrum spiritus sanctus procedat a filio.

conclusio(st(i, 36, 2), prop(a, spiritus_sanctus, proceeding_from_the_son)).

ratio(st(i, 36, 2), obj(1),
      [ dionysius_non_audendum_dicere - if(prop(e, spiritus_sanctus, said_in_holy_scripture_to_proceed_from_the_son), prop(e, spiritus_sanctus, proceeding_from_the_son)),
        a_filio_non_exprimitur_in_scriptura - prop(e, spiritus_sanctus, said_in_holy_scripture_to_proceed_from_the_son) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), obj(2),
      [ symbolum_constantinopolitanum - prop(a, spiritus_sanctus, confessed_in_the_creed_of_constantinople_as_proceeding_from_the_father_without_mention_of_the_son),
        non_debuit_addi - if(prop(a, spiritus_sanctus, confessed_in_the_creed_of_constantinople_as_proceeding_from_the_father_without_mention_of_the_son), prop(e, spiritus_sanctus, proceeding_from_the_son)) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), obj(3),
      [ damascenus_ex_filio_non_dicimus - if(prop(e, spiritus_sanctus, said_by_damascene_to_be_from_the_son), prop(e, spiritus_sanctus, proceeding_from_the_son)),
        damascenus_non_dicit - prop(e, spiritus_sanctus, said_by_damascene_to_be_from_the_son) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), obj(4),
      [ nihil_procedit_a_quo_quiescit - prop(e, resting_in_the_son, proceeding_from_the_son),
        quiescit_in_filio - prop(a, spiritus_sanctus, resting_in_the_son) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), obj(5),
      [ spiritus_non_a_verbo - if(prop(a, filius, proceeding_as_word), prop(e, spiritus_sanctus, proceeding_from_the_son)),
        filius_ut_verbum - prop(a, filius, proceeding_as_word) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), obj(6),
      [ perfecte_a_patre - prop(a, spiritus_sanctus, proceeding_perfectly_from_the_father),
        superfluum_a_filio - if(prop(a, spiritus_sanctus, proceeding_perfectly_from_the_father), prop(e, spiritus_sanctus, proceeding_from_the_son)) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), obj(7),
      [ potest_distingui_anselmus - prop(a, spiritus_sanctus, distinguishable_from_the_son_without_proceeding_from_him),
        esse_et_posse_in_perpetuis - if(prop(a, spiritus_sanctus, distinguishable_from_the_son_without_proceeding_from_him), prop(e, spiritus_sanctus, proceeding_from_the_son)) ],
      prop(e, spiritus_sanctus, proceeding_from_the_son)).
ratio(st(i, 36, 2), sed_contra,
      [ a_patre_et_filio_athanasius - prop(a, spiritus_sanctus, proceeding_from_the_son) ],
      prop(a, spiritus_sanctus, proceeding_from_the_son)).
%   The persons are distinguished only by relations, and relations
%   distinguish only as opposed; the only opposed relations in God are
%   of origin; so the Son and the Holy Ghost are referred to each other
%   by opposed relations of origin, and either the Son is from the Holy
%   Ghost, which none says, or the Holy Ghost from the Son.
ratio(st(i, 36, 2), respondeo,
      [ relationibus_oppositis_originis - prop(a, spiritus_sanctus, distinguished_from_the_son_only_by_an_opposed_relation_of_origin),
        vel_filium_a_spiritu_vel_spiritum_a_filio - prop(a, distinguished_from_the_son_only_by_an_opposed_relation_of_origin, proceeding_from_the_son) ],
      prop(a, spiritus_sanctus, proceeding_from_the_son)).
%   Ad 2: each Council made its creed against the error it condemned;
%   what was implicit in the first was explained against later
%   heresies; the procession from the Son was contained implicitly in
%   "proceeding from the Father".
ratio(st(i, 36, 2), ad(2),
      [ implicite_continebatur - prop(a, spiritus_sanctus, implicitly_confessed_as_proceeding_from_the_son_in_proceeding_from_the_father) ],
      prop(a, spiritus_sanctus, implicitly_confessed_as_proceeding_from_the_son_in_proceeding_from_the_father)).
%   Ad 3: that the Holy Ghost does not proceed from the Son was first
%   introduced by the Nestorians, and Damascene followed it: his opinion
%   is not to be followed here.
ratio(st(i, 36, 2), ad(3),
      [ a_nestorianis_introductum - prop(a, spiritus_sanctus, denied_to_proceed_from_the_son_first_by_the_nestorians) ],
      prop(a, spiritus_sanctus, denied_to_proceed_from_the_son_first_by_the_nestorians)).
%   Ad 5: the Word in God is taken by likeness to the mental word, from
%   which love proceeds, not to the vocal word.
ratio(st(i, 36, 2), ad(5),
      [ verbum_mentale - prop(a, filius, word_by_likeness_to_the_mental_word_from_which_love_proceeds) ],
      prop(a, filius, word_by_likeness_to_the_mental_word_from_which_love_proceeds)).
%   Ad 6: the power of the Father and the Son is one, and whatever is
%   from the Father must be from the Son, unless it is repugnant to
%   filiation.
ratio(st(i, 36, 2), ad(6),
      [ una_virtus_patris_et_filii - prop(a, spiritus_sanctus, from_the_one_power_of_the_father_and_the_son) ],
      prop(a, spiritus_sanctus, from_the_one_power_of_the_father_and_the_son)).
%   Ad 7: the Holy Ghost is distinguished personally from the Son
%   because their origins differ, and the difference is that the Son is
%   from the Father only, the Holy Ghost from the Father and the Son.
ratio(st(i, 36, 2), ad(7),
      [ differentia_originis - prop(e, spiritus_sanctus, distinguishable_from_the_son_without_proceeding_from_him) ],
      prop(e, spiritus_sanctus, distinguishable_from_the_son_without_proceeding_from_him)).

%   Ad 1: what Scripture has neither in words nor in sense is not to be
%   said of God; the procession from the Son is there in sense ("He
%   shall receive of Mine", John 16:14).
solutio(st(i, 36, 2), 1, distinguo(a_filio_non_exprimitur_in_scriptura, sensus(quantum_ad_verba), sensus(quantum_ad_sensum))).
solutio(st(i, 36, 2), 2, nego(non_debuit_addi)).
solutio(st(i, 36, 2), 3, nego(damascenus_ex_filio_non_dicimus)).
%   Ad 4: to rest or remain in the Son does not exclude proceeding from
%   Him, as the Son remains in the Father yet proceeds from Him; the
%   Holy Ghost rests in the Son as the love of the lover in the beloved,
%   or as to Christ's human nature.
solutio(st(i, 36, 2), 4, distinguo(nihil_procedit_a_quo_quiescit, sensus(de_quiete_quae_processionem_excluderet), sensus(de_quiete_qua_amor_amantis_quiescit_in_amato_vel_quantum_ad_humanam_naturam_christi))).
solutio(st(i, 36, 2), 5, distinguo(spiritus_non_a_verbo, sensus(si_verbum_acciperetur_secundum_similitudinem_verbi_vocalis), sensus(cum_verbum_accipiatur_secundum_similitudinem_verbi_mentalis))).
solutio(st(i, 36, 2), 6, nego(superfluum_a_filio)).
solutio(st(i, 36, 2), 7, nego(potest_distingui_anselmus)).

st_cite(dionysius_non_audendum_dicere, 'secundum Dionysium, non est audendum dicere aliquid de substantiali divinitate, praeter ea quae divinitus nobis ex sacris eloquiis sunt expressa', 'according to Dionysius (Div. Nom. i), we must not dare to say anything concerning the substantial Divinity except what has been divinely expressed to us by the sacred oracles').
st_cite(a_filio_non_exprimitur_in_scriptura, 'sed in Scriptura sacra non exprimitur quod spiritus sanctus a filio procedat, sed solum quod procedat a patre; ut patet Ioann. XV, spiritum veritatis, qui a patre procedit; ergo spiritus sanctus non procedit a filio', 'but in the Sacred Scripture we are not told that the Holy Ghost proceeds from the Son; but only that He proceeds from the Father, as appears from John 15:26: the Spirit of truth, Who proceeds from the Father; therefore the Holy Ghost does not proceed from the Son').
st_cite(symbolum_constantinopolitanum, 'in symbolo Constantinopolitanae synodi sic legitur, credimus in spiritum sanctum, dominum et vivificantem, ex patre procedentem, cum patre et filio adorandum et glorificandum', 'in the creed of the council of Constantinople we read: we believe in the Holy Ghost, the Lord and Life-giver, who proceeds from the Father; with the Father and the Son to be adored and glorified').
st_cite(non_debuit_addi, 'nullo igitur modo debuit addi in symbolo nostro quod spiritus sanctus procedat a filio, sed videntur esse anathematis rei, qui hoc addiderunt', 'therefore it should not be added in our Creed that the Holy Ghost proceeds from the Son; and those who added such a thing appear to be worthy of anathema').
st_cite(damascenus_ex_filio_non_dicimus, 'Damascenus dicit, spiritum sanctum ex patre dicimus, et spiritum patris nominamus, ex filio autem spiritum sanctum non dicimus, spiritum vero filii nominamus; ergo spiritus sanctus non procedit a filio', 'Damascene says (De Fide Orth. i, 8): we say that the Holy Ghost is from the Father, and we name Him the spirit of the Father; but we do not say that the Holy Ghost is from the Son, yet we name Him the Spirit of the Son; therefore the Holy Ghost does not proceed from the Son').
st_cite(damascenus_non_dicit, '(implicitum:) Damascenus spiritum sanctum ex filio non dicit', '(implied:) Damascene does not say that the Holy Ghost is from the Son').
st_cite(nihil_procedit_a_quo_quiescit, 'nihil procedit ab eo in quo quiescit', 'nothing proceeds from that wherein it rests').
st_cite(quiescit_in_filio, 'sed spiritus sanctus quiescit in filio; dicitur enim in legenda beati Andreae, pax vobis, et universis qui credunt in unum spiritum sanctum, procedentem ex patre, et in filio permanentem; ergo spiritus sanctus non procedit a filio', 'but the Holy Ghost rests in the Son; for it is said in the legend of St. Andrew: peace be to you and to all who believe in the one Holy Ghost proceeding from the Father, and abiding in the Son; therefore the Holy Ghost does not proceed from the Son').
st_cite(spiritus_non_a_verbo, 'sed spiritus noster in nobis non videtur procedere a verbo nostro; ergo nec spiritus sanctus procedit a filio', 'but our breath does not seem to proceed in ourselves from our word; therefore the Holy Ghost does not proceed from the Son').
st_cite(filius_ut_verbum, 'filius procedit ut verbum', 'the Son proceeds as the Word').
st_cite(perfecte_a_patre, 'spiritus sanctus perfecte procedit a patre', 'the Holy Ghost proceeds perfectly from the Father').
st_cite(superfluum_a_filio, 'ergo superfluum est dicere quod procedit a filio', 'therefore it is superfluous to say that He proceeds from the Son').
st_cite(potest_distingui_anselmus, 'sed spiritus sanctus potest distingui a filio, etiam si ab eo non procedat; dicit enim Anselmus, habent utique a patre esse filius et spiritus sanctus, sed diverso modo, quia alter nascendo, et alter procedendo, ut alii sint per hoc ab invicem', 'but the Holy Ghost can be distinguished from the Son, even if He did not proceed from Him; for Anselm says (De Process. Spir. Sancti): the Son and the Holy Ghost have their being from the Father; but each in a different way; one by birth, the other by procession, so that they are thus distinct from one another').
st_cite(esse_et_posse_in_perpetuis, 'in perpetuis non differt esse et posse, ut dicitur in III Physic.; et multo minus in divinis; ergo spiritus sanctus distinguitur a filio, ab eo non existens', 'in things eternal there is no difference between possibility and being (Phys. iii), and much less so in God; therefore the Holy Ghost is distinguished from the Son, although He does not proceed from Him').
st_cite(a_patre_et_filio_athanasius, 'dicit Athanasius, spiritus sanctus a patre et filio, non factus, nec creatus, nec genitus, sed procedens', 'Athanasius says: the Holy Ghost is from the Father and the Son; not made, nor created, nor begotten, but proceeding').
st_cite(relationibus_oppositis_originis, 'relinquitur ergo quod solum relationibus divinae personae ab invicem distinguantur; relationes autem personas distinguere non possunt, nisi secundum quod sunt oppositae; oportet ergo quod filius et spiritus sanctus ad invicem referantur oppositis relationibus; non autem possunt esse in divinis aliae relationes oppositae nisi relationes originis', 'it follows that the divine persons are distinguished from each other only by the relations; now the relations cannot distinguish the persons except forasmuch as they are opposite relations; hence the Son and the Holy Ghost must be related to each other by opposite relations; now there cannot be in God any relations opposed to each other, except relations of origin').
st_cite(vel_filium_a_spiritu_vel_spiritum_a_filio, 'oppositae autem relationes originis accipiuntur secundum principium, et secundum quod est a principio; relinquitur ergo quod necesse est dicere vel filium esse a spiritu sancto, quod nullus dicit, vel spiritum sanctum esse a filio, quod nos confitemur', 'and opposite relations of origin are to be understood as of a principle, and of what is from the principle; therefore we must conclude that it is necessary to say that either the Son is from the Holy Ghost; which no one says; or that the Holy Ghost is from the Son, as we confess').
st_cite(implicite_continebatur, 'quia igitur in tempore antiquorum Conciliorum nondum exortus fuerat error dicentium spiritum sanctum non procedere a filio; non fuit necessarium quod hoc explicite poneretur; continebatur tamen implicite in hoc ipso quod dicebatur spiritus sanctus a patre procedere', 'hence, because at the time of the ancient councils the error of those who said that the Holy Ghost did not proceed from the Son had not arisen, it was not necessary to make any explicit declaration on that point; yet it was contained implicitly in the belief that the Holy Ghost proceeds from the Father').
st_cite(a_nestorianis_introductum, 'spiritum sanctum non procedere a filio, primo fuit a Nestorianis introductum; et hunc errorem secutus fuit Theodoretus Nestorianus, et plures post ipsum; inter quos fuit etiam Damascenus; unde in hoc eius sententiae non est standum', 'that the Holy Ghost does not proceed from the Son was first maintained by the Nestorians; and this error was embraced by Theodoric the Nestorian, and several others after him, among whom was Damascene; hence, in that point his opinion is not to be held').
st_cite(verbum_mentale, 'verbum in divinis non accipitur secundum similitudinem verbi vocalis, a quo non procedit spiritus, quia sic tantum metaphorice diceretur, sed secundum similitudinem verbi mentalis, a quo amor procedit', 'the Word in God is not taken after the similitude of the vocal word, whence the breath does not proceed; for it would then be only metaphorical; but after the similitude of the mental word, whence proceeds love').
st_cite(una_virtus_patris_et_filii, 'per hoc quod spiritus sanctus perfecte procedit a patre, non solum non superfluum est dicere quod spiritus sanctus procedat a filio; sed omnino necessarium; quia una virtus est patris et filii; et quidquid est a patre, necesse est esse a filio, nisi proprietati filiationis repugnet', 'from the very fact that the Holy Ghost proceeds from the Father perfectly, not only is it not superfluous to say He proceeds from the Son, but rather it is absolutely necessary; forasmuch as one power belongs to the Father and the Son; and whatever is from the Father, must be from the Son unless it be opposed to the property of filiation').
st_cite(differentia_originis, 'spiritus sanctus distinguitur personaliter a filio in hoc, quod origo unius distinguitur ab origine alterius; sed ipsa differentia originis est per hoc, quod filius est solum a patre, spiritus sanctus vero a patre et filio; non enim aliter processiones distinguerentur', 'the Holy Ghost is distinguished from the Son, inasmuch as the origin of one is distinguished from the origin of the other; but the difference itself of origin comes from the fact that the Son is only from the Father, whereas the Holy Ghost is from the Father and the Son; for otherwise the processions would not be distinguished from each other').

%   ================================================================
%   a.3  Utrum spiritus sanctus procedat a patre per filium.

conclusio(st(i, 36, 3), prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son)).

ratio(st(i, 36, 3), obj(1),
      [ per_aliquem_non_immediate - if(prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son), prop(e, spiritus_sanctus, proceeding_immediately_from_the_father)),
        immediate_a_patre - prop(a, spiritus_sanctus, proceeding_immediately_from_the_father) ],
      prop(e, spiritus_sanctus, proceeding_from_the_father_through_the_son)).
ratio(st(i, 36, 3), obj(2),
      [ propter_quod_unumquodque - if(prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son), prop(a, spiritus_sanctus, proceeding_more_from_the_father_than_from_the_son)),
        non_magis_a_patre - prop(e, spiritus_sanctus, proceeding_more_from_the_father_than_from_the_son) ],
      prop(e, spiritus_sanctus, proceeding_from_the_father_through_the_son)).
ratio(st(i, 36, 3), obj(3),
      [ prius_generetur_filius - if(prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son), prop(a, spiritus_sanctus, having_a_procession_that_is_not_eternal)),
        quod_est_haereticum - prop(e, spiritus_sanctus, having_a_procession_that_is_not_eternal) ],
      prop(e, spiritus_sanctus, proceeding_from_the_father_through_the_son)).
ratio(st(i, 36, 3), obj(4),
      [ potest_e_converso_dici - if(prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son), prop(a, filius, spirating_the_holy_ghost_through_the_father)),
        filius_non_spirat_per_patrem - prop(e, filius, spirating_the_holy_ghost_through_the_father) ],
      prop(e, spiritus_sanctus, proceeding_from_the_father_through_the_son)).
ratio(st(i, 36, 3), sed_contra,
      [ per_unigenitum_tuum - prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son) ],
      prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son)).
%   "Through" designates a cause or principle of the act; sometimes of
%   the action as it goes out from the agent, sometimes as it ends in
%   the thing made ("the craftsman works through the hammer"); as the
%   Son has from the Father that the Holy Ghost proceeds from Him, the
%   Father spirates through the Son.
ratio(st(i, 36, 3), respondeo,
      [ filius_habet_a_patre - prop(a, spiritus_sanctus, proceeding_from_the_son_who_has_it_from_the_father_that_the_holy_ghost_proceeds_from_him),
        per_designat_causam - prop(a, proceeding_from_the_son_who_has_it_from_the_father_that_the_holy_ghost_proceeds_from_him, proceeding_from_the_father_through_the_son) ],
      prop(a, spiritus_sanctus, proceeding_from_the_father_through_the_son)).
%   Ad 1: as to the power by which they spirate, there is no medium, as
%   it is one and the same; as to the persons spirating, the Holy Ghost
%   proceeds immediately from the Father as from Him, and mediately as
%   from the Son (as Abel from Adam and through Eve).
ratio(st(i, 36, 3), ad(1),
      [ immediate_et_mediate - prop(a, spiritus_sanctus, proceeding_immediately_from_the_father_as_from_him_and_mediately_as_from_the_son) ],
      prop(a, spiritus_sanctus, proceeding_immediately_from_the_father_as_from_him_and_mediately_as_from_the_son)).
%   Ad 2: if the Son received from the Father another power to spirate,
%   He would be as a second and instrumental cause; but one and the same
%   spirative power is in both, so the Holy Ghost proceeds equally from
%   both.
ratio(st(i, 36, 3), ad(2),
      [ aequaliter_ab_utroque - prop(a, spiritus_sanctus, proceeding_equally_from_both_by_one_spirative_power) ],
      prop(a, spiritus_sanctus, proceeding_equally_from_both_by_one_spirative_power)).
%   Ad 3: as the Son's generation is coeternal with the begetter, so the
%   Holy Ghost's procession with its principle.
ratio(st(i, 36, 3), ad(3),
      [ processio_coaeterna - prop(a, spiritus_sanctus, having_a_procession_coeternal_with_its_principle) ],
      prop(a, spiritus_sanctus, having_a_procession_coeternal_with_its_principle)).
%   Ad 4: conversion is not always received ("the hammer works through
%   the smith" is not said); between the Father and the Son order is not
%   of power but only of supposits, so the Father spirates through the
%   Son, and not conversely.
ratio(st(i, 36, 3), ad(4),
      [ ordo_quantum_ad_supposita - prop(a, persona_patris, spirating_through_the_son_and_not_conversely_since_their_order_is_only_of_supposits) ],
      prop(a, persona_patris, spirating_through_the_son_and_not_conversely_since_their_order_is_only_of_supposits)).

%   Ad 1: the hypothetical holds of the Holy Ghost as He is from the
%   Son, not simply, since as He is from the Father He proceeds
%   immediately.
solutio(st(i, 36, 3), 1, distinguo(per_aliquem_non_immediate, sensus(quantum_ad_processionem_a_filio_prout_est_ab_eo), sensus(simpliciter_cum_inquantum_est_a_patre_immediate_procedat))).
solutio(st(i, 36, 3), 2, nego(propter_quod_unumquodque)).
solutio(st(i, 36, 3), 3, nego(prius_generetur_filius)).
solutio(st(i, 36, 3), 4, nego(potest_e_converso_dici)).

st_cite(per_aliquem_non_immediate, 'quod enim procedit ab aliquo per aliquem, non procedit ab eo immediate; si igitur spiritus sanctus procedit a patre per filium, non procedit a patre immediate', 'whatever proceeds from one through another, does not proceed immediately; therefore, if the Holy Ghost proceeds from the Father through the Son, He does not proceed immediately').
st_cite(immediate_a_patre, '(implicitum:) spiritus sanctus immediate a patre procedit; aliter enim videtur inconveniens', '(implied:) the Holy Ghost proceeds immediately from the Father; the contrary seems unfitting').
st_cite(propter_quod_unumquodque, 'si spiritus sanctus procedit a patre per filium, non procedit a filio nisi propter patrem; sed propter quod unumquodque, et illud magis; ergo magis procedit a patre quam a filio', 'if the Holy Ghost proceeds from the Father through the Son, He does not proceed from the Son, except on account of the Father; but whatever causes a thing to be such is yet more so; therefore He proceeds more from the Father than from the Son').
st_cite(non_magis_a_patre, '(implicitum:) spiritus sanctus non magis procedit a patre quam a filio', '(implied:) the Holy Ghost does not proceed more from the Father than from the Son').
st_cite(prius_generetur_filius, 'filius habet esse per generationem; si igitur spiritus sanctus est a patre per filium, sequitur quod prius generetur filius, et postea procedat spiritus sanctus; et sic processio spiritus sancti non est aeterna', 'the Son has His being by generation; therefore if the Holy Ghost is from the Father through the Son, it follows that the Son is first generated and afterwards the Holy Ghost proceeds; and thus the procession of the Holy Ghost is not eternal').
st_cite(quod_est_haereticum, 'quod est haereticum', 'which is heretical').
st_cite(potest_e_converso_dici, 'cum aliquis dicitur per aliquem operari, potest e converso dici, sicut enim dicimus quod rex operatur per ballivum, ita potest dici quod ballivus operatur per regem', 'when anyone acts through another, the same may be said conversely; for as we say that the king acts through the bailiff, so it can be said conversely that the bailiff acts through the king').
st_cite(filius_non_spirat_per_patrem, 'sed nullo modo dicimus quod filius spiret spiritum sanctum per patrem; ergo nullo modo potest dici quod pater spiret spiritum sanctum per filium', 'but we can never say that the Son spirates the Holy Ghost through the Father; therefore it can never be said that the Father spirates the Holy Ghost through the Son').
st_cite(per_unigenitum_tuum, 'Hilarius dicit, in libro de Trin., conserva hanc, oro, fidei meae religionem, ut semper obtineam patrem, scilicet te; et filium tuum una tecum adorem; et spiritum sanctum tuum, qui est per unigenitum tuum, promerear', 'Hilary says (De Trin. xii): keep me, I pray, in this expression of my faith, that I may ever possess the Father, namely Thyself: that I may adore Thy Son together with Thee: and that I may deserve Thy Holy Spirit, who is through Thy Only Begotten').
st_cite(filius_habet_a_patre, 'quia igitur filius habet a patre quod ab eo procedat spiritus sanctus, potest dici quod pater per filium spirat spiritum sanctum; vel quod spiritus sanctus procedat a patre per filium, quod idem est', 'therefore, because the Son receives from the Father that the Holy Ghost proceeds from Him, it can be said that the Father spirates the Holy Ghost through the Son, or that the Holy Ghost proceeds from the Father through the Son, which has the same meaning').
st_cite(per_designat_causam, 'in omnibus locutionibus in quibus dicitur aliquis per aliquem operari, haec praepositio per designat in causali aliquam causam seu principium illius actus; quandoque vero dictio causalis cui adiungitur haec praepositio per, est causa actionis secundum quod terminatur ad factum; non enim significatur quod martellus sit causa artifici quod agat, sed quod sit causa artificiato ut ab artifice procedat; et quod hoc ipsum habeat ab artifice', 'in all those expressions in which one is said to work through another, the preposition through points out, in what is covered by the causal term, some cause or principle of that act; sometimes the causal term to which the preposition is attached is the cause of the action, regarded as terminated in the effect; it does not mean that the hammer is the cause why the smith acts, but that it is the cause why the thing made proceeds from the smith, and that it has even this from the smith').
st_cite(immediate_et_mediate, 'si igitur in patre et filio consideretur virtus qua spirant spiritum sanctum, non cadit ibi aliquod medium, quia haec virtus est una et eadem; si autem considerentur ipsae personae spirantes, sic, cum spiritus sanctus communiter procedat a patre et filio, invenitur spiritus sanctus immediate a patre procedere, inquantum est ab eo; et mediate, inquantum est a filio', 'if we consider in the Father and the Son the power whereby they spirate the Holy Ghost, there is no mean, for this is one and the same power; but if we consider the persons themselves spirating, then, as the Holy Ghost proceeds both from the Father and from the Son, the Holy Ghost proceeds from the Father immediately, as from Him, and mediately, as from the Son').
st_cite(aequaliter_ab_utroque, 'si filius acciperet a patre aliam virtutem numero ad spirandum spiritum sanctum, sequeretur quod esset sicut causa secunda et instrumentalis, et sic magis procederet a patre quam a filio; sed una et eadem numero virtus spirativa est in patre et filio, et ideo aequaliter procedit ab utroque', 'if the Son received from the Father a numerically distinct power for the spiration of the Holy Ghost, it would follow that He would be a secondary and instrumental cause; and thus the Holy Ghost would proceed more from the Father than from the Son; whereas, on the contrary, the same spirative power belongs to the Father and to the Son; and therefore the Holy Ghost proceeds equally from both').
st_cite(processio_coaeterna, 'sicut generatio filii est coaeterna generanti, unde non prius fuit pater quam gigneret filium; ita processio spiritus sancti est coaeterna suo principio; unde non fuit prius filius genitus, quam spiritus sanctus procederet, sed utrumque aeternum est', 'as the begetting of the Son is co-eternal with the begetter (and hence the Father does not exist before begetting the Son), so the procession of the Holy Ghost is co-eternal with His principle; hence, the Son was not begotten before the Holy Ghost proceeded; but each of the operations is eternal').
st_cite(ordo_quantum_ad_supposita, 'cum aliquis dicitur per aliquid operari, non semper recipitur conversio, non enim dicimus quod martellus operetur per fabrum; ordo autem non attenditur inter patrem et filium quantum ad virtutem; sed solum quantum ad supposita; et ideo dicitur quod pater spirat per filium, et non e converso', 'when anyone is said to work through anything, the converse proposition is not always true; for we do not say that the mallet works through the carpenter; but there is no order of power between the Father and the Son, but only order of person; and hence we say that the Father spirates through the Son; and not conversely').

%   ================================================================
%   a.4  Utrum pater et filius sint unum principium spiritus sancti.

conclusio(st(i, 36, 4), prop(a, pater_et_filius, one_principle_of_the_holy_ghost)).

ratio(st(i, 36, 4), obj(1),
      [ ut_sunt_plures - prop(a, pater_et_filius, spirating_the_holy_ghost_as_they_are_several),
        non_unum_principium_ut_plures - prop(e, spirating_the_holy_ghost_as_they_are_several, one_principle_of_the_holy_ghost) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), obj(2),
      [ pari_ratione_duo_principia - if(prop(a, pater_et_filius, one_principle_of_the_holy_ghost), prop(a, persona_patris, two_principles_of_the_son_and_the_holy_ghost)),
        quod_est_inconveniens_duo - prop(e, persona_patris, two_principles_of_the_son_and_the_holy_ghost) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), obj(3),
      [ non_magis_convenit - if(prop(e, spiritus_sanctus_et_pater, one_principle_of_a_divine_person), prop(e, pater_et_filius, one_principle_of_the_holy_ghost)),
        spiritus_et_pater_non_unum - prop(e, spiritus_sanctus_et_pater, one_principle_of_a_divine_person) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), obj(4),
      [ aut_quod_est_pater_aut_non - if(prop(a, pater_et_filius, one_principle_of_the_holy_ghost), prop(a, pater_et_filius, one_principle_that_is_the_father_or_one_principle_that_is_not_the_father)),
        neutrum_est_dare - prop(e, pater_et_filius, one_principle_that_is_the_father_or_one_principle_that_is_not_the_father) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), obj(5),
      [ e_converso_dicendum - if(prop(a, pater_et_filius, one_principle_of_the_holy_ghost), prop(a, locutio_unum_principium_est_pater_et_filius, a_true_locution)),
        principium_supponit_pro_altero - prop(e, locutio_unum_principium_est_pater_et_filius, a_true_locution) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), obj(6),
      [ unum_in_substantia_facit_idem - if(prop(a, pater_et_filius, one_principle_of_the_holy_ghost), prop(a, pater_et_filius, the_same_principle_of_the_holy_ghost)),
        a_multis_negatur - prop(e, pater_et_filius, the_same_principle_of_the_holy_ghost) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), obj(7),
      [ duo_spiratores - prop(a, pater_et_filius, two_spirators),
        sicut_unus_creator - if(prop(a, pater_et_filius, two_spirators), prop(e, pater_et_filius, one_principle_of_the_holy_ghost)) ],
      prop(e, pater_et_filius, one_principle_of_the_holy_ghost)).
ratio(st(i, 36, 4), sed_contra,
      [ non_duo_principia - prop(a, pater_et_filius, one_principle_of_the_holy_ghost) ],
      prop(a, pater_et_filius, one_principle_of_the_holy_ghost)).
%   The Father and the Son are one in all wherein relative opposition
%   does not distinguish them; they are not relatively opposed in being
%   principle of the Holy Ghost.  "Principle" signifies a property by
%   way of a substantive, and takes its number from the form signified,
%   as "God" does.
ratio(st(i, 36, 4), respondeo,
      [ non_opponuntur_relative - prop(a, pater_et_filius, not_relatively_opposed_in_being_principle_of_the_holy_ghost),
        in_omnibus_unum - prop(a, not_relatively_opposed_in_being_principle_of_the_holy_ghost, one_principle_of_the_holy_ghost) ],
      prop(a, pater_et_filius, one_principle_of_the_holy_ghost)).
%   Ad 2: one property, the form signified by the name, is designated;
%   several properties do not make the Father several principles, as
%   that would imply a plurality of supposits.
ratio(st(i, 36, 4), ad(2),
      [ implicaretur_pluralitas_suppositorum - prop(e, persona_patris, two_principles_of_the_son_and_the_holy_ghost) ],
      prop(e, persona_patris, two_principles_of_the_son_and_the_holy_ghost)).
%   Ad 3: in God likeness or unlikeness is not by relative properties
%   but by essence; so the Son is not more like the Father than the
%   Holy Ghost is, and their being one principle is not from likeness.
ratio(st(i, 36, 4), ad(3),
      [ similitudo_secundum_essentiam - prop(a, filius, no_more_like_the_father_than_the_holy_ghost_since_likeness_in_god_is_by_essence) ],
      prop(a, filius, no_more_like_the_father_than_the_holy_ghost_since_likeness_in_god_is_by_essence)).
%   Ad 4: "one principle that is the Father" and "one principle that is
%   not the Father" are not contradictories; "principle" has a confused
%   supposition for the two persons together; the argument commits the
%   fallacy of figure of speech.
ratio(st(i, 36, 4), ad(4),
      [ suppositio_confusa - prop(a, pater_et_filius, one_principle_where_principle_stands_confusedly_for_both_persons) ],
      prop(a, pater_et_filius, one_principle_where_principle_stands_confusedly_for_both_persons)).
%   Ad 5: "the one principle of the Holy Ghost is the Father and the
%   Son" is also true, "principle" standing for both indistinctly.
ratio(st(i, 36, 4), ad(5),
      [ haec_etiam_est_vera - prop(a, locutio_unum_principium_est_pater_et_filius, a_true_locution) ],
      prop(a, locutio_unum_principium_est_pater_et_filius, a_true_locution)).
%   Ad 6: they may fittingly be called the same principle, "principle"
%   standing confusedly and indistinctly for both.
ratio(st(i, 36, 4), ad(6),
      [ idem_principium - prop(a, pater_et_filius, the_same_principle_of_the_holy_ghost) ],
      prop(a, pater_et_filius, the_same_principle_of_the_holy_ghost)).
%   Ad 7: better said: "spirans" is an adjective, "spirator" a
%   substantive; so two spirating, by the plurality of supposits, but
%   not two spirators, because of the one spiration; Hilary's
%   "auctoribus" puts a substantive for an adjective.
ratio(st(i, 36, 4), ad(7),
      [ duo_spirantes_non_spiratores - prop(e, pater_et_filius, two_spirators) ],
      prop(e, pater_et_filius, two_spirators)).

%   Ad 1: as to the spirative power, the Holy Ghost proceeds from them
%   as one; as to the supposits of spiration, as several, as the love
%   uniting the two.
solutio(st(i, 36, 4), 1, distinguo(ut_sunt_plures, sensus(si_considerentur_supposita_spirationis), sensus(si_attendatur_virtus_spirativa))).
solutio(st(i, 36, 4), 2, nego(pari_ratione_duo_principia)).
solutio(st(i, 36, 4), 3, nego(non_magis_convenit)).
solutio(st(i, 36, 4), 4, nego(aut_quod_est_pater_aut_non)).
solutio(st(i, 36, 4), 5, nego(principium_supponit_pro_altero)).
solutio(st(i, 36, 4), 6, nego(a_multis_negatur)).
solutio(st(i, 36, 4), 7, nego(duo_spiratores)).

st_cite(ut_sunt_plures, 'spiritus sanctus non videtur a patre et filio procedere inquantum sunt unum, neque in natura, quia spiritus sanctus sic etiam procederet a seipso, qui est unum cum eis in natura; neque etiam inquantum sunt unum in aliqua proprietate, quia una proprietas non potest esse duorum suppositorum, ut videtur; ergo spiritus sanctus procedit a patre et filio ut sunt plures', 'the Holy Ghost does not, as it would seem, proceed from the Father and the Son as they are one: not as they are one in nature, for the Holy Ghost would in that way proceed from Himself, as He is one in nature with Them; nor again inasmuch as they are united in any one property, for it would seem that one property cannot belong to two subjects; therefore the Holy Ghost proceeds from the Father and the Son as distinct from one another').
st_cite(non_unum_principium_ut_plures, 'non ergo pater et filius sunt unum principium spiritus sancti', 'therefore the Father and the Son are not one principle of the Holy Ghost').
st_cite(pari_ratione_duo_principia, 'si propter unam proprietatem pater et filius sunt unum principium spiritus sancti, pari ratione, propter duas proprietates pater videtur esse duo principia filii et spiritus sancti', 'if on account of one property the Father and the Son are one principle of the Holy Ghost, in the same way, on account of two properties, the Father would seem to be two principles of the Son and of the Holy Ghost').
st_cite(quod_est_inconveniens_duo, 'quod est inconveniens', 'which cannot be').
st_cite(non_magis_convenit, 'filius non magis convenit cum patre quam spiritus sanctus; ergo neque pater et filius', 'the Son is not one with the Father more than is the Holy Ghost; therefore neither are the Father and the Son one principle').
st_cite(spiritus_et_pater_non_unum, 'sed spiritus sanctus et pater non sunt unum principium respectu alicuius divinae personae', 'but the Holy Ghost and the Father are not one principle as regards any one of the divine persons').
st_cite(aut_quod_est_pater_aut_non, 'si pater et filius sunt unum principium spiritus sancti aut unum quod est pater; aut unum quod non est pater', 'if the Father and the Son are one principle of the Holy Ghost, this one is either the Father or it is not the Father').
st_cite(neutrum_est_dare, 'sed neutrum est dare, quia si unum quod est pater, sequitur quod filius sit pater; si unum quod non est pater, sequitur quod pater non est pater', 'but we cannot assert either of these positions, because if the one is the Father, it follows that the Son is the Father; and if the one is not the Father, it follows that the Father is not the Father').
st_cite(e_converso_dicendum, 'si pater et filius sunt unum principium spiritus sancti videtur e converso dicendum quod unum principium spiritus sancti sit pater et filius', 'if the Father and the Son are one principle of the Holy Ghost, it seems necessary to say, conversely, that the one principle of the Holy Ghost is the Father and the Son').
st_cite(principium_supponit_pro_altero, 'sed haec videtur esse falsa, quia hoc quod dico principium, oportet quod supponat vel pro persona patris, vel pro persona filii; et utroque modo est falsa', 'but this seems to be false; for this word principle supposes either for the person of the Father, or for the person of the Son; and in either sense it is false').
st_cite(unum_in_substantia_facit_idem, 'unum in substantia facit idem; si igitur pater et filius sunt unum principium spiritus sancti, sequitur quod sint idem principium', 'unity in substance makes identity; so if the Father and the Son are the one principle of the Holy Ghost, it follows that they are the same principle').
st_cite(a_multis_negatur, 'sed hoc a multis negatur; ergo non est concedendum quod pater et filius sint unum principium spiritus sancti', 'whereas many deny this; therefore we must not grant that the Father and the Son are one principle of the Holy Ghost').
st_cite(duo_spiratores, 'sed pater et filius non sunt unus spirator, sed duo spiratores, ut a multis dicitur; quod etiam consonat dictis Hilarii, qui dicit, in II de Trin., quod spiritus sanctus a patre et filio auctoribus confitendus est', 'but the Father and the Son are not one spirator, but two spirators, as many assert; and this agrees also with what Hilary says (De Trin. ii), that the Holy Ghost must be confessed as proceeding from Father and Son as authors').
st_cite(sicut_unus_creator, 'pater et filius et spiritus sanctus, quia sunt unum principium creaturae, dicuntur esse unus creator; ergo pater et filius non sunt unum principium spiritus sancti', 'the Father, Son and Holy Ghost are called one Creator, because they are the one principle of the creature; therefore the Father and the Son are not one principle of the Holy Ghost').
st_cite(non_duo_principia, 'Augustinus dicit, in V de Trin., quod pater et filius non sunt duo principia, sed unum principium spiritus sancti', 'Augustine says (De Trin. v, 14) that the Father and the Son are not two principles, but one principle of the Holy Ghost').
st_cite(non_opponuntur_relative, 'cum in hoc quod est esse principium spiritus sancti, non opponantur relative, sequitur quod pater et filius sunt unum principium spiritus sancti', 'since there is no relative opposition between them as the principle of the Holy Ghost, it follows that the Father and the Son are one principle of the Holy Ghost').
st_cite(in_omnibus_unum, 'pater et filius in omnibus unum sunt, in quibus non distinguit inter eos relationis oppositio', 'the Father and the Son are in everything one, wherever there is no distinction between them of opposite relation').
st_cite(implicaretur_pluralitas_suppositorum, 'cum dicitur, pater et filius sunt unum principium spiritus sancti, designatur una proprietas, quae est forma significata per nomen; non tamen sequitur quod propter plures proprietates possit dici pater plura principia, quia implicaretur pluralitas suppositorum', 'when we say the Father and the Son are one principle of the Holy Ghost, we designate one property which is the form signified by the term; it does not thence follow that by reason of the several properties the Father can be called several principles, for this would imply in Him a plurality of subjects').
st_cite(similitudo_secundum_essentiam, 'secundum relativas proprietates non attenditur in divinis similitudo vel dissimilitudo, sed secundum essentiam; unde, sicut pater non est similior sibi quam filio, ita nec filius similior patri quam spiritus sanctus', 'it is not by reason of relative properties that we speak of similitude or dissimilitude in God, but by reason of the essence; hence, as the Father is not more like to Himself than He is to the Son; so likewise neither is the Son more like to the Father than is the Holy Ghost').
st_cite(suppositio_confusa, 'haec duo, scilicet, pater et filius sunt unum principium quod est pater, aut, unum principium quod non est pater, non sunt contradictorie opposita; cum enim dicimus, pater et filius sunt unum principium, hoc quod dico principium, non habet determinatam suppositionem, imo confusam pro duabus personis simul; unde in processu est fallacia figurae dictionis, a confusa suppositione ad determinatam', 'these two propositions, the Father and the Son are one principle which is the Father, or, one principle which is not the Father, are not mutually contradictory; for when we say the Father and the Son are one principle, this word principle has not determinate supposition but rather it stands indeterminately for two persons together; hence there is a fallacy of figure of speech as the argument concludes from the indeterminate to the determinate').
st_cite(haec_etiam_est_vera, 'haec etiam est vera, unum principium spiritus sancti est pater et filius; quia hoc quod dico principium non supponit pro una persona tantum, sed indistincte pro duabus', 'this proposition is also true: the one principle of the Holy Ghost is the Father and the Son; because the word principle does not stand for one person only, but indistinctly for the two persons').
st_cite(idem_principium, 'convenienter potest dici quod pater et filius sunt idem principium, secundum quod ly principium supponit confuse et indistincte pro duabus personis simul', 'there is no reason against saying that the Father and the Son are the same principle, because the word principle stands confusedly and indistinctly for the two persons together').
st_cite(duo_spirantes_non_spiratores, 'videtur melius dicendum quod, quia spirans adiectivum est, spirator vero substantivum, possumus dicere quod pater et filius sunt duo spirantes, propter pluralitatem suppositorum; non autem duo spiratores, propter unam spirationem; quod vero Hilarius dicit, quod spiritus sanctus est a patre et filio auctoribus, exponendum est quod ponitur substantivum pro adiectivo', 'it seems more correct to say that, because spirating is an adjective, and spirator a substantive, we can say that the Father and the Son are two spirating, by reason of the plurality of the supposita, but not two spirators, by reason of the one spiration; and when Hilary says that the Holy Ghost is from the Father and the Son as His authors, this is to be explained in the sense that he puts the substantive here for the adjective').
