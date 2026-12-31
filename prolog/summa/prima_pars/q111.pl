/*  summa/prima_pars/q111.pl -- I q.111, how angels act on man.

    De actione Angelorum in homines: men are enlightened by the angels
    (a.1); an angel cannot change man's will from within, though he can
    move it by persuasion or by rousing the passions (a.2); he can change
    man's imagination (a.3) and his senses (a.4).  Texts are in
    summa/data/prima_pars/q111.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum Angelus possit illuminare intellectum hominis.

conclusio(st(i, 111, 1), prop(a, man, enlightened_by_the_angels)).

%   Obj 1: man is enlightened by faith, and faith is immediately from
%   God.
ratio(st(i, 111, 1), obj(1),
      [ homo_illuminatur_per_fidem - prop(a, enlightened_by_the_angels, receiving_from_the_angels_something_towards_faith),
        fides_immediate_est_a_deo - prop(e, man, receiving_from_the_angels_something_towards_faith) ],
      prop(e, man, enlightened_by_the_angels)).
%   Obj 2: divine things are made known to men by natural reason and by
%   the creature, and both are immediately from God.
ratio(st(i, 111, 1), obj(2),
      [ implicitum_qui_per_rationem_naturalem_et_creaturam_illuminatur_non_illuminatur_per_angelos - prop(e, enlightened_by_natural_reason_and_by_creatures, enlightened_by_the_angels),
        utrumque_est_a_deo_immediate_ratio_naturalis_et_creatura - prop(a, man, enlightened_by_natural_reason_and_by_creatures) ],
      prop(e, man, enlightened_by_the_angels)).
%   Obj 3: whoever is enlightened is conscious of it, and men do not
%   perceive that they are enlightened by angels.
ratio(st(i, 111, 1), obj(3),
      [ quicumque_illuminatur_cognoscit_suam_illuminationem - prop(a, enlightened_by_the_angels, aware_of_being_enlightened_by_the_angels),
        homines_non_percipiunt_se_ab_angelis_illuminari - prop(e, man, aware_of_being_enlightened_by_the_angels) ],
      prop(e, man, enlightened_by_the_angels)).
%   The revelations of divine things reach men through the angels, and
%   such revelations are enlightenments.
ratio(st(i, 111, 1), sed_contra,
      [ revelationes_divinorum_perveniunt_ad_homines_mediantibus_angelis - prop(a, man, receiving_revelations_of_divine_things_through_the_angels),
        huiusmodi_revelationes_sunt_illuminationes - prop(a, receiving_revelations_of_divine_things_through_the_angels, enlightened_by_the_angels) ],
      prop(a, man, enlightened_by_the_angels)).
%   Providence subjects the lower to the actions of the higher; as the
%   lower angels are enlightened by the higher, so men, who are below the
%   angels, by them.
ratio(st(i, 111, 1), respondeo(1),
      [ homines_sunt_angelis_inferiores - prop(a, man, inferior_to_the_angels),
        divinae_providentiae_ordo_habet_ut_actionibus_superiorum_inferiora_subdantur - prop(a, inferior_to_the_angels, enlightened_by_the_angels) ],
      prop(a, man, enlightened_by_the_angels)).
%   The angels propose intelligible truth to men under the likenesses of
%   sensible things, and strengthen their intellect.
ratio(st(i, 111, 1), respondeo(2),
      [ intelligibilem_veritatem_proponunt_angeli_hominibus_sub_similitudinibus_sensibilium - prop(a, man, receiving_intelligible_truth_under_sensible_likenesses) ],
      prop(a, man, receiving_intelligible_truth_under_sensible_likenesses)).
%   Ad 2: natural reason, immediately from God, can be strengthened by an
%   angel, so that man rises more perfectly from creatures to God.
ratio(st(i, 111, 1), ad(2),
      [ utrumque_est_a_deo_immediate_ratio_naturalis_et_creatura - prop(a, man, enlightened_by_natural_reason_and_by_creatures),
        per_angelum_adiuvatur_homo_ut_ex_creaturis_perfectius_in_divinam_cognitionem_deveniat - prop(a, man, enlightened_by_the_angels) ],
      prop(i, enlightened_by_natural_reason_and_by_creatures, enlightened_by_the_angels)).

%   Ad 1: as to the habit of faith, faith is from God alone; as to the
%   proposing of what is to be believed, chiefly through the angels.
solutio(st(i, 111, 1), 1, distinguo(fides_immediate_est_a_deo, sensus(quantum_ad_habitum_fidei), sensus(quantum_ad_propositionem_credibilium))).
solutio(st(i, 111, 1), 2, nego(implicitum_qui_per_rationem_naturalem_et_creaturam_illuminatur_non_illuminatur_per_angelos)).
%   Ad 3: on the part of the object, whoever is enlightened knows it; on
%   the part of the principle, not.
solutio(st(i, 111, 1), 3, distinguo(quicumque_illuminatur_cognoscit_suam_illuminationem, sensus(ex_parte_rei_intellectae), sensus(ex_parte_principii))).

st_cite(homo_illuminatur_per_fidem, 'homo enim illuminatur per fidem, unde Dionysius, in Eccles. Hier., illuminationem attribuit Baptismo, qui est fidei sacramentum', 'for man is enlightened by faith; hence Dionysius (Eccl. Hier. iii) attributes enlightenment to baptism, as "the sacrament of faith."').
st_cite(fides_immediate_est_a_deo, 'sed fides immediate est a Deo; secundum illud ad Ephes. II, gratia estis salvati per fidem, et non ex vobis; Dei enim donum est', 'but faith is immediately from God, according to Eph. 2:8: "By grace you are saved through faith, and that not of yourselves, for it is the gift of God."').
st_cite(implicitum_qui_per_rationem_naturalem_et_creaturam_illuminatur_non_illuminatur_per_angelos, '(implicitum:) qui per rationem naturalem et per creaturam illuminatur, non illuminatur per Angelos', '(implicit:) he who is enlightened by natural reason and by the creature is not enlightened by the angels').
st_cite(utrumque_est_a_deo_immediate_ratio_naturalis_et_creatura, 'non solum ratio naturalis ad hoc profuit ut divina hominibus manifestarentur, sed etiam Deus illis revelavit per opus suum, scilicet per creaturam. Sed utrumque est a Deo immediate, scilicet ratio naturalis, et creatura', '"not only natural reason availed for the manifestation of Divine truths to men, but God also revealed them by His work," that is, by His creature. But both are immediately from God—that is, natural reason and the creature').
st_cite(quicumque_illuminatur_cognoscit_suam_illuminationem, 'quicumque illuminatur, cognoscit suam illuminationem', 'whoever is enlightened is conscious of being enlightened').
st_cite(homines_non_percipiunt_se_ab_angelis_illuminari, 'sed homines non percipiunt se ab Angelis illuminari', 'but man is not conscious of being enlightened by angels').
st_cite(revelationes_divinorum_perveniunt_ad_homines_mediantibus_angelis, 'Dionysius probat, in IV cap. Cael. Hier., quod revelationes divinorum perveniunt ad homines mediantibus Angelis', 'Dionysius says (Coel. Hier. iv) that the revelation of Divine things reaches men through the ministry of the angels').
st_cite(huiusmodi_revelationes_sunt_illuminationes, 'huiusmodi autem revelationes sunt illuminationes, ut supra dictum est', 'but such revelation is an enlightenment as we have stated').
st_cite(homines_sunt_angelis_inferiores, 'ita homines qui sunt Angelis inferiores, per eos illuminantur', 'so men, who are inferior to the angels, are enlightened by them').
st_cite(divinae_providentiae_ordo_habet_ut_actionibus_superiorum_inferiora_subdantur, 'cum divinae providentiae ordo habeat ut actionibus superiorum inferiora subdantur, ut supra dictum est; sicut inferiores Angeli illuminantur per superiores', 'since the order of Divine Providence disposes that lower things be subject to the actions of higher, as explained above ...; as the inferior angels are enlightened by the superior').
st_cite(intelligibilem_veritatem_proponunt_angeli_hominibus_sub_similitudinibus_sensibilium, 'et ideo intelligibilem veritatem proponunt Angeli hominibus sub similitudinibus sensibilium', 'so the angels propose the intelligible truth to men under the similitudes of sensible things').
st_cite(per_angelum_adiuvatur_homo_ut_ex_creaturis_perfectius_in_divinam_cognitionem_deveniat, 'ratio naturalis, quae est immediate a Deo, potest per Angelum confortari ... Et sic per Angelum adiuvatur homo, ut ex creaturis perfectius in divinam cognitionem deveniat', 'natural reason, which is immediately from God, can be strengthened by an angel ... Thus man is assisted by an angel so that he may obtain from creatures a more perfect knowledge of God').

%   ================================================================
%   a.2  Utrum possit immutare affectum eius.

conclusio(st(i, 111, 2), prop(e, angel, able_to_change_the_will_of_man_from_within)).
conclusio(st(i, 111, 2), prop(a, angel, able_to_move_the_will_of_man_by_persuasion_or_by_rousing_the_passions)).

%   Obj 1: the angels are fire, burning away our vices, which could not
%   be unless they changed the will.
ratio(st(i, 111, 2), obj(1),
      [ ignis_sunt_dum_spiritu_fervent_et_vitia_nostra_urunt - prop(a, angel, burning_away_our_vices),
        hoc_non_esset_nisi_voluntatem_immutarent - prop(a, burning_away_our_vices, able_to_change_the_will_of_man_from_within) ],
      prop(a, angel, able_to_change_the_will_of_man_from_within)).
%   Obj 2: the devil sends and kindles evil thoughts, and by parity the
%   good angels good ones, which they could not do without changing the
%   will.
ratio(st(i, 111, 2), obj(2),
      [ angeli_boni_immittunt_et_incendunt_bonas_cogitationes - prop(a, angel, sending_and_kindling_thoughts),
        hoc_non_possent_facere_nisi_immutarent_voluntatem - prop(a, sending_and_kindling_thoughts, able_to_change_the_will_of_man_from_within) ],
      prop(a, angel, able_to_change_the_will_of_man_from_within)).
%   Obj 3: as the angel can change the imagination serving the
%   intellect, so the sensitive appetite serving the will.
ratio(st(i, 111, 2), obj(3),
      [ sicut_illuminat_intellectum_ita_potest_immutare_voluntatem - if(prop(a, angel, enlightening_the_human_intellect_through_the_phantasms), prop(a, angel, able_to_change_the_will_of_man_from_within)),
        angelus_illuminat_intellectum_hominis_mediantibus_phantasmatibus - prop(a, angel, enlightening_the_human_intellect_through_the_phantasms) ],
      prop(a, angel, able_to_change_the_will_of_man_from_within)).
ratio(st(i, 111, 2), sed_contra,
      [ immutare_voluntatem_est_proprium_dei - prop(e, angel, able_to_change_the_will_of_man_from_within) ],
      prop(e, angel, able_to_change_the_will_of_man_from_within)).
%   The movement of the will is its inclination to the thing willed; and
%   as the natural inclination is only from God who gives the nature, so
%   the voluntary inclination only from God who causes the will.
ratio(st(i, 111, 2), respondeo(1),
      [ solius_dei_est_sic_immutare_voluntatem_qui_dat_naturae_intellectuali_virtutem_talis_inclinationis - prop(a, able_to_change_the_will_of_man_from_within, causing_the_will),
        inclinatio_voluntaria_non_est_nisi_a_deo_qui_causat_voluntatem - prop(e, angel, causing_the_will) ],
      prop(e, angel, able_to_change_the_will_of_man_from_within)).
%   From without, an angel moves the will by way of persuasion, and by
%   rousing the passions of the sensitive appetite, yet not of
%   necessity.
ratio(st(i, 111, 2), respondeo(2),
      [ angeli_inquantum_possunt_concitare_passiones_possunt_voluntatem_movere - prop(a, angel, able_to_move_the_will_of_man_by_persuasion_or_by_rousing_the_passions) ],
      prop(a, angel, able_to_move_the_will_of_man_by_persuasion_or_by_rousing_the_passions)).
%   Ad 1: God's ministers, men or angels, burn away vices by way of
%   persuasion.
ratio(st(i, 111, 2), ad(1),
      [ immutare_voluntatem_est_proprium_dei - prop(e, angel, able_to_change_the_will_of_man_from_within),
        ministri_dei_dicuntur_urere_vitia_per_modum_persuasionis - prop(a, angel, burning_away_our_vices) ],
      prop(o, burning_away_our_vices, able_to_change_the_will_of_man_from_within)).
%   Ad 3: the intellect now understands only by turning to the phantasms,
%   but the will can will by the judgment of reason, not following the
%   passion.
ratio(st(i, 111, 2), ad(3),
      [ voluntas_humana_potest_aliquid_velle_ex_iudicio_rationis_non_sequendo_passionem - prop(a, voluntas_humana, able_to_will_by_the_judgment_of_reason_against_the_passion) ],
      prop(a, voluntas_humana, able_to_will_by_the_judgment_of_reason_against_the_passion)).

solutio(st(i, 111, 2), 1, nego(hoc_non_esset_nisi_voluntatem_immutarent)).
%   Ad 2: the demons kindle thoughts by persuasion or by rousing the
%   passions, not by causing them within; good thoughts are from God,
%   procured by the ministry of the angels.
solutio(st(i, 111, 2), 2, distinguo(angeli_boni_immittunt_et_incendunt_bonas_cogitationes, sensus(incitando_per_modum_persuadentis_vel_passionem_concitantis), sensus(cogitationes_interius_causando))).
solutio(st(i, 111, 2), 3, nego(sicut_illuminat_intellectum_ita_potest_immutare_voluntatem)).

st_cite(ignis_sunt_dum_spiritu_fervent_et_vitia_nostra_urunt, 'super illud Heb. I, qui facit Angelos suos spiritus, et ministros suos flammam ignis, dicit Glossa quod ignis sunt, dum spiritu fervent, et vitia nostra urunt', 'upon the text, "Who maketh His angels spirits and His ministers a flame of fire" (Heb. 1:7), the gloss notes that "they are fire, as being spiritually fervent, and as burning away our vices."').
st_cite(hoc_non_esset_nisi_voluntatem_immutarent, 'sed hoc non esset, nisi voluntatem immutarent', 'this could not be, however, unless they changed the will').
st_cite(angeli_boni_immittunt_et_incendunt_bonas_cogitationes, 'Beda dicit quod Diabolus non est immissor malarum cogitationum, sed incensor ... Et pari ratione, Angeli boni immittunt et incendunt bonas cogitationes', 'Bede says (Super Matth. xv, 11), that, "the devil does not send wicked thoughts, but kindles them." ... in like manner also the good angels introduce and kindle good thoughts').
st_cite(hoc_non_possent_facere_nisi_immutarent_voluntatem, 'sed hoc non possent facere, nisi immutarent voluntatem', 'but this could only be if they changed the will').
st_cite(sicut_illuminat_intellectum_ita_potest_immutare_voluntatem, 'sed sicut phantasia, quae deservit intellectui, potest immutari ab Angelo; ita et appetitus sensitivus qui deservit voluntati ... Ergo sicut illuminat intellectum, ita potest immutare voluntatem', 'but as the imagination which serves the intellect can be changed by an angel, so can the sensitive appetite which serves the will ... Therefore as the angel enlightens the mind, so can he change the will').
st_cite(angelus_illuminat_intellectum_hominis_mediantibus_phantasmatibus, 'Angelus, sicut est dictum, illuminat intellectum hominis mediantibus phantasmatibus', 'the angel, as above explained, enlightens the human intellect by means of the phantasms').
st_cite(immutare_voluntatem_est_proprium_dei, 'immutare voluntatem est proprium Dei; secundum illud Prov. XXI, cor regis in manu domini; quocumque voluerit, vertet illud', 'to change the will belongs to God alone, according to Prov. 21:1: "The heart of the king is in the hand of the Lord, whithersoever He will He shall turn it."').
st_cite(solius_dei_est_sic_immutare_voluntatem_qui_dat_naturae_intellectuali_virtutem_talis_inclinationis, 'cum motus voluntatis non sit aliud quam inclinatio voluntatis in rem volitam, solius Dei est sic immutare voluntatem, qui dat naturae intellectuali virtutem talis inclinationis', 'since the movement of the will is nothing but the inclination of the will to the thing willed, God alone can thus change the will, because He gives the power of such an inclination to the intellectual nature').
st_cite(inclinatio_voluntaria_non_est_nisi_a_deo_qui_causat_voluntatem, 'sicut enim inclinatio naturalis non est nisi a Deo qui dat naturam; ita inclinatio voluntaria non est nisi a Deo, qui causat voluntatem', 'for as the natural inclination is from God alone Who gives the nature, so the inclination of the will is from God alone, Who causes the will').
st_cite(angeli_inquantum_possunt_concitare_passiones_possunt_voluntatem_movere, 'Angelus autem et homo per modum suadentis ... Et sic etiam Angeli, inquantum possunt concitare huiusmodi passiones, possunt voluntatem movere. Non tamen ex necessitate', 'but an angel and man move the will by way of persuasion ... In this manner the angels, as being able to rouse these passions, can move the will, not however by necessity').
st_cite(ministri_dei_dicuntur_urere_vitia_per_modum_persuasionis, 'ministri Dei, vel homines vel Angeli, dicuntur urere vitia, et inflammare ad virtutes, per modum persuasionis', 'those who act as God''s ministers, either men or angels, are said to burn away vices, and to incite to virtue by way of persuasion').
st_cite(voluntas_humana_potest_aliquid_velle_ex_iudicio_rationis_non_sequendo_passionem, 'sed voluntas humana potest aliquid velle ex iudicio rationis, non sequendo passionem appetitus sensitivi. Unde non est simile', 'but the human will can will something following the judgment of reason rather than the passion of the sensitive appetite. Hence the comparison does not hold').

%   ================================================================
%   a.3  Utrum possit immutare imaginationem eius.

conclusio(st(i, 111, 3), prop(a, angel, able_to_change_the_imagination_of_man)).

%   Obj 1: phantasy is a motion caused by the sense in act, which a
%   change wrought by an angel would not be.
ratio(st(i, 111, 3), obj(1),
      [ phantasia_est_motus_factus_a_sensu_secundum_actum - prop(a, able_to_change_the_imagination_of_man, causing_a_motion_from_the_sense_in_act),
        si_fieret_per_immutationem_angeli_non_fieret_a_sensu_secundum_actum - prop(e, angel, causing_a_motion_from_the_sense_in_act) ],
      prop(e, angel, able_to_change_the_imagination_of_man)).
%   Obj 2: the forms in the imagination are nobler than those in
%   sensible matter, and an angel cannot impress these.
ratio(st(i, 111, 3), obj(2),
      [ formae_in_imaginatione_sunt_nobiliores_formis_in_materia_sensibili - prop(a, able_to_change_the_imagination_of_man, able_to_impress_forms_on_sensible_matter),
        angelus_non_potest_imprimere_formas_in_materia_sensibili - prop(e, angel, able_to_impress_forms_on_sensible_matter) ],
      prop(e, angel, able_to_change_the_imagination_of_man)).
%   Obj 3: one spirit shows another what it knows by being mingled with
%   it, and an angel cannot be mingled with the imagination.
ratio(st(i, 111, 3), obj(3),
      [ commixtione_alterius_spiritus_fieri_potest_ut_ea_quae_ipse_scit_ostendat - prop(a, able_to_change_the_imagination_of_man, able_to_be_mingled_with_the_imagination),
        non_videtur_quod_angelus_possit_misceri_imaginationi_humanae - prop(e, angel, able_to_be_mingled_with_the_imagination) ],
      prop(e, angel, able_to_change_the_imagination_of_man)).
%   Obj 4: in imaginary vision man cleaves to likenesses as to things,
%   which is deception, and a good angel cannot cause deception.
ratio(st(i, 111, 3), obj(4),
      [ in_visione_imaginaria_est_quaedam_deceptio - prop(a, causing_an_imaginary_vision, a_cause_of_deception),
        angelus_bonus_non_potest_esse_causa_deceptionis - prop(e, angelus_bonus, a_cause_of_deception) ],
      prop(e, angelus_bonus, causing_an_imaginary_vision)).
%   What appears in dreams is seen by imaginary vision, and angels
%   reveal things in dreams.
ratio(st(i, 111, 3), sed_contra,
      [ angeli_revelant_aliqua_in_somnis - prop(a, angel, revealing_things_in_dreams),
        ea_quae_apparent_in_somnis_videntur_imaginaria_visione - prop(a, revealing_things_in_dreams, able_to_change_the_imagination_of_man) ],
      prop(a, angel, able_to_change_the_imagination_of_man)).
%   Whatever can be caused by the local motion of bodies is subject to
%   the angels' natural power; and imaginary apparitions are caused by
%   the local motion of the spirits and humors.
ratio(st(i, 111, 3), respondeo,
      [ quae_ex_motu_locali_aliquorum_corporum_possunt_causari_subsunt_virtuti_naturali_angelorum - prop(a, angel, able_to_move_the_spirits_and_humors_locally),
        apparitiones_imaginariae_causantur_ex_locali_mutatione_corporalium_spirituum_et_humorum - prop(a, able_to_move_the_spirits_and_humors_locally, able_to_change_the_imagination_of_man) ],
      prop(a, angel, able_to_change_the_imagination_of_man)).
%   Ad 1: the first principle of phantasy is the sense in act, but the
%   imagination is sometimes informed from impressions kept within.
ratio(st(i, 111, 3), ad(1),
      [ si_fieret_per_immutationem_angeli_non_fieret_a_sensu_secundum_actum - prop(e, angel, causing_a_motion_from_the_sense_in_act),
        aliquando_imaginatio_informatur_ab_impressionibus_interius_conservatis - prop(a, angel, able_to_change_the_imagination_of_man) ],
      prop(o, able_to_change_the_imagination_of_man, causing_a_motion_from_the_sense_in_act)).
%   Ad 2: the angel changes the imagination not by impressing a new
%   form, but by the local motion of the spirits and humors.
ratio(st(i, 111, 3), ad(2),
      [ angelus_non_potest_imprimere_formas_in_materia_sensibili - prop(e, angel, able_to_impress_forms_on_sensible_matter),
        angelus_transmutat_imaginationem_per_motum_localem_spirituum_et_humorum - prop(a, angel, able_to_change_the_imagination_of_man) ],
      prop(o, able_to_change_the_imagination_of_man, able_to_impress_forms_on_sensible_matter)).
%   Ad 4: an angel causing an imaginary vision sometimes enlightens the
%   intellect too, and then there is no deception; and when he does not,
%   the deception is from the defect of the intellect, not from him.
ratio(st(i, 111, 3), ad(4),
      [ angelus_bonus_non_potest_esse_causa_deceptionis - prop(e, angelus_bonus, a_cause_of_deception),
        angelus_causans_imaginariam_visionem_quandoque_simul_intellectum_illuminat - prop(a, angelus_bonus, causing_an_imaginary_vision) ],
      prop(o, causing_an_imaginary_vision, a_cause_of_deception)).

solutio(st(i, 111, 3), 1, nego(phantasia_est_motus_factus_a_sensu_secundum_actum)).
solutio(st(i, 111, 3), 2, nego(formae_in_imaginatione_sunt_nobiliores_formis_in_materia_sensibili)).
%   Ad 3: the angel is mingled with the imagination not by essence but
%   by the effect he produces in it.
solutio(st(i, 111, 3), 3, distinguo(non_videtur_quod_angelus_possit_misceri_imaginationi_humanae, sensus(commixtione_per_essentiam), sensus(commixtione_per_effectum))).
solutio(st(i, 111, 3), 4, nego(in_visione_imaginaria_est_quaedam_deceptio)).

st_cite(phantasia_est_motus_factus_a_sensu_secundum_actum, 'phantasia enim, ut dicitur in libro de anima, est motus factus a sensu secundum actum', 'for the phantasy, as is said De Anima iii, is "a motion caused by the sense in act."').
st_cite(si_fieret_per_immutationem_angeli_non_fieret_a_sensu_secundum_actum, 'sed si fieret per immutationem Angeli, non fieret a sensu secundum actum', 'but if this motion were caused by an angel, it would not be caused by the sense in act').
st_cite(formae_in_imaginatione_sunt_nobiliores_formis_in_materia_sensibili, 'formae quae sunt in imaginatione, cum sint spirituales, sunt nobiliores formis quae sunt in materia sensibili', 'since the forms in the imagination are spiritual, they are nobler than the forms existing in sensible matter').
st_cite(angelus_non_potest_imprimere_formas_in_materia_sensibili, 'sed Angelus non potest imprimere formas in materia sensibili, ut dictum est', 'but an angel cannot impress forms upon sensible matter').
st_cite(commixtione_alterius_spiritus_fieri_potest_ut_ea_quae_ipse_scit_ostendat, 'commixtione alterius spiritus fieri potest ut ea quae ipse scit, per huiusmodi imagines ei cui miscetur ostendat', '"One spirit by intermingling with another can communicate his knowledge to the other spirit by these images"').
st_cite(non_videtur_quod_angelus_possit_misceri_imaginationi_humanae, 'sed non videtur quod Angelus possit misceri imaginationi humanae; neque quod imaginatio possit capere intelligibilia, quae Angelus cognoscit', 'but it does not seem that an angel can be mingled with the human imagination, nor that the imagination can receive the knowledge of an angel').
st_cite(in_visione_imaginaria_est_quaedam_deceptio, 'in visione imaginaria homo adhaeret similitudinibus rerum quasi ipsis rebus. Sed in hoc est quaedam deceptio', 'in the imaginative vision man cleaves to the similitudes of the things as to the things themselves. But in this there is deception').
st_cite(angelus_bonus_non_potest_esse_causa_deceptionis, 'cum ergo Angelus bonus non possit esse causa deceptionis', 'so as a good angel cannot be the cause of deception').
st_cite(angeli_revelant_aliqua_in_somnis, 'sed Angeli revelant aliqua in somnis; ut patet Matth. I et II, de Angelo qui Ioseph in somnis apparuit', 'but the angels reveal things in dreams, as appears from Mt. 1:20').
st_cite(ea_quae_apparent_in_somnis_videntur_imaginaria_visione, 'ea quae apparent in somnis, videntur imaginaria visione', 'those things which are seen in dreams are seen by imaginative vision').
st_cite(quae_ex_motu_locali_aliquorum_corporum_possunt_causari_subsunt_virtuti_naturali_angelorum, 'natura corporalis obedit Angelo ad motum localem. Illa ergo quae ex motu locali aliquorum corporum possunt causari, subsunt virtuti naturali Angelorum', 'corporeal nature obeys the angel as regards local movement, so that whatever can be caused by the local movement of bodies is subject to the natural power of the angels').
st_cite(apparitiones_imaginariae_causantur_ex_locali_mutatione_corporalium_spirituum_et_humorum, 'manifestum est autem quod apparitiones imaginariae causantur interdum in nobis ex locali mutatione corporalium spirituum et humorum', 'now it is manifest that imaginative apparitions are sometimes caused in us by the local movement of animal spirits and humors').
st_cite(aliquando_imaginatio_informatur_ab_impressionibus_interius_conservatis, 'sed aliquando imaginatio informatur, ut actus phantastici motus consurgat, ab impressionibus interius conservatis', 'sometimes, however, the imagination is informed in such a way that the act of the imaginative movement arises from the impressions preserved within').
st_cite(angelus_transmutat_imaginationem_per_motum_localem_spirituum_et_humorum, 'Angelus transmutat imaginationem, non quidem imprimendo aliquam formam imaginariam nullo modo per sensum prius acceptam ... sed hoc facit per motum localem spirituum et humorum', 'an angel changes the imagination, not indeed by the impression of an imaginative form in no way previously received from the senses ... but by local movement of the spirits and humors').
st_cite(angelus_causans_imaginariam_visionem_quandoque_simul_intellectum_illuminat, 'Angelus causans aliquam imaginariam visionem, quandoque quidem simul intellectum illuminat, ut cognoscat quid per huiusmodi similitudines significetur, et tunc nulla est deceptio', 'an angel causing an imaginative vision, sometimes enlightens the intellect at the same time, so that it knows what these images signify; and then there is not deception').

%   ================================================================
%   a.4  Utrum possit immutare sensum eius.

conclusio(st(i, 111, 4), prop(a, angel, able_to_change_the_senses_of_man)).

%   Obj 1: sensitive operation is a vital one, and such operation is not
%   from an extrinsic principle.
ratio(st(i, 111, 4), obj(1),
      [ operatio_vitae_non_est_a_principio_extrinseco - prop(a, able_to_change_the_senses_of_man, an_intrinsic_principle_of_vital_operation),
        implicitum_angelus_est_principium_extrinsecum - prop(e, angel, an_intrinsic_principle_of_vital_operation) ],
      prop(e, angel, able_to_change_the_senses_of_man)).
%   Obj 2: the sensitive power is nobler than the nutritive, which an
%   angel cannot change.
ratio(st(i, 111, 4), obj(2),
      [ virtus_sensitiva_est_nobilior_quam_nutritiva - prop(a, able_to_change_the_senses_of_man, able_to_change_the_nutritive_power),
        angelus_non_potest_mutare_virtutem_nutritivam - prop(e, angel, able_to_change_the_nutritive_power) ],
      prop(e, angel, able_to_change_the_senses_of_man)).
%   Obj 3: the sense is naturally moved by the sensible, and an angel
%   cannot change the order of nature.
ratio(st(i, 111, 4), obj(3),
      [ sensus_naturaliter_movetur_a_sensibili - prop(a, able_to_change_the_senses_of_man, able_to_change_the_order_of_nature),
        angelus_non_potest_immutare_naturae_ordinem - prop(e, angel, able_to_change_the_order_of_nature) ],
      prop(e, angel, able_to_change_the_senses_of_man)).
ratio(st(i, 111, 4), sed_contra,
      [ angeli_percusserunt_sodomitas_caecitate - prop(a, angel, able_to_change_the_senses_of_man) ],
      prop(a, angel, able_to_change_the_senses_of_man)).
%   The sense is changed from without by the sensible and from within by
%   the spirits and humors; and an angel can offer a sensible object from
%   without and move the spirits and humors from within.
ratio(st(i, 111, 4), respondeo,
      [ potest_angelus_opponere_sensui_sensibile_et_interius_commovere_spiritus_et_humores - prop(a, angel, able_to_offer_a_sensible_from_without_and_to_move_the_humors_from_within),
        sensus_immutatur_ab_exteriori_et_ab_interiori - prop(a, able_to_offer_a_sensible_from_without_and_to_move_the_humors_from_within, able_to_change_the_senses_of_man) ],
      prop(a, angel, able_to_change_the_senses_of_man)).
%   Ad 1: the sensitive operation needs the inner principle, the
%   sensitive power; but this can be moved in many ways from without.
ratio(st(i, 111, 4), ad(1),
      [ implicitum_angelus_est_principium_extrinsecum - prop(e, angel, an_intrinsic_principle_of_vital_operation),
        illud_interius_principium_potest_multipliciter_ab_exteriori_principio_commoveri - prop(a, angel, able_to_change_the_senses_of_man) ],
      prop(o, able_to_change_the_senses_of_man, an_intrinsic_principle_of_vital_operation)).
%   Ad 2: by moving the spirits and humors within, an angel can do
%   something to change the act of the nutritive power too.
ratio(st(i, 111, 4), ad(2),
      [ per_commotionem_spirituum_et_humorum_potest_angelus_immutare_actum_potentiae_nutritivae - prop(a, angel, able_to_change_the_nutritive_power) ],
      prop(a, angel, able_to_change_the_nutritive_power)).

solutio(st(i, 111, 4), 1, nego(operatio_vitae_non_est_a_principio_extrinseco)).
solutio(st(i, 111, 4), 2, nego(angelus_non_potest_mutare_virtutem_nutritivam)).
%   Ad 3: an angel can do nothing outside the order of the whole
%   creature, but can outside the order of some particular nature.
solutio(st(i, 111, 4), 3, distinguo(angelus_non_potest_immutare_naturae_ordinem, sensus(ordinem_totius_creaturae), sensus(ordinem_alicuius_particularis_naturae))).

st_cite(operatio_vitae_non_est_a_principio_extrinseco, 'operatio enim sensitiva est operatio vitae. Huiusmodi autem operatio non est a principio extrinseco', 'for the sensitive operation is a vital operation. But such an operation does not come from an extrinsic principle').
st_cite(implicitum_angelus_est_principium_extrinsecum, '(implicitum:) Angelus est principium extrinsecum sensitivae operationis hominis', '(implicit:) an angel is an extrinsic principle of man''s sensitive operation').
st_cite(virtus_sensitiva_est_nobilior_quam_nutritiva, 'virtus sensitiva est nobilior quam nutritiva', 'the sensitive operation is nobler than the nutritive').
st_cite(angelus_non_potest_mutare_virtutem_nutritivam, 'sed Angelus, ut videtur, non potest mutare virtutem nutritivam; sicut nec alias formas naturales', 'but the angel cannot change the nutritive power, nor other natural forms').
st_cite(sensus_naturaliter_movetur_a_sensibili, 'sensus naturaliter movetur a sensibili', 'the senses are naturally moved by the sensible objects').
st_cite(angelus_non_potest_immutare_naturae_ordinem, 'sed Angelus non potest immutare naturae ordinem, ut supra dictum est', 'but an angel cannot change the order of nature').
st_cite(angeli_percusserunt_sodomitas_caecitate, 'Angeli qui subverterunt Sodomam, percusserunt Sodomitas caecitate (vel aorasia), ut ostium domus invenire non possent, ut dicitur Gen. XIX', 'the angels who overturned Sodom, "struck the people of Sodom with blindness or {aorasia}, so that they could not find the door" (Gn. 19:11)').
st_cite(potest_angelus_opponere_sensui_sensibile_et_interius_commovere_spiritus_et_humores, 'potest enim Angelus opponere exterius sensui sensibile aliquod, vel a natura formatum, vel aliquod de novo formando ... Similiter etiam potest interius commovere spiritus et humores', 'for an angel can offer the senses a sensible object from without, formed by nature or by the angel himself ... Likewise he can move the spirits and humors from within').
st_cite(sensus_immutatur_ab_exteriori_et_ab_interiori, 'sensus immutatur dupliciter. Uno modo, ab exteriori; sicut cum mutatur a sensibili. Alio modo, ab interiori, videmus enim quod, perturbatis spiritibus et humoribus immutatur sensus', 'the senses may be changed in a twofold manner; from without, as when affected by the sensible object: and from within, for we see that the senses are changed when the spirits and humors are disturbed').
st_cite(illud_interius_principium_potest_multipliciter_ab_exteriori_principio_commoveri, 'principium sensitivae operationis non potest esse absque principio interiori, quod est potentia sensitiva, sed illud interius principium potest multipliciter ab exteriori principio commoveri', 'the principle of the sensitive operation cannot be without the interior principle which is the sensitive power; but this interior principle can be moved in many ways by the exterior principle').
st_cite(per_commotionem_spirituum_et_humorum_potest_angelus_immutare_actum_potentiae_nutritivae, 'etiam per commotionem interiorem spirituum et humorum, potest Angelus aliquid operari ad immutandum actum potentiae nutritivae', 'by the interior movement of the spirits and humors an angel can do something towards changing the act of the nutritive power').
