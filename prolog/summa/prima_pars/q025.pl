/*  summa/prima_pars/q025.pl -- I q.25, De divina potentia: the
    arguments of the six articles.

    Power is twofold: passive, in no way in God, and active, in Him
    supremely, as He is pure act and so an active principle (a.1).  As
    the divine essence by which He acts is infinite, His power is
    infinite (a.2).  He is omnipotent, able to do all things possible
    absolutely, whatever does not imply contradiction (a.3); so that the
    past should not have been, which implies contradiction, is not
    subject to His power (a.4, on a.3).  His wisdom is not determined to
    this order of things, so He can do other things than He does (a.5);
    and, simply speaking, than any thing He has made He can make another
    better, and make His things better in goodness outside their essence,
    though not in their essence (a.6).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in Deo sit potentia.

conclusio(st(i, 25, 1), prop(a, god, having_power)).
conclusio(st(i, 25, 1), prop(a, god, having_active_power)).
conclusio(st(i, 25, 1), prop(e, god, having_passive_power)).

ratio(st(i, 25, 1), obj(1),
      [ sicut_materia_ad_potentiam - if(prop(e, prime_matter, having_act), prop(e, god, having_power)),
        materia_absque_omni_actu - prop(e, prime_matter, having_act) ],
      prop(e, god, having_power)).
ratio(st(i, 25, 1), obj(2),
      [ qualibet_potentia_melior_actus - prop(a, having_power, having_in_it_something_better_than_its_power),
        nihil_melius_in_deo - prop(e, god, having_in_it_something_better_than_its_power) ],
      prop(e, god, having_power)).
ratio(st(i, 25, 1), obj(3),
      [ potentia_principium_operationis - prop(a, having_power, having_a_principle_of_its_operation),
        essentiae_divinae_non_principium - prop(e, god, having_a_principle_of_its_operation) ],
      prop(e, god, having_power)).
ratio(st(i, 25, 1), obj(4),
      [ scientia_et_voluntas_causa - prop(a, scientia_et_voluntas_dei, cause_of_things),
        causa_et_principium_idem - prop(a, cause_of_things, a_principle_of_things),
        solum_scientiam_et_voluntatem - if(prop(a, scientia_et_voluntas_dei, a_principle_of_things), prop(e, god, having_power)) ],
      prop(e, god, having_power)).
ratio(st(i, 25, 1), sed_contra,
      [ potens_es_domine - prop(a, god, having_power) ],
      prop(a, god, having_power)).
%   A thing is an active principle as it is in act and perfect; God is
%   pure act and simply perfect (q.3 a.1, q.4 a.1), so to be an active
%   principle belongs to Him most; and the ratio of an active principle
%   belongs to active power, which is one of the two kinds of power.
ratio(st(i, 25, 1), respondeo(1),
      [ maxime_competit_principium_activum - prop(a, god, an_active_principle),
        ratio_activi_principii - prop(a, an_active_principle, having_active_power),
        duplex_potentia - prop(a, having_active_power, having_power) ],
      prop(a, god, having_power)).
%   A thing suffers as it is deficient and imperfect; in God there is
%   no imperfection.
ratio(st(i, 25, 1), respondeo(2),
      [ patitur_secundum_quod_deficiens - prop(a, having_passive_power, deficient_and_imperfect),
        neque_in_eo_imperfectio - prop(e, god, deficient_and_imperfect) ],
      prop(e, god, having_passive_power)).
%   Ad 1: active power is not divided against act, but founded on it;
%   passive power is, and so is excluded from God.
ratio(st(i, 25, 1), ad(1),
      [ activa_fundatur_in_actu - prop(e, having_active_power, divided_against_act) ],
      prop(e, having_active_power, divided_against_act)).
%   Ad 4: power is not posited in God as differing in reality from
%   knowledge and will, but only in idea.
ratio(st(i, 25, 1), ad(4),
      [ solum_secundum_rationem - prop(a, potentia_dei, differing_from_gods_knowledge_and_will_only_in_idea) ],
      prop(a, potentia_dei, differing_from_gods_knowledge_and_will_only_in_idea)).

solutio(st(i, 25, 1), 1, distinguo(sicut_materia_ad_potentiam, sensus(de_potentia_passiva), sensus(de_potentia_activa))).
%   Ad 2: whenever act is other than power, act is nobler; but God's
%   action is not other than His power: both are the divine essence.
solutio(st(i, 25, 1), 2, distinguo(qualibet_potentia_melior_actus, sensus(quandocumque_actus_est_aliud_a_potentia), sensus(ubi_actio_non_est_aliud_a_potentia))).
%   Ad 3: power in creatures is the principle not only of action but of
%   effect; in God the ratio of power is kept as principle of effect,
%   not of action, which is the divine essence.
solutio(st(i, 25, 1), 3, distinguo(potentia_principium_operationis, sensus(in_rebus_creatis), sensus(in_deo))).
solutio(st(i, 25, 1), 4, distinguo(solum_scientiam_et_voluntatem, sensus(si_potentia_differret_secundum_rem), sensus(cum_potentia_differat_solum_secundum_rationem))).

st_cite(sicut_materia_ad_potentiam, 'sicut enim prima materia se habet ad potentiam, ita Deus, qui est agens primum, se habet ad actum; ergo agens primum, quod est Deus, est absque potentia', 'as primary matter is to potentiality, so God, the first agent, is to act; therefore the first agent, God, is without power').
st_cite(materia_absque_omni_actu, 'sed prima materia, secundum se considerata, est absque omni actu', 'now primary matter, considered in itself, is devoid of all act').
st_cite(qualibet_potentia_melior_actus, 'secundum philosophum, in IX Metaphys., qualibet potentia melior est eius actus, nam forma est melior quam materia, et actio quam potentia activa; est enim finis eius', 'according to the Philosopher (Metaph. ix, 9), better than every power is its act; for form is better than matter, and action than active power, since it is its end').
st_cite(nihil_melius_in_deo, 'sed nihil est melius eo quod est in Deo, quia quidquid est in Deo, est Deus, ut supra ostensum est', 'but nothing is better than what is in God; because whatever is in God, is God, as was shown above').
st_cite(potentia_principium_operationis, 'potentia est principium operationis', 'power is the principle of operation').
st_cite(essentiae_divinae_non_principium, 'sed operatio divina est eius essentia, cum in Deo nullum sit accidens; essentiae autem divinae non est aliquod principium; ergo ratio potentiae Deo non convenit', 'but the divine operation is God\'s essence, since there is no accident in God; and of the divine essence there is no principle; therefore the idea of power does not suit God').
st_cite(scientia_et_voluntas_causa, 'supra ostensum est quod scientia Dei et voluntas eius sunt causa rerum', 'it was shown above that God\'s knowledge and will are the cause of things').
st_cite(causa_et_principium_idem, 'causa autem et principium idem sunt', 'and the cause and principle of a thing are identical').
st_cite(solum_scientiam_et_voluntatem, 'ergo non oportet in Deo assignare potentiam, sed solum scientiam et voluntatem', 'we ought not, therefore, to assign power to God; but only knowledge and will').
st_cite(potens_es_domine, 'dicitur in Psalmo LXXXVIII, potens es, domine, et veritas tua in circuitu tuo', 'it is said: Thou art mighty, O Lord, and Thy truth is round about Thee (Ps. 88:9)').
st_cite(maxime_competit_principium_activum, 'ostensum est autem supra quod Deus est purus actus, et simpliciter et universaliter perfectus; neque in eo aliqua imperfectio locum habet; unde sibi maxime competit esse principium activum, et nullo modo pati', 'it was shown above that God is pure act, simply and in all ways perfect, nor in Him does any imperfection find place; whence it most fitly belongs to Him to be an active principle, and in no way whatsoever to be passive').
st_cite(ratio_activi_principii, 'ratio autem activi principii convenit potentiae activae; nam potentia activa est principium agendi in aliud', 'the notion of active principle is consistent with active power; for active power is the principle of acting upon something else').
st_cite(duplex_potentia, 'duplex est potentia, scilicet passiva, quae nullo modo est in Deo; et activa, quam oportet in Deo summe ponere', 'power is twofold, namely, passive, which exists not at all in God; and active, which we must assign to Him in the highest degree').
st_cite(patitur_secundum_quod_deficiens, 'patitur autem unumquodque, secundum quod est deficiens et imperfectum', 'whereas everything is passive according as it is deficient and imperfect').
st_cite(neque_in_eo_imperfectio, 'neque in eo aliqua imperfectio locum habet', 'nor in Him does any imperfection find place').
st_cite(activa_fundatur_in_actu, 'potentia activa non dividitur contra actum, sed fundatur in eo, nam unumquodque agit secundum quod est actu; potentia vero passiva dividitur contra actum; unde haec potentia excluditur a Deo, non autem activa', 'active power is not contrary to act, but is founded upon it, for everything acts according as it is actual; but passive power is contrary to act; hence this power is excluded from God, but not active power').
st_cite(solum_secundum_rationem, 'potentia non ponitur in Deo ut aliquid differens a scientia et voluntate secundum rem, sed solum secundum rationem; inquantum scilicet potentia importat rationem principii exequentis id quod voluntas imperat, et ad quod scientia dirigit', 'power is predicated of God not as something really distinct from His knowledge and will, but as differing from them logically; inasmuch as power implies a notion of a principle putting into execution what the will commands, and what knowledge directs').

%   ================================================================
%   a.2  Utrum potentia Dei sit infinita.

conclusio(st(i, 25, 2), prop(a, potentia_dei, infinite)).

ratio(st(i, 25, 2), obj(1),
      [ omne_infinitum_imperfectum - prop(a, infinite, imperfect),
        potentia_dei_non_imperfecta - prop(e, potentia_dei, imperfect) ],
      prop(e, potentia_dei, infinite)).
ratio(st(i, 25, 2), obj(2),
      [ manifestatur_per_effectum - if(prop(a, potentia_dei, infinite), prop(a, potentia_dei, able_to_produce_an_infinite_effect)),
        effectus_infinitus_impossibile - prop(e, potentia_dei, able_to_produce_an_infinite_effect) ],
      prop(e, potentia_dei, infinite)).
ratio(st(i, 25, 2), obj(3),
      [ moveret_in_instanti - if(prop(a, potentia_dei, infinite), prop(a, potentia_dei, moving_in_an_instant)),
        movet_per_tempus_et_locum - prop(e, potentia_dei, moving_in_an_instant) ],
      prop(e, potentia_dei, infinite)).
ratio(st(i, 25, 2), sed_contra,
      [ immensae_virtutis - prop(a, potentia_dei, immense),
        omne_immensum_infinitum - prop(a, immense, infinite) ],
      prop(a, potentia_dei, infinite)).
%   The more perfectly an agent has the form by which it acts, the
%   greater its power in acting; the divine essence by which God acts is
%   infinite (q.7 a.1).
ratio(st(i, 25, 2), respondeo,
      [ essentia_per_quam_agit_infinita - prop(a, potentia_dei, the_power_of_an_agent_acting_by_an_infinite_form),
        quanto_perfectius_formam - prop(a, the_power_of_an_agent_acting_by_an_infinite_form, infinite) ],
      prop(a, potentia_dei, infinite)).
%   Ad 2: God is not a univocal agent, so His effect is always less
%   than His power.
ratio(st(i, 25, 2), ad(2),
      [ deus_non_agens_univocum - prop(e, god, univocal_agent) ],
      prop(e, god, univocal_agent)).
%   Ad 3: the incorporeal mover is not a univocal agent, and moves by
%   the disposition of its will.
ratio(st(i, 25, 2), ad(3),
      [ movens_incorporeum_non_univocum - prop(e, incorporeal_mover, univocal_agent) ],
      prop(e, incorporeal_mover, univocal_agent)).

%   Ad 1: the Philosopher speaks of the infinite on the part of matter
%   not terminated by form, as belongs to quantity; the divine essence
%   is not so infinite, nor its power.
solutio(st(i, 25, 2), 1, distinguo(omne_infinitum_imperfectum, sensus(infinitum_ex_parte_materiae_non_terminatae), sensus(infinitum_ut_essentia_divina))).
%   Ad 2: the power of a univocal agent is wholly manifested in its
%   effect; not that of a non-univocal agent.
solutio(st(i, 25, 2), 2, distinguo(manifestatur_per_effectum, sensus(de_potentia_agentis_univoci), sensus(de_potentia_agentis_non_univoci))).
%   Ad 3: an infinite power of a body would move in no time, not that
%   of an incorporeal mover.
solutio(st(i, 25, 2), 3, distinguo(moveret_in_instanti, sensus(de_potentia_corporis), sensus(de_potentia_motoris_incorporei))).

st_cite(omne_infinitum_imperfectum, 'omne enim infinitum est imperfectum, secundum philosophum, in III Physic.', 'everything that is infinite is imperfect according to the Philosopher (Phys. iii, 6)').
st_cite(potentia_dei_non_imperfecta, 'sed potentia Dei non est imperfecta; ergo non est infinita', 'but the power of God is far from imperfect; therefore it is not infinite').
st_cite(manifestatur_per_effectum, 'omnis potentia manifestatur per effectum, alias frustra esset; si igitur potentia Dei esset infinita, posset facere effectum infinitum', 'every power is made known by its effect; otherwise it would be ineffectual; if, then, the power of God were infinite, it could produce an infinite effect').
st_cite(effectus_infinitus_impossibile, 'quod est impossibile', 'but this is impossible').
st_cite(moveret_in_instanti, 'philosophus probat in VIII Physic., quod si potentia alicuius corporis esset infinita, moveret in instanti', 'the Philosopher proves (Phys. viii, 79) that if the power of any corporeal thing were infinite, it would cause instantaneous movement').
st_cite(movet_per_tempus_et_locum, 'Deus autem non movet in instanti, sed movet creaturam spiritualem per tempus, creaturam vero corporalem per locum et tempus, secundum Augustinum, VIII super Genesim ad litteram; non ergo est eius potentia infinita', 'God, however, does not cause instantaneous movement, but moves the spiritual creature in time, and the corporeal creature in place and time, as Augustine says (Gen. ad lit. viii, 20,22,23); therefore, His power is not infinite').
st_cite(immensae_virtutis, 'dicit Hilarius, VIII de Trin., quod Deus est immensae virtutis, vivens, potens', 'Hilary says (De Trin. viii) that God is of an infinite power, a living mighty one').
st_cite(omne_immensum_infinitum, 'omne autem immensum est infinitum; ergo virtus divina est infinita', 'now everything that is infinite is beyond measure; therefore the divine power is infinite').
st_cite(essentia_per_quam_agit_infinita, 'unde, cum ipsa essentia divina, per quam Deus agit, sit infinita, sicut supra ostensum est, sequitur quod eius potentia sit infinita', 'since therefore the divine essence, through which God acts, is infinite, as was shown above, it follows that His power likewise is infinite').
st_cite(quanto_perfectius_formam, 'in omnibus enim agentibus hoc invenitur, quod quanto aliquod agens perfectius habet formam qua agit, tanto est maior eius potentia in agendo; sicut quanto est aliquid magis calidum, tanto habet maiorem potentiam ad calefaciendum, et haberet utique potentiam infinitam ad calefaciendum, si eius calor esset infinitus', 'for in all agents it is found that the more perfectly an agent has the form by which it acts, the greater its power to act; for instance, the hotter a thing is, the greater power has it to give heat; and it would have infinite power to give heat, were its own heat infinite').
st_cite(deus_non_agens_univocum, 'manifestum est autem quod Deus non est agens univocum, nihil enim aliud potest cum eo convenire neque in specie, neque in genere; unde relinquitur quod effectus eius semper est minor quam potentia eius', 'but it is plain that God is not a univocal agent; for nothing agrees with Him either in species or in genus; whence it follows that His effect is always less than His power').
st_cite(movens_incorporeum_non_univocum, 'sed movens incorporeum est agens non univocum; unde non oportet, quod tota virtus eius manifestetur in motu ita, quod moveat in non tempore; et praesertim, quia movet secundum dispositionem suae voluntatis', 'an incorporeal mover is not a univocal agent; hence it is not necessary that the whole of its power should be manifested in motion, so as to move without time; and especially since it moves in accordance with the disposition of its will').

%   ================================================================
%   a.3  Utrum Deus sit omnipotens.

conclusio(st(i, 25, 3), prop(a, god, omnipotent)).
conclusio(st(i, 25, 3), prop(e, implying_contradiction, subject_to_divine_omnipotence)).

ratio(st(i, 25, 3), obj(1),
      [ moveri_et_pati_aliquid_omnium - if(prop(e, god, able_to_be_moved_and_to_suffer), prop(e, god, omnipotent)),
        deus_immobilis - prop(e, god, able_to_be_moved_and_to_suffer) ],
      prop(e, god, omnipotent)).
ratio(st(i, 25, 3), obj(2),
      [ peccare_aliquid_agere - if(prop(e, god, able_to_sin), prop(e, god, omnipotent)),
        deus_non_potest_peccare - prop(e, god, able_to_sin) ],
      prop(e, god, omnipotent)).
ratio(st(i, 25, 3), obj(3),
      [ parcendo_maxime_manifestat - prop(a, god, manifesting_his_omnipotence_most_in_sparing_and_having_mercy),
        aliquid_maius_quam_parcere - if(prop(a, god, manifesting_his_omnipotence_most_in_sparing_and_having_mercy), prop(e, god, omnipotent)) ],
      prop(e, god, omnipotent)).
ratio(st(i, 25, 3), obj(4),
      [ tollitur_necessarium - if(prop(a, god, omnipotent), prop(e, thing_in_nature, necessary_in_its_being)),
        hoc_impossibile - prop(i, thing_in_nature, necessary_in_its_being) ],
      prop(e, god, omnipotent)).
ratio(st(i, 25, 3), sed_contra,
      [ non_erit_impossibile_omne_verbum - prop(a, god, omnipotent) ],
      prop(a, god, omnipotent)).
%   God is called omnipotent because He can do all things possible
%   absolutely; the divine being, on which His power is founded, is
%   infinite, so whatever can have the ratio of being, whatever does not
%   imply contradiction, is contained under the possibles absolute.
ratio(st(i, 25, 3), respondeo(1),
      [ quaecumque_contradictionem_non_implicant - prop(a, god, able_to_do_whatever_does_not_imply_contradiction),
        omnia_possibilia_absolute - prop(a, able_to_do_whatever_does_not_imply_contradiction, omnipotent) ],
      prop(a, god, omnipotent)).
%   What implies being and non-being at once cannot have the ratio of
%   the possible; not from a defect of the divine power.
ratio(st(i, 25, 3), respondeo(2),
      [ non_possunt_habere_rationem - prop(a, implying_contradiction, lacking_the_ratio_of_the_possible),
        repugnat_rationi_possibilis - prop(e, lacking_the_ratio_of_the_possible, subject_to_divine_omnipotence) ],
      prop(e, implying_contradiction, subject_to_divine_omnipotence)).
%   Ad 1: God is called omnipotent by active power, not passive.
ratio(st(i, 25, 3), ad(1),
      [ secundum_potentiam_activam - prop(a, god, omnipotent_by_active_power) ],
      prop(a, god, omnipotent_by_active_power)).
%   Ad 2: to be able to sin is to be able to fail in acting, which is
%   repugnant to omnipotence.
ratio(st(i, 25, 3), ad(2),
      [ posse_peccare_posse_deficere - prop(a, able_to_sin, able_to_fail_in_acting),
        deficere_repugnat_omnipotentiae - prop(e, able_to_fail_in_acting, omnipotent) ],
      prop(e, able_to_sin, omnipotent)).
%   Ad 3: omnipotence is shown most in sparing, because it shows God's
%   supreme power to forgive sins freely, or leads men to share the
%   infinite good, or the effect of mercy is the foundation of all His
%   works.
ratio(st(i, 25, 3), ad(3),
      [ summam_potestatem - prop(a, god, manifesting_his_omnipotence_most_in_sparing_and_having_mercy) ],
      prop(a, god, manifesting_his_omnipotence_most_in_sparing_and_having_mercy)).
%   Ad 4: by the condition of the proximate cause the effect has
%   contingency or necessity; omnipotence does not take impossibility
%   and necessity from things.
ratio(st(i, 25, 3), ad(4),
      [ secundum_conditionem_causae_proximae - prop(i, thing_in_nature, necessary_in_its_being) ],
      prop(i, thing_in_nature, necessary_in_its_being)).

solutio(st(i, 25, 3), 1, distinguo(moveri_et_pati_aliquid_omnium, sensus(si_omnipotens_secundum_potentiam_passivam), sensus(cum_omnipotens_secundum_potentiam_activam))).
solutio(st(i, 25, 3), 2, nego(peccare_aliquid_agere)).
solutio(st(i, 25, 3), 3, nego(aliquid_maius_quam_parcere)).
%   Ad 4: the possible absolute is said neither by higher nor lower
%   causes, but by itself; the possible by some power is named by the
%   proximate cause.
solutio(st(i, 25, 3), 4, distinguo(tollitur_necessarium, sensus(si_possibile_diceretur_secundum_potentiam_divinam), sensus(cum_possibile_absolutum_dicatur_secundum_seipsum))).

st_cite(moveri_et_pati_aliquid_omnium, 'moveri enim et pati aliquid omnium est; sed hoc Deus non potest; non igitur est omnipotens', 'movement and passiveness belong to everything; but this is impossible with God; therefore He is not omnipotent').
st_cite(deus_immobilis, 'est enim immobilis, ut supra dictum est', 'for He is immovable, as was said above').
st_cite(peccare_aliquid_agere, 'peccare aliquid agere est; ergo Deus non est omnipotens', 'sin is an act of some kind; therefore God is not omnipotent').
st_cite(deus_non_potest_peccare, 'sed Deus non potest peccare, neque seipsum negare, ut dicitur II Tim. II', 'but God cannot sin, nor deny Himself as it is said in 2 Tim. 2:13').
st_cite(parcendo_maxime_manifestat, 'de Deo dicitur quod omnipotentiam suam parcendo maxime et miserando manifestat', 'it is said of God that He manifests His omnipotence especially by sparing and having mercy').
st_cite(aliquid_maius_quam_parcere, 'ultimum igitur quod potest divina potentia, est parcere et misereri; aliquid autem est multo maius quam parcere et misereri; sicut creare alium mundum, vel aliquid huiusmodi; ergo Deus non est omnipotens', 'therefore the greatest act possible to the divine power is to spare and have mercy; there are things much greater, however, than sparing and having mercy; for example, to create another world, or to do something of the kind; therefore God is not omnipotent').
st_cite(tollitur_necessarium, 'si igitur Deus sit omnipotens, omnia erunt possibilia; nihil ergo impossibile; sublato autem impossibili, tollitur necessarium; nihil ergo erit necessarium in rebus, si Deus est omnipotens', 'if therefore God were omnipotent, all would be possible; nothing, therefore, impossible; but if we take away the impossible, then we destroy also the necessary; there will therefore be nothing at all necessary in things if God is omnipotent').
st_cite(hoc_impossibile, 'hoc autem est impossibile; ergo Deus non est omnipotens', 'but this is an impossibility; therefore God is not omnipotent').
st_cite(non_erit_impossibile_omne_verbum, 'dicitur Luc. I, non erit impossibile apud Deum omne verbum', 'it is said: no word shall be impossible with God (Lk. 1:37)').
st_cite(quaecumque_contradictionem_non_implicant, 'esse autem divinum, super quod ratio divinae potentiae fundatur, est esse infinitum; unde quidquid potest habere rationem entis, continetur sub possibilibus absolutis; quaecumque igitur contradictionem non implicant, sub illis possibilibus continentur, respectu quorum dicitur Deus omnipotens', 'the divine existence, upon which the nature of power in God is founded, is infinite; whence, whatsoever has or can have the nature of being, is numbered among the absolutely possible things; whatever implies not a contradiction is numbered amongst those possible things, in respect of which God is called omnipotent').
st_cite(omnia_possibilia_absolute, 'relinquitur igitur quod Deus dicatur omnipotens, quia potest omnia possibilia absolute', 'it remains, therefore, that God is called omnipotent because He can do all things that are possible absolutely').
st_cite(non_possunt_habere_rationem, 'ea vero quae contradictionem implicant, sub divina omnipotentia non continentur, quia non possunt habere possibilium rationem', 'whatever implies contradiction does not come within the scope of divine omnipotence, because it cannot have the aspect of possibility').
st_cite(repugnat_rationi_possibilis, 'hoc igitur repugnat rationi possibilis absoluti, quod subditur divinae omnipotentiae, quod implicat in se esse et non esse simul; hoc enim omnipotentiae non subditur, non propter defectum divinae potentiae', 'therefore, that which implies being and non-being at the same time is repugnant to the idea of an absolutely possible thing, within the scope of the divine omnipotence; for such cannot come under the divine omnipotence, not because of any defect in the power of God').
st_cite(secundum_potentiam_activam, 'Deus dicitur omnipotens secundum potentiam activam, non secundum potentiam passivam; unde, quod non potest moveri et pati, non repugnat omnipotentiae', 'God is said to be omnipotent in respect to His active power, not to passive power; whence the fact that He is immovable or impassible is not repugnant to His omnipotence').
st_cite(posse_peccare_posse_deficere, 'peccare est deficere a perfecta actione, unde posse peccare est posse deficere in agendo', 'to sin is to fall short of a perfect action; hence to be able to sin is to be able to fall short in action').
st_cite(deficere_repugnat_omnipotentiae, 'quod repugnat omnipotentiae; et propter hoc, Deus peccare non potest, qui est omnipotens', 'which is repugnant to omnipotence; therefore it is that God cannot sin, because of His omnipotence').
st_cite(summam_potestatem, 'Dei omnipotentia ostenditur maxime in parcendo et miserando, quia per hoc ostenditur Deum habere summam potestatem, quod libere peccata dimittit', 'God\'s omnipotence is particularly shown in sparing and having mercy, because in this is it made manifest that God has supreme power, that He freely forgives sins').
st_cite(secundum_conditionem_causae_proximae, 'nam secundum conditionem causae proximae, effectus habet contingentiam vel necessitatem; et sic patet quod omnipotentia Dei impossibilitatem et necessitatem a rebus non excludit', 'for according to the condition of the proximate cause, the effect has contingency or necessity; and thus it is clear that the omnipotence of God does not take away from things their impossibility and necessity').

%   ================================================================
%   a.4  Utrum Deus possit facere quod praeterita non fuerint.

conclusio(st(i, 25, 4), prop(e, the_past_not_having_been, subject_to_divine_omnipotence)).

ratio(st(i, 25, 4), obj(1),
      [ potest_impossibile_per_se - prop(i, impossible_per_se, subject_to_divine_omnipotence),
        multo_magis_per_accidens - if(prop(i, impossible_per_se, subject_to_divine_omnipotence), prop(a, impossible_per_accidens, subject_to_divine_omnipotence)),
        praeterita_impossibile_per_accidens - prop(a, the_past_not_having_been, impossible_per_accidens) ],
      prop(a, the_past_not_having_been, subject_to_divine_omnipotence)).
ratio(st(i, 25, 4), obj(2),
      [ quidquid_potuit_potest_deus - prop(a, god, able_now_to_do_whatever_he_could_do),
        potuit_antequam_curreret - if(prop(a, god, able_now_to_do_whatever_he_could_do), prop(i, the_past_not_having_been, subject_to_divine_omnipotence)) ],
      prop(i, the_past_not_having_been, subject_to_divine_omnipotence)).
ratio(st(i, 25, 4), obj(3),
      [ caritas_maior_virginitate - if(prop(a, lost_charity, restorable_by_god), prop(a, lost_virginity, restorable_by_god)),
        potest_reparare_caritatem - prop(a, lost_charity, restorable_by_god),
        ergo_non_fuerit_corrupta - if(prop(a, lost_virginity, restorable_by_god), prop(i, the_past_not_having_been, subject_to_divine_omnipotence)) ],
      prop(i, the_past_not_having_been, subject_to_divine_omnipotence)).
ratio(st(i, 25, 4), sed_contra,
      [ de_corrupta_incorruptam - prop(e, the_corrupted_not_having_been_corrupted, subject_to_divine_omnipotence),
        eadem_ratione_quodcumque - if(prop(e, the_corrupted_not_having_been_corrupted, subject_to_divine_omnipotence), prop(e, the_past_not_having_been, subject_to_divine_omnipotence)) ],
      prop(e, the_past_not_having_been, subject_to_divine_omnipotence)).
%   What implies contradiction does not fall under God's omnipotence
%   (a.3); that the past should not have been implies contradiction.
ratio(st(i, 25, 4), respondeo,
      [ praeterita_non_fuisse_contradictio - prop(a, the_past_not_having_been, implying_contradiction),
        supra(st(i, 25, 3)) - prop(e, implying_contradiction, subject_to_divine_omnipotence) ],
      prop(e, the_past_not_having_been, subject_to_divine_omnipotence)).
%   Ad 2: some things once had the ratio of the possible, while they
%   were to be done, which now lack it, when they are done.
ratio(st(i, 25, 4), ad(2),
      [ deficiunt_dum_sunt_facta - prop(a, the_past_not_having_been, lacking_the_ratio_of_the_possible) ],
      prop(a, the_past_not_having_been, lacking_the_ratio_of_the_possible)).
%   Ad 3: God cannot take from a sinner that he has not sinned.
ratio(st(i, 25, 4), ad(3),
      [ auferre_non_potest_quod_non_peccaverit - prop(e, a_sinner, made_by_god_not_to_have_sinned) ],
      prop(e, a_sinner, made_by_god_not_to_have_sinned)).

%   Ad 1: considering what is past, Socrates' running, its not having
%   been is impossible by accident; considering the past as past, it is
%   impossible absolutely, implying contradiction.
solutio(st(i, 25, 4), 1, distinguo(praeterita_impossibile_per_accidens, sensus(si_consideretur_id_quod_est_praeteritum), sensus(si_consideretur_praeteritum_sub_ratione_praeteriti))).
solutio(st(i, 25, 4), 2, distinguo(potuit_antequam_curreret, sensus(dum_erant_fienda), sensus(dum_sunt_facta))).
%   Ad 3: God can take away all corruption of mind and body from a
%   woman corrupted; not that she was not corrupted.
solutio(st(i, 25, 4), 3, distinguo(ergo_non_fuerit_corrupta, sensus(quantum_ad_auferendam_omnem_corruptionem), sensus(quantum_ad_hoc_quod_corrupta_non_fuerit))).

st_cite(potest_impossibile_per_se, 'sed Deus potest facere id quod est impossibile per se, ut caecum illuminare, vel mortuum resuscitare', 'but God can do what is impossible in itself, as to give sight to the blind, or to raise the dead').
st_cite(multo_magis_per_accidens, 'quod enim est impossibile per se, magis est impossibile quam quod est impossibile per accidens; ergo multo magis potest Deus facere illud quod est impossibile per accidens', 'what is impossible in itself is much more impossible than that which is only impossible accidentally; therefore, and much more can He do what is only impossible accidentally').
st_cite(praeterita_impossibile_per_accidens, 'sed praeterita non fuisse, est impossibile per accidens, accidit enim Socratem non currere esse impossibile, ex hoc quod praeteriit', 'now for past things not to have been is impossible accidentally: thus for Socrates not to be running is accidentally impossible, from the fact that his running is a thing of the past').
st_cite(quidquid_potuit_potest_deus, 'quidquid Deus facere potuit, potest, cum eius potentia non minuatur', 'what God could do, He can do now, since His power is not lessened').
st_cite(potuit_antequam_curreret, 'sed Deus potuit facere, antequam Socrates curreret, quod non curreret; ergo, postquam cucurrit, potest Deus facere quod non cucurrerit', 'but God could have effected, before Socrates ran, that he should not run; therefore, when he has run, God could effect that he did not run').
st_cite(caritas_maior_virginitate, 'caritas est maior virtus quam virginitas; sed Deus potest reparare caritatem amissam; ergo et virginitatem', 'charity is a more excellent virtue than virginity; but God can supply charity that is lost; therefore also lost virginity').
st_cite(potest_reparare_caritatem, 'sed Deus potest reparare caritatem amissam', 'but God can supply charity that is lost').
st_cite(ergo_non_fuerit_corrupta, 'ergo potest facere quod illa quae corrupta fuit, non fuerit corrupta', 'therefore He can so effect that what was corrupt should not have been corrupt').
st_cite(de_corrupta_incorruptam, 'Hieronymus dicit, cum Deus omnia possit, non potest de corrupta facere incorruptam', 'Jerome says (Ep. 22 ad Eustoch.): although God can do all things, He cannot make a thing that is corrupt not to have been corrupted').
st_cite(eadem_ratione_quodcumque, 'ergo eadem ratione non potest facere de quocumque alio praeterito quod non fuerit', 'therefore, for the same reason, He cannot effect that anything else which is past should not have been').
st_cite(praeterita_non_fuisse_contradictio, 'sub omnipotentia Dei non cadit aliquid quod contradictionem implicat; praeterita autem non fuisse, contradictionem implicat; sicut enim contradictionem implicat dicere quod Socrates sedet et non sedet, ita, quod sederit et non sederit', 'there does not fall under the scope of God\'s omnipotence anything that implies a contradiction; now that the past should not have been implies a contradiction; for as it implies a contradiction to say that Socrates is sitting, and is not sitting, so does it to say that he sat, and did not sit').
st_cite(deficiunt_dum_sunt_facta, 'aliqua tamen olim habuerunt rationem possibilium, dum erant fienda, quae iam deficiunt a ratione possibilium, dum sunt facta; et sic dicitur Deus ea non posse, quia ea non possunt fieri', 'some things at one time were in the nature of possibility, whilst they were yet to be done, which now fall short of the nature of possibility, when they have been done; so is God said not to be able to do them, because they themselves cannot be done').
st_cite(auferre_non_potest_quod_non_peccaverit, 'sicut etiam ab aliquo peccatore auferre non potest quod non peccaverit, et quod caritatem non amiserit', 'as also He cannot take away from a sinner the fact that he has sinned, or that he has lost charity').

%   ================================================================
%   a.5  Utrum Deus possit facere quae non facit.

conclusio(st(i, 25, 5), prop(a, god, able_to_do_other_things_than_he_does)).

ratio(st(i, 25, 5), obj(1),
      [ non_potest_quae_non_praeordinavit - if(prop(e, god, having_preordained_other_things_than_he_does), prop(e, god, able_to_do_other_things_than_he_does)),
        non_praeordinavit_nisi_quae_facit - prop(e, god, having_preordained_other_things_than_he_does) ],
      prop(e, god, able_to_do_other_things_than_he_does)).
ratio(st(i, 25, 5), obj(2),
      [ non_potest_nisi_quod_debet - if(prop(e, god, owing_to_do_what_he_does_not_do), prop(e, god, able_to_do_other_things_than_he_does)),
        non_debet_quae_non_facit - prop(e, god, owing_to_do_what_he_does_not_do) ],
      prop(e, god, able_to_do_other_things_than_he_does)).
ratio(st(i, 25, 5), obj(3),
      [ non_potest_nisi_quod_bonum - if(prop(e, another_course_for_the_things_made, good_and_fitting), prop(e, god, able_to_do_other_things_than_he_does)),
        non_bonum_aliter_esse - prop(e, another_course_for_the_things_made, good_and_fitting) ],
      prop(e, god, able_to_do_other_things_than_he_does)).
ratio(st(i, 25, 5), sed_contra,
      [ duodecim_legiones - prop(a, god, able_to_do_other_things_than_he_does) ],
      prop(a, god, able_to_do_other_things_than_he_does)).
%   God does not act from necessity of nature (q.19 a.3); and the order
%   His wisdom puts in things does not equal it, since the divine
%   goodness is an end exceeding creatures beyond all proportion; so
%   His wisdom is not determined to any certain order of things.
ratio(st(i, 25, 5), respondeo,
      [ bonitas_improportionabiliter_excedens - prop(a, god, having_for_end_a_goodness_exceeding_creatures_beyond_proportion),
        sapientia_non_determinatur - prop(a, having_for_end_a_goodness_exceeding_creatures_beyond_proportion, having_a_wisdom_not_determined_to_a_certain_order_of_things),
        potest_alia_facere - prop(a, having_a_wisdom_not_determined_to_a_certain_order_of_things, able_to_do_other_things_than_he_does) ],
      prop(a, god, able_to_do_other_things_than_he_does)).
%   Ad 1: doing falls under foreknowledge and preordination, not being
%   able, which is natural.
ratio(st(i, 25, 5), ad(1),
      [ posse_quod_est_naturale - prop(a, god, able_by_his_nature_not_because_he_wills) ],
      prop(a, god, able_by_his_nature_not_because_he_wills)).
%   Ad 2: God owes nothing to anyone but Himself.
ratio(st(i, 25, 5), ad(2),
      [ non_debet_nisi_sibi - prop(e, god, owing_anything_to_anyone_but_himself) ],
      prop(e, god, owing_anything_to_anyone_but_himself)).
%   Ad 3: God could make other things and impose another order on
%   them.
ratio(st(i, 25, 5), ad(3),
      [ alias_res_facere - prop(a, god, able_to_make_other_things_and_impose_another_order_on_them) ],
      prop(a, god, able_to_make_other_things_and_impose_another_order_on_them)).

%   Ad 1: God can do other things by absolute power than He foreknew
%   and preordained; it cannot be that He does what He did not
%   preordain.
solutio(st(i, 25, 5), 1, distinguo(non_potest_quae_non_praeordinavit, sensus(de_potentia_ordinata), sensus(de_potentia_absoluta))).
%   Ad 2: "God can do only what is fitting and just" is true if the
%   words join first with "can", which amplifies: what, if He did it,
%   would be fitting and just; false if restricted to the present.
solutio(st(i, 25, 5), 2, distinguo(non_potest_nisi_quod_debet, sensus(quod_si_faceret_esset_conveniens_et_iustum), sensus(quod_modo_conveniens_est_et_iustum))).
solutio(st(i, 25, 5), 3, distinguo(non_potest_nisi_quod_bonum, sensus(si_potentia_dei_ad_istas_res_limitaretur), sensus(cum_possit_alias_res_facere))).

st_cite(non_potest_quae_non_praeordinavit, 'Deus enim non potest facere quae non praescivit et praeordinavit se facturum', 'God cannot do anything that He has not foreknown and pre-ordained that He would do').
st_cite(non_praeordinavit_nisi_quae_facit, 'sed non praescivit neque praeordinavit se facturum, nisi ea quae facit; ergo non potest facere nisi ea quae facit', 'but He neither foreknew nor pre-ordained that He would do anything except what He does; therefore He cannot do except what He does').
st_cite(non_potest_nisi_quod_debet, 'Deus non potest facere nisi quod debet, et quod iustum est fieri', 'God can only do what ought to be done and what is right to be done').
st_cite(non_debet_quae_non_facit, 'sed Deus non debet facere quae non facit, nec iustum est ut faciat quae non facit; ergo Deus non potest facere nisi quae facit', 'but God is not bound to do what He does not; nor is it right that He should do what He does not; therefore He cannot do except what He does').
st_cite(non_potest_nisi_quod_bonum, 'Deus non potest facere nisi quod bonum est, et conveniens rebus factis', 'God cannot do anything but what is good and befitting the things made').
st_cite(non_bonum_aliter_esse, 'sed rebus factis a Deo non est bonum nec conveniens aliter esse quam sint; ergo Deus non potest facere nisi quae facit', 'but it is not good for the things made by God, nor befitting them, to be otherwise than as they are; therefore God cannot do except what He does').
st_cite(duodecim_legiones, 'dicitur Matt. XXVI, an non possum rogare patrem meum, et exhibebit mihi modo plus quam duodecim legiones Angelorum? neque autem ipse rogabat, neque pater exhibebat ad repugnandum Iudaeis; ergo Deus potest facere quod non facit', 'it is said: thinkest thou that I cannot ask My Father, and He will give Me presently more than twelve legions of angels? (Mt. 26:53); but He neither asked for them, nor did His Father show them to refute the Jews; therefore God can do what He does not').
st_cite(bonitas_improportionabiliter_excedens, 'sed divina bonitas est finis improportionabiliter excedens res creatas', 'but the divine goodness is an end exceeding beyond all proportion things created').
st_cite(sapientia_non_determinatur, 'unde divina sapientia non determinatur ad aliquem certum ordinem rerum, ut non possit alius cursus rerum ab ipsa effluere', 'whence the divine wisdom is not so restricted to any particular order that no other course of events could happen').
st_cite(potest_alia_facere, 'unde dicendum est simpliciter quod Deus potest alia facere quam quae facit', 'wherefore we must simply say that God can do other things than those He has done').
st_cite(posse_quod_est_naturale, 'quia ipsum facere subiacet praescientiae et praeordinationi, non autem ipsum posse, quod est naturale; ideo enim Deus aliquid facit, quia vult, non tamen ideo potest, quia vult, sed quia talis est in sua natura', 'because the actual doing is subject to foreknowledge and pre-ordination, though the power is not, which is natural; for God does a thing because He wills so to do; yet the power to do it does not come from His will, but from His nature').
st_cite(non_debet_nisi_sibi, 'Deus non debet aliquid alicui nisi sibi', 'God is bound to nobody but Himself').
st_cite(alias_res_facere, 'unde, licet istis rebus quae nunc sunt, nullus alius cursus esset bonus et conveniens, tamen Deus posset alias res facere, et alium eis imponere ordinem', 'hence, although no other course would be suitable or good to the things which now exist, yet God can do other things, and impose upon them another order').

%   ================================================================
%   a.6  Utrum Deus possit facere meliora ea quae facit.

conclusio(st(i, 25, 6), prop(a, god, able_to_make_something_better_than_anything_he_has_made)).
conclusio(st(i, 25, 6), prop(i, made_by_god, able_to_be_made_better_by_god_in_goodness_outside_its_essence)).
conclusio(st(i, 25, 6), prop(e, god, able_to_make_a_thing_better_in_its_essence_than_it_is)).

ratio(st(i, 25, 6), obj(1),
      [ potentissime_et_sapientissime - prop(a, made_by_god, made_most_powerfully_and_wisely),
        tanto_melius_quanto_potentius - if(prop(a, made_by_god, made_most_powerfully_and_wisely), prop(e, god, able_to_make_something_better_than_anything_he_has_made)) ],
      prop(e, god, able_to_make_something_better_than_anything_he_has_made)).
ratio(st(i, 25, 6), obj(2),
      [ invidus_fuisset - if(prop(a, god, able_to_make_something_better_than_anything_he_has_made), prop(a, god, envious)),
        invidia_relegata - prop(e, god, envious) ],
      prop(e, god, able_to_make_something_better_than_anything_he_has_made)).
ratio(st(i, 25, 6), obj(3),
      [ universa_valde_bona - prop(a, universum, very_good_as_a_whole),
        maximo_nihil_maius - prop(e, very_good_as_a_whole, able_to_be_made_better_by_god),
        bonum_universi_non_melius - if(prop(e, universum, able_to_be_made_better_by_god), prop(e, god, able_to_make_something_better_than_anything_he_has_made)) ],
      prop(e, god, able_to_make_something_better_than_anything_he_has_made)).
ratio(st(i, 25, 6), obj(4),
      [ plenus_gratia_non_melior - prop(e, humanitas_christi, such_that_god_can_make_something_better_than_it),
        non_omnia_meliora - if(prop(e, humanitas_christi, such_that_god_can_make_something_better_than_it), prop(e, god, able_to_make_something_better_than_anything_he_has_made)) ],
      prop(e, god, able_to_make_something_better_than_anything_he_has_made)).
ratio(st(i, 25, 6), sed_contra,
      [ abundantius_quam_petimus - prop(a, god, able_to_make_something_better_than_anything_he_has_made) ],
      prop(a, god, able_to_make_something_better_than_anything_he_has_made)).
%   The goodness that is of the essence of a thing, as rationality of
%   man: as to it God cannot make a thing better than it is, as He
%   cannot make the number four greater, though He can make another
%   thing better.
ratio(st(i, 25, 6), respondeo(1),
      [ quantum_ad_bonum_essentiae - prop(e, god, able_to_make_a_thing_better_in_its_essence_than_it_is) ],
      prop(e, god, able_to_make_a_thing_better_in_its_essence_than_it_is)).
%   The goodness outside the essence, as virtue and wisdom of man: as to
%   it God can make the things He has made better.
ratio(st(i, 25, 6), respondeo(2),
      [ bonitas_extra_essentiam - prop(i, made_by_god, able_to_be_made_better_by_god_in_goodness_outside_its_essence) ],
      prop(i, made_by_god, able_to_be_made_better_by_god_in_goodness_outside_its_essence)).
ratio(st(i, 25, 6), respondeo(3),
      [ simpliciter_loquendo_meliorem - prop(a, god, able_to_make_something_better_than_anything_he_has_made) ],
      prop(a, god, able_to_make_something_better_than_anything_he_has_made)).
%   Ad 1: "better" taken as a noun, it is true: than any thing He can
%   make another better.
ratio(st(i, 25, 6), ad(1),
      [ si_melius_sit_nomen - prop(a, god, able_to_make_something_better_than_anything_he_has_made) ],
      prop(a, god, able_to_make_something_better_than_anything_he_has_made)).
%   Ad 2: it is of the ratio of a son to equal his father; it is not of
%   the ratio of a creature to be better than God made it.
ratio(st(i, 25, 6), ad(2),
      [ non_est_similis_ratio - prop(e, creature, such_that_it_is_of_its_ratio_to_be_better_than_god_made_it) ],
      prop(e, creature, such_that_it_is_of_its_ratio_to_be_better_than_god_made_it)).

%   Ad 1: "better" as an adverb on the side of the maker, God cannot
%   make better than He makes, from greater wisdom and goodness; as a
%   noun, or on the side of the thing made, He can.
solutio(st(i, 25, 6), 1, distinguo(tanto_melius_quanto_potentius, sensus(melius_ut_adverbium_ex_parte_facientis), sensus(melius_ut_nomen_vel_ex_parte_facti))).
solutio(st(i, 25, 6), 2, nego(invidus_fuisset)).
%   Ad 3: the universe, supposing these things, cannot be better, by
%   the most fitting order given them; but God could make other things,
%   or add others to these, and so that universe would be better.
solutio(st(i, 25, 6), 3, distinguo(maximo_nihil_maius, sensus(suppositis_istis_rebus), sensus(si_deus_alias_res_faceret_vel_adderet))).
%   Ad 4: the humanity of Christ united to God, created beatitude as
%   enjoyment of God, and the Blessed Virgin as Mother of God have a
%   certain infinite dignity from the infinite good, and "from that
%   side" (ex hac parte) nothing can be made better than them; the
%   denied sense is the other side, the created thing in itself (cf. III
%   q.7 a.12 ad 2: God could make something greater than the habitual
%   grace of Christ, though not ordered to anything greater than the
%   union).
solutio(st(i, 25, 6), 4, distinguo(plenus_gratia_non_melior, sensus(ex_parte_dignitatis_ex_bono_infinito), sensus(secundum_se_ut_res_creata))).

st_cite(potentissime_et_sapientissime, 'quidquid enim Deus facit, potentissime et sapientissime facit', 'whatever God does, He does in a most powerful and wise way').
st_cite(tanto_melius_quanto_potentius, 'sed tanto fit aliquid melius, quanto fit potentius et sapientius; ergo Deus non potest aliquid facere melius quam facit', 'but a thing is so much the better done as it is more powerfully and wisely done; therefore God cannot do anything better than He does').
st_cite(invidus_fuisset, 'Augustinus, contra Maximinum, sic argumentatur, si Deus potuit, et noluit, gignere filium sibi aequalem, invidus fuit; eadem ratione, si Deus potuit res meliores facere quam fecerit, et noluit, invidus fuit', 'Augustine thus argues (Contra Maximin. iii, 8): if God could, but would not, beget a Son His equal, He would have been envious; for the same reason, if God could have made better things than He has done, but was not willing so to do, He would have been envious').
st_cite(invidia_relegata, 'sed invidia est omnino relegata a Deo; ergo Deus unumquodque fecit optimum', 'but envy is far removed from Him; therefore God makes everything of the best').
st_cite(universa_valde_bona, 'sicut Augustinus dicit in Enchirid., bona sunt singula quae Deus fecit, sed simul universa valde bona, quia ex omnibus consistit universitatis admirabilis pulchritudo', 'as Augustine says (Enchiridion 10), each thing that God has made is good, but, taken all together they are very good; because in them all consists the wondrous beauty of the universe').
st_cite(maximo_nihil_maius, 'id quod est maxime et valde bonum, non potest melius fieri, quia maximo nihil est maius', 'that which is very good and the best of all, cannot be bettered; because nothing is better than the best').
st_cite(bonum_universi_non_melius, 'ergo bonum universi non potest melius fieri a Deo', 'therefore the good in the universe could not be made better by God').
st_cite(plenus_gratia_non_melior, 'homo Christus est plenus gratia et veritate, et spiritum habet non ad mensuram, et sic non potest esse melior; beatitudo etiam creata dicitur esse summum bonum; beata etiam virgo Maria est super omnes choros Angelorum exaltata; non igitur omnia quae fecit Deus, potest facere meliora', 'the humanity of Christ is full of grace and truth, and has the Spirit without measure; and so it cannot be better; created happiness is described as the highest good; and the Blessed Virgin Mary is raised above all the choirs of angels; therefore not all things that God has made can be made better').
st_cite(non_omnia_meliora, '(implicitum:) non igitur qualibet re a se facta potest Deus facere aliam meliorem', '(implied:) therefore God cannot make something better than each thing made by Him').
st_cite(abundantius_quam_petimus, 'dicitur ad Ephes. III, quod Deus potens est omnia facere abundantius quam petimus aut intelligimus', 'it is said (Eph. 3:20): God is able to do all things more abundantly than we desire or understand').
st_cite(quantum_ad_bonum_essentiae, 'bonitas alicuius rei est duplex; una quidem, quae est de essentia rei; sicut esse rationale est de essentia hominis; et quantum ad hoc bonum, Deus non potest facere aliquam rem meliorem quam ipsa sit, licet possit facere aliquam aliam ea meliorem', 'the good of anything is twofold; one, which is of the essence of it, thus, for instance, to be rational pertains to the essence of man; as regards this good, God cannot make a thing better than it is itself; although He can make another thing better than it').
st_cite(bonitas_extra_essentiam, 'alia bonitas est, quae est extra essentiam rei; sicut bonum hominis est esse virtuosum vel sapientem; et secundum tale bonum, potest Deus res a se factas facere meliores', 'another kind of goodness is that which is over and above the essence; thus, the good of a man is to be virtuous or wise; as regards this kind of goodness, God can make better the things He has made').
st_cite(simpliciter_loquendo_meliorem, 'simpliciter autem loquendo, qualibet re a se facta potest Deus facere aliam meliorem', 'absolutely speaking, however, God can make something else better than each thing made by Him').
st_cite(si_melius_sit_nomen, 'cum dicitur Deum posse aliquid facere melius quam facit, si ly melius sit nomen, verum est, qualibet enim re potest facere aliam meliorem', 'when it is said that God can make a thing better than He makes it, if better is taken as a noun, this proposition is true; for He can always make something else better than each individual thing').
st_cite(non_est_similis_ratio, 'de ratione filii est quod aequetur patri, cum ad perfectum venerit, non est autem de ratione creaturae alicuius, quod sit melior quam a Deo facta est; unde non est similis ratio', 'it is of the nature of a son that he should be equal to his father, when he comes to maturity; but it is not of the nature of anything created, that it should be better than it was made by God; hence the comparison fails').
