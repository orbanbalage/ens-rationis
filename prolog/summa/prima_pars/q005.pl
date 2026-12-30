/*  summa/prima_pars/q005.pl -- I q.5, De bono in communi: the
    arguments of the six articles.

    "Deinde quaeritur de bono, et primo de bono in communi; secundo de
    bonitate Dei" (prologue).  The question is about the good as such;
    God enters only in the sed contra of a.3.  Its arguments run on the
    chain of a.1: being is in act, what is in act is perfect, the
    perfect is appetible, the appetible is good.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum bonum differat secundum rem ab ente.

conclusio(st(i, 5, 1), prop(e, good, really_distinct_from_being)).
conclusio(st(i, 5, 1), prop(a, being, good)).

ratio(st(i, 5, 1), obj(1),
      [ boethius_aliud_esse - prop(a, good, really_distinct_from_being) ],
      prop(a, good, really_distinct_from_being)).
ratio(st(i, 5, 1), obj(2),
      [ per_informationem - prop(a, good, informing_being),
        nihil_informatur - prop(a, informing_being, really_distinct_from_being) ],
      prop(a, good, really_distinct_from_being)).
ratio(st(i, 5, 1), obj(3),
      [ bonum_magis_et_minus - prop(a, good, admitting_more_and_less),
        esse_non_suscipit - prop(e, being, admitting_more_and_less) ],
      prop(e, good, being)).
ratio(st(i, 5, 1), sed_contra,
      [ inquantum_sumus - prop(a, being, good) ],
      prop(a, being, good)).
%   The essence of good is that it is appetible; a thing is appetible
%   as it is perfect, perfect as it is in act; esse is the actuality of
%   every thing.  So good and being are the same really, and good adds
%   only the notion of the appetible.
ratio(st(i, 5, 1), respondeo,
      [ esse_actualitas - prop(a, being, in_act),
        perfectum_inquantum_actu - prop(a, in_act, perfect),
        omnia_appetunt_perfectionem - prop(a, perfect, appetible),
        ratio_boni_appetibile - prop(a, appetible, good),
        idem_secundum_rem - if(prop(a, being, good), prop(e, good, really_distinct_from_being)) ],
      prop(e, good, really_distinct_from_being)).

%   Ad 1: being simply and good simply are not said in the same way:
%   by its first, substantial act a thing is a being simply and good
%   relatively; by its last act, good simply and a being relatively.
%   So the premisses grant a difference of notion only.
solutio(st(i, 5, 1), 1, distinguo(boethius_aliud_esse, sensus(secundum_rationem), sensus(secundum_rem))).
solutio(st(i, 5, 1), 2, distinguo(per_informationem, sensus(bonum_simpliciter), sensus(bonum_inquantum_ens))).
solutio(st(i, 5, 1), 3, distinguo(bonum_magis_et_minus, sensus(bonum_simpliciter), sensus(bonum_inquantum_ens))).

st_cite(boethius_aliud_esse, 'Boethius, De Hebdom.: aliud esse quod sunt bona, et aliud esse quod sunt',
        'Boethius, De Hebdom.: it is one thing for things to be good, another for them to be').
st_cite(per_informationem, 'bonum dicitur per informationem entis (Liber de causis)',
        'good is said by the informing of being (De Causis)').
st_cite(nihil_informatur, 'nihil informatur seipso', 'nothing is informed by itself').
st_cite(bonum_magis_et_minus, 'bonum suscipit magis et minus', 'good admits of more and less').
st_cite(esse_non_suscipit, 'esse non suscipit magis et minus', 'being does not admit of more and less').
st_cite(inquantum_sumus, 'Augustinus, De Doctr. Christ.: inquantum sumus, boni sumus',
        'Augustine, De Doctr. Christ.: inasmuch as we exist we are good').
st_cite(esse_actualitas, 'esse est actualitas omnis rei', 'existence is the actuality of every thing').
st_cite(perfectum_inquantum_actu, 'intantum est perfectum unumquodque, inquantum est actu',
        'everything is perfect so far as it is actual').
st_cite(omnia_appetunt_perfectionem, 'omnia appetunt suam perfectionem', 'all desire their own perfection').
st_cite(ratio_boni_appetibile, 'ratio boni in hoc consistit, quod aliquid sit appetibile (I Ethic.)',
        'the essence of goodness consists in this, that it is in some way desirable (Ethic. i)').
st_cite(idem_secundum_rem, 'intantum est aliquid bonum, inquantum est ens',
        'a thing is good so far as it is being').

%   ================================================================
%   a.2  Utrum bonum secundum rationem sit prius quam ens.

conclusio(st(i, 5, 2), prop(a, ratio_entis, prior_in_idea_to_good)).
conclusio(st(i, 5, 2), prop(e, ratio_boni, prior_in_idea_to_being)).

ratio(st(i, 5, 2), obj(1),
      [ dionysius_ordo_nominum - prop(a, ratio_boni, named_before_being),
        ordo_nominum - prop(a, named_before_being, prior_in_idea_to_being) ],
      prop(a, ratio_boni, prior_in_idea_to_being)).
ratio(st(i, 5, 2), obj(2),
      [ ad_plura - prop(a, extending_to_more_than_being, prior_in_idea_to_being),
        existentia_et_non_existentia - prop(a, ratio_boni, extending_to_more_than_being) ],
      prop(a, ratio_boni, prior_in_idea_to_being)).
ratio(st(i, 5, 2), obj(3),
      [ universalius - prop(a, more_universal_than_being, prior_in_idea_to_being),
        non_esse_appetibile - prop(a, ratio_boni, more_universal_than_being) ],
      prop(a, ratio_boni, prior_in_idea_to_being)).
ratio(st(i, 5, 2), obj(4),
      [ universalius - prop(a, more_universal_than_being, prior_in_idea_to_being),
        esse_particulare_appetibile - prop(a, ratio_boni, more_universal_than_being) ],
      prop(a, ratio_boni, prior_in_idea_to_being)).
ratio(st(i, 5, 2), sed_contra,
      [ prima_rerum_creatarum - prop(a, ratio_entis, first_of_created_things),
        subintellecta - prop(a, first_of_created_things, prior_in_idea_to_good) ],
      prop(a, ratio_entis, prior_in_idea_to_good)).
%   What first falls in the conception of the intellect is prior in
%   idea; being is the proper object of the intellect, the first
%   intelligible.
ratio(st(i, 5, 2), respondeo,
      [ primum_intelligibile - prop(a, ratio_entis, first_in_conception),
        prius_cadit - prop(a, first_in_conception, prior_in_idea_to_good),
        subintellecta - if(prop(a, ratio_entis, prior_in_idea_to_good),
                           prop(e, ratio_boni, prior_in_idea_to_being)) ],
      prop(a, ratio_entis, prior_in_idea_to_good)).
%   Ad 4: life and knowledge are desired as they are in act; in all
%   things some esse is desired, and nothing is appetible but being.
ratio(st(i, 5, 2), ad(4),
      [ nihil_appetibile_nisi_ens - prop(e, ratio_boni, more_universal_than_being) ],
      prop(e, ratio_boni, more_universal_than_being)).

%   Ad 1: Dionysius orders the divine names by the relation of cause;
%   good, as end, is first in causing.
solutio(st(i, 5, 2), 1, distinguo(ordo_nominum, sensus(in_ordine_causandi), sensus(in_ordine_rationis))).
%   Ad 2: good extends to the non-existent by causality, not by
%   predication: to what is in potency, not in act.
solutio(st(i, 5, 2), 2, distinguo(existentia_et_non_existentia, sensus(secundum_causalitatem), sensus(secundum_praedicationem))).
%   Ad 3: not to be is desirable per accidens only, as the removal of
%   an evil; per se only esse is desirable.
solutio(st(i, 5, 2), 3, distinguo(non_esse_appetibile, sensus(per_accidens), sensus(per_se))).
solutio(st(i, 5, 2), 4, nego(esse_particulare_appetibile)).

st_cite(dionysius_ordo_nominum, 'Dionysius, Div. Nom. III, prius ponit bonum quam ens',
        'Dionysius, Div. Nom. iii, places good before being').
st_cite(ordo_nominum, 'ordo nominum est secundum ordinem rerum significatarum',
        'the order of names follows the order of the things signified').
st_cite(ad_plura, 'illud est prius secundum rationem, quod ad plura se extendit',
        'what extends to more things is prior in idea').
st_cite(existentia_et_non_existentia, 'Dionysius, Div. Nom. V: bonum se extendit ad existentia et non existentia',
        'Dionysius, Div. Nom. v: goodness extends to things existing and non-existing').
st_cite(universalius, 'quod est universalius, est prius secundum rationem', 'what is more universal is prior in idea').
st_cite(non_esse_appetibile, 'quibusdam appetibile est ipsum non esse (Matth. XXVI, 24)',
        'to some, not to be is desirable (Mt. 26:24)').
st_cite(esse_particulare_appetibile, 'non solum esse est appetibile, sed et vita et sapientia',
        'not only existence is desirable, but life, knowledge and the like').
st_cite(prima_rerum_creatarum, 'Liber de causis: prima rerum creatarum est esse',
        'De Causis: the first of created things is being').
st_cite(primum_intelligibile, 'primo in conceptione intellectus cadit ens', 'the first thing conceived by the intellect is being').
st_cite(prius_cadit, 'illud est prius secundum rationem, quod prius cadit in conceptione intellectus',
        'what first falls under the conception of the intellect is prior in idea').
st_cite(nihil_appetibile_nisi_ens, 'in omnibus appetitur quoddam esse; nihil est appetibile nisi ens',
        'in all things some kind of being is desired; nothing is desirable except being').

%   ================================================================
%   a.3  Utrum omne ens sit bonum.

conclusio(st(i, 5, 3), prop(a, being, good)).

ratio(st(i, 5, 3), obj(1),
      [ ex(st(i, 5, 1)) - prop(a, good, adding_to_being),
        addentia_contrahunt - prop(a, adding_to_being, contracting_being),
        subintellecta - if(prop(a, good, contracting_being), prop(o, being, good)) ],
      prop(o, being, good)).
ratio(st(i, 5, 3), obj(2),
      [ isaias_5_20 - prop(e, evil, good),
        aliquod_ens_malum - prop(i, being, evil) ],
      prop(o, being, good)).
ratio(st(i, 5, 3), obj(3),
      [ bonum_appetibile - prop(a, good, appetible),
        materia_appetens - prop(e, prime_matter, appetible),
        materia_ens - prop(a, prime_matter, being) ],
      prop(o, being, good)).
ratio(st(i, 5, 3), obj(4),
      [ in_mathematicis - prop(e, mathematical_thing, good),
        mathematica_entia - prop(a, mathematical_thing, being) ],
      prop(o, being, good)).
%   Every being that is not God is God's creature; every creature of
%   God is good (1 Tim. 4:4); God is the greatest good.
ratio(st(i, 5, 3), sed_contra,
      [ i_tim_4_4 - prop(a, creature, good),
        deus_maxime_bonus - prop(a, god, good),
        omne_ens_creatura - if(and([prop(a, creature, good), prop(a, god, good)]), prop(a, being, good)) ],
      prop(a, being, good)).
%   Every being as being is in act and in some way perfect; the perfect
%   has the notion of the appetible and good.
ratio(st(i, 5, 3), respondeo,
      [ esse_actualitas - prop(a, being, in_act),
        omnis_actus_perfectio - prop(a, in_act, perfect),
        ex(st(i, 5, 1)) - prop(a, perfect, good) ],
      prop(a, being, good)).

%   Ad 1: substance, quantity and the rest contract being by applying it
%   to a quiddity; good adds no such thing, only the notion of the
%   appetible and of perfection.
solutio(st(i, 5, 3), 1, distinguo(addentia_contrahunt, sensus(addens_naturam), sensus(addens_rationem_tantum))).
%   Ad 2: no being is called evil as being, but as lacking some esse.
solutio(st(i, 5, 3), 2, distinguo(aliquod_ens_malum, sensus(inquantum_caret_esse), sensus(inquantum_ens))).
%   Ad 3: prime matter, as it is not being except in potency, so it is
%   not good except in potency.
solutio(st(i, 5, 3), 3, distinguo(materia_ens, sensus(in_potentia), sensus(in_actu))).
%   Ad 4: mathematical things do not subsist separately in esse; they
%   are separated in reason only, and so abstracted from the notion of
%   end.
solutio(st(i, 5, 3), 4, distinguo(mathematica_entia, sensus(ens_rationis), sensus(ens_reale))).

st_cite(addentia_contrahunt, 'ea quae addunt aliquid supra ens, contrahunt ipsum',
        'things that add something to being contract it').
st_cite(isaias_5_20, 'Isai. V, 20: nullum malum est bonum', 'Is. 5:20: no evil is good').
st_cite(aliquod_ens_malum, 'aliquod ens dicitur malum', 'some being is called evil').
st_cite(bonum_appetibile, 'bonum habet rationem appetibilis', 'goodness has the aspect of desirability').
st_cite(materia_appetens, 'materia prima non habet rationem appetibilis, sed appetentis tantum',
        'primary matter has not the aspect of desirability, but rather that of desire').
st_cite(materia_ens, 'materia prima est ens', 'primary matter is a being').
st_cite(in_mathematicis, 'Philosophus, III Metaph.: in mathematicis non est bonum',
        'the Philosopher, Metaph. iii: in mathematics goodness does not exist').
st_cite(mathematica_entia, 'mathematica sunt quaedam entia', 'mathematics are entities').
st_cite(i_tim_4_4, 'I Tim. IV, 4', '1 Tim. 4:4').
st_cite(deus_maxime_bonus, 'Deus est maxime bonus', 'God is the greatest good').
st_cite(omne_ens_creatura, 'omne ens quod non est Deus, est Dei creatura', 'every being that is not God is God\'s creature').
st_cite(omnis_actus_perfectio, 'omnis actus perfectio quaedam est', 'all actuality implies some sort of perfection').

%   ================================================================
%   a.4  Utrum bonum habeat rationem causae finalis.

conclusio(st(i, 5, 4), prop(a, good, having_ratio_of_final_cause)).

ratio(st(i, 5, 4), obj(1),
      [ laudatur_ut_pulchrum - prop(a, good, beautiful),
        pulchrum_forma - prop(a, beautiful, having_ratio_of_formal_cause),
        magis_aliarum - prop(e, having_ratio_of_formal_cause, having_ratio_of_final_cause) ],
      prop(e, good, having_ratio_of_final_cause)).
ratio(st(i, 5, 4), obj(2),
      [ diffusivum_sui - prop(a, good, diffusive_of_itself),
        diffusivum_efficiens - prop(a, diffusive_of_itself, having_ratio_of_efficient_cause),
        magis_aliarum - prop(e, having_ratio_of_efficient_cause, having_ratio_of_final_cause) ],
      prop(e, good, having_ratio_of_final_cause)).
ratio(st(i, 5, 4), obj(3),
      [ quia_deus_bonus - prop(a, good, cause_of_our_being),
        ex_deo_sumus - prop(a, cause_of_our_being, having_ratio_of_efficient_cause),
        magis_aliarum - prop(e, having_ratio_of_efficient_cause, having_ratio_of_final_cause) ],
      prop(e, good, having_ratio_of_final_cause)).
ratio(st(i, 5, 4), sed_contra,
      [ cuius_causa - prop(a, good, having_ratio_of_final_cause) ],
      prop(a, good, having_ratio_of_final_cause)).
%   Good is what all desire, and this has the notion of an end.
ratio(st(i, 5, 4), respondeo,
      [ quod_omnia_appetunt - prop(a, good, appetible),
        appetibile_finis - prop(a, appetible, having_ratio_of_final_cause) ],
      prop(a, good, having_ratio_of_final_cause)).

%   Ad 1: beauty and goodness are the same in subject, founded on the
%   form, but differ in notion: good regards the appetite, beauty the
%   knowing power.
solutio(st(i, 5, 4), 1, distinguo(laudatur_ut_pulchrum, sensus(in_subiecto), sensus(ratione))).
%   Ad 2: good is called diffusive of itself in the way an end is said
%   to move.
solutio(st(i, 5, 4), 2, distinguo(diffusivum_sui, sensus(sicut_finis_movet), sensus(sicut_agens))).
%   Ad 3: "because God is good, we are" refers to the final cause.
solutio(st(i, 5, 4), 3, distinguo(ex_deo_sumus, sensus(deus_ut_agens), sensus(bonitas_ut_finis))).

st_cite(laudatur_ut_pulchrum, 'Dionysius, Div. Nom. IV: bonum laudatur ut pulchrum',
        'Dionysius, Div. Nom. iv: goodness is praised as beauty').
st_cite(pulchrum_forma, 'pulchrum importat rationem causae formalis', 'beauty has the aspect of a formal cause').
st_cite(magis_aliarum, 'bonum non habet rationem causae finalis, sed magis aliarum',
        'goodness has not the aspect of a final cause, but rather of the others').
st_cite(diffusivum_sui, 'bonum est diffusivum sui esse (Dionysius)', 'goodness is self-diffusive (Dionysius)').
st_cite(diffusivum_efficiens, 'esse diffusivum importat rationem causae efficientis',
        'to be self-diffusive implies the aspect of an efficient cause').
st_cite(quia_deus_bonus, 'Augustinus, De Doctr. Christ. I: quia Deus bonus est, nos sumus',
        'Augustine, De Doctr. Christ. i: we exist because God is good').
st_cite(ex_deo_sumus, 'ex Deo sumus sicut ex causa efficiente', 'we owe our existence to God as the efficient cause').
st_cite(cuius_causa, 'Philosophus, II Physic.: illud cuius causa est, est sicut finis et bonum aliorum',
        'the Philosopher, Phys. ii: that for the sake of which something is, is its end and its good').
st_cite(quod_omnia_appetunt, 'bonum est quod omnia appetunt', 'goodness is that which all things desire').
st_cite(appetibile_finis, 'quod omnia appetunt, habet rationem finis', 'what all things desire has the aspect of an end').

%   ================================================================
%   a.5  Utrum ratio boni consistat in modo, specie et ordine.

conclusio(st(i, 5, 5), prop(a, ratio_boni, consisting_in_mode_species_order)).

ratio(st(i, 5, 5), obj(1),
      [ ex(st(i, 5, 1)) - if(prop(a, ratio_entis, consisting_in_mode_species_order),
                             prop(e, ratio_boni, consisting_in_mode_species_order)),
        sapientia_11_21 - prop(a, ratio_entis, consisting_in_mode_species_order) ],
      prop(e, ratio_boni, consisting_in_mode_species_order)).
ratio(st(i, 5, 5), obj(2),
      [ modus_habeat_modum - if(prop(a, ratio_boni, consisting_in_mode_species_order),
                                prop(a, mode_species_order, having_mode_species_order)),
        in_infinitum - prop(e, mode_species_order, having_mode_species_order) ],
      prop(e, ratio_boni, consisting_in_mode_species_order)).
ratio(st(i, 5, 5), obj(3),
      [ malum_privatio - if(prop(a, ratio_boni, consisting_in_mode_species_order),
                            prop(a, evil, taking_away_good_totally)),
        non_tollit_totaliter - prop(e, evil, taking_away_good_totally) ],
      prop(e, ratio_boni, consisting_in_mode_species_order)).
ratio(st(i, 5, 5), obj(4),
      [ non_potest_dici_malum - if(prop(a, ratio_boni, consisting_in_mode_species_order),
                                   prop(e, mode_species_order, evil)),
        malus_modus - prop(a, mode_species_order, evil) ],
      prop(e, ratio_boni, consisting_in_mode_species_order)).
ratio(st(i, 5, 5), obj(5),
      [ ex_pondere - if(prop(a, ratio_boni, consisting_in_mode_species_order),
                        prop(a, good, having_number_weight_measure)),
        natura_lucis - prop(o, good, having_number_weight_measure) ],
      prop(e, ratio_boni, consisting_in_mode_species_order)).
ratio(st(i, 5, 5), sed_contra,
      [ de_natura_boni - prop(a, ratio_boni, consisting_in_mode_species_order) ],
      prop(a, ratio_boni, consisting_in_mode_species_order)).
%   A thing is good as it is perfect; to be perfect it must have its
%   form, what the form presupposes (mode), the form (species), and
%   what follows on the form (order).
ratio(st(i, 5, 5), respondeo,
      [ bonum_inquantum_perfectum - prop(a, ratio_boni, consisting_in_perfection),
        forma_praeexigit - prop(a, consisting_in_perfection, consisting_in_mode_species_order) ],
      prop(a, ratio_boni, consisting_in_mode_species_order)).
%   Ad 2: mode, species and order are called good as beings are, not as
%   subsisting, but because by them other things are good.
ratio(st(i, 5, 5), ad(2),
      [ non_quasi_subsistentia - prop(e, mode_species_order, having_mode_species_order) ],
      prop(e, mode_species_order, having_mode_species_order)).
%   Ad 3: every esse is by some form, and to each esse of a thing its
%   own mode, species and order follow; evil takes away one of them.
ratio(st(i, 5, 5), ad(3),
      [ privat_aliquod_esse - prop(a, evil, privation_of_some_esse),
        secundum_quodlibet_esse - prop(a, privation_of_some_esse, privation_of_some_mode_species_order) ],
      prop(a, evil, privation_of_some_mode_species_order)).

%   Ad 1: these three follow on being only as it is perfect, and so it
%   is good.
solutio(st(i, 5, 5), 1, distinguo(sapientia_11_21, sensus(ens_inquantum_perfectum), sensus(ens_inquantum_ens))).
solutio(st(i, 5, 5), 2, nego(modus_habeat_modum)).
solutio(st(i, 5, 5), 3, nego(malum_privatio)).
%   Ad 4: an evil mode is so called because it is less than it should
%   be, or not fitted to its thing; every mode as mode is good.
solutio(st(i, 5, 5), 4, distinguo(malus_modus, sensus(minor_quam_debuit), sensus(inquantum_modus))).
%   Ad 5: light is without number, weight and measure not absolutely,
%   but in comparison with bodily things.
solutio(st(i, 5, 5), 5, distinguo(natura_lucis, sensus(per_comparationem_ad_corporalia), sensus(simpliciter))).

st_cite(sapientia_11_21, 'Sap. XI, 21: omnia in numero, pondere et mensura disposuisti',
        'Wis. 11:21: Thou hast ordered all things in measure, and number, and weight').
st_cite(modus_habeat_modum, 'oportet quod modus habeat modum, speciem et ordinem',
        'mode would need to have mode, species and order').
st_cite(in_infinitum, 'procederetur in infinitum', 'this would go on to infinity').
st_cite(malum_privatio, 'malum est privatio modi et speciei et ordinis', 'evil is the privation of mode, species and order').
st_cite(non_tollit_totaliter, 'malum non tollit totaliter bonum', 'evil is not altogether without good').
st_cite(non_potest_dici_malum, 'illud in quo consistit ratio boni, non potest dici malum',
        'that wherein consists the essence of goodness cannot be spoken of as evil').
st_cite(malus_modus, 'dicitur malus modus, mala species, malus ordo', 'we can speak of an evil mode, species and order').
st_cite(ex_pondere, 'modus, species et ordo ex pondere, numero et mensura causantur',
        'mode, species and order are caused by weight, number and measure').
st_cite(natura_lucis, 'Ambrosius, Hexaem.: lucis natura non in numero, pondere, mensura creata est',
        'Ambrose, Hexaem.: the nature of light was not created in number, weight and measure').
st_cite(de_natura_boni, 'Augustinus, De natura boni: haec tria tanquam generalia bona sunt in rebus a Deo factis',
        'Augustine, De Nat. Boni: these three are as it were generic goods in all things made by God').
st_cite(bonum_inquantum_perfectum, 'unumquodque dicitur bonum, inquantum est perfectum',
        'everything is perfect so far as it is good').
st_cite(forma_praeexigit, 'ad hoc quod aliquid sit perfectum, necesse est quod formam habeat, et ea quae praeexiguntur et consequuntur ad ipsam',
        'for a thing to be perfect it must have a form, and what precedes and follows upon it').
st_cite(non_quasi_subsistentia, 'modus, species et ordo dicuntur bona non quasi subsistentia, sed quia eis alia sunt bona',
        'mode, species and order are called good not as subsisting, but because by them other things are good').
st_cite(privat_aliquod_esse, 'malum privat aliquod esse', 'evil deprives a thing of some being').
st_cite(secundum_quodlibet_esse, 'secundum quodlibet esse rei consequuntur ipsam modus, species et ordo',
        'mode, species and order follow upon every being of a thing').

%   ================================================================
%   a.6  Utrum convenienter dividatur bonum in honestum, utile et
%        delectabile.

conclusio(st(i, 5, 6), prop(a, divisio_boni, fitting)).

ratio(st(i, 5, 6), obj(1),
      [ decem_praedicamenta - prop(e, division_within_one_predicament, fitting),
        in_uno_praedicamento - prop(a, divisio_boni, division_within_one_predicament) ],
      prop(e, divisio_boni, fitting)).
ratio(st(i, 5, 6), obj(2),
      [ omnis_divisio - if(prop(e, divisio_boni, division_by_opposites), prop(e, divisio_boni, fitting)),
        honesta_delectabilia - prop(e, divisio_boni, division_by_opposites) ],
      prop(e, divisio_boni, fitting)).
ratio(st(i, 5, 6), obj(3),
      [ unum_propter_alterum - if(prop(a, utile, good_only_for_the_sake_of_another), prop(e, divisio_boni, fitting)),
        utile_propter - prop(a, utile, good_only_for_the_sake_of_another) ],
      prop(e, divisio_boni, fitting)).
ratio(st(i, 5, 6), sed_contra,
      [ ambrosius_de_officiis - prop(a, divisio_boni, fitting) ],
      prop(a, divisio_boni, fitting)).
%   Good is the term of the movement of the appetite: as means (useful),
%   as last thing sought for itself (befitting), as rest in it
%   (pleasant).
ratio(st(i, 5, 6), respondeo,
      [ terminus_motus_appetitus - prop(a, divisio_boni, division_by_the_terms_of_appetite),
        subintellecta - prop(a, division_by_the_terms_of_appetite, fitting) ],
      prop(a, divisio_boni, fitting)).
%   Ad 3: good is divided not as a univocal term but as an analogous
%   one, said first of the befitting, then of the pleasant, then of the
%   useful.
ratio(st(i, 5, 6), ad(3),
      [ analogum - prop(a, divisio_boni, division_of_an_analogue) ],
      prop(a, divisio_boni, division_of_an_analogue)).

%   Ad 1: good as the same in subject with being is divided by the ten
%   predicaments; this division belongs to it by its proper notion.
solutio(st(i, 5, 6), 1, distinguo(decem_praedicamenta, sensus(bonum_ut_idem_subiecto_cum_ente), sensus(bonum_secundum_propriam_rationem))).
%   Ad 2: the division is not by opposed things but by opposed notions.
solutio(st(i, 5, 6), 2, distinguo(honesta_delectabilia, sensus(per_oppositas_res), sensus(per_oppositas_rationes))).
solutio(st(i, 5, 6), 3, nego(unum_propter_alterum)).

st_cite(decem_praedicamenta, 'Philosophus, I Ethic.: bonum dividitur per decem praedicamenta',
        'the Philosopher, Ethic. i: goodness is divided by the ten predicaments').
st_cite(in_uno_praedicamento, 'honestum, utile et delectabile inveniri possunt in uno praedicamento',
        'the befitting, the useful and the pleasant can be found in one predicament').
st_cite(omnis_divisio, 'omnis divisio fit per opposita', 'every division is made by opposites').
st_cite(honesta_delectabilia, 'honesta sunt delectabilia, nullumque inhonestum est utile (Tullius)',
        'befitting things are pleasant, and nothing unbecoming is useful (Tully)').
st_cite(unum_propter_alterum, 'ubi unum propter alterum, ibi unum tantum est',
        'where one thing is for the sake of another, there is only one').
st_cite(utile_propter, 'utile non est bonum nisi propter delectabile vel honestum',
        'the useful is not good except for the sake of the pleasant or the befitting').
st_cite(ambrosius_de_officiis, 'Ambrosius, De officiis, utitur ista divisione boni',
        'Ambrose, De Offic., makes use of this division of goodness').
st_cite(terminus_motus_appetitus, 'bonum est appetibile, et terminus motus appetitus',
        'goodness is desirable, and the term of the movement of the appetite').
st_cite(analogum, 'bonum dividitur sicut analogum, quod praedicatur secundum prius et posterius',
        'goodness is divided as something analogical, predicated according to priority and posteriority').
