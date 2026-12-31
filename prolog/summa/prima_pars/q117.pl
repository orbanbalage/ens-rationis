/*  summa/prima_pars/q117.pl -- I q.117, of things pertaining to the
    action of man.

    De his quae pertinent ad actionem hominis: one man can teach
    another, causing knowledge in him, as the physician helps nature
    (a.1); men never enlighten the angels concerning divine things,
    though they can make their thoughts known to them (a.2); the soul
    cannot change corporeal matter by its natural power save through
    bodies (a.3); the separated soul cannot by its natural power move
    any body (a.4).  Texts are in summa/data/prima_pars/q117.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum unus homo possit docere alium, causando in ipso scientiam.

conclusio(st(i, 117, 1), prop(i, man, able_to_teach_another_causing_knowledge_in_him)).

%   Obj 1: to be a master is properly an honour due to God; and to teach
%   belongs to a master.
ratio(st(i, 117, 1), obj(1),
      [ docere_est_proprium_magistri - prop(a, able_to_teach_another_causing_knowledge_in_him, magister),
        esse_magistrum_pertinet_proprie_ad_divinum_honorem - prop(e, man, magister) ],
      prop(e, man, able_to_teach_another_causing_knowledge_in_him)).
%   Obj 2: one who teaches acts through his knowledge to cause the like
%   in another, and such a quality is active; so knowledge would be an
%   active quality, as heat is.
ratio(st(i, 117, 1), obj(2),
      [ si_homo_alium_docet_scientia_est_qualitas_activa - if(prop(i, man, able_to_teach_another_causing_knowledge_in_him), prop(a, scientia, qualitas_activa)),
        implicitum_scientia_non_est_qualitas_activa - prop(e, scientia, qualitas_activa) ],
      prop(e, man, able_to_teach_another_causing_knowledge_in_him)).
%   Obj 3: knowledge requires the intelligible light and the species of
%   the thing understood, and one man cannot cause either in another.
ratio(st(i, 117, 1), obj(3),
      [ ad_scientiam_requiritur_lumen_intelligibile_et_species - prop(a, able_to_teach_another_causing_knowledge_in_him, causing_the_intelligible_light_or_species_in_another),
        neutrum_istorum_potest_causare_unus_homo_in_alio - prop(e, man, causing_the_intelligible_light_or_species_in_another) ],
      prop(e, man, able_to_teach_another_causing_knowledge_in_him)).
%   Obj 4: the teacher only proposes signs, and by signs, whether of
%   things known or unknown, no one can cause knowledge in another.
ratio(st(i, 117, 1), obj(4),
      [ proponendo_signa_non_potest_aliquis_alium_docere - prop(e, doing_nothing_but_proposing_signs_to_the_disciple, able_to_teach_another_causing_knowledge_in_him),
        doctor_nihil_agit_ad_discipulum_nisi_quod_proponit_signa - prop(a, magister, doing_nothing_but_proposing_signs_to_the_disciple) ],
      prop(e, magister, able_to_teach_another_causing_knowledge_in_him)).
%   Sed contra: the Apostle is a doctor of the Gentiles.
ratio(st(i, 117, 1), sed_contra,
      [ apostolus_positus_doctor_gentium_in_fide_et_veritate - prop(i, man, able_to_teach_another_causing_knowledge_in_him) ],
      prop(i, man, able_to_teach_another_causing_knowledge_in_him)).
%   The teacher causes knowledge in the learner by reducing him from
%   potentiality to act.
ratio(st(i, 117, 1), respondeo(1),
      [ docens_causat_scientiam_in_addiscente_reducendo_de_potentia_in_actum - prop(i, man, able_to_teach_another_causing_knowledge_in_him) ],
      prop(i, man, able_to_teach_another_causing_knowledge_in_him)).
%   Demonstration is a syllogism that makes one know: so he who
%   demonstrates makes his hearer know.
ratio(st(i, 117, 1), respondeo(2),
      [ demonstratio_est_syllogismus_faciens_scire - prop(a, demonstrans, making_his_hearer_know) ],
      prop(a, demonstrans, making_his_hearer_know)).
%   The teacher does not strengthen the learner's intellect by an active
%   power of a higher nature, as the enlightening angels do: all human
%   intellects are of one grade in the order of nature.
ratio(st(i, 117, 1), respondeo(3),
      [ implicitum_confortans_intellectum_virtute_superioris_naturae_est_superioris_gradus - prop(a, strengthening_another_intellect_by_an_active_power_of_a_higher_nature, of_a_higher_grade_than_another_human_intellect),
        omnes_humani_intellectus_sunt_unius_gradus_in_ordine_naturae - prop(e, intellectus_humanus, of_a_higher_grade_than_another_human_intellect) ],
      prop(e, intellectus_humanus, strengthening_another_intellect_by_an_active_power_of_a_higher_nature)).
%   Ad 1: man teaching only brings exterior help, as the physician; and
%   in this way the Apostle is called a doctor.
ratio(st(i, 117, 1), ad(1),
      [ homo_docens_solummodo_exterius_ministerium_adhibet - prop(i, man, magister) ],
      prop(i, man, magister)).
%   Ad 2: knowledge is not an active quality, but the principle by which
%   one is directed in teaching.
ratio(st(i, 117, 1), ad(2),
      [ non_oportet_quod_scientia_sit_qualitas_activa - prop(e, scientia, qualitas_activa) ],
      prop(e, scientia, qualitas_activa)).
%   Ad 3: the master causes neither the light nor directly the species,
%   yet he teaches, moving the disciple to form concepts himself.
ratio(st(i, 117, 1), ad(3),
      [ magister_non_causat_lumen_intelligibile_nec_directe_species - prop(e, magister, causing_the_intelligible_light_or_species_in_another),
        implicitum_magister_docet_causando_scientiam - prop(a, magister, able_to_teach_another_causing_knowledge_in_him) ],
      prop(o, able_to_teach_another_causing_knowledge_in_him, causing_the_intelligible_light_or_species_in_another)).
%   Ad 4: the signs are of things known in general and confusedly,
%   unknown in particular and distinctly; so by them the master teaches.
ratio(st(i, 117, 1), ad(4),
      [ doctor_nihil_agit_ad_discipulum_nisi_quod_proponit_signa - prop(a, magister, doing_nothing_but_proposing_signs_to_the_disciple),
        implicitum_magister_docet_causando_scientiam - prop(a, magister, able_to_teach_another_causing_knowledge_in_him) ],
      prop(i, doing_nothing_but_proposing_signs_to_the_disciple, able_to_teach_another_causing_knowledge_in_him)).

%   Ad 1: no man is a master as the principal cause of knowledge, which
%   is God's honour; a man is, as bringing exterior help.
solutio(st(i, 117, 1), 1, distinguo(esse_magistrum_pertinet_proprie_ad_divinum_honorem, sensus(magister_ut_principalis_causa_scientiae), sensus(magister_ut_exterius_ministerium_adhibens))).
solutio(st(i, 117, 1), 2, nego(si_homo_alium_docet_scientia_est_qualitas_activa)).
solutio(st(i, 117, 1), 3, nego(ad_scientiam_requiritur_lumen_intelligibile_et_species)).
solutio(st(i, 117, 1), 4, nego(proponendo_signa_non_potest_aliquis_alium_docere)).

st_cite(docere_est_proprium_magistri, 'Sed docere est proprium magistri', 'But it belongs to a master to teach').
st_cite(esse_magistrum_pertinet_proprie_ad_divinum_honorem, 'Dicit enim dominus, Matth. XXIII, nolite vocari Rabbi; ubi dicit Glossa Hieronymi, ne divinum honorem hominibus tribuatis. Esse ergo magistrum pertinet proprie ad divinum honorem', 'For the Lord says ...: "Be not you called Rabbi": on which the gloss of Jerome says, "Lest you give to men the honor due to God." Therefore to be a master is properly an honor due to God').
st_cite(si_homo_alium_docet_scientia_est_qualitas_activa, 'si homo alium docet, hoc non est nisi inquantum agit per scientiam suam ad causandum scientiam in alio. Sed qualitas per quam aliquis agit ad faciendum sibi simile, est qualitas activa. Ergo sequitur quod scientia sit qualitas activa, sicut et calor', 'if one man teaches another this is only inasmuch as he acts through his own knowledge, so as to cause knowledge in the other. But a quality through which anyone acts so as to produce his like, is an active quality. Therefore it follows that knowledge is an active quality just as heat is').
st_cite(implicitum_scientia_non_est_qualitas_activa, '(implicitum:) scientia non est qualitas activa, sicut calor', '(implicit:) knowledge is not an active quality, as heat is').
st_cite(ad_scientiam_requiritur_lumen_intelligibile_et_species, 'ad scientiam requiritur lumen intelligibile, et species rei intellectae', 'for knowledge we require intellectual light, and the species of the thing understood').
st_cite(neutrum_istorum_potest_causare_unus_homo_in_alio, 'Sed neutrum istorum potest causare unus homo in alio', 'But a man cannot cause either of these in another man').
st_cite(proponendo_signa_non_potest_aliquis_alium_docere, 'Sed proponendo signa non potest aliquis alium docere, causando in eo scientiam. Quia aut proponit signa rerum notarum; aut rerum ignotarum', 'But it is not possible to teach anyone so as to cause knowledge in him, by putting signs before him. For these are signs either of things that he knows, or of things he does not know').
st_cite(doctor_nihil_agit_ad_discipulum_nisi_quod_proponit_signa, 'doctor nihil agit ad discipulum nisi quod proponit ei quaedam signa, vel vocibus aliquid significando, vel nutibus', 'the teacher does nothing in regard to a disciple save to propose to him certain signs, so as to signify something by words or gestures').
st_cite(apostolus_positus_doctor_gentium_in_fide_et_veritate, 'apostolus dicit, I ad Tim. II, in quo positus sum ego praedicator et apostolus, doctor gentium in fide et veritate', 'The Apostle says ...: "Whereunto I am appointed a preacher and an apostle... a doctor of the Gentiles in faith and truth."').
st_cite(docens_causat_scientiam_in_addiscente_reducendo_de_potentia_in_actum, 'docens causat scientiam in addiscente, reducendo ipsum de potentia in actum', 'the teacher causes knowledge in the learner, by reducing him from potentiality to act').
st_cite(demonstratio_est_syllogismus_faciens_scire, 'demonstratio est syllogismus faciens scire. Et per hunc modum ille qui demonstrat, auditorem scientem facit', '"a demonstration is a syllogism that causes knowledge." In this way a demonstrator causes his hearer to know').
st_cite(implicitum_confortans_intellectum_virtute_superioris_naturae_est_superioris_gradus, '(implicitum:) quod confortat intellectum alterius aliqua virtute activa quasi superioris naturae, sicut Angeli illuminantes, est superioris gradus in ordine naturae', '(implicit:) what strengthens another''s intellect by an active power of a higher nature, as the enlightening angels do, is of a higher grade in the order of nature').
st_cite(omnes_humani_intellectus_sunt_unius_gradus_in_ordine_naturae, 'non quidem aliqua virtute activa quasi superioris naturae, sicut supra dictum est de Angelis illuminantibus, quia omnes humani intellectus sunt unius gradus in ordine naturae', 'not, indeed, by some active power as of a higher nature, as explained above ... of the angelic enlightenment, because all human intellects are of one grade in the natural order').
st_cite(homo_docens_solummodo_exterius_ministerium_adhibet, 'homo docens solummodo exterius ministerium adhibet, sicut medicus sanans', 'the teacher only brings exterior help as the physician who heals').
st_cite(non_oportet_quod_scientia_sit_qualitas_activa, 'non oportet quod scientia sit qualitas activa, sed est principium quo aliquis dirigitur in docendo', 'knowledge need not be an active quality: but is the principle by which one is directed in teaching').
st_cite(magister_non_causat_lumen_intelligibile_nec_directe_species, 'magister non causat lumen intelligibile in discipulo, nec directe species intelligibiles, sed movet discipulum per suam doctrinam', 'The master does not cause the intellectual light in the disciple, nor does he cause the intelligible species directly: but he moves the disciple by teaching').
st_cite(implicitum_magister_docet_causando_scientiam, '(implicitum:) magister docet discipulum, causando in eo scientiam', '(implicit:) the master teaches the disciple, causing knowledge in him').

%   ================================================================
%   a.2  Utrum homo possit docere Angelum.

conclusio(st(i, 117, 2), prop(e, man, enlightening_angels_concerning_divine_things)).

%   Obj 1: through the Church, the union of the faithful, the manifold
%   wisdom of God is made known to the principalities and powers.
ratio(st(i, 117, 2), obj(1),
      [ per_ecclesiam_innotescit_principibus_multiformis_sapientia_dei - prop(i, man, enlightening_angels_concerning_divine_things) ],
      prop(i, man, enlightening_angels_concerning_divine_things)).
%   Obj 2: the superior angels, enlightened immediately by God, instruct
%   the inferior; and the apostles were instructed immediately by the
%   Word of God.
ratio(st(i, 117, 2), obj(2),
      [ angeli_qui_immediate_a_deo_illuminantur_inferiores_instruere_possunt - prop(a, instructed_immediately_by_god_concerning_divine_things, enlightening_angels_concerning_divine_things),
        apostoli_immediate_de_divinis_per_dei_verbum_sunt_instructi - prop(a, apostolus, instructed_immediately_by_god_concerning_divine_things) ],
      prop(a, apostolus, enlightening_angels_concerning_divine_things)).
%   Obj 3: the inferior angels are instructed by the superior; and some
%   men are higher than some angels.
ratio(st(i, 117, 2), obj(3),
      [ si_homines_superiores_sunt_angelis_angeli_per_homines_instrui_possunt - if(prop(i, man, higher_than_an_angel), prop(i, man, enlightening_angels_concerning_divine_things)),
        quidam_homines_superiores_sunt_aliquibus_angelis - prop(i, man, higher_than_an_angel) ],
      prop(i, man, enlightening_angels_concerning_divine_things)).
%   Sed contra: Dionysius: all the divine enlightenments are borne to men
%   through the angels.
ratio(st(i, 117, 2), sed_contra,
      [ omnes_divinae_illuminationes_perferuntur_ad_homines_mediantibus_angelis - prop(e, man, enlightening_angels_concerning_divine_things) ],
      prop(e, man, enlightening_angels_concerning_divine_things)).
%   Superiors are never enlightened by inferiors concerning divine
%   things; and the highest men are subject even to the lowest angels.
ratio(st(i, 117, 2), respondeo(1),
      [ de_rebus_divinis_superiores_ab_inferioribus_nunquam_illuminantur - prop(a, enlightening_angels_concerning_divine_things, higher_than_an_angel),
        supremi_homines_subduntur_etiam_infimis_angelorum - prop(e, man, higher_than_an_angel) ],
      prop(e, man, enlightening_angels_concerning_divine_things)).
%   Yet men can make the thoughts of their hearts known to the angels by
%   speech.
ratio(st(i, 117, 2), respondeo(2),
      [ cogitationes_cordium_homines_angelis_manifestare_possunt - prop(a, man, able_to_make_the_thoughts_of_his_heart_known_to_angels) ],
      prop(a, man, able_to_make_the_thoughts_of_his_heart_known_to_angels)).
%   Ad 2: the apostles, being men, do not enlighten the angels.
ratio(st(i, 117, 2), ad(2),
      [ omnes_divinae_illuminationes_perferuntur_ad_homines_mediantibus_angelis - prop(e, man, enlightening_angels_concerning_divine_things),
        implicitum_apostolus_est_homo - prop(a, apostolus, man) ],
      prop(e, apostolus, enlightening_angels_concerning_divine_things)).

%   Ad 1: things were made known to the angels through the Church in that
%   the mysteries were fulfilled by the apostles' preaching, not by men
%   enlightening them.
solutio(st(i, 117, 2), 1, distinguo(per_ecclesiam_innotescit_principibus_multiformis_sapientia_dei, sensus(quia_mysteria_per_apostolos_impleta_angelis_apparuerunt), sensus(per_illuminationem_hominum))).
%   Ad 2: the apostles were instructed immediately by the Word as His
%   humanity spoke, not according to His Divinity.
solutio(st(i, 117, 2), 2, distinguo(apostoli_immediate_de_divinis_per_dei_verbum_sunt_instructi, sensus(inquantum_humanitas_verbi_loquebatur), sensus(secundum_divinitatem_verbi))).
%   Ad 3: some men in this life are greater than some angels virtually,
%   not actually.
solutio(st(i, 117, 2), 3, distinguo(quidam_homines_superiores_sunt_aliquibus_angelis, sensus(maiores_virtute), sensus(maiores_actu))).

st_cite(per_ecclesiam_innotescit_principibus_multiformis_sapientia_dei, 'Dicit enim apostolus, ad Ephes. III, ut innotescat principibus et potestatibus in caelestibus per Ecclesiam multiformis sapientia Dei. Sed Ecclesia est congregatio hominum fidelium', 'For the Apostle says ...: "That the manifold wisdom of God may be made known to the principalities and powers in the heavenly places through the Church." But the Church is the union of all the faithful').
st_cite(angeli_qui_immediate_a_deo_illuminantur_inferiores_instruere_possunt, 'Angeli superiores, qui immediate de divinis a Deo illuminantur, inferiores Angelos instruere possunt', 'the superior angels, who are enlightened immediately concerning Divine things by God, can instruct the inferior angels').
st_cite(apostoli_immediate_de_divinis_per_dei_verbum_sunt_instructi, 'Sed aliqui homines immediate de divinis per Dei verbum sunt instructi; sicut maxime patet de apostolis', 'But some men are instructed immediately concerning Divine things by the Word of God; as appears principally of the apostles').
st_cite(si_homines_superiores_sunt_angelis_angeli_per_homines_instrui_possunt, 'inferiores Angeli a superioribus instruuntur ... Ergo aliqui inferiores Angeli per aliquos homines de divinis instrui possunt', 'the inferior angels are instructed by the superior ... Therefore some of the inferior angels can be instructed by men concerning Divine things').
st_cite(quidam_homines_superiores_sunt_aliquibus_angelis, 'Sed quidam homines superiores sunt aliquibus Angelis, cum ad supremos ordines Angelorum aliqui homines assumantur', 'But some men are higher than some angels; since some men are taken up to the highest angelic orders').
st_cite(omnes_divinae_illuminationes_perferuntur_ad_homines_mediantibus_angelis, 'Dionysius dicit, IV cap. de Div. Nom., quod omnes divinae illuminationes perferuntur ad homines mediantibus Angelis', 'Dionysius says (Div. Nom. iv) that all the Divine enlightenments are borne to men through the angels').
st_cite(de_rebus_divinis_superiores_ab_inferioribus_nunquam_illuminantur, 'de rebus divinis superiores ab inferioribus nunquam illuminantur', 'concerning divine things superior angels are never enlightened by inferior angels').
st_cite(supremi_homines_subduntur_etiam_infimis_angelorum, 'eo modo quo inferiores Angeli superioribus subduntur, supremi homines subduntur etiam infimis Angelorum', 'in the same way as inferior angels are subject to the superior, the highest men are subject even to the lowest angels').
st_cite(cogitationes_cordium_homines_angelis_manifestare_possunt, 'Cogitationes tamen suorum cordium homines Angelis per modum locutionis manifestare possunt', 'But men can by means of speech make known to angels the thoughts of their hearts').
st_cite(implicitum_apostolus_est_homo, '(implicitum:) apostolus est homo', '(implicit:) an apostle is a man').

%   ================================================================
%   a.3  Utrum homo per virtutem suae animae possit immutare materiam
%        corporalem.

conclusio(st(i, 117, 3), prop(e, anima_humana, changing_corporeal_matter_by_its_natural_power)).

%   Obj 1: Gregory: the saints work miracles sometimes by their power;
%   and in miracles corporeal matter is changed.
ratio(st(i, 117, 3), obj(1),
      [ in_operatione_miraculorum_fit_immutatio_materiae_corporalis - prop(a, working_miracles_by_power, changing_corporeal_matter_by_its_natural_power),
        sancti_miracula_aliquando_ex_potestate_faciunt - prop(a, anima_humana, working_miracles_by_power) ],
      prop(a, anima_humana, changing_corporeal_matter_by_its_natural_power)).
%   Obj 2: some have blazing eyes that bewitch others by a single look,
%   which could not be unless the soul's power could change corporeal
%   matter.
ratio(st(i, 117, 3), obj(2),
      [ quidam_habent_oculos_urentes_qui_solo_aspectu_inficiunt_alios - prop(i, man, bewitching_others_by_a_single_look),
        hoc_non_esset_nisi_virtus_animae_posset_materiam_corporalem_immutare - if(prop(i, man, bewitching_others_by_a_single_look), prop(a, anima_humana, changing_corporeal_matter_by_its_natural_power)) ],
      prop(a, anima_humana, changing_corporeal_matter_by_its_natural_power)).
%   Obj 3: the human body is changed by the soul's apprehension; and it is
%   nobler than the other inferior bodies; much more then can the soul
%   change corporeal matter.
ratio(st(i, 117, 3), obj(3),
      [ per_apprehensionem_animae_immutatur_corpus_humanum - prop(a, corpus_humanum, changed_by_the_apprehension_of_the_human_soul),
        multo_magis_anima_hominis_potest_materiam_corporalem_immutare - if(prop(a, corpus_humanum, changed_by_the_apprehension_of_the_human_soul), prop(a, anima_humana, changing_corporeal_matter_by_its_natural_power)) ],
      prop(a, anima_humana, changing_corporeal_matter_by_its_natural_power)).
%   Sed contra: Augustine: corporeal matter obeys God alone at will.
ratio(st(i, 117, 3), sed_contra,
      [ materia_corporalis_soli_deo_obedit_ad_nutum - prop(e, anima_humana, changing_corporeal_matter_by_its_natural_power) ],
      prop(e, anima_humana, changing_corporeal_matter_by_its_natural_power)).
%   Corporeal matter is changed to a form only by an agent composed of
%   matter and form, or by God; and the soul is neither.
ratio(st(i, 117, 3), respondeo(1),
      [ materia_corporalis_non_immutatur_nisi_ab_agente_composito_vel_a_deo - prop(a, changing_corporeal_matter_by_its_natural_power, composed_of_matter_and_form_or_god),
        implicitum_anima_neque_est_composita_neque_deus - prop(e, anima_humana, composed_of_matter_and_form_or_god) ],
      prop(e, anima_humana, changing_corporeal_matter_by_its_natural_power)).
%   Not even the angels can change corporeal matter by their natural
%   power, save by employing corporeal agents.
ratio(st(i, 117, 3), respondeo(2),
      [ angeli_materiam_corporalem_immutare_non_possunt_naturali_virtute - prop(e, angel, changing_corporeal_matter_by_its_natural_power) ],
      prop(e, angel, changing_corporeal_matter_by_its_natural_power)).
%   Ad 1: the saints work miracles by the power of grace, not of nature.
ratio(st(i, 117, 3), ad(1),
      [ sancti_miracula_aliquando_ex_potestate_faciunt - prop(a, anima_humana, working_miracles_by_power),
        materia_corporalis_soli_deo_obedit_ad_nutum - prop(e, anima_humana, changing_corporeal_matter_by_its_natural_power) ],
      prop(o, working_miracles_by_power, changing_corporeal_matter_by_its_natural_power)).
%   Ad 2: by a strong imagination the spirits of the body are changed,
%   and through the eyes the air, so that a look becomes hurtful.
ratio(st(i, 117, 3), ad(2),
      [ aspectus_animae_ad_malitiam_commotae_efficitur_venenosus - prop(i, man, bewitching_others_by_a_single_look) ],
      prop(i, man, bewitching_others_by_a_single_look)).
%   Ad 3: the soul is united to its body as form, so at its apprehension
%   the body is moved; not so the exterior bodies.
ratio(st(i, 117, 3), ad(3),
      [ ad_apprehensionem_animae_commovetur_appetitus_cum_operatione_corporali - prop(a, corpus_humanum, changed_by_the_apprehension_of_the_human_soul) ],
      prop(a, corpus_humanum, changed_by_the_apprehension_of_the_human_soul)).

%   Ad 1: working miracles by power implies changing matter by one's own
%   natural power if the power is of nature, not if it is of grace.
solutio(st(i, 117, 3), 1, distinguo(in_operatione_miraculorum_fit_immutatio_materiae_corporalis, sensus(si_potestas_sit_naturae), sensus(si_potestas_sit_gratiae))).
solutio(st(i, 117, 3), 2, nego(hoc_non_esset_nisi_virtus_animae_posset_materiam_corporalem_immutare)).
solutio(st(i, 117, 3), 3, nego(multo_magis_anima_hominis_potest_materiam_corporalem_immutare)).

st_cite(in_operatione_miraculorum_fit_immutatio_materiae_corporalis, 'Sed in operatione miraculorum fit aliqua immutatio materiae corporalis', 'But in the working of miracles a change is wrought in corporeal matter').
st_cite(sancti_miracula_aliquando_ex_potestate_faciunt, 'Dicit enim Gregorius, II Dialog., quod sancti miracula aliquando ex prece faciunt, aliquando ex potestate', 'For Gregory says ...: "Saints work miracles sometimes by prayer, sometimes by their power').
st_cite(quidam_habent_oculos_urentes_qui_solo_aspectu_inficiunt_alios, 'Dicit Glossa quod quidam habent oculos urentes, qui solo aspectu inficiunt alios, et maxime pueros', 'the gloss says that "some have blazing eyes, who by a single look bewitch others, especially children."').
st_cite(hoc_non_esset_nisi_virtus_animae_posset_materiam_corporalem_immutare, 'Sed hoc non esset, nisi virtus animae posset materiam corporalem immutare', 'But this would not be unless the power of the soul could change corporeal matter').
st_cite(per_apprehensionem_animae_immutatur_corpus_humanum, 'per apprehensionem animae humanae immutatur corpus humanum ad calorem et frigus, ut patet in irascentibus et timentibus', 'by the apprehension of the human soul the human body is changed to heat and cold, as appears when a man is angry or afraid').
st_cite(multo_magis_anima_hominis_potest_materiam_corporalem_immutare, 'corpus humanum est nobilius quam alia inferiora corpora ... Ergo multo magis anima hominis potest sua virtute materiam corporalem immutare', 'the human body is nobler than other inferior bodies ... Much more, then, can the human soul by its power change corporeal matter').
st_cite(materia_corporalis_soli_deo_obedit_ad_nutum, 'dicit Augustinus, in III de Trin., quod materia corporalis soli Deo obedit ad nutum', 'Augustine says ...: "Corporeal matter obeys God alone at will."').
st_cite(materia_corporalis_non_immutatur_nisi_ab_agente_composito_vel_a_deo, 'materia corporalis non immutatur ad formam, nisi vel ab agente aliquo composito ex materia et forma; vel ab ipso Deo', 'corporeal matter is not changed to (the reception of) a form save either by some agent composed of matter and form, or by God Himself').
st_cite(implicitum_anima_neque_est_composita_neque_deus, '(implicitum:) anima humana neque est composita ex materia et forma, neque est Deus', '(implicit:) the human soul is neither composed of matter and form, nor is it God').
st_cite(angeli_materiam_corporalem_immutare_non_possunt_naturali_virtute, 'de Angelis supra dictum est quod materiam corporalem immutare non possunt naturali virtute, nisi applicando corporalia agentia ad effectus aliquos producendos', 'of the angels also we have stated ... that they cannot change corporeal matter by their natural power, except by employing corporeal agents for the production of certain effects').
st_cite(aspectus_animae_ad_malitiam_commotae_efficitur_venenosus, 'cum aliqua anima fuerit vehementer commota ad malitiam ... efficitur secundum modum praedictum aspectus eius venenosus et noxius, et maxime pueris', 'when a soul is vehemently moved to wickedness ... the countenance becomes venomous and hurtful, especially to children').
st_cite(ad_apprehensionem_animae_commovetur_appetitus_cum_operatione_corporali, 'oportet quod ad apprehensionem animae humanae, commoveatur appetitus sensitivus cum aliqua operatione corporali', 'at the apprehension of the human soul, the sensitive appetite must needs be moved with an accompanying corporeal operation').

%   ================================================================
%   a.4  Utrum anima hominis separata possit movere corpora motu locali.

conclusio(st(i, 117, 4), prop(e, anima_separata_a_corpore, moving_a_body_by_its_natural_power)).

%   Obj 1: a body naturally obeys a spiritual substance as to local
%   motion; and the separated soul is a spiritual substance.
ratio(st(i, 117, 4), obj(1),
      [ substantiae_spirituali_naturaliter_obedit_corpus_ad_motum_localem - prop(a, substantia_spiritualis, moving_a_body_by_its_natural_power),
        anima_separata_est_substantia_spiritualis - prop(a, anima_separata_a_corpore, substantia_spiritualis) ],
      prop(a, anima_separata_a_corpore, moving_a_body_by_its_natural_power)).
%   Obj 2: Simon Magus worked magic through the soul of a child he had
%   slain, which could not be without some local change of bodies.
ratio(st(i, 117, 4), obj(2),
      [ simon_magus_animam_pueri_retinebat_per_quam_magicas_operationes_efficiebat - prop(a, anima_pueri_a_simone_interfecti, working_magical_wonders_for_simon_magus),
        hoc_esse_non_potuisset_sine_aliqua_corporum_transmutatione - if(prop(a, anima_pueri_a_simone_interfecti, working_magical_wonders_for_simon_magus), prop(a, anima_separata_a_corpore, moving_a_body_by_its_natural_power)) ],
      prop(a, anima_separata_a_corpore, moving_a_body_by_its_natural_power)).
%   Sed contra: the Philosopher: the soul can move no body but its own.
ratio(st(i, 117, 4), sed_contra,
      [ anima_non_potest_movere_quodcumque_corpus_sed_solummodo_proprium - prop(e, anima_separata_a_corpore, moving_a_body_by_its_natural_power) ],
      prop(e, anima_separata_a_corpore, moving_a_body_by_its_natural_power)).
%   Even united, the soul moves a body only as quickened by it; and no
%   body is quickened by the separated soul.
ratio(st(i, 117, 4), respondeo,
      [ anima_non_movet_corpus_nisi_vivificatum - prop(e, anima_nullum_corpus_vivificans, moving_a_body_by_its_natural_power),
        ab_anima_separata_nullum_corpus_vivificatur - prop(a, anima_separata_a_corpore, anima_nullum_corpus_vivificans) ],
      prop(e, anima_separata_a_corpore, moving_a_body_by_its_natural_power)).
%   Ad 1: some spiritual substances, the angels, are not determined to
%   certain bodies; the soul is determined by its nature to the body of
%   which it is the form, and can move no other.
ratio(st(i, 117, 4), ad(1),
      [ anima_determinatur_ad_movendum_corpus_cuius_est_forma - prop(e, anima_separata_a_corpore, moving_a_body_by_its_natural_power),
        anima_separata_est_substantia_spiritualis - prop(a, anima_separata_a_corpore, substantia_spiritualis) ],
      prop(o, substantia_spiritualis, moving_a_body_by_its_natural_power)).
%   Ad 2: Simon Magus was deceived by some demon pretending to be the
%   soul of the child.
ratio(st(i, 117, 4), ad(2),
      [ simon_magus_illudebatur_ab_aliquo_daemone - prop(e, anima_pueri_a_simone_interfecti, working_magical_wonders_for_simon_magus) ],
      prop(e, anima_pueri_a_simone_interfecti, working_magical_wonders_for_simon_magus)).

solutio(st(i, 117, 4), 1, nego(substantiae_spirituali_naturaliter_obedit_corpus_ad_motum_localem)).
solutio(st(i, 117, 4), 2, nego(simon_magus_animam_pueri_retinebat_per_quam_magicas_operationes_efficiebat)).

st_cite(substantiae_spirituali_naturaliter_obedit_corpus_ad_motum_localem, 'Substantiae enim spirituali naturaliter obedit corpus ad motum localem', 'For a body naturally obeys a spiritual substance as to local motion').
st_cite(anima_separata_est_substantia_spiritualis, 'Sed anima separata est substantia spiritualis', 'But the separate soul is a spiritual substance').
st_cite(simon_magus_animam_pueri_retinebat_per_quam_magicas_operationes_efficiebat, 'Simon magus per magicas artes pueri a se interfecti animam retinebat, per quam magicas operationes efficiebat', 'Simon Magus, by sorcery retained power over the soul of a child that he had slain, and that through this soul he worked magical wonders').
st_cite(hoc_esse_non_potuisset_sine_aliqua_corporum_transmutatione, 'Sed hoc esse non potuisset sine aliqua corporum transmutatione, ad minus locali. Ergo anima separata habet virtutem localiter movendi corpora', 'But this could not have been without some corporeal change at least as to place. Therefore, the separate soul has the power to move bodies locally').
st_cite(anima_non_potest_movere_quodcumque_corpus_sed_solummodo_proprium, 'philosophus dicit, in libro de anima quod anima non potest movere quodcumque corpus, sed solummodo proprium', 'the Philosopher says ... that the soul cannot move any other body whatsoever but its own').
st_cite(anima_non_movet_corpus_nisi_vivificatum, 'cum anima est corpori unita, non movet corpus nisi vivificatum, unde si aliquod membrum corporis mortificetur, non obedit animae ad motum localem', 'even while the soul is united to the body, it does not move the body except as endowed with life: so that if one of the members become lifeless, it does not obey the soul as to local motion').
st_cite(ab_anima_separata_nullum_corpus_vivificatur, 'Manifestum est autem quod ab anima separata nullum corpus vivificatur', 'Now it is also manifest that no body is quickened by the separate soul').
st_cite(anima_determinatur_ad_movendum_corpus_cuius_est_forma, 'cum anima secundum suam naturam determinetur ad movendum corpus cuius est forma, nullum aliud corpus sua naturali virtute movere potest', 'since the soul is by its nature determinate to move the body of which it is the form, it cannot by its natural power move any other body').
st_cite(simon_magus_illudebatur_ab_aliquo_daemone, 'credibile est quod Simon magus illudebatur ab aliquo Daemone, qui simulabat se esse animam pueri quem ipse occiderat', 'It is therefore credible that Simon Magus was deceived by some demon who pretended to be the soul of the child whom the magician had slain').
