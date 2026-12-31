/*  summa/prima_pars/q082.pl -- I q.82, the will.

    De voluntate: whether the will desires something of necessity (a.1),
    whether it desires of necessity whatever it desires (a.2), whether it
    is a higher power than the intellect (a.3), whether it moves the
    intellect (a.4), and whether it is divided into irascible and
    concupiscible (a.5).  Texts are in summa/data/prima_pars/q082.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum voluntas aliquid ex necessitate appetat.

conclusio(st(i, 82, 1), prop(a, voluntas, desiring_something_of_necessity)).
conclusio(st(i, 82, 1), prop(e, voluntas, subject_to_the_necessity_of_coercion)).

ratio(st(i, 82, 1), obj(1),
      [ si_aliquid_est_necessarium_non_est_voluntarium - prop(e, desiring_something_of_necessity, whose_desires_are_voluntary),
        omne_quod_voluntas_appetit_est_voluntarium - prop(a, voluntas, whose_desires_are_voluntary) ],
      prop(e, voluntas, desiring_something_of_necessity)).
ratio(st(i, 82, 1), obj(2),
      [ voluntas_est_potestas_rationalis - prop(a, voluntas, a_rational_power),
        potestates_rationales_se_habent_ad_opposita - prop(a, a_rational_power, extending_to_opposites),
        ad_nihil_ergo_de_necessitate_determinatur - prop(e, extending_to_opposites, desiring_something_of_necessity) ],
      prop(e, voluntas, desiring_something_of_necessity)).
ratio(st(i, 82, 1), obj(3),
      [ secundum_voluntatem_sumus_domini_nostrorum_actuum - prop(a, voluntas, by_which_we_are_masters_of_our_acts),
        eius_quod_ex_necessitate_est_non_sumus_domini - prop(e, by_which_we_are_masters_of_our_acts, desiring_something_of_necessity) ],
      prop(e, voluntas, desiring_something_of_necessity)).
ratio(st(i, 82, 1), sed_contra,
      [ beatitudinem_omnes_una_voluntate_appetunt - prop(a, voluntas, by_which_all_desire_happiness),
        si_non_esset_necessarium_deficeret_in_paucioribus - prop(a, by_which_all_desire_happiness, desiring_something_of_necessity) ],
      prop(a, voluntas, desiring_something_of_necessity)).
%   The necessity of coercion is altogether repugnant to the will: what
%   is violent is against the inclination of a thing, and the movement
%   of the will is an inclination to something.
ratio(st(i, 82, 1), respondeo(1),
      [ violentum_est_contra_inclinationem_rei - prop(e, whose_movement_is_an_inclination, subject_to_the_necessity_of_coercion),
        motus_voluntatis_est_inclinatio_quaedam - prop(a, voluntas, whose_movement_is_an_inclination) ],
      prop(e, voluntas, subject_to_the_necessity_of_coercion)).
%   Natural necessity is not repugnant to the will: as the intellect
%   adheres of necessity to first principles, so the will to the last
%   end, which is happiness; for what belongs to a thing naturally and
%   immovably must be the foundation of all else.
ratio(st(i, 82, 1), respondeo(2),
      [ sicut_intellectus_primis_principiis_ita_voluntas_ultimo_fini - prop(a, voluntas, related_to_the_last_end_as_the_intellect_to_first_principles),
        quod_naturaliter_et_immobiliter_convenit_est_fundamentum - prop(a, related_to_the_last_end_as_the_intellect_to_first_principles, adhering_of_necessity_to_the_last_end),
        inhaerens_ultimo_fini_aliquid_ex_necessitate_appetit - prop(a, adhering_of_necessity_to_the_last_end, desiring_something_of_necessity) ],
      prop(a, voluntas, desiring_something_of_necessity)).

%   Ad 1: Augustine speaks of the necessity of coercion; natural
%   necessity does not take away the liberty of the will.
solutio(st(i, 82, 1), 1, distinguo(si_aliquid_est_necessarium_non_est_voluntarium, sensus(de_necessario_necessitate_coactionis), sensus(de_necessario_necessitate_naturali))).
%   Ad 2: as desiring something naturally, the will corresponds rather
%   to the intellect of natural principles than to reason, and so is
%   rather an intellectual than a rational power.
solutio(st(i, 82, 1), 2, distinguo(voluntas_est_potestas_rationalis, sensus(non_secundum_quod_aliquid_naturaliter_vult), sensus(secundum_quod_aliquid_naturaliter_vult))).
%   Ad 3: we are masters of our acts by choosing, and choice is of what
%   is for the end, not of the last end.
solutio(st(i, 82, 1), 3, distinguo(eius_quod_ex_necessitate_est_non_sumus_domini, sensus(quantum_ad_ea_quae_sunt_ad_finem), sensus(quantum_ad_appetitum_ultimi_finis))).

st_cite(si_aliquid_est_necessarium_non_est_voluntarium, 'dicit enim Augustinus, in V de Civ. Dei, quod si aliquid est necessarium, non est voluntarium', 'for Augustine says (De Civ. Dei v, 10) that if anything is necessary, it is not voluntary').
st_cite(omne_quod_voluntas_appetit_est_voluntarium, 'sed omne quod voluntas appetit, est voluntarium', 'but whatever the will desires is voluntary').
st_cite(voluntas_est_potestas_rationalis, 'sed voluntas est potestas rationalis, quia, ut dicitur in III de anima, voluntas in ratione est', 'but the will is a rational power, because, as he says (De Anima iii, 9), "the will is in the reason"').
st_cite(potestates_rationales_se_habent_ad_opposita, 'potestates rationales, secundum philosophum, se habent ad opposita', 'the rational powers, according to the Philosopher (Metaph. viii, 2), extend to opposite things').
st_cite(ad_nihil_ergo_de_necessitate_determinatur, 'ergo voluntas se habet ad opposita. Ad nihil ergo de necessitate determinatur', 'therefore the will extends to opposite things, and therefore it is determined to nothing of necessity').
st_cite(secundum_voluntatem_sumus_domini_nostrorum_actuum, 'secundum voluntatem sumus domini nostrorum actuum', 'by the will we are masters of our own actions').
st_cite(eius_quod_ex_necessitate_est_non_sumus_domini, 'sed eius quod ex necessitate est, non sumus domini', 'but we are not masters of that which is of necessity').
st_cite(beatitudinem_omnes_una_voluntate_appetunt, 'Augustinus dicit, in XIII de Trin., quod beatitudinem omnes una voluntate appetunt', 'Augustine says (De Trin. xiii, 4) that "all desire happiness with one will"').
st_cite(si_non_esset_necessarium_deficeret_in_paucioribus, 'si autem non esset necessarium sed contingens, deficeret ad minus in paucioribus', 'now if this were not necessary, but contingent, there would at least be a few exceptions').
st_cite(violentum_est_contra_inclinationem_rei, 'haec igitur coactionis necessitas omnino repugnat voluntati. Nam hoc dicimus esse violentum, quod est contra inclinationem rei', 'now this necessity of coercion is altogether repugnant to the will. For we call that violent which is against the inclination of a thing').
st_cite(motus_voluntatis_est_inclinatio_quaedam, 'ipse autem motus voluntatis est inclinatio quaedam in aliquid', 'but the very movement of the will is an inclination to something').
st_cite(sicut_intellectus_primis_principiis_ita_voluntas_ultimo_fini, 'sicut intellectus ex necessitate inhaeret primis principiis, ita voluntas ... ultimo fini, qui est beatitudo, finis enim se habet in operativis sicut principium in speculativis', 'as the intellect of necessity adheres to the first principles, the will ... to the last end, which is happiness: since the end is in practical matters what the principle is in speculative matters').
st_cite(quod_naturaliter_et_immobiliter_convenit_est_fundamentum, 'oportet enim quod illud quod naturaliter alicui convenit et immobiliter, sit fundamentum et principium omnium aliorum, quia natura rei est primum in unoquoque, et omnis motus procedit ab aliquo immobili', 'for what befits a thing naturally and immovably must be the root and principle of all else appertaining thereto, since the nature of a thing is the first in everything, and every movement arises from something immovable').
st_cite(inhaerens_ultimo_fini_aliquid_ex_necessitate_appetit, '(implicitum:) quod ex necessitate inhaeret ultimo fini, aliquid ex necessitate appetit', '(implicit:) what adheres of necessity to the last end desires something of necessity').

%   ================================================================
%   a.2  Utrum voluntas ex necessitate omnia velit quaecumque vult.

conclusio(st(i, 82, 2), prop(e, voluntas, willing_of_necessity_whatever_it_wills)).
conclusio(st(i, 82, 2), prop(a, voluntas_videntis_deum_per_essentiam, adhering_of_necessity_to_god)).

ratio(st(i, 82, 2), obj(1),
      [ malum_est_praeter_voluntatem - prop(a, voluntas, tending_only_to_good),
        ex_necessitate_tendit_in_bonum_propositum - prop(a, tending_only_to_good, willing_of_necessity_whatever_it_wills) ],
      prop(a, voluntas, willing_of_necessity_whatever_it_wills)).
ratio(st(i, 82, 2), obj(2),
      [ obiectum_voluntatis_sicut_movens_ad_mobile - prop(a, voluntas, related_to_its_object_as_the_movable_to_the_mover),
        motus_mobilis_necessario_consequitur_ex_movente - prop(a, related_to_its_object_as_the_movable_to_the_mover, moved_of_necessity_by_its_object),
        motum_ex_necessitate_ab_obiecto_vult_ex_necessitate - prop(a, moved_of_necessity_by_its_object, willing_of_necessity_whatever_it_wills) ],
      prop(a, voluntas, willing_of_necessity_whatever_it_wills)).
ratio(st(i, 82, 2), obj(3),
      [ sicut_apprehensum_secundum_sensum_ita_secundum_intellectum - if(prop(a, appetitus_sensitivus, moved_of_necessity_by_what_is_apprehended), prop(a, voluntas, willing_of_necessity_whatever_it_wills)),
        animalia_moventur_visis - prop(a, appetitus_sensitivus, moved_of_necessity_by_what_is_apprehended) ],
      prop(a, voluntas, willing_of_necessity_whatever_it_wills)).
ratio(st(i, 82, 2), sed_contra,
      [ voluntas_est_qua_peccatur_et_recte_vivitur - prop(a, voluntas, by_which_we_sin_and_live_rightly),
        sic_se_habet_ad_opposita - prop(e, by_which_we_sin_and_live_rightly, willing_of_necessity_whatever_it_wills) ],
      prop(e, voluntas, willing_of_necessity_whatever_it_wills)).
%   As the intellect does not assent of necessity to propositions
%   without a necessary connection with first principles, so the will
%   does not adhere of necessity to particular goods without a necessary
%   connection with happiness.
ratio(st(i, 82, 2), respondeo(1),
      [ quaedam_particularia_bona_non_habent_necessariam_connexionem - prop(a, voluntas, willing_goods_not_necessarily_connected_with_happiness),
        huiusmodi_voluntas_non_de_necessitate_inhaeret - prop(e, willing_goods_not_necessarily_connected_with_happiness, willing_of_necessity_whatever_it_wills) ],
      prop(e, voluntas, willing_of_necessity_whatever_it_wills)).
%   As the intellect assents of necessity once it knows by demonstration
%   the necessary connection of conclusions with principles, so the will
%   of one who sees God in His essence, to whom the vision shows the
%   necessary connection of God with happiness, adheres of necessity to
%   God.
ratio(st(i, 82, 2), respondeo(2),
      [ voluntas_videntis_deum_certitudine_visionis - prop(a, voluntas_videntis_deum_per_essentiam, shown_the_necessary_connection_with_god_by_vision),
        cognita_connexione_necessaria_ex_necessitate_assentit - prop(a, shown_the_necessary_connection_with_god_by_vision, adhering_of_necessity_to_god) ],
      prop(a, voluntas_videntis_deum_per_essentiam, adhering_of_necessity_to_god)).
%   Ad 1: the will tends to nothing except under the aspect of good; but
%   because good is of many kinds, it is not of necessity determined to
%   one.
ratio(st(i, 82, 2), ad(1),
      [ voluntas_in_nihil_tendit_nisi_sub_ratione_boni - prop(a, voluntas, tending_only_to_good),
        bonum_est_multiplex - prop(a, voluntas, regarding_a_good_of_many_kinds),
        non_ex_necessitate_determinatur_ad_unum - prop(e, regarding_a_good_of_many_kinds, willing_of_necessity_whatever_it_wills) ],
      prop(o, tending_only_to_good, willing_of_necessity_whatever_it_wills)).
%   Ad 3: the reason, unlike the sensitive power, compares several
%   things, so the will may be moved by several and not of necessity by
%   one.
ratio(st(i, 82, 2), ad(3),
      [ ratio_est_collativa_plurium - prop(a, voluntas, moved_by_a_reason_that_compares_several_things),
        ex_pluribus_moveri_potest_et_non_ex_uno_ex_necessitate - prop(e, moved_by_a_reason_that_compares_several_things, moved_of_necessity_by_one_thing) ],
      prop(e, voluntas, moved_of_necessity_by_one_thing)).

%   Ad 1.
solutio(st(i, 82, 2), 1, nego(ex_necessitate_tendit_in_bonum_propositum)).
%   Ad 2: the mover causes movement of necessity when its power exceeds
%   the movable so that its whole capacity is subject to it; the will's
%   capacity regards the universal and perfect good and is not wholly
%   subject to any particular good.
solutio(st(i, 82, 2), 2, distinguo(motus_mobilis_necessario_consequitur_ex_movente, sensus(quando_potestas_moventis_excedit_mobile), sensus(quando_possibilitas_mobilis_non_tota_subditur_moventi))).
%   Ad 3.
solutio(st(i, 82, 2), 3, nego(sicut_apprehensum_secundum_sensum_ita_secundum_intellectum)).

st_cite(malum_est_praeter_voluntatem, 'dicit enim Dionysius, IV de Div. Nom., quod malum est praeter voluntatem', 'for Dionysius says (Div. Nom. iv) that "evil is outside the scope of the will"').
st_cite(ex_necessitate_tendit_in_bonum_propositum, '(implicitum:) quod in solum bonum tendit, ex necessitate tendit in bonum sibi propositum, et sic vult ex necessitate quaecumque vult', '(implicit:) what tends only to the good tends of necessity to the good which is proposed to it, and so desires of necessity whatever it desires').
st_cite(obiectum_voluntatis_sicut_movens_ad_mobile, 'obiectum voluntatis comparatur ad ipsam sicut movens ad mobile', 'the object of the will is compared to the will as the mover to the thing movable').
st_cite(motus_mobilis_necessario_consequitur_ex_movente, 'sed motus mobilis necessario consequitur ex movente', 'but the movement of the movable necessarily follows the mover').
st_cite(motum_ex_necessitate_ab_obiecto_vult_ex_necessitate, '(implicitum:) quod ab obiecto suo ex necessitate movetur, ex necessitate vult quaecumque vult', '(implicit:) what is moved of necessity by its object desires of necessity whatever it desires').
st_cite(sicut_apprehensum_secundum_sensum_ita_secundum_intellectum, 'sicut apprehensum secundum sensum est obiectum appetitus sensitivi, ita apprehensum secundum intellectum est obiectum intellectivi appetitus, qui dicitur voluntas ... ergo videtur quod apprehensum secundum intellectum ex necessitate moveat voluntatem', 'as the thing apprehended by sense is the object of the sensitive appetite, so the thing apprehended by the intellect is the object of the intellectual appetite, which is called the will ... therefore it seems that whatever is apprehended by the intellect moves the will of necessity').
st_cite(animalia_moventur_visis, 'sed apprehensum secundum sensum ex necessitate movet appetitum sensitivum, dicit enim Augustinus, super Gen. ad Litt., quod animalia moventur visis', 'but what is apprehended by the sense moves the sensitive appetite of necessity: for Augustine says (Gen. ad lit. ix, 14) that "animals are moved by things seen"').
st_cite(voluntas_est_qua_peccatur_et_recte_vivitur, 'Augustinus dicit, quod voluntas est qua peccatur et recte vivitur', 'Augustine says (Retract. i, 9) that "it is the will by which we sin and live well"').
st_cite(sic_se_habet_ad_opposita, 'et sic se habet ad opposita', 'and so the will extends to opposite things').
st_cite(quaedam_particularia_bona_non_habent_necessariam_connexionem, 'sunt enim quaedam particularia bona, quae non habent necessariam connexionem ad beatitudinem, quia sine his potest aliquis esse beatus', 'for there are certain individual goods which have not a necessary connection with happiness, because without them a man can be happy').
st_cite(huiusmodi_voluntas_non_de_necessitate_inhaeret, 'et huiusmodi voluntas non de necessitate inhaeret', 'and to such the will does not adhere of necessity').
st_cite(voluntas_videntis_deum_certitudine_visionis, 'sunt autem quaedam habentia necessariam connexionem ad beatitudinem, quibus scilicet homo Deo inhaeret ... sed tamen antequam per certitudinem divinae visionis necessitas huiusmodi connexionis demonstretur, voluntas non ex necessitate Deo inhaeret', 'but there are some things which have a necessary connection with happiness, by means of which things man adheres to God ... nevertheless, until through the certitude of the Divine Vision the necessity of such connection be shown, the will does not adhere to God of necessity').
st_cite(cognita_connexione_necessaria_ex_necessitate_assentit, 'et his intellectus ex necessitate assentit, cognita connexione necessaria conclusionum ad principia ... similiter etiam est ex parte voluntatis', 'and to these the intellect assents of necessity, when once it is aware of the necessary connection of these conclusions with the principles ... it is the same with the will').
st_cite(voluntas_in_nihil_tendit_nisi_sub_ratione_boni, 'voluntas in nihil potest tendere nisi sub ratione boni', 'the will can tend to nothing except under the aspect of good').
st_cite(bonum_est_multiplex, 'sed quia bonum est multiplex', 'but because good is of many kinds').
st_cite(non_ex_necessitate_determinatur_ad_unum, 'propter hoc non ex necessitate determinatur ad unum', 'for this reason the will is not of necessity determined to one').
st_cite(ratio_est_collativa_plurium, 'sed ratio est collativa plurium', 'but the reason is a power that compares several things together').
st_cite(ex_pluribus_moveri_potest_et_non_ex_uno_ex_necessitate, 'et ideo ex pluribus moveri potest appetitus intellectivus, scilicet voluntas, et non ex uno ex necessitate', 'therefore from several things the intellectual appetite, that is, the will, may be moved; but not of necessity from one thing').

%   ================================================================
%   a.3  Utrum voluntas sit altior potentia quam intellectus.

conclusio(st(i, 82, 3), prop(a, intellectus, simply_higher_than_the_will)).
conclusio(st(i, 82, 3), prop(e, voluntas, simply_a_higher_power_than_the_intellect)).
conclusio(st(i, 82, 3), prop(a, amor_dei, better_than_the_knowledge_of_its_object)).

ratio(st(i, 82, 3), obj(1),
      [ bonum_et_finis_obiectum_voluntatis_finis_altissima_causarum - prop(a, voluntas, having_as_object_the_first_and_highest_of_causes),
        potentia_altissimae_causae_altissima_potentiarum - prop(a, having_as_object_the_first_and_highest_of_causes, simply_a_higher_power_than_the_intellect) ],
      prop(a, voluntas, simply_a_higher_power_than_the_intellect)).
ratio(st(i, 82, 3), obj(2),
      [ naturalis_processus_de_actu_intellectus_in_actum_voluntatis - prop(a, voluntas, following_the_intellect_in_the_natural_process),
        res_naturales_procedunt_de_imperfectis_ad_perfecta - prop(a, following_the_intellect_in_the_natural_process, simply_a_higher_power_than_the_intellect) ],
      prop(a, voluntas, simply_a_higher_power_than_the_intellect)).
ratio(st(i, 82, 3), obj(3),
      [ caritas_nobilior_habitibus_intellectus - prop(a, voluntas, perfected_by_a_habit_nobler_than_the_habits_of_the_intellect),
        habitus_sunt_proportionati_potentiis - prop(a, perfected_by_a_habit_nobler_than_the_habits_of_the_intellect, simply_a_higher_power_than_the_intellect) ],
      prop(a, voluntas, simply_a_higher_power_than_the_intellect)).
ratio(st(i, 82, 3), sed_contra,
      [ philosophus_ponit_altissimam_potentiam_intellectum - prop(a, intellectus, the_highest_power_of_the_soul),
        altissima_potentia_altior_voluntate - prop(a, the_highest_power_of_the_soul, simply_higher_than_the_will) ],
      prop(a, intellectus, simply_higher_than_the_will)).
%   Considered in themselves, the intellect is higher: its object, the
%   very idea of the appetible good, is simpler and more absolute than
%   the will's, and a power's proper nature is in its order to its
%   object.
ratio(st(i, 82, 3), respondeo(1),
      [ obiectum_intellectus_simplicius_et_magis_absolutum - prop(a, intellectus, having_a_simpler_and_more_absolute_object_than_the_will),
        propria_ratio_potentiae_secundum_ordinem_ad_obiectum - prop(a, having_a_simpler_and_more_absolute_object_than_the_will, simply_higher_than_the_will) ],
      prop(a, intellectus, simply_higher_than_the_will)).
ratio(st(i, 82, 3), respondeo(2),
      [ bonum_appetibile_cuius_ratio_est_in_intellectu - prop(a, voluntas, having_a_less_simple_object_than_the_intellect),
        potentia_obiecti_minus_simplicis_non_altior - prop(e, having_a_less_simple_object_than_the_intellect, simply_a_higher_power_than_the_intellect) ],
      prop(e, voluntas, simply_a_higher_power_than_the_intellect)).
%   Relatively, the will is sometimes higher: its act is an inclination
%   to the thing as it is in itself, so when the thing in which the good
%   is is nobler than the soul, the will regarding it is higher than the
%   intellect.  Hence the love of God is better than the knowledge of
%   God.
ratio(st(i, 82, 3), respondeo(3),
      [ amor_dei_circa_rem_nobiliorem_anima - prop(a, amor_dei, an_act_of_the_will_regarding_a_thing_nobler_than_the_soul),
        per_comparationem_ad_talem_rem_voluntas_altior - prop(a, an_act_of_the_will_regarding_a_thing_nobler_than_the_soul, better_than_the_knowledge_of_its_object) ],
      prop(a, amor_dei, better_than_the_knowledge_of_its_object)).

%   Ad 1: the aspect of cause is taken by comparing one thing to
%   another, and there the good is principal; but the true is said more
%   absolutely, and is itself the end of the intellect, the most
%   excellent of ends.
solutio(st(i, 82, 3), 1, distinguo(bonum_et_finis_obiectum_voluntatis_finis_altissima_causarum, sensus(secundum_comparationem_unius_ad_alterum), sensus(simpliciter_et_absolute))).
%   Ad 2: what is prior in generation and time is less perfect; what is
%   prior simply and in the order of nature is more perfect, and so the
%   intellect is prior to the will, as the motive to the movable.
solutio(st(i, 82, 3), 2, distinguo(res_naturales_procedunt_de_imperfectis_ad_perfecta, sensus(in_ordine_generationis_et_temporis), sensus(simpliciter_et_secundum_naturae_ordinem))).
%   Ad 3: that reason holds of the will as compared with what is above
%   the soul, for charity is the virtue by which we love God.
solutio(st(i, 82, 3), 3, distinguo(habitus_sunt_proportionati_potentiis, sensus(secundum_comparationem_ad_id_quod_supra_animam_est), sensus(simpliciter))).

st_cite(bonum_et_finis_obiectum_voluntatis_finis_altissima_causarum, 'bonum enim et finis est obiectum voluntatis. Sed finis est prima et altissima causarum', 'for the object of the will is good and the end. But the end is the first and highest cause').
st_cite(potentia_altissimae_causae_altissima_potentiarum, '(implicitum:) potentia cuius obiectum est prima et altissima causarum, est prima et altissima potentiarum, et sic altior intellectu', '(implicit:) the power whose object is the first and highest cause is the first and highest power, and so higher than the intellect').
st_cite(naturalis_processus_de_actu_intellectus_in_actum_voluntatis, 'sed naturalis processus est de actu intellectus in actum voluntatis', 'now the act of the will, in the natural order, follows the act of the intellect').
st_cite(res_naturales_procedunt_de_imperfectis_ad_perfecta, 'res naturales inveniuntur procedere de imperfectis ad perfecta. Et hoc etiam in potentiis animae apparet, proceditur enim de sensu ad intellectum, qui est nobilior', 'in the order of natural things we observe a progress from imperfect things to perfect. And this also appears in the powers of the soul: for sense precedes the intellect, which is more noble').
st_cite(caritas_nobilior_habitibus_intellectus, 'sed habitus quo perficitur voluntas, scilicet caritas, est nobilior habitibus quibus perficitur intellectus', 'but the habit which perfects the will, namely, charity, is more noble than the habits which perfect the intellect').
st_cite(habitus_sunt_proportionati_potentiis, 'habitus sunt proportionati potentiis, sicut perfectiones perfectibilibus', 'habits are proportioned to their powers, as perfections to what they make perfect').
st_cite(philosophus_ponit_altissimam_potentiam_intellectum, 'philosophus, in X Ethic., ponit altissimam potentiam animae esse intellectum', 'the Philosopher holds the intellect to be the highest power of the soul').
st_cite(altissima_potentia_altior_voluntate, '(implicitum:) altissima potentia animae altior est voluntate, quae est una ex potentiis animae', '(implicit:) the highest power of the soul is higher than the will, which is one of the powers of the soul').
st_cite(obiectum_intellectus_simplicius_et_magis_absolutum, 'obiectum enim intellectus est simplicius et magis absolutum quam obiectum voluntatis, nam obiectum intellectus est ipsa ratio boni appetibilis', 'for the object of the intellect is more simple and more absolute than the object of the will; since the object of the intellect is the very idea of appetible good').
st_cite(propria_ratio_potentiae_secundum_ordinem_ad_obiectum, 'quanto autem aliquid est simplicius et abstractius, tanto secundum se est nobilius et altius ... cum ergo propria ratio potentiae sit secundum ordinem ad obiectum', 'now the more simple and the more abstract a thing is, the nobler and higher it is in itself ... therefore, since the proper nature of a power is in its order to its object').
st_cite(bonum_appetibile_cuius_ratio_est_in_intellectu, 'bonum autem appetibile, cuius ratio est in intellectu, est obiectum voluntatis', 'and the appetible good, the idea of which is in the intellect, is the object of the will').
st_cite(potentia_obiecti_minus_simplicis_non_altior, '(implicitum:) potentia cuius obiectum est minus simplex quam obiectum intellectus, non est secundum se et simpliciter altior intellectu', '(implicit:) a power whose object is less simple than the object of the intellect is not in itself and absolutely higher than the intellect').
st_cite(amor_dei_circa_rem_nobiliorem_anima, 'quando igitur res in qua est bonum, est nobilior ipsa anima, in qua est ratio intellecta ... unde melior est amor Dei quam cognitio', 'when, therefore, the thing in which there is good is nobler than the soul itself, in which is the idea understood ... wherefore the love of God is better than the knowledge of God').
st_cite(per_comparationem_ad_talem_rem_voluntas_altior, 'actus vero voluntatis perficitur in hoc quod voluntas inclinatur ad ipsam rem prout in se est ... per comparationem ad talem rem, voluntas est altior intellectu', 'while the act of the will consists in this, that the will is inclined to the thing itself as existing in itself ... by comparison with such a thing, the will is higher than the intellect').

%   ================================================================
%   a.4  Utrum voluntas moveat intellectum.

conclusio(st(i, 82, 4), prop(a, voluntas, moving_the_intellect)).
conclusio(st(i, 82, 4), prop(a, intellectus, moved_by_the_will)).
conclusio(st(i, 82, 4), prop(a, intellectus, moving_the_will_as_an_end)).

ratio(st(i, 82, 4), obj(1),
      [ movens_est_nobilius_et_prius_moto - prop(a, moving_the_intellect, nobler_than_the_intellect),
        intellectus_prior_et_nobilior_voluntate - prop(e, voluntas, nobler_than_the_intellect) ],
      prop(e, voluntas, moving_the_intellect)).
ratio(st(i, 82, 4), obj(2),
      [ intellectus_movet_voluntatem - prop(a, intellectus, moving_the_will),
        movens_non_movetur_a_moto - prop(e, moving_the_will, moved_by_the_will) ],
      prop(e, intellectus, moved_by_the_will)).
ratio(st(i, 82, 4), obj(3),
      [ si_voluntas_movet_volendo_intelligere_in_infinitum - if(prop(a, voluntas, moving_the_intellect), prop(a, voluntas, proceeding_to_infinity_in_acts_of_willing_and_understanding)),
        infinitum_in_volendo_et_intelligendo_impossibile - prop(e, voluntas, proceeding_to_infinity_in_acts_of_willing_and_understanding) ],
      prop(e, voluntas, moving_the_intellect)).
ratio(st(i, 82, 4), sed_contra,
      [ in_nobis_est_percipere_quamcumque_volumus_artem - prop(a, voluntas, by_which_learning_an_art_is_in_our_power),
        percipimus_artes_per_intellectum - prop(a, by_which_learning_an_art_is_in_our_power, moving_the_intellect) ],
      prop(a, voluntas, moving_the_intellect)).
%   As agent: among ordered active powers, the power that regards the
%   universal end moves those that regard particular ends; the will's
%   object is the good and the end in common, while the intellect is
%   directed to the knowledge of truth.
ratio(st(i, 82, 4), respondeo(1),
      [ obiectum_voluntatis_bonum_et_finis_in_communi - prop(a, voluntas, regarding_the_good_and_the_end_in_common),
        potentia_quae_respicit_finem_universalem_movet - prop(a, regarding_the_good_and_the_end_in_common, moving_the_powers_that_regard_particular_ends),
        intellectus_ad_cognitionem_veri - prop(a, moving_the_powers_that_regard_particular_ends, moving_the_intellect) ],
      prop(a, voluntas, moving_the_intellect)).
%   Hence the will as agent moves all the powers of the soul to their
%   acts, except the natural powers of the vegetative part.
ratio(st(i, 82, 4), respondeo(2),
      [ intellectus_potentia_animae_non_vegetativa - prop(a, intellectus, a_power_of_the_soul_not_of_the_vegetative_part),
        voluntas_movet_omnes_animae_potentias_praeter_vegetativas - prop(a, a_power_of_the_soul_not_of_the_vegetative_part, moved_by_the_will) ],
      prop(a, intellectus, moved_by_the_will)).
%   As end: the good understood is the object of the will and moves it
%   as an end.
ratio(st(i, 82, 4), respondeo(3),
      [ bonum_intellectum_est_obiectum_voluntatis - prop(a, intellectus, presenting_the_understood_good_which_is_the_object_of_the_will),
        finis_movet_efficientem - prop(a, presenting_the_understood_good_which_is_the_object_of_the_will, moving_the_will_as_an_end) ],
      prop(a, intellectus, moving_the_will_as_an_end)).
%   Ad 3: there is no regress: every movement of the will is preceded by
%   apprehension, but not every apprehension by a movement of the will;
%   we stop at the intellect as first, whose principle is God.
ratio(st(i, 82, 4), ad(3),
      [ non_omnem_apprehensionem_praecedit_motus_voluntatis - prop(a, voluntas, moved_first_from_an_apprehension_not_preceded_by_willing),
        statur_in_intellectu_sicut_in_primo - prop(e, moved_first_from_an_apprehension_not_preceded_by_willing, proceeding_to_infinity_in_acts_of_willing_and_understanding) ],
      prop(e, voluntas, proceeding_to_infinity_in_acts_of_willing_and_understanding)).

%   Ad 1: compared by the universality of their objects, the intellect
%   is higher; but the will, taken by the common notion of its object,
%   the good, is higher than the intellect taken as a thing and a
%   special power, and can move it.
solutio(st(i, 82, 4), 1, distinguo(intellectus_prior_et_nobilior_voluntate, sensus(secundum_rationem_communitatis_obiectorum_utriusque), sensus(voluntate_secundum_communem_rationem_boni_et_intellectu_ut_res_specialis))).
%   Ad 2: the intellect moves the will in one way, the will the
%   intellect in another.
solutio(st(i, 82, 4), 2, distinguo(movens_non_movetur_a_moto, sensus(secundum_eundem_modum_movendi), sensus(secundum_alium_modum_movendi))).
%   Ad 3.
solutio(st(i, 82, 4), 3, nego(si_voluntas_movet_volendo_intelligere_in_infinitum)).

st_cite(movens_est_nobilius_et_prius_moto, 'movens enim est nobilius et prius moto, quia movens est agens; agens autem est nobilius patiente, ut Augustinus dicit XII super Gen. ad Litt., et philosophus in III de anima', 'for what moves excels and precedes what is moved, because what moves is an agent, and "the agent is nobler than the patient," as Augustine says (Gen. ad lit. xii, 16), and the Philosopher (De Anima iii, 5)').
st_cite(intellectus_prior_et_nobilior_voluntate, 'sed intellectus est prior et nobilior voluntate, ut supra dictum est', 'but the intellect excels and precedes the will, as we have said above').
st_cite(intellectus_movet_voluntatem, 'sed intellectus movet voluntatem, quia appetibile apprehensum per intellectum est movens non motum; appetitus autem movens motum', 'but the intellect moves the will, because the good apprehended by the intellect moves without being moved; whereas the appetite moves and is moved').
st_cite(movens_non_movetur_a_moto, 'movens non movetur a moto, nisi forte per accidens', 'what moves is not moved by what is moved, except perhaps accidentally').
st_cite(si_voluntas_movet_volendo_intelligere_in_infinitum, 'nihil velle possumus nisi sit intellectum. Si igitur ad intelligendum movet voluntas volendo intelligere, oportebit quod etiam illud velle praecedat aliud intelligere, et illud intelligere aliud velle, et sic in infinitum', 'we can will nothing but what we understand. If, therefore, in order to understand, the will moves by willing to understand, that act of the will must be preceded by another act of the intellect, and this act of the intellect by another act of the will, and so on indefinitely').
st_cite(infinitum_in_volendo_et_intelligendo_impossibile, 'quod est impossibile', 'which is impossible').
st_cite(in_nobis_est_percipere_quamcumque_volumus_artem, 'Damascenus dicit, quod in nobis est percipere quamcumque volumus artem, et non percipere. In nobis autem est aliquid per voluntatem', 'Damascene says (De Fide Orth. ii, 26): "It is in our power to learn an art or not, as we list." But a thing is in our power by the will').
st_cite(percipimus_artes_per_intellectum, 'percipimus autem artes per intellectum', 'and we learn art by the intellect').
st_cite(obiectum_voluntatis_bonum_et_finis_in_communi, 'obiectum autem voluntatis est bonum et finis in communi', 'now the object of the will is good and the end in general').
st_cite(potentia_quae_respicit_finem_universalem_movet, 'in omnibus potentiis activis ordinatis, illa potentia quae respicit finem universalem, movet potentias quae respiciunt fines particulares', 'wherever we have order among a number of active powers, that power which regards the universal end moves the powers which regard particular ends').
st_cite(intellectus_ad_cognitionem_veri, 'quaelibet autem potentia comparatur ad aliquod bonum proprium sibi conveniens; sicut visus ad perceptionem coloris, intellectus ad cognitionem veri', 'and each power is directed to some suitable good proper to it, as sight is directed to the perception of color, and the intellect to the knowledge of truth').
st_cite(intellectus_potentia_animae_non_vegetativa, '(implicitum:) intellectus est potentia animae, non autem ex viribus naturalibus vegetativae partis', '(implicit:) the intellect is a power of the soul, and not one of the natural powers of the vegetative part').
st_cite(voluntas_movet_omnes_animae_potentias_praeter_vegetativas, 'et ideo voluntas per modum agentis movet omnes animae potentias ad suos actus, praeter vires naturales vegetativae partis, quae nostro arbitrio non subduntur', 'therefore the will as agent moves all the powers of the soul to their respective acts, except the natural powers of the vegetative part, which are not subject to our will').
st_cite(bonum_intellectum_est_obiectum_voluntatis, 'et hoc modo intellectus movet voluntatem, quia bonum intellectum est obiectum voluntatis', 'in this way the intellect moves the will, because the good understood is the object of the will').
st_cite(finis_movet_efficientem, 'uno modo, per modum finis; sicut dicitur quod finis movet efficientem ... et movet ipsam ut finis', 'first, as an end; for instance, when we say that the end moves the agent ... and moves it as an end').
st_cite(non_omnem_apprehensionem_praecedit_motus_voluntatis, 'omnem enim voluntatis motum necesse est quod praecedat apprehensio, sed non omnem apprehensionem praecedit motus voluntatis', 'for every movement of the will must be preceded by apprehension, whereas every apprehension is not preceded by an act of the will').
st_cite(statur_in_intellectu_sicut_in_primo, 'non oportet procedere in infinitum, sed statur in intellectu sicut in primo ... principium consiliandi et intelligendi est aliquod intellectivum principium altius intellectu nostro, quod est Deus', 'there is no need to go on indefinitely, but we must stop at the intellect as preceding all the rest ... the principle of counselling and understanding is an intellectual principle higher than our intellect, namely, God').

%   ================================================================
%   a.5  Utrum irascibilis et concupiscibilis distinguantur in appetitu
%   superiori, qui est voluntas.

conclusio(st(i, 82, 5), prop(e, voluntas, divided_into_irascible_and_concupiscible_powers)).

ratio(st(i, 82, 5), obj(1),
      [ concupiscentia_sapientiae_et_ira_contra_vitia - prop(a, voluntas, having_a_concupiscence_and_an_anger_that_cannot_belong_to_the_sensitive_appetite),
        concupiscibilis_a_concupiscendo_irascibilis_ab_irascendo - prop(a, having_a_concupiscence_and_an_anger_that_cannot_belong_to_the_sensitive_appetite, divided_into_irascible_and_concupiscible_powers) ],
      prop(a, voluntas, divided_into_irascible_and_concupiscible_powers)).
ratio(st(i, 82, 5), obj(2),
      [ caritas_et_spes_non_sunt_in_appetitu_sensitivo - prop(a, voluntas, the_seat_of_charity_and_hope),
        caritas_in_concupiscibili_spes_in_irascibili - prop(a, the_seat_of_charity_and_hope, divided_into_irascible_and_concupiscible_powers) ],
      prop(a, voluntas, divided_into_irascible_and_concupiscible_powers)).
ratio(st(i, 82, 5), obj(3),
      [ has_potentias_habet_anima_antequam_corpori_misceatur - prop(a, irascibilis_et_concupiscibilis, in_the_soul_before_its_union_with_the_body),
        nulla_potentia_sensitivae_partis_est_animae_tantum - prop(a, in_the_soul_before_its_union_with_the_body, in_the_will),
        si_in_voluntate_voluntas_distinguitur - if(prop(a, irascibilis_et_concupiscibilis, in_the_will), prop(a, voluntas, divided_into_irascible_and_concupiscible_powers)) ],
      prop(a, voluntas, divided_into_irascible_and_concupiscible_powers)).
ratio(st(i, 82, 5), sed_contra,
      [ voluntas_in_ratione_est_apud_philosophum - prop(a, voluntas, in_the_reason),
        irrationalis_pars_dividitur_in_desiderativum_et_irascitivum - prop(e, divided_into_irascible_and_concupiscible_powers, in_the_reason) ],
      prop(e, voluntas, divided_into_irascible_and_concupiscible_powers)).
%   A power directed to an object under a common notion is not
%   differentiated by the special differences under that notion; the
%   will regards the good under the common notion of good.
ratio(st(i, 82, 5), respondeo,
      [ voluntas_respicit_bonum_sub_communi_ratione_boni - prop(a, voluntas, regarding_the_good_under_the_common_notion_of_good),
        potentia_secundum_communem_rationem_non_diversificatur - prop(e, regarding_the_good_under_the_common_notion_of_good, divided_into_irascible_and_concupiscible_powers) ],
      prop(e, voluntas, divided_into_irascible_and_concupiscible_powers)).

%   Ad 1: love, concupiscence and the like, taken as passions, are only
%   in the sensitive appetite; taken as simple affections without
%   passion, they are acts of the will, and belong to one power.
solutio(st(i, 82, 5), 1, distinguo(concupiscibilis_a_concupiscendo_irascibilis_ab_irascendo, sensus(prout_sunt_passiones_cum_concitatione_animi), sensus(prout_significant_simplicem_affectum))).
%   Ad 2: the will itself may be called irascible and concupiscible as
%   ordered to such acts, and thus charity and hope are in them.
solutio(st(i, 82, 5), 2, distinguo(caritas_in_concupiscibili_spes_in_irascibili, sensus(prout_ipsa_voluntas_dicitur_irascibilis_et_concupiscibilis), sensus(prout_irascibilis_et_concupiscibilis_sunt_diversae_potentiae))).
%   Ad 3: so too the book's words may be understood of the will so
%   called, and of priority of nature, not of time; though there is no
%   need to have faith in that book.
solutio(st(i, 82, 5), 3, distinguo(has_potentias_habet_anima_antequam_corpori_misceatur, sensus(de_voluntate_quae_dicitur_irascibilis_et_concupiscibilis_ordine_naturae), sensus(de_partibus_appetitus_sensitivi))).

st_cite(concupiscentia_sapientiae_et_ira_contra_vitia, 'sed aliqua concupiscentia est quae non potest pertinere ad appetitum sensitivum, sed solum ad intellectivum, qui est voluntas; sicut concupiscentia sapientiae ... est etiam quaedam ira quae non potest pertinere ad appetitum sensitivum, sed intellectivum tantum; sicut cum irascimur contra vitia', 'but there is a concupiscence which cannot belong to the sensitive appetite, but only to the intellectual, which is the will; as the concupiscence of wisdom ... there is also a certain anger which cannot belong to the sensitive appetite, but only to the intellectual; as when our anger is directed against vice').
st_cite(concupiscibilis_a_concupiscendo_irascibilis_ab_irascendo, 'vis enim concupiscibilis dicitur a concupiscendo; et irascibilis ab irascendo', 'for the concupiscible power is so called from "concupiscere" (to desire), and the irascible part from "irasci" (to be angry)').
st_cite(caritas_et_spes_non_sunt_in_appetitu_sensitivo, 'non autem possunt esse in appetitu sensitivo, quia non sunt sensibilium obiectorum, sed intelligibilium', 'but they cannot be in the sensitive appetite, because their objects are not sensible, but intellectual').
st_cite(caritas_in_concupiscibili_spes_in_irascibili, 'secundum quod communiter dicitur, caritas est in concupiscibili, spes autem in irascibili', 'as is commonly said, charity is in the concupiscible, and hope in the irascible part').
st_cite(has_potentias_habet_anima_antequam_corpori_misceatur, 'in libro de spiritu et anima dicitur quod has potentias (scilicet irascibilem et concupiscibilem, et rationalem) habet anima antequam corpori misceatur', 'it is said (De Spiritu et Anima) that "the soul has these powers," namely, the irascible, concupiscible, and rational, "before it is united to the body"').
st_cite(nulla_potentia_sensitivae_partis_est_animae_tantum, 'sed nulla potentia sensitivae partis est animae tantum, sed coniuncti', 'but no power of the sensitive part belongs to the soul alone, but to the soul and body united').
st_cite(si_in_voluntate_voluntas_distinguitur, '(implicitum:) si irascibilis et concupiscibilis sunt in voluntate, distinguendae sunt in appetitu intellectivo', '(implicit:) if the irascible and concupiscible powers are in the will, they must be distinguished in the intellectual appetite').
st_cite(voluntas_in_ratione_est_apud_philosophum, 'et philosophus dicit, in III de anima quod voluntas in ratione est', 'and the Philosopher says (De Anima iii, 9) "that the will is in reason"').
st_cite(irrationalis_pars_dividitur_in_desiderativum_et_irascitivum, 'Gregorius Nyssenus dicit, quod irrationalis pars animae dividitur in desiderativum et irascitivum ... in irrationali autem parte animae concupiscentia et ira', 'Gregory of Nyssa (Nemesius, De Nat. Hom.) says "that the irrational" part of the soul is divided into the desiderative and irascible ... "while in the irrational part of the soul are concupiscence and anger"').
st_cite(voluntas_respicit_bonum_sub_communi_ratione_boni, 'sed voluntas respicit bonum sub communi ratione boni', 'but the will regards good according to the common notion of good').
st_cite(potentia_secundum_communem_rationem_non_diversificatur, 'potentia quae ordinatur ad aliquod obiectum secundum communem rationem, non diversificatur per differentias speciales sub illa ratione communi contentas', 'a power which is directed to an object according to some common notion is not differentiated by special differences which are contained under that common notion').
