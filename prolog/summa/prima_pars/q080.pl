/*  summa/prima_pars/q080.pl -- I q.80, the appetitive powers in general.

    De potentiis appetitivis in communi: whether the appetite is a
    special power of the soul (a.1), and whether the sensitive and
    intellectual appetites are distinct powers (a.2).  Texts are in
    summa/data/prima_pars/q080.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum appetitus sit aliqua specialis potentia animae.

conclusio(st(i, 80, 1), prop(a, habentia_cognitionem, having_an_inclination_above_the_natural_inclination)).
conclusio(st(i, 80, 1), prop(a, appetitivum, a_special_power_of_the_soul)).

ratio(st(i, 80, 1), obj(1),
      [ ad_communia_animatis_et_inanimatis_non_assignanda_potentia - prop(e, common_to_animate_and_inanimate_things, a_special_power_of_the_soul),
        appetere_commune_animatis_et_inanimatis - prop(a, appetitivum, common_to_animate_and_inanimate_things) ],
      prop(e, appetitivum, a_special_power_of_the_soul)).
ratio(st(i, 80, 1), obj(2),
      [ potentiae_distinguuntur_secundum_obiecta - prop(e, having_the_same_object_as_the_apprehensive_power, a_special_power_of_the_soul),
        idem_est_quod_cognoscimus_et_appetimus - prop(a, appetitivum, having_the_same_object_as_the_apprehensive_power) ],
      prop(e, appetitivum, a_special_power_of_the_soul)).
ratio(st(i, 80, 1), obj(3),
      [ commune_non_distinguitur_contra_proprium - prop(e, regarding_the_desirable_in_general, a_special_power_of_the_soul),
        quaelibet_potentia_appetit_obiectum_sibi_conveniens - prop(a, appetitivum, regarding_the_desirable_in_general) ],
      prop(e, appetitivum, a_special_power_of_the_soul)).
ratio(st(i, 80, 1), sed_contra,
      [ philosophus_distinguit_appetitivum_ab_aliis - prop(a, appetitivum, a_special_power_of_the_soul) ],
      prop(a, appetitivum, a_special_power_of_the_soul)).
%   Some inclination follows every form; forms exist in knowers in a
%   higher way than natural forms, since they receive the species of
%   other things; so there must be in them an inclination above the
%   natural inclination.
ratio(st(i, 80, 1), respondeo(1),
      [ sicut_formae_altiori_modo_ita_inclinatio - prop(a, having_forms_above_the_mode_of_natural_forms, having_an_inclination_above_the_natural_inclination),
        habentia_cognitionem_receptiva_specierum - prop(a, habentia_cognitionem, having_forms_above_the_mode_of_natural_forms) ],
      prop(a, habentia_cognitionem, having_an_inclination_above_the_natural_inclination)).
%   This higher inclination belongs to the appetitive power, by which the
%   animal desires what it apprehends.
ratio(st(i, 80, 1), respondeo(2),
      [ superior_inclinatio_pertinet_ad_vim_appetitivam - prop(a, that_by_which_the_animal_desires_what_it_apprehends, a_special_power_of_the_soul),
        per_quam_animal_appetere_potest_quae_apprehendit - prop(a, appetitivum, that_by_which_the_animal_desires_what_it_apprehends) ],
      prop(a, appetitivum, a_special_power_of_the_soul)).

%   Ad 1: desire is found in knowers above the common manner in which it
%   is found in all things.
solutio(st(i, 80, 1), 1, distinguo(appetere_commune_animatis_et_inanimatis, sensus(secundum_modum_communem_quo_invenitur_in_omnibus), sensus(supra_modum_communem_in_habentibus_cognitionem))).
%   Ad 2: the same in subject, different in aspect: apprehended as being,
%   desired as suitable or good.
solutio(st(i, 80, 1), 2, distinguo(idem_est_quod_cognoscimus_et_appetimus, sensus(idem_subiecto), sensus(idem_ratione))).
%   Ad 3: each power desires its object by natural appetite; above it is
%   the animal appetite, following apprehension.
solutio(st(i, 80, 1), 3, distinguo(quaelibet_potentia_appetit_obiectum_sibi_conveniens, sensus(de_appetitu_naturali), sensus(de_appetitu_animali_qui_consequitur_formam_apprehensam))).

st_cite(ad_communia_animatis_et_inanimatis_non_assignanda_potentia, 'ad ea enim quae sunt communia animatis et inanimatis, non est aliqua potentia animae assignanda', 'for no power of the soul is to be assigned for those things which are common to animate and to inanimate things').
st_cite(appetere_commune_animatis_et_inanimatis, 'sed appetere est commune animatis et inanimatis quia bonum est quod omnia appetunt, ut dicitur in I Ethic.', 'but appetite is common to animate and inanimate things: since "all desire good," as the Philosopher says (Ethic. i, 1)').
st_cite(potentiae_distinguuntur_secundum_obiecta, 'potentiae distinguuntur secundum obiecta', 'powers are differentiated by their objects').
st_cite(idem_est_quod_cognoscimus_et_appetimus, 'sed idem est quod cognoscimus et appetimus', 'but what we desire is the same as what we know').
st_cite(commune_non_distinguitur_contra_proprium, 'commune non distinguitur contra proprium', 'the common is not divided from the proper').
st_cite(quaelibet_potentia_appetit_obiectum_sibi_conveniens, 'sed quaelibet potentia animae appetit quoddam particulare appetibile, scilicet obiectum sibi conveniens', 'but each power of the soul desires some particular desirable thing—namely its own suitable object').
st_cite(philosophus_distinguit_appetitivum_ab_aliis, 'philosophus, in II de anima, distinguit appetitivum ab aliis potentiis. Damascenus etiam, in II libro distinguit vires appetitivas a cognitivis', 'the Philosopher distinguishes (De Anima ii, 3) the appetitive from the other powers. Damascene also (De Fide Orth. ii, 22) distinguishes the appetitive from the cognitive powers').
st_cite(sicut_formae_altiori_modo_ita_inclinatio, 'sicut igitur formae altiori modo existunt in habentibus cognitionem supra modum formarum naturalium, ita oportet quod in eis sit inclinatio supra modum inclinationis naturalis', 'therefore, as forms exist in those things that have knowledge in a higher manner and above the manner of natural forms; so must there be in them an inclination surpassing the natural inclination').
st_cite(habentia_cognitionem_receptiva_specierum, 'in habentibus autem cognitionem, sic determinatur unumquodque ad proprium esse naturale per formam naturalem, quod tamen est receptivum specierum aliarum rerum', 'but in those things which have knowledge, each one is determined to its own natural being by its natural form, in such a manner that it is nevertheless receptive of the species of other things').
st_cite(superior_inclinatio_pertinet_ad_vim_appetitivam, 'et haec superior inclinatio pertinet ad vim animae appetitivam ... sic igitur necesse est ponere aliquam potentiam animae appetitivam', 'and this superior inclination belongs to the appetitive power of the soul ... and so it is necessary to assign an appetitive power to the soul').
st_cite(per_quam_animal_appetere_potest_quae_apprehendit, 'per quam animal appetere potest ea quae apprehendit, non solum ea ad quae inclinatur ex forma naturali', 'through which the animal is able to desire what it apprehends, and not only that to which it is inclined by its natural form').

%   ================================================================
%   a.2  Utrum appetitus sensitivus et intellectivus sint diversae
%   potentiae.

conclusio(st(i, 80, 2), prop(a, appetitus_sensitivus_et_intellectivus, two_powers)).

ratio(st(i, 80, 2), obj(1),
      [ potentiae_non_diversificantur_per_accidentales_differentias - prop(e, differing_by_what_is_accidental_to_the_appetible, two_powers),
        accidit_appetibili_quod_sit_apprehensum_per_sensum_vel_intellectum - prop(a, appetitus_sensitivus_et_intellectivus, differing_by_what_is_accidental_to_the_appetible) ],
      prop(e, appetitus_sensitivus_et_intellectivus, two_powers)).
ratio(st(i, 80, 2), obj(2),
      [ distinctio_universalium_et_singularium_non_habet_locum - prop(e, tending_only_to_singular_things, two_powers),
        omnis_appetitus_rei_singularis - prop(a, appetitus_sensitivus_et_intellectivus, tending_only_to_singular_things) ],
      prop(e, appetitus_sensitivus_et_intellectivus, two_powers)).
ratio(st(i, 80, 2), obj(3),
      [ sicut_motivum_ita_appetitivum - if(prop(e, vis_motiva_consequens_intellectum_et_sensum, two_powers), prop(e, appetitus_sensitivus_et_intellectivus, two_powers)),
        non_est_aliud_motivum_consequens_intellectum - prop(e, vis_motiva_consequens_intellectum_et_sensum, two_powers) ],
      prop(e, appetitus_sensitivus_et_intellectivus, two_powers)).
ratio(st(i, 80, 2), sed_contra,
      [ philosophus_distinguit_duplicem_appetitum - prop(a, appetitus_sensitivus_et_intellectivus, two_powers) ],
      prop(a, appetitus_sensitivus_et_intellectivus, two_powers)).
%   The appetitive is a passive power, moved by the thing apprehended;
%   passive powers are distinguished by their actives; and what is
%   apprehended by the intellect and by sense differ in genus.
ratio(st(i, 80, 2), respondeo,
      [ passiva_distinguuntur_secundum_distinctionem_activorum - prop(a, moved_by_apprehended_things_of_different_genera, two_powers),
        alterius_generis_apprehensum_per_intellectum_et_per_sensum - prop(a, appetitus_sensitivus_et_intellectivus, moved_by_apprehended_things_of_different_genera) ],
      prop(a, appetitus_sensitivus_et_intellectivus, two_powers)).
%   Ad 1: the appetible moves the appetite only as apprehended, so the
%   differences of the apprehended are per se differences of the
%   appetible.
ratio(st(i, 80, 2), ad(1),
      [ appetitivae_distinguuntur_secundum_differentiam_apprehensorum - prop(a, appetitus_sensitivus_et_intellectivus, distinguished_by_the_differences_of_things_apprehended_as_by_proper_objects),
        differentiae_apprehensi_per_se_differentiae_appetibilis - prop(e, distinguished_by_the_differences_of_things_apprehended_as_by_proper_objects, differing_by_what_is_accidental_to_the_appetible) ],
      prop(e, appetitus_sensitivus_et_intellectivus, differing_by_what_is_accidental_to_the_appetible)).
%   Ad 3: a universal opinion moves only through a particular one, and the
%   higher appetite moves through the lower.
ratio(st(i, 80, 2), ad(3),
      [ appetitus_superior_movet_mediante_inferiori - prop(a, appetitus_superior, moving_by_means_of_the_lower_appetite),
        ideo_non_alia_vis_motiva - prop(e, moving_by_means_of_the_lower_appetite, requiring_another_motive_power) ],
      prop(e, appetitus_superior, requiring_another_motive_power)).

%   Ad 1.
solutio(st(i, 80, 2), 1, nego(accidit_appetibili_quod_sit_apprehensum_per_sensum_vel_intellectum)).
%   Ad 2: the intellectual appetite tends to singular things outside the
%   soul, but under a universal ratio, and also to immaterial goods.
solutio(st(i, 80, 2), 2, distinguo(omnis_appetitus_rei_singularis, sensus(quantum_ad_res_extra_animam_in_quas_fertur), sensus(quantum_ad_rationem_secundum_quam_fertur))).
%   Ad 3.
solutio(st(i, 80, 2), 3, nego(sicut_motivum_ita_appetitivum)).

st_cite(potentiae_non_diversificantur_per_accidentales_differentias, 'potentiae enim non diversificantur per accidentales differentias, ut supra dictum est', 'for powers are not differentiated by accidental differences, as we have seen above').
st_cite(accidit_appetibili_quod_sit_apprehensum_per_sensum_vel_intellectum, 'sed accidit appetibili quod sit apprehensum per sensum vel intellectum', 'but it is accidental to the appetible object whether it be apprehended by the sense or by the intellect').
st_cite(distinctio_universalium_et_singularium_non_habet_locum, 'cognitio intellectiva est universalium, et secundum hoc distinguitur a sensitiva, quae est singularium. Sed ista distinctio non habet locum ex parte appetitivae', 'intellectual knowledge is of universals; and so it is distinct from sensitive knowledge, which is of individual things. But there is no place for this distinction in the appetitive part').
st_cite(omnis_appetitus_rei_singularis, 'cum enim appetitus sit motus ab anima ad res, quae sunt singulares, omnis appetitus videtur esse rei singularis', 'for since the appetite is a movement of the soul to individual things, seemingly every act of the appetite regards an individual thing').
st_cite(sicut_motivum_ita_appetitivum, 'sicut sub apprehensivo ordinatur appetitivum ut inferior potentia, ita et motivum ... ergo, pari ratione, neque est aliud appetitivum', 'as under the apprehensive power, the appetitive is subordinate as a lower power, so also is the motive power ... therefore, for a like reason, neither is there distinction in the appetitive part').
st_cite(non_est_aliud_motivum_consequens_intellectum, 'sed non est aliud motivum in homine consequens intellectum, quam in aliis animalibus consequens sensum', 'but the motive power which in man follows the intellect is not distinct from the motive power which in animals follows sense').
st_cite(philosophus_distinguit_duplicem_appetitum, 'philosophus, in III de anima, distinguit duplicem appetitum, et dicit quod appetitus superior movet inferiorem', 'the Philosopher (De Anima iii, 9) distinguishes a double appetite, and says (De Anima iii, 11) that the higher appetite moves the lower').
st_cite(passiva_distinguuntur_secundum_distinctionem_activorum, 'potentia enim appetitiva est potentia passiva, quae nata est moveri ab apprehenso ... passiva autem et mobilia distinguuntur secundum distinctionem activorum et motivorum', 'for the appetitive power is a passive power, which is naturally moved by the thing apprehended ... now things passive and movable are differentiated according to the distinction of the corresponding active and motive principles').
st_cite(alterius_generis_apprehensum_per_intellectum_et_per_sensum, 'quia igitur est alterius generis apprehensum per intellectum et apprehensum per sensum, consequens est quod appetitus intellectivus sit alia potentia a sensitivo', 'therefore, since what is apprehended by the intellect and what is apprehended by sense are generically different; consequently, the intellectual appetite is distinct from the sensitive').
st_cite(appetitivae_distinguuntur_secundum_differentiam_apprehensorum, 'unde potentiae appetitivae distinguuntur secundum differentiam apprehensorum, sicut secundum propria obiecta', 'and so the appetitive powers are distinct according to the distinction of the things apprehended, as their proper objects').
st_cite(differentiae_apprehensi_per_se_differentiae_appetibilis, 'appetibili non accidit esse apprehensum per sensum vel intellectum, sed per se ei convenit ... unde differentiae apprehensi sunt per se differentiae appetibilis', 'it is not accidental to the thing desired to be apprehended by the sense or the intellect; on the contrary, this belongs to it by its nature ... wherefore differences in the thing apprehended are of themselves differences of the appetible').
st_cite(appetitus_superior_movet_mediante_inferiori, 'opinio universalis non movet nisi mediante particulari, et similiter appetitus superior movet mediante inferiori', 'a universal opinion moves only through a particular one. Likewise, the superior appetite moves by means of the inferior').
st_cite(ideo_non_alia_vis_motiva, 'et ideo non est alia vis motiva consequens intellectum et sensum', 'therefore, there is no other motive power following upon the intellect and sense').
