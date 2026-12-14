/*  summa/prima_pars/q006.pl -- I q.6, De bonitate Dei: the arguments of
    the four articles.

    "Deinde quaeritur de bonitate Dei" (prologue).  The good of q.5 is
    applied to God through the first efficient cause of q.2 a.3: the
    agent is appetible because its effects desire its likeness.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum esse bonum conveniat Deo.

conclusio(st(i, 6, 1), prop(a, god, good)).

ratio(st(i, 6, 1), obj(1),
      [ ratio_boni_in_modo - prop(a, good, having_mode_species_order),
        deus_immensus - prop(e, god, having_mode_species_order) ],
      prop(e, god, good)).
ratio(st(i, 6, 1), obj(2),
      [ quod_omnia_appetunt - prop(a, good, desired_by_all),
        non_omnia_cognoscunt - prop(e, god, desired_by_all) ],
      prop(e, god, good)).
ratio(st(i, 6, 1), sed_contra,
      [ threni_3_25 - prop(a, god, good) ],
      prop(a, god, good)).
%   Everything desires its perfection; the perfection of an effect is a
%   likeness of the agent; so the agent is appetible and good.  God is
%   the first effective cause of all.
ratio(st(i, 6, 1), respondeo,
      [ supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause),
        agens_appetibile - prop(a, first_uncaused_cause, appetible),
        ratio_boni_appetibile - prop(a, appetible, good) ],
      prop(a, god, good)).
%   Ad 2: all things, by desiring their own perfections, desire God
%   Himself, as the perfections of all things are likenesses of the
%   divine esse.
ratio(st(i, 6, 1), ad(2),
      [ appetendo_perfectiones - prop(a, god, desired_by_all) ],
      prop(a, god, desired_by_all)).

%   Ad 1: to have mode, species and order belongs to caused good; in God
%   good is as in its cause, which imposes them on others.
solutio(st(i, 6, 1), 1, distinguo(ratio_boni_in_modo, sensus(bonum_causatum), sensus(bonum_ut_in_causa))).
solutio(st(i, 6, 1), 2, nego(non_omnia_cognoscunt)).

st_cite(ratio_boni_in_modo, 'ratio boni consistit in modo, specie et ordine', 'the essence of goodness consists in mode, species and order').
st_cite(deus_immensus, 'Deus immensus est, et ad aliquid non ordinatur', 'God is immense and is not ordered to anything').
st_cite(non_omnia_cognoscunt, 'non omnia cognoscunt Deum; nihil appetitur nisi notum',
        'not all know God; nothing is desired unless known').
st_cite(threni_3_25, 'Thren. III, 25', 'Lam. 3:25').
st_cite(agens_appetibile, 'perfectio effectus est similitudo agentis; unde ipsum agens est appetibile',
        'the perfection of an effect is a likeness of the agent; hence the agent itself is desirable').
st_cite(appetendo_perfectiones, 'omnia, appetendo proprias perfectiones, appetunt ipsum Deum',
        'all things, by desiring their own perfection, desire God Himself').

%   ================================================================
%   a.2  Utrum Deus sit summum bonum.

conclusio(st(i, 6, 2), prop(a, god, highest_good)).

ratio(st(i, 6, 2), obj(1),
      [ summum_addit - prop(a, highest_good, adding_to_good),
        ex_additione_compositum - prop(a, adding_to_good, composite),
        supra(st(i, 3, 7)) - prop(e, god, composite) ],
      prop(e, god, highest_good)).
ratio(st(i, 6, 2), obj(2),
      [ matthaeus_19_17 - prop(e, creature, good),
        summum_comparatione - if(prop(e, creature, good), prop(e, god, highest_good)) ],
      prop(e, god, highest_good)).
ratio(st(i, 6, 2), obj(3),
      [ summum_comparationem - prop(a, highest_good, comparable_with_other_goods),
        non_comparabilia - prop(e, god, comparable_with_other_goods) ],
      prop(e, god, highest_good)).
ratio(st(i, 6, 2), sed_contra,
      [ augustinus_summum_bonum - prop(a, god, highest_good) ],
      prop(a, god, highest_good)).
%   All desired perfections flow from God as from the first cause, not
%   univocal; the likeness of the effect is found more excellently in
%   an equivocal cause; so good is in God in the most excellent way.
ratio(st(i, 6, 2), respondeo,
      [ effluunt - prop(a, god, first_non_univocal_cause_of_all),
        causa_aequivoca - prop(a, first_non_univocal_cause_of_all, having_good_most_excellently),
        propter_hoc_summum - prop(a, having_good_most_excellently, highest_good) ],
      prop(a, god, highest_good)).

%   Ad 1: the highest good adds no absolute thing to good, but a
%   relation only, which is in God in idea.
solutio(st(i, 6, 2), 1, distinguo(ex_additione_compositum, sensus(additio_rei_absolutae), sensus(additio_relationis_tantum))).
%   Ad 2: "none is good but God alone" is said of the good by essence.
solutio(st(i, 6, 2), 2, distinguo(matthaeus_19_17, sensus(bonum_per_essentiam), sensus(bonum_per_participationem))).
%   Ad 3: things in diverse genera are not comparable; God is outside
%   every genus, the principle of every genus, and is compared to the
%   others by excess.
solutio(st(i, 6, 2), 3, distinguo(non_comparabilia, sensus(res_diversorum_generum), sensus(principium_omnium_generum))).

st_cite(summum_addit, 'summum bonum addit aliquid supra bonum', 'the supreme good adds something to good').
st_cite(ex_additione_compositum, 'omne quod se habet ex additione ad aliquid, est compositum',
        'whatever is made up by addition is composite').
st_cite(matthaeus_19_17, 'Matth. XIX, 17: nemo bonus nisi solus Deus', 'Mt. 19:17: none is good but God alone').
st_cite(summum_comparatione, 'summum dicitur in comparatione aliorum', 'supreme is said in comparison with others').
st_cite(summum_comparationem, 'summum comparationem importat', 'supreme implies comparison').
st_cite(non_comparabilia, 'quae non sunt unius generis, non sunt comparabilia; Deus non est in eodem genere cum aliis bonis',
        'things not of one genus are not comparable; God is not in the same genus as other good things').
st_cite(augustinus_summum_bonum, 'Augustinus, I De Trin.: Trinitas divinarum personarum est summum bonum',
        'Augustine, De Trin. i: the Trinity of the divine persons is the supreme good').
st_cite(effluunt, 'omnes perfectiones desideratae effluunt ab eo sicut a prima causa, non univoca',
        'all desired perfections flow from Him as from the first cause, not univocal').
st_cite(causa_aequivoca, 'similitudo effectus in causa aequivoca invenitur excellentius',
        'the likeness of an effect is found in an equivocal cause in a more excellent way').
st_cite(propter_hoc_summum, 'et propter hoc dicitur summum bonum', 'and therefore He is called the supreme good').

%   ================================================================
%   a.3  Utrum esse bonum per essentiam sit proprium Dei.

conclusio(st(i, 6, 3), prop(a, god, good_by_essence)).
conclusio(st(i, 6, 3), prop(e, creature, good_by_essence)).

ratio(st(i, 6, 3), obj(1),
      [ sicut_unum - if(prop(a, being, one_by_essence), prop(a, being, good_by_essence)),
        philosophus_iv_metaph - prop(a, being, one_by_essence),
        subintellecta - prop(a, creature, being) ],
      prop(a, creature, good_by_essence)).
ratio(st(i, 6, 3), obj(2),
      [ esse_eius_bonum - prop(a, being_by_essence, good_by_essence),
        ens_per_essentiam - prop(a, creature, being_by_essence) ],
      prop(a, creature, good_by_essence)).
ratio(st(i, 6, 3), obj(3),
      [ standum_in_primo - prop(a, goodness_of_a_thing, good_by_essence),
        per_suam_bonitatem - if(prop(a, goodness_of_a_thing, good_by_essence),
                                prop(a, creature, good_by_essence)) ],
      prop(a, creature, good_by_essence)).
ratio(st(i, 6, 3), sed_contra,
      [ boethius_per_participationem - prop(a, creature, good_by_participation),
        subintellecta - prop(e, good_by_participation, good_by_essence) ],
      prop(e, creature, good_by_essence)).
%   A thing is good as it is perfect; its threefold perfection (in its
%   esse, in its accidents, in attaining its end) belongs to no created
%   thing by its essence, but to God alone, whose essence is His esse.
ratio(st(i, 6, 3), respondeo,
      [ bonum_secundum_perfectum - prop(a, good_by_essence, having_threefold_perfection_by_essence),
        perfectum_bonum - prop(a, having_threefold_perfection_by_essence, good_by_essence),
        nulli_creato - prop(e, creature, having_threefold_perfection_by_essence),
        soli_deo - prop(a, god, having_threefold_perfection_by_essence) ],
      prop(a, god, good_by_essence)).
%   Ad 1: one imports not perfection but indivision only, which belongs
%   to each thing by its essence.
ratio(st(i, 6, 3), ad(1),
      [ unum_indivisio - prop(a, being, one_by_essence) ],
      prop(a, being, one_by_essence)).
%   Ad 2: the essence of a created thing is not its esse.
ratio(st(i, 6, 3), ad(2),
      [ essentia_non_esse - prop(e, creature, being_by_essence) ],
      prop(e, creature, being_by_essence)).
%   Ad 3: the goodness of a created thing is not its essence but
%   something superadded, called good as being is, because by it
%   something is good.
ratio(st(i, 6, 3), ad(3),
      [ bonitas_superaddita - prop(a, goodness_of_a_thing, superadded_to_essence) ],
      prop(a, goodness_of_a_thing, superadded_to_essence)).

solutio(st(i, 6, 3), 1, nego(sicut_unum)).
solutio(st(i, 6, 3), 2, nego(ens_per_essentiam)).
solutio(st(i, 6, 3), 3, nego(per_suam_bonitatem)).

st_cite(sicut_unum, 'sicut unum convertitur cum ente, ita et bonum', 'as one is convertible with being, so is good').
st_cite(philosophus_iv_metaph, 'Philosophus, IV Metaph.: omne ens est unum per suam essentiam',
        'the Philosopher, Metaph. iv: every being is one by its essence').
st_cite(esse_eius_bonum, 'ipsum esse cuiuslibet rei est eius bonum', 'the being of each thing is its good').
st_cite(ens_per_essentiam, 'quaelibet res est ens per suam essentiam', 'everything is a being by its essence').
st_cite(standum_in_primo, 'aut erit procedere in infinitum, aut venire ad aliquam bonitatem quae non est bona per aliam',
        'either we go on to infinity, or come to some goodness which is not good by any other').
st_cite(per_suam_bonitatem, 'eadem ratione standum est in primo', 'for the same reason we can stop at the first').
st_cite(boethius_per_participationem, 'Boethius, De Hebdom.: alia omnia a Deo sunt bona per participationem',
        'Boethius, De Hebdom.: all things but God are good by participation').
st_cite(bonum_secundum_perfectum, 'unumquodque dicitur bonum, secundum quod est perfectum',
        'everything is called good according to its perfection').
st_cite(perfectum_bonum, 'quod per essentiam perfectum est, per essentiam bonum est',
        'what is perfect by its essence is good by its essence').
st_cite(nulli_creato, 'haec triplex perfectio nulli creato competit secundum suam essentiam',
        'this threefold perfection belongs to no creature by its own essence').
st_cite(soli_deo, 'sed soli Deo, cuius solius essentia est suum esse', 'but to God only, in whom alone essence is existence').
st_cite(unum_indivisio, 'unum non importat rationem perfectionis, sed indivisionis tantum, quae unicuique rei competit secundum suam essentiam',
        'one does not include the idea of perfection, but only of indivision, which belongs to everything according to its own essence').
st_cite(essentia_non_esse, 'essentia rei creatae non est ipsum esse', 'the essence of a created thing is not existence').
st_cite(bonitas_superaddita, 'bonitas rei creatae non est ipsa eius essentia, sed aliquid superadditum',
        'the goodness of a created thing is not its essence, but something superadded').

%   ================================================================
%   a.4  Utrum omnia sint bona bonitate divina.

conclusio(st(i, 6, 4), prop(a, creature, good_by_divine_goodness_as_principle)).
conclusio(st(i, 6, 4), prop(a, creature, formally_good_by_own_goodness)).
conclusio(st(i, 6, 4), prop(e, creature, formally_good_by_divine_goodness)).

ratio(st(i, 6, 4), obj(1),
      [ bonum_omnis_boni - prop(a, creature, formally_good_by_divine_goodness) ],
      prop(a, creature, formally_good_by_divine_goodness)).
ratio(st(i, 6, 4), obj(2),
      [ ordinantur_ad_deum - prop(a, creature, ordered_to_god),
        ratione_bonitatis_divinae - prop(a, ordered_to_god, formally_good_by_divine_goodness) ],
      prop(a, creature, formally_good_by_divine_goodness)).
%   All things are good as they are; they are not beings by the divine
%   esse but by their own; so not good by the divine goodness, but by
%   their own.
ratio(st(i, 6, 4), sed_contra,
      [ bona_inquantum_sunt - if(prop(e, creature, being_by_divine_esse),
                                 prop(e, creature, formally_good_by_divine_goodness)),
        per_esse_proprium - prop(e, creature, being_by_divine_esse) ],
      prop(e, creature, formally_good_by_divine_goodness)).
%   Plato was wrong to posit separate ideas of natural things, but
%   right that the first, good by essence, is that from which all are
%   called good by participation.  Each thing is good by the divine
%   goodness as its first exemplar, effective and final principle; yet
%   it is good formally by a likeness of the divine goodness inhering
%   in it, its own goodness.
ratio(st(i, 6, 4), respondeo,
      [ primum_per_essentiam_bonum - prop(a, creature, good_by_divine_goodness_as_principle),
        similitudo_inhaerens - prop(a, creature, formally_good_by_own_goodness),
        denominans - prop(e, formally_good_by_own_goodness, formally_good_by_divine_goodness) ],
      prop(e, creature, formally_good_by_divine_goodness)).

%   "Et per hoc patet responsio ad obiecta": by the divine goodness as
%   exemplar, effective and final principle, yes; formally, no.
solutio(st(i, 6, 4), 1, distinguo(bonum_omnis_boni, sensus(exemplariter_effective_finaliter), sensus(formaliter))).
solutio(st(i, 6, 4), 2, distinguo(ratione_bonitatis_divinae, sensus(exemplariter_effective_finaliter), sensus(formaliter))).

st_cite(bonum_omnis_boni, 'Augustinus, VII De Trin.: Deus est bonum omnis boni; unumquodque est bonum suo bono',
        'Augustine, De Trin. vii: God is the good of every good; each thing is good by its own good').
st_cite(ordinantur_ad_deum, 'Boethius, De Hebdom.: omnia dicuntur bona inquantum ordinantur ad Deum',
        'Boethius, De Hebdom.: all things are called good as they are ordered to God').
st_cite(ratione_bonitatis_divinae, 'et hoc ratione bonitatis divinae', 'and this by reason of the divine goodness').
st_cite(bona_inquantum_sunt, 'omnia sunt bona inquantum sunt', 'all things are good inasmuch as they are').
st_cite(per_esse_proprium, 'non dicuntur omnia entia per esse divinum, sed per esse proprium',
        'they are not called beings by the divine being, but by their own being').
st_cite(primum_per_essentiam_bonum, 'unumquodque dicitur bonum bonitate divina, sicut primo principio exemplari, effectivo et finali',
        'everything is called good by the divine goodness, as by its first exemplar, effective and final principle').
st_cite(similitudo_inhaerens, 'dicitur bonum similitudine divinae bonitatis sibi inhaerente, quae est formaliter sua bonitas',
        'it is called good by the likeness of the divine goodness belonging to it, which is formally its own goodness').
st_cite(denominans, 'bonitas formaliter sua denominat ipsum', 'its own goodness formally denominates it').
