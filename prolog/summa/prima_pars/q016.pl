/*  summa/prima_pars/q016.pl -- I q.16, De veritate: the arguments of
    the eight articles.

    "Sicut bonum nominat id in quod tendit appetitus, ita verum nominat
    id in quod tendit intellectus" (a.1).  Truth is principally in the
    intellect, and in things as they are related to the intellect on
    which they depend; natural things are true by their relation to the
    divine intellect.  Properly it is in the intellect composing and
    dividing, which knows its conformity to the thing (a.2).  The true
    is convertible with being (a.3) and prior in notion to the good
    (a.4).  God is the supreme and first truth (a.5); things are true by
    the one first truth, while each created intellect has its own truth
    (a.6); no created truth is eternal (a.7); the truth of the divine
    intellect is immutable, that of ours mutable (a.8).  `being`, `true`
    and `good` are the transcendentals of the Metaphysics.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum veritas sit tantum in intellectu.

conclusio(st(i, 16, 1), prop(a, truth, principally_in_the_intellect)).
conclusio(st(i, 16, 1), prop(a, natural_thing, true_by_relation_to_the_divine_intellect)).

ratio(st(i, 16, 1), obj(1),
      [ verum_id_quod_est - prop(a, truth, in_things_and_not_in_the_intellect),
        subintellecta - prop(e, in_things_and_not_in_the_intellect, principally_in_the_intellect) ],
      prop(e, truth, principally_in_the_intellect)).
ratio(st(i, 16, 1), obj(2),
      [ error_antiquorum - if(prop(a, truth, principally_in_the_intellect), prop(a, true, true_only_as_understood_by_us)),
        contradictoria_simul_vera - prop(e, true, true_only_as_understood_by_us) ],
      prop(o, truth, principally_in_the_intellect)).
ratio(st(i, 16, 1), obj(3),
      [ opinio_vera_ex_re - prop(a, truth_of_our_intellect, caused_by_the_thing),
        propter_quod_magis - if(prop(a, truth_of_our_intellect, caused_by_the_thing), prop(e, truth, principally_in_the_intellect)) ],
      prop(e, truth, principally_in_the_intellect)).
ratio(st(i, 16, 1), sed_contra,
      [ verum_non_in_rebus - prop(a, truth, principally_in_the_intellect) ],
      prop(a, truth, principally_in_the_intellect)).
%   As the good is the term of appetite and is in the thing desired, so
%   the true is the term of the intellect, and knowledge is as the thing
%   known is in the knower; so the true is principally in the intellect.
ratio(st(i, 16, 1), respondeo(1),
      [ verum_terminus_intellectus - prop(a, truth, term_of_knowledge),
        terminus_in_cognoscente - prop(a, term_of_knowledge, principally_in_the_intellect) ],
      prop(a, truth, principally_in_the_intellect)).
%   A thing is called true absolutely by its relation to the intellect
%   on which it depends; natural things depend on the divine intellect.
ratio(st(i, 16, 1), respondeo(2),
      [ res_naturales_dependent - prop(a, natural_thing, dependent_on_the_divine_intellect),
        vera_absolute - prop(a, dependent_on_the_divine_intellect, true_by_relation_to_the_divine_intellect) ],
      prop(a, natural_thing, true_by_relation_to_the_divine_intellect)).
ratio(st(i, 16, 1), ad(2),
      [ res_naturales_dependent - prop(a, natural_thing, dependent_on_the_divine_intellect),
        vera_absolute - prop(a, dependent_on_the_divine_intellect, true_by_relation_to_the_divine_intellect) ],
      prop(a, natural_thing, true_by_relation_to_the_divine_intellect)).
%   Ad 3: the being of the thing, not its truth, causes the truth of
%   the intellect, as the power of medicine, not its health, causes
%   health.
ratio(st(i, 16, 1), ad(3),
      [ esse_rei_causat - prop(a, truth_of_our_intellect, caused_by_the_being_of_the_thing) ],
      prop(a, truth_of_our_intellect, caused_by_the_being_of_the_thing)).

%   Ad 1: Augustine speaks of the truth of the thing, and excludes from
%   its definition the relation to our intellect, as accidental.
solutio(st(i, 16, 1), 1, distinguo(verum_id_quod_est, sensus(de_veritate_rei), sensus(de_veritate_intellectus))).
%   Ad 2: the ancients related the truth of things to our intellect; the
%   absurdities do not follow if it is related to the divine intellect.
solutio(st(i, 16, 1), 2, distinguo(error_antiquorum, sensus(ad_intellectum_nostrum), sensus(ad_intellectum_divinum))).
solutio(st(i, 16, 1), 3, nego(propter_quod_magis)).

st_cite(verum_id_quod_est, 'Augustinus, in libro Soliloq., reprobat hanc notificationem veri, verum est id quod videtur; et definit sic verum, verum est id quod est; et sic videtur quod veritas sit in rebus, et non in intellectu',
        'Augustine (Soliloq. ii) condemns the definition "that is true which is seen", and defines "the true is that which is"; so it seems that truth resides in things, and not in the intellect').
st_cite(error_antiquorum, 'si veritas est in intellectu solo, nihil erit verum nisi secundum quod intelligitur, quod est error antiquorum philosophorum',
        'if truth is only in the intellect, nothing will be true except in so far as it is understood; and this is the error of the ancient philosophers').
st_cite(contradictoria_simul_vera, 'ad quod sequitur contradictoria simul esse vera', 'from which it follows that contradictories are true at the same time').
st_cite(opinio_vera_ex_re, 'ex eo quod res est vel non est, est opinio vel oratio vera vel falsa', 'from the fact that a thing is or is not, an opinion or a statement is true or false').
st_cite(propter_quod_magis, 'propter quod unumquodque, et illud magis; ergo veritas magis est in rebus quam in intellectu',
        'that on account of which a thing is so is itself more so; therefore truth resides rather in things than in the intellect').
st_cite(verum_non_in_rebus, 'Philosophus dicit, VI Metaphys., quod verum et falsum non sunt in rebus, sed in intellectu', 'the Philosopher says (Metaph. vi) that the true and the false reside not in things, but in the intellect').
st_cite(verum_terminus_intellectus, 'sicut bonum nominat id in quod tendit appetitus, ita verum nominat id in quod tendit intellectus', 'as the good denotes that towards which the appetite tends, so the true denotes that towards which the intellect tends').
st_cite(terminus_in_cognoscente, 'cognitio est secundum quod cognitum est in cognoscente; terminus cognitionis, quod est verum, est in ipso intellectu',
        'knowledge is according as the thing known is in the knower; the term of knowledge, which is the true, is in the intellect itself').
st_cite(res_naturales_dependent, 'res naturales dicuntur esse verae, secundum quod assequuntur similitudinem specierum quae sunt in mente divina',
        'natural things are said to be true in so far as they express the likeness of the species that are in the divine mind').
st_cite(vera_absolute, 'unaquaeque res dicitur vera absolute, secundum ordinem ad intellectum a quo dependet', 'everything is said to be true absolutely, in so far as it is related to the intellect on which it depends').
st_cite(esse_rei_causat, 'esse rei, non veritas eius, causat veritatem intellectus', 'the being of the thing, not its truth, causes the truth of the intellect').

%   ================================================================
%   a.2  Utrum veritas sit solum in intellectu componente et dividente.

conclusio(st(i, 16, 2), prop(a, intellect_composing_and_dividing, knowing_truth)).
conclusio(st(i, 16, 2), prop(e, sense_and_simple_apprehension, knowing_truth)).

ratio(st(i, 16, 2), obj(1),
      [ sensus_semper_veri - prop(a, sense_and_simple_apprehension, always_true),
        subintellecta - prop(a, always_true, knowing_truth) ],
      prop(a, sense_and_simple_apprehension, knowing_truth)).
ratio(st(i, 16, 2), obj(2),
      [ incomplexa_adaequantur - prop(a, sense_and_simple_apprehension, conformed_to_the_thing),
        veritas_adaequatio - prop(a, conformed_to_the_thing, knowing_truth) ],
      prop(a, sense_and_simple_apprehension, knowing_truth)).
ratio(st(i, 16, 2), sed_contra,
      [ circa_simplicia_non_veritas - prop(e, sense_and_simple_apprehension, knowing_truth) ],
      prop(e, sense_and_simple_apprehension, knowing_truth)).
%   To know the conformity of the intellect to the thing is to know
%   truth.  The intellect knows it when it judges that the thing is as
%   the form it apprehends, by composing and dividing; sense, though it
%   has the likeness of the thing, does not know the comparison.
ratio(st(i, 16, 2), respondeo(1),
      [ iudicat_rem_ita_se_habere - prop(a, intellect_composing_and_dividing, knowing_the_conformity),
        conformitatem_cognoscere - prop(a, knowing_the_conformity, knowing_truth) ],
      prop(a, intellect_composing_and_dividing, knowing_truth)).
ratio(st(i, 16, 2), respondeo(2),
      [ sensus_non_cognoscit_comparationem - prop(e, sense_and_simple_apprehension, knowing_the_conformity),
        veritatem_cognoscere - prop(a, knowing_truth, knowing_the_conformity) ],
      prop(e, sense_and_simple_apprehension, knowing_truth)).

%   "Et per hoc patet solutio ad obiecta": truth is in sense and in the
%   intellect knowing what a thing is as in a true thing, not as known
%   in the knower.
solutio(st(i, 16, 2), 1, distinguo(sensus_semper_veri, sensus(ut_in_re_vera), sensus(ut_cognitum_in_cognoscente))).
solutio(st(i, 16, 2), 2, distinguo(veritas_adaequatio, sensus(ut_in_re_vera), sensus(ut_cognitum_in_cognoscente))).

st_cite(sensus_semper_veri, 'Philosophus dicit, in III de Anima, quod sicut sensus propriorum sensibilium semper veri sunt, ita et intellectus eius quod quid est',
        'the Philosopher says (De Anima iii) that as the senses are always true as regards their proper sensible objects, so is the intellect as regards what a thing is').
st_cite(incomplexa_adaequantur, 'sicut intellectus complexorum potest adaequari rebus, ita intellectus incomplexorum, et etiam sensus sentiens rem ut est',
        'as the intellect of complex things can be equated to things, so also can the intellect of simple things, and also sense apprehending a thing as it is').
st_cite(veritas_adaequatio, 'Isaac dicit, in libro de Definitionibus, quod veritas est adaequatio rei et intellectus', 'Isaac says (Liber de Definitionibus) that truth is the equation of thought and thing').
st_cite(circa_simplicia_non_veritas, 'Philosophus dicit, in VI Metaphys., quod circa simplicia et quod quid est non est veritas, nec in intellectu neque in rebus',
        'the Philosopher says (Metaph. vi) that with regard to simple things and what a thing is, truth is found neither in the intellect nor in things').
st_cite(iudicat_rem_ita_se_habere, 'quando iudicat rem ita se habere sicut est forma quam de re apprehendit, tunc primo cognoscit et dicit verum; et hoc facit componendo et dividendo',
        'when it judges that a thing corresponds to the form which it apprehends about that thing, then first it knows and expresses truth; and this it does by composing and dividing').
st_cite(conformitatem_cognoscere, 'per conformitatem intellectus et rei veritas definitur; unde conformitatem istam cognoscere, est cognoscere veritatem',
        'truth is defined by the conformity of intellect and thing; and hence to know this conformity is to know truth').
st_cite(sensus_non_cognoscit_comparationem, 'hanc nullo modo sensus cognoscit; licet enim visus habeat similitudinem visibilis, non tamen cognoscit comparationem quae est inter rem visam et id quod ipse apprehendit de ea',
        'sense in no way knows this; for although sight has the likeness of a visible thing, yet it does not know the comparison between the thing seen and that which itself apprehends of it').
st_cite(veritatem_cognoscere, 'cognoscere veritatem est conformitatem istam cognoscere', 'to know truth is to know this conformity').

%   ================================================================
%   a.3  Utrum verum et ens convertantur.

conclusio(st(i, 16, 3), prop(a, being, true)).
conclusio(st(i, 16, 3), prop(a, true, being)).

ratio(st(i, 16, 3), obj(1),
      [ verum_proprie_in_intellectu - prop(a, true, principally_in_the_intellect),
        ens_proprie_in_rebus - prop(e, being, principally_in_the_intellect) ],
      prop(e, being, true)).
ratio(st(i, 16, 3), obj(2),
      [ verum_ad_non_ens - prop(a, non_being, true),
        non_ens_non_ens - prop(e, non_being, being) ],
      prop(o, true, being)).
ratio(st(i, 16, 3), obj(3),
      [ verum_prius_posterius - if(prop(a, true, prior_in_notion_to_being), prop(o, being, true)),
        verum_prius_ente - prop(a, true, prior_in_notion_to_being) ],
      prop(o, being, true)).
ratio(st(i, 16, 3), sed_contra,
      [ eadem_dispositio - prop(a, being, true) ],
      prop(a, being, true)).
%   As the good is related to appetite, the true is related to
%   knowledge; and everything, as far as it has being, is knowable.
ratio(st(i, 16, 3), respondeo(1),
      [ inquantum_habet_esse - prop(a, being, knowable),
        verum_ordo_ad_cognitionem - prop(a, knowable, true) ],
      prop(a, being, true)).
ratio(st(i, 16, 3), respondeo(2),
      [ verum_fundatur_in_ente - prop(a, true, being) ],
      prop(a, true, being)).

%   Ad 1: the true in things is convertible with being in substance;
%   the true in the intellect, as the manifestative with the manifested.
solutio(st(i, 16, 3), 1, distinguo(verum_proprie_in_intellectu, sensus(de_vero_in_intellectu), sensus(de_vero_in_rebus))).
%   Ad 2: non-being is known as the intellect makes it knowable: it is a
%   being of reason, apprehended by reason.
solutio(st(i, 16, 3), 2, distinguo(non_ens_non_ens, sensus(de_ente_reali), sensus(de_ente_rationis))).
%   Ad 3: being is not apprehended without the notion of the true
%   following on it; but it can be apprehended without the notion of
%   the true being apprehended, while the true cannot without being.
solutio(st(i, 16, 3), 3, distinguo(verum_prius_ente, sensus(ratio_veri_assequitur), sensus(ratio_veri_apprehenditur))).

st_cite(verum_proprie_in_intellectu, 'verum est proprie in intellectu', 'the true resides properly in the intellect').
st_cite(ens_proprie_in_rebus, 'ens autem proprie est in rebus', 'but being is properly in things').
st_cite(verum_ad_non_ens, 'verum se extendit ad ens et non ens, nam verum est quod est esse, et quod non est non esse',
        'the true extends to being and not-being; for it is true that what is, is, and that what is not, is not').
st_cite(non_ens_non_ens, 'id quod se extendit ad ens et non ens, non convertitur cum ente', 'that which extends to being and not-being is not convertible with being').
st_cite(verum_prius_posterius, 'quae se habent secundum prius et posterius, non videntur converti', 'things which stand to each other in order of priority and posteriority seem not to be convertible').
st_cite(verum_prius_ente, 'verum videtur prius esse quam ens, nam ens non intelligitur nisi sub ratione veri', 'the true appears to be prior to being; for being is not understood except under the aspect of the true').
st_cite(eadem_dispositio, 'Philosophus dicit, II Metaphys., quod eadem est dispositio rerum in esse et veritate', 'the Philosopher says (Metaph. ii) that there is the same disposition of things in being and in truth').
st_cite(inquantum_habet_esse, 'unumquodque autem inquantum habet de esse, intantum est cognoscibile', 'everything, in as far as it has being, so far is it knowable').
st_cite(verum_ordo_ad_cognitionem, 'sicut bonum habet rationem appetibilis, ita verum habet ordinem ad cognitionem; et ideo, sicut bonum convertitur cum ente, ita et verum',
        'as good has the nature of what is desirable, so truth is related to knowledge; and thus, as good is convertible with being, so is the true').
st_cite(verum_fundatur_in_ente, 'verum fundatur in ente', 'the true is founded on being').

%   ================================================================
%   a.4  Utrum bonum secundum rationem sit prius quam verum.

conclusio(st(i, 16, 4), prop(a, true, prior_in_notion_to_good)).

ratio(st(i, 16, 4), obj(1),
      [ bonum_universalius - if(prop(a, true, a_kind_of_good), prop(e, true, prior_in_notion_to_good)),
        verum_quoddam_bonum - prop(a, true, a_kind_of_good) ],
      prop(e, true, prior_in_notion_to_good)).
ratio(st(i, 16, 4), obj(2),
      [ quae_in_re_priora - if(prop(a, good, in_things), prop(e, true, prior_in_notion_to_good)),
        bonum_in_rebus - prop(a, good, in_things) ],
      prop(e, true, prior_in_notion_to_good)).
ratio(st(i, 16, 4), obj(3),
      [ veritas_virtus - prop(a, truth, virtue),
        virtus_sub_bono - prop(a, virtue, a_kind_of_good),
        subintellecta - if(prop(a, truth, a_kind_of_good), prop(e, true, prior_in_notion_to_good)) ],
      prop(e, true, prior_in_notion_to_good)).
ratio(st(i, 16, 4), sed_contra,
      [ verum_in_mathematicis - prop(a, true, prior_in_notion_to_good) ],
      prop(a, true, prior_in_notion_to_good)).
%   The good and the true, convertible with being in supposit, differ
%   in notion; the true is nearer to being, which is first, regarding
%   being itself simply and immediately, while the good follows being
%   as it is in some way perfect.
ratio(st(i, 16, 4), respondeo,
      [ verum_propinquius_enti - prop(a, true, nearer_to_being_than_good),
        ens_prius - prop(a, nearer_to_being_than_good, prior_in_notion_to_good) ],
      prop(a, true, prior_in_notion_to_good)).
ratio(st(i, 16, 4), ad(1),
      [ verum_propinquius_enti - prop(a, true, nearer_to_being_than_good),
        ens_prius - prop(a, nearer_to_being_than_good, prior_in_notion_to_good) ],
      prop(a, true, prior_in_notion_to_good)).
%   Ad 2: the intellect apprehends first being, second that it
%   understands being, third that it desires being.
ratio(st(i, 16, 4), ad(2),
      [ primo_ens_secundo_verum - prop(a, true, prior_in_notion_to_good) ],
      prop(a, true, prior_in_notion_to_good)).

%   Ad 1: the good is universal in the order of things desirable, the
%   true in the order of things intelligible; so it is not prior
%   absolutely.
solutio(st(i, 16, 4), 1, distinguo(bonum_universalius, sensus(in_ordine_appetibilium), sensus(in_ordine_intelligibilium))).
solutio(st(i, 16, 4), 2, distinguo(quae_in_re_priora, sensus(prius_in_re), sensus(prius_ratione))).
%   Ad 3: the virtue called truth is not truth in general, but a
%   particular truth by which man shows himself as he is.
solutio(st(i, 16, 4), 3, distinguo(veritas_virtus, sensus(veritas_particularis), sensus(veritas_communis))).

st_cite(bonum_universalius, 'quod est universalius, secundum rationem prius est; sed bonum est universalius quam verum; ergo bonum prius est secundum rationem quam verum',
        'what is more universal is prior in idea; but good is more universal than the true; therefore good is prior in idea to the true').
st_cite(verum_quoddam_bonum, 'verum est quoddam bonum, scilicet intellectus', 'the true is a kind of good, namely, of the intellect').
st_cite(quae_in_re_priora, 'bonum est in rebus, verum autem in compositione et divisione intellectus; ea quae sunt in re, sunt priora his quae sunt in intellectu',
        'good is in things, but the true in the intellect composing and dividing; and what is in things is prior to what is in the intellect').
st_cite(bonum_in_rebus, 'bonum est in rebus', 'good is in things').
st_cite(veritas_virtus, 'veritas est quaedam species virtutis, ut patet in IV Ethic.', 'truth is a species of virtue, as is clear in Ethic. iv').
st_cite(virtus_sub_bono, 'virtus continetur sub bono, est enim bona qualitas mentis', 'virtue is included under good; since it is a good quality of the mind').
st_cite(verum_in_mathematicis, 'quod est in pluribus, est prius secundum rationem; sed verum est in quibusdam in quibus non est bonum, scilicet in mathematicis',
        'what is in more things is prior in idea; but the true is in some things wherein good is not, as, for instance, in mathematics').
st_cite(verum_propinquius_enti, 'verum propinquius se habet ad ens, quod est prius, quam bonum; nam verum respicit ipsum esse simpliciter et immediate, ratio autem boni consequitur esse, secundum quod est aliquo modo perfectum',
        'the true is more closely related to being, which is prior, than is good; for the true regards being itself simply and immediately, while the nature of good follows being in so far as being is in some way perfect').
st_cite(ens_prius, 'ens est prius; unde verum, absolute loquendo, prius est quam bonum', 'being is prior; so the true, absolutely speaking, is prior to good').
st_cite(primo_ens_secundo_verum, 'intellectus per prius apprehendit ipsum ens; et secundario apprehendit se intelligere ens; et tertio apprehendit se appetere ens; unde primo est ratio entis, secundo ratio veri, tertio ratio boni',
        'the intellect apprehends primarily being itself; secondly, it apprehends that it understands being; and thirdly, that it desires being; hence the idea of being is first, that of truth second, and the idea of good third').

%   ================================================================
%   a.5  Utrum Deus sit veritas.

conclusio(st(i, 16, 5), prop(a, god, having_truth)).
conclusio(st(i, 16, 5), prop(a, god, supreme_and_first_truth)).

ratio(st(i, 16, 5), obj(1),
      [ veritas_in_compositione - prop(a, having_truth, knowing_by_composition),
        supra(st(i, 3, 7)) - prop(e, god, composite),
        subintellecta - prop(a, knowing_by_composition, composite) ],
      prop(e, god, having_truth)).
ratio(st(i, 16, 5), obj(2),
      [ similitudo_principii - prop(a, having_truth, likeness_to_a_principle),
        dei_non_similitudo - prop(e, god, likeness_to_a_principle) ],
      prop(e, god, having_truth)).
ratio(st(i, 16, 5), obj(3),
      [ omne_verum_ab_ipso - if(prop(a, god, having_truth), prop(a, god, cause_of_the_sin)),
        subintellecta - prop(e, god, cause_of_the_sin) ],
      prop(e, god, having_truth)).
ratio(st(i, 16, 5), sed_contra,
      [ ego_sum_veritas - prop(a, god, supreme_and_first_truth) ],
      prop(a, god, supreme_and_first_truth)).
%   Truth is in the intellect as it apprehends a thing as it is, and in
%   the thing as its being is conformable to an intellect.  In God His
%   being is not only conformed to His intellect, but is His very
%   understanding (q.14 a.4), the measure and cause of every other
%   being and intellect; so He is the supreme and first truth.
ratio(st(i, 16, 5), respondeo(1),
      [ ex(st(i, 14, 4)) - prop(a, god, whose_being_is_his_understanding),
        ipse_est_suum_esse_et_intelligere - prop(a, whose_being_is_his_understanding, supreme_and_first_truth) ],
      prop(a, god, supreme_and_first_truth)).
ratio(st(i, 16, 5), respondeo(2),
      [ ex(st(i, 14, 4)) - prop(a, god, whose_being_is_his_understanding),
        maxime_in_deo - prop(a, whose_being_is_his_understanding, having_truth) ],
      prop(a, god, having_truth)).
ratio(st(i, 16, 5), ad(3),
      [ ex(st(i, 14, 4)) - prop(a, god, whose_being_is_his_understanding),
        maxime_in_deo - prop(a, whose_being_is_his_understanding, having_truth) ],
      prop(a, god, having_truth)).

%   Ad 1: though there is no composition and division in the divine
%   intellect, by His simple intelligence He judges of all things and
%   knows all complex things.
solutio(st(i, 16, 5), 1, distinguo(veritas_in_compositione, sensus(per_modum_enuntiabilium), sensus(per_simplicem_intelligentiam))).
%   Ad 2: properly speaking the divine truth is not the likeness of a
%   principle; but it may be so called, resolving the affirmative into a
%   negative, as His being is not unlike His intellect.
solutio(st(i, 16, 5), 2, distinguo(dei_non_similitudo, sensus(proprie_loquendo), sensus(resolvendo_in_negativam))).
%   Ad 3: all the truth in "that he sins is true" is from God; to infer
%   that his sin is from God is a fallacy of accident.
solutio(st(i, 16, 5), 3, distinguo(omne_verum_ab_ipso, sensus(quantum_ad_veritatem_apprehensionis), sensus(quantum_ad_ipsum_actum))).

st_cite(veritas_in_compositione, 'veritas consistit in compositione et divisione intellectus', 'truth consists in the intellect composing and dividing').
st_cite(similitudo_principii, 'veritas, secundum Augustinum, in libro de Vera Relig., est similitudo principii', 'truth, according to Augustine (De Vera Relig. xxxvi), is a likeness to the principle').
st_cite(dei_non_similitudo, 'Dei non est similitudo ad principium', 'there is in God no likeness to a principle').
st_cite(omne_verum_ab_ipso, 'si in Deo sit veritas, omne verum erit ab ipso; sed aliquem peccare est verum; ergo hoc erit a Deo',
        'if there is truth in God, all truth will be from Him; but it is true that someone sins; therefore this will be from God').
st_cite(ego_sum_veritas, 'dicit Dominus, Ioan. XIV: ego sum via, veritas et vita', 'Our Lord says (Jn. 14:6): I am the Way, the Truth, and the Life').
st_cite(ipse_est_suum_esse_et_intelligere, 'suum intelligere est mensura et causa omnis alterius esse et omnis alterius intellectus; et ipse est suum esse et intelligere; unde sequitur quod ipse sit ipsa summa et prima veritas',
        'His act of understanding is the measure and cause of every other being and of every other intellect, and He Himself is His own being and act of understanding; so He is the highest and first truth itself').
st_cite(maxime_in_deo, 'veritas invenitur in intellectu secundum quod apprehendit rem ut est, et in re secundum quod habet esse conformabile intellectui; hoc autem maxime invenitur in Deo',
        'truth is found in the intellect according as it apprehends a thing as it is, and in things according as they have being conformable to an intellect; this is to the greatest degree found in God').

%   ================================================================
%   a.6  Utrum sit una sola veritas, secundum quam omnia sunt vera.

conclusio(st(i, 16, 6), prop(a, natural_thing, true_by_the_one_first_truth)).
conclusio(st(i, 16, 6), prop(a, created_intellect, having_its_own_truth)).

ratio(st(i, 16, 6), obj(1),
      [ veritas_maior_mente - prop(a, truth_by_which_the_mind_judges, greater_than_the_mind),
        solus_deus_veritas - if(prop(a, truth_by_which_the_mind_judges, greater_than_the_mind), prop(e, created_intellect, having_its_own_truth)) ],
      prop(e, created_intellect, having_its_own_truth)).
ratio(st(i, 16, 6), obj(2),
      [ unum_tempus - prop(a, temporal_thing, measured_by_one_time),
        sicut_tempus_ita_veritas - if(prop(a, temporal_thing, measured_by_one_time), prop(e, created_intellect, having_its_own_truth)) ],
      prop(e, created_intellect, having_its_own_truth)).
ratio(st(i, 16, 6), sed_contra,
      [ diminutae_sunt_veritates - prop(a, created_intellect, having_its_own_truth) ],
      prop(a, created_intellect, having_its_own_truth)).
%   What is said analogically of many is found by its proper ratio in
%   one only.  Truth is first in the intellect, then in things as
%   related to the divine intellect (a.1).  As in the intellect, there
%   are many truths in many created intellects; as in things, all are
%   true by the one first truth of the divine intellect.
ratio(st(i, 16, 6), respondeo(1),
      [ supra(st(i, 16, 1)) - prop(a, natural_thing, true_by_relation_to_the_divine_intellect),
        una_veritas_divini_intellectus - prop(a, true_by_relation_to_the_divine_intellect, true_by_the_one_first_truth) ],
      prop(a, natural_thing, true_by_the_one_first_truth)).
ratio(st(i, 16, 6), respondeo(2),
      [ multae_veritates_in_intellectibus - prop(a, created_intellect, having_its_own_truth) ],
      prop(a, created_intellect, having_its_own_truth)).
ratio(st(i, 16, 6), ad(1),
      [ multae_veritates_in_intellectibus - prop(a, created_intellect, having_its_own_truth) ],
      prop(a, created_intellect, having_its_own_truth)).
ratio(st(i, 16, 6), ad(2),
      [ supra(st(i, 16, 1)) - prop(a, natural_thing, true_by_relation_to_the_divine_intellect),
        una_veritas_divini_intellectus - prop(a, true_by_relation_to_the_divine_intellect, true_by_the_one_first_truth) ],
      prop(a, natural_thing, true_by_the_one_first_truth)).

%   Ad 1: the soul judges of all things by the first truth, reflected
%   in it as in a mirror; created truth is greater than the soul only in
%   a certain respect, as its perfection.
solutio(st(i, 16, 6), 1, distinguo(solus_deus_veritas, sensus(de_veritate_prima), sensus(de_veritate_creata))).
%   Ad 2: Anselm's saying is true as things are called true by relation
%   to the divine intellect.
solutio(st(i, 16, 6), 2, distinguo(sicut_tempus_ita_veritas, sensus(de_veritate_rerum), sensus(de_veritate_intellectus))).

st_cite(veritas_maior_mente, 'veritas est maior mente humana, alioquin mens iudicaret de veritate; nunc autem omnia iudicat secundum veritatem',
        'truth is greater than the human mind, otherwise the mind would be the judge of truth; whereas in fact it judges all things according to truth').
st_cite(solus_deus_veritas, 'secundum Augustinum, nihil est maius mente humana, nisi Deus; ergo solus Deus est veritas; ergo non est alia veritas quam Deus',
        'according to Augustine, nothing is greater than the mind of man, except God; therefore God alone is truth; therefore there is no other truth but God').
st_cite(unum_tempus, 'unum est tempus omnium temporalium', 'there is one time for all temporal things').
st_cite(sicut_tempus_ita_veritas, 'Anselmus dicit, in libro de Veritate, quod sicut tempus se habet ad temporalia, ita veritas ad res veras; ergo una est veritas, qua omnia vera sunt',
        'Anselm says (De Verit. xiv) that, as time is related to temporal things, so is truth to true things; therefore there is one truth only, by which all things are true').
st_cite(diminutae_sunt_veritates, 'in Psalmo XI dicitur, diminutae sunt veritates a filiis hominum', 'it is written (Ps. 11:2): truths are decayed from among the children of men').
st_cite(una_veritas_divini_intellectus, 'si loquamur de veritate secundum quod est in rebus, sic omnes sunt verae una prima veritate, cui unumquodque assimilatur secundum suam entitatem',
        'if we speak of truth as it is in things, then all things are true by one primary truth, to which each one is assimilated according to its own entity').
st_cite(multae_veritates_in_intellectibus, 'si loquamur de veritate prout existit in intellectu, secundum propriam rationem, sic in multis intellectibus creatis sunt multae veritates',
        'if we speak of truth as it exists in the intellect, according to its proper nature, then there are many truths in many created intellects').

%   ================================================================
%   a.7  Utrum veritas creata sit aeterna.

conclusio(st(i, 16, 7), prop(e, created_truth, eternal)).
conclusio(st(i, 16, 7), prop(a, veritas_divini_intellectus, eternal)).

ratio(st(i, 16, 7), obj(1),
      [ nihil_magis_aeternum - prop(a, truth_of_mathematical_propositions, eternal),
        horum_veritas_creata - prop(a, truth_of_mathematical_propositions, created_truth) ],
      prop(i, created_truth, eternal)).
ratio(st(i, 16, 7), obj(2),
      [ universalia_semper - prop(a, universal, always_and_everywhere),
        quod_semper_aeternum - prop(a, always_and_everywhere, eternal),
        ergo_et_verum - if(prop(a, universal, eternal), prop(i, created_truth, eternal)) ],
      prop(i, created_truth, eternal)).
ratio(st(i, 16, 7), obj(3),
      [ semper_verum_futurum - prop(a, truth_of_a_future_proposition, eternal),
        veritas_de_futuro_creata - prop(a, truth_of_a_future_proposition, created_truth) ],
      prop(i, created_truth, eternal)).
ratio(st(i, 16, 7), obj(4),
      [ veritas_sine_principio - prop(a, truth_of_enuntiables, without_beginning_or_end),
        carens_principio_aeternum - prop(a, without_beginning_or_end, eternal),
        subintellecta - prop(a, truth_of_enuntiables, created_truth) ],
      prop(i, created_truth, eternal)).
ratio(st(i, 16, 7), sed_contra,
      [ solus_deus_aeternus - prop(e, created_truth, eternal) ],
      prop(e, created_truth, eternal)).
%   The truth of enunciables is the truth of an intellect; if no
%   intellect were eternal, no truth would be.  Only the divine
%   intellect is eternal, and its truth is God Himself.
ratio(st(i, 16, 7), respondeo(1),
      [ veritas_enuntiabilium_est_intellectus - prop(a, created_truth, truth_of_a_created_intellect),
        solus_intellectus_divinus_aeternus - prop(e, truth_of_a_created_intellect, eternal) ],
      prop(e, created_truth, eternal)).
ratio(st(i, 16, 7), respondeo(2),
      [ veritas_intellectus_divini_deus - prop(a, veritas_divini_intellectus, the_substance_of_god),
        ex(st(i, 10, 2)) - prop(a, the_substance_of_god, eternal) ],
      prop(a, veritas_divini_intellectus, eternal)).

%   Ad 1: these have eternity in the divine mind.
solutio(st(i, 16, 7), 1, distinguo(nihil_magis_aeternum, sensus(in_mente_divina), sensus(in_seipsis))).
%   Ad 2: universals are always and everywhere by abstraction from here
%   and now, not as having in themselves what extends to all time; so
%   they are not eternal, except in an intellect, if one is eternal.
solutio(st(i, 16, 7), 2, distinguo(quod_semper_aeternum, sensus(habens_unde_se_extendat), sensus(per_abstractionem_ab_hic_et_nunc))).
%   Ad 3: what now is was future before it was because it was in its
%   cause; only the first cause, God, is eternal.
solutio(st(i, 16, 7), 3, distinguo(semper_verum_futurum, sensus(in_causa_sempiterna), sensus(in_seipsis))).
%   Ad 4: our intellect is not eternal, nor the truth of the enunciables
%   we form; before it was, it was true only for the divine intellect.
solutio(st(i, 16, 7), 4, distinguo(veritas_sine_principio, sensus(in_intellectu_divino), sensus(in_intellectu_nostro))).

st_cite(nihil_magis_aeternum, 'Augustinus dicit, in libro de Libero Arbitrio, quod nihil est magis aeternum quam ratio circuli, et duo et tria esse quinque',
        'Augustine says (De Lib. Arbit. ii) that nothing is more eternal than the nature of a circle, and that two added to three make five').
st_cite(horum_veritas_creata, 'horum veritas est veritas creata', 'the truth of these is a created truth').
st_cite(universalia_semper, 'universalia sunt ubique et semper', 'universals are everywhere and always').
st_cite(quod_semper_aeternum, 'omne quod est semper, est aeternum', 'whatever is always, is eternal').
st_cite(ergo_et_verum, 'ergo sunt aeterna; ergo et verum, quod est maxime universale', 'therefore they are eternal; and so is the true, which is the most universal').
st_cite(semper_verum_futurum, 'id quod est verum in praesenti, semper fuit verum esse futurum', 'what is true in the present was always true as future').
st_cite(veritas_de_futuro_creata, 'sicut veritas propositionis de praesenti est veritas creata, ita veritas propositionis de futuro', 'as the truth of a proposition about the present is a created truth, so is that of a proposition about the future').
st_cite(veritas_sine_principio, 'veritas enuntiabilium caret principio et fine; quia, si veritas incoepit cum ante non esset, verum erat veritatem non esse, et sic veritas erat antequam inciperet',
        'the truth of enunciables has neither beginning nor end; for if truth had a beginning, before it was, it was true that truth did not exist, and so truth existed before it began').
st_cite(carens_principio_aeternum, 'omne quod caret principio et fine, est aeternum', 'all that is without beginning and end is eternal').
st_cite(solus_deus_aeternus, 'solus Deus est aeternus, ut supra habitum est', 'God alone is eternal, as was shown above').
st_cite(veritas_enuntiabilium_est_intellectus, 'veritas enuntiabilium non est aliud quam veritas intellectus; unde si nullus intellectus esset aeternus, nulla veritas esset aeterna',
        'the truth of enunciations is no other than the truth of the intellect; so if no intellect were eternal, no truth would be eternal').
st_cite(solus_intellectus_divinus_aeternus, 'quia solus intellectus divinus est aeternus, in ipso solo veritas aeternitatem habet', 'because only the divine intellect is eternal, in it alone truth has eternity').
st_cite(veritas_intellectus_divini_deus, 'veritas intellectus divini est ipse Deus, ut supra ostensum est', 'the truth of the divine intellect is God Himself, as shown already').

%   ================================================================
%   a.8  Utrum veritas sit immutabilis.

conclusio(st(i, 16, 8), prop(a, veritas_divini_intellectus, immutable)).
conclusio(st(i, 16, 8), prop(a, truth_of_our_intellect, mutable)).
conclusio(st(i, 16, 8), prop(i, truth_of_a_proposition, mutable)).

ratio(st(i, 16, 8), obj(1),
      [ veritas_non_aequalis_menti - prop(e, truth_of_our_intellect, mutable) ],
      prop(e, truth_of_our_intellect, mutable)).
ratio(st(i, 16, 8), obj(2),
      [ veritas_remanet - prop(a, truth_of_our_intellect, remaining_after_every_change),
        remanens_immutabile - prop(e, remaining_after_every_change, mutable) ],
      prop(e, truth_of_our_intellect, mutable)).
ratio(st(i, 16, 8), obj(3),
      [ rectitudo_anselmi - prop(a, truth_of_a_proposition, signifying_as_ordered_by_the_divine_mind),
        significat_eo_non_sedente - prop(e, signifying_as_ordered_by_the_divine_mind, mutable) ],
      prop(e, truth_of_a_proposition, mutable)).
ratio(st(i, 16, 8), obj(4),
      [ eadem_causa - prop(a, truth_of_a_proposition, caused_by_the_same_thing_in_every_tense),
        idem_effectus - prop(e, caused_by_the_same_thing_in_every_tense, mutable) ],
      prop(e, truth_of_a_proposition, mutable)).
ratio(st(i, 16, 8), sed_contra,
      [ diminutae_sunt_veritates_8 - prop(a, truth_of_our_intellect, mutable) ],
      prop(a, truth_of_our_intellect, mutable)).
%   The truth of an intellect is its conformity to the thing, which
%   varies by a change of either extreme: of opinion, or of the thing.
%   In an intellect where opinions cannot alternate, and nothing escapes
%   its grasp, truth is immutable: such is the divine intellect.  Ours
%   is mutable, and with it the truth of the proposition that signifies
%   its opinion (ad 3).
ratio(st(i, 16, 8), respondeo(1),
      [ intellectus_divinus_non_alternat - prop(a, veritas_divini_intellectus, conformity_that_cannot_vary),
        immutabilis_veritas - prop(a, conformity_that_cannot_vary, immutable) ],
      prop(a, veritas_divini_intellectus, immutable)).
ratio(st(i, 16, 8), respondeo(2),
      [ veritas_conformitas - prop(a, truth_of_our_intellect, conformity_that_can_vary),
        mutatio_de_vero_in_falsum - prop(a, conformity_that_can_vary, mutable) ],
      prop(a, truth_of_our_intellect, mutable)).
ratio(st(i, 16, 8), respondeo(3),
      [ mutatur_veritas_propositionis - prop(i, truth_of_a_proposition, mutable) ],
      prop(i, truth_of_a_proposition, mutable)).

%   Ad 1: Augustine speaks of the divine truth.
solutio(st(i, 16, 8), 1, distinguo(veritas_non_aequalis_menti, sensus(de_veritate_divina), sensus(de_veritate_humana))).
%   Ad 2: as being is not generated or corrupted of itself, truth
%   changes, not so that no truth remains, but so that the truth which
%   was before does not remain.
solutio(st(i, 16, 8), 2, distinguo(veritas_remanet, sensus(aliqua_veritas_remanet), sensus(eadem_veritas_remanet))).
%   Ad 3: "Socrates sedet" keeps the truth of a thing, as a significant
%   sound, when Socrates rises; its truth of signification changes.
solutio(st(i, 16, 8), 3, distinguo(rectitudo_anselmi, sensus(veritate_rei), sensus(veritate_significationis))).
%   Ad 4: the sitting of Socrates does not stand the same way before,
%   during and after; so neither does the truth it causes.
solutio(st(i, 16, 8), 4, distinguo(eadem_causa, sensus(eadem_res), sensus(eodem_modo_se_habens))).

st_cite(veritas_non_aequalis_menti, 'Augustinus dicit, in libro II de Libero Arbitrio, quod veritas non est aequalis menti, quia esset mutabilis, sicut et mens',
        'Augustine says (De Lib. Arbit. ii) that truth is not on a par with the mind, because it would be mutable, as is the mind').
st_cite(veritas_remanet, 'veritas remanet post omnem mutationem, quia post omnem mutationem verum est dicere esse vel non esse', 'truth remains after every change; for after every change it is true to say that a thing is, or is not').
st_cite(remanens_immutabile, 'id quod remanet post omnem mutationem, est immutabile', 'what remains after every change is immutable').
st_cite(rectitudo_anselmi, 'veritas, secundum Anselmum, est rectitudo quaedam, inquantum aliquid implet id quod est de ipso in mente divina; haec autem propositio, Socrates sedet, accipit a mente divina ut significet Socratem sedere',
        'truth, according to Anselm (De Verit. viii), is a sort of rightness, in so far as a thing fulfils that which is about it in the divine mind; but this proposition "Socrates sits" receives from the divine mind the signification that Socrates does sit').
st_cite(significat_eo_non_sedente, 'quod significat etiam eo non sedente; ergo veritas propositionis nullo modo mutatur', 'which it has even though he does not sit; therefore the truth of the proposition in no way changes').
st_cite(eadem_causa, 'eadem res est causa veritatis harum trium propositionum, Socrates sedet, sedebit, et sedit', 'the same thing is the cause of the truth of the three propositions "Socrates sits, will sit, sat"').
st_cite(idem_effectus, 'ubi est eadem causa, et idem effectus; ergo veritas harum propositionum immutabiliter manet', 'where there is the same cause, there is the same effect; therefore the truth of these propositions remains unchangeably').
st_cite(diminutae_sunt_veritates_8, 'in Psalmo XI dicitur, diminutae sunt veritates a filiis hominum', 'it is written (Ps. 11:2): truths are decayed from among the children of men').
st_cite(intellectus_divinus_non_alternat, 'si sit aliquis intellectus in quo non possit esse alternatio opinionum, vel cuius acceptionem non potest subterfugere res aliqua, in eo est immutabilis veritas; talis autem est intellectus divinus',
        'if there is an intellect wherein there can be no alternation of opinions, and the knowledge of which nothing can escape, in this is immutable truth; and such is the divine intellect').
st_cite(immutabilis_veritas, 'unde veritas divini intellectus est immutabilis', 'hence the truth of the divine intellect is immutable').
st_cite(veritas_conformitas, 'veritas intellectus in hoc consistit, quod habeat conformitatem ad res intellectas; quae quidem conformitas variari potest dupliciter, ex mutatione alterius extremi',
        'the truth of the intellect consists in its conformity to the things understood; and this conformity may vary in two ways, by a change in either extreme').
st_cite(mutatio_de_vero_in_falsum, 'utroque modo fit mutatio de vero in falsum; veritas autem intellectus nostri mutabilis est', 'in both ways there can be a change from true to false; and the truth of our intellect is mutable').
st_cite(mutatur_veritas_propositionis, 'mutatur veritas opinionis, et per consequens veritas propositionis', 'the truth of the opinion changes, and in consequence the truth of the proposition').
