/*  summa/prima_pars/q113.pl -- I q.113, the guardianship of the good angels.

    De custodia bonorum Angelorum: men are guarded by the angels (a.1),
    each by an angel of his own (a.2), of the lowest order (a.3); every
    man has one while a wayfarer (a.4), from his birth (a.5); the guardian
    never forsakes him altogether (a.6), nor grieves over his evils (a.7);
    the angels "resist" one another only by consulting God on contrary
    merits (a.8).  Texts are in summa/data/prima_pars/q113.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homines ab Angelis custodiantur.

conclusio(st(i, 113, 1), prop(a, man, guarded_by_the_angels)).

%   Obj 1: guardians are given to those who cannot or know not how to
%   guard themselves; man can, by free choice and the natural law.
ratio(st(i, 113, 1), obj(1),
      [ custodes_deputantur_aliquibus_quia_non_possunt_custodire_seipsos - prop(e, able_to_guard_itself, guarded_by_the_angels),
        homo_potest_custodire_seipsum_per_liberum_arbitrium - prop(a, man, able_to_guard_itself) ],
      prop(e, man, guarded_by_the_angels)).
%   Obj 2: a stronger guard makes a weaker superfluous, and men are
%   guarded by God.
ratio(st(i, 113, 1), obj(2),
      [ ubi_adest_fortior_custodia_infirmior_superfluere_videtur - prop(e, guarded_by_god, guarded_by_the_angels),
        homines_custodiuntur_a_deo - prop(a, man, guarded_by_god) ],
      prop(e, man, guarded_by_the_angels)).
%   Obj 3: the loss of the guarded redounds to the guardian's neglect;
%   and the angels would be negligent if men were in their charge.
ratio(st(i, 113, 1), obj(3),
      [ perditio_custoditi_redundat_in_negligentiam_custodis - prop(a, guarded_by_the_angels, one_whose_loss_is_imputed_to_the_negligence_of_the_angels),
        essent_negligentes_angeli_quod_patet_esse_falsum - prop(e, man, one_whose_loss_is_imputed_to_the_negligence_of_the_angels) ],
      prop(e, man, guarded_by_the_angels)).
ratio(st(i, 113, 1), sed_contra,
      [ angelis_suis_mandavit_de_te_ut_custodiant_te - prop(a, man, guarded_by_the_angels) ],
      prop(a, man, guarded_by_the_angels)).
%   By divine providence the variable are moved and ruled by the
%   invariable; and man's knowledge and affection in action can vary and
%   fail in many ways.
ratio(st(i, 113, 1), respondeo,
      [ cognitio_et_affectus_hominis_multipliciter_variari_possunt - prop(a, man, variable_in_knowledge_and_affection_about_things_to_be_done),
        mobilia_et_variabilia_per_immobilia_et_invariabilia_moventur_et_regulantur - prop(a, variable_in_knowledge_and_affection_about_things_to_be_done, guarded_by_the_angels) ],
      prop(a, man, guarded_by_the_angels)).
%   Ad 2: God guards man immediately by grace and virtues, but as
%   universal instructor through the angels.
ratio(st(i, 113, 1), ad(2),
      [ homines_custodiuntur_a_deo - prop(a, man, guarded_by_god),
        deus_custodit_hominem_sicut_universalis_instructor_mediantibus_angelis - prop(a, man, guarded_by_the_angels) ],
      prop(i, guarded_by_god, guarded_by_the_angels)).
%   Ad 3: that men perish is to be imputed to their malice, not to the
%   angels' negligence.
ratio(st(i, 113, 1), ad(3),
      [ essent_negligentes_angeli_quod_patet_esse_falsum - prop(e, man, one_whose_loss_is_imputed_to_the_negligence_of_the_angels),
        angelis_suis_mandavit_de_te_ut_custodiant_te - prop(a, man, guarded_by_the_angels) ],
      prop(o, guarded_by_the_angels, one_whose_loss_is_imputed_to_the_negligence_of_the_angels)).

%   Ad 1: by free choice and natural law man guards himself to some
%   degree, but not sufficiently.
solutio(st(i, 113, 1), 1, distinguo(homo_potest_custodire_seipsum_per_liberum_arbitrium, sensus(aliqualiter), sensus(sufficienter))).
solutio(st(i, 113, 1), 2, nego(ubi_adest_fortior_custodia_infirmior_superfluere_videtur)).
solutio(st(i, 113, 1), 3, nego(perditio_custoditi_redundat_in_negligentiam_custodis)).

st_cite(custodes_deputantur_aliquibus_quia_non_possunt_custodire_seipsos, 'custodes enim deputantur aliquibus vel quia nesciunt, vel quia non possunt custodire seipsos; sicut pueris et infirmis', 'for guardians are deputed to some because they either know not how, or are not able, to guard themselves, as children and the sick').
st_cite(homo_potest_custodire_seipsum_per_liberum_arbitrium, 'sed homo potest custodire seipsum per liberum arbitrium; et scit, per naturalem cognitionem legis naturalis', 'but man is able to guard himself by his free-will; and knows how by his natural knowledge of natural law').
st_cite(ubi_adest_fortior_custodia_infirmior_superfluere_videtur, 'ubi adest fortior custodia, infirmior superfluere videtur', 'a strong guard makes a weaker one superfluous').
st_cite(homines_custodiuntur_a_deo, 'sed homines custodiuntur a Deo; secundum illud Psalmi CXX, non dormitabit neque dormiet qui custodit Israel', 'but men are guarded by God, according to Ps. 120:4: "He shall neither slumber nor sleep, that keepeth Israel."').
st_cite(perditio_custoditi_redundat_in_negligentiam_custodis, 'perditio custoditi redundat in negligentiam custodis', 'the loss of the guarded redounds to the negligence of the guardian').
st_cite(essent_negligentes_angeli_quod_patet_esse_falsum, 'sed multi homines quotidie pereunt, in peccatum cadentes, quibus Angeli subvenire possent ... Essent ergo negligentes Angeli, si eorum custodiae homines essent commissi, quod patet esse falsum', 'now many perish daily through falling into sin; whom the angels could help ... The angels would therefore be negligent if men are given to their guardianship. But that is clearly false').
st_cite(angelis_suis_mandavit_de_te_ut_custodiant_te, 'dicitur in Psalmo, Angelis suis mandavit de te, ut custodiant te in omnibus viis tuis', 'it is written (Ps. 90:11): "He hath given His angels charge over thee, to keep thee in all thy ways."').
st_cite(cognitio_et_affectus_hominis_multipliciter_variari_possunt, 'manifestum est autem quod in rebus agendis cognitio et affectus hominis multipliciter variari et deficere possunt a bono', 'it is moreover manifest that as regards things to be done human knowledge and affection can vary and fail from good in many ways').
st_cite(mobilia_et_variabilia_per_immobilia_et_invariabilia_moventur_et_regulantur, 'secundum rationem divinae providentiae, hoc in rebus omnibus invenitur, quod mobilia et variabilia per immobilia et invariabilia moventur et regulantur ... Et ideo necessarium fuit quod hominibus Angeli ad custodiam deputarentur, per quos regularentur et moverentur ad bonum', 'according to the plan of Divine Providence, we find that in all things the movable and variable are moved and regulated by the immovable and invariable ... and so it was necessary that angels should be deputed for the guardianship of men, in order to regulate them and move them to good').
st_cite(deus_custodit_hominem_sicut_universalis_instructor_mediantibus_angelis, 'quantum autem ad secundum, Deus custodit hominem sicut universalis instructor, cuius instructio ad hominem provenit mediantibus Angelis', 'as regards the second, God guards man as his universal instructor, Whose precepts reach man by the medium of the angels').

%   ================================================================
%   a.2  Utrum singulis hominibus singuli Angeli ad custodiam deputentur.

conclusio(st(i, 113, 2), prop(a, man, having_an_angel_of_his_own_as_guardian)).

%   Obj 1: one man suffices to guard many; much more one angel.
ratio(st(i, 113, 2), obj(1),
      [ unus_homo_sufficit_ad_custodiam_multorum_hominum - prop(a, angel, able_to_guard_many_men),
        ergo_non_singuli_homines_a_singulis_angelis_custodiuntur - if(prop(a, angel, able_to_guard_many_men), prop(e, man, having_an_angel_of_his_own_as_guardian)) ],
      prop(e, man, having_an_angel_of_his_own_as_guardian)).
%   Obj 2: the lower are brought to God through the higher as media; and
%   only one angel has no other between himself and men.
ratio(st(i, 113, 2), obj(2),
      [ solus_unus_angelus_est_inter_quem_et_homines_non_est_aliquis_medius - prop(a, angelus_habens_inferiorem_angelum, having_another_angel_between_itself_and_men),
        ergo_unus_angelus_solus_est_qui_immediate_custodit_homines - if(prop(a, angelus_habens_inferiorem_angelum, having_another_angel_between_itself_and_men), prop(e, angelus_habens_inferiorem_angelum, guarding_men_immediately)) ],
      prop(e, angelus_habens_inferiorem_angelum, guarding_men_immediately)).
%   Obj 3: the greater angels have the greater offices, and it is no
%   greater office to guard one man than another.
ratio(st(i, 113, 2), obj(3),
      [ non_est_maius_officium_custodire_unum_hominem_quam_alium - prop(e, custodia_hominis, a_greater_office_than_the_guarding_of_another_man),
        ergo_diversi_homines_non_custodiuntur_a_diversis_angelis - if(prop(e, custodia_hominis, a_greater_office_than_the_guarding_of_another_man), prop(e, man, having_an_angel_of_his_own_as_guardian)) ],
      prop(e, man, having_an_angel_of_his_own_as_guardian)).
ratio(st(i, 113, 2), sed_contra,
      [ unaquaeque_anima_habet_in_custodiam_sui_angelum_delegatum - prop(a, man, having_an_angel_of_his_own_as_guardian) ],
      prop(a, man, having_an_angel_of_his_own_as_guardian)).
%   Men are incorruptible not only in the species but in the proper form
%   of each, the rational soul; so providence is to each man as to each
%   species of corruptible things, which have their several angels.
ratio(st(i, 113, 2), respondeo(1),
      [ homines_sunt_incorruptibiles_quantum_ad_proprias_formas_singulorum - prop(a, man, incorruptible_in_its_own_proper_form),
        diversis_hominibus_diversi_angeli_ad_custodiam_deputantur - prop(a, incorruptible_in_its_own_proper_form, having_an_angel_of_his_own_as_guardian) ],
      prop(a, man, having_an_angel_of_his_own_as_guardian)).
%   (Ad 2) an angel who enlightens a man immediately may yet have angels
%   beneath him.
ratio(st(i, 113, 2), respondeo(2),
      [ implicitum_angelus_immediate_illuminans_hominem_immediate_custodit - prop(a, angelus_immediate_illuminans_hominem, guarding_men_immediately),
        possibile_est_quod_aliquis_angelus_immediate_illuminet_hominem_qui_habet_angelos_sub_se - prop(a, angelus_immediate_illuminans_hominem, angelus_habens_inferiorem_angelum) ],
      prop(i, angelus_habens_inferiorem_angelum, guarding_men_immediately)).
%   Ad 1: angel guardians are given to men as to invisible and hidden
%   things, which belong to each one's salvation in himself.
ratio(st(i, 113, 2), ad(1),
      [ angelorum_custodia_deputatur_quantum_ad_invisibilia_quae_pertinent_ad_singulorum_salutem - prop(a, man, having_an_angel_of_his_own_as_guardian) ],
      prop(a, man, having_an_angel_of_his_own_as_guardian)).
ratio(st(i, 113, 2), ad(2),
      [ implicitum_angelus_immediate_illuminans_hominem_non_habet_medium - prop(e, angelus_immediate_illuminans_hominem, having_another_angel_between_itself_and_men),
        possibile_est_quod_aliquis_angelus_immediate_illuminet_hominem_qui_habet_angelos_sub_se - prop(a, angelus_immediate_illuminans_hominem, angelus_habens_inferiorem_angelum) ],
      prop(o, angelus_habens_inferiorem_angelum, having_another_angel_between_itself_and_men)).
%   Ad 3: men, though equal in nature, are ordered by providence some to
%   greater things and some to less.
ratio(st(i, 113, 2), ad(3),
      [ maius_officium_est_custodire_unum_hominem_quam_alium - prop(i, custodia_hominis, a_greater_office_than_the_guarding_of_another_man) ],
      prop(i, custodia_hominis, a_greater_office_than_the_guarding_of_another_man)).

solutio(st(i, 113, 2), 1, nego(ergo_non_singuli_homines_a_singulis_angelis_custodiuntur)).
solutio(st(i, 113, 2), 2, nego(solus_unus_angelus_est_inter_quem_et_homines_non_est_aliquis_medius)).
solutio(st(i, 113, 2), 3, nego(non_est_maius_officium_custodire_unum_hominem_quam_alium)).

st_cite(unus_homo_sufficit_ad_custodiam_multorum_hominum, 'Angelus enim est virtuosior quam homo. Sed unus homo sufficit ad custodiam multorum hominum', 'for an angel is stronger than a man. But one man suffices to guard many men').
st_cite(ergo_non_singuli_homines_a_singulis_angelis_custodiuntur, 'videtur quod non singuli homines a singulis Angelis custodiantur ... Ergo multo magis unus Angelus multos homines potest custodire', 'it would seem that each man is not guarded by an angel ... Therefore much more can one angel guard many men').
st_cite(solus_unus_angelus_est_inter_quem_et_homines_non_est_aliquis_medius, 'sed cum omnes Angeli sint inaequales, ut supra dictum est, solus unus Angelus est inter quem et homines non est aliquis medius', 'but as all the angels are unequal ..., there is only one angel between whom and men there is no medium').
st_cite(ergo_unus_angelus_solus_est_qui_immediate_custodit_homines, 'inferiora reducuntur in Deum a superioribus per media, ut Dionysius dicit ... Ergo unus Angelus solus est qui immediate custodit homines', 'the lower things are brought to God through the medium of the higher, as Dionysius says ... Therefore there is only one angel who immediately keeps men').
st_cite(non_est_maius_officium_custodire_unum_hominem_quam_alium, 'sed non est maius officium custodire unum hominem quam alium, cum omnes homines natura sint pares', 'but it is not a greater office to keep one man more than another; since all men are naturally equal').
st_cite(ergo_diversi_homines_non_custodiuntur_a_diversis_angelis, 'maiores Angeli maioribus officiis deputantur ... Cum ergo omnium Angelorum sit unus maior alio, secundum Dionysium, videtur quod diversi homines non custodiantur a diversis Angelis', 'the greater angels are deputed to the greater offices ... Since therefore of all the angels one is greater than another, as Dionysius says ..., it seems that different men are not guarded by different angels').
st_cite(unaquaeque_anima_habet_in_custodiam_sui_angelum_delegatum, 'Hieronymus ... dicit, magna est dignitas animarum, ut unaquaeque habeat, ab ortu nativitatis, in custodiam sui Angelum delegatum', 'Jerome says: "Great is the dignity of souls, for each one to have an angel deputed to guard it from its birth."').
st_cite(homines_sunt_incorruptibiles_quantum_ad_proprias_formas_singulorum, 'homines enim non solum sunt incorruptibiles quantum ad communem speciem, sed etiam quantum ad proprias formas singulorum, quae sunt animae rationales', 'for men are not only incorruptible in the common species, but also in the proper forms of each individual, which are the rational souls').
st_cite(diversis_hominibus_diversi_angeli_ad_custodiam_deputantur, 'sic igitur providentia Dei comparatur ad singulos homines, sicut comparatur ad singula genera vel species corruptibilium rerum ... Unde etiam rationabile est ut diversis hominibus diversi Angeli ad custodiam deputentur', 'thus the providence of God is related to each man as it is to every genus or species of things corruptible ... Hence it is also reasonable to suppose that different angels are appointed to the guardianship of different men').
st_cite(implicitum_angelus_immediate_illuminans_hominem_immediate_custodit, '(implicitum:) Angelus qui immediate illuminat hominem, immediate custodit hominem', '(implicit:) an angel who enlightens a man immediately keeps him immediately').
st_cite(possibile_est_quod_aliquis_angelus_immediate_illuminet_hominem_qui_habet_angelos_sub_se, 'et sic etiam possibile est quod aliquis Angelus immediate illuminet hominem, qui tamen habet aliquos Angelos sub se, quos illuminat', 'thus it is possible that some one angel enlightens a man immediately, and yet has other angels beneath him whom he enlightens').
st_cite(angelorum_custodia_deputatur_quantum_ad_invisibilia_quae_pertinent_ad_singulorum_salutem, 'Angelorum autem custodia deputatur hominibus etiam quantum ad invisibilia et occulta, quae pertinent ad singulorum salutem secundum seipsos. Unde singulis hominibus singuli Angeli deputantur ad custodiam', 'but angel guardians are given to men also as regards invisible and occult things, concerning the salvation of each one in his own regard. Hence individual angels are appointed to guard individual men').
st_cite(implicitum_angelus_immediate_illuminans_hominem_non_habet_medium, '(implicitum:) inter Angelum qui immediate illuminat hominem et hominem non est aliquis medius', '(implicit:) between an angel who enlightens a man immediately and that man there is no medium').
st_cite(maius_officium_est_custodire_unum_hominem_quam_alium, 'quamvis homines natura sint pares, tamen inaequalitas in eis invenitur ... Et sic maius officium est custodire unum hominem quam alium', 'although men are equal in nature, still inequality exists among them ... Thus it is a greater office to guard one man than another').

%   ================================================================
%   a.3  Utrum custodia pertineat solum ad ultimum ordinem Angelorum.

conclusio(st(i, 113, 3), prop(a, angelus_custos, of_the_lowest_order_of_angels)).

%   Obj 1: Chrysostom: "their angels" are the highest angels.
ratio(st(i, 113, 3), obj(1),
      [ implicitum_angeli_supereminentes_non_sunt_de_infimo_ordine - prop(e, angelus_supereminens, of_the_lowest_order_of_angels),
        intelligitur_non_de_quibuscumque_angelis_sed_de_supereminentibus - prop(a, angelus_supereminens, angelus_custos) ],
      prop(o, angelus_custos, of_the_lowest_order_of_angels)).
%   Obj 2: the angels are sent for those who shall inherit salvation, and
%   five orders are sent.  (Encoded of the Virtues, one of the five.)
ratio(st(i, 113, 3), obj(2),
      [ missio_angelorum_ad_custodiam_hominum_ordinatur - prop(a, sent_to_the_outward_ministry, having_the_guardianship_of_individual_men),
        quinque_ordines_in_exterius_ministerium_mittuntur - prop(a, angelus_ordinis_virtutum, sent_to_the_outward_ministry) ],
      prop(a, angelus_ordinis_virtutum, having_the_guardianship_of_individual_men)).
%   Obj 3: guarding men needs the coercing of demons and the working of
%   miracles, which belong to the Powers and the Virtues.
ratio(st(i, 113, 3), obj(3),
      [ ad_custodiam_hominum_necessarium_est_arcere_daemones_et_miracula_facere - prop(a, deputed_to_work_miracles, having_the_guardianship_of_individual_men),
        miracula_facere_pertinet_ad_virtutes - prop(a, angelus_ordinis_virtutum, deputed_to_work_miracles) ],
      prop(a, angelus_ordinis_virtutum, having_the_guardianship_of_individual_men)).
%   In the Psalm guardianship is given to the Angels, the lowest order.
ratio(st(i, 113, 3), sed_contra,
      [ in_psalmo_custodia_hominum_attribuitur_angelis - prop(a, angelus_custos, angelus_ordinis_angelorum),
        ordo_angelorum_est_infimus_secundum_dionysium - prop(a, angelus_ordinis_angelorum, of_the_lowest_order_of_angels) ],
      prop(a, angelus_custos, of_the_lowest_order_of_angels)).
%   Particular guardianship procures what concerns the salvation of one
%   man only, the least of the angelic offices, which belongs to the
%   lowest order.
ratio(st(i, 113, 3), respondeo(1),
      [ custodia_particularis_est_procurare_ea_quae_ad_unius_hominis_salutem_pertinent - prop(a, angelus_custos, procuring_what_concerns_the_salvation_of_one_man_only),
        talis_custodia_pertinet_ad_infimum_ordinem_angelorum - prop(a, procuring_what_concerns_the_salvation_of_one_man_only, of_the_lowest_order_of_angels) ],
      prop(a, angelus_custos, of_the_lowest_order_of_angels)).
%   Universal guardianship is multiplied by the orders: the Virtues guard
%   all corporeal creatures.
ratio(st(i, 113, 3), respondeo(2),
      [ super_omnes_naturas_corporeas_habent_custodiam_virtutes - prop(a, angelus_ordinis_virtutum, having_a_universal_guardianship) ],
      prop(a, angelus_ordinis_virtutum, having_a_universal_guardianship)).
%   Ad 2: not all who are sent guard individual men; some orders have a
%   universal guardianship.
ratio(st(i, 113, 3), ad(2),
      [ non_omnes_angeli_qui_mittuntur_habent_particularem_custodiam - prop(e, angelus_ordinis_virtutum, having_the_guardianship_of_individual_men),
        quinque_ordines_in_exterius_ministerium_mittuntur - prop(a, angelus_ordinis_virtutum, sent_to_the_outward_ministry) ],
      prop(o, sent_to_the_outward_ministry, having_the_guardianship_of_individual_men)).
%   Ad 3: the lower angels too coerce demons and work miracles, sharing
%   the gifts of the higher; so the Virtues need not be the guardians.
ratio(st(i, 113, 3), ad(3),
      [ non_omnes_angeli_qui_mittuntur_habent_particularem_custodiam - prop(e, angelus_ordinis_virtutum, having_the_guardianship_of_individual_men),
        miracula_facere_pertinet_ad_virtutes - prop(a, angelus_ordinis_virtutum, deputed_to_work_miracles) ],
      prop(o, deputed_to_work_miracles, having_the_guardianship_of_individual_men)).

%   Ad 1: Chrysostom may mean the highest within the lowest order.
solutio(st(i, 113, 3), 1, distinguo(intelligitur_non_de_quibuscumque_angelis_sed_de_supereminentibus, sensus(de_supremis_in_ordine_infimo), sensus(de_supremis_ordinibus))).
solutio(st(i, 113, 3), 2, nego(missio_angelorum_ad_custodiam_hominum_ordinatur)).
solutio(st(i, 113, 3), 3, nego(ad_custodiam_hominum_necessarium_est_arcere_daemones_et_miracula_facere)).

st_cite(implicitum_angeli_supereminentes_non_sunt_de_infimo_ordine, '(implicitum:) Angeli supereminentes non sunt de infimo ordine', '(implicit:) the highest angels are not of the lowest order').
st_cite(intelligitur_non_de_quibuscumque_angelis_sed_de_supereminentibus, 'dicit enim Chrysostomus quod hoc quod dicitur Matth. XVIII, Angeli eorum in caelo etc., intelligitur non de quibuscumque Angelis, sed de supereminentibus', 'for Chrysostom says that the text (Mt. 18:10), "Their angels in heaven," etc. is to be understood not of any angels but of the highest').
st_cite(missio_angelorum_ad_custodiam_hominum_ordinatur, 'apostolus, ad Heb. I, dicit quod Angeli sunt in ministerium missi propter eos qui haereditatem capiunt salutis, et sic videtur quod missio Angelorum ad custodiam hominum ordinetur', 'the Apostle says that angels "are sent to minister for them who shall receive the inheritance of salvation" (Heb. 1:14); and thus it seems that the mission of the angels is directed to the guardianship of men').
st_cite(quinque_ordines_in_exterius_ministerium_mittuntur, 'sed quinque ordines in exterius ministerium mittuntur, ut supra dictum est', 'but five orders are sent in external ministry').
st_cite(ad_custodiam_hominum_necessarium_est_arcere_daemones_et_miracula_facere, 'ad custodiam hominum maxime videtur esse necessarium arcere Daemones, quod pertinet ad potestates, secundum Gregorium; et miracula facere', 'for the guardianship of men it seems especially necessary to coerce the demons, which belongs most of all to the Powers, according to Gregory ...; and to work miracles').
st_cite(miracula_facere_pertinet_ad_virtutes, 'et miracula facere, quod pertinet ad virtutes', 'and to work miracles, which belongs to the Virtues').
st_cite(in_psalmo_custodia_hominum_attribuitur_angelis, 'in Psalmo custodia hominum attribuitur Angelis', 'in the Psalm (90) the guardianship of men is attributed to the angels').
st_cite(ordo_angelorum_est_infimus_secundum_dionysium, 'quorum ordo est infimus, secundum Dionysium', 'who belong to the lowest order, according to Dionysius').
st_cite(custodia_particularis_est_procurare_ea_quae_ad_unius_hominis_salutem_pertinent, 'uno modo custodia particularis, secundum quod singulis hominibus singuli Angeli ad custodiam deputantur', 'in one way by particular guardianship, according as to each man an angel is appointed to guard him').
st_cite(talis_custodia_pertinet_ad_infimum_ordinem_angelorum, 'et talis custodia pertinet ad infimum ordinem Angelorum, quorum, secundum Gregorium, est minima nuntiare; hoc autem videtur esse minimum in officiis Angelorum, procurare ea quae ad unius hominis tantum salutem pertinent', 'and such guardianship belongs to the lowest order of the angels, whose place it is, according to Gregory, to announce the "lesser things"; for it seems to be the least of the angelic offices to procure what concerns the salvation of only one man').
st_cite(super_omnes_naturas_corporeas_habent_custodiam_virtutes, 'alia vero est custodia universalis. Et haec multiplicatur secundum diversos ordines ... Ulterius autem super omnes naturas corporeas habent custodiam virtutes', 'the other kind of guardianship is universal, multiplied according to the different orders ... Moreover all corporeal creatures are guarded by the "Virtues"').
st_cite(non_omnes_angeli_qui_mittuntur_habent_particularem_custodiam, 'non omnes Angeli qui mittuntur, habent particularem custodiam super singulos homines; sed quidam ordines habent universalem custodiam', 'not all the angels who are sent have guardianship of individual men; but some orders have a universal guardianship').

%   ================================================================
%   a.4  Utrum omni homini conveniat habere Angelum custodem.

conclusio(st(i, 113, 4), prop(a, homo_viator, having_a_guardian_angel)).

%   Obj 1: Christ was made in the likeness of men, yet could not fitly
%   have a guardian angel, being greater than all the angels.
ratio(st(i, 113, 4), obj(1),
      [ christum_habere_angelum_custodem_videtur_inconveniens - prop(e, christus, having_a_guardian_angel),
        christus_est_in_similitudinem_hominum_factus - prop(a, christus, homo_viator) ],
      prop(o, homo_viator, having_a_guardian_angel)).
%   Obj 2: Adam, in the state of innocence, was beset by no dangers.
ratio(st(i, 113, 4), obj(2),
      [ adae_non_competebat_habere_angelum_custodem_in_statu_innocentiae - prop(e, primus_homo, having_a_guardian_angel),
        omnium_hominum_primus_fuit_adam - prop(a, primus_homo, homo_viator) ],
      prop(o, homo_viator, having_a_guardian_angel)).
%   Obj 3: guardians lead men to eternal life, which the foreknown to
%   damnation never reach.
ratio(st(i, 113, 4), obj(3),
      [ angeli_deputantur_ut_homines_manuducantur_ad_vitam_aeternam - prop(a, having_a_guardian_angel, led_by_the_angels_to_eternal_life),
        homines_praesciti_ad_damnationem_nunquam_perveniunt_ad_vitam_aeternam - prop(e, homo_praescitus, led_by_the_angels_to_eternal_life) ],
      prop(e, homo_praescitus, having_a_guardian_angel)).
ratio(st(i, 113, 4), sed_contra,
      [ unaquaeque_anima_ad_sui_custodiam_habet_angelum_deputatum - prop(a, homo_viator, having_a_guardian_angel) ],
      prop(a, homo_viator, having_a_guardian_angel)).
%   Man in this life is on a road beset with dangers within and without;
%   and guardians are given to those who walk an unsafe road.
ratio(st(i, 113, 4), respondeo,
      [ in_via_multa_pericula_homini_imminent - prop(a, homo_viator, walking_on_an_unsafe_road),
        hominibus_per_viam_non_tutam_ambulantibus_dantur_custodes - prop(a, walking_on_an_unsafe_road, having_a_guardian_angel) ],
      prop(a, homo_viator, having_a_guardian_angel)).
%   Ad 2: in innocence man was threatened from without by the demons, and
%   so needed a guardian.
ratio(st(i, 113, 4), ad(2),
      [ homo_in_statu_innocentiae_indigebat_custodia_angelorum - prop(a, primus_homo, having_a_guardian_angel) ],
      prop(a, primus_homo, having_a_guardian_angel)).
%   Ad 3: the foreknown are not deprived of the angels' guardianship, by
%   which they are kept from some evils.
ratio(st(i, 113, 4), ad(3),
      [ homines_praesciti_ad_damnationem_nunquam_perveniunt_ad_vitam_aeternam - prop(e, homo_praescitus, led_by_the_angels_to_eternal_life),
        praesciti_non_privantur_custodia_angelorum - prop(a, homo_praescitus, having_a_guardian_angel) ],
      prop(o, having_a_guardian_angel, led_by_the_angels_to_eternal_life)).

%   Ad 1: as to his passible body Christ was a wayfarer; as to his soul a
%   comprehensor, ruled immediately by the Word, owed a ministering angel,
%   not a guardian.
solutio(st(i, 113, 4), 1, distinguo(christus_est_in_similitudinem_hominum_factus, sensus(ratione_passibilitatis_corporis), sensus(tanquam_homo_custodia_indigens))).
solutio(st(i, 113, 4), 2, nego(adae_non_competebat_habere_angelum_custodem_in_statu_innocentiae)).
solutio(st(i, 113, 4), 3, nego(angeli_deputantur_ut_homines_manuducantur_ad_vitam_aeternam)).

st_cite(christum_habere_angelum_custodem_videtur_inconveniens, 'etiam Christus Angelum custodem habuisset. Sed hoc videtur inconveniens, cum Christus sit maior omnibus Angelis', 'Christ also would have had an angel guardian. But this is unseemly, for Christ is greater than all the angels').
st_cite(christus_est_in_similitudinem_hominum_factus, 'dicitur enim de Christo, Philipp. II, quod est in similitudinem hominum factus, et habitu inventus ut homo', 'for it is written of Christ (Phil. 2:7) that "He was made in the likeness of men, and in habit found as a man."').
st_cite(adae_non_competebat_habere_angelum_custodem_in_statu_innocentiae, 'sed sibi non competebat habere Angelum custodem, ad minus in statu innocentiae, quia tunc nullis periculis angustiabatur', 'but it was not fitting that he should have an angel guardian, at least in the state of innocence: for then he was not beset by any dangers').
st_cite(omnium_hominum_primus_fuit_adam, 'omnium hominum primus fuit Adam', 'Adam was the first of all men').
st_cite(angeli_deputantur_ut_homines_manuducantur_ad_vitam_aeternam, 'hominibus Angeli ad custodiam deputantur, ut per eos manuducantur ad vitam aeternam, et incitentur ad bene operandum, et muniantur contra insultus Daemonum', 'angels are appointed to the guardianship of men, that they may take them by the hand and guide them to eternal life, encourage them to good works, and protect them against the assaults of the demons').
st_cite(homines_praesciti_ad_damnationem_nunquam_perveniunt_ad_vitam_aeternam, 'sed homines praesciti ad damnationem, nunquam perveniunt ad vitam aeternam', 'but men who are foreknown to damnation, never attain to eternal life').
st_cite(unaquaeque_anima_ad_sui_custodiam_habet_angelum_deputatum, 'auctoritas Hieronymi supra inducta, qui dicit quod unaquaeque anima ad sui custodiam habet Angelum deputatum', 'the authority of Jerome quoted above ..., for he says that "each soul has an angel appointed to guard it."').
st_cite(in_via_multa_pericula_homini_imminent, 'homo in statu vitae istius constitutus, est quasi in quadam via, qua debet tendere ad patriam. In qua quidem via multa pericula homini imminent, tum ab interiori, tum ab exteriori', 'man while in this state of life, is, as it were, on a road by which he should journey towards heaven. On this road man is threatened by many dangers both from within and from without').
st_cite(hominibus_per_viam_non_tutam_ambulantibus_dantur_custodes, 'et ideo sicut hominibus per viam non tutam ambulantibus dantur custodes, ita et cuilibet homini, quandiu viator est, custos Angelus deputatur', 'and therefore as guardians are appointed for men who have to pass by an unsafe road, so an angel guardian is assigned to each man as long as he is a wayfarer').
st_cite(homo_in_statu_innocentiae_indigebat_custodia_angelorum, 'sed imminebat ei periculum ab exteriori, propter insidias Daemonum; ut rei probavit eventus. Et ideo indigebat custodia Angelorum', 'but peril threatened from without on account of the snares of the demons; as was proved by the event. For this reason he needed a guardian angel').
st_cite(praesciti_non_privantur_custodia_angelorum, 'sicut praesciti et infideles, et etiam Antichristus, non privantur interiori auxilio naturalis rationis; ita etiam non privantur exteriori auxilio toti naturae humanae divinitus concesso, scilicet custodia Angelorum', 'just as the foreknown, the infidels, and even Anti-christ, are not deprived of the interior help of natural reason; so neither are they deprived of that exterior help granted by God to the whole human race—namely the guardianship of the angels').

%   ================================================================
%   a.5  Quando incipiat custodia Angeli circa hominem.

conclusio(st(i, 113, 5), prop(a, man, having_a_guardian_angel_from_his_birth)).

%   Obj 1: the angels are sent for those who shall inherit salvation,
%   which men begin to inherit at baptism.
ratio(st(i, 113, 5), obj(1),
      [ angeli_mittuntur_propter_eos_qui_haereditatem_capiunt_salutis - prop(a, having_a_guardian_angel_from_his_birth, receiving_the_inheritance_of_salvation),
        homines_incipiunt_haereditatem_capere_salutis_quando_baptizantur - prop(e, homo_nondum_baptizatus, receiving_the_inheritance_of_salvation) ],
      prop(e, homo_nondum_baptizatus, having_a_guardian_angel_from_his_birth)).
%   Obj 2: men are guarded as they are taught, and the newborn are not
%   capable of teaching.
ratio(st(i, 113, 5), obj(2),
      [ homines_ab_angelis_custodiuntur_inquantum_illuminantur_per_modum_doctrinae - prop(a, having_a_guardian_angel_from_his_birth, enlightened_by_way_of_teaching),
        pueri_mox_nati_non_sunt_capaces_doctrinae - prop(e, puer_mox_natus, enlightened_by_way_of_teaching) ],
      prop(e, puer_mox_natus, having_a_guardian_angel_from_his_birth)).
%   Obj 3: the child in the womb has a rational soul, yet no angel is
%   appointed to it; so neither at birth.
ratio(st(i, 113, 5), obj(3),
      [ cum_sunt_in_materno_utero_non_deputantur_eis_angeli - prop(e, puer_in_utero, having_an_angel_of_his_own_as_guardian),
        non_ergo_statim_a_nativitate_hominibus_angeli_deputantur - if(prop(e, puer_in_utero, having_an_angel_of_his_own_as_guardian), prop(e, man, having_a_guardian_angel_from_his_birth)) ],
      prop(e, man, having_a_guardian_angel_from_his_birth)).
ratio(st(i, 113, 5), sed_contra,
      [ unaquaeque_anima_ab_ortu_nativitatis_habet_angelum - prop(a, man, having_a_guardian_angel_from_his_birth) ],
      prop(a, man, having_a_guardian_angel_from_his_birth)).
%   What God provides for man as rational is given from birth, when he
%   receives that nature; and the angels' guardianship is such a benefit.
ratio(st(i, 113, 5), respondeo,
      [ nascendo_homo_naturam_rationalem_accipit - prop(a, man, receiving_a_rational_nature_at_birth),
        ea_quae_providentur_homini_inquantum_habet_naturam_rationalem_ex_tunc_exhibentur - prop(a, receiving_a_rational_nature_at_birth, having_a_guardian_angel_from_his_birth) ],
      prop(a, man, having_a_guardian_angel_from_his_birth)).
%   Ad 1: the angels' ministry is not withdrawn from others, though it
%   does not bring them to salvation.
ratio(st(i, 113, 5), ad(1),
      [ homines_incipiunt_haereditatem_capere_salutis_quando_baptizantur - prop(e, homo_nondum_baptizatus, receiving_the_inheritance_of_salvation),
        aliis_ministerium_angelorum_non_subtrahitur - prop(a, homo_nondum_baptizatus, having_a_guardian_angel_from_his_birth) ],
      prop(o, having_a_guardian_angel_from_his_birth, receiving_the_inheritance_of_salvation)).
%   Ad 2: guardianship has other effects fitting for children, as warding
%   off the demons.
ratio(st(i, 113, 5), ad(2),
      [ pueri_mox_nati_non_sunt_capaces_doctrinae - prop(e, puer_mox_natus, enlightened_by_way_of_teaching),
        custodia_multos_alios_effectus_habet_qui_pueris_competunt - prop(a, puer_mox_natus, having_a_guardian_angel_from_his_birth) ],
      prop(o, having_a_guardian_angel_from_his_birth, enlightened_by_way_of_teaching)).
%   Ad 3: at birth, when the child is separated from the mother, an
%   angel is appointed to it.
ratio(st(i, 113, 5), ad(3),
      [ in_nativitate_quando_separatur_a_matre_angelus_ei_deputatur - prop(a, man, having_a_guardian_angel_from_his_birth) ],
      prop(a, man, having_a_guardian_angel_from_his_birth)).

solutio(st(i, 113, 5), 1, nego(angeli_mittuntur_propter_eos_qui_haereditatem_capiunt_salutis)).
solutio(st(i, 113, 5), 2, nego(homines_ab_angelis_custodiuntur_inquantum_illuminantur_per_modum_doctrinae)).
%   Ad 3: the child in the womb is still part of the mother, and is
%   probably guarded by her angel; so the inference fails.
solutio(st(i, 113, 5), 3, nego(non_ergo_statim_a_nativitate_hominibus_angeli_deputantur)).

st_cite(angeli_mittuntur_propter_eos_qui_haereditatem_capiunt_salutis, 'Angeli enim mittuntur in ministerium, propter eos qui haereditatem capiunt salutis, ut apostolus, ad Heb. dicit', 'for angels are "sent to minister for them who shall receive the inheritance of salvation," as the Apostle says (Heb. 1:14)').
st_cite(homines_incipiunt_haereditatem_capere_salutis_quando_baptizantur, 'sed homines incipiunt haereditatem capere salutis, quando baptizantur', 'but men begin to receive the inheritance of salvation, when they are baptized').
st_cite(homines_ab_angelis_custodiuntur_inquantum_illuminantur_per_modum_doctrinae, 'homines ab Angelis custodiuntur, inquantum ab eis illuminantur per modum doctrinae', 'men are guarded by angels in as far as angels enlighten and instruct them').
st_cite(pueri_mox_nati_non_sunt_capaces_doctrinae, 'sed pueri mox nati non sunt capaces doctrinae, quia non habent usum rationis', 'but children are not capable of instruction as soon as they are born, for they have not the use of reason').
st_cite(cum_sunt_in_materno_utero_non_deputantur_eis_angeli, 'sed cum sunt in materno utero, non deputantur eis Angeli ad custodiam, ut videtur, quia neque etiam ministri Ecclesiae eos sacramentis imbuunt', 'but it does not appear that an angel is appointed to guard a child before its birth, for they are not then admitted to the sacraments of the Church').
st_cite(non_ergo_statim_a_nativitate_hominibus_angeli_deputantur, 'pueri in materno utero existentes habent animam rationalem aliquo tempore, sicut et post nativitatem ex utero ... Non ergo statim a nativitate hominibus Angeli ad custodiam deputantur', 'a child has a rational soul for some time before birth, just as well as after ... Therefore angels are not appointed to guard men from the moment of their birth').
st_cite(unaquaeque_anima_ab_ortu_nativitatis_habet_angelum, 'Hieronymus dicit, quod unaquaeque anima, ab ortu nativitatis, habet in custodiam sui Angelum deputatum', 'Jerome says ... that "each soul has an angel appointed to guard it from its birth."').
st_cite(nascendo_homo_naturam_rationalem_accipit, 'ex quo nascendo talem naturam accipit', 'for then it is that he receives that nature').
st_cite(ea_quae_providentur_homini_inquantum_habet_naturam_rationalem_ex_tunc_exhibentur, 'sed ea quae providentur homini a Deo, inquantum habet naturam rationalem, ex tunc ei exhibentur ... Et tale beneficium est custodia Angelorum', 'but those which are conferred by God on man as a rational being, are bestowed on him at his birth ... Among the latter benefits we must count the guardianship of angels').
st_cite(aliis_ministerium_angelorum_non_subtrahitur, 'nihilominus tamen et aliis ministerium Angelorum non subtrahitur, quamvis in eis hanc efficaciam non habeat, quod perducantur ad salutem', 'but for all that, the angelic ministrations are not withdrawn for others although they are not so efficacious as to bring them to salvation').
st_cite(custodia_multos_alios_effectus_habet_qui_pueris_competunt, 'nihilominus tamen multos alios effectus habet, qui pueris competunt, scilicet arcere Daemones, et alia nocumenta tam corporalia quam spiritualia prohibere', 'nevertheless it has many other effects consistent with childhood; for instance to ward off the demons, and to prevent both bodily and spiritual harm').
st_cite(in_nativitate_quando_separatur_a_matre_angelus_ei_deputatur, 'sed in nativitate, quando separatur a matre, Angelus ei ad custodiam deputatur, ut Hieronymus dicit', 'but at its birth, when it becomes separate from the mother, an angel guardian is appointed to it; as Jerome, above quoted, says').

%   ================================================================
%   a.6  Utrum Angelus semper custodiat hominem.

%   The guardian never forsakes a man entirely, though he sometimes
%   leaves him in some particular.
conclusio(st(i, 113, 6), prop(e, angelus_custos, forsaking_the_man_in_his_charge)).

%   Obj 1: "let us forsake her" (Jer. 51); "I will take away the hedge".
ratio(st(i, 113, 6), obj(1),
      [ curavimus_babylonem_derelinquamus_ergo_eam - prop(a, angelus_custos_babylonis, forsaking_those_in_his_charge),
        ergo_angelus_custos_quandoque_deserit_hominem - if(prop(a, angelus_custos_babylonis, forsaking_those_in_his_charge), prop(i, angelus_custos, forsaking_the_man_in_his_charge)) ],
      prop(i, angelus_custos, forsaking_the_man_in_his_charge)).
%   Obj 2: God, the chief guardian, sometimes forsakes man; much more the
%   angel, who guards less principally.
ratio(st(i, 113, 6), obj(2),
      [ ergo_multo_magis_angelus_custos_hominem_derelinquit - prop(a, guarding_less_principally_than_god, forsaking_the_man_in_his_charge),
        principalius_custodit_deus_quam_angelus - prop(a, angelus_custos, guarding_less_principally_than_god) ],
      prop(a, angelus_custos, forsaking_the_man_in_his_charge)).
%   Obj 3: when the angels are with us they are not in heaven, and
%   sometimes they are in heaven.
ratio(st(i, 113, 6), obj(3),
      [ implicitum_qui_aliquando_loco_abest_derelinquit - prop(a, sometimes_away_from_the_man_in_place, forsaking_the_man_in_his_charge),
        angeli_cum_sunt_hic_nobiscum_non_sunt_in_caelo - prop(a, angelus_custos, sometimes_away_from_the_man_in_place) ],
      prop(a, angelus_custos, forsaking_the_man_in_his_charge)).
%   The demons ever assail us; much more do the good angels ever guard
%   us.
ratio(st(i, 113, 6), sed_contra,
      [ daemones_nos_semper_impugnant - prop(a, demon, always_assailing_us),
        ergo_multo_magis_boni_angeli_semper_nos_custodiunt - if(prop(a, demon, always_assailing_us), prop(e, angelus_custos, forsaking_the_man_in_his_charge)) ],
      prop(e, angelus_custos, forsaking_the_man_in_his_charge)).
%   The angels' guardianship executes divine providence, from which
%   nothing is entirely withdrawn.
ratio(st(i, 113, 6), respondeo(1),
      [ nec_homo_nec_res_aliqua_totaliter_divinae_providentiae_subtrahitur - prop(e, executing_divine_providence_over_men, forsaking_the_man_in_his_charge),
        custodia_angelorum_est_executio_divinae_providentiae - prop(a, angelus_custos, executing_divine_providence_over_men) ],
      prop(e, angelus_custos, forsaking_the_man_in_his_charge)).
%   Yet he sometimes leaves him in some particular, not preventing
%   tribulation or even sin.
ratio(st(i, 113, 6), respondeo(2),
      [ angelus_custos_ad_aliquid_interdum_dimittit_hominem - prop(a, angelus_custos, leaving_the_man_in_some_particular) ],
      prop(a, angelus_custos, leaving_the_man_in_some_particular)).
%   Ad 1 (from the respondeo): Babylon is said to be forsaken by its
%   angels in that they did not prevent its tribulation.
ratio(st(i, 113, 6), ad(1),
      [ babylon_ab_angelis_derelicta_dicitur - prop(a, angelus_custos_babylonis, forsaking_those_in_his_charge) ],
      prop(a, angelus_custos_babylonis, forsaking_those_in_his_charge)).
%   Ad 3: though he may leave a man in place, he does not leave him as to
%   the effect of guardianship.
ratio(st(i, 113, 6), ad(3),
      [ non_derelinquit_eum_quantum_ad_effectum_custodiae - prop(e, angelus_custos, forsaking_the_man_in_his_charge),
        angeli_cum_sunt_hic_nobiscum_non_sunt_in_caelo - prop(a, angelus_custos, sometimes_away_from_the_man_in_place) ],
      prop(o, sometimes_away_from_the_man_in_place, forsaking_the_man_in_his_charge)).

%   Ad 1-2: the authorities are granted (the guardian leaves man in some
%   particular, as God does by permitting some defect); what is denied is
%   that he therefore forsakes him altogether.
solutio(st(i, 113, 6), 1, nego(ergo_angelus_custos_quandoque_deserit_hominem)).
solutio(st(i, 113, 6), 2, distinguo(ergo_multo_magis_angelus_custos_hominem_derelinquit, sensus(derelinquendo_ad_aliquid_permittendo_defectum), sensus(derelinquendo_totaliter_a_providentia))).
solutio(st(i, 113, 6), 3, nego(implicitum_qui_aliquando_loco_abest_derelinquit)).

st_cite(curavimus_babylonem_derelinquamus_ergo_eam, 'dicitur enim Ierem. li, ex persona Angelorum, curavimus Babylonem, et non est curata, derelinquamus ergo eam', 'for it is said (Jer. 51:9) in the person of the angels: "We would have cured Babylon, but she is not healed: let us forsake her."').
st_cite(ergo_angelus_custos_quandoque_deserit_hominem, 'videtur quod Angelus custos quandoque deserat hominem cuius custodiae deputatur ... Et Isaiae V, auferam sepem eius, et erit in conculcationem; Glossa, idest Angelorum custodiam', 'it would seem that the angel guardian sometimes forsakes the man whom he is appointed to guard ... And (Is. 5:5) it is written: "I will take away the hedge"—that is, "the guardianship of the angels"').
st_cite(principalius_custodit_deus_quam_angelus, 'principalius custodit Deus quam Angelus', 'God''s guardianship excels that of the angels').
st_cite(ergo_multo_magis_angelus_custos_hominem_derelinquit, 'sed Deus aliquando hominem derelinquit; secundum illud Psalmi XXI, Deus, Deus meus, respice in me, quare me dereliquisti? Ergo multo magis Angelus custos hominem derelinquit', 'but God forsakes man at times, according to Ps. 21:2: "O God, my God, look upon me: why hast Thou forsaken me?" Much rather therefore does an angel guardian forsake man').
st_cite(implicitum_qui_aliquando_loco_abest_derelinquit, '(implicitum:) qui aliquando loco abest ab homine custodito, eum derelinquit', '(implicit:) he who is sometimes absent in place from the man he guards forsakes him').
st_cite(angeli_cum_sunt_hic_nobiscum_non_sunt_in_caelo, 'sicut dicit Damascenus, Angeli, cum sunt hic nobiscum, non sunt in caelo. Sed aliquando sunt in caelo', 'according to Damascene ..., "When the angels are here with us, they are not in heaven." But sometimes they are in heaven').
st_cite(daemones_nos_semper_impugnant, 'Daemones nos semper impugnant; secundum illud I Petri V, adversarius vester Diabolus tanquam leo rugiens circuit, quaerens quem devoret', 'the demons are ever assailing us, according to 1 Pt. 5:8: "Your adversary the devil, as a roaring lion, goeth about, seeking whom he may devour."').
st_cite(ergo_multo_magis_boni_angeli_semper_nos_custodiunt, 'ergo multo magis boni Angeli semper nos custodiunt', 'much more therefore do the good angels ever guard us').
st_cite(nec_homo_nec_res_aliqua_totaliter_divinae_providentiae_subtrahitur, 'manifestum est autem quod nec homo, nec res aliqua, totaliter divinae providentiae subtrahitur', 'now it is evident that neither man, nor anything at all, is entirely withdrawn from the providence of God').
st_cite(custodia_angelorum_est_executio_divinae_providentiae, 'custodia Angelorum, ut ex supra dictis patet, est quaedam executio divinae providentiae circa homines facta', 'the guardianship of the angels is an effect of Divine providence in regard to man').
st_cite(angelus_custos_ad_aliquid_interdum_dimittit_hominem, 'Angelus custos nunquam totaliter dimittit hominem, sed ad aliquid interdum eum dimittit; prout scilicet non impedit quin subdatur alicui tribulationi, vel etiam quin cadat in peccatum', 'the angel guardian never forsakes a man entirely, but sometimes he leaves him in some particular, for instance by not preventing him from being subject to some trouble, or even from falling into sin').
st_cite(babylon_ab_angelis_derelicta_dicitur, 'et secundum hoc Babylon et domus Israel ab Angelis derelictae dicuntur, quia Angeli earum custodes non impediverunt quin tribulationibus subderentur', 'in this sense Babylon and the House of Israel are said to have been forsaken by the angels, because their angel guardians did not prevent them from being subject to tribulation').
st_cite(non_derelinquit_eum_quantum_ad_effectum_custodiae, 'Angelus, etsi interdum derelinquat hominem loco, non tamen derelinquit eum quantum ad effectum custodiae, quia etiam cum est in caelo, cognoscit quid circa hominem agatur', 'although an angel may forsake a man sometimes locally, he does not for that reason forsake him as to the effect of his guardianship: for even when he is in heaven he knows what is happening to man').

%   ================================================================
%   a.7  Utrum doleat de perditione custoditi.

conclusio(st(i, 113, 7), prop(e, angel, grieving_over_the_ills_of_men)).

%   Obj 1: "the angels of peace shall weep bitterly", and weeping is a
%   sign of grief.
ratio(st(i, 113, 7), obj(1),
      [ angeli_pacis_amare_flebunt - prop(a, angel, weeping),
        fletus_est_signum_doloris_et_tristitiae - prop(a, weeping, grieving_over_the_ills_of_men) ],
      prop(a, angel, grieving_over_the_ills_of_men)).
%   Obj 2: sorrow is of what happens against our will, and the loss of
%   the guarded is against the guardian's will.
ratio(st(i, 113, 7), obj(2),
      [ tristitia_est_de_his_quae_nobis_nolentibus_accidunt - prop(a, suffering_something_against_its_will, grieving_over_the_ills_of_men),
        perditio_hominis_custoditi_est_contra_voluntatem_angeli_custodis - prop(a, angel, suffering_something_against_its_will) ],
      prop(a, angel, grieving_over_the_ills_of_men)).
%   Obj 3: they rejoice over the penitent sinner; so they grieve over the
%   just who falls.
ratio(st(i, 113, 7), obj(3),
      [ angeli_gaudent_de_peccatore_poenitentiam_agente - prop(a, angel, rejoicing_over_a_sinner_doing_penance),
        ergo_tristantur_de_iusto_in_peccatum_cadente - if(prop(a, angel, rejoicing_over_a_sinner_doing_penance), prop(a, angel, grieving_over_the_ills_of_men)) ],
      prop(a, angel, grieving_over_the_ills_of_men)).
%   Obj 4: the angels are brought to judgment over men's falls, and one
%   reasonably grieves over the evils for which he is judged.
ratio(st(i, 113, 7), obj(4),
      [ trahuntur_angeli_in_iudicium - prop(a, angel, brought_to_judgment_for_the_sins_of_men),
        quilibet_rationabiliter_dolet_de_malis_propter_quae_in_iudicium_tractus_est - prop(a, brought_to_judgment_for_the_sins_of_men, grieving_over_the_ills_of_men) ],
      prop(a, angel, grieving_over_the_ills_of_men)).
%   Where there is sorrow there is no perfect happiness, and the angels
%   are perfectly happy.
ratio(st(i, 113, 7), sed_contra,
      [ ubi_est_tristitia_et_dolor_non_est_perfecta_felicitas - prop(a, grieving_over_the_ills_of_men, lacking_perfect_happiness),
        angeli_sunt_perfecte_beati - prop(e, angel, lacking_perfect_happiness) ],
      prop(e, angel, grieving_over_the_ills_of_men)).
%   Sorrow is only of what is against the will; and nothing happens in
%   the world against the will of the angels, which cleaves wholly to the
%   order of divine justice.
ratio(st(i, 113, 7), respondeo,
      [ tristitia_et_dolor_non_est_nisi_de_his_quae_contrariantur_voluntati - prop(a, grieving_over_the_ills_of_men, suffering_something_against_its_will),
        nihil_accidit_in_mundo_quod_sit_contrarium_voluntati_angelorum - prop(e, angel, suffering_something_against_its_will) ],
      prop(e, angel, grieving_over_the_ills_of_men)).
%   Ad 3: in man's penance and in his sin alike the angels have one
%   reason for joy, the fulfilment of the order of providence.
ratio(st(i, 113, 7), ad(3),
      [ manet_una_ratio_gaudii_angelis_impletio_ordinis_divinae_providentiae - prop(a, angel, rejoicing_in_the_fulfilment_of_the_order_of_divine_providence) ],
      prop(a, angel, rejoicing_in_the_fulfilment_of_the_order_of_divine_providence)).

%   Ad 1: of the blessed angels the words are metaphorical, signifying
%   that they will men's salvation in general.
solutio(st(i, 113, 7), 1, distinguo(angeli_pacis_amare_flebunt, sensus(metaphorice_vel_de_nuntiis_et_praedicatoribus), sensus(proprie_de_angelis_beatis))).
solutio(st(i, 113, 7), 2, nego(perditio_hominis_custoditi_est_contra_voluntatem_angeli_custodis)).
solutio(st(i, 113, 7), 3, nego(ergo_tristantur_de_iusto_in_peccatum_cadente)).
%   Ad 4: they are brought to judgment not as guilty but as witnesses.
solutio(st(i, 113, 7), 4, distinguo(trahuntur_angeli_in_iudicium, sensus(quasi_testes), sensus(quasi_rei))).

st_cite(angeli_pacis_amare_flebunt, 'dicitur enim Isaiae XXXIII, Angeli pacis amare flebunt', 'for it is written (Is. 33:7): "The angels of peace shall weep bitterly."').
st_cite(fletus_est_signum_doloris_et_tristitiae, 'sed fletus est signum doloris et tristitiae', 'but weeping is a sign of grief and sorrow').
st_cite(tristitia_est_de_his_quae_nobis_nolentibus_accidunt, 'tristitia est, ut Augustinus dicit, de his quae nobis nolentibus accidunt', 'according to Augustine ..., "sorrow is for those things that happen against our will."').
st_cite(perditio_hominis_custoditi_est_contra_voluntatem_angeli_custodis, 'sed perditio hominis custoditi est contra voluntatem Angeli custodis', 'but the loss of the man whom he has guarded is against the guardian angel''s will').
st_cite(angeli_gaudent_de_peccatore_poenitentiam_agente, 'sed Angeli gaudent de peccatore poenitentiam agente, ut habetur Lucae XV', 'but angels rejoice about one sinner doing penance, as we are told, Lk. 15:7').
st_cite(ergo_tristantur_de_iusto_in_peccatum_cadente, 'sicut gaudio contrariatur tristitia, ita poenitentiae contrariatur peccatum ... Ergo tristantur de iusto in peccatum cadente', 'as sorrow is contrary to joy, so penance is contrary to sin ... Therefore they grieve for the just man who falls into sin').
st_cite(trahuntur_angeli_in_iudicium, 'dicit Glossa Origenis; trahuntur Angeli in iudicium, utrum ex ipsorum negligentia, an hominum ignavia lapsi sint', 'the gloss of Origen says: "The angels are brought to judgment as to whether men have fallen through their negligence or through their own fault."').
st_cite(quilibet_rationabiliter_dolet_de_malis_propter_quae_in_iudicium_tractus_est, 'sed quilibet rationabiliter dolet de malis propter quae in iudicium tractus est', 'but it is reasonable for anyone to grieve for the ills which have brought him to judgment').
st_cite(ubi_est_tristitia_et_dolor_non_est_perfecta_felicitas, 'ubi est tristitia et dolor, non est perfecta felicitas', 'where there is grief and sorrow, there is not perfect happiness').
st_cite(angeli_sunt_perfecte_beati, 'sed Angeli sunt perfecte beati', 'but the angels are perfectly happy').
st_cite(tristitia_et_dolor_non_est_nisi_de_his_quae_contrariantur_voluntati, 'tristitia enim et dolor, secundum Augustinum, non est nisi de his quae contrariantur voluntati', 'for grief and sorrow, according to Augustine ... are for those things which occur against our will').
st_cite(nihil_accidit_in_mundo_quod_sit_contrarium_voluntati_angelorum, 'nihil autem accidit in mundo quod sit contrarium voluntati Angelorum et aliorum beatorum, quia voluntas eorum totaliter inhaeret ordini divinae iustitiae', 'but nothing happens in the world contrary to the will of the angels and the other blessed, because they will cleaves entirely to the ordering of Divine justice').
st_cite(manet_una_ratio_gaudii_angelis_impletio_ordinis_divinae_providentiae, 'tam in poenitentia hominum, quam in peccato, manet una ratio gaudii Angelis, scilicet impletio ordinis divinae providentiae', 'both in man''s repentance and in man''s sin there is one reason for the angel''s joy, namely the fulfilment of the ordering of the Divine Providence').

%   ================================================================
%   a.8  Utrum inter Angelos sit pugna ratione custodiae.

conclusio(st(i, 113, 8), prop(i, angelus_bonus, said_to_resist_another_angel)).
conclusio(st(i, 113, 8), prop(e, angelus_bonus, having_a_will_contrary_to_another_angel)).

%   Obj 1: God makes peace in his high places, and strife is opposed to
%   peace.
ratio(st(i, 113, 8), obj(1),
      [ pugna_opponitur_concordiae - prop(a, said_to_resist_another_angel, opposed_to_concord),
        qui_facit_concordiam_in_sublimibus - prop(e, angelus_custos_regni, opposed_to_concord) ],
      prop(e, angelus_custos_regni, said_to_resist_another_angel)).
%   Obj 2: where there is perfect charity and just authority there is no
%   strife, and all this is in the angels.
ratio(st(i, 113, 8), obj(2),
      [ ubi_est_perfecta_caritas_non_potest_esse_pugna - prop(e, having_perfect_charity_and_just_authority, said_to_resist_another_angel),
        hoc_totum_est_in_angelis - prop(a, angelus_custos_regni, having_perfect_charity_and_just_authority) ],
      prop(e, angelus_custos_regni, said_to_resist_another_angel)).
%   Obj 3: angels striving for their wards would take opposite sides, and
%   one would favour injustice.
ratio(st(i, 113, 8), obj(3),
      [ si_angeli_pugnant_pro_custoditis_unus_foveat_iniustitiam - prop(a, said_to_resist_another_angel, favouring_injustice),
        angelum_bonum_esse_fautorem_iniustitiae_est_inconveniens - prop(e, angelus_custos_regni, favouring_injustice) ],
      prop(e, angelus_custos_regni, said_to_resist_another_angel)).
%   "The prince of the kingdom of the Persians resisted me", and he was
%   the angel guarding that kingdom.
ratio(st(i, 113, 8), sed_contra,
      [ princeps_regni_persarum_restitit_mihi - prop(a, princeps_regni_persarum, said_to_resist_another_angel),
        princeps_persarum_erat_angelus_regno_persarum_in_custodiam_deputatus - prop(a, princeps_regni_persarum, angelus_bonus) ],
      prop(i, angelus_bonus, said_to_resist_another_angel)).
%   Angels set over kingdoms or men of contrary merits consult the divine
%   will on them, and so are said to resist one another.
ratio(st(i, 113, 8), respondeo(1),
      [ inquantum_de_contrariis_meritis_divinam_consulunt_voluntatem_resistere_sibi_invicem_dicuntur - prop(a, angelus_custos_regni, said_to_resist_another_angel),
        princeps_regni_persarum_bonus_angelus_fuit_custodiae_regni_deputatus - prop(a, angelus_custos_regni, angelus_bonus) ],
      prop(i, angelus_bonus, said_to_resist_another_angel)).
%   Not that their wills are contrary, since all agree that God's
%   sentence be fulfilled.
ratio(st(i, 113, 8), respondeo(2),
      [ non_quia_sint_eorum_contrariae_voluntates - prop(e, angelus_bonus, having_a_will_contrary_to_another_angel) ],
      prop(e, angelus_bonus, having_a_will_contrary_to_another_angel)).
%   (Against obj 2) one who has perfect charity may still be said to
%   resist in this way.
ratio(st(i, 113, 8), respondeo(3),
      [ inquantum_de_contrariis_meritis_divinam_consulunt_voluntatem_resistere_sibi_invicem_dicuntur - prop(a, angelus_custos_regni, said_to_resist_another_angel),
        hoc_totum_est_in_angelis - prop(a, angelus_custos_regni, having_perfect_charity_and_just_authority) ],
      prop(i, having_perfect_charity_and_just_authority, said_to_resist_another_angel)).

%   "Per hoc patet solutio ad obiecta": strife by contrary wills is
%   excluded, not resistance by consulting on contrary merits.
solutio(st(i, 113, 8), 1, distinguo(pugna_opponitur_concordiae, sensus(pugna_per_contrarias_voluntates), sensus(resistentia_per_consultationem_de_contrariis_meritis))).
solutio(st(i, 113, 8), 2, distinguo(ubi_est_perfecta_caritas_non_potest_esse_pugna, sensus(pugna_per_contrarias_voluntates_2), sensus(resistentia_per_consultationem_de_contrariis_meritis_2))).
solutio(st(i, 113, 8), 3, distinguo(si_angeli_pugnant_pro_custoditis_unus_foveat_iniustitiam, sensus(pugna_per_contrarias_voluntates_3), sensus(resistentia_per_consultationem_de_contrariis_meritis_3))).

st_cite(pugna_opponitur_concordiae, 'sed pugna opponitur concordiae', 'but strife is opposed to peace').
st_cite(qui_facit_concordiam_in_sublimibus, 'dicitur enim Iob XXV, qui facit concordiam in sublimibus', 'for it is written (Job 25:2): "Who maketh peace in His high places."').
st_cite(ubi_est_perfecta_caritas_non_potest_esse_pugna, 'ubi est perfecta caritas et iusta praelatio, non potest esse pugna', 'where there is perfect charity and just authority there can be no strife').
st_cite(hoc_totum_est_in_angelis, 'sed hoc totum est in Angelis', 'but all this exists among the angels').
st_cite(si_angeli_pugnant_pro_custoditis_unus_foveat_iniustitiam, 'si Angeli dicuntur pugnare pro eis quos custodiunt, necesse est quod unus Angelus foveat unam partem, et alius aliam. Sed si una pars habet iustitiam, e contra alia pars habet iniustitiam', 'if we say that angels strive for those whom they guard, one angel must needs take one side, and another angel the opposite side. But if one side is in the right the other side is in the wrong').
st_cite(angelum_bonum_esse_fautorem_iniustitiae_est_inconveniens, 'Angelus bonus ... fautor iniustitiae, quod est inconveniens', 'a good angel is a compounder of wrong; which is unseemly').
st_cite(princeps_regni_persarum_restitit_mihi, 'dicitur Dan. X, ex persona Gabrielis, princeps regni Persarum restitit mihi viginti et uno diebus', 'it is written (Dan. 10:13): "The prince of the kingdom of the Persians resisted me one and twenty days."').
st_cite(princeps_persarum_erat_angelus_regno_persarum_in_custodiam_deputatus, 'hic autem princeps Persarum erat Angelus regno Persarum in custodiam deputatus', 'but this prince of the Persians was the angel deputed to the guardianship of the kingdom of the Persians').
st_cite(inquantum_de_contrariis_meritis_divinam_consulunt_voluntatem_resistere_sibi_invicem_dicuntur, 'sic igitur inquantum de contrariis meritis et sibi repugnantibus, divinam consulunt voluntatem, resistere sibi invicem dicuntur', 'wherefore forasmuch as they consult the Divine will concerning various contrary and opposing merits, they are said to resist one another').
st_cite(princeps_regni_persarum_bonus_angelus_fuit_custodiae_regni_deputatus, 'sed secundum Gregorium, XVII Moral., princeps regni Persarum bonus Angelus fuit, custodiae regni illius deputatus', 'but according to Gregory (Moral. xvii), the prince of the kingdom of Persia was a good angel appointed to the guardianship of that kingdom').
st_cite(non_quia_sint_eorum_contrariae_voluntates, 'non quia sint eorum contrariae voluntates, cum in hoc omnes concordent, quod Dei sententia impleatur; sed quia ea de quibus consulunt, sunt repugnantia', 'not that their wills are in opposition, since they are all of one mind as to the fulfilment of the Divine decree; but that the things about which they seek knowledge are in opposition').
