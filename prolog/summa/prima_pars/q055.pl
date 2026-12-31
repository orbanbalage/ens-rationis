/*  summa/prima_pars/q055.pl -- I q.55, De medio cognitionis
    angelicae: the arguments of the three articles.

    An angel does not know all things by its essence: the form by which
    an intellect understands must contain all to which the power
    extends, and the angel's essence is determined to genus and species
    (a.1).  The species by which angels understand are not received
    from things but connatural, their intellective power being complete
    by nature (a.2).  The higher angels understand by more universal
    species, being nearer to God, who knows all by one (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angeli cognoscant omnia per suam substantiam.

conclusio(st(i, 55, 1), prop(e, angel, knowing_all_things_by_its_essence)).

ratio(st(i, 55, 1), obj(1),
      [ secundum_propriam_naturam_mentis - prop(a, angel, knowing_things_according_to_the_proper_nature_of_its_mind),
        natura_angeli_eius_essentia - prop(a, knowing_things_according_to_the_proper_nature_of_its_mind, knowing_all_things_by_its_essence) ],
      prop(a, angel, knowing_all_things_by_its_essence)).
ratio(st(i, 55, 1), obj(2),
      [ in_his_sine_materia_idem_intellectus_et_intellectum - prop(a, angel, such_that_its_intellect_is_the_thing_understood),
        id_quo_intelligitur_substantia_intelligentis - prop(a, such_that_its_intellect_is_the_thing_understood, knowing_all_things_by_its_essence) ],
      prop(a, angel, knowing_all_things_by_its_essence)).
ratio(st(i, 55, 1), obj(3),
      [ omnia_sunt_in_angelo_per_modum_intelligibilem - prop(a, angel, containing_all_things_intelligibly_in_its_substance),
        ergo_omnia_in_substantia_cognoscit - prop(a, containing_all_things_intelligibly_in_its_substance, knowing_all_things_by_its_essence) ],
      prop(a, angel, knowing_all_things_by_its_essence)).
ratio(st(i, 55, 1), sed_contra,
      [ angeli_illuminantur_rationibus_rerum - prop(a, angel, enlightened_by_the_types_of_things),
        per_rationes_non_per_substantiam - prop(e, enlightened_by_the_types_of_things, knowing_all_things_by_its_essence) ],
      prop(e, angel, knowing_all_things_by_its_essence)).
%   That by which the intellect understands is its form; the form must
%   contain all to which the power extends; the angel's intellective
%   power extends to all, its essence is determined to genus and
%   species; God alone knows all by His essence.
ratio(st(i, 55, 1), respondeo,
      [ essentia_angeli_determinata - prop(a, angel, whose_essence_is_determined_to_genus_and_species),
        oportet_omnia_contineri_sub_forma - prop(e, whose_essence_is_determined_to_genus_and_species, knowing_all_things_by_its_essence) ],
      prop(e, angel, knowing_all_things_by_its_essence)).

%   Ad 1: "according to its nature" determines not the medium of
%   knowledge, the likeness of the thing known, but the knowing power.
solutio(st(i, 55, 1), 1, distinguo(secundum_propriam_naturam_mentis, sensus(ut_ly_secundum_determinat_virtutem_cognoscitivam), sensus(ut_ly_secundum_determinat_medium_cognitionis))).
%   Ad 2: the intellect in act is the thing understood in act, not
%   because its substance is the likeness by which it understands, but
%   because that likeness is its form.
solutio(st(i, 55, 1), 2, distinguo(in_his_sine_materia_idem_intellectus_et_intellectum, sensus(quia_similitudo_per_quam_intelligit_est_forma_eius), sensus(quasi_substantia_intellectus_sit_ipsa_similitudo))).
%   Ad 3: what is below and above the angel is in its substance not
%   perfectly nor according to its proper notion, but according to a
%   common notion; in God's essence all things are perfectly.
solutio(st(i, 55, 1), 3, distinguo(omnia_sunt_in_angelo_per_modum_intelligibilem, sensus(secundum_quandam_rationem_communem), sensus(perfecte_et_secundum_propriam_rationem))).

st_cite(secundum_propriam_naturam_mentis, 'dicit enim Dionysius, VII cap. de Div. Nom., quod Angeli sciunt ea quae sunt in terra, secundum propriam naturam mentis', 'for Dionysius says (Div. Nom. vii) that the angels know things on the earth, according to the proper nature of the mind').
st_cite(natura_angeli_eius_essentia, 'sed natura Angeli est eius essentia; ergo Angelus per suam essentiam res cognoscit', 'but the angel\'s nature is his essence; therefore the angel knows things by his essence').
st_cite(in_his_sine_materia_idem_intellectus_et_intellectum, 'secundum philosophum, in XII Metaphys., et in III de anima, in his quae sunt sine materia, idem est intellectus et quod intelligitur', 'according to the Philosopher (Metaph. xii; De Anima iii), in things which are without matter, the intellect is the same as the object understood').
st_cite(id_quo_intelligitur_substantia_intelligentis, 'id autem quod intelligitur est idem intelligenti ratione eius quo intelligitur; ergo in his quae sunt sine materia, sicut sunt Angeli, id quo intelligitur est ipsa substantia intelligentis', 'but the object understood is the same as the one who understands, as regards that whereby it is understood; therefore in things without matter, such as the angels, the medium whereby the object is understood is the very substance of the one understanding').
st_cite(omnia_sunt_in_angelo_per_modum_intelligibilem, 'omne quod est in altero, est in eo per modum eius in quo est; sed Angelus habet naturam intellectualem; ergo quidquid est in ipso, est in eo per modum intelligibilem; sed omnia sunt in eo, quia inferiora in entibus sunt in superioribus essentialiter', 'everything which is contained in another is there according to the mode of the container; but an angel has an intellectual nature; therefore whatever is in him is there in an intelligible mode; but all things are in him: because the lower orders of beings are essentially in the higher').
st_cite(ergo_omnia_in_substantia_cognoscit, '(implicitum:) quod omnia in se continet per modum intelligibilem, ea in sua substantia cognoscit; ergo Angelus omnia in sua substantia cognoscit', '(implicit:) what contains all things in itself in an intelligible mode knows them in its substance; therefore the angel knows all things in his own substance').
st_cite(angeli_illuminantur_rationibus_rerum, 'Dionysius dicit, in eodem capite, quod Angeli illuminantur rationibus rerum', 'Dionysius says in the same chapter that the angels are enlightened by the forms of things').
st_cite(per_rationes_non_per_substantiam, 'ergo cognoscunt per rationes rerum, et non per propriam substantiam', 'therefore they know by the forms of things, and not by their own substance').
st_cite(essentia_angeli_determinata, 'potentia autem intellectiva Angeli se extendit ad intelligendum omnia, quia obiectum intellectus est ens vel verum commune; ipsa autem essentia Angeli non comprehendit in se omnia, cum sit essentia determinata ad genus et ad speciem', 'now the angel\'s intellective power extends to understanding all things: because the object of the intellect is universal being or universal truth; the angel\'s essence, however, does not comprise all things in itself, since it is an essence restricted to genus and species').
st_cite(oportet_omnia_contineri_sub_forma, 'illud quo intellectus intelligit, comparatur ad intellectum intelligentem ut forma eius; ... oportet autem, ad hoc quod potentia perfecte compleatur per formam, quod omnia contineantur sub forma, ad quae potentia se extendit; ... Angelus autem per suam essentiam non potest omnia cognoscere', 'the medium through which the intellect understands, is compared to the intellect understanding as its form; ... now in order that a faculty may be perfectly completed by the form, it is necessary for all things to which the faculty extends to be contained under the form; ... the angel cannot know all things by his essence').

%   ================================================================
%   a.2  Utrum Angeli intelligant per species a rebus acceptas.

conclusio(st(i, 55, 2), prop(e, angel, understanding_by_species_received_from_things)).

ratio(st(i, 55, 2), obj(1),
      [ scientia_angeli_non_causa_rerum - prop(a, angel, not_knowing_by_a_knowledge_that_causes_things),
        omnis_scientia_causa_vel_causata - prop(a, not_knowing_by_a_knowledge_that_causes_things, understanding_by_species_received_from_things) ],
      prop(a, angel, understanding_by_species_received_from_things)).
ratio(st(i, 55, 2), obj(2),
      [ lumen_angelicum_fortius - if(prop(a, intellectus_agens, abstracting_intelligible_species_from_phantasms), prop(a, angel, understanding_by_species_received_from_things)),
        lumen_intellectus_agentis_abstrahit - prop(a, intellectus_agens, abstracting_intelligible_species_from_phantasms) ],
      prop(a, angel, understanding_by_species_received_from_things)).
ratio(st(i, 55, 2), obj(3),
      [ frustra_secundum_locum_moveretur - if(prop(e, angel, understanding_by_species_received_from_things), prop(a, angel, moving_locally_in_vain)),
        angelus_non_frustra_movetur - prop(e, angel, moving_locally_in_vain) ],
      prop(i, angel, understanding_by_species_received_from_things)).
ratio(st(i, 55, 2), sed_contra,
      [ non_congregant_a_sensibilibus - prop(e, angel, gathering_knowledge_from_divisible_or_sensible_things),
        per_species_acceptas_congregaret - prop(a, understanding_by_species_received_from_things, gathering_knowledge_from_divisible_or_sensible_things) ],
      prop(e, angel, understanding_by_species_received_from_things)).
%   As the highest bodies have their potency wholly perfected by form,
%   so the angels have their intellective power naturally completed by
%   connatural intelligible species; human souls receive them
%   successively from things.
ratio(st(i, 55, 2), respondeo,
      [ animae_completur_successive - prop(a, understanding_by_species_received_from_things, having_an_intellective_power_not_naturally_complete),
        in_angelis_naturaliter_completa - prop(e, angel, having_an_intellective_power_not_naturally_complete) ],
      prop(e, angel, understanding_by_species_received_from_things)).
%   From their mode of being: souls have being akin to the body, as its
%   forms; the angels are wholly free from bodies, subsisting in
%   intelligible being, and receive species from God with their nature.
ratio(st(i, 55, 2), respondeo(2),
      [ angeli_a_corporibus_absoluti - prop(a, angel, wholly_free_from_bodies_and_subsisting_in_intelligible_being),
        per_intelligibilem_effluxum - prop(e, wholly_free_from_bodies_and_subsisting_in_intelligible_being, understanding_by_species_received_from_things) ],
      prop(e, angel, understanding_by_species_received_from_things)).
%   Ad 2: from form in matter to form in the intellect one passes only
%   through the form in the imagination; the angel has no imagination.
ratio(st(i, 55, 2), ad(2),
      [ cum_careat_imaginatione - prop(e, angel, having_an_imagination) ],
      prop(e, angel, having_an_imagination)).
%   Ad 3: the angel moves locally not to acquire knowledge, but to work
%   something in a place.
ratio(st(i, 55, 2), ad(3),
      [ movetur_ad_operandum_in_loco - prop(a, angel, moving_locally_to_work_something_in_a_place) ],
      prop(a, angel, moving_locally_to_work_something_in_a_place)).

%   Ad 1: the likenesses of creatures in the angel's mind are received
%   not from creatures but from God, their cause.
solutio(st(i, 55, 2), 1, distinguo(omnis_scientia_causa_vel_causata, sensus(si_similitudines_non_essent_a_deo_creaturarum_causa), sensus(cum_similitudines_sint_a_deo_creaturarum_causa))).
solutio(st(i, 55, 2), 2, nego(lumen_angelicum_fortius)).
solutio(st(i, 55, 2), 3, nego(frustra_secundum_locum_moveretur)).

st_cite(scientia_angeli_non_causa_rerum, 'sed scientia Angeli non est causa rerum existentium in natura, sed sola divina scientia', 'but an angel\'s knowledge is not the cause of existing things; for that belongs to the Divine knowledge alone').
st_cite(omnis_scientia_causa_vel_causata, 'omne enim quod intelligitur, per aliquam sui similitudinem in intelligente intelligitur; ... oportet igitur quod omnis scientia intelligentis vel sit causa rei intellectae, vel causata a re; ... ergo oportet quod species per quas intelligit intellectus angelicus, sint a rebus acceptae', 'for everything understood is apprehended through some likeness of it in him who understands it; ... it follows, then, that all knowledge of the person understanding is either the cause of the object understood, or else caused by it; ... therefore it is necessary for the species, by which the angelic mind understands, to be derived from things').
st_cite(lumen_angelicum_fortius, 'lumen angelicum est fortius quam lumen intellectus agentis in anima; ... ergo lumen intellectus angelici potest abstrahere species etiam ab ipsis rebus sensibilibus; et ita nihil prohibet dicere quod Angelus intelligat per species a rebus acceptas', 'the angelic light is stronger than the light of the active intellect of the soul; ... therefore the light of the angelic mind can also abstract species from sensible things; and so there is nothing to hinder us from saying that the angel understands through species drawn from things').
st_cite(lumen_intellectus_agentis_abstrahit, 'sed lumen intellectus agentis abstrahit species intelligibiles a phantasmatibus', 'but the light of the active intellect can abstract intelligible species from phantasms').
st_cite(frustra_secundum_locum_moveretur, 'species quae sunt in intellectu, indifferenter se habent ad praesens et distans, nisi quatenus a rebus sensibilibus accipiuntur; si ergo Angelus non intelligit per species a rebus acceptas, eius cognitio indifferenter se haberet ad propinqua et distantia, et ita frustra secundum locum moveretur', 'the species in the intellect are indifferent to what is present or distant, except in so far as they are taken from sensible objects; therefore, if the angel does not understand by species drawn from things, his knowledge would be indifferent as to things present and distant; and so he would be moved locally to no purpose').
st_cite(angelus_non_frustra_movetur, '(implicitum:) Angelus non frustra secundum locum movetur', '(implicit:) an angel is not moved locally to no purpose').
st_cite(non_congregant_a_sensibilibus, 'Dionysius dicit, VII cap. de Div. Nom., quod Angeli non congregant divinam cognitionem a rebus divisibilibus, aut a sensibilibus', 'Dionysius says (Div. Nom. vii) that the angels do not gather their Divine knowledge from things divisible or sensible').
st_cite(per_species_acceptas_congregaret, '(implicitum:) quod intelligit per species a rebus acceptas, cognitionem a rebus divisibilibus aut sensibilibus congregat', '(implicit:) what understands by species drawn from things gathers its knowledge from things divisible or sensible').
st_cite(animae_completur_successive, 'inferiores substantiae intellectivae, scilicet animae humanae, habent potentiam intellectivam non completam naturaliter; sed completur in eis successive, per hoc quod accipiunt species intelligibiles a rebus', 'the lower intellectual substances, that is to say, human souls, have a power of understanding not naturally complete, but which is successively completed in them by their drawing intelligible species from things').
st_cite(in_angelis_naturaliter_completa, 'potentia vero intellectiva in substantiis spiritualibus superioribus, idest in Angelis, naturaliter completa est per species intelligibiles, inquantum habent species intelligibiles connaturales ad omnia intelligenda quae naturaliter cognoscere possunt', 'but in the higher spiritual substances, that is, the angels, the power of understanding is naturally complete by intelligible species, in so far as they have such species connatural to them, so as to understand all things which they can know naturally').
st_cite(angeli_a_corporibus_absoluti, 'substantiae vero superiores, idest Angeli, sunt a corporibus totaliter absolutae, immaterialiter et in esse intelligibili subsistentes', 'but the higher substances, that is, the angels, are utterly free from bodies, and subsist immaterially and in their own intelligible nature').
st_cite(per_intelligibilem_effluxum, 'et ideo suam perfectionem intelligibilem consequuntur per intelligibilem effluxum, quo a Deo species rerum cognitarum acceperunt simul cum intellectuali natura', 'consequently they attain their intelligible perfection through an intelligible outpouring, whereby they received from God the species of things known, together with their intellectual nature').
st_cite(cum_careat_imaginatione, 'unde quantumcumque sit potens intellectus angelicus, non posset formas materiales reducere ad esse intelligibile, nisi prius reduceret eas ad esse formarum imaginatarum; quod est impossibile, cum careat imaginatione, ut dictum est', 'consequently, however powerful the angelic mind might be, it could not reduce material forms to an intelligible condition, unless it were first to reduce them to the nature of imagined forms; which is impossible, since the angel has no imagination, as was said above').
st_cite(movetur_ad_operandum_in_loco, 'cognitio Angeli indifferenter se habet ad distans et propinquum secundum locum; non tamen propter hoc motus eius localis est frustra, non enim movetur localiter ad cognitionem accipiendam, sed ad operandum aliquid in loco', 'an angel\'s knowledge is quite indifferent as to what is near or distant; nevertheless his local movement is not purposeless on that account: for he is not moved to a place for the purpose of acquiring knowledge, but for the purpose of operation').

%   ================================================================
%   a.3  Utrum superiores Angeli intelligant per species magis
%        universales quam inferiores.

conclusio(st(i, 55, 3), prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower)).

ratio(st(i, 55, 3), obj(1),
      [ universale_a_particularibus_abstrahitur - prop(a, understanding_by_more_universal_species_than_the_lower, understanding_by_species_abstracted_from_things),
        angeli_non_per_species_abstractas - prop(e, angeli_superiores, understanding_by_species_abstracted_from_things) ],
      prop(e, angeli_superiores, understanding_by_more_universal_species_than_the_lower)).
ratio(st(i, 55, 3), obj(2),
      [ scientia_magis_imperfecta - if(prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower), prop(a, angeli_superiores, having_a_more_imperfect_knowledge_than_the_lower)),
        scientia_imperfectior_inconveniens - prop(e, angeli_superiores, having_a_more_imperfect_knowledge_than_the_lower) ],
      prop(e, angeli_superiores, understanding_by_more_universal_species_than_the_lower)).
ratio(st(i, 55, 3), obj(3),
      [ idem_non_propria_ratio_multorum - if(prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower), prop(e, angeli_superiores, having_proper_knowledge_of_the_diverse_things_known)),
        propria_cognitio_angeli_superioris - prop(a, angeli_superiores, having_proper_knowledge_of_the_diverse_things_known) ],
      prop(e, angeli_superiores, understanding_by_more_universal_species_than_the_lower)).
ratio(st(i, 55, 3), sed_contra,
      [ superiores_participant_scientiam_magis_in_universali - prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower) ],
      prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower)).
%   Things are higher as nearer and more like to God, who knows all by
%   one; lower intellects know by many what God knows by one; so the
%   higher an angel, the fewer and more universal its species.
ratio(st(i, 55, 3), respondeo,
      [ superiora_deo_propinquiora - prop(a, angeli_superiores, nearer_and_more_like_to_god_than_the_lower),
        per_pauciores_species - prop(a, nearer_and_more_like_to_god_than_the_lower, understanding_by_more_universal_species_than_the_lower) ],
      prop(a, angeli_superiores, understanding_by_more_universal_species_than_the_lower)).
%   Ad 2: the intellect that can know singulars properly by one
%   universal medium is more perfect than one that cannot.
ratio(st(i, 55, 3), ad(2),
      [ perfectior_per_unum_universale_medium - prop(a, angeli_superiores, knowing_more_perfectly_by_a_more_universal_medium) ],
      prop(a, angeli_superiores, knowing_more_perfectly_by_a_more_universal_medium)).
%   Ad 3: by the universal notion in the angel's mind, through its
%   excellence, many things can be known with proper knowledge.
ratio(st(i, 55, 3), ad(3),
      [ propter_excellentiam_propria_cognitione - prop(a, angeli_superiores, knowing_many_things_properly_by_one_excellent_form) ],
      prop(a, angeli_superiores, knowing_many_things_properly_by_one_excellent_form)).

%   Ad 1: it is accidental to the universal to be abstracted, in so far
%   as the intellect knowing it receives knowledge from things.
solutio(st(i, 55, 3), 1, distinguo(universale_a_particularibus_abstrahitur, sensus(in_intellectu_a_rebus_cognitionem_accipiente), sensus(in_intellectu_a_rebus_cognitionem_non_accipiente))).
%   Ad 2: to know in the universal on the part of the thing known is
%   more imperfect; on the part of the medium, more perfect.
solutio(st(i, 55, 3), 2, distinguo(scientia_magis_imperfecta, sensus(ex_parte_rei_cognitae), sensus(ex_parte_medii_cognoscendi))).
%   Ad 3: the same cannot be the adequate proper notion of many; if it
%   is excellent, it can be taken as the proper notion of diverse
%   things.
solutio(st(i, 55, 3), 3, distinguo(idem_non_propria_ratio_multorum, sensus(de_ratione_propria_adaequata), sensus(de_ratione_excellenti))).

st_cite(universale_a_particularibus_abstrahitur, 'universale enim esse videtur quod a particularibus abstrahitur; ... ergo non potest dici quod species intellectus angelici sint magis vel minus universales', 'for the universal, seemingly, is what is abstracted from particulars; ... therefore it cannot be said that the species of the angelic intellect are more or less universal').
st_cite(angeli_non_per_species_abstractas, 'sed Angeli non intelligunt per species a rebus abstractas', 'but angels do not understand by forms abstracted from things').
st_cite(scientia_magis_imperfecta, 'quod cognoscitur in speciali, perfectius cognoscitur quam quod cognoscitur in universali; ... si ergo Angeli superiores cognoscunt per formas magis universales quam inferiores, sequitur quod Angeli superiores habeant scientiam magis imperfectam quam inferiores', 'what is known in detail is more perfectly known than what is known generically; ... if, therefore, the higher angels know by more universal forms than the lower, it follows that the higher have a more imperfect knowledge than the lower').
st_cite(scientia_imperfectior_inconveniens, 'quod est inconveniens', 'which is unbecoming').
st_cite(idem_non_propria_ratio_multorum, 'idem non potest esse propria ratio multorum; sed si Angelus superior cognoscat per unam formam universalem diversa, ... ergo non poterit habere propriam cognitionem de utroque', 'the same cannot be the proper type of several things; but if the higher angel knows various things by one universal form, ... therefore he will not be able to have a proper knowledge of each').
st_cite(propria_cognitio_angeli_superioris, '(implicitum:) Angelus superior habet propriam cognitionem de diversis quae cognoscit, nam contrarium videtur inconveniens', '(implicit:) the higher angel has a proper knowledge of the diverse things he knows, for the contrary seems unbecoming').
st_cite(superiores_participant_scientiam_magis_in_universali, 'dicit Dionysius, XII cap. Angel. Hier., quod superiores Angeli participant scientiam magis in universali quam inferiores; et in libro de causis dicitur quod Angeli superiores habent formas magis universales', 'Dionysius says (Coel. Hier. xii) that the higher angels have more universal knowledge than the lower; and in De Causis it is said that the higher angels have more universal forms').
st_cite(superiora_deo_propinquiora, 'ex hoc sunt in rebus aliqua superiora, quod sunt uni primo, quod est Deus, propinquiora et similiora; in Deo autem tota plenitudo intellectualis cognitionis continetur in uno, scilicet in essentia divina', 'for this reason are some things of a more exalted nature, because they are nearer to and more like unto the first, which is God; now in God the whole plenitude of intellectual knowledge is contained in one thing, that is to say, in the Divine essence').
st_cite(per_pauciores_species, 'unde oportet quod ea quae Deus cognoscit per unum, inferiores intellectus cognoscant per multa; ... sic igitur quanto Angelus fuerit superior, tanto per pauciores species universitatem intelligibilium apprehendere poterit; et ideo oportet quod eius formae sint universaliores', 'hence it must be that the lower intelligences know by many forms what God knows by one; ... thus, the higher the angel is, by so much the fewer species will he be able to apprehend the whole mass of intelligible objects; and therefore his forms must be more universal').
st_cite(perfectior_per_unum_universale_medium, 'alio modo, ex parte medii cognoscendi; et sic perfectius est cognoscere aliquid in universali, perfectior enim est intellectus qui per unum universale medium potest singula propria cognoscere, quam qui non potest', 'in another way on the part of the medium of such knowledge; in this way it is more perfect to know a thing in the universal; for the intellect, which by one universal medium can know each of the things which are properly contained in it, is more perfect than one which cannot').
st_cite(propter_excellentiam_propria_cognitione, 'idem non potest esse plurium propria ratio adaequata; sed si sit excellens, potest idem accipi ut propria ratio et similitudo diversorum; ... et eodem modo dicendum est de ratione universali quae est in mente Angeli, quod per eam, propter eius excellentiam, multa cognosci possunt propria cognitione', 'the same cannot be the proper and adequate type of several things; but if it be eminent, then it can be taken as the proper type and likeness of many; ... and the same must be said of the universal concept in the mind of the angel; for, on account of its excellence, many things can be known through it with their own proper knowledge').
