/*  summa/prima_pars/q044.pl -- I q.44, De processione creaturarum a
    Deo, et de omnium entium prima causa: the arguments of the four
    articles.

    God is subsisting being itself, and subsisting being can only be
    one; so all things other than God are not their own being but
    participate being, and are caused by the one first being (a.1).
    The cause of things as beings is the cause of all that pertains to
    their being in any way, prime matter included (a.2).  The
    determination of natural forms is reduced to the divine wisdom, in
    which are the ratios of all things: God is the first exemplar
    (a.3).  The first agent, agent only, intends only to communicate
    His goodness, which every creature seeks: the divine goodness is
    the end of all things (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum sit necessarium omne ens esse creatum a Deo.

conclusio(st(i, 44, 1), prop(a, other_than_god, caused_by_god)).

ratio(st(i, 44, 1), obj(1),
      [ habitudo_non_de_ratione_entium - prop(e, entia_intellecta_sine_habitudine_ad_causam, caused_by_god),
        entia_intellecta_alia_a_deo - prop(a, entia_intellecta_sine_habitudine_ad_causam, other_than_god) ],
      prop(o, other_than_god, caused_by_god)).
ratio(st(i, 44, 1), obj(2),
      [ necessarium_non_indiget_causa - prop(e, necessaria_in_rebus, caused_by_god),
        multa_necessaria_in_rebus - prop(a, necessaria_in_rebus, other_than_god) ],
      prop(o, other_than_god, caused_by_god)).
ratio(st(i, 44, 1), obj(3),
      [ demonstratio_per_causam - prop(a, caused_by_god, demonstrable_through_their_agent_cause),
        in_mathematicis_non - prop(e, mathematica, demonstrable_through_their_agent_cause) ],
      prop(e, mathematica, caused_by_god)).
ratio(st(i, 44, 1), sed_contra,
      [ ex_ipso_omnia - prop(a, other_than_god, caused_by_god) ],
      prop(a, other_than_god, caused_by_god)).
%   What is in something by participation is caused in it by that to
%   which it belongs essentially; God is subsisting being itself, which
%   can only be one; so all other things are not their own being, but
%   participate being, and are caused by one first being.
ratio(st(i, 44, 1), respondeo,
      [ omnia_alia_participant_esse - prop(a, other_than_god, participating_being_and_not_being_its_own_being),
        causari_ab_uno_primo_ente - prop(a, participating_being_and_not_being_its_own_being, caused_by_god) ],
      prop(a, other_than_god, caused_by_god)).
ratio(st(i, 44, 1), ad(2),
      [ necessaria_habent_causam - prop(a, necessaria_in_rebus, caused_by_god) ],
      prop(a, necessaria_in_rebus, caused_by_god)).
%   Ad 3: mathematical things have an agent cause, though they are not
%   considered by the mathematician in their relation to it.
ratio(st(i, 44, 1), ad(3),
      [ mathematica_habent_causam_agentem - prop(a, mathematica, caused_by_god) ],
      prop(a, mathematica, caused_by_god)).

%   Ad 1: the relation to a cause does not enter the definition of a
%   caused being, but follows from what is of its ratio: from being by
%   participation it follows that it is caused by another.
solutio(st(i, 44, 1), 1, distinguo(habitudo_non_de_ratione_entium, sensus(quantum_ad_definitionem_entis_causati), sensus(quantum_ad_ea_quae_sequuntur_ad_ens_per_participationem))).
%   Ad 2: that what is necessary has no cause is manifestly false;
%   some necessary things have a cause of their necessity, for an agent
%   cause is required not only because the effect can not be, but
%   because it would not be if the cause were not.
solutio(st(i, 44, 1), 2, nego(necessarium_non_indiget_causa)).
%   Ad 3: mathematical things are abstract in reason, not in being;
%   they have an agent cause, but are not considered under that
%   relation.
solutio(st(i, 44, 1), 3, distinguo(demonstratio_per_causam, sensus(de_his_quae_considerantur_secundum_habitudinem_ad_causam_agentem), sensus(de_his_quae_accipiuntur_ut_abstracta_secundum_rationem))).

st_cite(habitudo_non_de_ratione_entium, 'nihil enim prohibet inveniri rem sine eo quod non est de ratione rei, sicut hominem sine albedine; sed habitudo causati ad causam non videtur esse de ratione entium quia sine hac possunt aliqua entia intelligi; ergo sine hac possunt esse', 'there is nothing to prevent a thing from being without that which does not belong to its essence, as a man can be found without whiteness; but the relation of the thing caused to its cause does not appear to be essential to beings, for some beings can be understood without it; therefore they can exist without it').
st_cite(entia_intellecta_alia_a_deo, '(implicitum:) entia quae sine habitudine ad causam intelliguntur, sunt alia a Deo', '(implicit:) the beings that are understood without the relation to a cause are other than God').
st_cite(necessarium_non_indiget_causa, 'ad hoc aliquid indiget causa efficiente, ut sit; ergo quod non potest non esse, non indiget causa efficiente; sed nullum necessarium potest non esse', 'a thing requires an efficient cause in order to exist; therefore whatever cannot but exist does not require an efficient cause; but no necessary thing can not exist').
st_cite(multa_necessaria_in_rebus, 'cum igitur multa sint necessaria in rebus', 'since there are many necessary things in existence').
st_cite(demonstratio_per_causam, 'quorumcumque est aliqua causa, in his potest fieri demonstratio per causam illam', 'whatever things have a cause, can be demonstrated by that cause').
st_cite(in_mathematicis_non, 'sed in mathematicis non fit demonstratio per causam agentem, ut per philosophum patet, in III Metaphys.', 'but in mathematics demonstration is not made by the agent cause, as the Philosopher says (Metaph. iii, text 3)').
st_cite(ex_ipso_omnia, 'dicitur Rom. XI, ex ipso, et per ipsum, et in ipso sunt omnia', 'it is said (Rom. 11:36): Of Him, and by Him, and in Him are all things').
st_cite(omnia_alia_participant_esse, 'ostensum est autem supra ... quod Deus est ipsum esse per se subsistens; et iterum ostensum est quod esse subsistens non potest esse nisi unum; ... relinquitur ergo quod omnia alia a Deo non sint suum esse, sed participant esse', 'now it has been shown above ... that God is the essentially self-subsisting Being; and also that subsisting being must be one; ... therefore all beings apart from God are not their own being, but are beings by participation').
st_cite(causari_ab_uno_primo_ente, 'si enim aliquid invenitur in aliquo per participationem, necesse est quod causetur in ipso ab eo cui essentialiter convenit; ... necesse est igitur omnia quae diversificantur secundum diversam participationem essendi, ut sint perfectius vel minus perfecte, causari ab uno primo ente, quod perfectissime est', 'for if anything is found in anything by participation, it must be caused in it by that to which it belongs essentially; ... therefore it must be that all things which are diversified by the diverse participation of being, so as to be more or less perfect, are caused by one First Being, Who possesses being most perfectly').
st_cite(necessaria_habent_causam, 'hoc manifeste falsum apparet in scientiis demonstrativis, in quibus principia necessaria sunt causae conclusionum necessariarum; et ideo dicit Aristoteles, in V Metaphys., quod sunt quaedam necessaria quae habent causam suae necessitatis', 'this is manifestly false in the demonstrative sciences, where necessary principles are the causes of necessary conclusions; and therefore Aristotle says (Metaph. v, text 6), that there are some necessary things which have a cause of their necessity').
st_cite(mathematica_habent_causam_agentem, 'licet igitur ea quae sunt mathematica habeant causam agentem, non tamen secundum habitudinem quam habent ad causam agentem, cadunt sub consideratione mathematici', 'although, therefore, mathematical entities have an efficient cause, still, their relation to that cause is not the reason why they are brought under the consideration of the mathematician').

%   ================================================================
%   a.2  Utrum materia prima sit creata a Deo.

conclusio(st(i, 44, 2), prop(a, materia_prima, created_by_god)).

ratio(st(i, 44, 2), obj(1),
      [ quod_fit_ex_subiecto - prop(a, created_by_god, composed_of_a_subject_and_something_else),
        materiae_non_subiectum - prop(e, materia_prima, composed_of_a_subject_and_something_else) ],
      prop(e, materia_prima, created_by_god)).
ratio(st(i, 44, 2), obj(2),
      [ primum_principium_passivum - prop(a, materia_prima, the_first_passive_principle),
        principia_divisa - prop(e, the_first_passive_principle, created_by_god) ],
      prop(e, materia_prima, created_by_god)).
ratio(st(i, 44, 2), obj(3),
      [ omne_factum_in_actu - prop(a, created_by_god, in_act_in_some_way),
        materia_tantum_in_potentia - prop(e, materia_prima, in_act_in_some_way) ],
      prop(e, materia_prima, created_by_god)).
ratio(st(i, 44, 2), sed_contra,
      [ prope_nihil - prop(a, materia_prima, created_by_god) ],
      prop(a, materia_prima, created_by_god)).
%   The philosophers came step by step to the truth: first only
%   accidental changes, then substantial forms, both considering being
%   as this or such; some at last considered being as being; the cause
%   of things as beings must cause all that pertains to their being in
%   any way, and so prime matter too.
ratio(st(i, 44, 2), respondeo,
      [ materia_pertinet_ad_esse - prop(a, materia_prima, pertaining_in_some_way_to_the_being_of_things),
        causa_rerum_inquantum_sunt_entia - prop(a, pertaining_in_some_way_to_the_being_of_things, created_by_god) ],
      prop(a, materia_prima, created_by_god)).
%   Ad 2: passion is the effect of action; so the first passive
%   principle is the effect of the first active principle, as the
%   imperfect is caused by the perfect.
ratio(st(i, 44, 2), ad(2),
      [ passio_effectus_actionis - prop(a, the_first_passive_principle, created_by_god) ],
      prop(a, the_first_passive_principle, created_by_god)).

%   Ad 1: the Philosopher speaks of particular becoming, from form to
%   form; we speak of the emanation of things from the universal
%   principle of being, from which matter is not excluded.
solutio(st(i, 44, 2), 1, distinguo(quod_fit_ex_subiecto, sensus(de_fieri_particulari_quod_est_de_forma_in_formam), sensus(de_emanatione_rerum_ab_universali_principio_essendi))).
solutio(st(i, 44, 2), 2, nego(principia_divisa)).
%   Ad 3: the argument shows not that matter is not created, but that
%   it is not created without form; every created thing is in act, not
%   pure act, and what is on the side of potency is created with it.
solutio(st(i, 44, 2), 3, distinguo(omne_factum_in_actu, sensus(de_eo_quod_creatur_ut_totum), sensus(de_eo_quod_concreatur_ut_id_quod_se_habet_ex_parte_potentiae))).

st_cite(quod_fit_ex_subiecto, 'omne enim quod fit, componitur ex subiecto et ex aliquo alio, ut dicitur in I Physic.', 'whatever is made is composed of a subject and of something else (Phys. i, text 62)').
st_cite(materiae_non_subiectum, 'sed materiae primae non est aliquod subiectum', 'but prime matter has no subject').
st_cite(primum_principium_passivum, 'sed sicut primum principium activum est Deus, ita primum principium passivum est materia', 'but as God is the first active principle, so matter is the first passive principle').
st_cite(principia_divisa, 'actio et passio dividuntur contra se invicem; ... ergo Deus et materia prima sunt duo principia contra se invicem divisa, quorum neutrum est ab alio', 'action and passion are opposite members of a division; ... therefore God and prime matter are two principles divided against each other, neither of which is from the other').
st_cite(omne_factum_in_actu, 'omne agens agit sibi simile, et sic, cum omne agens agat inquantum est actu, sequitur quod omne factum aliquo modo sit in actu', 'every agent produces its like; thus, since every agent acts in proportion to its actuality, it follows that everything made is in some way actual').
st_cite(materia_tantum_in_potentia, 'sed materia prima est tantum in potentia, inquantum huiusmodi', 'but prime matter is only in potentiality, formally considered in itself').
st_cite(prope_nihil, 'dicit Augustinus, XII Confess., duo fecisti, domine, unum prope te, scilicet Angelum, aliud prope nihil, scilicet materiam primam', 'Augustine says (Confess. xii, 7), Two things hast Thou made, O Lord; one nigh unto Thyself, namely, angels, the other nigh unto nothing, namely, prime matter').
st_cite(materia_pertinet_ad_esse, '(implicitum:) materia prima pertinet aliquo modo ad esse rerum', '(implicit:) prime matter pertains in some way to the being of things').
st_cite(causa_rerum_inquantum_sunt_entia, 'hoc igitur quod est causa rerum inquantum sunt entia, oportet esse causam rerum, non solum secundum quod sunt talia per formas accidentales, nec secundum quod sunt haec per formas substantiales, sed etiam secundum omne illud quod pertinet ad esse illorum quocumque modo; et sic oportet ponere etiam materiam primam creatam ab universali causa entium', 'therefore whatever is the cause of things considered as beings, must be the cause of things, not only according as they are such by accidental forms, nor according as they are these by substantial forms, but also according to all that belongs to their being at all in any way whatever; and thus it is necessary to say that also prime matter is created by the universal cause of things').
st_cite(passio_effectus_actionis, 'passio est effectus actionis; unde et rationabile est quod primum principium passivum sit effectus primi principii activi, nam omne imperfectum causatur a perfecto', 'passion is an effect of action; hence it is reasonable that the first passive principle should be the effect of the first active principle, since every imperfect thing is caused by one perfect').

%   ================================================================
%   a.3  Utrum causa exemplaris sit aliquid praeter Deum.

conclusio(st(i, 44, 3), prop(a, god, the_first_exemplar_cause_of_all_things)).
conclusio(st(i, 44, 3), prop(e, exemplaria_prima_rerum, existing_outside_god)).

ratio(st(i, 44, 3), obj(1),
      [ exemplatum_similitudo - prop(a, the_first_exemplar_cause_of_all_things, one_whom_creatures_resemble),
        creaturae_longe_a_similitudine - prop(e, god, one_whom_creatures_resemble) ],
      prop(e, god, the_first_exemplar_cause_of_all_things)).
ratio(st(i, 44, 3), obj(2),
      [ species_per_se_existentes - prop(a, exemplaria_prima_rerum, species_of_sensible_things_existing_per_se),
        species_res_extra_deum - prop(a, species_of_sensible_things_existing_per_se, existing_outside_god) ],
      prop(a, exemplaria_prima_rerum, existing_outside_god)).
ratio(st(i, 44, 3), obj(3),
      [ scientiae_de_speciebus - prop(a, exemplaria_prima_rerum, species_existing_not_in_singulars),
        species_non_in_singularibus_extra_deum - prop(a, species_existing_not_in_singulars, existing_outside_god) ],
      prop(a, exemplaria_prima_rerum, existing_outside_god)).
ratio(st(i, 44, 3), obj(4),
      [ si_per_se_esse_prius - if(prop(a, locutio_ipsum_per_se_esse_prius_est_per_se_vita, a_true_locution), prop(a, exemplaria_prima_rerum, existing_outside_god)),
        per_se_esse_prius - prop(a, locutio_ipsum_per_se_esse_prius_est_per_se_vita, a_true_locution) ],
      prop(a, exemplaria_prima_rerum, existing_outside_god)).
ratio(st(i, 44, 3), sed_contra,
      [ exemplar_idem_idea - prop(a, exemplaria_prima_rerum, principal_forms_contained_in_the_divine_intelligence),
        ideae_in_divina_intelligentia - prop(e, principal_forms_contained_in_the_divine_intelligence, existing_outside_god) ],
      prop(e, exemplaria_prima_rerum, existing_outside_god)).
%   An exemplar is needed so that the effect may receive a determinate
%   form; natural things receive determinate forms, and this
%   determination is reduced to the divine wisdom, which devised the
%   order of the universe: in it are the ratios of all things, the
%   ideas; so God is the first exemplar of all things.
ratio(st(i, 44, 3), respondeo,
      [ in_divina_sapientia_rationes - prop(a, god, having_in_his_wisdom_the_ratios_of_all_things),
        primum_exemplar_omnium - prop(a, having_in_his_wisdom_the_ratios_of_all_things, the_first_exemplar_cause_of_all_things) ],
      prop(a, god, the_first_exemplar_cause_of_all_things)).
%   The ideas are exemplar forms existing in the divine mind, not
%   really other than the divine essence.
ratio(st(i, 44, 3), respondeo(2),
      [ formae_exemplares_in_mente_divina - prop(e, exemplaria_prima_rerum, existing_outside_god) ],
      prop(e, exemplaria_prima_rerum, existing_outside_god)).
%   Ad 2: it is of the ratio of man to be in matter; this man is
%   reduced not to a man existing per se in the same species, but to a
%   superexceeding species, such as the separate substances.
ratio(st(i, 44, 3), ad(2),
      [ de_ratione_hominis_materia - prop(e, exemplaria_prima_rerum, species_of_sensible_things_existing_per_se) ],
      prop(e, exemplaria_prima_rerum, species_of_sensible_things_existing_per_se)).
%   Ad 3: things need not have the mode of being that the intellect has
%   in understanding; universals need not subsist apart from
%   particulars as their exemplars.
ratio(st(i, 44, 3), ad(3),
      [ universalia_non_subsistunt - prop(e, exemplaria_prima_rerum, species_existing_not_in_singulars) ],
      prop(e, exemplaria_prima_rerum, species_existing_not_in_singulars)).
%   Ad 4: by "life itself" and "wisdom itself" Dionysius names
%   sometimes God, sometimes the powers given to things, not
%   subsisting things.
ratio(st(i, 44, 3), ad(4),
      [ quandoque_nominat_deum - prop(a, locutio_ipsum_per_se_esse_prius_est_per_se_vita, said_of_god_or_of_powers_given_to_things) ],
      prop(a, locutio_ipsum_per_se_esse_prius_est_per_se_vita, said_of_god_or_of_powers_given_to_things)).

%   Ad 1: creatures are not like God in nature by likeness of species,
%   but by representation of the ratio understood by God, as the house
%   in matter is like the house in the architect's mind.
solutio(st(i, 44, 3), 1, distinguo(creaturae_longe_a_similitudine, sensus(secundum_naturam_similitudine_speciei), sensus(secundum_repraesentationem_rationis_intellectae_a_deo))).
solutio(st(i, 44, 3), 2, nego(species_per_se_existentes)).
solutio(st(i, 44, 3), 3, nego(scientiae_de_speciebus)).
solutio(st(i, 44, 3), 4, nego(si_per_se_esse_prius)).

st_cite(exemplatum_similitudo, 'exemplatum enim habet similitudinem exemplaris', 'what is exemplified has a likeness to its exemplar').
st_cite(creaturae_longe_a_similitudine, 'sed creaturae longe sunt a divina similitudine', 'but creatures are far from being like God').
st_cite(species_per_se_existentes, 'omne quod est per participationem, reducitur ad aliquid per se existens; ... sed quaecumque sunt in sensibilibus rebus, sunt solum per participationem alicuius speciei; ... oportet ergo ponere ipsas species per se existentes, ut per se hominem, et per se equum, et huiusmodi; et haec dicuntur exemplaria', 'whatever exists by participation is reduced to something self-existing; ... but whatever exists in sensible things exists only by participation of some species; ... therefore it is necessary to admit self-existing species, as a per se man, and a per se horse, and the like, which are called the exemplars').
st_cite(species_res_extra_deum, 'sunt igitur exemplaria res quaedam extra Deum', 'therefore exemplars are certain things outside God').
st_cite(scientiae_de_speciebus, 'scientiae et definitiones sunt de ipsis speciebus, non secundum quod sunt in particularibus, quia particularium non est scientia nec definitio; ergo sunt quaedam entia, quae sunt entia vel species non in singularibus; et haec dicuntur exemplaria', 'sciences and definitions are concerned with species themselves, but not as these are in particular things, because there is no science or definition of particular things; therefore there are some beings, which are beings or species not existing in singular things, and these are called exemplars').
st_cite(species_non_in_singularibus_extra_deum, '(implicitum:) species non in singularibus existentes sunt res quaedam extra Deum; ergo idem quod prius', '(implicit:) species not existing in singular things are certain things outside God; therefore the same conclusion follows as above').
st_cite(si_per_se_esse_prius, '(implicitum:) si ipsum secundum se esse prius est eo quod est per se vitam esse, sunt exemplaria res quaedam extra Deum', '(implicit:) if being itself is prior to life itself, exemplars are certain things outside God').
st_cite(per_se_esse_prius, 'hoc idem videtur per Dionysium, qui dicit, V cap. de Div. Nom., quod ipsum secundum se esse, prius est eo quod est per se vitam esse, et eo quod est per se sapientiam esse', 'this likewise appears from Dionysius, who says (Div. Nom. v) that self-subsisting being is before self-subsisting life, and before self-subsisting wisdom').
st_cite(exemplar_idem_idea, 'exemplar est idem quod idea; sed ideae, secundum quod Augustinus libro octoginta trium quaest. dicit, sunt formae principales, quae divina intelligentia continentur', 'the exemplar is the same as the idea; but ideas, according to Augustine (QQ. 83, qu. 46), are the master forms, which are contained in the divine intelligence').
st_cite(ideae_in_divina_intelligentia, '(implicitum:) quae divina intelligentia continentur, non sunt extra Deum; ergo exemplaria rerum non sunt extra Deum', '(implicit:) what is contained in the divine intelligence is not outside God; therefore the exemplars of things are not outside God').
st_cite(in_divina_sapientia_rationes, 'haec autem formarum determinatio oportet quod reducatur, sicut in primum principium, in divinam sapientiam, quae ordinem universi excogitavit; ... et ideo oportet dicere quod in divina sapientia sunt rationes omnium rerum, quas supra diximus ideas', 'now it must be that this determination of forms be reduced to the divine wisdom as its first principle, for divine wisdom devised the order of the universe; ... and therefore we must say that in the divine wisdom are the types of all things, which types we have called ideas').
st_cite(primum_exemplar_omnium, 'ad productionem alicuius rei ideo necessarium est exemplar, ut effectus determinatam formam consequatur; ... sic igitur ipse Deus est primum exemplar omnium', 'for the production of anything an exemplar is necessary in order that the effect may receive a determinate form; ... therefore God is the first exemplar of all things').
st_cite(formae_exemplares_in_mente_divina, 'quas supra diximus ideas, id est formas exemplares in mente divina existentes; quae quidem licet multiplicentur secundum respectum ad res, tamen non sunt realiter aliud a divina essentia', 'which types we have called ideas, i.e. exemplar forms existing in the divine mind; and these, although multiplied by their relations to things, in reality are not apart from the divine essence').
st_cite(de_ratione_hominis_materia, 'de ratione hominis est quod sit in materia, et sic non potest inveniri homo sine materia; licet igitur hic homo sit per participationem speciei, non tamen potest reduci ad aliquid existens per se in eadem specie; sed ad speciem superexcedentem, sicut sunt substantiae separatae', 'it is of the very idea of man to be in matter, and so a man without matter is impossible; therefore although this particular man is a man by participation of the species, he cannot be reduced to anything self-existing in the same species, but to a superior species, such as separate substances').
st_cite(universalia_non_subsistunt, 'non tamen oportet quod res eundem modum habeant in essendo, quem intellectus habet in intelligendo; ... non tamen oportet quod universalia praeter particularia subsistant, ut particularium exemplaria', 'it does not follow that things have the same mode in being that the intellect has in understanding; ... but it is not necessary that universals should subsist outside the particulars as their exemplars').
st_cite(quandoque_nominat_deum, 'sicut dicit Dionysius, XI cap. de Div. Nom., per se vitam et per se sapientiam quandoque nominat ipsum Deum, quandoque virtutes ipsis rebus datas, non autem quasdam subsistentes res, sicut antiqui posuerunt', 'as Dionysius says (Div. Nom. xi), by self-existing life and self-existing wisdom he sometimes denotes God Himself, sometimes the powers given to things themselves; but not any self-subsisting things, as the ancients asserted').

%   ================================================================
%   a.4  Utrum Deus sit causa finalis omnium.

conclusio(st(i, 44, 4), prop(a, god, the_final_cause_of_all_things)).
conclusio(st(i, 44, 4), prop(a, god, acting_for_an_end)).

ratio(st(i, 44, 4), obj(1),
      [ agere_propter_finem_indigentis - prop(a, acting_for_an_end, in_need_of_the_end),
        deus_nullo_indigens - prop(e, god, in_need_of_the_end) ],
      prop(e, god, acting_for_an_end)).
ratio(st(i, 44, 4), obj(2),
      [ deus_primum_agens - prop(a, god, the_first_agent_of_all_things),
        finis_et_agens_non_idem - prop(e, the_first_agent_of_all_things, the_final_cause_of_all_things) ],
      prop(e, god, the_final_cause_of_all_things)).
ratio(st(i, 44, 4), obj(3),
      [ finem_omnia_appetunt - prop(a, the_final_cause_of_all_things, desired_by_all_things),
        deum_non_omnia_appetunt - prop(e, god, desired_by_all_things) ],
      prop(e, god, the_final_cause_of_all_things)).
ratio(st(i, 44, 4), obj(4),
      [ finalis_prima_causarum - if(prop(a, god, the_final_cause_of_all_things), prop(a, god, having_prior_and_posterior_in_himself)),
        quod_est_impossibile - prop(e, god, having_prior_and_posterior_in_himself) ],
      prop(e, god, the_final_cause_of_all_things)).
ratio(st(i, 44, 4), sed_contra,
      [ propter_semetipsum - prop(a, god, the_final_cause_of_all_things) ],
      prop(a, god, the_final_cause_of_all_things)).
%   Every agent acts for an end; the first agent, who is agent only,
%   does not act to acquire an end, but intends only to communicate His
%   perfection, His goodness; and every creature seeks its perfection,
%   a likeness of the divine goodness: so the divine goodness is the
%   end of all things.
ratio(st(i, 44, 4), respondeo,
      [ intendit_communicare_bonitatem - prop(a, god, intending_only_to_communicate_his_goodness_which_every_creature_seeks),
        divina_bonitas_finis - prop(a, intending_only_to_communicate_his_goodness_which_every_creature_seeks, the_final_cause_of_all_things) ],
      prop(a, god, the_final_cause_of_all_things)).
ratio(st(i, 44, 4), respondeo(2),
      [ omne_agens_propter_finem - prop(a, god, acting_for_an_end) ],
      prop(a, god, acting_for_an_end)).
%   Ad 3: all things desire God as their end in desiring any good,
%   whether by intellectual, sensible or natural appetite, which is
%   without knowledge.
ratio(st(i, 44, 4), ad(3),
      [ omnia_appetunt_deum - prop(a, god, desired_by_all_things) ],
      prop(a, god, desired_by_all_things)).

ratio(st(i, 44, 4), ad(4),
      [ unum_secundum_rem - prop(a, god, one_principle_in_reality_considered_as_many_in_reason) ],
      prop(a, god, one_principle_in_reality_considered_as_many_in_reason)).

%   Ad 1: to act from need belongs only to an imperfect agent, apt both
%   to act and to be acted upon; God acts only for His goodness.
solutio(st(i, 44, 4), 1, distinguo(agere_propter_finem_indigentis, sensus(de_agente_imperfecto_quod_natum_est_agere_et_pati), sensus(de_primo_agente_qui_est_agens_tantum))).
%   Ad 2: the form of the thing generated is the end of generation only
%   as it is a likeness of the form of the generator, who intends to
%   communicate its likeness.
solutio(st(i, 44, 4), 2, distinguo(finis_et_agens_non_idem, sensus(de_forma_generati_secundum_se), sensus(de_forma_generati_inquantum_est_similitudo_formae_generantis))).
solutio(st(i, 44, 4), 3, nego(deum_non_omnia_appetunt)).
%   Ad 4: the first principle of all things is one in reality; nothing
%   prevents many things being considered in it in reason, some of
%   which fall first into our understanding.  So the consequence holds
%   of before and after in our understanding, not in God.
solutio(st(i, 44, 4), 4, distinguo(finalis_prima_causarum, sensus(secundum_rationem_quae_in_intellectu_nostro_prius_et_posterius_cadunt), sensus(secundum_rem))).

st_cite(agere_propter_finem_indigentis, 'agere enim propter finem videtur esse alicuius indigentis fine', 'to act for an end seems to imply need of the end').
st_cite(deus_nullo_indigens, 'sed Deus nullo est indigens', 'but God needs nothing').
st_cite(deus_primum_agens, 'sed Deus est primum agens omnium', 'but God is the first agent as producing everything').
st_cite(finis_et_agens_non_idem, 'finis generationis et forma generati et agens non incidunt in idem numero, ut dicitur in II Physic., quia finis generationis est forma generati', 'the end of generation, and the form of the thing generated, and the agent cannot be identical (Phys. ii, text 70), because the end of generation is the form of the thing generated').
st_cite(finem_omnia_appetunt, 'finem omnia appetunt', 'all things desire their end').
st_cite(deum_non_omnia_appetunt, 'sed Deum non omnia appetunt, quia neque omnia ipsum cognoscunt', 'but all things do not desire God, for all do not even know Him').
st_cite(finalis_prima_causarum, 'finalis causa est prima causarum; si igitur Deus sit causa agens et causa finalis, sequitur quod in eo sit prius et posterius', 'the final cause is the first of causes; if, therefore, God is the efficient cause and the final cause, it follows that before and after exist in Him').
st_cite(quod_est_impossibile, 'quod est impossibile', 'which is impossible').
st_cite(propter_semetipsum, 'dicitur Prov. XVI, universa propter semetipsum operatus est dominus', 'it is said (Prov. 16:4): The Lord has made all things for Himself').
st_cite(intendit_communicare_bonitatem, 'sed primo agenti, qui est agens tantum, non convenit agere propter acquisitionem alicuius finis; sed intendit solum communicare suam perfectionem, quae est eius bonitas; et unaquaeque creatura intendit consequi suam perfectionem, quae est similitudo perfectionis et bonitatis divinae', 'but it does not belong to the First Agent, Who is agent only, to act for the acquisition of some end; He intends only to communicate His perfection, which is His goodness; while every creature intends to acquire its own perfection, which is the likeness of the divine perfection and goodness').
st_cite(divina_bonitas_finis, 'est autem idem finis agentis et patientis, inquantum huiusmodi, sed aliter et aliter; ... sic ergo divina bonitas est finis rerum omnium', 'now the end of the agent and of the patient considered as such is the same, but in a different way respectively; ... therefore the divine goodness is the end of all things').
st_cite(omne_agens_propter_finem, 'omne agens agit propter finem, alioquin ex actione agentis non magis sequeretur hoc quam illud, nisi a casu', 'every agent acts for an end: otherwise one thing would not follow more than another from the action of the agent, unless it were by chance').
st_cite(unum_secundum_rem, 'cum Deus sit causa efficiens, exemplaris et finalis omnium rerum, et materia prima sit ab ipso, sequitur quod primum principium omnium rerum sit unum tantum secundum rem; nihil tamen prohibet in eo considerari multa secundum rationem, quorum quaedam prius cadunt in intellectu nostro quam alia', 'since God is the efficient, the exemplar and the final cause of all things, and since primary matter is from Him, it follows that the first principle of all things is one in reality; but this does not prevent us from mentally considering many things in Him, some of which come into our mind before others').
st_cite(omnia_appetunt_deum, 'omnia appetunt Deum ut finem, appetendo quodcumque bonum, sive appetitu intelligibili, sive sensibili, sive naturali, qui est sine cognitione', 'all things desire God as their end, when they desire some good thing, whether this desire be intellectual or sensible, or natural, i.e. without knowledge').
