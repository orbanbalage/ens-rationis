/*  summa/prima_pars/q087.pl -- I q.87, how the intellectual soul knows
    itself and what is in it.

    Quomodo anima intellectiva cognoscat seipsam et ea quae in se sunt:
    our intellect knows itself not by its essence but by its act (a.1);
    the habits of the soul are known by their acts (a.2); the intellect
    knows its own act, secondarily, after its object (a.3); and it
    understands the act of the will (a.4).  Texts are in
    summa/data/prima_pars/q087.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum anima intellectiva seipsam cognoscat per suam essentiam.

conclusio(st(i, 87, 1), prop(e, intellectus_noster, knowing_itself_through_its_essence)).
conclusio(st(i, 87, 1), prop(a, intellectus_noster, knowing_itself_through_its_act)).

ratio(st(i, 87, 1), obj(1),
      [ mens_seipsam_novit_per_seipsam - prop(a, intellectus_noster, knowing_itself_by_means_of_itself),
        quod_seipsum_novit_per_seipsum_novit_per_essentiam - prop(a, knowing_itself_by_means_of_itself, knowing_itself_through_its_essence) ],
      prop(a, intellectus_noster, knowing_itself_through_its_essence)).
ratio(st(i, 87, 1), obj(2),
      [ angelus_et_anima_humana_conveniunt_in_genere_intellectualis_substantiae - if(prop(a, angel, knowing_itself_through_its_essence), prop(a, intellectus_noster, knowing_itself_through_its_essence)),
        angelus_intelligit_seipsum_per_essentiam_suam - prop(a, angel, knowing_itself_through_its_essence) ],
      prop(a, intellectus_noster, knowing_itself_through_its_essence)).
ratio(st(i, 87, 1), obj(3),
      [ in_his_quae_sunt_sine_materia_idem_est_intellectus_et_quod_intelligitur - prop(a, being_without_matter, knowing_itself_through_its_essence),
        mens_humana_est_sine_materia - prop(a, intellectus_noster, being_without_matter) ],
      prop(a, intellectus_noster, knowing_itself_through_its_essence)).
ratio(st(i, 87, 1), sed_contra,
      [ intellectus_intelligit_seipsum_sicut_et_alia - prop(a, intellectus_noster, understanding_itself_as_it_understands_other_things),
        alia_non_intelligit_per_essentias_sed_per_similitudines - prop(e, understanding_itself_as_it_understands_other_things, knowing_itself_through_its_essence) ],
      prop(e, intellectus_noster, knowing_itself_through_its_essence)).
%   Everything is knowable so far as it is in act; the human intellect
%   is in the genus of intelligibles only a being in potency, as prime
%   matter among sensibles, and so has of itself the power to
%   understand, not to be understood, save as it is made actual.
ratio(st(i, 87, 1), respondeo(1),
      [ intellectus_humanus_se_habet_in_genere_intelligibilium_ut_ens_in_potentia_tantum - prop(a, intellectus_noster, only_potentially_intelligible_in_its_essence),
        unumquodque_cognoscibile_est_secundum_quod_est_in_actu - prop(e, only_potentially_intelligible_in_its_essence, knowing_itself_through_its_essence) ],
      prop(e, intellectus_noster, knowing_itself_through_its_essence)).
%   It understands itself as it is made actual by the species abstracted
%   from sensible things through the light of the active intellect.
ratio(st(i, 87, 1), respondeo(2),
      [ intellectus_fit_actu_per_species_a_sensibilibus_abstractas - prop(a, intellectus_noster, made_actual_by_species_abstracted_from_sensible_things),
        non_per_essentiam_sed_per_actum_suum_se_cognoscit - prop(a, made_actual_by_species_abstracted_from_sensible_things, knowing_itself_through_its_act) ],
      prop(a, intellectus_noster, knowing_itself_through_its_act)).
%   Ad 2: the human intellect is either wholly in potency to the
%   intelligibles (the passive intellect) or the act of the
%   intelligibles abstracted from the phantasms (the active intellect),
%   not an act in the genus of intelligibles, as the angel's essence is.
ratio(st(i, 87, 1), ad(2),
      [ non_autem_intellectus_humanus_qui_est_omnino_in_potentia - prop(e, intellectus_noster, an_act_in_the_genus_of_intelligible_things) ],
      prop(e, intellectus_noster, an_act_in_the_genus_of_intelligible_things)).

%   Ad 1: the mind knows itself by itself, since at length it comes to
%   know itself, though by its act: self-known not as what is known by
%   nothing else, but as what is not knowable accidentally.
solutio(st(i, 87, 1), 1, distinguo(mens_seipsam_novit_per_seipsam, sensus(quia_non_est_cognoscibilis_per_accidens), sensus(quia_per_nihil_aliud_in_eius_notitiam_devenitur))).
solutio(st(i, 87, 1), 2, nego(angelus_et_anima_humana_conveniunt_in_genere_intellectualis_substantiae)).
%   Ad 3: in things actually understood the intellect and what is
%   understood are the same; but only separate substances have
%   essences themselves understood in act, and the human intellect is
%   understood by the species by which it is made actual.
solutio(st(i, 87, 1), 3, distinguo(in_his_quae_sunt_sine_materia_idem_est_intellectus_et_quod_intelligitur, sensus(in_substantiis_separatis_quarum_essentiae_sunt_intellectae_in_actu), sensus(in_intellectu_humano_qui_fit_in_actu_per_speciem_rei_intellectae))).

st_cite(mens_seipsam_novit_per_seipsam, 'dicit enim Augustinus, IX de Trin., quod mens seipsam novit per seipsam, quoniam est incorporea', 'for Augustine says (De Trin. ix, 3), that "the mind knows itself, because it is incorporeal"').
st_cite(quod_seipsum_novit_per_seipsum_novit_per_essentiam, '(implicitum:) quod seipsum novit per seipsum, seipsum cognoscit per suam essentiam', '(implicit:) what knows itself by means of itself knows itself by its own essence').
st_cite(angelus_et_anima_humana_conveniunt_in_genere_intellectualis_substantiae, 'Angelus et anima humana conveniunt in genere intellectualis substantiae ... ergo et anima humana', 'both angels and human souls belong to the genus of intellectual substance ... therefore likewise does the human soul').
st_cite(angelus_intelligit_seipsum_per_essentiam_suam, 'sed Angelus intelligit seipsum per essentiam suam', 'but an angel understands itself by its own essence').
st_cite(in_his_quae_sunt_sine_materia_idem_est_intellectus_et_quod_intelligitur, 'in his quae sunt sine materia, idem est intellectus et quod intelligitur, ut dicitur III de anima', '"in things void of matter, the intellect and that which is understood are the same" (De Anima iii, 4)').
st_cite(mens_humana_est_sine_materia, 'sed mens humana est sine materia, non enim est actus corporis alicuius', 'but the human mind is void of matter, not being the act of a body').
st_cite(intellectus_intelligit_seipsum_sicut_et_alia, 'dicitur in III de anima, quod intellectus intelligit seipsum sicut et alia', 'it is said (De Anima iii, 4) that "the intellect understands itself in the same way as it understands other things"').
st_cite(alia_non_intelligit_per_essentias_sed_per_similitudines, 'sed alia non intelligit per essentias eorum, sed per eorum similitudines', 'but it understands other things, not by their essence, but by their similitudes').
st_cite(intellectus_humanus_se_habet_in_genere_intelligibilium_ut_ens_in_potentia_tantum, 'intellectus autem humanus se habet in genere rerum intelligibilium ut ens in potentia tantum, sicut et materia prima se habet in genere rerum sensibilium', 'now the human intellect is only a potentiality in the genus of intelligible beings, just as primary matter is a potentiality as regards sensible beings').
st_cite(unumquodque_cognoscibile_est_secundum_quod_est_in_actu, 'unumquodque cognoscibile est secundum quod est in actu, et non secundum quod est in potentia ... unde ex seipso habet virtutem ut intelligat, non autem ut intelligatur, nisi secundum id quod fit actu', 'everything is knowable so far as it is in act, and not, so far as it is in potentiality ... hence it has in itself the power to understand, but not to be understood, except as it is made actual').
st_cite(intellectus_fit_actu_per_species_a_sensibilibus_abstractas, 'consequens est ut sic seipsum intelligat intellectus noster, secundum quod fit actu per species a sensibilibus abstractas per lumen intellectus agentis', 'it understands itself according as it is made actual by the species abstracted from sensible things, through the light of the active intellect').
st_cite(non_per_essentiam_sed_per_actum_suum_se_cognoscit, 'non ergo per essentiam suam, sed per actum suum se cognoscit intellectus noster', 'therefore the intellect knows itself not by its essence, but by its act').
st_cite(non_autem_intellectus_humanus_qui_est_omnino_in_potentia, 'non autem intellectus humanus, qui vel est omnino in potentia respectu intelligibilium, sicut intellectus possibilis; vel est actus intelligibilium quae abstrahuntur a phantasmatibus, sicut intellectus agens', 'not so the human mind, which is either altogether in potentiality to intelligible things, as is the passive intellect, or is the act of intelligible things abstracted from the phantasms, as is the active intellect').

%   ================================================================
%   a.2  Utrum intellectus noster cognoscat habitus animae per essentiam
%   eorum.

conclusio(st(i, 87, 2), prop(e, habitus_animae, known_through_their_essence)).
conclusio(st(i, 87, 2), prop(a, habitus_animae, known_through_their_acts)).

ratio(st(i, 87, 2), obj(1),
      [ fides_non_videtur_ex_motibus_corporis_sed_eam_tenet_certissima_scientia - prop(a, habitus_animae, known_most_certainly_and_not_by_bodily_movements),
        ergo_habitus_non_cognoscuntur_per_actus_sed_per_seipsos - prop(a, known_most_certainly_and_not_by_bodily_movements, known_through_their_essence) ],
      prop(a, habitus_animae, known_through_their_essence)).
ratio(st(i, 87, 2), obj(2),
      [ res_cognoscuntur_per_hoc_quod_similitudines_sunt_praesentialiter_in_anima - prop(a, present_in_the_soul_by_their_essence, known_through_their_essence),
        habitus_praesentialiter_per_suam_essentiam_sunt_in_anima - prop(a, habitus_animae, present_in_the_soul_by_their_essence) ],
      prop(a, habitus_animae, known_through_their_essence)).
ratio(st(i, 87, 2), obj(3),
      [ propter_quod_unumquodque_tale_et_illud_magis - prop(a, that_on_account_of_which_other_things_are_known, known_through_their_essence),
        res_aliae_cognoscuntur_propter_habitus_et_species - prop(a, habitus_animae, that_on_account_of_which_other_things_are_known) ],
      prop(a, habitus_animae, known_through_their_essence)).
ratio(st(i, 87, 2), sed_contra,
      [ habitus_sunt_principia_actuum_sicut_et_potentiae - prop(a, habitus_animae, principles_of_acts_as_powers_are),
        priores_potentiis_secundum_rationem_actus_sunt - prop(a, principles_of_acts_as_powers_are, known_through_their_acts) ],
      prop(a, habitus_animae, known_through_their_acts)).
%   A habit is a medium between pure potency and pure act; nothing is
%   known save as it is in act; so a habit, falling short of perfect
%   act, is not knowable by itself.
ratio(st(i, 87, 2), respondeo(1),
      [ habitus_est_medium_inter_potentiam_puram_et_purum_actum - prop(a, habitus_animae, falling_short_of_perfect_act),
        inquantum_habitus_deficit_ab_actu_perfecto_non_est_per_seipsum_cognoscibilis - prop(e, falling_short_of_perfect_act, known_through_their_essence) ],
      prop(e, habitus_animae, known_through_their_essence)).
%   By its very presence a habit causes the act in which it is at once
%   perceived.
ratio(st(i, 87, 2), respondeo(2),
      [ habitus_ex_hoc_quod_est_praesens_actum_causat - prop(a, habitus_animae, causing_by_their_presence_the_act_in_which_they_are_perceived),
        necesse_est_quod_per_actum_suum_cognoscatur - prop(a, causing_by_their_presence_the_act_in_which_they_are_perceived, known_through_their_acts) ],
      prop(a, habitus_animae, known_through_their_acts)).
%   Ad 1: faith, though not known by outward movements of the body, is
%   perceived by the interior act of the heart: no one knows he has
%   faith save by perceiving that he believes.
ratio(st(i, 87, 2), ad(1),
      [ fides_percipitur_per_interiorem_actum_cordis - prop(a, habitus_animae, known_most_certainly_and_not_by_bodily_movements),
        nullus_fidem_se_habere_scit_nisi_quod_se_credere_percipit - prop(e, habitus_animae, known_through_their_essence) ],
      prop(o, known_most_certainly_and_not_by_bodily_movements, known_through_their_essence)).

solutio(st(i, 87, 2), 1, nego(ergo_habitus_non_cognoscuntur_per_actus_sed_per_seipsos)).
%   Ad 2: habits are present in the intellect not as its objects, but as
%   that by which it understands.
solutio(st(i, 87, 2), 2, distinguo(res_cognoscuntur_per_hoc_quod_similitudines_sunt_praesentialiter_in_anima, sensus(si_sint_praesentia_sicut_obiecta_intellectus), sensus(si_sint_praesentia_ut_quibus_intellectus_intelligit))).
%   Ad 3: the axiom holds of things of one order; a habit is not in the
%   order of objects, and things are known on its account as by a
%   disposition or form, not as by an object known.
solutio(st(i, 87, 2), 3, distinguo(propter_quod_unumquodque_tale_et_illud_magis, sensus(in_his_quae_sunt_unius_ordinis), sensus(in_his_quae_sunt_diversorum_ordinum))).

st_cite(fides_non_videtur_ex_motibus_corporis_sed_eam_tenet_certissima_scientia, 'dicit enim Augustinus, XIII de Trin., non sic videtur fides in corde in quo est, sicut anima alterius hominis ex motibus corporis videtur; sed eam tenet certissima scientia, clamatque conscientia. Et eadem ratio est de aliis habitibus animae', 'for Augustine says (De Trin. xiii, 1): "Faith is not seen in the heart wherein it abides, as the soul of a man may be seen by another from the movement of the body; but we know most certainly that it is there, and conscience proclaims its existence"; and the same principle applies to the other habits of the soul').
st_cite(ergo_habitus_non_cognoscuntur_per_actus_sed_per_seipsos, '(implicitum:) quod sic certissima scientia tenetur, non per actus, sed per seipsum cognoscitur', '(implicit:) what is thus known most certainly is known not by its acts, but by itself').
st_cite(res_cognoscuntur_per_hoc_quod_similitudines_sunt_praesentialiter_in_anima, 'res materiales, quae sunt extra animam, cognoscuntur per hoc quod similitudines earum sunt praesentialiter in anima; et ideo dicuntur per suas similitudines cognosci', 'material things outside the soul are known by their likeness being present in the soul, and are said therefore to be known by their likenesses').
st_cite(habitus_praesentialiter_per_suam_essentiam_sunt_in_anima, 'sed habitus animae praesentialiter per suam essentiam sunt in anima', 'but the soul''s habits are present by their essence in the soul').
st_cite(propter_quod_unumquodque_tale_et_illud_magis, 'propter quod unumquodque tale, et illud magis', '"whatever is the cause of a thing being such is still more so"').
st_cite(res_aliae_cognoscuntur_propter_habitus_et_species, 'sed res aliae cognoscuntur ab anima propter habitus et species intelligibiles', 'but habits and intelligible species cause things to be known by the soul').
st_cite(habitus_sunt_principia_actuum_sicut_et_potentiae, 'habitus sunt principia actuum, sicut et potentiae', 'habits like powers are the principles of acts').
st_cite(priores_potentiis_secundum_rationem_actus_sunt, 'sed sicut dicitur II de anima, priores potentiis, secundum rationem, actus et operationes sunt. Ergo eadem ratione sunt priores habitibus', 'but as is said (De Anima ii, 4), "acts and operations are logically prior to powers." Therefore in the same way they are prior to habits').
st_cite(habitus_est_medium_inter_potentiam_puram_et_purum_actum, 'habitus quodammodo est medium inter potentiam puram et purum actum', 'a habit is a kind of medium between mere power and mere act').
st_cite(inquantum_habitus_deficit_ab_actu_perfecto_non_est_per_seipsum_cognoscibilis, 'iam autem dictum est quod nihil cognoscitur nisi secundum quod est actu. Sic ergo inquantum habitus deficit ab actu perfecto, deficit ab hoc, ut non sit per seipsum cognoscibilis', 'now, it has been said that nothing is known but as it is actual: therefore so far as a habit fails in being a perfect act, it falls short in being of itself knowable').
st_cite(habitus_ex_hoc_quod_est_praesens_actum_causat, 'quia ex hoc ipso quod est praesens, actum causat, in quo statim percipitur', 'for the very fact of its presence causes the act whereby it is known').
st_cite(necesse_est_quod_per_actum_suum_cognoscatur, 'sed necesse est quod per actum suum cognoscatur', 'and can be known only by its act').
st_cite(fides_percipitur_per_interiorem_actum_cordis, 'etsi fides non cognoscatur per exteriores corporis motus, percipitur tamen etiam ab eo in quo est, per interiorem actum cordis', 'although faith is not known by external movement of the body, it is perceived by the subject wherein it resides, by the interior act of the heart').
st_cite(nullus_fidem_se_habere_scit_nisi_quod_se_credere_percipit, 'nullus enim fidem se habere scit, nisi per hoc quod se credere percipit', 'for no one knows that he has faith unless he knows that he believes').

%   ================================================================
%   a.3  Utrum intellectus cognoscat proprium actum.

conclusio(st(i, 87, 3), prop(a, intellectus_noster, knowing_its_own_act)).
conclusio(st(i, 87, 3), prop(a, intellectus_noster, knowing_first_the_nature_of_a_material_thing_and_its_own_act_secondarily)).

ratio(st(i, 87, 3), obj(1),
      [ illud_proprie_cognoscitur_quod_est_obiectum - if(prop(e, actus_intellectus, contained_under_the_object_of_the_intellect), prop(e, intellectus_noster, knowing_its_own_act)),
        actus_differt_ab_obiecto - prop(e, actus_intellectus, contained_under_the_object_of_the_intellect) ],
      prop(e, intellectus_noster, knowing_its_own_act)).
ratio(st(i, 87, 3), obj(2),
      [ si_intellectus_cognoscit_actum_suum_erit_procedere_in_infinitum - if(prop(a, intellectus_noster, knowing_its_own_act), prop(a, intellectus_noster, proceeding_to_infinity_in_its_acts)),
        procedere_in_infinitum_videtur_impossibile - prop(e, intellectus_noster, proceeding_to_infinity_in_its_acts) ],
      prop(e, intellectus_noster, knowing_its_own_act)).
ratio(st(i, 87, 3), obj(3),
      [ sicut_se_habet_sensus_ad_actum_suum_ita_et_intellectus - if(prop(e, sensus_proprius, perceiving_its_own_act), prop(e, intellectus_noster, knowing_its_own_act)),
        sensus_proprius_non_sentit_actum_suum - prop(e, sensus_proprius, perceiving_its_own_act) ],
      prop(e, intellectus_noster, knowing_its_own_act)).
ratio(st(i, 87, 3), sed_contra,
      [ intelligo_me_intelligere - prop(a, intellectus_noster, knowing_its_own_act) ],
      prop(a, intellectus_noster, knowing_its_own_act)).
%   Everything is known as it is in act; the ultimate perfection of the
%   intellect is its operation, which remains in it as its perfection
%   and act.
ratio(st(i, 87, 3), respondeo(1),
      [ ultima_perfectio_intellectus_est_eius_operatio - prop(a, intellectus_noster, having_its_own_operation_as_its_ultimate_perfection),
        primum_quod_de_intellectu_intelligitur_est_ipsum_eius_intelligere - prop(a, having_its_own_operation_as_its_ultimate_perfection, knowing_its_own_act) ],
      prop(a, intellectus_noster, knowing_its_own_act)).
%   The human intellect is not its own act of understanding, nor is its
%   essence the first object of that act, but the nature of a material
%   thing: this is known first, then the act, and through the act the
%   intellect itself.
ratio(st(i, 87, 3), respondeo(2),
      [ sui_intelligere_obiectum_primum_est_natura_materialis_rei - prop(a, intellectus_noster, having_as_first_object_the_nature_of_a_material_thing),
        primo_cognoscitur_obiectum_et_secundario_actus - prop(a, having_as_first_object_the_nature_of_a_material_thing, knowing_first_the_nature_of_a_material_thing_and_its_own_act_secondarily) ],
      prop(a, intellectus_noster, knowing_first_the_nature_of_a_material_thing_and_its_own_act_secondarily)).
%   Ad 1: the object of the intellect is something common, being and the
%   true, under which the act of understanding too is comprised.
ratio(st(i, 87, 3), ad(1),
      [ sub_ente_et_vero_comprehenditur_ipse_actus_intelligendi - prop(a, actus_intellectus, comprised_under_being_and_the_true),
        obiectum_intellectus_est_ens_et_verum - prop(a, comprised_under_being_and_the_true, contained_under_the_object_of_the_intellect) ],
      prop(a, actus_intellectus, contained_under_the_object_of_the_intellect)).
%   Ad 3: the proper sense senses by the material immutation of its
%   organ, and nothing material immutes itself; the intellect does not
%   understand by the material immutation of an organ.
ratio(st(i, 87, 3), ad(3),
      [ non_est_possibile_quod_aliquid_materiale_immutet_seipsum - prop(a, sensing_by_the_material_immutation_of_an_organ, unable_to_perceive_its_own_act),
        sensus_proprius_sentit_secundum_immutationem_materialis_organi - prop(a, sensus_proprius, sensing_by_the_material_immutation_of_an_organ) ],
      prop(a, sensus_proprius, unable_to_perceive_its_own_act)).

solutio(st(i, 87, 3), 1, nego(actus_differt_ab_obiecto)).
%   Ad 2: one act understands the stone, another that it understands
%   the stone, and so on; nor is it unfitting for the intellect to be
%   infinite in potency (q.86 a.2).
solutio(st(i, 87, 3), 2, distinguo(procedere_in_infinitum_videtur_impossibile, sensus(in_actu), sensus(in_potentia))).
solutio(st(i, 87, 3), 3, nego(sicut_se_habet_sensus_ad_actum_suum_ita_et_intellectus)).

st_cite(illud_proprie_cognoscitur_quod_est_obiectum, 'illud enim proprie cognoscitur, quod est obiectum cognoscitivae virtutis', 'for what is known is the object of the knowing faculty').
st_cite(actus_differt_ab_obiecto, 'sed actus differt ab obiecto', 'but the act differs from the object').
st_cite(si_intellectus_cognoscit_actum_suum_erit_procedere_in_infinitum, 'quidquid cognoscitur, aliquo actu cognoscitur. Si igitur intellectus cognoscit actum suum, aliquo actu cognoscit illum; et iterum illum actum alio actu. Erit ergo procedere in infinitum', 'whatever is known is known by some act. If, then, the intellect knows its own act, it knows it by some act, and again it knows that act by some other act; this is to proceed indefinitely').
st_cite(procedere_in_infinitum_videtur_impossibile, 'quod videtur impossibile', 'which seems impossible').
st_cite(sicut_se_habet_sensus_ad_actum_suum_ita_et_intellectus, 'sicut se habet sensus ad actum suum, ita et intellectus', 'the intellect has the same relation to its act as sense has to its act').
st_cite(sensus_proprius_non_sentit_actum_suum, 'sed sensus proprius non sentit actum suum, sed hoc pertinet ad sensum communem', 'but the proper sense does not feel its own act, for this belongs to the common sense').
st_cite(intelligo_me_intelligere, 'Augustinus dicit, X de Trin., intelligo me intelligere', 'Augustine says (De Trin. x, 11), "I understand that I understand"').
st_cite(ultima_perfectio_intellectus_est_eius_operatio, 'ultima autem perfectio intellectus est eius operatio ... manet in operante ut perfectio et actus eius', 'now the ultimate perfection of the intellect consists in its own operation ... it remains in the agent as its perfection and act').
st_cite(primum_quod_de_intellectu_intelligitur_est_ipsum_eius_intelligere, 'unumquodque cognoscitur secundum quod est actu ... hoc igitur est primum quod de intellectu intelligitur, scilicet ipsum eius intelligere', 'a thing is intelligible according as it is in act ... therefore the first thing understood of the intellect is its own act of understanding').
st_cite(sui_intelligere_obiectum_primum_est_natura_materialis_rei, 'est autem alius intellectus, scilicet humanus, qui nec est suum intelligere, nec sui intelligere est obiectum primum ipsa eius essentia, sed aliquid extrinsecum, scilicet natura materialis rei', 'and there is yet another, namely, the human intellect, which neither is its own act of understanding, nor is its own essence the first object of its act of understanding, for this object is the nature of a material thing').
st_cite(primo_cognoscitur_obiectum_et_secundario_actus, 'et ideo id quod primo cognoscitur ab intellectu humano, est huiusmodi obiectum; et secundario cognoscitur ipse actus quo cognoscitur obiectum', 'and therefore that which is first known by the human intellect is an object of this kind, and that which is known secondarily is the act by which that object is known').
st_cite(sub_ente_et_vero_comprehenditur_ipse_actus_intelligendi, 'sub quo comprehenditur etiam ipse actus intelligendi', 'in which the act also of understanding is comprised').
st_cite(obiectum_intellectus_est_ens_et_verum, 'obiectum intellectus est commune quoddam, scilicet ens et verum', 'the object of the intellect is something universal, namely, "being" and "the true"').
st_cite(non_est_possibile_quod_aliquid_materiale_immutet_seipsum, 'non est autem possibile quod aliquid materiale immutet seipsum; sed unum immutatur ab alio. Et ideo actus sensus proprii percipitur per sensum communem', 'a material object, however, cannot immute itself; but one is immuted by another, and therefore the act of the proper sense is perceived by the common sense').
st_cite(sensus_proprius_sentit_secundum_immutationem_materialis_organi, 'sensus proprius sentit secundum immutationem materialis organi a sensibili exteriori', 'the proper sense feels by reason of the immutation in the material organ caused by the external sensible').

%   ================================================================
%   a.4  Utrum intellectus intelligat actum voluntatis.

conclusio(st(i, 87, 4), prop(a, actus_voluntatis, understood_by_the_intellect)).

ratio(st(i, 87, 4), obj(1),
      [ nihil_cognoscitur_ab_intellectu_nisi_sit_praesens_in_intellectu - prop(a, understood_by_the_intellect, present_in_the_intellect),
        actus_voluntatis_non_est_praesens_in_intellectu - prop(e, actus_voluntatis, present_in_the_intellect) ],
      prop(e, actus_voluntatis, understood_by_the_intellect)).
ratio(st(i, 87, 4), obj(2),
      [ quod_ab_intellectu_cognoscitur_cadit_sub_obiecto_intellectus - prop(a, understood_by_the_intellect, falling_under_the_object_of_the_intellect),
        actus_voluntatis_speciem_habet_diversam_ab_obiecto_intellectus - prop(e, actus_voluntatis, falling_under_the_object_of_the_intellect) ],
      prop(e, actus_voluntatis, understood_by_the_intellect)).
ratio(st(i, 87, 4), obj(3),
      [ non_possunt_esse_aliae_notiones_nisi_essentiae_vel_similitudines - if(prop(e, actus_voluntatis, in_the_soul_by_its_essence_or_by_its_likeness), prop(e, actus_voluntatis, understood_by_the_intellect)),
        affectiones_cognoscuntur_neque_per_imagines_neque_per_praesentiam - prop(e, actus_voluntatis, in_the_soul_by_its_essence_or_by_its_likeness) ],
      prop(e, actus_voluntatis, understood_by_the_intellect)).
ratio(st(i, 87, 4), sed_contra,
      [ intelligo_me_velle - prop(a, actus_voluntatis, understood_by_the_intellect) ],
      prop(a, actus_voluntatis, understood_by_the_intellect)).
%   The act of the will is an inclination following the form
%   understood, and the inclination of each thing is in it after its
%   mode: so the act of the will is intelligibly in the one who
%   understands; and what is intelligibly in one who understands is
%   understood by him.
ratio(st(i, 87, 4), respondeo,
      [ inclinatio_intelligibilis_est_intelligibiliter_in_intelligente - prop(a, actus_voluntatis, intelligibly_in_the_one_who_understands),
        quod_intelligibiliter_est_in_intelligente_ab_eo_intelligitur - prop(a, intelligibly_in_the_one_who_understands, understood_by_the_intellect) ],
      prop(a, actus_voluntatis, understood_by_the_intellect)).
%   Ad 1: will and intellect are rooted in the one substance of the
%   soul, and one is in a way the principle of the other; so what is in
%   the will is in a way in the intellect too.
ratio(st(i, 87, 4), ad(1),
      [ utrumque_radicatur_in_una_substantia_animae - prop(a, actus_voluntatis, rooted_with_the_intellect_in_one_substance_of_the_soul),
        quod_est_in_voluntate_est_quodammodo_in_intellectu - prop(a, rooted_with_the_intellect_in_one_substance_of_the_soul, present_in_the_intellect) ],
      prop(a, actus_voluntatis, present_in_the_intellect)).
%   Ad 2: the good and the true differ in notion, but each is contained
%   under the other; so what belongs to the will falls under the
%   intellect.
ratio(st(i, 87, 4), ad(2),
      [ bonum_est_quoddam_verum - prop(a, actus_voluntatis, having_for_object_the_good_which_is_a_kind_of_true),
        quae_sunt_voluntatis_cadunt_sub_intellectu - prop(a, having_for_object_the_good_which_is_a_kind_of_true, falling_under_the_object_of_the_intellect) ],
      prop(a, actus_voluntatis, falling_under_the_object_of_the_intellect)).
%   Ad 3: the affections are in the intellect neither by likeness only,
%   as bodies, nor by presence as in a subject, as the arts, but as the
%   thing caused in its principle, which holds a notion of it.
ratio(st(i, 87, 4), ad(3),
      [ affectus_sunt_in_intellectu_sicut_principiatum_in_principio - prop(a, actus_voluntatis, in_the_intellect_as_the_thing_caused_in_its_principle) ],
      prop(a, actus_voluntatis, in_the_intellect_as_the_thing_caused_in_its_principle)).

solutio(st(i, 87, 4), 1, nego(actus_voluntatis_non_est_praesens_in_intellectu)).
solutio(st(i, 87, 4), 2, nego(actus_voluntatis_speciem_habet_diversam_ab_obiecto_intellectus)).
solutio(st(i, 87, 4), 3, nego(non_possunt_esse_aliae_notiones_nisi_essentiae_vel_similitudines)).

st_cite(nihil_cognoscitur_ab_intellectu_nisi_sit_praesens_in_intellectu, 'nihil enim cognoscitur ab intellectu, nisi sit aliquo modo praesens in intellectu', 'for nothing is known by the intellect, unless it be in some way present in the intellect').
st_cite(actus_voluntatis_non_est_praesens_in_intellectu, 'sed actus voluntatis non est praesens in intellectu, cum sint diversae potentiae', 'but the act of the will is not in the intellect; since the will and the intellect are distinct').
st_cite(quod_ab_intellectu_cognoscitur_cadit_sub_obiecto_intellectus, '(implicitum:) quod ab intellectu cognoscitur, sub obiecto intellectus cadit', '(implicit:) what is known by the intellect falls under the object of the intellect').
st_cite(actus_voluntatis_speciem_habet_diversam_ab_obiecto_intellectus, 'actus habet speciem ab obiecto. Sed obiectum voluntatis differt ab obiecto intellectus. Ergo et actus voluntatis speciem habet diversam ab obiecto intellectus', 'the act is specified by the object. But the object of the will is not the same as the object of the intellect. Therefore the act of the will is specifically distinct from the object of the intellect').
st_cite(non_possunt_esse_aliae_notiones_nisi_essentiae_vel_similitudines, 'non videtur autem quod possint esse aliae notiones rerum in anima nisi vel essentiae rerum cognitarum, vel earum similitudines', 'now it does not seem that there can be in the soul any other notions of things but either the essences of things known or the likenesses thereof').
st_cite(affectiones_cognoscuntur_neque_per_imagines_neque_per_praesentiam, 'Augustinus, in libro X Confess., attribuit affectionibus animae quod cognoscuntur neque per imagines, sicut corpora; neque per praesentiam, sicut artes, sed per quasdam notiones', 'Augustine (Confess. x, 17) says of the soul''s affections that "they are known neither by images as bodies are known; nor by their presence, like the arts; but by certain notions"').
st_cite(intelligo_me_velle, 'Augustinus dicit, X de Trin., intelligo me velle', 'Augustine says (De Trin. x, 11), "I understand that I will"').
st_cite(inclinatio_intelligibilis_est_intelligibiliter_in_intelligente, 'actus voluntatis nihil aliud est quam inclinatio quaedam consequens formam intellectam ... et similiter inclinatio intelligibilis, quae est actus voluntatis, est intelligibiliter in intelligente, sicut in principio et in proprio subiecto', 'the act of the will is nothing but an inclination consequent on the form understood ... and likewise the intelligible inclination, which is the act of the will, is in the intelligent subject intelligibly as in its principle and proper subject').
st_cite(quod_intelligibiliter_est_in_intelligente_ab_eo_intelligitur, 'quod autem intelligibiliter est in aliquo intelligente, consequens est ut ab eo intelligatur', 'now whatever is intelligibly in an intelligent subject, is understood by that subject').
st_cite(utrumque_radicatur_in_una_substantia_animae, 'nunc autem, cum utrumque radicetur in una substantia animae, et unum sit quodammodo principium alterius', 'but as both are rooted in the same substance of the soul, and since one is in a certain way the principle of the other').
st_cite(quod_est_in_voluntate_est_quodammodo_in_intellectu, 'consequens est ut quod est in voluntate, sit etiam quodammodo in intellectu', 'consequently what is in the will is, in a certain way, also in the intellect').
st_cite(bonum_est_quoddam_verum, 'bonum et verum, quae sunt obiecta voluntatis et intellectus, differunt quidem ratione, verumtamen unum eorum continetur sub alio ... nam verum est quoddam bonum, et bonum est quoddam verum', 'the "good" and the "true" which are the objects of the will and of the intellect, differ logically, but one is contained in the other ... for the true is good and the good is true').
st_cite(quae_sunt_voluntatis_cadunt_sub_intellectu, 'et ideo quae sunt voluntatis cadunt sub intellectu', 'therefore the objects of the will fall under the intellect').
st_cite(affectus_sunt_in_intellectu_sicut_principiatum_in_principio, 'affectus animae non sunt in intellectu neque per similitudinem tantum, sicut corpora; neque per praesentiam ut in subiecto, sicut artes; sed sicut principiatum in principio, in quo habetur notio principiati', 'the affections of the soul are in the intellect not by similitude only, like bodies; nor by being present in their subject, as the arts; but as the thing caused is in its principle, which contains some notion of the thing caused').
