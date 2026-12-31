/*  summa/prima_pars/q039.pl -- I q.39, De personis in comparatione ad
    essentiam: the arguments of the eight articles.

    In God essence and person are the same in reality, and the persons
    are really distinct by their opposed relations (a.1); the three
    persons are rightly said to be "of one essence", the genitive
    designating the form (a.2); substantive essential names, as "God",
    are said of the three in the singular (a.3); "God", signifying the
    essence as in one having it, can stand for a person, so that "God
    begot God" is true (a.4); "essence", signifying it as an abstract
    form, cannot, so that "essence begets essence" is false (a.5); "God
    is the Trinity" is true, as "God" of itself stands for the essence
    (a.6); the essential attributes are fittingly appropriated to the
    persons, for the manifestation of the faith (a.7); and the doctors'
    appropriations follow the fourfold consideration of God that our
    intellect takes from creatures (a.8).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in divinis essentia sit idem quod persona.

conclusio(st(i, 39, 1), prop(a, essentia_divina, the_same_in_reality_as_a_divine_person)).

ratio(st(i, 39, 1), obj(1),
      [ unum_suppositum_unius_naturae - prop(a, the_same_in_reality_as_a_divine_person, having_only_one_supposit_of_its_nature),
        una_essentia_tres_personae - prop(e, essentia_divina, having_only_one_supposit_of_its_nature) ],
      prop(e, essentia_divina, the_same_in_reality_as_a_divine_person)).
ratio(st(i, 39, 1), obj(2),
      [ affirmatio_et_negatio - prop(a, the_same_in_reality_as_a_divine_person, such_that_nothing_is_denied_of_it_that_is_affirmed_of_a_person),
        persona_distincta_essentia_non - prop(e, essentia_divina, such_that_nothing_is_denied_of_it_that_is_affirmed_of_a_person) ],
      prop(e, essentia_divina, the_same_in_reality_as_a_divine_person)).
ratio(st(i, 39, 1), obj(3),
      [ nihil_subiicitur_sibi - prop(e, the_same_in_reality_as_a_divine_person, such_that_a_divine_person_is_subject_to_it),
        persona_subiicitur_essentiae - prop(a, essentia_divina, such_that_a_divine_person_is_subject_to_it) ],
      prop(e, essentia_divina, the_same_in_reality_as_a_divine_person)).
ratio(st(i, 39, 1), sed_contra,
      [ personam_patris_substantiam_patris - prop(a, essentia_divina, said_when_we_say_the_person_of_the_father),
        personam_patris_implicitum - prop(a, said_when_we_say_the_person_of_the_father, the_same_in_reality_as_a_divine_person) ],
      prop(a, essentia_divina, the_same_in_reality_as_a_divine_person)).
%   Divine simplicity requires that in God essence and suppositum be the
%   same, which in intellectual substances is the person; the relations
%   are the divine essence itself, and differ from it only in reason,
%   while they are really distinct from their opposite relations.
ratio(st(i, 39, 1), respondeo,
      [ simplicitas_essentia_et_suppositum - prop(a, essentia_divina, the_same_in_reality_as_its_supposit),
        suppositum_est_persona - prop(a, the_same_in_reality_as_its_supposit, the_same_in_reality_as_a_divine_person) ],
      prop(a, essentia_divina, the_same_in_reality_as_a_divine_person)).
%   Ad 1: in creatures supposits cannot be distinguished by relations;
%   in God the relations subsist, and distinguish the supposits without
%   distinguishing the essence.
ratio(st(i, 39, 1), ad(1),
      [ relationes_subsistentes_distinguunt - prop(e, essentia_divina, having_only_one_supposit_of_its_nature) ],
      prop(e, essentia_divina, having_only_one_supposit_of_its_nature)).

solutio(st(i, 39, 1), 1, nego(unum_suppositum_unius_naturae)).
%   Ad 2: inasmuch as essence and person differ in reason, something can
%   be affirmed of the one and denied of the other.
solutio(st(i, 39, 1), 2, distinguo(affirmatio_et_negatio, sensus(de_his_quae_sunt_idem_re_et_ratione), sensus(de_his_quae_sunt_idem_re_sed_differunt_secundum_intelligentiae_rationem))).
%   Ad 3: we name divine things after the mode of creatures, whose
%   individuals are "subjects"; there is no subjection in reality.
solutio(st(i, 39, 1), 3, distinguo(persona_subiicitur_essentiae, sensus(secundum_modum_nominandi_ex_rebus_creatis), sensus(quasi_sit_ibi_subiectio_secundum_rem))).

st_cite(unum_suppositum_unius_naturae, 'in quibuscumque enim essentia est idem quod persona seu suppositum, oportet quod sit tantum unum suppositum unius naturae, ut patet in omnibus substantiis separatis', 'in whatever things essence is the same as person or supposit, there can be only one supposit of one nature, as is clear in the case of all separate substances').
st_cite(una_essentia_tres_personae, 'sed in divinis est una essentia et tres personae, ut ex supra dictis patet; ergo essentia non est idem quod persona', 'but in God there is one essence and three persons, as is clear from what is above expounded; therefore essence is not the same as person').
st_cite(affirmatio_et_negatio, 'affirmatio et negatio simul et semel non verificantur de eodem', 'affirmation and negation at the same time and in the same respect cannot be true of the same subject').
st_cite(persona_distincta_essentia_non, 'sed affirmatio et negatio verificantur de essentia et persona, nam persona est distincta, essentia vero non est distincta; ergo persona et essentia non sunt idem', 'but affirmation and negation are true of essence and of person; for person is distinct, whereas essence is not; therefore person and essence are not the same').
st_cite(nihil_subiicitur_sibi, 'nihil subiicitur sibi ipsi', 'nothing can be subject to itself').
st_cite(persona_subiicitur_essentiae, 'sed persona subiicitur essentiae, unde suppositum vel hypostasis nominatur; ergo persona non est idem quod essentia', 'but person is subject to essence; whence it is called supposit or hypostasis; therefore person is not the same as essence').
st_cite(personam_patris_substantiam_patris, 'Augustinus dicit, VII de Trin., cum dicimus personam patris, non aliud dicimus quam substantiam patris', 'Augustine says (De Trin. vii, 6): when we say the person of the Father we mean nothing else but the substance of the Father').
st_cite(personam_patris_implicitum, '(implicitum:) quod dicitur cum dicimus personam patris, idem est re quod persona divina', '(implicit:) what is said when we say the person of the Father is the same in reality as a divine person').
st_cite(simplicitas_essentia_et_suppositum, 'ostensum est enim supra quod divina simplicitas hoc requirit, quod in Deo sit idem essentia et suppositum', 'it has been shown above that the divine simplicity requires that in God essence is the same as suppositum').
st_cite(suppositum_est_persona, 'quod in substantiis intellectualibus nihil est aliud quam persona; ... ex quo sequitur quod in Deo non sit aliud essentia quam persona secundum rem; et tamen quod personae realiter ab invicem distinguantur', 'which in intellectual substances is nothing else than person; ... hence it follows that in God essence is not really distinct from person; and yet that the persons are really distinguished from each other').
st_cite(relationes_subsistentes_distinguunt, 'in divinis autem relationes sunt subsistentes, et ideo, secundum quod habent oppositionem ad invicem, possunt distinguere supposita; neque tamen distinguitur essentia, quia relationes ipsae non distinguuntur ab invicem secundum quod sunt realiter idem cum essentia', 'but in God the relations are subsisting, and so by reason of their mutual opposition they distinguish the supposita; and yet the essence is not distinguished, because the relations themselves are not distinguished from each other so far as they are identified with the essence').

%   ================================================================
%   a.2  Utrum sit dicendum tres personas esse unius essentiae.

conclusio(st(i, 39, 2), prop(a, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).

ratio(st(i, 39, 2), obj(1),
      [ hilarius_per_substantiam_tria - prop(a, tres_personae, three_by_substance),
        substantia_est_essentia - if(prop(a, tres_personae, three_by_substance), prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)) ],
      prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
ratio(st(i, 39, 2), obj(2),
      [ non_affirmandum_nisi_expressum - prop(a, rightly_said_of_god, expressed_in_holy_scripture),
        nunquam_in_scriptura_unius_essentiae - prop(e, locutio_tres_personae_unius_essentiae, expressed_in_holy_scripture) ],
      prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
ratio(st(i, 39, 2), obj(3),
      [ sufficeret_unius_naturae - prop(a, locutio_tres_personae_unius_essentiae, saying_no_more_than_that_they_are_of_one_nature),
        sufficeret_implicitum - prop(e, saying_no_more_than_that_they_are_of_one_nature, rightly_said_of_god) ],
      prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
ratio(st(i, 39, 2), obj(4),
      [ non_consuevit_persona_essentiae - prop(e, saying_that_the_person_is_of_the_essence, rightly_said_of_god),
        locutio_dicit_personam_essentiae - prop(a, locutio_tres_personae_unius_essentiae, saying_that_the_person_is_of_the_essence) ],
      prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
ratio(st(i, 39, 2), obj(5),
      [ non_ex_una_essentia - prop(e, signifying_the_essence_as_other_than_the_person, rightly_said_of_god),
        sicut_praepositiones_ita_obliqui - prop(a, locutio_tres_personae_unius_essentiae, signifying_the_essence_as_other_than_the_person) ],
      prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
ratio(st(i, 39, 2), obj(6),
      [ erroris_occasio_non_dicendum - prop(e, giving_occasion_of_error, rightly_said_of_god),
        datur_erroris_occasio - prop(a, locutio_tres_personae_unius_essentiae, giving_occasion_of_error) ],
      prop(e, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
ratio(st(i, 39, 2), sed_contra,
      [ homousion_idem_significat - prop(a, locutio_tres_personae_unius_essentiae, signifying_the_same_as_homousion),
        homousion_firmatum_nicaeae - prop(a, signifying_the_same_as_homousion, rightly_said_of_god) ],
      prop(a, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
%   Our intellect names divine things after the mode of creatures, where
%   the nature is as the form and the individual as its supposit; so the
%   essence is signified as the form of the three persons, and they are
%   said to be "of one essence", the genitive designating the form.
ratio(st(i, 39, 2), respondeo,
      [ genitivi_in_designatione_formae - prop(a, locutio_tres_personae_unius_essentiae, construing_the_genitive_as_designating_the_form),
        essentia_ut_forma_trium - prop(a, construing_the_genitive_as_designating_the_form, rightly_said_of_god) ],
      prop(a, locutio_tres_personae_unius_essentiae, rightly_said_of_god)).
%   Ad 3: nature designates the principle of action, essence is from
%   being; things of one nature agree in some act, but only things that
%   have one being are of one essence.
ratio(st(i, 39, 2), ad(3),
      [ magis_exprimitur_unitas - prop(e, locutio_tres_personae_unius_essentiae, saying_no_more_than_that_they_are_of_one_nature) ],
      prop(e, locutio_tres_personae_unius_essentiae, saying_no_more_than_that_they_are_of_one_nature)).
%   Ad 5: "ex" designates an efficient or material cause, which is
%   distinct from what it causes; the genitive signifies the essence as
%   form, and a thing can be its form.
ratio(st(i, 39, 2), ad(5),
      [ genitivus_ut_forma_non_aliud - prop(e, locutio_tres_personae_unius_essentiae, signifying_the_essence_as_other_than_the_person) ],
      prop(e, locutio_tres_personae_unius_essentiae, signifying_the_essence_as_other_than_the_person)).

%   Ad 1: "substance" is there taken for hypostasis, not for essence.
solutio(st(i, 39, 2), 1, distinguo(hilarius_per_substantiam_tria, sensus(substantia_sumpta_pro_hypostasi), sensus(substantia_sumpta_pro_essentia))).
%   Ad 2: not found in Scripture in these words, but in this sense.
solutio(st(i, 39, 2), 2, distinguo(nunquam_in_scriptura_unius_essentiae, sensus(quantum_ad_haec_verba), sensus(quantum_ad_hunc_sensum))).
solutio(st(i, 39, 2), 3, nego(sufficeret_unius_naturae)).
%   Ad 4: the thing having a form is not said to be "of" the form unless
%   something is added to designate it, as "of one essence".
solutio(st(i, 39, 2), 4, distinguo(non_consuevit_persona_essentiae, sensus(nisi_aliquid_addatur_ad_designationem_essentiae), sensus(cum_aliquid_additur_ad_designationem_essentiae))).
solutio(st(i, 39, 2), 5, nego(sicut_praepositiones_ita_obliqui)).
%   Ad 6: if homousion is ill understood, what is that to me who
%   understand it well?
solutio(st(i, 39, 2), 6, distinguo(datur_erroris_occasio, sensus(male_intelligentibus), sensus(bene_intelligentibus))).

st_cite(hilarius_per_substantiam_tria, 'dicit enim Hilarius, in libro de Synod., quod pater et filius et spiritus sanctus sunt quidem per substantiam tria, per consonantiam vero unum', 'Hilary says (De Synod.) that the Father, Son, and Holy Ghost are indeed three by substance, but one in harmony').
st_cite(substantia_est_essentia, 'sed substantia Dei est eius essentia; ergo tres personae non sunt unius essentiae', 'but the substance of God is His essence; therefore the three persons are not of one essence').
st_cite(non_affirmandum_nisi_expressum, 'non est affirmandum aliquid de divinis, quod auctoritate Scripturae sacrae non est expressum, ut patet per Dionysium, I cap. de Div. Nom.', 'nothing is to be affirmed of God except what can be confirmed by the authority of Holy Scripture, as appears from Dionysius (Div. Nom. i)').
st_cite(nunquam_in_scriptura_unius_essentiae, 'sed nunquam in Scriptura sacra exprimitur quod pater et filius et spiritus sanctus sunt unius essentiae; ergo hoc non est asserendum', 'but Holy Writ never says that the Father, Son, and Holy Ghost are of one essence; therefore this should not be asserted').
st_cite(sufficeret_unius_naturae, 'natura divina est idem quod essentia; sufficeret ergo dicere quod tres personae sunt unius naturae', 'the divine nature is the same as the divine essence; it suffices therefore to say that the three persons are of one nature').
st_cite(sufficeret_implicitum, '(implicitum:) quod nihil plus dicit quam tres personas esse unius naturae, non convenienter additur', '(implicit:) what says no more than that the three persons are of one nature is not fittingly added').
st_cite(non_consuevit_persona_essentiae, 'non consuevit dici quod persona sit essentiae, sed magis quod essentia sit personae', 'it is not usual to say that the person is of the essence; but rather that the essence is of the person').
st_cite(locutio_dicit_personam_essentiae, 'ergo neque convenienter videtur dici quod tres personae sunt unius essentiae', 'therefore it does not seem fitting to say that the three persons are of one essence').
st_cite(non_ex_una_essentia, 'Augustinus dicit quod non dicimus tres personas esse ex una essentia, ne intelligatur in divinis aliud esse essentia et persona', 'Augustine says (De Trin. vii, 6) that we do not say that the three persons are from one essence, lest we should seem to indicate a distinction between the essence and the persons in God').
st_cite(sicut_praepositiones_ita_obliqui, 'sed sicut praepositiones sunt transitivae, ita et obliqui; ergo, pari ratione, non est dicendum quod tres personae sunt unius essentiae', 'but prepositions which imply transition, denote the oblique case; therefore it is equally wrong to say that the three persons are of one essence').
st_cite(erroris_occasio_non_dicendum, 'id quod potest esse erroris occasio, non est in divinis dicendum', 'nothing should be said of God which can be occasion of error').
st_cite(datur_erroris_occasio, 'sed cum dicuntur tres personae unius essentiae vel substantiae datur erroris occasio', 'now, to say that the three persons are of one essence or substance, furnishes occasion of error').
st_cite(homousion_idem_significat, 'Augustinus dicit, in libro II contra Maximinum, quod hoc nomen homousion ... idem significat quod tres personas esse unius essentiae', 'Augustine says (Contra Maxim. iii) that the word homoousion ... means that the three persons are of one essence').
st_cite(homousion_firmatum_nicaeae, 'hoc nomen homousion, quod in Concilio Nicaeno adversus Arianos firmatum est', 'the word homoousion, which the Council of Nicaea adopted against the Arians').
st_cite(genitivi_in_designatione_formae, 'dicimus unam essentiam esse trium personarum; et tres personas unius essentiae, ut intelligantur isti genitivi construi in designatione formae', 'we say that the one essence is of the three persons, and three persons of the one essence, provided that these genitives be understood as designating the form').
st_cite(essentia_ut_forma_trium, 'propter hoc etiam in divinis, quantum ad modum significandi, essentia significatur ut forma trium personarum; ... rem autem habentem formam non dicimus esse formae, nisi cum adiectione alicuius adiectivi, quod designat illam formam', 'so in God, as to the mode of signification, the essence is signified as the form of the three persons; ... but we do not speak of the thing having a form as of the form, unless some adjective qualifies the form').
st_cite(magis_exprimitur_unitas, 'possunt dici aliqua unius naturae, quae conveniunt in aliquo actu, sicut omnia calefacientia, sed unius essentiae dici non possunt, nisi quorum est unum esse; et ideo magis exprimitur unitas divina per hoc quod dicitur quod tres personae sunt unius essentiae, quam si diceretur quod sunt unius naturae', 'things may be described as of one nature which agree in some action, as all things which give heat; but only those things can be called of one essence which have one being; so the divine unity is better described by saying that the three persons are of one essence, than by saying they are of one nature').
st_cite(genitivus_ut_forma_non_aliud, 'aliquid tamen est sua forma, ut patet in omnibus rebus immaterialibus; et ideo per hoc quod dicimus tres personas unius essentiae, significando essentiam in habitudine formae, non ostenditur aliud esse essentia quam persona, quod ostenderetur, si diceremus tres personas ex eadem essentia', 'yet a thing may be its own form, as appears in all immaterial things; so, when we say, three persons of one essence, taking essence as having the aspect of form, we do not mean that essence is different from person, which we should mean if we said, three persons from the same essence').

%   ================================================================
%   a.3  Utrum nomina essentialia praedicentur singulariter de tribus
%   personis.

conclusio(st(i, 39, 3), prop(a, nomen_deus, predicated_of_the_three_persons_in_the_singular)).

ratio(st(i, 39, 3), obj(1),
      [ deus_habens_deitatem - prop(a, nomen_deus, signifying_one_having_deity),
        tres_habentes_deitatem - prop(e, signifying_one_having_deity, predicated_of_the_three_persons_in_the_singular) ],
      prop(e, nomen_deus, predicated_of_the_three_persons_in_the_singular)).
ratio(st(i, 39, 3), obj(2),
      [ elohim_dii - prop(a, nomen_deus, rendering_the_hebrew_elohim),
        elohim_propter_pluralitatem - prop(e, rendering_the_hebrew_elohim, predicated_of_the_three_persons_in_the_singular) ],
      prop(e, nomen_deus, predicated_of_the_three_persons_in_the_singular)).
ratio(st(i, 39, 3), obj(3),
      [ res_pluraliter - prop(a, nomen_res, predicated_of_the_three_persons_in_the_plural),
        ergo_et_alia_essentialia - if(prop(a, nomen_res, predicated_of_the_three_persons_in_the_plural), prop(e, nomen_deus, predicated_of_the_three_persons_in_the_singular)) ],
      prop(e, nomen_deus, predicated_of_the_three_persons_in_the_singular)).
ratio(st(i, 39, 3), obj(4),
      [ dicimus_tres_personas - prop(a, nomen_personae, predicated_of_the_three_persons_in_the_plural),
        eadem_ratione_tres_deos - if(prop(a, nomen_personae, predicated_of_the_three_persons_in_the_plural), prop(e, nomen_deus, predicated_of_the_three_persons_in_the_singular)) ],
      prop(e, nomen_deus, predicated_of_the_three_persons_in_the_singular)).
ratio(st(i, 39, 3), sed_contra,
      [ deus_unus_est - prop(a, nomen_deus, said_of_the_lord_in_the_words_deus_unus_est),
        deus_unus_implicitum - prop(a, said_of_the_lord_in_the_words_deus_unus_est, predicated_of_the_three_persons_in_the_singular) ],
      prop(a, nomen_deus, predicated_of_the_three_persons_in_the_singular)).
%   Substantive names have unity or multitude from the form they
%   signify, adjectives from their supposits; the divine essence,
%   signified as a form, is simple and supremely one: so names that
%   signify it substantively are said of the three in the singular.
ratio(st(i, 39, 3), respondeo,
      [ deus_substantive - prop(a, nomen_deus, signifying_the_essence_substantively),
        substantive_singulariter - prop(a, signifying_the_essence_substantively, predicated_of_the_three_persons_in_the_singular) ],
      prop(a, nomen_deus, predicated_of_the_three_persons_in_the_singular)).
%   Ad 4: the form signified by "person" is not the essence but
%   personality, and there are three personalities.
ratio(st(i, 39, 3), ad(4),
      [ forma_personae_personalitas - prop(a, nomen_personae, signifying_personality_which_is_threefold_in_god),
        personalitas_pluraliter - prop(e, signifying_personality_which_is_threefold_in_god, signifying_the_essence_substantively) ],
      prop(e, nomen_personae, signifying_the_essence_substantively)).

%   Ad 1: "God" is said substantively, "having deity" adjectively; so
%   though there are three having deity, it does not follow that there
%   are three Gods.
solutio(st(i, 39, 3), 1, distinguo(tres_habentes_deitatem, sensus(de_eo_quod_essentiam_adiective_significat), sensus(de_eo_quod_essentiam_substantive_significat))).
%   Ad 2: as the Greeks say three hypostases, so the Hebrew says
%   "Elohim" in the plural; we say neither "gods" nor "substances".
solutio(st(i, 39, 3), 2, distinguo(elohim_propter_pluralitatem, sensus(secundum_modum_loquendi_linguae_hebraeae), sensus(secundum_modum_loquendi_nostrum))).
%   Ad 3: "thing" is a transcendental: as pertaining to relation it is
%   said in the plural, as pertaining to substance in the singular.
solutio(st(i, 39, 3), 3, distinguo(res_pluraliter, sensus(secundum_quod_res_pertinet_ad_relationem), sensus(secundum_quod_res_pertinet_ad_substantiam))).
solutio(st(i, 39, 3), 4, nego(eadem_ratione_tres_deos)).

st_cite(deus_habens_deitatem, 'sicut enim homo significatur ut habens humanitatem, ita Deus significatur ut habens deitatem', 'as man signifies one that has humanity, so God signifies one that has Godhead').
st_cite(tres_habentes_deitatem, 'sed tres personae sunt tres habentes deitatem; ergo tres personae sunt tres dii', 'but the three persons are three who have Godhead; therefore the three persons are three Gods').
st_cite(elohim_dii, 'Gen. I, ubi dicitur, in principio creavit Deus caelum et terram, Hebraica veritas habet Elohim, quod potest interpretari dii, sive iudices', 'Gen. 1:1, where it is said, In the beginning God created heaven and earth, the Hebrew original has Elohim, which may be rendered Gods or Judges').
st_cite(elohim_propter_pluralitatem, 'et hoc dicitur propter pluralitatem personarum; ergo tres personae sunt plures dii, et non unus Deus', 'and this word is used on account of the plurality of persons; therefore the three persons are several Gods, and not one God').
st_cite(res_pluraliter, 'hoc nomen res, cum absolute dicatur, videtur ad substantiam pertinere; sed hoc nomen pluraliter praedicatur de tribus personis, dicit enim Augustinus, in libro de Doctr. Christ., res quibus fruendum est, sunt pater et filius et spiritus sanctus', 'this word thing when it is said absolutely, seems to belong to substance; but it is predicated of the three persons in the plural; for Augustine says (De Doctr. Christ. i, 5): the things that are the objects of our future glory are the Father, Son and Holy Ghost').
st_cite(ergo_et_alia_essentialia, 'ergo et alia nomina essentialia pluraliter praedicari possunt de tribus personis', 'therefore other essential names can be predicated in the plural of the three persons').
st_cite(dicimus_tres_personas, 'sicut hoc nomen Deus significat habentem deitatem, ita hoc nomen persona significat subsistentem in natura aliqua intellectuali; sed dicimus tres personas', 'as this word God signifies a being who has Deity, so also this word person signifies a being subsisting in an intellectual nature; but we say there are three persons').
st_cite(eadem_ratione_tres_deos, 'ergo, eadem ratione, dicere possumus tres deos', 'so for the same reason we can say there are three Gods').
st_cite(deus_unus_est, 'dicitur Deut. VI, audi, Israel, dominus Deus tuus, Deus unus est', 'it is said (Dt. 6:4): Hear, O Israel, the Lord thy God is one God').
st_cite(deus_unus_implicitum, '(implicitum:) quod Scriptura dicit Deum unum esse, singulariter de tribus personis praedicatur', '(implicit:) what Scripture says is one God is predicated of the three persons in the singular').
st_cite(deus_substantive, 'nomina significantia divinam essentiam substantive', 'names which signify the divine essence substantively').
st_cite(substantive_singulariter, 'ea quidem quae substantive essentiam significant, praedicantur de tribus personis singulariter tantum, et non pluraliter; ... in divinis autem essentia divina significatur per modum formae, ut dictum est quae quidem simplex est et maxime una', 'those which signify the essence substantively are predicated of the three persons in the singular only, and not in the plural; ... in God the divine essence is signified by way of form, as above explained, which, indeed, is simple and supremely one').
st_cite(forma_personae_personalitas, 'forma significata per hoc nomen persona, non est essentia vel natura, sed personalitas; unde, cum sint tres personalitates, idest tres personales proprietates, in patre et filio et spiritu sancto', 'the form signified by the word person is not essence or nature, but personality; so, as there are three personalities, that is, three personal properties in the Father, Son and Holy Ghost').
st_cite(personalitas_pluraliter, 'non singulariter, sed pluraliter praedicatur de tribus', 'it is predicated of the three, not in the singular, but in the plural').

%   ================================================================
%   a.4  Utrum nomina essentialia concretiva possint supponere pro
%   persona.

conclusio(st(i, 39, 4), prop(a, nomen_deus, able_to_stand_for_a_person)).
conclusio(st(i, 39, 4), prop(a, locutio_deus_genuit_deum, a_true_locution)).

ratio(st(i, 39, 4), obj(1),
      [ terminus_singularis_idem_supponit - prop(e, a_singular_term_signifying_the_essence, able_to_stand_for_a_person),
        deus_terminus_singularis - prop(a, nomen_deus, a_singular_term_signifying_the_essence) ],
      prop(e, nomen_deus, able_to_stand_for_a_person)).
ratio(st(i, 39, 4), obj(2),
      [ deus_creat_pro_essentia - prop(a, nomen_deus, standing_for_a_person_only_by_restriction_from_the_predicate),
        non_restringitur_ratione_significationis - prop(e, standing_for_a_person_only_by_restriction_from_the_predicate, able_to_stand_for_a_person) ],
      prop(e, nomen_deus, able_to_stand_for_a_person)).
ratio(st(i, 39, 4), obj(3),
      [ deus_generans_et_non_generans - if(prop(a, locutio_deus_genuit_deum, a_true_locution), prop(a, locutio_sunt_duo_dii, a_true_locution)),
        non_duo_dii - prop(e, locutio_sunt_duo_dii, a_true_locution) ],
      prop(e, locutio_deus_genuit_deum, a_true_locution)).
ratio(st(i, 39, 4), obj(4),
      [ aut_se_deum_aut_alium - if(prop(a, locutio_deus_genuit_deum, a_true_locution), prop(a, locutio_genuit_se_deum_vel_alium_deum, a_true_locution)),
        neque_se_neque_alium - prop(e, locutio_genuit_se_deum_vel_alium_deum, a_true_locution) ],
      prop(e, locutio_deus_genuit_deum, a_true_locution)).
ratio(st(i, 39, 4), obj(5),
      [ si_deum_qui_non_est_pater - if(prop(a, locutio_deus_genuit_deum, a_true_locution), prop(a, locutio_genuit_deum_qui_non_est_deus_pater, a_true_locution)),
        quod_est_falsum - prop(e, locutio_genuit_deum_qui_non_est_deus_pater, a_true_locution) ],
      prop(e, locutio_deus_genuit_deum, a_true_locution)).
ratio(st(i, 39, 4), sed_contra,
      [ deum_de_deo - prop(a, locutio_deus_genuit_deum, professed_in_the_creed),
        symbolum_verum - prop(a, professed_in_the_creed, a_true_locution) ],
      prop(a, locutio_deus_genuit_deum, a_true_locution)).
%   "God" signifies the divine essence as in one having it, as "man"
%   humanity in a supposit; so from its mode of signifying it can stand
%   for a person, and in "God begets" it stands, by reason of the
%   notional act, for the person of the Father.
ratio(st(i, 39, 4), respondeo,
      [ deus_generat_pro_persona - prop(a, locutio_deus_genuit_deum, in_which_god_stands_for_a_person_by_reason_of_the_notional_act),
        pro_persona_vera - prop(a, in_which_god_stands_for_a_person_by_reason_of_the_notional_act, a_true_locution) ],
      prop(a, locutio_deus_genuit_deum, a_true_locution)).
ratio(st(i, 39, 4), respondeo(2),
      [ deus_ut_in_habente - prop(a, nomen_deus, signifying_the_essence_as_in_one_having_it),
        ex_modo_significandi_supponit - prop(a, signifying_the_essence_as_in_one_having_it, able_to_stand_for_a_person) ],
      prop(a, nomen_deus, able_to_stand_for_a_person)).
%   Ad 2: the objection holds against those who said "God" has no
%   natural supposition for a person.
ratio(st(i, 39, 4), ad(2),
      [ naturalis_suppositio_pro_persona - prop(e, nomen_deus, standing_for_a_person_only_by_restriction_from_the_predicate) ],
      prop(e, nomen_deus, standing_for_a_person_only_by_restriction_from_the_predicate)).
%   Ad 3: it follows that there is God begetting and God not begetting
%   only if something pertaining to the persons is added, "the Father is
%   God begetting, the Son God not begetting"; and they are one God.
ratio(st(i, 39, 4), ad(3),
      [ pater_et_filius_unus_deus - prop(a, locutio_pater_est_deus_generans_et_filius_deus_non_generans, a_true_locution),
        non_sequitur_plures_dii - prop(e, locutio_pater_est_deus_generans_et_filius_deus_non_generans, implying_that_there_are_two_gods) ],
      prop(o, a_true_locution, implying_that_there_are_two_gods)).
%   Ad 4: "He begot Himself God" and "He begot another God" are both
%   false; but "God the Father begot another Himself" is true, "se" in
%   the ablative, "another than Himself".
ratio(st(i, 39, 4), ad(4),
      [ genuit_alterum_se - prop(a, locutio_deus_pater_genuit_alterum_se, a_true_locution) ],
      prop(a, locutio_deus_pater_genuit_alterum_se, a_true_locution)).

%   Ad 5: "He begot God who is God the Father" is false, "Father" in
%   apposition restricting "God" to the Father's person; so the
%   negative, "He begot God who is not God the Father", is true.
ratio(st(i, 39, 4), ad(5),
      [ negativa_vera - prop(a, locutio_genuit_deum_qui_non_est_deus_pater, a_true_locution) ],
      prop(a, locutio_genuit_deum_qui_non_est_deus_pater, a_true_locution)).

%   Ad 1: "God" agrees with singular terms in that the form signified
%   is not multiplied, with common terms in that it is found in several
%   supposits.
solutio(st(i, 39, 4), 1, distinguo(deus_terminus_singularis, sensus(quantum_ad_hoc_quod_forma_significata_non_multiplicatur), sensus(quantum_ad_hoc_quod_forma_significata_invenitur_in_pluribus_suppositis))).
solutio(st(i, 39, 4), 2, nego(deus_creat_pro_essentia)).
solutio(st(i, 39, 4), 3, nego(deus_generans_et_non_generans)).
solutio(st(i, 39, 4), 4, nego(aut_se_deum_aut_alium)).
solutio(st(i, 39, 4), 5, nego(quod_est_falsum)).

st_cite(terminus_singularis_idem_supponit, 'ut sophistae dicunt, terminus singularis idem significat et supponit', 'as the logicians say, a singular term signifies and supposits the same thing').
st_cite(deus_terminus_singularis, 'sed hoc nomen Deus videtur esse terminus singularis, cum pluraliter praedicari non possit, ut dictum est; ergo, cum significet essentiam, videtur quod supponat pro essentia, et non pro persona', 'but this word God seems to be a singular term, for it cannot be predicated in the plural, as above explained; therefore, since it signifies the essence, it imports essence, and not person').
st_cite(deus_creat_pro_essentia, 'sed cum dico, Deus creat, hoc nomen Deus supponit pro essentia; ergo cum dicitur, Deus genuit, non potest iste terminus Deus, ratione praedicati notionalis, supponere pro persona', 'but when I say God creates, this word God stands for the essence; therefore, when we say God begot, this term God cannot by reason of the notional predicate, stand for person').
st_cite(non_restringitur_ratione_significationis, 'terminus in subiecto positus non restringitur per terminum positum in praedicato, ratione significationis; sed solum ratione temporis consignificati', 'a term in the subject is not restricted by a term in the predicate, as to its signification; but only as to its connotated time').
st_cite(deus_generans_et_non_generans, 'si haec est vera, Deus genuit, quia pater generat; pari ratione haec erit vera, Deus non generat, quia filius non generat; ergo est Deus generans, et Deus non generans; et ita videtur sequi quod sint duo dii', 'if this be true, God begot, because the Father generates; for the same reason this is true, God does not beget, because the Son does not beget; therefore there is God who begets, and there is God who does not beget; and thus it follows that there are two Gods').
st_cite(non_duo_dii, '(implicitum:) falsum est quod sint duo dii', '(implicit:) it is false that there are two Gods').
st_cite(aut_se_deum_aut_alium, 'si Deus genuit Deum, aut se Deum, aut alium Deum', 'if God begot God, He begot either Himself, or another God').
st_cite(neque_se_neque_alium, 'sed non se Deum, quia, ut Augustinus dicit, in I de Trin., nulla res generat seipsam; neque alium Deum, quia non est nisi unus Deus; ergo haec est falsa, Deus genuit Deum', 'but He did not beget Himself; for, as Augustine says (De Trin. i, 1), nothing begets itself; neither did He beget another God; as there is only one God; therefore it is false to say, God begot God').
st_cite(si_deum_qui_non_est_pater, 'si Deus genuit Deum, aut Deum qui est Deus pater, aut Deum qui non est Deus pater; si Deum qui est Deus pater, ergo Deus pater est genitus; si Deum qui non est Deus pater, ergo Deus est qui non est Deus pater', 'if God begot God, He begot either God who is the Father, or God who is not the Father; if God who is the Father, then God the Father was begotten; if God who is not the Father, then there is a God who is not God the Father').
st_cite(quod_est_falsum, 'quod est falsum; non ergo potest dici quod Deus genuit Deum', 'which is false; therefore we cannot say that God begot God').
st_cite(negativa_vera, 'haec est falsa, Deus genuit Deum qui est Deus pater, quia, cum ly pater appositive construatur cum ly Deus, restringit ipsum ad standum pro persona patris; ... unde negativa est vera, genuit Deum qui non est Deus pater', 'this proposition is false, God begot God Who is God the Father, because, as the word Father is construed in apposition to God, the word God is restricted to the person of the Father; ... so the negative proposition is true, He begot God Who is not God the Father').
st_cite(deum_de_deo, 'in symbolo dicitur Deum de Deo', 'in the Creed (Council of Nicaea) it is said, God of God').
st_cite(symbolum_verum, '(implicitum:) quod in symbolo profitemur, verum est', '(implicit:) what we profess in the Creed is true').
st_cite(deus_generat_pro_persona, 'quandoque vero supponit personam, vel unam tantum, ut cum dicitur, Deus generat', 'sometimes it stands for the person, and this for only one, as when we say, God begets').
st_cite(pro_persona_vera, '(implicitum:) locutio in qua hoc nomen Deus, ratione actus notionalis, pro persona patris supponit, vera est', '(implicit:) a proposition in which the word God, by reason of the notional act, stands for the person of the Father, is true').
st_cite(deus_ut_in_habente, 'hoc nomen Deus significat divinam essentiam ut in habente ipsam, sicut hoc nomen homo humanitatem significat in supposito', 'this word God signifies the divine essence as in Him Who possesses it, just as the name man signifies humanity in a subject').
st_cite(ex_modo_significandi_supponit, 'alii melius dixerunt quod hoc nomen Deus ex modo significandi habet ut proprie possit supponere pro persona, sicut et hoc nomen homo', 'others more truly have said that this word God, from its mode of signification, can properly stand for person, as does also the word man').
st_cite(naturalis_suppositio_pro_persona, 'obiectio illa procedit contra illos qui dicebant quod hoc nomen Deus non habet naturalem suppositionem pro persona', 'that objection argues against those who say that the word God has not a natural aptitude to stand for person').
st_cite(pater_et_filius_unus_deus, 'unde etiam non sequitur, est Deus generans et est Deus non generans, nisi ponatur aliquid pertinens ad personas; ut puta si dicamus, pater est Deus generans, et filius est Deus non generans', 'so also it does not follow that there is God begetting, and God not begetting, except there be something added pertaining to the persons; as, for instance, if we say, the Father is God begetting and the Son is God not begetting').
st_cite(non_sequitur_plures_dii, 'et ita non sequitur quod sint plures dii, quia pater et filius sunt unus Deus, ut dictum est', 'and so it does not follow that there are many Gods; for the Father and the Son are one God, as was said above').
st_cite(genuit_alterum_se, 'neque est contrarium quod Augustinus dicit, ad maximum, quod Deus pater genuit alterum se; quia ly se vel est casus ablativi; ut sit sensus, genuit alterum a se', 'nor does what Augustine says (Ep. lxvi ad Maxim.) contradict this, that God the Father begot another self; for the word se is either in the ablative case, and then it means He begot another from Himself').

%   ================================================================
%   a.5  Utrum nomina essentialia in abstracto significata possint
%   supponere pro persona.

conclusio(st(i, 39, 5), prop(e, nomen_essentiae, able_to_stand_for_a_person)).
conclusio(st(i, 39, 5), prop(e, locutio_essentia_generat_essentiam, a_true_locution)).

ratio(st(i, 39, 5), obj(1),
      [ sapientia_de_sapientia - prop(a, locutio_essentia_de_essentia, a_true_locution),
        ergo_essentia_generat - if(prop(a, locutio_essentia_de_essentia, a_true_locution), prop(a, locutio_essentia_generat_essentiam, a_true_locution)) ],
      prop(a, locutio_essentia_generat_essentiam, a_true_locution)).
ratio(st(i, 39, 5), obj(2),
      [ essentia_in_filio - prop(a, essentia_divina, in_the_son_who_is_generated),
        generatis_nobis_generantur - prop(a, in_the_son_who_is_generated, generated) ],
      prop(a, essentia_divina, generated)).
ratio(st(i, 39, 5), obj(3),
      [ supra(st(i, 39, 4)) - prop(a, locutio_deus_genuit_deum, a_true_locution),
        idem_deus_et_essentia - if(prop(a, locutio_deus_genuit_deum, a_true_locution), prop(a, locutio_essentia_generat_essentiam, a_true_locution)) ],
      prop(a, locutio_essentia_generat_essentiam, a_true_locution)).
ratio(st(i, 39, 5), obj(4),
      [ de_quocumque_praedicatur - prop(a, predicated_of_the_father, able_to_stand_for_the_father),
        essentia_est_pater - prop(a, nomen_essentiae, predicated_of_the_father) ],
      prop(a, nomen_essentiae, able_to_stand_for_the_father)).
ratio(st(i, 39, 5), obj(5),
      [ essentia_res_generans - prop(a, locutio_essentia_est_res_generans, a_true_locution),
        si_non_generans - if(prop(a, locutio_essentia_est_res_generans, a_true_locution), prop(a, locutio_essentia_est_generans, a_true_locution)) ],
      prop(a, locutio_essentia_est_generans, a_true_locution)).
ratio(st(i, 39, 5), obj(6),
      [ pater_principium_totius_deitatis - prop(a, persona_patris, principle_of_the_whole_deity),
        non_principium_nisi_generando - prop(a, principle_of_the_whole_deity, generating_or_spirating_the_deity) ],
      prop(a, persona_patris, generating_or_spirating_the_deity)).
ratio(st(i, 39, 5), sed_contra,
      [ non_generat_nisi_seipsam - prop(a, locutio_essentia_generat_essentiam, saying_that_something_generates_itself),
        nulla_res_generat_seipsam - prop(e, saying_that_something_generates_itself, a_true_locution) ],
      prop(e, locutio_essentia_generat_essentiam, a_true_locution)).
%   Abbot Joachim erred: though God and the Godhead are the same in
%   reality, "essence" signifies it as an abstract form; what is proper
%   to the persons, by which they are distinguished, cannot be
%   attributed to the essence, as if there were distinction in it.
ratio(st(i, 39, 5), respondeo,
      [ propria_personarum_non_essentiae - prop(e, attributing_to_the_essence_what_distinguishes_the_persons, a_true_locution),
        generare_proprium_personae - prop(a, locutio_essentia_generat_essentiam, attributing_to_the_essence_what_distinguishes_the_persons) ],
      prop(e, locutio_essentia_generat_essentiam, a_true_locution)).
ratio(st(i, 39, 5), respondeo(2),
      [ essentia_ut_forma_abstracta - prop(a, nomen_essentiae, signifying_the_essence_as_an_abstract_form),
        non_supponit_pro_persona - prop(e, signifying_the_essence_as_an_abstract_form, able_to_stand_for_a_person) ],
      prop(e, nomen_essentiae, able_to_stand_for_a_person)).
%   Ad 2: in creatures the generated receives a nature other in number,
%   which begins in it; the Son receives the same nature in number, so
%   the divine nature in the Son is not generated, either essentially
%   or accidentally.
ratio(st(i, 39, 5), ad(2),
      [ natura_in_filio_non_generatur - prop(e, essentia_divina, generated) ],
      prop(e, essentia_divina, generated)).
%   Ad 3: God and the divine essence are the same in reality, but by
%   their other mode of signifying we must speak of them differently.
ratio(st(i, 39, 5), ad(3),
      [ alter_modus_significandi - prop(a, nomen_essentiae, signifying_the_essence_otherwise_than_the_name_god),
        diversimode_loqui - prop(e, signifying_the_essence_otherwise_than_the_name_god, able_to_stand_for_the_father) ],
      prop(e, nomen_essentiae, able_to_stand_for_the_father)).
%   Ad 5: notional adjectives cannot be said of the essence without a
%   substantive; we cannot say "the essence is generating".
ratio(st(i, 39, 5), ad(5),
      [ non_possumus_dicere_generans - prop(e, locutio_essentia_est_generans, a_true_locution) ],
      prop(e, locutio_essentia_est_generans, a_true_locution)).
%   Ad 6: the Father is the principle of the whole Godhead, not as
%   generating and spirating it, but as communicating it by generating
%   and spirating.
ratio(st(i, 39, 5), ad(6),
      [ communicat_generando - prop(e, persona_patris, generating_or_spirating_the_deity) ],
      prop(e, persona_patris, generating_or_spirating_the_deity)).

%   Ad 1: the doctors spoke more expressly than the propriety of speech
%   allows; such locutions are to be expounded, not extended: "the Son,
%   who is essence and wisdom, is from the Father, who is essence and
%   wisdom".
solutio(st(i, 39, 5), 1, distinguo(sapientia_de_sapientia, sensus(ut_exponatur_per_concreta_vel_personalia), sensus(ut_extendatur_secundum_proprietatem_locutionis))).
%   Ad 2: in creatures, where the generated receives another nature in
%   number, what is in it is generated accidentally; not so in God.
solutio(st(i, 39, 5), 2, distinguo(generatis_nobis_generantur, sensus(ubi_generatum_accipit_naturam_aliam_numero), sensus(ubi_genitus_accipit_eandem_naturam_numero))).
%   Ad 3: God and the divine essence are the same in reality, but
%   differ in mode of signifying, so the inference fails.
solutio(st(i, 39, 5), 3, distinguo(idem_deus_et_essentia, sensus(si_idem_essent_et_secundum_rem_et_secundum_modum_significandi), sensus(cum_idem_sint_secundum_rem_sed_alio_modo_significent))).
%   Ad 4: the argument holds where one is predicated of the other as a
%   universal of a particular, not where, as here, it is predicated by
%   identity with a different mode of signifying.
solutio(st(i, 39, 5), 4, distinguo(de_quocumque_praedicatur, sensus(de_eo_quod_praedicatur_sicut_universale_de_particulari), sensus(de_eo_quod_praedicatur_per_modum_identitatis_cum_diverso_modo_significandi))).
solutio(st(i, 39, 5), 5, nego(si_non_generans)).
solutio(st(i, 39, 5), 6, distinguo(non_principium_nisi_generando, sensus(quantum_ad_deitatem_generando_et_spirando_communicandam), sensus(quantum_ad_deitatem_ipsam_generandam_vel_spirandam))).

st_cite(sapientia_de_sapientia, 'dicit enim Augustinus, VII de Trin., pater et filius sunt una sapientia, quia una essentia; et singillatim sapientia de sapientia, sicut essentia de essentia', 'Augustine says (De Trin. vii, 2): the Father and the Son are one Wisdom, because they are one essence; and taken singly Wisdom is from Wisdom, as essence from essence').
st_cite(ergo_essentia_generat, '(implicitum:) si essentia est de essentia, essentia generat essentiam', '(implicit:) if essence is from essence, essence begets essence').
st_cite(essentia_in_filio, 'sed filius generatur; ergo, cum essentia divina sit in filio, videtur quod essentia divina generetur', 'but the Son is generated; therefore since the divine essence is in the Son, it seems that the divine essence is generated').
st_cite(generatis_nobis_generantur, 'generatis nobis vel corruptis, generantur vel corrumpuntur ea quae in nobis sunt', 'generation or corruption in ourselves implies generation or corruption of what is within us').
st_cite(idem_deus_et_essentia, 'idem est Deus et essentia divina, ut ex supra dictis patet; ... ergo haec est vera, essentia generat essentiam', 'God and the divine essence are the same, as is clear from what is above explained; ... therefore this is true, essence begets essence').
st_cite(de_quocumque_praedicatur, 'de quocumque praedicatur aliquid, potest supponere pro illo', 'a subject can stand for that of which it is predicated').
st_cite(essentia_est_pater, 'sed essentia divina est pater; ergo essentia potest supponere pro persona patris', 'but the Father is the divine essence; therefore essence can stand for the person of the Father').
st_cite(essentia_res_generans, 'essentia est res generans, quia est pater, qui est generans', 'the essence is a thing begetting, because the essence is the Father who is begetting').
st_cite(si_non_generans, 'si igitur essentia non sit generans, erit essentia res generans et non generans, quod est impossibile', 'therefore if the essence is not begetting, the essence will be something begetting, and something not begetting, which cannot be').
st_cite(pater_principium_totius_deitatis, 'Augustinus dicit, in IV de Trin., pater est principium totius deitatis', 'Augustine says (De Trin. iv, 20): the Father is the principle of the whole Godhead').
st_cite(non_principium_nisi_generando, 'sed non est principium nisi generando vel spirando; ergo pater generat vel spirat deitatem', 'but He is principle only by begetting or spirating; therefore the Father begets or spirates the Godhead').
st_cite(non_generat_nisi_seipsam, 'sed si essentia generat essentiam, non generat nisi seipsam, cum nihil sit in Deo, quod distinguatur a divina essentia', 'but if essence begets essence, it begets itself only, since nothing exists in God as distinguished from the divine essence').
st_cite(nulla_res_generat_seipsam, 'Augustinus dicit, in I de Trin., quod nulla res generat seipsam; ... ergo essentia non generat essentiam', 'Augustine says (De Trin. i, 1): nothing begets itself; ... therefore essence does not beget essence').
st_cite(propria_personarum_non_essentiae, 'et ideo ea quae sunt propria personarum, quibus ab invicem distinguuntur, non possunt essentiae attribui, significaretur enim quod esset distinctio in essentia divina, sicut est distinctio in suppositis', 'and so those things which are proper to the persons whereby they are distinguished from each other, cannot be attributed to the essence; for that would signify distinction in the divine essence, in the same way as there exists distinction in the supposita').
st_cite(generare_proprium_personae, '(implicitum:) generare est proprium personae, quo ab alia distinguitur', '(implicit:) to beget is proper to a person, by which it is distinguished from another').
st_cite(essentia_ut_forma_abstracta, 'sed hoc nomen essentia ... significat essentiam ut formam abstractam', 'but the word essence ... signifies the essence as an abstract form').
st_cite(non_supponit_pro_persona, 'hoc nomen essentia non habet ex modo suae significationis quod supponat pro persona', 'the word essence does not by its mode of signification stand for Person').
st_cite(natura_in_filio_non_generatur, 'sed Deus genitus eandem naturam numero accipit quam generans habet; et ideo natura divina in filio non generatur, neque per se neque per accidens', 'but God begotten receives numerically the same nature as the begetter; and so the divine nature in the Son is not begotten either directly or accidentally').
st_cite(alter_modus_significandi, 'licet Deus et divina essentia sint idem secundum rem, tamen, ratione alterius modi significandi', 'although God and the divine essence are really the same, nevertheless, on account of their different mode of signification').
st_cite(diversimode_loqui, 'oportet loqui diversimode de utroque', 'we must speak in a different way about each of them').
st_cite(non_possumus_dicere_generans, 'sed notionalia et personalia adiectiva non possunt praedicari de essentia, nisi aliquo substantivo adiuncto; unde non possumus dicere quod essentia est generans', 'but notional and personal adjectives cannot be predicated of the essence unless a substantive be joined to them; hence we cannot say that the essence is begetting').
st_cite(communicat_generando, 'vel potest dici quod est principium totius deitatis, non quia eam generet et spiret, sed quia eam, generando et spirando, communicat', 'or we may say that He is the principle of the whole Godhead, not as generating or spirating it, but as communicating it by generation and spiration').

%   ================================================================
%   a.6  Utrum personae possint praedicari de nominibus essentialibus
%   concretis.

conclusio(st(i, 39, 6), prop(a, locutio_deus_est_trinitas, a_true_locution)).

ratio(st(i, 39, 6), obj(1),
      [ pro_nullo_supposito - prop(a, locutio_deus_est_trinitas, verified_of_no_supposit_of_the_divine_nature),
        sicut_homo_omnis_homo - prop(e, verified_of_no_supposit_of_the_divine_nature, a_true_locution) ],
      prop(e, locutio_deus_est_trinitas, a_true_locution)).
ratio(st(i, 39, 6), obj(2),
      [ deus_sicut_commune - prop(a, nomen_deus, related_to_the_three_persons_as_a_common_term_to_its_inferiors),
        inferiora_accidentaliter - prop(a, related_to_the_three_persons_as_a_common_term_to_its_inferiors, having_the_persons_predicated_of_it_only_accidentally) ],
      prop(a, nomen_deus, having_the_persons_predicated_of_it_only_accidentally)).
ratio(st(i, 39, 6), sed_contra,
      [ unum_deum_trinitatem - prop(a, locutio_deus_est_trinitas, professed_in_augustines_credimus_unum_deum),
        credimus_implicitum - prop(a, professed_in_augustines_credimus_unum_deum, a_true_locution) ],
      prop(a, locutio_deus_est_trinitas, a_true_locution)).
%   Substantive personal names can be said of the essence, by the real
%   identity of essence and person; the essence is really the same as
%   the three persons; and "God" of itself stands for the essence.
ratio(st(i, 39, 6), respondeo,
      [ deus_est_tres_personae - prop(a, locutio_deus_est_trinitas, predicating_of_the_essence_the_three_persons_really_identical_with_it),
        propter_realem_identitatem - prop(a, predicating_of_the_essence_the_three_persons_really_identical_with_it, a_true_locution) ],
      prop(a, locutio_deus_est_trinitas, a_true_locution)).
ratio(st(i, 39, 6), respondeo(2),
      [ substantiva_propter_identitatem - prop(a, nomen_deus, having_the_persons_predicated_of_it_by_identity),
        per_identitatem_non_per_accidens - prop(e, having_the_persons_predicated_of_it_by_identity, having_the_persons_predicated_of_it_only_accidentally) ],
      prop(e, nomen_deus, having_the_persons_predicated_of_it_only_accidentally)).
%   Ad 2: "God is the Father" is predication by identity, not as of an
%   inferior of a superior, for in God there is no universal and
%   singular.
ratio(st(i, 39, 6), ad(2),
      [ praedicatio_per_identitatem - prop(a, nomen_deus, having_the_persons_predicated_of_it_by_identity),
        non_universale_et_singulare - prop(e, having_the_persons_predicated_of_it_by_identity, related_to_the_three_persons_as_a_common_term_to_its_inferiors) ],
      prop(e, nomen_deus, related_to_the_three_persons_as_a_common_term_to_its_inferiors)).

%   Ad 1: "man" of itself stands for a person, so "man is every man" is
%   verified of no supposit and is false; "God" of itself stands for the
%   essence, so "God is the Trinity", though true of no supposit, is true
%   of the essence.
solutio(st(i, 39, 6), 1, distinguo(sicut_homo_omnis_homo, sensus(de_termino_qui_per_se_supponit_pro_persona), sensus(de_termino_qui_per_se_stat_pro_essentia))).
solutio(st(i, 39, 6), 2, nego(deus_sicut_commune)).

st_cite(pro_nullo_supposito, 'sed similiter ista, Deus est Trinitas, pro nullo suppositorum naturae divinae verificari potest, neque enim pater est Trinitas, neque filius, neque spiritus sanctus', 'but, in the same way, this proposition, God is the Trinity, cannot be verified of any one of the supposita of the divine nature; for neither the Father, nor the Son, nor the Holy Ghost, is the Trinity').
st_cite(sicut_homo_omnis_homo, 'haec enim est falsa, homo est omnis homo, quia pro nullo suppositorum verificari potest; ... ergo haec est falsa, Deus est Trinitas', 'this, man is every man, is false because it cannot be verified as regards any one of the subjects; ... therefore this is false, God is the Trinity').
st_cite(deus_sicut_commune, 'sed hoc nomen Deus se habet ad tres personas sicut commune ad inferiora, ut Damascenus dicit', 'but this word God is related to the three persons as a common term to inferior terms, as Damascene says (De Fide Orth. iii, 4)').
st_cite(inferiora_accidentaliter, 'inferiora non praedicantur de suis superioribus nisi accidentali praedicatione, ut cum dico, animal est homo, accidit enim animali esse hominem; ... ergo videtur quod nomina personarum non possint praedicari de hoc nomine Deus, nisi accidentaliter', 'the lower genera are not predicated of the higher except by accidental predication; as when I say, animal is man; for it is accidental to animal to be man; ... therefore it seems that the names of the persons cannot be predicated of this word God, except in an accidental sense').
st_cite(unum_deum_trinitatem, 'Augustinus dicit, in sermone de fide, credimus unum Deum unam esse divini nominis Trinitatem', 'Augustine says (De Fide ad Pet. i): we believe that one God is one divinely named Trinity').
st_cite(credimus_implicitum, '(implicitum:) quod credimus, verum est', '(implicit:) what we believe is true').
st_cite(deus_est_tres_personae, 'essentia autem divina non solum idem est realiter cum una persona, sed cum tribus; ... et quia hoc nomen Deus per se habet quod supponat pro essentia, ut dictum est, ideo, sicut haec est vera, essentia est tres personae, ita haec est vera, Deus est tres personae', 'the divine essence is not only really the same as one person, but it is really the same as the three persons; ... and because this word God can of itself stand for the essence, as above explained, hence, as it is true to say, the essence is the three persons, so likewise it is true to say, God is the three persons').
st_cite(propter_realem_identitatem, 'licet nomina personalia vel notionalia adiectiva non possint praedicari de essentia; tamen substantiva possunt, propter realem identitatem essentiae et personae', 'although adjectival terms, whether personal or notional, cannot be predicated of the essence, nevertheless substantive terms can be so predicated, owing to the real identity of essence and person').
st_cite(substantiva_propter_identitatem, 'unde et una persona, et duae, et tres possunt de essentia praedicari; ut si dicamus, essentia est pater et filius et spiritus sanctus', 'hence one person, or two, or three, can be predicated of the essence as if we were to say, the essence is the Father, and the Son, and the Holy Ghost').
st_cite(per_identitatem_non_per_accidens, '(implicitum:) quod per identitatem rei praedicatur, non praedicatur accidentaliter', '(implicit:) what is predicated by real identity is not predicated accidentally').
st_cite(praedicatio_per_identitatem, 'cum dicitur, Deus vel divina essentia est pater, est praedicatio per identitatem, non autem sicut inferioris de superiori', 'when we say, God, or the divine essence is the Father, the predication is one of identity, and not of the lower in regard to a higher species').
st_cite(non_universale_et_singulare, 'quia in divinis non est universale et singulare; unde, sicut est per se ista, pater est Deus, ita et ista, Deus est pater; et nullo modo per accidens', 'because in God there is no universal and singular; hence, as this proposition, The Father is God, is of itself true, so this proposition, God is the Father, is true of itself, and by no means accidentally').

%   ================================================================
%   a.7  Utrum essentialia attributa sint approprianda personis.

conclusio(st(i, 39, 7), prop(a, attributa_essentialia, fittingly_appropriated_to_the_persons)).

ratio(st(i, 39, 7), obj(1),
      [ vitandum_quod_vergit_in_errorem - prop(e, such_that_their_appropriation_may_lead_to_error_of_faith, fittingly_appropriated_to_the_persons),
        appropriare_communia_errorem - prop(a, attributa_essentialia, such_that_their_appropriation_may_lead_to_error_of_faith) ],
      prop(e, attributa_essentialia, fittingly_appropriated_to_the_persons)).
ratio(st(i, 39, 7), obj(2),
      [ attributa_per_modum_formae - prop(a, attributa_essentialia, signifying_by_way_of_form),
        persona_non_ut_forma - prop(e, signifying_by_way_of_form, fittingly_appropriated_to_the_persons) ],
      prop(e, attributa_essentialia, fittingly_appropriated_to_the_persons)).
ratio(st(i, 39, 7), obj(3),
      [ proprium_prius_appropriato - prop(a, fittingly_appropriated_to_the_persons, posterior_in_our_understanding_to_what_is_proper_to_the_persons),
        attributa_priora_personis - prop(e, attributa_essentialia, posterior_in_our_understanding_to_what_is_proper_to_the_persons) ],
      prop(e, attributa_essentialia, fittingly_appropriated_to_the_persons)).
ratio(st(i, 39, 7), sed_contra,
      [ christum_dei_virtutem - prop(a, attributa_essentialia, ascribed_by_the_apostle_to_christ_as_the_power_and_wisdom_of_god),
        apostolus_implicitum - prop(a, ascribed_by_the_apostle_to_christ_as_the_power_and_wisdom_of_god, fittingly_appropriated_to_the_persons) ],
      prop(a, attributa_essentialia, fittingly_appropriated_to_the_persons)).
%   For the manifestation of the faith: the Trinity cannot be proved by
%   demonstration, but is fittingly declared by what is more manifest;
%   the essential attributes are more manifest to our reason than the
%   personal properties, and the manifestation of the persons by them is
%   called appropriation.
ratio(st(i, 39, 7), respondeo,
      [ attributa_magis_manifesta - prop(a, attributa_essentialia, more_manifest_to_our_reason_than_the_personal_properties),
        ad_manifestationem_fidei - prop(a, more_manifest_to_our_reason_than_the_personal_properties, fittingly_appropriated_to_the_persons) ],
      prop(a, attributa_essentialia, fittingly_appropriated_to_the_persons)).

%   Ad 1: they are appropriated not as being asserted proper to the
%   persons, but to manifest them by likeness or unlikeness; so no error
%   follows, but rather manifestation of the truth.
solutio(st(i, 39, 7), 1, distinguo(appropriare_communia_errorem, sensus(si_appropriarentur_ut_eis_esse_propria_asserantur), sensus(si_appropriantur_ad_manifestandum_personas))).
%   Ad 2: were they so appropriated as to be proper to them, one person
%   would be related to another as form; Augustine excludes this.
solutio(st(i, 39, 7), 2, distinguo(persona_non_ut_forma, sensus(si_sic_appropriarentur_quod_essent_eis_propria), sensus(si_appropriantur_ut_manifestent_personas))).
%   Ad 3: the essential attribute is prior to the person according to
%   its proper ratio; as appropriated, nothing prevents the proper being
%   prior to it, as colour is posterior to body but prior to white body.
solutio(st(i, 39, 7), 3, distinguo(attributa_priora_personis, sensus(secundum_rationem_propriam_attributi), sensus(inquantum_habet_rationem_appropriati))).

st_cite(vitandum_quod_vergit_in_errorem, 'quod enim potest vergere in errorem fidei, vitandum est in divinis, quia, ut Hieronymus dicit, ex verbis inordinate prolatis incurritur haeresis', 'whatever may verge to error in faith should be avoided in the treatment of divine things; for, as Jerome says, careless words involve risk of heresy').
st_cite(appropriare_communia_errorem, 'sed ea quae sunt communia tribus personis appropriare alicui, potest vergere in errorem fidei, quia potest intelligi quod vel illi tantum personae conveniant cui appropriantur; vel quod magis conveniant ei quam aliis; ergo essentialia attributa non sunt approprianda personis', 'but to appropriate to any one person the attributes which are common to the three persons, may verge to error in faith; for it may be supposed either that such belong only to the person to whom they are appropriated or that they belong to Him in a fuller degree than to the others; therefore the essential attributes should not be appropriated to the persons').
st_cite(attributa_per_modum_formae, 'essentialia attributa, in abstracto significata, significant per modum formae', 'the essential attributes expressed in the abstract signify by mode of form').
st_cite(persona_non_ut_forma, 'sed una persona non se habet ad aliam ut forma, cum forma ab eo cuius est forma, supposito non distinguatur; ergo essentialia attributa, maxime in abstracto significata, non debent appropriari personis', 'but one person is not as a form to another; since a form is not distinguished in subject from that of which it is the form; therefore the essential attributes, especially when expressed in the abstract, are not to be appropriated to the persons').
st_cite(proprium_prius_appropriato, 'proprium prius est appropriato, proprium enim est de ratione appropriati', 'property is prior to the appropriated, for property is included in the idea of the appropriated').
st_cite(attributa_priora_personis, 'sed essentialia attributa, secundum modum intelligendi, sunt priora personis, sicut commune est prius proprio; ergo essentialia attributa non debent esse appropriata', 'but the essential attributes, in our mode of understanding, are prior to the persons; as what is common is prior to what is proper; therefore the essential attributes are not to be appropriated').
st_cite(christum_dei_virtutem, 'apostolus dicit, I Cor. I, Christum, Dei virtutem et Dei sapientiam', 'the Apostle says: Christ the power of God and the wisdom of God (1 Cor. 1:24)').
st_cite(apostolus_implicitum, '(implicitum:) quod apostolus Christo ascribit, convenienter personae appropriatur', '(implicit:) what the Apostle ascribes to Christ is fittingly appropriated to a person').
st_cite(attributa_magis_manifesta, 'essentialia vero attributa sunt nobis magis manifesta secundum rationem, quam propria personarum, quia ex creaturis, ex quibus cognitionem accipimus, possumus per certitudinem devenire in cognitionem essentialium attributorum; non autem in cognitionem personalium proprietatum', 'the essential attributes are more manifest to us to the reason than the personal properties; because we can derive certain knowledge of the essential attributes from creatures which are sources of knowledge to us, such as we cannot obtain regarding the personal properties').
st_cite(ad_manifestationem_fidei, 'ad manifestationem fidei, conveniens fuit essentialia attributa personis appropriari; ... et haec manifestatio personarum per essentialia attributa, appropriatio nominatur', 'for the manifestation of our faith it is fitting that the essential attributes should be appropriated to the persons; ... and this manifestation of the persons by the use of the essential attributes is called appropriation').

%   ================================================================
%   a.8  Utrum convenienter a sacris doctoribus sint essentialia
%   personis attributa.  (No sed contra; the respondeo answers the
%   first four objections, a closing reply the fifth.)

conclusio(st(i, 39, 8), prop(a, appropriationes_doctorum, fittingly_made)).

ratio(st(i, 39, 8), obj(1),
      [ aeternitas_species_usus - prop(a, appropriatio_hilarii, appropriating_what_pertains_to_essence_and_operation),
        essentia_et_operatio_non_appropriantur - prop(e, appropriating_what_pertains_to_essence_and_operation, fittingly_made) ],
      prop(e, appropriatio_hilarii, fittingly_made)).
ratio(st(i, 39, 8), obj(2),
      [ unum_propter_patrem - prop(a, appropriatio_augustini_unitas_aequalitas_concordia, denominating_one_person_by_what_is_appropriated_to_another),
        non_denominatur_formaliter - prop(e, denominating_one_person_by_what_is_appropriated_to_another, fittingly_made) ],
      prop(e, appropriatio_augustini_unitas_aequalitas_concordia, fittingly_made)).
ratio(st(i, 39, 8), obj(3),
      [ virtus_filio_et_spiritui - prop(a, virtus, appropriated_to_the_son_and_the_holy_ghost),
        virtus_ad_potentiam - if(prop(a, virtus, appropriated_to_the_son_and_the_holy_ghost), prop(e, appropriatio_potentiae_sapientiae_bonitatis, fittingly_made)) ],
      prop(e, appropriatio_potentiae_sapientiae_bonitatis, fittingly_made)).
ratio(st(i, 39, 8), obj(4),
      [ in_ipso_causa_finalis - prop(a, locutio_in_ipso, importing_the_relation_of_final_cause),
        causa_finalis_prima_patri - prop(a, importing_the_relation_of_final_cause, to_be_appropriated_to_the_father) ],
      prop(a, locutio_in_ipso, to_be_appropriated_to_the_father)).
ratio(st(i, 39, 8), obj(5),
      [ veritas_liber_qui_est_ab_alio - prop(a, veritas_liber_vitae_qui_est, implying_being_from_a_principle),
        ab_alio_proprium_filii - prop(a, implying_being_from_a_principle, proper_to_the_son) ],
      prop(a, veritas_liber_vitae_qui_est, proper_to_the_son)).
%   Our intellect, led from creatures to God, considers Him in the
%   fourfold way in which it considers a creature: as being, as one, as
%   having power to act, as related to its effects; the appropriations
%   of the doctors follow this fourfold consideration.
ratio(st(i, 39, 8), respondeo,
      [ quadruplex_consideratio - prop(a, appropriationes_doctorum, following_the_fourfold_consideration_of_god_taken_from_creatures),
        secundum_modum_ex_creaturis - prop(a, following_the_fourfold_consideration_of_god_taken_from_creatures, fittingly_made) ],
      prop(a, appropriationes_doctorum, fittingly_made)).
%   First consideration, God in His being: eternity, species and use
%   have likeness with the properties of the Father, the Son and the
%   Holy Ghost; essence and operation, by their commonness, have none.
ratio(st(i, 39, 8), respondeo(1),
      [ hilarii_similitudo - prop(a, appropriatio_hilarii, appropriating_what_has_likeness_with_the_personal_properties),
        similitudo_cum_propriis - prop(a, appropriating_what_has_likeness_with_the_personal_properties, fittingly_made) ],
      prop(a, appropriatio_hilarii, fittingly_made)).
%   Second, God as one: unity is absolute, equality is unity in respect
%   of another, connexion is the unity of two.
ratio(st(i, 39, 8), respondeo(2),
      [ augustini_unitas_similitudo - prop(a, appropriatio_augustini_unitas_aequalitas_concordia, appropriating_what_has_likeness_with_the_personal_properties),
        unitas_absolute_aequalitas_ad_alterum - prop(a, appropriating_what_has_likeness_with_the_personal_properties, fittingly_made) ],
      prop(a, appropriatio_augustini_unitas_aequalitas_concordia, fittingly_made)).
%   Third, God's power to cause: power, wisdom and goodness, by
%   likeness in God and unlikeness in creatures.
ratio(st(i, 39, 8), respondeo(3),
      [ potentia_principium_sapientia_verbum - prop(a, appropriatio_potentiae_sapientiae_bonitatis, appropriating_what_has_likeness_with_the_personal_properties),
        secundum_similitudinem_et_dissimilitudinem - prop(a, appropriating_what_has_likeness_with_the_personal_properties, fittingly_made) ],
      prop(a, appropriatio_potentiae_sapientiae_bonitatis, fittingly_made)).
%   Fourth, God in relation to His effects: "in" denotes containing; as
%   God by His goodness preserves and governs things, leading them to
%   their end, "in whom" is appropriated to the Holy Ghost; the final
%   cause need not be appropriated to the Father, since the persons do
%   not proceed as to an end.
ratio(st(i, 39, 8), respondeo(4),
      [ in_quo_bonitate_conservat - prop(a, locutio_in_ipso, denoting_god_as_containing_things_by_his_goodness),
        nec_oportet_patri - prop(e, denoting_god_as_containing_things_by_his_goodness, to_be_appropriated_to_the_father) ],
      prop(e, locutio_in_ipso, to_be_appropriated_to_the_father)).
%   The closing reply: truth, the book of life and "He who is" are
%   appropriated to the Son, not proper to Him.
ratio(st(i, 39, 8), ad(all),
      [ appropriatur_non_proprium - prop(e, veritas_liber_vitae_qui_est, proper_to_the_son) ],
      prop(e, veritas_liber_vitae_qui_est, proper_to_the_son)).

solutio(st(i, 39, 8), 1, distinguo(aeternitas_species_usus, sensus(quantum_ad_communitatem_essentiae_et_operationis), sensus(quantum_ad_rationem_qua_similitudinem_habent_cum_propriis_personarum))).
%   "All are one because of the Father ..." not as if the Father were
%   formally denominated by what is appropriated to the Son, but
%   because each is attributed to that in which it is first found.
solutio(st(i, 39, 8), 2, distinguo(unum_propter_patrem, sensus(quia_unumquodque_attribuitur_illi_in_quo_primo_invenitur), sensus(quasi_una_persona_formaliter_denominetur_per_appropriatum_alteri))).
%   Virtue is appropriated to the Son and the Holy Ghost not as the
%   power itself, but as what proceeds from power.
solutio(st(i, 39, 8), 3, distinguo(virtus_filio_et_spiritui, sensus(secundum_quod_virtus_dicitur_id_quod_a_potentia_procedit), sensus(secundum_quod_virtus_dicitur_ipsa_potentia_rei))).
solutio(st(i, 39, 8), 4, distinguo(causa_finalis_prima_patri, sensus(si_personae_procederent_ut_ad_finem), sensus(cum_personae_non_procedant_ut_ad_finem_sed_naturali_processione))).
%   Truth answers to the Son as appropriated (Augustine's definition is
%   of truth as appropriated); "written by another" belongs to a book as
%   an artefact, not as a book; "He who is" is appropriated by reason of
%   what was adjoined, the liberation prefigured.
solutio(st(i, 39, 8), 5, distinguo(veritas_liber_qui_est_ab_alio, sensus(secundum_quod_appropriantur_filio), sensus(secundum_propriam_rationem_essentialiter_sumpta))).

st_cite(aeternitas_species_usus, 'Hilarius, in II de Trin., aeternitas est in patre, species in imagine, usus in munere; ... nam aeternitas importat durationem essendi, species vero est essendi principium, usus vero ad operationem pertinere videtur', 'Hilary says (De Trin. ii): eternity is in the Father, the species in the Image; and use is in the Gift; ... for eternity imports duration of existence; species, the principle of existence; and use belongs to the operation').
st_cite(essentia_et_operatio_non_appropriantur, 'sed essentia et operatio nulli personae appropriari inveniuntur; ergo inconvenienter videntur ista appropriata personis', 'but essence and operation are not found to be appropriated to any person; therefore the above are not fittingly appropriated to the persons').
st_cite(unum_propter_patrem, 'Augustinus in I de Doctr. Christ., sic dicit, in patre est unitas, in filio aequalitas, in spiritu sancto unitatis aequalitatisque concordia; ... sed, sicut ibidem subditur, tria haec unum omnia sunt propter patrem, aequalia omnia propter filium, connexa omnia propter spiritum sanctum', 'Augustine says (De Doctr. Christ. i, 5): unity is in the Father, equality in the Son, and in the Holy Ghost is the concord of equality and unity; ... but, as he adds, these three things are all one because of the Father; all equal because of the Son; and all united because of the Holy Ghost').
st_cite(non_denominatur_formaliter, 'quia una persona non denominatur formaliter per id quod appropriatur alteri, non enim est sapiens pater sapientia genita, ut dictum est; ... non ergo convenienter appropriantur personis', 'because one person does not receive formal denomination from what is appropriated to another; for the Father is not wise by the begotten Wisdom, as above explained; ... therefore they are not fittingly appropriated to the persons').
st_cite(virtus_filio_et_spiritui, 'virtus autem invenitur appropriari filio, secundum illud I ad Cor. I, Christum, Dei virtutem; et etiam spiritui sancto, secundum illud Luc. VI, virtus de illo exibat, et sanabat omnes', 'but virtue is found to be appropriated to the Son, according to the text, Christ the power of God (1 Cor. 1:24), and also to the Holy Ghost, according to the words, virtue went out from Him and healed all (Lk. 6:19)').
st_cite(virtus_ad_potentiam, 'secundum Augustinum, patri attribuitur potentia, filio sapientia, spiritui sancto bonitas; ... nam virtus ad potentiam pertinet; ... non ergo potentia patri est approprianda', 'according to Augustine, power is attributed to the Father, wisdom to the Son, goodness to the Holy Ghost; ... for virtue is part of power; ... therefore power should not be appropriated to the Father').
st_cite(in_ipso_causa_finalis, 'quia per hoc quod dicit in ipso, videtur importari habitudo causae finalis, quae est prima causarum', 'for by the words in Him seems to be implied the relation of the final cause, whereas the final cause is the first of causes').
st_cite(causa_finalis_prima_patri, 'ergo ista habitudo causae deberet appropriari patri, qui est principium non de principio', 'therefore this relation of cause should be appropriated to the Father, Who is the principle from no principle').
st_cite(veritas_liber_qui_est_ab_alio, 'nam veritas, secundum Augustinum, in libro de vera religione, est summa similitudo principii, absque omni dissimilitudine, et sic videtur quod proprie conveniat filio, qui habet principium; liber etiam vitae videtur proprium aliquid esse, quia significat ens ab alio, omnis enim liber ab aliquo scribitur', 'for truth, according to Augustine (De Vera Relig. 36), is the supreme similitude of the principle without any dissimilitude; so it seems that it properly belongs to the Son, Who has a principle; also the book of life seems proper to the Son, as signifying a thing from another; for every book is written by someone').
st_cite(ab_alio_proprium_filii, 'sed videtur quod propria sint filii, et non appropriata; ... non ergo potest esse commune Trinitati, sed est proprium filii', 'but it seems that these are proper to the Son, and not appropriated; ... therefore it cannot be common to the Trinity, but is proper to the Son').
st_cite(quadruplex_consideratio, 'in consideratione autem alicuius creaturae, quatuor per ordinem nobis occurrunt; ... unde haec etiam quadruplex consideratio circa Deum nobis occurrit', 'in considering any creature four points present themselves to us in due order; ... hence this fourfold consideration of God also presents itself to us').
st_cite(secundum_modum_ex_creaturis, 'intellectus noster, qui ex creaturis in Dei cognitionem manuducitur, oportet quod Deum consideret secundum modum quem ex creaturis assumit', 'our intellect, which is led to the knowledge of God from creatures, must consider God according to the mode derived from creatures').
st_cite(hilarii_similitudo, 'aeternitas enim, inquantum significat esse non principiatum, similitudinem habet cum proprio patris, qui est principium non de principio; species autem, sive pulchritudo, habet similitudinem cum propriis filii; ... usus autem habet similitudinem cum propriis spiritus sancti', 'for eternity as meaning a being without a principle, has a likeness to the property of the Father, Who is a principle without a principle; species or beauty has a likeness to the property of the Son; ... use has a likeness to the property of the Holy Ghost').
st_cite(similitudo_cum_propriis, 'et sic patet quare aeternitas, species et usus personis attribuantur vel approprientur, non autem essentia vel operatio; quia in ratione horum, propter sui communitatem, non invenitur aliquid similitudinem habens cum propriis personarum', 'thus it is clear why eternity, species, and use are attributed or appropriated to the persons, but not essence or operation; because, being common, there is nothing in their concept to liken them to the properties of the persons').
st_cite(augustini_unitas_similitudo, 'nam unitas dicitur absolute, non praesupponens aliquid aliud; et ideo appropriatur patri; ... aequalitas autem importat unitatem in respectu ad alterum; ... et ideo aequalitas appropriatur filio; ... connexio autem importat unitatem aliquorum duorum; unde appropriatur spiritui sancto, inquantum est a duobus', 'for unity is said absolutely, and does not presuppose anything else; and for this reason it is appropriated to the Father; ... equality implies unity in relation to another; ... and so equality is appropriated to the Son; ... connection implies the unity of two; and so it is appropriated to the Holy Ghost, inasmuch as He proceeds from two').
st_cite(unitas_absolute_aequalitas_ad_alterum, 'secunda vero consideratio Dei est, inquantum consideratur ut unus; et sic Augustinus patri appropriat unitatem, filio aequalitatem, spiritui sancto concordiam sive connexionem; quae quidem tria unitatem importare manifestum est, sed differenter', 'the second consideration of God regards Him as one; in that view Augustine appropriates unity to the Father, equality to the Son, concord or union to the Holy Ghost; and it is manifest that these three imply unity, but in different ways').
st_cite(potentia_principium_sapientia_verbum, 'potentia enim habet rationem principii; unde habet similitudinem cum patre caelesti, qui est principium totius divinitatis; ... sapientia vero similitudinem habet cum filio caelesti, inquantum est verbum; ... bonitas autem, cum sit ratio et obiectum amoris, habet similitudinem cum spiritu divino, qui est amor', 'for power has the nature of a principle, and so it has a likeness to the heavenly Father, Who is the principle of the whole Godhead; ... wisdom has likeness to the heavenly Son, as the Word; ... goodness, as the nature and object of love, has likeness to the Divine Spirit, Who is love').
st_cite(secundum_similitudinem_et_dissimilitudinem, 'secundum vero tertiam considerationem, qua in Deo sufficiens virtus consideratur ad causandum, sumitur tertia appropriatio, scilicet potentiae, sapientiae et bonitatis; quae quidem appropriatio fit et secundum rationem similitudinis, si consideretur quod in divinis personis est, et secundum rationem dissimilitudinis, si consideretur quod in creaturis est', 'according to the third consideration, as we consider in God His sufficient power of causality, there is a third kind of appropriation, as of power, wisdom, and goodness; this kind of appropriation is made both by reason of similitude as regards what exists in the divine persons, and by reason of dissimilitude if we consider what is in creatures').
st_cite(in_quo_bonitate_conservat, 'alio vero modo continentur res a Deo, inquantum Deus sua bonitate eas conservat et gubernat, ad finem convenientem adducendo; et sic ly in quo appropriatur spiritui sancto, sicut et bonitas', 'in another way things are contained in God forasmuch as He in His goodness preserves and governs them, by guiding them to a fitting end; and in that sense in Him is appropriated to the Holy Ghost, as likewise is goodness').
st_cite(nec_oportet_patri, 'nec oportet quod habitudo causae finalis, quamvis sit prima causarum, approprietur patri, qui est principium non de principio, quia personae divinae, quarum pater est principium, non procedunt ut ad finem, cum quaelibet illarum sit ultimus finis; sed naturali processione', 'nor need the relation of final cause, though the first of causes, be appropriated to the Father, Who is the principle without a principle: because the divine persons, of Whom the Father is the principle, do not proceed from Him as towards an end, since each of Them is the last end; but they proceed by a natural procession').
st_cite(appropriatur_non_proprium, 'veritas, cum pertineat ad intellectum, ut supra dictum est, appropriatur filio, non tamen est proprium eius; ... liber autem vitae ... appropriatur filio; ... ipsum autem qui est appropriatur personae filii, non secundum propriam rationem, sed ratione adiuncti', 'truth, because it belongs to the intellect, is appropriated to the Son, without, however, being a property of His; ... the book of life ... is appropriated to the Son; ... the expression Who is, is appropriated to the person of the Son, not by reason of itself, but by reason of an adjunct').
