/*  summa/prima_pars/q050.pl -- I q.50, De substantia angelorum
    absolute: the arguments of the five articles.

    The perfection of the universe requires intellectual creatures, and
    understanding is no act of a body, so the angel is incorporeal
    (a.1); every intellectual substance is wholly immaterial, so the
    angel is not composed of matter and form (a.2); the more perfect
    things are created in the greater excess, so the angels are in a
    multitude exceeding all material multitude (a.3); things of one
    species differ only materially, so no two angels are of one species
    (a.4); and a subsisting form cannot lose its being, so the angels
    are incorruptible by nature (a.5).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angelus sit omnino incorporeus.

conclusio(st(i, 50, 1), prop(a, angel, incorporeal)).
conclusio(st(i, 50, 1), prop(e, angel, corporeal)).

ratio(st(i, 50, 1), obj(1),
      [ incorporeus_quantum_ad_nos - prop(a, angel, incorporeal_only_as_regards_us),
        quod_incorporeum_quoad_nos_tantum - prop(e, incorporeal_only_as_regards_us, incorporeal) ],
      prop(e, angel, incorporeal)).
ratio(st(i, 50, 1), obj(2),
      [ nihil_movetur_nisi_corpus - prop(a, always_mobile, corporeal),
        angelus_semper_mobilis - prop(a, angel, always_mobile) ],
      prop(a, angel, corporeal)).
ratio(st(i, 50, 1), obj(3),
      [ omnis_creatura_circumscripta - prop(a, creature, circumscribed_by_limits),
        circumscribi_proprium_corporum - prop(a, circumscribed_by_limits, corporeal),
        angeli_dei_creaturae - prop(a, angel, creature) ],
      prop(a, angel, corporeal)).
ratio(st(i, 50, 1), sed_contra,
      [ qui_facit_angelos_spiritus - prop(a, angel, incorporeal) ],
      prop(a, angel, incorporeal)).
%   The perfection of the universe requires intellectual creatures, as
%   the effect imitates the cause by that whereby it produces, and God
%   produces by intellect and will; and understanding cannot be the act
%   of a body, which is limited to here and now.
ratio(st(i, 50, 1), respondeo,
      [ requiruntur_creaturae_intellectuales - prop(a, angel, an_intellectual_creature),
        intelligere_non_actus_corporis - prop(a, an_intellectual_creature, incorporeal) ],
      prop(a, angel, incorporeal)).
ratio(st(i, 50, 1), respondeo(2),
      [ omne_corpus_ad_hic_et_nunc - prop(e, an_intellectual_creature, corporeal),
        angelus_creatura_intellectualis - prop(a, angel, an_intellectual_creature) ],
      prop(e, angel, corporeal)).

%   Ad 1: incorporeal substances are a medium between God and bodies,
%   and the medium compared with one extreme seems the other; not that
%   there is anything of corporeal nature in them.
solutio(st(i, 50, 1), 1, distinguo(incorporeus_quantum_ad_nos, sensus(quia_medium_deo_comparatum_videtur_corporeum), sensus(quasi_in_eo_sit_aliquid_de_natura_corporea))).
%   Ad 2: motion there is taken as understanding and willing are called
%   motions; the argument is equivocal.
solutio(st(i, 50, 1), 2, distinguo(angelus_semper_mobilis, sensus(prout_intelligere_et_velle_motus_dicuntur), sensus(de_motu_quo_movetur_corpus))).
%   Ad 3: to be circumscribed by local limits belongs to bodies, by
%   essential limits to every creature.
solutio(st(i, 50, 1), 3, distinguo(circumscribi_proprium_corporum, sensus(terminis_localibus), sensus(terminis_essentialibus))).

st_cite(incorporeus_quantum_ad_nos, 'sed Damascenus dicit, in libro II, quod Angelus incorporeus et immaterialis dicitur quantum ad nos, sed comparatus ad Deum, corporeus et materialis invenitur', 'but Damascene says (De Fide Orth. ii) that an angel is said to be incorporeal and immaterial as regards us; whereas compared to God it is corporeal and material').
st_cite(quod_incorporeum_quoad_nos_tantum, 'illud enim quod est incorporeum solum quoad nos, et non quoad Deum, non est incorporeum simpliciter; ... non ergo est incorporeus simpliciter', 'for what is incorporeal only as regards ourselves, and not in relation to God, is not absolutely incorporeal; ... therefore he is not simply incorporeal').
st_cite(nihil_movetur_nisi_corpus, 'nihil movetur nisi corpus, ut probatur in VI Physic.', 'nothing is moved except a body, as the Philosopher says (Phys. vi)').
st_cite(angelus_semper_mobilis, 'sed Damascenus dicit ibidem quod Angelus est substantia intellectualis semper mobilis; Angelus ergo est substantia corporea', 'but Damascene says (De Fide Orth. ii) that an angel is an ever movable intellectual substance; therefore an angel is a corporeal substance').
st_cite(omnis_creatura_circumscripta, 'Ambrosius dicit, in libro de spiritu sancto, omnis creatura certis suae naturae circumscripta est limitibus', 'Ambrose says (De Spir. Sanct. i, 7): Every creature is limited within its own nature').
st_cite(circumscribi_proprium_corporum, 'circumscribi autem proprium est corporum; ergo omnis creatura est corporea', 'but to be limited belongs to bodies; therefore, every creature is corporeal').
st_cite(angeli_dei_creaturae, 'angeli autem sunt Dei creaturae, ut patet in Psalmo CXLVIII, laudate dominum, omnes Angeli eius; ... ipse mandavit, et creata sunt', 'now angels are God\'s creatures, as appears from Ps. 148:2: Praise ye the Lord, all His angels; ... He commanded, and they were created').
st_cite(qui_facit_angelos_spiritus, 'dicitur in Psalmo CIII, qui facit Angelos suos spiritus', 'it is said (Ps. 103:4): Who makes His angels spirits').
st_cite(requiruntur_creaturae_intellectuales, 'perfecta autem assimilatio effectus ad causam attenditur, quando effectus imitatur causam secundum illud per quod causa producit effectum; ... Deus autem creaturam producit per intellectum et voluntatem; ... unde ad perfectionem universi requiritur quod sint aliquae creaturae intellectuales', 'and the perfect assimilation of an effect to a cause is accomplished when the effect imitates the cause according to that whereby the cause produces the effect; ... now, God produces the creature by His intellect and will; ... hence the perfection of the universe requires that there should be intellectual creatures').
st_cite(intelligere_non_actus_corporis, 'intelligere autem non potest esse actus corporis, nec alicuius virtutis corporeae; ... unde necesse est ponere, ad hoc quod universum sit perfectum, quod sit aliqua incorporea creatura', 'now intelligence cannot be the action of a body, nor of any corporeal faculty; ... hence the perfection of the universe requires the existence of an incorporeal creature').
st_cite(omne_corpus_ad_hic_et_nunc, 'quia omne corpus determinatur ad hic et nunc', 'for every body is limited to here and now').
st_cite(angelus_creatura_intellectualis, '(implicitum:) Angelus est creatura intellectualis, quam requirit perfectio universi', '(implicit:) the angel is an intellectual creature, which the perfection of the universe requires').

%   ================================================================
%   a.2  Utrum Angelus sit compositus ex materia et forma.

conclusio(st(i, 50, 2), prop(e, angel, composed_of_matter_and_form)).
conclusio(st(i, 50, 2), prop(a, angel, a_form_without_matter)).

ratio(st(i, 50, 2), obj(1),
      [ omne_in_genere_ex_materia_et_forma - prop(a, in_the_genus_of_substance, composed_of_matter_and_form),
        angelus_in_genere_substantiae - prop(a, angel, in_the_genus_of_substance) ],
      prop(a, angel, composed_of_matter_and_form)).
ratio(st(i, 50, 2), obj(2),
      [ proprietates_materiae_recipere_et_substare - prop(a, receiving_and_being_a_subject, composed_of_matter_and_form),
        haec_inveniuntur_in_angelo - prop(a, angel, receiving_and_being_a_subject) ],
      prop(a, angel, composed_of_matter_and_form)).
ratio(st(i, 50, 2), obj(3),
      [ quod_est_forma_tantum_actus_purus - prop(a, a_form_without_matter, pure_act),
        angelus_non_actus_purus - prop(e, angel, pure_act) ],
      prop(e, angel, a_form_without_matter)).
ratio(st(i, 50, 2), obj(4),
      [ forma_non_in_materia_infinita - prop(a, a_form_without_matter, infinite),
        forma_angeli_non_infinita - prop(e, angel, infinite) ],
      prop(e, angel, a_form_without_matter)).
ratio(st(i, 50, 2), sed_contra,
      [ primae_creaturae_immateriales - prop(e, angel, composed_of_matter_and_form) ],
      prop(e, angel, composed_of_matter_and_form)).
%   Not one matter of spiritual and corporeal things, for it would be
%   subject to quantity; nor any matter at all in an intellectual
%   substance, for understanding is a wholly immaterial operation, and
%   operation follows the mode of the substance.
ratio(st(i, 50, 2), respondeo,
      [ intelligere_operatio_penitus_immaterialis - prop(e, an_intellectual_substance, composed_of_matter_and_form),
        angelus_substantia_intellectualis - prop(a, angel, an_intellectual_substance) ],
      prop(e, angel, composed_of_matter_and_form)).
ratio(st(i, 50, 2), respondeo(2),
      [ omnis_substantia_intellectualis_immaterialis - prop(a, angel, a_form_without_matter) ],
      prop(a, angel, a_form_without_matter)).
%   Ad 3: though there is no composition of form and matter in the
%   angel, there is act and potency: the subsisting form is to its
%   being as potency to act; only God is pure act.
ratio(st(i, 50, 2), ad(3),
      [ compositio_ex_esse_et_quod_est - prop(e, angel, pure_act) ],
      prop(e, angel, pure_act)).

%   Ad 1: in material things one thing determines (form) and another
%   is determined (matter), so genus and difference are taken from
%   different principles; in immaterial things from one and the same,
%   differing only in our consideration.
solutio(st(i, 50, 2), 1, distinguo(omne_in_genere_ex_materia_et_forma, sensus(in_rebus_materialibus_ubi_aliud_determinat_et_aliud_determinatur), sensus(in_rebus_immaterialibus))).
%   Ad 2: the argument would hold if the intellect received as matter
%   receives; but it receives the form according to the very nature of
%   a form.
solutio(st(i, 50, 2), 2, distinguo(proprietates_materiae_recipere_et_substare, sensus(si_idem_esset_modus_quo_recipit_intellectus_et_materia), sensus(cum_intellectus_recipiat_formam_secundum_rationem_formae))).
solutio(st(i, 50, 2), 3, nego(quod_est_forma_tantum_actus_purus)).
%   Ad 4: every creature is finite simply, in its being; immaterial
%   substances are infinite relatively, as their forms are not
%   received in anything else.
solutio(st(i, 50, 2), 4, distinguo(forma_non_in_materia_infinita, sensus(secundum_quid_quia_forma_non_recipitur_in_alio), sensus(simpliciter_secundum_esse))).

st_cite(omne_in_genere_ex_materia_et_forma, 'omne enim quod continetur sub aliquo genere, est compositum ex genere et differentia, ... sed genus sumitur ex materia, differentia vero ex forma, ut patet in VIII Metaphys.; ergo omne quod est in genere, est compositum ex materia et forma', 'for everything which is contained under any genus is composed of the genus, and of the difference which added to the genus makes the species; but the genus comes from the matter, and the difference from the form (Metaph. viii); therefore everything which is in a genus is composed of matter and form').
st_cite(angelus_in_genere_substantiae, 'sed Angelus est in genere substantiae; ergo est compositus ex materia et forma', 'but an angel is in the genus of substance; therefore he is composed of matter and form').
st_cite(proprietates_materiae_recipere_et_substare, 'in quocumque inveniuntur proprietates materiae, ibi invenitur materia; proprietates autem materiae sunt recipere et substare; unde dicit Boetius, in libro de Trin., quod forma simplex subiectum esse non potest', 'wherever the properties of matter exist, there is matter; now the properties of matter are to receive and to substand; whence Boethius says (De Trin.) that a simple form cannot be a subject').
st_cite(haec_inveniuntur_in_angelo, 'haec autem inveniuntur in Angelo; ergo Angelus est compositus ex materia et forma', 'and the above properties are found in the angel; therefore an angel is composed of matter and form').
st_cite(quod_est_forma_tantum_actus_purus, 'forma est actus; quod ergo est forma tantum, est actus purus', 'form is act; so what is form only is pure act').
st_cite(angelus_non_actus_purus, 'sed Angelus non est actus purus, hoc enim solius Dei est; ergo non est forma tantum, sed habet formam in materia', 'but an angel is not pure act, for this belongs to God alone; therefore an angel is not form only, but has a form in matter').
st_cite(forma_non_in_materia_infinita, 'forma proprie limitatur et finitur per materiam; forma ergo quae non est in materia, est forma infinita', 'form is properly limited and perfected by matter; so the form which is not in matter is an infinite form').
st_cite(forma_angeli_non_infinita, 'sed forma Angeli non est infinita, quia omnis creatura finita est; ergo forma Angeli est in materia', 'but the form of an angel is not infinite, for every creature is finite; therefore the form of an angel is in matter').
st_cite(primae_creaturae_immateriales, 'Dionysius dicit, IV cap. de Div. Nom., quod primae creaturae sicut incorporales et immateriales intelliguntur', 'Dionysius says (Div. Nom. iv): The first creatures are understood to be as immaterial as they are incorporeal').
st_cite(intelligere_operatio_penitus_immaterialis, 'sed adhuc ulterius impossibile est quod substantia intellectualis habeat qualemcumque materiam; operatio enim cuiuslibet rei est secundum modum substantiae eius; intelligere autem est operatio penitus immaterialis', 'but it is still further impossible for an intellectual substance to have any kind of matter; for the operation belonging to anything is according to the mode of its substance; now to understand is an altogether immaterial operation').
st_cite(angelus_substantia_intellectualis, '(implicitum:) Angelus est substantia intellectualis', '(implicit:) the angel is an intellectual substance').
st_cite(omnis_substantia_intellectualis_immaterialis, 'unde relinquitur quod omnis substantia intellectualis est omnino immaterialis', 'hence it follows that every intellectual substance is altogether immaterial').
st_cite(compositio_ex_esse_et_quod_est, 'licet in Angelo non sit compositio formae et materiae, est tamen in eo actus et potentia; ... subtracta ergo materia, et posito quod ipsa forma subsistat non in materia, adhuc remanet comparatio formae ad ipsum esse ut potentiae ad actum; ... unde solus Deus est actus purus', 'although there is no composition of matter and form in an angel, yet there is act and potentiality; ... therefore, when matter is taken away, and supposing that the form subsists of itself apart from matter, there still remains the relation of the form to its very being, as of potentiality to act; ... hence God alone is pure act').

%   ================================================================
%   a.3  Utrum Angeli sint in aliquo magno numero.

conclusio(st(i, 50, 3), prop(a, angeli, in_a_multitude_exceeding_all_material_multitude)).

ratio(st(i, 50, 3), obj(1),
      [ numerus_sequitur_divisionem_continui - if(prop(a, angeli, in_a_multitude_exceeding_all_material_multitude), prop(a, angeli, divided_as_a_continuum)),
        angeli_incorporei_non_divisi - prop(e, angeli, divided_as_a_continuum) ],
      prop(e, angeli, in_a_multitude_exceeding_all_material_multitude)).
ratio(st(i, 50, 3), obj(2),
      [ propinquius_uni_minus_multiplicatum - prop(e, nearest_to_god_among_creatures, in_a_multitude_exceeding_all_material_multitude),
        natura_angelica_deo_propinquior - prop(a, angeli, nearest_to_god_among_creatures) ],
      prop(e, angeli, in_a_multitude_exceeding_all_material_multitude)).
ratio(st(i, 50, 3), obj(3),
      [ motus_caelestes_numero_pauci - prop(e, no_more_than_the_movements_of_the_heavenly_bodies, in_a_multitude_exceeding_all_material_multitude),
        effectus_separatarum_motus_caelestes - prop(a, angeli, no_more_than_the_movements_of_the_heavenly_bodies) ],
      prop(e, angeli, in_a_multitude_exceeding_all_material_multitude)).
ratio(st(i, 50, 3), obj(4),
      [ radius_multiplicatur_secundum_recipientes - prop(a, angeli, multiplied_only_as_the_heavenly_bodies_require),
        idem_quod_prius - prop(e, multiplied_only_as_the_heavenly_bodies_require, in_a_multitude_exceeding_all_material_multitude) ],
      prop(e, angeli, in_a_multitude_exceeding_all_material_multitude)).
ratio(st(i, 50, 3), sed_contra,
      [ millia_millium_ministrabant - prop(a, angeli, in_a_multitude_exceeding_all_material_multitude) ],
      prop(a, angeli, in_a_multitude_exceeding_all_material_multitude)).
%   The more perfect things are created in the greater excess; in
%   incorporeal things excess is by multitude, as in bodies by
%   magnitude; so the immaterial substances exceed the material in
%   multitude, almost incomparably.
ratio(st(i, 50, 3), respondeo,
      [ quanto_perfectiora_in_maiori_excessu - prop(a, angeli, more_perfect_creatures_whose_excess_is_by_multitude),
        excedant_secundum_multitudinem - prop(a, more_perfect_creatures_whose_excess_is_by_multitude, in_a_multitude_exceeding_all_material_multitude) ],
      prop(a, angeli, in_a_multitude_exceeding_all_material_multitude)).
%   Ad 1: in the angels number is not the discrete quantity caused by
%   division of the continuum, but caused by distinction of forms, as
%   multitude is a transcendental.
ratio(st(i, 50, 3), ad(1),
      [ multitudo_de_transcendentibus - prop(a, angeli, numbered_by_the_distinction_of_forms) ],
      prop(a, angeli, numbered_by_the_distinction_of_forms)).

solutio(st(i, 50, 3), 1, distinguo(numerus_sequitur_divisionem_continui, sensus(de_numero_qui_est_quantitas_discreta), sensus(de_multitudine_quae_est_de_transcendentibus))).
%   Ad 2: being near to God, the angelic nature has the least of
%   multitude in its composition, not so as to be in few.
solutio(st(i, 50, 3), 2, distinguo(propinquius_uni_minus_multiplicatum, sensus(quantum_ad_multitudinem_in_sui_compositione), sensus(quantum_ad_paucitatem_individuorum))).
%   Ad 3: Aristotle's argument would conclude if the separate
%   substances were for the sake of the corporeal; they are not, the
%   end being nobler; Aristotle himself calls it probable.
solutio(st(i, 50, 3), 3, distinguo(effectus_separatarum_motus_caelestes, sensus(si_substantiae_separatae_essent_propter_corporales), sensus(cum_finis_sit_nobilior_his_quae_sunt_ad_finem))).
%   Ad 4: the argument assumes that matter causes the distinction of
%   things, which was disproved; the angels are multiplied according to
%   the divine wisdom.
solutio(st(i, 50, 3), 4, distinguo(radius_multiplicatur_secundum_recipientes, sensus(secundum_opinionem_ponentium_materiam_causam_distinctionis), sensus(secundum_divinam_sapientiam_ordines_excogitantem))).

st_cite(numerus_sequitur_divisionem_continui, 'numerus enim species quantitatis est, et sequitur divisionem continui', 'for number is a species of quantity, and follows the division of a continuous body').
st_cite(angeli_incorporei_non_divisi, 'hoc autem non potest esse in Angelis cum sint incorporei, ut supra ostensum est; ergo Angeli non possunt esse in aliquo magno numero', 'but this cannot be in the angels, since they are incorporeal, as was shown above; therefore the angels cannot be in any great number').
st_cite(propinquius_uni_minus_multiplicatum, 'quanto aliquid est magis propinquum uni, tanto minus est multiplicatum, ut in numeris apparet; ... videtur quod in natura angelica inveniatur minimum de multitudine', 'the more a thing approaches to unity, the less it is multiplied, as is evident in numbers; ... it seems that there is the least possible number in the angelic nature').
st_cite(natura_angelica_deo_propinquior, 'natura autem angelica inter alias naturas creatas est Deo propinquior', 'but among other created natures the angelic nature approaches nearest to God').
st_cite(motus_caelestes_numero_pauci, 'sed motus corporum caelestium sunt secundum aliquem determinatum numerum paucum, qui a nobis comprehendi potest', 'but the movements of the heavenly bodies fall within some small determined number, which we can apprehend').
st_cite(effectus_separatarum_motus_caelestes, 'proprius effectus separatarum substantiarum videtur esse motus corporum caelestium; ... ergo Angeli non sunt in maiori multitudine, quam motus corporum caelestium', 'the proper effect of the separate substances seems to be the movements of the heavenly bodies; ... therefore the angels are not in greater number than the movements of the heavenly bodies').
st_cite(radius_multiplicatur_secundum_recipientes, 'radius non multiplicatur nisi secundum diversitatem recipientium; ... ergo videtur quod multiplicatio substantiarum intellectualium non possit esse nisi secundum exigentiam primorum corporum, scilicet caelestium', 'a ray is only multiplied according to the different things that receive it; ... therefore it seems that the multiplication of intellectual substances can only be according to the requirements of the first bodies, that is, of the heavenly ones').
st_cite(idem_quod_prius, 'et sic idem quod prius', 'and hence the same conclusion is to be drawn as before').
st_cite(millia_millium_ministrabant, 'dicitur Dan. VII, millia millium ministrabant ei, et decies millies centena millia assistebant ei', 'it is said (Dan. 7:10): Thousands of thousands ministered to Him, and ten thousand times a hundred thousand stood before Him').
st_cite(quanto_perfectiora_in_maiori_excessu, 'cum perfectio universi sit illud quod praecipue Deus intendit in creatione rerum, quanto aliqua sunt magis perfecta tanto in maiori excessu sunt creata a Deo; sicut autem in corporibus attenditur excessus secundum magnitudinem, ita in rebus incorporeis potest attendi excessus secundum multitudinem', 'since it is the perfection of the universe that God chiefly intends in the creation of things, the more perfect some things are, in so much greater an excess are they created by God; now, as in bodies such excess is observed in regard to their magnitude, so in things incorporeal is it observed in regard to their multitude').
st_cite(excedant_secundum_multitudinem, 'unde dicendum est quod etiam Angeli secundum quod sunt immateriales substantiae, in quadam multitudine maxima sunt, omnem materialem multitudinem excedentes; ... unde rationabile est quod substantiae immateriales excedant secundum multitudinem substantias materiales, quasi incomparabiliter', 'hence it must be said that the angels, even inasmuch as they are immaterial substances, exist in exceeding great number, far beyond all material multitude; ... hence it is reasonable to conclude that the immaterial substances as it were incomparably exceed material substances as to multitude').
st_cite(multitudo_de_transcendentibus, 'in Angelis non est numerus qui est quantitas discreta, causatus ex divisione continui, sed causatus ex distinctione formarum, prout multitudo est de transcendentibus', 'in the angels number is not that of discrete quantity, brought about by division of what is continuous, but that which is caused by distinction of forms; according as multitude is reckoned among the transcendentals').

%   ================================================================
%   a.4  Utrum Angeli differant specie.

conclusio(st(i, 50, 4), prop(e, angel, of_one_species_with_another_angel)).

ratio(st(i, 50, 4), obj(1),
      [ convenientes_in_nobilissimo_eadem_specie - prop(a, agreeing_with_others_in_what_is_noblest, of_one_species_with_another_angel),
        conveniunt_in_intellectualitate - prop(a, angel, agreeing_with_others_in_what_is_noblest) ],
      prop(a, angel, of_one_species_with_another_angel)).
ratio(st(i, 50, 4), obj(2),
      [ magis_et_minus_non_diversificant - prop(a, differing_from_the_others_only_by_more_and_less, of_one_species_with_another_angel),
        angeli_secundum_magis_et_minus - prop(a, angel, differing_from_the_others_only_by_more_and_less) ],
      prop(a, angel, of_one_species_with_another_angel)).
ratio(st(i, 50, 4), obj(3),
      [ anima_et_angelus_ex_opposito - if(prop(a, anima_humana, of_one_species_with_another_soul), prop(a, angel, of_one_species_with_another_angel)),
        omnes_animae_unius_speciei - prop(a, anima_humana, of_one_species_with_another_soul) ],
      prop(a, angel, of_one_species_with_another_angel)).
ratio(st(i, 50, 4), obj(4),
      [ perfectius_magis_multiplicari - prop(a, angel, to_be_multiplied_the_more_as_more_perfect_in_nature),
        non_esset_si_unum_individuum - prop(a, to_be_multiplied_the_more_as_more_perfect_in_nature, of_one_species_with_another_angel) ],
      prop(a, angel, of_one_species_with_another_angel)).
ratio(st(i, 50, 4), sed_contra,
      [ in_unius_speciei_non_prius_et_posterius - prop(e, of_one_species_with_another_angel, first_middle_or_last_even_in_one_order),
        in_angelis_primi_medii_ultimi - prop(a, angel, first_middle_or_last_even_in_one_order) ],
      prop(e, angel, of_one_species_with_another_angel)).
%   Things that agree in species and differ in number agree in form and
%   are distinguished materially; angels are not composed of matter and
%   form; so no two angels are of one species.
ratio(st(i, 50, 4), respondeo,
      [ conveniunt_in_forma_distinguuntur_materialiter - prop(a, of_one_species_with_another_angel, distinguished_materially_from_another_angel),
        angeli_non_compositi_ex_materia - prop(e, angel, distinguished_materially_from_another_angel) ],
      prop(e, angel, of_one_species_with_another_angel)).
%   Ad 3: the good of the species outweighs the good of the individual;
%   so it is much better that species be multiplied in the angels than
%   individuals in one species.
ratio(st(i, 50, 4), ad(3),
      [ bonum_speciei_praeponderat - prop(a, angel, multiplied_in_species_rather_than_in_individuals) ],
      prop(a, angel, multiplied_in_species_rather_than_in_individuals)).

%   Ad 1: difference is nobler than genus as the determined than the
%   undetermined, not as one nature than another; angels differ in
%   species by the diverse degrees of intellectual nature.
solutio(st(i, 50, 4), 1, distinguo(convenientes_in_nobilissimo_eadem_specie, sensus(si_differentia_esset_nobilior_sicut_alia_natura), sensus(cum_differentia_sit_nobilior_sicut_determinatum_indeterminato))).
%   Ad 2: more and less from intensity and remission of one form do not
%   change the species; from forms of diverse degrees they do.
solutio(st(i, 50, 4), 2, distinguo(magis_et_minus_non_diversificant, sensus(secundum_quod_causantur_ex_intensione_et_remissione_unius_formae), sensus(secundum_quod_causantur_ex_formis_diversorum_graduum))).
%   Ad 3 (so labelled in the Leonine, "Ad tertium dicendum quod bonum
%   speciei praeponderat"): souls may be multiplied in one species, but
%   in the angels it is better that the species be multiplied.
solutio(st(i, 50, 4), 3, distinguo(anima_et_angelus_ex_opposito, sensus(si_angeli_multiplicarentur_sicut_animae_secundum_individua), sensus(cum_in_angelis_melius_sit_multiplicari_species))).
%   Ad 4: numerical multiplication, which can go on infinitely, is not
%   intended by the agent, but only multiplication by species.
solutio(st(i, 50, 4), 4, distinguo(perfectius_magis_multiplicari, sensus(secundum_speciem), sensus(secundum_numerum))).

st_cite(convenientes_in_nobilissimo_eadem_specie, 'cum enim differentia sit nobilior genere, quaecumque conveniunt secundum id quod est nobilissimum in eis, conveniunt in ultima differentia constitutiva; et ita sunt eadem secundum speciem', 'for since the difference is nobler than the genus, all things which agree in what is noblest in them, agree likewise in their last constitutive difference; and so they are the same according to species').
st_cite(conveniunt_in_intellectualitate, 'sed omnes Angeli conveniunt in eo quod est nobilissimum in eis, scilicet in intellectualitate; ergo omnes Angeli sunt unius speciei', 'but all angels agree in what is noblest in them, that is to say, in intellectuality; therefore all the angels are of one species').
st_cite(magis_et_minus_non_diversificant, 'magis et minus non diversificant speciem', 'more and less do not change a species').
st_cite(angeli_secundum_magis_et_minus, 'sed Angeli non videntur differre ad invicem nisi secundum magis et minus; prout scilicet unus alio est simplicior, et perspicacioris intellectus; ergo Angeli non differunt specie', 'but the angels seem to differ only from one another according to more and less, namely, as one is simpler than another, and of keener intellect; therefore the angels do not differ specifically').
st_cite(anima_et_angelus_ex_opposito, 'anima et Angelus ex opposito dividuntur; ... ergo et Angeli', 'soul and angel are contra-distinguished mutually from each other; ... so therefore are the angels').
st_cite(omnes_animae_unius_speciei, 'sed omnes animae sunt unius speciei', 'but all souls are of the one species').
st_cite(perfectius_magis_multiplicari, 'quanto aliquid est perfectius in natura, tanto magis debet multiplicari', 'the more perfect a thing is in nature, the more ought it to be multiplied').
st_cite(non_esset_si_unum_individuum, 'hoc autem non esset, si in una specie esset unum tantum individuum; ergo multi Angeli sunt unius speciei', 'but this would not be so if there were but one individual under one species; therefore there are many angels of one species').
st_cite(in_unius_speciei_non_prius_et_posterius, 'in his quae sunt unius speciei, non est invenire prius et posterius, ut dicitur in III Metaphys.', 'in things of one species there is no such thing as first and second, as the Philosopher says (Metaph. iii)').
st_cite(in_angelis_primi_medii_ultimi, 'sed in Angelis, etiam unius ordinis, sunt primi et medii et ultimi, ut dicit Dionysius, X cap. Ang. Hier.; ergo Angeli non sunt eiusdem speciei', 'but in the angels even of the one order there are first, middle, and last, as Dionysius says (Hier. Ang. x); therefore the angels are not of the same species').
st_cite(conveniunt_in_forma_distinguuntur_materialiter, 'ea enim quae conveniunt specie et differunt numero, conveniunt in forma, et distinguuntur materialiter', 'for such things as agree in species but differ in number, agree in form, but are distinguished materially').
st_cite(angeli_non_compositi_ex_materia, 'si ergo Angeli non sunt compositi ex materia et forma, ut dictum est supra, sequitur quod impossibile sit esse duos Angelos unius speciei', 'if, therefore, the angels be not composed of matter and form, as was said above, it follows that it is impossible for two angels to be of one species').
st_cite(bonum_speciei_praeponderat, 'bonum speciei praeponderat bono individui; unde multo melius est quod multiplicentur species in Angelis, quam quod multiplicentur individua in una specie', 'the good of the species preponderates over the good of the individual; hence it is much better for the species to be multiplied in the angels than for individuals to be multiplied in the one species').

%   ================================================================
%   a.5  Utrum Angeli sint incorruptibiles.

conclusio(st(i, 50, 5), prop(a, angel, incorruptible)).

ratio(st(i, 50, 5), obj(1),
      [ gratia_et_non_natura_immortalis - prop(e, angel, immortal_by_nature),
        incorruptibile_natura_immortale - prop(a, incorruptible, immortal_by_nature) ],
      prop(e, angel, incorruptible)).
ratio(st(i, 50, 5), obj(2),
      [ opera_mea_dissolubilia_natura - prop(a, angel, dissoluble_by_nature),
        dissolubile_non_incorruptibile - prop(e, dissoluble_by_nature, incorruptible) ],
      prop(e, angel, incorruptible)).
ratio(st(i, 50, 5), obj(3),
      [ quod_in_nihilum_redigi_potest - prop(e, able_to_be_brought_to_nothing, incorruptible),
        omnia_in_nihilum_deciderent - prop(a, angel, able_to_be_brought_to_nothing) ],
      prop(e, angel, incorruptible)).
ratio(st(i, 50, 5), sed_contra,
      [ vitam_habent_indeficientem - prop(a, angel, incorruptible) ],
      prop(a, angel, incorruptible)).
%   Nothing is corrupted except by its form being separated from its
%   matter; being belongs to a form of itself; so a form subsisting in
%   its own being, as the angel is (a.2), cannot lose its being.
ratio(st(i, 50, 5), respondeo,
      [ forma_subsistens_non_potest_amittere_esse - prop(a, a_form_without_matter, incorruptible),
        supra(st(i, 50, 2)) - prop(a, angel, a_form_without_matter) ],
      prop(a, angel, incorruptible)).

%   Ad 1: Damascene means perfect immortality, which includes all
%   immutability, which the angels have only by grace.
solutio(st(i, 50, 5), 1, distinguo(gratia_et_non_natura_immortalis, sensus(de_immortalitate_perfecta_quae_includit_omnimodam_immutabilitatem), sensus(de_incorruptibilitate_substantiae))).
%   Ad 2: by gods Plato means the heavenly bodies, which he thought
%   composed of the elements.
solutio(st(i, 50, 5), 2, distinguo(opera_mea_dissolubilia_natura, sensus(de_corporibus_caelestibus_quae_plato_per_deos_intelligit), sensus(de_angelis))).
%   Ad 3: a thing is called corruptible not because God can reduce it
%   to nothing by withdrawing His preservation, but because it has some
%   principle of corruption in itself.
solutio(st(i, 50, 5), 3, distinguo(quod_in_nihilum_redigi_potest, sensus(si_in_seipso_haberet_principium_corruptionis), sensus(per_hoc_quod_deus_possit_subtrahere_conservationem))).

st_cite(gratia_et_non_natura_immortalis, 'dicit enim Damascenus de Angelo, quod est substantia intellectualis, gratia et non natura immortalitatem suscipiens', 'for Damascene, speaking of the angel, says that he is an intellectual substance, partaking of immortality by favor, and not by nature').
st_cite(incorruptibile_natura_immortale, '(implicitum:) quod est natura incorruptibile, natura immortale est', '(implicit:) what is incorruptible by nature is immortal by nature').
st_cite(opera_mea_dissolubilia_natura, 'Plato dicit, in Timaeo, o dii deorum, quorum opifex idem paterque ego, opera siquidem vos mea, dissolubilia natura, me tamen ita volente indissolubilia; hos autem deos non aliud quam Angelos intelligere potest', 'Plato says in the Timaeus: O gods of gods, whose maker and father am I: You are indeed my works, dissoluble by nature, yet indissoluble because I so will it; but gods such as these can only be understood to be the angels').
st_cite(dissolubile_non_incorruptibile, '(implicitum:) quod est natura dissolubile, non est natura incorruptibile; ergo Angeli natura sua sunt corruptibiles', '(implicit:) what is dissoluble by nature is not incorruptible by nature; therefore the angels are corruptible by their nature').
st_cite(quod_in_nihilum_redigi_potest, 'sed quod in nihilum redigi potest, est corruptibile', 'but what can be brought to nothing is corruptible').
st_cite(omnia_in_nihilum_deciderent, 'secundum Gregorium, omnia in nihilum deciderent, nisi ea manus omnipotentis conservaret; ... ergo, cum Angeli sint a Deo facti, videtur quod sint corruptibiles secundum suam naturam', 'according to Gregory (Moral. xvi), all things would tend towards nothing, unless the hand of the Almighty preserved them; ... therefore, since the angels were made by God, it would appear that they are corruptible of their own nature').
st_cite(vitam_habent_indeficientem, 'Dionysius dicit, IV cap. de Div. Nom., quod intellectuales substantiae vitam habent indeficientem, ab universa corruptione, morte et materia et generatione mundae existentes', 'Dionysius says (Div. Nom. iv) that the intellectual substances have unfailing life, being free from all corruption, death, matter, and generation').
st_cite(forma_subsistens_non_potest_amittere_esse, 'nihil corrumpitur nisi per hoc, quod forma eius a materia separatur; ... esse autem secundum se competit formae; ... sed si ipsa forma subsistat in suo esse, sicut est in Angelis, ut dictum est, non potest amittere esse; ipsa igitur immaterialitas Angeli est ratio quare Angelus est incorruptibilis secundum suam naturam', 'nothing is corrupted except by its form being separated from the matter; ... now to be belongs to a form considered in itself; ... but if the form subsists in its own being, as happens in the angels, as was said above, it cannot lose its being; therefore the angel\'s immateriality is the cause why it is incorruptible by its own nature').
