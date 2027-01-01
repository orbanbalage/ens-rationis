/*  summa/prima_secundae/q013.pl -- I-II q.13, choice.

    De electione: choice is substantially an act of the will (a.1); it
    does not belong to irrational animals (a.2); the end as such does not
    fall under it, nor the last end at all (a.3); it is always of human
    acts (a.4); it is only of what is apprehended as possible (a.5); man
    does not choose of necessity (a.6).
    Texts are in summa/data/prima_secundae/q013.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum electio sit actus voluntatis, vel rationis.

conclusio(st(i_ii, 13, 1), prop(a, electio, actus_voluntatis_in_genere)).

%   Obj 1: choice implies a comparison; and to compare belongs to reason.
ratio(st(i_ii, 13, 1), obj(1),
      [ electio_collationem_quandam_importat - prop(a, electio, collatio_qua_unum_alteri_praefertur),
        conferre_est_rationis - prop(e, collatio_qua_unum_alteri_praefertur, actus_voluntatis_in_genere) ],
      prop(e, electio, actus_voluntatis_in_genere)).
%   Obj 2: the same power syllogizes and concludes; reason syllogizes in
%   practical matters; and choice is as the conclusion there.
ratio(st(i_ii, 13, 1), obj(2),
      [ electio_est_quasi_conclusio_in_operabilibus - prop(a, electio, conclusio_in_operabilibus),
        syllogizare_in_operabilibus_est_rationis - prop(e, conclusio_in_operabilibus, actus_voluntatis_in_genere) ],
      prop(e, electio, actus_voluntatis_in_genere)).
%   Obj 3: ignorance belongs to the cognitive power; and there is an
%   ignorance of choice.
ratio(st(i_ii, 13, 1), obj(3),
      [ est_quaedam_ignorantia_electionis - prop(a, electio, cuius_est_ignorantia),
        ignorantia_non_pertinet_ad_voluntatem - prop(e, cuius_est_ignorantia, actus_voluntatis_in_genere) ],
      prop(e, electio, actus_voluntatis_in_genere)).
%   Sed contra: choice is the desire of things in our power; and desire
%   is an act of the will.
ratio(st(i_ii, 13, 1), sed_contra,
      [ philosophus_dicit_electio_est_desiderium_eorum_quae_sunt_in_nobis - prop(a, electio, desiderium_eorum_quae_sunt_in_nobis),
        desiderium_est_actus_voluntatis - prop(a, desiderium_eorum_quae_sunt_in_nobis, actus_voluntatis_in_genere) ],
      prop(a, electio, actus_voluntatis_in_genere)).
%   Choice is accomplished in a movement of the soul towards the good
%   chosen; and the act whereby the will tends to what is proposed as
%   good is materially of the will, which is its substance.
ratio(st(i_ii, 13, 1), respondeo,
      [ perficitur_electio_in_motu_quodam_animae_ad_bonum_quod_eligitur - prop(a, electio, motus_quo_voluntas_tendit_in_bonum_propositum),
        actus_quo_voluntas_tendit_in_bonum_propositum_materialiter_est_voluntatis - prop(a, motus_quo_voluntas_tendit_in_bonum_propositum, actus_voluntatis_in_genere) ],
      prop(a, electio, actus_voluntatis_in_genere)).

%   Ad 1: choice implies a preceding comparison, not that it is the
%   comparison itself.
solutio(st(i_ii, 13, 1), 1, distinguo(electio_collationem_quandam_importat, sensus(ut_collationem_praecedentem_importans), sensus(quasi_essentialiter_sit_ipsa_collatio))).
%   Ad 2: the conclusion, the sentence or judgment, belongs to reason;
%   choice follows it, and so it is said of choice as of its consequent.
solutio(st(i_ii, 13, 1), 2, distinguo(electio_est_quasi_conclusio_in_operabilibus, sensus(tanquam_consequens_conclusionem), sensus(quasi_sit_ipsa_conclusio))).
%   Ad 3: ignorance is said of choice because one is ignorant of what to
%   choose, not because choice is knowledge.
solutio(st(i_ii, 13, 1), 3, distinguo(est_quaedam_ignorantia_electionis, sensus(quia_ignoratur_quid_sit_eligendum), sensus(quasi_ipsa_electio_sit_scientia))).

st_cite(electio_collationem_quandam_importat, 'Electio enim collationem quandam importat, qua unum alteri praefertur', 'For choice implies comparison, whereby one is given preference to another').
st_cite(conferre_est_rationis, 'Sed conferre est rationis', 'But to compare is an act of reason').
st_cite(electio_est_quasi_conclusio_in_operabilibus, 'Cum igitur electio sit quasi conclusio in operabilibus, ut dicitur in VII Ethic.', 'Since therefore choice is a kind of conclusion in practical matters, as stated in Ethic. vii, 3').
st_cite(syllogizare_in_operabilibus_est_rationis, 'Praeterea, eiusdem est syllogizare et concludere. Sed syllogizare in operabilibus est rationis', 'Further, it is for the same faculty to form a syllogism, and to draw the conclusion. But, in practical matters, it is the reason that forms syllogisms').
st_cite(est_quaedam_ignorantia_electionis, 'Est autem quaedam ignorantia electionis, ut dicitur in III Ethic.', 'Now there is an "ignorance of choice," as is stated in Ethic. iii, 1').
st_cite(ignorantia_non_pertinet_ad_voluntatem, 'Praeterea, ignorantia non pertinet ad voluntatem, sed ad vim cognitivam', 'Further, ignorance does not belong to the will but to the cognitive power').
st_cite(philosophus_dicit_electio_est_desiderium_eorum_quae_sunt_in_nobis, 'Sed contra est quod philosophus dicit, in III Ethic., quod electio est desiderium eorum quae sunt in nobis', 'The Philosopher says (Ethic. iii, 3) that choice is "the desire of things in our power."').
st_cite(desiderium_est_actus_voluntatis, 'Desiderium autem est actus voluntatis', 'But desire is an act of will').
st_cite(perficitur_electio_in_motu_quodam_animae_ad_bonum_quod_eligitur, 'perficitur enim electio in motu quodam animae ad bonum quod eligitur', 'for choice is accomplished in a certain movement of the soul towards the good which is chosen').
st_cite(actus_quo_voluntas_tendit_in_bonum_propositum_materialiter_est_voluntatis, 'Sic igitur ille actus quo voluntas tendit in aliquid quod proponitur ut bonum ... materialiter quidem est voluntatis ... In huiusmodi autem substantia actus materialiter se habet ad ordinem qui imponitur a superiori potentia', 'Accordingly, that act whereby the will tends to something proposed to it as being good ... is materially an act of the will ... Now in such like matters the substance of the act is as the matter in comparison to the order imposed by the higher power').

%   ================================================================
%   a.2  Utrum electio conveniat animalibus brutis.

conclusio(st(i_ii, 13, 2), prop(e, animal_brutum, habens_electionem)).

%   Obj 1: choice is the desire of something for an end; and brutes
%   desire things for an end.
ratio(st(i_ii, 13, 2), obj(1),
      [ electio_est_appetitus_aliquorum_propter_finem - prop(a, appetens_aliquid_propter_finem, habens_electionem),
        bruta_animalia_appetunt_aliquid_propter_finem - prop(a, animal_brutum, appetens_aliquid_propter_finem) ],
      prop(a, animal_brutum, habens_electionem)).
%   Obj 2: choice signifies taking one thing before others; and brutes
%   do so, as the sheep eats one grass and refuses another.
ratio(st(i_ii, 13, 2), obj(2),
      [ nomen_electionis_significat_quod_aliquid_prae_aliis_accipiatur - prop(a, accipiens_aliquid_prae_aliis, habens_electionem),
        bruta_animalia_accipiunt_aliquid_prae_aliis - prop(a, animal_brutum, accipiens_aliquid_prae_aliis) ],
      prop(a, animal_brutum, habens_electionem)).
%   Obj 3: to choose well belongs to prudence; and prudence is found in
%   some animals, as bees, spiders and dogs.
ratio(st(i_ii, 13, 2), obj(3),
      [ ad_prudentiam_pertinet_quod_aliquis_bene_eligat - prop(a, prudens_in_genere, habens_electionem),
        prudentia_convenit_brutis_animalibus - prop(i, animal_brutum, prudens_in_genere) ],
      prop(i, animal_brutum, habens_electionem)).
%   Sed contra: Gregory of Nyssa, children and irrational animals act
%   willingly, but not choosing.
ratio(st(i_ii, 13, 2), sed_contra,
      [ pueri_et_irrationalia_voluntarie_faciunt_non_tamen_eligentia - prop(e, animal_brutum, habens_electionem) ],
      prop(e, animal_brutum, habens_electionem)).
%   Choice is of several things that can be chosen, so not in what is
%   determinate to one; and the sensitive appetite, all that brutes
%   have, is determinate to one particular thing.
ratio(st(i_ii, 13, 2), respondeo,
      [ in_his_quae_sunt_penitus_determinata_ad_unum_electio_locum_non_habet - prop(a, habens_electionem, habens_appetitum_indeterminatum_respectu_particularium),
        appetitus_sensitivus_qui_solus_est_in_brutis_est_determinatus_ad_unum - prop(e, animal_brutum, habens_appetitum_indeterminatum_respectu_particularium) ],
      prop(e, animal_brutum, habens_electionem)).

%   Ad 1: not every desire of something for an end is choice, but one
%   with discrimination of one thing from another.
solutio(st(i_ii, 13, 2), 1, distinguo(electio_est_appetitus_aliquorum_propter_finem, sensus(cum_discretione_unius_ab_altero), sensus(de_omni_appetitu_propter_finem))).
%   Ad 2: the brute takes one thing before another because its appetite
%   is naturally determined to it, without choice.
solutio(st(i_ii, 13, 2), 2, distinguo(bruta_animalia_accipiunt_aliquid_prae_aliis, sensus(quia_appetitus_eius_est_naturaliter_determinatus_ad_ipsum), sensus(ex_discretione_eligentis))).
%   Ad 3: some animals are called prudent or sagacious from a natural
%   inclination ordered by the divine art, not because they have reason
%   or choice.
solutio(st(i_ii, 13, 2), 3, distinguo(prudentia_convenit_brutis_animalibus, sensus(propter_inclinationem_naturalem_a_summa_arte_ordinatam), sensus(quasi_in_eis_sit_aliqua_ratio_vel_electio))).

st_cite(electio_est_appetitus_aliquorum_propter_finem, 'Electio enim est appetitus aliquorum propter finem, ut dicitur in III Ethic.', 'For choice "is the desire of certain things on account of an end," as stated in Ethic. iii, 2,3').
st_cite(bruta_animalia_appetunt_aliquid_propter_finem, 'Sed bruta animalia appetunt aliquid propter finem, agunt enim propter finem, et ex appetitu', 'But irrational animals desire something on account of an end: since they act for an end, and from desire').
st_cite(nomen_electionis_significat_quod_aliquid_prae_aliis_accipiatur, 'Praeterea, ipsum nomen electionis significare videtur quod aliquid prae aliis accipiatur', 'Further, the very word "electio" ... seems to signify the taking of something in preference to others').
st_cite(bruta_animalia_accipiunt_aliquid_prae_aliis, 'Sed bruta animalia accipiunt aliquid prae aliis, sicut manifeste apparet quod ovis unam herbam comedit, et aliam refutat', 'But irrational animals take something in preference to others: thus we can easily see for ourselves that a sheep will eat one grass and refuse another').
st_cite(ad_prudentiam_pertinet_quod_aliquis_bene_eligat, 'Praeterea, ut dicitur in VI Ethic., ad prudentiam pertinet quod aliquis bene eligat ea quae sunt ad finem', 'Further, according to Ethic. vi, 12, "it is from prudence that a man makes a good choice of means."').
st_cite(prudentia_convenit_brutis_animalibus, 'Sed prudentia convenit brutis animalibus, unde dicitur in principio Metaphys., quod prudentia sunt sine disciplina quaecumque sonos audire non potentia sunt, ut apes', 'But prudence is found in irrational animals: hence it is said in the beginning of Metaph. i, 1 that "those animals which, like bees, cannot hear sounds, are prudent by instinct."').
st_cite(pueri_et_irrationalia_voluntarie_faciunt_non_tamen_eligentia, 'Sed contra est quod Gregorius Nyssenus dicit, quod pueri et irrationalia voluntarie quidem faciunt, non tamen eligentia', 'Gregory of Nyssa ... says that "children and irrational animals act willingly but not from choice."').
st_cite(in_his_quae_sunt_penitus_determinata_ad_unum_electio_locum_non_habet, 'necesse est quod electio sit respectu plurium quae eligi possunt. Et ideo in his quae sunt penitus determinata ad unum, electio locum non habet', 'it must of necessity be in respect of several things that can be chosen. Consequently in those things which are altogether determinate to one there is no place for choice').
st_cite(appetitus_sensitivus_qui_solus_est_in_brutis_est_determinatus_ad_unum, 'appetitus sensitivus est determinatus ad unum aliquid particulare secundum ordinem naturae ... qui solus est in brutis animalibus', 'the sensitive appetite is determinate to one particular thing, according to the order of nature ... which is all that irrational animals have').

%   ================================================================
%   a.3  Utrum electio sit solum eorum quae sunt ad finem, an etiam
%   quandoque ipsius finis.

conclusio(st(i_ii, 13, 3), prop(e, finis_inquantum_est_finis, cadens_sub_electione)).
conclusio(st(i_ii, 13, 3), prop(e, ultimus_finis, cadens_sub_electione)).

%   Obj 1: virtue makes choice right, and what is done for its sake
%   belongs to another power; that for whose sake something is done is
%   the end; so choice is of the end.
ratio(st(i_ii, 13, 3), obj(1),
      [ illud_cuius_gratia_fit_aliquid_est_finis - prop(a, finis_inquantum_est_finis, id_cuius_gratia_fit_aliquid),
        electionem_rectam_facit_virtus - prop(a, id_cuius_gratia_fit_aliquid, cadens_sub_electione) ],
      prop(a, finis_inquantum_est_finis, cadens_sub_electione)).
%   Obj 2: choice implies preferring one thing to another; and as one
%   means can be preferred to another, so one end.
ratio(st(i_ii, 13, 3), obj(2),
      [ sicut_eorum_quae_sunt_ad_finem_ita_diversorum_finium_unum_potest_praeaccipi_alteri - prop(a, finis_inquantum_est_finis, praeaccipibile_alteri),
        electio_importat_praeacceptionem_unius_respectu_alterius - prop(a, praeaccipibile_alteri, cadens_sub_electione) ],
      prop(a, finis_inquantum_est_finis, cadens_sub_electione)).
%   Sed contra: the will is of the end, choice of the means.
ratio(st(i_ii, 13, 3), sed_contra,
      [ philosophus_dicit_voluntas_est_finis_electio_eorum_quae_sunt_ad_finem - prop(e, finis_inquantum_est_finis, cadens_sub_electione) ],
      prop(e, finis_inquantum_est_finis, cadens_sub_electione)).
%   What falls under choice stands as the conclusion of a practical
%   syllogism; and the end stands there as a principle.
ratio(st(i_ii, 13, 3), respondeo(1),
      [ illud_cadit_sub_electione_quod_se_habet_ut_conclusio_in_syllogismo_operabilium - prop(a, cadens_sub_electione, se_habens_ut_conclusio_in_syllogismo_operabilium),
        finis_in_operabilibus_se_habet_ut_principium_et_non_ut_conclusio - prop(e, finis_inquantum_est_finis, se_habens_ut_conclusio_in_syllogismo_operabilium) ],
      prop(e, finis_inquantum_est_finis, cadens_sub_electione)).
%   As the first indemonstrable principle is the conclusion of no
%   demonstration, the last end is in no way ordered to a further end.
ratio(st(i_ii, 13, 3), respondeo(2),
      [ illud_cadit_sub_electione_quod_se_habet_ut_conclusio_in_syllogismo_operabilium - prop(a, cadens_sub_electione, se_habens_ut_conclusio_in_syllogismo_operabilium),
        primum_principium_indemonstrabile_non_potest_esse_conclusio_sed_ultimus_finis_nullo_modo_sub_electione_cadit - prop(e, ultimus_finis, se_habens_ut_conclusio_in_syllogismo_operabilium) ],
      prop(e, ultimus_finis, cadens_sub_electione)).

%   Ad 1: the proper ends of virtues are ordered to happiness as to the
%   last end, and so they can be chosen.
solutio(st(i_ii, 13, 3), 1, distinguo(electionem_rectam_facit_virtus, sensus(inquantum_ordinatur_ad_beatitudinem_sicut_ad_ultimum_finem), sensus(inquantum_est_finis))).
%   Ad 2: the last end is one; among several ends there can be choice as
%   they are ordered to a further end.
solutio(st(i_ii, 13, 3), 2, distinguo(sicut_eorum_quae_sunt_ad_finem_ita_diversorum_finium_unum_potest_praeaccipi_alteri, sensus(secundum_quod_ordinantur_ad_ulteriorem_finem), sensus(inquantum_sunt_fines))).

st_cite(illud_cuius_gratia_fit_aliquid_est_finis, 'Illud autem cuius gratia fit aliquid, est finis', 'But that for the sake of which something is done is the end').
st_cite(electionem_rectam_facit_virtus, 'Dicit enim philosophus, in VI Ethic., quod electionem rectam facit virtus, quaecumque autem illius gratia nata sunt fieri, non sunt virtutis, sed alterius potentiae', 'For the Philosopher says (Ethic. vi, 12) that "virtue makes us choose aright; but it is not the part of virtue, but of some other power to direct aright those things which are to be done for its sake."').
st_cite(sicut_eorum_quae_sunt_ad_finem_ita_diversorum_finium_unum_potest_praeaccipi_alteri, 'Sed sicut eorum quae sunt ad finem unum potest praeaccipi alteri, ita etiam et diversorum finium', 'But just as there can be preference of means, so can there be preference of ends').
st_cite(electio_importat_praeacceptionem_unius_respectu_alterius, 'Praeterea, electio importat praeacceptionem unius respectu alterius', 'Further, choice implies preference of one thing to another').
st_cite(philosophus_dicit_voluntas_est_finis_electio_eorum_quae_sunt_ad_finem, 'Sed contra est quod philosophus dicit, in III Ethic., quod voluntas est finis, electio autem eorum quae sunt ad finem', 'The Philosopher says (Ethic. iii, 2) that "volition is of the end, but choice of the means."').
st_cite(illud_cadit_sub_electione_quod_se_habet_ut_conclusio_in_syllogismo_operabilium, 'Unde illud cadit sub electione, quod se habet ut conclusio in syllogismo operabilium', 'Hence that which is the conclusion of a practical syllogism, is the matter of choice').
st_cite(finis_in_operabilibus_se_habet_ut_principium_et_non_ut_conclusio, 'Finis autem in operabilibus se habet ut principium, et non ut conclusio, ut philosophus dicit in II Physic.', 'Now in practical things the end stands in the position of a principle, not of a conclusion, as the Philosopher says (Phys. ii, 9)').
st_cite(primum_principium_indemonstrabile_non_potest_esse_conclusio_sed_ultimus_finis_nullo_modo_sub_electione_cadit, 'primum tamen principium indemonstrabile non potest esse conclusio alicuius demonstrationis vel scientiae ... Sed ultimus finis nullo modo sub electione cadit', 'while the first indemonstrable principle cannot be the conclusion of any demonstration or science ... But the last end is nowise a matter of choice').

%   ================================================================
%   a.4  Utrum electio sit solum de his quae per nos aguntur.

conclusio(st(i_ii, 13, 4), prop(a, cadens_sub_electione, actus_humanus_vel_res_per_actum_humanum)).

%   Obj 1: choice is of the means; and instruments, not only acts, are
%   means.
ratio(st(i_ii, 13, 4), obj(1),
      [ ea_quae_sunt_ad_finem_non_solum_sunt_actus_sed_etiam_organa - prop(a, organum, id_quod_est_ad_finem),
        electio_est_eorum_quae_sunt_ad_finem - prop(a, id_quod_est_ad_finem, cadens_sub_electione),
        implicitum_organum_non_est_actus_humanus - prop(e, organum, actus_humanus_vel_res_per_actum_humanum) ],
      prop(o, cadens_sub_electione, actus_humanus_vel_res_per_actum_humanum)).
%   Obj 2: action is distinct from contemplation; and there is choice in
%   contemplation, one opinion being preferred to another.
ratio(st(i_ii, 13, 4), obj(2),
      [ electio_in_contemplatione_locum_habet - prop(a, opinio_praeelecta, cadens_sub_electione),
        actio_a_contemplatione_distinguitur - prop(e, opinio_praeelecta, actus_humanus_vel_res_per_actum_humanum) ],
      prop(o, cadens_sub_electione, actus_humanus_vel_res_per_actum_humanum)).
%   Obj 3: men are chosen for offices by those who do nothing to them.
ratio(st(i_ii, 13, 4), obj(3),
      [ eliguntur_homines_ad_aliqua_officia - prop(a, homo_electus_ad_officium, cadens_sub_electione),
        ab_his_qui_nihil_erga_eos_agunt - prop(e, homo_electus_ad_officium, actus_humanus_vel_res_per_actum_humanum) ],
      prop(o, cadens_sub_electione, actus_humanus_vel_res_per_actum_humanum)).
%   Sed contra: no one chooses except what he thinks can be done by
%   himself.
ratio(st(i_ii, 13, 4), sed_contra,
      [ nullus_eligit_nisi_ea_quae_existimat_fieri_per_ipsum - prop(a, cadens_sub_electione, existimatum_fieri_per_eligentem),
        implicitum_quod_fit_per_eligentem_est_actio_humana - prop(a, existimatum_fieri_per_eligentem, actus_humanus_vel_res_per_actum_humanum) ],
      prop(a, cadens_sub_electione, actus_humanus_vel_res_per_actum_humanum)).
%   Choice is of the means; and the means is either an action, or a
%   thing with some action intervening.
ratio(st(i_ii, 13, 4), respondeo,
      [ electio_est_eorum_quae_sunt_ad_finem_sicut_intentio_finis - prop(a, cadens_sub_electione, id_quod_est_ad_finem),
        id_quod_est_ad_finem_vel_est_actio_vel_res_interveniente_actione - prop(a, id_quod_est_ad_finem, actus_humanus_vel_res_per_actum_humanum) ],
      prop(a, cadens_sub_electione, actus_humanus_vel_res_per_actum_humanum)).

%   Ad 1: instruments are ordered to the end as man uses them for it.
solutio(st(i_ii, 13, 4), 1, distinguo(implicitum_organum_non_est_actus_humanus, sensus(organum_secundum_se_consideratum), sensus(inquantum_homo_utitur_eo_propter_finem))).
%   Ad 2: in contemplation there is the act of the intellect assenting;
%   it is exterior action that is divided against contemplation.
solutio(st(i_ii, 13, 4), 2, distinguo(actio_a_contemplatione_distinguitur, sensus(de_actione_exteriori), sensus(de_actu_intellectus_assentientis))).
%   Ad 3: who chooses a bishop or a ruler chooses to name him to that
%   dignity, which is an action of his.
solutio(st(i_ii, 13, 4), 3, distinguo(ab_his_qui_nihil_erga_eos_agunt, sensus(quantum_ad_ipsum_hominem_electum), sensus(quantum_ad_actionem_nominandi_ipsum))).

st_cite(ea_quae_sunt_ad_finem_non_solum_sunt_actus_sed_etiam_organa, 'Sed ea quae sunt ad finem non solum sunt actus, sed etiam organa, ut dicitur in II Physic.', 'Now, not only acts, but also the organs, are means (Phys. ii, 3)').
st_cite(electio_est_eorum_quae_sunt_ad_finem, 'Electio enim est eorum quae sunt ad finem', 'For choice regards the means').
st_cite(implicitum_organum_non_est_actus_humanus, '(implicitum:) organa non sunt actus humani', '(implicit:) the organs are not human acts').
st_cite(electio_in_contemplatione_locum_habet, 'Sed electio etiam in contemplatione locum habet; prout scilicet una opinio alteri praeeligitur', 'But choice has a place even in contemplation; in so far as one opinion is preferred to another').
st_cite(actio_a_contemplatione_distinguitur, 'Praeterea, actio a contemplatione distinguitur', 'Further, action is distinct from contemplation').
st_cite(eliguntur_homines_ad_aliqua_officia, 'Praeterea, eliguntur homines ad aliqua officia, vel saecularia vel ecclesiastica', 'Further, men are chosen for certain posts, whether secular or ecclesiastical').
st_cite(ab_his_qui_nihil_erga_eos_agunt, 'ab his qui nihil erga eos agunt', 'by those who exercise no action in their regard').
st_cite(nullus_eligit_nisi_ea_quae_existimat_fieri_per_ipsum, 'Sed contra est quod philosophus dicit, in III Ethic., quod nullus eligit nisi ea quae existimat fieri per ipsum', 'The Philosopher says (Ethic. iii, 2) that "no man chooses save what he can do himself."').
st_cite(implicitum_quod_fit_per_eligentem_est_actio_humana, '(implicitum:) quod fit per ipsum eligentem, est actio humana vel res aliqua interveniente actione humana', '(implicit:) what is done by the chooser himself is a human action, or a thing with some human action intervening').
st_cite(electio_est_eorum_quae_sunt_ad_finem_sicut_intentio_finis, 'sicut intentio est finis, ita electio est eorum quae sunt ad finem', 'Just as intention regards the end, so does choice regard the means').
st_cite(id_quod_est_ad_finem_vel_est_actio_vel_res_interveniente_actione, 'Quia necesse est ut id quod est ad finem, vel sit actio; vel res aliqua, interveniente aliqua actione, per quam facit id quod est ad finem, vel utitur eo', 'For the means must needs be either an action; or a thing, with some action intervening whereby man either makes the thing which is the means, or puts it to some use').

%   ================================================================
%   a.5  Utrum electio sit solum possibilium.

conclusio(st(i_ii, 13, 5), prop(a, cadens_sub_electione, apprehensum_ut_possibile)).

%   Obj 1: choice is an act of the will; and the will is of impossible
%   things.
ratio(st(i_ii, 13, 5), obj(1),
      [ voluntas_est_impossibilium - prop(o, volitum, apprehensum_ut_possibile),
        electio_est_actus_voluntatis_ergo_et_electio_est_impossibilium - if(prop(o, volitum, apprehensum_ut_possibile), prop(o, cadens_sub_electione, apprehensum_ut_possibile)) ],
      prop(o, cadens_sub_electione, apprehensum_ut_possibile)).
%   Obj 2: it matters not whether what is chosen is impossible simply or
%   to the chooser; and we often cannot accomplish what we choose.
ratio(st(i_ii, 13, 5), obj(2),
      [ frequenter_ea_quae_eligimus_perficere_non_possumus - prop(i, cadens_sub_electione, impossibile_nobis),
        nihil_refert_utrum_eligatur_impossibile_simpliciter_vel_impossibile_eligenti - prop(e, impossibile_nobis, apprehensum_ut_possibile) ],
      prop(o, cadens_sub_electione, apprehensum_ut_possibile)).
%   Obj 3: man attempts nothing but by choosing; and Benedict says that
%   an impossible thing commanded by the superior is to be attempted.
ratio(st(i_ii, 13, 5), obj(3),
      [ nihil_homo_tentat_agere_nisi_eligendo - prop(a, tentatum, cadens_sub_electione),
        si_praelatus_aliquid_impossibile_praeceperit_tentandum_est - prop(a, impossibile_a_praelato_praeceptum, tentatum),
        implicitum_impossibile_praeceptum_non_apprehenditur_ut_possibile - prop(e, impossibile_a_praelato_praeceptum, apprehensum_ut_possibile) ],
      prop(o, cadens_sub_electione, apprehensum_ut_possibile)).
%   Sed contra: the Philosopher, there is no choice of impossible things.
ratio(st(i_ii, 13, 5), sed_contra,
      [ electio_non_est_impossibilium - prop(a, cadens_sub_electione, apprehensum_ut_possibile) ],
      prop(a, cadens_sub_electione, apprehensum_ut_possibile)).
%   No one is moved to the impossible; no one would tend to the end
%   unless the means appeared possible.
ratio(st(i_ii, 13, 5), respondeo,
      [ implicitum_in_id_quod_eligitur_voluntas_movetur - prop(a, cadens_sub_electione, id_ad_quod_aliquis_movetur),
        ad_id_quod_est_impossibile_nullus_movetur - prop(a, id_ad_quod_aliquis_movetur, apprehensum_ut_possibile) ],
      prop(a, cadens_sub_electione, apprehensum_ut_possibile)).
%   Ad 1: choice names the act of the will already determined to what is
%   to be done, so it is only of possibles.
ratio(st(i_ii, 13, 5), ad(1),
      [ electio_nominat_actum_voluntatis_iam_determinatum_ad_id_quod_est_huic_agendum - prop(a, cadens_sub_electione, apprehensum_ut_possibile) ],
      prop(a, cadens_sub_electione, apprehensum_ut_possibile)).

%   Ad 1: the will of the impossible is incomplete, a velleity; choice is
%   the will already determined, so the step from will to choice fails.
solutio(st(i_ii, 13, 5), 1, nego(electio_est_actus_voluntatis_ergo_et_electio_est_impossibilium)).
%   Ad 2: the object of the will is the apprehended good; so choice is
%   sometimes of what is apprehended as possible though it is not.
solutio(st(i_ii, 13, 5), 2, distinguo(nihil_refert_utrum_eligatur_impossibile_simpliciter_vel_impossibile_eligenti, sensus(de_impossibili_ut_apprehenditur), sensus(de_impossibili_quod_apprehenditur_ut_possibile))).
%   Ad 3: the subject should not decide by his own judgment whether a
%   thing is possible, but stand by his superior's.
solutio(st(i_ii, 13, 5), 3, distinguo(implicitum_impossibile_praeceptum_non_apprehenditur_ut_possibile, sensus(iudicio_proprio_subditi), sensus(iudicio_superioris))).

st_cite(voluntas_est_impossibilium, 'Sed voluntas est impossibilium, ut dicitur in III Ethic.', 'Now there is "a willing of impossibilities" (Ethic. iii, 2)').
st_cite(electio_est_actus_voluntatis_ergo_et_electio_est_impossibilium, 'Electio enim est actus voluntatis, ut dictum est ... Ergo et electio', 'For choice is an act of the will ... Therefore there is also a choice of impossibilities').
st_cite(frequenter_ea_quae_eligimus_perficere_non_possumus, 'Sed frequenter ea quae eligimus, perficere non possumus, et sic sunt impossibilia nobis', 'Now it often happens that we are unable to accomplish what we choose: so that this proves to be impossible to us').
st_cite(nihil_refert_utrum_eligatur_impossibile_simpliciter_vel_impossibile_eligenti, 'Nihil ergo refert, quantum ad electionem, utrum eligatur id quod est impossibile simpliciter, vel id quod est impossibile eligenti', 'Therefore it matters not, as far as the act of choosing is concerned, whether one choose that which is impossible in itself, or that which is impossible to the chooser').
st_cite(nihil_homo_tentat_agere_nisi_eligendo, 'Praeterea, nihil homo tentat agere nisi eligendo', 'Further, to try to do a thing is to choose to do it').
st_cite(si_praelatus_aliquid_impossibile_praeceperit_tentandum_est, 'Sed beatus Benedictus dicit quod, si praelatus aliquid impossibile praeceperit, tentandum est', 'But the Blessed Benedict says (Regula lxviii) that if the superior command what is impossible, it should be attempted').
st_cite(implicitum_impossibile_praeceptum_non_apprehenditur_ut_possibile, '(implicitum:) quod praelatus impossibile praecipit, non apprehenditur ut possibile', '(implicit:) the impossible thing the superior commands is not apprehended as possible').
st_cite(electio_non_est_impossibilium, 'Sed contra est quod philosophus dicit, in III Ethic., quod electio non est impossibilium', 'The Philosopher says (Ethic. iii, 2) that "there is no choice of impossibilities."').
st_cite(implicitum_in_id_quod_eligitur_voluntas_movetur, '(implicitum:) in id quod eligitur, voluntas eligentis movetur', '(implicit:) the will of the chooser is moved towards what is chosen').
st_cite(ad_id_quod_est_impossibile_nullus_movetur, 'Ad id autem quod est impossibile, nullus movetur. Unde nullus tenderet in finem, nisi per hoc quod apparet id quod est ad finem esse possibile', 'Now no one is moved to the impossible. Consequently no one would tend to the end, save for the fact that the means appear to be possible').
st_cite(electio_nominat_actum_voluntatis_iam_determinatum_ad_id_quod_est_huic_agendum, 'Electio autem nominat actum voluntatis iam determinatum ad id quod est huic agendum. Et ideo nullo modo est nisi possibilium', 'But choice is an act of the will, fixed on something to be done by the chooser. And therefore it is by no means of anything but what is possible').

%   ================================================================
%   a.6  Utrum homo ex necessitate eligat, vel libere.

conclusio(st(i_ii, 13, 6), prop(e, homo, eligens_ex_necessitate)).

%   Obj 1: the end is to the things chosen as principles to conclusions;
%   and conclusions follow of necessity from principles.
ratio(st(i_ii, 13, 6), obj(1),
      [ sic_se_habet_finis_ad_eligibilia_ut_principia_ad_conclusiones - prop(a, homo, motus_ad_eligendum_ex_fine_sicut_conclusio_ex_principiis),
        ex_principiis_ex_necessitate_deducuntur_conclusiones - prop(a, motus_ad_eligendum_ex_fine_sicut_conclusio_ex_principiis, eligens_ex_necessitate) ],
      prop(a, homo, eligens_ex_necessitate)).
%   Obj 2: choice follows the judgment of reason; and reason judges some
%   things of necessity.
ratio(st(i_ii, 13, 6), obj(2),
      [ electio_consequitur_iudicium_rationis_de_agendis - prop(a, homo, cuius_electio_sequitur_iudicium_rationis),
        ratio_ex_necessitate_iudicat_de_aliquibus - prop(a, cuius_electio_sequitur_iudicium_rationis, eligens_ex_necessitate) ],
      prop(a, homo, eligens_ex_necessitate)).
%   Obj 3: between equals one is not moved more to one; much less can the
%   lesser be chosen; so what appears more eminent is chosen of
%   necessity; and every choice is of what seems in some way better.
ratio(st(i_ii, 13, 6), obj(3),
      [ omnis_electio_est_de_eo_quod_videtur_aliquo_modo_melius - prop(a, homo, eligens_id_quod_eminentius_apparet),
        multo_minus_potest_eligi_quod_accipitur_ut_minus - prop(a, eligens_id_quod_eminentius_apparet, eligens_ex_necessitate) ],
      prop(a, homo, eligens_ex_necessitate)).
%   Sed contra: choice is an act of a rational power, which is referred
%   to opposites.
ratio(st(i_ii, 13, 6), sed_contra,
      [ electio_est_actus_potentiae_rationalis_quae_se_habet_ad_opposita - prop(a, homo, eligens_per_potentiam_se_habentem_ad_opposita),
        implicitum_quod_eligit_per_potentiam_ad_opposita_non_eligit_ex_necessitate - prop(e, eligens_per_potentiam_se_habentem_ad_opposita, eligens_ex_necessitate) ],
      prop(e, homo, eligens_ex_necessitate)).
%   Choice is not of the perfect good, happiness, but of particular
%   goods; and reason can apprehend any of these as to be chosen or to be
%   avoided.
ratio(st(i_ii, 13, 6), respondeo,
      [ electio_non_est_perfecti_boni_sed_aliorum_particularium_bonorum - prop(a, homo, cuius_electio_est_particularium_bonorum),
        potest_unumquodque_huiusmodi_bonorum_apprehendere_ut_eligibile_vel_fugibile - prop(e, cuius_electio_est_particularium_bonorum, eligens_ex_necessitate) ],
      prop(e, homo, eligens_ex_necessitate)).

%   Ad 1: the conclusion follows of necessity only when the principles
%   cannot be true unless it is; so not every means is chosen of
%   necessity for the end.
solutio(st(i_ii, 13, 6), 1, distinguo(ex_principiis_ex_necessitate_deducuntur_conclusiones, sensus(quando_principia_non_possunt_esse_vera_si_conclusio_non_sit_vera), sensus(de_omni_conclusione_ex_principiis))).
%   Ad 2: the judgment of what is to be done is about contingents, where
%   conclusions follow only conditionally.
solutio(st(i_ii, 13, 6), 2, distinguo(ratio_ex_necessitate_iudicat_de_aliquibus, sensus(de_iudicio_circa_necessaria), sensus(de_iudicio_de_agendis_circa_contingentia))).
%   Ad 3: of two things equal under one consideration, nothing prevents
%   considering in one some condition by which it stands out.
solutio(st(i_ii, 13, 6), 3, distinguo(multo_minus_potest_eligi_quod_accipitur_ut_minus, sensus(si_res_sub_una_tantum_consideratione_proponantur), sensus(cum_circa_alterum_consideretur_aliqua_conditio_per_quam_emineat))).

st_cite(sic_se_habet_finis_ad_eligibilia_ut_principia_ad_conclusiones, 'Sic enim se habet finis ad eligibilia, ut principia ad ea quae ex principiis consequuntur, ut patet in VII Ethic.', 'For the end stands in relation to the object of choice, as the principle of that which follows from the principles, as declared in Ethic. vii, 8').
st_cite(ex_principiis_ex_necessitate_deducuntur_conclusiones, 'Sed ex principiis ex necessitate deducuntur conclusiones', 'But conclusions follow of necessity from their principles').
st_cite(electio_consequitur_iudicium_rationis_de_agendis, 'Praeterea, sicut dictum est, electio consequitur iudicium rationis de agendis', 'Further, as stated above ... choice follows the reason''s judgment of what is to be done').
st_cite(ratio_ex_necessitate_iudicat_de_aliquibus, 'Sed ratio ex necessitate iudicat de aliquibus, propter necessitatem praemissarum', 'But reason judges of necessity about some things: on account of the necessity of the premises').
st_cite(omnis_electio_est_de_eo_quod_videtur_aliquo_modo_melius, 'Sed omnis electio est de omni eo quod videtur aliquo modo melius', 'But every act of choosing is in regard to something that seems in some way better').
st_cite(multo_minus_potest_eligi_quod_accipitur_ut_minus, 'Sed multo minus potest eligi quod accipitur ut minus, quam quod accipitur ut aequale. Ergo si proponantur duo vel plura, inter quae unum maius appareat, impossibile est aliquod aliorum eligere', 'Now, if that which is equally (eligible) with something else cannot be chosen, much less can that be chosen which appears as less (eligible). Therefore if two or more things are available, of which one appears to be more (eligible), it is impossible to choose any of the others').
st_cite(electio_est_actus_potentiae_rationalis_quae_se_habet_ad_opposita, 'Sed contra est quod electio est actus potentiae rationalis; quae se habet ad opposita, secundum philosophum', 'Choice is an act of a rational power; which according to the Philosopher (Metaph. ix, 2) stands in relation to opposites').
st_cite(implicitum_quod_eligit_per_potentiam_ad_opposita_non_eligit_ex_necessitate, '(implicitum:) quod eligit per potentiam quae se habet ad opposita, non ex necessitate eligit', '(implicit:) what chooses by a power referred to opposites does not choose of necessity').
st_cite(electio_non_est_perfecti_boni_sed_aliorum_particularium_bonorum, 'Electio autem, cum non sit de fine, sed de his quae sunt ad finem, ut iam dictum est; non est perfecti boni, quod est beatitudo, sed aliorum particularium bonorum', 'Now since choice is not of the end, but of the means ... it is not of the perfect good, which is Happiness, but of other particular goods').
st_cite(potest_unumquodque_huiusmodi_bonorum_apprehendere_ut_eligibile_vel_fugibile, 'Et rursum in omnibus particularibus bonis potest considerare rationem boni alicuius, et defectum alicuius boni, quod habet rationem mali, et secundum hoc, potest unumquodque huiusmodi bonorum apprehendere ut eligibile, vel fugibile', 'Again, in all particular goods, the reason can consider an aspect of some good, and the lack of some good, which has the aspect of evil: and in this respect, it can apprehend any single one of such goods as to be chosen or to be avoided').
