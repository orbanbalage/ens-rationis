/*  summa/prima_pars/q009.pl -- I q.9, De Dei immutabilitate: the
    arguments of the two articles.

    "Ex praemissis ostenditur Deum esse omnino immutabilem" (a.1): the
    three ways of the respondeo rest on pure act (q.3 a.1), simplicity
    (q.3 a.7) and infinity (q.7 a.1).  Stated over `mutable`: the
    conclusion is "Deus nullo modo est mutabilis".
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum Deus sit omnino immutabilis.

conclusio(st(i, 9, 1), prop(e, god, mutable)).

ratio(st(i, 9, 1), obj(1),
      [ movet_seipsum - prop(a, moving_itself, mutable),
        spiritus_creator - prop(a, god, moving_itself) ],
      prop(a, god, mutable)).
ratio(st(i, 9, 1), obj(2),
      [ sapientia_7_24 - prop(a, divine_wisdom, mutable),
        deus_sapientia - prop(a, god, divine_wisdom) ],
      prop(a, god, mutable)).
ratio(st(i, 9, 1), obj(3),
      [ appropinquari - prop(a, drawing_near_and_receding, mutable),
        iacobus_4_8 - prop(a, god, drawing_near_and_receding) ],
      prop(a, god, mutable)).
ratio(st(i, 9, 1), sed_contra,
      [ malachias_3_6 - prop(e, god, mutable) ],
      prop(e, god, mutable)).
%   First: God is pure act without admixture of potency; whatever is
%   changed is in some way in potency.
ratio(st(i, 9, 1), respondeo(1),
      [ supra(st(i, 3, 1)) - prop(a, god, pure_act),
        mutatum_in_potentia - prop(a, mutable, in_potency_in_some_way),
        subintellecta - prop(e, pure_act, in_potency_in_some_way) ],
      prop(e, god, mutable)).
%   Second: in what is moved something remains and something passes
%   away, and so there is composition; God is altogether simple.
ratio(st(i, 9, 1), respondeo(2),
      [ manet_et_transit - prop(a, mutable, composite),
        supra(st(i, 3, 7)) - prop(e, god, composite) ],
      prop(e, god, mutable)).
%   Third: what is moved acquires something by its movement; God,
%   infinite, comprehending the fullness of perfection of all being,
%   cannot acquire anything.
ratio(st(i, 9, 1), respondeo(3),
      [ acquirit - prop(a, mutable, acquiring_something_new),
        supra(st(i, 7, 1)) - prop(a, god, infinite),
        plenitudo_perfectionis - prop(e, infinite, acquiring_something_new) ],
      prop(e, god, mutable)).

%   Ad 1: Augustine speaks as Plato, who called every operation a
%   movement, even understanding, willing and loving.
solutio(st(i, 9, 1), 1, distinguo(spiritus_creator, sensus(motus_ut_operatio), sensus(motus_proprie))).
%   Ad 2: wisdom is called mobile by similitude, as it diffuses its
%   likeness to the outermost of things.
solutio(st(i, 9, 1), 2, distinguo(sapientia_7_24, sensus(similitudinarie), sensus(proprie))).
%   Ad 3: these things are said of God in Scripture metaphorically.
solutio(st(i, 9, 1), 3, distinguo(iacobus_4_8, sensus(metaphorice), sensus(proprie))).

st_cite(movet_seipsum, 'quidquid movet seipsum, est aliquo modo mutabile', 'whatever moves itself is in some way mutable').
st_cite(spiritus_creator, 'Augustinus, VIII super Gen. ad litt.: spiritus creator movet se nec per tempus nec per locum',
        'Augustine, Gen. ad lit. viii: the Creator Spirit moves Himself neither by time nor by place').
st_cite(sapientia_7_24, 'Sap. VII, 24: sapientia est mobilior omnibus mobilibus',
        'Wis. 7:24: wisdom is more mobile than all active things').
st_cite(deus_sapientia, 'Deus est ipsa sapientia', 'God is wisdom itself').
st_cite(appropinquari, 'appropinquari et elongari motum significant', 'to approach and to recede signify movement').
st_cite(iacobus_4_8, 'Iac. IV, 8', 'Jas. 4:8').
st_cite(malachias_3_6, 'Malach. III, 6: ego Deus, et non mutor', 'Mal. 3:6: I am the Lord, and I change not').
st_cite(mutatum_in_potentia, 'omne quod quocumque modo mutatur, est aliquo modo in potentia',
        'everything which is in any way changed is in some way in potentiality').
st_cite(manet_et_transit, 'in omni eo quod movetur attenditur aliqua compositio',
        'in everything which is moved there is some kind of composition').
st_cite(acquirit, 'omne quod movetur, motu suo aliquid acquirit', 'everything which is moved acquires something by its movement').
st_cite(plenitudo_perfectionis, 'infinitum, comprehendens omnem plenitudinem perfectionis totius esse, non potest aliquid acquirere',
        'the infinite, comprehending in itself all the plenitude of perfection of all being, cannot acquire anything new').

%   ================================================================
%   a.2  Utrum esse immutabile sit proprium Dei.

conclusio(st(i, 9, 2), prop(a, creature, mutable)).

ratio(st(i, 9, 2), obj(1),
      [ materia_in_moto - prop(a, mutable, having_matter),
        angeli_sine_materia - prop(e, angel, having_matter),
        subintellecta - prop(a, angel, creature) ],
      prop(o, creature, mutable)).
ratio(st(i, 9, 2), obj(2),
      [ pervenit_ad_finem - prop(e, having_reached_the_last_end, mutable),
        beati - prop(i, creature, having_reached_the_last_end) ],
      prop(o, creature, mutable)).
ratio(st(i, 9, 2), obj(3),
      [ mutabile_variabile - prop(a, mutable, variable),
        formae_invariabiles - prop(e, form, variable),
        subintellecta - prop(a, form, creature) ],
      prop(o, creature, mutable)).
ratio(st(i, 9, 2), sed_contra,
      [ ex_nihilo_mutabilia - prop(a, creature, mutable) ],
      prop(a, creature, mutable)).
%   A thing is called mutable by a potency in another or in itself.  As
%   it was in the power of the Creator that things should be before
%   they were, so it is in His power that they should not be; and every
%   creature has also some potency of its own to change, in substance,
%   or in place, or in its order to an end.
ratio(st(i, 9, 2), respondeo(1),
      [ in_potentia_creatoris - prop(a, creature, mutable_by_a_potency_in_another),
        subintellecta - prop(a, mutable_by_a_potency_in_another, mutable) ],
      prop(a, creature, mutable)).
ratio(st(i, 9, 2), respondeo(2),
      [ potentia_in_ipso - prop(a, creature, mutable_by_a_potency_in_itself),
        subintellecta - prop(a, mutable_by_a_potency_in_itself, mutable) ],
      prop(a, creature, mutable)).

%   Ad 1: the objection proceeds of what is mutable in its substantial
%   or accidental being, of which the philosophers treated.
solutio(st(i, 9, 2), 1, distinguo(materia_in_moto, sensus(mutabile_secundum_esse), sensus(mutabile_quocumque_modo))).
%   Ad 2: the good angels have, besides immutability of being, the
%   immutability of choice by divine power; yet mutability in place
%   remains in them.
solutio(st(i, 9, 2), 2, distinguo(pervenit_ad_finem, sensus(quantum_ad_electionem), sensus(quantum_ad_locum))).
%   Ad 3: forms are called invariable because they cannot be the subject
%   of variation; but they are subject to variation, as the subject
%   varies according to them.
solutio(st(i, 9, 2), 3, distinguo(formae_invariabiles, sensus(ut_subiectum_variationis), sensus(inquantum_subiectum_secundum_eas_variatur))).

st_cite(materia_in_moto, 'Philosophus, II Metaph.: materia est in omni eo quod movetur',
        'the Philosopher, Metaph. ii: matter is in everything which is moved').
st_cite(angeli_sine_materia, 'Angeli et animae non habent materiam', 'angels and souls have no matter').
st_cite(pervenit_ad_finem, 'quod iam pervenit ad ultimum finem, non movetur', 'what has already attained its last end is not moved').
st_cite(beati, 'quaedam creaturae iam pervenerunt ad ultimum finem, sicut omnes beati',
        'some creatures have already attained to their last end, as all the blessed').
st_cite(mutabile_variabile, 'omne quod est mutabile, est variabile', 'everything mutable is variable').
st_cite(formae_invariabiles, 'Liber sex principiorum: forma est simplici et invariabili essentia consistens',
        'De Sex Principiis: form is essence consisting of the simple and invariable').
st_cite(ex_nihilo_mutabilia, 'Augustinus, De natura boni: solus Deus immutabilis est; quae autem fecit, quia ex nihilo sunt, mutabilia sunt',
        'Augustine, De Nat. Boni: God alone is immutable; whatever things He has made, being from nothing, are mutable').
st_cite(in_potentia_creatoris, 'sicut in potentia creatoris fuit ut res essent, ita in potentia creatoris est, postquam sunt, ut non sint',
        'as it was in the Creator\'s power to produce things before they existed, so is it in His power when they exist to bring them to nothing').
st_cite(potentia_in_ipso, 'in omni creatura est potentia ad mutationem, vel secundum esse, vel secundum locum, vel secundum ordinem ad finem',
        'in every creature there is a potentiality to change, as to being, or place, or order to an end').
