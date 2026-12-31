/*  summa/prima_pars/q041.pl -- I q.41, De personis in comparatione ad
    actus notionales: the arguments of the six articles.

    The persons are distinguished by origin, and origin is designated
    only by acts: so notional acts are attributed to the persons (a.1).
    The Father begot the Son not by will as principle, which is of
    things that can be otherwise, but by nature (a.2); not of nothing,
    as an artefact, but of His substance, for He is the true Son (a.3).
    As there are notional acts, there is power regarding them, power
    being the principle of an act (a.4); the power of begetting
    signifies directly the divine nature, by which the Father begets,
    and the relation obliquely (a.5).  There cannot be several Sons,
    for the persons are subsisting relations, and the forms of one
    species are multiplied only by matter (a.6).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum actus notionales sint attribuendi personis.

conclusio(st(i, 41, 1), prop(a, actus_notionales, to_be_attributed_to_the_persons)).

ratio(st(i, 41, 1), obj(1),
      [ actio_unum_generum - prop(a, actus_notionales, in_the_category_of_action),
        omnia_genera_in_substantiam - prop(e, in_the_category_of_action, to_be_attributed_to_the_persons) ],
      prop(e, actus_notionales, to_be_attributed_to_the_persons)).
ratio(st(i, 41, 1), obj(2),
      [ aut_substantia_aut_relatio - prop(a, to_be_attributed_to_the_persons, signified_by_essential_names_or_by_names_of_persons_and_properties),
        non_praeter_haec - prop(e, actus_notionales, signified_by_essential_names_or_by_names_of_persons_and_properties) ],
      prop(e, actus_notionales, to_be_attributed_to_the_persons)).
ratio(st(i, 41, 1), obj(3),
      [ actio_infert_passionem - prop(a, actus_notionales, bringing_a_passion_with_them),
        non_passiones_in_divinis - prop(e, bringing_a_passion_with_them, to_be_attributed_to_the_persons) ],
      prop(e, actus_notionales, to_be_attributed_to_the_persons)).
ratio(st(i, 41, 1), sed_contra,
      [ proprium_patris_quod_genuit - prop(a, actus_notionales, such_as_the_generation_proper_to_the_father),
        generatio_actus_quidam - prop(a, such_as_the_generation_proper_to_the_father, to_be_attributed_to_the_persons) ],
      prop(a, actus_notionales, to_be_attributed_to_the_persons)).
%   In the divine persons distinction is by origin, and origin can be
%   fittingly designated only by acts.
ratio(st(i, 41, 1), respondeo,
      [ ad_designandum_ordinem_originis - prop(a, actus_notionales, designating_the_order_of_origin_of_the_persons),
        origo_non_nisi_per_actus - prop(a, designating_the_order_of_origin_of_the_persons, to_be_attributed_to_the_persons) ],
      prop(a, actus_notionales, to_be_attributed_to_the_persons)).

%   Ad 1: actions attributed to God to designate the procession of
%   creatures pertain to the essence; those designating the procession
%   of person from person are called notional.
solutio(st(i, 41, 1), 1, distinguo(omnia_genera_in_substantiam, sensus(de_actionibus_quae_designant_processum_creaturarum_a_deo), sensus(de_actionibus_quae_designant_processionem_personae_a_persona))).
%   Ad 2: the notional acts differ from the relations of the persons
%   only in mode of signifying, being in reality wholly the same.
solutio(st(i, 41, 1), 2, distinguo(non_praeter_haec, sensus(quantum_ad_modum_significandi), sensus(quantum_ad_rem_significatam))).
%   Ad 3: action as importing the origin of motion brings a passion
%   with it; not so is action posited in God.
solutio(st(i, 41, 1), 3, distinguo(actio_infert_passionem, sensus(secundum_quod_actio_importat_originem_motus), sensus(secundum_quod_actio_importat_solum_ordinem_originis))).

st_cite(actio_unum_generum, 'sed actio est unum de decem generibus', 'but action is one of the ten genera').
st_cite(omnia_genera_in_substantiam, 'dicit enim Boetius, in libro de Trin., quod omnia genera, cum quis in divinam vertit praedicationem, in divinam mutantur substantiam, exceptis relativis; ... si igitur actio aliqua Deo attribuitur, ad eius essentiam pertinebit, et non ad notionem', 'Boethius says (De Trin.): whatever genus is predicated of God, becomes the divine substance, except what pertains to relation; ... if therefore any action is attributed to God, it will belong to His essence, and not to a notion').
st_cite(aut_substantia_aut_relatio, 'Augustinus dicit, V de Trin., omne quod de Deo dicitur, aut dicitur secundum substantiam, aut secundum relationem; sed ea quae ad substantiam pertinent, significantur per essentialia attributa, quae vero ad relationem, per nomina personarum et per nomina proprietatum', 'Augustine says (De Trin. v, 4,5), that everything which is said of God, is said of Him as regards either His substance, or relation; but whatever belongs to the substance is signified by the essential attributes; and whatever belongs to the relations, by the names of the persons, or by the names of the properties').
st_cite(non_praeter_haec, 'non sunt ergo, praeter haec, attribuendi personis notionales actus', 'therefore, in addition to these, notional acts are not to be attributed to the persons').
st_cite(actio_infert_passionem, 'proprium actionis est ex se passionem inferre', 'the nature of every action is of itself to cause passion').
st_cite(non_passiones_in_divinis, 'sed in divinis non ponimus passiones; ergo neque actus notionales ibi ponendi sunt', 'but we do not place passions in God; therefore neither are notional acts to be placed in God').
st_cite(proprium_patris_quod_genuit, 'Augustinus dicit, in libro de fide ad Petrum, proprium patris est, quod filium genuit', 'Augustine (Fulgentius, De Fide ad Petrum ii) says: it is a property of the Father to beget the Son').
st_cite(generatio_actus_quidam, 'sed generatio actus quidam est; ergo actus notionales ponendi sunt in divinis', 'but generation is an act; therefore notional acts are to be placed in God').
st_cite(ad_designandum_ordinem_originis, 'ad designandum igitur ordinem originis in divinis personis, necessarium fuit attribuere personis actus notionales', 'so to signify the order of origin in the divine persons, we must attribute notional acts to the persons').
st_cite(origo_non_nisi_per_actus, 'in divinis personis attenditur distinctio secundum originem; origo autem convenienter designari non potest nisi per aliquos actus', 'in the divine persons distinction is founded on origin; but origin can be properly designated only by certain acts').

%   ================================================================
%   a.2  Utrum actus notionales sint voluntarii.

conclusio(st(i, 41, 2), prop(e, filius, begotten_by_the_will_as_principle)).
conclusio(st(i, 41, 2), prop(a, filius, begotten_by_nature)).

ratio(st(i, 41, 2), obj(1),
      [ non_naturali_necessitate - prop(a, filius, begotten_not_by_natural_necessity),
        ergo_voluntate - prop(a, begotten_not_by_natural_necessity, begotten_by_the_will_as_principle) ],
      prop(a, filius, begotten_by_the_will_as_principle)).
ratio(st(i, 41, 2), obj(2),
      [ filius_dilectionis - prop(a, filius, the_son_of_the_fathers_love),
        dilectio_voluntatis - prop(a, the_son_of_the_fathers_love, begotten_by_the_will_as_principle) ],
      prop(a, filius, begotten_by_the_will_as_principle)).
ratio(st(i, 41, 2), obj(3),
      [ spiritus_ut_amor_voluntarie - prop(a, spiritus_sanctus, proceeding_as_love),
        nihil_magis_voluntarium_quam_amor - prop(a, proceeding_as_love, proceeding_by_will_and_not_by_nature) ],
      prop(a, spiritus_sanctus, proceeding_by_will_and_not_by_nature)).
ratio(st(i, 41, 2), obj(4),
      [ filius_procedit_per_modum_verbi - prop(a, filius, proceeding_as_a_word),
        omne_verbum_per_voluntatem - prop(a, proceeding_as_a_word, begotten_by_the_will_as_principle) ],
      prop(a, filius, begotten_by_the_will_as_principle)).
ratio(st(i, 41, 2), obj(5),
      [ quod_non_voluntarium_necessarium - if(prop(e, filius, begotten_by_the_will_as_principle), prop(a, filius, begotten_of_necessity)),
        contra_augustinum_necessitate - prop(e, filius, begotten_of_necessity) ],
      prop(a, filius, begotten_by_the_will_as_principle)).
ratio(st(i, 41, 2), sed_contra,
      [ neque_voluntate_neque_necessitate - prop(e, filius, begotten_by_the_will_as_principle) ],
      prop(e, filius, begotten_by_the_will_as_principle)).
%   "By will" may mean concomitance (so the Father begot willingly, as He
%   is God willingly) or principle; will is the principle of things that
%   can be thus or otherwise, nature of things that can only be thus;
%   the Son, born of God, subsists such as God is.
ratio(st(i, 41, 2), respondeo,
      [ filius_talis_qualis_deus - prop(a, filius, unable_to_be_otherwise_than_he_is),
        voluntas_principium_aliter_esse - prop(e, unable_to_be_otherwise_than_he_is, begotten_by_the_will_as_principle) ],
      prop(e, filius, begotten_by_the_will_as_principle)).
ratio(st(i, 41, 2), respondeo(2),
      [ filius_non_potest_aliter - prop(a, filius, unable_to_be_otherwise_than_he_is),
        natura_principium_sic_esse - prop(a, unable_to_be_otherwise_than_he_is, begotten_by_nature) ],
      prop(a, filius, begotten_by_nature)).
%   Ad 3: the will, as a nature, wills something naturally; God
%   naturally wills and loves Himself, and the Holy Ghost proceeds as
%   the love by which God loves Himself; so He proceeds naturally,
%   though by way of will.
ratio(st(i, 41, 2), ad(3),
      [ deus_naturaliter_amat_seipsum - prop(a, spiritus_sanctus, proceeding_as_the_love_by_which_god_loves_himself),
        naturaliter_procedit - prop(e, proceeding_as_the_love_by_which_god_loves_himself, proceeding_by_will_and_not_by_nature) ],
      prop(e, spiritus_sanctus, proceeding_by_will_and_not_by_nature)).

%   Ad 1: Hilary's words are against those who removed from the
%   generation even the concomitance of the Father's will.
solutio(st(i, 41, 2), 1, distinguo(non_naturali_necessitate, sensus(ut_excludatur_necessitas_naturae_contra_voluntatem), sensus(ut_excludatur_natura_ut_principium))).
%   Ad 2: Christ is called the Son of God's love as superabundantly
%   loved, not as if love were the principle of His generation.
solutio(st(i, 41, 2), 2, distinguo(filius_dilectionis, sensus(inquantum_est_a_deo_superabundanter_dilectus), sensus(quasi_dilectio_sit_principium_generationis_filii))).
solutio(st(i, 41, 2), 3, distinguo(nihil_magis_voluntarium_quam_amor, sensus(de_amore_quo_voluntas_se_habet_ad_alia_a_se), sensus(de_amore_quo_deus_naturaliter_amat_seipsum))).
%   Ad 4: intellectual conceptions too are reduced to first things
%   naturally understood; God naturally understands Himself.
solutio(st(i, 41, 2), 4, distinguo(omne_verbum_per_voluntatem, sensus(de_conceptionibus_quae_non_sunt_primorum_naturaliter_intellectorum), sensus(de_conceptione_qua_deus_naturaliter_intelligit_seipsum))).
%   Ad 5: the generation is not necessary by another, by coercion or by
%   an end; it is necessary of itself, as it is necessary that God is.
solutio(st(i, 41, 2), 5, distinguo(contra_augustinum_necessitate, sensus(de_necessitate_per_aliud_coactionis_vel_finis), sensus(de_necessitate_per_se))).

st_cite(non_naturali_necessitate, 'dicit enim Hilarius, in libro de Synod., non naturali necessitate ductus, pater genuit filium', 'Hilary says (De Synod.): not by natural necessity was the Father led to beget the Son').
st_cite(ergo_voluntate, '(implicitum:) quod non naturali necessitate fit, voluntate fit', '(implicit:) what is not done by natural necessity is done by will').
st_cite(filius_dilectionis, 'apostolus, Coloss. I, transtulit nos in regnum filii dilectionis suae', 'the Apostle says, He hath transferred us to the kingdom of the Son of His love (Col. 1:13)').
st_cite(dilectio_voluntatis, 'dilectio autem voluntatis est; ergo filius genitus est a patre, voluntate', 'but love belongs to the will; therefore the Son proceeds from the Father by will').
st_cite(spiritus_ut_amor_voluntarie, 'sed spiritus sanctus procedit a patre et filio ut amor', 'but the Holy Ghost proceeds as love from the Father and the Son').
st_cite(nihil_magis_voluntarium_quam_amor, 'nihil magis est voluntarium quam amor; ... ergo procedit voluntarie', 'nothing is more voluntary than love; ... therefore He proceeds from them voluntarily').
st_cite(filius_procedit_per_modum_verbi, 'filius procedit per modum intellectus, ut verbum', 'the Son proceeds by the intellect as the Word').
st_cite(omne_verbum_per_voluntatem, 'sed omne verbum procedit a dicente per voluntatem; ergo filius procedit a patre per voluntatem, et non per naturam', 'but every word proceeds by the will from the speaker; therefore the Son proceeds from the Father by will, and not by nature').
st_cite(quod_non_voluntarium_necessarium, 'quod non est voluntarium, est necessarium; si igitur pater non genuit filium voluntate, videtur sequi quod necessitate genuerit', 'what is not voluntary is necessary; therefore if the Father begot the Son, not by the will, it seems to follow that He begot Him by necessity').
st_cite(contra_augustinum_necessitate, 'quod est contra Augustinum, in libro ad Orosium', 'and this is against what Augustine says (Ad Orosium qu. vii)').
st_cite(neque_voluntate_neque_necessitate, 'Augustinus dicit, in eodem libro, quod neque voluntate genuit pater filium, neque necessitate', 'Augustine says, in the same book, that the Father begot the Son neither by will, nor by necessity').
st_cite(filius_talis_qualis_deus, 'filius autem, natus ex Deo, talis subsistit, qualis et Deus est', 'but the Son, born of God, subsists in the perfect likeness of God').
st_cite(voluntas_principium_aliter_esse, 'eorum igitur voluntas principium est, quae possunt sic vel aliter esse; ... quod autem potest sic vel aliter esse, longe est a natura divina; ... nobis autem dicendum est quod pater genuit filium non voluntate, sed natura', 'the will is the principle of those things which may be this way or that way; ... but what can be this or that way is far from the divine nature; ... but we must say that the Father begot the Son, not by will, but by nature').
st_cite(filius_non_potest_aliter, 'talia enim cuncta creata sunt, qualia Deus esse voluit, filius autem, natus ex Deo, talis subsistit, qualis et Deus est', 'for all created things are such as God willed them to be; but the Son, born of God, subsists in the perfect likeness of God').
st_cite(natura_principium_sic_esse, 'eorum autem quae non possunt nisi sic esse, principium natura est', 'whereas of those things which can be only in one way, the principle is nature').
st_cite(deus_naturaliter_amat_seipsum, 'Deus naturaliter vult et amat seipsum; ... spiritus autem sanctus procedit ut amor, inquantum Deus amat seipsum', 'God naturally wills and loves Himself; ... but the Holy Ghost proceeds as love, inasmuch as God loves Himself').
st_cite(naturaliter_procedit, 'unde naturaliter procedit, quamvis per modum voluntatis procedat', 'hence He proceeds naturally, although He proceeds by mode of will').

%   ================================================================
%   a.3  Utrum actus notionales sint de aliquo.

conclusio(st(i, 41, 3), prop(a, filius, begotten_of_the_substance_of_the_father)).

ratio(st(i, 41, 3), obj(1),
      [ aut_de_seipso_aut_de_alio - if(prop(a, filius, begotten_of_the_substance_of_the_father), prop(a, locutio_pater_vel_non_permanet_vel_est_filius, a_true_locution)),
        quod_est_falsum_pater_filius - prop(e, locutio_pater_vel_non_permanet_vel_est_filius, a_true_locution) ],
      prop(e, filius, begotten_of_the_substance_of_the_father)).
ratio(st(i, 41, 3), obj(2),
      [ essentia_principium_activum - if(prop(a, filius, begotten_of_the_substance_of_the_father), prop(a, locutio_essentia_generat_essentiam, a_true_locution)),
        supra(st(i, 39, 5)) - prop(e, locutio_essentia_generat_essentiam, a_true_locution) ],
      prop(e, filius, begotten_of_the_substance_of_the_father)).
ratio(st(i, 41, 3), obj(3),
      [ persona_filii_non_aliud - prop(a, filius, not_other_than_the_essence_of_the_father),
        non_ex_eadem_essentia - prop(e, not_other_than_the_essence_of_the_father, begotten_of_the_substance_of_the_father) ],
      prop(e, filius, begotten_of_the_substance_of_the_father)).
ratio(st(i, 41, 3), obj(4),
      [ filius_dicitur_creatura - prop(a, filius, called_a_creature_in_scripture),
        omnis_creatura_ex_nihilo - prop(a, called_a_creature_in_scripture, made_from_nothing) ],
      prop(a, filius, made_from_nothing)).
ratio(st(i, 41, 3), sed_contra,
      [ de_sua_natura_genuit - prop(a, filius, begotten_by_the_father_of_his_own_nature),
        de_natura_de_substantia - prop(a, begotten_by_the_father_of_his_own_nature, begotten_of_the_substance_of_the_father) ],
      prop(a, filius, begotten_of_the_substance_of_the_father)).
%   Generation differs from making: the maker makes of exterior
%   matter, man begets of himself; were the Son from nothing, He would
%   be to the Father as artefact to artisan, and not truly Son; but He
%   is the true Son.
ratio(st(i, 41, 3), respondeo,
      [ in_vero_filio - prop(a, filius, the_true_son_of_god),
        verus_filius_de_substantia - prop(a, the_true_son_of_god, begotten_of_the_substance_of_the_father) ],
      prop(a, filius, begotten_of_the_substance_of_the_father)).
ratio(st(i, 41, 3), respondeo(2),
      [ ut_simus_in_vero_filio - prop(a, filius, the_true_son_of_god),
        verus_filius_non_ex_nihilo - prop(e, the_true_son_of_god, made_from_nothing) ],
      prop(e, filius, made_from_nothing)).
%   Ad 1: "of" in "born of the Father" signifies a consubstantial
%   generating principle, not a material one; what is produced of
%   matter is made by its transmutation, but the divine essence is not
%   transmutable.
ratio(st(i, 41, 3), ad(1),
      [ de_principium_consubstantiale - prop(a, praepositio_de_in_generatione_filii, signifying_a_consubstantial_generating_principle),
        essentia_non_transmutabilis - prop(e, signifying_a_consubstantial_generating_principle, implying_that_the_father_does_not_remain_or_is_the_son) ],
      prop(e, praepositio_de_in_generatione_filii, implying_that_the_father_does_not_remain_or_is_the_son)).
%   Ad 2: "of" always denotes consubstantiality; the Son is begotten of
%   the Father's essence inasmuch as the essence, communicated to Him
%   by generation, subsists in Him.
ratio(st(i, 41, 3), ad(2),
      [ essentia_communicata_subsistit - prop(a, filius, begotten_of_the_essence_communicated_to_him_and_subsisting_in_him) ],
      prop(a, filius, begotten_of_the_essence_communicated_to_him_and_subsisting_in_him)).

solutio(st(i, 41, 3), 1, nego(aut_de_seipso_aut_de_alio)).
solutio(st(i, 41, 3), 2, nego(essentia_principium_activum)).
%   Ad 3: in "the Son is begotten of the essence of the Father"
%   something is added in respect of which the distinction is saved;
%   not so in "the three persons are of the divine essence".
solutio(st(i, 41, 3), 3, distinguo(non_ex_eadem_essentia, sensus(cum_nihil_additur_respectu_cuius_salvetur_distinctio), sensus(cum_additur_aliquid_respectu_cuius_salvetur_distinctio))).
%   Ad 4: "wisdom was created" may be said of created wisdom, a
%   participation of the uncreated, or of the created nature assumed
%   by the Son, or to show the mode of the divine generation.
solutio(st(i, 41, 3), 4, distinguo(filius_dicitur_creatura, sensus(de_sapientia_creata_vel_de_natura_assumpta), sensus(de_sapientia_genita_secundum_se))).

st_cite(aut_de_seipso_aut_de_alio, 'si pater generat filium de aliquo, aut de seipso, aut de aliquo alio; ... si autem filium generat pater de seipso, ... sequitur igitur quod pater vel non permaneat, genito filio, vel quod pater sit filius', 'if the Father begets the Son from something, this will be either from Himself or from something else; ... if the Father begets the Son from Himself, ... it follows that either the Father does not remain after the Son is begotten, or that the Father is the Son').
st_cite(quod_est_falsum_pater_filius, 'quod est falsum; non ergo pater generat filium de aliquo, sed de nihilo', 'which is false; therefore the Father does not beget the Son from something, but from nothing').
st_cite(essentia_principium_activum, 'si ergo pater generat filium de essentia vel natura sua sequitur quod essentia vel natura patris sit principium filii; sed non principium materiale, quia materia locum in divinis non habet; ergo est principium quasi activum, sicut generans est principium geniti; et ita sequitur quod essentia generet', 'if therefore the Father generates the Son from His essence or nature, it follows that the Father\'s essence or nature is the principle of the Son; but not as a material principle, because in God nothing material exists; and therefore it is, as it were, an active principle, as the begetter is the principle of the one begotten; thus it follows that the essence generates').
st_cite(persona_filii_non_aliud, 'sed persona filii non est aliud ab essentia patris', 'but the person of the Son is not another thing from the Father\'s essence').
st_cite(non_ex_eadem_essentia, 'Augustinus dicit quod tres personae non sunt ex eadem essentia, quia non est aliud essentia et persona; ... ergo filius non est de essentia patris', 'Augustine says that the three persons are not from the same essence; because the essence is not another thing from person; ... therefore the Son is not from the Father\'s essence').
st_cite(filius_dicitur_creatura, 'sed filius in Scripturis dicitur creatura, dicitur enim Eccli. XXIV, ex ore sapientiae genitae, ego ex ore altissimi prodii, primogenita ante omnem creaturam; et postea ex ore eiusdem sapientiae dicitur, ab initio, et ante saecula, creata sum', 'but the Son is called in the Scripture a creature; for it is said (Ecclus. 24:5), in the person of the Wisdom begotten, I came out of the mouth of the Most High, the first-born before all creatures; and further on (Ecclus. 24:14) it is said as uttered by the same Wisdom, From the beginning, and before the world was I created').
st_cite(omnis_creatura_ex_nihilo, 'omnis creatura est ex nihilo; ... ergo filius non est genitus ex aliquo, sed ex nihilo', 'every creature is from nothing; ... therefore the Son was not begotten from anything, but from nothing').
st_cite(de_sua_natura_genuit, 'Augustinus dicit, in libro de fide ad Petrum, pater Deus de sua natura sine initio genuit filium sibi aequalem', 'Augustine (Fulgentius, De Fide ad Petrum i) says: God the Father of His nature without beginning begot the Son equal to Himself').
st_cite(de_natura_de_substantia, '(implicitum:) quod genitum est de natura patris, genitum est de substantia patris', '(implicit:) what is begotten of the Father\'s nature is begotten of His substance').
st_cite(in_vero_filio, 'cuius contrarium dicitur I Ioan. ult., ut simus in vero filio eius Iesu Christo', 'whereas the contrary is said: That we may be in His true Son Jesus Christ (1 Jn. 5:20)').
st_cite(verus_filius_de_substantia, 'si ergo filius procederet a patre ut de nihilo existens, hoc modo se haberet ad patrem ut artificiatum ad artificem, quod manifestum est nomen filiationis proprie habere non posse; ... relinquitur ergo quod Dei filius sit genitus de substantia patris', 'if then the Son were to proceed from the Father as from nothing, then He would be to the Father what the thing made is to the maker, whereto, as is evident, the name of filiation does not apply; ... it remains therefore that the Son of God is begotten of the substance of the Father').
st_cite(ut_simus_in_vero_filio, 'filius igitur Dei verus', 'therefore the true Son of God').
st_cite(verus_filius_non_ex_nihilo, 'filius igitur Dei verus non est ex nihilo, nec factus, sed tantum genitus', 'therefore the true Son of God is not from nothing; nor is He made, but begotten').
st_cite(de_principium_consubstantiale, 'cum filius dicitur natus de patre, haec praepositio de significat principium generans consubstantiale; non autem principium materiale', 'when the Son is said to be born of the Father, the preposition of designates a consubstantial generating principle, but not a material principle').
st_cite(essentia_non_transmutabilis, 'quod enim producitur de materia, fit per transmutationem illius de quo producitur, in aliquam formam; divina autem essentia non est transmutabilis, neque alterius formae susceptiva', 'for that which is produced from matter, is made by a change of form in that from which it is produced; but the divine essence is unchangeable, and is not susceptive of another form').
st_cite(essentia_communicata_subsistit, 'haec praepositio de semper denotat consubstantialitatem; ... et per hunc modum dicimus quod filius est genitus de essentia patris; inquantum essentia patris, filio per generationem communicata, in eo subsistit', 'the preposition of always denotes consubstantiality; ... and in this way we say that the Son is begotten of the essence of the Father, inasmuch as the Father\'s essence, communicated to the Son by generation, subsists in the Son').

%   ================================================================
%   a.4  Utrum in divinis sit potentia respectu actuum notionalium.

conclusio(st(i, 41, 4), prop(a, potentia_generandi_et_spirandi, to_be_admitted_in_god)).

ratio(st(i, 41, 4), obj(1),
      [ vel_activa_vel_passiva - prop(a, potentia_generandi_et_spirandi, either_an_active_or_a_passive_power),
        neutra_hic_competit - prop(e, either_an_active_or_a_passive_power, to_be_admitted_in_god) ],
      prop(e, potentia_generandi_et_spirandi, to_be_admitted_in_god)).
ratio(st(i, 41, 4), obj(2),
      [ potentia_ad_possibile - prop(a, potentia_generandi_et_spirandi, a_power_regarding_the_possible),
        personae_non_possibilia - prop(e, a_power_regarding_the_possible, to_be_admitted_in_god) ],
      prop(e, potentia_generandi_et_spirandi, to_be_admitted_in_god)).
ratio(st(i, 41, 4), obj(3),
      [ verbum_et_amor_intelligere_et_velle - prop(a, potentia_generandi_et_spirandi, a_power_regarding_understanding_and_willing),
        potentia_ad_effectus - prop(e, a_power_regarding_understanding_and_willing, to_be_admitted_in_god) ],
      prop(e, potentia_generandi_et_spirandi, to_be_admitted_in_god)).
ratio(st(i, 41, 4), sed_contra,
      [ ubi_omnipotentia - prop(a, potentia_generandi_et_spirandi, required_by_the_omnipotence_of_the_father),
        omnipotentia_implicitum - prop(a, required_by_the_omnipotence_of_the_father, to_be_admitted_in_god) ],
      prop(a, potentia_generandi_et_spirandi, to_be_admitted_in_god)).
%   As notional acts are posited in God, so must power regarding them
%   be, power signifying nothing else than the principle of an act; the
%   Father is the principle of generation, the Father and the Son of
%   spiration.
ratio(st(i, 41, 4), respondeo,
      [ pater_principium_generationis - prop(a, potentia_generandi_et_spirandi, the_principle_of_acts_posited_in_god),
        potentia_principium_actus - prop(a, the_principle_of_acts_posited_in_god, to_be_admitted_in_god) ],
      prop(a, potentia_generandi_et_spirandi, to_be_admitted_in_god)).
%   Ad 3: power signifies a principle, which implies distinction from
%   what it is the principle of; generating and spirating designate
%   the procession of something personally distinct from God, as
%   creating of something essentially distinct; understanding and
%   willing do not.
ratio(st(i, 41, 4), ad(3),
      [ actiones_quibus_res_procedunt_distinctae - prop(a, potentia_generandi_et_spirandi, a_power_regarding_actions_by_which_something_proceeds_distinct_from_god),
        intelligere_et_velle_non_tales - prop(e, a_power_regarding_actions_by_which_something_proceeds_distinct_from_god, a_power_regarding_understanding_and_willing) ],
      prop(e, potentia_generandi_et_spirandi, a_power_regarding_understanding_and_willing)).

%   Ad 1: as no person proceeds by the notional acts as made, so the
%   power regarding them is said not with respect to a person made,
%   but only to the person proceeding.
solutio(st(i, 41, 4), 1, distinguo(neutra_hic_competit, sensus(de_potentia_passiva_vel_activa_respectu_personae_factae), sensus(de_potentia_activa_respectu_personae_procedentis))).
%   Ad 2: the possible as opposed to the necessary follows passive
%   power, which is not in God; as contained under the necessary, it is
%   possible that the Son is begotten, as it is possible that God is.
solutio(st(i, 41, 4), 2, distinguo(personae_non_possibilia, sensus(de_possibili_secundum_quod_necessario_opponitur), sensus(de_possibili_secundum_quod_continetur_sub_necessario))).
solutio(st(i, 41, 4), 3, nego(verbum_et_amor_intelligere_et_velle)).

st_cite(vel_activa_vel_passiva, 'omnis enim potentia est vel activa, vel passiva', 'every kind of power is either active or passive').
st_cite(neutra_hic_competit, 'sed neutra hic competere potest, potentia enim passiva in Deo non est, ut supra ostensum est; potentia vero activa non competit uni personae respectu alterius, cum personae divinae non sint factae, ut ostensum est; ergo in divinis non est potentia ad actus notionales', 'but neither can be here applied, there being in God nothing which we call passive power, as above explained; nor can active power belong to one person as regards another, since the divine persons were not made, as stated above; therefore in God there is no power in reference to the notional acts').
st_cite(potentia_ad_possibile, 'potentia dicitur ad possibile', 'the object of power is the possible').
st_cite(personae_non_possibilia, 'sed divinae personae non sunt de numero possibilium, sed de numero necessariorum; ergo respectu actuum notionalium, quibus divinae personae procedunt, non debet poni potentia in divinis', 'but the divine persons are not regarded as possible, but necessary; therefore, as regards the notional acts, whereby the divine persons proceed, there cannot be power in God').
st_cite(verbum_et_amor_intelligere_et_velle, 'filius procedit ut verbum, quod est conceptio intellectus, spiritus autem sanctus procedit ut amor, qui pertinet ad voluntatem', 'the Son proceeds as the word, which is the concept of the intellect; and the Holy Ghost proceeds as love, which belongs to the will').
st_cite(potentia_ad_effectus, 'sed potentia in Deo dicitur per comparationem ad effectus, non autem per comparationem ad intelligere et velle, ut supra habitum est; ergo in divinis non debet dici potentia per comparationem ad actus notionales', 'but in God power exists as regards effects, and not as regards intelligence and will, as stated above; therefore, in God power should not be considered in reference to the notional acts').
st_cite(ubi_omnipotentia, 'dicit Augustinus, contra Maximinum haereticum, si Deus pater non potuit generare filium sibi aequalem, ubi est omnipotentia Dei patris?', 'Augustine says (Contra Maxim. ii, 1): if God the Father could not beget a co-equal Son, where is the omnipotence of God the Father?').
st_cite(omnipotentia_implicitum, 'est ergo in divinis potentia respectu actuum notionalium', 'power therefore exists in God regarding the notional acts').
st_cite(pater_principium_generationis, 'unde, cum patrem intelligamus ut principium generationis, et patrem et filium ut principium spirationis, necesse est quod patri attribuamus potentiam generandi, et patri et filio potentiam spirandi', 'hence, as we understand the Father to be the principle of generation, and the Father and the Son to be the principle of spiration, we must attribute the power of begetting to the Father, and the power of spiration to the Father and the Son').
st_cite(potentia_principium_actus, 'sicut ponuntur actus notionales in divinis, ita necesse est ibi ponere potentiam respectu huiusmodi actuum, cum potentia nihil aliud significet quam principium alicuius actus', 'as the notional acts exist in God, so must there be also a power in God regarding these acts; since power only means the principle of act').
st_cite(actiones_quibus_res_procedunt_distinctae, 'et ideo respectu illarum actionum secundum quas aliquae res procedunt distinctae a Deo, vel essentialiter vel personaliter, potest Deo attribui potentia, secundum propriam rationem principii; et ideo, sicut potentiam ponimus creandi in Deo, ita possumus ponere potentiam generandi vel spirandi', 'so as regards those actions whereby things proceed from God as distinct from Him, either essentially or personally, we can ascribe power to God in its proper sense of principle; and as we ascribe to God the power of creating, so we can ascribe the power of begetting or spirating').
st_cite(intelligere_et_velle_non_tales, 'sed intelligere et velle non sunt tales actus qui designent processionem alicuius rei a Deo distinctae, vel essentialiter vel personaliter', 'but to understand and to will are not such actions as to designate the procession of something distinct from God, either essentially or personally').

%   ================================================================
%   a.5  Utrum potentia generandi significet relationem, et non
%   essentiam.

conclusio(st(i, 41, 5), prop(a, potentia_generandi, signifying_the_divine_nature_directly_and_the_relation_obliquely)).
conclusio(st(i, 41, 5), prop(e, potentia_generandi, signifying_the_relation_and_not_the_essence)).
conclusio(st(i, 41, 5), prop(a, potentia_generandi, signifying_the_essence)).

ratio(st(i, 41, 5), obj(1),
      [ potentia_significat_principium - prop(a, potentia_generandi, signifying_a_principle),
        principium_notionaliter - prop(a, signifying_a_principle, signifying_the_relation_and_not_the_essence) ],
      prop(a, potentia_generandi, signifying_the_relation_and_not_the_essence)).
ratio(st(i, 41, 5), obj(2),
      [ posse_et_agere_idem - prop(a, potentia_generandi, the_same_as_generation),
        generatio_significat_relationem - prop(a, the_same_as_generation, signifying_the_relation_and_not_the_essence) ],
      prop(a, potentia_generandi, signifying_the_relation_and_not_the_essence)).
ratio(st(i, 41, 5), obj(3),
      [ essentialia_communia - prop(a, signifying_the_divine_nature_directly_and_the_relation_obliquely, common_to_the_three_persons),
        potentia_generandi_propria_patri - prop(e, potentia_generandi, common_to_the_three_persons) ],
      prop(e, potentia_generandi, signifying_the_divine_nature_directly_and_the_relation_obliquely)).
ratio(st(i, 41, 5), sed_contra,
      [ sicut_potest_ita_vult - prop(a, potentia_generandi, said_of_god_as_the_will_to_beget_is),
        voluntas_generandi_essentiam - prop(a, said_of_god_as_the_will_to_beget_is, signifying_the_essence) ],
      prop(a, potentia_generandi, signifying_the_essence)).
%   "Potentia generandi principaliter significat divinam essentiam".
ratio(st(i, 41, 5), respondeo(3),
      [ quo_generans_generat_natura - prop(a, potentia_generandi, signifying_the_divine_nature_directly_and_the_relation_obliquely),
        principaliter_essentiam - prop(a, signifying_the_divine_nature_directly_and_the_relation_obliquely, signifying_the_essence) ],
      prop(a, potentia_generandi, signifying_the_essence)).
%   Power is that by which an agent acts; what produces, produces its
%   like in the form by which it acts; the Son is like the Father in the
%   divine nature, so the divine nature in the Father is His power of
%   begetting.  Paternity constitutes the person begetting, and is not
%   that by which He begets, else the Father would beget the Father.
ratio(st(i, 41, 5), respondeo,
      [ quo_generans_generat - prop(a, potentia_generandi, that_by_which_the_begetter_begets),
        natura_in_qua_assimilatur - prop(a, that_by_which_the_begetter_begets, signifying_the_divine_nature_directly_and_the_relation_obliquely) ],
      prop(a, potentia_generandi, signifying_the_divine_nature_directly_and_the_relation_obliquely)).
ratio(st(i, 41, 5), respondeo(2),
      [ potentia_quo_agens_agit - prop(a, potentia_generandi, that_by_which_the_begetter_begets),
        paternitas_non_quo_generat - prop(e, that_by_which_the_begetter_begets, signifying_the_relation_and_not_the_essence) ],
      prop(e, potentia_generandi, signifying_the_relation_and_not_the_essence)).

%   Ad 1: power signifies not the relation of principle (else it would
%   be in the genus of relation), but that which is principle, as that
%   by which the agent acts.
solutio(st(i, 41, 5), 1, distinguo(potentia_significat_principium, sensus(ut_id_quod_est_principium_quo_agens_agit), sensus(ut_ipsa_relatio_principii))).
%   Ad 2: the power of begetting is the same as generation in reality,
%   not in reason, as the essence is with generation and paternity.
solutio(st(i, 41, 5), 2, distinguo(posse_et_agere_idem, sensus(idem_re), sensus(idem_ratione))).
%   Ad 3: as to the essence signified, the power of begetting is common
%   to the three; as to the notion connoted, it is proper to the Father.
solutio(st(i, 41, 5), 3, distinguo(potentia_generandi_propria_patri, sensus(quantum_ad_notionem_quae_connotatur), sensus(quantum_ad_essentiam_quae_significatur))).

st_cite(potentia_significat_principium, 'potentia enim significat principium, ut ex eius definitione patet, dicitur enim potentia activa esse principium agendi, ut patet in V Metaphys.', 'power signifies a principle, as appears from its definition: for active power is the principle of action, as we find in Metaph. v, 17').
st_cite(principium_notionaliter, 'sed principium in divinis respectu personae dicitur notionaliter; ergo potentia in divinis non significat essentiam, sed relationem', 'but in God principle in regard to Person is said notionally; therefore, in God, power does not signify essence but relation').
st_cite(posse_et_agere_idem, 'in divinis non differt posse et agere', 'in God, the power to act, and the act itself, are not distinct').
st_cite(generatio_significat_relationem, 'sed generatio in divinis significat relationem; ergo et potentia generandi', 'but in God generation signifies relation; therefore the same applies to the power of generation').
st_cite(essentialia_communia, 'ea quae significant essentiam in divinis, communia sunt tribus personis', 'terms signifying the essence in God, are common to the three persons').
st_cite(potentia_generandi_propria_patri, 'sed potentia generandi non est communis tribus personis, sed propria patri; ergo non significat essentiam', 'but the power of begetting is not common to the three persons, but proper to the Father; therefore it does not signify the essence').
st_cite(sicut_potest_ita_vult, 'sicut Deus potest generare filium, ita et vult', 'as God has the power to beget the Son, so also He wills to beget Him').
st_cite(voluntas_generandi_essentiam, 'sed voluntas generandi significat essentiam; ergo et potentia generandi', 'but the will to beget signifies the essence; therefore, also, the power to beget').
st_cite(quo_generans_generat, 'nam illud proprie dicitur potentia in quocumque agente, quo agens agit', 'for in every agent, that is properly called power, by which the agent acts').
st_cite(natura_in_qua_assimilatur, 'filius autem Dei similatur patri gignenti in natura divina; unde natura divina in patre, est potentia generandi in ipso; ... et ideo potentia generandi significat in recto naturam divinam, sed in obliquo relationem', 'now the Son of God is like the Father, who begets Him, in the divine nature; wherefore the divine nature in the Father is in Him the power of begetting; ... consequently the power of begetting signifies the divine nature directly, but the relation indirectly').
st_cite(potentia_quo_agens_agit, 'illud ergo est potentia generativa in aliquo generante, in quo genitum similatur generanti', 'so the power of begetting in the begetter is that wherein the begotten is like the begetter').
st_cite(quo_generans_generat_natura, 'id quo pater generat, est natura divina, in qua sibi filius assimilatur; ... et ideo potentia generandi significat in recto naturam divinam, sed in obliquo relationem', 'that whereby the Father begets is the divine nature, in which the Son is like to Him; ... and so the power of begetting signifies the divine nature directly, but the relation indirectly').
st_cite(principaliter_essentiam, 'sic igitur dicendum est quod potentia generandi principaliter significat divinam essentiam, ut Magister dicit, VII dist. I Sent.', 'so we must say that the power of begetting signifies principally the divine essence, as the Master says (Sent. i, D, 7)').
st_cite(paternitas_non_quo_generat, 'unde neque paternitas potest intelligi ut quo pater generat, sed ut constituens personam generantis, alioquin pater generaret patrem; ... sic igitur dicendum est quod potentia generandi principaliter significat divinam essentiam, ... non autem tantum relationem', 'hence neither can paternity be understood as that whereby the Father begets, but as constituting the person of the Father, otherwise the Father would beget the Father; ... so we must say that the power of begetting signifies principally the divine essence, ... and not the relation only').

%   ================================================================
%   a.6  Utrum actus notionalis ad plures personas terminari possit.

conclusio(st(i, 41, 6), prop(e, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).

ratio(st(i, 41, 6), obj(1),
      [ filio_inest_potentia_generandi - prop(a, filius, having_the_power_of_begetting),
        ergo_alium_filium - if(prop(a, filius, having_the_power_of_begetting), prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)) ],
      prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).
ratio(st(i, 41, 6), obj(2),
      [ neque_non_potuit - prop(a, locutio_filius_potest_generare_filium, a_true_locution),
        si_filius_potest_generare - if(prop(a, locutio_filius_potest_generare_filium, a_true_locution), prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)) ],
      prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).
ratio(st(i, 41, 6), obj(3),
      [ pater_potentior_creato - prop(a, persona_patris, more_powerful_to_beget_than_a_created_father),
        homo_plures_filios - if(prop(a, persona_patris, more_powerful_to_beget_than_a_created_father), prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)) ],
      prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).
ratio(st(i, 41, 6), sed_contra,
      [ non_differt_esse_et_posse - if(prop(a, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution), prop(a, locutio_sunt_plures_personae_quam_tres, a_true_locution)),
        plures_personae_haereticum - prop(e, locutio_sunt_plures_personae_quam_tres, a_true_locution) ],
      prop(e, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).
%   The persons are the subsisting relations; there could be several
%   Fathers or Sons only if there were several paternities or
%   filiations, and forms of one species are multiplied only by matter,
%   which is not in God.
ratio(st(i, 41, 6), respondeo,
      [ plures_filiationes - prop(a, locutio_possunt_esse_plures_filii_in_divinis, requiring_several_filiations_multiplied_by_matter),
        una_filiatio_subsistens - prop(e, requiring_several_filiations_multiplied_by_matter, a_true_locution) ],
      prop(e, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).
%   Ad 3: the divine immateriality and perfection require that there
%   cannot be several Sons; so that there are not is not from the
%   Father's impotence.
ratio(st(i, 41, 6), ad(3),
      [ immaterialitas_et_perfectio - prop(e, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution) ],
      prop(e, locutio_possunt_esse_plures_filii_in_divinis, a_true_locution)).

%   Ad 1: the Son has the power the Father has; but not "the power of
%   begetting", if "begetting" is the gerund of the active verb; if of
%   the passive, or the impersonal, it is in the Son.
solutio(st(i, 41, 6), 1, distinguo(filio_inest_potentia_generandi, sensus(si_generandi_sit_gerundivum_verbi_passivi_vel_impersonalis), sensus(si_generandi_sit_gerundivum_verbi_activi))).
%   Ad 2: Augustine does not mean that the Son could beget a son, but
%   that it is not from the Son's impotence that He does not beget.
solutio(st(i, 41, 6), 2, distinguo(neque_non_potuit, sensus(quantum_ad_hoc_quod_non_generare_non_est_ex_impotentia_filii), sensus(quantum_ad_hoc_quod_filius_posset_generare_filium))).
solutio(st(i, 41, 6), 3, nego(homo_plures_filios)).

st_cite(filio_inest_potentia_generandi, 'cuicumque enim inest potentia generandi, potest generare; sed filio inest potentia generandi', 'whoever has the power of begetting, can beget; but the Son has the power of begetting').
st_cite(ergo_alium_filium, 'ergo potest generare; non autem seipsum; ergo alium filium; ergo possunt esse plures filii in divinis', 'therefore He can beget; but He cannot beget Himself; therefore He can beget another son; therefore there can be several Sons in God').
st_cite(neque_non_potuit, 'Augustinus dicit, contra Maximinum, filius non genuit creatorem; neque enim non potuit, sed non oportuit', 'Augustine says (Contra Maxim. ii, 12): the Son did not beget a creator: not that He could not, but that it behoved Him not').
st_cite(si_filius_potest_generare, '(implicitum:) si filius potest generare filium, possunt esse plures filii in divinis', '(implicit:) if the Son can beget a son, there can be several Sons in God').
st_cite(pater_potentior_creato, 'Deus pater est potentior ad generandum quam pater creatus', 'God the Father has greater power to beget than has a created father').
st_cite(homo_plures_filios, 'sed unus homo potest generare plures filios; ergo et Deus, praecipue cum potentia patris, uno filio generato, non diminuatur', 'but a man can beget several sons; therefore God can also, the more so that the power of the Father is not diminished after begetting the Son').
st_cite(non_differt_esse_et_posse, 'in divinis non differt esse et posse; si igitur in divinis possent esse plures filii, essent plures filii; et ita essent plures personae quam tres in divinis', 'in God that which is possible, and that which is, do not differ; if, therefore, in God it were possible for there to be several Sons, there would be several Sons; and thus there would be more than three persons in God').
st_cite(plures_personae_haereticum, 'quod est haereticum', 'which is heretical').
st_cite(plures_filiationes, 'cum enim personae divinae sint ipsae relationes subsistentes, non possent esse plures patres vel plures filii in divinis, nisi essent plures paternitates et plures filiationes', 'for since the divine persons are the relations themselves as subsisting, there would not be several Fathers, or several Sons in God, unless there were more than one paternity, or more than one filiation').
st_cite(una_filiatio_subsistens, 'quod quidem esse non posset nisi secundum materialem rerum distinctionem, formae enim unius speciei non multiplicantur nisi secundum materiam, quae in divinis non est; unde in divinis non potest esse nisi una tantum filiatio subsistens', 'and this, indeed, would not be possible except owing to a material distinction: since forms of one species are not multiplied except in respect of matter, which is not in God; wherefore there can be but one subsistent filiation in God').
st_cite(immaterialitas_et_perfectio, 'immaterialitas et perfectio divina requirit ut non possint esse plures filii in divinis, sicut dictum est; unde quod non sint plures filii, non est ex impotentia patris ad generandum', 'the divine immateriality and perfection require that in God there cannot be several Sons, as we have explained; wherefore that there are not several Sons is not due to any lack of the begetting power in the Father').
