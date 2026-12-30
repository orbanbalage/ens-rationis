/*  summa/prima_pars/q035.pl -- I q.35, De imagine: the arguments of
    the two articles.

    An image requires likeness in species, or at least in a sign of the
    species, and origin: an egg is not the image of another egg, because
    it is not expressed from it.  What imports procession or origin in
    God is personal, so "Image" is a personal name (a.1).  The Son
    proceeds as Word, of whose ratio is likeness in species to that from
    which it proceeds; this is not of the ratio of love, though it
    belongs to the Love who is the Holy Ghost as divine love: so, as the
    Holy Ghost receives the Father's nature yet is not called born, He
    receives a like species yet is not called image, and "Image" is
    proper to the Son (a.2).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum imago in divinis dicatur personaliter.

conclusio(st(i, 35, 1), prop(a, nomen_imaginis, a_personal_name_in_god)).

ratio(st(i, 35, 1), obj(1),
      [ una_divinitas_et_imago - prop(a, nomen_imaginis, said_of_the_one_divinity_of_the_trinity),
        divinitas_essentialiter - prop(e, said_of_the_one_divinity_of_the_trinity, a_personal_name_in_god) ],
      prop(e, nomen_imaginis, a_personal_name_in_god)).
ratio(st(i, 35, 1), obj(2),
      [ imago_species_indifferens - prop(a, nomen_imaginis, signifying_the_species_or_form_of_a_thing),
        species_essentialiter - prop(e, signifying_the_species_or_form_of_a_thing, a_personal_name_in_god) ],
      prop(e, nomen_imaginis, a_personal_name_in_god)).
ratio(st(i, 35, 1), obj(3),
      [ ab_imitando_dicitur - prop(a, nomen_imaginis, taken_from_imitation),
        imitatio_prius_et_posterius - prop(e, taken_from_imitation, a_personal_name_in_god) ],
      prop(e, nomen_imaginis, a_personal_name_in_god)).
ratio(st(i, 35, 1), sed_contra,
      [ absurdum_imaginem_ad_se - prop(a, nomen_imaginis, said_relatively_in_god),
        et_sic_personale - prop(a, said_relatively_in_god, a_personal_name_in_god) ],
      prop(a, nomen_imaginis, a_personal_name_in_god)).
%   An image requires likeness in species and origin: that a thing
%   proceed from another like it in species; what imports procession or
%   origin in God is personal.
ratio(st(i, 35, 1), respondeo,
      [ requiritur_origo - prop(a, nomen_imaginis, implying_procession_from_another_like_it_in_species),
        originem_important_personalia - prop(a, implying_procession_from_another_like_it_in_species, a_personal_name_in_god) ],
      prop(a, nomen_imaginis, a_personal_name_in_god)).

%   Ad 1: an image is properly what proceeds in likeness of another;
%   that in whose likeness it proceeds is properly the exemplar,
%   improperly the image, as Augustine uses it here.
solutio(st(i, 35, 1), 1, distinguo(una_divinitas_et_imago, sensus(improprie_prout_imago_pro_exemplari_sumitur), sensus(proprie_prout_imago_est_quod_procedit_ad_similitudinem_alterius))).
%   Ad 2: "species" in Hilary's definition implies a form derived in
%   one thing from another.
solutio(st(i, 35, 1), 2, distinguo(species_essentialiter, sensus(de_specie_absolute_sumpta), sensus(de_specie_prout_importat_formam_deductam_in_aliquo_ab_alio))).
%   Ad 3: imitation in the divine persons signifies not posteriority
%   but only assimilation.
solutio(st(i, 35, 1), 3, distinguo(imitatio_prius_et_posterius, sensus(si_imitatio_posterioritatem_significaret), sensus(cum_imitatio_in_divinis_solam_assimilationem_significet))).

st_cite(una_divinitas_et_imago, 'dicit enim Augustinus, in libro de fide ad Petrum, una est sanctae Trinitatis divinitas et imago, ad quam factus est homo', 'Augustine says (Fulgentius, De Fide ad Petrum i): the Godhead of the Holy Trinity and the Image whereunto man is made are one').
st_cite(divinitas_essentialiter, '(implicitum:) quod de una divinitate Trinitatis dicitur, essentialiter dicitur; igitur imago dicitur essentialiter, et non personaliter', '(implied:) what is said of the one Godhead of the Trinity is said essentially; therefore Image is said essentially, and not personally').
st_cite(imago_species_indifferens, 'Hilarius dicit, in libro de Synod., quod imago est eius rei ad quam imaginatur, species indifferens', 'Hilary says (De Synod.): an image is a like species of that which it represents').
st_cite(species_essentialiter, 'sed species, sive forma, in divinis dicitur essentialiter; ergo et imago', 'but species or form is said of God essentially; therefore so also is Image').
st_cite(ab_imitando_dicitur, 'imago ab imitando dicitur', 'Image is derived from imitation').
st_cite(imitatio_prius_et_posterius, 'in quo importatur prius et posterius; sed in divinis personis nihil est prius et posterius; ergo imago non potest esse nomen personale in divinis', 'which implies before and after; but in the divine persons there is no before and after; therefore Image cannot be a personal name in God').
st_cite(absurdum_imaginem_ad_se, 'dicit Augustinus, quid est absurdius quam imaginem ad se dici? Ergo imago in divinis relative dicitur', 'Augustine says (De Trin. vii, 1): what is more absurd than to say that an image is referred to itself? Therefore the Image in God is a relative term').
st_cite(et_sic_personale, 'et sic est nomen personale', 'and is thus a personal name').
st_cite(requiritur_origo, 'requiritur ad rationem imaginis origo, quia, ut Augustinus dicit, unum ovum non est imago alterius, quia non est de illo expressum; ad hoc ergo quod vere aliquid sit imago, requiritur quod ex alio procedat simile ei in specie, vel saltem in signo speciei', 'for the notion of an image, origin is required; because, as Augustine says (Qq. lxxxiii, qu. 74): one egg is not the image of another, because it is not derived from it; therefore for a true image it is required that one proceeds from another like to it in species, or at least in specific sign').
st_cite(originem_important_personalia, 'ea vero quae processionem sive originem important in divinis, sunt personalia; unde hoc nomen imago est nomen personale', 'whatever imports procession or origin in God, belongs to the persons; hence the name Image is a personal name').

%   ================================================================
%   a.2  Utrum nomen imaginis sit proprium filio.

conclusio(st(i, 35, 2), prop(a, nomen_imaginis, proper_to_the_son)).
conclusio(st(i, 35, 2), prop(e, spiritus_sanctus, an_image_in_god)).

ratio(st(i, 35, 2), obj(1),
      [ spiritus_imago_filii - prop(a, spiritus_sanctus, an_image_in_god),
        non_proprium_filii_imago - if(prop(a, spiritus_sanctus, an_image_in_god), prop(e, nomen_imaginis, proper_to_the_son)) ],
      prop(e, nomen_imaginis, proper_to_the_son)).
ratio(st(i, 35, 2), obj(2),
      [ procedit_secundum_similitudinem - prop(a, spiritus_sanctus, proceeding_from_another_by_way_of_likeness),
        similitudo_cum_expressione - prop(a, proceeding_from_another_by_way_of_likeness, an_image_in_god),
        ita_non_proprium_filii - if(prop(a, spiritus_sanctus, an_image_in_god), prop(e, nomen_imaginis, proper_to_the_son)) ],
      prop(e, nomen_imaginis, proper_to_the_son)).
ratio(st(i, 35, 2), obj(3),
      [ vir_imago_dei - prop(a, man, called_the_image_of_god),
        ergo_non_proprium_filio - if(prop(a, man, called_the_image_of_god), prop(e, nomen_imaginis, proper_to_the_son)) ],
      prop(e, nomen_imaginis, proper_to_the_son)).
ratio(st(i, 35, 2), sed_contra,
      [ solus_filius_imago - prop(a, nomen_imaginis, proper_to_the_son) ],
      prop(a, nomen_imaginis, proper_to_the_son)).
%   The Son proceeds as Word, of whose ratio is likeness in species to
%   that from which it proceeds.
ratio(st(i, 35, 2), respondeo,
      [ filius_procedit_ut_verbum - prop(a, nomen_imaginis, signifying_a_likeness_in_species_of_the_ratio_of_the_procession),
        de_ratione_verbi_similitudo - prop(a, signifying_a_likeness_in_species_of_the_ratio_of_the_procession, proper_to_the_son) ],
      prop(a, nomen_imaginis, proper_to_the_son)).
%   As the Holy Ghost receives the Father's nature yet is not called
%   born, so He receives a like species yet is not called image: He
%   proceeds as love, of whose ratio likeness in species is not.
ratio(st(i, 35, 2), respondeo(2),
      [ spiritus_procedit_ut_amor - prop(a, spiritus_sanctus, proceeding_as_love_of_whose_ratio_likeness_in_species_is_not),
        non_dicitur_imago - prop(e, proceeding_as_love_of_whose_ratio_likeness_in_species_is_not, an_image_in_god) ],
      prop(e, spiritus_sanctus, an_image_in_god)).

%   Ad 1: Damascene and the other Greek doctors use "image" for perfect
%   likeness.
solutio(st(i, 35, 2), 1, distinguo(spiritus_imago_filii, sensus(prout_imago_pro_perfecta_similitudine_sumitur), sensus(proprie_prout_imago_procedit_ut_verbum_simile_in_specie))).
%   Ad 2: though the Holy Ghost is like the Father and the Son, it does
%   not follow that He is image, for the reason given.
solutio(st(i, 35, 2), 2, distinguo(similitudo_cum_expressione, sensus(si_similitudo_speciei_sit_de_ratione_processionis_ut_in_verbo), sensus(si_similitudo_conveniat_processioni_non_ex_eius_ratione_ut_in_amore))).
%   Ad 3: an image is in a thing of the same nature in species, as the
%   king's in his son, or of another nature, as the king's on a coin;
%   in the second way man is God's image, and so is said to be "to the
%   image", while the Son is the perfect image of the Father.
solutio(st(i, 35, 2), 3, distinguo(vir_imago_dei, sensus(ut_imago_in_re_alterius_naturae_unde_homo_dicitur_ad_imaginem), sensus(ut_imago_in_re_eiusdem_naturae_sicut_filius_est_imago_patris))).

st_cite(spiritus_imago_filii, 'ut dicit Damascenus, spiritus sanctus est imago filii', 'as Damascene says (De Fide Orth. i, 18), the Holy Ghost is the Image of the Son').
st_cite(non_proprium_filii_imago, 'non est ergo proprium filii', 'therefore Image does not belong to the Son alone').
st_cite(procedit_secundum_similitudinem, 'sed hoc convenit spiritui sancto, procedit enim ab alio secundum modum similitudinis', 'and this belongs to the Holy Ghost, Who proceeds from another by way of similitude').
st_cite(similitudo_cum_expressione, 'de ratione imaginis est similitudo cum expressione, ut Augustinus dicit, in libro octoginta trium quaest.', 'similitude in expression belongs to the nature of an image, as Augustine says (Qq. lxxxiii, qu. 74)').
st_cite(ita_non_proprium_filii, 'ergo spiritus sanctus est imago; et ita non est proprium filii quod sit imago', 'therefore the Holy Ghost is an Image; and so to be Image does not belong to the Son alone').
st_cite(vir_imago_dei, 'homo etiam dicitur imago Dei, secundum illud I ad Cor. XI, vir non debet velare caput suum, quoniam imago et gloria Dei est', 'man is also called the image of God, according to 1 Cor. 11:7: the man ought not to cover his head, for he is the image and the glory of God').
st_cite(ergo_non_proprium_filio, 'ergo non est proprium filio', 'therefore Image does not belong to the Son alone').
st_cite(solus_filius_imago, 'Augustinus dicit, VI de Trin., quod solus filius est imago patris', 'Augustine says (De Trin. vi, 2): the Son alone is the Image of the Father').
st_cite(filius_procedit_ut_verbum, '(implicitum, ex a.1:) ad rationem imaginis requiritur quod ex alio procedat simile ei in specie; et hoc ut de ratione processionis, nam spiritus sanctus, licet accipiat speciem similem patris, non dicitur imago', '(implied, from a.1:) for an image it is required that one proceed from another like to it in species, and this as belonging to the nature of the procession; for the Holy Ghost, although He receives the likeness of the Father, is not called the Image').
st_cite(de_ratione_verbi_similitudo, 'quia filius procedit ut verbum, de cuius ratione est similitudo speciei ad id a quo procedit; non autem de ratione amoris; unde doctores Latini soli filio attribuunt nomen imaginis', 'because the Son proceeds as word, and it is essential to word to be like in species to that whence it proceeds; whereas this does not essentially belong to love; hence the Latin Doctors attribute the name Image to the Son alone').
st_cite(spiritus_procedit_ut_amor, 'sicut spiritus sanctus, quamvis sua processione accipiat naturam patris, sicut et filius, non tamen dicitur natus; ita, licet accipiat speciem similem patris, non dicitur imago; de cuius ratione est similitudo speciei ad id a quo procedit; non autem de ratione amoris; quamvis hoc conveniat amori qui est spiritus sanctus, inquantum est amor divinus', 'as the Holy Ghost, although by His procession He receives the nature of the Father, as the Son also receives it, nevertheless is not said to be born; so, although He receives the likeness of the Father, He is not called the Image; whereas this does not essentially belong to love, although it may belong to that love which is the Holy Ghost, inasmuch as He is the divine love').
st_cite(non_dicitur_imago, 'ita, licet accipiat speciem similem patris, non dicitur imago', 'so, although He receives the likeness of the Father, He is not called the Image').
