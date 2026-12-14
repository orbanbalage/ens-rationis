/*  summa/prima_pars/q012.pl -- I q.12, Quomodo Deus a nobis
    cognoscatur: the arguments of the thirteen articles.

    "Cum unumquodque sit cognoscibile secundum quod est in actu, Deus,
    qui est actus purus absque omni permixtione potentiae, quantum in se
    est, maxime cognoscibilis est" (a.1).  The question runs from the
    vision of the essence (aa.1-11: possible, not by a created likeness,
    not by the bodily eye, not by natural powers, under the light of
    glory, unequal, without comprehension, not of all things, without
    species, all at once, not in this life) to the knowledge of God by
    natural reason (a.12) and by grace (a.13).  `quidditas_dei` (q.3
    a.4) is the subject where the article speaks of the essence itself;
    `intellect_seeing_gods_essence` names the blessed, angels and men.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum aliquis intellectus creatus possit videre Deum per
%        essentiam.

conclusio(st(i, 12, 1), prop(i, created_intellect, able_to_see_gods_essence)).

ratio(st(i, 12, 1), obj(1),
      [ chrysostomus - prop(e, created_intellect, able_to_see_gods_essence) ],
      prop(e, created_intellect, able_to_see_gods_essence)).
ratio(st(i, 12, 1), obj(2),
      [ omne_infinitum_ignotum - prop(a, infinite, unknown_in_itself),
        supra(st(i, 7, 1)) - prop(a, god, infinite) ],
      prop(a, god, unknown_in_itself)).
ratio(st(i, 12, 1), obj(3),
      [ existentium_tantum - if(prop(e, god, existent), prop(e, created_intellect, able_to_see_gods_essence)),
        supra_existentia - prop(e, god, existent) ],
      prop(e, created_intellect, able_to_see_gods_essence)).
ratio(st(i, 12, 1), obj(4),
      [ proportio_cognoscentis - prop(a, able_to_see_gods_essence, proportioned_to_god),
        nulla_proportio - prop(e, created_intellect, proportioned_to_god) ],
      prop(e, created_intellect, able_to_see_gods_essence)).
ratio(st(i, 12, 1), sed_contra,
      [ videbimus_sicuti_est - prop(i, created_intellect, able_to_see_gods_essence) ],
      prop(i, created_intellect, able_to_see_gods_essence)).
%   God, pure act, is supremely knowable in Himself.  And since the
%   ultimate beatitude of man consists in the use of his highest
%   function, the intellect, if the created intellect could never see
%   God, it would never attain beatitude, or its beatitude would consist
%   in something other than God; which is opposed to faith.
ratio(st(i, 12, 1), respondeo(1),
      [ supra(st(i, 3, 1)) - prop(a, god, pure_act),
        actus_cognoscibilis - prop(a, pure_act, maximally_knowable_in_itself) ],
      prop(a, god, maximally_knowable_in_itself)).
ratio(st(i, 12, 1), respondeo(2),
      [ beatitudo_in_visione - prop(a, attaining_beatitude, able_to_see_gods_essence),
        beatitudo_secundum_fidem - prop(i, created_intellect, attaining_beatitude) ],
      prop(i, created_intellect, able_to_see_gods_essence)).
%   Ad 2: the infinite on the part of the form not limited by matter is
%   in itself supremely known; and so God is infinite.
ratio(st(i, 12, 1), ad(2),
      [ ex(st(i, 7, 1)) - prop(a, god, infinite_by_form),
        infinitum_formae_notum - prop(e, infinite_by_form, unknown_in_itself) ],
      prop(e, god, unknown_in_itself)).
%   Ad 3: God is not called non-existing as if He did not exist at all,
%   but because He is above all that exists, being His own being.
ratio(st(i, 12, 1), ad(3),
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        suum_esse_existens - prop(a, subsistent_esse, existent) ],
      prop(a, god, existent)).

%   Ad 1: both authorities speak of the vision of comprehension.
solutio(st(i, 12, 1), 1, distinguo(chrysostomus, sensus(de_visione_comprehensionis), sensus(de_visione_simplici))).
solutio(st(i, 12, 1), 2, distinguo(omne_infinitum_ignotum, sensus(infinitum_ex_parte_materiae), sensus(infinitum_ex_parte_formae))).
solutio(st(i, 12, 1), 3, distinguo(supra_existentia, sensus(supra_omne_existens), sensus(nullo_modo_existens))).
%   Ad 4: there is no proportion of quantity, but there is a proportion
%   of creature to God as effect to cause and potency to act.
solutio(st(i, 12, 1), 4, distinguo(nulla_proportio, sensus(proportio_quantitatis), sensus(quaelibet_habitudo))).

st_cite(chrysostomus, 'Chrysostomus et Dionysius: nec Angeli viderunt Deum; quod creabilis est naturae, qualiter videre poterit quod increabile est?',
        'Chrysostom and Dionysius: not even the angels have seen God; how can what is of a creatable nature see what is uncreatable?').
st_cite(omne_infinitum_ignotum, 'omne infinitum, inquantum huiusmodi, est ignotum',
        'everything infinite, as such, is unknown').
st_cite(existentium_tantum, 'intellectus creatus non est cognoscitivus nisi existentium; si Deus non est existens, non est intelligibilis',
        'the created intellect knows only existing things; if God is not existing, He is not intelligible').
st_cite(supra_existentia, 'Deus non est existens, sed supra existentia (Dionysius)',
        'God is not existing, but above existing things (Dionysius)').
st_cite(proportio_cognoscentis, 'cognoscentis ad cognitum oportet esse aliquam proportionem',
        'there must be some proportion between the knower and the known').
st_cite(nulla_proportio, 'nulla est proportio intellectus creati ad Deum, quia in infinitum distant',
        'there is no proportion between the created intellect and God, for they are infinitely distant').
st_cite(videbimus_sicuti_est, 'I Ioan. III: videbimus eum sicuti est', '1 John 3:2: we shall see Him as He is').
st_cite(actus_cognoscibilis, 'unumquodque est cognoscibile secundum quod est in actu; actus purus maxime cognoscibilis est',
        'everything is knowable according as it is actual; pure act is supremely knowable').
st_cite(beatitudo_in_visione, 'ultima hominis beatitudo in altissima eius operatione consistit, quae est operatio intellectus; nec in alio consistit quam in Deo',
        'the ultimate beatitude of man consists in his highest operation, the operation of the intellect, and in nothing other than God').
st_cite(beatitudo_secundum_fidem, 'intellectum creatum beatitudinem obtinere est secundum fidem',
        'that the created intellect attains beatitude is of faith').
st_cite(infinitum_formae_notum, 'infinitum quod se tenet ex parte formae non limitatae per materiam, est secundum se maxime notum',
        'the infinite on the part of the form not limited by matter is in itself supremely known').
st_cite(suum_esse_existens, 'Deus est supra omne existens, inquantum est suum esse',
        'God is above all that exists, inasmuch as He is His own being').

%   ================================================================
%   a.2  Utrum essentia Dei ab intellectu creato per aliquam
%        similitudinem videatur.

conclusio(st(i, 12, 2), prop(e, quidditas_dei, seen_through_a_created_likeness)).

ratio(st(i, 12, 2), obj(1),
      [ similes_ei_erimus - prop(a, quidditas_dei, seen_through_a_created_likeness) ],
      prop(a, quidditas_dei, seen_through_a_created_likeness)).
ratio(st(i, 12, 2), obj(2),
      [ fit_similitudo - prop(a, quidditas_dei, seen_through_a_created_likeness) ],
      prop(a, quidditas_dei, seen_through_a_created_likeness)).
ratio(st(i, 12, 2), obj(3),
      [ intellectus_in_actu - prop(a, actually_understood_by_created_intellect, seen_through_a_created_likeness),
        si_videtur_in_actu - prop(a, quidditas_dei, actually_understood_by_created_intellect) ],
      prop(a, quidditas_dei, seen_through_a_created_likeness)).
ratio(st(i, 12, 2), sed_contra,
      [ per_speculum - prop(a, seen_through_a_created_likeness, seen_in_a_mirror),
        visio_non_specularis - prop(e, quidditas_dei, seen_in_a_mirror) ],
      prop(e, quidditas_dei, seen_through_a_created_likeness)).
%   The essence of God is His own being (q.3 a.4), which cannot be said
%   of any created form; so no created likeness can represent it.
ratio(st(i, 12, 2), respondeo,
      [ supra(st(i, 3, 4)) - prop(a, quidditas_dei, esse_dei),
        esse_non_per_similitudinem - prop(e, esse_dei, seen_through_a_created_likeness) ],
      prop(e, quidditas_dei, seen_through_a_created_likeness)).

solutio(st(i, 12, 2), 1, distinguo(similes_ei_erimus, sensus(similitudo_luminis_gloriae), sensus(similitudo_repraesentans_essentiam))).
solutio(st(i, 12, 2), 2, distinguo(fit_similitudo, sensus(in_via), sensus(in_patria))).
%   Ad 3: the divine essence is being itself, and is united to the
%   created intellect as the object actually understood, making the
%   intellect in act by itself.
solutio(st(i, 12, 2), 3, distinguo(intellectus_in_actu, sensus(forma_quae_non_est_suum_esse), sensus(essentia_quae_est_ipsum_esse))).

st_cite(similes_ei_erimus, 'I Ioan. III: cum apparuerit, similes ei erimus, et videbimus eum sicuti est',
        '1 John 3:2: when He shall appear, we shall be like to Him, and we shall see Him as He is').
st_cite(fit_similitudo, 'Augustinus, IX de Trin.: cum Deum novimus, fit aliqua Dei similitudo in nobis',
        'Augustine (De Trin. ix): when we know God, some likeness of God is made in us').
st_cite(intellectus_in_actu, 'intellectus in actu est intelligibile in actu inquantum informatur similitudine rei intellectae',
        'the intellect in act is the intelligible in act inasmuch as it is informed by the likeness of the thing understood').
st_cite(si_videtur_in_actu, 'Deus ab intellectu creato videtur in actu', 'God is seen in act by the created intellect').
st_cite(per_speculum, 'speculi et aenigmatis nomine quaecumque similitudines significatae intelligi possunt (Augustinus, XV de Trin.)',
        'by the words "glass" and "dark manner" all likenesses accommodated to the knowledge of God are signified (Augustine, De Trin. xv)').
st_cite(visio_non_specularis, 'videre Deum per essentiam non est visio aenigmatica vel specularis',
        'to see God by essence is not a vision through a glass or in a dark manner').
st_cite(esse_non_per_similitudinem, 'essentia Dei est ipsum esse eius, quod nulli formae creatae competere potest; per nullam igitur similitudinem creatam Dei essentia videri potest',
        'the essence of God is His very being, which cannot be said of any created form; so the essence of God cannot be seen through any created likeness').

%   ================================================================
%   a.3  Utrum essentia Dei videri possit oculo corporali.

conclusio(st(i, 12, 3), prop(e, god, visible_by_sense)).

ratio(st(i, 12, 3), obj(1),
      [ iob_in_carne - prop(a, god, visible_by_sense) ],
      prop(a, god, visible_by_sense)).
ratio(st(i, 12, 3), obj(2),
      [ oculi_glorificati - prop(a, glorified_eye, seeing_incorporeal_things),
        videns_incorporalia - if(prop(a, glorified_eye, seeing_incorporeal_things), prop(a, god, visible_by_sense)) ],
      prop(a, god, visible_by_sense)).
ratio(st(i, 12, 3), obj(3),
      [ vidi_dominum - prop(a, god, seen_by_imaginary_vision),
        phantasia_a_sensu - prop(a, seen_by_imaginary_vision, visible_by_sense) ],
      prop(a, god, visible_by_sense)).
ratio(st(i, 12, 3), sed_contra,
      [ ad_paulinam - prop(e, god, visible_by_sense) ],
      prop(e, god, visible_by_sense)).
%   Every power of the sensitive part is the act of a bodily organ, and
%   extends no further than bodies; God is incorporeal (q.3 a.1).
ratio(st(i, 12, 3), respondeo,
      [ actus_organi - prop(a, visible_by_sense, body),
        supra(st(i, 3, 1)) - prop(e, god, body) ],
      prop(e, god, visible_by_sense)).

solutio(st(i, 12, 3), 1, distinguo(iob_in_carne, sensus(oculo_mentis), sensus(oculo_carnis))).
%   Ad 2: Augustine speaks by way of inquiry and conditionally; then he
%   settles it otherwise.
solutio(st(i, 12, 3), 2, distinguo(oculi_glorificati, sensus(inquirendo_sub_conditione), sensus(determinando))).
%   Ad 3: in imaginary vision not God's essence is seen, but a form
%   representing Him by some likeness.
solutio(st(i, 12, 3), 3, distinguo(vidi_dominum, sensus(in_figura_repraesentante), sensus(in_ipsa_essentia_divina))).

st_cite(iob_in_carne, 'Iob XIX: in carne mea videbo Deum; et XLII: nunc oculus meus videt te',
        'Job 19:26: in my flesh I shall see God; and 42:5: now my eye seeth Thee').
st_cite(oculi_glorificati, 'Augustinus, XXII de Civ. Dei: oculi glorificati videbunt et incorporalia',
        'Augustine (De Civ. Dei xxii): the glorified eyes shall see even incorporeal things').
st_cite(videns_incorporalia, 'quicumque potest videre incorporalia, potest elevari ad videndum Deum',
        'whoever can see incorporeal things can be raised up to see God').
st_cite(vidi_dominum, 'Isaiae VI: vidi dominum sedentem super solium', 'Isaiah 6:1: I saw the Lord sitting upon a throne').
st_cite(phantasia_a_sensu, 'visio imaginaria a sensu originem habet; phantasia est motus factus a sensu secundum actum (III de anima)',
        'imaginary vision originates from the senses; imagination is a movement brought about by the senses in act (De anima iii)').
st_cite(ad_paulinam, 'Augustinus, de videndo Deum: Deum nemo vidit unquam, sicut visibilia ista quae corporali visione cernuntur',
        'Augustine (De videndo Deum): no one has ever seen God as these visible things are seen by bodily sight').
st_cite(actus_organi, 'omnis potentia sensitivae partis est actus corporalis organi; unde nulla huiusmodi potentia potest se extendere ultra corporalia',
        'every power of the sensitive part is the act of a bodily organ; so no such power can extend beyond corporeal things').

%   ================================================================
%   a.4  Utrum aliquis intellectus creatus per sua naturalia divinam
%        essentiam videre possit.

conclusio(st(i, 12, 4), prop(e, created_intellect, seeing_gods_essence_by_natural_powers)).

ratio(st(i, 12, 4), obj(1),
      [ angelus_speculum - prop(a, angel, knowing_by_nature_a_pure_mirror_of_god),
        speculum_videtur - prop(a, knowing_by_nature_a_pure_mirror_of_god, seeing_gods_essence_by_natural_powers),
        subintellecta - prop(a, angel, created_intellect) ],
      prop(i, created_intellect, seeing_gods_essence_by_natural_powers)).
ratio(st(i, 12, 4), obj(2),
      [ defectus_visus - if(prop(e, angel, having_a_defective_intellect),
                            prop(a, angel, seeing_gods_essence_by_natural_powers)),
        angelus_sine_defectu - prop(e, angel, having_a_defective_intellect),
        subintellecta - prop(a, angel, created_intellect) ],
      prop(i, created_intellect, seeing_gods_essence_by_natural_powers)).
ratio(st(i, 12, 4), obj(3),
      [ supra_naturam_non_elevatur - if(prop(e, created_intellect, seeing_gods_essence_by_natural_powers),
                                        prop(e, created_intellect, able_to_see_gods_essence)),
        supra(st(i, 12, 1)) - prop(i, created_intellect, able_to_see_gods_essence) ],
      prop(i, created_intellect, seeing_gods_essence_by_natural_powers)).
ratio(st(i, 12, 4), sed_contra,
      [ gratia_vita_aeterna - prop(e, created_intellect, seeing_gods_essence_by_natural_powers) ],
      prop(e, created_intellect, seeing_gods_essence_by_natural_powers)).
%   Knowledge is according to the mode of the knower's nature; to know
%   self-subsisting being is natural to the divine intellect alone, for
%   God alone is His own subsistent being.
ratio(st(i, 12, 4), respondeo,
      [ modus_naturae - prop(a, seeing_gods_essence_by_natural_powers, subsistent_esse),
        solus_deus_esse_subsistens - prop(e, created_intellect, subsistent_esse) ],
      prop(e, created_intellect, seeing_gods_essence_by_natural_powers)).
%   Ad 3: our intellect and the angel's, being by nature somewhat raised
%   above matter, can be raised above their nature by grace.
ratio(st(i, 12, 4), ad(3),
      [ a_materia_elevatus - prop(a, created_intellect, raised_somewhat_above_matter),
        elevari_per_gratiam - prop(a, raised_somewhat_above_matter, elevable_by_grace) ],
      prop(a, created_intellect, elevable_by_grace)).

%   Ad 1: to know God through His likeness shining in the angel is
%   connatural to the angel, but that is not to know His essence.
solutio(st(i, 12, 4), 1, distinguo(speculum_videtur, sensus(per_similitudinem_creatam), sensus(per_essentiam))).
solutio(st(i, 12, 4), 2, distinguo(angelus_sine_defectu, sensus(privative), sensus(negative))).
solutio(st(i, 12, 4), 3, nego(supra_naturam_non_elevatur)).

st_cite(angelus_speculum, 'Dionysius: Angelus est speculum purum, clarissimum, suscipiens totam pulchritudinem Dei; et per sua naturalia intelligit seipsum',
        'Dionysius: an angel is a pure and most clear mirror, receiving the whole beauty of God; and by its natural powers it understands itself').
st_cite(speculum_videtur, 'unumquodque videtur dum videtur eius speculum', 'everything is seen when its mirror is seen').
st_cite(defectus_visus, 'quod est maxime visibile fit minus visibile nobis propter defectum nostri visus; si igitur intellectus Angeli non patitur defectum, multo magis Deum intelligit',
        'what is supremely visible becomes less visible to us through a defect of our sight; so if the angelic intellect suffers no defect, much more does it understand God').
st_cite(angelus_sine_defectu, 'intellectus Angeli non patitur aliquem defectum', 'the angelic intellect suffers no defect').
st_cite(supra_naturam_non_elevatur, 'sensus corporeus non potest elevari supra suam naturam; si videre Deum sit supra naturam cuiuslibet intellectus creati, nullus intellectus creatus ad eam pertingere potest',
        'bodily sense cannot be raised above its nature; if to see God is above the nature of every created intellect, no created intellect can reach it').
st_cite(gratia_vita_aeterna, 'Rom. VI: gratia Dei vita aeterna; vita aeterna consistit in visione divinae essentiae; ergo videre Dei essentiam convenit intellectui creato per gratiam, et non per naturam',
        'Rom. 6:23: the grace of God is life everlasting; life everlasting consists in the vision of the divine essence; so to see the essence of God belongs to the created intellect by grace, not by nature').
st_cite(modus_naturae, 'cuiuslibet cognoscentis cognitio est secundum modum suae naturae; cognoscere ipsum esse subsistens est connaturale soli intellectui divino',
        'the knowledge of every knower is according to the mode of its nature; to know self-subsistent being is natural to the divine intellect alone').
st_cite(solus_deus_esse_subsistens, 'solus Deus est ipsum suum esse subsistens', 'God alone is His own subsistent being').
st_cite(a_materia_elevatus, 'intellectus noster vel angelicus secundum naturam a materia aliqualiter elevatus est',
        'our intellect, or the angelic, is by nature somewhat raised above matter').
st_cite(elevari_per_gratiam, 'quod a materia aliqualiter elevatum est, potest ultra suam naturam per gratiam ad aliquid altius elevari',
        'what is somewhat raised above matter can be raised above its nature by grace to something higher').

%   ================================================================
%   a.5  Utrum intellectus creatus ad videndum essentiam Dei aliquo
%        lumine creato indigeat.

conclusio(st(i, 12, 5), prop(a, god, seen_under_a_created_light)).

ratio(st(i, 12, 5), obj(1),
      [ per_se_lucidum - prop(e, self_luminous, seen_under_a_created_light),
        deus_lux_intelligibilis - prop(a, god, self_luminous) ],
      prop(e, god, seen_under_a_created_light)).
ratio(st(i, 12, 5), obj(2),
      [ per_medium_non_per_essentiam - prop(e, seen_through_a_medium, seen_by_essence),
        lumen_medium - prop(a, seen_under_a_created_light, seen_through_a_medium),
        si_lumine_creato - prop(a, god, seen_under_a_created_light) ],
      prop(e, god, seen_by_essence)).
ratio(st(i, 12, 5), obj(3),
      [ creatum_naturale - prop(a, light_of_glory, natural_to_some_creature),
        lumen_naturale_non_superadditum - if(prop(a, light_of_glory, natural_to_some_creature),
                                            prop(e, god, seen_under_a_created_light)) ],
      prop(e, god, seen_under_a_created_light)).
ratio(st(i, 12, 5), sed_contra,
      [ in_lumine_tuo - prop(a, god, seen_under_a_created_light) ],
      prop(a, god, seen_under_a_created_light)).
%   Whatever is raised to what exceeds its nature must be disposed by a
%   disposition above its nature; when the created intellect sees God,
%   the essence of God becomes its intelligible form, above its nature
%   (a.4); so a supernatural light is added, the light of glory.
ratio(st(i, 12, 5), respondeo,
      [ ex(st(i, 12, 4)) - prop(a, god, seen_above_the_nature_of_the_created_intellect),
        dispositio_supra_naturam - prop(a, seen_above_the_nature_of_the_created_intellect, seen_under_a_created_light) ],
      prop(a, god, seen_under_a_created_light)).
%   Ad 2: this light is not a medium in which God is seen, but under
%   which He is seen; and this does not take away the immediate vision.
ratio(st(i, 12, 5), ad(2),
      [ non_tollit_immediatam - prop(a, god, seen_by_essence) ],
      prop(a, god, seen_by_essence)).
%   Ad 3: the light of glory makes the rational creature deiform, and so
%   cannot be natural to any creature not of the divine nature.
ratio(st(i, 12, 5), ad(3),
      [ lumen_deiforme - prop(a, light_of_glory, making_deiform),
        deiforme_non_naturale - prop(e, making_deiform, natural_to_some_creature) ],
      prop(e, light_of_glory, natural_to_some_creature)).

%   Ad 1: the light is needed not that the essence may become
%   intelligible, which it is in itself, but that the intellect may
%   become able to understand.
solutio(st(i, 12, 5), 1, distinguo(per_se_lucidum, sensus(ex_parte_obiecti_intelligibilis), sensus(ut_intellectus_fiat_potens))).
solutio(st(i, 12, 5), 2, distinguo(lumen_medium, sensus(medium_sub_quo), sensus(medium_in_quo))).
solutio(st(i, 12, 5), 3, nego(creatum_naturale)).

st_cite(per_se_lucidum, 'illud quod est per se lucidum, alio lumine non indiget ut videatur', 'what is of itself lucid needs no other light to be seen').
st_cite(deus_lux_intelligibilis, 'Deus est lux intelligibilis', 'God is intelligible light').
st_cite(per_medium_non_per_essentiam, 'cum Deus videtur per medium, non videtur per suam essentiam',
        'if God is seen through a medium, He is not seen in His essence').
st_cite(lumen_medium, 'cum videtur per aliquod lumen creatum, videtur per medium', 'if He is seen through a created light, He is seen through a medium').
st_cite(si_lumine_creato, 'Dei essentia videtur per aliquod lumen creatum', 'the essence of God is seen through a created light').
st_cite(creatum_naturale, 'illud quod est creatum, nihil prohibet alicui creaturae esse naturale', 'nothing prevents what is created from being natural to some creature').
st_cite(lumen_naturale_non_superadditum, 'si lumen illud esset naturale alicui creaturae, illa creatura non indigeret aliquo lumine superaddito ad videndum Deum',
        'if that light were natural to some creature, that creature would need no superadded light to see God').
st_cite(in_lumine_tuo, 'Psalm. XXXV: in lumine tuo videbimus lumen', 'Ps. 35:10: in Thy light we shall see light').
st_cite(dispositio_supra_naturam, 'omne quod elevatur ad aliquid quod excedit suam naturam, oportet quod disponatur aliqua dispositione quae sit supra suam naturam; et hoc est lumen gloriae',
        'everything raised up to what exceeds its nature must be prepared by some disposition above its nature; and this is the light of glory').
st_cite(non_tollit_immediatam, 'lumen istud non est medium in quo Deus videatur, sed sub quo videtur; et hoc non tollit immediatam visionem Dei',
        'this light is not a medium in which God is seen, but under which He is seen; and this does not take away the immediate vision of God').
st_cite(lumen_deiforme, 'per lumen gloriae fit creatura rationalis deiformis', 'by the light of glory the rational creature is made deiform').
st_cite(deiforme_non_naturale, 'lumen gloriae non potest esse naturale creaturae, nisi creatura esset naturae divinae, quod est impossibile',
        'the light of glory cannot be natural to a creature unless the creature were of the divine nature, which is impossible').

%   ================================================================
%   a.6  Utrum videntium essentiam Dei unus alio perfectius videat.

conclusio(st(i, 12, 6), prop(i, intellect_seeing_gods_essence, seeing_more_perfectly)).

ratio(st(i, 12, 6), obj(1),
      [ sicuti_est - prop(a, intellect_seeing_gods_essence, seeing_god_as_he_is),
        uno_modo - prop(e, seeing_god_as_he_is, seeing_more_perfectly) ],
      prop(e, intellect_seeing_gods_essence, seeing_more_perfectly)).
ratio(st(i, 12, 6), obj(2),
      [ unam_rem_non_plus - prop(e, understanding_one_and_the_same_thing, seeing_more_perfectly),
        omnes_intelligunt_essentiam - prop(a, intellect_seeing_gods_essence, understanding_one_and_the_same_thing) ],
      prop(e, intellect_seeing_gods_essence, seeing_more_perfectly)).
ratio(st(i, 12, 6), obj(3),
      [ ex_obiecto_vel_potentia - prop(a, seeing_more_perfectly, differing_by_object_or_faculty),
        neque_obiecto_neque_potentia - prop(e, intellect_seeing_gods_essence, differing_by_object_or_faculty) ],
      prop(e, intellect_seeing_gods_essence, seeing_more_perfectly)).
ratio(st(i, 12, 6), sed_contra,
      [ stella_a_stella - prop(i, intellect_seeing_gods_essence, seeing_more_perfectly) ],
      prop(i, intellect_seeing_gods_essence, seeing_more_perfectly)).
%   The faculty of seeing God belongs to the created intellect by the
%   light of glory; he who has more charity participates more of that
%   light, and will see God more perfectly.
ratio(st(i, 12, 6), respondeo,
      [ plus_luminis - prop(a, having_more_light_of_glory, seeing_more_perfectly),
        plus_caritatis - prop(i, intellect_seeing_gods_essence, having_more_light_of_glory) ],
      prop(i, intellect_seeing_gods_essence, seeing_more_perfectly)).

%   Ad 1: "as He is" determines the mode of the vision on the part of
%   the thing seen, not on the part of the seer.
solutio(st(i, 12, 6), 1, distinguo(sicuti_est, sensus(ex_parte_rei_visae), sensus(modus_ex_parte_videntis))).
solutio(st(i, 12, 6), 2, distinguo(unam_rem_non_plus, sensus(ad_modum_rei_intellectae), sensus(ad_modum_intelligendi))).
%   Ad 3: the difference is by a diverse faculty of the intellect, not
%   natural but glorious.
solutio(st(i, 12, 6), 3, distinguo(neque_obiecto_neque_potentia, sensus(facultas_naturalis), sensus(facultas_gloriosa))).

st_cite(sicuti_est, 'I Ioan. III: videbimus eum sicuti est', '1 John 3:2: we shall see Him as He is').
st_cite(uno_modo, 'ipse uno modo est; ergo uno modo videbitur ab omnibus', 'He is in one way; so He will be seen in one way by all').
st_cite(unam_rem_non_plus, 'Augustinus, LXXXIII qq.: unam rem non potest unus alio plus intelligere',
        'Augustine (QQ. 83): one person cannot understand one and the same thing more than another').
st_cite(omnes_intelligunt_essentiam, 'omnes videntes Deum per essentiam intelligunt Dei essentiam',
        'all who see God in His essence understand the essence of God').
st_cite(ex_obiecto_vel_potentia, 'quod aliquid altero perfectius videatur, contingit vel ex parte obiecti, vel ex parte potentiae visivae videntis',
        'that one sees something more perfectly than another happens either on the part of the object or on the part of the seer''s power of sight').
st_cite(neque_obiecto_neque_potentia, 'Deus non per similitudinem sed per essentiam praesens est intellectui; nec unus videt clarius propter maiorem potentiam intellectivam',
        'God is present to the intellect not by a likeness but by His essence; nor does one see more clearly through a greater intellectual power').
st_cite(stella_a_stella, 'I Cor. XV: stella differt a stella in claritate', '1 Cor. 15:41: star differeth from star in glory').
st_cite(plus_luminis, 'intellectus plus participans de lumine gloriae perfectius Deum videbit',
        'the intellect which has more of the light of glory will see God more perfectly').
st_cite(plus_caritatis, 'plus participabit de lumine gloriae qui plus habet de caritate', 'he will have a fuller participation of the light of glory who has more charity').

%   ================================================================
%   a.7  Utrum videntes Deum per essentiam ipsum comprehendant.

conclusio(st(i, 12, 7), prop(e, created_intellect, comprehending_god)).

ratio(st(i, 12, 7), obj(1),
      [ ut_comprehendam - prop(i, created_intellect, comprehending_god) ],
      prop(i, created_intellect, comprehending_god)).
ratio(st(i, 12, 7), obj(2),
      [ comprehenditur_quod_totum - prop(a, seeing_god_whole, comprehending_god),
        deus_simplex_totus - prop(a, intellect_seeing_gods_essence, seeing_god_whole),
        subintellecta - prop(a, intellect_seeing_gods_essence, created_intellect) ],
      prop(i, created_intellect, comprehending_god)).
ratio(st(i, 12, 7), obj(3),
      [ videt_totaliter - prop(a, intellect_seeing_gods_essence, seeing_god_totally),
        totaliter_comprehendit - prop(a, seeing_god_totally, comprehending_god),
        subintellecta - prop(a, intellect_seeing_gods_essence, created_intellect) ],
      prop(i, created_intellect, comprehending_god)).
ratio(st(i, 12, 7), sed_contra,
      [ incomprehensibilis_cogitatu - prop(e, created_intellect, comprehending_god) ],
      prop(e, created_intellect, comprehending_god)).
%   What is comprehended is perfectly known, as much as it is knowable.
%   God, whose being is infinite, is infinitely knowable; no created
%   intellect can know Him infinitely, for the light of glory received
%   is created and finite.
ratio(st(i, 12, 7), respondeo,
      [ quantum_cognoscibile - prop(a, comprehending_god, knowing_infinitely),
        lumen_creatum_finitum - prop(e, created_intellect, knowing_infinitely) ],
      prop(e, created_intellect, comprehending_god)).

%   Ad 1: comprehension strictly is inclusion of the comprehended; taken
%   broadly, as opposed to non-attainment, the blessed comprehend Him.
solutio(st(i, 12, 7), 1, distinguo(ut_comprehendam, sensus(comprehensio_large), sensus(comprehensio_stricte))).
%   Ad 2: God is incomprehensible not because anything of Him is not
%   seen, but because He is not seen as perfectly as He is visible.
solutio(st(i, 12, 7), 2, distinguo(comprehenditur_quod_totum, sensus(tam_perfecte_quam_visibile), sensus(nihil_eius_latens))).
solutio(st(i, 12, 7), 3, distinguo(videt_totaliter, sensus(modus_obiecti), sensus(modus_cognoscentis))).

st_cite(ut_comprehendam, 'Philipp. III: sequor autem si quo modo comprehendam; I Cor. IX: sic currite, ut comprehendatis',
        'Phil. 3:12: I follow after, if I may by any means comprehend; 1 Cor. 9:24: so run that you may comprehend').
st_cite(comprehenditur_quod_totum, 'Augustinus: illud comprehenditur, quod ita totum videtur, ut nihil eius lateat videntem',
        'Augustine: that is comprehended which is so seen as a whole that nothing of it is hidden from the seer').
st_cite(deus_simplex_totus, 'si Deus per essentiam videtur, totus videtur, cum sit simplex', 'if God is seen in His essence, He is seen whole, since He is simple').
st_cite(videt_totaliter, 'qui videt Deum per essentiam, videt eum totaliter', 'he who sees God in His essence sees Him wholly').
st_cite(totaliter_comprehendit, 'qui videt Deum totaliter, comprehendit ipsum', 'whoever sees God wholly comprehends Him').
st_cite(incomprehensibilis_cogitatu, 'Ierem. XXXII: magnus consilio, et incomprehensibilis cogitatu',
        'Jer. 32:19: great in counsel, and incomprehensible in thought').
st_cite(quantum_cognoscibile, 'illud comprehenditur quod tantum cognoscitur quantum est cognoscibile; Deus, cuius esse est infinitum, est infinite cognoscibilis',
        'that is comprehended which is known as much as it is knowable; God, whose being is infinite, is infinitely knowable').
st_cite(lumen_creatum_finitum, 'nullus intellectus creatus potest Deum infinite cognoscere, cum lumen gloriae creatum non possit esse infinitum',
        'no created intellect can know God infinitely, since the created light of glory cannot be infinite').

%   ================================================================
%   a.8  Utrum videntes Deum per essentiam omnia in Deo videant.

conclusio(st(i, 12, 8), prop(e, intellect_seeing_gods_essence, seeing_all_in_god)).
conclusio(st(i, 12, 8), prop(o, intellect_seeing_gods_essence, seeing_all_in_god)).

ratio(st(i, 12, 8), obj(1),
      [ videntem_omnia_vident - prop(a, seeing_god, seeing_all_in_god),
        subintellecta - prop(a, intellect_seeing_gods_essence, seeing_god) ],
      prop(a, intellect_seeing_gods_essence, seeing_all_in_god)).
ratio(st(i, 12, 8), obj(2),
      [ videns_speculum - if(prop(a, intellect_seeing_gods_essence, seeing_god),
                             prop(a, intellect_seeing_gods_essence, seeing_all_in_god)),
        subintellecta - prop(a, intellect_seeing_gods_essence, seeing_god) ],
      prop(a, intellect_seeing_gods_essence, seeing_all_in_god)).
ratio(st(i, 12, 8), obj(3),
      [ qui_maius_intelligit - prop(a, seeing_god, seeing_all_in_god),
        subintellecta - prop(a, intellect_seeing_gods_essence, seeing_god) ],
      prop(a, intellect_seeing_gods_essence, seeing_all_in_god)).
ratio(st(i, 12, 8), obj(4),
      [ desiderium_naturale - prop(a, having_natural_desire_at_rest, seeing_all_in_god),
        videntes_beati - prop(a, intellect_seeing_gods_essence, having_natural_desire_at_rest) ],
      prop(a, intellect_seeing_gods_essence, seeing_all_in_god)).
ratio(st(i, 12, 8), sed_contra,
      [ angeli_nesciunt - prop(i, intellect_seeing_gods_essence, ignorant_of_future_contingents),
        nesciens_non_omnia - prop(e, ignorant_of_future_contingents, seeing_all_in_god) ],
      prop(o, intellect_seeing_gods_essence, seeing_all_in_god)).
%   Things are seen in God as effects in their cause; only he who
%   comprehends the cause sees in it all its effects; and no created
%   intellect comprehends God (a.7).
ratio(st(i, 12, 8), respondeo,
      [ causa_comprehensa - prop(a, seeing_all_in_god, comprehending_god),
        supra(st(i, 12, 7)) - prop(e, created_intellect, comprehending_god),
        subintellecta - prop(a, intellect_seeing_gods_essence, created_intellect) ],
      prop(e, intellect_seeing_gods_essence, seeing_all_in_god)).
%   Ad 2: whoever sees a mirror need not see all in it, unless his
%   glance comprehends the mirror itself.
ratio(st(i, 12, 8), ad(2),
      [ nisi_speculum_comprehendat - prop(a, seeing_all_in_god, comprehending_god),
        supra(st(i, 12, 7)) - prop(e, created_intellect, comprehending_god),
        subintellecta - prop(a, intellect_seeing_gods_essence, created_intellect) ],
      prop(e, intellect_seeing_gods_essence, seeing_all_in_god)).

%   Ad 1: Gregory speaks as to the sufficiency of the object, which
%   contains and shows all things, not as to the seer.
solutio(st(i, 12, 8), 1, distinguo(videntem_omnia_vident, sensus(sufficientia_obiecti), sensus(quantum_ad_videntem))).
solutio(st(i, 12, 8), 2, nego(videns_speculum)).
solutio(st(i, 12, 8), 3, distinguo(qui_maius_intelligit, sensus(si_deus_comprehenditur), sensus(si_deus_utcumque_videtur))).
solutio(st(i, 12, 8), 4, distinguo(desiderium_naturale, sensus(ad_perfectionem_intellectus), sensus(de_singularibus))).

st_cite(videntem_omnia_vident, 'Gregorius, IV Dialog.: quid est quod non videant, qui videntem omnia vident?',
        'Gregory (Dial. iv): what do they not see, who see Him who sees all things?').
st_cite(videns_speculum, 'quicumque videt speculum, videt ea quae in speculo resplendent; omnia in Deo resplendent sicut in quodam speculo',
        'whoever sees a mirror sees what is reflected in it; and all things are reflected in God as in a mirror').
st_cite(qui_maius_intelligit, 'qui intelligit id quod est maius, potest intelligere minima (III de anima); omnia quae Deus facit vel facere potest sunt minus quam eius essentia',
        'whoever understands the greater can understand the least (De anima iii); all that God does or can do are less than His essence').
st_cite(desiderium_naturale, 'rationalis creatura omnia naturaliter scire desiderat; si videndo Deum non omnia sciat, non quietatur eius naturale desiderium',
        'the rational creature naturally desires to know all things; if in seeing God it does not know all things, its natural desire will not rest').
st_cite(videntes_beati, 'videntes Deum sunt beati, et eorum naturale desiderium quietatur', 'those who see God are blessed, and their natural desire is at rest').
st_cite(angeli_nesciunt, 'Angeli vident Deum per essentiam, et tamen nesciunt futura contingentia et cogitationes cordium (Dionysius, VII Cael. Hier.)',
        'the angels see God in His essence, and yet do not know future contingent things and the thoughts of hearts (Dionysius, Cael. Hier. vii)').
st_cite(nesciens_non_omnia, 'qui aliqua nescit, non omnia in Deo videt', 'who does not know some things does not see all things in God').
st_cite(causa_comprehensa, 'alia videntur in Deo sicut effectus in sua causa; omnes effectus in causa cognoscere non potest nisi qui causam comprehendit',
        'other things are seen in God as effects in their cause; only he who comprehends a cause can know all its effects in it').
st_cite(nisi_speculum_comprehendat, 'videns speculum non est necessarium quod omnia in speculo videat, nisi speculum visu suo comprehendat',
        'whoever sees a mirror need not see everything in it, unless his glance comprehends the mirror itself').

%   ================================================================
%   a.9  Utrum ea quae videntur in Deo, a videntibus divinam essentiam
%        per aliquas similitudines videantur.

conclusio(st(i, 12, 9), prop(e, thing_seen_in_god, seen_through_its_own_species)).

ratio(st(i, 12, 9), obj(1),
      [ omnis_cognitio_assimilatione - prop(a, known_by_a_created_intellect, seen_through_its_own_species),
        subintellecta - prop(a, thing_seen_in_god, known_by_a_created_intellect) ],
      prop(a, thing_seen_in_god, seen_through_its_own_species)).
ratio(st(i, 12, 9), obj(2),
      [ memoriter_tenemus - prop(a, remembered_after_being_seen, seen_through_its_own_species),
        paulus_recordatus - prop(i, thing_seen_in_god, remembered_after_being_seen) ],
      prop(i, thing_seen_in_god, seen_through_its_own_species)).
ratio(st(i, 12, 9), sed_contra,
      [ una_specie_speculum - prop(e, thing_seen_in_god, seen_through_its_own_species) ],
      prop(e, thing_seen_in_god, seen_through_its_own_species)).
%   What the blessed see in the essence of God they see not through
%   species, but through the divine essence itself united to their
%   intellect, in which the likenesses of all things pre-exist.
ratio(st(i, 12, 9), respondeo,
      [ per_essentiam_unitam - prop(a, thing_seen_in_god, seen_through_the_divine_essence),
        essentia_non_species - prop(e, seen_through_the_divine_essence, seen_through_its_own_species) ],
      prop(e, thing_seen_in_god, seen_through_its_own_species)).

solutio(st(i, 12, 9), 1, distinguo(omnis_cognitio_assimilatione, sensus(per_similitudines_in_deo_praeexistentes), sensus(per_speciem_propriam))).
%   Ad 2: from the likeness of an image we can form in ourselves the
%   likeness of that of which it is the image; so Paul formed afterwards
%   likenesses of what he had seen.
solutio(st(i, 12, 9), 2, distinguo(memoriter_tenemus, sensus(species_postea_formatae), sensus(species_in_visione))).

st_cite(omnis_cognitio_assimilatione, 'omnis cognitio est per assimilationem cognoscentis ad cognitum, inquantum eius similitudine informatur',
        'all knowledge comes about by the assimilation of the knower to the thing known, as informed by its likeness').
st_cite(memoriter_tenemus, 'ea quae prius vidimus, memoriter tenemus, per aliquas similitudines in intellectu remanentes',
        'what we have seen before we keep in memory, through likenesses remaining in the intellect').
st_cite(paulus_recordatus, 'Paulus, postquam desiit essentiam Dei videre, recordatus est multorum quae in illo raptu viderat (II Cor. XII)',
        'Paul, after he ceased to see the essence of God, remembered many things he had seen in that rapture (2 Cor. 12)').
st_cite(una_specie_speculum, 'per unam speciem videtur speculum et ea quae in speculo apparent; omnia sic videntur in Deo sicut in quodam speculo intelligibili',
        'by one species are seen the mirror and what appears in it; and all things are so seen in God as in an intelligible mirror').
st_cite(per_essentiam_unitam, 'ea quae in ipsa essentia Dei vident, vident per ipsam essentiam divinam intellectui eorum unitam',
        'what they see in the essence of God they see through the divine essence itself united to their intellect').
st_cite(essentia_non_species, 'quod per ipsam essentiam divinam videtur, non videtur per aliquas species',
        'what is seen through the divine essence itself is not seen through any species').

%   ================================================================
%   a.10  Utrum videntes Deum per essentiam simul videant omnia quae in
%         ipso vident.

conclusio(st(i, 12, 10), prop(a, thing_seen_in_god, seen_simultaneously)).

ratio(st(i, 12, 10), obj(1),
      [ intelligere_unum - prop(e, known_by_a_created_intellect, seen_simultaneously),
        intellectu_videntur - prop(a, thing_seen_in_god, known_by_a_created_intellect) ],
      prop(e, thing_seen_in_god, seen_simultaneously)).
ratio(st(i, 12, 10), obj(2),
      [ movet_per_tempus - prop(a, understood_by_an_angel, seen_successively),
        angeli_vident_in_deo - prop(i, thing_seen_in_god, understood_by_an_angel),
        successive_non_simul - prop(e, seen_successively, seen_simultaneously) ],
      prop(o, thing_seen_in_god, seen_simultaneously)).
ratio(st(i, 12, 10), sed_contra,
      [ uno_simul_conspectu - prop(a, thing_seen_in_god, seen_simultaneously) ],
      prop(a, thing_seen_in_god, seen_simultaneously)).
%   We cannot understand many things at once because we understand them
%   through diverse species; but what is seen in God is seen through one
%   species, the divine essence (a.9), and so all at once.
ratio(st(i, 12, 10), respondeo,
      [ ex(st(i, 12, 9)) - prop(a, thing_seen_in_god, seen_through_one_species),
        una_specie_simul - prop(a, seen_through_one_species, seen_simultaneously) ],
      prop(a, thing_seen_in_god, seen_simultaneously)).

%   Ad 1: we understand one thing only inasmuch as we understand by one
%   species; many things understood by one species are understood at
%   once.
solutio(st(i, 12, 10), 1, distinguo(intelligere_unum, sensus(per_diversas_species), sensus(per_unam_speciem))).
solutio(st(i, 12, 10), 2, distinguo(movet_per_tempus, sensus(cognitio_naturalis_angeli), sensus(res_visae_in_deo))).

st_cite(intelligere_unum, 'secundum philosophum, contingit multa scire, intelligere vero unum',
        'according to the Philosopher, it may happen that we know many things, but understand only one').
st_cite(intellectu_videntur, 'ea quae videntur in Deo, intelliguntur; intellectu enim videtur Deus',
        'what is seen in God is understood, for God is seen by the intellect').
st_cite(movet_per_tempus, 'Augustinus, VIII super Gen. ad litt.: Deus movet creaturam spiritualem per tempus, hoc est per intelligentiam et affectionem',
        'Augustine (Gen. ad lit. viii): God moves the spiritual creature according to time, that is, by intelligence and affection').
st_cite(angeli_vident_in_deo, 'creatura spiritualis est Angelus, qui Deum videt', 'the spiritual creature is an angel, who sees God').
st_cite(successive_non_simul, 'tempus successionem importat', 'time implies succession').
st_cite(uno_simul_conspectu, 'Augustinus, XV de Trin.: omnem scientiam nostram uno simul conspectu videbimus',
        'Augustine (De Trin. xv): we shall see all we know at the same time and at one glance').
st_cite(una_specie_simul, 'multa una specie intellecta simul intelliguntur', 'many things understood by one species are understood at the same time').

%   ================================================================
%   a.11  Utrum aliquis in hac vita possit videre Deum per essentiam.

conclusio(st(i, 12, 11), prop(e, man_in_this_life, seeing_gods_essence)).

ratio(st(i, 12, 11), obj(1),
      [ iacob_facie - prop(i, man_in_this_life, seeing_god_face_to_face),
        facie_ad_faciem - prop(a, seeing_god_face_to_face, seeing_gods_essence) ],
      prop(i, man_in_this_life, seeing_gods_essence)).
ratio(st(i, 12, 11), obj(2),
      [ moyses_palam - prop(i, man_in_this_life, seeing_gods_essence) ],
      prop(i, man_in_this_life, seeing_gods_essence)).
ratio(st(i, 12, 11), obj(3),
      [ quo_iudicamus - prop(a, knowing_all_things_in_god, seeing_gods_essence),
        in_veritate_videmus - prop(i, man_in_this_life, knowing_all_things_in_god) ],
      prop(i, man_in_this_life, seeing_gods_essence)).
ratio(st(i, 12, 11), obj(4),
      [ visio_intellectualis - if(prop(a, god, in_our_soul_as_intelligible), prop(i, man_in_this_life, seeing_gods_essence)),
        deus_in_anima - prop(a, god, in_our_soul_as_intelligible) ],
      prop(i, man_in_this_life, seeing_gods_essence)).
ratio(st(i, 12, 11), sed_contra,
      [ non_videbit_me_homo - prop(e, man_in_this_life, seeing_gods_essence) ],
      prop(e, man_in_this_life, seeing_gods_essence)).
%   The mode of knowledge follows the mode of the knower's nature
%   (a.4); our soul, while it lives in this life, has its being in
%   corporeal matter, and so naturally knows only what has its form in
%   matter, or what can be known by such; and the divine essence cannot
%   be known through the nature of material things.
ratio(st(i, 12, 11), respondeo,
      [ anima_in_materia - prop(a, man_in_this_life, knowing_naturally_only_forms_in_matter),
        essentia_non_per_materialia - prop(e, knowing_naturally_only_forms_in_matter, seeing_gods_essence) ],
      prop(e, man_in_this_life, seeing_gods_essence)).

%   Ad 1: Jacob's words refer not to the divine essence but to the
%   figure in which God was represented.
solutio(st(i, 12, 11), 1, distinguo(iacob_facie, sensus(in_figura_repraesentante), sensus(in_ipsa_essentia_divina))).
%   Ad 2: God raised the minds of Moses and Paul, living in the flesh
%   but not using its senses, to the vision of His essence, above the
%   common order.
solutio(st(i, 12, 11), 2, distinguo(moyses_palam, sensus(supernaturaliter_non_utens_sensibus), sensus(secundum_communem_ordinem))).
solutio(st(i, 12, 11), 3, distinguo(in_veritate_videmus, sensus(per_participationem_luminis), sensus(videndo_essentiam))).
solutio(st(i, 12, 11), 4, distinguo(deus_in_anima, sensus(per_praesentiam_essentiam_potentiam), sensus(ut_intelligibile_in_intellectu))).

st_cite(iacob_facie, 'Gen. XXXII: vidi Deum facie ad faciem', 'Gen. 32:30: I have seen God face to face').
st_cite(facie_ad_faciem, 'videre facie ad faciem est videre per essentiam (I Cor. XIII)', 'to see face to face is to see in essence (1 Cor. 13:12)').
st_cite(moyses_palam, 'Num. XII: ore ad os loquor ei, et palam, et non per aenigmata et figuras, videt Deum',
        'Num. 12:8: I speak to him mouth to mouth, and plainly, and not by riddles and figures doth he see the Lord').
st_cite(quo_iudicamus, 'illud in quo alia omnia cognoscimus, et per quod de aliis iudicamus, est nobis secundum se notum',
        'that in which we know all other things, and by which we judge of other things, is known to us in itself').
st_cite(in_veritate_videmus, 'Augustinus, XII Conf.: ambo videmus in ipsa quae supra mentes nostras est incommutabili veritate',
        'Augustine (Conf. xii): we both see it in the unchangeable truth itself, which is above our minds').
st_cite(visio_intellectualis, 'visione intellectuali videntur ea quae sunt in anima per suam essentiam (Augustinus, XII super Gen. ad litt.)',
        'by intellectual vision are seen those things which are in the soul by their essence (Augustine, Gen. ad lit. xii)').
st_cite(deus_in_anima, 'Deus est per essentiam suam in anima nostra', 'God is in our soul by His essence').
st_cite(non_videbit_me_homo, 'Exod. XXXIII: non videbit me homo et vivet', 'Ex. 33:20: man shall not see Me and live').
st_cite(anima_in_materia, 'anima nostra, quandiu in hac vita vivimus, habet esse in materia corporali, unde naturaliter non cognoscit nisi quae habent formam in materia',
        'our soul, as long as we live in this life, has its being in corporeal matter, and so naturally knows only what has a form in matter').
st_cite(essentia_non_per_materialia, 'per naturam rerum materialium non potest divina essentia cognosci',
        'the divine essence cannot be known through the nature of material things').

%   ================================================================
%   a.12  Utrum per rationem naturalem Deum in hac vita cognoscere
%         possimus.

conclusio(st(i, 12, 12), prop(a, god, knowable_by_natural_reason)).
conclusio(st(i, 12, 12), prop(e, quidditas_dei, knowable_by_natural_reason)).

ratio(st(i, 12, 12), obj(1),
      [ ratio_non_capit - prop(a, knowable_by_natural_reason, composite),
        supra(st(i, 3, 7)) - prop(e, god, composite) ],
      prop(e, god, knowable_by_natural_reason)).
ratio(st(i, 12, 12), obj(2),
      [ sine_phantasmate - prop(a, knowable_by_natural_reason, known_through_a_phantasm),
        incorporei_non_phantasma - prop(e, god, known_through_a_phantasm) ],
      prop(e, god, knowable_by_natural_reason)).
ratio(st(i, 12, 12), obj(3),
      [ communis_bonis_et_malis - prop(a, knowable_by_natural_reason, knowable_to_good_and_wicked),
        tantum_bonis - prop(e, god, knowable_to_good_and_wicked) ],
      prop(e, god, knowable_by_natural_reason)).
ratio(st(i, 12, 12), sed_contra,
      [ quod_notum_est_dei - prop(a, god, knowable_by_natural_reason) ],
      prop(a, god, knowable_by_natural_reason)).
%   Our natural knowledge begins from sense and reaches as far as it can
%   be led by sensible things.  These are effects of God depending on
%   their cause, and lead us to know of God whether He exists; but they
%   do not equal the power of their cause, so His essence cannot be
%   seen from them.
ratio(st(i, 12, 12), respondeo(1),
      [ effectus_dependentes - prop(a, god, known_from_sensible_effects),
        manuduci_per_sensibilia - prop(a, known_from_sensible_effects, knowable_by_natural_reason) ],
      prop(a, god, knowable_by_natural_reason)).
ratio(st(i, 12, 12), respondeo(2),
      [ a_sensu_principium - prop(a, knowable_by_natural_reason, known_from_sensible_effects),
        effectus_non_adaequantes - prop(e, quidditas_dei, known_from_sensible_effects) ],
      prop(e, quidditas_dei, knowable_by_natural_reason)).
%   Ad 2: God is known by natural knowledge through the phantasms of
%   His effects.
ratio(st(i, 12, 12), ad(2),
      [ effectus_dependentes - prop(a, god, known_from_sensible_effects),
        phantasmata_effectus - prop(a, known_from_sensible_effects, known_through_a_phantasm) ],
      prop(a, god, known_through_a_phantasm)).

solutio(st(i, 12, 12), 1, distinguo(ratio_non_capit, sensus(ut_sciatur_quid_est), sensus(ut_sciatur_an_est))).
solutio(st(i, 12, 12), 2, distinguo(incorporei_non_phantasma, sensus(phantasma_sui), sensus(phantasma_effectus))).
solutio(st(i, 12, 12), 3, distinguo(tantum_bonis, sensus(cognitio_per_gratiam), sensus(cognitio_per_rationem_naturalem))).

st_cite(ratio_non_capit, 'Boetius, de Consol.: ratio non capit simplicem formam', 'Boethius (De Consol.): reason does not reach a simple form').
st_cite(sine_phantasmate, 'ratione naturali sine phantasmate nihil intelligit anima (III de anima)',
        'the soul understands nothing by natural reason without a phantasm (De anima iii)').
st_cite(incorporei_non_phantasma, 'Dei, cum sit incorporeus, phantasma in nobis esse non potest',
        'there cannot be in us a phantasm of God, since He is incorporeal').
st_cite(communis_bonis_et_malis, 'cognitio quae est per rationem naturalem, communis est bonis et malis',
        'knowledge by natural reason belongs to both good and bad').
st_cite(tantum_bonis, 'cognitio Dei competit tantum bonis (Augustinus, I de Trin.)', 'the knowledge of God belongs only to the good (Augustine, De Trin. i)').
st_cite(quod_notum_est_dei, 'Rom. I: quod notum est Dei, manifestum est in illis, idest, quod cognoscibile est de Deo per rationem naturalem',
        'Rom. 1:19: that which is known of God is manifest in them, that is, what can be known of God by natural reason').
st_cite(effectus_dependentes, 'creaturae sensibiles sunt effectus Dei a causa dependentes; ex eis perduci possumus ut cognoscamus de Deo an est',
        'sensible creatures are effects of God dependent on their cause; by them we can be led to know of God whether He exists').
st_cite(manuduci_per_sensibilia, 'tantum se nostra naturalis cognitio extendere potest, inquantum manuduci potest per sensibilia',
        'our natural knowledge can go as far as it can be led by sensible things').
st_cite(a_sensu_principium, 'naturalis nostra cognitio a sensu principium sumit', 'our natural knowledge begins from sense').
st_cite(effectus_non_adaequantes, 'creaturae sensibiles sunt effectus Dei virtutem causae non adaequantes; unde ex sensibilium cognitione nec eius essentia videri potest',
        'sensible creatures are effects of God which do not equal the power of their cause; so from the knowledge of sensible things His essence cannot be seen').
st_cite(phantasmata_effectus, 'Deus naturali cognitione cognoscitur per phantasmata effectus sui', 'God is known by natural knowledge through the images of His effects').

%   ================================================================
%   a.13  Utrum per gratiam habeatur altior cognitio Dei quam ea quae
%         habetur per rationem naturalem.

conclusio(st(i, 12, 13), prop(a, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge)).

ratio(st(i, 12, 13), obj(1),
      [ ignoto_coniungitur - prop(a, cognitio_dei_per_gratiam, ignorant_of_what_god_is),
        ignorans_non_plenior - prop(e, ignorant_of_what_god_is, more_perfect_than_natural_knowledge) ],
      prop(e, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge)).
ratio(st(i, 12, 13), obj(2),
      [ sacris_velaminibus - prop(a, cognitio_dei_per_gratiam, proceeding_through_phantasms),
        phantasmata_non_plenior - prop(e, proceeding_through_phantasms, more_perfect_than_natural_knowledge) ],
      prop(e, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge)).
ratio(st(i, 12, 13), obj(3),
      [ per_gratiam_fidei - prop(a, cognitio_dei_per_gratiam, adhering_by_faith),
        fides_non_agnitio - prop(e, adhering_by_faith, more_perfect_than_natural_knowledge) ],
      prop(e, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge)).
ratio(st(i, 12, 13), sed_contra,
      [ revelavit_per_spiritum - prop(a, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge) ],
      prop(a, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge)).
%   Natural knowledge needs phantasms from the senses and the natural
%   intelligible light; grace helps both, strengthening the light by
%   infusion and at times forming phantasms divinely.
ratio(st(i, 12, 13), respondeo,
      [ lumen_confortatur - prop(a, cognitio_dei_per_gratiam, helped_in_light_and_phantasms),
        quantum_ad_utrumque - prop(a, helped_in_light_and_phantasms, more_perfect_than_natural_knowledge) ],
      prop(a, cognitio_dei_per_gratiam, more_perfect_than_natural_knowledge)).

%   Ad 1: though by grace we do not know of God what He is, we know Him
%   more fully, as more and more excellent effects are shown us, and as
%   we attribute to Him what revelation teaches, as that He is Three
%   and One.
solutio(st(i, 12, 13), 1, distinguo(ignorans_non_plenior, sensus(quantum_ad_quid_est), sensus(quantum_ad_effectus_et_revelata))).
solutio(st(i, 12, 13), 2, distinguo(phantasmata_non_plenior, sensus(lumine_aequali), sensus(lumine_fortiore))).
%   Ad 3: faith is a kind of knowledge, as the intellect is determined
%   by it to something knowable; it falls short of the knowledge of
%   science, which determines the intellect by vision.
solutio(st(i, 12, 13), 3, distinguo(fides_non_agnitio, sensus(cognitio_ut_scientia), sensus(cognitio_ut_determinatio))).

st_cite(ignoto_coniungitur, 'Dionysius, de myst. theol.: qui melius unitur Deo in hac vita, unitur ei sicut omnino ignoto',
        'Dionysius (De myst. theol.): he who is better united to God in this life is united to Him as to one entirely unknown').
st_cite(ignorans_non_plenior, 'coniungi Deo ignorando de eo quid est, contingit etiam per rationem naturalem',
        'to be joined to God in ignorance of what He is happens also by natural reason').
st_cite(sacris_velaminibus, 'Dionysius, I Cael. Hier.: impossibile est nobis aliter lucere divinum radium, nisi varietate sacrorum velaminum circumvelatum',
        'Dionysius (Cael. Hier. i): the divine ray cannot shine upon us except screened round about by the many-coloured sacred veils').
st_cite(phantasmata_non_plenior, 'per rationem naturalem in cognitionem divinorum pervenire non possumus nisi per phantasmata',
        'by natural reason we can attain to the knowledge of divine things only through phantasms').
st_cite(per_gratiam_fidei, 'intellectus noster per gratiam fidei Deo adhaeret', 'our intellect adheres to God by the grace of faith').
st_cite(fides_non_agnitio, 'Gregorius, in Homil.: ea quae non videntur fidem habent, et non agnitionem',
        'Gregory (Hom. in Evang.): things unseen are the objects of faith, and not of knowledge').
st_cite(revelavit_per_spiritum, 'I Cor. II: nobis revelavit Deus per spiritum suum, quae nemo principum huius saeculi novit',
        '1 Cor. 2:10: to us God hath revealed them by His Spirit, which none of the princes of this world knew').
st_cite(lumen_confortatur, 'lumen naturale intellectus confortatur per infusionem luminis gratuiti, et interdum phantasmata formantur divinitus',
        'the natural light of the intellect is strengthened by the infusion of gratuitous light, and sometimes phantasms are divinely formed').
st_cite(quantum_ad_utrumque, 'quantum ad utrumque iuvatur humana cognitio per revelationem gratiae',
        'as to both, human knowledge is assisted by the revelation of grace').
