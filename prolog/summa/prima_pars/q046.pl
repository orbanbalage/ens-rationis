/*  summa/prima_pars/q046.pl -- I q.46, De principio durationis rerum
    creatarum: the arguments of the three articles.

    Nothing but God was from eternity; and it is not necessary that the
    world always was, since its being depends on the will of God, who
    need not will anything but Himself; the arguments for its eternity
    are not demonstrative (a.1).  That the world began is held by faith
    alone and cannot be demonstrated, neither from the world, whose
    species abstracts from here and now, nor from God's will, which
    reason cannot search out (a.2).  "In the beginning" is expounded
    of time: heaven and earth were created together with time (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum universitas creaturarum semper fuerit.

conclusio(st(i, 46, 1), prop(e, mundus, existing_from_eternity)).
conclusio(st(i, 46, 1), prop(e, mundus, necessarily_always_existing)).

ratio(st(i, 46, 1), obj(1),
      [ si_incoepit_materia_praecessit - if(prop(e, mundus, existing_from_eternity), prop(a, mundus, preceded_by_a_matter_in_potency_to_it)),
        materia_cum_forma_est_mundus - prop(e, mundus, preceded_by_a_matter_in_potency_to_it) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(2),
      [ multa_incorruptibilia_in_mundo - prop(a, mundus, containing_incorruptible_things),
        nullum_incorruptibile_incipit - prop(a, containing_incorruptible_things, existing_from_eternity) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(3),
      [ materia_et_caelum_ingenita - prop(a, mundus, containing_an_ungenerated_matter_and_heaven),
        nullum_ingenitum_incoepit - prop(a, containing_an_ungenerated_matter_and_heaven, existing_from_eternity) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(4),
      [ ante_mundum_vacuum - if(prop(e, mundus, existing_from_eternity), prop(a, mundus, preceded_by_a_vacuum)),
        vacuum_impossibile - prop(e, mundus, preceded_by_a_vacuum) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(5),
      [ ante_omnem_motum_motus - prop(a, motus, existing_from_eternity),
        motus_in_mobili - if(prop(a, motus, existing_from_eternity), prop(a, mundus, existing_from_eternity)) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(6),
      [ neutrum_incipit_sine_motu - prop(a, god, beginning_to_move_only_upon_some_preexisting_change),
        ante_omnem_motum_alius - if(prop(a, god, beginning_to_move_only_upon_some_preexisting_change), prop(a, mundus, existing_from_eternity)) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(7),
      [ tempus_semper_in_principio_et_fine - prop(a, tempus, always_in_its_beginning_and_end),
        tempus_nec_incipere - if(prop(a, tempus, always_in_its_beginning_and_end), prop(a, mundus, existing_from_eternity)) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(8),
      [ si_natura_tantum - if(prop(e, god, prior_to_the_world_in_duration), prop(a, mundus, existing_from_eternity)),
        si_duratione_tempus - prop(e, god, prior_to_the_world_in_duration) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(9),
      [ deus_causa_sufficiens - prop(a, god, the_sufficient_cause_of_the_world_from_eternity),
        posita_causa_sufficienti - if(prop(a, god, the_sufficient_cause_of_the_world_from_eternity), prop(a, mundus, existing_from_eternity)) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), obj(10),
      [ actio_dei_substantia - prop(a, god, acting_by_an_eternal_action),
        cuius_actio_aeterna - if(prop(a, god, acting_by_an_eternal_action), prop(a, mundus, existing_from_eternity)) ],
      prop(a, mundus, existing_from_eternity)).
ratio(st(i, 46, 1), sed_contra,
      [ priusquam_mundus_fieret - prop(e, mundus, existing_from_eternity) ],
      prop(e, mundus, existing_from_eternity)).
%   The will of God is the cause of things; things are necessary only
%   as it is necessary that God will them; absolutely, God need will
%   nothing but Himself; the being of the world depends on His will;
%   so it is not necessary that the world always was.
ratio(st(i, 46, 1), respondeo,
      [ esse_mundi_ex_voluntate - prop(a, mundus, depending_for_its_being_on_the_will_of_god),
        non_necesse_deum_velle - prop(e, depending_for_its_being_on_the_will_of_god, necessarily_always_existing) ],
      prop(e, mundus, necessarily_always_existing)).
ratio(st(i, 46, 1), respondeo(2),
      [ nihil_praeter_deum_ab_aeterno - prop(e, mundus, existing_from_eternity) ],
      prop(e, mundus, existing_from_eternity)).
%   Ad 1: before the world was, it was possible by the active power of
%   God, and absolutely, not by a passive power, matter.
ratio(st(i, 46, 1), ad(1),
      [ secundum_potentiam_activam_dei - prop(a, mundus, possible_before_it_was_by_the_active_power_of_god) ],
      prop(a, mundus, possible_before_it_was_by_the_active_power_of_god)).
%   Ad 4: we say there was no place or space before the world.
ratio(st(i, 46, 1), ad(4),
      [ non_locus_ante_mundum - prop(e, mundus, preceded_by_a_place_or_space) ],
      prop(e, mundus, preceded_by_a_place_or_space)).
%   Ad 8: God is prior to the world in duration, of eternity, not of
%   time.
ratio(st(i, 46, 1), ad(8),
      [ prior_duratione_aeternitatis - prop(a, god, prior_to_the_world_in_duration) ],
      prop(a, god, prior_to_the_world_in_duration)).
%   Ad 9-10: the effect follows from a voluntary agent according to
%   the form preconceived; from God's eternal action follows not an
%   eternal effect, but such as He willed, being after non-being.
ratio(st(i, 46, 1), ad(9),
      [ secundum_praedefinitionem_voluntatis - prop(a, mundus, having_being_after_non_being_as_god_willed) ],
      prop(a, mundus, having_being_after_non_being_as_god_willed)).
ratio(st(i, 46, 1), ad(10),
      [ effectus_qualem_deus_voluit - prop(a, mundus, having_being_after_non_being_as_god_willed) ],
      prop(a, mundus, having_being_after_non_being_as_god_willed)).

solutio(st(i, 46, 1), 1, nego(si_incoepit_materia_praecessit)).
%   Ad 2: what has the power to be always does not sometimes be and
%   sometimes not, once it has that power; the argument concludes only
%   that the incorruptibles did not begin naturally, as generable
%   things do.
solutio(st(i, 46, 1), 2, distinguo(nullum_incorruptibile_incipit, sensus(quantum_ad_modum_naturalem_quo_generabilia_incipiunt), sensus(simpliciter_etiam_per_creationem))).
%   Ad 3: matter and heaven did not begin by generation; they were
%   produced by creation.
solutio(st(i, 46, 1), 3, distinguo(nullum_ingenitum_incoepit, sensus(quantum_ad_inceptionem_per_generationem), sensus(quantum_ad_productionem_in_esse_per_creationem))).
solutio(st(i, 46, 1), 4, nego(ante_mundum_vacuum)).
%   Ad 5: the first mobile began, not by change, but by creation; the
%   argument is against those who held eternal mobiles but not eternal
%   motion.
solutio(st(i, 46, 1), 5, distinguo(ante_omnem_motum_motus, sensus(contra_ponentes_mobilia_aeterna_sed_motum_non_aeternum), sensus(si_mobilia_per_creationem_incoeperunt))).
%   Ad 6: the first agent is voluntary; a particular agent presupposes
%   matter and time, the universal agent produces thing and time.
solutio(st(i, 46, 1), 6, distinguo(neutrum_incipit_sine_motu, sensus(de_agente_particulari_quod_praesupponit_materiam_et_tempus), sensus(de_agente_universali_quod_producit_rem_et_tempus))).
%   Ad 7: that every now is beginning and end of time presupposes the
%   eternity of time and motion.
solutio(st(i, 46, 1), 7, distinguo(tempus_semper_in_principio_et_fine, sensus(supposita_aeternitate_motus), sensus(si_motus_incipiat))).
solutio(st(i, 46, 1), 8, nego(si_duratione_tempus)).
solutio(st(i, 46, 1), 9, nego(posita_causa_sufficienti)).
solutio(st(i, 46, 1), 10, nego(cuius_actio_aeterna)).

st_cite(si_incoepit_materia_praecessit, 'omne enim quod incoepit esse, antequam fuerit, possibile fuit ipsum esse; ... sed quod possibile est esse, est materia; ... si ergo mundus incoepit esse, ante mundum fuit materia', 'everything which begins to exist, is a possible being before it exists: otherwise it would be impossible for it to exist; ... but that which is possible to exist is matter; ... if therefore the world began to exist, matter must have existed before the world').
st_cite(materia_cum_forma_est_mundus, 'sed non potest esse materia sine forma, materia autem mundi cum forma, est mundus; fuit ergo mundus antequam esse inciperet, quod est impossibile', 'but matter cannot exist without form: while the matter of the world with its form is the world; therefore the world existed before it began to exist: which is impossible').
st_cite(multa_incorruptibilia_in_mundo, 'sed multa sunt in mundo incorruptibilia, ut corpora caelestia, et omnes substantiae intellectuales', 'but there are many incorruptible things in the world, as the celestial bodies and all intellectual substances').
st_cite(nullum_incorruptibile_incipit, 'omne incorruptibile habet virtutem ut sit semper; ... sed omne quod incipit esse, quandoque est et quandoque non est; nullum ergo incorruptibile incipit esse', 'everything which is incorruptible has the power of being always; ... but everything which begins to exist at one time is, and at another is not; therefore no incorruptible thing begins to exist').
st_cite(materia_et_caelum_ingenita, 'sed philosophus probat in I Physic., quod materia est ingenita; et in I de caelo et mundo, quod caelum est ingenitum', 'but the Philosopher (Phys. i) proves that matter is unbegotten, and also (De Coelo et Mundo i) that the heaven is unbegotten').
st_cite(nullum_ingenitum_incoepit, 'nullum ingenitum incoepit esse; ... non ergo universitas rerum incoepit esse', 'what is unbegotten has no beginning; ... therefore the universe did not begin to exist').
st_cite(ante_mundum_vacuum, 'vacuum est ubi non est corpus, sed possibile est esse; sed si mundus incoepit esse, ubi nunc est corpus mundi, prius non fuit aliquod corpus, et tamen poterat ibi esse', 'a vacuum is where there is not a body, but there might be; but if the world began to exist, there was first no body where the body of the world now is; and yet it could be there').
st_cite(vacuum_impossibile, 'ergo ante mundum fuit vacuum, quod est impossibile', 'therefore before the world there was a vacuum; which is impossible').
st_cite(ante_omnem_motum_motus, 'nihil de novo incipit moveri, nisi per hoc quod movens vel mobile aliter se habet nunc quam prius; ... ergo ante omnem motum de novo incipientem, fuit aliquis motus; motus ergo semper fuit', 'nothing begins anew to be moved except through either the mover or the thing moved being otherwise than it was before; ... therefore before every new movement there was a previous movement; therefore movement always was').
st_cite(motus_in_mobili, 'ergo et mobile, quia motus non est nisi in mobili', 'and therefore also the thing moved always was, because movement is only in a movable thing').
st_cite(neutrum_incipit_sine_motu, 'omne movens aut est naturale, aut est voluntarium; sed neutrum incipit movere, nisi aliquo motu praeexistente', 'every mover is either natural or voluntary; but neither begins to move except by some pre-existing movement').
st_cite(ante_omnem_motum_alius, 'relinquitur ergo quod ante omnem motum de novo incipientem, fuit alius motus; et sic idem quod prius', 'it remains therefore that before every new movement, there was a previous movement; and so the same conclusion follows as before').
st_cite(tempus_semper_in_principio_et_fine, 'sed tempus semper est in suo principio et fine, quia nihil est temporis nisi nunc, quod est finis praeteriti, et principium futuri', 'but time always is in its beginning and end, because there is nothing of time except now, which is the end of the past and the beginning of the future').
st_cite(tempus_nec_incipere, 'quidquid est semper in principio et semper in fine, nec incipere nec desinere potest; ... ergo tempus nec incipere nec desinere potest; et per consequens nec motus, cuius numerus tempus est', 'whatever is always in its beginning, and always in its end, cannot cease and cannot begin; ... therefore time cannot begin or end, and consequently neither can movement, the number of which is time').
st_cite(si_natura_tantum, 'Deus aut est prior mundo natura tantum, aut duratione; si natura tantum, ergo, cum Deus sit ab aeterno, et mundus est ab aeterno', 'God is before the world either in the order of nature only, or also by duration; if in the order of nature only, therefore, since God is eternal, the world also is eternal').
st_cite(si_duratione_tempus, 'si autem est prior duratione; prius autem et posterius in duratione constituunt tempus, ergo ante mundum fuit tempus; quod est impossibile', 'but if God is prior by duration; since what is prior and posterior in duration constitutes time, it follows that time existed before the world, which is impossible').
st_cite(deus_causa_sufficiens, 'sed Deus est sufficiens causa mundi; et finalis, ratione suae bonitatis; et exemplaris, ratione suae sapientiae; et effectiva, ratione suae potentiae; ... cum ergo Deus sit ab aeterno', 'but God is the sufficient cause of the world; being the final cause, by reason of His goodness, the exemplar cause by reason of His wisdom, and the efficient cause, by reason of His power; ... since therefore God is eternal').
st_cite(posita_causa_sufficienti, 'posita causa sufficienti, ponitur effectus, causa enim ad quam non sequitur effectus, est causa imperfecta; ... et mundus fuit ab aeterno', 'if there is a sufficient cause, there is an effect; for a cause to which there is no effect is an imperfect cause; ... the world also is eternal').
st_cite(actio_dei_substantia, 'sed actio Dei est eius substantia, quae est aeterna', 'but the action of God is His substance, which is eternal').
st_cite(cuius_actio_aeterna, 'cuius actio est aeterna, et effectus aeternus; ... ergo et mundus est aeternus', 'eternal action postulates an eternal effect; ... therefore the world is eternal').
st_cite(priusquam_mundus_fieret, 'dicitur Ioan. XVII, clarifica me, pater, apud temetipsum, claritate quam habui priusquam mundus fieret; et Proverb. VIII, dominus possedit me in initio viarum suarum, antequam quidquam faceret a principio', 'it is said (Jn. 17:5), Glorify Me, O Father, with Thyself with the glory which I had before the world was; and (Prov. 8:22), The Lord possessed Me in the beginning of His ways, before He made anything from the beginning').
st_cite(esse_mundi_ex_voluntate, 'ostensum est enim supra quod voluntas Dei est causa rerum; ... sed eatenus mundus est, quatenus Deus vult illum esse, cum esse mundi ex voluntate Dei dependeat sicut ex sua causa', 'for it has been shown above that the will of God is the cause of things; ... but the world exists inasmuch as God wills it to exist, since the being of the world depends on the will of God, as on its cause').
st_cite(non_necesse_deum_velle, 'sic ergo aliqua necesse est esse, sicut necesse est Deum velle illa; ... ostensum est autem supra quod, absolute loquendo, non est necesse Deum velle aliquid nisi seipsum; ... non est igitur necessarium mundum semper esse', 'thus things are necessary, according as it is necessary for God to will them; ... now it was shown above that, absolutely speaking, it is not necessary that God should will anything except Himself; ... it is not therefore necessary for the world to be always').
st_cite(nihil_praeter_deum_ab_aeterno, 'respondeo dicendum nihil praeter Deum ab aeterno fuisse', 'I answer that, nothing except God can be eternal').
st_cite(secundum_potentiam_activam_dei, 'antequam mundus esset, possibile fuit mundum esse, non quidem secundum potentiam passivam, quae est materia; sed secundum potentiam activam Dei; et etiam secundum quod dicitur aliquid absolute possibile', 'before the world existed it was possible for the world to be, not, indeed, according to a passive power which is matter, but according to the active power of God; and also, according as a thing is called absolutely possible').
st_cite(non_locus_ante_mundum, 'ad rationem vacui non sufficit in quo nihil est, sed requiritur quod sit spatium capax corporis, in quo non sit corpus; ... nos autem dicimus non fuisse locum aut spatium ante mundum', 'the notion of a vacuum is not only in which is nothing, but also implies a space capable of holding a body and in which there is not a body; ... whereas we hold that there was no place or space before the world was').
st_cite(prior_duratione_aeternitatis, 'Deus est prior mundo duratione; sed ly prius non designat prioritatem temporis, sed aeternitatis', 'God is prior to the world by priority of duration; but the word prior signifies priority not of time, but of eternity').
st_cite(secundum_praedefinitionem_voluntatis, 'licet igitur Deus ab aeterno fuerit sufficiens causa mundi, non tamen oportet quod ponatur mundus ab eo productus, nisi secundum quod est in praedefinitione suae voluntatis; ut scilicet habeat esse post non esse', 'therefore, though God was from eternity the sufficient cause of the world, we should not say that the world was produced by Him, except as preordained by His will; that is, that it should have being after not being').
st_cite(effectus_qualem_deus_voluit, 'ex actione igitur Dei aeterna non sequitur effectus aeternus, sed qualem Deus voluit, ut scilicet haberet esse post non esse', 'therefore from the eternal action of God an eternal effect did not follow; but such an effect as God willed, an effect, to wit, which has being after not being').

%   ================================================================
%   a.2  Utrum mundum incoepisse sit articulus fidei.

conclusio(st(i, 46, 2), prop(e, novitas_mundi, demonstrable)).
conclusio(st(i, 46, 2), prop(a, novitas_mundi, held_by_faith_alone)).

ratio(st(i, 46, 2), obj(1),
      [ omne_factum_principium - if(prop(a, god, demonstrably_the_efficient_cause_of_the_world), prop(a, novitas_mundi, demonstrable)),
        demonstrari_causa_effectiva - prop(a, god, demonstrably_the_efficient_cause_of_the_world) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(2),
      [ ex_nihilo_ergo_post_non_esse - if(prop(a, mundus, made_from_nothing), prop(a, novitas_mundi, demonstrable)),
        mundus_factus_ex_nihilo - prop(a, mundus, made_from_nothing) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(3),
      [ intellectus_a_principio_operatur - if(prop(a, god, an_agent_by_intellect), prop(a, novitas_mundi, demonstrable)),
        deus_agens_per_intellectum - prop(a, god, an_agent_by_intellect) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(4),
      [ artes_ex_determinatis_temporibus - prop(a, artes_et_habitationes, begun_at_determinate_times),
        non_esset_si_mundus_semper - if(prop(a, artes_et_habitationes, begun_at_determinate_times), prop(a, novitas_mundi, demonstrable)) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(5),
      [ aequipararetur_deo - prop(a, novitas_mundi, proved_from_this_that_nothing_can_equal_god),
        certum_nihil_aequari - prop(a, proved_from_this_that_nothing_can_equal_god, demonstrable) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(6),
      [ infiniti_dies_praecesserunt - prop(a, novitas_mundi, proved_from_the_impossibility_of_traversing_infinite_days),
        infinita_non_pertransire - prop(a, proved_from_the_impossibility_of_traversing_infinite_days, demonstrable) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(7),
      [ generatio_in_infinitum - prop(a, novitas_mundi, proved_from_the_impossibility_of_infinite_efficient_causes),
        improbatur_in_ii_metaphys - prop(a, proved_from_the_impossibility_of_infinite_efficient_causes, demonstrable) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), obj(8),
      [ infinitae_animae_actu - prop(a, novitas_mundi, proved_from_the_impossibility_of_infinite_souls_in_act),
        ex_necessitate_sciri - prop(a, proved_from_the_impossibility_of_infinite_souls_in_act, demonstrable) ],
      prop(a, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), sed_contra,
      [ articuli_non_demonstrari - prop(e, article_of_faith, demonstrable),
        novitas_mundi_articulus - prop(a, novitas_mundi, article_of_faith) ],
      prop(e, novitas_mundi, demonstrable)).
%   The newness of the world cannot be demonstrated from the world,
%   for the principle of demonstration is the quiddity, and each thing
%   by its species abstracts from here and now; nor from the agent
%   cause, which acts by will, and God's will cannot be searched out by
%   reason except as to what He wills of necessity.
ratio(st(i, 46, 2), respondeo,
      [ novitas_ex_voluntate_tantum - prop(a, novitas_mundi, knowable_only_from_the_divine_will),
        voluntas_non_investigari - prop(e, knowable_only_from_the_divine_will, demonstrable) ],
      prop(e, novitas_mundi, demonstrable)).
ratio(st(i, 46, 2), respondeo(2),
      [ sola_fide_tenetur - prop(a, novitas_mundi, held_by_faith_alone) ],
      prop(a, novitas_mundi, held_by_faith_alone)).
%   Ad 1: an efficient cause acting by motion precedes its effect in
%   time; but if the action is instantaneous, as creation, the maker
%   need not be prior in duration.
ratio(st(i, 46, 2), ad(1),
      [ actio_instantanea - prop(e, god, necessarily_prior_in_duration_to_what_he_makes) ],
      prop(e, god, necessarily_prior_in_duration_to_what_he_makes)).
%   Ad 2: those who held the world eternal would say it was made from
%   nothing, not after nothing, but because not made from something.
ratio(st(i, 46, 2), ad(2),
      [ non_post_nihilum - prop(a, mundus, made_from_nothing_as_not_made_from_something) ],
      prop(a, mundus, made_from_nothing_as_not_made_from_something)).
%   Ad 3: the argument concludes only of an intellect that deliberates,
%   which is like motion; such is the human, not the divine.
ratio(st(i, 46, 2), ad(3),
      [ non_intellectus_deliberans - prop(e, god, an_intellect_deliberating_what_is_to_be_done) ],
      prop(e, god, an_intellect_deliberating_what_is_to_be_done)).
%   Ad 4: those who held the world eternal hold that regions and arts
%   changed and were found and lost infinitely many times.
ratio(st(i, 46, 2), ad(4),
      [ artes_infinities_inventae - prop(a, artes_et_habitationes, compatible_with_an_eternal_world) ],
      prop(a, artes_et_habitationes, compatible_with_an_eternal_world)).
%   Ad 5: even if the world always was, it would not be equal to God in
%   eternity, for the divine being is all at once, without succession.
ratio(st(i, 46, 2), ad(5),
      [ esse_totum_simul - prop(e, novitas_mundi, proved_from_this_that_nothing_can_equal_god) ],
      prop(e, novitas_mundi, proved_from_this_that_nothing_can_equal_god)).
%   Ad 6: passage is always from term to term; from any past day to
%   this one the days are finite.
ratio(st(i, 46, 2), ad(6),
      [ transitus_a_termino - prop(e, novitas_mundi, proved_from_the_impossibility_of_traversing_infinite_days) ],
      prop(e, novitas_mundi, proved_from_the_impossibility_of_traversing_infinite_days)).
%   Ad 7: an infinite series of efficient causes per se is impossible,
%   per accidens it is not; man generates as man, not as son.
ratio(st(i, 46, 2), ad(7),
      [ per_accidens_non_impossibile - prop(e, novitas_mundi, proved_from_the_impossibility_of_infinite_efficient_causes) ],
      prop(e, novitas_mundi, proved_from_the_impossibility_of_infinite_efficient_causes)).
%   Ad 8: the argument is particular: one could say the world, or at
%   least some creature, as an angel, was eternal, though not man.
ratio(st(i, 46, 2), ad(8),
      [ ratio_particularis - prop(e, novitas_mundi, proved_from_the_impossibility_of_infinite_souls_in_act) ],
      prop(e, novitas_mundi, proved_from_the_impossibility_of_infinite_souls_in_act)).

solutio(st(i, 46, 2), 1, nego(omne_factum_principium)).
solutio(st(i, 46, 2), 2, nego(ex_nihilo_ergo_post_non_esse)).
solutio(st(i, 46, 2), 3, nego(intellectus_a_principio_operatur)).
solutio(st(i, 46, 2), 4, nego(non_esset_si_mundus_semper)).
solutio(st(i, 46, 2), 5, nego(aequipararetur_deo)).
solutio(st(i, 46, 2), 6, nego(infiniti_dies_praecesserunt)).
%   Ad 7: an infinite series is impossible in efficient causes per se,
%   not per accidens; man begets as man, not as the son of another.
solutio(st(i, 46, 2), 7, distinguo(generatio_in_infinitum, sensus(in_causis_efficientibus_per_accidens), sensus(in_causis_efficientibus_per_se))).
solutio(st(i, 46, 2), 8, nego(infinitae_animae_actu)).

st_cite(omne_factum_principium, 'omne enim factum habet principium suae durationis; ... ergo demonstrative probari potest quod mundus incoeperit', 'everything that is made has a beginning of its duration; ... therefore it can be demonstratively proved that the world began').
st_cite(demonstrari_causa_effectiva, 'sed demonstrative probari potest quod Deus sit causa effectiva mundi, et hoc etiam probabiliores philosophi posuerunt', 'but it can be proved demonstratively that God is the effective cause of the world; indeed this is asserted by the more approved philosophers').
st_cite(ex_nihilo_ergo_post_non_esse, 'si necesse est dicere quod mundus factus est a Deo, aut ergo ex nihilo, aut ex aliquo; ... ergo oportet dicere quod mundus sit factus ex nihilo; et sic habet esse post non esse; ergo oportet quod esse incoeperit', 'if it is necessary to say that the world was made by God, it must therefore have been made from nothing or from something; ... therefore it must be said that the world was made from nothing; and thus it has being after non-being; therefore it must have begun to exist').
st_cite(mundus_factus_ex_nihilo, 'sed non ex aliquo, quia sic materia mundi praecessisset mundum; contra quod procedunt rationes Aristotelis ponentis caelum ingenitum', 'but it was not made from something; otherwise the matter of the world would have preceded the world; against which are the arguments of Aristotle, who held that the heavens are unbegotten').
st_cite(intellectus_a_principio_operatur, 'omne quod operatur per intellectum, a quodam principio operatur, ut patet in omnibus artificibus; ... ergo a quodam principio operatur mundus igitur, qui est eius effectus, non fuit semper', 'everything which works by intellect works from some principle, as appears in all kinds of craftsmen; ... therefore He works from some principle; the world, therefore, which is His effect, did not always exist').
st_cite(deus_agens_per_intellectum, 'sed Deus est agens per intellectum', 'but God acts by intellect').
st_cite(artes_ex_determinatis_temporibus, 'manifeste apparet artes aliquas, et habitationes regionum, ex determinatis temporibus incoepisse', 'it appears manifestly that certain arts have developed, and certain countries have begun to be inhabited at some fixed time').
st_cite(non_esset_si_mundus_semper, 'sed hoc non esset, si mundus semper fuisset; mundum igitur non semper fuisse manifestum est', 'but this would not be the case if the world had been always; therefore it is manifest that the world did not always exist').
st_cite(aequipararetur_deo, 'certum est nihil Deo aequari posse; sed si mundus semper fuisset, aequipararetur Deo in duratione', 'it is certain that nothing can be equal to God; but if the world had always been, it would be equal to God in duration').
st_cite(certum_nihil_aequari, 'ergo certum est non semper mundum fuisse', 'therefore it is certain that the world did not always exist').
st_cite(infiniti_dies_praecesserunt, 'si mundus semper fuit, infiniti dies praecesserunt diem istum; sed infinita non est pertransire; ergo nunquam fuisset perventum ad hunc diem', 'if the world always was, the consequence is that infinite days preceded this present day; but it is impossible to pass through an infinite medium; therefore we should never have arrived at this present day').
st_cite(infinita_non_pertransire, '(implicitum:) quod nunquam fuisset perventum ad hunc diem, est manifeste falsum; ergo novitas mundi probatur', '(implicit:) that we should never have arrived at this day is manifestly false; so the newness of the world is proved').
st_cite(generatio_in_infinitum, 'si mundus fuit aeternus, et generatio fuit ab aeterno; ergo unus homo genitus est ab alio in infinitum; sed pater est causa efficiens filii; ergo in causis efficientibus est procedere in infinitum', 'if the world was eternal, generation also was eternal; therefore one man was begotten of another in an infinite series; but the father is the efficient cause of the son; therefore in efficient causes there could be an infinite series').
st_cite(improbatur_in_ii_metaphys, 'quod improbatur in II Metaphys.', 'which is disproved (Metaph. ii)').
st_cite(infinitae_animae_actu, 'si mundus et generatio semper fuit, infiniti homines praecesserunt; sed anima hominis est immortalis; ergo infinitae animae humanae nunc essent actu, quod est impossibile', 'if the world and generation always were, there have been an infinite number of men; but man\'s soul is immortal; therefore an infinite number of human souls would actually now exist, which is impossible').
st_cite(ex_necessitate_sciri, 'ergo ex necessitate sciri potest quod mundus incoeperit; et non sola fide tenetur', 'therefore it can be known with certainty that the world began, and not only is it known by faith').
st_cite(articuli_non_demonstrari, 'fidei articuli demonstrative probari non possunt, quia fides de non apparentibus est, ut dicitur ad Hebr. XI', 'the articles of faith cannot be proved demonstratively, because faith is of things that appear not (Heb. 11:1)').
st_cite(novitas_mundi_articulus, 'sed Deum esse creatorem mundi, sic quod mundus incoeperit esse, est articulus fidei, dicimus enim, credo in unum Deum et cetera; ... ergo novitas mundi habetur tantum per revelationem', 'but that God is the Creator of the world: hence that the world began, is an article of faith; for we say, I believe in one God, etc.; ... therefore the newness of the world is known only by revelation').
st_cite(novitas_ex_voluntate_tantum, 'novitas mundi non potest demonstrationem recipere ex parte ipsius mundi; ... unumquodque autem, secundum rationem suae speciei, abstrahit ab hic et nunc; ... similiter etiam neque ex parte causae agentis, quae agit per voluntatem', 'the newness of the world cannot be demonstrated on the part of the world itself; ... now everything, considered in its species, abstracts from here and now; ... in like manner neither can it be demonstrated on the part of the efficient cause, which acts by will').
st_cite(voluntas_non_investigari, 'voluntas enim Dei ratione investigari non potest, nisi circa ea quae absolute necesse est Deum velle, talia autem non sunt quae circa creaturas vult', 'for the will of God cannot be investigated by reason, except as regards those things which God must will of necessity; and what He wills about creatures is not among these').
st_cite(sola_fide_tenetur, 'mundum non semper fuisse, sola fide tenetur, et demonstrative probari non potest; ... potest autem voluntas divina homini manifestari per revelationem, cui fides innititur; unde mundum incoepisse est credibile, non autem demonstrabile vel scibile', 'by faith alone do we hold, and by no demonstration can it be proved, that the world did not always exist; ... but the divine will can be manifested by revelation, on which faith rests; hence that the world began to exist is an object of faith, but not of demonstration or science').
st_cite(actio_instantanea, 'causa efficiens quae agit per motum, de necessitate praecedit tempore suum effectum; ... sed si actio sit instantanea, et non successiva, non est necessarium faciens esse prius facto duratione; ... quia creatio, qua mundum produxit, non est mutatio successiva', 'an efficient cause which acts by motion of necessity precedes its effect in time; ... but if the action is instantaneous and not successive, it is not necessary for the maker to be prior to the thing made in duration; ... because creation, by which He produced the world, is not a successive change').
st_cite(non_post_nihilum, 'illi qui ponerent mundum aeternum, dicerent mundum factum a Deo ex nihilo, non quod factus sit post nihilum, secundum quod nos intelligimus per nomen creationis; sed quia non est factus de aliquo', 'those who would say that the world was eternal, would say that the world was made by God from nothing, not that it was made after nothing, according to what we understand by the word creation, but that it was not made from anything').
st_cite(non_intellectus_deliberans, 'non de necessitate concludit, nisi de intellectu qui deliberando investigat quid agendum sit, quod est simile motui; talis autem est intellectus humanus, sed non divinus', 'it does not lead to a necessary conclusion, except as to an intellect which deliberates in order to find out what should be done, which procedure is like movement; such is the human intellect, but not the divine intellect').
st_cite(artes_infinities_inventae, 'ponentes aeternitatem mundi, ponunt aliquam regionem infinities esse mutatam de inhabitabili in habitabilem, et e converso; et similiter ponunt quod artes ... infinities fuerunt inventae, et iterum corruptae', 'those who hold the eternity of the world hold that some region was changed an infinite number of times, from being uninhabitable to being inhabitable and vice versa, and likewise they hold that the arts ... were an infinite number of times invented, and again fell into decay').
st_cite(esse_totum_simul, 'etsi mundus semper fuisset, non tamen parificaretur Deo in aeternitate, ut dicit Boetius, in fine de Consolat., quia esse divinum est esse totum simul, absque successione; non autem sic est de mundo', 'even supposing that the world always was, it would not be equal to God in eternity, as Boethius says (De Consol. v, 6); for the divine Being is all being simultaneously without succession; but with the world it is otherwise').
st_cite(transitus_a_termino, 'transitus semper intelligitur a termino in terminum; quaecumque autem praeterita dies signetur, ab illa usque ad istam sunt finiti dies, qui pertransiri poterunt', 'passage is always understood as being from term to term; whatever bygone day we choose, from it to the present day there is a finite number of days which can be passed through').
st_cite(per_accidens_non_impossibile, 'in causis efficientibus impossibile est procedere in infinitum per se; ... sed per accidens in infinitum procedere in causis agentibus non reputatur impossibile; ... unde non est impossibile quod homo generetur ab homine in infinitum', 'in efficient causes it is impossible to proceed to infinity per se; ... but it is not impossible to proceed to infinity accidentally as regards efficient causes; ... hence it is not impossible for a man to be generated by man to infinity').
st_cite(ratio_particularis, 'considerandum tamen quod haec ratio particularis est; unde posset dicere aliquis quod mundus fuit aeternus, vel saltem aliqua creatura, ut Angelus; non autem homo', 'but it must be borne in mind that this argument is a particular one; thus a person might say that the world was eternal, or least some creature, as an angel, but not man').

%   ================================================================
%   a.3  Utrum creatio rerum fuerit in principio temporis.

conclusio(st(i, 46, 3), prop(a, creatio, in_the_beginning_of_time)).

ratio(st(i, 46, 3), obj(1),
      [ creatio_non_in_tempore - prop(e, creatio, in_time),
        quod_non_in_tempore - prop(a, in_the_beginning_of_time, in_time) ],
      prop(e, creatio, in_the_beginning_of_time)).
ratio(st(i, 46, 3), obj(2),
      [ creari_quoddam_fieri - prop(a, creatio, having_before_and_after),
        principium_temporis_indivisibile - prop(e, in_the_beginning_of_time, having_before_and_after) ],
      prop(e, creatio, in_the_beginning_of_time)).
ratio(st(i, 46, 3), obj(3),
      [ tempus_non_in_principio - if(prop(e, tempus, created_in_the_indivisible_beginning_of_time), prop(e, creatio, in_the_beginning_of_time)),
        tempus_divisibile - prop(e, tempus, created_in_the_indivisible_beginning_of_time) ],
      prop(e, creatio, in_the_beginning_of_time)).
ratio(st(i, 46, 3), sed_contra,
      [ in_principio_creavit_deus - prop(a, creatio, in_the_beginning_of_time) ],
      prop(a, creatio, in_the_beginning_of_time)).
%   "In the beginning" is expounded "of time", against those who held
%   the world always was and time without beginning; four things were
%   created together: the empyrean heaven, corporeal matter, time and
%   the angelic nature.
ratio(st(i, 46, 3), respondeo,
      [ simul_creata_cum_tempore - prop(a, creatio, that_by_which_heaven_and_earth_were_created_together_with_time),
        in_principio_scilicet_temporis - prop(a, that_by_which_heaven_and_earth_were_created_together_with_time, in_the_beginning_of_time) ],
      prop(a, creatio, in_the_beginning_of_time)).
%   Ad 2: creation is neither motion nor the term of motion; a thing is
%   created without being created before.
ratio(st(i, 46, 3), ad(2),
      [ creatio_neque_motus - prop(e, creatio, having_before_and_after) ],
      prop(e, creatio, having_before_and_after)).

%   Ad 1: things are not said to be created in the beginning of time as
%   if that beginning were the measure of creation, but because heaven
%   and earth were created together with time.
solutio(st(i, 46, 3), 1, distinguo(quod_non_in_tempore, sensus(si_principium_temporis_esset_mensura_creationis), sensus(quia_simul_cum_tempore_caelum_et_terra_creata_sunt))).
solutio(st(i, 46, 3), 2, nego(creari_quoddam_fieri)).
%   Ad 3: nothing of time is but the now; time is made according to a
%   now, not because time is in the first now, but because it begins
%   from it.
solutio(st(i, 46, 3), 3, distinguo(tempus_divisibile, sensus(quasi_in_ipso_primo_nunc_sit_tempus), sensus(quia_ab_eo_incipit_tempus))).

st_cite(creatio_non_in_tempore, 'sed creatio rerum non fuit in tempore, per creationem enim rerum substantia in esse producta est; tempus autem non mensurat substantiam rerum, et praecipue incorporalium', 'but the creation of things was not in time; for by creation the substance of things was brought into being; and time does not measure the substance of things, and especially of incorporeal things').
st_cite(quod_non_in_tempore, 'quod enim non est in tempore, non est in aliquo temporis', 'what is not in time, is not of any part of time').
st_cite(creari_quoddam_fieri, 'philosophus probat quod omne quod fit, fiebat, et sic omne fieri habet prius et posterius; ... cum creari sit quoddam fieri', 'the Philosopher proves (Phys. vi) that everything which is being made, was being made; and so to be made implies a before and after; ... since to be created is to be made').
st_cite(principium_temporis_indivisibile, 'in principio autem temporis, cum sit indivisibile, non est prius et posterius', 'but in the beginning of time, since it is indivisible, there is no before and after').
st_cite(tempus_non_in_principio, 'ipsum etiam tempus creatum est; ... non ergo creatio rerum fuit in principio temporis', 'even time itself is created; ... therefore the creation of things was not in the beginning of time').
st_cite(tempus_divisibile, 'sed non potest creari in principio temporis, cum tempus sit divisibile, principium autem temporis indivisibile', 'but time cannot be created in the beginning of time, since time is divisible, and the beginning of time is indivisible').
st_cite(in_principio_creavit_deus, 'Gen. I dicitur, in principio creavit Deus caelum et terram', 'it is said (Gn. 1:1): In the beginning God created heaven and earth').
st_cite(simul_creata_cum_tempore, 'quatuor enim ponuntur simul creata, scilicet caelum Empyreum, materia corporalis (quae nomine terrae intelligitur), tempus, et natura angelica', 'for four things are stated to be created together, viz. the empyrean heaven, corporeal matter, by which is meant the earth, time, and the angelic nature').
st_cite(in_principio_scilicet_temporis, 'quidam enim posuerunt mundum semper fuisse, et tempus non habere principium; et ad hoc excludendum, exponitur, in principio, scilicet temporis', 'for some said that the world always was, and that time had no beginning; and to exclude this the words In the beginning are interpreted to mean the beginning of time').
st_cite(creatio_neque_motus, 'creatio autem neque est motus neque terminus motus, ut supra dictum est; unde sic aliquid creatur, quod non prius creabatur', 'but creation is neither movement nor the term of movement, as was said above; hence a thing is created in such a way that it was not being created before').
