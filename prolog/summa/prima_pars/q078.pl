/*  summa/prima_pars/q078.pl -- I q.78, the specific powers of the soul.

    De potentiis animae in speciali: the genera of powers (a.1), the
    powers of the vegetative part (a.2), the exterior senses (a.3) and
    the interior senses (a.4).  Texts are in summa/data/prima_pars/
    q078.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum sint quinque genera potentiarum animae distinguenda.

conclusio(st(i, 78, 1), prop(a, appetitivum, a_genus_of_powers_of_the_soul)).
conclusio(st(i, 78, 1), prop(a, motivum_secundum_locum, a_genus_of_powers_of_the_soul)).
conclusio(st(i, 78, 1), prop(o, a_genus_of_powers_of_the_soul, one_of_the_three_souls)).
conclusio(st(i, 78, 1), prop(o, a_genus_of_powers_of_the_soul, a_mode_of_living)).

ratio(st(i, 78, 1), obj(1),
      [ potentiae_partes_tantum_tres - prop(a, a_genus_of_powers_of_the_soul, one_of_the_three_souls),
        appetitivum_non_una_ex_tribus_animabus - prop(e, appetitivum, one_of_the_three_souls) ],
      prop(e, appetitivum, a_genus_of_powers_of_the_soul)).
ratio(st(i, 78, 1), obj(2),
      [ quatuor_modis_dicitur_vivere - prop(a, a_genus_of_powers_of_the_soul, a_mode_of_living),
        appetitivo_excluso - prop(e, appetitivum, a_mode_of_living) ],
      prop(e, appetitivum, a_genus_of_powers_of_the_soul)).
ratio(st(i, 78, 1), obj(3),
      [ ad_commune_non_speciale_genus - prop(e, common_to_all_the_powers_of_the_soul, a_genus_of_powers_of_the_soul),
        appetere_convenit_cuilibet_potentiae - prop(a, appetitivum, common_to_all_the_powers_of_the_soul) ],
      prop(e, appetitivum, a_genus_of_powers_of_the_soul)).
ratio(st(i, 78, 1), obj(4),
      [ principium_movens_sensus_intellectus_appetitus - prop(a, motivum_secundum_locum, contained_in_sense_intellect_or_appetite),
        non_speciale_genus_praeter_praedicta - prop(e, contained_in_sense_intellect_or_appetite, a_genus_of_powers_of_the_soul) ],
      prop(e, motivum_secundum_locum, a_genus_of_powers_of_the_soul)).
ratio(st(i, 78, 1), sed_contra,
      [ potentias_dicimus_vegetativum_appetitivum - prop(a, appetitivum, a_genus_of_powers_of_the_soul) ],
      prop(a, appetitivum, a_genus_of_powers_of_the_soul)).
%   The genera of powers are distinguished by their objects; the
%   extrinsic object is related to the soul either as united to it by
%   its likeness (sensitive, intellectual), or as that to which the soul
%   tends: as an end (appetitive), or as the term of movement
%   (locomotive).
ratio(st(i, 78, 1), respondeo(1),
      [ duo_genera_secundum_inclinationem - prop(a, regarding_something_extrinsic_as_its_end, a_genus_of_powers_of_the_soul),
        appetitivum_ad_rem_extrinsecam_ut_finem - prop(a, appetitivum, regarding_something_extrinsic_as_its_end) ],
      prop(a, appetitivum, a_genus_of_powers_of_the_soul)).
ratio(st(i, 78, 1), respondeo(2),
      [ genera_potentiarum_secundum_obiecta - prop(a, regarding_something_extrinsic_as_the_term_of_its_movement, a_genus_of_powers_of_the_soul),
        motivum_ad_rem_exteriorem_ut_terminum - prop(a, motivum_secundum_locum, regarding_something_extrinsic_as_the_term_of_its_movement) ],
      prop(a, motivum_secundum_locum, a_genus_of_powers_of_the_soul)).
%   Of the five genera, three are called souls, distinguished by how the
%   soul's operation transcends corporeal nature; the appetitive is not
%   one of them.
ratio(st(i, 78, 1), respondeo(3),
      [ tres_dicuntur_animae - prop(e, appetitivum, one_of_the_three_souls),
        appetitivum_genus_potentiarum - prop(a, appetitivum, a_genus_of_powers_of_the_soul) ],
      prop(o, a_genus_of_powers_of_the_soul, one_of_the_three_souls)).
%   Four are called modes of living, distinguished by the degrees of
%   living things; the appetitive constitutes no degree, for wherever
%   there is sense there is appetite.
ratio(st(i, 78, 1), respondeo(4),
      [ appetitivum_non_constituit_gradum - prop(e, appetitivum, a_mode_of_living),
        appetitivum_unum_genus - prop(a, appetitivum, a_genus_of_powers_of_the_soul) ],
      prop(o, a_genus_of_powers_of_the_soul, a_mode_of_living)).

%   Ad 1 and 2: "et per hoc solvuntur duo prima obiecta".
solutio(st(i, 78, 1), 1, nego(potentiae_partes_tantum_tres)).
solutio(st(i, 78, 1), 2, nego(quatuor_modis_dicitur_vivere)).
%   Ad 3: natural appetite, by which each power desires what suits it, is
%   common to all; the animal appetite follows the form apprehended and
%   needs a special power.
solutio(st(i, 78, 1), 3, distinguo(appetere_convenit_cuilibet_potentiae, sensus(de_appetitu_naturali), sensus(de_appetitu_animali_qui_consequitur_formam_apprehensam))).
%   Ad 4: sense and appetite command the movement, but do not suffice to
%   move as such; the motive power is also in the parts of the body.
solutio(st(i, 78, 1), 4, distinguo(principium_movens_sensus_intellectus_appetitus, sensus(ut_imperans_motum), sensus(ut_in_partibus_corporis_obedientibus_appetitui))).

st_cite(potentiae_partes_tantum_tres, 'potentiae enim animae dicuntur partes ipsius; sed tantum tres partes animae communiter ab omnibus assignantur, scilicet anima vegetabilis, anima sensibilis, et anima rationalis', 'for the powers of the soul are called its parts; but only three parts of the soul are commonly assigned, namely, the vegetative soul, the sensitive soul, and the rational soul').
st_cite(appetitivum_non_una_ex_tribus_animabus, '(implicitum:) appetitivum non est aliqua ex tribus animabus', '(implicit:) the appetitive is none of the three souls').
st_cite(quatuor_modis_dicitur_vivere, 'potentiae animae sunt principia operum vitae; sed quatuor modis dicitur aliquid vivere', 'the powers of the soul are the principles of its vital operations; now, in four ways is a thing said to live').
st_cite(appetitivo_excluso, 'ergo tantum quatuor sunt genera potentiarum animae, appetitivo excluso', 'therefore there are only four genera of powers of the soul, as the appetitive is excluded').
st_cite(ad_commune_non_speciale_genus, 'ad illud quod est commune omnibus potentiis, non debet deputari aliquod speciale animae genus', 'a special kind of soul ought not to be assigned as regards what is common to all the powers').
st_cite(appetere_convenit_cuilibet_potentiae, 'sed appetere convenit cuilibet potentiae animae; visus enim appetit visibile conveniens', 'now desire is common to each power of the soul; for sight desires an appropriate visible object').
st_cite(principium_movens_sensus_intellectus_appetitus, 'principium movens in animalibus est sensus, aut intellectus, aut appetitus, ut dicitur in III de anima', 'the moving principle in animals is sense, intellect or appetite, as the Philosopher says (De Anima iii, 10)').
st_cite(non_speciale_genus_praeter_praedicta, '(implicitum:) quod in sensu, intellectu aut appetitu continetur, non est speciale genus potentiarum praeter praedicta', '(implicit:) what is contained in sense, intellect or appetite is no special genus of powers besides these').
st_cite(potentias_dicimus_vegetativum_appetitivum, 'philosophus dicit, in II de anima, potentias autem dicimus vegetativum sensitivum, appetitivum, motivum secundum locum, et intellectivum', 'the Philosopher says (De Anima ii, 3), "The powers are the vegetative, the sensitive, the appetitive, the locomotion, and the intellectual"').
st_cite(duo_genera_secundum_inclinationem, 'alio vero modo, secundum quod ipsa anima inclinatur et tendit in rem exteriorem; et secundum hanc etiam comparationem, sunt duo genera potentiarum animae', 'secondly, forasmuch as the soul itself has an inclination and tendency to the something extrinsic; and in this way there are again two kinds of powers in the soul').
st_cite(appetitivum_ad_rem_extrinsecam_ut_finem, 'unum quidem, scilicet appetitivum, secundum quod anima comparatur ad rem extrinsecam ut ad finem, qui est primum in intentione', 'one, the "appetitive", in respect of which the soul is referred to something extrinsic as to an end, which is first in the intention').
st_cite(genera_potentiarum_secundum_obiecta, 'genera vero potentiarum animae distinguuntur secundum obiecta', 'now the powers of the soul are distinguished generically by their objects').
st_cite(motivum_ad_rem_exteriorem_ut_terminum, 'aliud autem motivum secundum locum, prout anima comparatur ad rem exteriorem sicut ad terminum operationis et motus', 'the other, the "locomotive" power, in respect of which the soul is referred to something extrinsic as to the term of its operation and movement').
st_cite(tres_dicuntur_animae, 'quinque sunt genera potentiarum animae, quae numerata sunt; tres vero dicuntur animae', 'there are five genera of powers of the soul, as above numbered; of these, three are called souls').
st_cite(appetitivum_genus_potentiarum, 'unum quidem, scilicet appetitivum', 'one, the "appetitive"').
st_cite(appetitivum_non_constituit_gradum, 'appetitivum autem non constituit aliquem gradum viventium, quia in quibuscumque est sensus, est etiam appetitus', 'but the appetitive power does not constitute a degree of living things; because wherever there is sense there is also appetite').
st_cite(appetitivum_unum_genus, '(implicitum:) appetitivum est unum ex quinque generibus potentiarum animae, quae numerata sunt', '(implicit:) the appetitive is one of the five genera of powers of the soul, as above numbered').

%   ================================================================
%   a.2  Utrum convenienter assignentur partes vegetativae, scilicet
%        nutritivum, augmentativum, generativum.

conclusio(st(i, 78, 2), prop(a, nutritivum_augmentativum_generativum, among_the_powers_of_the_soul)).
conclusio(st(i, 78, 2), prop(a, vis_augmentativa, other_than_the_generative_power)).
conclusio(st(i, 78, 2), prop(a, vis_nutritiva, other_than_the_generative_power)).

ratio(st(i, 78, 2), obj(1),
      [ potentiae_animae_supra_vires_naturales - prop(e, called_a_natural_force, among_the_powers_of_the_soul),
        huiusmodi_vires_dicuntur_naturales - prop(a, nutritivum_augmentativum_generativum, called_a_natural_force) ],
      prop(e, nutritivum_augmentativum_generativum, among_the_powers_of_the_soul)).
ratio(st(i, 78, 2), obj(2),
      [ ad_commune_viventibus_et_non_viventibus - prop(e, ordained_to_what_is_common_to_living_and_non_living_things, among_the_powers_of_the_soul),
        generatio_communis_omnibus_generabilibus - prop(a, vis_generativa, ordained_to_what_is_common_to_living_and_non_living_things) ],
      prop(e, vis_generativa, among_the_powers_of_the_soul)).
ratio(st(i, 78, 2), obj(3),
      [ multo_magis_anima_eadem_virtute - if(prop(a, natura_corporea, giving_species_and_due_quantity_by_the_same_active_power), prop(e, vis_augmentativa, other_than_the_generative_power)),
        natura_corporea_eadem_virtute_dat - prop(a, natura_corporea, giving_species_and_due_quantity_by_the_same_active_power) ],
      prop(e, vis_augmentativa, other_than_the_generative_power)).
ratio(st(i, 78, 2), obj(4),
      [ conservatur_per_id_per_quod_esse_habet - prop(e, preservative_of_the_living_thing, other_than_the_generative_power),
        nutritiva_ad_conservationem - prop(a, vis_nutritiva, preservative_of_the_living_thing) ],
      prop(e, vis_nutritiva, other_than_the_generative_power)).
ratio(st(i, 78, 2), sed_contra,
      [ opera_huius_animae_generare_alimento_uti - prop(a, nutritivum_augmentativum_generativum, among_the_powers_of_the_soul) ],
      prop(a, nutritivum_augmentativum_generativum, among_the_powers_of_the_soul)).
%   The vegetative part has for its object the body living by the soul,
%   which needs a triple operation: to acquire existence, its due
%   quantity, and to be preserved in both.
ratio(st(i, 78, 2), respondeo(1),
      [ triplex_animae_operatio_necessaria - prop(a, directed_to_the_operations_required_by_the_body_living_by_the_soul, among_the_powers_of_the_soul),
        vegetativum_habet_pro_obiecto_corpus - prop(a, nutritivum_augmentativum_generativum, directed_to_the_operations_required_by_the_body_living_by_the_soul) ],
      prop(a, nutritivum_augmentativum_generativum, among_the_powers_of_the_soul)).
ratio(st(i, 78, 2), respondeo(2),
      [ alia_per_quam_debitam_quantitatem - prop(a, directed_to_the_acquiring_of_due_quantity, other_than_the_generative_power),
        ad_hoc_ordinatur_vis_augmentativa - prop(a, vis_augmentativa, directed_to_the_acquiring_of_due_quantity) ],
      prop(a, vis_augmentativa, other_than_the_generative_power)).
ratio(st(i, 78, 2), respondeo(3),
      [ alia_per_quam_salvatur - prop(a, directed_to_preserving_the_living_body_in_existence_and_due_quantity, other_than_the_generative_power),
        ad_hoc_ordinatur_vis_nutritiva - prop(a, vis_nutritiva, directed_to_preserving_the_living_body_in_existence_and_due_quantity) ],
      prop(a, vis_nutritiva, other_than_the_generative_power)).
%   Ad 2: the generation of living things is through something in the
%   living thing itself, the semen; there must be a power that prepares
%   it, and this is the generative power.
ratio(st(i, 78, 2), ad(2),
      [ oportet_esse_potentiam_rei_viventis - prop(a, a_power_preparing_the_semen, among_the_powers_of_the_soul),
        haec_est_vis_generativa - prop(a, vis_generativa, a_power_preparing_the_semen) ],
      prop(a, vis_generativa, among_the_powers_of_the_soul)).
%   Ad 3: the inanimate body is generated from determinate matter by an
%   extrinsic agent, and so receives species and quantity at once; a
%   living thing, generated from semen, is small at first.
ratio(st(i, 78, 2), ad(3),
      [ simul_recipit_speciem_et_quantitatem - prop(a, generating_the_inanimate_body_from_determinate_matter_as_an_extrinsic_agent, giving_species_and_due_quantity_by_the_same_active_power),
        corpus_inanimatum_ex_materia_determinata - prop(a, natura_corporea, generating_the_inanimate_body_from_determinate_matter_as_an_extrinsic_agent) ],
      prop(a, natura_corporea, giving_species_and_due_quantity_by_the_same_active_power)).

%   Ad 1: they are called natural because their effect is like that of
%   nature, and because they act instrumentally through the active and
%   passive qualities.
solutio(st(i, 78, 2), 1, distinguo(potentiae_animae_supra_vires_naturales, sensus(de_viribus_quae_sunt_naturales_tantum), sensus(de_viribus_quae_dicuntur_naturales_propter_similitudinem_effectus_et_instrumentum))).
%   Ad 2: generation in inanimate things is wholly from without; that of
%   living things is in a higher way, from within.
solutio(st(i, 78, 2), 2, distinguo(generatio_communis_omnibus_generabilibus, sensus(de_generatione_communiter_sumpta), sensus(de_generatione_viventium_per_semen))).
solutio(st(i, 78, 2), 3, nego(multo_magis_anima_eadem_virtute)).
%   Ad 4: the operation of the vegetative principle is by heat, which
%   consumes humidity; to restore it, the nutritive power is needed.
solutio(st(i, 78, 2), 4, distinguo(conservatur_per_id_per_quod_esse_habet, sensus(si_nihil_deperderetur), sensus(ubi_humidum_per_calorem_consumptum_restaurari_oportet))).

st_cite(potentiae_animae_supra_vires_naturales, 'sed potentiae animae sunt supra vires naturales', 'but the powers of the soul are above the natural forces').
st_cite(huiusmodi_vires_dicuntur_naturales, 'huiusmodi enim vires dicuntur naturales', 'for these are called "natural" forces').
st_cite(ad_commune_viventibus_et_non_viventibus, 'ad id quod est commune viventibus et non viventibus, non debet aliqua potentia animae deputari', 'we should not assign a particular power of the soul to that which is common to living and non-living things').
st_cite(generatio_communis_omnibus_generabilibus, 'sed generatio est communis omnibus generabilibus et corruptibilibus, tam viventibus quam non viventibus', 'but generation is common to all things that can be generated and corrupted, whether living or not living').
st_cite(multo_magis_anima_eadem_virtute, 'anima potentior est quam natura corporea; ... ergo multo magis anima; non est ergo alia potentia animae augmentativa a generativa', 'the soul is more powerful than the body; ... much more, therefore, does the soul; therefore the augmentative power of the soul is not distinct from the generative power').
st_cite(natura_corporea_eadem_virtute_dat, 'sed natura corporea eadem virtute activa dat speciem et debitam quantitatem', 'but the body by the same force gives species and quantity').
st_cite(conservatur_per_id_per_quod_esse_habet, 'unaquaeque res conservatur in esse per id per quod esse habet; sed potentia generativa est per quam acquiritur esse viventis; ergo per eandem res viva conservatur', 'everything is preserved in being by that whereby it exists; but the generative power is that whereby a living thing exists; therefore by the same power the living thing is preserved').
st_cite(nutritiva_ad_conservationem, 'sed ad conservationem rei viventis ordinatur vis nutritiva, ut dicitur in II de anima, est enim potentia potens salvare suscipiens ipsam', 'now the nutritive force is directed to the preservation of the living thing (De Anima ii, 4), being "a power which is capable of preserving whatever receives it"').
st_cite(opera_huius_animae_generare_alimento_uti, 'philosophus dicit, in II de anima, quod opera huius animae sunt generare, et alimento uti, et iterum augmentum facere', 'the Philosopher says (De Anima ii, 2,4) that the operations of this soul are "generation, the use of food," and "growth"').
st_cite(triplex_animae_operatio_necessaria, 'ad quod quidem corpus triplex animae operatio est necessaria', 'for which body a triple operation of the soul is required').
st_cite(vegetativum_habet_pro_obiecto_corpus, 'tres sunt potentiae vegetativae partis; vegetativum enim, ut dictum est, habet pro obiecto ipsum corpus vivens per animam', 'the vegetative part has three powers; for the vegetative part, as we have said, has for its object the body itself, living by the soul').
st_cite(alia_per_quam_debitam_quantitatem, 'una quidem, per quam esse acquirat, et ad hoc ordinatur potentia generativa; alia vero, per quam corpus vivum acquirit debitam quantitatem', 'one is whereby it acquires existence, and to this is directed the "generative" power; another is whereby the living body acquires its due quantity').
st_cite(ad_hoc_ordinatur_vis_augmentativa, 'et ad hoc ordinatur vis augmentativa', 'to this is directed the "augmentative" power').
st_cite(alia_per_quam_salvatur, 'alia vero, per quam corpus viventis salvatur et in esse, et in quantitate debita', 'another is whereby the body of a living thing is preserved in its existence and in its due quantity').
st_cite(ad_hoc_ordinatur_vis_nutritiva, 'et ad hoc ordinatur vis nutritiva', 'to this is directed the "nutritive" power').
st_cite(oportet_esse_potentiam_rei_viventis, 'sed generatio viventium est quodam altiori modo, per aliquid ipsius viventis, quod est semen; ... et ideo oportet esse aliquam potentiam rei viventis, per quam semen huiusmodi praeparetur', 'whereas the generation of living things is in a higher way, through something in the living thing itself, which is the semen; ... therefore there must be in the living thing a power that prepares this semen').
st_cite(haec_est_vis_generativa, 'et haec est vis generativa', 'and this is the generative power').
st_cite(simul_recipit_speciem_et_quantitatem, 'et ideo simul recipit speciem et quantitatem secundum materiae conditionem', 'therefore it receives at once its nature and its quantity, according to the condition of the matter').
st_cite(corpus_inanimatum_ex_materia_determinata, 'sed corpus inanimatum generatur ex materia determinata ab agente extrinseco', 'but the inanimate body is generated from determinate matter by an extrinsic agent').

%   ================================================================
%   a.3  Utrum convenienter distinguantur quinque sensus exteriores.

conclusio(st(i, 78, 3), prop(a, sensus_exteriores, fittingly_distinguished_as_five)).

ratio(st(i, 78, 3), obj(1),
      [ sensus_cognoscitivus_accidentium - prop(a, sensus_exteriores, cognizant_of_accidents),
        sensus_multiplicentur_secundum_genera_accidentium - prop(a, cognizant_of_accidents, multiplied_according_to_the_number_of_the_genera_of_accidents),
        multa_genera_accidentium - prop(e, multiplied_according_to_the_number_of_the_genera_of_accidents, fittingly_distinguished_as_five) ],
      prop(e, sensus_exteriores, fittingly_distinguished_as_five)).
ratio(st(i, 78, 3), obj(2),
      [ sensibilia_communia_non_per_accidens - prop(a, sensibilia_communia, sensible_per_se_and_not_by_accident),
        alia_potentia_cognoscitiva_magnitudinis - if(prop(a, sensibilia_communia, sensible_per_se_and_not_by_accident), prop(e, sensus_exteriores, fittingly_distinguished_as_five)) ],
      prop(e, sensus_exteriores, fittingly_distinguished_as_five)).
ratio(st(i, 78, 3), obj(3),
      [ tactus_plurium_contrarietatum - prop(a, tactus, cognizant_of_several_contrarieties),
        ergo_plures_sensus_quam_quinque - if(prop(a, tactus, cognizant_of_several_contrarieties), prop(e, sensus_exteriores, fittingly_distinguished_as_five)) ],
      prop(e, sensus_exteriores, fittingly_distinguished_as_five)).
ratio(st(i, 78, 3), obj(4),
      [ gustus_est_tactus_quidam - prop(a, gustus, a_kind_of_touch),
        species_non_dividitur_contra_genus - prop(e, a_kind_of_touch, a_sense_distinct_from_touch) ],
      prop(e, gustus, a_sense_distinct_from_touch)).
ratio(st(i, 78, 3), sed_contra,
      [ non_est_alter_sensus_praeter_quinque - prop(a, sensus_exteriores, fittingly_distinguished_as_five) ],
      prop(a, sensus_exteriores, fittingly_distinguished_as_five)).
%   Not by the organs, nor the media, nor the natures of sensible
%   qualities, but by what belongs to sense per se: sense is a passive
%   power immuted by the exterior sensible, spiritually only (sight), or
%   also naturally on the part of the object (hearing, smell) or of the
%   organ (touch, taste).
ratio(st(i, 78, 3), respondeo,
      [ secundum_diversitatem_immutativi - prop(a, distinguished_according_to_the_diversity_of_the_exterior_immuting_sensible, fittingly_distinguished_as_five),
        sensus_potentia_passiva - prop(a, sensus_exteriores, distinguished_according_to_the_diversity_of_the_exterior_immuting_sensible) ],
      prop(a, sensus_exteriores, fittingly_distinguished_as_five)).
%   Ad 1: not every accident has of itself a power of immutation, but
%   only qualities of the third species, which alone are the objects of
%   the senses.
ratio(st(i, 78, 3), ad(1),
      [ solae_qualitates_tertiae_speciei - prop(e, sensus_exteriores, multiplied_according_to_the_number_of_the_genera_of_accidents),
        solae_huiusmodi_qualitates_obiecta - prop(a, sensus_exteriores, cognizant_of_accidents) ],
      prop(o, cognizant_of_accidents, multiplied_according_to_the_number_of_the_genera_of_accidents)).
%   Ad 3: touch is one in genus, but divided into several specific
%   senses, and so extends to various contrarieties.
ratio(st(i, 78, 3), ad(3),
      [ tactus_unus_genere_divisus_secundum_speciem - prop(a, tactus, one_in_genus_but_divided_into_several_specific_senses),
        propter_hoc_diversarum_contrarietatum - prop(a, one_in_genus_but_divided_into_several_specific_senses, cognizant_of_several_contrarieties) ],
      prop(a, tactus, cognizant_of_several_contrarieties)).
%   Ad 4: taste is distinguished from touch by a different formality of
%   immutation: its organ is not necessarily immuted naturally by its
%   proper quality.
ratio(st(i, 78, 3), ad(4),
      [ secundum_rationem_diversam_immutationis - prop(a, not_necessarily_immuted_naturally_in_its_organ_by_its_proper_quality, a_sense_distinct_from_touch),
        gustus_organum_non_immutatur_naturaliter - prop(a, gustus, not_necessarily_immuted_naturally_in_its_organ_by_its_proper_quality) ],
      prop(a, gustus, a_sense_distinct_from_touch)).

solutio(st(i, 78, 3), 1, nego(sensus_multiplicentur_secundum_genera_accidentium)).
%   Ad 2: the common sensibles are midway between accidental and proper
%   sensibles: not accidental, yet moving the senses not first and of
%   their own nature, but by reason of the sensible quality.
solutio(st(i, 78, 3), 2, distinguo(sensibilia_communia_non_per_accidens, sensus(inquantum_non_sunt_sensibilia_per_accidens), sensus(inquantum_primo_et_per_se_immutarent_sensum))).
solutio(st(i, 78, 3), 3, nego(ergo_plures_sensus_quam_quinque)).
%   Ad 4: taste is not distinct from touch in genus, but from the species
%   of touch spread through the body.
solutio(st(i, 78, 3), 4, distinguo(species_non_dividitur_contra_genus, sensus(de_distinctione_a_tactu_in_genere), sensus(de_distinctione_a_speciebus_tactus_per_totum_corpus_diffusis))).

st_cite(sensus_cognoscitivus_accidentium, 'sensus enim est cognoscitivus accidentium', 'for sense is cognizant of accidents').
st_cite(sensus_multiplicentur_secundum_genera_accidentium, 'cum ergo potentiae distinguantur per obiecta, videtur quod sensus multiplicentur secundum numerum qui est in generibus accidentium', 'therefore, as powers are distinguished by their objects, it seems that the senses are multiplied according to the number of the kinds of accidents').
st_cite(multa_genera_accidentium, 'sunt autem multa genera accidentium', 'but there are many kinds of accidents').
st_cite(sensibilia_communia_non_per_accidens, 'magnitudo et figura, et alia quae dicuntur sensibilia communia, non sunt sensibilia per accidens, sed contra ea dividuntur in II de anima', 'magnitude and shape, and other things which are called "common sensibles," are "not sensibles by accident," but are contradistinguished from them by the Philosopher (De Anima ii, 6)').
st_cite(alia_potentia_cognoscitiva_magnitudinis, 'diversitas autem per se obiectorum diversificat potentias; cum ergo plus differant magnitudo et figura a colore quam sonus; videtur quod multo magis debeat esse alia potentia sensitiva cognoscitiva magnitudinis aut figurae, quam coloris et soni', 'now the diversity of objects, as such, diversifies the powers; since, therefore, magnitude and shape are further from color than sound is, it seems that there is much more need for another sensitive power than can grasp magnitude or shape than for that which grasps color or sound').
st_cite(tactus_plurium_contrarietatum, 'sed tactus est cognoscitivus plurium contrarietatum, scilicet calidi et frigidi, humidi et sicci, et huiusmodi', 'but the sense of touch grasps several contraries; such as hot or cold, damp or dry, and suchlike').
st_cite(ergo_plures_sensus_quam_quinque, 'unus sensus est unius contrarietatis; ... ergo non est sensus unus, sed plures; ergo plures sensus sunt quam quinque', 'one sense regards one contrariety; ... therefore it is not a single sense but several; therefore there are more than five senses').
st_cite(gustus_est_tactus_quidam, 'sed gustus est tactus quidam', 'but taste is a kind of touch').
st_cite(species_non_dividitur_contra_genus, 'species non dividitur contra genus; ... ergo non debet poni alter sensus praeter tactum', 'a species is not divided against its genus; ... therefore it should not be classed as a distinct sense of touch').
st_cite(non_est_alter_sensus_praeter_quinque, 'philosophus dicit, in III de anima, quod non est alter sensus praeter quinque', 'the Philosopher says (De Anima iii, 1): "There is no other besides the five senses"').
st_cite(secundum_diversitatem_immutativi, 'accipienda est ergo ratio numeri et distinctionis exteriorum sensuum, secundum illud quod proprie et per se ad sensum pertinet; ... exterius ergo immutativum est quod per se a sensu percipitur, et secundum cuius diversitatem sensitivae potentiae distinguuntur', 'the reason of the number and distinction of the exterior senses must therefore be ascribed to that which belongs to the senses properly and "per se"; ... wherefore the exterior cause of such immutation is what is "per se" perceived by the sense, and according to the diversity of that exterior cause are the sensitive powers diversified').
st_cite(sensus_potentia_passiva, 'est autem sensus quaedam potentia passiva, quae nata est immutari ab exteriori sensibili', 'now, sense is a passive power, and is naturally immuted by the exterior sensible').
st_cite(solae_qualitates_tertiae_speciei, 'non omnia accidentia habent vim immutativam secundum se; sed solae qualitates tertiae speciei, secundum quas contingit alteratio', 'not every accident has in itself a power of immutation but only qualities of the third species, which are the principles of alteration').
st_cite(solae_huiusmodi_qualitates_obiecta, 'et ideo solae huiusmodi qualitates sunt obiecta sensuum', 'therefore only suchlike qualities are the objects of the senses').
st_cite(tactus_unus_genere_divisus_secundum_speciem, 'sicut philosophus videtur dicere in II de anima, sensus tactus est unus genere, sed dividitur in multos sensus secundum speciem', 'as the Philosopher seems to say (De Anima ii, 11), the sense of touch is generically one, but is divided into several specific senses').
st_cite(propter_hoc_diversarum_contrarietatum, 'et propter hoc est diversarum contrarietatum', 'and for this reason it extends to various contrarieties').
st_cite(secundum_rationem_diversam_immutationis, 'si vero tactus sit unus sensus tantum, propter unam rationem communem obiecti, dicendum erit quod secundum rationem diversam immutationis, distinguitur gustus a tactu', 'but if touch is one sense only, on account of the common formality of its object: we must say that taste is distinguished from touch by reason of a different formality of immutation').
st_cite(gustus_organum_non_immutatur_naturaliter, 'gustus autem organum non immutatur de necessitate naturali immutatione secundum qualitatem quae ei proprie obiicitur, ut scilicet lingua fiat dulcis vel amara', 'but the organ of taste is not necessarily immuted by a natural immutation by reason of the quality which is its proper object, so that the tongue itself becomes sweet and bitter').

%   ================================================================
%   a.4  Utrum convenienter distinguantur interiores sensus.

conclusio(st(i, 78, 4), prop(a, sensus_communis, an_interior_power_besides_the_proper_exterior_senses)).
conclusio(st(i, 78, 4), prop(a, phantasia_et_memoria, distinct_from_sense)).
conclusio(st(i, 78, 4), prop(a, vis_aestimativa, perceiving_intentions_which_the_exterior_sense_does_not_perceive)).
conclusio(st(i, 78, 4), prop(a, aestimativa_et_memorativa, distinct_from_the_imagination)).
conclusio(st(i, 78, 4), prop(e, vis_quinta_avicennae, distinct_from_the_imagination)).

ratio(st(i, 78, 4), obj(1),
      [ sensus_communis_communis_propriis - prop(a, sensus_communis, common_to_the_proper_senses),
        commune_non_dividitur_contra_proprium - prop(e, common_to_the_proper_senses, an_interior_power_besides_the_proper_exterior_senses) ],
      prop(e, sensus_communis, an_interior_power_besides_the_proper_exterior_senses)).
ratio(st(i, 78, 4), obj(2),
      [ ad_iudicandum_sufficiunt_sensus_proprii - prop(a, discretio_et_perceptio_actuum_sensuum, sufficiently_done_by_the_proper_senses),
        ad_quod_sufficit_sensus_proprius - prop(e, sufficiently_done_by_the_proper_senses, requiring_the_common_sense),
        non_necessarium_ponere_sensum_communem - if(prop(e, discretio_et_perceptio_actuum_sensuum, requiring_the_common_sense), prop(e, sensus_communis, an_interior_power_besides_the_proper_exterior_senses)) ],
      prop(e, sensus_communis, an_interior_power_besides_the_proper_exterior_senses)).
ratio(st(i, 78, 4), obj(3),
      [ phantasticum_et_memorativum_passiones - prop(a, phantasia_et_memoria, passions_of_the_first_sensitive),
        passio_non_dividitur_contra_subiectum - prop(e, passions_of_the_first_sensitive, distinct_from_sense) ],
      prop(e, phantasia_et_memoria, distinct_from_sense)).
ratio(st(i, 78, 4), obj(4),
      [ intellectus_nihil_cognoscit_nisi_a_sensu - prop(e, intellectus_noster, knowing_something_besides_what_it_receives_from_the_senses),
        multo_minus_aestimativa - if(prop(e, intellectus_noster, knowing_something_besides_what_it_receives_from_the_senses), prop(e, vis_aestimativa, perceiving_intentions_which_the_exterior_sense_does_not_perceive)) ],
      prop(e, vis_aestimativa, perceiving_intentions_which_the_exterior_sense_does_not_perceive)).
ratio(st(i, 78, 4), obj(5),
      [ non_minus_distant_actus - if(prop(a, aestimativa_et_memorativa, distinct_from_the_imagination), prop(a, cogitativa_et_reminiscitiva, other_than_the_estimative_and_memorative_powers)),
        cogitativa_non_ponitur_alia_vis - prop(e, cogitativa_et_reminiscitiva, other_than_the_estimative_and_memorative_powers) ],
      prop(e, aestimativa_et_memorativa, distinct_from_the_imagination)).
ratio(st(i, 78, 4), obj(6),
      [ tria_genera_visionum - prop(a, visio_spiritualis, an_action_of_the_imagination_alone),
        non_vis_media_nisi_imaginativa - if(prop(a, visio_spiritualis, an_action_of_the_imagination_alone), prop(e, aestimativa_et_memorativa, distinct_from_the_imagination)) ],
      prop(e, aestimativa_et_memorativa, distinct_from_the_imagination)).
ratio(st(i, 78, 4), sed_contra,
      [ avicenna_ponit_quinque_potentias - prop(a, aestimativa_et_memorativa, distinct_from_the_imagination) ],
      prop(a, aestimativa_et_memorativa, distinct_from_the_imagination)).
%   For the reception of sensible forms the proper and the common sense
%   are appointed; to the common sense, as to a common term, all the
%   apprehensions of the senses are referred (ad 2).
ratio(st(i, 78, 4), respondeo(1),
      [ ad_receptionem_sensus_proprius_et_communis - prop(a, the_thing_to_which_all_the_apprehensions_of_the_senses_are_referred, an_interior_power_besides_the_proper_exterior_senses),
        ad_quem_referantur_omnes_apprehensiones - prop(a, sensus_communis, the_thing_to_which_all_the_apprehensions_of_the_senses_are_referred) ],
      prop(a, sensus_communis, an_interior_power_besides_the_proper_exterior_senses)).
%   To receive and to retain are reduced in corporeal things to diverse
%   principles; the sensitive power is the act of a bodily organ; so the
%   power that preserves the species is other than the one that
%   receives them: the imagination, a storehouse of forms, and the
%   memory, a storehouse of intentions.
ratio(st(i, 78, 4), respondeo(2),
      [ recipere_et_retinere_diversa_principia - prop(a, a_storehouse_of_forms_or_intentions_received, distinct_from_sense),
        phantasia_et_memorativa_thesaurus - prop(a, phantasia_et_memoria, a_storehouse_of_forms_or_intentions_received) ],
      prop(a, phantasia_et_memoria, distinct_from_sense)).
%   The animal must seek or avoid things for their usefulness or harm,
%   as the sheep flees the wolf as a natural enemy; it must perceive
%   such intentions, and the estimative power is appointed for this.
ratio(st(i, 78, 4), respondeo(3),
      [ necessarium_percipere_intentiones - prop(a, appointed_for_the_apprehension_of_intentions_not_received_through_the_senses, perceiving_intentions_which_the_exterior_sense_does_not_perceive),
        ordinatur_vis_aestimativa - prop(a, vis_aestimativa, appointed_for_the_apprehension_of_intentions_not_received_through_the_senses) ],
      prop(a, vis_aestimativa, perceiving_intentions_which_the_exterior_sense_does_not_perceive)).
%   The perception of sensible forms is by an immutation from the
%   sensible, not that of these intentions; so another principle is
%   needed, the estimative, and the memorative to preserve them.
ratio(st(i, 78, 4), respondeo(4),
      [ huius_perceptionis_aliud_principium - prop(a, apprehending_or_preserving_intentions_not_received_through_the_senses, distinct_from_the_imagination),
        aestimativa_et_memorativa_ad_intentiones - prop(a, aestimativa_et_memorativa, apprehending_or_preserving_intentions_not_received_through_the_senses) ],
      prop(a, aestimativa_et_memorativa, distinct_from_the_imagination)).
%   Avicenna's fifth power, combining and dividing imaginary forms, is
%   not found in animals other than man, in whom the imagination
%   suffices for it; so four interior powers are enough.
ratio(st(i, 78, 4), respondeo(5),
      [ ad_hoc_sufficit_virtus_imaginativa - prop(a, vis_quinta_avicennae, sufficiently_provided_for_by_the_imaginative_power),
        quod_imaginativa_praestat_non_distinctum - prop(e, sufficiently_provided_for_by_the_imaginative_power, distinct_from_the_imagination) ],
      prop(e, vis_quinta_avicennae, distinct_from_the_imagination)).
%   Ad 2: discerning white from sweet, and perceiving that one sees,
%   cannot be done by a proper sense.
ratio(st(i, 78, 4), ad(2),
      [ discernere_album_a_dulci_non_potest_visus - prop(e, discretio_et_perceptio_actuum_sensuum, sufficiently_done_by_the_proper_senses) ],
      prop(e, discretio_et_perceptio_actuum_sensuum, sufficiently_done_by_the_proper_senses)).
%   Ad 5: the cogitative and memorative in man owe their excellence not
%   to what is proper to the sensitive part, but to an affinity to the
%   universal reason; so they are not other powers, but more perfect.
ratio(st(i, 78, 4), ad(5),
      [ non_sunt_aliae_vires_sed_eaedem - prop(e, excelling_by_affinity_to_the_universal_reason_and_not_by_what_is_proper_to_sense, other_than_the_estimative_and_memorative_powers),
        eminentia_per_affinitatem_ad_rationem - prop(a, cogitativa_et_reminiscitiva, excelling_by_affinity_to_the_universal_reason_and_not_by_what_is_proper_to_sense) ],
      prop(e, cogitativa_et_reminiscitiva, other_than_the_estimative_and_memorative_powers)).
%   Ad 6: Augustine calls spiritual the vision by images of bodies in
%   their absence, which is common to all interior apprehensions.
ratio(st(i, 78, 4), ad(6),
      [ communis_omnibus_interioribus_apprehensionibus - prop(e, visio_spiritualis, an_action_of_the_imagination_alone) ],
      prop(e, visio_spiritualis, an_action_of_the_imagination_alone)).

%   Ad 1: the interior sense is called common not by predication, as a
%   genus, but as the common root and principle of the exterior senses.
solutio(st(i, 78, 4), 1, distinguo(sensus_communis_communis_propriis, sensus(sicut_communis_radix_et_principium_exteriorum_sensuum), sensus(per_praedicationem_sicut_genus))).
solutio(st(i, 78, 4), 2, nego(ad_iudicandum_sufficiunt_sensus_proprii)).
%   Ad 3: as one power arises from the soul through another, so the soul
%   is the subject of one power through another; in this way imagination
%   and memory are called passions of the first sensitive.
solutio(st(i, 78, 4), 3, distinguo(phantasticum_et_memorativum_passiones, sensus(inquantum_anima_subiicitur_eis_mediante_primo_sensitivo), sensus(sicut_accidentia_quorum_subiectum_est_ipse_sensus))).
%   Ad 4: the operation of the intellect has its origin in the senses,
%   yet in what is apprehended by them it knows many things they cannot
%   perceive; and likewise the estimative, in a lower way.
solutio(st(i, 78, 4), 4, distinguo(intellectus_nihil_cognoscit_nisi_a_sensu, sensus(quantum_ad_originem_operationis), sensus(quantum_ad_ea_quae_in_re_apprehensa_per_sensum_cognoscit))).
solutio(st(i, 78, 4), 5, nego(non_minus_distant_actus)).
solutio(st(i, 78, 4), 6, nego(tria_genera_visionum)).

st_cite(sensus_communis_communis_propriis, '(implicitum:) sensus communis est communis sensibus propriis', '(implicit:) the common sense is common to the proper senses').
st_cite(commune_non_dividitur_contra_proprium, 'commune enim non dividitur contra proprium; ergo sensus communis non debet enumerari inter vires interiores sensitivas, praeter sensus exteriores proprios', 'for the common is not divided against the proper; therefore the common sense should not be numbered among the interior sensitive powers, in addition to the proper exterior senses').
st_cite(ad_iudicandum_sufficiunt_sensus_proprii, 'sed ad iudicandum de sensibilibus, sufficiunt sensus proprii et exteriores, unusquisque enim sensus iudicat de proprio obiecto; similiter etiam videntur sufficere ad hoc quod percipiant suos actus', 'but the proper and exterior senses suffice for us to judge of sensible things; for each sense judges of its proper object; in like manner they seem to suffice for the perception of their own actions').
st_cite(ad_quod_sufficit_sensus_proprius, 'ad id ad quod sufficit sensus proprius et exterior, non oportet ponere aliquam vim apprehensivam interiorem', 'there is no need to assign an interior power of apprehension when the proper and exterior sense suffices').
st_cite(non_necessarium_ponere_sensum_communem, 'non ergo necessarium fuit ad hoc ponere interiorem potentiam, quae dicatur sensus communis', 'therefore for this there is no need to assign an interior power, called the common sense').
st_cite(phantasticum_et_memorativum_passiones, 'secundum philosophum, phantasticum et memorativum sunt passiones primi sensitivi', 'according to the Philosopher (De Memor. et Remin. i), the imagination and the memory are passions of the "first sensitive"').
st_cite(passio_non_dividitur_contra_subiectum, 'sed passio non dividitur contra subiectum; ergo memoria et phantasia non debent poni aliae potentiae praeter sensum', 'but passion is not divided against its subject; therefore memory and imagination should not be assigned as powers distinct from the senses').
st_cite(intellectus_nihil_cognoscit_nisi_a_sensu, 'sed intellectus nihil cognoscit nisi accipiendo a sensu, unde dicitur in I posteriorum, quod quibus deest unus sensus, deficit una scientia', 'but the intellect knows nothing but what it receives from the senses; whence we read (Poster. i, 8), that "those who lack one sense lack one kind of knowledge"').
st_cite(multo_minus_aestimativa, 'intellectus minus dependet a sensu, quam quaecumque potentia sensitivae partis; ... ergo multo minus debet poni una potentia sensitivae partis ad percipiendum intentiones quas non percipit sensus, quam vocant aestimativam', 'the intellect depends on the senses less than any power of the sensitive part; ... therefore much less should we assign to the sensitive part a power, which they call the "estimative" power, for the perception of intentions which the sense does not perceive').
st_cite(non_minus_distant_actus, 'actus cogitativae, ... et actus reminiscitivae, ... non minus distant ab actu aestimativae et memorativae, quam actus aestimativae ab actu phantasiae; debent ergo vel cogitativa et reminiscitiva poni aliae vires praeter aestimativam et memorativam; vel aestimativa et memorativa non debent poni aliae vires praeter phantasiam', 'the action of the cogitative power, ... and the action of the reminiscence, ... is not less distant from the actions of the estimative and memorative powers, than the action of the estimative is from the action of the imagination; therefore either we must add the cognitive and reminiscitive to the estimative and memorative powers, or the estimative and memorative powers should not be made distinct from the imagination').
st_cite(cogitativa_non_ponitur_alia_vis, '(implicitum:) cogitativa et reminiscitiva non ponuntur aliae vires praeter aestimativam et memorativam', '(implicit:) the cogitative and reminiscitive are not assigned as powers besides the estimative and memorative').
st_cite(tria_genera_visionum, 'Augustinus, XII super Gen. ad Litt., ponit tria genera visionum, scilicet corporalem, quae fit per sensum; et spiritualem, quae fit per imaginationem sive phantasiam; et intellectualem, quae fit per intellectum', 'Augustine (Gen. ad lit. xii, 6,7,24) describes three kinds of vision; namely, corporeal, which is the action of the sense; spiritual, which is an action of the imagination or phantasy; and intellectual, which is an action of the intellect').
st_cite(non_vis_media_nisi_imaginativa, 'non est ergo aliqua vis interior quae sit media inter sensum et intellectum, nisi imaginativa tantum', 'therefore there is no interior power between the sense and intellect, besides the imagination').
st_cite(avicenna_ponit_quinque_potentias, 'Avicenna, in suo libro de anima, ponit quinque potentias sensitivas interiores, scilicet sensum communem, phantasiam, imaginativam, aestimativam, et memorativam', 'Avicenna (De Anima iv, 1) assigns five interior sensitive powers; namely, "common sense, phantasy, imagination, and the estimative and memorative powers"').
st_cite(ad_receptionem_sensus_proprius_et_communis, 'sic ergo ad receptionem formarum sensibilium ordinatur sensus proprius et communis', 'thus, therefore, for the reception of sensible forms, the "proper sense" and the "common sense" are appointed').
st_cite(ad_quem_referantur_omnes_apprehensiones, 'unde oportet ad sensum communem pertinere discretionis iudicium, ad quem referantur, sicut ad communem terminum, omnes apprehensiones sensuum', 'wherefore the discerning judgment must be assigned to the common sense; to which, as to a common term, all apprehensions of the senses must be referred').
st_cite(recipere_et_retinere_diversa_principia, 'recipere autem et retinere reducuntur in corporalibus ad diversa principia; ... unde, cum potentia sensitiva sit actus organi corporalis, oportet esse aliam potentiam quae recipiat species sensibilium, et quae conservet', 'now to receive and retain are, in corporeal things, reduced to diverse principles; ... wherefore, since the sensitive power is the act of a corporeal organ, it follows that the power which receives the species of sensible things must be distinct from the power which preserves them').
st_cite(phantasia_et_memorativa_thesaurus, 'est enim phantasia sive imaginatio quasi thesaurus quidam formarum per sensum acceptarum; ... vis memorativa, quae est thesaurus quidam huiusmodi intentionum', 'for phantasy or imagination is as it were a storehouse of forms received through the senses; ... the "memorative" power, which is a storehouse of such-like intentions').
st_cite(necessarium_percipere_intentiones, 'necessarium est ergo animali quod percipiat huiusmodi intentiones, quas non percipit sensus exterior', 'animals, therefore, need to perceive such intentions, which the exterior sense does not perceive').
st_cite(ordinatur_vis_aestimativa, 'ad apprehendendum autem intentiones quae per sensum non accipiuntur, ordinatur vis aestimativa', 'furthermore, for the apprehension of intentions which are not received through the senses, the "estimative" power is appointed').
st_cite(huius_perceptionis_aliud_principium, 'et huius perceptionis oportet esse aliquod aliud principium, cum perceptio formarum sensibilium sit ex immutatione sensibilis, non autem perceptio intentionum praedictarum', 'and some distinct principle is necessary for this; since the perception of sensible forms comes by an immutation caused by the sensible, which is not the case with the perception of those intentions').
st_cite(aestimativa_et_memorativa_ad_intentiones, 'ad apprehendendum autem intentiones ... ordinatur vis aestimativa; ad conservandum autem eas, vis memorativa', 'for the apprehension of intentions ... the "estimative" power is appointed: and for the preservation thereof, the "memorative" power').
st_cite(ad_hoc_sufficit_virtus_imaginativa, 'sed ista operatio non apparet in aliis animalibus ab homine, in quo ad hoc sufficit virtus imaginativa', 'but this operation is not to be found in animals other than man, in whom the imaginative power suffices thereto').
st_cite(quod_imaginativa_praestat_non_distinctum, 'et sic non est necesse ponere nisi quatuor vires interiores sensitivae partis, scilicet sensum communem et imaginationem, aestimativam et memorativam', 'so there is no need to assign more than four interior powers of the sensitive part, namely, the common sense, the imagination, and the estimative and memorative powers').
st_cite(discernere_album_a_dulci_non_potest_visus, 'sed discernere album a dulci non potest neque visus neque gustus, quia oportet quod qui inter aliqua discernit, utrumque cognoscat; ... hoc enim non potest fieri per sensum proprium', 'but neither sight nor taste can discern white from sweet: because what discerns between two things must know both; ... for this cannot be done by the proper sense').
st_cite(non_sunt_aliae_vires_sed_eaedem, 'et ideo non sunt aliae vires, sed eaedem, perfectiores quam sint in aliis animalibus', 'therefore they are not distinct powers, but the same, yet more perfect than in other animals').
st_cite(eminentia_per_affinitatem_ad_rationem, 'illam eminentiam habet cogitativa et memorativa in homine, non per id quod est proprium sensitivae partis; sed per aliquam affinitatem et propinquitatem ad rationem universalem, secundum quandam refluentiam', 'the cogitative and memorative powers in man owe their excellence not to that which is proper to the sensitive part; but to a certain affinity and proximity to the universal reason, which, so to speak, overflows into them').
st_cite(communis_omnibus_interioribus_apprehensionibus, 'Augustinus spiritualem visionem dicit esse, quae fit per similitudines corporum in absentia corporum; unde patet quod communis est omnibus interioribus apprehensionibus', 'Augustine calls that vision spiritual which is effected by the images of bodies in the absence of bodies; whence it is clear that it is common to all interior apprehensions').
