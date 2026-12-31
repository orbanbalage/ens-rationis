/*  summa/prima_pars/q084.pl -- I q.84, how the soul united to the body
    understands corporeal things beneath it.

    Quomodo anima coniuncta intelligat corporalia, quae sunt infra
    ipsam: through the intellect (a.1), not through its essence (a.2),
    nor through innate species (a.3), nor through species flowing from
    separate forms (a.4); in the eternal types as in a principle of
    knowledge (a.5); from sensible things (a.6); by turning to the
    phantasms (a.7); and its judgment is hindered when the senses are
    suspended (a.8).  Texts are in summa/data/prima_pars/q084.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum anima cognoscat corpora per intellectum.

conclusio(st(i, 84, 1), prop(a, anima_humana, knowing_bodies_through_the_intellect)).
conclusio(st(i, 84, 1), prop(e, anima_humana, understanding_only_the_separate_species_of_bodies)).

ratio(st(i, 84, 1), obj(1),
      [ visio_intellectualis_est_eorum_quae_sunt_per_essentiam_in_anima - prop(a, knowing_bodies_through_the_intellect, having_what_it_knows_in_the_soul_by_its_essence),
        huiusmodi_autem_non_sunt_corpora - prop(e, anima_humana, having_what_it_knows_in_the_soul_by_its_essence) ],
      prop(e, anima_humana, knowing_bodies_through_the_intellect)).
ratio(st(i, 84, 1), obj(2),
      [ sicut_sensus_ad_intelligibilia_ita_intellectus_ad_sensibilia - if(prop(e, sensus_animae, knowing_spiritual_things), prop(e, anima_humana, knowing_bodies_through_the_intellect)),
        anima_per_sensum_non_cognoscit_spiritualia - prop(e, sensus_animae, knowing_spiritual_things) ],
      prop(e, anima_humana, knowing_bodies_through_the_intellect)).
ratio(st(i, 84, 1), obj(3),
      [ intellectus_est_necessariorum - prop(a, knowing_bodies_through_the_intellect, having_an_immovable_science_of_movable_things),
        de_corporibus_mobilibus_non_est_scientia_immobilis - prop(e, anima_humana, having_an_immovable_science_of_movable_things) ],
      prop(e, anima_humana, knowing_bodies_through_the_intellect)).
ratio(st(i, 84, 1), sed_contra,
      [ si_intellectus_non_cognoscit_corpora_peribit_scientia_naturalis - if(prop(e, anima_humana, knowing_bodies_through_the_intellect), prop(e, scientia_naturalis, a_science_of_mobile_bodies)),
        scientia_naturalis_est_de_corpore_mobili - prop(a, scientia_naturalis, a_science_of_mobile_bodies) ],
      prop(a, anima_humana, knowing_bodies_through_the_intellect)).
%   The intellect receives the species of material and mobile bodies
%   immaterially and immovably, after its own mode; for what is received
%   is in the receiver after the mode of the receiver.
ratio(st(i, 84, 1), respondeo(1),
      [ intellectus_species_corporum_recipit_immaterialiter - prop(a, anima_humana, receiving_through_the_intellect_the_species_of_bodies_immaterially),
        receptum_est_in_recipiente_per_modum_recipientis - prop(a, receiving_through_the_intellect_the_species_of_bodies_immaterially, knowing_bodies_through_the_intellect) ],
      prop(a, anima_humana, knowing_bodies_through_the_intellect)).
%   Against Plato: if the soul understood only the separate species of
%   bodies, which are immaterial and immovable, knowledge of movement and
%   matter, proper to natural science, would be excluded from science.
ratio(st(i, 84, 1), respondeo(2),
      [ excluderetur_a_scientiis_cognitio_motus_et_materiae - prop(a, understanding_only_the_separate_species_of_bodies, excluding_from_science_the_knowledge_of_movement_and_matter),
        cognitio_motus_et_materiae_est_proprium_scientiae_naturalis - prop(e, anima_humana, excluding_from_science_the_knowledge_of_movement_and_matter) ],
      prop(e, anima_humana, understanding_only_the_separate_species_of_bodies)).
%   Ad 3: every movement presupposes something immovable, and mutable
%   things have immovable relations; so nothing hinders an immovable
%   science of movable things.
ratio(st(i, 84, 1), ad(3),
      [ rerum_mutabilium_sunt_immobiles_habitudines - prop(a, anima_humana, knowing_the_immovable_relations_of_mutable_things),
        nihil_prohibet_de_rebus_mobilibus_immobilem_scientiam - prop(a, knowing_the_immovable_relations_of_mutable_things, having_an_immovable_science_of_movable_things) ],
      prop(a, anima_humana, having_an_immovable_science_of_movable_things)).
%   Ad 2: the lower power does not extend to what belongs to the higher,
%   but the higher works in a more excellent way what belongs to the
%   lower.
ratio(st(i, 84, 1), ad(2),
      [ intellectus_virtus_superior_sensu - prop(a, intellectus_noster, a_higher_power_than_sense),
        virtus_superior_operatur_ea_quae_sunt_inferioris - prop(a, a_higher_power_than_sense, reaching_in_a_more_excellent_way_what_belongs_to_the_lower_power) ],
      prop(a, intellectus_noster, reaching_in_a_more_excellent_way_what_belongs_to_the_lower_power)).

%   Ad 1: Augustine's words refer to that by which the intellect knows,
%   not to what it knows: it knows bodies through immaterial species,
%   which can be in the soul by their essence.
solutio(st(i, 84, 1), 1, distinguo(visio_intellectualis_est_eorum_quae_sunt_per_essentiam_in_anima, sensus(quantum_ad_ea_quibus_intellectus_cognoscit), sensus(quantum_ad_ea_quae_intellectus_cognoscit))).
%   Ad 2.
solutio(st(i, 84, 1), 2, nego(sicut_sensus_ad_intelligibilia_ita_intellectus_ad_sensibilia)).
%   Ad 3: the bodies are granted to be mobile; the step to no immovable
%   science of them is denied.
solutio(st(i, 84, 1), 3, nego(de_corporibus_mobilibus_non_est_scientia_immobilis)).

st_cite(visio_intellectualis_est_eorum_quae_sunt_per_essentiam_in_anima, 'dicit etiam, XII super Gen. ad Litt., quod visio intellectualis est eorum quae sunt per essentiam suam in anima', 'he says also (Gen. ad lit. xii, 24) that intellectual vision is of those things that are in the soul by their essence').
st_cite(huiusmodi_autem_non_sunt_corpora, 'huiusmodi autem non sunt corpora', 'but such are not bodies').
st_cite(sicut_sensus_ad_intelligibilia_ita_intellectus_ad_sensibilia, 'sicut se habet sensus ad intelligibilia, ita se habet intellectus ad sensibilia', 'as sense is to the intelligible, so is the intellect to the sensible').
st_cite(anima_per_sensum_non_cognoscit_spiritualia, 'sed anima per sensum nullo modo potest cognoscere spiritualia, quae sunt intelligibilia', 'but the soul can by no means, through the senses, understand spiritual things, which are intelligible').
st_cite(intellectus_est_necessariorum, 'intellectus est necessariorum et semper eodem modo se habentium', 'the intellect is concerned with things that are necessary and unchangeable').
st_cite(de_corporibus_mobilibus_non_est_scientia_immobilis, 'sed corpora omnia sunt mobilia, et non eodem modo se habentia ... (implicitum:) de eis ergo non est scientia immobilis', 'but all bodies are mobile and changeable ... (implicit:) so there is no immovable science of them').
st_cite(si_intellectus_non_cognoscit_corpora_peribit_scientia_naturalis, 'scientia est in intellectu. Si ergo intellectus non cognoscit corpora, sequitur quod nulla scientia sit de corporibus. Et sic peribit scientia naturalis', 'science is in the intellect. If, therefore, the intellect does not know bodies, it follows that there is no science of bodies; and thus perishes natural science').
st_cite(scientia_naturalis_est_de_corpore_mobili, 'scientia naturalis, quae est de corpore mobili', 'natural science, which treats of mobile bodies').
st_cite(intellectus_species_corporum_recipit_immaterialiter, 'et similiter intellectus species, corporum, quae sunt materiales et mobiles, recipit immaterialiter et immobiliter, secundum modum suum', 'so also the intellect, according to its own mode, receives under conditions of immateriality and immobility, the species of material and mobile bodies').
st_cite(receptum_est_in_recipiente_per_modum_recipientis, 'nam receptum est in recipiente per modum recipientis', 'for the received is in the receiver according to the mode of the receiver').
st_cite(excluderetur_a_scientiis_cognitio_motus_et_materiae, 'cum illae species sint immateriales et immobiles, excluderetur a scientiis cognitio motus et materiae', 'since those species are immaterial and immovable, knowledge of movement and matter would be excluded from science').
st_cite(cognitio_motus_et_materiae_est_proprium_scientiae_naturalis, '(implicitum:) anima non excludit a scientiis cognitionem motus et materiae, quod est proprium scientiae naturalis', '(implicit:) the soul does not exclude from science the knowledge of movement and matter, which is proper to natural science').
st_cite(rerum_mutabilium_sunt_immobiles_habitudines, 'rerum etiam mutabilium sunt immobiles habitudines, sicut Socrates etsi non semper sedeat, tamen immobiliter est verum quod, quandocumque sedet, in uno loco manet', 'moreover the various conditions of mutable things are themselves immovable; for instance, though Socrates be not always sitting, yet it is an immovable truth that whenever he does sit he remains in one place').
st_cite(nihil_prohibet_de_rebus_mobilibus_immobilem_scientiam, 'et propter hoc nihil prohibet de rebus mobilibus immobilem scientiam habere', 'for this reason there is nothing to hinder our having an immovable science of movable things').
st_cite(intellectus_virtus_superior_sensu, '(implicitum:) intellectus est virtus superior sensu', '(implicit:) the intellect is a higher power than sense').
st_cite(virtus_superior_operatur_ea_quae_sunt_inferioris, 'inferior virtus non se extendit ad ea quae sunt superioris virtutis; sed virtus superior ea quae sunt inferioris virtutis, excellentiori modo operatur', 'the lower power does not extend to those things that belong to the higher power; whereas the higher power operates in a more excellent manner those things which belong to the lower power').

%   ================================================================
%   a.2  Utrum anima intelligat corporalia per essentiam suam.

conclusio(st(i, 84, 2), prop(e, anima_humana, understanding_bodies_through_its_essence)).
conclusio(st(i, 84, 2), prop(e, anima_humana, having_the_things_it_knows_in_itself_materially)).

ratio(st(i, 84, 2), obj(1),
      [ anima_dat_imaginibus_formandis_quiddam_substantiae_suae - prop(a, anima_humana, forming_the_images_of_bodies_from_its_own_substance),
        per_similitudines_corporum_corpora_intelligit - prop(a, forming_the_images_of_bodies_from_its_own_substance, understanding_bodies_through_its_essence) ],
      prop(a, anima_humana, understanding_bodies_through_its_essence)).
ratio(st(i, 84, 2), obj(2),
      [ anima_quodammodo_est_omnia - prop(a, anima_humana, in_a_way_all_things),
        simile_simili_cognoscitur - prop(a, in_a_way_all_things, understanding_bodies_through_its_essence) ],
      prop(a, anima_humana, understanding_bodies_through_its_essence)).
ratio(st(i, 84, 2), obj(3),
      [ anima_est_superior_corporalibus_creaturis - prop(a, anima_humana, superior_to_corporeal_creatures),
        inferiora_sunt_in_superioribus_eminentiori_modo - prop(a, superior_to_corporeal_creatures, having_corporeal_creatures_in_its_substance_in_a_more_excellent_way),
        per_suam_substantiam_potest_creaturas_corporeas_cognoscere - prop(a, having_corporeal_creatures_in_its_substance_in_a_more_excellent_way, understanding_bodies_through_its_essence) ],
      prop(a, anima_humana, understanding_bodies_through_its_essence)).
ratio(st(i, 84, 2), sed_contra,
      [ mens_corporearum_rerum_notitias_per_sensus_colligit - prop(a, anima_humana, gathering_knowledge_of_corporeal_things_through_the_bodily_senses),
        anima_non_est_cognoscibilis_per_corporis_sensus - prop(e, gathering_knowledge_of_corporeal_things_through_the_bodily_senses, understanding_bodies_through_its_essence) ],
      prop(e, anima_humana, understanding_bodies_through_its_essence)).
%   An intellect that knows all things by its essence must have all
%   things immaterially in its essence; and this is proper to God.
ratio(st(i, 84, 2), respondeo(1),
      [ intellectus_per_essentiam_cognoscens_habet_omnia_immaterialiter - prop(a, understanding_bodies_through_its_essence, having_in_its_essence_all_things_immaterially),
        hoc_est_proprium_dei - prop(e, anima_humana, having_in_its_essence_all_things_immaterially) ],
      prop(e, anima_humana, understanding_bodies_through_its_essence)).
%   Against the ancients: the act of knowledge extends to things outside
%   the knower, while by matter the form of a thing is determined to one;
%   so knowledge is in inverse ratio of materiality.
ratio(st(i, 84, 2), respondeo(2),
      [ actus_cognitionis_se_extendit_ad_ea_quae_sunt_extra - prop(a, anima_humana, knowing_things_outside_itself),
        ratio_cognitionis_ex_opposito_ad_rationem_materialitatis - prop(e, knowing_things_outside_itself, having_the_things_it_knows_in_itself_materially) ],
      prop(e, anima_humana, having_the_things_it_knows_in_itself_materially)).

%   Ad 1: Augustine speaks of imaginary vision; to form the images the
%   soul gives something of its substance as a subject is given to be
%   informed, not as though it were turned into the image.
solutio(st(i, 84, 2), 1, distinguo(anima_dat_imaginibus_formandis_quiddam_substantiae_suae, sensus(sicut_subiectum_datur_ut_informetur_in_visione_imaginaria), sensus(quasi_anima_convertatur_ut_sit_haec_vel_illa_imago))).
%   Ad 2: the soul is all things after a fashion, as in potentiality to
%   all; not as actually composed of all.
solutio(st(i, 84, 2), 2, distinguo(anima_quodammodo_est_omnia, sensus(inquantum_est_in_potentia_ad_omnia), sensus(quasi_sit_actu_composita_ex_omnibus))).
%   Ad 3: the higher creature's essence has some likeness of the lower as
%   they share a genus, but not a complete likeness; only the divine
%   essence is a perfect likeness of all.
solutio(st(i, 84, 2), 3, distinguo(inferiora_sunt_in_superioribus_eminentiori_modo, sensus(prout_communicant_in_aliquo_genere), sensus(secundum_completam_similitudinem))).

st_cite(anima_dat_imaginibus_formandis_quiddam_substantiae_suae, 'dicit enim Augustinus, X de Trin., quod anima imagines corporum convolvit et rapit factas in semetipsa de semetipsa, dat enim eis formandis quiddam substantiae suae', 'for Augustine says (De Trin. x, 5) that the soul "collects and lays hold of the images of bodies which are formed in the soul and of the soul: for in forming them it gives them something of its own substance"').
st_cite(per_similitudines_corporum_corpora_intelligit, 'sed per similitudines corporum corpora intelligit', 'but the soul understands bodies by images of bodies').
st_cite(anima_quodammodo_est_omnia, 'philosophus dicit, in III de anima, quod anima quodammodo est omnia', 'the Philosopher says (De Anima iii, 8) that "the soul, after a fashion, is everything"').
st_cite(simile_simili_cognoscitur, 'cum ergo simile simili cognoscatur', 'since, therefore, like is known by like').
st_cite(anima_est_superior_corporalibus_creaturis, 'anima est superior corporalibus creaturis', 'the soul is superior to corporeal creatures').
st_cite(inferiora_sunt_in_superioribus_eminentiori_modo, 'inferiora autem sunt in superioribus eminentiori modo quam in seipsis, ut Dionysius dicit', 'now lower things are in higher things in a more eminent way than in themselves, as Dionysius says (Coel. Hier. xii)').
st_cite(per_suam_substantiam_potest_creaturas_corporeas_cognoscere, '(implicitum:) quod habet in sua substantia creaturas corporeas nobiliori modo quam in seipsis, per suam substantiam potest eas cognoscere', '(implicit:) what has corporeal creatures in its substance in a more excellent way than in themselves can know them through its substance').
st_cite(mens_corporearum_rerum_notitias_per_sensus_colligit, 'Augustinus dicit, IX de Trin., quod mens corporearum rerum notitias per sensus corporis colligit', 'Augustine says (De Trin. ix, 3) that "the mind gathers knowledge of corporeal things through the bodily senses"').
st_cite(anima_non_est_cognoscibilis_per_corporis_sensus, 'ipsa autem anima non est cognoscibilis per corporis sensus. Non ergo cognoscit corporea per suam substantiam', 'but the soul itself cannot be known through the bodily senses. Therefore it does not know corporeal things through itself').
st_cite(intellectus_per_essentiam_cognoscens_habet_omnia_immaterialiter, 'si aliquis intellectus est qui per essentiam suam cognoscit omnia, oportet quod essentia eius habeat in se immaterialiter omnia', 'if there be an intellect which knows all things by its essence, then its essence must needs have all things in itself immaterially').
st_cite(hoc_est_proprium_dei, 'hoc autem est proprium Dei, ut sua essentia sit immaterialiter comprehensiva omnium ... solus igitur Deus per essentiam suam omnia intelligit; non autem anima humana, neque etiam Angelus', 'now this is proper to God, that His Essence comprise all things immaterially ... God alone, therefore, understands all things through His Essence; but neither the human soul nor the angels can do so').
st_cite(actus_cognitionis_se_extendit_ad_ea_quae_sunt_extra, 'actus cognitionis se extendit ad ea quae sunt extra cognoscentem, cognoscimus enim etiam ea quae extra nos sunt', 'the act of knowledge extends to things outside the knower: for we know things even that are external to us').
st_cite(ratio_cognitionis_ex_opposito_ad_rationem_materialitatis, 'per materiam autem determinatur forma rei ad aliquid unum. Unde manifestum est quod ratio cognitionis ex opposito se habet ad rationem materialitatis', 'now by matter the form of a thing is determined to some one thing. Wherefore it is clear that knowledge is in inverse ratio of materiality').

%   ================================================================
%   a.3  Utrum anima intelligat omnia per species sibi naturaliter
%   inditas.

conclusio(st(i, 84, 3), prop(e, anima_humana, understanding_bodies_through_innate_species)).

ratio(st(i, 84, 3), obj(1),
      [ homo_habet_commune_cum_angelis_intelligere - prop(a, anima_humana, understanding_as_the_angels_understand),
        angeli_intelligunt_per_formas_naturaliter_inditas - prop(a, understanding_as_the_angels_understand, understanding_bodies_through_innate_species) ],
      prop(a, anima_humana, understanding_bodies_through_innate_species)).
ratio(st(i, 84, 3), obj(2),
      [ multo_magis_anima_creata_sub_speciebus_intelligibilibus - if(prop(a, materia_prima, created_under_the_forms_to_which_it_is_in_potentiality), prop(a, anima_humana, understanding_bodies_through_innate_species)),
        materia_prima_creata_sub_formis - prop(a, materia_prima, created_under_the_forms_to_which_it_is_in_potentiality) ],
      prop(a, anima_humana, understanding_bodies_through_innate_species)).
ratio(st(i, 84, 3), obj(3),
      [ idiota_respondet_verum_si_ordinate_interrogetur - prop(a, anima_humana, answering_the_truth_untaught_when_questioned_in_order),
        respondens_verum_habet_cognitionem_antequam_acquirat_scientiam - prop(a, answering_the_truth_untaught_when_questioned_in_order, knowing_things_before_acquiring_knowledge),
        quod_non_esset_nisi_haberet_species_naturaliter_inditas - prop(a, knowing_things_before_acquiring_knowledge, understanding_bodies_through_innate_species) ],
      prop(a, anima_humana, understanding_bodies_through_innate_species)).
ratio(st(i, 84, 3), sed_contra,
      [ intellectus_sicut_tabula_in_qua_nihil_est_scriptum - prop(a, anima_humana, having_an_intellect_like_a_tablet_on_which_nothing_is_written),
        tabula_rasa_non_habet_species_inditas - prop(e, having_an_intellect_like_a_tablet_on_which_nothing_is_written, understanding_bodies_through_innate_species) ],
      prop(e, anima_humana, understanding_bodies_through_innate_species)).
%   A thing is related to the form that is the principle of an action as
%   it is to that action; and man is sometimes only a potential knower,
%   brought to act by instruction or discovery.
ratio(st(i, 84, 3), respondeo(1),
      [ homo_quandoque_cognoscens_in_potentia_tantum - prop(a, anima_humana, sometimes_only_potentially_understanding),
        eo_modo_se_habet_ad_formam_quo_ad_actionem - prop(e, sometimes_only_potentially_understanding, understanding_bodies_through_innate_species) ],
      prop(e, anima_humana, understanding_bodies_through_innate_species)).
%   Against Plato, first: no man forgets what he knows naturally, yet the
%   soul does not know itself to possess such knowledge.
ratio(st(i, 84, 3), respondeo(2),
      [ nullus_homo_obliviscitur_ea_quae_naturaliter_cognoscit - prop(a, understanding_bodies_through_innate_species, knowing_itself_to_possess_that_knowledge),
        anima_nescit_se_huiusmodi_scientiam_habere - prop(e, anima_humana, knowing_itself_to_possess_that_knowledge) ],
      prop(e, anima_humana, understanding_bodies_through_innate_species)).
%   Secondly: if a sense is wanting, the knowledge of what it apprehends
%   is wanting, as a man born blind knows nothing of colours.
ratio(st(i, 84, 3), respondeo(3),
      [ quod_non_esset_si_essent_inditae_rationes - prop(a, understanding_bodies_through_innate_species, keeping_its_knowledge_when_a_sense_is_wanting),
        deficiente_aliquo_sensu_deficit_scientia - prop(e, anima_humana, keeping_its_knowledge_when_a_sense_is_wanting) ],
      prop(e, anima_humana, understanding_bodies_through_innate_species)).
%   Ad 2: primary matter has substantial being through its form, and so
%   had to be created under some form; the intellect has not its
%   substantial being through the intelligible species.
ratio(st(i, 84, 3), ad(2),
      [ intellectus_non_habet_esse_substantiale_per_speciem - prop(e, intellectus_noster, having_substantial_being_through_the_intelligible_species) ],
      prop(e, intellectus_noster, having_substantial_being_through_the_intelligible_species)).
%   Ad 3: orderly questioning proceeds from common self-evident
%   principles to what is proper, and so causes knowledge in the learner,
%   who learns then for the first time.
ratio(st(i, 84, 3), ad(3),
      [ respondet_verum_de_his_de_quibus_secundo_interrogatur - prop(a, anima_humana, answering_the_truth_untaught_when_questioned_in_order),
        tunc_ea_de_novo_addiscit - prop(a, anima_humana, learning_for_the_first_time_when_questioned_in_order),
        per_talem_processum_scientia_causatur - prop(e, learning_for_the_first_time_when_questioned_in_order, knowing_things_before_acquiring_knowledge) ],
      prop(o, answering_the_truth_untaught_when_questioned_in_order, knowing_things_before_acquiring_knowledge)).

%   Ad 1: man has understanding in common with the angels, but falls
%   short of the eminence of their intellect, as the lower bodies of the
%   higher.
solutio(st(i, 84, 3), 1, distinguo(homo_habet_commune_cum_angelis_intelligere, sensus(quantum_ad_intelligere_in_communi), sensus(quantum_ad_eminentiam_intellectus_angelici))).
%   Ad 2.
solutio(st(i, 84, 3), 2, nego(multo_magis_anima_creata_sub_speciebus_intelligibilibus)).
%   Ad 3: St Thomas grants that no one answers truly except of what he
%   knows, and denies that the untaught answerer knew before he was
%   questioned.
solutio(st(i, 84, 3), 3, nego(respondens_verum_habet_cognitionem_antequam_acquirat_scientiam)).

st_cite(homo_habet_commune_cum_angelis_intelligere, 'dicit enim Gregorius, in homilia ascensionis quod homo habet commune cum Angelis intelligere', 'for Gregory says, in a homily for the Ascension (xxix in Ev.), that "man has understanding in common with the angels"').
st_cite(angeli_intelligunt_per_formas_naturaliter_inditas, 'sed Angeli intelligunt omnia per formas naturaliter inditas, unde in libro de causis dicitur quod omnis intelligentia est plena formis', 'but angels understand all things through innate species: wherefore in the book De Causis it is said that "every intelligence is full of forms"').
st_cite(multo_magis_anima_creata_sub_speciebus_intelligibilibus, 'anima intellectiva est nobilior quam materia prima corporalis ... ergo multo magis anima intellectiva est creata a Deo sub speciebus intelligibilibus', 'the intellectual soul is more excellent than corporeal primary matter ... therefore much more is the intellectual soul created by God under intelligible species').
st_cite(materia_prima_creata_sub_formis, 'sed materia prima est creata a Deo sub formis ad quas est in potentia', 'but primary matter was created by God under the forms to which it has potentiality').
st_cite(idiota_respondet_verum_si_ordinate_interrogetur, 'sed aliquis etiam idiota, non habens scientiam acquisitam, respondet verum de singulis, si tamen ordinate interrogetur, ut narratur in Menone Platonis de quodam', 'but even a person untaught and devoid of acquired knowledge, answers the truth to every question if put to him in orderly fashion, as we find related in the Meno of Plato, concerning a certain individual').
st_cite(respondens_verum_habet_cognitionem_antequam_acquirat_scientiam, 'nullus potest verum respondere nisi de eo quod scit ... ergo antequam aliquis acquirat scientiam, habet rerum cognitionem', 'no one can answer the truth except concerning what he knows ... therefore we have some knowledge of things even before we acquire knowledge').
st_cite(quod_non_esset_nisi_haberet_species_naturaliter_inditas, 'quod non esset nisi anima haberet species naturaliter inditas', 'which would not be the case unless we had innate species').
st_cite(intellectus_sicut_tabula_in_qua_nihil_est_scriptum, 'philosophus dicit, in III de anima, de intellectu loquens, quod est sicut tabula in qua nihil est scriptum', 'the Philosopher, speaking of the intellect, says (De Anima iii, 4) that it is like "a tablet on which nothing is written"').
st_cite(tabula_rasa_non_habet_species_inditas, '(implicitum:) intellectus qui est sicut tabula in qua nihil est scriptum, non habet species naturaliter inditas', '(implicit:) an intellect like a tablet on which nothing is written has no innate species').
st_cite(homo_quandoque_cognoscens_in_potentia_tantum, 'videmus autem quod homo est quandoque cognoscens in potentia tantum, tam secundum sensum quam secundum intellectum. Et de tali potentia in actum reducitur ... ut intelligat autem, per disciplinam aut inventionem', 'now we observe that man sometimes is only a potential knower, both as to sense and as to intellect. And he is reduced from such potentiality to act ... by instruction or discovery, to the act of understanding').
st_cite(eo_modo_se_habet_ad_formam_quo_ad_actionem, 'cum forma sit principium actionis, oportet ut eo modo se habeat aliquid ad formam quae est actionis principium, quo se habet ad actionem illam', 'since form is the principle of action, a thing must be related to the form which is the principle of an action, as it is to that action').
st_cite(nullus_homo_obliviscitur_ea_quae_naturaliter_cognoscit, 'si habet anima naturalem notitiam omnium, non videtur esse possibile quod huius naturalis notitiae tantam oblivionem capiat, quod nesciat se huiusmodi scientiam habere, nullus enim homo obliviscitur ea quae naturaliter cognoscit', 'if the soul has a natural knowledge of all things, it seems impossible for the soul so far to forget the existence of such knowledge as not to know itself to be possessed thereof: for no man forgets what he knows naturally').
st_cite(anima_nescit_se_huiusmodi_scientiam_habere, '(implicitum:) anima nescit se habere naturalem notitiam omnium', '(implicit:) the soul does not know itself to possess a natural knowledge of all things').
st_cite(quod_non_esset_si_essent_inditae_rationes, 'quod non esset, si animae essent naturaliter inditae omnium intelligibilium rationes', 'this would not be the case if the soul had innate images of all intelligible things').
st_cite(deficiente_aliquo_sensu_deficit_scientia, 'deficiente aliquo sensu, deficit scientia eorum, quae apprehenduntur secundum illum sensum; sicut caecus natus nullam potest habere notitiam de coloribus', 'if a sense be wanting, the knowledge of what is apprehended through that sense is wanting also: for instance, a man who is born blind can have no knowledge of colors').
st_cite(intellectus_non_habet_esse_substantiale_per_speciem, 'intellectus autem non habet esse substantiale per speciem intelligibilem; et ideo non est simile', 'on the other hand, the intellect does not receive substantial being through the intelligible species; and therefore there is no comparison').
st_cite(respondet_verum_de_his_de_quibus_secundo_interrogatur, 'unde cum verum respondet de his de quibus secundo interrogatur', 'wherefore when he answers the truth to a subsequent question').
st_cite(tunc_ea_de_novo_addiscit, 'hoc non est quia prius ea noverit; sed quia tunc ea de novo addiscit', 'this is not because he had knowledge previously, but because he thus learns for the first time').
st_cite(per_talem_processum_scientia_causatur, 'ordinata interrogatio procedit ex principiis communibus per se notis, ad propria. Per talem autem processum scientia causatur in anima addiscentis', 'if questions be put in an orderly fashion they proceed from universal self-evident principles to what is particular. Now by such a process knowledge is produced in the mind of the learner').

%   ================================================================
%   a.4  Utrum species intelligibiles effluant in animam ab aliquibus
%   formis separatis.

conclusio(st(i, 84, 4), prop(e, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).

ratio(st(i, 84, 4), obj(1),
      [ quod_per_participationem_causatur_ab_eo_quod_per_essentiam - prop(a, species_intelligibiles_nostri_intellectus, caused_by_what_is_understood_in_act_by_its_essence),
        intellecta_in_actu_per_essentiam_sunt_formae_sine_materia - prop(a, caused_by_what_is_understood_in_act_by_its_essence, derived_from_separate_forms) ],
      prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).
ratio(st(i, 84, 4), obj(2),
      [ intelligibilia_ad_intellectum_sicut_sensibilia_ad_sensum - if(prop(a, species_sensibiles, caused_by_sensible_things_actually_existing_outside_the_soul), prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)),
        sensibilia_in_actu_extra_animam_causae_specierum - prop(a, species_sensibiles, caused_by_sensible_things_actually_existing_outside_the_soul) ],
      prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).
ratio(st(i, 84, 4), obj(3),
      [ omne_quod_est_in_potentia_reducitur_per_id_quod_est_actu - prop(a, intellectus_noster, reduced_from_potentiality_to_act_by_something_in_act),
        hic_autem_est_intellectus_separatus - prop(a, reduced_from_potentiality_to_act_by_something_in_act, reduced_to_act_by_a_separate_intellect),
        ergo_ab_aliquibus_substantiis_separatis_causantur_species - if(prop(a, intellectus_noster, reduced_to_act_by_a_separate_intellect), prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)) ],
      prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).
ratio(st(i, 84, 4), sed_contra,
      [ secundum_hoc_sensibus_non_indigeremus - if(prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms), prop(e, anima_humana, needing_the_senses_in_order_to_understand)),
        qui_caret_uno_sensu_non_habet_scientiam - prop(a, anima_humana, needing_the_senses_in_order_to_understand) ],
      prop(e, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).
%   On this view no sufficient reason can be given for the soul's union
%   with the body: it would not need the body to understand, and so
%   would be united to it in vain.
ratio(st(i, 84, 4), respondeo(1),
      [ non_indigeret_corpore_unde_frustra_corpori_uniretur - if(prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms), prop(a, anima_humana, united_to_the_body_to_no_purpose)),
        corpus_necessarium_animae_ad_intelligere - prop(e, anima_humana, united_to_the_body_to_no_purpose) ],
      prop(e, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).
%   Against Avicenna: if the soul understood by species flowing from the
%   active intelligence, a man born blind could have knowledge of
%   colours.
ratio(st(i, 84, 4), respondeo(2),
      [ caecus_natus_posset_habere_scientiam_de_coloribus - if(prop(a, species_intelligibiles_nostri_intellectus, derived_from_separate_forms), prop(a, caecus_natus, able_to_have_knowledge_of_colours)),
        quod_est_manifeste_falsum - prop(e, caecus_natus, able_to_have_knowledge_of_colours) ],
      prop(e, species_intelligibiles_nostri_intellectus, derived_from_separate_forms)).
%   Ad 2: material things, as to the being they have outside the soul,
%   may be actually sensible but not actually intelligible.
ratio(st(i, 84, 4), ad(2),
      [ res_materiales_non_actu_intelligibiles - prop(e, res_materiales, actually_intelligible_in_the_being_they_have_outside_the_soul) ],
      prop(e, res_materiales, actually_intelligible_in_the_being_they_have_outside_the_soul)).

%   Ad 1: the species are reduced as to their first cause to a principle
%   intelligible by its essence, God; but they proceed from it by means
%   of the forms of sensible and material things.
solutio(st(i, 84, 4), 1, distinguo(intellecta_in_actu_per_essentiam_sunt_formae_sine_materia, sensus(sicut_a_prima_causa_quae_est_deus), sensus(absque_mediatione_formarum_rerum_sensibilium))).
%   Ad 2.
solutio(st(i, 84, 4), 2, nego(intelligibilia_ad_intellectum_sicut_sensibilia_ad_sensum)).
%   Ad 3: our possible intellect is reduced to act by the active
%   intellect, a power of our soul, not by a separate intellect as
%   proximate cause, though perhaps as remote cause.
solutio(st(i, 84, 4), 3, distinguo(hic_autem_est_intellectus_separatus, sensus(sicut_per_causam_remotam), sensus(sicut_per_causam_proximam))).

st_cite(quod_per_participationem_causatur_ab_eo_quod_per_essentiam, 'omne enim quod per participationem est tale, causatur ab eo quod est per essentiam tale ... ergo ea quae secundum se et per essentiam suam sunt intellecta in actu, sunt causae animae intellectivae quod actu intelligat', 'for whatever is such by participation is caused by what is such essentially ... therefore what in itself and in its essence is understood in act, is the cause that the intellectual soul actually understands').
st_cite(intellecta_in_actu_per_essentiam_sunt_formae_sine_materia, 'intellecta autem in actu per essentiam suam, sunt formae sine materia existentes', 'now that which in its essence is actually understood is a form existing without matter').
st_cite(intelligibilia_ad_intellectum_sicut_sensibilia_ad_sensum, 'intelligibilia se habent ad intellectum, sicut sensibilia ad sensum ... ergo species intelligibiles quibus intellectus noster intelligit, causantur ab aliquibus actu intelligibilibus extra animam existentibus. Huiusmodi autem non sunt nisi formae a materia separatae', 'the intelligible is to the intellect, as the sensible is to the sense ... therefore the intelligible species, by which our intellect understands, are caused by some things actually intelligible, existing outside the soul. But these can be nothing else than forms separate from matter').
st_cite(sensibilia_in_actu_extra_animam_causae_specierum, 'sed sensibilia quae sunt in actu extra animam, sunt causae specierum sensibilium quae sunt in sensu, quibus sentimus', 'but the sensible species which are in the senses, and by which we sense, are caused by the sensible object which exists actually outside the soul').
st_cite(omne_quod_est_in_potentia_reducitur_per_id_quod_est_actu, 'omne quod est in potentia, reducitur in actum per id quod est actu. Si ergo intellectus noster, prius in potentia existens, postmodum actu intelligat, oportet quod hoc causetur ab aliquo intellectu qui semper est in actu', 'whatever is in potentiality is reduced to act by something actual. If, therefore, our intellect, previously in potentiality, afterwards actually understands, this must needs be caused by some intellect which is always in act').
st_cite(hic_autem_est_intellectus_separatus, 'hic autem est intellectus separatus', 'but this is a separate intellect').
st_cite(ergo_ab_aliquibus_substantiis_separatis_causantur_species, 'ergo ab aliquibus substantiis separatis causantur species intelligibiles quibus actu intelligimus', 'therefore the intelligible species, by which we actually understand, are caused by some separate substances').
st_cite(secundum_hoc_sensibus_non_indigeremus, 'secundum hoc sensibus non indigeremus ad intelligendum', 'if this were true we should not need the senses in order to understand').
st_cite(qui_caret_uno_sensu_non_habet_scientiam, 'quod patet esse falsum ex hoc praecipue quod qui caret uno sensu, nullo modo potest habere scientiam de sensibilibus illius sensus', 'and this is proved to be false especially from the fact that if a man be wanting in a sense, he cannot have any knowledge of the sensibles corresponding to that sense').
st_cite(non_indigeret_corpore_unde_frustra_corpori_uniretur, 'si autem anima species intelligibiles secundum suam naturam apta nata esset recipere per influentiam aliquorum separatorum principiorum tantum, et non acciperet eas ex sensibus, non indigeret corpore ad intelligendum, unde frustra corpori uniretur', 'but if the soul by its very nature had an inborn aptitude for receiving intelligible species through the influence of only certain separate principles, and were not to receive them from the senses, it would not need the body in order to understand: wherefore to no purpose would it be united to the body').
st_cite(corpus_necessarium_animae_ad_intelligere, 'maxime autem videtur corpus esse necessarium animae intellectivae ad eius propriam operationem, quae est intelligere', 'especially does the body seem necessary to the intellectual soul, for the latter\'s proper operation which is to understand').
st_cite(caecus_natus_posset_habere_scientiam_de_coloribus, 'si in natura animae est ut intelligat per species ab intelligentia agente effluxas ... et sic caecus natus posset habere scientiam de coloribus', 'if it is natural for the soul to understand through species derived from the "active intelligence" ... and thus a man born blind could have knowledge of colors').
st_cite(quod_est_manifeste_falsum, 'quod est manifeste falsum', 'which is clearly untrue').
st_cite(res_materiales_non_actu_intelligibiles, 'res materiales, secundum esse quod habent extra animam, possunt esse sensibiles actu; non autem actu intelligibiles', 'material things, as to the being which they have outside the soul, may be actually sensible, but not actually intelligible').

%   ================================================================
%   a.5  Utrum anima intellectiva cognoscat res materiales in rationibus
%   aeternis.

%   As in a principle of knowledge, not as in an object known.
conclusio(st(i, 84, 5), prop(a, anima_humana, knowing_all_things_in_the_eternal_types)).
conclusio(st(i, 84, 5), prop(e, anima_humana, seeing_in_this_life_all_things_in_the_eternal_types_as_in_an_object_known)).

ratio(st(i, 84, 5), obj(1),
      [ id_in_quo_aliquid_cognoscitur_magis_et_per_prius_cognoscitur - prop(a, knowing_all_things_in_the_eternal_types, knowing_the_eternal_types_first),
        anima_in_statu_praesentis_vitae_non_cognoscit_rationes_aeternas - prop(e, anima_humana, knowing_the_eternal_types_first) ],
      prop(e, anima_humana, knowing_all_things_in_the_eternal_types)).
ratio(st(i, 84, 5), obj(2),
      [ invisibilia_dei_per_ea_quae_facta_sunt_conspiciuntur - prop(a, anima_humana, knowing_the_eternal_types_through_creatures),
        rationes_aeternae_per_creaturas_cognoscuntur_et_non_e_converso - prop(e, knowing_the_eternal_types_through_creatures, knowing_all_things_in_the_eternal_types) ],
      prop(e, anima_humana, knowing_all_things_in_the_eternal_types)).
ratio(st(i, 84, 5), obj(3),
      [ rationes_aeternae_nihil_aliud_quam_ideae - prop(a, knowing_all_things_in_the_eternal_types, deriving_all_its_knowledge_from_the_ideas_as_plato_held),
        opinio_platonis_non_est_redeunda - prop(e, anima_humana, deriving_all_its_knowledge_from_the_ideas_as_plato_held) ],
      prop(e, anima_humana, knowing_all_things_in_the_eternal_types)).
ratio(st(i, 84, 5), sed_contra,
      [ ambo_videmus_in_incommutabili_veritate - prop(a, anima_humana, seeing_the_truth_in_the_unchangeable_truth_above_our_minds),
        veritas_incommutabilis_in_aeternis_rationibus_continetur - prop(a, seeing_the_truth_in_the_unchangeable_truth_above_our_minds, knowing_all_things_in_the_eternal_types) ],
      prop(a, anima_humana, knowing_all_things_in_the_eternal_types)).
%   The intellectual light in us is a participated likeness of the
%   uncreated light, in which the eternal types are contained.
ratio(st(i, 84, 5), respondeo(1),
      [ lumen_intellectuale_participata_similitudo_luminis_increati - prop(a, anima_humana, having_an_intellectual_light_that_is_a_participated_likeness_of_the_uncreated_light),
        per_participationem_rationum_aeternarum_omnia_cognoscimus - prop(a, having_an_intellectual_light_that_is_a_participated_likeness_of_the_uncreated_light, knowing_all_things_in_the_eternal_types) ],
      prop(a, anima_humana, knowing_all_things_in_the_eternal_types)).
%   As in an object known, as one sees in a mirror, only the blessed who
%   see God know all things in the eternal types.
ratio(st(i, 84, 5), respondeo(2),
      [ sic_cognoscunt_omnia_beati_qui_deum_vident - prop(a, seeing_in_this_life_all_things_in_the_eternal_types_as_in_an_object_known, seeing_god_in_his_essence_in_this_life),
        anima_in_hac_vita_deum_per_essentiam_non_videt - prop(e, anima_humana, seeing_god_in_his_essence_in_this_life) ],
      prop(e, anima_humana, seeing_in_this_life_all_things_in_the_eternal_types_as_in_an_object_known)).

%   The objections are answered by what has been said (ad all).
solutio(st(i, 84, 5), 1, distinguo(id_in_quo_aliquid_cognoscitur_magis_et_per_prius_cognoscitur, sensus(sicut_in_obiecto_cognito), sensus(sicut_in_cognitionis_principio))).
solutio(st(i, 84, 5), 2, distinguo(rationes_aeternae_per_creaturas_cognoscuntur_et_non_e_converso, sensus(sicut_in_obiecto_cognito), sensus(sicut_in_cognitionis_principio))).
solutio(st(i, 84, 5), 3, distinguo(rationes_aeternae_nihil_aliud_quam_ideae, sensus(si_sola_participatio_rationum_aeternarum_sufficeret), sensus(si_praeter_lumen_intellectuale_exigantur_species_a_rebus_acceptae))).

st_cite(id_in_quo_aliquid_cognoscitur_magis_et_per_prius_cognoscitur, 'id enim in quo aliquid cognoscitur, ipsum magis et per prius cognoscitur', 'for that in which anything is known must itself be known more and previously').
st_cite(anima_in_statu_praesentis_vitae_non_cognoscit_rationes_aeternas, 'sed anima intellectiva hominis, in statu praesentis vitae, non cognoscit rationes aeternas, quia non cognoscit ipsum Deum, in quo rationes aeternae existunt', 'but the intellectual soul of man, in the present state of life, does not know the eternal types: for it does not know God in Whom the eternal types exist').
st_cite(invisibilia_dei_per_ea_quae_facta_sunt_conspiciuntur, 'Rom. I, dicitur quod invisibilia Dei per ea quae facta sunt, conspiciuntur. Sed inter invisibilia Dei numerantur rationes aeternae', 'it is written (Rm. 1:20) that "the invisible things of God are clearly seen... by the things that are made." But among the invisible things of God are the eternal types').
st_cite(rationes_aeternae_per_creaturas_cognoscuntur_et_non_e_converso, 'ergo rationes aeternae per creaturas materiales cognoscuntur, et non e converso', 'therefore the eternal types are known through creatures and not the converse').
st_cite(rationes_aeternae_nihil_aliud_quam_ideae, 'rationes aeternae nihil aliud sunt quam ideae ... si ergo dicatur quod anima intellectiva cognoscit omnia in rationibus aeternis, redibit opinio Platonis, qui posuit omnem scientiam ab ideis derivari', 'the eternal types are nothing else but ideas ... if therefore we say that the intellectual soul knows all things in the eternal types, we come back to the opinion of Plato who said that all knowledge is derived from them').
st_cite(opinio_platonis_non_est_redeunda, '(implicitum:) anima non derivat omnem suam scientiam ab ideis, sicut Plato posuit', '(implicit:) the soul does not derive all its knowledge from the ideas, as Plato held').
st_cite(ambo_videmus_in_incommutabili_veritate, 'si ambo videmus verum esse quod dicis, et ambo videmus verum esse quod dico, ubi quaeso id videmus? Nec ego utique in te, nec tu in me sed ambo in ipsa, quae supra mentes nostras est, incommutabili veritate', '"If we both see that what you say is true, and if we both see that what I say is true, where do we see this, I pray? Neither do I see it in you, nor do you see it in me: but we both see it in the unchangeable truth which is above our minds"').
st_cite(veritas_incommutabilis_in_aeternis_rationibus_continetur, 'veritas autem incommutabilis in aeternis rationibus continetur', 'now the unchangeable truth is contained in the eternal types').
st_cite(lumen_intellectuale_participata_similitudo_luminis_increati, 'ipsum enim lumen intellectuale quod est in nobis, nihil est aliud quam quaedam participata similitudo luminis increati, in quo continentur rationes aeternae', 'for the intellectual light itself which is in us, is nothing else than a participated likeness of the uncreated light, in which are contained the eternal types').
st_cite(per_participationem_rationum_aeternarum_omnia_cognoscimus, 'alio modo dicitur aliquid cognosci in aliquo sicut in cognitionis principio ... et sic necesse est dicere quod anima humana omnia cognoscat in rationibus aeternis, per quarum participationem omnia cognoscimus', 'secondly, one thing is said to be known in another as in a principle of knowledge ... and thus we must needs say that the human soul knows all things in the eternal types, since by participation of these types we know all things').
st_cite(sic_cognoscunt_omnia_beati_qui_deum_vident, 'uno modo, sicut in obiecto cognito; sicut aliquis videt in speculo ea quorum imagines in speculo resultant ... sic in rationibus aeternis cognoscunt omnia beati, qui Deum vident et omnia in ipso', 'first, as in an object itself known; as one may see in a mirror the images of things reflected therein ... the blessed who see God, and all things in Him, thus know all things in the eternal types').
st_cite(anima_in_hac_vita_deum_per_essentiam_non_videt, '(implicitum:) anima in statu praesentis vitae Deum per essentiam non videt', '(implicit:) the soul in the present state of life does not see God in His essence').

%   ================================================================
%   a.6  Utrum intellectiva cognitio accipiatur a rebus sensibilibus.

conclusio(st(i, 84, 6), prop(a, cognitio_intellectualis, derived_from_sensible_things)).
conclusio(st(i, 84, 6), prop(e, cognitio_sensitiva, the_total_and_perfect_cause_of_intellectual_knowledge)).

ratio(st(i, 84, 6), obj(1),
      [ non_est_expectanda_sinceritas_veritatis_a_corporis_sensibus - prop(e, derived_from_sensible_things, apprehending_the_truth),
        cognitio_intellectualis_est_apprehensiva_veritatis - prop(a, cognitio_intellectualis, apprehending_the_truth) ],
      prop(e, cognitio_intellectualis, derived_from_sensible_things)).
ratio(st(i, 84, 6), obj(2),
      [ imaginem_corporis_spiritus_in_seipso_facit - prop(a, cognitio_intellectualis, made_by_the_spirit_in_itself),
        non_facit_aliquid_corpus_in_spiritum - prop(e, made_by_the_spirit_in_itself, derived_from_sensible_things) ],
      prop(e, cognitio_intellectualis, derived_from_sensible_things)).
ratio(st(i, 84, 6), obj(3),
      [ effectus_non_se_extendit_ultra_virtutem_suae_causae - prop(e, derived_from_sensible_things, extending_beyond_sensible_things),
        intellectualis_cognitio_se_extendit_ultra_sensibilia - prop(a, cognitio_intellectualis, extending_beyond_sensible_things) ],
      prop(e, cognitio_intellectualis, derived_from_sensible_things)).
ratio(st(i, 84, 6), sed_contra,
      [ principium_nostrae_cognitionis_est_a_sensu - prop(a, cognitio_intellectualis, derived_from_sensible_things) ],
      prop(a, cognitio_intellectualis, derived_from_sensible_things)).
%   With Aristotle: the active intellect makes the phantasms received
%   from the senses actually intelligible by abstraction; so on the part
%   of the phantasms intellectual knowledge is caused by the senses.
ratio(st(i, 84, 6), respondeo(1),
      [ intellectus_agens_facit_phantasmata_intelligibilia_in_actu - prop(a, cognitio_intellectualis, caused_by_phantasms_from_the_senses_made_actually_intelligible_by_the_active_intellect),
        ex_parte_phantasmatum_intellectualis_operatio_a_sensu_causatur - prop(a, caused_by_phantasms_from_the_senses_made_actually_intelligible_by_the_active_intellect, derived_from_sensible_things) ],
      prop(a, cognitio_intellectualis, derived_from_sensible_things)).
%   But since the phantasms cannot of themselves move the possible
%   intellect, sensible knowledge is not the total and perfect cause of
%   intellectual knowledge, but rather in a way its material cause.
ratio(st(i, 84, 6), respondeo(2),
      [ phantasmata_non_sufficiunt_immutare_intellectum_possibilem - prop(a, cognitio_sensitiva, causing_through_phantasms_that_cannot_of_themselves_move_the_possible_intellect),
        sensibilis_cognitio_magis_est_materia_causae - prop(e, causing_through_phantasms_that_cannot_of_themselves_move_the_possible_intellect, the_total_and_perfect_cause_of_intellectual_knowledge) ],
      prop(e, cognitio_sensitiva, the_total_and_perfect_cause_of_intellectual_knowledge)).

%   Ad 1: truth is not to be expected wholly from the senses; the light
%   of the active intellect is required.
solutio(st(i, 84, 6), 1, distinguo(non_est_expectanda_sinceritas_veritatis_a_corporis_sensibus, sensus(de_eo_quod_totaliter_a_sensibus_accipitur), sensus(de_eo_quod_a_sensibus_accipitur_requisito_lumine_intellectus_agentis))).
%   Ad 2: Augustine speaks there not of intellectual but of imaginary
%   knowledge.
solutio(st(i, 84, 6), 2, distinguo(imaginem_corporis_spiritus_in_seipso_facit, sensus(de_cognitione_imaginaria), sensus(de_cognitione_intellectuali))).
%   Ad 3: sensitive knowledge is not the entire cause of intellectual
%   knowledge, so it is not strange that this should extend further.
solutio(st(i, 84, 6), 3, distinguo(effectus_non_se_extendit_ultra_virtutem_suae_causae, sensus(de_eo_quod_a_tota_causa_derivatur), sensus(de_eo_quod_a_causa_non_tota_derivatur))).

st_cite(non_est_expectanda_sinceritas_veritatis_a_corporis_sensibus, 'dicit enim Augustinus, in libro octoginta trium quaest., quod non est expectanda sinceritas veritatis a corporis sensibus ... et sic concludit quod non est expectanda veritas a sensibus', 'for Augustine says (Questions. 83, qu. 9) that "we cannot expect to learn the fulness of truth from the senses of the body" ... and so he concludes that we cannot expect to learn the truth from the senses').
st_cite(cognitio_intellectualis_est_apprehensiva_veritatis, 'sed cognitio intellectualis est apprehensiva veritatis', 'but intellectual knowledge apprehends the truth').
st_cite(imaginem_corporis_spiritus_in_seipso_facit, 'unde concludit quod imaginem corporis non corpus in spiritu, sed ipse spiritus in seipso facit', 'whence he concludes that "the body does not cause its image in the spirit, but the spirit causes it in itself"').
st_cite(non_facit_aliquid_corpus_in_spiritum, 'non est putandum facere aliquid corpus in spiritum, tanquam spiritus corpori facienti materiae vice subdatur, omni enim modo praestantior est qui facit, ea re de qua aliquid facit', '"we must not thing that the body can make any impression on the spirit, as though the spirit were to supply the place of matter in regard to the body\'s action; for that which acts is in every way more excellent than that which it acts on"').
st_cite(effectus_non_se_extendit_ultra_virtutem_suae_causae, 'effectus non se extendit ultra virtutem suae causae', 'an effect does not surpass the power of its cause').
st_cite(intellectualis_cognitio_se_extendit_ultra_sensibilia, 'sed intellectualis cognitio se extendit ultra sensibilia, intelligimus enim quaedam quae sensu percipi non possunt', 'but intellectual knowledge extends beyond sensible things: for we understand some things which cannot be perceived by the senses').
st_cite(principium_nostrae_cognitionis_est_a_sensu, 'philosophus probat, I Metaphys., et in fine Poster., quod principium nostrae cognitionis est a sensu', 'the Philosopher says (Metaph. i, 1; Poster. ii, 15) that the principle of knowledge is in the senses').
st_cite(intellectus_agens_facit_phantasmata_intelligibilia_in_actu, 'illud superius et nobilius agens quod vocat intellectum agentem ... facit phantasmata a sensibus accepta intelligibilia in actu, per modum abstractionis cuiusdam', 'the higher and more noble agent which he calls the active intellect ... causes the phantasms received from the senses to be actually intelligible, by a process of abstraction').
st_cite(ex_parte_phantasmatum_intellectualis_operatio_a_sensu_causatur, 'secundum hoc ergo, ex parte phantasmatum intellectualis operatio a sensu causatur', 'according to this opinion, then, on the part of the phantasms, intellectual knowledge is caused by the senses').
st_cite(phantasmata_non_sufficiunt_immutare_intellectum_possibilem, 'sed quia phantasmata non sufficiunt immutare intellectum possibilem, sed oportet quod fiant intelligibilia actu per intellectum agentem', 'but since the phantasms cannot of themselves affect the passive intellect, and require to be made actually intelligible by the active intellect').
st_cite(sensibilis_cognitio_magis_est_materia_causae, 'non potest dici quod sensibilis cognitio sit totalis et perfecta causa intellectualis cognitionis, sed magis quodammodo est materia causae', 'it cannot be said that sensible knowledge is the total and perfect cause of intellectual knowledge, but rather that it is in a way the material cause').

%   ================================================================
%   a.7  Utrum intellectus possit actu intelligere per species
%   intelligibiles quas penes se habet, non convertendo se ad
%   phantasmata.

%   In the present state of life, in which the soul is united to a
%   passible body.
conclusio(st(i, 84, 7), prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).

ratio(st(i, 84, 7), obj(1),
      [ intellectus_fit_in_actu_per_speciem_intelligibilem - prop(a, intellectus_noster, made_actual_by_the_intelligible_species_it_possesses),
        intellectum_esse_in_actu_est_ipsum_intelligere - prop(a, made_actual_by_the_intelligible_species_it_possesses, understanding_actually_without_turning_to_the_phantasms) ],
      prop(a, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
ratio(st(i, 84, 7), obj(2),
      [ multo_magis_intellectus_potest_intelligere_actu - if(prop(a, imaginatio, imagining_actually_in_the_absence_of_the_sensible), prop(a, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)),
        imaginatio_potest_imaginari_actu_absentibus_sensibilibus - prop(a, imaginatio, imagining_actually_in_the_absence_of_the_sensible) ],
      prop(a, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
ratio(st(i, 84, 7), obj(3),
      [ incorporalium_non_sunt_phantasmata - if(prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms), prop(e, intellectus_noster, understanding_incorporeal_things)),
        intelligimus_veritatem_et_deum_et_angelos - prop(a, intellectus_noster, understanding_incorporeal_things) ],
      prop(a, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
ratio(st(i, 84, 7), sed_contra,
      [ nihil_sine_phantasmate_intelligit_anima - prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms) ],
      prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
%   First sign: a power using no bodily organ would not be hindered by
%   the lesion of an organ, unless its act required the act of a power
%   using one; yet frenzy and lethargy hinder us from understanding
%   even what we already know.
ratio(st(i, 84, 7), respondeo(1),
      [ impeditur_homo_ab_intelligendo_per_laesionem_organi - prop(a, intellectus_noster, hindered_in_its_act_by_the_lesion_of_a_bodily_organ),
        nullo_modo_impediretur_nisi_requireretur_actus_potentiae_utentis_organo - prop(e, hindered_in_its_act_by_the_lesion_of_a_bodily_organ, understanding_actually_without_turning_to_the_phantasms) ],
      prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
%   Second sign: whoever tries to understand forms phantasms by way of
%   examples.
ratio(st(i, 84, 7), respondeo(2),
      [ format_aliqua_phantasmata_per_modum_exemplorum - prop(a, intellectus_noster, forming_phantasms_as_examples_when_it_tries_to_understand),
        qui_format_exempla_inspicit_in_eis_quod_intelligere_studet - prop(e, forming_phantasms_as_examples_when_it_tries_to_understand, understanding_actually_without_turning_to_the_phantasms) ],
      prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
%   The reason: the proper object of the human intellect is a nature
%   existing in corporeal matter, known completely and truly only as
%   existing in the individual, which we apprehend by sense and
%   imagination.
ratio(st(i, 84, 7), respondeo(3),
      [ proprium_obiectum_intellectus_humani_quidditas_in_materia - prop(a, intellectus_noster, having_as_proper_object_a_nature_existing_in_corporeal_matter),
        natura_cognosci_non_potest_nisi_ut_in_particulari_existens - prop(e, having_as_proper_object_a_nature_existing_in_corporeal_matter, understanding_actually_without_turning_to_the_phantasms) ],
      prop(e, intellectus_noster, understanding_actually_without_turning_to_the_phantasms)).
%   Ad 2: the phantasm itself is a likeness of the individual thing, so
%   the imagination needs no further likeness of it, but the intellect
%   does.
ratio(st(i, 84, 7), ad(2),
      [ non_indiget_imaginatio_alia_similitudine_sicut_indiget_intellectus - prop(a, intellectus_noster, needing_a_likeness_of_the_individual_besides_its_own_species) ],
      prop(a, intellectus_noster, needing_a_likeness_of_the_individual_besides_its_own_species)).
%   Ad 3: incorporeal things are known by comparison with sensible
%   bodies, of which there are phantasms.
ratio(st(i, 84, 7), ad(3),
      [ incorporea_cognoscuntur_per_comparationem_ad_corpora - prop(a, intellectus_noster, knowing_incorporeal_things_by_comparison_with_sensible_bodies),
        necesse_habemus_converti_ad_phantasmata_corporum - prop(a, knowing_incorporeal_things_by_comparison_with_sensible_bodies, turning_to_the_phantasms_of_bodies_when_it_understands_incorporeal_things) ],
      prop(a, intellectus_noster, turning_to_the_phantasms_of_bodies_when_it_understands_incorporeal_things)).

%   Ad 1: the species preserved in the possible intellect are there
%   habitually; to understand actually we must use them as befits the
%   natures existing in individuals.
solutio(st(i, 84, 7), 1, distinguo(intellectus_fit_in_actu_per_speciem_intelligibilem, sensus(habitualiter), sensus(quasi_sufficiat_ipsa_conservatio_specierum_ad_intelligendum_in_actu))).
%   Ad 2.
solutio(st(i, 84, 7), 2, nego(multo_magis_intellectus_potest_intelligere_actu)).
%   Ad 3.
solutio(st(i, 84, 7), 3, nego(incorporalium_non_sunt_phantasmata)).

st_cite(intellectus_fit_in_actu_per_speciem_intelligibilem, 'intellectus enim fit in actu per speciem intelligibilem qua informatur', 'for the intellect is made actual by the intelligible species by which it is informed').
st_cite(intellectum_esse_in_actu_est_ipsum_intelligere, 'sed intellectum esse in actu, est ipsum intelligere. Ergo species intelligibiles sufficiunt ad hoc quod intellectus actu intelligat', 'but if the intellect is in act, it understands. Therefore the intelligible species suffices for the intellect to understand actually').
st_cite(multo_magis_intellectus_potest_intelligere_actu, 'magis dependet imaginatio a sensu, quam intellectus ab imaginatione ... ergo multo magis intellectus potest intelligere actu, non convertendo se ad phantasmata', 'the imagination is more dependent on the senses than the intellect on the imagination ... therefore much more can the intellect understand without turning to the phantasms').
st_cite(imaginatio_potest_imaginari_actu_absentibus_sensibilibus, 'sed imaginatio potest imaginari actu, absentibus sensibilibus', 'but the imagination can actually imagine in the absence of the sensible').
st_cite(incorporalium_non_sunt_phantasmata, 'incorporalium non sunt aliqua phantasmata ... si ergo intellectus noster non posset aliquid intelligere in actu nisi converteretur ad phantasmata, sequeretur quod non posset intelligere incorporeum aliquid', 'there are no phantasms of incorporeal things ... if, therefore, our intellect cannot understand anything actually without turning to the phantasms, it follows that it cannot understand anything incorporeal').
st_cite(intelligimus_veritatem_et_deum_et_angelos, 'quod patet esse falsum, intelligimus enim veritatem ipsam, et Deum et Angelos', 'which is clearly false: for we understand truth, and God, and the angels').
st_cite(nihil_sine_phantasmate_intelligit_anima, 'philosophus dicit, in III de anima, quod nihil sine phantasmate intelligit anima', 'the Philosopher says (De Anima iii, 7) that "the soul understands nothing without a phantasm"').
st_cite(impeditur_homo_ab_intelligendo_per_laesionem_organi, 'impedito actu virtutis imaginativae per laesionem organi, ut in phreneticis; et similiter impedito actu memorativae virtutis, ut in lethargicis; impeditur homo ab intelligendo in actu etiam ea quorum scientiam praeaccepit', 'when the act of the imagination is hindered by a lesion of the corporeal organ, for instance in a case of frenzy; or when the act of the memory is hindered, as in the case of lethargy, we see that a man is hindered from actually understanding things of which he had a previous knowledge').
st_cite(nullo_modo_impediretur_nisi_requireretur_actus_potentiae_utentis_organo, 'cum intellectus sit vis quaedam non utens corporali organo, nullo modo impediretur in suo actu per laesionem alicuius corporalis organi, si non requireretur ad eius actum actus alicuius potentiae utentis organo corporali', 'the intellect, being a power that does not make use of a corporeal organ, would in no way be hindered in its act through the lesion of a corporeal organ, if for its act there were not required the act of some power that does make use of a corporeal organ').
st_cite(format_aliqua_phantasmata_per_modum_exemplorum, 'hoc quilibet in seipso experiri potest, quod quando aliquis conatur aliquid intelligere, format aliqua phantasmata sibi per modum exemplorum', 'anyone can experience this of himself, that when he tries to understand something, he forms certain phantasms to serve him by way of examples').
st_cite(qui_format_exempla_inspicit_in_eis_quod_intelligere_studet, 'in quibus quasi inspiciat quod intelligere studet', 'in which as it were he examines what he is desirous of understanding').
st_cite(proprium_obiectum_intellectus_humani_quidditas_in_materia, 'intellectus autem humani, qui est coniunctus corpori, proprium obiectum est quidditas sive natura in materia corporali existens', 'whereas the proper object of the human intellect, which is united to a body, is a quiddity or nature existing in corporeal matter').
st_cite(natura_cognosci_non_potest_nisi_ut_in_particulari_existens, 'natura lapidis, vel cuiuscumque materialis rei, cognosci non potest complete et vere, nisi secundum quod cognoscitur ut in particulari existens. Particulare autem apprehendimus per sensum et imaginationem. Et ideo necesse est ... quod convertat se ad phantasmata', 'the nature of a stone or any material thing cannot be known completely and truly, except in as much as it is known as existing in the individual. Now we apprehend the individual through the senses and the imagination. And, therefore ... it must of necessity turn to the phantasms').
st_cite(non_indiget_imaginatio_alia_similitudine_sicut_indiget_intellectus, 'etiam ipsum phantasma est similitudo rei particularis, unde non indiget imaginatio aliqua alia similitudine particularis, sicut indiget intellectus', 'even the phantasm is the likeness of an individual thing; wherefore the imagination does not need any further likeness of the individual, whereas the intellect does').
st_cite(incorporea_cognoscuntur_per_comparationem_ad_corpora, 'incorporea, quorum non sunt phantasmata, cognoscuntur a nobis per comparationem ad corpora sensibilia, quorum sunt phantasmata', 'incorporeal things, of which there are no phantasms, are known to us by comparison with sensible bodies of which there are phantasms').
st_cite(necesse_habemus_converti_ad_phantasmata_corporum, 'et ideo cum de huiusmodi aliquid intelligimus, necesse habemus converti ad phantasmata corporum, licet ipsorum non sint phantasmata', 'and, therefore, when we understand something about these things, we need to turn to phantasms of bodies, although there are no phantasms of the things themselves').

%   ================================================================
%   a.8  Utrum iudicium intellectus impediatur per ligamentum sensus.

conclusio(st(i, 84, 8), prop(a, iudicium_intellectus, hindered_by_the_suspension_of_the_senses)).

ratio(st(i, 84, 8), obj(1),
      [ iudicium_intellectus_est_supra_sensum - prop(a, iudicium_intellectus, higher_than_the_senses),
        superius_non_dependet_ab_inferiori - prop(e, higher_than_the_senses, hindered_by_the_suspension_of_the_senses) ],
      prop(e, iudicium_intellectus, hindered_by_the_suspension_of_the_senses)).
ratio(st(i, 84, 8), obj(2),
      [ aliquis_dormiens_syllogizat - prop(a, iudicium_intellectus, exercised_in_syllogizing_while_the_senses_are_suspended_in_sleep),
        quod_in_somno_syllogizando_exercetur_non_impeditur - prop(e, exercised_in_syllogizing_while_the_senses_are_suspended_in_sleep, hindered_by_the_suspension_of_the_senses) ],
      prop(e, iudicium_intellectus, hindered_by_the_suspension_of_the_senses)).
ratio(st(i, 84, 8), sed_contra,
      [ hoc_non_esset_si_homo_liberum_usum_rationis_haberet - if(prop(e, iudicium_intellectus, hindered_by_the_suspension_of_the_senses), prop(a, acta_dormientis_contra_mores, imputed_as_sin)),
        in_dormiendo_contra_licitos_mores_non_imputantur - prop(e, acta_dormientis_contra_mores, imputed_as_sin) ],
      prop(a, iudicium_intellectus, hindered_by_the_suspension_of_the_senses)).
%   A perfect judgment requires knowledge of all that pertains to the
%   thing, above all of the term and end of the judgment; and in this
%   life whatever we understand we know by comparison with natural
%   sensible things.
ratio(st(i, 84, 8), respondeo,
      [ omnia_quae_intelligimus_cognoscuntur_per_comparationem_ad_sensibilia - prop(a, iudicium_intellectus, judging_by_comparison_with_sensible_things_known_through_the_senses),
        iudicium_perfectum_non_datur_nisi_omnia_quae_ad_rem_pertinent_cognoscantur - prop(a, judging_by_comparison_with_sensible_things_known_through_the_senses, hindered_by_the_suspension_of_the_senses) ],
      prop(a, iudicium_intellectus, hindered_by_the_suspension_of_the_senses)).
%   Ad 2: as sense and imagination are freed in sleep, so is the
%   judgment of the intellect, though not entirely; whence those who
%   syllogize in sleep always find, on waking, some flaw.
ratio(st(i, 84, 8), ad(2),
      [ liberatur_iudicium_intellectus_per_modum_quo_sensus_solvitur - prop(a, iudicium_intellectus, exercised_in_syllogizing_while_the_senses_are_suspended_in_sleep),
        non_tamen_ex_toto - prop(a, iudicium_intellectus, hindered_by_the_suspension_of_the_senses) ],
      prop(i, exercised_in_syllogizing_while_the_senses_are_suspended_in_sleep, hindered_by_the_suspension_of_the_senses)).

%   Ad 1: though the intellect is higher than the senses, it receives
%   from them in some way, and its first and principal objects are
%   founded in sensible things.
solutio(st(i, 84, 8), 1, distinguo(superius_non_dependet_ab_inferiori, sensus(de_superiori_quod_nihil_accipit_ab_inferiori), sensus(de_superiori_quod_aliquo_modo_accipit_ab_inferiori))).
%   Ad 2: St Thomas grants that to syllogize is an act of the intellect,
%   and denies that the judgment so exercised in sleep is unhindered.
solutio(st(i, 84, 8), 2, nego(quod_in_somno_syllogizando_exercetur_non_impeditur)).

st_cite(iudicium_intellectus_est_supra_sensum, 'sed iudicium intellectus est supra sensum', 'but the judgment of the intellect is higher than the senses').
st_cite(superius_non_dependet_ab_inferiori, 'superius enim non dependet ab inferiori', 'for the superior does not depend on the inferior').
st_cite(aliquis_dormiens_syllogizat, 'in somno autem ligatur sensus, ut dicitur in libro de Somn. et Vig.; contingit tamen quandoque quod aliquis dormiens syllogizat', 'but during sleep the senses are suspended, as is said in De Somn. et Vigil. i and yet it sometimes happens to us to syllogize while asleep').
st_cite(quod_in_somno_syllogizando_exercetur_non_impeditur, 'syllogizare est actus intellectus ... (implicitum:) quod in somno syllogizando exercetur, non impeditur per ligamentum sensus', 'to syllogize is an act of the intellect ... (implicit:) what is exercised in syllogizing during sleep is not hindered by the suspension of the senses').
st_cite(hoc_non_esset_si_homo_liberum_usum_rationis_haberet, 'hoc autem non esset si homo in dormiendo liberum usum rationis et intellectus haberet', 'but this would not be the case if man, while asleep, had free use of his reason and intellect').
st_cite(in_dormiendo_contra_licitos_mores_non_imputantur, 'in dormiendo ea quae contra licitos mores contingunt, non imputantur ad peccatum; ut Augustinus in XII super Gen. ad Litt. dicit', 'what a man does while asleep, against the moral law, is not imputed to him as a sin; as Augustine says (Gen. ad lit. xii, 15)').
st_cite(omnia_quae_intelligimus_cognoscuntur_per_comparationem_ad_sensibilia, 'omnia autem quae in praesenti statu intelligimus, cognoscuntur a nobis per comparationem ad res sensibiles naturales', 'but in the present state of life whatever we understand, we know by comparison to natural sensible things').
st_cite(iudicium_perfectum_non_datur_nisi_omnia_quae_ad_rem_pertinent_cognoscantur, 'iudicium autem perfectum de re aliqua dari non potest, nisi ea omnia quae ad rem pertinent cognoscantur, et praecipue si ignoretur id quod est terminus et finis iudicii', 'now a perfect judgment concerning anything cannot be formed, unless all that pertains to that thing\'s nature be known; especially if that be ignored which is the term and end of judgment').
st_cite(liberatur_iudicium_intellectus_per_modum_quo_sensus_solvitur, 'sic igitur per modum quo sensus solvitur et imaginatio in dormiendo, liberatur et iudicium intellectus', 'therefore, while man is asleep, according as sense and imagination are free, so is the judgment of his intellect unfettered').
st_cite(non_tamen_ex_toto, 'non tamen ex toto. Unde illi qui dormiendo syllogizant, cum excitantur, semper recognoscunt se in aliquo defecisse', 'though not entirely. Consequently, if a man syllogizes while asleep, when he wakes up he invariably recognizes a flaw in some respect').
