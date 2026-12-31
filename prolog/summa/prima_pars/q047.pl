/*  summa/prima_pars/q047.pl -- I q.47, De distinctione rerum in
    communi: the arguments of the three articles.

    The multitude and distinction of things is from the intention of
    the first agent, God, who produced many and diverse creatures so
    that what one lacks in representing His goodness another supplies
    (a.1).  The inequality of things is from the divine wisdom, for
    formal distinction always requires inequality, and the universe
    would not be perfect with only one grade of goodness (a.2).  The
    world is one by the unity of order, since all things from God are
    ordered to each other and to Him (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum rerum multitudo et distinctio sit a Deo.

conclusio(st(i, 47, 1), prop(a, distinctio_et_multitudo_rerum, from_the_intention_of_the_first_agent)).
conclusio(st(i, 47, 1), prop(a, distinctio_et_multitudo_rerum, being_from_god)).

ratio(st(i, 47, 1), obj(1),
      [ unum_natum_unum_facere - if(prop(a, god, supremely_one), prop(e, distinctio_et_multitudo_rerum, being_from_god)),
        deus_maxime_unus - prop(a, god, supremely_one) ],
      prop(e, distinctio_et_multitudo_rerum, being_from_god)).
ratio(st(i, 47, 1), obj(2),
      [ exemplatum_assimilatur_exemplari - if(prop(a, god, the_one_exemplar_cause_of_his_effect), prop(e, distinctio_et_multitudo_rerum, being_from_god)),
        deus_causa_exemplaris_effectus - prop(a, god, the_one_exemplar_cause_of_his_effect) ],
      prop(e, distinctio_et_multitudo_rerum, being_from_god)).
ratio(st(i, 47, 1), obj(3),
      [ ad_finem_proportionantur_fini - if(prop(a, finis_creaturae, one_only), prop(e, distinctio_et_multitudo_rerum, being_from_god)),
        finis_creaturae_unus - prop(a, finis_creaturae, one_only) ],
      prop(e, distinctio_et_multitudo_rerum, being_from_god)).
ratio(st(i, 47, 1), sed_contra,
      [ deus_distinxit_lucem - prop(a, distinctio_et_multitudo_rerum, being_from_god) ],
      prop(a, distinctio_et_multitudo_rerum, being_from_god)).
%   God produced things to communicate and represent His goodness; one
%   creature cannot represent it sufficiently, so He produced many and
%   diverse; so distinction is from the intention of the first agent,
%   not from matter or from secondary agents, which would make it
%   chance.
ratio(st(i, 47, 1), respondeo,
      [ quod_deest_uni_suppleatur - prop(a, distinctio_et_multitudo_rerum, required_to_represent_the_divine_goodness),
        produxit_multas_et_diversas - prop(a, required_to_represent_the_divine_goodness, from_the_intention_of_the_first_agent) ],
      prop(a, distinctio_et_multitudo_rerum, from_the_intention_of_the_first_agent)).
ratio(st(i, 47, 1), respondeo(2),
      [ ex_intentione_primi_agentis - prop(a, distinctio_et_multitudo_rerum, from_the_intention_of_the_first_agent),
        primum_agens_quod_est_deus - prop(a, from_the_intention_of_the_first_agent, being_from_god) ],
      prop(a, distinctio_et_multitudo_rerum, being_from_god)).
%   Ad 1: the voluntary agent, as God is, acts by an understood form;
%   since understanding many things is not against His unity, though
%   one He can make many.
ratio(st(i, 47, 1), ad(1),
      [ deus_agens_voluntarium - prop(a, god, a_voluntary_agent_acting_by_an_understood_form),
        agens_voluntarium_multa - prop(a, a_voluntary_agent_acting_by_an_understood_form, able_to_make_many_things_though_one) ],
      prop(a, god, able_to_make_many_things_though_one)).
%   Ad 2: no creature represents the first exemplar, the divine
%   essence, perfectly; so it can be represented by many.
ratio(st(i, 47, 1), ad(2),
      [ nulla_creatura_repraesentat_perfecte - prop(e, other_than_god, representing_the_first_exemplar_perfectly) ],
      prop(e, other_than_god, representing_the_first_exemplar_perfectly)).
%   Ad 3: the creature is not a means equal to its end, which is God;
%   so creatures had to be multiplied.
ratio(st(i, 47, 1), ad(3),
      [ creatura_non_adaequat_finem - prop(e, other_than_god, equal_to_its_end_which_is_god) ],
      prop(e, other_than_god, equal_to_its_end_which_is_god)).

solutio(st(i, 47, 1), 1, distinguo(unum_natum_unum_facere, sensus(de_agente_per_naturam_quod_agit_per_formam_per_quam_est), sensus(de_agente_voluntario_quod_agit_per_formam_intellectam))).
solutio(st(i, 47, 1), 2, distinguo(exemplatum_assimilatur_exemplari, sensus(de_exemplato_quod_perfecte_repraesentat_exemplar), sensus(de_exemplato_quod_non_perfecte_repraesentat))).
solutio(st(i, 47, 1), 3, distinguo(ad_finem_proportionantur_fini, sensus(quando_id_quod_est_ad_finem_adaequat_finem), sensus(quando_non_adaequat_ut_creatura_deum))).

st_cite(unum_natum_unum_facere, 'unum enim semper natum est unum facere; ... ergo non producit nisi unum effectum', 'for one naturally always makes one; ... therefore He produces but one effect').
st_cite(deus_maxime_unus, 'sed Deus est maxime unus, ut ex praemissis patet', 'but God is supremely one, as appears from what precedes').
st_cite(exemplatum_assimilatur_exemplari, 'exemplatum assimilatur suo exemplari; ... ergo, cum Deus sit unus, effectus eius est unus tantum, et non distinctus', 'the representation is assimilated to its exemplar; ... therefore, as God is one, His effect is one only, and not diverse').
st_cite(deus_causa_exemplaris_effectus, 'sed Deus est causa exemplaris sui effectus, ut supra dictum est', 'but God is the exemplar cause of His effect, as was said above').
st_cite(ad_finem_proportionantur_fini, 'ea quae sunt ad finem, proportionantur fini; ... ergo effectus Dei non est nisi unus', 'the means are proportional to the end; ... therefore the effect of God is but one').
st_cite(finis_creaturae_unus, 'sed finis creaturae est unus, scilicet divina bonitas, ut supra ostensum est', 'but the end of the creation is one, viz. the divine goodness, as was shown above').
st_cite(deus_distinxit_lucem, 'dicitur Gen. I, quod Deus distinxit lucem a tenebris, et divisit aquas ab aquis; ergo distinctio et multitudo rerum est a Deo', 'it is said (Gn. 1:4,7) that God divided the light from the darkness, and divided waters from waters; therefore the distinction and multitude of things is from God').
st_cite(quod_deest_uni_suppleatur, 'produxit enim res in esse propter suam bonitatem communicandam creaturis, et per eas repraesentandam; et quia per unam creaturam sufficienter repraesentari non potest, produxit multas creaturas et diversas, ut quod deest uni ad repraesentandam divinam bonitatem, suppleatur ex alia', 'for He brought things into being in order that His goodness might be communicated to creatures, and be represented by them; and because His goodness could not be adequately represented by one creature alone, He produced many and diverse creatures, that what was wanting to one in the representation of the divine goodness might be supplied by another').
st_cite(produxit_multas_et_diversas, '(implicitum:) quod ad repraesentandam divinam bonitatem requiritur, est ex intentione Dei, qui produxit res in esse propter suam bonitatem repraesentandam', '(implicit:) what is required to represent the divine goodness is from the intention of God, who brought things into being that His goodness might be represented').
st_cite(ex_intentione_primi_agentis, 'unde dicendum est quod distinctio rerum et multitudo est ex intentione primi agentis', 'hence we must say that the distinction and multitude of things come from the intention of the first agent').
st_cite(primum_agens_quod_est_deus, 'primi agentis, quod est Deus', 'the first agent, who is God').
st_cite(deus_agens_voluntarium, 'agens autem voluntarium, quale est Deus, ut supra ostensum est, agit per formam intellectam', 'but the voluntary agent, such as God is, as was shown above, acts by an intellectual form').
st_cite(agens_voluntarium_multa, 'cum igitur Deum multa intelligere non repugnet unitati et simplicitati ipsius, ut supra ostensum est, relinquitur quod, licet sit unus, possit multa facere', 'since, therefore, it is not against God\'s unity and simplicity to understand many things, as was shown above, it follows that, although He is one, He can make many things').
st_cite(nulla_creatura_repraesentat_perfecte, 'sed nulla creatura repraesentat perfecte exemplar primum, quod est divina essentia; et ideo potest per multa repraesentari', 'but no creature represents the first exemplar perfectly, which is the divine essence; and, therefore, it can be represented by many things').
st_cite(creatura_non_adaequat_finem, 'sed creatura non sic se habet ad finem qui est Deus; unde oportuit creaturas multiplicari', 'but the creature is not such a means to its end, which is God; and hence the multiplication of creatures is necessary').

%   ================================================================
%   a.2  Utrum inaequalitas rerum sit a Deo.

conclusio(st(i, 47, 2), prop(a, inaequalitas_rerum, caused_by_the_wisdom_of_god)).
conclusio(st(i, 47, 2), prop(e, god, making_all_things_equal)).

ratio(st(i, 47, 2), obj(1),
      [ optimi_optima_adducere - if(prop(a, god, the_best_agent), prop(a, god, making_all_things_equal)),
        deus_optimus - prop(a, god, the_best_agent) ],
      prop(a, god, making_all_things_equal)).
ratio(st(i, 47, 2), obj(2),
      [ aequalitas_effectus_unitatis - if(prop(a, god, one_in_unity), prop(a, god, making_all_things_equal)),
        deus_est_unus - prop(a, god, one_in_unity) ],
      prop(a, god, making_all_things_equal)).
ratio(st(i, 47, 2), obj(3),
      [ iustitiae_inaequalia_inaequalibus - if(prop(e, god, presupposing_inequality_in_giving_being), prop(a, god, making_all_things_equal)),
        non_praesupponitur_inaequalitas - prop(e, god, presupposing_inequality_in_giving_being) ],
      prop(a, god, making_all_things_equal)).
ratio(st(i, 47, 2), sed_contra,
      [ a_domini_scientia_separata - prop(a, inaequalitas_rerum, caused_by_the_wisdom_of_god) ],
      prop(a, inaequalitas_rerum, caused_by_the_wisdom_of_god)).
%   As the wisdom of God is the cause of distinction, so of inequality:
%   formal distinction always requires inequality, and the universe
%   would not be perfect with only one grade of goodness.
ratio(st(i, 47, 2), respondeo,
      [ non_esset_perfectum_universum - prop(a, inaequalitas_rerum, required_for_the_perfection_of_the_universe),
        sapientia_causa_propter_perfectionem - prop(a, required_for_the_perfection_of_the_universe, caused_by_the_wisdom_of_god) ],
      prop(a, inaequalitas_rerum, caused_by_the_wisdom_of_god)).
ratio(st(i, 47, 2), respondeo(2),
      [ sapientia_causa_distinctionis - prop(a, god, the_cause_of_the_formal_distinction_of_things),
        distinctio_formalis_inaequalitatem - prop(e, the_cause_of_the_formal_distinction_of_things, making_all_things_equal) ],
      prop(e, god, making_all_things_equal)).
%   Ad 1: the best agent makes the whole best, each part best in
%   proportion to the whole, not best absolutely.
ratio(st(i, 47, 2), ad(1),
      [ totum_universum_optimum - prop(a, god, making_the_universe_best_as_a_whole_and_one_creature_better_than_another) ],
      prop(a, god, making_the_universe_best_as_a_whole_and_one_creature_better_than_another)).
%   Ad 2: the first effect of unity is equality, the Son; then comes
%   multiplicity, the creature, to which inequality belongs; creatures
%   share only an equality of proportion.
ratio(st(i, 47, 2), ad(2),
      [ creatura_aequalitas_proportionis - prop(a, other_than_god, sharing_only_in_an_equality_of_proportion) ],
      prop(a, other_than_god, sharing_only_in_an_equality_of_proportion)).
%   Ad 3: in the constitution of things inequality is from the
%   perfection of the whole, as the roof differs from the foundation.
ratio(st(i, 47, 2), ad(3),
      [ propter_perfectionem_totius - prop(a, inaequalitas_rerum, required_for_the_perfection_of_the_universe) ],
      prop(a, inaequalitas_rerum, required_for_the_perfection_of_the_universe)).

solutio(st(i, 47, 2), 1, distinguo(optimi_optima_adducere, sensus(producere_totum_effectum_optimum), sensus(quamlibet_partem_facere_optimam_simpliciter))).
solutio(st(i, 47, 2), 2, distinguo(aequalitas_effectus_unitatis, sensus(de_primo_quod_procedit_ab_unitate_scilicet_filio), sensus(de_creatura_cui_competit_inaequalitas))).
solutio(st(i, 47, 2), 3, distinguo(iustitiae_inaequalia_inaequalibus, sensus(in_retributione_praemiorum), sensus(in_constitutione_rerum))).

st_cite(optimi_optima_adducere, 'optimi enim est optima adducere; sed inter optima unum non est maius altero; ergo Dei, qui est optimus, est omnia aequalia facere', 'for it belongs to the best to produce the best; but among things that are best, one is not greater than another; therefore, it belongs to God, Who is the Best, to make all things equal').
st_cite(deus_optimus, 'Dei, qui est optimus', 'God, Who is the Best').
st_cite(aequalitas_effectus_unitatis, 'aequalitas est effectus unitatis, ut dicitur in V Metaphys.; ... ergo fecit omnia aequalia', 'equality is the effect of unity (Metaph. v); ... therefore, He has made all things equal').
st_cite(deus_est_unus, 'sed Deus est unus', 'but God is one').
st_cite(iustitiae_inaequalia_inaequalibus, 'iustitiae est inaequalia inaequalibus dare; sed Deus est iustus in omnibus operibus suis; ... videtur quod fecerit omnia aequalia', 'it is the part of justice to give unequal to unequal things; but God is just in all His works; ... it seems that He has made all things equal').
st_cite(non_praesupponitur_inaequalitas, 'cum ergo operationi eius, qua esse rebus communicat, non praesupponatur aliqua inaequalitas rerum', 'since, therefore, no inequality of things is presupposed to the operation whereby He gives being to things').
st_cite(a_domini_scientia_separata, 'dicitur Eccli. XXXIII, quare dies diem superat, et iterum lux lucem, et annus annum, sol solem? a domini scientia separata sunt', 'it is said (Ecclus. 33:7): Why does one day excel another, and one light another, and one year another year, one sun another sun? By the knowledge of the Lord they were distinguished').
st_cite(non_esset_perfectum_universum, 'non enim esset perfectum universum, si tantum unus gradus bonitatis inveniretur in rebus', 'for the universe would not be perfect if only one grade of goodness were found in things').
st_cite(sapientia_causa_propter_perfectionem, 'sicut ergo divina sapientia causa est distinctionis rerum propter perfectionem universi, ita et inaequalitatis', 'hence, as the divine wisdom is the cause of the distinction of things for the sake of the perfection of the universe, so is it the cause of inequality').
st_cite(sapientia_causa_distinctionis, 'sicut sapientia Dei est causa distinctionis rerum, ita et inaequalitatis', 'as the wisdom of God is the cause of the distinction of things, so the same wisdom is the cause of their inequality').
st_cite(distinctio_formalis_inaequalitatem, 'distinctio autem formalis semper requirit inaequalitatem, quia, ut dicitur in VIII Metaphys., formae rerum sunt sicut numeri, in quibus species variantur per additionem vel subtractionem unitatis', 'now formal distinction always requires inequality, because as the Philosopher says (Metaph. viii), the forms of things are like numbers in which species vary by addition or subtraction of unity').
st_cite(totum_universum_optimum, 'optimi agentis est producere totum effectum suum optimum, non tamen quod quamlibet partem totius faciat optimam simpliciter, sed optimam secundum proportionem ad totum; ... sic igitur et Deus totum universum constituit optimum, secundum modum creaturae, non autem singulas creaturas, sed unam alia meliorem', 'it is part of the best agent to produce an effect which is best in its entirety; but this does not mean that He makes every part of the whole the best absolutely, but in proportion to the whole; ... thus, therefore, God also made the universe to be best as a whole, according to the mode of a creature; whereas He did not make each single creature best, but one better than another').
st_cite(creatura_aequalitas_proportionis, 'primum quod procedit ab unitate, est aequalitas; et deinde procedit multiplicitas; ... et deinde creatura, cui competit inaequalitas; sed tamen etiam a creaturis participatur quaedam aequalitas, scilicet proportionis', 'the first effect of unity is equality; and then comes multiplicity; ... and then from Him the creature proceeds, to which belongs inequality; but nevertheless even creatures share in a certain equality, namely, of proportion').
st_cite(propter_perfectionem_totius, 'sed in constitutione rerum non est inaequalitas partium per quamcumque inaequalitatem praecedentem vel meritorum vel etiam dispositionis materiae; sed propter perfectionem totius', 'but in the constitution of things there is no inequality of parts through any preceding inequality, either of merits or of the disposition of the matter; but inequality comes from the perfection of the whole').

%   ================================================================
%   a.3  Utrum sit unus mundus tantum.

conclusio(st(i, 47, 3), prop(a, mundus, one_only)).
conclusio(st(i, 47, 3), prop(e, god, a_maker_of_many_worlds)).

ratio(st(i, 47, 3), obj(1),
      [ ea_ratione_potuit_multos - if(prop(a, god, creating_by_a_reason_with_infinite_power), prop(a, god, a_maker_of_many_worlds)),
        non_sine_ratione_creavit - prop(a, god, creating_by_a_reason_with_infinite_power) ],
      prop(a, god, a_maker_of_many_worlds)).
ratio(st(i, 47, 3), obj(2),
      [ natura_facit_quod_melius - prop(a, god, doing_what_is_better),
        plures_mundi_meliores - if(prop(a, god, doing_what_is_better), prop(a, god, a_maker_of_many_worlds)) ],
      prop(a, god, a_maker_of_many_worlds)).
ratio(st(i, 47, 3), obj(3),
      [ forma_in_materia_multiplicatur - prop(a, having_a_form_in_matter, multipliable_in_number),
        mundus_habet_formam_in_materia - prop(a, mundus, having_a_form_in_matter) ],
      prop(a, mundus, multipliable_in_number)).
ratio(st(i, 47, 3), sed_contra,
      [ singulariter_mundum_nominavit - prop(a, mundus, one_only) ],
      prop(a, mundus, one_only)).
%   The world is called one by the unity of order; whatever is from
%   God has order to each other and to God; so all belong to one world.
ratio(st(i, 47, 3), respondeo,
      [ quaecumque_a_deo_ordinem_habent - prop(a, mundus, the_whole_of_things_from_god_ordered_to_each_other_and_to_god),
        unitate_ordinis_unus - prop(a, the_whole_of_things_from_god_ordered_to_each_other_and_to_god, one_only) ],
      prop(a, mundus, one_only)).
ratio(st(i, 47, 3), respondeo(2),
      [ omnia_ad_unum_mundum - prop(e, god, a_maker_of_many_worlds) ],
      prop(e, god, a_maker_of_many_worlds)).
%   Ad 1: this very reason is why the world is one: all things must be
%   ordered in one order and to one end.
ratio(st(i, 47, 3), ad(1),
      [ ordinata_uno_ordine - prop(a, god, ordering_all_things_in_one_order_and_to_one_end) ],
      prop(a, god, ordering_all_things_in_one_order_and_to_one_end)).
%   Ad 2: no agent intends material plurality as end; "many worlds are
%   better" is said of material multitude, which God does not intend.
ratio(st(i, 47, 3), ad(2),
      [ nullum_agens_pluralitatem_materialem - prop(e, god, intending_material_plurality_as_end) ],
      prop(e, god, intending_material_plurality_as_end)).
%   Ad 3: the world is composed of the whole of its matter; there can
%   be no other earth than this.
ratio(st(i, 47, 3), ad(3),
      [ mundus_ex_tota_materia - prop(a, mundus, composed_of_the_whole_of_its_matter),
        ex_tota_materia_non_multiplicatur - prop(e, composed_of_the_whole_of_its_matter, multipliable_in_number) ],
      prop(e, mundus, multipliable_in_number)).

solutio(st(i, 47, 3), 1, nego(ea_ratione_potuit_multos)).
solutio(st(i, 47, 3), 2, nego(plures_mundi_meliores)).
solutio(st(i, 47, 3), 3, distinguo(forma_in_materia_multiplicatur, sensus(de_eo_quod_non_constat_ex_tota_sua_materia), sensus(de_mundo_qui_constat_ex_tota_sua_materia))).

st_cite(ea_ratione_potuit_multos, 'sed ea ratione qua creavit unum, potuit creare multos, cum eius potentia non sit limitata ad unius mundi creationem, sed est infinita, ut supra ostensum est; ergo Deus plures mundos produxit', 'but for the same reason He created one, He could create many, since His power is not limited to the creation of one world; but rather it is infinite, as was shown above; therefore God has produced many worlds').
st_cite(non_sine_ratione_creavit, 'ut Augustinus dicit, in libro octoginta trium quaest., inconveniens est dicere quod Deus sine ratione res creavit', 'as Augustine says (QQ. 83, qu. 46), it is unfitting to say that God has created things without a reason').
st_cite(natura_facit_quod_melius, 'natura facit quod melius est, et multo magis Deus', 'nature does what is best and much more does God').
st_cite(plures_mundi_meliores, 'sed melius esset esse plures mundos quam unum, quia plura bona paucioribus meliora sunt; ergo plures mundi facti sunt a Deo', 'but it is better for there to be many worlds than one, because many good things are better than a few; therefore many worlds have been made by God').
st_cite(forma_in_materia_multiplicatur, 'omne quod habet formam in materia, potest multiplicari secundum numerum, manente eadem specie, quia multiplicatio secundum numerum est ex materia', 'everything which has a form in matter can be multiplied in number, the species remaining the same, because multiplication in number comes from matter').
st_cite(mundus_habet_formam_in_materia, 'sed mundus habet formam in materia; ... ita, cum dicitur mundus, significatur forma, cum autem dicitur hic mundus, significatur forma in materia', 'but the world has a form in matter; ... so when we say world, the form is signified, and when we say this world, the form in the matter is signified').
st_cite(singulariter_mundum_nominavit, 'dicitur Ioan. I, mundus per ipsum factus est; ubi singulariter mundum nominavit, quasi uno solo mundo existente', 'it is said (Jn. 1:10): The world was made by Him, where the world is named as one, as if only one existed').
st_cite(quaecumque_a_deo_ordinem_habent, 'quaecumque autem sunt a Deo, ordinem habent ad invicem et ad ipsum Deum, ut supra ostensum est', 'but whatever things come from God, have relation of order to each other, and to God Himself, as shown above').
st_cite(unitate_ordinis_unus, 'ipse ordo in rebus sic a Deo creatis existens, unitatem mundi manifestat; mundus enim iste unus dicitur unitate ordinis, secundum quod quaedam ad alia ordinantur', 'the very order of things created by God shows the unity of the world; for this world is called one by the unity of order, whereby some things are ordered to others').
st_cite(omnia_ad_unum_mundum, 'unde necesse est quod omnia ad unum mundum pertineant; et ideo illi potuerunt ponere plures mundos, qui causam mundi non posuerunt aliquam sapientiam ordinantem, sed casum', 'hence it must be that all things should belong to one world; therefore those only can assert that many worlds exist who do not acknowledge any ordaining wisdom, but rather believe in chance').
st_cite(ordinata_uno_ordine, 'haec ratio est quare mundus est unus, quia debent omnia esse ordinata uno ordine, et ad unum', 'this reason proves that the world is one because all things must be arranged in one order, and to one end').
st_cite(nullum_agens_pluralitatem_materialem, 'nullum agens intendit pluralitatem materialem ut finem, quia materialis multitudo non habet certum terminum, sed de se tendit in infinitum; ... tale autem melius non est de intentione Dei agentis', 'no agent intends material plurality as the end forasmuch as material multitude has no certain limit, but of itself tends to infinity; ... but the best in this sense is not the intention of the divine agent').
st_cite(mundus_ex_tota_materia, 'mundus constat ex sua tota materia', 'the world is composed of the whole of its matter').
st_cite(ex_tota_materia_non_multiplicatur, 'non enim est possibile esse aliam terram quam istam, quia omnis terra ferretur naturaliter ad hoc medium, ubicumque esset; et eadem ratio est de aliis corporibus quae sunt partes mundi', 'for it is not possible for there to be another earth than this one, since every earth would naturally be carried to this central one, wherever it was; the same applies to the other bodies which are part of the world').
