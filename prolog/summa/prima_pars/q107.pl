/*  summa/prima_pars/q107.pl -- I q.107, the speech of the angels.

    De locutione Angelorum: one angel speaks to another by ordering his
    concept by his will to the other's knowledge (a.1); the lower can
    speak to the higher, for not every speech is an illumination (a.2);
    an angel speaks to God, consulting and admiring Him (a.3); local
    distance does nothing in an angel's speech (a.4); one angel can
    perceive another's speech without the rest (a.5).  Texts are in
    summa/data/prima_pars/q107.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum unus Angelus loquatur alii.

conclusio(st(i, 107, 1), prop(a, angel, able_to_speak_to_another_angel)).

%   Obj 1: speech manifests to another what is hidden in the mind, and
%   one angel's mind is not hidden from another.
ratio(st(i, 107, 1), obj(1),
      [ locutio_est_ad_manifestandum_alteri_quod_latet_in_mente - prop(a, able_to_speak_to_another_angel, one_whose_mind_is_hidden_from_the_other),
        multo_minus_mens_unius_angeli_absconditur_ab_altero - prop(e, angel, one_whose_mind_is_hidden_from_the_other) ],
      prop(e, angel, able_to_speak_to_another_angel)).
%   Obj 2: speech to another is by some sensible sign, voice, gesture or
%   member, which cannot belong to angels.
ratio(st(i, 107, 1), obj(2),
      [ exterior_locutio_fit_per_aliquod_sensibile_signum - prop(a, able_to_speak_to_another_angel, using_a_sensible_sign),
        quae_angelis_competere_non_possunt - prop(e, angel, using_a_sensible_sign) ],
      prop(e, angel, able_to_speak_to_another_angel)).
%   Obj 3: the speaker rouses the hearer to attend, and an angel seems
%   to have no way to rouse another.
ratio(st(i, 107, 1), obj(3),
      [ loquens_excitat_audientem_ut_attendat_suae_locutioni - prop(a, able_to_speak_to_another_angel, able_to_rouse_another_to_attend),
        non_videtur_per_quid_unus_angelus_excitet_alium_ad_attendendum - prop(e, angel, able_to_rouse_another_to_attend) ],
      prop(e, angel, able_to_speak_to_another_angel)).
ratio(st(i, 107, 1), sed_contra,
      [ si_linguis_hominum_loquar_et_angelorum - prop(a, angel, able_to_speak_to_another_angel) ],
      prop(a, angel, able_to_speak_to_another_angel)).
%   The will moves the intellect: by it the concept considered is
%   ordered to another, and so the concept of one angel becomes known to
%   another; and to speak to another is nothing but to make known one's
%   concept to him.
ratio(st(i, 107, 1), respondeo,
      [ conceptus_mentis_angelicae_ordinatur_per_voluntatem_ad_manifestandum_alteri - prop(a, angel, able_to_order_its_concept_by_its_will_to_be_known_by_another),
        nihil_est_aliud_loqui_ad_alterum_quam_conceptum_mentis_alteri_manifestare - prop(a, able_to_order_its_concept_by_its_will_to_be_known_by_another, able_to_speak_to_another_angel) ],
      prop(a, angel, able_to_speak_to_another_angel)).
%   Ad 2: speech by voice is needed by us for the obstacle of the body;
%   an angel has only interior speech, which includes ordering the
%   concept by the will to another's knowledge.
ratio(st(i, 107, 1), ad(2),
      [ locutio_exterior_quae_fit_per_vocem_non_convenit_angelo - prop(e, angel, using_a_sensible_sign),
        ad_locutionem_interiorem_pertinet_quod_ordinet_per_voluntatem_ad_alterius_manifestationem - prop(a, angel, able_to_speak_to_another_angel) ],
      prop(o, able_to_speak_to_another_angel, using_a_sensible_sign)).
%   Ad 3: as the sense is roused by a sensible sign, so an angel's mind
%   can be roused to attend by some intelligible power.
ratio(st(i, 107, 1), ad(3),
      [ per_aliquam_virtutem_intelligibilem_potest_excitari_mens_angeli_ad_attendendum - prop(a, angel, able_to_rouse_another_to_attend) ],
      prop(a, angel, able_to_rouse_another_to_attend)).

solutio(st(i, 107, 1), 1, distinguo(multo_minus_mens_unius_angeli_absconditur_ab_altero, sensus(quantum_ad_obstaculum_grossitiei_corporis), sensus(quantum_ad_obstaculum_voluntatis_quae_conceptum_retinere_potest))).
solutio(st(i, 107, 1), 2, nego(exterior_locutio_fit_per_aliquod_sensibile_signum)).
solutio(st(i, 107, 1), 3, nego(non_videtur_per_quid_unus_angelus_excitet_alium_ad_attendendum)).

st_cite(locutio_est_ad_manifestandum_alteri_quod_latet_in_mente, 'sed locutio est ad manifestandum alteri quod latet in mente', 'but speech manifests to another what lies hidden in the mind').
st_cite(multo_minus_mens_unius_angeli_absconditur_ab_altero, 'in statu resurrectionis uniuscuiusque mentem ab alterius oculis membrorum corpulentia non abscondit. Multo igitur minus mens unius Angeli absconditur ab altero', 'in the state of the resurrection "each one''s body will not hide his mind from his fellows." Much less, therefore, is one angel''s mind hidden from another').
st_cite(exterior_locutio_fit_per_aliquod_sensibile_signum, 'exterior autem locutio fit per aliquod sensibile signum, puta voce vel nutu vel aliquo corporis membro, puta lingua vel digito', 'but exterior speech takes place by some sensible sign, as by voice, or gesture, or some bodily member, as the tongue, or the fingers').
st_cite(quae_angelis_competere_non_possunt, 'quae Angelis competere non possunt', 'and this cannot apply to the angels').
st_cite(loquens_excitat_audientem_ut_attendat_suae_locutioni, 'loquens excitat audientem ut attendat suae locutioni', 'the speaker incites the hearer to listen to what he says').
st_cite(non_videtur_per_quid_unus_angelus_excitet_alium_ad_attendendum, 'sed non videtur per quid unus Angelus excitet alium ad attendendum, hoc enim fit apud nos aliquo sensibili signo', 'but it does not appear that one angel incites another to listen; for this happens among us by some sensible sign').
st_cite(si_linguis_hominum_loquar_et_angelorum, 'dicitur I Cor. XIII, si linguis hominum loquar et Angelorum', 'the Apostle says (1 Cor. 13:1): "If I speak with the tongues of men and of angels."').
st_cite(conceptus_mentis_angelicae_ordinatur_per_voluntatem_ad_manifestandum_alteri, 'ex hoc vero quod conceptus mentis angelicae ordinatur ad manifestandum alteri, per voluntatem ipsius Angeli, conceptus mentis unius Angeli innotescit alteri', 'and by the fact that the concept of the angelic mind is ordered to be made known to another by the will of the angel himself, the concept of one angel is made known to another').
st_cite(nihil_est_aliud_loqui_ad_alterum_quam_conceptum_mentis_alteri_manifestare, 'et sic loquitur unus Angelus alteri. Nihil est enim aliud loqui ad alterum, quam conceptum mentis alteri manifestare', 'and in this way one angel speaks to another; for to speak to another only means to make known the mental concept to another').
st_cite(locutio_exterior_quae_fit_per_vocem_non_convenit_angelo, 'locutio exterior quae fit per vocem, est nobis necessaria propter obstaculum corporis. Unde non convenit Angelo', 'external speech, made by the voice, is a necessity for us on account of the obstacle of the body. Hence it does not befit an angel').
st_cite(ad_locutionem_interiorem_pertinet_quod_ordinet_per_voluntatem_ad_alterius_manifestationem, 'sed sola locutio interior; ad quam pertinet non solum quod loquatur sibi interius concipiendo, sed etiam quod ordinet per voluntatem ad alterius manifestationem', 'but only interior speech belongs to him, and this includes not only the interior speech by mental concept, but also its being ordered to another''s knowledge by the will').
st_cite(per_aliquam_virtutem_intelligibilem_potest_excitari_mens_angeli_ad_attendendum, 'sicut ergo per signum sensibile excitatur sensus, ita per aliquam virtutem intelligibilem potest excitari mens Angeli ad attendendum', 'therefore, as sense is aroused by the sensible object, so the mind of an angel can be aroused to attention by some intelligible power').

%   ================================================================
%   a.2  Utrum inferior Angelus superiori loquatur.

conclusio(st(i, 107, 2), prop(a, angelus_inferior, able_to_speak_to_a_higher_angel)).

%   Obj 1: the speeches of the angels are illuminations by which the
%   higher enlighten the lower (Gloss), and the lower never enlighten the
%   higher.
ratio(st(i, 107, 2), obj(1),
      [ locutiones_angelorum_sunt_illuminationes - prop(a, able_to_speak_to_a_higher_angel, illuminating_a_higher_angel),
        inferiores_nunquam_illuminant_superiores_ut_supra_dictum_est - prop(e, angelus_inferior, illuminating_a_higher_angel) ],
      prop(e, angelus_inferior, able_to_speak_to_a_higher_angel)).
%   Obj 2: to enlighten is to make manifest to another what is manifest
%   to oneself, and this is to speak; so the same follows.
ratio(st(i, 107, 2), obj(2),
      [ idem_est_loqui_et_illuminare - prop(a, able_to_speak_to_a_higher_angel, illuminating_a_higher_angel),
        inferiores_nunquam_illuminant_superiores_ut_supra_dictum_est - prop(e, angelus_inferior, illuminating_a_higher_angel) ],
      prop(e, angelus_inferior, able_to_speak_to_a_higher_angel)).
%   Obj 3: every speech of God to the angels is an illumination; by
%   parity every speech of an angel.
ratio(st(i, 107, 2), obj(3),
      [ pari_ratione_omnis_angeli_locutio_est_illuminatio - if(prop(a, locutio_dei_ad_angelos, an_illumination), prop(a, locutio_angeli, an_illumination)),
        omnis_dei_locutio_est_illuminatio - prop(a, locutio_dei_ad_angelos, an_illumination) ],
      prop(a, locutio_angeli, an_illumination)).
ratio(st(i, 107, 2), sed_contra,
      [ inferiores_angeli_superioribus_dixerunt_quis_est_iste_rex_gloriae - prop(a, angelus_inferior, able_to_speak_to_a_higher_angel) ],
      prop(a, angelus_inferior, able_to_speak_to_a_higher_angel)).
%   What is conceived may be referred to God, the first truth, or to the
%   will of the one understanding; and in the order of the will the one
%   willing is first and highest, so what belongs to his will he makes
%   known to any others, the higher included.
ratio(st(i, 107, 2), respondeo(1),
      [ in_ordine_ad_principium_quod_est_voluntas_ipse_volens_est_primus_et_supremus - prop(a, angelus_inferior, first_and_highest_in_the_order_of_its_own_will),
        manifestatio_eorum_quae_ad_voluntatem_pertinent_per_ipsum_volentem_deducitur_ad_alios_quoscumque - prop(a, first_and_highest_in_the_order_of_its_own_will, able_to_speak_to_a_higher_angel) ],
      prop(a, angelus_inferior, able_to_speak_to_a_higher_angel)).
%   Illumination, depending on God, comes only from higher to lower; yet
%   the lower speak to the higher: so not every speech to a higher angel
%   is an illumination (answering objections 1 and 2).
ratio(st(i, 107, 2), respondeo(2),
      [ illuminatio_solum_per_superiores_angelos_ad_inferiores_deducitur - prop(e, angelus_inferior, illuminating_a_higher_angel),
        et_inferiores_superioribus_loquuntur - prop(a, angelus_inferior, able_to_speak_to_a_higher_angel) ],
      prop(o, able_to_speak_to_a_higher_angel, illuminating_a_higher_angel)).
%   Every illumination is speech, but not every speech illumination: the
%   manifestation of what depends on the created will is speech only.
ratio(st(i, 107, 2), respondeo(3),
      [ non_omnis_locutio_est_illuminatio - prop(o, locutio_angeli, an_illumination) ],
      prop(o, locutio_angeli, an_illumination)).
%   Ad 3: every speech of God to the angels is an illumination, because
%   God's will is the rule of truth; not so the will of an angel.
ratio(st(i, 107, 2), ad(3),
      [ voluntas_creata_non_est_regula_veritatis - prop(e, voluntas_creata, a_rule_of_truth) ],
      prop(e, voluntas_creata, a_rule_of_truth)).

%   "Et per hoc patet solutio ad primum, et ad secundum."
solutio(st(i, 107, 2), 1, nego(locutiones_angelorum_sunt_illuminationes)).
solutio(st(i, 107, 2), 2, nego(idem_est_loqui_et_illuminare)).
solutio(st(i, 107, 2), 3, nego(pari_ratione_omnis_angeli_locutio_est_illuminatio)).

st_cite(locutiones_angelorum_sunt_illuminationes, 'super illud I Cor. XIII, si linguis hominum loquar et Angelorum, dicit Glossa quod locutiones Angelorum sunt illuminationes, quibus superiores illuminant inferiores', 'on the text (1 Cor. 13:1), "If I speak with the tongues of men and of angels," a gloss remarks that the speech of the angels is an enlightenment whereby the superior enlightens the inferior').
st_cite(inferiores_nunquam_illuminant_superiores_ut_supra_dictum_est, 'sed inferiores nunquam illuminant superiores, ut supra dictum est', 'but the inferior never enlightens the superior').
st_cite(idem_est_loqui_et_illuminare, 'illuminare nihil est aliud quam illud quod est alicui manifestum, alteri manifestare. Sed hoc idem est loqui. Ergo idem est loqui, et illuminare', 'to enlighten means merely to acquaint one man of what is known to another; and this is to speak. Therefore to speak and to enlighten are the same').
st_cite(pari_ratione_omnis_angeli_locutio_est_illuminatio, 'pari ergo ratione, omnis Angeli locutio est illuminatio', 'in the same way every angelic speech is an enlightening').
st_cite(omnis_dei_locutio_est_illuminatio, 'Gregorius dicit, II Moral., quod Deus ad Angelos loquitur, eo ipso quod eorum cordibus occulta sua invisibilia ostendit. Sed hoc ipsum est illuminare. Ergo omnis Dei locutio est illuminatio', 'Gregory says (Moral. ii): "God speaks to the angels by the very fact that He shows to their hearts His hidden and invisible things." But this is to enlighten them. Therefore, whenever God speaks, He enlightens').
st_cite(inferiores_angeli_superioribus_dixerunt_quis_est_iste_rex_gloriae, 'sicut Dionysius exponit VII Cael. Hier., inferiores Angeli superioribus dixerunt, quis est iste rex gloriae?', 'according to the exposition of Dionysius (Coel. Hier. vii), the inferior angels said to the superior: "Who is this King of Glory?"').
st_cite(in_ordine_ad_principium_quod_est_voluntas_ipse_volens_est_primus_et_supremus, 'sed in ordine ad principium quod est voluntas, ipse volens est primus et supremus', 'but as regards the will as the principle, he who wills is first and supreme').
st_cite(manifestatio_eorum_quae_ad_voluntatem_pertinent_per_ipsum_volentem_deducitur_ad_alios_quoscumque, 'et ideo manifestatio eorum quae ad voluntatem pertinent, per ipsum volentem deducitur ad alios quoscumque', 'and therefore the manifestation of what belongs to the will, is conveyed to others by the one who wills').
st_cite(illuminatio_solum_per_superiores_angelos_ad_inferiores_deducitur, 'et ideo illuminatio, quae dependet a principio quod est Deus, solum per superiores Angelos ad inferiores deducitur', 'and therefore enlightenment, which depends on the principle which is God, is conveyed only by the superior angels to the inferior').
st_cite(et_inferiores_superioribus_loquuntur, 'et quantum ad hoc, et superiores inferioribus, et inferiores superioribus loquuntur', 'in that manner both the superior angels speak to the inferior, and the inferior speak to the superior').
st_cite(non_omnis_locutio_est_illuminatio, 'omnis illuminatio est locutio in Angelis, sed non omnis locutio est illuminatio', 'every angelic enlightening is an angelic speech; but on the other hand, not every speech is an enlightening').
st_cite(voluntas_creata_non_est_regula_veritatis, 'cum voluntas Dei sit regula veritatis, etiam scire quid Deus velit, pertinet ad perfectionem et illuminationem mentis creatae. Sed non est eadem ratio de voluntate Angeli', 'since the will of God is the rule of truth, it belongs to the perfection and enlightenment of the created mind to know even what God wills. But the same does not apply to the will of the angels').

%   ================================================================
%   a.3  Utrum Angelus Deo loquatur.

conclusio(st(i, 107, 3), prop(a, angel, speaking_to_god)).

%   Obj 1: speech makes something known to another, and an angel can
%   make nothing known to God, Who knows all things.
ratio(st(i, 107, 3), obj(1),
      [ locutio_est_ad_manifestandum_aliquid_alteri - prop(a, speaking_to_god, making_something_known_to_god),
        angelus_nihil_potest_manifestare_deo_qui_omnia_novit - prop(e, angel, making_something_known_to_god) ],
      prop(e, angel, speaking_to_god)).
%   Obj 2: an angel always orders his concept to God; so if he ever
%   spoke to God, he would always speak to Him, which seems unfitting.
ratio(st(i, 107, 3), obj(2),
      [ si_aliquando_deo_loquitur_semper_deo_loquitur - if(prop(a, angel, speaking_to_god), prop(a, angel, always_speaking_to_god)),
        quod_potest_videri_alicui_inconveniens - prop(e, angel, always_speaking_to_god) ],
      prop(o, angel, speaking_to_god)).
ratio(st(i, 107, 3), sed_contra,
      [ respondit_angelus_domini_et_dixit_domine_exercituum - prop(a, angel, speaking_to_god) ],
      prop(a, angel, speaking_to_god)).
%   A thing is ordered to another either to give it something, and so no
%   angel speaks to God; or to receive something from it, and so an angel
%   speaks to God, consulting His will or admiring His excellence.
ratio(st(i, 107, 3), respondeo(1),
      [ angelus_ordinat_conceptum_ad_deum_ut_ab_eo_aliquid_accipiat - prop(a, angel, ordering_its_concept_to_god_to_receive_something_from_him),
        locutio_angeli_est_per_hoc_quod_conceptus_mentis_ordinatur_ad_alterum - prop(a, ordering_its_concept_to_god_to_receive_something_from_him, speaking_to_god) ],
      prop(a, angel, speaking_to_god)).
ratio(st(i, 107, 3), respondeo(2),
      [ quantum_ad_hoc_nullo_modo_angelus_loquitur_deo - prop(e, angel, making_something_known_to_god),
        et_hoc_modo_angelus_loquitur_deo_consultando_vel_admirando - prop(a, angel, speaking_to_god) ],
      prop(o, speaking_to_god, making_something_known_to_god)).
%   Ad 2: by the speech of praise and admiration the angels always speak
%   to God; by that of consulting, when something new is to be done.
ratio(st(i, 107, 3), ad(2),
      [ locutione_qua_angeli_loquuntur_deo_laudantes_semper_deo_loquuntur - prop(a, angel, always_speaking_to_god) ],
      prop(a, angel, always_speaking_to_god)).

%   Ad 1: speech is not always to make something known to another, but
%   sometimes to have something made known to the speaker, as when a
%   disciple asks his master.
solutio(st(i, 107, 3), 1, nego(locutio_est_ad_manifestandum_aliquid_alteri)).
solutio(st(i, 107, 3), 2, nego(quod_potest_videri_alicui_inconveniens)).

st_cite(locutio_est_ad_manifestandum_aliquid_alteri, 'locutio enim est ad manifestandum aliquid alteri', 'for speech makes known something to another').
st_cite(angelus_nihil_potest_manifestare_deo_qui_omnia_novit, 'sed Angelus nihil potest manifestare Deo, qui omnia novit', 'but an angel cannot make known anything to God, Who knows all things').
st_cite(si_aliquando_deo_loquitur_semper_deo_loquitur, 'sed Angelus semper conceptum suae mentis ordinat in Deum. Si ergo aliquando Deo loquitur, semper Deo loquitur', 'but an angel ever orders his mental concept to God. So if an angel speaks to God, he ever speaks to God').
st_cite(quod_potest_videri_alicui_inconveniens, 'quod potest videri alicui inconveniens, cum aliquando Angelus Angelo loquatur', 'which in some ways appears to be unreasonable, since an angel sometimes speaks to another angel').
st_cite(respondit_angelus_domini_et_dixit_domine_exercituum, 'dicitur Zachar. I, respondit Angelus domini, et dixit, domine exercituum, usquequo non misereberis Ierusalem? Loquitur ergo Angelus Deo', 'it is written (Zach. 1:12): "The angel of the Lord answered and said: O Lord of hosts, how long wilt Thou not have mercy on Jerusalem." Therefore an angel speaks to God').
st_cite(angelus_ordinat_conceptum_ad_deum_ut_ab_eo_aliquid_accipiat, 'alio modo ordinatur aliquid ad alterum, ut ab eo aliquid accipiat ... Et hoc modo Angelus loquitur Deo, vel consultando divinam voluntatem de agendis; vel eius excellentiam, quam nunquam comprehendit, admirando', 'in another way one thing is ordered to another to receive something ... and in this way an angel speaks to God, either by consulting the Divine will of what ought to be done, or by admiring the Divine excellence which he can never comprehend').
st_cite(locutio_angeli_est_per_hoc_quod_conceptus_mentis_ordinatur_ad_alterum, 'locutio Angeli est per hoc, quod conceptus mentis ordinatur ad alterum', 'the angel speaks by ordering his mental concept to something else').
st_cite(quantum_ad_hoc_nullo_modo_angelus_loquitur_deo, 'uno modo, ad hoc quod communicet alteri ... Et quantum ad hoc, nullo modo Angelus loquitur Deo, neque de his quae ad rerum veritatem pertinent, neque de his quae dependent a voluntate creata', 'in one way for the purpose of giving one thing to another ... and in this sense an angel in no way speaks to God either of what concerns the truth, or of whatever depends on the created will').
st_cite(et_hoc_modo_angelus_loquitur_deo_consultando_vel_admirando, 'et hoc modo Angelus loquitur Deo, vel consultando divinam voluntatem de agendis; vel eius excellentiam, quam nunquam comprehendit, admirando', 'and in this way an angel speaks to God, either by consulting the Divine will of what ought to be done, or by admiring the Divine excellence which he can never comprehend').
st_cite(locutione_qua_angeli_loquuntur_deo_laudantes_semper_deo_loquuntur, 'locutione qua Angeli loquuntur Deo laudantes ipsum et admirantes, semper Angeli Deo loquuntur', 'the angels are ever speaking to God in the sense of praising and admiring Him and His works').

%   ================================================================
%   a.4  Utrum in locutione Angeli aliquid distantia localis operetur.

conclusio(st(i, 107, 4), prop(e, locutio_angeli, affected_by_local_distance)).

%   Obj 1: an angel works where he is (Damascene), and speech is an
%   operation of the angel, who is in a determinate place.
ratio(st(i, 107, 4), obj(1),
      [ locutio_est_quaedam_operatio_angeli - prop(a, locutio_angeli, an_operation_of_an_angel),
        angelus_ubi_est_ibi_operatur - prop(a, an_operation_of_an_angel, affected_by_local_distance) ],
      prop(a, locutio_angeli, affected_by_local_distance)).
%   Obj 2: one cries out because of the hearer's distance, and the
%   Seraphim cried one to another.
ratio(st(i, 107, 4), obj(2),
      [ clamor_loquentis_fit_propter_distantiam_audientis - prop(a, a_cry, made_because_of_the_distance_of_the_hearer),
        de_seraphim_dicitur_quod_clamabat_alter_ad_alterum - prop(a, clamor_seraphim, a_cry) ],
      prop(a, clamor_seraphim, made_because_of_the_distance_of_the_hearer)).
ratio(st(i, 107, 4), sed_contra,
      [ dives_in_inferno_positus_loquebatur_abrahae_non_impediente_locali_distantia - prop(e, locutio_angeli, affected_by_local_distance) ],
      prop(e, locutio_angeli, affected_by_local_distance)).
%   The angel's speech is an intellectual operation, wholly abstracted
%   from place and time; and in what is so abstracted neither diversity
%   of time nor distance of place does anything.
ratio(st(i, 107, 4), respondeo,
      [ in_eo_quod_est_omnino_abstractum_a_loco_et_tempore_nihil_operatur_loci_distantia - prop(e, an_intellectual_operation_wholly_abstracted_from_place_and_time, affected_by_local_distance),
        locutio_angeli_in_intellectuali_operatione_consistit - prop(a, locutio_angeli, an_intellectual_operation_wholly_abstracted_from_place_and_time) ],
      prop(e, locutio_angeli, affected_by_local_distance)).
%   Ad 1: the speech is in the speaking angel, and so where he is; but as
%   distance does not keep one angel from seeing another, neither does it
%   keep him from perceiving what is ordered to him.
ratio(st(i, 107, 4), ad(1),
      [ sicut_distantia_localis_non_impedit_quin_unus_angelus_alium_videre_possit - prop(e, locutio_angeli, affected_by_local_distance),
        locutio_est_quaedam_operatio_angeli - prop(a, locutio_angeli, an_operation_of_an_angel) ],
      prop(o, an_operation_of_an_angel, affected_by_local_distance)).
%   Ad 2: that cry is not of a bodily voice raised for distance, but
%   signifies the greatness of what was said or of the affection.
ratio(st(i, 107, 4), ad(2),
      [ clamor_ille_non_est_vocis_corporeae_qui_fit_propter_distantiam_loci - prop(e, clamor_seraphim, made_because_of_the_distance_of_the_hearer) ],
      prop(e, clamor_seraphim, made_because_of_the_distance_of_the_hearer)).

solutio(st(i, 107, 4), 1, nego(angelus_ubi_est_ibi_operatur)).
solutio(st(i, 107, 4), 2, distinguo(de_seraphim_dicitur_quod_clamabat_alter_ad_alterum, sensus(clamor_significans_magnitudinem_rei_vel_affectus), sensus(clamor_vocis_corporeae))).

st_cite(locutio_est_quaedam_operatio_angeli, 'locutio autem est quaedam operatio Angeli', 'but speech is an angelic operation').
st_cite(angelus_ubi_est_ibi_operatur, 'sicut enim dicit Damascenus, Angelus ubi est, ibi operatur ... Cum ergo Angelus sit in determinato loco, videtur quod usque ad determinatam loci distantiam Angelus loqui possit', 'for as Damascene says (De Fide Orth. i, 13): "An angel works where he is." ... Therefore, as an angel is in a determinate place, it seems that an angel''s speech is limited by the bounds of that place').
st_cite(clamor_loquentis_fit_propter_distantiam_audientis, 'clamor loquentis fit propter distantiam audientis', 'a speaker cries out on account of the distance of the hearer').
st_cite(de_seraphim_dicitur_quod_clamabat_alter_ad_alterum, 'sed Isaiae VI dicitur de Seraphim, quod clamabat alter ad alterum', 'but it is said of the Seraphim that "they cried one to another" (Is. 6:3)').
st_cite(dives_in_inferno_positus_loquebatur_abrahae_non_impediente_locali_distantia, 'sicut dicitur Luc. XVI, dives in Inferno positus loquebatur Abrahae, non impediente locali distantia. Multo igitur minus localis distantia potest impedire locutionem unius Angeli ad alterum', 'it is said that the rich man in hell spoke to Abraham, notwithstanding the local distance (Lk. 16:24). Much less therefore does local distance impede the speech of one angel to another').
st_cite(in_eo_quod_est_omnino_abstractum_a_loco_et_tempore_nihil_operatur_loci_distantia, 'in eo autem quod est omnino abstractum a loco et tempore, nihil operatur neque temporis diversitas, neque loci distantia', 'but as regards whatever is abstracted from "here and now," neither difference of time nor local distance has any influence whatever').
st_cite(locutio_angeli_in_intellectuali_operatione_consistit, 'locutio Angeli in intellectuali operatione consistit, ut ex dictis patet. Intellectualis autem operatio Angeli omnino abstracta est a loco et tempore', 'the angelic speech consists in an intellectual operation ... And the intellectual operation of an angel abstracts from the "here and now."').
st_cite(sicut_distantia_localis_non_impedit_quin_unus_angelus_alium_videre_possit, 'sed sicut distantia localis non impedit quin unus Angelus alium videre possit; ita etiam non impedit quin percipiat quod in eo ad se ordinatur, quod est eius locutionem percipere', 'but as local distance does not prevent one angel seeing another, so neither does it prevent an angel perceiving what is ordered to him on the part of another; and this is to perceive his speech').
st_cite(clamor_ille_non_est_vocis_corporeae_qui_fit_propter_distantiam_loci, 'clamor ille non est vocis corporeae, qui fit propter distantiam loci; sed significat magnitudinem rei quae dicebatur, vel magnitudinem affectus', 'the cry mentioned is not a bodily voice raised by reason of the local distance; but is taken to signify the magnitude of what is said, or the intensity of the affection').

%   ================================================================
%   a.5  Utrum locutionem unius Angeli ad alterum omnes cognoscant.

conclusio(st(i, 107, 5), prop(o, locutio_angeli, perceived_by_all_the_angels)).

%   Obj 1: only unequal distance keeps all men from hearing one man's
%   speech, and distance does nothing in an angel's speech.
ratio(st(i, 107, 5), obj(1),
      [ in_locutione_angeli_nihil_operatur_localis_distantia - prop(a, locutio_angeli, unaffected_by_local_distance),
        quod_unius_hominis_locutionem_non_omnes_audiant_facit_inaequalis_loci_distantia - prop(a, unaffected_by_local_distance, perceived_by_all_the_angels) ],
      prop(a, locutio_angeli, perceived_by_all_the_angels)).
%   Obj 2: all angels share the power of understanding; what is known by
%   one is by parity known by the others.
ratio(st(i, 107, 5), obj(2),
      [ conceptus_unius_ordinatus_ad_alterum_cognoscitur_ab_uno - prop(a, locutio_angeli, knowable_by_the_power_of_understanding_common_to_all_angels),
        omnes_angeli_communicant_in_virtute_intelligendi - prop(a, knowable_by_the_power_of_understanding_common_to_all_angels, perceived_by_all_the_angels) ],
      prop(a, locutio_angeli, perceived_by_all_the_angels)).
%   Obj 3: illumination is a kind of speech, and the illumination of one
%   angel reaches all.
ratio(st(i, 107, 5), obj(3),
      [ illuminatio_est_quaedam_species_locutionis - if(prop(a, illuminatio_angeli, perceived_by_all_the_angels), prop(a, locutio_angeli, perceived_by_all_the_angels)),
        illuminatio_unius_angeli_ab_altero_pervenit_ad_omnes_angelos - prop(a, illuminatio_angeli, perceived_by_all_the_angels) ],
      prop(a, locutio_angeli, perceived_by_all_the_angels)).
ratio(st(i, 107, 5), sed_contra,
      [ unus_homo_potest_alteri_soli_loqui - prop(o, locutio_angeli, perceived_by_all_the_angels) ],
      prop(o, locutio_angeli, perceived_by_all_the_angels)).
%   The concept of one angel is perceived by another as the first by his
%   will orders it to him; and a thing can be ordered to one and not to
%   another: so one can perceive it without the others.
ratio(st(i, 107, 5), respondeo(1),
      [ locutionem_unius_angeli_ad_alterum_potest_percipere_unus_absque_aliis - prop(e, locutio_ad_unum_ordinata, perceived_by_all_the_angels),
        implicitum_locutio_ad_unum_ordinata_est_locutio_angeli - prop(a, locutio_ad_unum_ordinata, locutio_angeli) ],
      prop(o, locutio_angeli, perceived_by_all_the_angels)).
%   Not through distance, but by the will's ordering (answering
%   objections 1 and 2): such a speech too is unaffected by distance and
%   knowable by the common power, and yet not perceived by all.
ratio(st(i, 107, 5), respondeo(2),
      [ locutionem_unius_angeli_ad_alterum_potest_percipere_unus_absque_aliis - prop(e, locutio_ad_unum_ordinata, perceived_by_all_the_angels),
        non_quidem_impediente_distantia_locali_sed_hoc_faciente_voluntaria_ordinatione - prop(a, locutio_ad_unum_ordinata, unaffected_by_local_distance) ],
      prop(o, unaffected_by_local_distance, perceived_by_all_the_angels)).
ratio(st(i, 107, 5), respondeo(3),
      [ locutionem_unius_angeli_ad_alterum_potest_percipere_unus_absque_aliis - prop(e, locutio_ad_unum_ordinata, perceived_by_all_the_angels),
        implicitum_locutio_ad_unum_ordinata_cognoscibilis_est_virtute_intelligendi_communi - prop(a, locutio_ad_unum_ordinata, knowable_by_the_power_of_understanding_common_to_all_angels) ],
      prop(o, knowable_by_the_power_of_understanding_common_to_all_angels, perceived_by_all_the_angels)).
%   Ad 3: illumination is of what flows from the first rule of truth,
%   common to all; speech may be of what is ordered to the created will,
%   proper to each; so such speeches need not be common to all.
ratio(st(i, 107, 5), ad(3),
      [ non_oportet_quod_huiusmodi_locutiones_sint_omnibus_communes - prop(o, locutio_angeli, perceived_by_all_the_angels) ],
      prop(o, locutio_angeli, perceived_by_all_the_angels)).

%   "Unde patet responsio ad primum et secundum."
solutio(st(i, 107, 5), 1, nego(quod_unius_hominis_locutionem_non_omnes_audiant_facit_inaequalis_loci_distantia)).
solutio(st(i, 107, 5), 2, nego(omnes_angeli_communicant_in_virtute_intelligendi)).
solutio(st(i, 107, 5), 3, nego(illuminatio_est_quaedam_species_locutionis)).

st_cite(in_locutione_angeli_nihil_operatur_localis_distantia, 'sed in locutione Angeli nihil operatur localis distantia, ut dictum est', 'but in the angelic speech local distance has no effect, as above explained').
st_cite(quod_unius_hominis_locutionem_non_omnes_audiant_facit_inaequalis_loci_distantia, 'quod enim unius hominis locutionem non omnes audiant, facit inaequalis loci distantia ... Ergo uno Angelo loquente ad alterum, omnes percipiunt', 'for unequal local distance is the reason why all men do not know what one man says to another ... Therefore all the angels know what one speaks to another').
st_cite(conceptus_unius_ordinatus_ad_alterum_cognoscitur_ab_uno, 'si ergo conceptus mentis unius ordinatus ad alterum cognoscitur ab uno', 'so if the mental concept of one ordered to another is known by one').
st_cite(omnes_angeli_communicant_in_virtute_intelligendi, 'omnes Angeli communicant in virtute intelligendi ... pari ratione cognoscitur ab aliis', 'all the angels have the intellectual power in common ... it is for the same reason known by all').
st_cite(illuminatio_est_quaedam_species_locutionis, 'illuminatio est quaedam species locutionis ... Ergo et locutio unius Angeli ad alterum, ad omnes perducitur', 'enlightenment is a kind of speech ... Therefore the speech of one angel to another extends to all').
st_cite(illuminatio_unius_angeli_ab_altero_pervenit_ad_omnes_angelos, 'sed illuminatio unius Angeli ab altero, pervenit ad omnes Angelos, quia, ut Dionysius dicit XV cap. Cael. Hier., unaquaeque caelestis essentia intelligentiam sibi traditam aliis communicat', 'but the enlightenment of one angel by another extends to all the angels, because, as Dionysius says (Coel. Hier. xv): "Each one of the heavenly beings communicates what he learns to the others."').
st_cite(unus_homo_potest_alteri_soli_loqui, 'unus homo potest alteri soli loqui. Multo igitur magis hoc in Angelis esse potest', 'one man can speak to another alone; much more can this be the case among the angels').
st_cite(locutionem_unius_angeli_ad_alterum_potest_percipere_unus_absque_aliis, 'potest autem ex aliqua causa ordinari aliquid ad unum, et non ad alterum. Et ideo potest conceptus unius ab aliquo uno cognosci, et non ab aliis. Et sic locutionem unius Angeli ad alterum potest percipere unus absque aliis', 'now a thing can be ordered through some cause to one thing and not to another; consequently the concept of one (angel) may be known by one and not by another; and therefore an angel can perceive the speech of one angel to another; whereas others do not').
st_cite(implicitum_locutio_ad_unum_ordinata_est_locutio_angeli, '(implicitum:) locutio quam Angelus sua voluntate ad unum ordinat, locutio Angeli est', '(implicit:) a speech that an angel by his will directs to one is an angel''s speech').
st_cite(non_quidem_impediente_distantia_locali_sed_hoc_faciente_voluntaria_ordinatione, 'non quidem impediente distantia locali, sed hoc faciente voluntaria ordinatione', 'not through the obstacle of local distance, but on account of the will so ordering').
st_cite(implicitum_locutio_ad_unum_ordinata_cognoscibilis_est_virtute_intelligendi_communi, '(implicitum:) etiam locutio ad unum ordinata, quantum est ex virtute intelligendi, ab omnibus cognosci posset', '(implicit:) even a speech directed to one could, as far as the intellectual power goes, be known by all').
st_cite(non_oportet_quod_huiusmodi_locutiones_sint_omnibus_communes, 'sed locutio potest esse de his quae ordinantur ad principium voluntatis creatae, quod est proprium unicuique Angelo, et ideo non oportet quod huiusmodi locutiones sint omnibus communes', 'but speech may be of something ordered to the principle of the created will, which is proper to each angel; and in this way it is not necessary that these speeches should be common to all').
