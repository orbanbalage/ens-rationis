/*  summa/prima_pars/q042.pl -- I q.42, De aequalitate et similitudine
    divinarum personarum ad invicem: the arguments of the six articles.

    Equality is the negation of greater and less; inequality in God
    would mean more than one quantity, which in God is the essence; so
    the persons are equal (a.1).  The Father begets by nature, His
    nature is perfect from eternity, and the begetting is not
    successive: so the Son is coeternal with Him (a.2).  In God there is
    principle by origin without priority, so an order of origin without
    priority, called the order of nature (a.3).  The Son by generation
    attains the perfection of the Father's nature, and the divine
    generation suffers no defect or growth: so He is equal in greatness
    (a.4).  By essence, relation and origin the Son is in the Father
    (a.5).  Power follows the perfection of nature: so the Son, equal in
    greatness, is equal in power (a.6).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum aequalitas locum habeat in divinis personis.

conclusio(st(i, 42, 1), prop(a, tres_personae, equal_to_one_another)).

ratio(st(i, 42, 1), obj(1),
      [ aequalitas_secundum_quantitatem - prop(a, equal_to_one_another, having_one_quantity),
        non_quantitas_in_personis - prop(e, tres_personae, having_one_quantity) ],
      prop(e, tres_personae, equal_to_one_another)).
ratio(st(i, 42, 1), obj(2),
      [ unius_essentiae_ut_forma - prop(a, tres_personae, agreeing_in_one_form),
        convenientia_in_forma_similitudo - prop(e, agreeing_in_one_form, equal_to_one_another) ],
      prop(e, tres_personae, equal_to_one_another)).
ratio(st(i, 42, 1), obj(3),
      [ aequale_aequali_aequale - if(prop(a, tres_personae, equal_to_one_another), prop(a, persona_patris, equal_to_the_son)),
        imago_coaequatur_non_e_converso - prop(e, persona_patris, equal_to_the_son) ],
      prop(e, tres_personae, equal_to_one_another)).
ratio(st(i, 42, 1), obj(4),
      [ aequalitas_relatio - prop(a, equal_to_one_another, related_by_a_real_relation_common_to_all_the_persons),
        nulla_relatio_communis - prop(e, tres_personae, related_by_a_real_relation_common_to_all_the_persons) ],
      prop(e, tres_personae, equal_to_one_another)).
ratio(st(i, 42, 1), sed_contra,
      [ coaeternae_et_coaequales - prop(a, tres_personae, equal_to_one_another) ],
      prop(a, tres_personae, equal_to_one_another)).
%   Equal is said by negation of greater and less; unequal things
%   cannot have one quantity in number, and quantity in God is His
%   essence; inequality would destroy the one essence.
ratio(st(i, 42, 1), respondeo,
      [ una_quantitas_essentia - prop(a, tres_personae, having_one_quantity_in_number_which_is_the_essence),
        inaequalium_non_una_quantitas - prop(a, having_one_quantity_in_number_which_is_the_essence, equal_to_one_another) ],
      prop(a, tres_personae, equal_to_one_another)).
%   Ad 4: equality in God is not a real relation distinct from the
%   personal relations, but includes in its idea both the relations
%   that distinguish the persons and the unity of essence.
ratio(st(i, 42, 1), ad(4),
      [ aequalitas_non_realis_relatio - prop(e, tres_personae, related_by_a_real_relation_common_to_all_the_persons) ],
      prop(e, tres_personae, related_by_a_real_relation_common_to_all_the_persons)).

%   Ad 1: there is no quantity of bulk in God, but there is quantity
%   of virtue, by the perfection of a nature.
solutio(st(i, 42, 1), 1, distinguo(non_quantitas_in_personis, sensus(de_quantitate_molis_vel_dimensiva), sensus(de_quantitate_virtutis))).
%   Ad 2: things sharing one form are only like if they share it
%   unequally; the one nature is equally perfect in Father and Son.
solutio(st(i, 42, 1), 2, distinguo(convenientia_in_forma_similitudo, sensus(de_his_quae_inaequaliter_formam_participant), sensus(de_his_in_quibus_una_forma_aeque_perfecte_est))).
%   Ad 3: by nouns equality is mutual; the verb "is coequalled"
%   signifies equality with motion, and the Son receives from the
%   Father whence He is equal, not conversely.
solutio(st(i, 42, 1), 3, distinguo(imago_coaequatur_non_e_converso, sensus(quantum_ad_verba_quae_aequalitatem_cum_motu_significant), sensus(quantum_ad_nomina_quibus_mutua_aequalitas_dicitur))).
solutio(st(i, 42, 1), 4, nego(aequalitas_relatio)).

st_cite(aequalitas_secundum_quantitatem, 'aequalitas enim attenditur secundum unum in quantitate, ut patet per philosophum, V Metaphys.', 'equality is in accordance with quantity, as stated by the Philosopher (Metaph. v)').
st_cite(non_quantitas_in_personis, 'in divinis autem personis non invenitur neque quantitas continua intrinseca, quae dicitur magnitudo; neque quantitas continua extrinseca, quae dicitur locus et tempus; neque secundum quantitatem discretam invenitur in eis aequalitas, quia duae personae sunt plures quam una', 'but in the divine persons there is no continuous intrinsic quantity, which we call size, nor continuous extrinsic quantity, which we call place and time; nor can there be equality by reason of discrete quantity, because two persons are more than one').
st_cite(unius_essentiae_ut_forma, 'divinae personae sunt unius essentiae, ut supra dictum est; essentia autem significatur per modum formae', 'the divine persons are of one essence, as we have said; now essence is signified by way of form').
st_cite(convenientia_in_forma_similitudo, 'convenientia autem in forma non facit aequalitatem, sed similitudinem', 'but agreement in form makes things to be alike, not to be equal').
st_cite(aequale_aequali_aequale, 'in quibuscumque invenitur aequalitas, illa sunt sibi invicem aequalia, quia aequale dicitur aequali aequale', 'things wherein there is to be found equality, are equal to one another, for equality is reciprocal').
st_cite(imago_coaequatur_non_e_converso, 'sed divinae personae non possunt sibi invicem dici aequales; quia, ut Augustinus dicit, VI de Trin., imago, si perfecte implet illud cuius est imago, ipsa coaequatur ei, non illud imagini suae; imago autem patris est filius, et sic pater non est aequalis filio', 'but the divine persons cannot be said to be equal to each other; for Augustine says (De Trin. vi, 10): if an image answers perfectly to that whereof it is the image, it is made equal to it; but that which it represents is not made equal to the image; but the Son is the image of the Father; and so the Father is not equal to the Son').
st_cite(aequalitas_relatio, 'aequalitas relatio quaedam est', 'equality is a relation').
st_cite(nulla_relatio_communis, 'sed nulla relatio est communis omnibus personis, cum secundum relationes personae ab invicem distinguantur', 'but no relation is common to the three persons; for the persons are distinguished by the relations').
st_cite(coaeternae_et_coaequales, 'Athanasius dicit, quod tres personae coaeternae sibi sunt et coaequales', 'Athanasius says that the three persons are coeternal and coequal to one another').
st_cite(una_quantitas_essentia, 'quantitas autem in divinis non est aliud quam eius essentia; unde relinquitur quod, si esset aliqua inaequalitas in divinis personis, quod non esset in eis una essentia', 'but quantity, in God, is nothing else than His essence; hence it follows, that if there were any inequality in the divine persons, they would not have the same essence').
st_cite(inaequalium_non_una_quantitas, 'aequale dicitur quasi per negationem minoris et maioris; ... cuius ratio est, quia inaequalium non potest esse una quantitas numero; ... oportet igitur aequalitatem ponere in divinis personis', 'equality signifies the negation of greater or less; ... the reason of this is that unequal things cannot have the same quantity; ... therefore we must admit equality among the divine persons').
st_cite(aequalitas_non_realis_relatio, 'et ideo aequalitas et similitudo in divinis personis non est aliqua realis relatio distincta a relationibus personalibus, sed in suo intellectu includit et relationes distinguentes personas, et essentiae unitatem', 'therefore equality and likeness in the divine persons is not a real relation distinct from the personal relations; but in its concept it includes both the relations which distinguish the persons, and the unity of essence').

%   ================================================================
%   a.2  Utrum persona procedens sit coaeterna suo principio.

conclusio(st(i, 42, 2), prop(a, filius, coeternal_with_the_father)).

ratio(st(i, 42, 2), obj(1),
      [ duodecim_modi_arii - prop(e, proceeding_by_one_of_the_modes_by_which_one_thing_is_from_another, coeternal_with_the_father),
        filius_est_a_patre - prop(a, filius, proceeding_by_one_of_the_modes_by_which_one_thing_is_from_another) ],
      prop(e, filius, coeternal_with_the_father)).
ratio(st(i, 42, 2), obj(2),
      [ ex_altero_principium - prop(a, filius, having_a_principle),
        nullum_aeternum_principium - prop(e, having_a_principle, coeternal_with_the_father) ],
      prop(e, filius, coeternal_with_the_father)).
ratio(st(i, 42, 2), obj(3),
      [ filius_genitus - prop(a, filius, begotten_by_the_father),
        quod_generatur_incipit - prop(e, begotten_by_the_father, coeternal_with_the_father) ],
      prop(e, filius, coeternal_with_the_father)).
ratio(st(i, 42, 2), obj(4),
      [ aut_semper_generatur_aut_instans - if(prop(a, filius, begotten_by_the_father), prop(e, filius, coeternal_with_the_father)),
        si_filius_genitus - prop(a, filius, begotten_by_the_father) ],
      prop(e, filius, coeternal_with_the_father)).
ratio(st(i, 42, 2), sed_contra,
      [ totae_tres_coaeternae - prop(a, filius, coeternal_with_the_father) ],
      prop(a, filius, coeternal_with_the_father)).
%   What is from a principle may be posterior to it on the part of the
%   agent (choosing a time, or not yet perfect in power) or of the
%   action (successive); the Father begets by nature, His nature is
%   perfect from eternity, and the action is not successive.
ratio(st(i, 42, 2), respondeo,
      [ natura_perfecta_actio_non_successiva - prop(a, filius, begotten_by_a_nature_perfect_from_eternity_by_no_successive_action),
        filius_fuit_quandocumque_pater - prop(a, begotten_by_a_nature_perfect_from_eternity_by_no_successive_action, coeternal_with_the_father) ],
      prop(a, filius, coeternal_with_the_father)).
%   Ad 4: the generation of the Son is not in a now of time, nor in
%   time, but in eternity, whose now ever stands: He is "ever born".
ratio(st(i, 42, 2), ad(4),
      [ semper_natus - prop(a, filius, ever_born_in_the_standing_now_of_eternity) ],
      prop(a, filius, ever_born_in_the_standing_now_of_eternity)).

%   Ad 1: no mode of procession in creatures perfectly represents the
%   divine generation; the procession of the word from an intellect
%   that is always in act represents it best, and is not posterior.
solutio(st(i, 42, 2), 1, distinguo(duodecim_modi_arii, sensus(de_modis_processionis_inventis_in_creaturis), sensus(de_processione_verbi_ab_intellectu_semper_in_actu))).
%   Ad 2: eternity excludes a principle of duration, not of origin.
solutio(st(i, 42, 2), 2, distinguo(nullum_aeternum_principium, sensus(de_principio_durationis), sensus(de_principio_originis))).
%   Ad 3: corruption, and so generation that is change, begins and
%   ends being; the divine generation is not change.
solutio(st(i, 42, 2), 3, distinguo(quod_generatur_incipit, sensus(de_generatione_quae_est_transmutatio), sensus(de_generatione_divina_quae_non_est_transmutatio))).
solutio(st(i, 42, 2), 4, nego(aut_semper_generatur_aut_instans)).

st_cite(duodecim_modi_arii, 'Arius enim duodecim modos generationis assignat; ... patet ergo quod in omni modo quo aliquid est ex altero, aut deest aequalitas naturae, aut aequalitas durationis', 'Arius gives twelve modes of generation; ... thus it is clear that in every mode whereby one thing comes from another, inequality of nature or of time is found').
st_cite(filius_est_a_patre, 'si igitur filius est a patre, oportet dicere vel eum esse minorem patre, aut posteriorem, aut utrumque', 'therefore if the Son is from the Father, He must be less than the Father, or later than the Father, or both').
st_cite(ex_altero_principium, 'omne quod est ex altero, habet principium', 'everything that comes from another has a principle').
st_cite(nullum_aeternum_principium, 'sed nullum aeternum habet principium', 'but nothing eternal has a principle').
st_cite(filius_genitus, 'sed filius est genitus a patre', 'but the Son is begotten by the Father').
st_cite(quod_generatur_incipit, 'omne quod corrumpitur, desinit esse; ergo omne quod generatur, incipit esse', 'everything which is corrupted ceases to be; hence everything generated begins to be').
st_cite(aut_semper_generatur_aut_instans, 'si filius genitus est a patre, aut semper generatur, aut est dare aliquod instans suae generationis; ... est ergo dare aliquod instans generationis filii; ante illud ergo instans filius non erat', 'if the Son be begotten by the Father, either He is always being begotten, or there is some moment in which He is begotten; ... therefore there is some moment wherein He was begotten, and before that moment the Son did not exist').
st_cite(si_filius_genitus, '(implicitum:) filius genitus est a patre', '(implicit:) the Son is begotten by the Father').
st_cite(totae_tres_coaeternae, 'Athanasius dicit, quod totae tres personae coaeternae sibi sunt', 'Athanasius declares that all the three persons are coeternal with each other').
st_cite(natura_perfecta_actio_non_successiva, 'manifestum est autem secundum praemissa, quod pater non generat filium voluntate, sed natura; et iterum, quod natura patris ab aeterno perfecta fuit; et iterum, quod actio qua pater producit filium, non est successiva', 'it is clear from what was said above, that the Father does not beget the Son by will, but by nature; and also that the Father\'s nature was perfect from eternity; and again that the action whereby the Father produces the Son is not successive').
st_cite(filius_fuit_quandocumque_pater, 'relinquitur ergo quod filius fuit, quandocumque fuit pater; et sic filius est coaeternus patri', 'therefore we conclude that the Son existed whensoever the Father existed; and thus the Son is coeternal with the Father').
st_cite(semper_natus, 'generatio vero filii non est in nunc temporis, aut in tempore, sed in aeternitate; ... melius est quod dicatur semper natus, ut ly semper designet permanentiam aeternitatis, et ly natus perfectionem geniti; sic ergo filius nec imperfectus est, neque erat quando non erat', 'but the generation of the Son is not in the now of time, nor in time, but in eternity; ... it is better to say ever born, so that ever may denote the permanence of eternity, and born the perfection of the only Begotten; thus, therefore, neither is the Son imperfect, nor was there a time when He was not').

%   ================================================================
%   a.3  Utrum in divinis personis sit ordo naturae.

conclusio(st(i, 42, 3), prop(a, ordo_naturae, found_in_the_divine_persons)).

ratio(st(i, 42, 3), obj(1),
      [ essentia_persona_vel_notio - prop(a, found_in_the_divine_persons, either_essence_or_person_or_notion),
        ordo_nec_essentia_nec_notio - prop(e, ordo_naturae, either_essence_or_person_or_notion) ],
      prop(e, ordo_naturae, found_in_the_divine_persons)).
ratio(st(i, 42, 3), obj(2),
      [ unum_prius_altero - prop(a, ordo_naturae, implying_that_one_person_is_prior_to_another),
        nihil_prius_et_posterius - prop(e, implying_that_one_person_is_prior_to_another, found_in_the_divine_persons) ],
      prop(e, ordo_naturae, found_in_the_divine_persons)).
ratio(st(i, 42, 3), obj(3),
      [ quod_ordinatur_distinguitur - prop(a, ordo_naturae, an_ordering_of_the_nature_itself),
        natura_non_distinguitur - prop(e, an_ordering_of_the_nature_itself, found_in_the_divine_persons) ],
      prop(e, ordo_naturae, found_in_the_divine_persons)).
ratio(st(i, 42, 3), obj(4),
      [ natura_est_essentia - if(prop(e, ordo_essentiae, found_in_the_divine_persons), prop(e, ordo_naturae, found_in_the_divine_persons)),
        non_ordo_essentiae - prop(e, ordo_essentiae, found_in_the_divine_persons) ],
      prop(e, ordo_naturae, found_in_the_divine_persons)).
ratio(st(i, 42, 3), sed_contra,
      [ pluralitas_sine_ordine_confusio - prop(a, ordo_naturae, that_without_which_plurality_is_confusion),
        non_confusio_in_personis - prop(a, that_without_which_plurality_is_confusion, found_in_the_divine_persons) ],
      prop(a, ordo_naturae, found_in_the_divine_persons)).
%   Order is always said in relation to a principle; in God there is
%   principle by origin without priority, so an order of origin without
%   priority, which Augustine calls the order of nature, "not whereby
%   one is prior to another, but whereby one is from another".
ratio(st(i, 42, 3), respondeo,
      [ ordo_secundum_originem - prop(a, ordo_naturae, an_order_according_to_origin_without_priority),
        principium_secundum_originem - prop(a, an_order_according_to_origin_without_priority, found_in_the_divine_persons) ],
      prop(a, ordo_naturae, found_in_the_divine_persons)).
%   Ad 1: the order of nature signifies the notion of origin in
%   general, not in particular.
ratio(st(i, 42, 3), ad(1),
      [ notio_originis_in_communi - prop(a, ordo_naturae, signifying_the_notion_of_origin_in_general),
        notio_est_notio - prop(a, signifying_the_notion_of_origin_in_general, either_essence_or_person_or_notion) ],
      prop(a, ordo_naturae, either_essence_or_person_or_notion)).
%   Ad 3: it is called the order of nature not because the nature
%   itself is ordered, but because order in the persons is by natural
%   origin.
ratio(st(i, 42, 3), ad(3),
      [ non_quod_natura_ordinetur - prop(e, ordo_naturae, an_ordering_of_the_nature_itself) ],
      prop(e, ordo_naturae, an_ordering_of_the_nature_itself)).
%   Ad 4: nature in a way imports the ratio of principle, essence does
%   not; so the order of origin is better called the order of nature.
ratio(st(i, 42, 3), ad(4),
      [ natura_rationem_principii - prop(a, nomen_naturae, importing_somehow_the_ratio_of_principle) ],
      prop(a, nomen_naturae, importing_somehow_the_ratio_of_principle)).

solutio(st(i, 42, 3), 1, nego(ordo_nec_essentia_nec_notio)).
%   Ad 2: in creatures the principle is prior by nature and
%   understanding; in God the relations are subsisting persons in one
%   nature, and neither by nature nor by relation is one prior.
solutio(st(i, 42, 3), 2, distinguo(unum_prius_altero, sensus(de_ordine_naturae_in_rebus_creatis), sensus(de_ordine_naturae_in_divinis_qui_est_absque_prioritate))).
solutio(st(i, 42, 3), 3, nego(quod_ordinatur_distinguitur)).
solutio(st(i, 42, 3), 4, nego(natura_est_essentia)).

st_cite(essentia_persona_vel_notio, 'quidquid enim in divinis est, vel est essentia vel persona vel notio', 'whatever exists in God is the essence, or a person, or a notion').
st_cite(ordo_nec_essentia_nec_notio, 'sed ordo naturae non significat essentiam, neque est aliqua personarum aut notionum', 'but the order of nature does not signify the essence, nor any of the persons, or notions').
st_cite(unum_prius_altero, 'in quibuscumque est ordo naturae, unum est prius altero, saltem secundum naturam et intellectum', 'wherever order of nature exists, there one comes before another, at least, according to nature and intellect').
st_cite(nihil_prius_et_posterius, 'sed in divinis personis nihil est prius et posterius, ut Athanasius dicit', 'but in the divine persons there exists neither priority nor posteriority, as declared by Athanasius').
st_cite(quod_ordinatur_distinguitur, 'quidquid ordinatur, distinguitur', 'wherever order exists, distinction also exists').
st_cite(natura_non_distinguitur, 'sed natura in divinis non distinguitur', 'but there is no distinction in the divine nature').
st_cite(natura_est_essentia, 'natura divina est eius essentia; ... ergo neque ordo naturae', 'the divine nature is the divine essence; ... therefore neither is there an order of nature').
st_cite(non_ordo_essentiae, 'sed non dicitur in divinis ordo essentiae', 'but there is no order of essence in God').
st_cite(pluralitas_sine_ordine_confusio, 'ubicumque est pluralitas sine ordine, ibi est confusio', 'where plurality exists without order, confusion exists').
st_cite(non_confusio_in_personis, 'sed in divinis personis non est confusio, ut Athanasius dicit', 'but in the divine persons there is no confusion, as Athanasius says').
st_cite(ordo_secundum_originem, 'unde oportet ibi esse ordinem secundum originem, absque prioritate; et hic vocatur ordo naturae, secundum Augustinum, non quo alter sit prius altero, sed quo alter est ex altero', 'hence there must be order according to origin, without priority; and this is called the order of nature: for, as Augustine says (Contra Maxim. iv), not whereby one is prior to another, but whereby one is from another').
st_cite(principium_secundum_originem, 'ordo semper dicitur per comparationem ad aliquod principium; ... in divinis autem dicitur principium secundum originem, absque prioritate', 'order always refers to some principle; ... now in God the principle is according to origin, without priority').
st_cite(notio_originis_in_communi, 'ordo naturae significat notionem originis in communi, non autem in speciali', 'the order of nature signifies the notion of origin in general, not a special kind of origin').
st_cite(notio_est_notio, '(implicitum:) notio originis in communi est notio', '(implicit:) the notion of origin in general is a notion').
st_cite(non_quod_natura_ordinetur, 'ordo naturae dicitur, non quod ipsa natura ordinetur, sed quod ordo in divinis personis attenditur secundum naturalem originem', 'the order of nature means not the ordering of nature itself, but the existence of order in the divine persons as regards natural origin').
st_cite(natura_rationem_principii, 'natura quodammodo importat rationem principii, non autem essentia; et ideo ordo originis melius nominatur ordo naturae, quam ordo essentiae', 'nature in a certain way implies the idea of a principle, but essence does not; and so the order of origin is more correctly called the order of nature than the order of essence').

%   ================================================================
%   a.4  Utrum filius sit aequalis patri in magnitudine.

conclusio(st(i, 42, 4), prop(a, filius, equal_to_the_father_in_greatness)).

ratio(st(i, 42, 4), obj(1),
      [ pater_maior_me_est - prop(a, locutio_pater_maior_me_est, a_true_locution),
        ergo_non_aequalis_magnitudine - if(prop(a, locutio_pater_maior_me_est, a_true_locution), prop(e, filius, equal_to_the_father_in_greatness)) ],
      prop(e, filius, equal_to_the_father_in_greatness)).
ratio(st(i, 42, 4), obj(2),
      [ paternitas_dignitas_patris - prop(a, paternitas, pertaining_to_the_dignity_of_the_father),
        paternitas_non_convenit_filio - if(prop(a, paternitas, pertaining_to_the_dignity_of_the_father), prop(e, filius, equal_to_the_father_in_greatness)) ],
      prop(e, filius, equal_to_the_father_in_greatness)).
ratio(st(i, 42, 4), obj(3),
      [ plures_notiones_in_patre - prop(a, filius, having_fewer_notions_than_the_father),
        plures_partes_maius - prop(e, having_fewer_notions_than_the_father, equal_to_the_father_in_greatness) ],
      prop(e, filius, equal_to_the_father_in_greatness)).
ratio(st(i, 42, 4), sed_contra,
      [ non_rapinam_arbitratus - prop(a, filius, equal_to_the_father_in_greatness) ],
      prop(a, filius, equal_to_the_father_in_greatness)).
%   The greatness of God is the perfection of His nature; it belongs to
%   paternity and filiation that the Son by generation attains the
%   perfection of the Father's nature; the divine power suffers no
%   defect in begetting, nor does the Son reach perfection by change.
ratio(st(i, 42, 4), respondeo,
      [ pertingit_ad_perfectionem_naturae - prop(a, filius, attaining_by_generation_the_perfection_of_the_fathers_nature),
        magnitudo_perfectio_naturae - prop(a, attaining_by_generation_the_perfection_of_the_fathers_nature, equal_to_the_father_in_greatness) ],
      prop(a, filius, equal_to_the_father_in_greatness)).
%   Ad 1: the words are said of Christ according to His human nature,
%   in which He is less than the Father; according to the divine
%   nature He is equal.
ratio(st(i, 42, 4), ad(1),
      [ aequalis_secundum_divinitatem - prop(a, filius, equal_according_to_the_godhead_less_according_to_the_manhood) ],
      prop(a, filius, equal_according_to_the_godhead_less_according_to_the_manhood)).
%   Ad 2: paternity is the dignity of the Father as the essence is; the
%   same dignity which in the Father is paternity, in the Son is
%   filiation; whatever dignity the Father has, the Son has.
ratio(st(i, 42, 4), ad(2),
      [ eadem_dignitas - prop(a, filius, having_whatever_dignity_the_father_has) ],
      prop(a, filius, having_whatever_dignity_the_father_has)).

solutio(st(i, 42, 4), 1, distinguo(ergo_non_aequalis_magnitudine, sensus(de_christo_secundum_humanam_naturam), sensus(de_filio_secundum_naturam_divinam))).
solutio(st(i, 42, 4), 2, nego(paternitas_non_convenit_filio)).
%   Ad 3: relation in God is not a universal whole, for all the
%   relations are one in essence and being, and the whole perfection
%   of the divine nature is in each person.
solutio(st(i, 42, 4), 3, distinguo(plures_partes_maius, sensus(ubi_est_totum_et_pars_quae_secundum_esse_distinguuntur), sensus(ubi_omnes_relationes_sunt_unum_secundum_essentiam_et_esse))).

st_cite(pater_maior_me_est, 'dicit enim ipse, Ioan. XIV, pater maior me est; et apostolus, I Cor. XV, ipse filius subiectus erit illi qui sibi subiecit omnia', 'He said: The Father is greater than I (Jn. 14:28); and the Apostle says: The Son Himself shall be subject to Him that put all things under Him (1 Cor. 15:28)').
st_cite(ergo_non_aequalis_magnitudine, '(implicitum:) si pater maior est filio, filius non est aequalis patri in magnitudine', '(implicit:) if the Father is greater than the Son, the Son is not equal to the Father in greatness').
st_cite(paternitas_dignitas_patris, 'paternitas pertinet ad dignitatem patris', 'paternity is part of the Father\'s dignity').
st_cite(paternitas_non_convenit_filio, 'sed paternitas non convenit filio', 'but paternity does not belong to the Son').
st_cite(plures_notiones_in_patre, 'cum igitur in patre sint tres notiones, in filio autem tantum duae', 'since there are three notions in the Father, and only two in the Son').
st_cite(plures_partes_maius, 'ubicumque est totum et pars, plures partes sunt aliquid maius quam una tantum vel pauciores; ... sed in divinis videtur esse totum universale et pars, nam sub relatione vel notione plures notiones continentur; ... videtur quod filius non sit aequalis patri', 'wherever there exist a whole and a part, many parts are more than one only, or than fewer parts; ... but in God it seems that a universal whole exists, and parts are contained under it; for under relation or notion, several notions are included; ... it seems that the Son is not equal to the Father').
st_cite(non_rapinam_arbitratus, 'dicitur Philip. II, non rapinam arbitratus est esse se aequalem Deo', 'it is said (Phil. 2:6): He thought it not robbery to be equal with God').
st_cite(pertingit_ad_perfectionem_naturae, 'hoc autem est de ratione paternitatis et filiationis, quod filius per generationem pertingat ad habendam perfectionem naturae quae est in patre, sicut et pater; ... nec potest dici quod virtus Dei patris fuerit defectiva in generando; neque quod Dei filius successive et per transmutationem ad perfectionem pervenerit', 'it belongs to the very nature of paternity and filiation that the Son by generation should attain to the possession of the perfection of the nature which is in the Father, in the same way as it is in the Father Himself; ... nor can it be said that the power of God the Father was deficient in generating; nor that the Son of God arrived at perfection by succession and change').
st_cite(magnitudo_perfectio_naturae, 'magnitudo enim Dei non est aliud quam perfectio naturae ipsius; ... unde necesse est dicere quod ab aeterno fuerit patri aequalis in magnitudine', 'for the greatness of God is nothing but the perfection of His nature; ... therefore we must say that He was eternally equal to the Father in greatness').
st_cite(aequalis_secundum_divinitatem, 'verba illa intelliguntur dicta de Christo secundum humanam naturam, in qua minor est patre, et ei subiectus; sed secundum naturam divinam, aequalis est patri', 'these words are to be understood of Christ\'s human nature, wherein He is less than the Father, and subject to Him; but in His divine nature He is equal to the Father').
st_cite(eadem_dignitas, 'sicut igitur eadem essentia quae in patre est paternitas, in filio est filiatio; ita eadem dignitas quae in patre est paternitas, in filio est filiatio; vere ergo dicitur quod quidquid dignitatis habet pater, habet filius', 'as the same essence, which in the Father is paternity, in the Son is filiation, so the same dignity which, in the Father is paternity, in the Son is filiation; it is thus true to say that the Son possesses whatever dignity the Father has').

%   ================================================================
%   a.5  Utrum filius sit in patre, et e converso.

conclusio(st(i, 42, 5), prop(a, filius, in_the_father)).
conclusio(st(i, 42, 5), prop(a, persona_patris, in_the_son)).

ratio(st(i, 42, 5), obj(1),
      [ octo_modi_essendi_in - prop(a, in_the_father, in_another_by_one_of_the_eight_modes_of_the_philosopher),
        secundum_nullum_horum - prop(e, filius, in_another_by_one_of_the_eight_modes_of_the_philosopher) ],
      prop(e, filius, in_the_father)).
ratio(st(i, 42, 5), obj(2),
      [ egressus_ab_initio - prop(a, filius, gone_forth_from_the_father),
        nihil_quod_exivit_est_in_eo - prop(e, gone_forth_from_the_father, in_the_father) ],
      prop(e, filius, in_the_father)).
ratio(st(i, 42, 5), obj(3),
      [ opponuntur_relative - prop(a, filius, relatively_opposed_to_the_father),
        unum_oppositorum_non_in_altero - prop(e, relatively_opposed_to_the_father, in_the_father) ],
      prop(e, filius, in_the_father)).
ratio(st(i, 42, 5), sed_contra,
      [ ego_in_patre - prop(a, filius, in_the_father) ],
      prop(a, filius, in_the_father)).
%   By essence, relation and origin the Son is in the Father: the
%   Father communicates His essence to the Son without change; the Son
%   is His essence, and so is in the Father, in whom His essence is.
ratio(st(i, 42, 5), respondeo,
      [ filius_est_sua_essentia - prop(a, filius, his_own_essence_which_is_in_the_father),
        in_quo_est_eius_essentia - prop(a, his_own_essence_which_is_in_the_father, in_the_father) ],
      prop(a, filius, in_the_father)).
%   And conversely: the Father is His essence and communicates it to
%   the Son; since the Father's essence is in the Son, the Father is in
%   the Son.
ratio(st(i, 42, 5), respondeo(2),
      [ pater_est_sua_essentia - prop(a, persona_patris, his_own_essence_communicated_to_the_son),
        essentia_patris_in_filio - prop(a, his_own_essence_communicated_to_the_son, in_the_son) ],
      prop(a, persona_patris, in_the_son)).

%   Ad 1: what is in creatures does not sufficiently represent what is
%   in God; the nearest mode is being in the originating principle,
%   save that in creatures it lacks unity of essence.
solutio(st(i, 42, 5), 1, distinguo(octo_modi_essendi_in, sensus(de_his_quae_sunt_in_creaturis), sensus(de_his_quae_dei_sunt_quae_creaturae_non_sufficienter_repraesentant))).
%   Ad 2: the Son goes forth by way of interior procession, as the word
%   from the heart, and remains in it; by distinction of relations, not
%   by any essential distance.
solutio(st(i, 42, 5), 2, distinguo(nihil_quod_exivit_est_in_eo, sensus(de_exitu_secundum_essentialem_distantiam), sensus(de_exitu_secundum_processionem_interiorem))).
%   Ad 3: Father and Son are opposed by the relations, not by essence;
%   and of relative opposites one is in the other.
solutio(st(i, 42, 5), 3, distinguo(unum_oppositorum_non_in_altero, sensus(de_oppositis_secundum_essentiam), sensus(de_oppositis_relative))).

st_cite(octo_modi_essendi_in, 'philosophus enim, in IV Physic., ponit octo modos essendi aliquid in aliquo', 'the Philosopher (Phys. iv, text. 23) gives eight modes of one thing existing in another').
st_cite(secundum_nullum_horum, 'et secundum nullum horum filius est in patre, aut e converso, ut patet discurrenti per singulos modos', 'according to none of these is the Son in the Father, or conversely; as is patent to anyone who examines each mode').
st_cite(egressus_ab_initio, 'sed filius ab aeterno exivit a patre, secundum illud Micheae V, egressus eius ab initio, a diebus aeternitatis', 'but the Son has eternally come out from the Father, according to Micah 5:2: His going forth is from the beginning, from the days of eternity').
st_cite(nihil_quod_exivit_est_in_eo, 'nihil quod exivit ab aliquo, est in eo', 'nothing that has come out from another is within').
st_cite(opponuntur_relative, 'sed filius et pater opponuntur relative', 'but the Son and the Father are relatively opposed').
st_cite(unum_oppositorum_non_in_altero, 'unum oppositorum non est in altero', 'one of two opposites cannot be in the other').
st_cite(ego_in_patre, 'dicitur Ioan. XIV, ego in patre, et pater in me est', 'it is said (Jn. 14:10): I am in the Father, and the Father is in Me').
st_cite(filius_est_sua_essentia, 'et similiter, cum filius sit sua essentia', 'so likewise, since the Son is His own essence').
st_cite(pater_est_sua_essentia, 'secundum essentiam enim pater est in filio, quia pater est sua essentia, et communicat suam essentiam filio, non per aliquam suam transmutationem', 'for the Father is in the Son by His essence, forasmuch as the Father is His own essence and communicates His essence to the Son not by any change on His part').
st_cite(essentia_patris_in_filio, 'unde sequitur quod, cum essentia patris sit in filio, quod in filio sit pater', 'hence it follows that as the Father\'s essence is in the Son, the Father is in the Son').
st_cite(in_quo_est_eius_essentia, 'sequitur quod sit in patre, in quo est eius essentia', 'it follows that He is in the Father in whom is His essence').

%   ================================================================
%   a.6  Utrum filius sit aequalis patri in potentia.

conclusio(st(i, 42, 6), prop(a, filius, equal_to_the_father_in_power)).

ratio(st(i, 42, 6), obj(1),
      [ non_potest_filius_a_se - prop(a, locutio_non_potest_filius_a_se_facere_quidquam, a_true_locution),
        pater_a_se_potest - if(prop(a, locutio_non_potest_filius_a_se_facere_quidquam, a_true_locution), prop(e, filius, equal_to_the_father_in_power)) ],
      prop(e, filius, equal_to_the_father_in_power)).
ratio(st(i, 42, 6), obj(2),
      [ filius_audit - prop(a, filius, hearing_and_obeying_the_father),
        maior_potentia_praecipientis - prop(e, hearing_and_obeying_the_father, equal_to_the_father_in_power) ],
      prop(e, filius, equal_to_the_father_in_power)).
ratio(st(i, 42, 6), obj(3),
      [ filius_non_potest_generare - prop(e, filius, able_to_beget_a_son_equal_to_himself),
        ad_omnipotentiam_patris - prop(a, equal_to_the_father_in_power, able_to_beget_a_son_equal_to_himself) ],
      prop(e, filius, equal_to_the_father_in_power)).
ratio(st(i, 42, 6), sed_contra,
      [ quaecumque_pater_facit - prop(a, filius, doing_likewise_whatever_the_father_does),
        similiter_facit_implicitum - prop(a, doing_likewise_whatever_the_father_does, equal_to_the_father_in_power) ],
      prop(a, filius, equal_to_the_father_in_power)).
%   The power of acting follows the perfection of nature; the Son is
%   equal to the Father in greatness, that is, in perfection of nature
%   (a.4); so He is equal in power.
ratio(st(i, 42, 6), respondeo,
      [ supra(st(i, 42, 4)) - prop(a, filius, equal_to_the_father_in_greatness),
        potentia_consequitur_perfectionem - prop(a, equal_to_the_father_in_greatness, equal_to_the_father_in_power) ],
      prop(a, filius, equal_to_the_father_in_power)).
%   Ad 1: "the Son cannot do anything of Himself" takes from the Son no
%   power the Father has, but shows that He has His power from the
%   Father, from whom He has His nature.
ratio(st(i, 42, 6), ad(1),
      [ potestatem_a_patre - prop(a, filius, having_his_power_from_the_father_from_whom_he_has_his_nature) ],
      prop(a, filius, having_his_power_from_the_father_from_whom_he_has_his_nature)).

solutio(st(i, 42, 6), 1, nego(pater_a_se_potest)).
%   Ad 2: the Father's showing and the Son's hearing mean only that the
%   Father communicates knowledge to the Son, as He does the essence;
%   or it is said of Christ in His human nature.
solutio(st(i, 42, 6), 2, distinguo(filius_audit, sensus(inquantum_pater_communicat_filio_scientiam_sicut_et_essentiam), sensus(quasi_filius_minoris_potentiae_obediat))).
%   Ad 3: the same power by which the Father begets is that by which the
%   Son is begotten; the Son has the same omnipotence with another
%   relation, as receiving.
solutio(st(i, 42, 6), 3, distinguo(ad_omnipotentiam_patris, sensus(si_eadem_potentia_haberetur_cum_eadem_relatione_dantis), sensus(cum_eadem_potentia_habeatur_cum_alia_relatione_accipientis))).

st_cite(non_potest_filius_a_se, 'dicitur enim Ioan. V, non potest filius a se facere quidquam, nisi quod viderit patrem facientem', 'it is said (Jn. 5:19): The Son cannot do anything of Himself but what He seeth the Father doing').
st_cite(pater_a_se_potest, 'pater autem a se potest facere', 'but the Father can act of Himself').
st_cite(filius_audit, 'sed pater mandat filio, ... pater etiam docet filium, ... similiter et filius audit, secundum illud Ioan. V, sicut audio, iudico', 'but the Father commands the Son, ... the Father also teaches the Son, ... also, the Son hears: As I hear, so I judge (Jn. 5:30)').
st_cite(maior_potentia_praecipientis, 'maior est potentia eius qui praecipit et docet, quam eius qui obedit et audit', 'greater is the power of him who commands and teaches than of him who obeys and hears').
st_cite(filius_non_potest_generare, 'sed filius non potest generare filium, ut supra ostensum est', 'but the Son cannot beget a Son, as was shown above').
st_cite(ad_omnipotentiam_patris, 'ad omnipotentiam patris pertinet quod possit filium generare sibi aequalem', 'it belongs to the Father\'s omnipotence to be able to beget a Son equal to Himself').
st_cite(quaecumque_pater_facit, 'dicitur Ioan. V, quaecumque pater facit, haec et filius similiter facit', 'it is said (Jn. 5:19): Whatsoever things the Father doth, these the Son also doth in like manner').
st_cite(similiter_facit_implicitum, '(implicitum:) qui quaecumque pater facit similiter facit, est patri aequalis in potestate', '(implicit:) He who does in like manner whatever the Father does is equal to the Father in power').
st_cite(potentia_consequitur_perfectionem, 'potentia enim agendi consequitur perfectionem naturae; ... unde relinquitur quod filius sit aequalis patri in potestate', 'for the power of action is a consequence of perfection in nature; ... hence it follows that the Son is equal to the Father in power').
st_cite(potestatem_a_patre, 'non subtrahitur filio aliqua potestas quam habeat pater; ... sed ostenditur quod filius habet potestatem a patre, a quo habet naturam', 'no power is withdrawn from the Son, possessed by the Father; ... but it is shown that the Son has power from the Father, of Whom He has His nature').
