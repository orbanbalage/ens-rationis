/*  summa/prima_pars/q057.pl -- I q.57, De cognitione angelorum quantum
    ad res materiales: the arguments of the five articles.

    Angels know material things, which pre-exist in them more simply
    and immaterially than in themselves, by their intelligible species
    (a.1).  They know singulars, by one intellective power, through
    species given by God that represent the principles of individuation
    too (a.2).  They know the future in its causes, not in itself, for
    they fall short of the divine eternity (a.3).  They know the
    thoughts of hearts in their effects, not as they are in the
    intellect, for what depends on the will alone is known to God alone
    (a.4).  They do not know the mysteries of grace by natural
    knowledge, but some, as God wills to reveal them, in the Word (a.5).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angeli cognoscant res materiales.

conclusio(st(i, 57, 1), prop(a, angel, knowing_material_things)).

ratio(st(i, 57, 1), obj(1),
      [ intellectum_perfectio_intelligentis - prop(a, knowing_material_things, perfected_by_material_things),
        materialia_non_perfectiones_angelorum - prop(e, angel, perfected_by_material_things) ],
      prop(e, angel, knowing_material_things)).
ratio(st(i, 57, 1), obj(2),
      [ visio_intellectualis_per_essentiam - prop(a, knowing_material_things, having_material_things_in_its_mind_by_their_essences),
        materialia_non_in_mente_angeli_per_essentias - prop(e, angel, having_material_things_in_its_mind_by_their_essences) ],
      prop(e, angel, knowing_material_things)).
ratio(st(i, 57, 1), obj(3),
      [ materialia_cognoscibilia_sensu - prop(a, knowing_material_things, having_sense_or_imagination),
        sensus_et_imaginatio_non_in_angelis - prop(e, angel, having_sense_or_imagination) ],
      prop(e, angel, knowing_material_things)).
ratio(st(i, 57, 1), sed_contra,
      [ quidquid_potest_inferior_virtus - if(prop(a, intellectus_hominis, knowing_material_things), prop(a, angel, knowing_material_things)),
        intellectus_hominis_cognoscit_materialia - prop(a, intellectus_hominis, knowing_material_things) ],
      prop(a, angel, knowing_material_things)).
%   What is in lower things deficiently and multiply is in higher things
%   eminently and simply; all material things pre-exist in the angels
%   more simply than in themselves; what is in another is there after
%   its mode; the angels are intellectual by nature; so they know
%   material things by their intelligible species.
ratio(st(i, 57, 1), respondeo,
      [ omnia_materialia_in_angelis_praeexistunt - prop(a, angel, having_all_material_things_pre_existing_in_it_intelligibly),
        per_suas_intelligibiles_species - prop(a, having_all_material_things_pre_existing_in_it_intelligibly, knowing_material_things) ],
      prop(a, angel, knowing_material_things)).

%   Ad 1: the thing understood is the perfection of the one understanding
%   by the intelligible species it has in the intellect.
solutio(st(i, 57, 1), 1, distinguo(intellectum_perfectio_intelligentis, sensus(secundum_speciem_intelligibilem_quam_habet_in_intellectu), sensus(secundum_esse_reale_rerum_materialium))).
%   Ad 2: the essences of material things are in the intellect as the
%   thing understood in the one understanding, not in their real being.
solutio(st(i, 57, 1), 2, distinguo(materialia_non_in_mente_angeli_per_essentias, sensus(secundum_esse_suum_reale), sensus(ut_intellectum_est_in_intelligente))).
%   Ad 3: if the angel received its knowledge from material things it
%   would have to make them intelligible in act; it knows them by
%   connatural species actually intelligible.
solutio(st(i, 57, 1), 3, distinguo(materialia_cognoscibilia_sensu, sensus(si_cognitionem_acciperet_a_rebus_materialibus), sensus(cum_cognoscat_per_species_connaturales_actu_intelligibiles))).

st_cite(intellectum_perfectio_intelligentis, 'intellectum enim est perfectio intelligentis', 'for the object understood is the perfection of him who understands it').
st_cite(materialia_non_perfectiones_angelorum, 'res autem materiales non possunt esse perfectiones Angelorum, cum sint infra ipsos; ergo Angeli non cognoscunt res materiales', 'but material things cannot be the perfections of angels, since they are beneath them; therefore angels do not know material things').
st_cite(visio_intellectualis_per_essentiam, 'visio intellectualis est eorum quae sunt in anima per sui essentiam, ut dicitur in Glossa, II ad Cor. XII; ... in Angelis autem non est visio imaginaria et sensibilis, sed solum intellectualis', 'intellectual vision is only of such things as exist within the soul by their essence, as is said in the gloss; ... but there is no imaginary vision in the angels, nor sensible, but only intellectual').
st_cite(materialia_non_in_mente_angeli_per_essentias, 'sed res materiales non possunt esse in anima hominis, vel in mente Angeli, per suas essentias; ... ergo Angeli materialia cognoscere non possunt', 'but material things cannot enter by their essence into man\'s soul, nor into the angel\'s mind; ... therefore the angels cannot know material things').
st_cite(materialia_cognoscibilia_sensu, 'res materiales non sunt intelligibiles in actu, sed sunt cognoscibiles apprehensione sensus et imaginationis', 'material things are not actually intelligible, but are knowable by apprehension of sense and of imagination').
st_cite(sensus_et_imaginatio_non_in_angelis, 'quae non est in Angelis; ergo Angeli materialia non cognoscunt', 'which does not exist in angels; therefore angels do not know such things').
st_cite(quidquid_potest_inferior_virtus, 'quidquid potest inferior virtus, potest virtus superior; ... ergo multo fortius intellectus Angeli', 'whatever the lower power can do, the higher can do likewise; ... therefore much more can the mind of an angel').
st_cite(intellectus_hominis_cognoscit_materialia, 'sed intellectus hominis, qui est ordine naturae infra intellectum Angeli, potest cognoscere res materiales', 'but man\'s intellect, which in the order of nature is inferior to the angel\'s, can know material things').
st_cite(omnia_materialia_in_angelis_praeexistunt, 'Angeli autem inter ceteras creaturas sunt Deo propinquiores et similiores; ... sic igitur omnia materialia in ipsis Angelis praeexistunt, simplicius quidem et immaterialius quam in ipsis rebus; multiplicius autem et imperfectius quam in Deo', 'now of all creatures the angels are nearest to God, and resemble Him most; ... accordingly, all material things pre-exist in the angels more simply and less materially even than in themselves, yet in a more manifold manner and less perfectly than in God').
st_cite(per_suas_intelligibiles_species, 'omne autem quod est in aliquo; est in eo per modum eius in quo est; Angeli autem secundum suam naturam sunt intellectuales; et ideo, sicut Deus per suam essentiam materialia cognoscit, ita Angeli ea cognoscunt per hoc quod sunt in eis per suas intelligibiles species', 'now whatever exists in any subject, exists there after the manner of such subject; but the angel is intellectual by nature; therefore, as God knows material things by His essence, so do the angels know them, forasmuch as they are in the angels by their intelligible species').

%   ================================================================
%   a.2  Utrum Angelus cognoscat singularia.

conclusio(st(i, 57, 2), prop(a, angel, knowing_singulars)).

ratio(st(i, 57, 2), obj(1),
      [ sensus_singularium_intellectus_universalium - prop(a, knowing_singulars, having_sensitive_powers),
        supra(st(i, 54, 5)) - prop(e, angel, having_sensitive_powers) ],
      prop(e, angel, knowing_singulars)).
ratio(st(i, 57, 2), obj(2),
      [ cognitio_per_assimilationem - prop(a, knowing_singulars, likened_to_the_singular_as_singular),
        non_assimilatio_angeli_ad_singulare - prop(e, angel, likened_to_the_singular_as_singular) ],
      prop(e, angel, knowing_singulars)).
ratio(st(i, 57, 2), obj(3),
      [ aut_per_species_singulares_aut_universales - prop(a, knowing_singulars, knowing_singulars_by_singular_or_universal_species),
        neque_per_singulares_neque_per_universales - prop(e, angel, knowing_singulars_by_singular_or_universal_species) ],
      prop(e, angel, knowing_singulars)).
ratio(st(i, 57, 2), sed_contra,
      [ nullus_custodit_quod_non_cognoscit - prop(a, guarding_individual_men, knowing_singulars),
        angeli_custodiunt_homines_singulares - prop(a, angel, guarding_individual_men) ],
      prop(a, angel, knowing_singulars)).
%   The higher a thing, the more unified and far-reaching its power; man
%   knows singulars by sense; it is unfitting that man should know by
%   any power what the angel does not know by its one intellect.
ratio(st(i, 57, 2), respondeo,
      [ angelus_naturae_ordine_supra_hominem - prop(a, angel, above_man_in_the_order_of_nature_with_a_more_unified_power),
        inconveniens_hominem_cognoscere_quod_angelus_non - prop(a, above_man_in_the_order_of_nature_with_a_more_unified_power, knowing_singulars) ],
      prop(a, angel, knowing_singulars)).
%   As God by His essence, by which He causes all, matter and form, is
%   the likeness of all, so the angels by species given them by God know
%   things also in their singularity.
ratio(st(i, 57, 2), respondeo(2),
      [ per_species_a_deo_inditas - prop(a, angel, knowing_by_species_from_god_representing_also_the_principles_of_individuation),
        secundum_earum_singularitatem - prop(a, knowing_by_species_from_god_representing_also_the_principles_of_individuation, knowing_singulars) ],
      prop(a, angel, knowing_singulars)).

%   Ad 1: the Philosopher speaks of our intellect, which understands by
%   abstraction.
solutio(st(i, 57, 2), 1, distinguo(sensus_singularium_intellectus_universalium, sensus(de_intellectu_nostro_qui_intelligit_abstrahendo), sensus(de_intellectu_angelico_non_abstrahente))).
%   Ad 2: angels are likened to material things not by agreement in
%   genus or species, but as the higher has likeness with the lower.
solutio(st(i, 57, 2), 2, distinguo(non_assimilatio_angeli_ad_singulare, sensus(secundum_convenientiam_in_genere_vel_specie), sensus(sicut_superius_habet_similitudinem_cum_inferiori))).
%   Ad 3: angels know singulars by universal forms which are likenesses
%   both of the universal principles and of the principles of
%   individuation.
solutio(st(i, 57, 2), 3, distinguo(neque_per_singulares_neque_per_universales, sensus(de_speciebus_universalibus_quae_non_repraesentant_principia_individuationis), sensus(de_formis_universalibus_quae_repraesentant_etiam_principia_individuationis))).

st_cite(sensus_singularium_intellectus_universalium, 'dicit enim philosophus, in I Physic., quod sensus est singularium, ratio vero (vel intellectus) universalium', 'for the Philosopher says (Phys. i) that the sense has for its object singulars, but the intellect, universals').
st_cite(cognitio_per_assimilationem, 'omnis cognitio est per assimilationem aliquam cognoscentis ad cognitum', 'all knowledge comes about through some assimilation of the knower to the object known').
st_cite(non_assimilatio_angeli_ad_singulare, 'sed non videtur quod possit esse aliqua assimilatio Angeli ad singulare inquantum est singulare, cum Angelus sit immaterialis, ut supra dictum est, singularitatis vero principium sit materia; ergo Angelus non potest cognoscere singularia', 'nor is it possible for any assimilation to exist between an angel and a singular object, in so far as it is singular; because an angel is immaterial, while matter is the principle of singularity; therefore the angel cannot know singulars').
st_cite(aut_per_species_singulares_aut_universales, 'si Angelus scit singularia, aut per species singulares, aut per species universales', 'if an angel does know singulars, it is either by singular or by universal species').
st_cite(neque_per_singulares_neque_per_universales, 'non per singulares, quia sic oporteret quod haberet species infinitas; neque per universales, quia universale non est sufficiens principium cognoscendi singulare inquantum est singulare, cum in universali singularia non cognoscantur nisi in potentia; ergo Angelus non cognoscit singularia', 'it is not by singular species; because in that way he would require to have an infinite number of species; nor is it by universal species, since the universal is not the sufficient principle for knowing the singular as such, because singular things are not known in the universal except potentially; therefore the angel does not know singulars').
st_cite(nullus_custodit_quod_non_cognoscit, 'nullus potest custodire quod non cognoscit', 'no one can guard what he does not know').
st_cite(angeli_custodiunt_homines_singulares, 'sed Angeli custodiunt homines singulares, secundum illud Psalmi XC, Angelis suis mandavit de te; ... ergo Angeli cognoscunt singularia', 'but angels guard individual men, according to Ps. 90:11: He hath given His angels charge over thee; ... consequently the angels know singulars').
st_cite(angelus_naturae_ordine_supra_hominem, 'hoc enim rerum ordo habet, quod quanto aliquid est superius, tanto habeat virtutem magis unitam et ad plura se extendentem; ... unde cum Angelus naturae ordine sit supra hominem', 'for the order of things runs in this way, that the higher a thing is, so much the more is its power united and far-reaching; ... accordingly, since an angel is above man in the order of nature').
st_cite(inconveniens_hominem_cognoscere_quod_angelus_non, 'inconveniens est dicere quod homo quacumque sua potentia cognoscat aliquid, quod Angelus per unam vim suam cognoscitivam, scilicet intellectum, non cognoscat', 'it is unreasonable to say that a man knows by any one of his powers something which an angel does not know by his one faculty of knowledge, the intellect').
st_cite(per_species_a_deo_inditas, 'sicut igitur Deus per essentiam suam, per quam omnia causat, est similitudo omnium, et per eam omnia cognoscit non solum quantum ad naturas universales, sed etiam quantum ad singularitatem; ita Angeli per species a Deo inditas', 'consequently, as God by His essence, by which He causes all things, is the likeness of all things, and knows all things thereby, not only as to their universal natures, but also as to their singularity; so in like manner the angels, through the species given them by God').
st_cite(secundum_earum_singularitatem, 'res cognoscunt non solum quantum ad naturam universalem, sed etiam secundum earum singularitatem, inquantum sunt quaedam repraesentationes multiplicatae illius unicae et simplicis essentiae', 'know things not only as to their universal nature, but likewise in their individual conditions, in so far as they are the manifold representations of that one simple essence').

%   ================================================================
%   a.3  Utrum Angeli cognoscant futura.

conclusio(st(i, 57, 3), prop(e, angel, knowing_future_things_in_themselves)).
conclusio(st(i, 57, 3), prop(a, angel, knowing_the_future_in_its_causes)).

ratio(st(i, 57, 3), obj(1),
      [ multo_fortius_angeli_futura - if(prop(a, homines, knowing_many_future_things), prop(a, angel, knowing_future_things_in_themselves)),
        homines_cognoscunt_multa_futura - prop(a, homines, knowing_many_future_things) ],
      prop(a, angel, knowing_future_things_in_themselves)).
ratio(st(i, 57, 3), obj(2),
      [ intellectus_angeli_supra_tempus - prop(a, angel, having_an_intellect_above_time),
        non_differunt_praeteritum_et_futurum - prop(a, having_an_intellect_above_time, knowing_future_things_in_themselves) ],
      prop(a, angel, knowing_future_things_in_themselves)).
ratio(st(i, 57, 3), obj(3),
      [ per_species_innatas_universales - prop(a, angel, knowing_by_innate_universal_species),
        species_universales_aequaliter_se_habent - prop(a, knowing_by_innate_universal_species, knowing_future_things_in_themselves) ],
      prop(a, angel, knowing_future_things_in_themselves)).
ratio(st(i, 57, 3), obj(4),
      [ sicut_distans_loco_ita_tempore - if(prop(a, angel, knowing_things_distant_in_place), prop(a, angel, knowing_future_things_in_themselves)),
        angeli_cognoscunt_distantia_loco - prop(a, angel, knowing_things_distant_in_place) ],
      prop(a, angel, knowing_future_things_in_themselves)).
ratio(st(i, 57, 3), sed_contra,
      [ proprium_signum_divinitatis - prop(a, knowing_future_things_in_themselves, having_a_proper_sign_of_the_godhead),
        non_convenit_angelis - prop(e, angel, having_a_proper_sign_of_the_godhead) ],
      prop(e, angel, knowing_future_things_in_themselves)).
%   To know the future in itself belongs to God alone, whose eternity,
%   being simple, is present to all time; every created intellect falls
%   short of the divine eternity.
ratio(st(i, 57, 3), respondeo,
      [ deus_videt_omnia_in_sua_aeternitate - prop(a, knowing_future_things_in_themselves, present_to_all_time_by_eternity),
        intellectus_creatus_deficit_ab_aeternitate - prop(e, angel, present_to_all_time_by_eternity) ],
      prop(e, angel, knowing_future_things_in_themselves)).
%   The future is known in its causes, the necessary with certainty, the
%   frequent by conjecture; this mode belongs to the angels, the more as
%   they know the causes of things more universally and perfectly.
ratio(st(i, 57, 3), respondeo(2),
      [ angeli_causas_perfectius_cognoscunt - prop(a, angel, knowing_the_causes_of_things_universally_and_perfectly),
        futurum_cognoscitur_in_causa_sua - prop(a, knowing_the_causes_of_things_universally_and_perfectly, knowing_the_future_in_its_causes) ],
      prop(a, angel, knowing_the_future_in_its_causes)).
%   Ad 4: things distant in place already exist in nature and share
%   some species whose likeness is in the angel; not so future things.
ratio(st(i, 57, 3), ad(4),
      [ distantia_loco_iam_in_rerum_natura - prop(e, futura, already_existing_in_nature_and_sharing_a_species) ],
      prop(e, futura, already_existing_in_nature_and_sharing_a_species)).

%   Ad 1: men know the future only in its causes, or by God's revelation;
%   and so the angels know it much more subtly.
solutio(st(i, 57, 3), 1, distinguo(homines_cognoscunt_multa_futura, sensus(in_causis_suis_vel_deo_revelante), sensus(in_seipsis))).
%   Ad 2: the angel's intellect is above the time that measures bodily
%   movements, yet there is in it time by the succession of intelligible
%   conceptions.
solutio(st(i, 57, 3), 2, distinguo(intellectus_angeli_supra_tempus, sensus(supra_tempus_quo_mensurantur_corporales_motus), sensus(supra_successionem_intelligibilium_conceptionum))).
%   Ad 3: the species, of themselves, are equally related to present,
%   past and future; but future things have not yet the nature by which
%   they are likened to them.
solutio(st(i, 57, 3), 3, distinguo(species_universales_aequaliter_se_habent, sensus(quantum_est_de_se_ex_parte_specierum), sensus(ex_parte_futurorum_quae_nondum_habent_naturam))).
solutio(st(i, 57, 3), 4, nego(sicut_distans_loco_ita_tempore)).

st_cite(multo_fortius_angeli_futura, 'Angeli enim potentiores sunt in cognoscendo quam homines; ... ergo multo fortius Angeli', 'for angels are mightier in knowledge than men; ... therefore much more can angels').
st_cite(homines_cognoscunt_multa_futura, 'sed homines aliqui cognoscunt multa futura', 'but some men know many future events').
st_cite(intellectus_angeli_supra_tempus, 'praesens et futurum sunt differentiae temporis; sed intellectus Angeli est supra tempus, parificatur enim intelligentia aeternitati, idest aevo, ut dicitur in libro de causis', 'the present and the future are differences of time; but the angel\'s intellect is above time; because, as is said in De Causis, an intelligence keeps pace with eternity, that is, aeviternity').
st_cite(non_differunt_praeteritum_et_futurum, 'ergo quantum ad intellectum Angeli, non differunt praeteritum et futurum; sed indifferenter cognoscit utrumque', 'therefore, to the angel\'s mind, past and future are not different, but he knows each indifferently').
st_cite(per_species_innatas_universales, 'Angelus non cognoscit per species acceptas a rebus, sed per species innatas universales', 'the angel does not understand by species drawn from things, but by innate universal species').
st_cite(species_universales_aequaliter_se_habent, 'sed species universales aequaliter se habent ad praesens, praeteritum et futurum; ergo videtur quod Angeli indifferenter cognoscant praeterita et praesentia et futura', 'but universal species refer equally to present, past, and future; therefore it appears that the angels know indifferently things past, present, and future').
st_cite(sicut_distans_loco_ita_tempore, 'sicut aliquid dicitur distans secundum tempus, ita secundum locum; ... ergo etiam cognoscunt distantia secundum tempus futurum', 'as a thing is spoken of as distant by reason of time, so is it by reason of place; ... therefore they likewise know things distant from them in future time').
st_cite(angeli_cognoscunt_distantia_loco, 'sed Angeli cognoscunt distantia secundum locum', 'but angels know things which are distant according to place').
st_cite(proprium_signum_divinitatis, 'cognoscere futura est proprium signum divinitatis; secundum illud Isaiae XLI, annuntiate quae ventura sunt in futurum, et sciemus quod dii estis vos', 'to know the future is the characteristic sign of the Godhead, according to Is. 41:23: Show the things that are to come hereafter, and we shall know that ye are gods').
st_cite(non_convenit_angelis, 'id quod est proprium signum divinitatis, non convenit Angelis; ... ergo Angeli non cognoscunt futura', 'whatever is the exclusive sign of the Godhead does not belong to the angels; ... therefore the angels do not know the future').
st_cite(deus_videt_omnia_in_sua_aeternitate, 'alio modo cognoscuntur futura in seipsis; et sic solius Dei est futura cognoscere, ... quia Deus videt omnia in sua aeternitate, quae, cum sit simplex, toti tempori adest, et ipsum concludit', 'in another way future events are known in themselves; to know the future in this way belongs to God alone; ... for God sees all things in His eternity, which, being simple, is present to all time, and embraces all time').
st_cite(intellectus_creatus_deficit_ab_aeternitate, 'angelicus autem intellectus, et quilibet intellectus creatus, deficit ab aeternitate divina; unde non potest ab aliquo intellectu creato cognosci futurum, ut est in suo esse', 'but the angelic intellect, and every created intellect, fall far short of God\'s eternity; hence the future as it is in itself cannot be known by any created intellect').
st_cite(angeli_causas_perfectius_cognoscunt, 'et iste modus cognoscendi futura adest Angelis; et tanto magis quam nobis, quanto magis rerum causas et universalius et perfectius cognoscunt', 'and this way of knowing future events exists in the angels, and by so much the more than it does in us, as they understand the causes of things both more universally and more perfectly').
st_cite(futurum_cognoscitur_in_causa_sua, 'futurum dupliciter potest cognosci; uno modo, in causa sua; et sic futura quae ex necessitate ex causis suis proveniunt, per certam scientiam cognoscuntur, ut solem oriri cras; quae vero ex suis causis proveniunt ut in pluribus, cognoscuntur non per certitudinem, sed per coniecturam', 'the future can be known in two ways; first, it can be known in its cause; and thus, future events which proceed necessarily from their causes, are known with sure knowledge; as that the sun will rise tomorrow; but events which proceed from their causes in the majority of cases, are not known for certain, but conjecturally').
st_cite(distantia_loco_iam_in_rerum_natura, 'distantia secundum locum sunt iam in rerum natura, et participant aliquam speciem, cuius similitudo est in Angelo, quod non est verum de futuris, ut dictum est; et ideo non est simile', 'things distant in place are already in existence, and share in some species, whose image is in the angel; whereas this is not true of future things, as has been stated; consequently there is no comparison').

%   ================================================================
%   a.4  Utrum Angeli cognoscant cogitationes cordium.

conclusio(st(i, 57, 4), prop(e, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)).
conclusio(st(i, 57, 4), prop(a, angel, able_to_know_thoughts_in_their_effects)).

ratio(st(i, 57, 4), obj(1),
      [ resurgentes_similes_angelis - if(prop(a, resurgentes, seeing_into_the_conscience_of_another), prop(a, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)),
        unus_perspicabilis_alteri - prop(a, resurgentes, seeing_into_the_conscience_of_another) ],
      prop(a, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)).
ratio(st(i, 57, 4), obj(2),
      [ visa_substantia_videtur_species - prop(a, seeing_the_intelligible_species_of_another_intellect, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect),
        angelus_videt_alium_angelum_et_animam - prop(a, angel, seeing_the_intelligible_species_of_another_intellect) ],
      prop(a, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)).
ratio(st(i, 57, 4), obj(3),
      [ quae_in_intellectu_similiora_angelo - if(prop(a, angel, knowing_what_is_in_the_phantasy), prop(a, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)),
        quae_in_phantasia_cognoscuntur - prop(a, angel, knowing_what_is_in_the_phantasy) ],
      prop(a, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)).
ratio(st(i, 57, 4), sed_contra,
      [ cognoscere_cogitationes_proprium_dei - prop(a, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect, having_what_is_proper_to_god),
        quod_proprium_dei_non_angelis - prop(e, angel, having_what_is_proper_to_god) ],
      prop(e, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)).
%   What is in the will, or depends on the will alone, is known to God
%   alone, the will being subject to God alone; and that one actually
%   considers anything depends on the will alone.
ratio(st(i, 57, 4), respondeo,
      [ ex_sola_voluntate_dependet_quod_consideret - prop(a, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect, knowing_what_depends_on_another_s_will_alone),
        voluntas_soli_deo_subiacet - prop(e, angel, knowing_what_depends_on_another_s_will_alone) ],
      prop(e, angel, knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect)).
%   A thought can be known in its effect, by outward act, change of
%   countenance or pulse; the more by angels, as they mark hidden bodily
%   changes more subtly.
ratio(st(i, 57, 4), respondeo(2),
      [ angeli_subtilius_immutationes_perpendunt - prop(a, angel, marking_hidden_bodily_changes_more_subtly_than_men),
        cogitatio_cognoscitur_in_effectu - prop(a, marking_hidden_bodily_changes_more_subtly_than_men, able_to_know_thoughts_in_their_effects) ],
      prop(a, angel, able_to_know_thoughts_in_their_effects)).
%   Ad 2: though one angel sees the intelligible species of another,
%   it does not follow that it knows how the other uses them in actual
%   consideration.
ratio(st(i, 57, 4), ad(2),
      [ unus_angelus_species_alterius_videt - prop(a, angel, seeing_the_intelligible_species_of_another_intellect) ],
      prop(a, angel, seeing_the_intelligible_species_of_another_intellect)).
%   Ad 3: the angels know the brute appetite and phantasy, and man's as
%   it follows a bodily impression; but intellect and will are not
%   subject to sensitive appetite and phantasy.
ratio(st(i, 57, 4), ad(3),
      [ intellectus_non_subiacet_phantasiae - prop(a, angel, knowing_human_phantasy_only_as_it_follows_a_bodily_impression) ],
      prop(a, angel, knowing_human_phantasy_only_as_it_follows_a_bodily_impression)).

%   Ad 1: of the two hindrances, grossness of body and the will closing
%   its secrets, the second remains after the resurrection and is in
%   the angels; yet the clarity of the body will show the quality of the
%   mind as to grace and glory.
solutio(st(i, 57, 4), 1, distinguo(unus_perspicabilis_alteri, sensus(quantum_ad_qualitatem_mentis_secundum_gratiam_et_gloriam), sensus(quantum_ad_cogitationes_quas_voluntas_claudit))).
solutio(st(i, 57, 4), 2, nego(visa_substantia_videtur_species)).
solutio(st(i, 57, 4), 3, nego(quae_in_intellectu_similiora_angelo)).

st_cite(resurgentes_similes_angelis, 'sed resurgentes erunt similes Angelis, sicut habetur Matth. XXII; ergo unus Angelus potest videre id quod est in conscientia alterius', 'but those who rise again will be like the angels, as is stated (Mat. 22:30); therefore an angel can see what is in another\'s conscience').
st_cite(unus_perspicabilis_alteri, 'dicit enim Gregorius, in moralibus, super illud Iob XXVIII, ... quod tunc, scilicet in beatitudine resurgentium, unus erit perspicabilis alteri sicut ipse sibi, et cum uniuscuiusque intellectus attenditur, simul conscientia penetratur', 'for Gregory (Moral. xviii), explaining Job 28:17: Gold or crystal cannot equal it, says that then, namely in the bliss of those rising from the dead, one shall be as evident to another as he is to himself, and when once the mind of each is seen, his conscience will at the same time be penetrated').
st_cite(visa_substantia_videtur_species, 'sicut se habent figurae ad corpora, ita se habent species intelligibiles ad intellectum; sed viso corpore, videtur eius figura; ergo visa substantia intellectuali, videtur species intelligibilis quae est in ipsa', 'as figures are to bodies, so are intelligible species to the intellect; but when the body is seen its shape is seen; therefore, when an intellectual substance is seen, the intelligible species within it is also seen').
st_cite(angelus_videt_alium_angelum_et_animam, 'ergo, cum Angelus videat alium Angelum, et etiam animam, videtur quod possit videre cogitationem utriusque', 'consequently, when one angel beholds another, or even a soul, it seems that he can see the thoughts of both').
st_cite(quae_in_intellectu_similiora_angelo, 'ea quae sunt in intellectu nostro, sunt similiora Angelo quam ea quae sunt in phantasia, cum haec sint intellecta in actu, illa vero in potentia tantum; ... ergo videtur quod Angelus possit cognoscere cogitationes intellectus', 'the ideas of our intellect resemble the angel more than do the images in our imagination; because the former are actually understood, while the latter are understood only potentially; ... therefore it seems that he can know the thoughts of the intellect').
st_cite(quae_in_phantasia_cognoscuntur, 'sed ea quae sunt in phantasia, possunt cognosci ab Angelo sicut corporalia, cum phantasia sit virtus corporis', 'but the images in our imagination can be known by an angel as corporeal things are known: since the imagination is a corporeal faculty').
st_cite(cognoscere_cogitationes_proprium_dei, 'cognoscere cogitationes cordium est proprium Dei, secundum illud Ierem. XVII, pravum est cor hominis et inscrutabile, quis cognoscet illud? Ego, dominus, scrutans corda', 'to know the thoughts of hearts is peculiar to God, according to Jer. 17:9: The heart is perverse above all things, and unsearchable, who can know it? I am the Lord, Who search the heart').
st_cite(quod_proprium_dei_non_angelis, 'quod est proprium Dei, non convenit Angelis; ... ergo Angeli non cognoscunt secreta cordium', 'what is proper to God does not belong to the angels; ... therefore angels do not know the secrets of hearts').
st_cite(ex_sola_voluntate_dependet_quod_consideret, 'et ideo ea quae in voluntate sunt, vel quae ex voluntate sola dependent, soli Deo sunt nota; manifestum est autem quod ex sola voluntate dependet quod aliquis actu aliqua consideret', 'consequently what is in the will, or what depends on the will alone, is known to God alone; now it is evident that it depends entirely on the will for anyone to think actually of anything').
st_cite(voluntas_soli_deo_subiacet, 'sic solus Deus cogitationes cordium et affectiones voluntatum cognoscere potest; cuius ratio est, quia voluntas rationalis creaturae soli Deo subiacet; et ipse solus in eam operari potest, qui est principale eius obiectum, ut ultimus finis', 'thus God alone can know the thoughts of hearts and affections of wills; the reason of this is, because the rational creature is subject to God only, and He alone can work in it Who is its principal object and last end').
st_cite(angeli_subtilius_immutationes_perpendunt, 'et multo magis Angeli, vel etiam Daemones, quanto subtilius huiusmodi immutationes occultas corporales perpendunt', 'and much more can angels, or even demons, the more unerringly they detect such occult bodily modifications').
st_cite(cogitatio_cognoscitur_in_effectu, 'cogitatio cordis dupliciter potest cognosci; uno modo, in suo effectu; et sic non solum ab Angelo, sed etiam ab homine cognosci potest; ... cognoscitur enim cogitatio interdum non solum per actum exteriorem, sed etiam per immutationem vultus', 'a secret thought can be known in two ways: first, in its effect; in this way it can be known not only by an angel, but also by man; ... for thought is sometimes discovered not merely by outward act, but also by change of countenance').
st_cite(unus_angelus_species_alterius_videt, 'etsi unus Angelus species intelligibiles alterius videat, ... non tamen sequitur quod unus cognoscat quomodo alius illis intelligibilibus speciebus utitur actualiter considerando', 'although one angel sees the intelligible species of another, ... yet it does not follow that one knows how far another makes use of them by actual consideration').
st_cite(intellectus_non_subiacet_phantasiae, 'quia igitur Angeli cognoscunt res corporales et dispositiones earum, possunt per haec cognoscere quod est in appetitu et in apprehensione phantastica brutorum animalium; et etiam hominum, secundum quod in eis quandoque appetitus sensitivus procedit in actum, sequens aliquam impressionem corporalem; ... nec tamen sequitur quod, si Angelus cognoscit quod est in appetitu sensitivo vel phantasia hominis, quod cognoscat id quod est in cogitatione vel voluntate, quia intellectus vel voluntas non subiacet appetitui sensitivo et phantasiae', 'since, then, the angels know corporeal things and their dispositions, they can thereby know what is passing in the appetite or in the imaginative apprehension of brute beasts, and even of men, in so far as the sensitive appetite sometimes follows some bodily impression; ... nor does it follow that, if the angel knows what is in the sensitive appetite or imagination of man, he knows what is in the thought or will: because the intellect or will is not subject to the sensitive appetite or the imagination').

%   ================================================================
%   a.5  Utrum Angeli cognoscant mysteria gratiae.

conclusio(st(i, 57, 5), prop(e, angel, knowing_the_mysteries_of_grace_by_natural_knowledge)).
conclusio(st(i, 57, 5), prop(a, angelus_beatus, knowing_mysteries_of_grace_in_the_word_as_god_wills_to_reveal_them)).
conclusio(st(i, 57, 5), prop(e, angel, knowing_all_the_mysteries_of_grace)).

ratio(st(i, 57, 5), obj(1),
      [ mysterium_incarnationis_excellentius - if(prop(a, angel, knowing_the_mystery_of_the_incarnation_from_the_beginning), prop(a, angel, knowing_all_the_mysteries_of_grace)),
        innotesceret_principibus_in_caelestibus - prop(a, angel, knowing_the_mystery_of_the_incarnation_from_the_beginning) ],
      prop(a, angel, knowing_all_the_mysteries_of_grace)).
ratio(st(i, 57, 5), obj(2),
      [ rationes_mysteriorum_in_divina_sapientia - prop(a, seeing_the_wisdom_of_god, knowing_all_the_mysteries_of_grace),
        angeli_vident_dei_sapientiam - prop(a, angel, seeing_the_wisdom_of_god) ],
      prop(a, angel, knowing_all_the_mysteries_of_grace)).
ratio(st(i, 57, 5), obj(3),
      [ si_prophetae_cognoverunt_ergo_angeli_omnia - if(prop(a, prophetae, knowing_the_mysteries_of_grace_by_revelation), prop(a, angel, knowing_all_the_mysteries_of_grace)),
        prophetae_mysteria_cognoverunt - prop(a, prophetae, knowing_the_mysteries_of_grace_by_revelation) ],
      prop(a, angel, knowing_all_the_mysteries_of_grace)).
ratio(st(i, 57, 5), sed_contra,
      [ nullus_discit_quod_cognoscit - prop(e, learning_about_the_mysteries_of_grace, knowing_all_the_mysteries_of_grace),
        angeli_quaerunt_et_discunt - prop(a, angel, learning_about_the_mysteries_of_grace) ],
      prop(e, angel, knowing_all_the_mysteries_of_grace)).
%   By natural knowledge the angels cannot know the mysteries of grace,
%   which depend on the pure will of God; if one angel cannot know what
%   depends on another's will, much less what depends on God's will
%   alone.
ratio(st(i, 57, 5), respondeo,
      [ mysteria_ex_pura_dei_voluntate - prop(a, knowing_the_mysteries_of_grace_by_natural_knowledge, knowing_what_depends_on_another_s_will_alone),
        multo_minus_quae_ex_sola_dei_voluntate - prop(e, angel, knowing_what_depends_on_another_s_will_alone) ],
      prop(e, angel, knowing_the_mysteries_of_grace_by_natural_knowledge)).
%   By the knowledge that makes them blessed they see the Word and
%   things in the Word, and so know mysteries of grace as God wills to
%   reveal them.
ratio(st(i, 57, 5), respondeo(2),
      [ vident_verbum_et_res_in_verbo - prop(a, angelus_beatus, seeing_the_word_and_things_in_the_word),
        secundum_quod_deus_voluerit_revelare - prop(a, seeing_the_word_and_things_in_the_word, knowing_mysteries_of_grace_in_the_word_as_god_wills_to_reveal_them) ],
      prop(a, angelus_beatus, knowing_mysteries_of_grace_in_the_word_as_god_wills_to_reveal_them)).
ratio(st(i, 57, 5), respondeo(3),
      [ non_quidem_omnia - prop(e, angel, knowing_all_the_mysteries_of_grace) ],
      prop(e, angel, knowing_all_the_mysteries_of_grace)).
%   Ad 3: whatever the prophets knew of the mysteries of grace was
%   revealed more excellently to the angels; but the knowledge grew with
%   time, the apostles knowing what the prophets did not.
ratio(st(i, 57, 5), ad(3),
      [ multo_excellentius_angelis_revelatum - prop(a, angel, knowing_more_excellently_what_the_prophets_knew_of_grace) ],
      prop(a, angel, knowing_more_excellently_what_the_prophets_knew_of_grace)).

%   Ad 1: the mystery of the Incarnation in general was revealed to all
%   from the beginning of their beatitude; as to its special conditions,
%   not to all.
solutio(st(i, 57, 5), 1, distinguo(innotesceret_principibus_in_caelestibus, sensus(in_generali), sensus(quantum_ad_speciales_conditiones))).
%   Ad 2: the blessed angels contemplate the divine wisdom but do not
%   comprehend it.
solutio(st(i, 57, 5), 2, distinguo(rationes_mysteriorum_in_divina_sapientia, sensus(si_eam_comprehenderent), sensus(cum_eam_contemplentur_non_comprehendentes))).
solutio(st(i, 57, 5), 3, nego(si_prophetae_cognoverunt_ergo_angeli_omnia)).

st_cite(mysterium_incarnationis_excellentius, 'inter omnia mysteria excellentius est mysterium incarnationis Christi; ... ergo Angeli mysteria gratiae cognoscunt', 'the mystery of the Incarnation is the most excellent of all mysteries; ... therefore the angels know mysteries of grace').
st_cite(innotesceret_principibus_in_caelestibus, 'sed hoc Angeli cognoverunt a principio, dicit enim Augustinus, V super Gen. ad Litt., quod sic fuit hoc mysterium absconditum a saeculis in Deo, ut tamen innotesceret principibus et potestatibus in caelestibus', 'but the angels knew of it from the beginning; for Augustine says (Gen. ad lit. v): This mystery was hidden in God through the ages, yet so that it was known to the princes and powers in heavenly places').
st_cite(rationes_mysteriorum_in_divina_sapientia, 'rationes omnium mysteriorum gratiae in divina sapientia continentur', 'the reasons of all mysteries of grace are contained in the Divine wisdom').
st_cite(angeli_vident_dei_sapientiam, 'sed Angeli vident ipsam Dei sapientiam, quae est eius essentia; ergo Angeli mysteria gratiae cognoscunt', 'but the angels behold God\'s wisdom, which is His essence; therefore the angels know the mysteries of grace').
st_cite(si_prophetae_cognoverunt_ergo_angeli_omnia, 'prophetae per Angelos instruuntur, ut patet per Dionysium, IV cap. Angel. Hier.; ... ergo Angeli mysteria gratiae cognoscunt', 'the prophets are enlightened by the angels, as is clear from Dionysius (Coel. Hier. iv); ... therefore the angels know the mysteries of grace').
st_cite(prophetae_mysteria_cognoverunt, 'sed prophetae mysteria gratiae cognoverunt, dicitur enim Amos III, non faciet dominus verbum, nisi revelaverit secretum ad servos suos, prophetas', 'but the prophets knew mysteries of grace; for it is said (Amos 3:7): For the Lord God doth nothing without revealing His secret to His servants the prophets').
st_cite(nullus_discit_quod_cognoscit, 'nullus discit illud quod cognoscit; ... ergo Angeli non cognoscunt mysteria gratiae', 'no one learns what he knows already; ... therefore the angels do not know the mysteries of grace').
st_cite(angeli_quaerunt_et_discunt, 'sed Angeli, etiam supremi, quaerunt de divinis mysteriis gratiae, et ea discunt; dicitur enim VII cap. Cael. Hier., quod sacra Scriptura inducit quasdam caelestes essentias ad ipsum Iesum quaestionem facientes, et addiscentes scientiam divinae eius operationis pro nobis', 'yet even the highest angels seek out and learn mysteries of grace; for it is stated (Coel. Hier. vii) that Sacred Scripture describes some heavenly essences as questioning Jesus, and learning from Him the knowledge of His Divine work for us').
st_cite(mysteria_ex_pura_dei_voluntate, 'una quidem naturalis, secundum quam cognoscunt res tum per essentiam suam, tum etiam per species innatas; et hac cognitione mysteria gratiae Angeli cognoscere non possunt; haec enim mysteria ex pura Dei voluntate dependent', 'the first is their natural knowledge, according to which they know things both by their essence and by innate species; by such knowledge they cannot know mysteries of grace; for these mysteries depend upon the pure will of God').
st_cite(multo_minus_quae_ex_sola_dei_voluntate, 'si autem unus Angelus non potest cognoscere cogitationes alterius ex voluntate eius dependentes, multo minus potest cognoscere ea quae ex sola Dei voluntate dependent', 'and if an angel cannot learn the thoughts of another angel, which depend upon the will of such angel, much less can he ascertain what depends entirely upon God\'s will').
st_cite(vident_verbum_et_res_in_verbo, 'est autem alia Angelorum cognitio, quae eos beatos facit, qua vident verbum et res in verbo', 'there is another kind of angelic knowledge, which renders the angels happy; it is the knowledge whereby they see the Word, and things in the Word').
st_cite(secundum_quod_deus_voluerit_revelare, 'et hac quidem visione cognoscunt mysteria gratiae, non quidem omnia, nec aequaliter omnes sed secundum quod Deus voluerit eis revelare', 'by such vision they know mysteries of grace, but not all mysteries: nor do they all know them equally; but just as God wills them to learn by revelation').
st_cite(non_quidem_omnia, 'non quidem omnia, nec aequaliter omnes; ... et horum etiam mysteriorum quaedam a principio suae creationis cognoverunt; quaedam vero postmodum, secundum quod eorum officiis congruit, edocentur', 'but not all mysteries: nor do they all know them equally; ... some of these mysteries they knew from the very beginning of their creation; others they are taught afterwards, as befits their ministrations').
st_cite(multo_excellentius_angelis_revelatum, 'quidquid prophetae cognoverunt de mysteriis gratiae per revelationem divinam, multo excellentius est Angelis revelatum; ... quaedam tamen specialia apostoli circa hoc cognoverunt, quae prophetae non cognoverant; ... et Gregorius dicit quod per successiones temporum, crevit divinae cognitionis augmentum', 'whatever the prophets knew by revelation of the mysteries of grace, was revealed in a more excellent way to the angels; ... nevertheless the apostles knew some particulars concerning the same, which the prophets did not know; ... and Gregory says that the knowledge of Divine things increased as time went on').
