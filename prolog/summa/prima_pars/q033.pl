/*  summa/prima_pars/q033.pl -- I q.33, De persona patris: the
    arguments of the four articles.

    "Principle" signifies only that from which another proceeds, so the
    Father is a principle; the Latins use "principle" and not "cause",
    which implies diversity of substance (a.1).  A person's proper name
    signifies that by which it is distinguished from all others, which
    for the Father is paternity: so "Father" is His proper name (a.2).
    A name is said first of that in which its whole ratio is perfectly
    kept; the perfect ratio of paternity is in God the Father and God
    the Son, one in nature and glory, so "Father" is said first of the
    person to the person, then of God to creatures (a.3).  The Father,
    principle not from a principle, is made known by this, that He is
    not from another, the property of innascibility which "unbegotten"
    signifies (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum patri competat esse principium.

conclusio(st(i, 33, 1), prop(a, persona_patris, a_principle)).
conclusio(st(i, 33, 1), prop(a, nomen_principii, to_be_used_in_god)).

ratio(st(i, 33, 1), obj(1),
      [ principium_et_causa_idem - if(prop(a, persona_patris, a_principle), prop(a, persona_patris, cause_of_the_son)),
        non_dicimus_causam - prop(e, persona_patris, cause_of_the_son) ],
      prop(e, persona_patris, a_principle)).
ratio(st(i, 33, 1), obj(2),
      [ filium_principiatum - if(prop(a, persona_patris, a_principle), prop(a, filius, created)),
        quod_videtur_erroneum - prop(e, filius, created) ],
      prop(e, persona_patris, a_principle)).
ratio(st(i, 33, 1), obj(3),
      [ a_prioritate_sumitur - prop(a, nomen_principii, taken_from_priority),
        non_est_prius_et_posterius - prop(e, taken_from_priority, to_be_used_in_god) ],
      prop(e, nomen_principii, to_be_used_in_god)).
ratio(st(i, 33, 1), sed_contra,
      [ principium_totius_deitatis - prop(a, persona_patris, principle_of_the_whole_deity),
        principium_deitatis_principium - prop(a, principle_of_the_whole_deity, a_principle) ],
      prop(a, persona_patris, a_principle)).
%   "Principle" signifies nothing but that from which something
%   proceeds; the Father is that from which another proceeds.
ratio(st(i, 33, 1), respondeo,
      [ pater_a_quo_alius - prop(a, persona_patris, that_from_which_another_proceeds),
        omne_a_quo_principium - prop(a, that_from_which_another_proceeds, a_principle) ],
      prop(a, persona_patris, a_principle)).
ratio(st(i, 33, 1), respondeo(2),
      [ principium_significat_a_quo - prop(a, nomen_principii, signifying_that_from_which_another_proceeds),
        quod_a_quo_in_divinis - prop(a, signifying_that_from_which_another_proceeds, to_be_used_in_god) ],
      prop(a, nomen_principii, to_be_used_in_god)).
%   Ad 1: "principle" is more common than "cause", which implies
%   diversity of substance and dependence; the Latin doctors use only
%   "principle" in God.
ratio(st(i, 33, 1), ad(1),
      [ principium_communius - prop(a, nomen_principii, more_common_than_the_name_cause_and_not_implying_diversity_of_substance) ],
      prop(a, nomen_principii, more_common_than_the_name_cause_and_not_implying_diversity_of_substance)).
%   Ad 2: though some authority is attributed to the Father as
%   principle, nothing of subjection or lessening is attributed to the
%   Son: "the Father is greater by the authority of the giver, but the
%   Son is not less, to whom the one being is given" (Hilary).
ratio(st(i, 33, 1), ad(2),
      [ minor_non_est_filius - prop(a, filius, receiving_one_being_from_the_father_without_being_less) ],
      prop(a, filius, receiving_one_being_from_the_father_without_being_less)).
%   Ad 3: "principle" is imposed from priority, but signifies origin,
%   not priority.
ratio(st(i, 33, 1), ad(3),
      [ non_significat_prioritatem - prop(e, nomen_principii, signifying_priority) ],
      prop(e, nomen_principii, signifying_priority)).

solutio(st(i, 33, 1), 1, nego(principium_et_causa_idem)).
solutio(st(i, 33, 1), 2, nego(filium_principiatum)).
%   Ad 3: what a name signifies is not the same as that from which it
%   is imposed: "principle" is taken from priority, but signifies
%   origin.
solutio(st(i, 33, 1), 3, distinguo(non_est_prius_et_posterius, sensus(si_nomen_significaret_id_a_quo_imponitur), sensus(cum_non_idem_sit_quod_significat_nomen_et_a_quo_imponitur))).

st_cite(principium_et_causa_idem, 'principium enim et causa idem sunt, secundum philosophum', 'the principle and the cause are the same, according to the Philosopher').
st_cite(non_dicimus_causam, 'sed non dicimus patrem esse causam filii; ergo non debet dici quod sit eius principium', 'but we do not say that the Father is the cause of the Son; therefore we must not say that He is the principle of the Son').
st_cite(filium_principiatum, 'principium dicitur respectu principiati; si igitur pater est principium filii, sequitur filium esse principiatum, et per consequens esse creatum', 'a principle is so called in relation to the thing principiated; so if the Father is the principle of the Son, it follows that the Son is a being principiated, and is therefore created').
st_cite(quod_videtur_erroneum, 'quod videtur esse erroneum', 'which appears false').
st_cite(a_prioritate_sumitur, 'nomen principii a prioritate sumitur', 'the word principle is taken from priority').
st_cite(non_est_prius_et_posterius, 'sed in divinis non est prius et posterius, ut Athanasius dicit; ergo in divinis non debemus uti nomine principii', 'but in God there is no before and after, as Athanasius says; therefore in speaking of God we ought not to use the term principle').
st_cite(principium_totius_deitatis, 'dicit Augustinus, in IV de Trin., pater est principium totius deitatis', 'Augustine says (De Trin. iv): the Father is the principle of the whole Deity').
st_cite(principium_deitatis_principium, '(implicitum:) quod est principium totius deitatis, est principium', '(implied:) what is the principle of the whole Deity is a principle').
st_cite(pater_a_quo_alius, 'cum ergo pater sit a quo procedit alius, sequitur quod pater est principium', 'since the Father then is the one from whom another proceeds, it follows that the Father is a principle').
st_cite(omne_a_quo_principium, 'hoc nomen principium nihil aliud significat quam id a quo aliquid procedit, omne enim a quo aliquid procedit quocumque modo, dicimus esse principium; et e converso', 'the word principle signifies only that whence another proceeds: since anything whence something proceeds in any way we call a principle; and conversely').
st_cite(principium_significat_a_quo, 'hoc nomen principium nihil aliud significat quam id a quo aliquid procedit', 'the word principle signifies only that whence another proceeds').
st_cite(quod_a_quo_in_divinis, '(implicitum:) quod significat id a quo aliquid procedit, in divinis dicitur, cum pater sit a quo procedit alius', '(implied:) what signifies that whence another proceeds is said in God, since the Father is the one from whom another proceeds').
st_cite(principium_communius, 'Latini doctores non utuntur nomine causae, sed solum nomine principii; cuius ratio est, quia principium communius est quam causa; unde hoc nomen causa videtur importare diversitatem substantiae, et dependentiam alicuius ab altero; quam non importat nomen principii', 'the Latin Doctors do not use the word cause, but only the word principle; the reason is because principle is a wider term than cause; hence the word cause seems to mean diversity of substance, and dependence of one from another; which is not implied in the word principle').
st_cite(minor_non_est_filius, 'licet attribuamus patri aliquid auctoritatis ratione principii, nihil tamen ad subiectionem vel minorationem quocumque modo pertinens, attribuimus filio vel spiritui sancto; secundum quem modum Hilarius dicit, donantis auctoritate pater maior est; sed minor non est filius, cui unum esse donatur', 'although we attribute to the Father something of authority by reason of His being the principle, still we do not attribute any kind of subjection or inferiority to the Son, or to the Holy Ghost; in this sense, Hilary says (De Trin. ix): by authority of the Giver, the Father is the greater; nevertheless the Son is not less to Whom oneness of nature is given').
st_cite(non_significat_prioritatem, 'licet hoc nomen principium, quantum ad id a quo imponitur ad significandum, videatur a prioritate sumptum; non tamen significat prioritatem, sed originem', 'although this word principle, as regards its derivation, seems to be taken from priority, still it does not signify priority, but origin').

%   ================================================================
%   a.2  Utrum hoc nomen pater sit proprie nomen divinae personae.

conclusio(st(i, 33, 2), prop(a, nomen_patris, properly_the_name_of_a_divine_person)).

ratio(st(i, 33, 2), obj(1),
      [ pater_significat_relationem - prop(a, nomen_patris, signifying_a_relation),
        persona_substantia_individua - prop(e, signifying_a_relation, properly_the_name_of_a_divine_person) ],
      prop(e, nomen_patris, properly_the_name_of_a_divine_person)).
ratio(st(i, 33, 2), obj(2),
      [ generans_communius - prop(a, nomen_patris, less_common_than_the_name_begetter),
        communius_magis_proprie - prop(e, less_common_than_the_name_begetter, properly_the_name_of_a_divine_person) ],
      prop(e, nomen_patris, properly_the_name_of_a_divine_person)).
ratio(st(i, 33, 2), obj(3),
      [ metaphorice_non_proprium - prop(e, said_by_metaphor, properly_the_name_of_a_divine_person),
        verbum_metaphorice_genitum - prop(a, nomen_patris, said_by_metaphor) ],
      prop(e, nomen_patris, properly_the_name_of_a_divine_person)).
ratio(st(i, 33, 2), obj(4),
      [ proprie_per_prius_de_deo - prop(a, properly_the_name_of_a_divine_person, said_first_of_god_than_of_creatures),
        generatio_per_prius_de_creaturis - prop(e, nomen_patris, said_first_of_god_than_of_creatures) ],
      prop(e, nomen_patris, properly_the_name_of_a_divine_person)).
ratio(st(i, 33, 2), sed_contra,
      [ pater_meus_es_tu - prop(a, nomen_patris, properly_the_name_of_a_divine_person) ],
      prop(a, nomen_patris, properly_the_name_of_a_divine_person)).
%   A person's proper name signifies that by which it is distinguished
%   from all others; the Father is distinguished by paternity, which
%   "Father" signifies.
ratio(st(i, 33, 2), respondeo,
      [ pater_significat_paternitatem - prop(a, nomen_patris, signifying_that_by_which_the_person_is_distinguished_from_all_others),
        nomen_proprium_personae - prop(a, signifying_that_by_which_the_person_is_distinguished_from_all_others, properly_the_name_of_a_divine_person) ],
      prop(a, nomen_patris, properly_the_name_of_a_divine_person)).
%   Ad 2's argument.
ratio(st(i, 33, 2), ad(2),
      [ paternitas_complementum - prop(a, nomen_patris, signifying_the_completion_of_generation),
        denominatio_a_perfectione - prop(a, signifying_the_completion_of_generation, properly_the_name_of_a_divine_person) ],
      prop(a, nomen_patris, properly_the_name_of_a_divine_person)).

%   Ad 1: with us relation is not a subsisting person; in God the
%   relation "Father" signifies is the subsisting person.
solutio(st(i, 33, 2), 1, distinguo(persona_substantia_individua, sensus(apud_nos_ubi_relatio_non_est_subsistens_persona), sensus(in_divinis_ubi_relatio_est_subsistens_persona))).
%   Ad 2: a thing is named chiefly from its perfection and end;
%   "begetter" signifies generation in the making, "Father" its
%   completion.
solutio(st(i, 33, 2), 2, distinguo(communius_magis_proprie, sensus(quantum_ad_nomina_quae_minus_determinant_modum_creaturae), sensus(cum_denominatio_a_perfectione_et_fine_fieri_debeat))).
%   Ad 3: the human word is not subsistent, so is not properly
%   "begotten"; the divine Word subsists in the divine nature, so is
%   properly Son, and His principle Father.
solutio(st(i, 33, 2), 3, distinguo(verbum_metaphorice_genitum, sensus(de_verbo_humano_quod_non_est_subsistens), sensus(de_verbo_divino_quod_est_subsistens_in_natura_divina))).
%   Ad 4: generation and paternity are said first of God as to the
%   thing signified, though not as to the mode of signifying.
solutio(st(i, 33, 2), 4, distinguo(generatio_per_prius_de_creaturis, sensus(quantum_ad_modum_significandi), sensus(quantum_ad_rem_significatam))).

st_cite(pater_significat_relationem, 'hoc enim nomen pater significat relationem', 'this name Father signifies relation').
st_cite(persona_substantia_individua, 'persona autem est substantia individua; non ergo hoc nomen pater est proprie nomen significativum personae', 'whereas person is an individual substance; therefore this name Father is not properly a name signifying a person').
st_cite(generans_communius, 'generans communius est quam pater, nam omnis pater est generans, sed non e converso', 'begetter is more common than father; for every father begets; but it is not so conversely').
st_cite(communius_magis_proprie, 'sed nomen communius magis proprie dicitur in divinis, ut dictum est; ergo magis proprium nomen est personae divinae generans et genitor, quam pater', 'but a more common term is more properly applied to God; therefore the more proper name of the divine person is begetter and genitor than Father').
st_cite(metaphorice_non_proprium, 'nihil quod secundum metaphoram dicitur, potest esse nomen proprium alicuius', 'a metaphorical term cannot be the proper name of anyone').
st_cite(verbum_metaphorice_genitum, 'sed verbum metaphorice apud nos dicitur genitum vel proles, et per consequens ille cuius est verbum, metaphorice dicitur pater; non ergo principium verbi in divinis potest proprie dici pater', 'now the word is by us metaphorically called begotten, or offspring; and consequently, he of whom is the word, is metaphorically called father; therefore the principle of the Word in God is not properly called Father').
st_cite(proprie_per_prius_de_deo, 'omne quod proprie dicitur in divinis, per prius dicitur de Deo quam de creaturis', 'everything which is said properly of God, is said of God first before creatures').
st_cite(generatio_per_prius_de_creaturis, 'sed generatio per prius videtur dici de creaturis quam de Deo, verior enim ibi videtur esse generatio, ubi aliquid procedit ab alio distinctum non secundum relationem tantum, sed etiam secundum essentiam; ergo nomen patris, quod a generatione sumitur, non videtur esse proprium alicuius divinae personae', 'but generation appears to apply to creatures before God; because generation seems to be truer when the one who proceeds is distinct from the one whence it proceeds, not only by relation but also by essence; therefore the name Father taken from generation does not seem to be the proper name of any divine person').
st_cite(pater_meus_es_tu, 'dicitur in Psalmo, ipse invocabit me, pater meus es tu', 'it is said (Ps. 88:27): He shall cry out to me: Thou art my Father').
st_cite(pater_significat_paternitatem, 'id autem per quod distinguitur persona patris ab omnibus aliis, est paternitas; unde proprium nomen personae patris est hoc nomen pater, quod significat paternitatem', 'now it is paternity which distinguishes the person of the Father from all other persons; hence this name Father, whereby paternity is signified, is the proper name of the person of the Father').
st_cite(nomen_proprium_personae, 'nomen proprium cuiuslibet personae significat id per quod illa persona distinguitur ab omnibus aliis', 'the proper name of any person signifies that whereby the person is distinguished from all other persons').
st_cite(paternitas_complementum, 'generatio autem significat ut in fieri, sed paternitas significat complementum generationis', 'now generation signifies something in process of being made, whereas paternity signifies the complement of generation').
st_cite(denominatio_a_perfectione, 'secundum philosophum, in II de anima, denominatio rei maxime debet fieri a perfectione et fine; et ideo potius est nomen divinae personae pater, quam generans vel genitor', 'according to the Philosopher (De Anima ii), a thing is denominated chiefly by its perfection, and by its end; and therefore the name Father is more expressive as regards the divine person than genitor or begetter').

%   ================================================================
%   a.3  Utrum hoc nomen pater dicatur in divinis per prius secundum
%        quod personaliter sumitur.

conclusio(st(i, 33, 3), prop(a, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)).

ratio(st(i, 33, 3), obj(1),
      [ commune_prius_proprio - if(prop(a, nomen_patris, proper_when_taken_personally_and_common_when_taken_essentially), prop(e, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)),
        pater_noster_toti_trinitati - prop(a, nomen_patris, proper_when_taken_personally_and_common_when_taken_essentially) ],
      prop(e, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)).
ratio(st(i, 33, 3), obj(2),
      [ eiusdem_rationis_non_per_prius - prop(e, said_by_one_ratio_personally_and_essentially, said_first_as_of_person_to_person_than_as_of_god_to_creature),
        accipere_commune - prop(a, nomen_patris, said_by_one_ratio_personally_and_essentially) ],
      prop(e, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)).
ratio(st(i, 33, 3), obj(3),
      [ primogenitus_omnis_creaturae - prop(a, filius, compared_with_creatures_in_the_ratio_of_filiation),
        comparatio_eiusdem_rationis - if(prop(a, filius, compared_with_creatures_in_the_ratio_of_filiation), prop(e, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)) ],
      prop(e, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)).
ratio(st(i, 33, 3), sed_contra,
      [ ab_aeterno_pater_filii - prop(a, nomen_patris, said_of_god_from_eternity_toward_the_son_and_from_time_toward_the_creature),
        aeternum_prius_temporali - prop(a, said_of_god_from_eternity_toward_the_son_and_from_time_toward_the_creature, said_first_as_of_person_to_person_than_as_of_god_to_creature) ],
      prop(a, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)).
%   A name is said first of that in which its whole ratio is perfectly
%   kept, then by likeness of what keeps something of it ("lion" of the
%   animal, then of a bold man); the perfect ratio of paternity and
%   filiation is in God the Father and God the Son, of one nature and
%   glory; in creatures only a likeness, of vestige, image, grace or
%   glory.
ratio(st(i, 33, 3), respondeo,
      [ perfecta_ratio_paternitatis - prop(a, nomen_patris, having_its_perfect_ratio_in_god_the_father_and_god_the_son_and_only_a_likeness_in_creatures),
        per_prius_de_perfecto - prop(a, having_its_perfect_ratio_in_god_the_father_and_god_the_son_and_only_a_likeness_in_creatures, said_first_as_of_person_to_person_than_as_of_god_to_creature) ],
      prop(a, nomen_patris, said_first_as_of_person_to_person_than_as_of_god_to_creature)).
%   Ad 1: common names said absolutely are prior in our understanding to
%   the proper; but common names implying a relation to creatures are
%   said after the proper that imply personal relations, since the
%   proceeding person proceeds as principle of the production of
%   creatures.
ratio(st(i, 33, 3), ad(1),
      [ communia_respectum_ad_creaturam - prop(a, nomen_patris, common_only_as_implying_a_relation_to_creatures) ],
      prop(a, nomen_patris, common_only_as_implying_a_relation_to_creatures)).
%   Ad 2: "receiving" is common to the creature and the Son not
%   univocally but by a remote likeness; the Son has by nature what He
%   receives, and so is only-begotten.
ratio(st(i, 33, 3), ad(2),
      [ non_secundum_univocationem - prop(e, nomen_patris, said_by_one_ratio_personally_and_essentially) ],
      prop(e, nomen_patris, said_by_one_ratio_personally_and_essentially)).

solutio(st(i, 33, 3), 1, distinguo(commune_prius_proprio, sensus(de_communibus_absolute_dictis), sensus(de_communibus_quae_important_respectum_ad_creaturam))).
solutio(st(i, 33, 3), 2, nego(accipere_commune)).
%   Ad 3: "et per hoc patet solutio ad tertium": the Son is called
%   firstborn of creatures by a remote likeness, not by one ratio.
solutio(st(i, 33, 3), 3, distinguo(primogenitus_omnis_creaturae, sensus(secundum_similitudinem_quandam_remotam), sensus(secundum_univocationem))).

st_cite(commune_prius_proprio, 'commune enim, secundum intellectum, est prius proprio; ergo per prius dicitur pater essentialiter sumptum, quam personaliter', 'in the intellect the common precedes the particular; therefore the word Father taken essentially has the prior sense than as taken personally').
st_cite(pater_noster_toti_trinitati, 'sed hoc nomen pater, secundum quod personaliter sumitur, est proprium personae patris, secundum vero quod sumitur essentialiter est commune toti Trinitati, nam toti Trinitati dicimus pater noster', 'but the word Father taken personally belongs to the person of the Father; and taken essentially it is common to the whole Trinity; for we say Our Father to the whole Trinity').
st_cite(eiusdem_rationis_non_per_prius, 'in his quae sunt eiusdem rationis, non est praedicatio per prius et posterius', 'in things of which the concept is the same there is no priority of predication').
st_cite(accipere_commune, 'sed paternitas et filiatio secundum unam rationem videntur dici secundum quod persona divina est pater filii, et secundum quod tota Trinitas est pater noster vel creaturae, cum, secundum Basilium, accipere sit commune creaturae et filio', 'but paternity and filiation seem to be of the same nature, according as a divine person is Father of the Son, and the whole Trinity is our Father, or the creature''s; since, according to Basil (Hom. xv, De Fide), to receive is common to the creature and to the Son').
st_cite(primogenitus_omnis_creaturae, 'filius comparatur creaturae in ratione filiationis vel generationis, secundum illud Coloss. I, qui est imago Dei invisibilis, primogenitus omnis creaturae', 'the Son is compared with the creature under the idea of filiation or generation, according to Col. 1:15: Who is the image of the invisible God, the firstborn of every creature').
st_cite(comparatio_eiusdem_rationis, 'inter ea quae non dicuntur secundum rationem unam, non potest esse comparatio; ergo non per prius dicitur in divinis paternitas personaliter sumpta, quam essentialiter; sed secundum rationem eandem', 'it is not possible to compare things which have not a common concept; therefore paternity taken as personal is not prior to, but has the same concept as, paternity taken essentially').
st_cite(ab_aeterno_pater_filii, 'ab aeterno autem Deus est pater filii, ex tempore autem pater est creaturae', 'but God is the Father of the Son from eternity; while He is the Father of the creature in time').
st_cite(aeternum_prius_temporali, 'aeternum prius est temporali; ergo per prius dicitur paternitas in Deo respectu filii, quam respectu creaturae', 'the eternal comes before the temporal; therefore paternity in God is taken in a personal sense as regards the Son, before it is so taken as regards the creature').
st_cite(perfecta_ratio_paternitatis, 'manifestum est autem ex praemissis quod perfecta ratio paternitatis et filiationis invenitur in Deo patre et Deo filio, quia patris et filii una est natura et gloria; sed in creatura filiatio invenitur respectu Dei, non secundum perfectam rationem, cum non sit una natura creatoris et creaturae; sed secundum aliqualem similitudinem', 'now it is manifest from the preceding that the perfect idea of paternity and filiation is to be found in God the Father, and in God the Son, because one is the nature and glory of the Father and the Son; but in the creature, filiation is found in relation to God, not in a perfect manner, since the Creator and the creature have not the same nature; but by way of a certain likeness').
st_cite(per_prius_de_perfecto, 'per prius dicitur nomen de illo in quo salvatur tota ratio nominis perfecte, quam de illo in quo salvatur secundum aliquid, de hoc enim dicitur quasi per similitudinem ad id in quo perfecte salvatur, quia omnia imperfecta sumuntur a perfectis', 'a name is applied to that wherein its whole signification is perfectly contained, before it is applied to that which only partially contains it; for the latter bears the name by reason of a kind of similitude to that which answers perfectly to the signification of the name; since all imperfect things are taken from perfect things').
st_cite(communia_respectum_ad_creaturam, 'communia quae important respectum ad creaturam, per posterius dicuntur quam propria quae important respectus personales, quia persona procedens in divinis, procedit ut principium productionis creaturarum', 'common terms which imply relation to creatures come after the proper terms which imply personal relations; because the person proceeding in God proceeds as the principle of the production of creatures').
st_cite(non_secundum_univocationem, 'accipere dicitur esse commune creaturae et filio, non secundum univocationem, sed secundum similitudinem quandam remotam, ratione cuius dicitur primogenitus creaturae', 'to receive may be said to be common to the creature and to the Son not in a univocal sense, but according to a certain remote similitude whereby He is called the First Born of creatures').

%   ================================================================
%   a.4  Utrum sit proprium patri esse ingenitum.

conclusio(st(i, 33, 4), prop(a, innascibilitas, a_property_proper_to_the_father)).
conclusio(st(i, 33, 4), prop(a, persona_patris, unbegotten)).

ratio(st(i, 33, 4), obj(1),
      [ proprietas_ponit_aliquid - prop(a, a_property_proper_to_the_father, positing_something_in_the_father),
        ingenitus_nihil_ponit - prop(e, innascibilitas, positing_something_in_the_father) ],
      prop(e, innascibilitas, a_property_proper_to_the_father)).
ratio(st(i, 33, 4), obj(2),
      [ spiritus_non_genitus - prop(a, spiritus_sanctus, unbegotten),
        non_proprium_patri - if(prop(a, spiritus_sanctus, unbegotten), prop(e, innascibilitas, a_property_proper_to_the_father)) ],
      prop(e, innascibilitas, a_property_proper_to_the_father)).
ratio(st(i, 33, 4), obj(3),
      [ ingenitus_significat_substantiam - prop(a, unbegotten, differing_in_substance_from_the_begotten),
        filius_non_differt - prop(e, persona_patris, differing_in_substance_from_the_begotten) ],
      prop(e, persona_patris, unbegotten)).
ratio(st(i, 33, 4), obj(4),
      [ plures_non_ab_alio - prop(a, innascibilitas, such_as_may_belong_to_several_persons),
        proprium_uni_soli - prop(e, such_as_may_belong_to_several_persons, a_property_proper_to_the_father) ],
      prop(e, innascibilitas, a_property_proper_to_the_father)).
ratio(st(i, 33, 4), obj(5),
      [ etiam_improcessibilis - if(prop(a, innascibilitas, a_property_proper_to_the_father), prop(a, persona_patris, having_non_procession_as_a_further_property)),
        non_ponitur_improcessibilitas - prop(e, persona_patris, having_non_procession_as_a_further_property) ],
      prop(e, innascibilitas, a_property_proper_to_the_father)).
ratio(st(i, 33, 4), sed_contra,
      [ proprietate_innascibilitatis - prop(a, innascibilitas, a_property_proper_to_the_father) ],
      prop(a, innascibilitas, a_property_proper_to_the_father)).
%   As in creatures a first principle is known in two ways, by its
%   relation to what is from it and by not being from another, so the
%   Father is known by paternity and common spiration, and, as principle
%   not from a principle, by not being from another: innascibility.
ratio(st(i, 33, 4), respondeo,
      [ innotescit_per_hoc_quod_non_est_ab_alio - prop(a, innascibilitas, that_by_which_the_father_is_known_as_principle_not_from_a_principle),
        principium_non_de_principio - prop(a, that_by_which_the_father_is_known_as_principle_not_from_a_principle, a_property_proper_to_the_father) ],
      prop(a, innascibilitas, a_property_proper_to_the_father)).
ratio(st(i, 33, 4), respondeo(2),
      [ pater_principium_non_de_principio - prop(a, persona_patris, a_principle_not_from_a_principle),
        quod_significat_ingenitus - prop(a, a_principle_not_from_a_principle, unbegotten) ],
      prop(a, persona_patris, unbegotten)).
%   Ad 4: as in every genus one first must be posited, so in the divine
%   nature one principle not from another; two unbegotten would be two
%   gods and two divine natures, since they would not be distinguished
%   by relative opposition.
ratio(st(i, 33, 4), ad(4),
      [ duo_innascibiles_duo_dii - prop(e, innascibilitas, such_as_may_belong_to_several_persons) ],
      prop(e, innascibilitas, such_as_may_belong_to_several_persons)).
%   Ad 5: the Father's property of not being from another is better
%   signified by removing the Son's nativity than the Holy Ghost's
%   procession, which has no special name and presupposes generation;
%   not being begotten, though principle of generation, He is not
%   proceeding either.
ratio(st(i, 33, 4), ad(5),
      [ per_remotionem_nativitatis - prop(a, persona_patris, signified_as_not_from_another_by_removing_the_birth_of_the_son_which_implies_not_proceeding) ],
      prop(a, persona_patris, signified_as_not_from_another_by_removing_the_birth_of_the_son_which_implies_not_proceeding)).

%   Ad 1: "unbegotten" imports the negation of passive generation, yet
%   is the Father's proper notion, as first and simple things are made
%   known by negations ("a point is that which has no part").
solutio(st(i, 33, 4), 1, distinguo(proprietas_ponit_aliquid, sensus(quantum_ad_proprietates_quae_positive_notificant), sensus(cum_prima_et_simplicia_per_negationes_notificentur))).
%   Ad 2: taken only negatively, as Jerome calls the Holy Ghost
%   unbegotten, it fits Him; taken as negation in the genus of personal
%   principle, or as being from no other at all, it is proper to the
%   Father, and imports no imperfection.
solutio(st(i, 33, 4), 2, distinguo(spiritus_non_genitus, sensus(si_ingenitum_negative_tantum_sumatur), sensus(prout_ingenitum_significat_quod_omnino_non_sit_ab_alio))).
%   Ad 3: "unbegotten" as "uncreated" is said by substance; as "not
%   begotten" it pertains to relation, as negation is reduced to the
%   genus of the affirmation.
solutio(st(i, 33, 4), 3, distinguo(ingenitus_significat_substantiam, sensus(prout_ingenitum_idem_significat_quod_increatum), sensus(prout_ingenitum_significat_id_quod_non_est_genitum_et_ad_relationem_pertinet))).
solutio(st(i, 33, 4), 4, nego(plures_non_ab_alio)).
solutio(st(i, 33, 4), 5, nego(etiam_improcessibilis)).

st_cite(proprietas_ponit_aliquid, 'omnis enim proprietas ponit aliquid in eo cuius est proprietas', 'every property supposes something in that of which it is the property').
st_cite(ingenitus_nihil_ponit, 'sed ingenitus nihil ponit in patre, sed removet tantum; ergo non significat proprietatem patris', 'but unbegotten supposes nothing in the Father; it only removes something; therefore it does not signify a property of the Father').
st_cite(spiritus_non_genitus, 'si negative, tunc quidquid non est genitum, potest dici ingenitum; sed spiritus sanctus non est genitus, neque etiam essentia divina', 'if negatively, then whatever is not begotten can be called unbegotten; and the Holy Ghost is not begotten; neither is the divine essence').
st_cite(non_proprium_patri, 'ergo ingenitum etiam eis convenit, et sic non est proprium patri; si autem privative sumatur, cum omnis privatio significet imperfectionem in privato, sequitur quod persona patris sit imperfecta; quod est impossibile', 'so unbegotten belongs also to them; and thus it is not proper to the Father; but if it be taken privatively, as every privation signifies imperfection in the thing which is the subject of privation, it follows that the person of the Father is imperfect; which cannot be').
st_cite(ingenitus_significat_substantiam, 'ingenitus in divinis non significat relationem, quia non dicitur relative, significat ergo substantiam; ingenitus igitur et genitus secundum substantiam differunt', 'in God, unbegotten does not signify relation, for it is not used relatively; therefore it signifies substance; therefore unbegotten and begotten signify substance, and differ in substance').
st_cite(filius_non_differt, 'filius autem, qui est genitus, non differt a patre secundum substantiam; pater ergo non debet dici ingenitus', 'but the Son, Who is begotten, does not differ from the Father in substance; therefore the Father ought not to be called unbegotten').
st_cite(plures_non_ab_alio, 'sed cum sint plures ab alio procedentes in divinis, nihil videtur prohibere quin etiam sint plures ab alio non existentes', 'but, since there are more than one in God proceeding from another, there is nothing to prevent several not receiving their being from another').
st_cite(proprium_uni_soli, 'proprium est quod uni soli convenit; non igitur est proprium patri esse ingenitum', 'property means what belongs to one alone; therefore the Father is not alone unbegotten').
st_cite(etiam_improcessibilis, 'sicut pater est principium personae genitae, ita et personae procedentis; si ergo propter oppositionem quam habet ad personam genitam, proprium patris ponitur esse quod sit ingenitus; etiam proprium eius debet poni quod sit improcessibilis', 'as the Father is the principle of the person begotten, so is He of the person proceeding; so if by reason of His opposition to the person begotten, it is proper to the Father to be unbegotten, it should also be proper to Him to be unproceeding').
st_cite(non_ponitur_improcessibilitas, '(implicitum:) improcessibilitas non ponitur proprietas patris praeter innascibilitatem', '(implied:) to be unproceeding is not posited as a property of the Father besides innascibility').
st_cite(proprietate_innascibilitatis, 'dicit Hilarius, IV de Trin.: est unus ab uno, scilicet ab ingenito genitus, proprietate videlicet in unoquoque et innascibilitatis et originis', 'Hilary says (De Trin. iv): one is from one, that is, the begotten from the unbegotten, namely, by the property in each one respectively of innascibility and origin').
st_cite(innotescit_per_hoc_quod_non_est_ab_alio, 'inquantum autem est principium non de principio, innotescit per hoc, quod non est ab alio, quod pertinet ad proprietatem innascibilitatis, quam significat hoc nomen ingenitus', 'but as the principle, not from a principle He is revealed by the fact that He is not from another; and this belongs to the property of innascibility, signified by this word unbegotten').
st_cite(principium_non_de_principio, 'sicut in creaturis invenitur principium primum et principium secundum, ita in personis divinis, in quibus non est prius et posterius, invenitur principium non de principio, quod est pater, et principium a principio, quod est filius; in rebus autem creatis aliquod principium primum innotescit dupliciter, uno quidem modo, inquantum est principium primum per hoc quod habet relationem ad ea quae ab ipso sunt; alio modo, inquantum est primum principium per hoc quod non est ab alio', 'as in creatures there exist a first principle and a secondary principle, so also in the divine persons, in whom there is no before or after, is formed the principle not from a principle, Who is the Father; and the principle from a principle, Who is the Son; now in things created a first principle is known in two ways; in one way as the first principle, by reason of its having a relation to what proceeds from itself; in another way, inasmuch as it is a first principle by reason of its not being from another').
st_cite(pater_principium_non_de_principio, 'in personis divinis invenitur principium non de principio, quod est pater', 'in the divine persons is formed the principle not from a principle, Who is the Father').
st_cite(quod_significat_ingenitus, 'inquantum autem est principium non de principio, innotescit per hoc, quod non est ab alio, quod pertinet ad proprietatem innascibilitatis, quam significat hoc nomen ingenitus', 'as the principle, not from a principle He is revealed by the fact that He is not from another; and this belongs to the property of innascibility, signified by this word unbegotten').
st_cite(duo_innascibiles_duo_dii, 'sicut in quolibet genere oportet ponere unum primum, ita in divina natura oportet ponere unum principium quod non sit ab alio, quod ingenitum dicitur; ponere igitur duos innascibiles, est ponere duos deos, et duas naturas divinas; et hoc praecipue quia, si essent duo innascibiles, unus eorum non esset ab alio, et sic non distinguerentur oppositione relativa', 'as in every genus we must admit something first; so in the divine nature there must be some one principle which is not from another, and which we call unbegotten; to admit two innascibles is to suppose the existence of two Gods, and two divine natures; this applies especially, because, if there were two innascibles, one would not be from the other, and they would not be distinguished by relative opposition').
st_cite(per_remotionem_nativitatis, 'proprietas patris prout non est ab alio, potius significatur per remotionem nativitatis filii, quam per remotionem processionis spiritus sancti; tum quia processio spiritus sancti non habet nomen speciale; tum quia etiam ordine naturae praesupponit generationem filii; unde, remoto a patre quod non sit genitus, cum tamen sit principium generationis, sequitur consequenter quod non sit procedens processione spiritus sancti', 'the property of the Father, whereby He is not from another, is more clearly signified by the removal of the nativity of the Son, than by the removal of the procession of the Holy Ghost; both because the procession of the Holy Ghost has no special name, and because also in the order of nature it presupposes the generation of the Son; hence, it being denied of the Father that He is begotten, although He is the principle of generation, it follows, as a consequence, that He does not proceed by the procession of the Holy Ghost').
