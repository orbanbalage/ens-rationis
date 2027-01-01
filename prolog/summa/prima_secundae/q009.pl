/*  summa/prima_secundae/q009.pl -- I-II q.9, what moves the will.

    De motivo voluntatis: the will is moved by the intellect, as
    presenting its object (a.1); by the sensitive appetite, on the part
    of the object (a.2); it moves itself, by willing the end, to will
    the means (a.3); it is moved by something exterior, both by its
    object and, in its first movement, by an exterior mover (a.4); no
    heavenly body acts directly on it (a.5); as an exterior principle
    of its voluntary movement it is moved by God alone, the cause of the
    will (a.6).
    Texts are in summa/data/prima_secundae/q009.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum voluntas moveatur ab intellectu.

conclusio(st(i_ii, 9, 1), prop(a, voluntas, motum_ab_intellectu)).

%   Obj 1: "the intellect flies ahead, the desire follows sluggishly or
%   not at all"; but the movement of the movable follows the motion of
%   the mover.
ratio(st(i_ii, 9, 1), obj(1),
      [ praevolat_intellectus_sequitur_tardus_aut_nullus_affectus - prop(a, voluntas, non_semper_sequens_intellectum),
        motus_mobilis_sequitur_motionem_moventis - prop(e, non_semper_sequens_intellectum, motum_ab_intellectu) ],
      prop(e, voluntas, motum_ab_intellectu)).
%   Obj 2: the intellect is to the will as the imagination showing the
%   appetible is to the sensitive appetite; and the imagination does not
%   move it.
ratio(st(i_ii, 9, 1), obj(2),
      [ intellectus_se_habet_ad_voluntatem_sicut_imaginatio_ad_appetitum_sensitivum - if(prop(e, imaginatio_demonstrans_appetibile, movens_appetitum_sensitivum), prop(e, voluntas, motum_ab_intellectu)),
        imaginatio_demonstrans_appetibile_non_movet_appetitum_sensitivum - prop(e, imaginatio_demonstrans_appetibile, movens_appetitum_sensitivum) ],
      prop(e, voluntas, motum_ab_intellectu)).
%   Obj 3: the same is not mover and moved in respect of the same; and
%   the will moves the intellect.
ratio(st(i_ii, 9, 1), obj(3),
      [ voluntas_movet_intellectum - prop(a, voluntas, movens_intellectum),
        idem_respectu_eiusdem_non_est_movens_et_motum - prop(e, movens_intellectum, motum_ab_intellectu) ],
      prop(e, voluntas, motum_ab_intellectu)).
%   Sed contra: the Philosopher.
ratio(st(i_ii, 9, 1), sed_contra,
      [ appetibile_intellectum_est_movens_non_motum_voluntas_autem_est_movens_motum - prop(a, voluntas, motum_ab_intellectu) ],
      prop(a, voluntas, motum_ab_intellectu)).
%   A power needs a mover as to the exercise and as to the determination
%   of its act; the object moves by determining the act, as a formal
%   principle; the first formal principle is universal being and truth,
%   the object of the intellect; so the intellect moves the will by
%   presenting its object.
ratio(st(i_ii, 9, 1), respondeo,
      [ obiectum_movet_determinando_actum_ad_modum_principii_formalis - prop(a, voluntas, potentia_rationalis_mota_ab_obiecto_ut_a_principio_formali),
        primum_principium_formale_est_ens_et_verum_universale_quod_est_obiectum_intellectus - prop(a, potentia_rationalis_mota_ab_obiecto_ut_a_principio_formali, motum_ab_intellectu) ],
      prop(a, voluntas, motum_ab_intellectu)).

%   Ad 1: the passage proves not that the intellect does not move, but
%   that it does not move of necessity.
solutio(st(i_ii, 9, 1), 1, distinguo(motus_mobilis_sequitur_motionem_moventis, sensus(de_movente_ex_necessitate), sensus(de_movente_non_ex_necessitate))).
%   Ad 2: the imagination of a form without the estimation of fitness
%   does not move; nor does the apprehension of the true without the
%   aspect of good; the practical intellect moves.
solutio(st(i_ii, 9, 1), 2, distinguo(imaginatio_demonstrans_appetibile_non_movet_appetitum_sensitivum, sensus(de_imaginatione_formae_sine_aestimatione_convenientis), sensus(de_imaginatione_cum_aestimatione_convenientis))).
%   Ad 3: the will moves the intellect as to the exercise, the intellect
%   the will as to the determination of the act; not in the same
%   respect.
solutio(st(i_ii, 9, 1), 3, distinguo(idem_respectu_eiusdem_non_est_movens_et_motum, sensus(secundum_idem), sensus(secundum_exercitium_et_determinationem_actus))).

st_cite(praevolat_intellectus_sequitur_tardus_aut_nullus_affectus, 'praevolat intellectus, sequitur tardus aut nullus affectus, scimus bonum, nec delectat agere', 'The intellect flies ahead, the desire follows sluggishly or not at all: we know what is good, but deeds delight us not').
st_cite(motus_mobilis_sequitur_motionem_moventis, 'Hoc autem non esset, si voluntas ab intellectu moveretur, quia motus mobilis sequitur motionem moventis', 'But it would not be so, if the will were moved by the intellect: because movement of the movable results from motion of the mover').
st_cite(intellectus_se_habet_ad_voluntatem_sicut_imaginatio_ad_appetitum_sensitivum, 'Praeterea, intellectus se habet ad voluntatem ut demonstrans appetibile, sicut imaginatio demonstrat appetibile appetitui sensitivo', 'Further, the intellect in presenting the appetible object to the will, stands in relation to the will, as the imagination in representing the appetible will to the sensitive appetite').
st_cite(imaginatio_demonstrans_appetibile_non_movet_appetitum_sensitivum, 'Sed imaginatio demonstrans appetibile non movet appetitum sensitivum', 'indeed sometimes our imagination affects us no more than what is set before us in a picture, and moves us not at all').
st_cite(voluntas_movet_intellectum, 'Sed voluntas movet intellectum, intelligimus enim quando volumus', 'But the will moves the intellect; for we exercise the intellect when we will').
st_cite(idem_respectu_eiusdem_non_est_movens_et_motum, 'Praeterea, idem respectu eiusdem non est movens et motum', 'Further, the same is not mover and moved in respect of the same thing').
st_cite(appetibile_intellectum_est_movens_non_motum_voluntas_autem_est_movens_motum, 'Sed contra est quod philosophus dicit, in III de anima, quod appetibile intellectum est movens non motum, voluntas autem est movens motum', 'The Philosopher says (De Anima iii, 10) that "the appetible object is a mover not moved, whereas the will is a mover moved."').
st_cite(obiectum_movet_determinando_actum_ad_modum_principii_formalis, 'Sed obiectum movet, determinando actum, ad modum principii formalis, a quo in rebus naturalibus actio specificatur, sicut calefactio a calore', 'On the other hand, the object moves, by determining the act, after the manner of a formal principle, whereby in natural things actions are specified, as heating by heat').
st_cite(primum_principium_formale_est_ens_et_verum_universale_quod_est_obiectum_intellectus, 'Primum autem principium formale est ens et verum universale, quod est obiectum intellectus. Et ideo isto modo motionis intellectus movet voluntatem, sicut praesentans ei obiectum suum', 'Now the first formal principle is universal "being" and "truth," which is the object of the intellect. And therefore by this kind of motion the intellect moves the will, as presenting its object to it').

%   ================================================================
%   a.2  Utrum voluntas moveatur ab appetitu sensitivo.

conclusio(st(i_ii, 9, 2), prop(a, voluntas, motum_ab_appetitu_sensitivo)).

%   Obj 1: to move is more excellent than to be passive; and the
%   sensitive appetite is less excellent than the will.
ratio(st(i_ii, 9, 2), obj(1),
      [ movens_et_agens_est_praestantius_patiente - if(prop(a, voluntas, motum_ab_appetitu_sensitivo), prop(a, appetitus_sensitivus, praestantior_voluntate)),
        appetitus_sensitivus_est_inferior_voluntate - prop(e, appetitus_sensitivus, praestantior_voluntate) ],
      prop(e, voluntas, motum_ab_appetitu_sensitivo)).
%   Obj 2: no particular power produces a universal effect; the
%   sensitive appetite is particular; the will's movement is universal.
ratio(st(i_ii, 9, 2), obj(2),
      [ nulla_virtus_particularis_potest_facere_effectum_universalem - prop(e, virtus_particularis, causa_effectus_universalis),
        appetitus_sensitivus_est_virtus_particularis - prop(a, appetitus_sensitivus, virtus_particularis),
        ergo_non_potest_causare_motum_voluntatis_qui_est_universalis - if(prop(e, appetitus_sensitivus, causa_effectus_universalis), prop(e, voluntas, motum_ab_appetitu_sensitivo)) ],
      prop(e, voluntas, motum_ab_appetitu_sensitivo)).
%   Obj 3: the mover is not moved by what it moves, so as to be
%   reciprocal; and the will moves the sensitive appetite.
ratio(st(i_ii, 9, 2), obj(3),
      [ voluntas_movet_appetitum_sensitivum_inquantum_obedit_rationi - prop(a, appetitus_sensitivus, motum_a_voluntate),
        movens_non_movetur_ab_eo_quod_movet_ut_sit_motio_reciproca - if(prop(a, appetitus_sensitivus, motum_a_voluntate), prop(e, voluntas, motum_ab_appetitu_sensitivo)) ],
      prop(e, voluntas, motum_ab_appetitu_sensitivo)).
%   Sed contra: James 1:14.
ratio(st(i_ii, 9, 2), sed_contra,
      [ unusquisque_tentatur_a_concupiscentia_sua_abstractus_et_illectus - prop(a, voluntas, abstractum_a_concupiscentia),
        non_abstraheretur_quis_a_concupiscentia_nisi_voluntas_moveretur_ab_appetitu_sensitivo - prop(a, abstractum_a_concupiscentia, motum_ab_appetitu_sensitivo) ],
      prop(a, voluntas, motum_ab_appetitu_sensitivo)).
%   What is apprehended as good and fitting moves the will as object;
%   what seems fitting depends on the disposition of the man, which a
%   passion of the sensitive appetite changes.
ratio(st(i_ii, 9, 2), respondeo,
      [ id_quod_apprehenditur_sub_ratione_boni_et_convenientis_movet_voluntatem - prop(a, voluntas, motum_ab_eo_quod_videtur_conveniens_secundum_dispositionem_hominis),
        secundum_passionem_appetitus_sensitivi_immutatur_homo_ad_aliquam_dispositionem - prop(a, motum_ab_eo_quod_videtur_conveniens_secundum_dispositionem_hominis, motum_ab_appetitu_sensitivo) ],
      prop(a, voluntas, motum_ab_appetitu_sensitivo)).
%   Ad 2: acts and choices are about singulars; so the sensitive appetite,
%   because it is particular, has great power to dispose man in them.
ratio(st(i_ii, 9, 2), ad(2),
      [ actus_et_electiones_hominum_sunt_circa_singularia - prop(a, appetitus_sensitivus, disponens_hominem_circa_singularia) ],
      prop(a, appetitus_sensitivus, disponens_hominem_circa_singularia)).
%   Ad 3: the reason rules the irascible and concupiscible by politic,
%   not despotic rule; they can move against the will.
ratio(st(i_ii, 9, 2), ad(3),
      [ nihil_prohibet_voluntatem_aliquando_ab_eis_moveri - prop(a, voluntas, motum_ab_appetitu_sensitivo) ],
      prop(a, voluntas, motum_ab_appetitu_sensitivo)).

%   Ad 1: the will is simply more excellent; but in the man in whom a
%   passion prevails the sensitive appetite is more excellent.
solutio(st(i_ii, 9, 2), 1, distinguo(appetitus_sensitivus_est_inferior_voluntate, sensus(simpliciter_et_secundum_se), sensus(quoad_istum_in_quo_passio_dominatur))).
solutio(st(i_ii, 9, 2), 2, nego(ergo_non_potest_causare_motum_voluntatis_qui_est_universalis)).
solutio(st(i_ii, 9, 2), 3, distinguo(movens_non_movetur_ab_eo_quod_movet_ut_sit_motio_reciproca, sensus(de_principatu_despotico), sensus(de_principatu_regali_seu_politico))).

st_cite(movens_et_agens_est_praestantius_patiente, 'Movens enim et agens est praestantius patiente, ut Augustinus dicit, XII super Gen. ad Litt.', 'For "to move and to act is more excellent than to be passive," as Augustine says').
st_cite(appetitus_sensitivus_est_inferior_voluntate, 'Sed appetitus sensitivus est inferior voluntate, quae est appetitus intellectivus; sicut sensus est inferior intellectu', 'But the sensitive appetite is less excellent than the will which is the intellectual appetite; just as sense is less excellent than intellect').
st_cite(nulla_virtus_particularis_potest_facere_effectum_universalem, 'Praeterea, nulla virtus particularis potest facere effectum universalem', 'Further, no particular power can produce a universal effect').
st_cite(appetitus_sensitivus_est_virtus_particularis, 'Sed appetitus sensitivus est virtus particularis, consequitur enim particularem sensus apprehensionem', 'But the sensitive appetite is a particular power, because it follows the particular apprehension of sense').
st_cite(ergo_non_potest_causare_motum_voluntatis_qui_est_universalis, 'Ergo non potest causare motum voluntatis, qui est universalis, velut consequens apprehensionem universalem intellectus', 'Therefore it cannot cause the movement of the will, which movement is universal, as following the universal apprehension of the intellect').
st_cite(voluntas_movet_appetitum_sensitivum_inquantum_obedit_rationi, 'Sed voluntas movet appetitum sensitivum, inquantum appetitus sensitivus obedit rationi', 'But the will moves the sensitive appetite, inasmuch as the sensitive appetite obeys the reason').
st_cite(movens_non_movetur_ab_eo_quod_movet_ut_sit_motio_reciproca, 'movens non movetur ab eo quod movet, ut sit motio reciproca', 'the mover is not moved by that which it moves, in such a way that there be reciprocal motion').
st_cite(unusquisque_tentatur_a_concupiscentia_sua_abstractus_et_illectus, 'Sed contra est quod dicitur Iac. I, unusquisque tentatur a concupiscentia sua abstractus et illectus', '"Every man is tempted by his own concupiscence, being drawn away and allured."').
st_cite(non_abstraheretur_quis_a_concupiscentia_nisi_voluntas_moveretur_ab_appetitu_sensitivo, 'Non autem abstraheretur quis a concupiscentia, nisi voluntas eius moveretur ab appetitu sensitivo, in quo est concupiscentia', 'But man would not be drawn away by his concupiscence, unless his will were moved by the sensitive appetite, wherein concupiscence resides').
st_cite(id_quod_apprehenditur_sub_ratione_boni_et_convenientis_movet_voluntatem, 'id quod apprehenditur sub ratione boni et convenientis, movet voluntatem per modum obiecti. Quod autem aliquid videatur bonum et conveniens, ex duobus contingit, scilicet ex conditione eius quod proponitur, et eius cui proponitur', 'that which is apprehended as good and fitting, moves the will by way of object').
st_cite(secundum_passionem_appetitus_sensitivi_immutatur_homo_ad_aliquam_dispositionem, 'Manifestum est autem quod secundum passionem appetitus sensitivi, immutatur homo ad aliquam dispositionem', 'Now it is evident that according to a passion of the sensitive appetite man is changed to a certain disposition').
st_cite(actus_et_electiones_hominum_sunt_circa_singularia, 'Ad secundum dicendum quod actus et electiones hominum sunt circa singularia. Unde ex hoc ipso quod appetitus sensitivus est virtus particularis, habet magnam virtutem ad hoc quod per ipsum sic disponatur homo, ut ei aliquid videatur sic vel aliter, circa singularia', 'Men''s acts and choices are in reference to singulars. Wherefore from the very fact that the sensitive appetite is a particular power, it has great influence in disposing man so that something seems to him such or otherwise, in particular cases').
st_cite(nihil_prohibet_voluntatem_aliquando_ab_eis_moveri, 'Unde et irascibilis et concupiscibilis possunt in contrarium movere ad voluntatem. Et sic nihil prohibet voluntatem aliquando ab eis moveri', 'Hence both irascible and concupiscible can move counter to the will: and accordingly nothing hinders the will from being moved by them at times').

%   ================================================================
%   a.3  Utrum voluntas moveat seipsam.

conclusio(st(i_ii, 9, 3), prop(a, voluntas, movens_seipsam)).

%   Obj 1: every mover is in act, what is moved in potency; the same is
%   not in potency and in act in respect of the same.
ratio(st(i_ii, 9, 3), obj(1),
      [ omne_movens_est_in_actu_quod_autem_movetur_est_in_potentia - prop(a, movens_seipsam, in_actu_et_in_potentia_respectu_eiusdem),
        non_est_idem_in_potentia_et_in_actu_respectu_eiusdem - prop(e, voluntas, in_actu_et_in_potentia_respectu_eiusdem) ],
      prop(e, voluntas, movens_seipsam)).
%   Obj 2: the movable is moved when the mover is present; the will is
%   always present to itself; so it would always be moving itself, which
%   is clearly false.
ratio(st(i_ii, 9, 3), obj(2),
      [ si_voluntas_seipsam_moveret_semper_moveretur - if(prop(a, voluntas, movens_seipsam), prop(a, voluntas, semper_motum)),
        quod_voluntas_semper_moveatur_patet_esse_falsum - prop(e, voluntas, semper_motum) ],
      prop(e, voluntas, movens_seipsam)).
%   Obj 3: the will is moved by the intellect; if it moved itself, the
%   same would be moved immediately by two movers at once.
ratio(st(i_ii, 9, 3), obj(3),
      [ si_voluntas_movet_seipsam_idem_simul_movetur_a_duobus_motoribus - if(prop(a, voluntas, movens_seipsam), prop(a, voluntas, motum_a_duobus_motoribus_immediate)),
        quod_idem_simul_moveatur_a_duobus_motoribus_videtur_inconveniens - prop(e, voluntas, motum_a_duobus_motoribus_immediate) ],
      prop(e, voluntas, movens_seipsam)).
%   Sed contra: the will is mistress of its own act, which it would not
%   be without the power to move itself to will.
ratio(st(i_ii, 9, 3), sed_contra,
      [ voluntas_domina_est_sui_actus - prop(a, voluntas, potentia_domina_sui_actus),
        quod_non_esset_si_non_haberet_in_potestate_movere_seipsam - prop(a, potentia_domina_sui_actus, movens_seipsam) ],
      prop(a, voluntas, movens_seipsam)).
%   As the intellect, by knowing the principle, reduces itself to the
%   knowledge of conclusions and so moves itself, so the will, by
%   willing the end, moves itself to will the means.
ratio(st(i_ii, 9, 3), respondeo,
      [ voluntas_per_hoc_quod_vult_finem_movet_seipsam_ad_volendum_ea_quae_sunt_ad_finem - prop(a, voluntas, reducens_se_in_actum_per_id_quod_actu_habet),
        intellectus_per_hoc_quod_cognoscit_principium_reducit_seipsum_de_potentia_in_actum - prop(a, reducens_se_in_actum_per_id_quod_actu_habet, movens_seipsam) ],
      prop(a, voluntas, movens_seipsam)).
%   Ad 2: the power of the will is always present to itself, but not the
%   act by which it wills an end, by which it moves itself.
ratio(st(i_ii, 9, 3), ad(2),
      [ actus_voluntatis_quo_vult_finem_non_semper_est_in_ipsa_voluntate - prop(e, voluntas, semper_motum) ],
      prop(e, voluntas, semper_motum)).

%   Ad 1: the will does not move and is moved in the same respect; as
%   actually willing the end it reduces itself to act as to the means.
solutio(st(i_ii, 9, 3), 1, distinguo(omne_movens_est_in_actu_quod_autem_movetur_est_in_potentia, sensus(quantum_ad_finem_et_ea_quae_sunt_ad_finem_secundum_idem), sensus(inquantum_actu_vult_finem_et_reducit_se_respectu_eorum_quae_sunt_ad_finem))).
solutio(st(i_ii, 9, 3), 2, nego(si_voluntas_seipsam_moveret_semper_moveretur)).
%   Ad 3: the will is moved by the intellect on the part of the object,
%   by itself as to the exercise of the act.
solutio(st(i_ii, 9, 3), 3, distinguo(quod_idem_simul_moveatur_a_duobus_motoribus_videtur_inconveniens, sensus(eodem_modo_motionis), sensus(diversis_modis_secundum_rationem_obiecti_et_quantum_ad_exercitium))).

st_cite(omne_movens_est_in_actu_quod_autem_movetur_est_in_potentia, 'Omne enim movens, inquantum huiusmodi, est in actu, quod autem movetur, est in potentia', 'For every mover, as such, is in act: whereas what is moved, is in potentiality').
st_cite(non_est_idem_in_potentia_et_in_actu_respectu_eiusdem, 'Sed non est idem in potentia et in actu respectu eiusdem', 'Now the same is not in potentiality and in act, in respect of the same').
st_cite(si_voluntas_seipsam_moveret_semper_moveretur, 'Praeterea, mobile movetur ad praesentiam moventis. Sed voluntas semper sibi est praesens. Si ergo ipsa seipsam moveret, semper moveretur', 'Further, the movable is moved on the mover being present. But the will is always present to itself. If, therefore, it moved itself, it would always be moving itself').
st_cite(quod_voluntas_semper_moveatur_patet_esse_falsum, 'Quod patet esse falsum', 'which is clearly false').
st_cite(si_voluntas_movet_seipsam_idem_simul_movetur_a_duobus_motoribus, 'Si igitur voluntas movet seipsam, sequitur quod idem simul moveatur a duobus motoribus immediate', 'If, therefore, the will move itself, it would follow that the same thing is at once moved immediately by two movers').
st_cite(quod_idem_simul_moveatur_a_duobus_motoribus_videtur_inconveniens, 'quod videtur inconveniens', 'which seems unreasonable').
st_cite(voluntas_domina_est_sui_actus, 'Sed contra est quia voluntas domina est sui actus, et in ipsa est velle et non velle', 'The will is mistress of its own act, and to it belongs to will and not to will').
st_cite(quod_non_esset_si_non_haberet_in_potestate_movere_seipsam, 'Quod non esset, si non haberet in potestate movere seipsam ad volendum', 'But this would not be so, had it not the power to move itself to will').
st_cite(voluntas_per_hoc_quod_vult_finem_movet_seipsam_ad_volendum_ea_quae_sunt_ad_finem, 'Et similiter voluntas per hoc quod vult finem, movet seipsam ad volendum ea quae sunt ad finem', 'And, in like manner, the will, through its volition of the end, moves itself to will the means').
st_cite(intellectus_per_hoc_quod_cognoscit_principium_reducit_seipsum_de_potentia_in_actum, 'Manifestum est autem quod intellectus per hoc quod cognoscit principium, reducit seipsum de potentia in actum, quantum ad cognitionem conclusionum, et hoc modo movet seipsum', 'But it is evident that the intellect, through its knowledge of the principle, reduces itself from potentiality to act, as to its knowledge of the conclusions; and thus it moves itself').
st_cite(actus_voluntatis_quo_vult_finem_non_semper_est_in_ipsa_voluntate, 'Ad secundum dicendum quod potentia voluntatis semper actu est sibi praesens, sed actus voluntatis, quo vult finem aliquem, non semper est in ipsa voluntate', 'The power of the will is always actually present to itself; but the act of the will, whereby it wills an end, is not always in the will').

%   ================================================================
%   a.4  Utrum voluntas moveatur ab aliquo exteriori principio.

conclusio(st(i_ii, 9, 4), prop(a, voluntas, mobile_ab_aliquo_exteriori)).

%   Obj 1: the will's movement is voluntary; and the voluntary is from
%   an intrinsic principle.
ratio(st(i_ii, 9, 4), obj(1),
      [ motus_voluntatis_est_voluntarius - prop(a, voluntas, cuius_motus_est_voluntarius),
        de_ratione_voluntarii_est_quod_sit_a_principio_intrinseco - prop(e, cuius_motus_est_voluntarius, mobile_ab_aliquo_exteriori) ],
      prop(e, voluntas, mobile_ab_aliquo_exteriori)).
%   Obj 2: the will cannot suffer violence; and the violent is that whose
%   principle is outside.
ratio(st(i_ii, 9, 4), obj(2),
      [ voluntas_violentiam_pati_non_potest - prop(e, voluntas, passibile_violentiae),
        violentum_est_cuius_principium_est_extra - prop(a, mobile_ab_aliquo_exteriori, passibile_violentiae) ],
      prop(e, voluntas, mobile_ab_aliquo_exteriori)).
%   Obj 3: what is sufficiently moved by one mover needs no other; the
%   will moves itself sufficiently.
ratio(st(i_ii, 9, 4), obj(3),
      [ voluntas_sufficienter_movet_seipsam - prop(a, voluntas, sufficienter_motum_ab_uno_motore),
        quod_sufficienter_movetur_ab_uno_motore_non_indiget_moveri_ab_alio - prop(e, sufficienter_motum_ab_uno_motore, mobile_ab_aliquo_exteriori) ],
      prop(e, voluntas, mobile_ab_aliquo_exteriori)).
%   Sed contra: the will is moved by its object, which can be something
%   exterior offered to the sense.
ratio(st(i_ii, 9, 4), sed_contra,
      [ voluntas_movetur_ab_obiecto - prop(a, voluntas, motum_ab_obiecto_suo),
        obiectum_voluntatis_potest_esse_aliqua_exterior_res_sensui_proposita - prop(a, motum_ab_obiecto_suo, mobile_ab_aliquo_exteriori) ],
      prop(a, voluntas, mobile_ab_aliquo_exteriori)).
%   As moved by its object, the will can be moved by something exterior.
ratio(st(i_ii, 9, 4), respondeo(1),
      [ secundum_quod_voluntas_movetur_ab_obiecto_moveri_potest_ab_aliquo_exteriori - prop(a, voluntas, mobile_ab_aliquo_exteriori) ],
      prop(a, voluntas, mobile_ab_aliquo_exteriori)).
%   As to the exercise: what is sometimes acting and sometimes in
%   potency needs a mover; the will begins to will; it moves itself only
%   through counsel from a previous volition, and this cannot go on to
%   infinity; so its first movement is from an exterior mover.
ratio(st(i_ii, 9, 4), respondeo(2),
      [ voluntas_incipit_velle_aliquid_cum_hoc_prius_non_vellet - prop(a, voluntas, quandoque_agens_in_actu_quandoque_in_potentia),
        omne_quod_quandoque_est_agens_in_actu_et_quandoque_in_potentia_indiget_moveri_ab_aliquo_movente - prop(a, quandoque_agens_in_actu_quandoque_in_potentia, indigens_moveri_ab_aliquo_movente),
        hoc_non_est_procedere_in_infinitum_ergo_voluntas_prodit_ex_instinctu_exterioris_moventis - if(prop(a, voluntas, indigens_moveri_ab_aliquo_movente), prop(a, voluntas, mobile_ab_aliquo_exteriori)) ],
      prop(a, voluntas, mobile_ab_aliquo_exteriori)).

%   Ad 1: the principle of the voluntary is within, but it need not be
%   the first principle unmoved by another.
solutio(st(i_ii, 9, 4), 1, distinguo(de_ratione_voluntarii_est_quod_sit_a_principio_intrinseco, sensus(quantum_ad_principium_proximum), sensus(quantum_ad_principium_primum_non_motum_ab_alio))).
%   Ad 2: for violence it is not enough that the principle be outside;
%   the patient must contribute nothing.
solutio(st(i_ii, 9, 4), 2, distinguo(violentum_est_cuius_principium_est_extra, sensus(quando_patiens_nil_confert_vim), sensus(quando_ipsa_voluntas_vult_ab_alio_mota))).
%   Ad 3: the will moves itself sufficiently in one respect, as the
%   proximate agent, not in every respect.
solutio(st(i_ii, 9, 4), 3, distinguo(voluntas_sufficienter_movet_seipsam, sensus(quantum_ad_aliquid_sicut_agens_proximum), sensus(quantum_ad_omnia))).

st_cite(motus_voluntatis_est_voluntarius, 'Motus enim voluntatis est voluntarius', 'For the movement of the will is voluntary').
st_cite(de_ratione_voluntarii_est_quod_sit_a_principio_intrinseco, 'Sed de ratione voluntarii est quod sit a principio intrinseco, sicut et de ratione naturalis', 'But it is essential to the voluntary act that it be from an intrinsic principle, just as it is essential to the natural act').
st_cite(voluntas_violentiam_pati_non_potest, 'Praeterea, voluntas violentiam pati non potest, ut supra ostensum est', 'Further, the will cannot suffer violence').
st_cite(violentum_est_cuius_principium_est_extra, 'Sed violentum est cuius principium est extra', 'But the violent act is one "the principle of which is outside the agent"').
st_cite(voluntas_sufficienter_movet_seipsam, 'Sed voluntas sufficienter movet seipsam', 'But the will moves itself sufficiently').
st_cite(quod_sufficienter_movetur_ab_uno_motore_non_indiget_moveri_ab_alio, 'Praeterea, quod sufficienter movetur ab uno motore, non indiget moveri ab alio', 'Further, that which is sufficiently moved by one mover, needs not to be moved by another').
st_cite(voluntas_movetur_ab_obiecto, 'Sed contra, voluntas movetur ab obiecto, ut dictum est', 'The will is moved by the object').
st_cite(obiectum_voluntatis_potest_esse_aliqua_exterior_res_sensui_proposita, 'Sed obiectum voluntatis potest esse aliqua exterior res sensui proposita', 'But the object of the will can be something exterior, offered to the sense').
st_cite(secundum_quod_voluntas_movetur_ab_obiecto_moveri_potest_ab_aliquo_exteriori, 'Respondeo dicendum quod, secundum quod voluntas movetur ab obiecto, manifestum est quod moveri potest ab aliquo exteriori', 'As far as the will is moved by the object, it is evident that it can be moved by something exterior').
st_cite(voluntas_incipit_velle_aliquid_cum_hoc_prius_non_vellet, 'Manifestum est autem quod voluntas incipit velle aliquid, cum hoc prius non vellet', 'Now it is evident that the will begins to will something, whereas previously it did not will it').
st_cite(omne_quod_quandoque_est_agens_in_actu_et_quandoque_in_potentia_indiget_moveri_ab_aliquo_movente, 'Omne enim quod quandoque est agens in actu et quandoque in potentia, indiget moveri ab aliquo movente', 'For everything that is at one time an agent actually, and at another time an agent in potentiality, needs to be moved by a mover').
st_cite(hoc_non_est_procedere_in_infinitum_ergo_voluntas_prodit_ex_instinctu_exterioris_moventis, 'Hoc autem non est procedere in infinitum. Unde necesse est ponere quod in primum motum voluntatis voluntas prodeat ex instinctu alicuius exterioris moventis', 'But this process could not go on to infinity. Wherefore we must, of necessity, suppose that the will advanced to its first movement in virtue of the instigation of some exterior mover').

%   ================================================================
%   a.5  Utrum voluntas moveatur a corpore caelesti.

conclusio(st(i_ii, 9, 5), prop(e, voluntas, directe_motum_a_corpore_caelesti)).

%   Obj 1: all various and multiform movements are reduced, as to their
%   cause, to the uniform movement of the heavens; and human movements
%   are various and multiform.
ratio(st(i_ii, 9, 5), obj(1),
      [ motus_humani_sunt_varii_et_multiformes - prop(a, voluntas, cuius_motus_sunt_varii_et_multiformes),
        omnes_motus_varii_et_multiformes_reducuntur_in_motum_caeli - prop(a, cuius_motus_sunt_varii_et_multiformes, directe_motum_a_corpore_caelesti) ],
      prop(a, voluntas, directe_motum_a_corpore_caelesti)).
%   Obj 2: the lower bodies are moved by the higher; the movements of the
%   human body, caused by the will, could not be reduced to the heavens
%   unless the will too were moved by them.
ratio(st(i_ii, 9, 5), obj(2),
      [ corpora_inferiora_moventur_per_corpora_superiora - prop(a, motus_humani_corporis, reductum_in_motum_caeli_sicut_in_causam),
        non_possent_reduci_in_motum_caeli_nisi_etiam_voluntas_a_caelo_moveretur - if(prop(a, motus_humani_corporis, reductum_in_motum_caeli_sicut_in_causam), prop(a, voluntas, directe_motum_a_corpore_caelesti)) ],
      prop(a, voluntas, directe_motum_a_corpore_caelesti)).
%   Obj 3: astrologers foretell truly future human acts, which would not
%   be so unless the heavenly bodies could move man's will.
ratio(st(i_ii, 9, 5), obj(3),
      [ astrologi_quaedam_vera_praenuntiant_de_humanis_actibus_futuris - prop(a, voluntas, cuius_actus_vere_praenuntiantur_ab_astrologis),
        quod_non_esset_si_corpora_caelestia_voluntatem_hominis_movere_non_possent - prop(a, cuius_actus_vere_praenuntiantur_ab_astrologis, directe_motum_a_corpore_caelesti) ],
      prop(a, voluntas, directe_motum_a_corpore_caelesti)).
%   Sed contra: Damascene: the heavenly bodies are not the causes of our
%   acts; they would be, if the will were moved by them.
ratio(st(i_ii, 9, 5), sed_contra,
      [ corpora_caelestia_non_sunt_causae_nostrorum_actuum - prop(e, corpus_caeleste, causa_nostrorum_actuum),
        essent_autem_si_voluntas_a_corporibus_caelestibus_moveretur - if(prop(a, voluntas, directe_motum_a_corpore_caelesti), prop(a, corpus_caeleste, causa_nostrorum_actuum)) ],
      prop(e, voluntas, directe_motum_a_corpore_caelesti)).
%   As to the exercise, a heavenly body cannot act directly on the will:
%   the will, being in the reason, is a power altogether incorporeal, and
%   no body can act on what is incorporeal.  (As object, and indirectly
%   through the passions, it can move the will.)
ratio(st(i_ii, 9, 5), respondeo,
      [ voluntas_est_potentia_omnino_immaterialis_et_incorporea - prop(a, voluntas, potentia_omnino_immaterialis),
        nullum_corpus_agere_potest_in_rem_incorpoream - prop(e, potentia_omnino_immaterialis, directe_motum_a_corpore_caelesti) ],
      prop(e, voluntas, directe_motum_a_corpore_caelesti)).
%   Ad 1: the multiform movements of the will are reduced to a uniform
%   cause above intellect and will, an immaterial substance, not a body.
ratio(st(i_ii, 9, 5), ad(1),
      [ multiformes_motus_voluntatis_humanae_reducuntur_in_aliquam_causam_uniformem - prop(a, voluntas, cuius_motus_sunt_varii_et_multiformes),
        non_oportet_quod_motus_voluntatis_in_motum_caeli_reducatur_sicut_in_causam - prop(e, voluntas, directe_motum_a_corpore_caelesti) ],
      prop(o, cuius_motus_sunt_varii_et_multiformes, directe_motum_a_corpore_caelesti)).
%   Ad 2: the movements of the human body are reduced to the heavens
%   through the organs, the sensitive appetite and exterior bodies; but
%   this movement of the will is on the part of the object offered from
%   without, not of an inward instigation.
ratio(st(i_ii, 9, 5), ad(2),
      [ motus_corporales_humani_reducuntur_in_motum_caelestis_corporis_sicut_in_causam - prop(a, motus_humani_corporis, reductum_in_motum_caeli_sicut_in_causam) ],
      prop(a, motus_humani_corporis, reductum_in_motum_caeli_sicut_in_causam)).
%   Ad 3: most men follow the passions, which the heavens can incline;
%   so predictions are fulfilled in the majority of cases; but the wise
%   man resists with a will nowise subject to the heavens.
ratio(st(i_ii, 9, 5), ad(3),
      [ ut_in_pluribus_verificantur_ea_quae_praenuntiantur_de_actibus_hominum - prop(a, voluntas, cuius_actus_vere_praenuntiantur_ab_astrologis),
        voluntas_libera_nequaquam_motui_caelesti_subiecta - prop(e, voluntas, directe_motum_a_corpore_caelesti) ],
      prop(o, cuius_actus_vere_praenuntiantur_ab_astrologis, directe_motum_a_corpore_caelesti)).

solutio(st(i_ii, 9, 5), 1, nego(omnes_motus_varii_et_multiformes_reducuntur_in_motum_caeli)).
solutio(st(i_ii, 9, 5), 2, nego(non_possent_reduci_in_motum_caeli_nisi_etiam_voluntas_a_caelo_moveretur)).
solutio(st(i_ii, 9, 5), 3, nego(quod_non_esset_si_corpora_caelestia_voluntatem_hominis_movere_non_possent)).

st_cite(motus_humani_sunt_varii_et_multiformes, 'Sed motus humani sunt varii et multiformes, incipientes postquam prius non fuerant', 'But human movements are various and multiform, since they begin to be, whereas previously they were not').
st_cite(omnes_motus_varii_et_multiformes_reducuntur_in_motum_caeli, 'Omnes enim motus varii et multiformes reducuntur, sicut in causam, in motum uniformem, qui est motus caeli', 'For all various and multiform movements are reduced, as to their cause, to a uniform movement which is that of the heavens').
st_cite(corpora_inferiora_moventur_per_corpora_superiora, 'Praeterea, secundum Augustinum, in III de Trin., corpora inferiora moventur per corpora superiora', 'Further, according to Augustine (De Trin. iii, 4) "the lower bodies are moved by the higher."').
st_cite(non_possent_reduci_in_motum_caeli_nisi_etiam_voluntas_a_caelo_moveretur, 'Sed motus humani corporis, qui causantur a voluntate, non possent reduci in motum caeli sicut in causam, nisi etiam voluntas a caelo moveretur', 'But the movements of the human body, which are caused by the will, could not be reduced to the movement of the heavens, as to their cause, unless the will too were moved by the heavens').
st_cite(astrologi_quaedam_vera_praenuntiant_de_humanis_actibus_futuris, 'Praeterea, per observationem caelestium corporum astrologi quaedam vera praenuntiant de humanis actibus futuris, qui sunt a voluntate', 'Further, by observing the heavenly bodies astrologers foretell the truth about future human acts, which are caused by the will').
st_cite(quod_non_esset_si_corpora_caelestia_voluntatem_hominis_movere_non_possent, 'Quod non esset, si corpora caelestia voluntatem hominis movere non possent', 'But this would not be so, if the heavenly bodies could not move man''s will').
st_cite(corpora_caelestia_non_sunt_causae_nostrorum_actuum, 'Sed contra est quod Damascenus dicit, in II libro, quod corpora caelestia non sunt causae nostrorum actuum', 'Damascene says (De Fide Orth. ii, 7) that "the heavenly bodies are not the causes of our acts."').
st_cite(essent_autem_si_voluntas_a_corporibus_caelestibus_moveretur, 'Essent autem, si voluntas, quae est humanorum actuum principium, a corporibus caelestibus moveretur', 'But they would be, if the will, which is the principle of human acts, were moved by the heavenly bodies').
st_cite(voluntas_est_potentia_omnino_immaterialis_et_incorporea, 'Voluntas enim, ut dicitur in III de anima, est in ratione. Ratio autem est potentia animae non alligata organo corporali. Unde relinquitur quod voluntas sit potentia omnino immaterialis et incorporea', 'For the "will," as stated in De Anima iii, 9, "is in the reason." Now the reason is a power of the soul, not bound to a bodily organ: wherefore it follows that the will is a power absolutely incorporeal and immaterial').
st_cite(nullum_corpus_agere_potest_in_rem_incorpoream, 'Manifestum est autem quod nullum corpus agere potest in rem incorpoream, sed potius e converso', 'But it is evident that no body can act on what is incorporeal, but rather the reverse').
st_cite(multiformes_motus_voluntatis_humanae_reducuntur_in_aliquam_causam_uniformem, 'Ad primum ergo dicendum quod multiformes motus voluntatis humanae reducuntur in aliquam causam uniformem, quae tamen est intellectu et voluntate superior', 'The multiform movements of the human will are reduced to some uniform cause, which, however, is above the intellect and will').
st_cite(non_oportet_quod_motus_voluntatis_in_motum_caeli_reducatur_sicut_in_causam, 'Unde non oportet quod motus voluntatis in motum caeli reducatur sicut in causam', 'Therefore there is no need for the movement of the will to be referred to the movement of the heavens, as to its cause').
st_cite(motus_corporales_humani_reducuntur_in_motum_caelestis_corporis_sicut_in_causam, 'Ad secundum dicendum quod motus corporales humani reducuntur in motum caelestis corporis sicut in causam', 'The movements of the human body are reduced, as to their cause, to the movement of a heavenly body').
st_cite(ut_in_pluribus_verificantur_ea_quae_praenuntiantur_de_actibus_hominum, 'Et ideo ut in pluribus verificantur ea quae praenuntiantur de actibus hominum secundum considerationem caelestium corporum', 'Consequently, in the majority of cases predictions about human acts, gathered from the observation of heavenly bodies, are fulfilled').
st_cite(voluntas_libera_nequaquam_motui_caelesti_subiecta, 'impedit per voluntatem liberam, et nequaquam motui caelesti subiectam, huiusmodi corporum caelestium effectus', 'he opposes his will, which is free and nowise subject to the movement of the heavens, to such like effects of the heavenly bodies').

%   ================================================================
%   a.6  Utrum voluntas moveatur a Deo solo, sicut ab exteriori
%        principio.

conclusio(st(i_ii, 9, 6), prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).

%   Obj 1: the inferior is naturally moved by its superior; and the will
%   of man has something above it after God, the angel.
ratio(st(i_ii, 9, 6), obj(1),
      [ voluntas_hominis_habet_aliquid_superius_post_deum_scilicet_angelum - prop(a, voluntas, habens_aliquid_superius_post_deum),
        inferius_natum_est_moveri_a_suo_superiori - prop(e, habens_aliquid_superius_post_deum, motum_a_solo_deo_sicut_ab_exteriori_principio) ],
      prop(e, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).
%   Obj 2: the act of the will follows that of the intellect; and man's
%   intellect is reduced to act by the angel also; so too the will.
ratio(st(i_ii, 9, 6), obj(2),
      [ intellectus_hominis_reducitur_in_suum_actum_etiam_ab_angelo - prop(a, intellectus_hominis, motum_ab_angelo),
        actus_voluntatis_sequitur_actum_intellectus_ergo_eadem_ratione_et_voluntas - if(prop(a, intellectus_hominis, motum_ab_angelo), prop(e, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)) ],
      prop(e, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).
%   Obj 3: God is cause only of good things; so if the will were moved
%   by God alone it would never be moved to evil; yet it is the will by
%   which we sin.
ratio(st(i_ii, 9, 6), obj(3),
      [ si_a_solo_deo_voluntas_moveretur_nunquam_moveretur_ad_malum - if(prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio), prop(a, voluntas, nunquam_motum_ad_malum)),
        voluntas_est_qua_peccatur - prop(e, voluntas, nunquam_motum_ad_malum) ],
      prop(e, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).
%   Sed contra: Phil. 2:13, "It is God Who worketh in us both to will
%   and to accomplish."
ratio(st(i_ii, 9, 6), sed_contra,
      [ apostolus_dicit_deus_operatur_in_nobis_velle_et_perficere - prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio) ],
      prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).
%   A voluntary movement cannot be from an exterior principle that is
%   not the cause of the will; and the cause of the will is God alone:
%   first, because the will is a power of the rational soul, created by
%   God alone;
ratio(st(i_ii, 9, 6), respondeo(1),
      [ motus_voluntarius_non_potest_esse_a_principio_extrinseco_quod_non_est_causa_voluntatis - if(prop(a, voluntas, causatum_a_solo_deo), prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)),
        voluntas_est_potentia_animae_rationalis_quae_a_solo_deo_causatur - prop(a, voluntas, causatum_a_solo_deo) ],
      prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).
%   second, because the will is ordered to the universal good, and a
%   particular cause does not give a universal inclination.
ratio(st(i_ii, 9, 6), respondeo(2),
      [ motus_voluntarius_non_potest_esse_a_principio_extrinseco_quod_non_est_causa_voluntatis - if(prop(a, voluntas, causatum_a_solo_deo), prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)),
        voluntas_habet_ordinem_ad_universale_bonum - prop(a, voluntas, ordinatum_ad_universale_bonum),
        particularis_causa_non_dat_inclinationem_universalem - prop(a, ordinatum_ad_universale_bonum, causatum_a_solo_deo) ],
      prop(a, voluntas, motum_a_solo_deo_sicut_ab_exteriori_principio)).
%   Ad 2: man's intellect is moved by the angel on the part of the
%   object; and so the will too can be moved by a creature from without.
ratio(st(i_ii, 9, 6), ad(2),
      [ intellectus_hominis_movetur_ab_angelo_ex_parte_obiecti - prop(a, intellectus_hominis, motum_ab_angelo) ],
      prop(a, intellectus_hominis, motum_ab_angelo)).
%   Ad 3: God moves the will as universal mover to the universal object,
%   good; man determines himself by reason to this or that.
ratio(st(i_ii, 9, 6), ad(3),
      [ deus_movet_voluntatem_hominis_sicut_universalis_motor_ad_universale_obiectum - prop(a, voluntas, motum_a_deo_ut_universali_motore_ad_bonum) ],
      prop(a, voluntas, motum_a_deo_ut_universali_motore_ad_bonum)).

%   Ad 1: the angel is not above man as the cause of his will, as the
%   heavenly bodies are causes of natural forms.
solutio(st(i_ii, 9, 6), 1, distinguo(inferius_natum_est_moveri_a_suo_superiori, sensus(de_superiori_quod_est_causa_naturae_inferioris), sensus(de_superiori_quod_non_est_causa_voluntatis))).
solutio(st(i_ii, 9, 6), 2, distinguo(actus_voluntatis_sequitur_actum_intellectus_ergo_eadem_ratione_et_voluntas, sensus(quantum_ad_motionem_ex_parte_obiecti), sensus(quantum_ad_exercitium_actus_ab_exteriori_principio))).
solutio(st(i_ii, 9, 6), 3, distinguo(si_a_solo_deo_voluntas_moveretur_nunquam_moveretur_ad_malum, sensus(si_deus_determinaret_voluntatem_ad_hoc_vel_illud), sensus(si_deus_movet_voluntatem_sicut_universalis_motor_ad_bonum))).

st_cite(voluntas_hominis_habet_aliquid_superius_post_deum_scilicet_angelum, 'Sed voluntas hominis habet aliquid superius post Deum; scilicet Angelum', 'But there is something which is higher than the will of man and below God, namely, the angel').
st_cite(inferius_natum_est_moveri_a_suo_superiori, 'Inferius enim natum est moveri a suo superiori, sicut corpora inferiora a corporibus caelestibus', 'For it is natural that the inferior be moved by its superior: thus the lower bodies are moved by the heavenly bodies').
st_cite(intellectus_hominis_reducitur_in_suum_actum_etiam_ab_angelo, 'Sed intellectus hominis reducitur in suum actum non solum a Deo, sed etiam ab Angelo per illuminationes, ut Dionysius dicit', 'But man''s intellect is reduced to act, not by God alone, but also by the angel who enlightens it').
st_cite(actus_voluntatis_sequitur_actum_intellectus_ergo_eadem_ratione_et_voluntas, 'Praeterea, actus voluntatis sequitur actum intellectus. ... Ergo eadem ratione et voluntas', 'Further, the act of the will follows the act of the intellect. ... For the same reason, therefore, the will also is moved by an angel').
st_cite(si_a_solo_deo_voluntas_moveretur_nunquam_moveretur_ad_malum, 'Si ergo a solo Deo voluntas hominis moveretur, nunquam moveretur ad malum', 'If, therefore man''s will were moved by God alone, it would never be moved to evil').
st_cite(voluntas_est_qua_peccatur, 'cum tamen voluntas sit qua peccatur et recte vivitur, ut Augustinus dicit', 'and yet it is the will whereby "we sin and whereby we do right," as Augustine says').
st_cite(apostolus_dicit_deus_operatur_in_nobis_velle_et_perficere, 'Sed contra est quod apostolus dicit, ad Philipp. II, Deus est qui operatur in nobis velle et perficere', '"It is God Who worketh in us" ... "both to will and to accomplish."').
st_cite(motus_voluntarius_non_potest_esse_a_principio_extrinseco_quod_non_est_causa_voluntatis, 'sed quod motus voluntarius eius sit ab aliquo principio extrinseco quod non est causa voluntatis, est impossibile', 'but that his voluntary movement be from an exterior principle that is not the cause of his will, is impossible').
st_cite(voluntas_est_potentia_animae_rationalis_quae_a_solo_deo_causatur, 'Primo quidem, ex hoc quod voluntas est potentia animae rationalis, quae a solo Deo causatur per creationem', 'First, because the will is a power of the rational soul, which is caused by God alone, by creation').
st_cite(voluntas_habet_ordinem_ad_universale_bonum, 'Secundo vero ex hoc patet, quod voluntas habet ordinem ad universale bonum', 'Secondly, it is evident from the fact that the will is ordained to the universal good').
st_cite(particularis_causa_non_dat_inclinationem_universalem, 'Unde nihil aliud potest esse voluntatis causa, nisi ipse Deus, qui est universale bonum. Omne autem aliud bonum per participationem dicitur, et est quoddam particulare bonum, particularis autem causa non dat inclinationem universalem', 'Wherefore nothing else can be the cause of the will, except God Himself, Who is the universal good: while every other good is good by participation, and is some particular good, and a particular cause does not give a universal inclination').
st_cite(intellectus_hominis_movetur_ab_angelo_ex_parte_obiecti, 'Ad secundum dicendum quod intellectus hominis movetur ab Angelo ex parte obiecti', 'Man''s intellect is moved by an angel, on the part of the object').
st_cite(deus_movet_voluntatem_hominis_sicut_universalis_motor_ad_universale_obiectum, 'Ad tertium dicendum quod Deus movet voluntatem hominis, sicut universalis motor, ad universale obiectum voluntatis, quod est bonum', 'God moves man''s will, as the Universal Mover, to the universal object of the will, which is good').
