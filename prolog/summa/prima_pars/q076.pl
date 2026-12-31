/*  summa/prima_pars/q076.pl -- I q.76, De unione animae ad corpus:
    the arguments of the eight articles.

    That by which we first understand is the form of the body, and this
    man understands, so the intellectual principle is united to the body
    as its form (a.1); many distinct things cannot have one form, so it
    is not one in all men (a.2); a thing is simply one only by one form,
    so the intellectual soul in man is one in essence with the sensitive
    and nutritive soul (a.3), and is the only substantial form in man,
    since it gives being simply (a.4); it gathers truth through the
    senses, so it is fittingly united to a body of even complexion (a.5);
    being is the first of all acts, so no accidental disposition comes
    between it and matter (a.6); a form gives being by itself, so the
    soul is united to the body through no other body (a.7); and as a
    substantial form it is the act of each part, so it is whole in each
    part of the body by the totality of its essence (a.8).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum intellectivum principium uniatur corpori ut forma.

conclusio(st(i, 76, 1), prop(a, principium_intellectivum, united_to_the_body_as_its_form)).

ratio(st(i, 76, 1), obj(1),
      [ quod_unitur_ut_forma_actus_corporis - prop(a, united_to_the_body_as_its_form, an_act_of_a_body),
        intellectus_nullius_corporis_actus - prop(e, principium_intellectivum, an_act_of_a_body) ],
      prop(e, principium_intellectivum, united_to_the_body_as_its_form)).
ratio(st(i, 76, 1), obj(2),
      [ omnis_forma_determinatur_secundum_materiam - prop(a, united_to_the_body_as_its_form, having_a_determinate_nature),
        intellectus_non_determinatae_naturae - prop(e, principium_intellectivum, having_a_determinate_nature) ],
      prop(e, principium_intellectivum, united_to_the_body_as_its_form)).
ratio(st(i, 76, 1), obj(3),
      [ potentia_actus_corporis_recipit_materialiter - prop(a, united_to_the_body_as_its_form, receiving_forms_materially_and_individually),
        intellectus_recipit_immaterialiter - prop(e, principium_intellectivum, receiving_forms_materially_and_individually) ],
      prop(e, principium_intellectivum, united_to_the_body_as_its_form)).
ratio(st(i, 76, 1), obj(4),
      [ virtus_non_abstractior_essentia - prop(a, united_to_the_body_as_its_form, having_every_power_an_act_of_the_body),
        potentia_intellectiva_non_corporis - prop(e, principium_intellectivum, having_every_power_an_act_of_the_body) ],
      prop(e, principium_intellectivum, united_to_the_body_as_its_form)).
ratio(st(i, 76, 1), obj(5),
      [ quod_per_se_habet_esse_non_unitur_ut_forma - prop(e, having_being_per_se, united_to_the_body_as_its_form),
        intellectivum_habet_secundum_se_esse - prop(a, principium_intellectivum, having_being_per_se) ],
      prop(e, principium_intellectivum, united_to_the_body_as_its_form)).
ratio(st(i, 76, 1), obj(6),
      [ formae_secundum_se_inest_uniri_materiae - prop(a, united_to_the_body_as_its_form, always_united_to_its_matter),
        intellectivum_remanet_non_unitum - prop(e, principium_intellectivum, always_united_to_its_matter) ],
      prop(e, principium_intellectivum, united_to_the_body_as_its_form)).
ratio(st(i, 76, 1), sed_contra,
      [ differentia_sumitur_a_forma - prop(a, that_from_which_mans_constituting_difference_is_taken, united_to_the_body_as_its_form),
        rationale_ratione_intellectivi - prop(a, principium_intellectivum, that_from_which_mans_constituting_difference_is_taken) ],
      prop(a, principium_intellectivum, united_to_the_body_as_its_form)).
%   That whereby primarily anything acts is the form of the thing to
%   which the act is attributed; and the soul is that whereby we first
%   understand, as it is that whereby we first are nourished and feel.
ratio(st(i, 76, 1), respondeo(1),
      [ quo_primo_aliquid_operatur_forma - prop(a, that_by_which_we_first_understand, united_to_the_body_as_its_form),
        anima_quo_primo_intelligimus - prop(a, principium_intellectivum, that_by_which_we_first_understand) ],
      prop(a, principium_intellectivum, united_to_the_body_as_its_form)).
%   Each one is conscious that it is himself who understands; and
%   neither the species in the phantasms nor the intellect as mover
%   makes it the act of this man: there remains only Aristotle's way.
ratio(st(i, 76, 1), respondeo(2),
      [ solus_modus_quem_aristoteles_ponit - prop(a, that_by_which_this_man_himself_understands, united_to_the_body_as_its_form),
        unusquisque_experitur_se_intelligere - prop(a, principium_intellectivum, that_by_which_this_man_himself_understands) ],
      prop(a, principium_intellectivum, united_to_the_body_as_its_form)).
%   Man derives his species from the principle of his proper operation,
%   which is understanding; and the species is from the form.
ratio(st(i, 76, 1), respondeo(3),
      [ homo_speciem_sortitur_per_formam - prop(a, the_principle_of_the_proper_operation_of_man, united_to_the_body_as_its_form),
        propria_operatio_hominis_intelligere - prop(a, principium_intellectivum, the_principle_of_the_proper_operation_of_man) ],
      prop(a, principium_intellectivum, united_to_the_body_as_its_form)).
%   Ad 4: the human soul, by its perfection, is not a form merged in
%   matter, so nothing prevents some power of it from not being the act
%   of the body.
ratio(st(i, 76, 1), ad(4),
      [ forma_non_immersa_materiae - prop(e, a_form_not_merged_in_matter, having_every_power_an_act_of_the_body),
        anima_non_immersa_propter_perfectionem - prop(a, principium_intellectivum, a_form_not_merged_in_matter) ],
      prop(e, principium_intellectivum, having_every_power_an_act_of_the_body)).
%   Ad 5: the soul communicates the existence in which it subsists to
%   the corporeal matter, so that the existence of the whole composite
%   is the existence of the soul.
ratio(st(i, 76, 1), ad(5),
      [ esse_totius_compositi_est_animae - prop(a, communicating_the_existence_in_which_it_subsists_to_the_body, united_to_the_body_as_its_form),
        anima_communicat_esse_materiae - prop(a, principium_intellectivum, communicating_the_existence_in_which_it_subsists_to_the_body),
        anima_subsistit_in_suo_esse - prop(a, principium_intellectivum, having_being_per_se) ],
      prop(a, principium_intellectivum, united_to_the_body_as_its_form)).

%   Ad 1: the intellect is separate by its intellectual power, which is
%   no power of a bodily organ; it is in matter as the soul whose power
%   it is is the form of the body.
solutio(st(i, 76, 1), 1, distinguo(intellectus_nullius_corporis_actus, sensus(secundum_virtutem_intellectivam_quae_non_est_organi_corporalis), sensus(secundum_animam_cuius_est_haec_virtus))).
%   Ad 2-3: it suffices, for knowing all things and universals, that
%   the intellectual power be not the act of the body.
solutio(st(i, 76, 1), 2, distinguo(omnis_forma_determinatur_secundum_materiam, sensus(quantum_ad_virtutes_quae_sunt_corporis_actus), sensus(quantum_ad_virtutem_intellectivam_quae_non_est_corporis_actus))).
solutio(st(i, 76, 1), 3, distinguo(potentia_actus_corporis_recipit_materialiter, sensus(quantum_ad_virtutes_quae_sunt_corporis_actus), sensus(quantum_ad_virtutem_intellectivam_quae_non_est_corporis_actus))).
solutio(st(i, 76, 1), 4, nego(virtus_non_abstractior_essentia)).
solutio(st(i, 76, 1), 5, nego(quod_per_se_habet_esse_non_unitur_ut_forma)).
%   Ad 6: as a light body stays light out of its place, with an aptitude
%   for it, so the separated soul keeps an aptitude and natural
%   inclination to be united to the body.
solutio(st(i, 76, 1), 6, distinguo(formae_secundum_se_inest_uniri_materiae, sensus(secundum_aptitudinem_et_inclinationem_naturalem_ad_unionem), sensus(secundum_unionem_in_actu))).

st_cite(quod_unitur_ut_forma_actus_corporis, '(implicitum:) quod unitur corpori ut forma, est actus corporis', '(implicit:) what is united to the body as its form is the act of a body').
st_cite(intellectus_nullius_corporis_actus, 'dicit enim philosophus, in III de anima, quod intellectus est separatus, et quod nullius corporis est actus', 'for the Philosopher says (De Anima iii, 4) that the intellect is "separate," and that it is not the act of any body').
st_cite(omnis_forma_determinatur_secundum_materiam, 'omnis forma determinatur secundum naturam materiae cuius est forma; ... si ergo intellectus uniretur corpori ut forma, cum omne corpus habeat determinatam naturam, sequeretur quod intellectus haberet determinatam naturam', 'every form is determined according to the nature of the matter of which it is the form; ... therefore if the intellect were united to the body as its form, since every body has a determinate nature, it would follow that the intellect has a determinate nature').
st_cite(intellectus_non_determinatae_naturae, 'et sic non esset omnium cognoscitivus, ut ex superioribus patet, quod est contra rationem intellectus', 'and thus, it would not be capable of knowing all things, as is clear from what has been said; which is contrary to the nature of the intellect').
st_cite(potentia_actus_corporis_recipit_materialiter, 'quaecumque potentia receptiva est actus alicuius corporis, recipit formam materialiter et individualiter, quia receptum est in recipiente secundum modum recipientis', 'whatever receptive power is an act of a body, receives a form materially and individually; for what is received must be received according to the condition of the receiver').
st_cite(intellectus_recipit_immaterialiter, 'sed forma rei intellectae non recipitur in intellectu materialiter et individualiter, sed magis immaterialiter et universaliter', 'but the form of the thing understood is not received into the intellect materially and individually, but rather immaterially and universally').
st_cite(virtus_non_abstractior_essentia, 'sed virtus sive potentia non potest esse abstractior vel simplicior quam essentia a qua virtus vel potentia derivatur', 'but virtue or power cannot be more abstract or more simple than the essence from which the faculty or power is derived').
st_cite(potentia_intellectiva_non_corporis, 'eiusdem est potentia et actio; ... sed actio intellectualis non est alicuius corporis; ... ergo nec potentia intellectiva est alicuius corporis potentia', 'power and action have the same subject; ... but the intellectual action is not the action of a body; ... therefore neither is the intellectual faculty a power of the body').
st_cite(quod_per_se_habet_esse_non_unitur_ut_forma, 'id quod per se habet esse, non unitur corpori ut forma, quia forma est quo aliquid est', 'whatever has "per se" existence is not united to the body as its form; because a form is that by which a thing exists').
st_cite(intellectivum_habet_secundum_se_esse, 'sed intellectivum principium habet secundum se esse, et est subsistens, ut supra dictum est', 'but the intellectual principle has "per se" existence and is subsistent, as was said above').
st_cite(formae_secundum_se_inest_uniri_materiae, 'id quod inest alicui rei secundum se, semper inest ei; sed formae secundum se inest uniri materiae; ... forma ergo non potest esse sine propria materia', 'whatever exists in a thing by reason of its nature exists in it always; but to be united to matter belongs to the form by reason of its nature; ... therefore a form cannot be without its own proper matter').
st_cite(intellectivum_remanet_non_unitum, 'sed intellectivum principium, cum sit incorruptibile, ut supra ostensum est, remanet corpori non unitum, corpore corrupto', 'but the intellectual principle, since it is incorruptible, as was shown above, remains separate from the body, after the dissolution of the body').
st_cite(differentia_sumitur_a_forma, 'secundum philosophum, in VIII Metaphys., differentia sumitur a forma rei', 'according to the Philosopher, Metaph. viii, difference is derived from the form').
st_cite(rationale_ratione_intellectivi, 'sed differentia constitutiva hominis est rationale; quod dicitur de homine ratione intellectivi principii', 'but the difference which constitutes man is "rational," which is applied to man on account of his intellectual principle').
st_cite(quo_primo_aliquid_operatur_forma, 'illud enim quo primo aliquid operatur, est forma eius cui operatio attribuitur; ... et huius ratio est, quia nihil agit nisi secundum quod est actu', 'for that whereby primarily anything acts is a form of the thing to which the act is to be attributed; ... the reason is because nothing acts except so far as it is in act').
st_cite(anima_quo_primo_intelligimus, 'anima enim est primum quo nutrimur, et sentimus, et movemur secundum locum; et similiter quo primo intelligimus', 'for the soul is the primary principle of our nourishment, sensation, and local movement; and likewise of our understanding').
st_cite(solus_modus_quem_aristoteles_ponit, 'relinquitur ergo solus modus quem Aristoteles ponit, quod hic homo intelligit, quia principium intellectivum est forma ipsius', 'there remains, therefore, no other explanation than that given by Aristotle—namely, that this particular man understands, because the intellectual principle is his form').
st_cite(unusquisque_experitur_se_intelligere, 'oportet quod inveniat modum quo ista actio quae est intelligere, sit huius hominis actio, experitur enim unusquisque seipsum esse qui intelligit', 'he must first explain how it is that this action of understanding is the action of this particular man; for each one is conscious that it is himself who understands').
st_cite(homo_speciem_sortitur_per_formam, 'oportet ergo quod homo secundum illud speciem sortiatur, quod est huius operationis principium; sortitur autem unumquodque speciem per propriam formam', 'man must therefore derive his species from that which is the principle of this operation; but the species of anything is derived from its form').
st_cite(propria_operatio_hominis_intelligere, 'propria autem operatio hominis, inquantum est homo, est intelligere, per hanc enim omnia animalia transcendit', 'now the proper operation of man as man is to understand; because he thereby surpasses all other animals').
st_cite(forma_non_immersa_materiae, 'et ideo nihil prohibet aliquam eius virtutem non esse corporis actum; quamvis anima secundum suam essentiam sit corporis forma', 'therefore there is nothing to prevent some power thereof not being the act of the body, although the soul is essentially the form of the body').
st_cite(anima_non_immersa_propter_perfectionem, 'humana anima non est forma in materia corporali immersa, vel ab ea totaliter comprehensa, propter suam perfectionem', 'the human soul, by reason of its perfection, is not a form merged in matter, or entirely embraced by matter').
st_cite(esse_totius_compositi_est_animae, 'ex qua et anima intellectiva fit unum, ita quod illud esse quod est totius compositi, est etiam ipsius animae', 'out of which and the intellectual soul there results unity of existence; so that the existence of the whole composite is also the existence of the soul').
st_cite(anima_communicat_esse_materiae, 'anima illud esse in quo ipsa subsistit, communicat materiae corporali', 'the soul communicates that existence in which it subsists to the corporeal matter').
st_cite(anima_subsistit_in_suo_esse, 'et propter hoc anima humana remanet in suo esse, destructo corpore, non autem aliae formae', 'for this reason the human soul retains its own existence after the dissolution of the body; whereas it is not so with other forms').

%   ================================================================
%   a.2  Utrum intellectivum principium multiplicetur secundum
%        multiplicationem corporum.

conclusio(st(i, 76, 2), prop(e, principium_intellectivum, one_in_all_men)).

ratio(st(i, 76, 2), obj(1),
      [ substantia_immaterialis_non_multiplicatur - prop(a, an_immaterial_substance_in_men_who_are_all_of_one_species, one_in_all_men),
        anima_humana_substantia_immaterialis - prop(a, principium_intellectivum, an_immaterial_substance_in_men_who_are_all_of_one_species) ],
      prop(a, principium_intellectivum, one_in_all_men)).
ratio(st(i, 76, 2), obj(2),
      [ remota_causa_removetur_effectus - if(prop(e, principium_intellectivum, one_in_all_men), prop(a, principium_intellectivum, reduced_to_one_when_the_bodies_are_removed)),
        haereticum_unum_solum_remanere - prop(e, principium_intellectivum, reduced_to_one_when_the_bodies_are_removed) ],
      prop(a, principium_intellectivum, one_in_all_men)).
ratio(st(i, 76, 2), obj(3),
      [ intellectus_meus_quoddam_individuum - if(prop(e, principium_intellectivum, one_in_all_men), prop(a, principium_intellectivum, receiving_the_species_of_things_individually)),
        intellectus_cognoscitivus_universalium - prop(e, principium_intellectivum, receiving_the_species_of_things_individually) ],
      prop(a, principium_intellectivum, one_in_all_men)).
ratio(st(i, 76, 2), obj(4),
      [ aliud_intellectum_a_me_et_a_te - if(prop(e, principium_intellectivum, one_in_all_men), prop(a, principium_intellectivum, understanding_what_is_understood_by_another_as_something_individual)),
        contra_rationem_intellectus_individuale - prop(e, principium_intellectivum, understanding_what_is_understood_by_another_as_something_individual) ],
      prop(a, principium_intellectivum, one_in_all_men)).
ratio(st(i, 76, 2), obj(5),
      [ non_nisi_unus_intellectus_utriusque - if(prop(e, principium_intellectivum, one_in_all_men), prop(e, scientia_magistri_et_discipuli, one_in_number)),
        eadem_numero_scientia_communicatur - prop(a, scientia_magistri_et_discipuli, one_in_number) ],
      prop(a, principium_intellectivum, one_in_all_men)).
ratio(st(i, 76, 2), obj(6),
      [ si_plures_animas_dixerim_ridebo - prop(a, anima_humana, one_in_all_men),
        anima_una_maxime_quantum_ad_intellectum - if(prop(a, anima_humana, one_in_all_men), prop(a, principium_intellectivum, one_in_all_men)) ],
      prop(a, principium_intellectivum, one_in_all_men)).
ratio(st(i, 76, 2), sed_contra,
      [ causae_particulares_ad_particularia - prop(e, a_particular_cause_of_individuals, one_in_all_men),
        anima_intellectiva_causa_particularis - prop(a, principium_intellectivum, a_particular_cause_of_individuals) ],
      prop(e, principium_intellectivum, one_in_all_men)).
%   If the intellect is a part or power of the soul which is the form
%   of man: many distinct individuals cannot have one form, as they
%   cannot have one existence.
ratio(st(i, 76, 2), respondeo(1),
      [ impossibile_plurium_unam_formam - prop(e, a_power_of_the_soul_which_is_the_form_of_man, one_in_all_men),
        intellectus_pars_animae_formae_hominis - prop(a, principium_intellectivum, a_power_of_the_soul_which_is_the_form_of_man) ],
      prop(e, principium_intellectivum, one_in_all_men)).
%   However it is united to this or that man, the intellect has the
%   precedence over all that belongs to man; were it one, Socrates and
%   Plato would be one understanding man.
ratio(st(i, 76, 2), respondeo(2),
      [ si_unus_intellectus_unus_intelligens - prop(e, having_the_precedence_over_all_that_belongs_to_man, one_in_all_men),
        intellectus_principalitatem_habet - prop(a, principium_intellectivum, having_the_precedence_over_all_that_belongs_to_man) ],
      prop(e, principium_intellectivum, one_in_all_men)).
%   Ad 2: everything has unity as it has being; the soul keeps its being
%   when the body is destroyed, and so its multitude.
ratio(st(i, 76, 2), ad(2),
      [ idem_iudicium_de_multiplicatione_et_esse - prop(a, retaining_its_being_after_the_dissolution_of_the_body, retaining_its_multiplied_being_after_the_dissolution_of_the_bodies),
        anima_remanet_in_suo_esse - prop(a, principium_intellectivum, retaining_its_being_after_the_dissolution_of_the_body) ],
      prop(a, principium_intellectivum, retaining_its_multiplied_being_after_the_dissolution_of_the_bodies)).
%   Ad 3: not individuality but materiality impedes the knowledge of the
%   universal; a species abstracted from individual matter gives it.
ratio(st(i, 76, 2), ad(3),
      [ species_abstracta_cognoscitur_universale - prop(a, understanding_by_a_species_abstracted_from_individual_matter, knowing_the_universal),
        intellectus_per_speciem_abstractam - prop(a, principium_intellectivum, understanding_by_a_species_abstracted_from_individual_matter) ],
      prop(a, principium_intellectivum, knowing_the_universal)).
%   Ad 4: what is understood is in the intellect by its likeness, and
%   different knowers are likened to the same thing; so several
%   intellects understand one thing.
ratio(st(i, 76, 2), ad(4),
      [ idem_a_diversis_cognoscentibus - prop(a, understanding_a_thing_by_its_likeness, understanding_the_same_thing_as_other_intellects),
        intelligitur_secundum_similitudinem - prop(a, principium_intellectivum, understanding_a_thing_by_its_likeness) ],
      prop(a, principium_intellectivum, understanding_the_same_thing_as_other_intellects)).
ratio(st(i, 76, 2), ad(5),
      [ scientia_alia_in_discipulo_alia_in_magistro - prop(e, scientia_magistri_et_discipuli, one_in_number) ],
      prop(e, scientia_magistri_et_discipuli, one_in_number)).

%   Ad 1: the intellectual soul, like an angel, has no matter from which
%   it is, but unlike an angel it is the form of some matter; so souls
%   are many in one species by the division of matter.
solutio(st(i, 76, 2), 1, distinguo(substantia_immaterialis_non_multiplicatur, sensus(de_substantia_immateriali_quae_non_est_forma_materiae), sensus(de_anima_intellectiva_quae_est_forma_materiae))).
solutio(st(i, 76, 2), 2, nego(remota_causa_removetur_effectus)).
solutio(st(i, 76, 2), 3, nego(intellectus_meus_quoddam_individuum)).
solutio(st(i, 76, 2), 4, nego(aliud_intellectum_a_me_et_a_te)).
solutio(st(i, 76, 2), 5, nego(eadem_numero_scientia_communicatur)).
%   Ad 6: Augustine denies a plurality of souls that would not be united
%   in one notion of species.
solutio(st(i, 76, 2), 6, distinguo(si_plures_animas_dixerim_ridebo, sensus(in_una_ratione_speciei), sensus(numero))).

st_cite(substantia_immaterialis_non_multiplicatur, 'nulla enim substantia immaterialis multiplicatur secundum numerum in una specie; ... sed omnes homines sunt unius speciei', 'for an immaterial substance is not multiplied in number within one species; ... but all men are of one species').
st_cite(anima_humana_substantia_immaterialis, 'anima autem humana est substantia immaterialis, non enim est composita ex materia et forma, ut supra ostensum est', 'but the human soul is an immaterial substance; since it is not composed of matter and form as was shown above').
st_cite(remota_causa_removetur_effectus, 'remota causa, removetur effectus; si ergo secundum multiplicationem corporum multiplicarentur animae humanae, consequens videretur quod, remotis corporibus, multitudo animarum non remaneret, sed ex omnibus animabus remaneret aliquod unum solum', 'when the cause is removed, the effect is also removed; therefore, if human souls were multiplied according to the number of bodies, it follows that the bodies being removed, the number of souls would not remain; but from all the souls there would be but a single remainder').
st_cite(haereticum_unum_solum_remanere, 'quod est haereticum, periret enim differentia praemiorum et poenarum', 'this is heretical; for it would do away with the distinction of rewards and punishments').
st_cite(intellectus_meus_quoddam_individuum, 'si intellectus meus est alius ab intellectu tuo, intellectus meus est quoddam individuum, et similiter intellectus tuus; ... sed omne quod recipitur in aliquo, est in eo per modum recipientis; ergo species rerum in intellectu meo et tuo reciperentur individualiter', 'if my intellect is distinct from your intellect, my intellect is an individual, and so is yours; ... now whatever is received into anything must be received according to the condition of the receiver; therefore the species of things would be received individually into my intellect, and also into yours').
st_cite(intellectus_cognoscitivus_universalium, 'quod est contra rationem intellectus, qui est cognoscitivus universalium', 'which is contrary to the nature of the intellect which knows universals').
st_cite(aliud_intellectum_a_me_et_a_te, 'intellectum est in intellectu intelligente; si ergo intellectus meus est alius ab intellectu tuo, oportet quod aliud sit intellectum a me, et aliud sit intellectum a te; et ita erit individualiter numeratum, et intellectum in potentia tantum', 'the thing understood is in the intellect which understands; if, therefore, my intellect is distinct from yours, what is understood by me must be distinct from what is understood by you; and consequently it will be reckoned as something individual, and be only potentially something understood').
st_cite(contra_rationem_intellectus_individuale, 'quod est contra rationem intellectus, quia sic non videretur distingui intellectus a virtute imaginativa', 'but this is contrary to the nature of the intellect; for then the intellect would seem not to be distinct from the imagination').
st_cite(non_nisi_unus_intellectus_utriusque, 'quod esse non potest, nisi sit unus intellectus utriusque', 'which cannot be, unless there is one intellect in both').
st_cite(eadem_numero_scientia_communicatur, 'non potest dici quod scientia magistri generet scientiam in discipulo, quia sic etiam scientia esset forma activa, sicut calor; ... videtur ergo quod eadem numero scientia quae est in magistro, communicetur discipulo', 'it cannot be said that the master\'s knowledge begets knowledge in the disciple, because then also knowledge would be an active form, such as heat is; ... it seems, therefore, that the same individual knowledge which is in the master is communicated to the disciple').
st_cite(si_plures_animas_dixerim_ridebo, 'Augustinus dicit, in libro de quantitate animae, si plures tantum animas humanas dixerim, ipse me ridebo', 'Augustine (De Quant. Animae xxxii) says: "If I were to say that there are many human souls, I should laugh at myself"').
st_cite(anima_una_maxime_quantum_ad_intellectum, 'sed maxime videtur anima esse una quantum ad intellectum', 'but the soul seems to be one chiefly on account of the intellect').
st_cite(causae_particulares_ad_particularia, 'philosophus dicit, in II Physic., quod sicut se habent causae universales ad universalia, ita se habent causae particulares ad particularia; sed impossibile est quod una anima secundum speciem, sit diversorum animalium secundum speciem', 'the Philosopher says (Phys. ii, 3) that the relation of universal causes to universals is like the relation of particular causes to individuals; but it is impossible that a soul, one in species, should belong to animals of different species').
st_cite(anima_intellectiva_causa_particularis, 'ergo impossibile est quod anima intellectiva una numero, sit diversorum secundum numerum', 'therefore it is impossible that one individual intellectual soul should belong to several individuals').
st_cite(impossibile_plurium_unam_formam, 'impossibile est enim plurium numero diversorum esse unam formam, sicut impossibile est quod eorum sit unum esse, nam forma est essendi principium', 'for it is impossible for many distinct individuals to have one form, as it is impossible for them to have one existence, for the form is the principle of existence').
st_cite(intellectus_pars_animae_formae_hominis, 'si, secundum sententiam Aristotelis, intellectus ponatur pars, seu potentia, animae quae est hominis forma', 'if, according to the opinion of Aristotle, it is supposed that the intellect is a part or a power of the soul which is the form of man').
st_cite(si_unus_intellectus_unus_intelligens, 'si vero intellectus est unus, quantumcumque diversificentur alia quibus omnibus intellectus utitur quasi instrumentis, nullo modo Socrates et Plato poterunt dici nisi unus intelligens', 'but if there is one intellect, no matter how diverse may be all those things of which the intellect makes use as instruments, in no way is it possible to say that Socrates and Plato are otherwise than one understanding man').
st_cite(intellectus_principalitatem_habet, 'qualitercumque intellectus seu uniatur seu copuletur huic vel illi homini, intellectus inter cetera quae ad hominem pertinent, principalitatem habet, obediunt enim vires sensitivae intellectui, et ei deserviunt', 'no matter how the intellect is united or coupled to this or that man, the intellect has the precedence of all the other things which appertain to man; for the sensitive powers obey the intellect, and are at its service').
st_cite(idem_iudicium_de_multiplicatione_et_esse, 'unumquodque hoc modo habet unitatem, quo habet esse, et per consequens idem est iudicium de multiplicatione rei, et de esse ipsius', 'everything has unity in the same way that it has being; consequently we must judge of the multiplicity of a thing as we judge of its being').
st_cite(anima_remanet_in_suo_esse, 'manifestum est autem quod anima intellectualis, secundum suum esse, unitur corpori ut forma; et tamen, destructo corpore, remanet anima intellectualis in suo esse', 'now it is clear that the intellectual soul, by virtue of its very being, is united to the body as its form; yet, after the dissolution of the body, the intellectual soul retains its own being').
st_cite(species_abstracta_cognoscitur_universale, 'si vero species sit abstracta a conditionibus materiae individualis, erit similitudo naturae absque iis quae ipsam distinguunt et multiplicant, et ita cognoscetur universale', 'but if the species be abstracted from the conditions of individual matter, there will be a likeness of the nature without those things which make it distinct and multiplied; thus there will be knowledge of the universal').
st_cite(intellectus_per_speciem_abstractam, 'individuatio intelligentis, aut speciei per quam intelligit, non excludit intelligentiam universalium; ... sed materialitas cognoscentis et speciei per quam cognoscitur, universalis cognitionem impedit', 'individuality of the intelligent being, or of the species whereby it understands, does not exclude the understanding of universals; ... but the materiality of the knower, and of the species whereby it knows, impedes the knowledge of the universal').
st_cite(idem_a_diversis_cognoscentibus, 'et quia cognitio fit secundum assimilationem cognoscentis ad rem cognitam, sequitur quod idem a diversis cognoscentibus cognosci contingit; ... et similiter plures intellectus intelligunt unam rem intellectam', 'and since knowledge is begotten according to the assimilation of the knower to the thing known, it follows that the same thing may happen to be known by several knowers; ... in the same way several intellects understand one object understood').
st_cite(intelligitur_secundum_similitudinem, 'id enim quod intelligitur non est in intellectu secundum se, sed secundum suam similitudinem; ... et tamen lapis est id quod intelligitur, non autem species lapidis', 'for what is understood is in the intellect, not according to its own nature, but according to its likeness; ... yet it is the stone which is understood, not the likeness of the stone').
st_cite(scientia_alia_in_discipulo_alia_in_magistro, 'scientia alia est in discipulo, et alia in magistro', 'one knowledge exists in the disciple and another in the master').

%   ================================================================
%   a.3  Utrum praeter animam intellectivam sint in homine aliae animae
%        per essentiam differentes.

conclusio(st(i, 76, 3), prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).

ratio(st(i, 76, 3), obj(1),
      [ corruptibile_et_incorruptibile_non_unius_substantiae - prop(e, incorruptible, one_in_essence_with_the_sensitive_and_nutritive_soul),
        anima_intellectiva_incorruptibilis - prop(a, anima_humana, incorruptible) ],
      prop(e, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
ratio(st(i, 76, 3), obj(2),
      [ non_erit_eiusdem_generis_anima_sensitiva - if(prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul), prop(e, man, of_one_genus_with_the_other_animals)),
        animal_genus_commune - prop(a, man, of_one_genus_with_the_other_animals) ],
      prop(e, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
ratio(st(i, 76, 3), obj(3),
      [ non_posset_si_eadem_essentia - if(prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul), prop(e, embryo, an_animal_before_it_is_a_man)),
        embryo_prius_animal_quam_homo - prop(a, embryo, an_animal_before_it_is_a_man) ],
      prop(e, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
ratio(st(i, 76, 3), obj(4),
      [ quod_praesupponit_ut_suppositum_non_idem - prop(e, presupposing_the_sensitive_soul_as_a_material_subject, one_in_essence_with_the_sensitive_and_nutritive_soul),
        intellectiva_ut_forma_ad_animatum_sensitiva - prop(a, anima_humana, presupposing_the_sensitive_soul_as_a_material_subject) ],
      prop(e, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
ratio(st(i, 76, 3), sed_contra,
      [ unam_et_eandem_animam_in_homine - prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul) ],
      prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
%   If the soul is united to the body as its form: first, nothing is
%   simply one except by one form, by which it has existence.
ratio(st(i, 76, 3), respondeo(1),
      [ nihil_simpliciter_unum_nisi_per_formam_unam - prop(a, the_form_by_which_man_is_absolutely_one, one_in_essence_with_the_sensitive_and_nutritive_soul),
        anima_forma_qua_homo_unum - prop(a, anima_humana, the_form_by_which_man_is_absolutely_one) ],
      prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
%   Secondly, from predication: animal is said of man essentially, and
%   man is not in the definition of animal.
ratio(st(i, 76, 3), respondeo(2),
      [ eadem_forma_animal_et_homo - prop(a, the_form_by_which_man_is_really_the_thing_which_is_an_animal, one_in_essence_with_the_sensitive_and_nutritive_soul),
        animal_per_se_praedicatur_de_homine - prop(a, anima_humana, the_form_by_which_man_is_really_the_thing_which_is_an_animal) ],
      prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
%   Thirdly, one operation of the soul, when intense, impedes another.
ratio(st(i, 76, 3), respondeo(3),
      [ una_operatio_intensa_impedit_aliam - prop(a, a_principle_one_of_whose_operations_impedes_another_when_intense, one_in_essence_with_the_sensitive_and_nutritive_soul),
        anima_principium_operationum_impedientium - prop(a, anima_humana, a_principle_one_of_whose_operations_impedes_another_when_intense) ],
      prop(a, anima_humana, one_in_essence_with_the_sensitive_and_nutritive_soul)).
%   Ad 2: not forms but composites are in a genus, and man is
%   corruptible like the other animals.
ratio(st(i, 76, 3), ad(2),
      [ differentia_ex_parte_formarum_non_facit_genus - prop(a, a_composite_corruptible_like_the_other_animals, of_one_genus_with_the_other_animals),
        homo_corruptibilis_sicut_alia_animalia - prop(a, man, a_composite_corruptible_like_the_other_animals) ],
      prop(a, man, of_one_genus_with_the_other_animals)).
%   Ad 3: the embryo first has a soul which is sensitive only; this is
%   removed, and a more perfect soul comes, both sensitive and
%   intellectual.
ratio(st(i, 76, 3), ad(3),
      [ habens_animam_sensitivam_tantum_animal - prop(a, having_first_a_soul_which_is_sensitive_only, an_animal_before_it_is_a_man),
        embryo_prius_habet_animam_sensitivam - prop(a, embryo, having_first_a_soul_which_is_sensitive_only) ],
      prop(a, embryo, an_animal_before_it_is_a_man)).

%   Ad 1: the sensitive soul is incorruptible not as sensitive but as
%   intellectual; when sensitive only, it is corruptible.
solutio(st(i, 76, 3), 1, distinguo(corruptibile_et_incorruptibile_non_unius_substantiae, sensus(de_anima_quae_est_sensitiva_tantum), sensus(de_anima_quae_cum_sensitivo_intellectivum_habet))).
solutio(st(i, 76, 3), 2, nego(non_erit_eiusdem_generis_anima_sensitiva)).
solutio(st(i, 76, 3), 3, nego(non_posset_si_eadem_essentia)).
%   Ad 4: reason can consider separately what belongs to the sensitive
%   power, as imperfect and material, and form from it the genus; the
%   diversity is of logical notions, not of natural things.
solutio(st(i, 76, 3), 4, distinguo(intellectiva_ut_forma_ad_animatum_sensitiva, sensus(secundum_considerationem_rationis), sensus(secundum_rem_naturalem))).

st_cite(corruptibile_et_incorruptibile_non_unius_substantiae, 'corruptibile enim et incorruptibile non sunt unius substantiae; ... aliae vero animae, scilicet sensitiva et nutritiva, sunt corruptibiles', 'for corruptible and incorruptible are not of the same substance; ... whereas the other souls, as the sensitive and the nutritive, are corruptible').
st_cite(anima_intellectiva_incorruptibilis, 'sed anima intellectiva est incorruptibilis', 'but the intellectual soul is incorruptible').
st_cite(non_erit_eiusdem_generis_anima_sensitiva, 'corruptibile et incorruptibile differunt secundum genus; ... si igitur in homine sit incorruptibilis, non erit eiusdem generis anima sensitiva in homine et bruto; animal autem dicitur ex eo quod habet animam sensitivam; neque ergo animal erit unum genus commune hominis et aliorum animalium', '"corruptible and incorruptible differ generically"; ... if, therefore, in man it be incorruptible, the sensitive soul in man and brute animals will not be of the same "genus"; now an animal is so called from its having a sensitive soul; and, therefore, "animal" will not be one genus common to man and other animals').
st_cite(animal_genus_commune, '(implicitum:) animal est genus commune hominis et aliorum animalium; aliter enim sequeretur quod est inconveniens', '(implicit:) "animal" is one genus common to man and other animals; otherwise what is absurd would follow').
st_cite(non_posset_si_eadem_essentia, 'sed hoc esse non posset, si esset eadem essentia animae sensitivae et intellectivae, est enim animal per animam sensitivam, homo vero per animam intellectivam', 'but this could not be, if the essence of the sensitive and of the intellectual soul were the same; for it is an animal by its sensitive soul, and a man by its intellectual soul').
st_cite(embryo_prius_animal_quam_homo, 'philosophus dicit, in libro de Generat. Animal., quod embryo prius est animal quam homo', 'the Philosopher says (De Gener. Animal. ii, 3) that the embryo is an animal before it is a man').
st_cite(quod_praesupponit_ut_suppositum_non_idem, '(implicitum:) quod praesupponit aliud sicut materiale suppositum, non est idem per essentiam cum eo', '(implicit:) what presupposes another as a material subject is not essentially the same as it').
st_cite(intellectiva_ut_forma_ad_animatum_sensitiva, 'rationale, quod est differentia constitutiva hominis, sumitur ab anima intellectiva; animal vero dicitur ex hoc quod habet corpus animatum anima sensitiva; anima ergo intellectiva comparatur ad corpus animatum anima sensitiva, sicut forma ad materiam', '"rational," which is the difference constituting man, is taken from the intellectual soul; while he is called "animal" by reason of his having a body animated by a sensitive soul; therefore the intellectual soul may be compared to the body animated by a sensitive soul, as form to matter').
st_cite(unam_et_eandem_animam_in_homine, 'sed dicimus unam et eandem esse animam in homine, quae et corpus sua societate vivificat, et semetipsam sua ratione disponit', 'but we say that it is one and the same soul in man, that both gives life to the body by being united to it, and orders itself by its own reasoning').
st_cite(nihil_simpliciter_unum_nisi_per_formam_unam, 'nihil enim est simpliciter unum nisi per formam unam, per quam habet res esse, ab eodem enim habet res quod sit ens et quod sit una; ... si igitur homo ab alia forma haberet quod sit vivum, ... et ab alia quod sit homo, ... sequeretur quod homo non esset unum simpliciter', 'for nothing is absolutely one except by one form, by which a thing has existence: because a thing has from the same source both existence and unity; ... if, therefore, man were \'living\' by one form, ... and "man" by another form, ... it would follow that man is not absolutely one').
st_cite(anima_forma_qua_homo_unum, 'quia magis anima continet corpus, et facit ipsum esse unum, quam e converso', 'because rather does the soul contain the body and make it one, than the reverse').
st_cite(eadem_forma_animal_et_homo, 'ergo oportet eandem formam esse per quam aliquid est animal, et per quam aliquid est homo, alioquin homo non vere esset id quod est animal', 'therefore of necessity by the same form a thing is animal and man; otherwise man would not really be the thing which is an animal').
st_cite(animal_per_se_praedicatur_de_homine, 'quia animal per se de homine praedicatur, non per accidens; homo autem non ponitur in definitione animalis, sed e converso', 'because "animal" is predicated of man essentially and not accidentally; and man is not part of the definition of an animal, but the other way about').
st_cite(una_operatio_intensa_impedit_aliam, 'una operatio animae, cum fuerit intensa, impedit aliam; quod nullo modo contingeret, nisi principium actionum esset per essentiam unum', 'when one operation of the soul is intense it impedes another, which could never be the case unless the principle of action were essentially one').
st_cite(anima_principium_operationum_impedientium, '(implicitum:) anima humana est principium operationum quarum una, cum fuerit intensa, impedit aliam', '(implicit:) the human soul is the principle of operations one of which, when intense, impedes another').
st_cite(differentia_ex_parte_formarum_non_facit_genus, 'formae non collocantur in genere vel in specie, sed composita; ... unde differentia secundum corruptibile et incorruptibile, quae est ex parte formarum, non facit hominem secundum genus ab aliis animalibus differre', 'not forms, but composites, are classified either generically or specifically; ... and so the difference of corruptible and incorruptible which is on the part of the forms does not involve a generic difference between man and the other animals').
st_cite(homo_corruptibilis_sicut_alia_animalia, 'homo autem corruptibilis est, sicut et alia animalia', 'now man is corruptible like other animals').
st_cite(habens_animam_sensitivam_tantum_animal, '(implicitum:) quod habet animam sensitivam tantum, est animal antequam sit homo', '(implicit:) what has a soul which is merely sensitive is an animal before it is a man').
st_cite(embryo_prius_habet_animam_sensitivam, 'prius embryo habet animam quae est sensitiva tantum; qua abiecta, advenit perfectior anima, quae est simul sensitiva et intellectiva', 'the embryo has first of all a soul which is merely sensitive, and when this is removed, it is supplanted by a more perfect soul, which is both sensitive and intellectual').

%   ================================================================
%   a.4  Utrum in homine sit alia forma praeter animam intellectivam.

conclusio(st(i, 76, 4), prop(a, anima_humana, the_only_substantial_form_in_man)).

ratio(st(i, 76, 4), obj(1),
      [ anima_actus_corporis_habentis_formam - prop(a, anima_humana, the_act_of_a_body_which_has_a_substantial_form_by_which_it_is_a_body),
        actus_corporis_formati_non_sola_forma - prop(e, the_act_of_a_body_which_has_a_substantial_form_by_which_it_is_a_body, the_only_substantial_form_in_man) ],
      prop(e, anima_humana, the_only_substantial_form_in_man)).
ratio(st(i, 76, 4), obj(2),
      [ pars_movens_anima - prop(a, anima_humana, the_moving_part_of_what_moves_itself),
        alia_pars_mota_per_aliam_formam - prop(e, the_moving_part_of_what_moves_itself, the_only_substantial_form_in_man) ],
      prop(e, anima_humana, the_only_substantial_form_in_man)).
ratio(st(i, 76, 4), obj(3),
      [ quae_immediate_inhaerent_imperfectissimae - prop(a, inhering_immediately_in_primary_matter, among_the_most_imperfect_forms),
        anima_rationalis_non_imperfectissima - prop(e, anima_humana, among_the_most_imperfect_forms),
        sola_forma_inhaeret_immediate - prop(a, the_only_substantial_form_in_man, inhering_immediately_in_primary_matter) ],
      prop(e, anima_humana, the_only_substantial_form_in_man)).
ratio(st(i, 76, 4), obj(4),
      [ formae_elementorum_remanent_in_mixto - prop(a, corpus_humanum, a_mixed_body_in_which_the_substantial_forms_of_the_elements_remain),
        ergo_aliae_formae_in_corpore_humano - if(prop(a, corpus_humanum, a_mixed_body_in_which_the_substantial_forms_of_the_elements_remain), prop(e, anima_humana, the_only_substantial_form_in_man)) ],
      prop(e, anima_humana, the_only_substantial_form_in_man)).
ratio(st(i, 76, 4), sed_contra,
      [ unius_rei_una_forma_substantialis - prop(a, the_substantial_form_of_man, the_only_substantial_form_in_man),
        anima_forma_substantialis_hominis - prop(a, anima_humana, the_substantial_form_of_man) ],
      prop(a, anima_humana, the_only_substantial_form_in_man)).
%   The substantial form gives being simply; if another substantial form
%   pre-existed in matter, the soul would not give being simply, nor
%   would its coming be simple generation.
ratio(st(i, 76, 4), respondeo,
      [ si_praeexisteret_alia_forma_non_daret_esse_simpliciter - prop(a, giving_being_simply_to_man, the_only_substantial_form_in_man),
        forma_substantialis_dat_esse_simpliciter - prop(a, anima_humana, giving_being_simply_to_man) ],
      prop(a, anima_humana, the_only_substantial_form_in_man)).
%   Ad 1: the soul is the act of a physical organic body in such a way
%   that by the soul it is a body, organic, and having life potentially.
ratio(st(i, 76, 4), ad(1),
      [ per_animam_est_corpus - prop(e, that_by_which_the_body_is_a_body_and_organic_and_has_life_potentially, the_act_of_a_body_which_has_a_substantial_form_by_which_it_is_a_body),
        anima_qua_corpus_est_organicum - prop(a, anima_humana, that_by_which_the_body_is_a_body_and_organic_and_has_life_potentially) ],
      prop(e, anima_humana, the_act_of_a_body_which_has_a_substantial_form_by_which_it_is_a_body)).
%   Ad 3: the form that gives matter the first, second and third degree
%   of perfection is the most perfect, and yet immediate to matter.
ratio(st(i, 76, 4), ad(3),
      [ forma_dans_omnes_gradus_perfectissima - prop(e, giving_matter_every_degree_of_perfection, among_the_most_imperfect_forms),
        anima_dat_omnes_gradus - prop(a, anima_humana, giving_matter_every_degree_of_perfection),
        et_tamen_materiae_immediata - prop(a, anima_humana, inhering_immediately_in_primary_matter) ],
      prop(e, anima_humana, among_the_most_imperfect_forms)).

solutio(st(i, 76, 4), 1, nego(anima_actus_corporis_habentis_formam)).
%   Ad 2: the soul moves the body not by its being, as its form, but by
%   its motive power; so by its motive power it is the part which moves,
%   and the animate body the part moved.
solutio(st(i, 76, 4), 2, distinguo(pars_movens_anima, sensus(secundum_vim_motivam), sensus(secundum_esse_suum_ut_forma_corporis))).
solutio(st(i, 76, 4), 3, nego(quae_immediate_inhaerent_imperfectissimae)).
%   Ad 4: the forms of the elements remain in the mixed body not
%   actually but virtually, in their proper qualities.
solutio(st(i, 76, 4), 4, distinguo(formae_elementorum_remanent_in_mixto, sensus(non_actu_sed_virtute), sensus(actu_et_integrae))).

st_cite(anima_actus_corporis_habentis_formam, 'dicit enim philosophus, in II de anima, quod anima est actus corporis physici potentia vitam habentis; ... sed corpus habet aliquam formam substantialem per quam est corpus', 'for the Philosopher says (De Anima ii, 1), that "the soul is the act of a physical body which has life potentially"; ... but the body has a substantial form by which it is a body').
st_cite(actus_corporis_formati_non_sola_forma, '(implicitum:) actus corporis quod iam habet formam substantialem per quam est corpus, non est sola forma substantialis in homine', '(implicit:) the act of a body which already has a substantial form by which it is a body is not the only substantial form in man').
st_cite(pars_movens_anima, 'omne autem movens seipsum dividitur in duas partes, quarum una est movens, et alia est mota, ut probatur in VIII Physic.; pars autem movens est anima', 'now everything that moves itself is divided into two parts, of which one moves, and the other is moved, as the Philosopher proves (Phys. viii, 5); but the part which moves is the soul').
st_cite(alia_pars_mota_per_aliam_formam, 'ergo oportet quod alia pars sit talis quae possit esse mota; sed materia prima non potest moveri, ... quinimmo omne quod movetur est corpus', 'therefore the other part must be such that it can be moved; but primary matter cannot be moved, ... indeed everything that is moved is a body').
st_cite(quae_immediate_inhaerent_imperfectissimae, 'ordo in formis attenditur secundum habitudinem ad materiam primam, prius enim et posterius dicitur per comparationem ad aliquod principium', 'the order of forms depends on their relation to primary matter; for "before" and "after" apply by comparison to some beginning').
st_cite(anima_rationalis_non_imperfectissima, '(implicitum:) anima rationalis non est in ordine imperfectissimarum formarum; aliter enim sequeretur quod est inconveniens', '(implicit:) the rational soul does not rank among the most imperfect forms; otherwise what is absurd would follow').
st_cite(sola_forma_inhaeret_immediate, 'si ergo non esset in homine alia forma substantialis praeter animam rationalem, sed immediate materiae primae inhaereret; sequeretur quod esset in ordine imperfectissimarum formarum, quae immediate inhaerent materiae', 'therefore if there were not in man some other substantial form besides the rational soul, and if this were to inhere immediately to primary matter; it would follow that it ranks among the most imperfect forms which inhere to matter immediately').
st_cite(formae_elementorum_remanent_in_mixto, 'corpus humanum est corpus mixtum; mixtio autem non fit secundum materiam tantum, quia tunc esset corruptio sola; oportet ergo quod remaneant formae elementorum in corpore mixto, quae sunt formae substantiales', 'the human body is a mixed body; now mingling does not result from matter alone; for then we should have mere corruption; therefore the forms of the elements must remain in a mixed body; and these are substantial forms').
st_cite(ergo_aliae_formae_in_corpore_humano, '(implicitum:) si in corpore humano remanent formae substantiales elementorum, non est anima intellectiva sola forma substantialis in homine', '(implicit:) if the substantial forms of the elements remain in the human body, the intellectual soul is not the only substantial form in man').
st_cite(unius_rei_una_forma_substantialis, 'unius rei est unum esse substantiale; sed forma substantialis dat esse substantiale; ergo unius rei est una tantum forma substantialis', 'of one thing there is but one substantial being; but the substantial form gives substantial being; therefore of one thing there is but one substantial form').
st_cite(anima_forma_substantialis_hominis, 'anima autem est forma substantialis hominis', 'but the soul is the substantial form of man').
st_cite(si_praeexisteret_alia_forma_non_daret_esse_simpliciter, 'si igitur ita esset, quod praeter animam intellectivam praeexisteret quaecumque alia forma substantialis in materia, per quam subiectum animae esset ens actu; sequeretur quod anima non daret esse simpliciter; et per consequens quod non esset forma substantialis', 'therefore, if besides the intellectual soul there pre-existed in matter another substantial form by which the subject of the soul were made an actual being, it would follow that the soul does not give being simply; and consequently that it is not the substantial form').
st_cite(forma_substantialis_dat_esse_simpliciter, 'forma autem substantialis dat esse simpliciter, et ideo per eius adventum dicitur aliquid simpliciter generari', 'now the substantial form gives being simply; therefore by its coming a thing is said to be generated simply').
st_cite(per_animam_est_corpus, 'unde manifestum est quod in eo cuius anima dicitur actus, etiam anima includitur', 'whence it is clear that when the soul is called the act, the soul itself is included').
st_cite(anima_qua_corpus_est_organicum, 'et similiter dicitur quod anima est actus corporis etc., quia per animam et est corpus, et est organicum, et est potentia vitam habens', 'in like manner, the soul is said to be the "act of a body," etc., because by the soul it is a body, and is organic, and has life potentially').
st_cite(forma_dans_omnes_gradus_perfectissima, 'forma ergo quae dat solum primum gradum perfectionis materiae, est imperfectissima, sed forma quae dat primum et secundum, et tertium, et sic deinceps, est perfectissima', 'therefore that form which gives matter only the first degree of perfection is the most imperfect; while that form which gives the first, second, and third degree, and so on, is the most perfect').
st_cite(anima_dat_omnes_gradus, 'in materia considerantur diversi gradus perfectionis, sicut esse, vivere sentire et intelligere', 'we observe in matter various degrees of perfection, as existence, living, sensing, and understanding').
st_cite(et_tamen_materiae_immediata, 'et tamen materiae immediata', 'and yet it inheres to matter immediately').

%   ================================================================
%   a.5  Utrum anima intellectiva convenienter tali corpori uniatur.

conclusio(st(i, 76, 5), prop(a, anima_humana, fittingly_united_to_such_a_body)).

ratio(st(i, 76, 5), obj(1),
      [ materia_proportionata_formae - prop(e, incorruptible, fittingly_united_to_such_a_body),
        anima_intellectiva_forma_incorruptibilis - prop(a, anima_humana, incorruptible) ],
      prop(e, anima_humana, fittingly_united_to_such_a_body)).
ratio(st(i, 76, 5), obj(2),
      [ anima_deberet_subtilissimo_corpori_uniri - prop(a, fittingly_united_to_such_a_body, united_to_a_most_subtle_body),
        anima_unitur_corpori_mixto - prop(e, anima_humana, united_to_a_most_subtle_body) ],
      prop(e, anima_humana, fittingly_united_to_such_a_body)).
ratio(st(i, 76, 5), obj(3),
      [ ab_una_forma_non_diversae_species - prop(e, one_form, united_to_a_body_composed_of_parts_of_various_species),
        anima_intellectiva_una_forma - prop(a, anima_humana, one_form),
        tale_corpus_ex_partibus_dissimilium_specierum - prop(a, fittingly_united_to_such_a_body, united_to_a_body_composed_of_parts_of_various_species) ],
      prop(e, anima_humana, fittingly_united_to_such_a_body)).
ratio(st(i, 76, 5), obj(4),
      [ perfectioris_formae_perfectius_susceptibile - prop(a, fittingly_united_to_such_a_body, united_to_a_body_naturally_provided_with_covering_and_arms),
        corpus_hominis_talibus_auxiliis_privatum - prop(e, anima_humana, united_to_a_body_naturally_provided_with_covering_and_arms) ],
      prop(e, anima_humana, fittingly_united_to_such_a_body)).
ratio(st(i, 76, 5), sed_contra,
      [ actus_corporis_organici_convenienter_unitur - prop(a, the_act_of_a_physical_organic_body_having_life_potentially, fittingly_united_to_such_a_body),
        anima_actus_corporis_physici_organici - prop(a, anima_humana, the_act_of_a_physical_organic_body_having_life_potentially) ],
      prop(a, anima_humana, fittingly_united_to_such_a_body)).
%   Matter is for the form; the intellectual soul, lowest among
%   intellectual substances, has to gather truth through the senses,
%   which need an organ, and touch an organ of equable complexion.
ratio(st(i, 76, 5), respondeo,
      [ oportuit_corpus_conveniens_organum_sensus - prop(a, having_to_gather_knowledge_from_individual_things_by_way_of_the_senses, fittingly_united_to_such_a_body),
        anima_colligit_veritatem_per_sensum - prop(a, anima_humana, having_to_gather_knowledge_from_individual_things_by_way_of_the_senses) ],
      prop(a, anima_humana, fittingly_united_to_such_a_body)).
%   Ad 2: the body is owed to the soul not for understanding but for the
%   sensitive power, which needs an organ of equable temperament; not a
%   simple element, nor a body in which fire is in excess.
ratio(st(i, 76, 5), ad(2),
      [ corpus_propter_sensitivam_virtutem - prop(e, anima_humana, united_to_a_most_subtle_body),
        oportuit_tali_corpori_uniri - prop(a, anima_humana, fittingly_united_to_such_a_body) ],
      prop(o, fittingly_united_to_such_a_body, united_to_a_most_subtle_body)).
%   Ad 3: the parts of an animal are not of various species but of
%   various dispositions, which the soul, one in essence and manifold in
%   power, needs for its various operations.
ratio(st(i, 76, 5), ad(3),
      [ partes_non_diversarum_specierum - prop(e, anima_humana, united_to_a_body_composed_of_parts_of_various_species),
        hoc_competit_animae_intellectivae - prop(a, anima_humana, fittingly_united_to_such_a_body) ],
      prop(o, fittingly_united_to_such_a_body, united_to_a_body_composed_of_parts_of_various_species)).
%   Ad 4: the intellectual soul has a power extending to the infinite,
%   and could not be limited to fixed means; instead, man has reason and
%   hands, the organs of organs.
ratio(st(i, 76, 5), ad(4),
      [ non_potuerunt_determinari_auxilia - prop(e, anima_humana, united_to_a_body_naturally_provided_with_covering_and_arms),
        loco_horum_ratio_et_manus - prop(a, anima_humana, fittingly_united_to_such_a_body) ],
      prop(o, fittingly_united_to_such_a_body, united_to_a_body_naturally_provided_with_covering_and_arms)).

%   Ad 1: in matter one condition is chosen as suitable to the form,
%   another follows from the necessity of the matter, as rust in the
%   iron of a saw; corruptibility is of the second kind.
solutio(st(i, 76, 5), 1, distinguo(materia_proportionata_formae, sensus(quantum_ad_conditionem_quae_eligitur_ut_sit_conveniens_formae), sensus(quantum_ad_conditionem_quae_ex_necessitate_materiae_consequitur))).
solutio(st(i, 76, 5), 2, nego(anima_deberet_subtilissimo_corpori_uniri)).
solutio(st(i, 76, 5), 3, nego(tale_corpus_ex_partibus_dissimilium_specierum)).
solutio(st(i, 76, 5), 4, nego(perfectioris_formae_perfectius_susceptibile)).

st_cite(materia_proportionata_formae, 'materia enim debet esse proportionata formae; ... non ergo convenienter unitur corpori corruptibili', 'for matter must be proportionate to the form; ... therefore it is not properly united to a corruptible body').
st_cite(anima_intellectiva_forma_incorruptibilis, 'sed anima intellectiva est forma incorruptibilis', 'but the intellectual soul is incorruptible').
st_cite(anima_deberet_subtilissimo_corpori_uniri, 'anima intellectiva est forma maxime immaterialis; ... sed quanto corpus est subtilius, tanto minus habet de materia; ergo anima deberet subtilissimo corpori uniri, puta igni', 'the intellectual soul is a perfectly immaterial form; ... but the more subtle is the body, the less has it of matter; therefore the soul should be united to a most subtle body, to fire, for instance').
st_cite(anima_unitur_corpori_mixto, '(implicitum:) anima intellectiva unitur corpori mixto, et terrestri magis, non subtilissimo', '(implicit:) the intellectual soul is united to a mixed body, still more to a terrestrial body, not to a most subtle one').
st_cite(ab_una_forma_non_diversae_species, 'cum forma sit principium speciei, ab una forma non proveniunt diversae species', 'since the form is the principle of the species, one form cannot produce a variety of species').
st_cite(anima_intellectiva_una_forma, 'sed anima intellectiva est una forma', 'but the intellectual soul is one form').
st_cite(tale_corpus_ex_partibus_dissimilium_specierum, '(implicitum:) corpus cui anima intellectiva unitur, componitur ex partibus dissimilium specierum', '(implicit:) the body to which the intellectual soul is united is composed of parts belonging to various species').
st_cite(perfectioris_formae_perfectius_susceptibile, 'perfectioris formae debet esse perfectius susceptibile; sed anima intellectiva est perfectissima animarum', 'what is susceptible of a more perfect form should itself be more perfect; but the intellectual soul is the most perfect of souls').
st_cite(corpus_hominis_talibus_auxiliis_privatum, 'cum igitur aliorum animalium corpora habeant naturaliter insita tegumenta, ... habeant etiam arma naturaliter sibi data, ... videtur quod anima intellectiva non debuerit uniri corpori imperfecto tanquam talibus auxiliis privato', 'therefore since the bodies of other animals are naturally provided with a covering, ... and are, moreover, naturally provided with arms, ... it seems that the intellectual soul should not have been united to a body which is imperfect as being deprived of the above means of protection').
st_cite(actus_corporis_organici_convenienter_unitur, '(implicitum:) quod est actus corporis physici organici potentia vitam habentis, convenienter tali corpori unitur', '(implicit:) what is the act of a physical organic body having life potentially is fittingly united to such a body').
st_cite(anima_actus_corporis_physici_organici, 'philosophus, in II de anima, quod anima est actus corporis physici organici potentia vitam habentis', 'the Philosopher says (De Anima ii, 1), that "the soul is the act of a physical organic body having life potentially"').
st_cite(oportuit_corpus_conveniens_organum_sensus, 'oportuit igitur animam intellectivam tali corpori uniri, quod possit esse conveniens organum sensus; ... unde oportuit corpus cui unitur anima intellectiva, esse corpus mixtum, inter omnia alia magis reductum ad aequalitatem complexionis', 'therefore it behooved the intellectual soul to be united to a body fitted to be a convenient organ of sense; ... therefore the body to which the intellectual soul is united should be a mixed body, above others reduced to the most equable complexion').
st_cite(anima_colligit_veritatem_per_sensum, 'anima autem intellectiva, ... secundum naturae ordinem, infimum gradum in substantiis intellectualibus tenet; intantum quod non habet naturaliter sibi inditam notitiam veritatis, sicut Angeli, sed oportet quod eam colligat ex rebus divisibilibus per viam sensus', 'now the intellectual soul, ... in the order of nature, holds the lowest place among intellectual substances; inasmuch as it is not naturally gifted with the knowledge of truth, as the angels are; but has to gather knowledge from individual things by way of the senses').
st_cite(corpus_propter_sensitivam_virtutem, 'animae intellectivae non debetur corpus propter ipsam intellectualem operationem secundum se; sed propter sensitivam virtutem, quae requirit organum aequaliter complexionatum', 'a body is not necessary to the intellectual soul by reason of its intellectual operation considered as such; but on account of the sensitive power, which requires an organ of equable temperament').
st_cite(oportuit_tali_corpori_uniri, 'et ideo oportuit animam intellectivam tali corpori uniri, et non simplici elemento, vel corpori mixto in quo excederet ignis secundum quantitatem', 'therefore the intellectual soul had to be united to such a body, and not to a simple element, or to a mixed body, in which fire was in excess').
st_cite(partes_non_diversarum_specierum, 'partes animalis, ut oculus, manus, caro et os, et huiusmodi, non sunt in specie, sed totum, et ideo non potest dici, proprie loquendo, quod sint diversarum specierum, sed quod sint diversarum dispositionum', 'the parts of an animal, for instance, the eye, hand, flesh, and bones, and so forth, do not make the species; but the whole does, and therefore, properly speaking, we cannot say that these are of different species, but that they are of various dispositions').
st_cite(hoc_competit_animae_intellectivae, 'et hoc competit animae intellectivae, quae quamvis sit una secundum essentiam, tamen propter sui perfectionem est multiplex in virtute', 'this is suitable to the intellectual soul, which, although it be one in its essence, yet on account of its perfection, is manifold in power').
st_cite(non_potuerunt_determinari_auxilia, 'anima intellectiva, quia est universalium comprehensiva, habet virtutem ad infinita; et ideo non potuerunt sibi determinari a natura vel determinatae existimationes naturales, vel etiam determinata auxilia vel defensionum vel tegumentorum', 'the intellectual soul as comprehending universals, has a power extending to the infinite; therefore it cannot be limited by nature to certain fixed natural notions, or even to certain fixed means whether of defence or of clothing').
st_cite(loco_horum_ratio_et_manus, 'sed loco horum omnium, homo habet naturaliter rationem, et manus, quae sunt organa organorum', 'instead of all these, man has by nature his reason and his hands, which are "the organs of organs"').

%   ================================================================
%   a.6  Utrum anima intellectiva uniatur corpori mediantibus aliquibus
%        dispositionibus accidentalibus.

conclusio(st(i, 76, 6), prop(e, anima_humana, united_to_the_body_through_accidental_dispositions)).

ratio(st(i, 76, 6), obj(1),
      [ dispositiones_ad_formam_accidentia - prop(a, a_form_existing_in_its_proper_disposed_matter, united_to_the_body_through_accidental_dispositions),
        anima_forma_in_materia_disposita - prop(a, anima_humana, a_form_existing_in_its_proper_disposed_matter) ],
      prop(a, anima_humana, united_to_the_body_through_accidental_dispositions)).
ratio(st(i, 76, 6), obj(2),
      [ diversae_formae_unius_speciei_diversas_partes - prop(a, one_of_many_forms_of_one_species, received_in_matter_divided_by_dimensions),
        animae_multae_unius_speciei - prop(a, anima_humana, one_of_many_forms_of_one_species),
        dimensiones_ante_formas_substantiales - prop(a, received_in_matter_divided_by_dimensions, united_to_the_body_through_accidental_dispositions) ],
      prop(a, anima_humana, united_to_the_body_through_accidental_dispositions)).
ratio(st(i, 76, 6), obj(3),
      [ virtus_animae_eius_potentia - prop(a, connected_with_the_body_by_virtual_contact, united_to_the_body_through_accidental_dispositions),
        spirituale_per_contactum_virtutis - prop(a, anima_humana, connected_with_the_body_by_virtual_contact) ],
      prop(a, anima_humana, united_to_the_body_through_accidental_dispositions)).
ratio(st(i, 76, 6), sed_contra,
      [ accidens_posterius_substantia - prop(e, a_substantial_form, united_to_the_body_through_accidental_dispositions),
        anima_forma_substantialis - prop(a, anima_humana, a_substantial_form) ],
      prop(e, anima_humana, united_to_the_body_through_accidental_dispositions)).
%   Matter is in potency to all acts in a certain order, and the first
%   of all acts is existence, which matter has by the substantial form.
ratio(st(i, 76, 6), respondeo,
      [ primum_inter_actus_esse - prop(e, giving_matter_its_actual_existence, united_to_the_body_through_accidental_dispositions),
        materia_habet_esse_per_formam_substantialem - prop(a, anima_humana, giving_matter_its_actual_existence) ],
      prop(e, anima_humana, united_to_the_body_through_accidental_dispositions)).

%   Ad 1: dispositions are understood in matter before the form, not as
%   regards all its effects, but as regards the subsequent effect.
solutio(st(i, 76, 6), 1, distinguo(dispositiones_ad_formam_accidentia, sensus(quantum_ad_posteriorem_effectum_formae), sensus(quantum_ad_omnem_effectum_formae))).
%   Ad 2: dimensions follow the corporeity which the same form gives;
%   the parts of matter are distinct before further forms only in the
%   consideration of reason.
solutio(st(i, 76, 6), 2, distinguo(diversae_formae_unius_speciei_diversas_partes, sensus(secundum_considerationem_rationis_quantum_ad_ulteriores_gradus), sensus(secundum_rem_ante_formam_substantialem))).
%   Ad 3: a spiritual substance united only as a motor is united by
%   power; the intellectual soul is united as a form by its being, and
%   moves the body by its power.
solutio(st(i, 76, 6), 3, distinguo(spirituale_per_contactum_virtutis, sensus(quantum_ad_administrandum_et_movendum_corpus), sensus(quantum_ad_unionem_ut_forma_per_suum_esse))).

st_cite(dispositiones_ad_formam_accidentia, 'omnis enim forma est in materia sibi propria et disposita; sed dispositiones ad formam sunt accidentia quaedam', 'for every form exists in its proper disposed matter; but dispositions to a form are accidents').
st_cite(anima_forma_in_materia_disposita, 'ergo oportet praeintelligi accidentia aliqua in materia ante formam substantialem, et ita ante animam, cum anima sit quaedam substantialis forma', 'therefore we must presuppose accidents to be in matter before the substantial form; and therefore before the soul, since the soul is a substantial form').
st_cite(diversae_formae_unius_speciei_diversas_partes, 'diversae formae unius speciei requirunt diversas materiae partes; partes autem materiae diversae non possunt intelligi nisi secundum divisionem dimensivarum quantitatum', 'various forms of one species require various parts of matter; but various parts of matter are unintelligible without division in measurable quantities').
st_cite(animae_multae_unius_speciei, '(implicitum:) anima humana est una ex formis substantialibus quae sunt multae unius speciei', '(implicit:) the human soul is one of the substantial forms which are many belonging to one species').
st_cite(dimensiones_ante_formas_substantiales, 'ergo oportet intelligere dimensiones in materia ante formas substantiales, quae sunt multae unius speciei', 'therefore we must suppose dimensions in matter before the substantial forms, which are many belonging to one species').
st_cite(virtus_animae_eius_potentia, 'virtus autem animae est eius potentia; ergo videtur quod anima unitur corpori mediante potentia, quae est quoddam accidens', 'but the virtue of the soul is its power; therefore it seems that the soul is united to the body by means of a power, which is an accident').
st_cite(spirituale_per_contactum_virtutis, 'spirituale applicatur corporali per contactum virtutis', 'what is spiritual is connected with what is corporeal by virtual contact').
st_cite(accidens_posterius_substantia, 'accidens est posterius substantia et tempore et ratione, ut dicitur in VII Metaphys.', 'accident is posterior to substance, both in the order of time and in the order of reason, as the Philosopher says, Metaph. vii').
st_cite(anima_forma_substantialis, 'non ergo forma accidentalis aliqua potest intelligi in materia ante animam, quae est forma substantialis', 'therefore it is unintelligible that any accidental form exist in matter before the soul, which is the substantial form').
st_cite(primum_inter_actus_esse, 'cum materia sit in potentia ad omnes actus ordine quodam, oportet quod id quod est primum simpliciter in actibus, primo in materia intelligatur; primum autem inter omnes actus est esse; impossibile est ergo intelligere materiam prius esse calidam vel quantam, quam esse in actu', 'since matter is in potentiality to all manner of acts in a certain order, what is absolutely first among the acts must be understood as being first in matter; now the first among all acts is existence; therefore, it is impossible for matter to be apprehended as hot, or as having quantity, before it is actual').
st_cite(materia_habet_esse_per_formam_substantialem, 'esse autem in actu habet per formam substantialem, quae facit esse simpliciter', 'but matter has actual existence by the substantial form, which makes it to exist absolutely').

%   ================================================================
%   a.7  Utrum anima uniatur corpori animalis mediante aliquo corpore.

conclusio(st(i, 76, 7), prop(e, soul, united_to_the_body_by_means_of_a_body)).
conclusio(st(i, 76, 7), prop(e, anima_humana, united_to_the_body_by_means_of_a_body)).

ratio(st(i, 76, 7), obj(1),
      [ anima_per_lucem_et_aerem_administrat - prop(a, soul, administering_the_body_by_fire_and_air),
        ignis_et_aer_corpora - prop(a, administering_the_body_by_fire_and_air, united_to_the_body_by_means_of_a_body) ],
      prop(a, soul, united_to_the_body_by_means_of_a_body)).
ratio(st(i, 76, 7), obj(2),
      [ deficiente_spiritu_anima_separatur - prop(a, soul, separated_from_the_body_when_breathing_ceases),
        quo_subtracto_solvitur_unio_medium - prop(a, separated_from_the_body_when_breathing_ceases, united_to_the_body_by_means_of_a_body) ],
      prop(a, soul, united_to_the_body_by_means_of_a_body)).
ratio(st(i, 76, 7), obj(3),
      [ multum_distantia_per_medium - prop(a, very_distant_from_the_body, united_to_the_body_by_means_of_a_body),
        anima_distat_a_corpore - prop(a, anima_humana, very_distant_from_the_body) ],
      prop(a, anima_humana, united_to_the_body_by_means_of_a_body)).
ratio(st(i, 76, 7), sed_contra,
      [ figura_unitur_cerae_nullo_corpore - prop(e, one_with_the_body_as_shape_with_wax, united_to_the_body_by_means_of_a_body),
        unum_anima_et_corpus_sicut_cera_et_figura - prop(a, soul, one_with_the_body_as_shape_with_wax) ],
      prop(e, soul, united_to_the_body_by_means_of_a_body)).
%   A thing is one as it is a being; a form makes a thing actual by
%   itself, being essentially act, and gives existence through no
%   medium.
ratio(st(i, 76, 7), respondeo(1),
      [ forma_non_dat_esse_per_medium - prop(e, united_to_the_body_as_its_form, united_to_the_body_by_means_of_a_body),
        si_anima_unitur_ut_forma - prop(a, soul, united_to_the_body_as_its_form) ],
      prop(e, soul, united_to_the_body_by_means_of_a_body)).
ratio(st(i, 76, 7), respondeo(2),
      [ unitas_compositi_per_formam - prop(e, united_to_the_body_as_its_form, united_to_the_body_by_means_of_a_body),
        anima_immediate_unitur_ut_forma - prop(a, anima_humana, united_to_the_body_as_its_form) ],
      prop(e, anima_humana, united_to_the_body_by_means_of_a_body)).
%   Ad 2: when breath ceases the union ceases, not because breath is the
%   medium, but because the disposition of the body for the union is
%   taken away.
ratio(st(i, 76, 7), ad(2),
      [ spiritus_non_medium_unionis - prop(e, soul, united_to_the_body_by_means_of_a_body),
        tollitur_dispositio_corporis - prop(a, soul, separated_from_the_body_when_breathing_ceases) ],
      prop(o, separated_from_the_body_when_breathing_ceases, united_to_the_body_by_means_of_a_body)).

%   Ad 1: Augustine speaks of the soul as it moves the body, whence the
%   word "administration"; the first instrument of the motive power is
%   the spirit.
solutio(st(i, 76, 7), 1, distinguo(ignis_et_aer_corpora, sensus(quantum_ad_motionem_corporis), sensus(quantum_ad_unionem_animae_ut_formae))).
solutio(st(i, 76, 7), 2, nego(quo_subtracto_solvitur_unio_medium)).
%   Ad 3: the soul is very distant from the body if the conditions of
%   each are considered separately; as the form of the body it has no
%   existence apart from the body's, and is united to it immediately.
solutio(st(i, 76, 7), 3, distinguo(anima_distat_a_corpore, sensus(si_utriusque_conditiones_seorsum_considerentur), sensus(inquantum_anima_est_forma_corporis))).

st_cite(anima_per_lucem_et_aerem_administrat, 'dicit enim Augustinus, VII super Gen. ad Litt., quod anima per lucem, idest ignem, et aerem, quae sunt similiora spiritui, corpus administrat', 'for Augustine says (Gen. ad lit. vii, 19), that "the soul administers the body by light," that is, by fire, "and by air, which is most akin to a spirit"').
st_cite(ignis_et_aer_corpora, 'ignis autem et aer sunt corpora', 'but fire and air are bodies').
st_cite(deficiente_spiritu_anima_separatur, 'sed deficiente spiritu, anima a corpore separatur', 'but when breathing ceases, the soul is separated from the body').
st_cite(quo_subtracto_solvitur_unio_medium, 'id quo subtracto solvitur unio aliquorum unitorum, videtur esse medium inter ea', 'a link between two things seems to be that thing the removal of which involves the cessation of their union').
st_cite(multum_distantia_per_medium, 'ea quae sunt multum distantia, non uniuntur nisi per medium', 'things which are very distant from one another, are not united except by something between them').
st_cite(anima_distat_a_corpore, 'sed anima intellectiva distat a corpore et quia est incorporea, et quia est incorruptibilis', 'but the intellectual soul is very distant from the body, both because it is incorporeal, and because it is incorruptible').
st_cite(figura_unitur_cerae_nullo_corpore, 'sed figura unitur cerae nullo corpore mediante', 'but the shape is united to the wax without a body intervening').
st_cite(unum_anima_et_corpus_sicut_cera_et_figura, 'philosophus dicit, in II de anima, quod non oportet quaerere si unum est anima et corpus, sicut neque ceram et figuram', 'the Philosopher says (De Anima ii, 1): "We need not ask if the soul and body are one, as neither do we ask if wax and its shape are one"').
st_cite(forma_non_dat_esse_per_medium, 'sic dicitur aliquid unum, quomodo et ens; forma autem per seipsam facit rem esse in actu, cum per essentiam suam sit actus; nec dat esse per aliquod medium', 'a thing is one, according as it is a being; now the form, through itself, makes a thing to be actual since it is itself essentially an act; nor does it give existence by means of something else').
st_cite(si_anima_unitur_ut_forma, 'si vero anima unitur corpori ut forma, sicut iam dictum est, impossibile est quod uniatur ei aliquo corpore mediante', 'if, however, the soul is united to the body as its form, as we have said, it is impossible for it to be united by means of another body').
st_cite(unitas_compositi_per_formam, 'unde unitas rei compositae ex materia et forma est per ipsam formam, quae secundum seipsam unitur materiae ut actus eius', 'wherefore the unity of a thing composed of matter and form, is by virtue of the form itself, which by reason of its very nature is united to matter as its act').
st_cite(anima_immediate_unitur_ut_forma, 'tum etiam quia anima immediate corpori unitur ut forma materiae', 'and also because the soul is united immediately to the body as form to matter').
st_cite(spiritus_non_medium_unionis, 'subtracto spiritu, deficit unio animae ad corpus, non quia sit medium', 'the union of soul and body ceases at the cessation of breath, not because this is the means of union').
st_cite(tollitur_dispositio_corporis, 'sed quia tollitur dispositio per quam corpus est dispositum ad talem unionem', 'but because of the removal of that disposition by which the body is disposed for such a union').

%   ================================================================
%   a.8  Utrum anima sit tota in qualibet parte corporis.

conclusio(st(i, 76, 8), prop(a, soul, the_form_and_act_of_each_part_of_the_body)).
conclusio(st(i, 76, 8), prop(a, soul, whole_in_each_part_of_the_body)).

ratio(st(i, 76, 8), obj(1),
      [ non_opus_in_unaquaque_parte - prop(e, soul, in_each_part_of_the_body),
        quod_totum_in_qualibet_parte_est_in_qualibet - prop(a, whole_in_each_part_of_the_body, in_each_part_of_the_body) ],
      prop(e, soul, whole_in_each_part_of_the_body)).
ratio(st(i, 76, 8), obj(2),
      [ anima_non_nisi_in_corpore_organico - prop(a, soul, existing_only_in_an_organic_body),
        non_quaelibet_pars_corpus_organicum - prop(e, existing_only_in_an_organic_body, whole_in_each_part_of_the_body) ],
      prop(e, soul, whole_in_each_part_of_the_body)).
ratio(st(i, 76, 8), obj(3),
      [ quaelibet_pars_esset_animal - if(prop(a, soul, whole_in_each_part_of_the_body), prop(a, part_of_the_body, animal)),
        non_quaelibet_pars_animal - prop(e, part_of_the_body, animal) ],
      prop(o, soul, whole_in_each_part_of_the_body)).
ratio(st(i, 76, 8), obj(4),
      [ omnes_potentiae_in_qualibet_parte - if(prop(a, soul, whole_in_each_part_of_the_body), prop(a, soul, having_all_its_powers_in_each_part_of_the_body)),
        visus_in_aure_inconveniens - prop(o, soul, having_all_its_powers_in_each_part_of_the_body) ],
      prop(o, soul, whole_in_each_part_of_the_body)).
ratio(st(i, 76, 8), obj(5),
      [ una_pars_non_principalior_alia - if(prop(a, soul, whole_in_each_part_of_the_body), prop(e, part_of_the_body, nobler_than_another_part)),
        aliqua_pars_principalior - prop(i, part_of_the_body, nobler_than_another_part) ],
      prop(o, soul, whole_in_each_part_of_the_body)).
ratio(st(i, 76, 8), sed_contra,
      [ in_toto_tota_et_in_qualibet_parte_tota - prop(a, soul, whole_in_each_part_of_the_body) ],
      prop(a, soul, whole_in_each_part_of_the_body)).
%   The substantial form perfects not only the whole but each part; and
%   the soul is a substantial form, not one of composition and order
%   like the form of a house.
ratio(st(i, 76, 8), respondeo(1),
      [ forma_substantialis_perfectio_cuiuslibet_partis - prop(a, a_substantial_form, the_form_and_act_of_each_part_of_the_body),
        anima_forma_substantialis_non_accidentalis - prop(a, soul, a_substantial_form) ],
      prop(a, soul, the_form_and_act_of_each_part_of_the_body)).
%   Act is in what it actuates; and totality of perfection and essence
%   belongs properly to forms, so the soul is whole in each part by
%   that totality, though not by totality of power.
ratio(st(i, 76, 8), respondeo(2),
      [ totalitas_essentiae_convenit_formis - prop(a, the_form_and_act_of_each_part_of_the_body, whole_in_each_part_of_the_body),
        actus_est_in_eo_cuius_est_actus - prop(a, soul, the_form_and_act_of_each_part_of_the_body) ],
      prop(a, soul, whole_in_each_part_of_the_body)).
%   Ad 3: an animal is composed of a soul and the whole body, its
%   primary and proportionate perfectible; the soul is not so in a part.
ratio(st(i, 76, 8), ad(3),
      [ animal_ex_anima_et_corpore_toto - prop(a, animal, composed_of_a_soul_and_a_whole_body),
        sic_anima_non_est_in_parte - prop(e, part_of_the_body, composed_of_a_soul_and_a_whole_body) ],
      prop(e, part_of_the_body, animal)).
%   Ad 4: intellect and will are in the soul as it exceeds the whole
%   capacity of the body, and so in no part of the body; the other
%   powers are only in the part adapted to their operation.
ratio(st(i, 76, 8), ad(4),
      [ huiusmodi_potentiae_in_nulla_parte - prop(a, exceeding_the_entire_capacity_of_the_body, in_no_part_of_the_body),
        intellectus_et_voluntas_excedunt - prop(a, intellectus_et_voluntas, exceeding_the_entire_capacity_of_the_body) ],
      prop(a, intellectus_et_voluntas, in_no_part_of_the_body)).
%   Ad 5: one part is nobler than another because it is the organ of a
%   nobler power.
ratio(st(i, 76, 8), ad(5),
      [ organum_principalioris_potentiae_principalior - prop(a, organ_of_a_nobler_power, nobler_than_another_part),
        organum_est_pars_corporis - prop(a, organ_of_a_nobler_power, part_of_the_body) ],
      prop(i, part_of_the_body, nobler_than_another_part)).

%   Ad 1: the Philosopher speaks of the motive power of the soul.
solutio(st(i, 76, 8), 1, distinguo(non_opus_in_unaquaque_parte, sensus(quantum_ad_potentiam_motivam_animae), sensus(quantum_ad_essentiam_animae))).
%   Ad 2: the soul is the act of an organic body as of its primary and
%   proportionate perfectible, and so of the parts secondarily.
solutio(st(i, 76, 8), 2, distinguo(anima_non_nisi_in_corpore_organico, sensus(sicut_primi_et_proportionati_perfectibilis), sensus(ita_ut_non_sit_actus_partium_per_posterius))).
solutio(st(i, 76, 8), 3, nego(quaelibet_pars_esset_animal)).
solutio(st(i, 76, 8), 4, nego(omnes_potentiae_in_qualibet_parte)).
solutio(st(i, 76, 8), 5, nego(una_pars_non_principalior_alia)).

st_cite(non_opus_in_unaquaque_parte, 'dicit enim philosophus, in libro de causa motus animalium, non opus est in unaquaque corporis parte esse animam; sed in quodam principio corporis existente, alia vivere', 'for the Philosopher says in De causa motus animalium: "It is not necessary for the soul to be in each part of the body; it suffices that it be in some principle of the body causing the other parts to live"').
st_cite(quod_totum_in_qualibet_parte_est_in_qualibet, '(implicitum:) quod est totum in qualibet parte corporis, est in qualibet parte corporis', '(implicit:) what is whole in each part of the body is in each part of the body').
st_cite(anima_non_nisi_in_corpore_organico, 'anima est in corpore cuius est actus; sed est actus corporis organici; ergo non est nisi in corpore organico', 'the soul is in the body of which it is the act; but it is the act of an organic body; therefore it exists only in an organic body').
st_cite(non_quaelibet_pars_corpus_organicum, 'sed non quaelibet pars corporis hominis est corpus organicum', 'but each part of the human body is not an organic body').
st_cite(quaelibet_pars_esset_animal, 'sicut se habet pars animae ad partem corporis, ut visus ad pupillam, ita anima tota ad totum corpus animalis; si igitur tota anima est in qualibet parte corporis, sequitur quod quaelibet pars corporis sit animal', 'the relation of a part of the soul to a part of the body, such as the sight to the pupil of the eye, is the same as the relation of the soul to the whole body of an animal; if, therefore, the whole soul is in each part of the body, it follows that each part of the body is an animal').
st_cite(non_quaelibet_pars_animal, '(implicitum:) nulla pars corporis est animal', '(implicit:) no part of the body is an animal').
st_cite(omnes_potentiae_in_qualibet_parte, 'omnes potentiae animae in ipsa essentia animae fundantur; si igitur anima tota est in qualibet parte corporis, sequitur quod omnes potentiae animae sint in qualibet corporis parte', 'all the powers of the soul are rooted in the essence of the soul; if, therefore, the whole soul be in each part of the body, it follows that all the powers of the soul are in each part of the body').
st_cite(visus_in_aure_inconveniens, 'et ita visus erit in aure, et auditus in oculo; quod est inconveniens', 'thus the sight will be in the ear, and hearing in the eye, and this is absurd').
st_cite(una_pars_non_principalior_alia, 'si in qualibet parte corporis esset tota anima, quaelibet pars corporis immediate dependeret ab anima; non ergo una pars dependeret ab alia, nec una pars esset principalior quam alia', 'if the whole soul is in each part of the body, each part of the body is immediately dependent on the soul; thus one part would not depend on another; nor would one part be nobler than another').
st_cite(aliqua_pars_principalior, '(implicitum:) aliqua pars corporis est principalior quam alia, nam contrarium est manifeste falsum', '(implicit:) some part of the body is nobler than another, for the contrary is clearly untrue').
st_cite(in_toto_tota_et_in_qualibet_parte_tota, 'Augustinus dicit, in VI de Trin., quod anima in quocumque corpore et in toto est tota, et in qualibet eius parte tota est', 'Augustine says (De Trin. vi, 6), that "in each body the whole soul is in the whole body, and in each part is entire"').
st_cite(forma_substantialis_perfectio_cuiuslibet_partis, 'substantialis autem forma non solum est perfectio totius, sed cuiuslibet partis; ... forma totius quae non dat esse singulis partibus corporis, est forma quae est compositio et ordo, sicut forma domus, et talis forma est accidentalis', 'now the substantial form perfects not only the whole, but each part of the whole; ... a form of the whole which does not give existence to each of the parts of the body, is a form consisting in composition and order, such as the form of a house; and such a form is accidental').
st_cite(anima_forma_substantialis_non_accidentalis, 'anima vero est forma substantialis, unde oportet quod sit forma et actus non solum totius, sed cuiuslibet partis', 'but the soul is a substantial form; and therefore it must be the form and the act, not only of the whole, but also of each part').
st_cite(totalitas_essentiae_convenit_formis, 'sed totalitas secunda, quae attenditur secundum rationis et essentiae perfectionem, proprie et per se convenit formis; ... sufficit dicere quod anima tota est in qualibet parte corporis secundum totalitatem perfectionis et essentiae; non autem secundum totalitatem virtutis', 'but the second kind of totality, which depends on logical and essential perfection, properly and essentially belongs to forms; ... it is enough to say that the whole soul is in each part of the body, by totality of perfection and of essence, but not by totality of power').
st_cite(actus_est_in_eo_cuius_est_actus, 'actus autem est in eo cuius est actus; unde oportet animam esse in toto corpore, et in qualibet eius parte', 'but act is in that which it actuates: wherefore the soul must be in the whole body, and in each part thereof').
st_cite(animal_ex_anima_et_corpore_toto, 'animal est quod componitur ex anima et corpore toto, quod est primum et proportionatum eius perfectibile', 'an animal is that which is composed of a soul and a whole body, which is the soul\'s primary and proportionate perfectible').
st_cite(sic_anima_non_est_in_parte, 'sic autem anima non est in parte; unde non oportet quod pars animalis sit animal', 'thus the soul is not in a part; whence it does not follow that a part of an animal is an animal').
st_cite(huiusmodi_potentiae_in_nulla_parte, 'unde huiusmodi potentiae in nulla parte corporis esse dicuntur', 'whence these powers are not said to be in any part of the body').
st_cite(intellectus_et_voluntas_excedunt, 'potentiarum animae quaedam sunt in ea secundum quod excedit totam corporis capacitatem, scilicet intellectus et voluntas', 'some of the powers of the soul are in it according as it exceeds the entire capacity of the body, namely the intellect and the will').
st_cite(organum_principalioris_potentiae_principalior, 'quae enim est principalioris potentiae organum, est principalior pars corporis', 'for that part which is the organ of a nobler power, is a nobler part of the body').
st_cite(organum_est_pars_corporis, 'una pars corporis dicitur esse principalior quam alia, propter potentias diversas quarum sunt organa partes corporis', 'one part of the body is said to be nobler than another, on account of the various powers, of which the parts of the body are the organs').
