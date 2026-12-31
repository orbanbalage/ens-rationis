/*  summa/prima_pars/q056.pl -- I q.56, De cognitione angelorum
    quantum ad res immateriales: the arguments of the three articles.

    An angel knows itself by its own form, which is its substance: being
    immaterial it is a subsisting form, intelligible in act (a.1).  One
    angel knows another, for the types of all spiritual creatures were
    impressed by the Word on each angelic mind (a.2).  The angels know
    God by their natural principles, by the image of God impressed in
    their nature, a knowledge midway between vision of the essence and
    knowledge in the mirror of creatures (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angelus cognoscat seipsum.

conclusio(st(i, 56, 1), prop(a, angel, intelligible_in_act)).
conclusio(st(i, 56, 1), prop(a, angel, knowing_itself)).

ratio(st(i, 56, 1), obj(1),
      [ cognita_substantia_cognoscitur_virtus - if(prop(a, angel, knowing_itself), prop(a, angel, knowing_its_own_powers)),
        angeli_ignorant_proprias_virtutes - prop(e, angel, knowing_its_own_powers) ],
      prop(o, angel, knowing_itself)).
ratio(st(i, 56, 1), obj(2),
      [ angelus_substantia_singularis - prop(a, angel, a_singular_substance),
        nullum_singulare_intelligibile - prop(e, a_singular_substance, intelligible_in_act),
        cum_angelo_non_adsit_nisi_intellectiva - if(prop(e, angel, intelligible_in_act), prop(e, angel, knowing_itself)) ],
      prop(e, angel, knowing_itself)).
ratio(st(i, 56, 1), obj(3),
      [ intellectus_movetur_ab_intelligibili - if(prop(a, angel, knowing_itself), prop(a, angel, moved_and_acted_upon_by_itself)),
        nihil_movetur_a_seipso - prop(e, angel, moved_and_acted_upon_by_itself) ],
      prop(o, angel, knowing_itself)).
ratio(st(i, 56, 1), sed_contra,
      [ angelus_in_sua_conformatione_cognovit_seipsum - prop(a, angel, knowing_itself) ],
      prop(a, angel, knowing_itself)).
%   The angel, being immaterial, is a subsisting form, and so
%   intelligible in act.
ratio(st(i, 56, 1), respondeo,
      [ angelus_forma_subsistens - prop(a, angel, an_immaterial_subsisting_form),
        per_hoc_intelligibilis_actu - prop(a, an_immaterial_subsisting_form, intelligible_in_act) ],
      prop(a, angel, intelligible_in_act)).
%   In immanent action the object united to the power is as the form
%   that is the principle of action; it makes no difference whether the
%   form inheres or subsists; so what is a subsisting intelligible form
%   understands itself, by its form, which is its substance.
ratio(st(i, 56, 1), respondeo(2),
      [ angelus_forma_intelligibilis_subsistens - prop(a, angel, a_subsisting_intelligible_form),
        intelliget_seipsum - prop(a, a_subsisting_intelligible_form, knowing_itself) ],
      prop(a, angel, knowing_itself)).
%   Ad 3: to be moved and to be passive belong to the intellect in so
%   far as it is in potency; this has no place in the angelic intellect,
%   chiefly as to its understanding itself.
ratio(st(i, 56, 1), ad(3),
      [ moveri_convenit_intellectui_in_potentia - prop(e, angel, in_potency_as_to_understanding_itself) ],
      prop(e, angel, in_potency_as_to_understanding_itself)).

%   Ad 1: the old translation is corrected by the new; it can still be
%   saved in that the angels do not perfectly know their power as it
%   proceeds from the order of the divine wisdom.
solutio(st(i, 56, 1), 1, distinguo(angeli_ignorant_proprias_virtutes, sensus(perfecte_secundum_quod_procedit_ab_ordine_divinae_sapientiae), sensus(simpliciter))).
%   Ad 2: singulars in corporeal things are not understood by us by
%   reason of matter, not of singularity; singulars subsisting without
%   matter, as angels, are intelligible in act.
solutio(st(i, 56, 1), 2, distinguo(nullum_singulare_intelligibile, sensus(de_singularibus_in_rebus_corporalibus_ratione_materiae), sensus(de_singularibus_sine_materia_subsistentibus))).
solutio(st(i, 56, 1), 3, nego(intellectus_movetur_ab_intelligibili)).

st_cite(cognita_substantia_cognoscitur_virtus, 'cognita autem substantia, cognoscitur virtus; ergo Angelus non cognoscit suam essentiam', 'but when the substance is known, the power is known; therefore an angel does not know his essence').
st_cite(angeli_ignorant_proprias_virtutes, 'dicit enim Dionysius, VI cap. Angel. Hier., quod Angeli ignorant proprias virtutes', 'for Dionysius says (Coel. Hier. vi) that the angels do not know their own powers').
st_cite(angelus_substantia_singularis, 'Angelus est quaedam substantia singularis, alioquin non ageret, cum actus sint singularium subsistentium', 'an angel is a single substance, otherwise he would not act, since acts belong to subsisting singulars').
st_cite(nullum_singulare_intelligibile, 'sed nullum singulare est intelligibile; ergo non potest intelligi', 'but nothing singular is intelligible; therefore, he cannot be understood').
st_cite(cum_angelo_non_adsit_nisi_intellectiva, 'et ita, cum Angelo non adsit nisi intellectiva cognitio, non poterit aliquis Angelus cognoscere seipsum', 'and hence, since the angel possesses only intellectual knowledge, no angel can know himself').
st_cite(intellectus_movetur_ab_intelligibili, 'intellectus movetur ab intelligibili, quia intelligere est quoddam pati, ut dicitur in III de anima; ... ergo Angelus non potest intelligere seipsum', 'the intellect is moved by the intelligible object: because, as stated in De Anima iii, to understand is in a way to be passive; ... therefore the angel cannot understand himself').
st_cite(nihil_movetur_a_seipso, 'sed nihil movetur aut patitur a seipso; ut in rebus corporalibus apparet', 'but nothing is moved by or is passive to itself; as appears in corporeal things').
st_cite(angelus_in_sua_conformatione_cognovit_seipsum, 'Augustinus dicit, II super Gen. ad Litt., quod Angelus in ipsa sua conformatione, hoc est illustratione veritatis, cognovit seipsum', 'Augustine says (Gen. ad lit. ii) that the angel knew himself when he was established, that is, enlightened by truth').
st_cite(angelus_forma_subsistens, 'Angelus autem, cum sit immaterialis, est quaedam forma subsistens', 'now an angel, being immaterial, is a subsisting form').
st_cite(per_hoc_intelligibilis_actu, 'et per hoc intelligibilis actu', 'and, consequently, he is actually intelligible').
st_cite(angelus_forma_intelligibilis_subsistens, 'nihil autem differt, ad hoc quod forma sit principium actionis, quod ipsa forma sit alii inhaerens, et quod sit per se subsistens; ... sic igitur et si aliquid in genere intelligibilium se habeat ut forma intelligibilis subsistens, intelliget seipsum', 'but in order for a form to be a principle of action, it makes no difference whether it be inherent in something else, or self-subsisting; ... so, then, if anything in the genus of intelligible beings subsists as an intelligible form, it will understand itself').
st_cite(intelliget_seipsum, 'unde sequitur quod per suam formam, quae est sua substantia, seipsum intelligat', 'hence it follows that he understands himself by his form, which is his substance').
st_cite(moveri_convenit_intellectui_in_potentia, 'moveri et pati convenit intellectui secundum quod est in potentia; unde non habet locum in intellectu angelico; maxime quantum ad hoc quod intelligit seipsum', 'to be moved and to be passive belong to the intellect in so far as it is in potentiality; hence this has no place in the angelic intellect, especially as regards the act whereby he understands himself').

%   ================================================================
%   a.2  Utrum unus Angelus cognoscat alium.

conclusio(st(i, 56, 2), prop(a, angel, knowing_another_angel)).

ratio(st(i, 56, 2), obj(1),
      [ natura_interius_prohiberet - prop(e, having_in_itself_a_determinate_nature_of_those_it_would_know, knowing_another_angel),
        intellectus_angelicus_habet_naturam_determinatam - prop(a, angel, having_in_itself_a_determinate_nature_of_those_it_would_know) ],
      prop(e, angel, knowing_another_angel)).
ratio(st(i, 56, 2), obj(2),
      [ omnis_intelligentia_scit_quod_est_supra_et_sub - prop(a, knowing_another_angel, the_cause_or_effect_of_the_angel_it_knows),
        unus_angelus_non_causa_alterius - prop(e, angel, the_cause_or_effect_of_the_angel_it_knows) ],
      prop(e, angel, knowing_another_angel)).
ratio(st(i, 56, 2), obj(3),
      [ nec_per_suam_essentiam_nec_per_essentiam_cogniti - prop(a, knowing_another_angel, knowing_another_angel_by_a_species_in_its_intellect),
        species_non_differret_ab_angelo - prop(e, angel, knowing_another_angel_by_a_species_in_its_intellect) ],
      prop(e, angel, knowing_another_angel)).
ratio(st(i, 56, 2), obj(4),
      [ per_speciem_innatam_novus_non_cognosceretur - if(prop(a, angel, knowing_another_angel), prop(a, angel, unable_to_know_an_angel_god_might_now_create_anew)),
        non_cognosci_novum_inconveniens - prop(e, angel, unable_to_know_an_angel_god_might_now_create_anew) ],
      prop(o, angel, knowing_another_angel)).
ratio(st(i, 56, 2), sed_contra,
      [ omnis_intelligentia_scit_res_incorruptibiles - prop(a, angel, knowing_the_things_that_are_not_corrupted),
        angeli_sunt_res_incorruptibiles - prop(a, knowing_the_things_that_are_not_corrupted, knowing_another_angel) ],
      prop(a, angel, knowing_another_angel)).
%   The types of all things, spiritual as well as corporeal, existed
%   from eternity in the Word; God impressed them all on each angelic
%   mind, its own species in natural and intelligible being, the others
%   in intelligible being only.
ratio(st(i, 56, 2), respondeo,
      [ impressae_sunt_omnes_rationes - prop(a, angel, having_impressed_on_it_the_types_of_all_spiritual_creatures),
        ut_spirituales_cognosceret - prop(a, having_impressed_on_it_the_types_of_all_spiritual_creatures, knowing_another_angel) ],
      prop(a, angel, knowing_another_angel)).
%   Ad 2: cause and effect make for knowledge only by reason of
%   likeness; between angels there is likeness without causality.
ratio(st(i, 56, 2), ad(2),
      [ similitudo_absque_causalitate - prop(e, angel, the_cause_or_effect_of_the_angel_it_knows) ],
      prop(e, angel, the_cause_or_effect_of_the_angel_it_knows)).
%   Ad 4: God made each creature proportioned to the universe He
%   disposed to make; had He made more angels, He would have impressed
%   more species.
ratio(st(i, 56, 2), ad(4),
      [ deus_fecit_proportionatam_universo - prop(a, angel, proportioned_to_the_universe_god_disposed_to_make) ],
      prop(a, angel, proportioned_to_the_universe_god_disposed_to_make)).

%   Ad 1: the angels' natures are distinguished by order, and both the
%   higher and the lower have affinity with each one's nature.
solutio(st(i, 56, 2), 1, distinguo(natura_interius_prohiberet, sensus(si_natura_interius_existens_affinitatem_cum_aliis_non_haberet), sensus(cum_naturae_angelorum_ordine_distinguantur_et_affinitatem_habeant))).
solutio(st(i, 56, 2), 2, nego(omnis_intelligentia_scit_quod_est_supra_et_sub)).
%   Ad 3: one angel knows another by its species in its intellect,
%   which differs from the angel known not as material from immaterial
%   but as intentional from natural being.
solutio(st(i, 56, 2), 3, distinguo(species_non_differret_ab_angelo, sensus(per_speciem_differentem_secundum_esse_materiale_et_immateriale), sensus(per_speciem_differentem_secundum_esse_naturale_et_intentionale))).
solutio(st(i, 56, 2), 4, nego(per_speciem_innatam_novus_non_cognosceretur)).

st_cite(natura_interius_prohiberet, 'dicit enim philosophus, in III de anima, quod si intellectus humanus haberet in se aliquam naturam de numero naturarum rerum sensibilium, illa natura interius existens prohiberet apparere extranea; ... videtur quod alias cognoscere non possit', 'for the Philosopher says (De Anima iii) that if the human intellect were to have in itself any nature from among the natures of sensible things, then such a nature existing within it would prevent it from apprehending external things; ... it would seem that he cannot know others').
st_cite(intellectus_angelicus_habet_naturam_determinatam, 'sed sicut se habet intellectus humanus ad cognoscendas res corporeas, ita se habet intellectus angelicus ad cognoscendas res immateriales; cum igitur intellectus angelicus habeat in se aliquam naturam determinatam de numero illarum naturarum', 'but as the human intellect is disposed for knowing corporeal things, so is the angelic mind for knowing immaterial things; since, then, the angelic intellect has within itself some one determinate nature from the number of such natures').
st_cite(omnis_intelligentia_scit_quod_est_supra_et_sub, 'in libro de causis dicitur quod omnis intelligentia scit quod est supra se, inquantum est causata ab eo; et quod est sub se, inquantum est causa eius', 'it is stated in De Causis that every intelligence knows what is above it, in so far as it is caused by it; and what is beneath it, in so far as it is its cause').
st_cite(unus_angelus_non_causa_alterius, 'sed unus Angelus non est causa alterius; ergo unus Angelus non cognoscit alium', 'but one angel is not the cause of another; therefore one angel does not know another').
st_cite(nec_per_suam_essentiam_nec_per_essentiam_cogniti, 'unus Angelus non potest cognoscere alium per essentiam ipsius Angeli cognoscentis, ... unde sequeretur quod unus Angelus non haberet de alio cognitionem propriam, sed generalem tantum; similiter etiam non potest dici quod unus Angelus cognoscat alium per essentiam Angeli cogniti, quia illud quo intellectus intelligit, est intrinsecum intellectui; sola autem Trinitas illabitur menti', 'one angel cannot be known to another angel by the essence of the one knowing; ... hence it would follow that one angel would not have a proper knowledge of another, but rather a general knowledge; in like manner it cannot be said that one angel knows another by the essence of the angel known; because that whereby the intellect understands is something intrinsic to the intellect; whereas the Trinity alone can penetrate the mind').
st_cite(species_non_differret_ab_angelo, 'similiter etiam dici non potest quod unus cognoscat alium per speciem, quia illa species non differret ab Angelo intellecto, cum utrumque sit immateriale; nullo igitur modo videtur quod unus Angelus possit intelligere alium', 'again, it cannot be said that one angel knows the other by a species; because that species does not differ from the angel whose species it is, since each is immaterial; therefore in no way does it appear that one angel can understand another').
st_cite(per_speciem_innatam_novus_non_cognosceretur, 'si unus Angelus intelligit alium, aut hoc esset per speciem innatam, et sic sequeretur quod, si Deus nunc de novo crearet aliquem Angelum, quod non posset cognosci ab his qui nunc sunt', 'if one angel did understand another, this would be either by an innate species; and so it would follow that, if God were now to create another angel, such an angel could not be known by the existing angels').
st_cite(non_cognosci_novum_inconveniens, '(implicitum:) Angelus non est talis ut Angelum quem Deus nunc de novo crearet cognoscere non posset; nullo igitur modo videtur quod unus Angelus alium cognoscat', '(implicit:) an angel is not such that he could not know an angel whom God were now to create; therefore it does not seem that one angel knows another').
st_cite(omnis_intelligentia_scit_res_incorruptibiles, 'dicitur in libro de causis, quod omnis intelligentia scit res quae non corrumpuntur', 'we read in De Causis that every intelligence knows things which are not corrupted').
st_cite(angeli_sunt_res_incorruptibiles, '(implicitum:) Angeli autem sunt res quae non corrumpuntur; ergo quod scit res incorruptibiles, scit alios Angelos', '(implicit:) but the angels are things which are not corrupted; therefore what knows incorruptible things knows the other angels').
st_cite(impressae_sunt_omnes_rationes, 'in verbo autem Dei ab aeterno extiterunt non solum rationes rerum corporalium, sed etiam rationes omnium spiritualium creaturarum; sic igitur unicuique spiritualium creaturarum a verbo Dei impressae sunt omnes rationes rerum omnium, tam corporalium quam spiritualium', 'now in the Word of God from eternity there existed not only the forms of corporeal things, but likewise the forms of all spiritual creatures; so in every one of these spiritual creatures, the forms of all things, both corporeal and spiritual, were impressed by the Word of God').
st_cite(ut_spirituales_cognosceret, 'aliarum vero naturarum, tam spiritualium quam corporalium, rationes sunt ei impressae secundum esse intelligibile tantum, ut videlicet per huiusmodi species impressas, tam creaturas corporales quam spirituales cognosceret', 'but the forms of other spiritual and corporeal natures were impressed on him in intelligible being only, so that by such impressed species he might know corporeal and spiritual creatures').
st_cite(similitudo_absque_causalitate, 'ratio causae et causati non facit ad hoc quod unus Angelus alium cognoscat, nisi ratione similitudinis, inquantum causa et causatum sunt similia; et ideo, si inter Angelos ponatur similitudo absque causalitate, remanebit in uno cognitio alterius', 'cause and effect do not lead one angel to know another, except on account of likeness, so far as cause and effect are alike; therefore if likeness without causality be admitted in the angels, this will suffice for one to know another').
st_cite(deus_fecit_proportionatam_universo, 'Deus unamquamque creaturam fecit proportionatam universo quod facere disposuit; et ideo, si Deus instituisset facere plures Angelos vel plures naturas rerum, plures species intelligibiles mentibus angelicis impressisset', 'God made every creature proportionate to the universe which He determined to make; and therefore had God resolved to make more angels or more natures of things, He would have impressed more intelligible species in the angelic minds').

%   ================================================================
%   a.3  Utrum Angeli per sua naturalia cognoscant Deum.

conclusio(st(i, 56, 3), prop(a, angel, able_to_know_god_by_its_natural_principles)).

ratio(st(i, 56, 3), obj(1),
      [ deus_ab_omni_cognitione_segregatus - prop(e, a_heavenly_mind, able_to_know_god_by_its_natural_principles),
        angelus_mens_caelestis - prop(a, angel, a_heavenly_mind) ],
      prop(e, angel, able_to_know_god_by_its_natural_principles)).
ratio(st(i, 56, 3), obj(2),
      [ in_infinitum_distantia_non_attinguntur - prop(e, infinitely_distant_from_god, able_to_know_god_by_its_natural_principles),
        deus_in_infinitum_distat_ab_intellectu_angeli - prop(a, angel, infinitely_distant_from_god) ],
      prop(e, angel, able_to_know_god_by_its_natural_principles)).
ratio(st(i, 56, 3), obj(3),
      [ duplex_dei_cognitio - prop(a, able_to_know_god_by_its_natural_principles, knowing_god_either_by_his_essence_or_in_the_mirror_of_sensible_things),
        neutra_angelis_per_naturalia - prop(e, angel, knowing_god_either_by_his_essence_or_in_the_mirror_of_sensible_things) ],
      prop(e, angel, able_to_know_god_by_its_natural_principles)).
ratio(st(i, 56, 3), sed_contra,
      [ multo_magis_angeli - if(prop(a, homines, able_to_know_god_by_its_natural_principles), prop(a, angel, able_to_know_god_by_its_natural_principles)),
        quod_notum_est_dei_manifestum - prop(a, homines, able_to_know_god_by_its_natural_principles) ],
      prop(a, angel, able_to_know_god_by_its_natural_principles)).
%   The image of God is impressed on the angel's very nature through its
%   essence; so the angel knows God inasmuch as it is a likeness of God,
%   though it does not see His essence.
ratio(st(i, 56, 3), respondeo,
      [ imago_dei_in_natura_angeli - prop(a, angel, bearing_the_image_of_god_impressed_on_its_nature),
        angelus_deum_cognoscit_inquantum_similitudo - prop(a, bearing_the_image_of_god_impressed_on_its_nature, able_to_know_god_by_its_natural_principles) ],
      prop(a, angel, able_to_know_god_by_its_natural_principles)).
%   Ad 3: the angel's natural knowledge of God is midway between the two,
%   though it holds rather with knowledge in a mirror.
ratio(st(i, 56, 3), ad(3),
      [ cognitio_media_inter_utramque - prop(e, angel, knowing_god_either_by_his_essence_or_in_the_mirror_of_sensible_things) ],
      prop(e, angel, knowing_god_either_by_his_essence_or_in_the_mirror_of_sensible_things)).

%   Ad 1: Dionysius speaks of the knowledge of comprehension.
solutio(st(i, 56, 3), 1, distinguo(deus_ab_omni_cognitione_segregatus, sensus(de_cognitione_comprehensionis), sensus(de_quacumque_cognitione))).
%   Ad 2: the infinite distance shows the angel cannot comprehend God nor
%   see His essence by nature, not that it can have no knowledge of Him.
solutio(st(i, 56, 3), 2, distinguo(in_infinitum_distantia_non_attinguntur, sensus(quantum_ad_comprehensionem_et_visionem_essentiae), sensus(quantum_ad_aliquam_cognitionem))).
solutio(st(i, 56, 3), 3, nego(duplex_dei_cognitio)).

st_cite(deus_ab_omni_cognitione_segregatus, 'dicit enim Dionysius, I cap. de Div. Nom., quod Deus est super omnes caelestes mentes incomprehensibili virtute collocatus; et postea subdit quod, quia est supra omnem substantiam, ab omni cognitione est segregatus', 'for Dionysius says (Div. Nom. i) that God is placed by His incomprehensible might above all heavenly minds; and afterwards he adds that, since He is above all substances, He is remote from all knowledge').
st_cite(angelus_mens_caelestis, '(implicitum:) Angelus est una ex caelestibus mentibus', '(implicit:) an angel is one of the heavenly minds').
st_cite(in_infinitum_distantia_non_attinguntur, 'sed in infinitum distantia non possunt attingi; ergo videtur quod Angelus per sua naturalia non possit Deum cognoscere', 'but what is infinitely distant cannot be reached; therefore it appears that an angel cannot know God by his natural principles').
st_cite(deus_in_infinitum_distat_ab_intellectu_angeli, 'Deus in infinitum distat ab intellectu Angeli', 'God is infinitely above the intellect of an angel').
st_cite(duplex_dei_cognitio, 'ex quo videtur quod sit duplex Dei cognitio, una, qua videtur per sui essentiam, secundum quam dicitur videri facie ad faciem; alia, secundum quod videtur in speculo creaturarum', 'from this it appears that there is a twofold knowledge of God; the one, whereby He is seen in His essence, according to which He is said to be seen face to face; the other whereby He is seen in the mirror of creatures').
st_cite(neutra_angelis_per_naturalia, 'sed primam Dei cognitionem Angelus habere non potuit per sua naturalia, ut supra ostensum est; visio autem specularis Angelis non convenit, quia non accipiunt divinam cognitionem e rebus sensibilibus, ut dicit Dionysius, VII cap. de Div. Nom.; ergo Angeli per sua naturalia Deum cognoscere non possunt', 'as was already shown, an angel cannot have the former knowledge by his natural powers; nor does vision through a mirror belong to the angels, since they do not derive their knowledge of God from sensible things, as Dionysius observes (Div. Nom. vii); therefore the angels cannot know God by their natural powers').
st_cite(multo_magis_angeli, 'Angeli sunt potentiores in cognoscendo quam homines; ... ergo multo magis Angeli', 'the angels are mightier in knowledge than men; ... much more so, then, can the angels').
st_cite(quod_notum_est_dei_manifestum, 'sed homines per sua naturalia Deum cognoscere possunt; secundum illud Rom. I, quod notum est Dei, manifestum est in illis', 'yet men can know God through their natural principles; according to Rom. 1:19, what is known of God is manifest in them').
st_cite(imago_dei_in_natura_angeli, 'quia enim imago Dei est in ipsa natura Angeli impressa per suam essentiam', 'for since an angel\'s nature is an image of God, and the image is impressed on it through its essence').
st_cite(angelus_deum_cognoscit_inquantum_similitudo, 'Angelus Deum cognoscit, inquantum est similitudo Dei; non tamen ipsam essentiam Dei videt, quia nulla similitudo creata est sufficiens ad repraesentandam divinam essentiam', 'the angel knows God in as much as he is the image of God; yet he does not behold God\'s essence; because no created likeness is sufficient to represent the Divine essence').
st_cite(cognitio_media_inter_utramque, 'cognitio quam naturaliter Angelus habet de Deo, est media inter utramque cognitionem, et tamen magis se tenet cum una, ut supra dictum est', 'an angel\'s natural knowledge of God is midway between these two kinds of knowledge; nevertheless it approaches more to one of them, as was said above').
