/*  summa/prima_pars/q059.pl -- I q.59, De voluntate angelorum: the
    arguments of the four articles.

    There is will in the angels, since they know by intellect the
    universal ratio of good (a.1).  Their will is neither their nature
    nor their intellect: it extends to a good outside their essence, and
    tends to the exterior thing, where the intellect has it within (a.2).
    There is free choice in the angels, since wherever there is
    intellect there is free choice, and in them more excellently than in
    men (a.3).  There is no irascible and concupiscible in them, since
    their only appetite is intellectual, whose object is the good under
    its common ratio (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in Angelis sit voluntas.

conclusio(st(i, 59, 1), prop(a, angel, having_will)).

ratio(st(i, 59, 1), obj(1),
      [ voluntas_in_ratione_est - prop(a, having_will, having_reason),
        in_angelis_non_ratio - prop(e, angel, having_reason) ],
      prop(e, angel, having_will)).
ratio(st(i, 59, 1), obj(2),
      [ voluntas_sub_appetitu - prop(a, having_will, having_appetite),
        appetitus_est_imperfecti - prop(a, having_appetite, having_some_imperfection),
        in_angelis_non_imperfectio - prop(e, angel, having_some_imperfection) ],
      prop(e, angel, having_will)).
ratio(st(i, 59, 1), obj(3),
      [ voluntas_movens_motum_angeli - prop(a, having_will, movable),
        angeli_immobiles - prop(e, angel, movable) ],
      prop(e, angel, having_will)).
ratio(st(i, 59, 1), sed_contra,
      [ imago_trinitatis_secundum_voluntatem - prop(a, having_the_image_of_god_in_its_mind, having_will),
        imago_dei_in_mente_angelica - prop(a, angel, having_the_image_of_god_in_its_mind) ],
      prop(a, angel, having_will)).
%   Everything is inclined to good in its way; what knows the very
%   ratio of good is inclined to the universal good, and this
%   inclination is will; the angels know by intellect the universal
%   ratio of good.
ratio(st(i, 59, 1), respondeo,
      [ haec_inclinatio_dicitur_voluntas - prop(a, knowing_the_universal_ratio_of_good, having_will),
        angeli_cognoscunt_universalem_rationem_boni - prop(a, angel, knowing_the_universal_ratio_of_good) ],
      prop(a, angel, having_will)).

%   Ad 1: reason transcends sense by the diversity of things known, but
%   intellect and reason differ only in the mode of knowing; so the will,
%   which is in reason as the appetite of the universal, is in the
%   angels, who are intellectual only.
solutio(st(i, 59, 1), 1, distinguo(voluntas_in_ratione_est, sensus(de_ratione_ut_est_universalium_contra_sensum), sensus(de_ratione_ut_discurrit_ab_intellectu_distincta))).
%   Ad 2: the name of the appetitive part is taken from desiring what is
%   not had, but the appetitive part extends to many other things.
solutio(st(i, 59, 1), 2, distinguo(appetitus_est_imperfecti, sensus(quantum_ad_nomen_sumptum_ab_appetendo_quae_non_habentur), sensus(quantum_ad_omnia_ad_quae_appetitiva_pars_se_extendit))).
%   Ad 3: the will is a moved mover as willing is a movement, the act of
%   the perfect, which nothing prevents in the angels.
solutio(st(i, 59, 1), 3, distinguo(voluntas_movens_motum_angeli, sensus(de_motu_qui_est_actus_perfecti), sensus(de_motu_qui_est_actus_imperfecti))).

st_cite(voluntas_in_ratione_est, 'ut dicit philosophus, in III de anima, voluntas in ratione est', 'as the Philosopher says (De Anima iii), the will is in the reason').
st_cite(in_angelis_non_ratio, 'sed in Angelis non est ratio, sed aliquid superius ratione; ergo in Angelis non est voluntas, sed aliquid superius voluntate', 'but in the angels there is no reason, but something higher than reason; therefore in the angels there is no will, but something higher than the will').
st_cite(voluntas_sub_appetitu, 'voluntas sub appetitu continetur, ut patet per philosophum, in III de anima', 'the will is comprised under the appetite, as is evident from the Philosopher (De Anima iii)').
st_cite(appetitus_est_imperfecti, 'sed appetitus est imperfecti, est enim eius quod nondum habetur', 'but the appetite is of the imperfect; for it is of what is not yet possessed').
st_cite(in_angelis_non_imperfectio, 'cum igitur in Angelis, maxime in beatis, non sit aliqua imperfectio, videtur quod non sit in eis voluntas', 'since, then, there is no imperfection in the angels, especially in the blessed ones, it seems that there is no will in them').
st_cite(voluntas_movens_motum_angeli, 'philosophus dicit, in III de anima, quod voluntas est movens motum, movetur enim ab appetibili intellecto', 'the Philosopher says (De Anima iii) that the will is a moved mover; for it is moved by the appetible object understood').
st_cite(angeli_immobiles, 'sed Angeli sunt immobiles; cum sint incorporei; ergo in Angelis non est voluntas', 'now the angels are immovable, since they are incorporeal; therefore there is no will in the angels').
st_cite(imago_trinitatis_secundum_voluntatem, 'Augustinus dicit, X Lib. de Trin., quod imago Trinitatis invenitur in mente secundum memoriam, intelligentiam et voluntatem', 'Augustine says (De Trin. x) that the image of the Trinity is found in the mind according to memory, understanding, and will').
st_cite(imago_dei_in_mente_angelica, 'imago autem Dei invenitur non solum in mente humana, sed etiam in mente angelica; cum etiam mens angelica sit capax Dei; ergo in Angelis est voluntas', 'but God\'s image is found not only in the mind of man, but also in the angelic mind, since it also is capable of knowing God; therefore there is will in the angels').
st_cite(haec_inclinatio_dicitur_voluntas, 'quaedam vero inclinantur ad bonum cum cognitione qua cognoscunt ipsam boni rationem; quod est proprium intellectus; ... sed quasi inclinata in ipsum universale bonum; et haec inclinatio dicitur voluntas', 'but some incline towards good, but with a knowledge whereby they perceive the aspect of goodness; and this belongs to the intellect; ... but as inclined to the universal good itself; and this inclination is termed will').
st_cite(angeli_cognoscunt_universalem_rationem_boni, 'unde cum Angeli per intellectum cognoscant ipsam universalem rationem boni, manifestum est quod in eis sit voluntas', 'accordingly, since the angels by their intellect know the universal aspect of goodness, it is manifest that there is a will in them').

%   ================================================================
%   a.2  Utrum in Angelis differat voluntas ab intellectu et natura.

conclusio(st(i, 59, 2), prop(e, voluntas_angeli, the_same_as_the_angel_s_nature)).
conclusio(st(i, 59, 2), prop(e, voluntas_angeli, the_same_as_the_angel_s_intellect)).

ratio(st(i, 59, 2), obj(1),
      [ inclinatio_ad_bonum_pertinet_ad_voluntatem - prop(a, voluntas_angeli, an_inclination_of_the_angel_to_its_good),
        angelus_inclinatur_per_naturam - prop(a, an_inclination_of_the_angel_to_its_good, the_same_as_the_angel_s_nature) ],
      prop(a, voluntas_angeli, the_same_as_the_angel_s_nature)).
ratio(st(i, 59, 2), obj(2),
      [ bonum_et_verum_non_realiter - prop(e, bonum_et_verum, differing_really),
        si_non_realiter_ergo_voluntas_intellectus - if(prop(e, bonum_et_verum, differing_really), prop(a, voluntas_angeli, the_same_as_the_angel_s_intellect)) ],
      prop(a, voluntas_angeli, the_same_as_the_angel_s_intellect)).
ratio(st(i, 59, 2), obj(3),
      [ verum_quoddam_bonum_scilicet_intellectus - prop(a, bonum_et_verum, related_as_common_and_proper),
        si_commune_et_proprium_ergo_voluntas_intellectus - if(prop(a, bonum_et_verum, related_as_common_and_proper), prop(a, voluntas_angeli, the_same_as_the_angel_s_intellect)) ],
      prop(a, voluntas_angeli, the_same_as_the_angel_s_intellect)).
ratio(st(i, 59, 2), sed_contra,
      [ voluntas_bonorum_tantum - prop(a, voluntas_angeli, of_goods_only),
        intellectus_bonorum_et_malorum - prop(e, of_goods_only, the_same_as_the_angel_s_intellect) ],
      prop(e, voluntas_angeli, the_same_as_the_angel_s_intellect)).
%   Whatever extends to what is outside a thing is not its essence; the
%   will of every creature extends to a good outside its essence, since
%   the infinite good is outside the essence of every creature.
ratio(st(i, 59, 2), respondeo,
      [ bonum_infinitum_extra_essentiam_creati - prop(a, voluntas_angeli, extending_to_a_good_outside_the_essence_of_the_willer),
        quidquid_se_extendit_extra_non_essentia - prop(e, extending_to_a_good_outside_the_essence_of_the_willer, the_same_as_the_angel_s_nature) ],
      prop(e, voluntas_angeli, the_same_as_the_angel_s_nature)).
%   The intellect extends to the outside thing by its being within the
%   knower; the will by tending to the exterior thing; these belong to
%   different powers.
ratio(st(i, 59, 2), respondeo(2),
      [ voluntas_tendit_in_rem_exteriorem - prop(a, voluntas_angeli, extending_to_the_exterior_thing_by_tending_to_it),
        alterius_virtutis_est - prop(e, extending_to_the_exterior_thing_by_tending_to_it, the_same_as_the_angel_s_intellect) ],
      prop(e, voluntas_angeli, the_same_as_the_angel_s_intellect)).
%   Ad 2: powers are diversified not by the material but by the formal
%   distinction of their objects; the diversity of the ratio of good and
%   true suffices.
ratio(st(i, 59, 2), ad(2),
      [ diversitas_rationis_boni_et_veri_sufficit - prop(a, intellectus_et_voluntas, diversified_by_the_formal_ratio_of_their_objects) ],
      prop(a, intellectus_et_voluntas, diversified_by_the_formal_ratio_of_their_objects)).
%   Ad 3: good and true are convertible in reality; yet the diversity of
%   their rationes suffices to diversify the powers.
ratio(st(i, 59, 2), ad(3),
      [ diversitas_rationum_sufficit - prop(a, intellectus_et_voluntas, diversified_by_the_formal_ratio_of_their_objects) ],
      prop(a, intellectus_et_voluntas, diversified_by_the_formal_ratio_of_their_objects)).

%   Ad 1: a natural body is inclined to its own being by its substantial
%   form, but to what is outside it by something added.
solutio(st(i, 59, 2), 1, distinguo(angelus_inclinatur_per_naturam, sensus(de_inclinatione_in_esse_suum), sensus(de_inclinatione_in_aliquid_exterius))).
solutio(st(i, 59, 2), 2, nego(si_non_realiter_ergo_voluntas_intellectus)).
solutio(st(i, 59, 2), 3, nego(si_commune_et_proprium_ergo_voluntas_intellectus)).

st_cite(inclinatio_ad_bonum_pertinet_ad_voluntatem, 'haec autem inclinatio ad bonum pertinet ad voluntatem; voluntas igitur Angeli non est aliud quam eius natura vel intellectus', 'now this inclination to good belongs to the will; therefore the angel\'s will is nothing else than his nature or his intellect').
st_cite(angelus_inclinatur_per_naturam, 'sed corpus naturale per suam formam inclinatur in suum finem, qui est eius bonum; ergo multo magis Angelus; ... ergo Angelus inclinatur in bonum per naturam suam, et per speciem intelligibilem', 'but a natural body is inclined through its form to its end, which is its good; much more then is the angel; ... therefore the angel is inclined to the good by his own nature, and by an intelligible species').
st_cite(bonum_et_verum_non_realiter, 'obiectum intellectus est verum, voluntatis autem bonum; bonum autem et verum non differunt realiter, sed secundum rationem tantum', 'the object of the intellect is the true, while the object of the will is the good; now the good and the true differ, not really but only logically').
st_cite(si_non_realiter_ergo_voluntas_intellectus, 'ergo voluntas et intellectus non differunt realiter', 'therefore will and intellect are not really different').
st_cite(verum_quoddam_bonum_scilicet_intellectus, 'sed bonum et verum videntur se habere sicut commune et proprium, nam verum est quoddam bonum, scilicet intellectus', 'but the good and the true seem to be mutually related as common to particular; for the true is a particular good, to wit, of the intellect').
st_cite(si_commune_et_proprium_ergo_voluntas_intellectus, 'distinctio communis et proprii non diversificat potentias, eadem enim potentia visiva est coloris et albedinis; ... ergo voluntas, cuius obiectum est bonum, non differt ab intellectu, cuius obiectum est verum', 'the distinction of common and particular does not differentiate the faculties; for the same power of sight perceives colour and whiteness; ... therefore the will, whose object is the good, does not differ from the intellect, whose object is the true').
st_cite(voluntas_bonorum_tantum, 'voluntas in Angelis est bonorum tantum', 'the will in the angels regards good things only').
st_cite(intellectus_bonorum_et_malorum, 'intellectus autem est bonorum et malorum, cognoscunt enim utrumque; ergo voluntas in Angelis est aliud quam eius intellectus', 'while their intellect regards both good and bad things, for they know both; therefore the will of the angels is distinct from their intellect').
st_cite(bonum_infinitum_extra_essentiam_creati, 'voluntas autem habet inclinationem in bonum naturaliter; unde ibi solum est idem essentia et voluntas, ubi totaliter bonum continetur in essentia volentis; scilicet in Deo; ... quod de nulla creatura potest dici; cum bonum infinitum sit extra essentiam cuiuslibet creati', 'now the will has a natural inclination for the good; consequently there alone are essence and will identified where all good is contained within the essence of him who wills; that is to say, in God; ... and this cannot be said of any creature, because infinite goodness is outside the essence of any created thing').
st_cite(quidquid_se_extendit_extra_non_essentia, 'natura vel essentia alicuius rei intra ipsam rem comprehenditur, quidquid ergo se extendit ad id quod est extra rem, non est rei essentia', 'the nature or the essence of a thing is completed within it; whatever, then, extends beyond it, is not its essence').
st_cite(voluntas_tendit_in_rem_exteriorem, 'voluntas vero se extendit in id quod extra se est, secundum quod quadam inclinatione quodammodo tendit in rem exteriorem', 'but the will goes out to what is beyond it, according as by a kind of inclination it tends, in a manner, to what is outside it').
st_cite(alterius_virtutis_est, 'nam cognitio fit per hoc quod cognitum est in cognoscente; ... alterius autem virtutis est, quod aliquid habeat in se quod est extra se, et quod ipsum tendat in rem exteriorem; et ideo oportet quod in qualibet creatura sit aliud intellectus et voluntas', 'for knowledge comes about in so far as the object known is within the knower; ... now it belongs to one faculty to have within itself something which is outside it, and to another faculty to tend to what is outside it; consequently in every creature the intellect and the will must necessarily be different').
st_cite(diversitas_rationis_boni_et_veri_sufficit, 'potentiae non diversificantur secundum materialem distinctionem obiectorum, sed secundum formalem distinctionem, quae attenditur secundum rationem obiecti; et ideo diversitas secundum rationem boni et veri, sufficit ad diversitatem intellectus et voluntatis', 'the faculties are not differentiated by the material distinction of their objects, but according to their formal distinction, which is taken from the nature of the object as such; consequently the diversity derived from the notion of good and true suffices for the difference of intellect from will').
st_cite(diversitas_rationum_sufficit, 'quia bonum et verum convertuntur secundum rem, inde est quod et bonum ab intellectu intelligitur sub ratione veri, et verum a voluntate appetitur sub ratione boni; sed tamen diversitas rationum ad diversificandum potentias sufficit', 'because the good and the true are really convertible, it follows that the good is apprehended by the intellect as something true; while the true is desired by the will as something good; nevertheless, the diversity of the aspects under which these are apprehended is sufficient for diversifying the faculties').

%   ================================================================
%   a.3  Utrum in Angelis sit liberum arbitrium.

conclusio(st(i, 59, 3), prop(a, angel, having_free_choice)).
conclusio(st(i, 59, 3), prop(a, angel, having_free_choice_more_excellently_than_men)).

ratio(st(i, 59, 3), obj(1),
      [ actus_liberi_arbitrii_eligere - prop(a, having_free_choice, choosing),
        electio_appetitus_praeconsiliati - prop(a, choosing, inquiring_by_counsel),
        angeli_non_cognoscunt_inquirendo - prop(e, angel, inquiring_by_counsel) ],
      prop(e, angel, having_free_choice)).
ratio(st(i, 59, 3), obj(2),
      [ intellectus_angeli_non_ad_utrumlibet - prop(e, angel, having_an_intellect_related_indifferently_to_either_in_natural_intelligibles),
        si_non_intellectus_ergo_nec_appetitus - if(prop(e, angel, having_an_intellect_related_indifferently_to_either_in_natural_intelligibles), prop(e, angel, having_free_choice)) ],
      prop(e, angel, having_free_choice)).
ratio(st(i, 59, 3), obj(3),
      [ naturalia_secundum_magis_et_minus - prop(a, natural_to_the_angels, admitting_more_and_less),
        liberum_arbitrium_non_magis_et_minus - prop(e, liberum_arbitrium, admitting_more_and_less),
        si_non_naturale_ergo_non_in_angelis - if(prop(e, liberum_arbitrium, natural_to_the_angels), prop(e, angel, having_free_choice)) ],
      prop(e, angel, having_free_choice)).
ratio(st(i, 59, 3), sed_contra,
      [ libertas_ad_dignitatem_hominis - if(prop(a, homines, having_free_choice), prop(a, angel, having_free_choice)),
        libertas_arbitrii_in_hominibus - prop(a, homines, having_free_choice) ],
      prop(a, angel, having_free_choice)).
%   Only what has intellect can act by free judgment, knowing the
%   universal ratio of good, from which it can judge this or that to be
%   good; so wherever there is intellect, there is free choice.
ratio(st(i, 59, 3), respondeo,
      [ ubicumque_intellectus_liberum_arbitrium - prop(a, having_an_intellect, having_free_choice),
        angeli_intellectum_habent - prop(a, angel, having_an_intellect) ],
      prop(a, angel, having_free_choice)).
ratio(st(i, 59, 3), respondeo(2),
      [ excellentius_quam_in_hominibus - prop(a, angel, having_free_choice_more_excellently_than_men) ],
      prop(a, angel, having_free_choice_more_excellently_than_men)).
%   Ad 2: it is no imperfection in the angel to have a will not
%   determined as to what is below it, though it would be as to what is
%   above it.
ratio(st(i, 59, 3), ad(2),
      [ non_pertinet_ad_imperfectionem - prop(a, angel, having_a_will_undetermined_to_what_is_below_it_without_imperfection) ],
      prop(a, angel, having_a_will_undetermined_to_what_is_below_it_without_imperfection)).
%   Ad 3: free choice is in the higher angels in a nobler way than in the
%   lower, as is the judgment of the intellect.
ratio(st(i, 59, 3), ad(3),
      [ nobiliori_modo_in_superioribus - prop(a, liberum_arbitrium, in_the_higher_angels_more_nobly_than_in_the_lower),
        quod_nobilius_et_minus_nobiliter - prop(a, in_the_higher_angels_more_nobly_than_in_the_lower, admitting_more_and_less) ],
      prop(a, liberum_arbitrium, admitting_more_and_less)).

%   Ad 1: the Philosopher speaks of choice as it is in man; in the angels
%   there is choice, not with the inquiring deliberation of counsel, but
%   by the sudden acceptance of truth.
solutio(st(i, 59, 3), 1, distinguo(electio_appetitus_praeconsiliati, sensus(de_electione_secundum_quod_est_hominis), sensus(de_electione_per_subitam_acceptionem_veritatis))).
solutio(st(i, 59, 3), 2, nego(si_non_intellectus_ergo_nec_appetitus)).
%   Ad 3: liberty, as it is the removal of coercion, admits no more and
%   less; but free choice is nobler in the higher angels.
solutio(st(i, 59, 3), 3, distinguo(liberum_arbitrium_non_magis_et_minus, sensus(secundum_quod_libertas_est_remotio_coactionis), sensus(secundum_nobilitatem_modi_sicut_iudicium_intellectus))).

st_cite(actus_liberi_arbitrii_eligere, 'actus enim liberi arbitrii est eligere', 'for the act of free-will is to choose').
st_cite(electio_appetitus_praeconsiliati, 'electio sit appetitus praeconsiliati, consilium autem est inquisitio quaedam ut dicitur in III Ethic.', 'choice is the desire of something after taking counsel, and counsel is a kind of inquiry, as stated in Ethic. iii').
st_cite(angeli_non_cognoscunt_inquirendo, 'Angeli autem non cognoscunt inquirendo, quia hoc pertinet ad discursum rationis; ergo videtur quod in Angelis non sit liberum arbitrium', 'but the angels do not apprehend by inquiring, for this belongs to the discursive faculty of reason; therefore it appears that there is no free-will in the angels').
st_cite(intellectus_angeli_non_ad_utrumlibet, 'sed ex parte intellectus non est aliquid se habens ad utrumlibet in Angelis, quia intellectus eorum non fallitur in naturalibus intelligibilibus, ut dictum est', 'but on the part of the intellect there is nothing indifferent in the angels, because, as was observed already, their intellect is not deceived as to things which are naturally intelligible to them').
st_cite(si_non_intellectus_ergo_nec_appetitus, 'liberum arbitrium se habet ad utrumlibet; ... ergo nec ex parte appetitus liberum arbitrium in eis esse potest', 'free-will implies indifference; ... therefore neither can there be free-will on the part of their appetitive faculty').
st_cite(naturalia_secundum_magis_et_minus, 'ea quae sunt naturalia in Angelis, conveniunt eis secundum magis et minus, quia in superioribus Angelis natura intellectualis est perfectior quam in inferioribus', 'the natural endowments of the angels belong to them according to degrees of more or less; because in the higher angels the intellectual nature is more perfect than in the lower').
st_cite(liberum_arbitrium_non_magis_et_minus, 'liberum autem arbitrium non recipit magis et minus', 'but the free-will does not admit of degrees').
st_cite(si_non_naturale_ergo_non_in_angelis, '(implicitum:) si liberum arbitrium non sit de naturalibus Angelorum; ... ergo in Angelis non est liberum arbitrium', '(implicit:) if free-will is not among the natural endowments of the angels; ... therefore there is no free-will in them').
st_cite(libertas_ad_dignitatem_hominis, 'libertas arbitrii ad dignitatem hominis pertinet; sed Angeli digniores sunt hominibus; ergo libertas arbitrii, cum sit in hominibus, multo magis est in Angelis', 'free-will is part of man\'s dignity; but the angels\' dignity surpasses that of men; therefore, since free-will is in men, with much more reason is it in the angels').
st_cite(libertas_arbitrii_in_hominibus, '(implicitum:) libertas arbitrii est in hominibus', '(implicit:) free-will is in men').
st_cite(ubicumque_intellectus_liberum_arbitrium, 'sed solum id quod habet intellectum, potest agere iudicio libero, inquantum cognoscit universalem rationem boni, ex qua potest iudicare hoc vel illud esse bonum; unde ubicumque est intellectus, est liberum arbitrium', 'but only an intellectual being can act with a judgment which is free, in so far as it apprehends the common note of goodness; from which it can judge this or the other thing to be good; consequently, wherever there is intellect, there is free-will').
st_cite(angeli_intellectum_habent, '(implicitum:) Angeli intellectum habent; ... et sic patet liberum arbitrium esse in Angelis', '(implicit:) the angels have intellect; ... and so it is manifest that there is free-will in the angels').
st_cite(excellentius_quam_in_hominibus, 'et sic patet liberum arbitrium esse in Angelis etiam excellentius quam in hominibus, sicut et intellectum', 'it is manifest that just as there is intellect, so is there free-will in the angels, and in a higher degree of perfection than in man').
st_cite(non_pertinet_ad_imperfectionem, 'non autem dependet perfectio rei ex omni re ad quam inclinatur, sed solum ex superiori; et ideo non pertinet ad imperfectionem Angeli, si non habet voluntatem determinatam respectu eorum quae infra ipsum sunt; pertineret autem ad imperfectionem eius, si indeterminate se haberet ad illud quod supra ipsum est', 'but the perfection of a thing does not depend on everything to which it is inclined, but only on that which is higher than it; therefore it does not argue imperfection in an angel if his will be not determined with regard to things beneath him; but it would argue imperfection in him, were he to be indeterminate to what is above him').
st_cite(nobiliori_modo_in_superioribus, 'liberum arbitrium nobiliori modo est in superioribus Angelis, quam in inferioribus, sicut et iudicium intellectus', 'free-will exists in a nobler manner in the higher angels than it does in the lower, as also does the judgment of the intellect').
st_cite(quod_nobilius_et_minus_nobiliter, '(implicitum:) quod nobiliori modo est in quibusdam quam in aliis, secundum magis et minus convenit', '(implicit:) what is in some in a nobler manner than in others belongs to them by more and less').

%   ================================================================
%   a.4  Utrum in Angelis sit irascibilis et concupiscibilis.

conclusio(st(i, 59, 4), prop(e, angel, having_an_irascible_and_a_concupiscible)).

ratio(st(i, 59, 4), obj(1),
      [ in_daemonibus_furor_et_concupiscentia - prop(a, daemones, having_fury_and_concupiscence),
        daemones_eiusdem_naturae - if(prop(a, daemones, having_fury_and_concupiscence), prop(a, angel, having_an_irascible_and_a_concupiscible)) ],
      prop(a, angel, having_an_irascible_and_a_concupiscible)).
ratio(st(i, 59, 4), obj(2),
      [ amor_gaudium_ira_spes_timor - prop(a, having_love_joy_anger_hope_and_fear, having_an_irascible_and_a_concupiscible),
        haec_attribuuntur_angelis - prop(a, angel, having_love_joy_anger_hope_and_fear) ],
      prop(a, angel, having_an_irascible_and_a_concupiscible)).
ratio(st(i, 59, 4), obj(3),
      [ virtutes_in_irascibili_et_concupiscibili - prop(a, having_charity_temperance_hope_and_fortitude, having_an_irascible_and_a_concupiscible),
        virtutes_hae_in_angelis - prop(a, angel, having_charity_temperance_hope_and_fortitude) ],
      prop(a, angel, having_an_irascible_and_a_concupiscible)).
ratio(st(i, 59, 4), sed_contra,
      [ irascibilis_in_parte_sensitiva - prop(a, having_an_irascible_and_a_concupiscible, having_sensitive_powers),
        pars_sensitiva_non_in_angelis - prop(e, angel, having_sensitive_powers) ],
      prop(e, angel, having_an_irascible_and_a_concupiscible)).
%   Powers are distinguished by the formal ratio of their object; the
%   object of the intellectual appetite is the good under its common
%   ratio, so it is not divided by particular goods; and in the angels
%   there is only intellectual appetite.
ratio(st(i, 59, 4), respondeo,
      [ in_angelis_non_nisi_appetitus_intellectivus - prop(a, angel, having_only_an_intellectual_appetite),
        appetitus_intellectivus_non_dividitur - prop(e, having_only_an_intellectual_appetite, having_an_irascible_and_a_concupiscible) ],
      prop(e, angel, having_an_irascible_and_a_concupiscible)).
%   Ad 1: fury and concupiscence are said of the demons metaphorically,
%   as anger is sometimes ascribed to God, by likeness of effect.
ratio(st(i, 59, 4), ad(1),
      [ furor_metaphorice_in_daemonibus - prop(a, daemones, having_fury_and_concupiscence_only_metaphorically) ],
      prop(a, daemones, having_fury_and_concupiscence_only_metaphorically)).
%   Ad 3: charity and hope as virtues are in the will; temperance and
%   fortitude are said of the angels as they temper and execute their
%   will by the divine will, which is all done by the will.
ratio(st(i, 59, 4), ad(3),
      [ quod_totum_fit_per_voluntatem - prop(o, having_charity_temperance_hope_and_fortitude, having_an_irascible_and_a_concupiscible) ],
      prop(o, having_charity_temperance_hope_and_fortitude, having_an_irascible_and_a_concupiscible)).

solutio(st(i, 59, 4), 1, distinguo(daemones_eiusdem_naturae, sensus(de_furore_et_concupiscentia_proprie_dictis), sensus(de_furore_et_concupiscentia_metaphorice_dictis))).
%   Ad 2: love and joy as passions are in the concupiscible, but as
%   naming a simple act of the will they are in the intellectual part;
%   nothing of these is said of the angels as passion.
solutio(st(i, 59, 4), 2, distinguo(amor_gaudium_ira_spes_timor, sensus(secundum_quod_sunt_passiones), sensus(secundum_quod_nominant_simplicem_voluntatis_actum))).
solutio(st(i, 59, 4), 3, nego(virtutes_in_irascibili_et_concupiscibili)).

st_cite(in_daemonibus_furor_et_concupiscentia, 'dicit enim Dionysius, IV cap. de Div. Nom., quod in Daemonibus est furor irrationabilis et concupiscentia amens', 'for Dionysius says (Div. Nom. iv) that in the demons there is unreasonable fury and wild concupiscence').
st_cite(daemones_eiusdem_naturae, 'sed Daemones eiusdem naturae sunt cum Angelis, quia peccatum non mutavit in eis naturam; ergo in Angelis est irascibilis et concupiscibilis', 'yet the demons are of the same nature as the angels; for sin has not altered their nature; therefore there is an irascible and a concupiscible faculty in the angels').
st_cite(amor_gaudium_ira_spes_timor, 'amor et gaudium in concupiscibili sunt; ira vero, spes et timor in irascibili', 'love and joy are in the concupiscible; while anger, hope, and fear are in the irascible part').
st_cite(haec_attribuuntur_angelis, 'sed haec attribuuntur Angelis bonis et malis in Scripturis; ergo in Angelis est irascibilis et concupiscibilis', 'but in the Sacred Scriptures these things are attributed both to the good and to the wicked angels; therefore there is an irascible and a concupiscible faculty in the angels').
st_cite(virtutes_in_irascibili_et_concupiscibili, 'virtutes quaedam dicuntur esse in irascibili et concupiscibili; sicut caritas et temperantia videntur esse in concupiscibili, spes autem et fortitudo in irascibili', 'some virtues are said to reside in the irascible appetite and some in the concupiscible: thus charity and temperance would appear to be in the concupiscible, while hope and fortitude are in the irascible').
st_cite(virtutes_hae_in_angelis, 'sed virtutes hae sunt in Angelis; ergo in Angelis est concupiscibilis et irascibilis', 'but these virtues are in the angels; therefore there is both a concupiscible and an irascible appetite in the angels').
st_cite(irascibilis_in_parte_sensitiva, 'philosophus dicit, in III de anima, quod irascibilis et concupiscibilis sunt in parte sensitiva', 'the Philosopher says (De Anima iii) that the irascible and concupiscible are in the sensitive part').
st_cite(pars_sensitiva_non_in_angelis, 'quae non est in Angelis; ergo in eis non est irascibilis et concupiscibilis', 'which does not exist in angels; consequently there is no irascible or concupiscible appetite in them').
st_cite(in_angelis_non_nisi_appetitus_intellectivus, 'unde, cum in Angelis non sit nisi appetitus intellectivus, eorum appetitus non distinguitur per irascibilem et concupiscibilem, sed remanet indivisus; et vocatur voluntas', 'hence, since there exists only an intellectual appetite in the angels, their appetite is not differentiated into irascible and concupiscible, but remains undivided; and it is called the will').
st_cite(appetitus_intellectivus_non_dividitur, 'manifestum est autem ex dictis quod obiectum appetitus intellectivi, qui voluntas dicitur, est bonum secundum communem boni rationem; ... unde in parte intellectiva appetitus non dividitur secundum distinctionem aliquorum particularium bonorum', 'now it is clear from what has been said that the object of the intellective appetite, otherwise known as the will, is good according to the common aspect of goodness; ... hence in the intellective part the appetite is not differentiated according to the distinction of some particular goods').
st_cite(furor_metaphorice_in_daemonibus, 'furor et concupiscentia metaphorice dicuntur esse in Daemonibus, sicut et ira quandoque Deo attribuitur, propter similitudinem effectus', 'fury and concupiscence are metaphorically said to be in the demons, as anger is sometimes attributed to God; on account of the resemblance in the effect').
st_cite(quod_totum_fit_per_voluntatem, 'caritas, secundum quod est virtus, non est in concupiscibili, sed in voluntate; ... sed temperantia in eis dicitur, secundum quod moderate suam voluntatem exhibent secundum regulam divinae voluntatis; et fortitudo in eis dicitur, secundum quod voluntatem divinam firmiter exequuntur; quod totum fit per voluntatem; et non per irascibilem et concupiscibilem', 'charity, as a virtue, is not in the concupiscible faculty, but in the will; ... but temperance is ascribed to them according as in moderation they display their will in accordance with the Divine will; and fortitude is likewise ascribed to them, in so far as they firmly carry out the Divine will; all of which is done by their will, and not by the irascible or concupiscible faculty').
