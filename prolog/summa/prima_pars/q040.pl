/*  summa/prima_pars/q040.pl -- I q.40, De personis in comparatione ad
    relationes sive proprietates: the arguments of the four articles.

    A relation in God, as a thing, is the essence, and the essence is
    the same as the person: so the relation is the same as the person,
    and yet, signified as a form, is said to be in the person (a.1).
    The persons agree in the essence, and in a divine person there is
    nothing else to understand but essence and relation: so they are
    distinguished, and constituted, by the relations, which are the
    subsisting persons themselves (a.2).  The personal properties are
    not understood to come to pre-existing hypostases, but bring their
    supposits with them: so, abstracting them by the intellect, the
    hypostases do not remain (a.3).  The Father's personal property, as
    a relation, presupposes the notional act; as constitutive of the
    person it is understood before it, as the person acting before the
    action (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum relatio sit idem quod persona.

conclusio(st(i, 40, 1), prop(a, relatio_in_divinis, the_same_in_reality_as_a_divine_person)).

ratio(st(i, 40, 1), obj(1),
      [ multiplicato_uno_multiplicatur_aliud - prop(a, the_same_in_reality_as_a_divine_person, multiplied_as_the_persons_are_multiplied),
        plures_relationes_in_una_persona - prop(e, relatio_in_divinis, multiplied_as_the_persons_are_multiplied) ],
      prop(e, relatio_in_divinis, the_same_in_reality_as_a_divine_person)).
ratio(st(i, 40, 1), obj(2),
      [ nihil_est_in_seipso - prop(e, the_same_in_reality_as_a_divine_person, in_a_divine_person),
        relatio_est_in_persona - prop(a, relatio_in_divinis, in_a_divine_person) ],
      prop(e, relatio_in_divinis, the_same_in_reality_as_a_divine_person)).
ratio(st(i, 40, 1), obj(3),
      [ quidquid_de_uno_et_de_alio - prop(a, the_same_in_reality_as_a_divine_person, such_that_whatever_is_predicated_of_the_person_is_predicated_of_it),
        paternitas_non_generans - prop(e, relatio_in_divinis, such_that_whatever_is_predicated_of_the_person_is_predicated_of_it) ],
      prop(e, relatio_in_divinis, the_same_in_reality_as_a_divine_person)).
ratio(st(i, 40, 1), sed_contra,
      [ pater_paternitate_pater - prop(a, relatio_in_divinis, that_by_which_a_divine_person_is_what_it_is),
        non_differt_quod_est_et_quo_est - prop(a, that_by_which_a_divine_person_is_what_it_is, the_same_in_reality_as_a_divine_person) ],
      prop(a, relatio_in_divinis, the_same_in_reality_as_a_divine_person)).
%   A relation, as a thing in God, is the essence itself; the essence
%   is the same as the person; so the relation is the same as the
%   person.  Yet the properties, signified in the abstract as forms of
%   the persons, are said to be in the persons, as the essence is in
%   God, which yet is God.
ratio(st(i, 40, 1), respondeo,
      [ relatio_est_ipsa_essentia - prop(a, relatio_in_divinis, the_same_in_reality_as_the_divine_essence),
        essentia_idem_quod_persona - prop(a, the_same_in_reality_as_the_divine_essence, the_same_in_reality_as_a_divine_person) ],
      prop(a, relatio_in_divinis, the_same_in_reality_as_a_divine_person)).

%   Ad 1: person and property are the same in reality but differ in
%   reason, so the one need not be multiplied with the other.
solutio(st(i, 40, 1), 1, distinguo(multiplicato_uno_multiplicatur_aliud, sensus(de_his_quae_sunt_idem_re_et_ratione), sensus(de_his_quae_sunt_idem_re_sed_differunt_secundum_intelligentiae_rationem))).
%   Ad 2: the properties are in the essence by way of identity only;
%   in the persons they are by way of identity, yet in the mode of
%   signifying as a form in its supposit.
solutio(st(i, 40, 1), 2, distinguo(nihil_est_in_seipso, sensus(de_eo_quod_est_in_alio_ut_res_in_re_alia), sensus(de_eo_quod_est_in_alio_secundum_modum_significandi_sicut_forma_in_supposito))).
%   Ad 3: notional verbs signify acts, which are of supposits; the
%   properties are signified not as supposits but as their forms; so
%   the mode of signifying forbids them to be predicated of the
%   properties.
solutio(st(i, 40, 1), 3, distinguo(quidquid_de_uno_et_de_alio, sensus(de_his_quae_sunt_idem_re_et_modo_significandi), sensus(de_his_quae_sunt_idem_re_sed_diverso_modo_significantur))).

st_cite(multiplicato_uno_multiplicatur_aliud, 'quaecumque enim sunt idem, multiplicato uno eorum, multiplicatur et aliud', 'of such things as are identical, if one is multiplied the other is multiplied').
st_cite(plures_relationes_in_una_persona, 'sed contingit in una persona esse plures relationes, sicut in persona patris est paternitas et communis spiratio, et iterum unam relationem in duabus personis esse, sicut communis spiratio est in patre et filio; ergo relatio non est idem quod persona', 'but in one person there may be several relations; as in the person of the Father there is paternity and common spiration; and again one relation may exist in two persons, as common spiration in the Father and in the Son; therefore relation is not the same as person').
st_cite(nihil_est_in_seipso, 'nihil est in seipso, secundum philosophum, in IV Physic.', 'according to the Philosopher (Phys. iv), nothing is contained by itself').
st_cite(relatio_est_in_persona, 'sed relatio est in persona; nec potest dici quod ratione identitatis, quia sic esset etiam in essentia; ergo relatio sive proprietas et persona non sunt idem in divinis', 'but relation is in the person; nor can it be said that this occurs because they are identical, for otherwise relation would be also in the essence; therefore relation, or property, and person are not the same in God').
st_cite(quidquid_de_uno_et_de_alio, 'quaecumque sunt idem, ita se habent, quod quidquid praedicatur de uno, praedicatur et de alio', 'when several things are identical, what is predicated of one is predicated of the others').
st_cite(paternitas_non_generans, 'non autem quidquid praedicatur de persona, praedicatur de proprietate; dicimus enim quod pater generat, sed non dicimus quod paternitas sit generans; ergo proprietas non est idem quod persona in divinis', 'but all that is predicated of a person is not predicated of His property; for we say that the Father begets; but not that the paternity is begetting; therefore property is not the same as person in God').
st_cite(pater_paternitate_pater, 'sed pater paternitate est pater; ergo pater idem est quod paternitas; et eadem ratione aliae proprietates idem sunt cum personis', 'but the Father is Father by paternity; therefore Father is the same as paternity; in the same way, the other properties are the same as the persons').
st_cite(non_differt_quod_est_et_quo_est, 'in divinis non differt quod est et quo est, ut habetur a Boetio in libro de Hebd.', 'in God what is and whereby it is are the same, according to Boethius (De Hebdom.)').
st_cite(relatio_est_ipsa_essentia, 'sed quia relatio, secundum quod est quaedam res in divinis, est ipsa essentia', 'but since relation, considered as really existing in God, is the divine essence itself').
st_cite(essentia_idem_quod_persona, 'essentia autem idem est quod persona, ut ex dictis patet; oportet quod relatio sit idem quod persona', 'and the essence is the same as person, as appears from what was said above, relation must necessarily be the same as person').

%   ================================================================
%   a.2  Utrum personae distinguantur per relationes.

conclusio(st(i, 40, 2), prop(a, relationes_personales, distinguishing_and_constituting_the_divine_persons)).

ratio(st(i, 40, 2), obj(1),
      [ personae_maxime_simplices - prop(a, tres_personae, most_simple),
        simplicia_seipsis_distinguuntur - if(prop(a, tres_personae, most_simple), prop(e, relationes_personales, distinguishing_and_constituting_the_divine_persons)) ],
      prop(e, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
ratio(st(i, 40, 2), obj(2),
      [ forma_distinguitur_secundum_genus - prop(a, distinguishing_and_constituting_the_divine_persons, in_the_genus_of_substance),
        relatio_non_in_genere_substantiae - prop(e, relationes_personales, in_the_genus_of_substance) ],
      prop(e, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
ratio(st(i, 40, 2), obj(3),
      [ prima_distinctio_per_absolutum - prop(a, distinguishing_and_constituting_the_divine_persons, something_absolute),
        relatio_non_absolutum - prop(e, relationes_personales, something_absolute) ],
      prop(e, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
ratio(st(i, 40, 2), obj(4),
      [ praesupponens_non_primum - prop(e, presupposing_distinction, distinguishing_and_constituting_the_divine_persons),
        relatio_praesupponit_distinctionem - prop(a, relationes_personales, presupposing_distinction) ],
      prop(e, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
ratio(st(i, 40, 2), sed_contra,
      [ sola_relatio_multiplicat - prop(a, relationes_personales, that_which_alone_multiplies_the_trinity),
        multiplicat_implicitum - prop(a, that_which_alone_multiplies_the_trinity, distinguishing_and_constituting_the_divine_persons) ],
      prop(a, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
%   Things distinct must be understood distinct by something intrinsic
%   to each; origin is signified not as intrinsic but as a way; in a
%   divine person there is nothing to understand but essence and
%   relation, and in the essence they agree: so they are distinguished
%   by the relations, which, being the subsisting persons themselves,
%   also constitute them.
ratio(st(i, 40, 2), respondeo,
      [ in_persona_essentia_et_relatio - prop(a, relationes_personales, intrinsic_to_the_persons_and_not_common_to_them),
        per_aliquid_intrinsecum - prop(a, intrinsic_to_the_persons_and_not_common_to_them, distinguishing_and_constituting_the_divine_persons) ],
      prop(a, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
%   Ad 1: the persons are the subsisting relations themselves; so it is
%   not against their simplicity that they are distinguished by the
%   relations.
ratio(st(i, 40, 2), ad(1),
      [ personae_sunt_relationes_subsistentes - prop(a, relationes_personales, the_divine_persons_themselves_as_subsisting),
        non_repugnat_simplicitati - prop(a, the_divine_persons_themselves_as_subsisting, distinguishing_and_constituting_the_divine_persons) ],
      prop(a, relationes_personales, distinguishing_and_constituting_the_divine_persons)).
%   Ad 3: the prior a distinction, the nearer it is to unity, and so
%   the least; the persons are distinguished by what distinguishes
%   least, relation.
ratio(st(i, 40, 2), ad(3),
      [ distinctio_minima - prop(a, relationes_personales, that_which_distinguishes_least),
        minimum_non_absolutum - prop(e, that_which_distinguishes_least, something_absolute) ],
      prop(e, relationes_personales, something_absolute)).

solutio(st(i, 40, 2), 1, nego(simplicia_seipsis_distinguuntur)).
%   Ad 2: the divine persons are distinguished not in the being in
%   which they subsist, nor in anything absolute, but only in what is
%   said relatively.
solutio(st(i, 40, 2), 2, distinguo(forma_distinguitur_secundum_genus, sensus(de_distinctione_in_esse_in_quo_subsistunt), sensus(de_distinctione_secundum_id_quod_ad_aliquid_dicuntur))).
solutio(st(i, 40, 2), 3, nego(prima_distinctio_per_absolutum)).
%   Ad 4: relation presupposes the distinction of supposits when it is
%   an accident; subsistent, it brings the distinction with it.
solutio(st(i, 40, 2), 4, distinguo(relatio_praesupponit_distinctionem, sensus(quando_relatio_est_accidens), sensus(si_relatio_sit_subsistens))).

st_cite(personae_maxime_simplices, 'sed personae divinae sunt maxime simplices', 'but the divine persons are supremely simple').
st_cite(simplicia_seipsis_distinguuntur, 'simplicia enim seipsis distinguuntur; ... ergo distinguuntur seipsis, et non relationibus', 'simple things are distinct by themselves; ... therefore they are distinguished by themselves, and not by the relation').
st_cite(forma_distinguitur_secundum_genus, 'nulla forma distinguitur nisi secundum suum genus, non enim album a nigro distinguitur nisi secundum qualitatem; sed hypostasis significat individuum in genere substantiae', 'a form is distinguished only in relation to its genus; for white is distinguished from black only by quality; but hypostasis signifies an individual in the genus of substance').
st_cite(relatio_non_in_genere_substantiae, '(implicitum:) relatio non est in genere substantiae; non ergo relationibus hypostases distingui possint', '(implicit:) relation is not in the genus of substance; therefore the hypostases cannot be distinguished by relations').
st_cite(prima_distinctio_per_absolutum, 'absolutum est prius quam relativum; sed prima distinctio est distinctio divinarum personarum', 'what is absolute comes before what is relative; but the distinction of the divine persons is the primary distinction').
st_cite(relatio_non_absolutum, '(implicitum:) relatio non est aliquid absolutum; ergo divinae personae non distinguuntur relationibus', '(implicit:) relation is not something absolute; therefore the divine persons are not distinguished by the relations').
st_cite(praesupponens_non_primum, 'id quod praesupponit distinctionem, non potest esse primum distinctionis principium', 'that which presupposes distinction cannot be the first principle of distinction').
st_cite(relatio_praesupponit_distinctionem, 'sed relatio praesupponit distinctionem, cum in eius definitione ponatur, esse enim relativi est ad aliud se habere; ergo primum principium distinctivum in divinis non potest esse relatio', 'but relation presupposes distinction, which comes into its definition; for a relation is essentially what is towards another; therefore the first distinctive principle in God cannot be relation').
st_cite(sola_relatio_multiplicat, 'Boetius dicit, in libro de Trin., quod sola relatio multiplicat Trinitatem divinarum personarum', 'Boethius says (De Trin.): relation alone multiplies the Trinity of the divine persons').
st_cite(multiplicat_implicitum, '(implicitum:) quod solum multiplicat Trinitatem personarum, distinguit personas', '(implicit:) what alone multiplies the Trinity of the persons distinguishes the persons').
st_cite(in_persona_essentia_et_relatio, 'in persona autem divina non est aliud intelligere nisi essentiam et relationem sive proprietatem; unde, cum in essentia conveniant, relinquitur quod per relationes personae ab invicem distinguantur', 'but in a divine person there is nothing to consider but the essence, and relation or property; hence, since the persons agree in essence, it follows that the persons are distinguished from each other by the relations').
st_cite(per_aliquid_intrinsecum, 'ad hoc quod aliqua duo distincta intelligantur, necesse est eorum distinctionem intelligi per aliquid intrinsecum utrique; ... sic autem relationes vel proprietates distinguunt vel constituunt hypostases vel personas, inquantum sunt ipsae personae subsistentes', 'for two things to be understood as distinct, their distinction must be understood as resulting from something intrinsic to both; ... and thus the relations or properties distinguish or constitute the hypostases or persons, inasmuch as they are themselves the subsisting persons').
st_cite(personae_sunt_relationes_subsistentes, 'personae sunt ipsae relationes subsistentes', 'the persons are the subsisting relations themselves').
st_cite(non_repugnat_simplicitati, 'unde non repugnat simplicitati divinarum personarum, quod relationibus distinguantur', 'hence it is not against the simplicity of the divine persons for them to be distinguished by the relations').
st_cite(distinctio_minima, 'quanto distinctio prior est, tanto propinquior est unitati; et ideo debet esse minima; et ideo distinctio personarum non debet esse nisi per id quod minimum distinguit, scilicet per relationem', 'the more prior a distinction is, the nearer it approaches to unity; and so it must be the least possible distinction; so the distinction of the persons must be by that which distinguishes the least possible; and this is by relation').
st_cite(minimum_non_absolutum, '(implicitum:) quod minimum distinguit, non est aliquid absolutum', '(implicit:) what distinguishes the least is not something absolute').

%   ================================================================
%   a.3  Utrum, abstractis per intellectum relationibus a personis,
%   remaneant hypostases.

conclusio(st(i, 40, 3), prop(e, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)).

ratio(st(i, 40, 3), obj(1),
      [ id_ad_quod_ex_additione - prop(a, that_to_which_something_is_added, remaining_in_the_intellect),
        persona_ex_additione_ad_hypostasim - prop(a, hypostasis_remota_proprietate_personali, that_to_which_something_is_added) ],
      prop(a, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)).
ratio(st(i, 40, 3), obj(2),
      [ si_paternitate_esset_aliquis - if(prop(a, paternitas, that_by_which_the_father_is_someone), prop(e, filius, someone)),
        filius_est_aliquis - prop(a, filius, someone) ],
      prop(e, paternitas, that_by_which_the_father_is_someone)).
ratio(st(i, 40, 3), obj(3),
      [ etsi_filium_non_genuisset - prop(a, hypostasis_patris_remota_paternitate, remaining_as_unbegotten),
        ergo_remanet_hypostasis - if(prop(a, hypostasis_patris_remota_paternitate, remaining_as_unbegotten), prop(a, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)) ],
      prop(a, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)).
ratio(st(i, 40, 3), sed_contra,
      [ nihil_habet_filius_nisi_natum - prop(a, hypostasis_remota_proprietate_personali, deprived_of_that_by_which_the_person_has_all_it_has),
        hilarius_implicitum - prop(e, deprived_of_that_by_which_the_person_has_all_it_has, remaining_in_the_intellect) ],
      prop(e, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)).
%   In the abstraction of the universal from the particular, the
%   common essence remains, not the hypostasis; in the abstraction of
%   form from matter, removing a non-personal property the hypostasis
%   remains, but removing a personal property it is taken away; for the
%   personal properties do not come to pre-existing hypostases, but
%   bring their supposits with them, being the subsisting persons.
ratio(st(i, 40, 3), respondeo,
      [ relatio_constituit_hypostases - prop(a, hypostasis_remota_proprietate_personali, a_hypostasis_whose_constituting_relation_is_removed),
        ferunt_secum_supposita - prop(e, a_hypostasis_whose_constituting_relation_is_removed, remaining_in_the_intellect) ],
      prop(e, hypostasis_remota_proprietate_personali, remaining_in_the_intellect)).
%   Ad 1: person adds to hypostasis not a distinguishing property
%   absolutely, but one pertaining to dignity, all of which is taken as
%   one difference; the distinguishing relation belongs to the ratio of
%   both.
ratio(st(i, 40, 3), ad(1),
      [ loco_unius_differentiae - prop(e, hypostasis_remota_proprietate_personali, that_to_which_something_is_added) ],
      prop(e, hypostasis_remota_proprietate_personali, that_to_which_something_is_added)).
%   Ad 2: by paternity the Father is not only Father, but person, and
%   someone, or hypostasis; nor does it follow that the Son is not
%   someone, as it does not follow that He is not a person.
ratio(st(i, 40, 3), ad(2),
      [ paternitate_est_quis - prop(a, paternitas, that_by_which_the_father_is_someone) ],
      prop(a, paternitas, that_by_which_the_father_is_someone)).

solutio(st(i, 40, 3), 1, nego(persona_ex_additione_ad_hypostasim)).
solutio(st(i, 40, 3), 2, nego(si_paternitate_esset_aliquis)).
%   Ad 3: removing paternity, the Father's hypostasis does not remain
%   as distinguished from the other persons, but only as distinguished
%   from creatures; for "unbegotten" posits nothing, but is said
%   negatively.
solutio(st(i, 40, 3), 3, distinguo(etsi_filium_non_genuisset, sensus(ut_hypostasis_patris_distinguitur_a_creaturis), sensus(ut_hypostasis_patris_distinguitur_ab_aliis_personis))).

st_cite(id_ad_quod_ex_additione, 'id enim ad quod aliquid se habet ex additione, potest intelligi remoto eo quod sibi additur, sicut homo se habet ad animal ex additione, et potest intelligi animal remoto rationali', 'what is related to something by way of addition, may be understood when the addition is taken away; as man is related to animal by way of addition, and animal can be understood if rational be taken away').
st_cite(persona_ex_additione_ad_hypostasim, 'sed persona se habet ex additione ad hypostasim, est enim persona hypostasis proprietate distincta ad dignitatem pertinente; ergo, remota proprietate personali a persona, intelligitur hypostasis', 'but person is related to hypostasis by way of addition; for person is a hypostasis distinguished by a property of dignity; therefore, if a personal property be taken away from a person, the hypostasis remains').
st_cite(si_paternitate_esset_aliquis, 'pater non ab eodem habet quod sit pater, et quod sit aliquis; cum enim paternitate sit pater, si paternitate esset aliquis, sequeretur quod filius, in quo non est paternitas, non esset aliquis', 'the Father does not owe to the same source that He is Father, and that He is someone; for as He is the Father by paternity, supposing He is someone by paternity, it would follow that the Son, in Whom there is not paternity, would not be someone').
st_cite(filius_est_aliquis, '(implicitum:) filius est aliquis; remota ergo per intellectum paternitate a patre, adhuc remanet quod sit aliquis; quod est esse hypostasim', '(implicit:) the Son is someone; so when paternity is abstracted from the Father, He still remains someone, that is, a hypostasis').
st_cite(etsi_filium_non_genuisset, 'Augustinus dicit, V de Trin., non hoc est dicere ingenitum, quod est dicere patrem, quia etsi filium non genuisset, nihil prohiberet eum dicere ingenitum; sed si filium non genuisset, non inesset ei paternitas', 'Augustine says (De Trin. v, 6): unbegotten is not the same as Father; for if the Father had not begotten the Son, nothing would prevent Him being called unbegotten; but if He had not begotten the Son, there would be no paternity in Him').
st_cite(ergo_remanet_hypostasis, 'ergo, remota paternitate, adhuc remanet hypostasis patris ut ingenita', 'therefore, if paternity be taken away, there still remains the hypostasis of the Father as unbegotten').
st_cite(nihil_habet_filius_nisi_natum, 'Hilarius dicit, IV de Trin., nihil habet filius nisi natum; nativitate autem est filius', 'Hilary says (De Trin. iv): the Son has nothing else than birth; but He is Son by birth').
st_cite(hilarius_implicitum, 'ergo, remota filiatione, non remanet hypostasis filii; et eadem ratio est de aliis personis', 'therefore, if filiation be removed, the Son\'s hypostasis no more remains; and the same holds as regards the other persons').
st_cite(relatio_constituit_hypostases, 'cum igitur relatio sit quae distinguit hypostases et constituit eas, ut dictum est, relinquitur quod, relationibus personalibus remotis per intellectum, non remaneant hypostases', 'since then relation is that which distinguishes and constitutes the hypostases, as above explained, it follows that when the personal relations are mentally abstracted, the hypostases no longer remain').
st_cite(ferunt_secum_supposita, 'non enim proprietates personales sic intelliguntur advenire hypostasibus divinis, sicut forma subiecto praeexistenti, sed ferunt secum sua supposita, inquantum sunt ipsae personae subsistentes, sicut paternitas est ipse pater', 'for the personal properties are not understood as added to the divine hypostases, as a form is added to a pre-existing subject: but they carry their own supposita with them, inasmuch as they are themselves subsisting persons; thus paternity is the Father Himself').
st_cite(loco_unius_differentiae, 'persona non addit supra hypostasim proprietatem distinguentem absolute, sed proprietatem distinguentem ad dignitatem pertinentem, totum enim hoc est accipiendum loco unius differentiae; ... unde, remota proprietate distinguente a persona, non remanet hypostasis', 'a person does not add to hypostasis a distinguishing property absolutely, but a distinguishing property of dignity, all of which must be taken as the difference; ... hence, if the distinguishing property be removed from the person, the hypostasis no longer remains').
st_cite(paternitate_est_quis, 'paternitate pater non solum est pater, sed est persona, et est quis sive hypostasis; nec tamen sequitur quod filius non sit quis sive hypostasis; sicut non sequitur quod non sit persona', 'by paternity the Father is not only Father, but is a person, and is someone, or a hypostasis; and yet it does not follow that the Son is not someone or a hypostasis; just as it does not follow that He is not a person').

%   ================================================================
%   a.4  Utrum actus notionales praeintelligantur proprietatibus.

conclusio(st(i, 40, 4), prop(a, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)).
conclusio(st(i, 40, 4), prop(e, paternitas_ut_relatio, understood_before_the_notional_act)).
conclusio(st(i, 40, 4), prop(a, filiatio, understood_after_the_nativity)).

ratio(st(i, 40, 4), obj(1),
      [ quia_genuit_semper - prop(a, locutio_quia_generat_est_pater, a_true_locution),
        generatio_praecedit_paternitatem - if(prop(a, locutio_quia_generat_est_pater, a_true_locution), prop(e, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)) ],
      prop(e, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)).
ratio(st(i, 40, 4), obj(2),
      [ relatio_praesupponit_fundamentum - prop(e, a_relation_founded_on_an_action, understood_before_the_notional_act),
        paternitas_fundata_super_generationem - prop(a, paternitas_ut_constitutiva_personae, a_relation_founded_on_an_action) ],
      prop(e, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)).
ratio(st(i, 40, 4), obj(3),
      [ filiatio_praesupponit_nativitatem - prop(a, filiatio, understood_after_the_nativity),
        sicut_nativitas_ita_generatio - if(prop(a, filiatio, understood_after_the_nativity), prop(e, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)) ],
      prop(e, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)).
ratio(st(i, 40, 4), sed_contra,
      [ paternitas_constituit_personam_patris - prop(a, paternitas_ut_constitutiva_personae, constituting_the_person_whose_operation_generation_is),
        generatio_operatio_personae - prop(a, constituting_the_person_whose_operation_generation_is, understood_before_the_notional_act) ],
      prop(a, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)).
%   If the relations distinguish and constitute the hypostases, a
%   distinction is needed: the Father's personal property, as a
%   relation, presupposes the notional act, on which a relation as such
%   is founded; as constitutive of the person, it is understood before
%   it, as the person acting is understood before the action.
ratio(st(i, 40, 4), respondeo,
      [ ut_constitutiva_personae - prop(a, paternitas_ut_constitutiva_personae, constituting_the_person_that_acts),
        persona_agens_praeintelligitur - prop(a, constituting_the_person_that_acts, understood_before_the_notional_act) ],
      prop(a, paternitas_ut_constitutiva_personae, understood_before_the_notional_act)).
ratio(st(i, 40, 4), respondeo(2),
      [ ut_est_relatio - prop(a, paternitas_ut_relatio, a_relation_as_such_founded_on_the_act),
        relatio_fundatur_super_actum - prop(e, a_relation_as_such_founded_on_the_act, understood_before_the_notional_act) ],
      prop(e, paternitas_ut_relatio, understood_before_the_notional_act)).
%   The origins signified passively, as nativity, simply precede the
%   properties of the proceeding persons, even the personal ones, being
%   signified as the way to the person constituted by the property.
ratio(st(i, 40, 4), respondeo(3),
      [ filiatio_proprietas_procedentis - prop(a, filiatio, the_personal_property_of_a_proceeding_person),
        origines_passive_praecedunt - prop(a, the_personal_property_of_a_proceeding_person, understood_after_the_nativity) ],
      prop(a, filiatio, understood_after_the_nativity)).
%   Ad 3: nativity is the way to the person of the Son, and so precedes
%   filiation, even as constitutive; but active generation proceeds
%   from the person of the Father, and so presupposes His personal
%   property.
ratio(st(i, 40, 4), ad(3),
      [ generatio_progrediens_a_patre - prop(a, generatio_activa, proceeding_from_the_person_of_the_father),
        praesupponit_proprietatem_patris - prop(a, proceeding_from_the_person_of_the_father, presupposing_the_personal_property_of_the_father) ],
      prop(a, generatio_activa, presupposing_the_personal_property_of_the_father)).

%   Ad 1: the Master takes "Father" as designating the relation only,
%   not as signifying the subsisting person; so taken, one would rather
%   say "He begets because He is Father".
solutio(st(i, 40, 4), 1, distinguo(quia_genuit_semper, sensus(accepto_nomine_patris_secundum_quod_designat_relationem_tantum), sensus(accepto_nomine_patris_secundum_quod_significat_personam_subsistentem))).
%   Ad 2: the objection holds of paternity as a relation, not as
%   constitutive of the person.
solutio(st(i, 40, 4), 2, distinguo(relatio_praesupponit_fundamentum, sensus(de_relatione_secundum_quod_est_relatio), sensus(de_relatione_secundum_quod_est_constitutiva_personae))).
solutio(st(i, 40, 4), 3, nego(sicut_nativitas_ita_generatio)).

st_cite(quia_genuit_semper, 'dicit enim Magister, XXVII dist. I Sent., quod semper pater est, quia genuit semper filium', 'the Master of the Sentences says (Sent. i, D, 27) that the Father always is, because He is ever begetting the Son').
st_cite(generatio_praecedit_paternitatem, 'et ita videtur quod generatio, secundum intellectum, praecedat paternitatem', 'so it seems that generation precedes paternity in the order of intelligence').
st_cite(relatio_praesupponit_fundamentum, 'omnis relatio praesupponit, in intellectu, id supra quod fundatur; sicut aequalitas quantitatem', 'in the order of intelligence every relation presupposes that on which it is founded, as equality presupposes quantity').
st_cite(paternitas_fundata_super_generationem, 'sed paternitas est relatio fundata super actione quae est generatio; ergo paternitas praesupponit generationem', 'but paternity is a relation founded on the action of generation; therefore paternity presupposes generation').
st_cite(filiatio_praesupponit_nativitatem, 'sed filiatio praesupponit nativitatem, ideo enim filius est, quia natus est', 'but filiation presupposes birth; for the Son is so because He is born').
st_cite(sicut_nativitas_ita_generatio, 'sicut se habet generatio activa ad paternitatem, ita se habet nativitas ad filiationem; ... ergo et paternitas praesupponit generationem', 'active generation is to paternity as birth is to filiation; ... therefore paternity also presupposes generation').
st_cite(paternitas_constituit_personam_patris, 'sed paternitas constituit personam patris', 'but paternity constitutes the person of the Father').
st_cite(generatio_operatio_personae, 'generatio est operatio personae patris; ... ergo prius est, secundum intellectum, paternitas quam generatio', 'generation is the operation of the person of the Father; ... therefore in the order of intelligence, paternity is prior to generation').
st_cite(ut_constitutiva_personae, 'alio modo, secundum quod est constitutiva personae', 'secondly, as constituting the person').
st_cite(persona_agens_praeintelligitur, 'et sic oportet quod praeintelligatur relatio actui notionali, sicut persona agens praeintelligitur actioni', 'and thus in the order of intelligence, the relation must be presupposed before the notional act, as the person acting is presupposed to the action').
st_cite(ut_est_relatio, 'sed proprietas personalis patris potest considerari dupliciter; uno modo, ut est relatio', 'but the personal property of the Father can be considered in two ways: firstly, as a relation').
st_cite(relatio_fundatur_super_actum, 'et sic iterum, secundum intellectum, praesupponit actum notionalem; quia relatio, inquantum huiusmodi, fundatur super actum', 'and thus again in the order of intelligence it presupposes the notional act, for relation, as such, is founded upon an act').
st_cite(filiatio_proprietas_procedentis, '(implicitum:) filiatio est proprietas personalis filii, qui procedit nascendo', '(implicit:) filiation is the personal property of the Son, who proceeds by being born').
st_cite(origines_passive_praecedunt, 'origines enim passive significatae, simpliciter praecedunt, secundum intellectum, proprietates personarum procedentium, etiam personales, quia origo passive significata, significatur ut via ad personam proprietate constitutam', 'for the origins signified passively, as birth and procession, simply precede in the order of intelligence the properties of the proceeding persons, even the personal ones; because the origin passively signified is signified as the way to the person constituted by the property').
st_cite(generatio_progrediens_a_patre, 'sed generatio activa significatur ut progrediens a persona patris', 'but active generation signifies as proceeding from the person of the Father').
st_cite(praesupponit_proprietatem_patris, 'et ideo praesupponit proprietatem personalem patris', 'wherefore it presupposes the personal property of the Father').
