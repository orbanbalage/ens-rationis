/*  summa/prima_pars/q019.pl -- I q.19, De voluntate Dei: the arguments
    of the twelve articles.

    There is will in God, as there is intellect, for will follows
    intellect (a.1, on q.14 a.1).  He wills Himself as end, and other
    things as ordered to that end (a.2).  His own goodness He wills of
    necessity; other things neither absolutely of necessity, since His
    goodness can be without them, nor without necessity of supposition
    (a.3).  His will is the cause of things, for He acts by intellect
    and will, not by necessity of nature (a.4); it has no cause, since
    He wills end and means in one act (a.5); it is always fulfilled, as
    the universal cause (a.6), and immutable, as His substance and
    knowledge are (a.7, on q.9 a.1).  It imposes necessity on some
    things willed, not on all (a.8).  Evil of fault He in no way wills,
    evil of penalty and natural defect only by accident (a.9).  He has
    free choice of what He does not will of necessity (a.10, on a.3).
    What in us is a sign of will is metaphorically called His will
    (a.11), and five such signs are fittingly assigned (a.12).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in Deo sit voluntas.

conclusio(st(i, 19, 1), prop(a, god, having_will)).
conclusio(st(i, 19, 1), prop(a, velle_dei, the_substance_of_god)).

ratio(st(i, 19, 1), obj(1),
      [ obiectum_voluntatis_finis - prop(a, having_will, having_an_end),
        dei_non_finis - prop(e, god, having_an_end) ],
      prop(e, god, having_will)).
ratio(st(i, 19, 1), obj(2),
      [ voluntas_appetitus - prop(a, having_will, desiring_what_it_has_not),
        appetitus_imperfectio - prop(e, god, desiring_what_it_has_not) ],
      prop(e, god, having_will)).
ratio(st(i, 19, 1), obj(3),
      [ voluntas_movens_motum - prop(a, having_will, moved_mover),
        primum_movens_immobile - prop(e, god, moved_mover) ],
      prop(e, god, having_will)).
ratio(st(i, 19, 1), sed_contra,
      [ ut_probetis - prop(a, god, having_will) ],
      prop(a, god, having_will)).
%   As a natural thing tends to its form when it has it not and rests
%   in it when it has it, so an intellectual nature is related to the
%   good apprehended by its intelligible form; and both belong to the
%   will.  So wherever there is intellect there is will.
ratio(st(i, 19, 1), respondeo(1),
      [ ex(st(i, 14, 1)) - prop(a, god, having_an_intellect),
        voluntas_intellectum_consequitur - prop(a, having_an_intellect, having_will) ],
      prop(a, god, having_will)).
ratio(st(i, 19, 1), respondeo(2),
      [ sicut_intelligere_ita_velle - prop(a, velle_dei, the_substance_of_god) ],
      prop(a, velle_dei, the_substance_of_god)).

%   Ad 1: nothing other than God is His end; but He is the end of all
%   things made by Him, by His essence.
solutio(st(i, 19, 1), 1, distinguo(dei_non_finis, sensus(finis_aliud_a_deo), sensus(finis_ipse_deus))).
%   Ad 2: the will, though named from desiring, has not this act only,
%   but also loves what it has and delights in it.
solutio(st(i, 19, 1), 2, distinguo(voluntas_appetitus, sensus(ab_appetendo_nominata), sensus(hunc_solum_actum_habens))).
%   Ad 3: a will whose principal object is a good outside the will must
%   be moved by another; the object of the divine will is His goodness,
%   which is His essence.
solutio(st(i, 19, 1), 3, distinguo(voluntas_movens_motum, sensus(obiecto_extra_voluntatem), sensus(obiecto_ipsa_essentia))).

st_cite(obiectum_voluntatis_finis, 'obiectum voluntatis est finis et bonum', 'the object of the will is the end and the good').
st_cite(dei_non_finis, 'Dei non est assignare aliquem finem', 'we cannot assign to God any end').
st_cite(voluntas_appetitus, 'voluntas est appetitus quidam; appetitus autem, cum sit rei non habitae, imperfectionem designat', 'will is a kind of appetite; but appetite, as it is directed to things not possessed, implies imperfection').
st_cite(appetitus_imperfectio, 'imperfectionem designat, quae Deo non competit', 'it implies imperfection, which cannot be imputed to God').
st_cite(voluntas_movens_motum, 'secundum philosophum, in III de Anima, voluntas est movens motum', 'according to the Philosopher (De Anima iii), the will moves, and is moved').
st_cite(primum_movens_immobile, 'Deus est primum movens immobile, ut probatur VIII Physic.', 'God is the first mover, Himself unmoved, as proved in Phys. viii').
st_cite(ut_probetis, 'dicit apostolus, Rom. XII: ut probetis quae sit voluntas Dei', 'the Apostle says (Rom. 12:2): that you may prove what is the will of God').
st_cite(voluntas_intellectum_consequitur, 'voluntas enim intellectum consequitur; unde in quolibet habente intellectum, est voluntas, sicut in quolibet habente sensum, est appetitus animalis; et sic oportet in Deo esse voluntatem, cum sit in eo intellectus',
        'will follows upon intellect; hence in every intellectual being there is will, just as in every sensible being there is animal appetite; and so there must be will in God, since there is intellect in Him').
st_cite(sicut_intelligere_ita_velle, 'sicut suum intelligere est suum esse, ita suum velle', 'as His understanding is His own existence, so is His will').

%   ================================================================
%   a.2  Utrum Deus velit alia a se.

conclusio(st(i, 19, 2), prop(a, god, willing_things_other_than_itself)).

ratio(st(i, 19, 2), obj(1),
      [ velle_divinum_esse - if(prop(e, god, other_than_itself), prop(e, god, willing_things_other_than_itself)),
        deus_non_aliud - prop(e, god, other_than_itself) ],
      prop(e, god, willing_things_other_than_itself)).
ratio(st(i, 19, 2), obj(2),
      [ volitum_movet - if(prop(a, god, willing_things_other_than_itself), prop(a, god, having_a_will_moved_by_another)),
        voluntas_non_mota_ab_alio - prop(e, god, having_a_will_moved_by_another) ],
      prop(e, god, willing_things_other_than_itself)).
ratio(st(i, 19, 2), obj(3),
      [ sufficit_volitum - prop(e, satisfied_by_its_own_goodness, willing_things_other_than_itself),
        deo_sufficit_bonitas - prop(a, god, satisfied_by_its_own_goodness) ],
      prop(e, god, willing_things_other_than_itself)).
ratio(st(i, 19, 2), obj(4),
      [ actus_multiplicatur - if(prop(a, god, willing_things_other_than_itself), prop(a, velle_dei, manifold)),
        velle_non_multiplex - prop(e, velle_dei, manifold) ],
      prop(e, god, willing_things_other_than_itself)).
ratio(st(i, 19, 2), sed_contra,
      [ sanctificatio_vestra - prop(a, god, willing_things_other_than_itself) ],
      prop(a, god, willing_things_other_than_itself)).
%   A natural thing not only rests in its own good but diffuses it to
%   others as far as it can; so it belongs to the nature of will to
%   communicate to others the good one has, and above all to the divine
%   will.  God wills Himself as end, and other things as ordered to it.
ratio(st(i, 19, 2), respondeo,
      [ supra(st(i, 19, 1)) - prop(a, god, having_will),
        bonum_aliis_communicet - prop(a, having_will, willing_to_communicate_its_good_to_others),
        sic_vult_alia - prop(a, willing_to_communicate_its_good_to_others, willing_things_other_than_itself) ],
      prop(a, god, willing_things_other_than_itself)).
%   Ad 1: the divine willing is His being in reality, but differs in
%   idea: "God wills" implies a relation to something, "God is" does
%   not.  So though He is nothing other than Himself, He wills other
%   things.
ratio(st(i, 19, 2), ad(1),
      [ supra(st(i, 19, 1)) - prop(a, god, having_will),
        bonum_aliis_communicet - prop(a, having_will, willing_to_communicate_its_good_to_others),
        sic_vult_alia - prop(a, willing_to_communicate_its_good_to_others, willing_things_other_than_itself) ],
      prop(a, god, willing_things_other_than_itself)).
%   Ad 2: in things willed for an end, the whole reason of moving is the
%   end; God wills others only for His goodness, so nothing but His
%   goodness moves His will.
ratio(st(i, 19, 2), ad(2),
      [ alia_propter_bonitatem - prop(a, god, willing_others_only_for_his_goodness),
        finis_tota_ratio_movendi - prop(e, willing_others_only_for_his_goodness, having_a_will_moved_by_another) ],
      prop(e, god, having_a_will_moved_by_another)).
%   Ad 4: as the divine understanding is one, seeing many things only in
%   one, so the divine willing is one and simple, willing many only
%   through one, His goodness.
ratio(st(i, 19, 2), ad(4),
      [ multa_per_unum - prop(a, velle_dei, willing_many_only_through_one),
        per_unum_simplex - prop(a, willing_many_only_through_one, one_and_simple) ],
      prop(a, velle_dei, one_and_simple)).

solutio(st(i, 19, 2), 1, distinguo(velle_divinum_esse, sensus(idem_secundum_rem), sensus(idem_secundum_rationem))).
solutio(st(i, 19, 2), 2, distinguo(volitum_movet, sensus(volita_propter_se), sensus(volita_tantum_propter_finem))).
%   Ad 3: it follows only that He wills nothing else except by reason
%   of His goodness.
solutio(st(i, 19, 2), 3, distinguo(sufficit_volitum, sensus(nisi_ratione_suae_bonitatis), sensus(nihil_aliud_simpliciter))).
solutio(st(i, 19, 2), 4, distinguo(actus_multiplicatur, sensus(multa_per_multa_volita), sensus(multa_per_unum_volita))).

st_cite(velle_divinum_esse, 'velle divinum est eius esse; sed Deus non est aliud a se; ergo non vult aliud a se', 'the divine willing is the divine existence; but God is not other than Himself; therefore He does not will things other than Himself').
st_cite(deus_non_aliud, 'Deus non est aliud a se', 'God is not other than Himself').
st_cite(volitum_movet, 'volitum movet voluntatem, sicut appetibile appetitum, ut dicitur in III de Anima; si igitur Deus velit aliquid aliud a se, movebitur eius voluntas ab aliquo alio',
        'the willed moves the willer, as the appetible the appetite (De Anima iii); if, therefore, God wills anything apart from Himself, His will must be moved by another').
st_cite(voluntas_non_mota_ab_alio, 'quod est impossibile', 'which is impossible').
st_cite(sufficit_volitum, 'cuicumque voluntati sufficit aliquod volitum, nihil quaerit extra illud', 'if what is willed suffices the willer, he seeks nothing beyond it').
st_cite(deo_sufficit_bonitas, 'Deo sufficit sua bonitas, et voluntas eius ex ea satiatur', 'His own goodness suffices God, and completely satisfies His will').
st_cite(actus_multiplicatur, 'actus voluntatis multiplicatur secundum volita; si igitur Deus velit se et alia a se, sequitur quod actus voluntatis eius sit multiplex', 'acts of will are multiplied in proportion to the number of their objects; if, therefore, God wills Himself and things apart from Himself, it follows that the act of His will is manifold').
st_cite(velle_non_multiplex, 'et per consequens eius esse, quod est eius velle; hoc autem est impossibile', 'and consequently His existence, which is His will; this is impossible').
st_cite(sanctificatio_vestra, 'apostolus dicit, I Thess. IV: haec est voluntas Dei, sanctificatio vestra', 'the Apostle says (1 Thess. 4:3): this is the will of God, your sanctification').
st_cite(bonum_aliis_communicet, 'hoc pertinet ad rationem voluntatis, ut bonum quod quis habet, aliis communicet, secundum quod possibile est; et hoc praecipue pertinet ad voluntatem divinam',
        'it pertains to the nature of the will to communicate as far as possible to others the good possessed; and especially does this pertain to the divine will').
st_cite(sic_vult_alia, 'sic igitur vult et se esse, et alia; sed se ut finem, alia vero ut ad finem, inquantum condecet divinam bonitatem etiam alia ipsam participare',
        'thus, then, He wills both Himself to be, and other things to be; but Himself as the end, and other things as ordained to that end, inasmuch as it befits the divine goodness that other things should be partakers therein').
st_cite(alia_propter_bonitatem, 'Deus alia a se non velit nisi propter finem qui est sua bonitas', 'God wills things apart from Himself only for the sake of the end, which is His own goodness').
st_cite(finis_tota_ratio_movendi, 'in his quae volumus propter finem, tota ratio movendi est finis; non sequitur quod aliquid aliud moveat voluntatem eius nisi bonitas sua', 'in things willed for the sake of the end, the whole reason for our being moved is the end; it does not follow that anything else moves His will except His goodness').
st_cite(multa_per_unum, 'velle divinum est unum et simplex, quia multa non vult nisi per unum, quod est bonitas sua', 'the divine act of will is one and simple, as willing the many only through the one, that is, His own goodness').
st_cite(per_unum_simplex, 'sicut intelligere divinum est unum, quia multa non videt nisi in uno; ita velle divinum est unum et simplex', 'as the divine intellect is one, as seeing the many only in the one, in the same way the divine will is one and simple').

%   ================================================================
%   a.3  Utrum quidquid Deus vult, ex necessitate velit.

conclusio(st(i, 19, 3), prop(a, god, willing_his_own_goodness_of_necessity)).
conclusio(st(i, 19, 3), prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)).
conclusio(st(i, 19, 3), prop(o, willed_by_god, willed_by_god_with_absolute_necessity)).
conclusio(st(i, 19, 3), prop(a, willed_by_god_other_than_himself, willed_by_god_with_necessity_of_supposition)).

ratio(st(i, 19, 3), obj(1),
      [ omne_aeternum_necessarium - prop(a, willed_by_god_from_eternity, willed_by_god_with_absolute_necessity),
        ab_aeterno_vult - prop(a, willed_by_god, willed_by_god_from_eternity) ],
      prop(a, willed_by_god, willed_by_god_with_absolute_necessity)).
ratio(st(i, 19, 3), obj(2),
      [ alia_inquantum_bonitatem - if(prop(a, god, willing_his_own_goodness_of_necessity), prop(a, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)),
        bonitatem_ex_necessitate - prop(a, god, willing_his_own_goodness_of_necessity) ],
      prop(a, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)).
ratio(st(i, 19, 3), obj(3),
      [ naturale_necessarium - prop(a, willed_by_god_naturally, willed_by_god_with_absolute_necessity),
        naturale_velle_quidquid - prop(a, willed_by_god, willed_by_god_naturally) ],
      prop(a, willed_by_god, willed_by_god_with_absolute_necessity)).
ratio(st(i, 19, 3), obj(4),
      [ non_necesse_possibile_non - if(prop(o, willed_by_god, willed_by_god_with_absolute_necessity), prop(a, god, imperfect_in_will)),
        voluntas_non_imperfecta - prop(e, god, imperfect_in_will) ],
      prop(a, willed_by_god, willed_by_god_with_absolute_necessity)).
ratio(st(i, 19, 3), obj(5),
      [ ad_utrumlibet_determinatur - if(prop(o, willed_by_god, willed_by_god_with_absolute_necessity), prop(a, god, having_a_will_determined_by_another)),
        nulla_causa_prior - prop(e, god, having_a_will_determined_by_another) ],
      prop(a, willed_by_god, willed_by_god_with_absolute_necessity)).
ratio(st(i, 19, 3), obj(6),
      [ quidquid_scit_necessario - prop(a, god, knowing_of_necessity_whatever_he_knows),
        sicut_scientia_ita_voluntas - if(prop(a, god, knowing_of_necessity_whatever_he_knows), prop(a, willed_by_god, willed_by_god_with_absolute_necessity)) ],
      prop(a, willed_by_god, willed_by_god_with_absolute_necessity)).
ratio(st(i, 19, 3), sed_contra,
      [ secundum_consilium - prop(i, willed_by_god, willed_by_counsel),
        consilium_non_necessitas - prop(e, willed_by_counsel, willed_by_god_with_absolute_necessity) ],
      prop(o, willed_by_god, willed_by_god_with_absolute_necessity)).
%   The divine will has a necessary relation to His goodness, its proper
%   object, as sight to colour.
ratio(st(i, 19, 3), respondeo(1),
      [ necessaria_habitudo_ad_bonitatem - prop(a, god, willing_his_own_goodness_of_necessity) ],
      prop(a, god, willing_his_own_goodness_of_necessity)).
%   Other things He wills as ordered to His goodness as their end; what
%   is for an end we do not will of necessity unless the end cannot be
%   without it; and His goodness, being perfect, can be without them.
ratio(st(i, 19, 3), respondeo(2),
      [ bonitas_esse_potest_sine_aliis - prop(a, willed_by_god_other_than_himself, means_without_which_the_end_can_be),
        sine_quibus_finis_esse_potest - prop(e, means_without_which_the_end_can_be, willed_by_god_with_absolute_necessity),
        subintellecta - prop(a, willed_by_god_other_than_himself, willed_by_god) ],
      prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)).
%   Yet it is necessary by supposition: supposing that He wills it, He
%   cannot not will it, as His will cannot change.
ratio(st(i, 19, 3), respondeo(3),
      [ ex_suppositione_necessarium - prop(a, willed_by_god_other_than_himself, willed_by_god_with_necessity_of_supposition) ],
      prop(a, willed_by_god_other_than_himself, willed_by_god_with_necessity_of_supposition)).
%   Ad 2: His goodness can be without the other things.
ratio(st(i, 19, 3), ad(2),
      [ bonitas_potest_esse_sine_aliis - prop(a, willed_by_god_other_than_himself, means_without_which_the_end_can_be),
        sine_quibus_finis_esse_potest - prop(e, means_without_which_the_end_can_be, willed_by_god_with_absolute_necessity) ],
      prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)).
%   Ad 4: that God does not will of necessity some of the things He
%   wills is not from a defect of His will, but from a defect in the
%   thing willed, which is such that His goodness can be perfect without
%   it.
ratio(st(i, 19, 3), ad(4),
      [ ex_defectu_voliti - prop(a, willed_by_god_other_than_himself, means_without_which_the_end_can_be),
        sine_quibus_finis_esse_potest - prop(e, means_without_which_the_end_can_be, willed_by_god_with_absolute_necessity) ],
      prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)).
%   Ad 5: a cause contingent of itself must be determined from without;
%   the divine will, necessary of itself, determines itself.
ratio(st(i, 19, 3), ad(5),
      [ determinat_seipsam - prop(a, god, having_a_will_that_determines_itself),
        subintellecta - prop(e, having_a_will_that_determines_itself, having_a_will_determined_by_another) ],
      prop(e, god, having_a_will_determined_by_another)).
%   Ad 6: knowledge is of things as they are in the knower, will of
%   things as they are in themselves; and other things have no absolute
%   necessity in themselves.
ratio(st(i, 19, 3), ad(6),
      [ voluntas_ad_res_in_seipsis - prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity) ],
      prop(e, willed_by_god_other_than_himself, willed_by_god_with_absolute_necessity)).

%   Ad 1: from His willing something from eternity it follows only that
%   it is necessary by supposition.
solutio(st(i, 19, 3), 1, distinguo(omne_aeternum_necessarium, sensus(ex_suppositione), sensus(absolute))).
solutio(st(i, 19, 3), 2, nego(alia_inquantum_bonitatem)).
%   Ad 3: it is not natural to God to will the things He does not will
%   of necessity; nor is it unnatural or against nature, but voluntary.
solutio(st(i, 19, 3), 3, distinguo(naturale_velle_quidquid, sensus(non_praeter_naturam), sensus(ex_necessitate_naturae))).
solutio(st(i, 19, 3), 4, distinguo(non_necesse_possibile_non, sensus(ex_defectu_voliti), sensus(ex_defectu_voluntatis))).
solutio(st(i, 19, 3), 5, distinguo(ad_utrumlibet_determinatur, sensus(causa_ex_se_contingens), sensus(causa_ex_se_necessaria))).
solutio(st(i, 19, 3), 6, distinguo(sicut_scientia_ita_voluntas, sensus(quantum_ad_actum_in_se), sensus(quantum_ad_habitudinem_ad_obiecta))).

st_cite(omne_aeternum_necessarium, 'omne aeternum est necessarium', 'everything eternal is necessary').
st_cite(ab_aeterno_vult, 'quidquid Deus vult, ab aeterno vult, alias, voluntas eius esset mutabilis', 'whatever God wills, He wills from eternity, for otherwise His will would be mutable').
st_cite(alia_inquantum_bonitatem, 'Deus vult alia a se, inquantum vult bonitatem suam; ergo alia a se ex necessitate vult', 'God wills things apart from Himself, inasmuch as He wills His own goodness; therefore He wills things apart from Himself of necessity').
st_cite(bonitatem_ex_necessitate, 'Deus bonitatem suam ex necessitate vult', 'God wills His own goodness of necessity').
st_cite(naturale_necessarium, 'quidquid est Deo naturale, est necessarium, quia Deus est per se necesse esse, et principium omnis necessitatis', 'whatever is natural to God is necessary, for God is of Himself necessary being, and the principle of all necessity').
st_cite(naturale_velle_quidquid, 'naturale est ei velle quidquid vult, quia in Deo nihil potest esse praeter naturam, ut dicitur in V Metaphys.', 'it is natural to Him to will whatever He wills; since in God there can be nothing over and above His nature, as stated in Metaph. v').
st_cite(non_necesse_possibile_non, 'non necesse esse, et possibile non esse, aequipollent; ergo voluntas divina est contingens ad utrumlibet, et sic imperfecta, quia omne contingens est imperfectum et mutabile',
        'being not necessary, and being possible not to be, are one and the same thing; therefore the divine will is contingent upon one or the other, and imperfect, since everything contingent is imperfect and mutable').
st_cite(voluntas_non_imperfecta, 'et sic imperfecta', 'and imperfect').
st_cite(ad_utrumlibet_determinatur, 'ab eo quod est ad utrumlibet, non sequitur aliqua actio, nisi ab aliquo alio inclinetur ad unum, ut dicit Commentator, in II Physic.; ergo ab aliquo alio determinetur ad effectum',
        'on the part of that which is indifferent to one or the other of two things, no action results unless it is inclined to one or the other by some other power, as the Commentator says (Phys. ii); therefore it is determined to act by something else').
st_cite(nulla_causa_prior, 'et sic habet aliquam causam priorem', 'and thus it has some cause prior to it').
st_cite(quidquid_scit_necessario, 'quidquid Deus scit, ex necessitate scit', 'whatever God knows, He knows necessarily').
st_cite(sicut_scientia_ita_voluntas, 'sicut scientia divina est eius essentia, ita voluntas divina; ergo quidquid Deus vult, ex necessitate vult', 'as the divine knowledge is His essence, so is the divine will; therefore whatever God wills, He wills necessarily').
st_cite(secundum_consilium, 'dicit apostolus, Ephes. I: qui operatur omnia secundum consilium voluntatis suae', 'the Apostle says (Eph. 1:11): who worketh all things according to the counsel of His will').
st_cite(consilium_non_necessitas, 'quod autem operamur ex consilio voluntatis, non ex necessitate volumus', 'now, what we work according to the counsel of the will, we do not will necessarily').
st_cite(necessaria_habitudo_ad_bonitatem, 'voluntas divina necessariam habitudinem habet ad bonitatem suam, quae est proprium eius obiectum; unde bonitatem suam esse Deus ex necessitate vult',
        'the divine will has a necessary relation to the divine goodness, since that is its proper object; hence God wills His own goodness necessarily').
st_cite(bonitas_esse_potest_sine_aliis, 'cum bonitas Dei sit perfecta, et esse possit sine aliis, cum nihil ei perfectionis ex aliis accrescat; sequitur quod alia a se eum velle, non sit necessarium absolute',
        'since the goodness of God is perfect, and can exist without other things inasmuch as no perfection can accrue to Him from them, it follows that His willing things apart from Himself is not absolutely necessary').
st_cite(sine_quibus_finis_esse_potest, 'ea quae sunt ad finem, non ex necessitate volumus volentes finem, nisi sint talia, sine quibus finis esse non potest', 'in willing an end we do not necessarily will things that conduce to it, unless they are such that the end cannot be attained without them').
st_cite(ex_suppositione_necessarium, 'et tamen necessarium est ex suppositione, supposito enim quod velit, non potest non velle, quia non potest voluntas eius mutari', 'yet it can be necessary by supposition, for supposing that He wills a thing, then He is unable not to will it, as His will cannot change').
st_cite(bonitas_potest_esse_sine_aliis, 'non tamen ex necessitate vult ea quae vult propter bonitatem suam, quia bonitas eius potest esse sine aliis', 'He does not necessarily will things willed on account of His goodness; for it can exist without other things').
st_cite(ex_defectu_voliti, 'non accidit ex defectu voluntatis divinae, sed ex defectu qui competit volito secundum suam rationem, quia scilicet est tale, ut sine eo esse possit perfecta bonitas Dei',
        'this does not result from defect in the divine will, but from a defect belonging to the thing willed, namely, that the perfect goodness of God can be without it').
st_cite(determinat_seipsam, 'voluntas divina, quae ex se necessitatem habet, determinat seipsam ad volitum, ad quod habet habitudinem non necessariam', 'the divine will, which by its nature is necessary, determines itself to will things to which it has no necessary relation').
st_cite(voluntas_ad_res_in_seipsis, 'voluntas comparatur ad res, secundum quod sunt in seipsis; non autem secundum quod sunt in seipsis, habent necessitatem absolutam ita quod sint per seipsa necessaria',
        'the will is directed to things as they are in themselves; but as they exist in themselves, they have no absolute necessity so as to be necessary in themselves').

%   ================================================================
%   a.4  Utrum voluntas Dei sit causa rerum.

conclusio(st(i, 19, 4), prop(a, god, acting_by_will)).
conclusio(st(i, 19, 4), prop(e, god, acting_by_necessity_of_nature)).
conclusio(st(i, 19, 4), prop(a, voluntas_dei, cause_of_things)).

ratio(st(i, 19, 4), obj(1),
      [ sicut_sol_non_praeeligens - prop(e, god, choosing),
        per_voluntatem_praeeligens - prop(a, acting_by_will, choosing) ],
      prop(e, god, acting_by_will)).
ratio(st(i, 19, 4), obj(2),
      [ agens_per_essentiam - prop(a, god, acting_by_his_essence),
        per_naturam_non_voluntatem - prop(e, acting_by_his_essence, acting_by_will) ],
      prop(e, god, acting_by_will)).
ratio(st(i, 19, 4), obj(3),
      [ quia_bonus_sumus - prop(a, god, cause_of_things_because_he_is_good),
        causa_per_quod_tale - prop(e, cause_of_things_because_he_is_good, acting_by_will) ],
      prop(e, god, acting_by_will)).
ratio(st(i, 19, 4), obj(4),
      [ unius_una_causa - if(prop(a, scientia_dei, cause_of_things), prop(e, voluntas_dei, cause_of_things)),
        supra(st(i, 14, 8)) - prop(a, scientia_dei, cause_of_things) ],
      prop(e, voluntas_dei, cause_of_things)).
ratio(st(i, 19, 4), sed_contra,
      [ nisi_tu_voluisses - prop(a, voluntas_dei, cause_of_things) ],
      prop(a, voluntas_dei, cause_of_things)).
%   First, from the order of agents: the end and the means must be
%   predetermined for a natural agent by some higher intellect, so the
%   agent by intellect and will is prior; and God is first.
ratio(st(i, 19, 4), respondeo(1),
      [ primum_in_ordine_agentium - prop(a, god, first_in_the_order_of_agents),
        agens_per_intellectum_prius - prop(a, first_in_the_order_of_agents, acting_by_will) ],
      prop(a, god, acting_by_will)).
%   Second, from the nature of a natural agent, which has determinate
%   being; the divine being is not determinate.
ratio(st(i, 19, 4), respondeo(2),
      [ agens_per_naturam_determinatum - prop(a, acting_by_necessity_of_nature, having_determinate_being),
        esse_divinum_non_determinatum - prop(e, god, having_determinate_being) ],
      prop(e, god, acting_by_necessity_of_nature)).
%   Third, from the relation of effects to their cause: they pre-exist
%   in God after an intelligible mode, and so proceed from Him by way of
%   will.
ratio(st(i, 19, 4), respondeo(3),
      [ inclinatio_ad_agendum - prop(a, voluntas_dei, inclining_to_produce_what_the_intellect_conceives),
        per_modum_intelligibilem - prop(a, inclining_to_produce_what_the_intellect_conceives, cause_of_things) ],
      prop(a, voluntas_dei, cause_of_things)).
%   Ad 4: of one and the same effect, even in us, knowledge is the cause
%   as directing, will as commanding, power as executing; in God these
%   are one.
ratio(st(i, 19, 4), ad(4),
      [ voluntas_ut_imperans - prop(a, voluntas_dei, cause_as_commanding),
        imperans_causa - prop(a, cause_as_commanding, cause_of_things) ],
      prop(a, voluntas_dei, cause_of_things)).

%   Ad 1: Dionysius excludes choice from God not simply but in a
%   respect, as choice implies discrimination: He communicates His
%   goodness to all, not to some only.
solutio(st(i, 19, 4), 1, distinguo(sicut_sol_non_praeeligens, sensus(electio_ut_discretio), sensus(electio_simpliciter))).
%   Ad 2: God's essence is His understanding and willing; so from His
%   acting by His essence it follows that He acts by intellect and will.
solutio(st(i, 19, 4), 2, distinguo(per_naturam_non_voluntatem, sensus(essentia_quae_non_est_velle), sensus(essentia_quae_est_velle))).
%   Ad 3: good is the object of the will; "because God is good, we are"
%   inasmuch as His goodness is His reason for willing all other things.
solutio(st(i, 19, 4), 3, distinguo(causa_per_quod_tale, sensus(sicut_ignis_quia_calidus), sensus(bonitas_ut_ratio_volendi))).
solutio(st(i, 19, 4), 4, nego(unius_una_causa)).

st_cite(sicut_sol_non_praeeligens, 'dicit Dionysius, cap. IV de Div. Nom.: sicut noster sol, non ratiocinans aut praeeligens, sed per ipsum esse illuminat omnia participare lumen ipsius valentia; ita et bonum divinum per ipsam essentiam omnibus existentibus immittit bonitatis suae radios',
        'Dionysius says (Div. Nom. iv): as our sun, not by reason nor by pre-election, but by its very being, enlightens all things that can participate in its light, so the divine good by its very essence pours the rays of goodness upon everything that exists').
st_cite(per_voluntatem_praeeligens, 'omne quod agit per voluntatem, agit ut ratiocinans et praeeligens; ergo Deus non agit per voluntatem', 'every voluntary agent acts by reason and pre-election; therefore God does not act by will').
st_cite(agens_per_essentiam, 'id quod est per essentiam, est primum in quolibet ordine; sed Deus est primum agens; ergo est agens per essentiam suam, quae est natura eius', 'the first in any order is that which is essentially so; but God is the first agent; therefore He acts by His essence, and that is His nature').
st_cite(per_naturam_non_voluntatem, 'agit igitur per naturam, et non per voluntatem', 'He acts then by nature, and not by will').
st_cite(quia_bonus_sumus, 'Augustinus dicit, in I de Doct. Christ., quod quia Deus bonus est, sumus', 'Augustine says (De Doctr. Christ. i) that because God is good, we exist').
st_cite(causa_per_quod_tale, 'quidquid est causa alicuius per hoc quod est tale, est causa per naturam, et non per voluntatem, ignis enim causa est calefactionis, quia est calidus', 'whatever is the cause of anything by being such a thing is the cause by nature, and not by will; for fire is the cause of heat, as being itself hot').
st_cite(unius_una_causa, 'unius rei una est causa; sed rerum creatarum est causa scientia Dei; ergo voluntas Dei non debet poni causa rerum', 'of one thing there is one cause; but the knowledge of God is the cause of created things; therefore the will of God cannot be considered the cause of things').
st_cite(nisi_tu_voluisses, 'dicitur Sap. XI: quomodo posset aliquid permanere, nisi tu voluisses?', 'it is said (Wis. 11:26): how could anything endure, if Thou wouldst not?').
st_cite(primum_in_ordine_agentium, 'primum in ordine agentium sit Deus', 'God is first in the order of agents').
st_cite(agens_per_intellectum_prius, 'necesse est ut agenti per naturam praedeterminetur finis, et media necessaria ad finem, ab aliquo superiori intellectu; unde necesse est quod agens per intellectum et voluntatem, sit prius agente per naturam; unde necesse est quod per intellectum et voluntatem agat',
        'the end and the necessary means to the end must be predetermined for a natural agent by some higher intellect; hence what works by intellect and will must be prior to what works by nature; hence He must act by intellect and will').
st_cite(agens_per_naturam_determinatum, 'omne agens per naturam, habet esse determinatum', 'every natural agent has a determinate being').
st_cite(esse_divinum_non_determinatum, 'esse divinum non sit determinatum, sed contineat in se totam perfectionem essendi', 'the divine being is not determined, but contains within itself the full perfection of being').
st_cite(inclinatio_ad_agendum, 'inclinatio eius ad agendum quod intellectu conceptum est, pertinet ad voluntatem', 'His inclination to put in act what His intellect has conceived appertains to the will').
st_cite(per_modum_intelligibilem, 'cum esse divinum sit ipsum eius intelligere, praeexistunt in eo effectus eius secundum modum intelligibilem; unde et per modum intelligibilem procedunt ab eo; et sic, per consequens, per modum voluntatis; voluntas igitur Dei est causa rerum',
        'since the divine being is His own intellect, effects pre-exist in Him after the mode of intellect, and therefore proceed from Him after the same mode, and consequently after the mode of will; therefore the will of God is the cause of things').
st_cite(voluntas_ut_imperans, 'voluntas ut imperans, quia forma, ut est in intellectu tantum, non determinatur ad hoc quod sit vel non sit in effectu, nisi per voluntatem', 'the will as commanding, since the form as it is in the intellect only is not determined to exist or not to exist in the effect, except by the will').
st_cite(imperans_causa, 'unius et eiusdem effectus, etiam in nobis, est causa scientia ut dirigens, et voluntas ut imperans; sed haec omnia in Deo unum sunt', 'even in ourselves the cause of one and the same effect is knowledge as directing it, and will as commanding it; but all these in God are one').

%   ================================================================
%   a.5  Utrum voluntatis divinae sit assignare aliquam causam.

conclusio(st(i, 19, 5), prop(e, voluntas_dei, having_a_cause_of_its_willing)).

ratio(st(i, 19, 5), obj(1),
      [ non_irrationabiliter - prop(a, voluntas_dei, rational_will),
        ratio_operandi_causa_volendi - prop(a, rational_will, having_a_cause_of_its_willing) ],
      prop(a, voluntas_dei, having_a_cause_of_its_willing)).
ratio(st(i, 19, 5), obj(2),
      [ scientiae_supervacuae - if(prop(e, voluntas_dei, having_a_cause_of_its_willing), prop(a, science_assigning_causes, superfluous)),
        non_supervacuae - prop(o, science_assigning_causes, superfluous) ],
      prop(a, voluntas_dei, having_a_cause_of_its_willing)).
ratio(st(i, 19, 5), obj(3),
      [ ex_simplici_voluntate - if(prop(e, voluntas_dei, having_a_cause_of_its_willing), prop(a, made_by_god_at_some_time, depending_on_the_divine_will_alone)),
        non_ex_simplici - prop(o, made_by_god_at_some_time, depending_on_the_divine_will_alone) ],
      prop(a, voluntas_dei, having_a_cause_of_its_willing)).
ratio(st(i, 19, 5), sed_contra,
      [ causa_maior_effectu - prop(a, having_a_cause_of_its_willing, having_something_greater_than_itself),
        nihil_maius_voluntate - prop(e, voluntas_dei, having_something_greater_than_itself) ],
      prop(e, voluntas_dei, having_a_cause_of_its_willing)).
%   The end is to the means in the will as principles to conclusions in
%   the intellect.  One who wills end and means in one act cannot have
%   the willing of the end as cause of willing the means, for nothing is
%   cause of itself; and God wills all in His goodness in one act.  He
%   wills this to be for that, but does not will this because of that.
ratio(st(i, 19, 5), respondeo,
      [ uno_actu_vult_omnia - prop(a, voluntas_dei, willing_end_and_means_in_one_act),
        idem_non_causa_sui - prop(e, willing_end_and_means_in_one_act, having_a_cause_of_its_willing) ],
      prop(e, voluntas_dei, having_a_cause_of_its_willing)).
%   Ad 2: God wills effects to proceed from definite causes, to keep
%   order in things; it would be superfluous only to seek other causes
%   as first and not dependent on the divine will.
ratio(st(i, 19, 5), ad(2),
      [ ex_causis_certis - prop(a, god, willing_effects_to_proceed_from_definite_causes) ],
      prop(a, god, willing_effects_to_proceed_from_definite_causes)).
%   Ad 3: effects that presuppose another effect depend not on God's
%   will alone; only first effects do.
ratio(st(i, 19, 5), ad(3),
      [ effectus_praesupponentes - prop(o, made_by_god_at_some_time, depending_on_the_divine_will_alone) ],
      prop(o, made_by_god_at_some_time, depending_on_the_divine_will_alone)).

%   Ad 1: the will of God is reasonable, not because anything is to Him
%   a cause of willing, but inasmuch as He wills one thing to be because
%   of another.
solutio(st(i, 19, 5), 1, distinguo(ratio_operandi_causa_volendi, sensus(diversis_actibus_volendi), sensus(uno_actu_volendi))).
solutio(st(i, 19, 5), 2, distinguo(scientiae_supervacuae, sensus(causae_quaesitae_ut_primae), sensus(causae_dependentes_a_voluntate_divina))).
solutio(st(i, 19, 5), 3, distinguo(ex_simplici_voluntate, sensus(de_primis_effectibus), sensus(de_effectibus_praesupponentibus_alium))).

st_cite(non_irrationabiliter, 'dicit Augustinus, libro octoginta trium quaest.: quis audeat dicere Deum irrationabiliter omnia condidisse?', 'Augustine says (QQ. lxxxiii): who would venture to say that God made all things irrationally?').
st_cite(ratio_operandi_causa_volendi, 'agenti voluntario, quod est ratio operandi, est etiam causa volendi; ergo voluntas Dei habet aliquam causam', 'to a voluntary agent, what is the reason of operating is the cause of willing; therefore the will of God has some cause').
st_cite(scientiae_supervacuae, 'si voluntatis eius non sit aliqua causa, non oportebit in omnibus rebus naturalibus aliam causam quaerere, nisi solam voluntatem divinam; et sic omnes scientiae essent supervacuae, quae causas aliquorum effectuum assignare nituntur',
        'if His will has no cause, we cannot seek in any natural things any other cause than the divine will; thus all science would be in vain, since science seeks to assign causes to effects').
st_cite(non_supervacuae, 'quod videtur inconveniens', 'this seems inadmissible').
st_cite(ex_simplici_voluntate, 'si voluntas Dei non habeat aliquam causam, sequitur quod omnia quae fiunt, dependeant ex simplici eius voluntate, et non habeant aliquam aliam causam', 'if the divine will has no cause, it follows that all things made depend on His simple will, and have no other cause').
st_cite(non_ex_simplici, 'quod est inconveniens', 'but this is not admissible').
st_cite(causa_maior_effectu, 'dicit Augustinus, in libro octoginta trium quaest.: omnis causa efficiens maior est eo quod efficitur', 'Augustine says (QQ. lxxxiii): every efficient cause is greater than the thing effected').
st_cite(nihil_maius_voluntate, 'nihil tamen maius est voluntate Dei; non ergo causa eius quaerenda est', 'but nothing is greater than the will of God; we must not then seek for a cause of it').
st_cite(uno_actu_vult_omnia, 'Deus autem, sicut uno actu omnia in essentia sua intelligit, ita uno actu vult omnia in sua bonitate', 'as God by one act understands all things in His essence, so by one act He wills all things in His goodness').
st_cite(idem_non_causa_sui, 'si uno actu velit finem et ea quae sunt ad finem, hoc esse non poterit, quia idem non est causa sui ipsius; vult ergo hoc esse propter hoc, sed non propter hoc vult hoc',
        'if a man wills in one act both end and means, the willing of the end cannot be the cause of his willing the means, for a thing cannot be its own cause; He wills this to be as means to that, but does not will this on account of that').
st_cite(ex_causis_certis, 'cum velit Deus effectus sic esse, ut ex causis certis proveniant, ad hoc quod servetur ordo in rebus; non est supervacuum, etiam cum voluntate Dei, alias causas quaerere',
        'since God wills effects to proceed from definite causes, for the preservation of order in the universe, it is not unreasonable to seek for causes secondary to the divine will').
st_cite(effectus_praesupponentes, 'quicumque effectus praesupponunt aliquem alium effectum, non dependent ex sola Dei voluntate, sed ex aliquo alio; sed primi effectus ex sola divina voluntate dependent',
        'whatever effects presuppose some other effect do not depend solely on the will of God, but on something else besides; but the first effect depends on the divine will alone').

%   ================================================================
%   a.6  Utrum voluntas Dei semper impleatur.

conclusio(st(i, 19, 6), prop(a, willed_by_god, coming_to_pass)).
conclusio(st(i, 19, 6), prop(e, voluntas_dei, impeded_by_a_defect_of_secondary_causes)).

ratio(st(i, 19, 6), obj(1),
      [ omnes_salvos_fieri - prop(a, salus_omnium_hominum, willed_by_god),
        non_ita_evenit - prop(e, salus_omnium_hominum, coming_to_pass) ],
      prop(o, willed_by_god, coming_to_pass)).
ratio(st(i, 19, 6), obj(2),
      [ sicut_scientia_ad_verum - if(prop(a, god, knowing_every_truth), prop(a, possible_good, willed_by_god)),
        scit_omne_verum - prop(a, god, knowing_every_truth),
        non_omne_bonum_fit - prop(o, possible_good, coming_to_pass) ],
      prop(o, willed_by_god, coming_to_pass)).
ratio(st(i, 19, 6), obj(3),
      [ non_excludit_causas_medias - prop(a, voluntas_dei, first_cause_not_excluding_secondary_causes),
        effectus_primae_impeditur - prop(a, first_cause_not_excluding_secondary_causes, impeded_by_a_defect_of_secondary_causes) ],
      prop(a, voluntas_dei, impeded_by_a_defect_of_secondary_causes)).
ratio(st(i, 19, 6), sed_contra,
      [ omnia_quaecumque_voluit - prop(a, willed_by_god, coming_to_pass) ],
      prop(a, willed_by_god, coming_to_pass)).
%   Nothing can fall outside the order of a universal cause, under
%   which all particular causes are included, as nothing can fall
%   outside the universal form of being; and the will of God is the
%   universal cause of all things.
ratio(st(i, 19, 6), respondeo(1),
      [ causa_universalis_omnium - prop(a, voluntas_dei, universal_cause_of_all_things),
        extra_ordinem_universalis - prop(e, universal_cause_of_all_things, impeded_by_a_defect_of_secondary_causes) ],
      prop(e, voluntas_dei, impeded_by_a_defect_of_secondary_causes)).
ratio(st(i, 19, 6), respondeo(2),
      [ effectum_consequitur - prop(a, willed_by_god, coming_to_pass) ],
      prop(a, willed_by_god, coming_to_pass)).
%   Ad 2: the act of knowing is as the known is in the knower, the act
%   of appetite is ordered to things as they are in themselves; God
%   knows every truth, but wills every good only in willing Himself, in
%   whom every good virtually exists.
ratio(st(i, 19, 6), ad(2),
      [ omne_bonum_virtualiter - prop(a, god, willing_every_good_only_in_willing_himself) ],
      prop(a, god, willing_every_good_only_in_willing_himself)).

%   Ad 1: of the three readings St Thomas gives, the third (Damascene):
%   it is said of the antecedent will, by which God wills all men to be
%   saved, not of the consequent will, which is to will simply.
solutio(st(i, 19, 6), 1, distinguo(omnes_salvos_fieri, sensus(voluntate_antecedente), sensus(voluntate_consequente))).
solutio(st(i, 19, 6), 2, distinguo(sicut_scientia_ad_verum, sensus(ut_cognitum_in_cognoscente), sensus(ut_res_in_seipsis))).
%   Ad 3: a first cause can be hindered by a defect of a secondary cause
%   only when it is not universally first, comprehending all causes
%   under itself.
solutio(st(i, 19, 6), 3, distinguo(effectus_primae_impeditur, sensus(causa_non_universaliter_prima), sensus(causa_universaliter_prima))).

st_cite(omnes_salvos_fieri, 'dicit apostolus, I ad Tim. II, quod Deus vult omnes homines salvos fieri, et ad agnitionem veritatis venire', 'the Apostle says (1 Tim. 2:4) that God will have all men to be saved, and to come to the knowledge of the truth').
st_cite(non_ita_evenit, 'sed hoc non ita evenit', 'but this does not happen').
st_cite(sicut_scientia_ad_verum, 'sicut se habet scientia ad verum, ita voluntas ad bonum; sed Deus scit omne verum; ergo vult omne bonum', 'as is the relation of knowledge to truth, so is that of the will to good; now God knows all truth; therefore He wills all good').
st_cite(scit_omne_verum, 'Deus scit omne verum', 'God knows all truth').
st_cite(non_omne_bonum_fit, 'non omne bonum fit, multa enim bona possunt fieri, quae non fiunt', 'not all good actually exists; for much more good might exist').
st_cite(non_excludit_causas_medias, 'voluntas Dei, cum sit causa prima, non excludit causas medias', 'since the will of God is the first cause, it does not exclude intermediate causes').
st_cite(effectus_primae_impeditur, 'effectus causae primae potest impediri per defectum causae secundae, sicut effectus virtutis motivae impeditur propter debilitatem tibiae', 'the effect of a first cause may be hindered by a defect of a secondary cause, as the effect of the motive power may be hindered by the weakness of the limb').
st_cite(omnia_quaecumque_voluit, 'dicitur in Psalmo CXIII: omnia quaecumque voluit Deus, fecit', 'it is said (Ps. 113:11): God hath done all things, whatsoever He would').
st_cite(causa_universalis_omnium, 'cum igitur voluntas Dei sit universalis causa omnium rerum', 'since, then, the will of God is the universal cause of all things').
st_cite(extra_ordinem_universalis, 'potest enim aliquid fieri extra ordinem alicuius causae particularis agentis, non autem extra ordinem alicuius causae universalis, sub qua omnes causae particulares comprehenduntur',
        'something may fall outside the order of any particular active cause, but not outside the order of the universal cause, under which all particular causes are included').
st_cite(effectum_consequitur, 'impossibile est quod divina voluntas suum effectum non consequatur; unde quod recedere videtur a divina voluntate secundum unum ordinem, relabitur in ipsam secundum alium',
        'it is impossible that the divine will should not produce its effect; hence that which seems to depart from the divine will in one order returns into it in another order').
st_cite(omne_bonum_virtualiter, 'Deus cognoscit omne verum, non tamen vult omne bonum, nisi inquantum vult se, in quo virtualiter omne bonum existit', 'God knows all truth, but does not will all good, except in so far as He wills Himself, in Whom all good virtually exists').

%   ================================================================
%   a.7  Utrum voluntas Dei sit mutabilis.

conclusio(st(i, 19, 7), prop(e, god, having_a_mutable_will)).

ratio(st(i, 19, 7), obj(1),
      [ poenitet_me - prop(a, god, repenting_of_what_he_has_made),
        poenitens_mutabilis - prop(a, repenting_of_what_he_has_made, having_a_mutable_will) ],
      prop(a, god, having_a_mutable_will)).
ratio(st(i, 19, 7), obj(2),
      [ agam_poenitentiam - prop(a, god, changing_his_sentence),
        mutans_sententiam - prop(a, changing_his_sentence, having_a_mutable_will) ],
      prop(a, god, having_a_mutable_will)).
ratio(st(i, 19, 7), obj(3),
      [ non_semper_eadem - prop(a, god, not_always_doing_the_same_things_voluntarily),
        non_eadem_mutabilis - prop(a, not_always_doing_the_same_things_voluntarily, having_a_mutable_will) ],
      prop(a, god, having_a_mutable_will)).
ratio(st(i, 19, 7), obj(4),
      [ potest_velle_et_non_velle - prop(a, god, able_to_will_and_not_to_will_the_same),
        potentia_ad_opposita - prop(a, able_to_will_and_not_to_will_the_same, having_a_mutable_will) ],
      prop(a, god, having_a_mutable_will)).
ratio(st(i, 19, 7), sed_contra,
      [ neque_ut_mutetur - prop(e, god, having_a_mutable_will) ],
      prop(e, god, having_a_mutable_will)).
%   To change one's will (not to will a change) is to begin to will
%   what one did not will, or to cease to will what one willed; which
%   cannot happen without a change in knowledge or in the disposition of
%   the substance of the one willing.  God's substance and knowledge are
%   altogether immutable (q.9 a.1, q.14 a.15).
ratio(st(i, 19, 7), respondeo,
      [ supra(st(i, 9, 1)) - prop(e, god, mutable),
        mutatio_voluntatis_praesupponit - prop(a, having_a_mutable_will, mutable) ],
      prop(e, god, having_a_mutable_will)).

%   Ad 1: "it repenteth me" is said metaphorically, by likeness to our
%   way of acting: God destroyed by the flood the man He had made.
solutio(st(i, 19, 7), 1, distinguo(poenitet_me, sensus(metaphorice), sensus(proprie))).
%   Ad 2: many things are in God's power, knowledge and will that are
%   not contained in the order of lower causes; the sentence spoken
%   according to lower causes may be changed, the will of God not.
solutio(st(i, 19, 7), 2, distinguo(mutans_sententiam, sensus(sententia_secundum_causam_primam), sensus(sententia_secundum_causas_inferiores))).
%   Ad 3: it follows that He wills a change, not that His will changes.
solutio(st(i, 19, 7), 3, distinguo(non_eadem_mutabilis, sensus(mutare_voluntatem), sensus(velle_mutationem))).
%   Ad 4: though His willing a thing is not absolutely necessary, it is
%   necessary by supposition, from the immutability of His will.
solutio(st(i, 19, 7), 4, distinguo(potest_velle_et_non_velle, sensus(absolute), sensus(ex_suppositione))).

st_cite(poenitet_me, 'dicit dominus Genes. VI: poenitet me fecisse hominem', 'the Lord says (Gn. 6:7): it repenteth Me that I have made man').
st_cite(poenitens_mutabilis, 'quemcumque poenitet de eo quod fecit, habet mutabilem voluntatem', 'whoever repents of doing what he has done has a changeable will').
st_cite(agam_poenitentiam, 'Ierem. XVIII, ex persona domini dicitur: loquar adversus gentem et adversus regnum, ut eradicem et destruam; sed si poenitentiam egerit gens illa a malo suo, agam et ego poenitentiam super malo quod cogitavi ut facerem ei',
        'it is said in the person of the Lord (Jer. 18:7,8): I will speak against a nation and against a kingdom, to root out, and to pull down and to destroy it; but if that nation shall repent of its evil, I also will repent of the evil that I have thought to do to them').
st_cite(mutans_sententiam, 'ergo Deus habet mutabilem voluntatem', 'therefore God has a changeable will').
st_cite(non_semper_eadem, 'quidquid Deus facit, voluntarie facit; sed Deus non semper eadem facit, nam quandoque praecepit legalia observari, quandoque prohibuit', 'whatever God does, He does voluntarily; but God does not always do the same thing, for at one time He ordered the law to be observed, and at another time forbade it').
st_cite(non_eadem_mutabilis, 'ergo habet mutabilem voluntatem', 'therefore He has a changeable will').
st_cite(potest_velle_et_non_velle, 'Deus non ex necessitate vult quod vult; ergo potest velle et non velle idem', 'God wills things not of necessity; therefore He can will and not will the same thing').
st_cite(potentia_ad_opposita, 'omne quod habet potentiam ad opposita, est mutabile; ergo Deus est mutabilis secundum voluntatem', 'whatever can incline to either of two opposites is changeable; therefore God is changeable as regards His will').
st_cite(neque_ut_mutetur, 'dicitur Num. XXIII: non est Deus, quasi homo, ut mentiatur; neque ut filius hominis, ut mutetur', 'it is said (Num. 23:19): God is not as a man, that He should lie, nor as the son of man, that He should be changed').
st_cite(mutatio_voluntatis_praesupponit, 'tunc voluntas mutaretur, si aliquis inciperet velle quod prius non voluit, vel desineret velle quod voluit; quod quidem accidere non potest, nisi praesupposita mutatione vel ex parte cognitionis, vel circa dispositionem substantiae ipsius volentis',
        'the will would be changed if one should begin to will what before he had not willed, or cease to will what he had willed before; this cannot happen unless we presuppose change either in the knowledge or in the disposition of the substance of the man that wills').

%   ================================================================
%   a.8  Utrum voluntas Dei necessitatem rebus volitis imponat.

conclusio(st(i, 19, 8), prop(i, willed_by_god, coming_about_of_necessity)).
conclusio(st(i, 19, 8), prop(o, willed_by_god, coming_about_of_necessity)).

ratio(st(i, 19, 8), obj(1),
      [ necesse_est_fieri - prop(a, willed_by_god, coming_about_of_necessity) ],
      prop(a, willed_by_god, coming_about_of_necessity)).
ratio(st(i, 19, 8), obj(2),
      [ causa_non_impedibilis - prop(a, effect_of_a_cause_that_cannot_be_hindered, coming_about_of_necessity),
        voluntati_quis_resistit - prop(a, willed_by_god, effect_of_a_cause_that_cannot_be_hindered) ],
      prop(a, willed_by_god, coming_about_of_necessity)).
ratio(st(i, 19, 8), obj(3),
      [ necessitas_ex_priori - prop(a, having_necessity_from_something_prior, coming_about_of_necessity),
        conditionalis_vera - prop(a, willed_by_god, having_necessity_from_something_prior) ],
      prop(a, willed_by_god, coming_about_of_necessity)).
ratio(st(i, 19, 8), sed_contra,
      [ perit_liberum_arbitrium - if(prop(a, willed_by_god, coming_about_of_necessity), prop(e, man, having_free_choice)),
        subintellecta - prop(i, man, having_free_choice) ],
      prop(o, willed_by_god, coming_about_of_necessity)).
%   The divine will is most efficacious, so things come about not only
%   as God wills, but in the mode He wills: some necessarily, some
%   contingently, for the order and completeness of the universe; and to
%   these He has fitted contingent causes.
ratio(st(i, 19, 8), respondeo(1),
      [ quaedam_contingenter - prop(i, willed_by_god, willed_to_come_about_contingently),
        modus_fiendi - prop(e, willed_to_come_about_contingently, coming_about_of_necessity) ],
      prop(o, willed_by_god, coming_about_of_necessity)).
ratio(st(i, 19, 8), respondeo(2),
      [ quaedam_necessario - prop(i, willed_by_god, willed_to_come_about_necessarily),
        efficacissima - prop(a, willed_to_come_about_necessarily, coming_about_of_necessity) ],
      prop(i, willed_by_god, coming_about_of_necessity)).

%   Ad 1: Augustine's words are of conditional necessity, not absolute:
%   "if God wills this, it must be" is necessarily true.
solutio(st(i, 19, 8), 1, distinguo(necesse_est_fieri, sensus(necessitas_conditionalis), sensus(necessitas_absoluta))).
%   Ad 2: from the very fact that nothing resists the divine will it
%   follows that things come about not only as He wills, but
%   contingently or necessarily, as He wills.
solutio(st(i, 19, 8), 2, distinguo(causa_non_impedibilis, sensus(de_causa_naturali), sensus(de_voluntate_efficacissima))).
%   Ad 3: posterior things have necessity from prior ones according to
%   the mode of the prior; so things done by the divine will have such
%   necessity as God wills them to have, absolute or conditional only.
solutio(st(i, 19, 8), 3, distinguo(necessitas_ex_priori, sensus(necessitas_quam_deus_absolutam_vult), sensus(necessitas_conditionalis_tantum))).

st_cite(necesse_est_fieri, 'dicit Augustinus, in Enchirid.: nullus fit salvus, nisi quem Deus voluerit salvari; et ideo rogandus est ut velit, quia necesse est fieri, si voluerit', 'Augustine says (Enchir. 103): no one is saved, except whom God has willed to be saved; He must therefore be asked to will it; for if He wills it, it must necessarily be').
st_cite(causa_non_impedibilis, 'omnis causa quae non potest impediri, ex necessitate suum effectum producit, quia et natura semper idem operatur, nisi aliquid impediat, ut dicitur in II Physic.', 'every cause that cannot be hindered produces its effect necessarily, because, as the Philosopher says (Phys. ii), nature always works in the same way, if there is nothing to hinder it').
st_cite(voluntati_quis_resistit, 'voluntas Dei non potest impediri, dicit enim apostolus, ad Rom. IX: voluntati enim eius quis resistit?', 'the will of God cannot be hindered, for the Apostle says (Rom. 9:19): who resisteth His will?').
st_cite(necessitas_ex_priori, 'illud quod habet necessitatem ex priori, est necessarium absolute, sicut animal mori est necessarium, quia est ex contrariis compositum', 'whatever is necessary from its antecedent cause is necessary absolutely; it is thus necessary that animals should die, being compounded of contrary elements').
st_cite(conditionalis_vera, 'res creatae a Deo, comparantur ad voluntatem divinam sicut ad aliquid prius, a quo habent necessitatem, cum haec conditionalis sit vera, si aliquid Deus vult, illud est; omnis autem conditionalis vera est necessaria',
        'things created by God are related to the divine will as to an antecedent cause, whereby they have necessity; for the conditional statement is true that if God wills a thing it comes to pass, and every true conditional statement is necessary').
st_cite(perit_liberum_arbitrium, 'omnia bona quae fiunt, Deus vult fieri; si igitur eius voluntas imponat rebus volitis necessitatem, sequitur quod omnia bona ex necessitate eveniunt; et sic perit liberum arbitrium et consilium, et omnia huiusmodi',
        'all good things that exist God wills to be; if therefore His will imposes necessity on things willed, it follows that all good happens of necessity; and thus there is an end of free will, counsel, and all other such things').
st_cite(quaedam_contingenter, 'vult autem quaedam fieri Deus necessario, et quaedam contingenter, ut sit ordo in rebus, ad complementum universi', 'God wills some things to be done necessarily, some contingently, to the right ordering of things, for the building up of the universe').
st_cite(modus_fiendi, 'cum igitur voluntas divina sit efficacissima, non solum sequitur quod fiant ea quae Deus vult fieri; sed quod eo modo fiant, quo Deus ea fieri vult; quibusdam autem aptavit causas contingentes defectibiles, ex quibus effectus contingenter eveniunt',
        'since the divine will is perfectly efficacious, it follows not only that things are done which God wills to be done, but also that they are done in the way that He wills; and to some effects He has attached contingent and defectible causes, from which arise contingent effects').
st_cite(quaedam_necessario, 'quibusdam effectibus aptavit causas necessarias, quae deficere non possunt', 'to some effects He has attached necessary causes, that cannot fail').
st_cite(efficacissima, 'ex quibus effectus de necessitate proveniunt', 'from which the effects follow necessarily').

%   ================================================================
%   a.9  Utrum Deus velit mala.

conclusio(st(i, 19, 9), prop(e, evil, willed_by_god_as_such)).
conclusio(st(i, 19, 9), prop(e, evil_of_fault, willed_by_god_in_any_way)).
conclusio(st(i, 19, 9), prop(a, evil_of_natural_defect_or_penalty, willed_by_god_by_accident)).
conclusio(st(i, 19, 9), prop(e, god, willing_that_evils_of_fault_come_about)).

ratio(st(i, 19, 9), obj(1),
      [ omne_bonum_quod_fit - prop(a, good_that_comes_about, willed_by_god_as_such),
        mala_fieri_bonum - prop(a, evil, good_that_comes_about) ],
      prop(a, evil, willed_by_god_as_such)).
ratio(st(i, 19, 9), obj(2),
      [ ad_perfectionem_universi - prop(a, evil, contributing_to_the_perfection_of_the_universe),
        vult_perfectionem_universi - prop(a, contributing_to_the_perfection_of_the_universe, willed_by_god_as_such) ],
      prop(a, evil, willed_by_god_as_such)).
ratio(st(i, 19, 9), obj(3),
      [ contradictorie_opposita - if(prop(e, god, willing_that_evils_of_fault_do_not_come_about), prop(a, god, willing_that_evils_of_fault_come_about)),
        non_vult_mala_non_fieri - prop(e, god, willing_that_evils_of_fault_do_not_come_about) ],
      prop(a, god, willing_that_evils_of_fault_come_about)).
ratio(st(i, 19, 9), sed_contra,
      [ deo_auctore_non_deterior - prop(e, willed_by_god_as_such, making_something_worse),
        quolibet_malo_deterius - prop(a, evil, making_something_worse) ],
      prop(e, evil, willed_by_god_as_such)).
%   The ratio of good is the ratio of the appetible, and evil is
%   opposed to good; so no evil as such is desired by any appetite.
ratio(st(i, 19, 9), respondeo(1),
      [ ratio_boni_appetibilis - prop(a, willed_by_god_as_such, good),
        malum_opponitur_bono - prop(e, evil, good) ],
      prop(e, evil, willed_by_god_as_such)).
%   Evil is desired by accident only as joined to a good more desired
%   than the good it deprives of; God wills no good more than His own
%   goodness, so evil of fault, which deprives of order to the divine
%   good, He in no way wills.
ratio(st(i, 19, 9), respondeo(2),
      [ privat_ordinem_ad_bonum_divinum - prop(a, evil_of_fault, depriving_of_order_to_the_divine_good),
        nullum_bonum_magis - prop(e, depriving_of_order_to_the_divine_good, willed_by_god_in_any_way) ],
      prop(e, evil_of_fault, willed_by_god_in_any_way)).
%   Evil of natural defect or of penalty He wills by willing a good to
%   which it is joined: willing justice, He wills punishment; willing
%   the order of nature, that some things be naturally corrupted.
ratio(st(i, 19, 9), respondeo(3),
      [ volendo_iustitiam - prop(a, evil_of_natural_defect_or_penalty, joined_to_a_good_god_wills),
        per_accidens_appetitur - prop(a, joined_to_a_good_god_wills, willed_by_god_by_accident) ],
      prop(a, evil_of_natural_defect_or_penalty, willed_by_god_by_accident)).
ratio(st(i, 19, 9), respondeo(4),
      [ malum_culpae_nullo_modo - prop(e, god, willing_that_evils_of_fault_come_about) ],
      prop(e, god, willing_that_evils_of_fault_come_about)).
%   Ad 3: to will that evils be done and to will that they be not done
%   are not contradictories, both being affirmative; God wills neither,
%   but wills to permit evils to be done, and this is good.
ratio(st(i, 19, 9), ad(3),
      [ vult_permittere - prop(a, god, willing_to_permit_evils_to_come_about) ],
      prop(a, god, willing_to_permit_evils_to_come_about)).

%   Ad 1: evil is not ordered to good of itself, but by accident;
%   nothing is judged by what belongs to it by accident.
solutio(st(i, 19, 9), 1, distinguo(mala_fieri_bonum, sensus(per_accidens), sensus(per_se))).
%   Ad 2: evil works towards the perfection and beauty of the universe
%   only by accident.
solutio(st(i, 19, 9), 2, distinguo(ad_perfectionem_universi, sensus(per_accidens), sensus(per_se))).
solutio(st(i, 19, 9), 3, nego(contradictorie_opposita)).

st_cite(omne_bonum_quod_fit, 'omne enim bonum quod fit, Deus vult', 'every good that exists, God wills').
st_cite(mala_fieri_bonum, 'mala fieri bonum est, dicit enim Augustinus, in Enchirid.: quamvis ea quae mala sunt, inquantum mala sunt, non sint bona; tamen, ut non solum bona, sed etiam ut sint mala, bonum est',
        'it is a good that evil should exist, for Augustine says (Enchir. 95): although evil in so far as it is evil is not a good, yet it is good that not only good things should exist, but also evil things').
st_cite(ad_perfectionem_universi, 'dicit Dionysius, IV cap. de Div. Nom.: erit malum ad omnis (idest universi) perfectionem conferens; et Augustinus dicit, in Enchirid.: ex omnibus consistit universitatis admirabilis pulchritudo; in qua etiam illud quod malum dicitur, bene ordinatum, et loco suo positum, eminentius commendat bona',
        'Dionysius says (Div. Nom. iv): evil would conduce to the perfection of everything, i.e. the universe; and Augustine says (Enchir. 10,11): out of all things is built up the admirable beauty of the universe, wherein even that which is called evil, properly ordered and disposed, commends the good more evidently').
st_cite(vult_perfectionem_universi, 'Deus vult omne illud quod pertinet ad perfectionem et decorem universi, quia hoc est quod Deus maxime vult in creaturis', 'God wills all that appertains to the perfection and beauty of the universe, for this is what God desires above all things in His creatures').
st_cite(contradictorie_opposita, 'mala fieri, et non fieri, sunt contradictorie opposita; ergo Deus vult mala fieri', 'that evil should exist, and should not exist, are contradictory opposites; therefore God wills that evil should exist').
st_cite(non_vult_mala_non_fieri, 'Deus non vult mala non fieri, quia, cum mala quaedam fiant, non semper voluntas Dei impleretur', 'God does not will that evil should not exist; otherwise, since various evils do exist, God\'s will would not always be fulfilled').
st_cite(deo_auctore_non_deterior, 'dicit Augustinus, in libro octoginta trium quaest.: nullo sapiente homine auctore, fit homo deterior; est autem Deus omni sapiente homine praestantior; multo igitur minus, Deo auctore, fit aliquis deterior; illo autem auctore cum dicitur, illo volente dicitur',
        'Augustine says (QQ. lxxxiii): no wise man is the cause of another man becoming worse; now God surpasses all men in wisdom; much less therefore is God the cause of man becoming worse; and when He is said to be the cause of a thing, He is said to will it').
st_cite(quolibet_malo_deterius, 'constat autem quod quolibet malo fit aliquid deterius; ergo Deus non vult mala', 'it is manifest that by every evil some thing is made worse; therefore God does not will evil').
st_cite(ratio_boni_appetibilis, 'cum ratio boni sit ratio appetibilis, ut supra dictum est', 'since the ratio of good is the ratio of appetibility, as said before').
st_cite(malum_opponitur_bono, 'malum autem opponatur bono; impossibile est quod aliquod malum, inquantum huiusmodi, appetatur, neque appetitu naturali, neque animali, neque intellectuali, qui est voluntas',
        'and since evil is opposed to good, it is impossible that any evil, as such, should be sought for by the appetite, either natural, or animal, or by the intellectual appetite which is the will').
st_cite(privat_ordinem_ad_bonum_divinum, 'malum culpae, quod privat ordinem ad bonum divinum', 'the evil of sin, which deprives of right order towards the divine good').
st_cite(nullum_bonum_magis, 'nunquam igitur appeteretur malum, nec per accidens, nisi bonum cui coniungitur malum, magis appeteretur quam bonum quod privatur per malum; nullum autem bonum Deus magis vult quam suam bonitatem; unde malum culpae Deus nullo modo vult',
        'evil would never be sought after, not even accidentally, unless the good that accompanies the evil were more desired than the good of which the evil is the privation; now God wills no good more than He wills His own goodness; hence He in no way wills the evil of sin').
st_cite(volendo_iustitiam, 'malum naturalis defectus, vel malum poenae vult, volendo aliquod bonum, cui coniungitur tale malum, sicut, volendo iustitiam, vult poenam; et volendo ordinem naturae servari, vult quaedam naturaliter corrumpi',
        'He wills the evil of natural defect, or of punishment, by willing the good to which such evils are attached; thus in willing justice He wills punishment; and in willing the preservation of the natural order, He wills some things to be naturally corrupted').
st_cite(per_accidens_appetitur, 'aliquod malum appetitur per accidens, inquantum consequitur ad aliquod bonum', 'evil may be sought accidentally, so far as it accompanies some good').
st_cite(malum_culpae_nullo_modo, 'malum culpae, quod privat ordinem ad bonum divinum, Deus nullo modo vult', 'the evil of sin, which deprives of right order towards the divine good, God in no way wills').
st_cite(vult_permittere, 'velle mala fieri, et velle mala non fieri, non opponuntur contradictorie, cum utrumque sit affirmativum; Deus igitur neque vult mala fieri, neque vult mala non fieri, sed vult permittere mala fieri; et hoc est bonum',
        'to will evil to be done, and to will it not to be done, are not contradictorily opposed, since both are affirmative; God therefore neither wills evil to be done, nor wills it not to be done, but wills to permit evil to be done; and this is a good').

%   ================================================================
%   a.10  Utrum Deus habeat liberum arbitrium.

conclusio(st(i, 19, 10), prop(a, god, having_free_choice)).

ratio(st(i, 19, 10), obj(1),
      [ solus_deus_non_peccat - prop(e, god, able_to_be_bent_either_way),
        cetera_liberi_arbitrii - prop(a, having_free_choice, able_to_be_bent_either_way) ],
      prop(e, god, having_free_choice)).
ratio(st(i, 19, 10), obj(2),
      [ facultas_eligendi_malum - prop(a, having_free_choice, able_to_choose_evil),
        deus_non_vult_malum - prop(e, god, able_to_choose_evil) ],
      prop(e, god, having_free_choice)).
ratio(st(i, 19, 10), sed_contra,
      [ pro_liberae_voluntatis_arbitrio - prop(a, god, having_free_choice) ],
      prop(a, god, having_free_choice)).
%   We have free choice of what we do not will of necessity or by
%   natural instinct; God wills His goodness of necessity, other things
%   not (a.3).
ratio(st(i, 19, 10), respondeo,
      [ ex(st(i, 19, 3)) - prop(a, god, willing_some_things_not_of_necessity),
        respectu_non_necessariorum - prop(a, willing_some_things_not_of_necessity, having_free_choice) ],
      prop(a, god, having_free_choice)).

%   Ad 1: Jerome excludes free choice from God not simply, but only as
%   to the turning aside to sin.
solutio(st(i, 19, 10), 1, distinguo(cetera_liberi_arbitrii, sensus(liberum_arbitrium_creaturae), sensus(liberum_arbitrium_simpliciter))).
%   Ad 2: God cannot will the evil of fault; yet He is related to
%   opposites, since He can will this to be or not to be.
solutio(st(i, 19, 10), 2, distinguo(facultas_eligendi_malum, sensus(ad_opposita), sensus(ad_malum_culpae))).

st_cite(solus_deus_non_peccat, 'dicit Hieronymus, in homilia de filio prodigo: solus Deus est, in quem peccatum non cadit, nec cadere potest', 'Jerome says, in a homily on the prodigal son: God alone is He who is not liable to sin, nor can be liable').
st_cite(cetera_liberi_arbitrii, 'cetera, cum sint liberi arbitrii, in utramque partem flecti possunt', 'all others, as having free-will, can be inclined to either side').
st_cite(facultas_eligendi_malum, 'liberum arbitrium est facultas rationis et voluntatis, qua bonum et malum eligitur', 'free-will is the faculty of the reason and will, by which good and evil are chosen').
st_cite(deus_non_vult_malum, 'Deus non vult malum, ut dictum est; ergo liberum arbitrium non est in Deo', 'God does not will evil, as has been said; therefore there is not free-will in God').
st_cite(pro_liberae_voluntatis_arbitrio, 'dicit Ambrosius, in libro de fide: spiritus sanctus dividit singulis prout vult, idest pro liberae voluntatis arbitrio, non necessitatis obsequio', 'Ambrose says (De Fide ii, 3): the Holy Spirit divideth unto each one as He will, namely, according to the free choice of the will, not in obedience to necessity').
st_cite(respectu_non_necessariorum, 'liberum arbitrium habemus respectu eorum quae non necessario volumus, vel naturali instinctu; respectu illorum quae non ex necessitate vult, liberum arbitrium habet', 'we have free-will with respect to what we will not of necessity, nor by natural instinct; in respect of what He does not will necessarily, He has free-will').

%   ================================================================
%   a.11  Utrum sit distinguenda in Deo voluntas signi.

conclusio(st(i, 19, 11), prop(a, sign_of_will_in_us, called_metaphorically_the_will_of_god)).
conclusio(st(i, 19, 11), prop(a, voluntas_dei, distinguished_into_will_of_good_pleasure_and_will_of_sign)).

ratio(st(i, 19, 11), obj(1),
      [ sicut_scientia_causa - if(prop(e, sign_of_knowledge_in_us, called_metaphorically_the_knowledge_of_god), prop(e, sign_of_will_in_us, called_metaphorically_the_will_of_god)),
        scientiae_non_signa - prop(e, sign_of_knowledge_in_us, called_metaphorically_the_knowledge_of_god) ],
      prop(e, sign_of_will_in_us, called_metaphorically_the_will_of_god)).
ratio(st(i, 19, 11), obj(2),
      [ signum_falsum_aut_superfluum - prop(a, sign_of_will_in_us, false_or_superfluous_if_assigned_to_god),
        non_assignanda - prop(e, false_or_superfluous_if_assigned_to_god, called_metaphorically_the_will_of_god) ],
      prop(e, sign_of_will_in_us, called_metaphorically_the_will_of_god)).
ratio(st(i, 19, 11), sed_contra,
      [ in_omnes_voluntates_eius - prop(a, sign_of_will_in_us, called_metaphorically_the_will_of_god) ],
      prop(a, sign_of_will_in_us, called_metaphorically_the_will_of_god)).
%   When human passions are predicated of God metaphorically, it is by
%   likeness of effect: what is the sign of the passion in us is
%   signified in God by its name, as punishment by "anger".  So what is
%   in us a sign of will is sometimes called will in God, as a precept.
%   But will is also said of God properly, anger never: so in God will
%   properly said (of good pleasure) is distinguished from will
%   metaphorically said (of sign).
ratio(st(i, 19, 11), respondeo(1),
      [ secundum_similitudinem_effectus - prop(a, sign_of_will_in_us, called_metaphorically_the_will_of_god) ],
      prop(a, sign_of_will_in_us, called_metaphorically_the_will_of_god)).
ratio(st(i, 19, 11), respondeo(2),
      [ voluntas_proprie_de_deo - prop(a, voluntas_dei, said_of_god_both_properly_and_metaphorically),
        proprie_et_metaphorice_dicta - prop(a, said_of_god_both_properly_and_metaphorically, distinguished_into_will_of_good_pleasure_and_will_of_sign) ],
      prop(a, voluntas_dei, distinguished_into_will_of_good_pleasure_and_will_of_sign)).
%   Ad 1: knowledge is not the cause of what is done except through the
%   will; so a sign is not attributed to knowledge as to the will.
ratio(st(i, 19, 11), ad(1),
      [ scientia_non_causa_nisi_per_voluntatem - prop(a, scientia_dei, cause_of_things_only_through_the_will) ],
      prop(a, scientia_dei, cause_of_things_only_through_the_will)).

solutio(st(i, 19, 11), 1, nego(sicut_scientia_causa)).
%   Ad 2: signs of will are called divine wills not as signs that God
%   wills, but because what in us are signs of willing are called
%   divine wills in God.
solutio(st(i, 19, 11), 2, distinguo(signum_falsum_aut_superfluum, sensus(ut_signum_quod_deus_velit), sensus(ut_quod_in_nobis_signum_est))).

st_cite(sicut_scientia_causa, 'sicut enim voluntas Dei est causa rerum, ita et scientia; sed non assignantur aliqua signa ex parte divinae scientiae; ergo neque debent assignari aliqua signa ex parte divinae voluntatis', 'as the will of God is the cause of things, so is His knowledge; but no signs are assigned on the part of the divine knowledge; therefore no signs should be assigned on the part of the divine will').
st_cite(scientiae_non_signa, 'non assignantur aliqua signa ex parte divinae scientiae', 'no signs are assigned on the part of the divine knowledge').
st_cite(signum_falsum_aut_superfluum, 'omne signum quod non concordat ei cuius est signum, est falsum; si igitur signa quae assignantur circa voluntatem divinam, non concordant divinae voluntati, sunt falsa, si autem concordant, superflue assignantur',
        'every sign that is not in harmony with that of which it is the sign is false; if therefore the signs assigned to the divine will are not in harmony with that will, they are false; but if they are in harmony, they are superfluous').
st_cite(non_assignanda, 'non igitur sunt aliqua signa circa voluntatem divinam assignanda', 'no signs therefore must be assigned to the divine will').
st_cite(in_omnes_voluntates_eius, 'voluntas Dei est una, cum ipsa sit Dei essentia; quandoque autem pluraliter significatur, ut cum dicitur: magna opera domini, exquisita in omnes voluntates eius; ergo oportet quod aliquando signum voluntatis pro voluntate accipiatur',
        'the will of God is one, since it is the very essence of God; yet sometimes it is spoken of as many, as in the words of Ps. 110:2: great are the works of the Lord, sought out according to all His wills; therefore sometimes the sign must be taken for the will').
st_cite(secundum_similitudinem_effectus, 'id quod solet esse in nobis signum voluntatis, quandoque metaphorice in Deo voluntas dicitur; sicut, cum aliquis praecipit aliquid, signum est quod velit illud fieri, unde praeceptum divinum quandoque metaphorice voluntas Dei dicitur',
        'what is usually with us an expression of will is sometimes metaphorically called will in God; just as when anyone lays down a precept, it is a sign that he wishes that precept obeyed; hence a divine precept is sometimes called by metaphor the will of God').
st_cite(voluntas_proprie_de_deo, 'hoc distat inter voluntatem et iram, quia ira de Deo nunquam proprie dicitur, cum in suo principali intellectu includat passionem, voluntas autem proprie de Deo dicitur', 'there is this difference between will and anger, that anger is never attributed properly to God, since in its primary meaning it includes passion; whereas will is attributed to Him properly').
st_cite(proprie_et_metaphorice_dicta, 'et ideo in Deo distinguitur voluntas proprie, et metaphorice dicta; voluntas enim proprie dicta, vocatur voluntas beneplaciti, voluntas autem metaphorice dicta, est voluntas signi', 'therefore in God there are distinguished will in its proper sense, and will as attributed to Him by metaphor; will in its proper sense is called the will of good pleasure; and will metaphorically taken is the will of expression').
st_cite(scientia_non_causa_nisi_per_voluntatem, 'scientia non est causa eorum quae fiunt, nisi per voluntatem, non enim quae scimus facimus, nisi velimus; et ideo signum non attribuitur scientiae, sicut attribuitur voluntati',
        'knowledge is not the cause of a thing being done, unless through the will; for we do not put into act what we know, unless we will to do so; accordingly signs are not attributed to knowledge, but to will').

%   ================================================================
%   a.12  Utrum convenienter ponantur circa divinam voluntatem quinque
%   signa.  (There is no sed contra.)

conclusio(st(i, 19, 12), prop(a, quinque_signa_voluntatis, fittingly_assigned_as_signs_of_the_divine_will)).
conclusio(st(i, 19, 12), prop(a, operatio_dei, sign_of_the_divine_will)).

ratio(st(i, 19, 12), obj(1),
      [ eadem_praecipit_et_operatur - prop(a, quinque_signa_voluntatis, bearing_at_times_on_the_same_thing),
        non_ex_opposito_dividenda - prop(e, bearing_at_times_on_the_same_thing, fittingly_assigned_as_signs_of_the_divine_will) ],
      prop(e, quinque_signa_voluntatis, fittingly_assigned_as_signs_of_the_divine_will)).
ratio(st(i, 19, 12), obj(2),
      [ nihil_operatur_nisi_volens - prop(a, operatio_dei, of_the_will_of_good_pleasure),
        signum_distinguitur_a_beneplacito - prop(e, of_the_will_of_good_pleasure, sign_of_the_divine_will) ],
      prop(e, operatio_dei, sign_of_the_divine_will)).
ratio(st(i, 19, 12), obj(3),
      [ non_unius_ordinis - prop(e, quinque_signa_voluntatis, of_one_order),
        unius_divisionis_unius_ordinis - prop(a, fittingly_assigned_as_signs_of_the_divine_will, of_one_order) ],
      prop(e, quinque_signa_voluntatis, fittingly_assigned_as_signs_of_the_divine_will)).
ratio(st(i, 19, 12), obj(4),
      [ unum_signum_mali - prop(a, quinque_signa_voluntatis, assigning_fewer_signs_to_evil_than_to_good),
        malum_pluribus_modis - prop(e, assigning_fewer_signs_to_evil_than_to_good, fittingly_assigned_as_signs_of_the_divine_will) ],
      prop(e, quinque_signa_voluntatis, fittingly_assigned_as_signs_of_the_divine_will)).
%   Signs of will are the ways in which we are accustomed to show that
%   we will something: by oneself, directly (operation) or indirectly,
%   by not hindering (permission); or by another, by necessary
%   inducement (precept and prohibition) or by persuasion (counsel).
ratio(st(i, 19, 12), respondeo(1),
      [ quibus_declaramus - prop(a, quinque_signa_voluntatis, way_of_showing_that_one_wills_something),
        tanquam_signa_voluntatis - prop(a, way_of_showing_that_one_wills_something, fittingly_assigned_as_signs_of_the_divine_will) ],
      prop(a, quinque_signa_voluntatis, fittingly_assigned_as_signs_of_the_divine_will)).
ratio(st(i, 19, 12), respondeo(2),
      [ directe_operatio - prop(a, operatio_dei, sign_of_the_divine_will) ],
      prop(a, operatio_dei, sign_of_the_divine_will)).

%   Ad 1: nothing prevents one from showing in diverse ways that he
%   wills the same thing, as many names signify the same thing.
solutio(st(i, 19, 12), 1, distinguo(non_ex_opposito_dividenda, sensus(idem_modus_declarandi), sensus(diversi_modi_declarandi))).
%   Ad 2: God may be metaphorically said to will what He properly wills;
%   so nothing prevents the same from being of the will of good
%   pleasure and of the will of sign.
solutio(st(i, 19, 12), 2, distinguo(signum_distinguitur_a_beneplacito, sensus(secundum_rationem), sensus(ut_de_eodem_esse_non_possint))).
%   Ad 3: the rational creature is master of its own act, so special
%   signs are assigned regarding it; other creatures act only as moved
%   by the divine operation, so only operation and permission apply.
solutio(st(i, 19, 12), 3, distinguo(non_unius_ordinis, sensus(quantum_ad_creaturas_quas_respiciunt), sensus(quantum_ad_modos_declarandi))).
%   Ad 4: all evil of fault agrees in being at variance with the divine
%   will, so one sign is assigned to evil; goods stand diversely to the
%   divine goodness, so precept and counsel.
solutio(st(i, 19, 12), 4, distinguo(malum_pluribus_modis, sensus(mala_ut_multipliciter_contingunt), sensus(mala_ut_discordant_a_voluntate_divina))).

st_cite(eadem_praecipit_et_operatur, 'eadem quae nobis praecipit Deus vel consulit, in nobis quandoque operatur, et eadem quae prohibet, quandoque permittit', 'the same things that God bids us do by His precept or counsel, these He sometimes operates in us; and the same things that He prohibits, these He sometimes permits').
st_cite(non_ex_opposito_dividenda, 'ergo non debent ex opposito dividi', 'they ought not therefore to be enumerated as distinct').
st_cite(nihil_operatur_nisi_volens, 'nihil Deus operatur, nisi volens, ut dicitur Sap. XI', 'God works nothing unless He wills it, as the Scripture says (Wis. 11:26)').
st_cite(signum_distinguitur_a_beneplacito, 'voluntas signi distinguitur a voluntate beneplaciti; ergo operatio sub voluntate signi comprehendi non debet', 'the will as expressed by signs is distinct from the will of good pleasure; therefore operation ought not to be comprehended in the will as expressed by signs').
st_cite(non_unius_ordinis, 'operatio et permissio communiter ad omnes creaturas pertinent; sed praeceptum, consilium et prohibitio pertinent ad solam rationalem creaturam; ergo non veniunt convenienter in unam divisionem, cum non sint unius ordinis',
        'operation and permission appertain to all creatures in common; but precept, counsel, and prohibition belong to rational creatures only; therefore they do not come under one division, not being of one order').
st_cite(unius_divisionis_unius_ordinis, 'non veniunt convenienter in unam divisionem, cum non sint unius ordinis', 'they do not come fittingly under one division, not being of one order').
st_cite(unum_signum_mali, 'inconvenienter igitur respectu mali assignatur unum signum tantum, scilicet prohibitio; respectu vero boni, duo signa, scilicet consilium et praeceptum', 'it is not right, therefore, to assign one sign only in the case of evil, namely, prohibition; and two, namely, counsel and precept, in the case of good').
st_cite(malum_pluribus_modis, 'malum pluribus modis contingit quam bonum, quia bonum contingit uno modo, sed malum omnifariam, ut patet per philosophum in II Ethic., et per Dionysium in IV cap. de Div. Nom.', 'evil happens in more ways than good, since good happens in one way, but evil in all kinds of ways, as declared by the Philosopher (Ethic. ii) and by Dionysius (Div. Nom. iv)').
st_cite(quibus_declaramus, 'huiusmodi signa voluntatis dicuntur ea, quibus consuevimus demonstrare nos aliquid velle', 'these signs of will are called such because by them we are accustomed to show that we will something').
st_cite(tanquam_signa_voluntatis, 'quia igitur his modis declaratur aliquem velle aliquid, propter hoc ista quinque nominantur interdum nomine voluntatis divinae, tanquam signa voluntatis', 'since a man is shown to will something by these means, these five are sometimes denominated with regard to the divine will, as the signs of that will').
st_cite(directe_operatio, 'directe quidem, cum per se aliquid operatur, et quantum ad hoc, dicitur esse signum operatio', 'directly, when he does a thing himself; and in that way the sign is operation').
