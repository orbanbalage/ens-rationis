/*  summa/prima_pars/q075.pl -- I q.75, De homine, qui ex spirituali
    et corporali substantia componitur, et primo, quantum ad essentiam
    animae: the arguments of the seven articles.

    No body is the first principle of life, so the soul is not a body
    but the act of a body (a.1); the intellect knows the natures of all
    bodies and has an operation of its own in which the body does not
    share, so the human soul is incorporeal and subsistent (a.2); every
    operation of the sensitive soul is of the composite, so the souls of
    brutes are not subsistent (a.3); sensing is an operation of man that
    is not of the soul alone, so man is not a soul only but a composite
    of soul and body (a.4); the soul is the form of a body, and the
    intellectual soul receives forms absolutely, so the soul is not
    composed of matter and form (a.5); a subsistent form cannot cease to
    be, so the human soul is incorruptible (a.6); and incorporeal
    substances cannot differ in number without differing in species, so
    the soul and the angel are not of one species (a.7).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum anima sit corpus.

conclusio(st(i, 75, 1), prop(e, soul, body)).
conclusio(st(i, 75, 1), prop(a, soul, an_act_of_a_body)).

ratio(st(i, 75, 1), obj(1),
      [ omne_movens_motum_corpus - prop(a, a_mover_that_is_moved, body),
        anima_movens_mota - prop(a, soul, a_mover_that_is_moved) ],
      prop(a, soul, body)).
ratio(st(i, 75, 1), obj(2),
      [ non_similitudo_corporis_ad_incorporeum - prop(a, a_knower_of_corporeal_things, body),
        anima_cognoscit_corporalia - prop(a, soul, a_knower_of_corporeal_things) ],
      prop(a, soul, body)).
ratio(st(i, 75, 1), obj(3),
      [ contactus_non_nisi_corporum - prop(a, touching_what_it_moves, body),
        anima_movet_corpus_per_contactum - prop(a, soul, touching_what_it_moves) ],
      prop(a, soul, body)).
ratio(st(i, 75, 1), sed_contra,
      [ omne_corpus_mole_diffunditur - prop(e, not_occupying_space_by_its_bulk, body),
        anima_mole_non_diffunditur - prop(a, soul, not_occupying_space_by_its_bulk) ],
      prop(e, soul, body)).
%   Not every principle of vital action is a soul, but the first
%   principle of life; and no body is that, since to be a principle of
%   life belongs to a body not as body but as such a body, which it has
%   from a principle called its act.
ratio(st(i, 75, 1), respondeo(1),
      [ nullum_corpus_primum_principium_vitae - prop(e, a_first_principle_of_life, body),
        primum_principium_vitae_anima - prop(a, soul, a_first_principle_of_life) ],
      prop(e, soul, body)).
ratio(st(i, 75, 1), respondeo(2),
      [ quod_est_actu_tale_habet_ab_actu - prop(a, a_first_principle_of_life, an_act_of_a_body),
        anima_quae_est_primum_principium_vitae - prop(a, soul, a_first_principle_of_life) ],
      prop(a, soul, an_act_of_a_body)).
%   Ad 2: the likeness of the thing known need be in the knower only
%   potentially, as colour is in the pupil; so the soul knows bodies
%   by being in potency to their likenesses, and is not a body.
ratio(st(i, 75, 1), ad(2),
      [ anima_in_potentia_ad_similitudines - prop(a, soul, in_potency_to_the_likenesses_of_corporeal_things),
        quod_in_potentia_ad_similitudines_cognoscit - prop(a, in_potency_to_the_likenesses_of_corporeal_things, a_knower_of_corporeal_things) ],
      prop(a, soul, a_knower_of_corporeal_things)).

%   Ad 1: the soul is a mover moved accidentally, not essentially;
%   only what is moved essentially is a body.
solutio(st(i, 75, 1), 1, distinguo(anima_movens_mota, sensus(mota_per_accidens), sensus(mota_per_se))).
solutio(st(i, 75, 1), 2, nego(non_similitudo_corporis_ad_incorporeum)).
%   Ad 3: contact of quantity is only between bodies; contact of power
%   is had by an incorporeal thing that moves a body.
solutio(st(i, 75, 1), 3, distinguo(contactus_non_nisi_corporum, sensus(de_contactu_quantitatis), sensus(de_contactu_virtutis))).

st_cite(omne_movens_motum_corpus, 'sed omne movens motum est corpus', 'but every mover moved is a body').
st_cite(anima_movens_mota, 'anima enim est motor corporis; non autem est movens non motum ... ergo anima est movens motum', 'for the soul is the moving principle of the body; nor does it move unless moved ... therefore the soul is a mover moved').
st_cite(non_similitudo_corporis_ad_incorporeum, 'omnis cognitio fit per aliquam similitudinem; non potest autem esse similitudo corporis ad rem incorpoream', 'all knowledge is caused by means of a likeness; but there can be no likeness of a body to an incorporeal thing').
st_cite(anima_cognoscit_corporalia, 'si igitur anima non esset corpus, non posset cognoscere res corporeas', 'if, therefore, the soul were not a body, it could not have knowledge of corporeal things').
st_cite(contactus_non_nisi_corporum, 'contactus autem non est nisi corporum', 'but contact is only between bodies').
st_cite(anima_movet_corpus_per_contactum, 'moventis ad motum oportet esse aliquem contactum; ... cum igitur anima moveat corpus', 'between the mover and the moved there must be contact; ... since, therefore, the soul moves the body').
st_cite(omne_corpus_mole_diffunditur, '(implicitum:) omne corpus mole diffunditur per spatium loci', '(implicit:) every body occupies space by its bulk').
st_cite(anima_mole_non_diffunditur, 'Augustinus dicit, VI de Trin., quod anima simplex dicitur respectu corporis, quia mole non diffunditur per spatium loci', 'Augustine says (De Trin. vi, 6) that the soul "is simple in comparison with the body, inasmuch as it does not occupy space by its bulk"').
st_cite(nullum_corpus_primum_principium_vitae, 'tamen non potest esse primum principium vitae aliquod corpus; manifestum est enim quod esse principium vitae, vel vivens, non convenit corpori ex hoc quod est corpus, alioquin omne corpus esset vivens, aut principium vitae', 'yet nothing corporeal can be the first principle of life; for it is clear that to be a principle of life, or to be a living thing, does not belong to a body as such; since, if that were the case, every body would be a living thing, or a principle of life').
st_cite(primum_principium_vitae_anima, 'sed primum principium vitae dicimus esse animam', 'but it is the "first" principle of life, which we call the soul').
st_cite(quod_est_actu_tale_habet_ab_actu, 'convenit igitur alicui corpori quod sit vivens, vel etiam principium vitae, per hoc quod est tale corpus; quod autem est actu tale, habet hoc ab aliquo principio quod dicitur actus eius', 'therefore a body is competent to be a living thing or even a principle of life, as "such" a body; now that it is actually such a body, it owes to some principle which is called its act').
st_cite(anima_quae_est_primum_principium_vitae, 'anima igitur, quae est primum principium vitae, non est corpus, sed corporis actus', 'therefore the soul, which is the first principle of life, is not a body, but the act of a body').
st_cite(anima_in_potentia_ad_similitudines, 'unde non oportet quod in natura animae sit similitudo rerum corporearum in actu; sed quod sit in potentia ad huiusmodi similitudines', 'hence it is necessary, not that the likeness of corporeal things should be actually in the nature of the soul, but that there be a potentiality in the soul for such a likeness').
st_cite(quod_in_potentia_ad_similitudines_cognoscit, 'non est necessarium quod similitudo rei cognitae sit actu in natura cognoscentis, sed si aliquid sit quod prius est cognoscens in potentia et postea in actu, oportet quod similitudo cogniti non sit actu in natura cognoscentis, sed in potentia tantum', 'the likeness of a thing known is not of necessity actually in the nature of the knower; but given a thing which knows potentially, and afterwards knows actually, the likeness of the thing known must be in the nature of the knower, not actually, but only potentially').

%   ================================================================
%   a.2  Utrum anima humana sit aliquid subsistens.

conclusio(st(i, 75, 2), prop(a, anima_humana, something_subsistent)).
conclusio(st(i, 75, 2), prop(e, anima_humana, corporeal)).

ratio(st(i, 75, 2), obj(1),
      [ subsistens_dicitur_hoc_aliquid - prop(a, something_subsistent, this_particular_thing),
        anima_non_hoc_aliquid - prop(e, anima_humana, this_particular_thing) ],
      prop(e, anima_humana, something_subsistent)).
ratio(st(i, 75, 2), obj(2),
      [ omne_subsistens_potest_dici_operari - prop(a, something_subsistent, said_to_operate),
        anima_non_dicitur_operari - prop(e, anima_humana, said_to_operate) ],
      prop(e, anima_humana, something_subsistent)).
ratio(st(i, 75, 2), obj(3),
      [ si_subsistens_operatio_sine_corpore - if(prop(a, anima_humana, something_subsistent), prop(a, anima_humana, having_some_operation_apart_from_the_body)),
        nulla_operatio_animae_sine_corpore - prop(e, anima_humana, having_some_operation_apart_from_the_body) ],
      prop(e, anima_humana, something_subsistent)).
ratio(st(i, 75, 2), sed_contra,
      [ natura_mentis_substantia_subsistens - prop(a, anima_humana, something_subsistent) ],
      prop(a, anima_humana, something_subsistent)).
%   The intellect has an operation per se in which the body does not
%   share; and only what subsists per se can operate per se.
ratio(st(i, 75, 2), respondeo(1),
      [ nihil_per_se_operatur_nisi_subsistens - prop(a, having_an_operation_per_se_in_which_the_body_does_not_share, something_subsistent),
        intellectus_habet_operationem_per_se - prop(a, anima_humana, having_an_operation_per_se_in_which_the_body_does_not_share) ],
      prop(a, anima_humana, something_subsistent)).
%   What can know all bodies can have none of them in its nature, and
%   every body has a determinate nature.
ratio(st(i, 75, 2), respondeo(2),
      [ quod_cognoscit_omnia_corpora_non_corpus - prop(e, able_to_know_the_natures_of_all_bodies, corporeal),
        homo_per_intellectum_cognoscit_omnia_corpora - prop(a, anima_humana, able_to_know_the_natures_of_all_bodies) ],
      prop(e, anima_humana, corporeal)).

%   Ad 1: "this particular thing" is said of anything subsistent, or of
%   what subsists complete in a specific nature; the soul, a part of
%   human nature, is it in the first sense, not in the second.
solutio(st(i, 75, 2), 1, distinguo(anima_non_hoc_aliquid, sensus(pro_subsistente_completo_in_natura_speciei), sensus(pro_quocumque_subsistente))).
%   Ad 2: it is more proper to say that man understands through the
%   soul; yet the soul may be said to understand, as the eye sees.
solutio(st(i, 75, 2), 2, distinguo(anima_non_dicitur_operari, sensus(magis_proprie_cum_homo_intelligat_per_animam), sensus(sicut_oculus_dicitur_videre))).
%   Ad 3: the body is needed for understanding not as its organ but on
%   the part of the object, the phantasm.
solutio(st(i, 75, 2), 3, distinguo(nulla_operatio_animae_sine_corpore, sensus(ratione_obiecti_quia_phantasma_comparatur_ad_intellectum_sicut_color_ad_visum), sensus(sicut_organo_quo_actio_exerceatur))).

st_cite(subsistens_dicitur_hoc_aliquid, 'quod enim est subsistens, dicitur hoc aliquid', 'for that which subsists is said to be "this particular thing"').
st_cite(anima_non_hoc_aliquid, 'anima autem non est hoc aliquid, sed compositum ex anima et corpore', 'now "this particular thing" is said not of the soul, but of that which is composed of soul and body').
st_cite(omne_subsistens_potest_dici_operari, 'omne quod est subsistens, potest dici operari', 'everything subsistent operates').
st_cite(anima_non_dicitur_operari, 'sed anima non dicitur operari, quia, ut dicitur in I de anima, dicere animam sentire aut intelligere, simile est ac si dicat eam aliquis texere vel aedificare', 'but the soul does not operate; for, as the Philosopher says (De Anima i, 4), "to say that the soul feels or understands is like saying that the soul weaves or builds"').
st_cite(si_subsistens_operatio_sine_corpore, 'si anima esset aliquid subsistens, esset aliqua eius operatio sine corpore', 'if the soul were subsistent, it would have some operation apart from the body').
st_cite(nulla_operatio_animae_sine_corpore, 'sed nulla est eius operatio sine corpore, nec etiam intelligere, quia non contingit intelligere sine phantasmate, phantasma autem non est sine corpore', 'but it has no operation apart from the body, not even that of understanding: for the act of understanding does not take place without a phantasm, which cannot exist apart from the body').
st_cite(natura_mentis_substantia_subsistens, 'natura ergo mentis humanae non solum est incorporea, sed etiam substantia, scilicet aliquid subsistens', 'therefore the nature of the human intellect is not only incorporeal, but it is also a substance, that is, something subsistent').
st_cite(nihil_per_se_operatur_nisi_subsistens, 'nihil autem potest per se operari, nisi quod per se subsistit; non enim est operari nisi entis in actu', 'now only that which subsists can have an operation "per se"; for nothing can operate but what is actual').
st_cite(intellectus_habet_operationem_per_se, 'ipsum igitur intellectuale principium, quod dicitur mens vel intellectus, habet operationem per se, cui non communicat corpus', 'therefore the intellectual principle which we call the mind or the intellect has an operation "per se" apart from the body').
st_cite(quod_cognoscit_omnia_corpora_non_corpus, 'quod autem potest cognoscere aliqua, oportet ut nihil eorum habeat in sua natura; ... si igitur principium intellectuale haberet in se naturam alicuius corporis, non posset omnia corpora cognoscere; omne autem corpus habet aliquam naturam determinatam', 'now whatever knows certain things cannot have any of them in its own nature; ... therefore, if the intellectual principle contained the nature of a body it would be unable to know all bodies; now every body has its own determinate nature').
st_cite(homo_per_intellectum_cognoscit_omnia_corpora, 'manifestum est enim quod homo per intellectum cognoscere potest naturas omnium corporum', 'for it is clear that by means of the intellect man can have knowledge of all corporeal things').

%   ================================================================
%   a.3  Utrum animae brutorum animalium sint subsistentes.

conclusio(st(i, 75, 3), prop(e, soul_of_a_brute_animal, something_subsistent)).

ratio(st(i, 75, 3), obj(1),
      [ homo_convenit_in_genere_cum_animalibus - if(prop(a, anima_humana, something_subsistent), prop(a, soul_of_a_brute_animal, something_subsistent)),
        anima_hominis_subsistens - prop(a, anima_humana, something_subsistent) ],
      prop(a, soul_of_a_brute_animal, something_subsistent)).
ratio(st(i, 75, 3), obj(2),
      [ sensus_pari_ratione_subsistens - prop(a, apprehending_its_objects_apart_from_the_body, something_subsistent),
        sensus_apprehendit_sine_corpore - prop(a, soul_of_a_brute_animal, apprehending_its_objects_apart_from_the_body) ],
      prop(a, soul_of_a_brute_animal, something_subsistent)).
ratio(st(i, 75, 3), obj(3),
      [ anima_bruti_movet_corpus - prop(a, soul_of_a_brute_animal, moving_the_body),
        corpus_non_movet_sed_movetur - prop(a, moving_the_body, having_some_operation_apart_from_the_body),
        quod_operatur_sine_corpore_subsistit - prop(a, having_some_operation_apart_from_the_body, something_subsistent) ],
      prop(a, soul_of_a_brute_animal, something_subsistent)).
ratio(st(i, 75, 3), sed_contra,
      [ animalium_animae_non_substantivae - prop(e, soul_of_a_brute_animal, something_subsistent) ],
      prop(e, soul_of_a_brute_animal, something_subsistent)).
%   Sensing and the consequent operations of the sensitive soul are
%   with a change in the body, so every operation of the sensitive soul
%   is of the composite; and a thing has being as it has operation.
ratio(st(i, 75, 3), respondeo,
      [ similiter_esse_et_operatio - prop(e, a_soul_every_operation_of_which_belongs_to_the_composite, something_subsistent),
        omnis_operatio_sensitivae_coniuncti - prop(a, soul_of_a_brute_animal, a_soul_every_operation_of_which_belongs_to_the_composite) ],
      prop(e, soul_of_a_brute_animal, something_subsistent)).
%   Ad 1: man is of one genus with the other animals but differs in
%   species, and the specific difference is from the form.
ratio(st(i, 75, 3), ad(1),
      [ differentia_speciei_secundum_formam - prop(a, differing_in_species_from_the_other_animals, differing_from_the_other_animals_in_form),
        homo_specie_differt - prop(a, man, differing_in_species_from_the_other_animals) ],
      prop(a, man, differing_from_the_other_animals_in_form)).
%   Ad 2: sense, unlike intellect, is acted on by its object with a
%   change in the body.
ratio(st(i, 75, 3), ad(2),
      [ quod_patitur_cum_immutatione_non_sine_corpore - prop(e, acted_on_by_the_sensible_with_a_change_in_the_body, apprehending_its_objects_apart_from_the_body),
        sensitivum_patitur_cum_immutatione - prop(a, soul_of_a_brute_animal, acted_on_by_the_sensible_with_a_change_in_the_body) ],
      prop(e, soul_of_a_brute_animal, apprehending_its_objects_apart_from_the_body)).
%   Ad 3: the motive power that commands motion is the appetite, whose
%   operation is with a change in the body; the power that executes it
%   is moved rather than moves.
ratio(st(i, 75, 3), ad(3),
      [ vis_imperans_cum_immutatione_corporis - prop(a, soul_of_a_brute_animal, moving_by_an_appetite_whose_operation_is_with_a_change_in_the_body),
        appetitus_cum_immutatione_non_sine_corpore - prop(e, moving_by_an_appetite_whose_operation_is_with_a_change_in_the_body, having_some_operation_apart_from_the_body),
        anima_bruti_movet_imperando - prop(a, soul_of_a_brute_animal, moving_the_body) ],
      prop(e, soul_of_a_brute_animal, having_some_operation_apart_from_the_body)).

solutio(st(i, 75, 3), 1, nego(homo_convenit_in_genere_cum_animalibus)).
solutio(st(i, 75, 3), 2, nego(sensus_apprehendit_sine_corpore)).
solutio(st(i, 75, 3), 3, nego(corpus_non_movet_sed_movetur)).

st_cite(homo_convenit_in_genere_cum_animalibus, 'homo enim convenit in genere cum aliis animalibus; ... ergo et animae aliorum animalium sunt subsistentes', 'for man is of the same \'genus\' as other animals; ... therefore the souls of other animals are subsistent').
st_cite(anima_hominis_subsistens, 'sed anima hominis est aliquid subsistens, ut ostensum est', 'and, as we have just shown, the soul of man is subsistent').
st_cite(sensus_pari_ratione_subsistens, 'ergo sunt subsistentes, pari ratione qua et anima hominis, quae est intellectiva', 'it follows that they are subsistent; just as the human intellectual soul is subsistent').
st_cite(sensus_apprehendit_sine_corpore, 'sed intellectus intelligit intelligibilia sine corpore; ergo et sensus apprehendit sensibilia sine corpore; animae autem brutorum animalium sunt sensitivae', 'but the intellect, apart from the body, apprehends intelligible objects; therefore the sensitive faculty, apart from the body, perceives sensible objects; therefore, since the souls of brute animals are sensitive').
st_cite(anima_bruti_movet_corpus, 'brutorum animalium anima movet corpus', 'the soul of brute animals moves the body').
st_cite(corpus_non_movet_sed_movetur, 'corpus autem non movet, sed movetur; anima ergo bruti animalis habet aliquam operationem sine corpore', 'but the body is not a mover, but is moved; therefore the soul of brute animals has an operation apart from the body').
st_cite(quod_operatur_sine_corpore_subsistit, '(implicitum:) quod habet aliquam operationem sine corpore, est subsistens', '(implicit:) what has some operation apart from the body is subsistent').
st_cite(animalium_animae_non_substantivae, 'solum hominem credimus habere animam substantivam; animalium vero animae non sunt substantivae', 'man alone we believe to have a subsistent soul: whereas the souls of animals are not subsistent').
st_cite(similiter_esse_et_operatio, 'cum animae brutorum animalium per se non operentur, non sint subsistentes, similiter enim unumquodque habet esse et operationem', 'as the souls of brute animals have no "per se" operations they are not subsistent; for the operation of anything follows the mode of its being').
st_cite(omnis_operatio_sensitivae_coniuncti, 'sentire vero, et consequentes operationes animae sensitivae, manifeste accidunt cum aliqua corporis immutatione; ... et sic manifestum est quod anima sensitiva non habet aliquam operationem propriam per seipsam, sed omnis operatio sensitivae animae est coniuncti', 'on the other hand, sensation and the consequent operations of the sensitive soul are evidently accompanied with change in the body; ... hence it is clear that the sensitive soul has no "per se" operation of its own, and that every operation of the sensitive soul belongs to the composite').
st_cite(differentia_speciei_secundum_formam, 'differentia autem speciei attenditur secundum differentiam formae', 'specific difference is derived from the difference of form').
st_cite(homo_specie_differt, 'homo, etsi conveniat in genere cum aliis animalibus, specie tamen differt', 'although man is of the same "genus" as other animals, he is of a different "species"').
st_cite(quod_patitur_cum_immutatione_non_sine_corpore, 'sed quodammodo dissimiliter se habent, inquantum sensitivum patitur a sensibili cum corporis immutatione', 'but in another way their relations differ, inasmuch as the impression of the object on the sense is accompanied with change in the body').
st_cite(sensitivum_patitur_cum_immutatione, 'unde excellentia sensibilium corrumpit sensum; quod in intellectu non contingit', 'so that excessive strength of the sensible corrupts sense; a thing that never occurs in the case of the intellect').
st_cite(vis_imperans_cum_immutatione_corporis, 'una quae imperat motum, scilicet appetitiva; et huius operatio in anima sensitiva non est sine corpore; sed ira et gaudium et omnes huiusmodi passiones sunt cum aliqua corporis immutatione', 'one, the appetitive power, commands motion; the operation of this power in the sensitive soul is not apart from the body; for anger, joy, and passions of a like nature are accompanied by a change in the body').
st_cite(appetitus_cum_immutatione_non_sine_corpore, 'unde patet quod movere non est actus animae sensitivae sine corpore', 'whence it is clear that to move is not an act of the sensitive soul without the body').
st_cite(anima_bruti_movet_imperando, 'alia vis motiva est exequens motum, per quam membra redduntur habilia ad obediendum appetitui, cuius actus non est movere, sed moveri', 'the other motive power is that which executes motion in adapting the members for obeying the appetite; and the act of this power does not consist in moving, but in being moved').

%   ================================================================
%   a.4  Utrum anima sit homo.

conclusio(st(i, 75, 4), prop(e, anima_humana, man)).
conclusio(st(i, 75, 4), prop(a, man, a_composite_of_soul_and_body)).

ratio(st(i, 75, 4), obj(1),
      [ is_qui_intus_est_homo - prop(a, that_which_is_within_man, man),
        quod_intus_in_homine_anima - prop(a, anima_humana, that_which_is_within_man) ],
      prop(a, anima_humana, man)).
ratio(st(i, 75, 4), obj(2),
      [ anima_substantia_particularis - prop(a, anima_humana, a_particular_substance_of_human_nature),
        substantia_particularis_hypostasis - prop(a, a_particular_substance_of_human_nature, a_human_person),
        persona_humana_homo - prop(a, a_human_person, man) ],
      prop(a, anima_humana, man)).
ratio(st(i, 75, 4), sed_contra,
      [ varro_animam_simul_et_corpus - prop(a, man, a_composite_of_soul_and_body) ],
      prop(a, man, a_composite_of_soul_and_body)).
%   Whatever performs the operations of a thing is that thing; sensing
%   is an operation of man, though not proper to him, and it is not an
%   operation of the soul alone.
ratio(st(i, 75, 4), respondeo(1),
      [ sentire_non_operatio_animae_tantum - prop(a, performing_an_operation_that_is_not_of_the_soul_alone, a_composite_of_soul_and_body),
        sentire_operatio_hominis - prop(a, man, performing_an_operation_that_is_not_of_the_soul_alone) ],
      prop(a, man, a_composite_of_soul_and_body)).
ratio(st(i, 75, 4), respondeo(2),
      [ homo_non_anima_tantum - prop(a, man, a_composite_of_soul_and_body),
        anima_non_compositum - prop(e, anima_humana, a_composite_of_soul_and_body) ],
      prop(e, anima_humana, man)).
%   Ad 2: not every particular substance is a hypostasis or person, but
%   what has the complete nature of its species; not a hand, nor the
%   soul, which is a part of the human species.
ratio(st(i, 75, 4), ad(2),
      [ pars_speciei_non_persona - prop(e, a_part_of_the_human_species, a_human_person),
        anima_pars_speciei_humanae - prop(a, anima_humana, a_part_of_the_human_species),
        anima_substantia_particularis_quaedam - prop(a, anima_humana, a_particular_substance_of_human_nature) ],
      prop(e, anima_humana, a_human_person)).

%   Ad 1: a thing seems to be chiefly what is principal in it, as what
%   the ruler does the city is said to do; so the intellectual part is
%   called the inward man.
solutio(st(i, 75, 4), 1, distinguo(is_qui_intus_est_homo, sensus(secundum_quod_principale_in_homine_dicitur_homo), sensus(proprie_et_simpliciter))).
solutio(st(i, 75, 4), 2, nego(substantia_particularis_hypostasis)).

st_cite(is_qui_intus_est_homo, 'dicitur enim II ad Cor. IV, licet is qui foris est noster homo corrumpatur, tamen is qui intus est, renovatur de die in diem', 'for it is written (2 Cor. 4:16): "Though our outward man is corrupted, yet the inward man is renewed day by day"').
st_cite(quod_intus_in_homine_anima, 'sed id quod est intus in homine, est anima', 'but that which is within man is the soul').
st_cite(anima_substantia_particularis, 'anima humana est substantia quaedam; non autem est substantia universalis; ergo est substantia particularis', 'the human soul is a substance; but it is not a universal substance; therefore it is a particular substance').
st_cite(substantia_particularis_hypostasis, 'ergo est hypostasis vel persona; sed non nisi humana', 'therefore it is a "hypostasis" or a person; and it can only be a human person').
st_cite(persona_humana_homo, 'nam persona humana est homo', 'for a human person is a man').
st_cite(varro_animam_simul_et_corpus, 'Augustinus, XIX de Civ. Dei, commendat Varronem, qui hominem nec animam solam, nec solum corpus, sed animam simul et corpus esse arbitrabatur', 'Augustine (De Civ. Dei xix, 3) commends Varro as holding "that man is not a mere soul, nor a mere body; but both soul and body"').
st_cite(sentire_non_operatio_animae_tantum, 'illud autem est unaquaeque res, quod operatur operationes illius rei; ... ostensum est autem quod sentire non est operatio animae tantum', 'and whatever performs the operations proper to a thing, is that thing; ... but it has been shown above that sensation is not the operation of the soul only').
st_cite(sentire_operatio_hominis, 'cum igitur sentire sit quaedam operatio hominis, licet non propria', 'since, then, sensation is an operation of man, but not proper to him').
st_cite(homo_non_anima_tantum, 'manifestum est quod homo non est anima tantum, sed est aliquid compositum ex anima et corpore', 'it is clear that man is not a soul only, but something composed of soul and body').
st_cite(anima_non_compositum, '(implicitum:) anima non est compositum ex anima et corpore, sed eius pars', '(implicit:) the soul is not the composite of soul and body, but a part of it').
st_cite(pars_speciei_non_persona, 'non quaelibet substantia particularis est hypostasis vel persona, sed quae habet completam naturam speciei; unde manus vel pes non potest dici hypostasis vel persona', 'not every particular substance is a hypostasis or a person, but that which has the complete nature of its species; hence a hand, or a foot, is not called a hypostasis, or a person').
st_cite(anima_pars_speciei_humanae, 'et similiter nec anima, cum sit pars speciei humanae', 'nor, likewise, is the soul alone so called, since it is a part of the human species').
st_cite(anima_substantia_particularis_quaedam, '(implicitum:) anima humana est substantia particularis humanae naturae, ut obiectio dicit', '(implicit:) the human soul is a particular substance of human nature, as the objection says').

%   ================================================================
%   a.5  Utrum anima sit composita ex materia et forma.

conclusio(st(i, 75, 5), prop(e, soul, composed_of_matter_and_form)).
conclusio(st(i, 75, 5), prop(e, anima_humana, composed_of_matter_and_form)).
conclusio(st(i, 75, 5), prop(a, anima_humana, a_form_without_matter)).

ratio(st(i, 75, 5), obj(1),
      [ quae_in_potentia_participant_materiam_primam - prop(a, in_potency_in_some_way, participating_primary_matter_as_part_of_itself),
        anima_quodammodo_in_potentia - prop(a, anima_humana, in_potency_in_some_way),
        quod_participat_materiam_compositum - prop(a, participating_primary_matter_as_part_of_itself, composed_of_matter_and_form) ],
      prop(a, anima_humana, composed_of_matter_and_form)).
ratio(st(i, 75, 5), obj(2),
      [ ubi_proprietates_materiae_ibi_materia - prop(a, a_subject_that_is_changed, composed_of_matter_and_form),
        anima_subiicitur_et_transmutatur - prop(a, anima_humana, a_subject_that_is_changed) ],
      prop(a, anima_humana, composed_of_matter_and_form)).
ratio(st(i, 75, 5), obj(3),
      [ quae_non_habent_materiam_non_habent_causam - prop(a, having_a_cause_of_its_being, composed_of_matter_and_form),
        anima_creatur_a_deo - prop(a, anima_humana, having_a_cause_of_its_being) ],
      prop(a, anima_humana, composed_of_matter_and_form)).
ratio(st(i, 75, 5), obj(4),
      [ forma_tantum_actus_purus_et_infinitus - prop(a, a_form_without_matter, pure_act),
        solius_dei_actus_purus - prop(e, anima_humana, pure_act) ],
      prop(e, anima_humana, a_form_without_matter)).
ratio(st(i, 75, 5), sed_contra,
      [ anima_non_ex_materia_corporali_nec_spirituali - prop(e, anima_humana, composed_of_matter_and_form) ],
      prop(e, anima_humana, composed_of_matter_and_form)).
%   First, from the notion of a soul in general: it is the form of a
%   body, and a form, as such, is an act, of which what is purely
%   potential cannot be a part.
ratio(st(i, 75, 5), respondeo(1),
      [ forma_inquantum_forma_actus - prop(e, a_form_of_a_body, composed_of_matter_and_form),
        de_ratione_animae_forma_corporis - prop(a, soul, a_form_of_a_body) ],
      prop(e, soul, composed_of_matter_and_form)).
%   Secondly, from the intellectual soul: what is composed of matter
%   and form receives forms as individual and knows only the singular,
%   so nothing that knows a thing absolutely is so composed; and the
%   intellectual soul knows a thing absolutely.
ratio(st(i, 75, 5), respondeo(2),
      [ compositum_cognosceret_nisi_singulare - prop(e, knowing_a_thing_in_its_nature_absolutely, composed_of_matter_and_form),
        anima_cognoscit_absolute - prop(a, anima_humana, knowing_a_thing_in_its_nature_absolutely) ],
      prop(e, anima_humana, composed_of_matter_and_form)).
ratio(st(i, 75, 5), respondeo(3),
      [ forma_lapidis_absolute_in_anima - prop(a, anima_humana, receiving_forms_absolutely),
        quod_recipitur_per_modum_recipientis - prop(a, receiving_forms_absolutely, a_form_without_matter) ],
      prop(a, anima_humana, a_form_without_matter)).
%   Ad 1: the receptive potency of the intellectual soul is other than
%   that of primary matter, for matter receives individual forms and
%   the intellect absolute ones.
ratio(st(i, 75, 5), ad(1),
      [ alia_potentia_receptiva_in_anima - prop(e, receiving_forms_absolutely, participating_primary_matter_as_part_of_itself),
        intellectus_recipit_formas_absolutas - prop(a, anima_humana, receiving_forms_absolutely),
        anima_in_potentia_ut_obiectio - prop(a, anima_humana, in_potency_in_some_way) ],
      prop(e, anima_humana, participating_primary_matter_as_part_of_itself)).
%   Ad 4: every created subsisting form participates being, and
%   participated being is limited; God alone, who is His own being, is
%   pure act.
ratio(st(i, 75, 5), ad(4),
      [ solus_deus_ipsum_suum_esse - prop(e, a_form_participating_being, pure_act),
        forma_creata_participat_esse - prop(a, anima_humana, a_form_participating_being) ],
      prop(e, anima_humana, pure_act)).

solutio(st(i, 75, 5), 1, nego(quae_in_potentia_participant_materiam_primam)).
%   Ad 2: to be a subject and be changed belong to matter as in potency;
%   the intellect is subject and changed as in potency to intelligible
%   species, another potency than that of primary matter.
solutio(st(i, 75, 5), 2, distinguo(ubi_proprietates_materiae_ibi_materia, sensus(de_subiectione_et_transmutatione_materiae_primae), sensus(de_subiectione_et_transmutatione_intellectus_ad_species_intelligibiles))).
%   Ad 3: the Philosopher speaks of the formal cause and the cause
%   that transmutes from potency to act; a subsistent form has neither.
solutio(st(i, 75, 5), 3, distinguo(quae_non_habent_materiam_non_habent_causam, sensus(de_causa_formali_et_transmutante_de_potentia_in_actum), sensus(de_causa_creante))).
solutio(st(i, 75, 5), 4, nego(forma_tantum_actus_purus_et_infinitus)).

st_cite(quae_in_potentia_participant_materiam_primam, 'ergo quaecumque sunt in potentia, participant primam potentiam; sed prima potentia est materia prima', 'therefore whatsoever things are in potentiality participate of the first potentiality; but the first potentiality is primary matter').
st_cite(anima_quodammodo_in_potentia, 'cum ergo anima humana sit quodammodo in potentia, quod apparet ex hoc quod homo quandoque est intelligens in potentia', 'therefore, since the human soul is, after a manner, in potentiality; which appears from the fact that sometimes a man is potentially understanding').
st_cite(quod_participat_materiam_compositum, '(implicitum:) quod participat materiam primam tanquam partem sui, est compositum ex materia et forma', '(implicit:) what participates of primary matter as part of itself is composed of matter and form').
st_cite(ubi_proprietates_materiae_ibi_materia, 'in quocumque inveniuntur proprietates materiae, ibi invenitur materia', 'wherever the properties of matter are found, there matter is').
st_cite(anima_subiicitur_et_transmutatur, 'sed in anima inveniuntur proprietates materiae, quae sunt subiici et transmutari, subiicitur enim scientiae et virtuti, et mutatur de ignorantia ad scientiam, et de vitio ad virtutem', 'but the properties of matter are found in the soul—namely, to be a subject, and to be changed, for it is a subject to science, and virtue; and it changes from ignorance to knowledge and from vice to virtue').
st_cite(quae_non_habent_materiam_non_habent_causam, 'illa quae non habent materiam, non habent causam sui esse, ut dicitur in VIII Metaphys.', 'things which have no matter, have no cause of their existence, as the Philosopher says Metaph. viii').
st_cite(anima_creatur_a_deo, 'sed anima habet causam sui esse, quia creatur a Deo', 'but the soul has a cause of its existence, since it is created by God').
st_cite(forma_tantum_actus_purus_et_infinitus, 'quod non habet materiam, sed est forma tantum, est actus purus et infinitus', 'what has no matter, and is a form only, is a pure act, and is infinite').
st_cite(solius_dei_actus_purus, 'hoc autem solius Dei est', 'but this belongs to God alone').
st_cite(anima_non_ex_materia_corporali_nec_spirituali, 'Augustinus probat, in VII super Gen. ad Litt., quod anima non est facta nec ex materia corporali, nec ex materia spirituali', 'Augustine (Gen. ad lit. vii, 7,8,9) proves that the soul was made neither of corporeal matter, nor of spiritual matter').
st_cite(forma_inquantum_forma_actus, 'si secundum se totam, impossibile est quod pars eius sit materia, si dicatur materia aliquod ens in potentia tantum, quia forma, inquantum forma, est actus; id autem quod est in potentia tantum, non potest esse pars actus', 'if by virtue of itself in its entirety, then it is impossible that any part of it should be matter, if by matter we understand something purely potential: for a form, as such, is an act; and that which is purely potentiality cannot be part of an act').
st_cite(de_ratione_animae_forma_corporis, 'est enim de ratione animae, quod sit forma alicuius corporis', 'for it belongs to the notion of a soul to be the form of a body').
st_cite(compositum_cognosceret_nisi_singulare, 'si enim anima intellectiva esset composita ex materia et forma, formae rerum reciperentur in ea ut individuales, et sic non cognosceret nisi singulare', 'for if the intellectual soul were composed of matter and form, the forms of things would be received into it as individuals, and so it would only know the individual').
st_cite(anima_cognoscit_absolute, 'anima autem intellectiva cognoscit rem aliquam in sua natura absolute, puta lapidem inquantum est lapis absolute', 'but the intellectual soul knows a thing in its nature absolutely: for instance, it knows a stone absolutely as a stone').
st_cite(forma_lapidis_absolute_in_anima, 'est igitur forma lapidis absolute, secundum propriam rationem formalem, in anima intellectiva', 'and therefore the form of a stone absolutely, as to its proper formal idea, is in the intellectual soul').
st_cite(quod_recipitur_per_modum_recipientis, 'manifestum est enim quod omne quod recipitur in aliquo, recipitur in eo per modum recipientis; ... anima igitur intellectiva est forma absoluta, non autem aliquid compositum ex materia et forma', 'for it is clear that whatever is received into something is received according to the condition of the recipient; ... therefore the intellectual soul itself is an absolute form, and not something composed of matter and form').
st_cite(alia_potentia_receptiva_in_anima, 'est autem alia potentia receptiva in anima intellectiva, a potentia receptiva materiae primae, ut patet ex diversitate receptorum, nam materia prima recipit formas individuales', 'now the receptive potentiality in the intellectual soul is other than the receptive potentiality of first matter, as appears from the diversity of the things received by each; for primary matter receives individual forms').
st_cite(intellectus_recipit_formas_absolutas, 'intellectus autem recipit formas absolutas', 'whereas the intelligence receives absolute forms').
st_cite(anima_in_potentia_ut_obiectio, 'unde talis potentia in anima intellectiva existens, non ostendit quod anima sit composita ex materia et forma', 'hence the existence of such a potentiality in the intellectual soul does not prove that the soul is composed of matter and form').
st_cite(solus_deus_ipsum_suum_esse, 'esse autem participatum finitur ad capacitatem participantis; unde solus Deus, qui est ipsum suum esse, est actus purus et infinitus', 'now participated existence is limited by the capacity of the participator; so that God alone, Who is His own existence, is pure act and infinite').
st_cite(forma_creata_participat_esse, 'quaecumque autem forma creata per se subsistens ponatur, oportet quod participet esse', 'but whatever created form be supposed to subsist "per se," must have existence by participation').

%   ================================================================
%   a.6  Utrum anima humana sit corruptibilis.

conclusio(st(i, 75, 6), prop(a, anima_humana, incorruptible)).

ratio(st(i, 75, 6), obj(1),
      [ similis_principium_similis_finis - if(prop(e, soul_of_a_brute_animal, incorruptible), prop(e, anima_humana, incorruptible)),
        anima_brutorum_corruptibilis - prop(e, soul_of_a_brute_animal, incorruptible) ],
      prop(e, anima_humana, incorruptible)).
ratio(st(i, 75, 6), obj(2),
      [ quod_ex_nihilo_vertibile_in_nihilum - prop(a, made_out_of_nothing, able_to_return_to_nothing),
        ex_nihilo_nati_etiam_anima - prop(a, anima_humana, made_out_of_nothing),
        quod_vertibile_in_nihilum_corruptibile - prop(e, able_to_return_to_nothing, incorruptible) ],
      prop(e, anima_humana, incorruptible)).
ratio(st(i, 75, 6), obj(3),
      [ propria_operatio_animae_non_sine_corpore - prop(a, anima_humana, having_its_proper_operation_only_with_the_body),
        nulla_res_sine_propria_operatione - prop(e, having_its_proper_operation_only_with_the_body, surviving_the_dissolution_of_the_body),
        incorruptibile_remanet_destructo_corpore - prop(a, incorruptible, surviving_the_dissolution_of_the_body) ],
      prop(e, anima_humana, incorruptible)).
ratio(st(i, 75, 6), sed_contra,
      [ vitam_substantialem_inconsumptibilem - prop(a, anima_humana, incorruptible) ],
      prop(a, anima_humana, incorruptible)).
%   A subsisting thing is corrupted only per se; and a subsistent form
%   cannot cease to be, since being belongs to a form by itself and a
%   form cannot be separated from itself.
ratio(st(i, 75, 6), respondeo(1),
      [ forma_subsistens_non_desinit_esse - prop(a, subsistent_form, incorruptible),
        sola_anima_humana_subsistens - prop(a, anima_humana, subsistent_form) ],
      prop(a, anima_humana, incorruptible)).
%   Even granted it were of matter and form: corruption is only where
%   there is contrariety, and there is none in the intellectual soul.
ratio(st(i, 75, 6), respondeo(2),
      [ corruptio_non_nisi_ubi_contrarietas - prop(a, without_contrariety, incorruptible),
        in_anima_intellectiva_nulla_contrarietas - prop(a, anima_humana, without_contrariety) ],
      prop(a, anima_humana, incorruptible)).
%   A sign: whatever has an intellect naturally desires to be always,
%   and a natural desire cannot be in vain.
ratio(st(i, 75, 6), respondeo(3),
      [ naturale_desiderium_non_inane - prop(a, naturally_desiring_always_to_exist, incorruptible),
        habens_intellectum_desiderat_esse_semper - prop(a, anima_humana, naturally_desiring_always_to_exist) ],
      prop(a, anima_humana, incorruptible)).
%   Ad 1: Solomon speaks in the person of the foolish; the beginning is
%   alike as to the body, not as to the soul, for the souls of brutes
%   are produced by a power of the body, the human soul by God.
ratio(st(i, 75, 6), ad(1),
      [ anima_humana_a_deo - prop(a, anima_humana, produced_by_god_and_not_by_a_power_of_the_body),
        anima_brutorum_ex_virtute_corporea - prop(a, produced_by_god_and_not_by_a_power_of_the_body, unlike_the_soul_of_a_brute_in_its_beginning) ],
      prop(a, anima_humana, unlike_the_soul_of_a_brute_in_its_beginning)).

solutio(st(i, 75, 6), 1, nego(similis_principium_similis_finis)).
%   Ad 2: "able to return to nothing" puts in the creature no potency
%   to not-being, but in the Creator the power not to give being; a
%   thing is corruptible by a potency to not-being in itself.
solutio(st(i, 75, 6), 2, distinguo(quod_vertibile_in_nihilum_corruptibile, sensus(per_potentiam_ad_non_esse_in_creatura), sensus(per_potentiam_creatoris_ad_hoc_quod_esse_non_influat))).
%   Ad 3: to understand through a phantasm is the soul's proper
%   operation as united to the body; separated, it will have another
%   mode of understanding.
solutio(st(i, 75, 6), 3, distinguo(propria_operatio_animae_non_sine_corpore, sensus(secundum_quod_corpori_est_unita), sensus(separata_a_corpore))).

st_cite(similis_principium_similis_finis, 'quorum enim est simile principium et similis processus, videtur esse similis finis; ... ergo, ut ibidem concluditur, unus est interitus hominis et iumentorum, et aequa utriusque conditio', 'for those things that have a like beginning and process seemingly have a like end; ... therefore, as the same text concludes, "the death of man and beast is one, and the condition of both is equal"').
st_cite(anima_brutorum_corruptibilis, 'sed anima brutorum animalium est corruptibilis', 'but the souls of brute animals are corruptible').
st_cite(quod_ex_nihilo_vertibile_in_nihilum, 'omne quod est ex nihilo, vertibile est in nihilum, quia finis debet respondere principio', 'whatever is out of nothing can return to nothingness; because the end should correspond to the beginning').
st_cite(ex_nihilo_nati_etiam_anima, 'sed sicut dicitur Sap. II, ex nihilo nati sumus, quod verum est non solum quantum ad corpus, sed etiam quantum ad animam', 'but as it is written (Wis. 2:2), "We are born of nothing"; which is true, not only of the body, but also of the soul').
st_cite(quod_vertibile_in_nihilum_corruptibile, '(implicitum:) quod vertibile est in nihilum, non est incorruptibile', '(implicit:) what can return to nothingness is not incorruptible').
st_cite(propria_operatio_animae_non_sine_corpore, 'sed propria operatio animae, quae est intelligere cum phantasmate, non potest esse sine corpore', 'but the operation proper to the soul, which is to understand through a phantasm, cannot be without the body').
st_cite(nulla_res_sine_propria_operatione, 'nulla res est sine propria operatione', 'nothing is without its own proper operation').
st_cite(incorruptibile_remanet_destructo_corpore, '(implicitum:) quod est incorruptibile, remanet destructo corpore', '(implicit:) what is incorruptible survives the dissolution of the body').
st_cite(vitam_substantialem_inconsumptibilem, 'Dionysius dicit, IV cap. de Div. Nom., quod animae humanae habent ex bonitate divina quod sint intellectuales et quod habeant substantialem vitam inconsumptibilem', 'Dionysius says (Div. Nom. iv) that human souls owe to Divine goodness that they are "intellectual," and that they have "an incorruptible substantial life"').
st_cite(forma_subsistens_non_desinit_esse, 'esse autem per se convenit formae, quae est actus; ... impossibile est autem quod forma separetur a seipsa; unde impossibile est quod forma subsistens desinat esse', 'but existence belongs to a form, which is an act, by virtue of itself; ... but it is impossible for a form to be separated from itself; and therefore it is impossible for a subsistent form to cease to exist').
st_cite(sola_anima_humana_subsistens, 'ostensum est autem supra quod animae brutorum non sunt per se subsistentes, sed sola anima humana', 'now it was shown above that the souls of brutes are not self-subsistent, whereas the human soul is').
st_cite(corruptio_non_nisi_ubi_contrarietas, 'non enim invenitur corruptio nisi ubi invenitur contrarietas, generationes enim et corruptiones ex contrariis et in contraria sunt', 'for corruption is found only where there is contrariety; since generation and corruption are from contraries and into contraries').
st_cite(in_anima_intellectiva_nulla_contrarietas, 'in anima autem intellectiva non potest esse aliqua contrarietas; recipit enim secundum modum sui esse, ea vero quae in ipsa recipiuntur, sunt absque contrarietate', 'now there can be no contrariety in the intellectual soul; for it receives according to the manner of its existence, and those things which it receives are without contrariety').
st_cite(naturale_desiderium_non_inane, 'naturale autem desiderium non potest esse inane; omnis igitur intellectualis substantia est incorruptibilis', 'but a natural desire cannot be in vain; therefore every intellectual substance is incorruptible').
st_cite(habens_intellectum_desiderat_esse_semper, 'sed intellectus apprehendit esse absolute, et secundum omne tempus; unde omne habens intellectum naturaliter desiderat esse semper', 'whereas the intellect apprehends existence absolutely, and for all time; so that everything that has an intellect naturally desires always to exist').
st_cite(anima_humana_a_deo, 'nam anima brutorum producitur ex virtute aliqua corporea, anima vero humana a Deo', 'for the souls of brutes are produced by some power of the body; whereas the human soul is produced by God').
st_cite(anima_brutorum_ex_virtute_corporea, 'quod ergo dicitur quod homo et alia animalia habent simile generationis principium, verum est quantum ad corpus, ... non autem quantum ad animam', 'therefore the saying that man and animals have a like beginning in generation is true of the body; ... but it is not true of the soul').

%   ================================================================
%   a.7  Utrum anima et Angelus sint unius speciei.

conclusio(st(i, 75, 7), prop(e, anima_et_angelus, of_one_species)).

ratio(st(i, 75, 7), obj(1),
      [ unumquodque_ad_finem_per_naturam_speciei - prop(a, ordained_to_the_same_end, of_one_species),
        idem_finis_animae_et_angeli - prop(a, anima_et_angelus, ordained_to_the_same_end) ],
      prop(a, anima_et_angelus, of_one_species)).
ratio(st(i, 75, 7), obj(2),
      [ nihil_nobilius_quam_intellectuale_esse - prop(a, anima_et_angelus, agreeing_in_intellectual_nature),
        ultima_differentia_nobilissima - prop(a, agreeing_in_intellectual_nature, agreeing_in_the_ultimate_specific_difference),
        conveniunt_in_ultima_differentia_ergo_una_species - prop(a, agreeing_in_the_ultimate_specific_difference, of_one_species) ],
      prop(a, anima_et_angelus, of_one_species)).
ratio(st(i, 75, 7), obj(3),
      [ anima_differt_ab_angelo_nisi_unione - prop(a, anima_et_angelus, differing_solely_by_the_union_of_the_soul_with_the_body),
        corpus_extra_essentiam_animae - prop(a, differing_solely_by_the_union_of_the_soul_with_the_body, of_one_species) ],
      prop(a, anima_et_angelus, of_one_species)).
ratio(st(i, 75, 7), sed_contra,
      [ quorum_diversae_operationes_differunt_specie - prop(e, having_different_natural_operations, of_one_species),
        animae_et_angeli_diversae_operationes - prop(a, anima_et_angelus, having_different_natural_operations) ],
      prop(e, anima_et_angelus, of_one_species)).
%   In incorporeal substances, which are subsistent forms, there is no
%   diversity of number without diversity of species; nor, if they had
%   matter, could one matter differ from another without quantity.
ratio(st(i, 75, 7), respondeo,
      [ in_incorporeis_non_diversitas_numero_sine_specie - prop(e, incorporeal_substances_distinct_in_number, of_one_species),
        angelus_et_anima_substantiae_incorporeae - prop(a, anima_et_angelus, incorporeal_substances_distinct_in_number) ],
      prop(e, anima_et_angelus, of_one_species)).
%   Ad 2: the ultimate difference is the noblest as the most
%   determinate; the intellectual is not so, being common to many
%   degrees of intellectuality.
ratio(st(i, 75, 7), ad(2),
      [ intellectuale_indeterminatum - prop(e, anima_et_angelus, agreeing_in_the_ultimate_specific_difference),
        anima_et_angelus_intellectuales - prop(a, anima_et_angelus, agreeing_in_intellectual_nature) ],
      prop(o, agreeing_in_intellectual_nature, agreeing_in_the_ultimate_specific_difference)).
%   Ad 3: the soul's need of the body for its operation shows that it
%   holds a lower grade of intellectuality than the angel.
ratio(st(i, 75, 7), ad(3),
      [ differentes_gradu_non_sola_unione - prop(e, differing_in_grade_of_intellectuality, differing_solely_by_the_union_of_the_soul_with_the_body),
        anima_inferiorem_gradum_tenet - prop(a, anima_et_angelus, differing_in_grade_of_intellectuality) ],
      prop(e, anima_et_angelus, differing_solely_by_the_union_of_the_soul_with_the_body)).

%   Ad 1: the argument proceeds of the proximate and natural end;
%   eternal happiness is the ultimate and supernatural end.
solutio(st(i, 75, 7), 1, distinguo(unumquodque_ad_finem_per_naturam_speciei, sensus(de_fine_proximo_et_naturali), sensus(de_fine_ultimo_et_supernaturali))).
solutio(st(i, 75, 7), 2, nego(ultima_differentia_nobilissima)).
solutio(st(i, 75, 7), 3, nego(anima_differt_ab_angelo_nisi_unione)).

st_cite(unumquodque_ad_finem_per_naturam_speciei, 'unumquodque enim ordinatur ad proprium finem per naturam suae speciei, per quam habet inclinationem ad finem', 'for each thing is ordained to its proper end by the nature of its species, whence is derived its inclination for that end').
st_cite(idem_finis_animae_et_angeli, 'sed idem est finis animae et Angeli, scilicet beatitudo aeterna', 'but the end of the soul is the same as that of an angel—namely, eternal happiness').
st_cite(nihil_nobilius_quam_intellectuale_esse, 'sed nihil est nobilius in Angelo et anima quam intellectuale esse', 'but there is nothing nobler either in an angel or in the soul than their intellectual nature').
st_cite(ultima_differentia_nobilissima, 'ultima differentia specifica est nobilissima, quia complet rationem speciei; ... ergo conveniunt anima et Angelus in ultima differentia specifica', 'the ultimate specific difference is the noblest, because it completes the nature of the species; ... therefore the soul and the angel agree in the ultimate specific difference').
st_cite(conveniunt_in_ultima_differentia_ergo_una_species, '(implicitum:) quae conveniunt in ultima differentia specifica, sunt unius speciei', '(implicit:) things that agree in the ultimate specific difference belong to the same species').
st_cite(anima_differt_ab_angelo_nisi_unione, 'anima ab Angelo differre non videtur nisi per hoc, quod est corpori unita', 'it seems that the soul does not differ from an angel except in its union with the body').
st_cite(corpus_extra_essentiam_animae, 'corpus autem, cum sit extra essentiam animae, non videtur ad eius speciem pertinere', 'but as the body is outside the essence of the soul, it seems that it does not belong to its species').
st_cite(quorum_diversae_operationes_differunt_specie, 'quorum sunt diversae operationes naturales, ipsa differunt specie', 'things which have different natural operations are of different species').
st_cite(animae_et_angeli_diversae_operationes, 'sed animae et Angeli sunt diversae operationes naturales, quia ut dicit Dionysius, VII cap. de Div. Nom., mentes angelicae simplices et beatos intellectus habent, non de visibilibus congregantes divinam cognitionem; cuius contrarium postmodum de anima dicit', 'but the natural operations of the soul and of an angel are different; since, as Dionysius says (Div. Nom. vii), "Angelic minds have simple and blessed intelligence, not gathering their knowledge of Divine things from visible things"; subsequently he says the contrary to this of the soul').
st_cite(in_incorporeis_non_diversitas_numero_sine_specie, 'in substantiis incorporeis non potest esse diversitas secundum numerum absque diversitate secundum speciem, et absque naturali inaequalitate', 'in incorporeal substances there cannot be diversity of number without diversity of species and inequality of nature').
st_cite(angelus_et_anima_substantiae_incorporeae, 'nec poterit dici materia haec alia ab illa, nisi secundum divisionem quantitativam, quae non habet locum in substantiis incorporeis, cuiusmodi sunt Angelus et anima', 'but one matter cannot be distinct from another, except by a distinction of quantity, which has no place in these incorporeal substances, such as an angel and the soul').
st_cite(intellectuale_indeterminatum, 'differentia specifica ultima est nobilissima, inquantum est maxime determinata, per modum quo actus est nobilior potentia; sic autem intellectuale non est nobilissimum, quia est indeterminatum et commune ad multos intellectualitatis gradus', 'the ultimate specific difference is the noblest because it is the most determinate, in the same way as actuality is nobler than potentiality; thus, however, the intellectual faculty is not the noblest, because it is indeterminate and common to many degrees of intellectuality').
st_cite(anima_et_angelus_intellectuales, '(implicitum:) anima et Angelus conveniunt in intellectuali esse, ut obiectio dicit; unde sicut non omnia sensibilia sunt unius speciei, ita nec omnia intellectualia', '(implicit:) the soul and the angel agree in intellectual nature, as the objection says; hence, as all sensible things are not of one species, so neither are all intellectual things of one species').
st_cite(differentes_gradu_non_sola_unione, '(implicitum:) quae differunt gradu intellectualitatis, non differunt sola unione ad corpus', '(implicit:) things that differ in grade of intellectuality do not differ only in union with the body').
st_cite(anima_inferiorem_gradum_tenet, 'et hoc ipsum quod anima quodammodo indiget corpore ad suam operationem, ostendit quod anima tenet inferiorem gradum intellectualitatis quam Angelus, qui corpori non unitur', 'and the very fact that the soul in a certain way requires the body for its operation, proves that the soul is endowed with a grade of intellectuality inferior to that of an angel, who is not united to a body').
