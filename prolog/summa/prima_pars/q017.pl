/*  summa/prima_pars/q017.pl -- I q.17, De falsitate: the arguments of
    the four articles.

    "Necesse est ut ibi prius quaeratur falsitas, ubi primo veritas
    invenitur, hoc est in intellectu" (a.1).  Natural things are not
    false by relation to the divine intellect, on which they depend,
    but only in a certain respect, by relation to ours.  Sense can be
    false about common and accidental sensibles (a.2); the intellect is
    false in composing and dividing, not about what a thing is (a.3).
    The true and the false are contraries (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum falsitas sit in rebus.

conclusio(st(i, 17, 1), prop(e, natural_thing, false_by_relation_to_the_divine_intellect)).
conclusio(st(i, 17, 1), prop(a, natural_thing, false_by_relation_to_our_intellect)).

ratio(st(i, 17, 1), obj(1),
      [ falsum_non_uspiam - prop(e, natural_thing, false_by_relation_to_our_intellect) ],
      prop(e, natural_thing, false_by_relation_to_our_intellect)).
ratio(st(i, 17, 1), obj(2),
      [ falsum_a_fallendo - prop(a, false_by_relation_to_our_intellect, deceiving),
        res_non_fallunt - prop(e, natural_thing, deceiving) ],
      prop(e, natural_thing, false_by_relation_to_our_intellect)).
ratio(st(i, 17, 1), obj(3),
      [ supra(st(i, 16, 1)) - prop(a, natural_thing, true_by_relation_to_the_divine_intellect),
        absque_falsitate - prop(e, true_by_relation_to_the_divine_intellect, false_by_relation_to_our_intellect) ],
      prop(e, natural_thing, false_by_relation_to_our_intellect)).
ratio(st(i, 17, 1), sed_contra,
      [ verum_corpus_falsa_unitas - prop(a, natural_thing, false_by_relation_to_our_intellect) ],
      prop(a, natural_thing, false_by_relation_to_our_intellect)).
%   Whatever happens in things proceeds from the ordering of the divine
%   intellect, so natural things cannot be false by relation to it
%   (except voluntary agents, who can withdraw from it: sin).
ratio(st(i, 17, 1), respondeo(1),
      [ ex_ordinatione_divini_intellectus - prop(a, natural_thing, dependent_on_the_divine_ordering),
        non_falsa_simpliciter - prop(e, dependent_on_the_divine_ordering, false_by_relation_to_the_divine_intellect) ],
      prop(e, natural_thing, false_by_relation_to_the_divine_intellect)).
%   By relation to our intellect, to which they are related
%   accidentally, they can be called false in a certain respect: as
%   signified by a false statement, so any thing is false as to what
%   does not belong to it (the tragedian a false Hector); and as cause,
%   when its outward likeness is apt to make a false opinion.
ratio(st(i, 17, 1), respondeo(2),
      [ secundum_rationem_significati - prop(a, natural_thing, false_as_to_what_does_not_belong_to_it),
        falsa_secundum_quid - prop(a, false_as_to_what_does_not_belong_to_it, false_by_relation_to_our_intellect) ],
      prop(a, natural_thing, false_by_relation_to_our_intellect)).

%   Ad 1: a thing is true according to what it is, false according to
%   what it is not.
solutio(st(i, 17, 1), 1, distinguo(falsum_non_uspiam, sensus(secundum_id_quod_est), sensus(secundum_id_quod_non_est))).
%   Ad 2: things do not deceive of themselves, but accidentally, giving
%   occasion of falsity by the likeness they bear.
solutio(st(i, 17, 1), 2, distinguo(res_non_fallunt, sensus(per_se_fallere), sensus(per_accidens_fallere))).
%   Ad 3: things are not called false by relation to the divine
%   intellect, which would be false simply, but to ours.
solutio(st(i, 17, 1), 3, distinguo(absque_falsitate, sensus(ad_intellectum_divinum), sensus(ad_intellectum_nostrum))).

st_cite(falsum_non_uspiam, 'Augustinus, in libro Soliloq.: si verum est id quod est, falsum non esse uspiam concludetur, quovis repugnante',
        'Augustine says (Soliloq. ii): if the true is that which is, it will be concluded that the false exists nowhere, whatever reason may appear to the contrary').
st_cite(falsum_a_fallendo, 'falsum dicitur a fallendo', 'false is derived from deceiving').
st_cite(res_non_fallunt, 'res non fallunt, ut dicit Augustinus in libro de Vera Relig., quia non ostendunt aliud quam suam speciem', 'things do not deceive, as Augustine says (De Vera Relig. xxxiii), for they show nothing but their own species').
st_cite(absque_falsitate, 'verum dicitur in rebus per comparationem ad intellectum divinum; quaelibet res, inquantum est, imitatur Deum; ergo quaelibet res vera est, absque falsitate',
        'the true is said to exist in things by conformity to the divine intellect; but everything, in so far as it exists, imitates God; therefore everything is true without admixture of falsity').
st_cite(verum_corpus_falsa_unitas, 'Augustinus, in libro de Vera Relig.: omne corpus est verum corpus et falsa unitas, quia imitatur unitatem, et non est unitas; ergo in omnibus rebus est falsitas',
        'Augustine says (De Vera Relig. xxxiv): every body is a true body and a false unity: for it imitates unity without being unity; so falsity exists in all things').
st_cite(ex_ordinatione_divini_intellectus, 'quidquid in rebus accidit, ex ordinatione divini intellectus procedit', 'whatever takes place in things proceeds from the ordinance of the divine intellect').
st_cite(non_falsa_simpliciter, 'in rebus dependentibus a Deo, falsitas inveniri non potest per comparationem ad intellectum divinum', 'in things dependent on God, falsity cannot be found in so far as they are compared with the divine intellect').
st_cite(secundum_rationem_significati, 'secundum rationem significati, quaelibet res potest dici esse falsa, quantum ad id quod ei non inest; sicut tragoedus est falsus Hector',
        'in the order of the thing signified, anything can be said to be false as regards what is not in it; as a tragedian is a false Hector').
st_cite(falsa_secundum_quid, 'per ordinem ad intellectum nostrum, ad quem comparantur res naturales per accidens, possunt dici falsae, non simpliciter, sed secundum quid',
        'in relation to our intellect, to which natural things are compared accidentally, they can be called false, not absolutely, but relatively').

%   ================================================================
%   a.2  Utrum in sensu sit falsitas.

conclusio(st(i, 17, 2), prop(a, sense_power, capable_of_false_apprehension)).

ratio(st(i, 17, 2), obj(1),
      [ ita_nuntiant - prop(a, sense_power, reporting_as_it_is_affected),
        non_fallimur - prop(e, reporting_as_it_is_affected, capable_of_false_apprehension) ],
      prop(e, sense_power, capable_of_false_apprehension)).
ratio(st(i, 17, 2), obj(2),
      [ non_propria_sensui - prop(e, sense_power, capable_of_false_apprehension) ],
      prop(e, sense_power, capable_of_false_apprehension)).
ratio(st(i, 17, 2), obj(3),
      [ in_complexis_solum - prop(a, capable_of_false_apprehension, knowing_by_composition),
        sensus_non_componit - prop(e, sense_power, knowing_by_composition) ],
      prop(e, sense_power, capable_of_false_apprehension)).
ratio(st(i, 17, 2), sed_contra,
      [ similitudine_lenocinante - prop(a, sense_power, capable_of_false_apprehension) ],
      prop(a, sense_power, capable_of_false_apprehension)).
%   Falsity is in sense as truth is: in that it apprehends things
%   otherwise than they are.  About common and accidental sensibles
%   there can be false judgment even in a sense rightly disposed.
ratio(st(i, 17, 2), respondeo,
      [ de_sensibilibus_communibus - prop(a, sense_power, judging_common_and_accidental_sensibles),
        falsum_iudicium - prop(a, judging_common_and_accidental_sensibles, capable_of_false_apprehension) ],
      prop(a, sense_power, capable_of_false_apprehension)).

%   Ad 1: we are not deceived about the sensing itself, but about the
%   thing.
solutio(st(i, 17, 2), 1, distinguo(non_fallimur, sensus(circa_ipsum_sentire), sensus(circa_rem))).
%   Ad 2: falsity is not proper to sense because it is not deceived
%   about its proper object.
solutio(st(i, 17, 2), 2, distinguo(non_propria_sensui, sensus(circa_proprium_obiectum), sensus(circa_sensibilia_communia))).
%   Ad 3: the argument shows only that falsity is not in sense as in
%   what knows the true and the false.
solutio(st(i, 17, 2), 3, distinguo(in_complexis_solum, sensus(falsitas_ut_cognita), sensus(falsitas_in_apprehensione))).

st_cite(ita_nuntiant, 'Augustinus, in libro de Vera Relig.: si omnes corporis sensus ita nuntiant ut afficiuntur, quid ab eis amplius exigere debemus, ignoro',
        'Augustine says (De Vera Relig. xxxiii): if all the bodily senses report as they are affected, I do not know what more we can require from them').
st_cite(non_fallimur, 'et sic videtur quod ex sensibus non fallamur; et sic falsitas in sensu non est', 'so it seems that we are not deceived by the senses; and thus falsity is not in them').
st_cite(non_propria_sensui, 'Philosophus dicit, in IV Metaphys., quod falsitas non est propria sensui, sed phantasiae', 'the Philosopher says (Metaph. iv) that falsity is not proper to the senses, but to the imagination').
st_cite(in_complexis_solum, 'in incomplexis non est verum nec falsum, sed solum in complexis', 'in non-complex things there is neither true nor false, but only in complex things').
st_cite(sensus_non_componit, 'componere et dividere non pertinet ad sensum', 'affirmation and negation do not belong to the senses').
st_cite(similitudine_lenocinante, 'Augustinus, in libro Soliloq.: apparet nos in omnibus sensibus similitudine lenocinante falli', 'Augustine says (Soliloq. ii): it appears that we are entrapped by the senses by a deceiving likeness').
st_cite(de_sensibilibus_communibus, 'de sensibilibus communibus et per accidens potest esse falsum iudicium etiam in sensu recte disposito', 'about common and accidental sensibles there can be a false judgment even in a properly disposed sense').
st_cite(falsum_iudicium, 'contingit falsitatem esse in sensu, ex hoc quod apprehendit vel iudicat res aliter quam sint', 'falsity may exist in sense through its apprehending or judging things to be otherwise than they really are').

%   ================================================================
%   a.3  Utrum falsitas sit in intellectu.

conclusio(st(i, 17, 3), prop(a, intellect_composing_and_dividing, capable_of_false_apprehension)).
conclusio(st(i, 17, 3), prop(e, intellect_knowing_quiddity, capable_of_false_apprehension)).

ratio(st(i, 17, 3), obj(1),
      [ qui_fallitur_non_intelligit - prop(e, intellect_composing_and_dividing, capable_of_false_apprehension) ],
      prop(e, intellect_composing_and_dividing, capable_of_false_apprehension)).
ratio(st(i, 17, 3), obj(2),
      [ intellectus_semper_rectus - prop(a, intellect, always_right),
        rectum_non_falsum - prop(e, always_right, capable_of_false_apprehension),
        subintellecta - prop(a, intellect_composing_and_dividing, intellect) ],
      prop(e, intellect_composing_and_dividing, capable_of_false_apprehension)).
ratio(st(i, 17, 3), sed_contra,
      [ ubi_compositio - prop(a, intellect_composing_and_dividing, capable_of_false_apprehension) ],
      prop(a, intellect_composing_and_dividing, capable_of_false_apprehension)).
%   As sense is informed directly by the likeness of its proper
%   sensibles, the intellect is informed by the likeness of the
%   quiddity, and is not deceived about it; but it can be deceived in
%   composing and dividing, attributing to a thing what does not follow
%   from it or is opposed to it.
ratio(st(i, 17, 3), respondeo(1),
      [ attribuit_quod_non_consequitur - prop(a, intellect_composing_and_dividing, able_to_attribute_what_does_not_follow),
        potest_decipi - prop(a, able_to_attribute_what_does_not_follow, capable_of_false_apprehension) ],
      prop(a, intellect_composing_and_dividing, capable_of_false_apprehension)).
ratio(st(i, 17, 3), respondeo(2),
      [ informatur_similitudine_quidditatis - prop(a, intellect_knowing_quiddity, informed_by_the_likeness_of_its_proper_object),
        circa_quod_quid_est_non_decipitur - prop(e, informed_by_the_likeness_of_its_proper_object, capable_of_false_apprehension) ],
      prop(e, intellect_knowing_quiddity, capable_of_false_apprehension)).

%   Ad 1: we properly understand when, reducing a thing to what it is,
%   we judge of it, as in demonstrations; not that no operation of the
%   intellect is ever deceived.
solutio(st(i, 17, 3), 1, distinguo(qui_fallitur_non_intelligit, sensus(proprie_intelligendo), sensus(in_omni_operatione_intellectus))).
%   Ad 2: the intellect is always right as it is of first principles.
solutio(st(i, 17, 3), 2, distinguo(intellectus_semper_rectus, sensus(intellectus_principiorum), sensus(intellectus_componens))).

st_cite(qui_fallitur_non_intelligit, 'Augustinus, in libro Octoginta trium Quaest.: omnis qui fallitur, id in quo fallitur, non intelligit; ergo in intellectu non est falsitas',
        'Augustine says (Qq. 83): everyone who is deceived, understands not that in which he is deceived; therefore falsity is not in the intellect').
st_cite(intellectus_semper_rectus, 'Philosophus dicit, in III de Anima, quod intellectus semper est rectus', 'the Philosopher says (De Anima iii) that the intellect is always right').
st_cite(rectum_non_falsum, '(implicitum:) quod semper est rectum, falsum non est; non ergo in intellectu est falsitas', '(implied:) what is always right is never false; therefore there is no falsity in the intellect').
st_cite(ubi_compositio, 'dicitur in III de Anima, quod ubi compositio intellectuum est, ibi verum et falsum est', 'it is said in De Anima iii that where there is composition of objects understood, there is truth and falsehood').
st_cite(attribuit_quod_non_consequitur, 'in componendo vero vel dividendo potest decipi, dum attribuit rei cuius quidditatem intelligit, aliquid quod eam non consequitur, vel quod ei opponitur',
        'in affirming and denying it may be deceived, by attributing to the thing of which it understands the essence something which is not consequent upon it, or is opposed to it').
st_cite(potest_decipi, 'falsitas intellectus per se solum circa compositionem intellectus est', 'falsity of the intellect is essentially only in the composition of the intellect').
st_cite(informatur_similitudine_quidditatis, 'sicut sensus informatur directe similitudine propriorum sensibilium, ita intellectus informatur similitudine quidditatis rei', 'as the sense is directly informed by the likeness of its proper objects, so is the intellect by the likeness of the essence of a thing').
st_cite(circa_quod_quid_est_non_decipitur, 'unde circa quod quid est intellectus non decipitur, sicut neque sensus circa sensibilia propria', 'hence the intellect is not deceived about the essence of a thing, as neither is the sense about its proper object').

%   ================================================================
%   a.4  Utrum verum et falsum sint contraria.

conclusio(st(i, 17, 4), prop(a, false, contrary_to_the_true)).

ratio(st(i, 17, 4), obj(1),
      [ sicut_quod_est_et_non_est - prop(a, false, opposed_as_non_being_to_being),
        non_ut_contraria - prop(e, opposed_as_non_being_to_being, contrary_to_the_true) ],
      prop(e, false, contrary_to_the_true)).
ratio(st(i, 17, 4), obj(2),
      [ falsum_in_vero - prop(a, false, founded_on_the_true),
        unum_contrariorum_non_in_alio - prop(e, founded_on_the_true, contrary_to_the_true) ],
      prop(e, false, contrary_to_the_true)).
ratio(st(i, 17, 4), obj(3),
      [ idola_mendacia - prop(a, false, opposed_to_the_divine_truth),
        nihil_deo_contrarium - prop(e, opposed_to_the_divine_truth, contrary_to_the_true) ],
      prop(e, false, contrary_to_the_true)).
ratio(st(i, 17, 4), sed_contra,
      [ falsa_opinio_verae_contraria - prop(a, false, contrary_to_the_true) ],
      prop(a, false, contrary_to_the_true)).
%   Negation posits nothing and determines no subject; privation
%   determines a subject; a contrary posits something and determines a
%   subject.  The false posits something: an acceptance not equated to
%   the thing, as the true posits one equated to it.
ratio(st(i, 17, 4), respondeo,
      [ falsum_aliquid_ponit - prop(a, false, positing_an_unadequated_acceptance),
        contrarium_ponit - prop(a, positing_an_unadequated_acceptance, contrary_to_the_true) ],
      prop(a, false, contrary_to_the_true)).

%   Ad 1: what is in things is the truth of the thing; the true of the
%   intellect is what is as apprehended, and to apprehend being and
%   non-being is contrary.
solutio(st(i, 17, 4), 1, distinguo(sicut_quod_est_et_non_est, sensus(de_veritate_rei), sensus(de_veritate_intellectus))).
%   Ad 2: the false is founded, not on the true contrary to it, but on
%   that which underlies it, as evil on some good.
solutio(st(i, 17, 4), 2, distinguo(falsum_in_vero, sensus(in_subiecto), sensus(in_vero_sibi_contrario))).
%   Ad 3: nothing is contrary to God as considered in Himself; but in
%   our apprehension a false opinion of Him is contrary to the true.
solutio(st(i, 17, 4), 3, distinguo(nihil_deo_contrarium, sensus(deus_in_se_consideratus), sensus(in_apprehensione_nostra))).

st_cite(sicut_quod_est_et_non_est, 'verum et falsum opponuntur sicut quod est et quod non est, nam verum est id quod est, ut dicit Augustinus', 'true and false are opposed, as that which is to that which is not; for the true, as Augustine says, is that which is').
st_cite(non_ut_contraria, 'quod est et quod non est, non opponuntur ut contraria', 'that which is and that which is not are not opposed as contraries').
st_cite(falsum_in_vero, 'falsum est in vero, quia, sicut dicit Augustinus in libro Soliloq., tragoedus non esset falsus Hector, si non esset verus tragoedus', 'the false is in the true, because, as Augustine says (Soliloq. ii), a tragedian would not be a false Hector, if he were not a true tragedian').
st_cite(unum_contrariorum_non_in_alio, 'unum contrariorum non est in alio', 'one of two contraries is not in the other').
st_cite(idola_mendacia, 'Deo opponitur falsitas, nam idolum in Scriptura mendacium nominatur, Ierem. VIII, apprehenderunt mendacium; Glossa, idest idola', 'falsity is opposed to God, for an idol is called in Scripture a lie (Jer. 8:5): they have laid hold on lying, that is, an idol, as the gloss says').
st_cite(nihil_deo_contrarium, 'in Deo non est contrarietas aliqua, nihil enim divinae substantiae est contrarium, ut dicit Augustinus, XII de Civit. Dei', 'in God there is no contrariety, for nothing is contrary to the divine substance, as Augustine says (De Civ. Dei xii)').
st_cite(falsa_opinio_verae_contraria, 'Philosophus, in II Periherm., ponit falsam opinionem verae contrariam', 'the Philosopher (Peri Herm. ii) makes a false opinion contrary to a true one').
st_cite(falsum_aliquid_ponit, 'falsum aliquid ponit; est enim falsum ex eo quod dicitur vel videtur aliquid esse quod non est, vel non esse quod est; sicut verum ponit acceptionem adaequatam rei, ita falsum acceptionem rei non adaequatam',
        'falsehood asserts something; for it is false when something is said or seems to be that is not, or not to be that is; as truth implies an adequate apprehension of a thing, so falsehood implies the contrary').
st_cite(contrarium_ponit, 'contrarium et aliquid ponit, et subiectum determinat; unde manifestum est quod verum et falsum sunt contraria', 'a contrary both posits something and determines its subject; hence it is clear that true and false are contraries').
