/*  summa/prima_pars/q029.pl -- I q.29, De personis divinis: the
    arguments of the four articles.

    "Person" is the special name of singulars of a rational nature,
    which have dominion over their acts; so Boethius fittingly defines
    it as an individual substance of a rational nature (a.1).  What
    "subsistence", "thing of nature" and "hypostasis" signify in the
    whole genus of substance, "person" signifies among rational
    substances; it is not the same as the essence, which the definition
    signifies (a.2).  As "person" signifies what is most perfect in all
    nature, it is fittingly said of God, more excellently than of
    creatures (a.3).  A divine person signifies what is distinct in the
    divine nature, which is only by relation of origin, and relation in
    God is subsistent: so "person" in God signifies relation as
    subsisting (a.4).

    aa.2-4 are about names, so their subjects are the names themselves
    ("nomen personae"), singular terms.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum sit conveniens definitio personae quam Boetius assignat.

conclusio(st(i, 29, 1), prop(a, definitio_boetii, a_fitting_definition_of_person)).

ratio(st(i, 29, 1), obj(1),
      [ nullum_singulare_definitur - prop(e, a_singular, definable),
        persona_significat_singulare - prop(a, a_person, a_singular),
        persona_inconvenienter_definitur - if(prop(e, a_person, definable), prop(e, definitio_boetii, a_fitting_definition_of_person)) ],
      prop(e, definitio_boetii, a_fitting_definition_of_person)).
ratio(st(i, 29, 1), obj(2),
      [ aut_prima_aut_secunda - prop(a, substantia_in_definitione_personae, taken_either_for_first_or_for_second_substance),
        superflue_vel_falso - prop(a, taken_either_for_first_or_for_second_substance, making_the_definition_superfluous_or_false),
        definitio_male_assignata - if(prop(a, substantia_in_definitione_personae, making_the_definition_superfluous_or_false), prop(e, definitio_boetii, a_fitting_definition_of_person)) ],
      prop(e, definitio_boetii, a_fitting_definition_of_person)).
ratio(st(i, 29, 1), obj(3),
      [ nomen_intentionis_non_ponendum - prop(e, containing_a_name_of_intention, a_fitting_definition_of_person),
        individuum_nomen_intentionis - prop(a, definitio_boetii, containing_a_name_of_intention) ],
      prop(e, definitio_boetii, a_fitting_definition_of_person)).
ratio(st(i, 29, 1), obj(4),
      [ natura_principium_motus - prop(a, a_nature, a_principle_of_motion_and_rest),
        persona_in_immobilibus - if(prop(a, a_nature, a_principle_of_motion_and_rest), prop(e, definitio_boetii, a_fitting_definition_of_person)) ],
      prop(e, definitio_boetii, a_fitting_definition_of_person)).
ratio(st(i, 29, 1), obj(5),
      [ anima_separata_substantia - prop(a, anima_separata, an_individual_substance_of_a_rational_nature),
        anima_non_persona - prop(e, anima_separata, a_person),
        inconvenienter_sic_definitur - if(prop(o, an_individual_substance_of_a_rational_nature, a_person), prop(e, definitio_boetii, a_fitting_definition_of_person)) ],
      prop(e, definitio_boetii, a_fitting_definition_of_person)).
%   The individual is found in a special way in the genus of substance,
%   and in a yet more special and perfect way in rational substances,
%   which act of themselves; their special name is "person": so the
%   definition puts "individual substance" for the singular in the
%   genus of substance, and adds "of a rational nature".
ratio(st(i, 29, 1), respondeo,
      [ substantia_individua_rationalis_naturae - prop(a, definitio_boetii, signifying_the_singular_in_the_genus_of_substance_and_among_rational_substances),
        speciale_nomen_persona - prop(a, signifying_the_singular_in_the_genus_of_substance_and_among_rational_substances, a_fitting_definition_of_person) ],
      prop(a, definitio_boetii, a_fitting_definition_of_person)).

%   Ad 1: this or that singular cannot be defined, but what belongs to
%   the common ratio of singularity can.
solutio(st(i, 29, 1), 1, distinguo(nullum_singulare_definitur, sensus(hoc_singulare_vel_illud), sensus(id_quod_pertinet_ad_communem_rationem_singularitatis))).
%   Ad 2: better, substance is taken commonly, as divided into first and
%   second, and "individual" draws it to stand for first substance.
solutio(st(i, 29, 1), 2, distinguo(aut_prima_aut_secunda, sensus(ut_substantia_communiter_accepta_per_individua_trahatur_ad_primam), sensus(ut_substantia_determinate_pro_prima_vel_secunda_accipiatur))).
%   Ad 3: names of intention may be used to define things when taken
%   for names of things that have not been imposed: "individual" stands
%   for the mode of subsisting proper to particular substances.
solutio(st(i, 29, 1), 3, distinguo(nomen_intentionis_non_ponendum, sensus(nomen_intentionis_ut_intentio_tantum), sensus(nomen_intentionis_acceptum_pro_nomine_rei_non_posito))).
%   Ad 4: "nature" here is the essence of each thing, which its
%   definition signifies, not the principle of motion of the Physics.
solutio(st(i, 29, 1), 4, distinguo(natura_principium_motus, sensus(natura_ut_principium_intrinsecum_motus), sensus(natura_ut_essentia_quam_significat_definitio))).
%   Ad 5: the soul is a part of the human species and keeps its
%   unibility, so it is not the individual substance that is a
%   hypostasis or first substance.
solutio(st(i, 29, 1), 5, distinguo(anima_separata_substantia, sensus(ut_aliquid_individuum_separatum), sensus(ut_substantia_individua_quae_est_hypostasis_vel_substantia_prima))).

st_cite(nullum_singulare_definitur, 'nullum enim singulare definitur', 'no singular subject is subject to definition').
st_cite(persona_significat_singulare, 'sed persona significat quoddam singulare', 'but person signifies something singular').
st_cite(persona_inconvenienter_definitur, 'ergo persona inconvenienter definitur', 'therefore person is improperly defined').
st_cite(aut_prima_aut_secunda, 'substantia, prout ponitur in definitione personae, aut sumitur pro substantia prima, aut pro substantia secunda', 'substance as placed above in the definition of person, is either first substance, or second substance').
st_cite(superflue_vel_falso, 'si pro substantia prima, superflue additur individua, quia substantia prima est substantia individua; si vero stat pro substantia secunda, falso additur, et est oppositio in adiecto, nam secundae substantiae dicuntur genera vel species', 'if it is the former, the word individual is superfluous, because first substance is individual substance; if it stands for second substance, the word individual is false, for there is contradiction of terms; since second substances are the genera or species').
st_cite(definitio_male_assignata, 'ergo definitio est male assignata', 'therefore this definition is incorrect').
st_cite(nomen_intentionis_non_ponendum, 'nomen intentionis non debet poni in definitione rei; cum igitur persona sit nomen rei, significat enim substantiam quandam rationalis naturae', 'an intentional term must not be included in the definition of a thing; since person is the name of a thing, for it signifies a substance of a rational nature').
st_cite(individuum_nomen_intentionis, 'inconvenienter individuum, quod est nomen intentionis, in eius definitione ponitur', 'the word individual which is an intentional name comes improperly into the definition').
st_cite(natura_principium_motus, 'natura est principium motus et quietis in eo in quo est per se et non per accidens, ut dicitur in II Physic.', 'nature is the principle of motion and rest, in those things in which it is essentially, and not accidentally, as stated in Phys. ii').
st_cite(persona_in_immobilibus, 'sed persona est in rebus immobilibus, sicut in Deo et in Angelis; non ergo in definitione personae debuit poni natura, sed magis essentia', 'but person exists in things immovable, as in God, and in the angels; therefore the word nature ought not to enter into the definition of person, but the word should rather be essence').
st_cite(anima_separata_substantia, 'anima separata est rationalis naturae individua substantia', 'the separated soul is an individual substance of the rational nature').
st_cite(anima_non_persona, 'non autem est persona', 'but it is not a person').
st_cite(inconvenienter_sic_definitur, 'inconvenienter ergo persona sic definitur', 'therefore person is not properly defined as above').
st_cite(substantia_individua_rationalis_naturae, 'et ideo in praedicta definitione personae ponitur substantia individua, inquantum significat singulare in genere substantiae, additur autem rationalis naturae, inquantum significat singulare in rationalibus substantiis', 'hence, in the above definition of person, the term individual substance is placed to signify the singular in the genus of substance; and the term rational nature is added, as signifying the singular in rational substances').
st_cite(speciale_nomen_persona, 'speciali quodam modo individuum invenitur in genere substantiae; sed adhuc quodam specialiori et perfectiori modo invenitur particulare et individuum in substantiis rationalibus, quae habent dominium sui actus; et ideo inter ceteras substantias quoddam speciale nomen habent singularia rationalis naturae, et hoc nomen est persona', 'the individual is found in a special manner in the genus of substance; further still, in a more special and perfect way, the particular and the individual are found in the rational substances which have dominion over their own actions; therefore also the individuals of the rational nature have a special name even among other substances; and this name is person').

%   ================================================================
%   a.2  Utrum persona sit idem quod hypostasis, subsistentia et
%        essentia.

conclusio(st(i, 29, 2), prop(a, nomen_personae, signifying_a_subsistence_and_hypostasis_of_a_rational_nature)).
conclusio(st(i, 29, 2), prop(e, nomen_personae, the_same_in_signification_as_hypostasis)).
conclusio(st(i, 29, 2), prop(e, nomen_personae, the_same_in_signification_as_subsistence)).
conclusio(st(i, 29, 2), prop(e, nomen_personae, the_same_in_signification_as_essence)).

ratio(st(i, 29, 2), obj(1),
      [ graeci_hypostaseos_nomine - prop(a, nomen_hypostasis, signifying_an_individual_substance_of_a_rational_nature),
        hoc_significat_nomen_personae - if(prop(a, nomen_hypostasis, signifying_an_individual_substance_of_a_rational_nature), prop(a, nomen_personae, the_same_in_signification_as_hypostasis)) ],
      prop(a, nomen_personae, the_same_in_signification_as_hypostasis)).
ratio(st(i, 29, 2), obj(2),
      [ tres_subsistentias - prop(a, nomen_subsistentiae, said_of_god_in_the_plural_as_three_persons),
        nisi_idem_significarent - if(prop(a, nomen_subsistentiae, said_of_god_in_the_plural_as_three_persons), prop(a, nomen_personae, the_same_in_signification_as_subsistence)) ],
      prop(a, nomen_personae, the_same_in_signification_as_subsistence)).
ratio(st(i, 29, 2), obj(3),
      [ usia_compositum - prop(a, nomen_essentiae, signifying_the_composite_of_matter_and_form),
        compositum_hypostasis_et_persona - if(prop(a, nomen_essentiae, signifying_the_composite_of_matter_and_form), prop(a, nomen_personae, the_same_in_signification_as_essence)) ],
      prop(a, nomen_personae, the_same_in_signification_as_essence)).
%   The 4th and 5th are the Leonine "sed contra": they conclude truly
%   that "person" differs from "subsistence" and "hypostasis", but from
%   premisses that the replies correct.
sed_contra_correcta(st(i, 29, 2), 4).
sed_contra_correcta(st(i, 29, 2), 5).
ratio(st(i, 29, 2), obj(4),
      [ genera_et_species_subsistunt - prop(a, nomen_subsistentiae, said_of_genera_and_species_as_subsisting),
        non_sunt_idem_quod_subsistentiae - if(prop(a, nomen_subsistentiae, said_of_genera_and_species_as_subsisting), prop(e, nomen_personae, the_same_in_signification_as_subsistence)) ],
      prop(e, nomen_personae, the_same_in_signification_as_subsistence)).
ratio(st(i, 29, 2), obj(5),
      [ hypostasis_dicitur_materia - prop(a, nomen_hypostasis, signifying_matter),
        neque_forma_neque_materia_persona - if(prop(a, nomen_hypostasis, signifying_matter), prop(e, nomen_personae, the_same_in_signification_as_hypostasis)) ],
      prop(e, nomen_personae, the_same_in_signification_as_hypostasis)).
%   Substance is said in two ways: the quiddity, which the definition
%   signifies, the essence; and the subject or suppositum subsisting in
%   the genus of substance, named "subsistence", "thing of nature" and
%   "hypostasis" under three considerations; what these three signify
%   in the whole genus of substance, "person" signifies in the genus of
%   rational substances.
ratio(st(i, 29, 2), respondeo,
      [ persona_in_genere_rationalium - prop(a, nomen_personae, signifying_among_rational_substances_what_the_three_names_signify_in_all_substances),
        ergo_subsistentia_rationalis - prop(a, signifying_among_rational_substances_what_the_three_names_signify_in_all_substances, signifying_a_subsistence_and_hypostasis_of_a_rational_nature) ],
      prop(a, nomen_personae, signifying_a_subsistence_and_hypostasis_of_a_rational_nature)).
ratio(st(i, 29, 2), respondeo(2),
      [ persona_in_genere_rationalium_2 - prop(a, nomen_personae, signifying_among_rational_substances_what_the_three_names_signify_in_all_substances),
        hypostasis_in_toto_genere - prop(e, signifying_among_rational_substances_what_the_three_names_signify_in_all_substances, the_same_in_signification_as_hypostasis) ],
      prop(e, nomen_personae, the_same_in_signification_as_hypostasis)).
ratio(st(i, 29, 2), respondeo(3),
      [ persona_in_genere_rationalium_3 - prop(a, nomen_personae, signifying_among_rational_substances_what_the_three_names_signify_in_all_substances),
        subsistentia_in_toto_genere - prop(e, signifying_among_rational_substances_what_the_three_names_signify_in_all_substances, the_same_in_signification_as_subsistence) ],
      prop(e, nomen_personae, the_same_in_signification_as_subsistence)).
ratio(st(i, 29, 2), respondeo(4),
      [ persona_subiectum_subsistens - prop(a, nomen_personae, signifying_a_subject_subsisting_in_the_genus_of_substance),
        substantia_dupliciter - prop(e, signifying_a_subject_subsisting_in_the_genus_of_substance, the_same_in_signification_as_essence) ],
      prop(e, nomen_personae, the_same_in_signification_as_essence)).
%   Ad 2: the Latins say "subsistence" for the Greek "hypostasis",
%   since "substance", which answers to it, is equivocal with us.
ratio(st(i, 29, 2), ad(2),
      [ maluerunt_transferre_subsistentiam - prop(a, nomen_subsistentiae, put_by_the_latins_for_hypostasis_lest_there_be_occasion_of_error) ],
      prop(a, nomen_subsistentiae, put_by_the_latins_for_hypostasis_lest_there_be_occasion_of_error)).
%   Ad 4: subsisting belongs to the individuals under genera and
%   species, not to genera and species themselves.
ratio(st(i, 29, 2), ad(4),
      [ individuis_competit_subsistere - prop(a, nomen_subsistentiae, said_of_genera_and_species_only_as_the_individuals_under_them_subsist) ],
      prop(a, nomen_subsistentiae, said_of_genera_and_species_only_as_the_individuals_under_them_subsist)).
%   Ad 5: Boethius attributes hypostasis to matter as matter is the
%   principle of standing under.
ratio(st(i, 29, 2), ad(5),
      [ materia_principium_substandi - prop(a, nomen_hypostasis, attributed_to_matter_as_the_principle_of_substanding) ],
      prop(a, nomen_hypostasis, attributed_to_matter_as_the_principle_of_substanding)).

%   Ad 1: "hypostasis" by its proper signification means any individual
%   of substance; by usage, the individual of a rational nature.
solutio(st(i, 29, 2), 1, distinguo(graeci_hypostaseos_nomine, sensus(ex_usu_loquendi_ratione_excellentiae), sensus(ex_propria_significatione_nominis))).
solutio(st(i, 29, 2), 2, nego(nisi_idem_significarent)).
%   Ad 3: the essence signifies the composite of common matter and form,
%   as principles of the species; the composite of this matter and this
%   form has the ratio of hypostasis and person.
solutio(st(i, 29, 2), 3, distinguo(usia_compositum, sensus(compositum_ex_materia_et_forma_communi_prout_principia_speciei), sensus(compositum_ex_hac_materia_et_hac_forma))).
%   Ad 4: genera and species are said to subsist inasmuch as subsisting
%   belongs to the individuals under them, not that they subsist, except
%   in Plato's opinion.
solutio(st(i, 29, 2), 4, distinguo(genera_et_species_subsistunt, sensus(inquantum_individuis_sub_generibus_et_speciebus_competit_subsistere), sensus(quod_ipsa_genera_et_species_subsistant))).
%   Ad 5: Boethius attributes hypostasis to matter as matter is the
%   principle of standing under, and subsistence to form as form is the
%   principle of subsisting.
solutio(st(i, 29, 2), 5, distinguo(hypostasis_dicitur_materia, sensus(ut_materia_est_principium_substandi), sensus(ut_ipsa_materia_sit_hypostasis))).

st_cite(graeci_hypostaseos_nomine, 'dicit enim Boetius, in libro de Duab. Natur., quod Graeci naturae rationalis individuam substantiam hypostaseos nomine vocaverunt', 'Boethius says (De Duab. Nat.) that the Greeks called the individual substance of the rational nature by the name hypostasis').
st_cite(hoc_significat_nomen_personae, 'sed hoc etiam, apud nos, significat nomen personae; ergo persona omnino idem est quod hypostasis', 'but this is also what person signifies with us; therefore person is altogether the same as hypostasis').
st_cite(tres_subsistentias, 'sicut in divinis dicimus tres personas, ita in divinis dicimus tres subsistentias', 'as we say there are three persons in God, so we say there are in God three subsistences').
st_cite(nisi_idem_significarent, 'quod non esset, nisi persona et subsistentia idem significarent; ergo idem significant persona et subsistentia', 'which would not be the case unless person and subsistence had the same meaning; therefore person and subsistence mean the same').
st_cite(usia_compositum, 'Boetius dicit, in commento praedicamentorum, quod usia, quod est idem quod essentia, significat compositum ex materia et forma', 'Boethius says (Com. Praed.) that ousia, which is the same as essence, signifies a being composed of matter and form').
st_cite(compositum_hypostasis_et_persona, 'id autem quod est compositum ex materia et forma, est individuum substantiae, quod et hypostasis et persona dicitur; ergo omnia praedicta nomina idem significare videntur', 'but that which is composed of matter and form is the individual substance called hypostasis and person; therefore all the aforesaid names seem to have the same meaning').
st_cite(genera_et_species_subsistunt, 'Boetius dicit, in libro de Duab. Natur., quod genera et species subsistunt tantum; individua vero non modo subsistunt, verum etiam substant; sed a subsistendo dicuntur subsistentiae, sicut a substando substantiae vel hypostases', 'Boethius says (De Duab. Nat.) that genera and species only subsist; whereas individuals are not only subsistent, but also substand; but subsistences are so called from subsisting, as substance or hypostasis is so called from substanding').
st_cite(non_sunt_idem_quod_subsistentiae, 'cum igitur esse hypostases vel personas non conveniat generibus vel speciebus, hypostases vel personae non sunt idem quod subsistentiae', 'therefore, since genera and species are not hypostases or persons, these are not the same as subsistences').
st_cite(hypostasis_dicitur_materia, 'Boetius dicit, in commento praedicamentorum, quod hypostasis dicitur materia, usiosis autem, idest subsistentia, dicitur forma', 'Boethius says (Com. Praed.) that matter is called hypostasis, and form is called ousiosis, that is, subsistence').
st_cite(individuis_competit_subsistere, 'Boetius dicit genera et species subsistere, inquantum individuis aliquibus competit subsistere, ex eo quod sunt sub generibus et speciebus in praedicamento substantiae comprehensis, non quod ipsae species vel genera subsistant, nisi secundum opinionem Platonis', 'Boethius says that genera and species subsist, inasmuch as it belongs to some individual things to subsist, from the fact that they belong to genera and species comprised in the predicament of substance, but not because the species and genera themselves subsist; except in the opinion of Plato').
st_cite(materia_principium_substandi, 'propter hoc ergo hypostasim attribuit materiae, et usiosim, sive subsistentiam, formae, quia materia est principium substandi, et forma est principium subsistendi', 'for this reason Boethius attributes hypostasis to matter, and ousiosis, or subsistence, to the form, because the matter is the principle of substanding, and form is the principle of subsisting').
st_cite(neque_forma_neque_materia_persona, 'sed neque forma neque materia potest dici persona; ergo persona differt a praedictis', 'but neither form nor matter can be called person; therefore person differs from the others').
st_cite(persona_in_genere_rationalium, 'quod autem haec tria nomina significant communiter in toto genere substantiarum, hoc nomen persona significat in genere rationalium substantiarum', 'what these three names signify in common to the whole genus of substances, this name person signifies in the genus of rational substances').
st_cite(ergo_subsistentia_rationalis, 'secundum enim quod per se existit et non in alio, vocatur subsistentia; secundum vero quod supponitur accidentibus, dicitur hypostasis vel substantia', 'for, as it exists in itself and not in another, it is called subsistence; as it underlies some accident, it is called hypostasis or substance').
st_cite(persona_in_genere_rationalium_2, 'hoc nomen persona significat in genere rationalium substantiarum', 'this name person signifies in the genus of rational substances').
st_cite(hypostasis_in_toto_genere, 'hypostasis, apud Graecos, ex propria significatione nominis habet quod significet quodcumque individuum substantiae (ad 1)', 'the term hypostasis with the Greeks, by the very signification of the word, signifies any individual of the genus substance (ad 1)').
st_cite(persona_in_genere_rationalium_3, 'quod haec tria nomina significant communiter in toto genere substantiarum, hoc nomen persona significat in genere rationalium substantiarum', 'what these three names signify in common to the whole genus of substances, this name person signifies in the genus of rational substances').
st_cite(subsistentia_in_toto_genere, '(implicitum:) subsistentia significat communiter in toto genere substantiarum, non in genere rationalium tantum', '(implied:) subsistence signifies in common to the whole genus of substances, not to rational substances only').
st_cite(persona_subiectum_subsistens, 'alio modo dicitur substantia subiectum vel suppositum quod subsistit in genere substantiae', 'in another sense substance means a subject or suppositum, which subsists in the genus of substance').
st_cite(substantia_dupliciter, 'substantia dicitur dupliciter; uno modo dicitur substantia quidditas rei, quam significat definitio, quam quidem substantiam Graeci usiam vocant, quod nos essentiam dicere possumus', 'substance is twofold; in one sense it means the quiddity of a thing, signified by its definition, which the Greeks call ousia, what we may call essence').
st_cite(maluerunt_transferre_subsistentiam, 'quia nomen substantiae, quod secundum proprietatem significationis respondet hypostasi, aequivocatur apud nos, cum quandoque significet essentiam, quandoque hypostasim; ne possit esse erroris occasio, maluerunt pro hypostasi transferre subsistentiam, quam substantiam', 'because the word substance, which, according to the proper meaning, corresponds to hypostasis, is used among us in an equivocal manner, since it sometimes means essence, and sometimes means hypostasis, in order to avoid any occasion of error, it was thought preferable to use subsistence for hypostasis, rather than substance').

%   ================================================================
%   a.3  Utrum nomen personae sit ponendum in divinis.

conclusio(st(i, 29, 3), prop(a, nomen_personae, fittingly_said_of_god)).
conclusio(st(i, 29, 3), prop(e, nomen_personae, said_of_god_only_metaphorically)).

ratio(st(i, 29, 3), obj(1),
      [ non_audendum_dicere - if(prop(e, nomen_personae, expressed_in_holy_scripture), prop(e, nomen_personae, fittingly_said_of_god)),
        non_exprimitur_in_scriptura - prop(e, nomen_personae, expressed_in_holy_scripture) ],
      prop(e, nomen_personae, fittingly_said_of_god)).
ratio(st(i, 29, 3), obj(2),
      [ traductum_ex_comoediis - prop(a, nomen_personae, taken_from_the_masks_of_comedies_and_tragedies),
        nisi_secundum_metaphoram - prop(a, taken_from_the_masks_of_comedies_and_tragedies, said_of_god_only_metaphorically) ],
      prop(a, nomen_personae, said_of_god_only_metaphorically)).
ratio(st(i, 29, 3), obj(3),
      [ omnis_persona_hypostasis - if(prop(e, nomen_hypostasis, fittingly_said_of_god), prop(e, nomen_personae, fittingly_said_of_god)),
        venenum_sub_melle - prop(e, nomen_hypostasis, fittingly_said_of_god) ],
      prop(e, nomen_personae, fittingly_said_of_god)).
ratio(st(i, 29, 3), obj(4),
      [ removetur_definitio_et_definitum - if(prop(e, god, an_individual_substance_of_a_rational_nature), prop(e, nomen_personae, fittingly_said_of_god)),
        definitio_non_competit_deo - prop(e, god, an_individual_substance_of_a_rational_nature) ],
      prop(e, nomen_personae, fittingly_said_of_god)).
ratio(st(i, 29, 3), sed_contra,
      [ alia_est_persona_patris - prop(a, nomen_personae, fittingly_said_of_god) ],
      prop(a, nomen_personae, fittingly_said_of_god)).
%   "Person" signifies what is most perfect in all nature, the
%   subsistent in a rational nature; whatever is of perfection is to be
%   attributed to God, whose essence contains every perfection.
ratio(st(i, 29, 3), respondeo,
      [ persona_perfectissimum - prop(a, nomen_personae, signifying_what_is_most_perfect_in_all_nature),
        omne_perfectionis_deo_attribuendum - prop(a, signifying_what_is_most_perfect_in_all_nature, fittingly_said_of_god) ],
      prop(a, nomen_personae, fittingly_said_of_god)).
%   Not in the same way as of creatures, but more excellently, as the
%   other names imposed by us on creatures and attributed to God.
ratio(st(i, 29, 3), respondeo(2),
      [ persona_perfectissimum_2 - prop(a, nomen_personae, signifying_what_is_most_perfect_in_all_nature),
        excellentiori_modo - prop(e, signifying_what_is_most_perfect_in_all_nature, said_of_god_only_metaphorically) ],
      prop(e, nomen_personae, said_of_god_only_metaphorically)).
%   Ad 1: what the name signifies is asserted of God in many places of
%   Scripture, that He is most of all being by Himself and most
%   perfectly understanding.
ratio(st(i, 29, 3), ad(1),
      [ id_quod_nomen_significat_in_scriptura - prop(a, nomen_personae, signifying_what_holy_scripture_asserts_of_god) ],
      prop(a, nomen_personae, signifying_what_holy_scripture_asserts_of_god)).

solutio(st(i, 29, 3), 1, distinguo(non_audendum_dicere, sensus(de_eo_quod_scriptura_non_tradit_nec_voce_nec_sensu), sensus(de_nomine_cuius_significatum_in_scriptura_asseritur_de_deo))).
%   Ad 2: the name does not belong to God as to that from which it was
%   imposed, but most of all as to what it was imposed to signify,
%   dignity.
solutio(st(i, 29, 3), 2, distinguo(nisi_secundum_metaphoram, sensus(quantum_ad_id_a_quo_impositum_est_nomen), sensus(quantum_ad_id_ad_quod_significandum_imponitur))).
%   Ad 3: "hypostasis" does not befit God as to that from which it was
%   imposed, since He does not stand under accidents, but as to what it
%   was imposed to signify, a subsisting thing.
solutio(st(i, 29, 3), 3, distinguo(venenum_sub_melle, sensus(quantum_ad_id_a_quo_est_impositum_ut_substet_accidentibus), sensus(quantum_ad_id_quod_impositum_est_ad_significandum_rem_subsistentem))).
%   Ad 4: God is of a rational nature as "ratio" means intellectual
%   nature, not discourse; individual as it means incommunicability, not
%   as matter is the principle of individuation; substance as it
%   signifies existing by itself.
solutio(st(i, 29, 3), 4, distinguo(definitio_non_competit_deo, sensus(ratio_ut_discursus_individuum_per_materiam_substantia_ut_substans_accidentibus), sensus(ratio_ut_intellectualis_natura_individuum_ut_incommunicabile_substantia_ut_per_se_existens))).

st_cite(non_audendum_dicere, 'dicit enim Dionysius, in principio de Div. Nom., universaliter non est audendum aliquid dicere nec cogitare de supersubstantiali occulta divinitate, praeter ea quae divinitus nobis ex sanctis eloquiis sunt expressa', 'Dionysius says (Div. Nom. i): no one should ever dare to say or think anything of the supersubstantial and hidden Divinity, beyond what has been divinely expressed to us by the oracles').
st_cite(non_exprimitur_in_scriptura, 'sed nomen personae non exprimitur nobis in sacra Scriptura novi vel veteris testamenti', 'but the name person is not expressed to us in the Old or New Testament').
st_cite(traductum_ex_comoediis, 'Boetius dicit, in libro de Duab. Natur., nomen personae videtur traductum ex his personis quae in comoediis tragoediisque homines repraesentabant', 'Boethius says (De Duab. Nat.): the word person seems to be taken from those persons who represented men in comedies and tragedies').
st_cite(nisi_secundum_metaphoram, 'sed hoc non potest competere in divinis, nisi forte secundum metaphoram; ergo nomen personae non dicitur de Deo nisi metaphorice', 'but this cannot apply to God, except in a metaphorical sense; therefore the word person is only applied to God metaphorically').
st_cite(omnis_persona_hypostasis, 'omnis persona est hypostasis', 'every person is a hypostasis').
st_cite(venenum_sub_melle, 'sed nomen hypostasis non videtur Deo competere, cum, secundum Boetium, significet id quod subiicitur accidentibus, quae in Deo non sunt; Hieronymus etiam dicit quod in hoc nomine hypostasis, venenum latet sub melle', 'but the word hypostasis does not apply to God, since, as Boethius says (De Duab. Nat.), it signifies what is the subject of accidents, which do not exist in God; Jerome also says that, in this word hypostasis, poison lurks in honey').
st_cite(removetur_definitio_et_definitum, 'a quocumque removetur definitio, et definitum', 'if a definition is denied of anything, the thing defined is also denied of it').
st_cite(definitio_non_competit_deo, 'sed definitio personae supra posita non videtur Deo competere; tum quia ratio importat discursivam cognitionem, quae non competit Deo; tum etiam quia Deus dici non potest individua substantia, cum principium individuationis sit materia, Deus autem immaterialis est; neque etiam accidentibus substat, ut substantia dici possit', 'but the definition of person, as given above, does not apply to God; both because reason implies a discursive knowledge, which does not apply to God; and also because God cannot be called an individual substance, since the principle of individuation is matter, while God is immaterial: nor is He the subject of accidents, so as to be called a substance').
st_cite(alia_est_persona_patris, 'dicitur in symbolo Athanasii, alia est persona patris, alia filii, alia spiritus sancti', 'in the Creed of Athanasius we say: one is the person of the Father, another of the Son, another of the Holy Ghost').
st_cite(persona_perfectissimum, 'persona significat id quod est perfectissimum in tota natura, scilicet subsistens in rationali natura', 'person signifies what is most perfect in all nature, that is, a subsistent individual of a rational nature').
st_cite(omne_perfectionis_deo_attribuendum, 'unde, cum omne illud quod est perfectionis, Deo sit attribuendum, eo quod eius essentia continet in se omnem perfectionem; conveniens est ut hoc nomen persona de Deo dicatur', 'hence, since everything that is perfect must be attributed to God, forasmuch as His essence contains every perfection, this name person is fittingly applied to God').
st_cite(persona_perfectissimum_2, 'persona significat id quod est perfectissimum in tota natura', 'person signifies what is most perfect in all nature').
st_cite(excellentiori_modo, 'non tamen eodem modo quo dicitur de creaturis, sed excellentiori modo; sicut et alia nomina quae, creaturis a nobis imposita, Deo attribuuntur', 'not, however, as it is applied to creatures, but in a more excellent way; as other names also, which, while giving them to creatures, we attribute to God').
st_cite(id_quod_nomen_significat_in_scriptura, 'licet nomen personae in Scriptura veteris vel novi testamenti non inveniatur dictum de Deo, tamen id quod nomen significat, multipliciter in sacra Scriptura invenitur assertum de Deo; scilicet quod est maxime per se ens, et perfectissime intelligens', 'although the word person is not found applied to God in Scripture, either in the Old or New Testament, nevertheless what the word signifies is found to be affirmed of God in many places of Scripture; as that He is the supreme self-subsisting being, and the most perfectly intelligent being').

%   ================================================================
%   a.4  Utrum hoc nomen persona significet relationem.

conclusio(st(i, 29, 4), prop(a, nomen_personae_in_divinis, signifying_relation)).

ratio(st(i, 29, 4), obj(1),
      [ ad_se_dicitur_persona - prop(a, nomen_personae_in_divinis, said_of_itself_and_not_relatively),
        ad_se_non_relatio - prop(e, said_of_itself_and_not_relatively, signifying_relation) ],
      prop(e, nomen_personae_in_divinis, signifying_relation)).
ratio(st(i, 29, 4), obj(2),
      [ quid_tres_tres_personae - prop(a, nomen_personae_in_divinis, answering_the_question_what),
        quid_quaerit_de_essentia - prop(e, answering_the_question_what, signifying_relation) ],
      prop(e, nomen_personae_in_divinis, signifying_relation)).
ratio(st(i, 29, 4), obj(3),
      [ definitio_personae_substantia - prop(a, nomen_personae_in_divinis, signifying_an_individual_substance_of_a_rational_nature),
        substantia_non_relatio - prop(e, signifying_an_individual_substance_of_a_rational_nature, signifying_relation) ],
      prop(e, nomen_personae_in_divinis, signifying_relation)).
ratio(st(i, 29, 4), obj(4),
      [ diceretur_aequivoce - if(prop(a, nomen_personae_in_divinis, signifying_relation), prop(a, nomen_personae_in_divinis, said_equivocally_of_god_and_of_men_and_angels)),
        non_aequivoce - prop(e, nomen_personae_in_divinis, said_equivocally_of_god_and_of_men_and_angels) ],
      prop(e, nomen_personae_in_divinis, signifying_relation)).
ratio(st(i, 29, 4), sed_contra,
      [ omne_nomen_ad_personas - prop(a, a_name_pertaining_to_the_persons, signifying_relation),
        nullum_magis_pertinet - prop(a, nomen_personae_in_divinis, a_name_pertaining_to_the_persons) ],
      prop(a, nomen_personae_in_divinis, signifying_relation)).
%   Person in any nature signifies what is distinct in that nature;
%   distinction in God is only by relations of origin, and relation in
%   God is not as an accident in a subject, but the divine essence
%   itself, so subsistent: a divine person signifies relation as
%   subsisting.
ratio(st(i, 29, 4), respondeo,
      [ persona_significat_distinctum - prop(a, nomen_personae_in_divinis, signifying_what_is_distinct_in_the_divine_nature),
        distinctio_per_relationes_originis - prop(a, signifying_what_is_distinct_in_the_divine_nature, signifying_relation) ],
      prop(a, nomen_personae_in_divinis, signifying_relation)).
%   Ad 4: a diverse ratio of the less common does not make the more
%   common equivocal, as horse and ass agree univocally in "animal".
ratio(st(i, 29, 4), ad(4),
      [ diversa_ratio_minus_communium - prop(a, nomen_personae_in_divinis, not_said_equivocally_from_the_diverse_ratio_of_the_less_common) ],
      prop(a, nomen_personae_in_divinis, not_said_equivocally_from_the_diverse_ratio_of_the_less_common)).

%   Ad 1: "person" is said of itself, as it signifies relation not by
%   way of relation, but by way of substance, which is a hypostasis.
solutio(st(i, 29, 4), 1, distinguo(ad_se_non_relatio, sensus(de_relatione_significata_per_modum_relationis), sensus(de_relatione_significata_per_modum_substantiae_quae_est_hypostasis))).
%   Ad 2: "what" sometimes asks of the nature, sometimes of the
%   suppositum, as "what swims in the sea?"
solutio(st(i, 29, 4), 2, distinguo(quid_quaerit_de_essentia, sensus(cum_quid_quaerit_de_natura_quam_significat_definitio), sensus(cum_quid_quaerit_suppositum))).
%   Ad 3: in the understanding of individual substance, that is,
%   distinct or incommunicable, relation is understood in God.
solutio(st(i, 29, 4), 3, distinguo(substantia_non_relatio, sensus(de_substantia_individua_ut_absolutum_in_creaturis), sensus(de_substantia_individua_idest_distincta_vel_incommunicabili_in_divinis))).
solutio(st(i, 29, 4), 4, nego(diceretur_aequivoce)).

st_cite(ad_se_dicitur_persona, 'dicit enim Augustinus, in VII de Trin., cum dicimus personam patris, non aliud dicimus quam substantiam patris; ad se quippe dicitur persona, non ad filium', 'Augustine says (De Trin. vii): when we speak of the person of the Father, we mean nothing else but the substance of the Father, for person is said in regard to Himself, and not in regard to the Son').
st_cite(ad_se_non_relatio, '(implicitum:) quod ad se dicitur, non relationem significat', '(implied:) what is said in regard to itself does not signify relation').
st_cite(quid_tres_tres_personae, 'sicut dicit Augustinus in eodem loco, cum dicitur, tres sunt qui testimonium dant in caelo, pater, verbum et spiritus sanctus; et quaeritur, quid tres? respondetur, tres personae', 'as Augustine says (De Trin. vii), when it is said, there are three who bear witness in heaven, the Father, the Word, and the Holy Ghost, and it is asked, three what? the answer is, three persons').
st_cite(quid_quaerit_de_essentia, 'quid quaerit de essentia; ergo hoc nomen persona significat essentiam', 'the interrogation what refers to essence; therefore person signifies essence').
st_cite(definitio_personae_substantia, 'secundum philosophum, IV Metaphys., id quod significatur per nomen, est eius definitio; sed definitio personae est rationalis naturae individua substantia, ut dictum est', 'according to the Philosopher (Metaph. iv), the meaning of a word is its definition; but the definition of person is this: the individual substance of the rational nature, as above stated').
st_cite(substantia_non_relatio, 'ergo hoc nomen persona significat substantiam', 'therefore person signifies substance').
st_cite(diceretur_aequivoce, 'persona in hominibus et Angelis non significat relationem, sed aliquid absolutum; si igitur in Deo significaret relationem, diceretur aequivoce de Deo et hominibus et Angelis', 'person in men and angels does not signify relation, but something absolute; therefore, if in God it signified relation, it would bear an equivocal meaning in God, in man, and in angels').
st_cite(non_aequivoce, '(implicitum:) nomen personae non dicitur aequivoce de Deo et hominibus et Angelis', '(implied:) the name person is not said equivocally of God, men and angels').
st_cite(omne_nomen_ad_personas, 'dicit Boetius, in libro de Trin., quod omne nomen ad personas pertinens, relationem significat', 'Boethius says (De Trin.) that every word that refers to the persons signifies relation').
st_cite(nullum_magis_pertinet, 'sed nullum nomen magis pertinet ad personas, quam hoc nomen persona', 'but no word belongs to person more strictly than the very word person itself').
st_cite(persona_significat_distinctum, 'persona igitur, in quacumque natura, significat id quod est distinctum in natura illa', 'person, therefore, in any nature, signifies what is distinct in that nature').
st_cite(distinctio_per_relationes_originis, 'distinctio autem in divinis non fit nisi per relationes originis; relatio autem in divinis non est sicut accidens inhaerens subiecto, sed est ipsa divina essentia, unde est subsistens; persona igitur divina significat relationem ut subsistentem', 'distinction in God is only by relation of origin; while relation in God is not as an accident in a subject, but is the divine essence itself; and so it is subsistent; therefore a divine person signifies a relation as subsisting').
st_cite(diversa_ratio_minus_communium, 'diversa ratio minus communium non facit aequivocationem in magis communi; unde non sequitur quod, licet in significatione personae divinae contineatur relatio, non autem in significatione angelicae personae vel humanae, quod nomen personae aequivoce dicatur', 'the different sense of the less common term does not produce equivocation in the more common; hence it does not follow that, although relation is contained in the signification of divine person, but not in that of an angelic or of a human person, the word person is used in an equivocal sense').
