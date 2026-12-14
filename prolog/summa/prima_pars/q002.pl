/*  summa/prima_pars/q002.pl -- I q.2, De Deo, an Deus sit: the
    arguments of the three articles.

    The texts are in summa/data/prima_pars/q002.pl.  Here each piece of
    each article is stated as an argument over neutral IDs: its
    premisses, named after the authority or the step St Thomas gives
    (Damascene, Ps. 52, "sensu constat"), and its conclusion.  The
    checks in summa/disputatio.pl prove every argument, and test that
    each objection concludes against St Thomas's answer and that each
    reply strikes one of its premisses.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum Deum esse sit per se notum.
%
%   The answer is a distinction: self-evident in itself, since the
%   predicate is the same as the subject (God is His own existence,
%   q.3 a.4), but not to us, since we do not know of God what He is.

conclusio(st(i, 2, 1), prop(a, deum_esse, per_se_notum_secundum_se)).
conclusio(st(i, 2, 1), prop(e, deum_esse, per_se_notum_quoad_nos)).

ratio(st(i, 2, 1), obj(1),
      [ per_se_nota - prop(a, naturally_known, per_se_notum_quoad_nos),
        damascenus - prop(a, deum_esse, naturally_known) ],
      prop(a, deum_esse, per_se_notum_quoad_nos)).
ratio(st(i, 2, 1), obj(2),
      [ philosophus - prop(a, known_once_terms_known, per_se_notum_quoad_nos),
        nomen_dei - prop(a, deum_esse, known_once_terms_known) ],
      prop(a, deum_esse, per_se_notum_quoad_nos)).
ratio(st(i, 2, 1), obj(3),
      [ veritas - prop(a, veritatem_esse, per_se_notum_quoad_nos),
        ioannes_14_6 - prop(a, deum_esse, veritatem_esse) ],
      prop(a, deum_esse, per_se_notum_quoad_nos)).
ratio(st(i, 2, 1), sed_contra,
      [ philosophus - prop(e, per_se_notum_quoad_nos, having_thinkable_opposite),
        psalmus_52_1 - prop(a, deum_esse, having_thinkable_opposite) ],
      prop(e, deum_esse, per_se_notum_quoad_nos)).
ratio(st(i, 2, 1), respondeo(1),
      [ ratio_per_se_noti - prop(a, proposition_with_predicate_in_subject, per_se_notum_secundum_se),
        infra(st(i, 3, 4)) - prop(a, deum_esse, proposition_with_predicate_in_subject) ],
      prop(a, deum_esse, per_se_notum_secundum_se)).
ratio(st(i, 2, 1), respondeo(2),
      [ ratio_per_se_noti - prop(a, per_se_notum_quoad_nos, proposition_whose_terms_we_know),
        quid_est - prop(e, deum_esse, proposition_whose_terms_we_know) ],
      prop(e, deum_esse, per_se_notum_quoad_nos)).

%   Ad 1: known by nature "in aliquo communi, sub quadam confusione",
%   as man's beatitude; not "simpliciter".
solutio(st(i, 2, 1), 1, distinguo(damascenus, sensus(in_communi_confuse), sensus(simpliciter))).
%   Ad 2: granting the meaning of the name, it follows that God is in
%   the intellect, not that He is in the nature of things.
solutio(st(i, 2, 1), 2, distinguo(nomen_dei, sensus(in_apprehensione), sensus(in_rerum_natura))).
%   Ad 3: "veritatem esse in communi est per se notum, sed primam
%   veritatem esse, hoc non est per se notum quoad nos".  The major is
%   granted of truth in general; the minor holds only of the Primal
%   Truth, so the middle term is not one.
solutio(st(i, 2, 1), 3, distinguo(ioannes_14_6, sensus(prima_veritas), sensus(veritas_in_communi))).

st_cite(per_se_nota, 'per se nota', 'self-evident').
st_cite(damascenus, 'Damascenus, De fide orth. I, 1', 'Damascene, De Fide Orth. i, 1').
st_cite(philosophus, 'Philosophus', 'the Philosopher').
st_cite(nomen_dei, 'significatio nominis Deus', 'the signification of the word "God"').
st_cite(veritas, 'veritatem esse', 'the existence of truth').
st_cite(ioannes_14_6, 'Ioann. XIV, 6', 'Jn. 14:6').
st_cite(psalmus_52_1, 'Psalm. LII, 1', 'Ps. 52:1').
st_cite(ratio_per_se_noti, 'ratio per se noti', 'what makes a proposition self-evident').
st_cite(quid_est, 'non scimus de Deo quid est', 'we do not know the essence of God').

%   ================================================================
%   a.2  Utrum sit demonstrabile.

conclusio(st(i, 2, 2), prop(a, deum_esse, demonstrable)).

ratio(st(i, 2, 2), obj(1),
      [ articulus - prop(a, deum_esse, article_of_faith),
        hebr_11_1 - prop(e, article_of_faith, demonstrable) ],
      prop(e, deum_esse, demonstrable)).
ratio(st(i, 2, 2), obj(2),
      [ medium - prop(a, demonstrable, demonstrable_through_quiddity),
        damascenus - prop(e, deum_esse, demonstrable_through_quiddity) ],
      prop(e, deum_esse, demonstrable)).
ratio(st(i, 2, 2), obj(3),
      [ proportio - prop(e, provable_only_by_unproportioned_effects, demonstrable),
        effectus_finiti - prop(a, deum_esse, provable_only_by_unproportioned_effects) ],
      prop(e, deum_esse, demonstrable)).
ratio(st(i, 2, 2), sed_contra,
      [ rom_1_20 - prop(a, deum_esse, understood_through_things_made),
        an_sit - prop(a, understood_through_things_made, demonstrable) ],
      prop(a, deum_esse, demonstrable)).
ratio(st(i, 2, 2), respondeo,
      [ demonstratio_quia - prop(a, existence_of_cause_with_known_effects, demonstrable),
        effectus_noti - prop(a, deum_esse, existence_of_cause_with_known_effects) ],
      prop(a, deum_esse, demonstrable)).
%   Ad 1: "Deum esse ... non sunt articuli fidei, sed praeambula ad
%   articulos".
ratio(st(i, 2, 2), ad(1),
      [ rom_1_19 - prop(a, deum_esse, preamble_to_the_articles),
        praeambula - prop(e, preamble_to_the_articles, article_of_faith) ],
      prop(e, deum_esse, article_of_faith)).

solutio(st(i, 2, 2), 1, nego(articulus)).
%   Ad 2: in a demonstration through the effect the middle is "quid
%   significet nomen", not "quod quid est".
solutio(st(i, 2, 2), 2, distinguo(medium, sensus(demonstratio_propter_quid), sensus(demonstratio_quia))).
%   Ad 3: from unproportioned effects no perfect knowledge of the cause,
%   but "ex quocumque effectu potest manifeste nobis demonstrari causam
%   esse".
solutio(st(i, 2, 2), 3, distinguo(proportio, sensus(perfecta_cognitio_causae), sensus(causam_esse))).

st_cite(articulus, 'Deum esse est articulus fidei', 'the existence of God is an article of faith').
st_cite(hebr_11_1, 'Hebr. XI, 1', 'Heb. 11:1').
st_cite(medium, 'medium demonstrationis', 'the middle term of demonstration').
st_cite(proportio, 'finiti ad infinitum non est proportio', 'no proportion between finite and infinite').
st_cite(effectus_finiti, 'effectus finiti', 'His effects are finite').
st_cite(rom_1_20, 'Rom. I, 20', 'Rom. 1:20').
st_cite(rom_1_19, 'Rom. I, 19', 'Rom. 1:19').
st_cite(an_sit, 'primum quod oportet intelligi de aliquo, est an sit',
        'the first thing to be understood of anything is whether it exists').
st_cite(demonstratio_quia, 'demonstratio quia', 'demonstration "a posteriori"').
st_cite(effectus_noti, 'per effectus nobis notos', 'by effects known to us').
st_cite(praeambula, 'fides praesupponit cognitionem naturalem', 'faith presupposes natural knowledge').

%   ================================================================
%   a.3  An Deus sit.
%
%   The five ways.  Each starts from what the senses show, reaches by
%   the categorical premisses a proposition about "some being", and
%   then by the step against an infinite regress, a hypothetical in
%   modus tollens, concludes that there is a first: "ergo necesse est
%   devenire ad aliquod primum movens, quod a nullo movetur, et hoc
%   omnes intelligunt Deum."  The last premiss of each way is that
%   naming: if there is such a first, God is it and God exists.

conclusio(st(i, 2, 3), prop(a, god, existent)).
conclusio(st(i, 2, 3), prop(a, god, first_unmoved_mover)).
conclusio(st(i, 2, 3), prop(a, god, first_uncaused_cause)).
conclusio(st(i, 2, 3), prop(a, god, absolutely_necessary_being)).
conclusio(st(i, 2, 3), prop(a, god, cause_of_being_in_all)).
conclusio(st(i, 2, 3), prop(a, god, governing_intellect)).

ratio(st(i, 2, 3), obj(1),
      [ contraria - if(prop(a, god, existent), prop(e, being, evil)),
        malum_invenitur - prop(i, being, evil) ],
      prop(e, god, existent)).
ratio(st(i, 2, 3), obj(2),
      [ pauciora_principia - prop(e, effect_of_nature_or_human_will, reducible_to_god),
        natura_et_voluntas - prop(a, thing_in_the_world, effect_of_nature_or_human_will) ],
      prop(e, thing_in_the_world, reducible_to_god)).
ratio(st(i, 2, 3), sed_contra,
      [ exodus_3_14 - prop(a, god, existent) ],
      prop(a, god, existent)).

%   The first way, from motion.
ratio(st(i, 2, 3), respondeo(1),
      [ sensu_constat - prop(i, being, moved),
        in_potentia - prop(a, moved, reduced_from_potency_to_act),
        per_ens_actu - prop(a, reduced_from_potency_to_act, moved_by_another),
        non_in_infinitum - if(prop(e, being, first_unmoved_mover), prop(e, being, moved_by_another)),
        hoc_dicimus_deum - if(prop(i, being, first_unmoved_mover), prop(a, god, first_unmoved_mover)),
        deus_est - if(prop(i, being, first_unmoved_mover), prop(a, god, existent)) ],
      prop(a, god, existent)).
%   The second way, from the nature of the efficient cause.
ratio(st(i, 2, 3), respondeo(2),
      [ ordo_causarum - prop(i, being, caused_by_another),
        non_in_infinitum - if(prop(e, being, first_uncaused_cause), prop(e, being, caused_by_another)),
        hoc_dicimus_deum - if(prop(i, being, first_uncaused_cause), prop(a, god, first_uncaused_cause)),
        deus_est - if(prop(i, being, first_uncaused_cause), prop(a, god, existent)) ],
      prop(a, god, existent)).
%   The third way, from possibility and necessity.
ratio(st(i, 2, 3), respondeo(3),
      [ aliquid_est - prop(i, being, existent),
        si_omnia_possibilia - if(prop(e, being, necessary), prop(e, being, existent)),
        non_in_infinitum - if(prop(e, being, absolutely_necessary_being), prop(e, being, necessary)),
        hoc_dicimus_deum - if(prop(i, being, absolutely_necessary_being), prop(a, god, absolutely_necessary_being)),
        deus_est - if(prop(i, being, absolutely_necessary_being), prop(a, god, existent)) ],
      prop(a, god, existent)).
%   The fourth way, from the gradation found in things.
ratio(st(i, 2, 3), respondeo(4),
      [ gradus - prop(i, being, more_or_less_perfect),
        magis_et_minus - prop(a, more_or_less_perfect, approaching_the_maximum),
        maxime_ens - if(prop(i, being, approaching_the_maximum), prop(i, being, maximally_being)),
        maximum_causa - if(prop(i, being, maximally_being), prop(i, being, cause_of_being_in_all)),
        hoc_dicimus_deum - if(prop(i, being, cause_of_being_in_all), prop(a, god, cause_of_being_in_all)),
        deus_est - if(prop(i, being, cause_of_being_in_all), prop(a, god, existent)) ],
      prop(a, god, existent)).
%   The fifth way, from the governance of the world.
ratio(st(i, 2, 3), respondeo(5),
      [ corpora_naturalia - prop(i, being, acting_for_an_end_without_knowledge),
        sicut_sagitta - prop(a, acting_for_an_end_without_knowledge, directed_by_a_knower),
        ergo_intelligens - if(prop(i, being, directed_by_a_knower), prop(i, being, governing_intellect)),
        hoc_dicimus_deum - if(prop(i, being, governing_intellect), prop(a, god, governing_intellect)),
        deus_est - if(prop(i, being, governing_intellect), prop(a, god, existent)) ],
      prop(a, god, existent)).

%   Ad 1 (Augustine, Enchiridion 11): God would not allow evil "nisi
%   esset adeo omnipotens et bonus, ut bene faceret etiam de malo".
ratio(st(i, 2, 3), ad(1),
      [ augustinus - prop(a, god, permitting_evil_to_bring_good) ],
      prop(a, god, permitting_evil_to_bring_good)).
%   Ad 2: nature works for an end under the direction of a higher
%   agent, and what is done by design comes from reason and will,
%   which are changeable and defectible; all such things go back to a
%   first principle, immovable and necessary of itself.
ratio(st(i, 2, 3), ad(2),
      [ mobilia - prop(a, effect_of_mutable_and_defectible_cause, reducible_to_god),
        natura_et_voluntas_mobiles - prop(a, effect_of_nature_or_human_will, effect_of_mutable_and_defectible_cause) ],
      prop(a, effect_of_nature_or_human_will, reducible_to_god)).

solutio(st(i, 2, 3), 1, nego(contraria)).
solutio(st(i, 2, 3), 2, nego(pauciora_principia)).

st_cite(contraria, 'si unum contrariorum fuerit infinitum, totaliter destruetur aliud',
        'if one of two contraries be infinite, the other would be altogether destroyed').
st_cite(malum_invenitur, 'invenitur malum in mundo', 'there is evil in the world').
st_cite(pauciora_principia, 'quod potest compleri per pauciora principia, non fit per plura',
        'what can be accounted for by a few principles has not been produced by many').
st_cite(natura_et_voluntas, 'natura et ratio humana', 'nature and human reason').
st_cite(exodus_3_14, 'Exod. III, 14', 'Ex. 3:14').
st_cite(sensu_constat, 'sensu constat', 'evident to our senses').
st_cite(in_potentia, 'nihil movetur nisi secundum quod est in potentia', 'nothing is moved except as in potentiality').
st_cite(per_ens_actu, 'nisi per aliquod ens in actu', 'except by something in a state of actuality').
st_cite(non_in_infinitum, 'non est procedere in infinitum', 'this cannot go on to infinity').
st_cite(hoc_dicimus_deum, 'et hoc omnes intelligunt Deum', 'and this everyone understands to be God').
st_cite(deus_est, 'et hoc omnes intelligunt Deum', 'and this everyone understands to be God').
st_cite(ordo_causarum, 'ordo causarum efficientium', 'an order of efficient causes').
st_cite(aliquid_est, 'aliquid est', 'something exists').
st_cite(si_omnia_possibilia, 'si omnia possunt non esse, aliquando nihil fuit',
        'if everything can not-be, then at one time there was nothing').
st_cite(gradus, 'gradus qui in rebus inveniuntur', 'the gradation found in things').
st_cite(magis_et_minus, 'magis et minus dicuntur ... secundum quod appropinquant',
        '"more" and "less" are predicated according as they resemble').
st_cite(maxime_ens, 'quae sunt maxime vera, sunt maxime entia', 'those things that are greatest in truth are greatest in being').
st_cite(maximum_causa, 'quod dicitur maxime tale in aliquo genere, est causa omnium',
        'the maximum in any genus is the cause of all in that genus').
st_cite(corpora_naturalia, 'corpora naturalia operantur propter finem', 'natural bodies act for an end').
st_cite(sicut_sagitta, 'sicut sagitta a sagittante', 'as the arrow is shot to its mark by the archer').
st_cite(ergo_intelligens, 'ergo est aliquid intelligens', 'therefore some intelligent being exists').
st_cite(augustinus, 'Augustinus, Enchir. 11', 'Augustine, Enchiridion xi').
st_cite(mobilia, 'omnia mobilia reduci in primum principium immobile',
        'all things that are changeable must be traced back to an immovable first principle').
st_cite(natura_et_voluntas_mobiles, 'natura ex directione superioris agentis; ratio et voluntas mutabiles',
        'nature works under a higher agent; reason and will are changeable').
