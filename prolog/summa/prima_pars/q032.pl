/*  summa/prima_pars/q032.pl -- I q.32, De divinarum personarum
    cognitione: the arguments of the four articles.

    By natural reason God is known only from creatures, as their
    principle; the creative power is common to the whole Trinity, so
    pertains to the unity of essence: the Trinity of persons cannot be
    known by natural reason (a.1).  As we name God as we understand Him,
    by abstract and concrete names, and must say by what the persons are
    distinguished, there are notions in God, the proper ratios of
    knowing the persons (a.2).  A person is made known by origin, as
    from whom another is, and as from another: so five notions,
    innascibility, paternity, filiation, common spiration, procession
    (a.3).  The notions pertain to faith only indirectly, so contrary
    opinions on them are held without heresy, unless one sees that
    something against faith follows (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Trinitas divinarum personarum possit per naturalem
%        rationem cognosci.

conclusio(st(i, 32, 1), prop(e, trinitas, knowable_by_natural_reason)).

ratio(st(i, 32, 1), obj(1),
      [ multa_dicta_a_philosophis - prop(a, trinitas, known_to_the_philosophers),
        philosophi_per_rationem_naturalem - prop(a, known_to_the_philosophers, knowable_by_natural_reason) ],
      prop(a, trinitas, knowable_by_natural_reason)).
ratio(st(i, 32, 1), obj(2),
      [ necessaria_argumenta - prop(a, trinitas, shown_by_arguments_from_the_divine_goodness_and_the_mind),
        rationes_naturales - prop(a, shown_by_arguments_from_the_divine_goodness_and_the_mind, knowable_by_natural_reason) ],
      prop(a, trinitas, knowable_by_natural_reason)).
ratio(st(i, 32, 1), obj(3),
      [ superfluum_tradere - if(prop(e, trinitas, knowable_by_natural_reason), prop(a, traditio_divina_de_trinitate, superfluous)),
        traditio_non_superflua - prop(e, traditio_divina_de_trinitate, superfluous) ],
      prop(a, trinitas, knowable_by_natural_reason)).
ratio(st(i, 32, 1), sed_contra,
      [ generationis_secretum - prop(e, distinguished_by_the_origin_of_generation_and_procession, knowable_by_natural_reason),
        per_originem_distinguitur - prop(a, trinitas, distinguished_by_the_origin_of_generation_and_procession) ],
      prop(e, trinitas, knowable_by_natural_reason)).
%   Natural reason knows God only from creatures, as effects lead to
%   their cause, so only what belongs to Him as principle of all beings;
%   the creative power is common to the whole Trinity and pertains to
%   the unity of essence, not to the distinction of persons.
ratio(st(i, 32, 1), respondeo,
      [ trinitas_ad_distinctionem_personarum - prop(a, trinitas, pertaining_to_the_distinction_of_persons),
        virtus_creativa_communis - prop(e, pertaining_to_the_distinction_of_persons, knowable_by_natural_reason) ],
      prop(e, trinitas, knowable_by_natural_reason)).
%   Ad 3: the knowledge of the divine persons was necessary for us, to
%   think rightly of creation and, chiefly, of the salvation of the
%   human race.
ratio(st(i, 32, 1), ad(3),
      [ cognitio_necessaria - prop(a, traditio_divina_de_trinitate, necessary_for_right_thinking_about_creation_and_salvation) ],
      prop(a, traditio_divina_de_trinitate, necessary_for_right_thinking_about_creation_and_salvation)).

%   Ad 1: the philosophers did not know the Trinity by its propria,
%   paternity, filiation and procession, but some essential attributes
%   appropriated to the persons.
solutio(st(i, 32, 1), 1, distinguo(multa_dicta_a_philosophis, sensus(quantum_ad_attributa_essentialia_quae_personis_appropriantur), sensus(per_propria_quae_sunt_paternitas_filiatio_processio))).
%   Ad 2: a reason may prove a root sufficiently, or show that effects
%   agree with a root already posited, as the epicycles save the
%   appearances; the reasons for the Trinity are of the second kind.
solutio(st(i, 32, 1), 2, distinguo(necessaria_argumenta, sensus(rationibus_quae_trinitate_posita_congruunt), sensus(rationibus_quae_sufficienter_probant))).
solutio(st(i, 32, 1), 3, nego(superfluum_tradere)).

st_cite(multa_dicta_a_philosophis, 'inveniuntur autem a philosophis multa dicta de Trinitate personarum; dicit enim Aristoteles, in I de caelo et mundo, per hunc numerum, scilicet ternarium, adhibuimus nos ipsos magnificare Deum unum; Augustinus etiam dicit, VII Confes., ibi legi, in libris Platonicorum, quod in principio erat verbum; Trismegistus etiam dixit, monas genuit monadem, et in se suum reflexit ardorem', 'many things are said by the philosophers about the Trinity of persons; for Aristotle says (De Coelo et Mundo i): through this number, namely three, we bring ourselves to acknowledge the greatness of one God; and Augustine says (Confess. vii): I have read in their works, not in so many words, but enforced by many and various reasons, that in the beginning was the Word; and Trismegistus says: monad begot monad, and reflected upon itself its own heat').
st_cite(philosophi_per_rationem_naturalem, 'philosophi enim non devenerunt in Dei cognitionem nisi per rationem naturalem; cognitio ergo divinarum personarum potest per rationem naturalem haberi', 'philosophers came to the knowledge of God not otherwise than by natural reason; therefore the knowledge of the divine persons can be obtained by natural reason').
st_cite(necessaria_argumenta, 'Ricardus de sancto Victore dicit, credo sine dubio quod ad quamcumque explanationem veritatis, non modo probabilia, imo etiam necessaria argumenta non desint; unde etiam ad probandum Trinitatem personarum, aliqui induxerunt rationem ex infinitate bonitatis divinae, quidam vero per hoc, quod nullius boni sine consortio potest esse iucunda possessio; Augustinus vero procedit ex processione verbi et amoris in mente nostra', 'Richard St. Victor says (De Trin. i): I believe without doubt that probable and even necessary arguments can be found for any explanation of the truth; so even to prove the Trinity some have brought forward a reason from the infinite goodness of God, others from this, that no good thing can be joyfully possessed without partnership; Augustine proceeds to prove the trinity of persons by the procession of the word and of love in our own mind').
st_cite(rationes_naturales, 'ergo per rationem naturalem potest cognosci Trinitas personarum', 'therefore the trinity of persons can be known by natural reason').
st_cite(superfluum_tradere, 'superfluum videtur homini tradere quod humana ratione cognosci non potest', 'it seems to be superfluous to teach what cannot be known by natural reason').
st_cite(traditio_non_superflua, 'sed non est dicendum quod traditio divina de cognitione Trinitatis sit superflua; ergo Trinitas personarum ratione humana cognosci potest', 'but it ought not to be said that the divine tradition of the Trinity is superfluous; therefore the trinity of persons can be known by natural reason').
st_cite(generationis_secretum, 'Hilarius dicit, non putet homo sua intelligentia generationis sacramentum posse consequi; Ambrosius etiam dicit, impossibile est generationis scire secretum, mens deficit, vox silet', 'Hilary says (De Trin. i): let no man think to reach the sacred mystery of generation by his own mind; and Ambrose says (De Fide ii): it is impossible to know the secret of generation; the mind fails, the voice is silent').
st_cite(per_originem_distinguitur, 'sed per originem generationis et processionis distinguitur Trinitas in personis divinis, ut ex supra dictis patet', 'but the trinity of the divine persons is distinguished by origin of generation and procession').
st_cite(trinitas_ad_distinctionem_personarum, 'per rationem igitur naturalem cognosci possunt de Deo ea quae pertinent ad unitatem essentiae, non autem ea quae pertinent ad distinctionem personarum', 'therefore, by natural reason we can know what belongs to the unity of the essence, but not what belongs to the distinction of the persons').
st_cite(virtus_creativa_communis, 'homo per rationem naturalem in cognitionem Dei pervenire non potest nisi ex creaturis; creaturae autem ducunt in Dei cognitionem, sicut effectus in causam; virtus autem creativa Dei est communis toti Trinitati, unde pertinet ad unitatem essentiae, non ad distinctionem personarum', 'man cannot obtain the knowledge of God by natural reason except from creatures; now creatures lead us to the knowledge of God, as effects do to their cause; but the creative power of God is common to the whole Trinity; and hence it belongs to the unity of the essence, and not to the distinction of the persons').
st_cite(cognitio_necessaria, 'cognitio divinarum personarum fuit necessaria nobis dupliciter; uno modo, ad recte sentiendum de creatione rerum; alio modo, et principalius, ad recte sentiendum de salute generis humani, quae perficitur per filium incarnatum, et per donum spiritus sancti', 'there are two reasons why the knowledge of the divine persons was necessary for us; it was necessary for the right idea of creation; in another way, and chiefly, that we may think rightly concerning the salvation of the human race, accomplished by the Incarnate Son, and by the gift of the Holy Ghost').

%   ================================================================
%   a.2  Utrum sint ponendae notiones in divinis.

conclusio(st(i, 32, 2), prop(a, notiones, to_be_posited_in_god)).

ratio(st(i, 32, 2), obj(1),
      [ non_audendum_praeter_eloquia - if(prop(e, notiones, mentioned_in_holy_scripture), prop(e, notiones, to_be_posited_in_god)),
        nulla_mentio_de_notionibus - prop(e, notiones, mentioned_in_holy_scripture) ],
      prop(e, notiones, to_be_posited_in_god)).
ratio(st(i, 32, 2), obj(2),
      [ aut_essentiae_aut_personarum - prop(a, to_be_posited_in_god, pertaining_to_the_unity_of_essence_or_to_the_trinity_of_persons),
        notiones_neutrum - prop(e, notiones, pertaining_to_the_unity_of_essence_or_to_the_trinity_of_persons) ],
      prop(e, notiones, to_be_posited_in_god)).
ratio(st(i, 32, 2), obj(3),
      [ in_simplicibus_non_abstracta - prop(e, most_simple, known_by_abstract_principles_of_knowing),
        personae_simplicissimae - prop(a, a_divine_person, most_simple),
        non_ponendae_notiones - if(prop(e, a_divine_person, known_by_abstract_principles_of_knowing), prop(e, notiones, to_be_posited_in_god)) ],
      prop(e, notiones, to_be_posited_in_god)).
ratio(st(i, 32, 2), sed_contra,
      [ differentiam_hypostaseon - prop(a, notiones, to_be_posited_in_god) ],
      prop(a, notiones, to_be_posited_in_god)).
%   As we name God as we understand Him, by abstract names for
%   simplicity and concrete for subsistence, so also the personal names;
%   two things compel it: the heretics, who ask by what the three are
%   three persons, and that the one person of the Father is referred to
%   two persons by two relations.
ratio(st(i, 32, 2), respondeo,
      [ quo_sunt_tres_personae - prop(a, notiones, abstract_names_by_which_the_persons_are_said_to_be_distinguished),
        proprietates_et_notiones - prop(a, abstract_names_by_which_the_persons_are_said_to_be_distinguished, to_be_posited_in_god) ],
      prop(a, notiones, to_be_posited_in_god)).
%   Ad 1: Scripture mentions the persons, in whom the notions are
%   understood, as the abstract in the concrete.
ratio(st(i, 32, 2), ad(1),
      [ intelliguntur_in_personis - prop(a, notiones, understood_in_the_persons_whom_scripture_mentions) ],
      prop(a, notiones, understood_in_the_persons_whom_scripture_mentions)).

solutio(st(i, 32, 2), 1, distinguo(non_audendum_praeter_eloquia, sensus(de_eo_quod_nec_in_se_nec_in_alio_in_scriptura_memoratur), sensus(de_notionibus_quae_intelliguntur_in_personis_de_quibus_fit_mentio))).
%   Ad 2: what has order to an act, essential or personal, cannot be
%   said of the notions, as it is against their mode of signifying; but
%   essentials that remove the conditions of creatures, and, by the
%   identity of the thing, the substantives, can: "paternity is God".
solutio(st(i, 32, 2), 2, distinguo(notiones_neutrum, sensus(quantum_ad_ea_quae_habent_ordinem_ad_actum_essentialem_vel_personalem), sensus(quantum_ad_substantiva_et_ea_quae_removent_conditiones_creaturae))).
%   Ad 3: though the persons are simple, their proper ratios can be
%   signified in the abstract without prejudice to simplicity.
solutio(st(i, 32, 2), 3, distinguo(in_simplicibus_non_abstracta, sensus(si_significatio_abstracta_praeiudicaret_simplicitati), sensus(cum_propriae_rationes_personarum_absque_praeiudicio_simplicitatis_in_abstracto_significentur))).

st_cite(non_audendum_praeter_eloquia, 'dicit enim Dionysius, in I cap. de Div. Nom., quod non est audendum dicere aliquid de Deo, praeter ea quae nobis ex sacris eloquiis sunt expressa; ergo non sunt ponendae notiones in divinis', 'Dionysius says (Div. Nom. i): we must not dare to say anything of God but what is taught to us by the Holy Scripture; therefore there are no notions in God').
st_cite(nulla_mentio_de_notionibus, 'sed de notionibus nulla fit mentio in eloquiis sacrae Scripturae', 'but Holy Scripture does not say anything concerning notions').
st_cite(aut_essentiae_aut_personarum, 'quidquid ponitur in divinis, aut pertinet ad unitatem essentiae, aut ad Trinitatem personarum', 'all that exists in God concerns the unity of the essence or the trinity of the persons').
st_cite(notiones_neutrum, 'sed notiones non pertinent ad unitatem essentiae, nec ad Trinitatem personarum; de notionibus enim neque praedicantur ea quae sunt essentiae, non enim dicimus quod paternitas sit sapiens vel creet, neque etiam ea quae sunt personae; non enim dicimus quod paternitas generet et filiatio generetur', 'but the notions do not concern the unity of the essence, nor the trinity of the persons; for neither can what belongs to the essence be predicated of the notions: for instance, we do not say that paternity is wise or creates; nor can what belongs to the persons be so predicated; for example, we do not say that paternity begets, nor that filiation is begotten').
st_cite(in_simplicibus_non_abstracta, 'in simplicibus non sunt ponenda aliqua abstracta, quae sint principia cognoscendi, quia cognoscuntur seipsis', 'we do not require any abstract notions as principles of knowing things which are devoid of composition: for they are known of themselves').
st_cite(personae_simplicissimae, 'sed divinae personae sunt simplicissimae', 'but the divine persons are supremely simple').
st_cite(non_ponendae_notiones, 'ergo non sunt ponendae in divinis personis notiones', 'therefore we are not to suppose any notions in God').
st_cite(differentiam_hypostaseon, 'dicit Ioannes Damascenus, differentiam hypostaseon, idest personarum, in tribus proprietatibus, idest paternali et filiali et processionali, recognoscimus; sunt ergo ponendae proprietates et notiones in divinis', 'Damascene says (De Fide Orth. iii): we recognize difference of hypostases, that is, of persons, in the three properties; i.e. in the paternal, the filial, and the processional; therefore we must admit properties and notions in God').
st_cite(quo_sunt_tres_personae, 'quaerentibus quo sunt unus Deus, et quo sunt tres personae, sicut respondetur quod sunt essentia vel deitate unum, ita oportuit esse aliqua nomina abstracta, quibus responderi possit personas distingui; et huiusmodi sunt proprietates vel notiones in abstracto significatae, ut paternitas et filiatio', 'to those who ask whereby they are one God, and whereby they are three persons, as we answer that they are one in essence or deity, so there must also be some abstract terms whereby we may answer that the persons are distinguished; and these are the properties or notions signified by an abstract term, as paternity and filiation').
st_cite(proprietates_et_notiones, 'unde, cum non sit nisi una patris persona, necesse fuit seorsum significari relationes in abstracto, quae dicuntur proprietates et notiones', 'hence, as there is only one person of the Father, it was necessary that the relations should be separately signified in the abstract; and these are what we mean by properties and notions').
st_cite(intelliguntur_in_personis, 'licet de notionibus non fiat mentio in sacra Scriptura, fit tamen mentio de personis, in quibus intelliguntur notiones, sicut abstractum in concreto', 'although the notions are not mentioned in Holy Scripture, yet the persons are mentioned, comprising the idea of notions, as the abstract is contained in the concrete').

%   ================================================================
%   a.3  Utrum sint quinque notiones.

conclusio(st(i, 32, 3), prop(e, god, having_fewer_than_five_notions)).
conclusio(st(i, 32, 3), prop(e, god, having_more_than_five_notions)).

ratio(st(i, 32, 3), obj(1),
      [ notiones_sunt_relationes - if(prop(a, god, having_only_four_relations), prop(a, god, having_fewer_than_five_notions)),
        non_nisi_quatuor_relationes - prop(a, god, having_only_four_relations) ],
      prop(a, god, having_fewer_than_five_notions)).
ratio(st(i, 32, 3), obj(2),
      [ diceretur_quinus - if(prop(e, god, having_fewer_than_five_notions), prop(a, god, called_fivefold)),
        quod_est_inconveniens_quinus - prop(e, god, called_fivefold) ],
      prop(a, god, having_fewer_than_five_notions)).
ratio(st(i, 32, 3), obj(3),
      [ aut_re_aut_ratione - if(prop(e, god, having_fewer_than_five_notions), prop(a, persona_patris, having_several_notions_that_differ_really_or_are_predicated_of_one_another)),
        neutrum_conceditur - prop(e, persona_patris, having_several_notions_that_differ_really_or_are_predicated_of_one_another) ],
      prop(a, god, having_fewer_than_five_notions)).
ratio(st(i, 32, 3), obj(4),
      [ sextam_notionem - if(prop(a, spiritus_sanctus, such_that_no_person_is_from_him), prop(a, god, having_more_than_five_notions)),
        a_spiritu_sancto_non_alia - prop(a, spiritus_sanctus, such_that_no_person_is_from_him) ],
      prop(a, god, having_more_than_five_notions)).
ratio(st(i, 32, 3), obj(5),
      [ commune_filio_et_spiritui - prop(a, procedere_a_patre, common_to_the_son_and_the_holy_ghost_as_one_special_mode),
        una_notio_communis - if(prop(a, procedere_a_patre, common_to_the_son_and_the_holy_ghost_as_one_special_mode), prop(a, god, having_more_than_five_notions)) ],
      prop(a, god, having_more_than_five_notions)).
%   A notion is the proper ratio of knowing a divine person; the persons
%   are multiplied by origin, which includes "from whom another is" and
%   "who is from another": so the Father is known by innascibility,
%   paternity and common spiration, the Son by filiation and common
%   spiration, the Holy Ghost by procession: five notions.
ratio(st(i, 32, 3), respondeo,
      [ ad_originem_pertinet - prop(a, god, having_notions_only_according_to_the_two_modes_of_origin_of_each_person),
        sunt_igitur_quinque - prop(e, having_notions_only_according_to_the_two_modes_of_origin_of_each_person, having_fewer_than_five_notions) ],
      prop(e, god, having_fewer_than_five_notions)).
ratio(st(i, 32, 3), respondeo(2),
      [ ad_originem_pertinet_2 - prop(a, god, having_notions_only_according_to_the_two_modes_of_origin_of_each_person),
        non_per_hoc_quod_alius_sit_ab_eo - prop(e, having_notions_only_according_to_the_two_modes_of_origin_of_each_person, having_more_than_five_notions) ],
      prop(e, god, having_more_than_five_notions)).
%   Ad 1: besides the four relations another notion must be posited,
%   innascibility.
ratio(st(i, 32, 3), ad(1),
      [ praeter_quatuor_relationes - prop(a, innascibilitas, a_notion_that_is_a_relation_only_by_reduction) ],
      prop(a, innascibilitas, a_notion_that_is_a_relation_only_by_reduction)).
%   Ad 2: essence and persons are signified as things, the notions as
%   ratios making the persons known; so not "fivefold".
ratio(st(i, 32, 3), ad(2),
      [ notiones_ut_rationes - prop(a, notiones, signified_as_ratios_making_the_persons_known_and_not_as_things) ],
      prop(a, notiones, signified_as_ratios_making_the_persons_known_and_not_as_things)).
%   Ad 3: only relative opposition makes real plurality in God, so the
%   several properties of one person do not differ really; nor are they
%   predicated of one another, being signified as diverse ratios.
ratio(st(i, 32, 3), ad(3),
      [ non_differunt_realiter - prop(a, persona_patris, having_several_notions_that_neither_differ_really_nor_are_predicated_of_one_another) ],
      prop(a, persona_patris, having_several_notions_that_neither_differ_really_nor_are_predicated_of_one_another)).
%   Ad 4: as person implies dignity, no notion of the Holy Ghost is
%   taken from this, that no person is from Him; it does not pertain to
%   His dignity, as being from none pertains to the Father's authority.
ratio(st(i, 32, 3), ad(4),
      [ non_pertinet_ad_dignitatem - prop(e, spiritus_sanctus, having_a_notion_from_this_that_no_person_is_from_him) ],
      prop(e, spiritus_sanctus, having_a_notion_from_this_that_no_person_is_from_him)).

solutio(st(i, 32, 3), 1, nego(notiones_sunt_relationes)).
solutio(st(i, 32, 3), 2, nego(diceretur_quinus)).
solutio(st(i, 32, 3), 3, nego(aut_re_aut_ratione)).
solutio(st(i, 32, 3), 4, nego(sextam_notionem)).
%   Ad 5: the Son and the Holy Ghost do not agree in one special mode of
%   existing from the Father, as Father and Son agree in one special
%   mode of producing the Holy Ghost.
solutio(st(i, 32, 3), 5, distinguo(commune_filio_et_spiritui, sensus(ut_commune_sit_quoquo_modo_procedere_a_patre), sensus(ut_conveniant_in_uno_speciali_modo_existendi_a_patre))).

st_cite(notiones_sunt_relationes, 'propriae enim notiones personarum sunt relationes quibus distinguuntur; ergo et notiones sunt tantum quatuor', 'the notions proper to the persons are the relations whereby they are distinguished from each other; therefore there are only four notions').
st_cite(non_nisi_quatuor_relationes, 'sed relationes in divinis non sunt nisi quatuor, ut supra dictum est', 'but these relations are only four in number').
st_cite(diceretur_quinus, 'propter hoc quod in divinis est una essentia, dicitur Deus unus, propter hoc autem quod sunt tres personae, dicitur Deus trinus; si ergo in divinis sunt quinque notiones, dicetur quinus', 'as there is here one essence, God is called one, and because of three persons, God is called trine; therefore, if in God there are five notions, He may be called quinary').
st_cite(quod_est_inconveniens_quinus, 'quod est inconveniens', 'which cannot be allowed').
st_cite(aut_re_aut_ratione, 'si, tribus personis existentibus in divinis, sunt quinque notiones, oportet quod in aliqua personarum sint aliquae notiones duae vel plures; sicut in persona patris ponitur innascibilitas et paternitas et communis spiratio; aut igitur istae tres notiones differunt re, aut non; si differunt re, sequitur quod persona patris sit composita ex pluribus rebus; si autem differunt ratione tantum, sequitur quod una earum possit de alia praedicari', 'if there are five notions for the three persons in God, there must be in some one person two or more notions, as in the person of the Father there is innascibility and paternity, and common spiration; either these three notions really differ, or not; if they really differ, it follows that the person of the Father is composed of several things; but if they differ only logically, it follows that one of them can be predicated of another').
st_cite(neutrum_conceditur, 'ut dicamus quod, sicut bonitas divina est eius sapientia propter indifferentiam rei, ita communis spiratio sit paternitas, quod non conceditur; igitur non sunt quinque notiones', 'so that we can say that as the divine goodness is the same as the divine wisdom by reason of the common reality, so common spiration would be paternity; which is not to be admitted; therefore there are not five notions').
st_cite(sextam_notionem, 'sicut pater a nullo est, et secundum hoc accipitur notio quae dicitur innascibilitas, ita a spiritu sancto non est alia persona; et secundum hoc oportebit accipere sextam notionem', 'as the Father is from no other, and therefrom is derived the notion of innascibility; so from the Holy Ghost no other person proceeds; and in this respect there ought to be a sixth notion').
st_cite(a_spiritu_sancto_non_alia, '(implicitum:) a spiritu sancto non est alia persona', '(implied:) from the Holy Ghost no other person proceeds').
st_cite(commune_filio_et_spiritui, 'sicut patri et filio commune est quod ab eis procedat spiritus sanctus, ita commune est filio et spiritui sancto quod procedant a patre', 'as the Father and the Son are the common origin of the Holy Ghost, so it is common to the Son and the Holy Ghost to proceed from the Father').
st_cite(una_notio_communis, 'ergo, sicut una notio ponitur communis patri et filio, ita debet poni una notio communis filio et spiritui sancto', 'therefore, as one notion is common to the Father and the Son, so there ought to be one notion common to the Son and to the Holy Ghost').
st_cite(ad_originem_pertinet, 'notio dicitur id quod est propria ratio cognoscendi divinam personam; divinae autem personae multiplicantur secundum originem; ad originem autem pertinet a quo alius, et qui ab alio, et secundum hos duos modos potest innotescere persona', 'a notion is the proper idea whereby we know a divine person; now the divine persons are multiplied by reason of their origin: and origin includes the idea of someone from whom another comes, and of someone that comes from another, and by these two modes a person can be known').
st_cite(sunt_igitur_quinque, 'sunt igitur quinque notiones in divinis, scilicet innascibilitas, paternitas, filiatio, communis spiratio et processio', 'there are, therefore, five notions in God: innascibility, paternity, filiation, common spiration and procession').
st_cite(ad_originem_pertinet_2, 'ad originem autem pertinet a quo alius, et qui ab alio, et secundum hos duos modos potest innotescere persona', 'origin includes the idea of someone from whom another comes, and of someone that comes from another, and by these two modes a person can be known').
st_cite(non_per_hoc_quod_alius_sit_ab_eo, 'spiritus sanctus autem innotescere potest per hoc quod est ab alio vel ab aliis, et sic innotescit processione; non autem per hoc quod alius sit ab eo, quia nulla divina persona procedit ab eo', 'the Holy Ghost can be known by the fact that He is from another, or from others; thus He is known by procession; but not by the fact that another is from Him, as no divine person proceeds from Him').
st_cite(praeter_quatuor_relationes, 'praeter quatuor relationes oportet ponere aliam notionem, ut dictum est; nam innascibilitas non est relatio nisi per reductionem', 'besides the four relations another notion must be admitted, as above explained; for innascibility is not a relation, except by reduction').
st_cite(notiones_ut_rationes, 'essentia in divinis significatur ut res quaedam; et similiter personae significantur ut res quaedam; sed notiones significantur ut rationes notificantes personas; et ideo non tamen dicitur quinus propter quinque notiones', 'the divine essence is signified as a reality; and likewise the persons are signified as realities; whereas the notions are signified as ideas notifying the persons; therefore, God is not called quinary on account of the five notions').
st_cite(non_differunt_realiter, 'cum sola oppositio relativa faciat pluralitatem realem in divinis, plures proprietates unius personae, cum non opponantur ad invicem relative, non differunt realiter; nec tamen de invicem praedicantur, quia significantur ut diversae rationes personarum', 'as real plurality in God is founded only on relative opposition, the several properties of one person, as they are not relatively opposed to each other, do not really differ; nor again are they predicated of each other, because they are different ideas of the persons').
st_cite(non_pertinet_ad_dignitatem, 'cum persona importet dignitatem, non potest accipi notio aliqua spiritus sancti ex hoc quod nulla persona est ab ipso; hoc enim non pertinet ad dignitatem ipsius; sicut pertinet ad auctoritatem patris quod sit a nullo', 'as person implies dignity, we cannot derive a notion of the Holy Spirit from the fact that no person is from Him; for this does not belong to His dignity, as it belongs to the authority of the Father that He is from no one').

%   ================================================================
%   a.4  Utrum liceat contrarie opinari de notionibus.

conclusio(st(i, 32, 4), prop(a, notiones, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith)).

ratio(st(i, 32, 4), obj(1),
      [ notiones_ad_materiam_trinitatis - prop(a, notiones, pertaining_to_the_matter_of_the_trinity),
        non_erratur_periculosius - prop(e, pertaining_to_the_matter_of_the_trinity, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith) ],
      prop(e, notiones, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith)).
ratio(st(i, 32, 4), obj(2),
      [ per_notiones_cognoscuntur - prop(a, notiones, that_by_which_the_persons_are_known),
        circa_personas_non_licet - prop(e, that_by_which_the_persons_are_known, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith) ],
      prop(e, notiones, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith)).
ratio(st(i, 32, 4), sed_contra,
      [ articuli_non_de_notionibus - prop(e, notiones, the_matter_of_an_article_of_faith),
        licet_sic_vel_aliter - if(prop(e, notiones, the_matter_of_an_article_of_faith), prop(a, notiones, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith)) ],
      prop(a, notiones, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith)).
%   What belongs to faith directly, as God three and one, cannot be
%   falsely opined without heresy; what belongs to it indirectly, from
%   which something against faith follows, can be falsely opined without
%   peril of heresy until it is seen, or determined, that something
%   against faith follows; so with the notions.
ratio(st(i, 32, 4), respondeo,
      [ indirecte_ad_fidem - prop(a, notiones, pertaining_to_faith_only_indirectly),
        absque_periculo_haeresis - prop(a, pertaining_to_faith_only_indirectly, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith) ],
      prop(a, notiones, admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith)).

%   The one reply: "et per hoc patet responsio ad obiecta".
solutio(st(i, 32, 4), 1, distinguo(non_erratur_periculosius, sensus(de_his_quae_directe_ad_fidem_pertinent), sensus(de_his_quae_indirecte_tantum_ad_fidem_pertinent))).
solutio(st(i, 32, 4), 2, distinguo(circa_personas_non_licet, sensus(de_his_quae_directe_ad_fidem_pertinent), sensus(de_his_quae_indirecte_tantum_ad_fidem_pertinent))).

st_cite(notiones_ad_materiam_trinitatis, 'dicit enim Augustinus, in I de Trin., quod non erratur alicubi periculosius quam in materia Trinitatis, ad quam certum est notiones pertinere', 'Augustine says (De Trin. i): no error is more dangerous than any as regards the Trinity, to which mystery the notions assuredly belong').
st_cite(non_erratur_periculosius, 'sed contrariae opiniones non possunt esse absque errore; ergo contrarie opinari circa notiones non licet', 'but contrary opinions must be in some way wrong; therefore it seems wrong to have contrary opinions about the notions').
st_cite(per_notiones_cognoscuntur, 'per notiones cognoscuntur personae, ut dictum est', 'the persons are known by the notions').
st_cite(circa_personas_non_licet, 'sed circa personas non licet contrarie opinari; ergo nec circa notiones', 'but no contrary opinion concerning the persons is to be tolerated; therefore neither can there be about the notions').
st_cite(articuli_non_de_notionibus, 'articuli fidei non sunt de notionibus', 'the notions are not articles of faith').
st_cite(licet_sic_vel_aliter, 'ergo circa notiones licet sic vel aliter opinari', 'therefore different opinions of the notions are permissible').
st_cite(indirecte_ad_fidem, 'indirecte vero ad fidem pertinent ea ex quibus consequitur aliquid contrarium fidei; sic igitur dicendum est quod circa notiones aliqui absque periculo haeresis contrarie sunt opinati, non intendentes sustinere aliquid contrarium fidei', 'indirectly, however, those things concern the faith, the denial whereof involves as a consequence something against faith; and so it must be said that some have formed contrary opinions about the notions, without any danger of heresy, as they do not mean to uphold anything contrary to faith').
st_cite(absque_periculo_haeresis, 'circa huiusmodi ergo absque periculo haeresis aliquis falsum potest opinari, antequam consideretur, vel determinatum sit, quod ex hoc sequitur aliquid contrarium fidei; sed si quis falsum opinaretur circa notiones, considerans quod ex hoc sequatur aliquid contrarium fidei, in haeresim laberetur', 'concerning such things it is possible to have a false opinion without danger of heresy, before the matter has been considered or settled as involving consequences against faith; but if anyone should entertain a false opinion of the notions, knowing or thinking that consequences against the faith would follow, he would lapse into heresy').
