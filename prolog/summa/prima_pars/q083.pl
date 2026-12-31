/*  summa/prima_pars/q083.pl -- I q.83, free choice.

    De libero arbitrio: whether man has free choice (a.1), whether it is
    a power (a.2), whether it is an appetitive power (a.3), and whether
    it is a power distinct from the will (a.4).  Texts are in
    summa/data/prima_pars/q083.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homo sit liberi arbitrii.

conclusio(st(i, 83, 1), prop(a, man, having_free_choice)).

ratio(st(i, 83, 1), obj(1),
      [ quicumque_est_liberi_arbitrii_facit_quod_vult - prop(a, having_free_choice, doing_what_he_wills),
        quod_volo_bonum_hoc_non_ago - prop(e, man, doing_what_he_wills) ],
      prop(e, man, having_free_choice)).
ratio(st(i, 83, 1), obj(2),
      [ eius_est_velle_et_non_velle - prop(a, having_free_choice, having_it_in_his_power_to_will_or_not_to_will),
        non_est_volentis_neque_currentis - prop(e, man, having_it_in_his_power_to_will_or_not_to_will) ],
      prop(e, man, having_free_choice)).
ratio(st(i, 83, 1), obj(3),
      [ liberum_est_quod_sui_causa_est - prop(e, moved_by_another, having_free_choice),
        deus_movet_voluntatem - prop(a, man, moved_by_another) ],
      prop(e, man, having_free_choice)).
ratio(st(i, 83, 1), obj(4),
      [ quicumque_est_liberi_arbitrii_est_dominus_suorum_actuum - prop(a, having_free_choice, master_of_his_own_actions),
        non_est_in_homine_via_eius - prop(e, man, master_of_his_own_actions) ],
      prop(e, man, having_free_choice)).
ratio(st(i, 83, 1), obj(5),
      [ qualis_unusquisque_est_talis_finis_videtur_ei - prop(a, man, to_whom_the_end_seems_according_as_he_is),
        non_est_in_potestate_nostra_aliquales_esse - prop(a, to_whom_the_end_seems_according_as_he_is, following_by_nature_whatever_end_he_follows),
        non_ergo_ex_libero_arbitrio - prop(e, following_by_nature_whatever_end_he_follows, having_free_choice) ],
      prop(e, man, having_free_choice)).
ratio(st(i, 83, 1), sed_contra,
      [ reliquit_eum_in_manu_consilii_sui - prop(a, man, left_in_the_hand_of_his_own_counsel),
        glossa_idest_in_libertate_arbitrii - prop(a, left_in_the_hand_of_his_own_counsel, having_free_choice) ],
      prop(a, man, having_free_choice)).
%   Man acts from judgment, and his judgment of a particular act is not
%   from natural instinct, as in brutes, but from a comparison in the
%   reason; and reason about contingent matters, such as particular
%   operations, is not determined to one.
ratio(st(i, 83, 1), respondeo(1),
      [ homo_agit_iudicio_ex_collatione_rationis - prop(a, man, acting_from_a_judgment_that_comes_from_a_comparison_in_the_reason),
        ratio_circa_contingentia_habet_viam_ad_opposita - prop(a, acting_from_a_judgment_that_comes_from_a_comparison_in_the_reason, judging_particular_operations_without_being_determined_to_one),
        ideo_agit_libero_iudicio - prop(a, judging_particular_operations_without_being_determined_to_one, having_free_choice) ],
      prop(a, man, having_free_choice)).
%   Otherwise counsels, exhortations, commands, prohibitions, rewards
%   and punishments would be in vain.
ratio(st(i, 83, 1), respondeo(2),
      [ consilia_et_praecepta_homini_non_frustra - prop(a, man, given_counsels_commands_rewards_and_punishments_not_in_vain),
        alioquin_frustra_essent_consilia - prop(a, given_counsels_commands_rewards_and_punishments_not_in_vain, having_free_choice) ],
      prop(a, man, having_free_choice)).

%   Ad 1: the good man does not do when he wills is not to desire
%   against reason, since the sensitive appetite can resist reason.
solutio(st(i, 83, 1), 1, distinguo(quod_volo_bonum_hoc_non_ago, sensus(quantum_ad_non_concupiscere_contra_rationem), sensus(quantum_ad_electionem_voluntatis))).
%   Ad 2: the Apostle does not mean that man does not will and run by
%   free choice, but that free choice is not sufficient unless moved
%   and helped by God.
solutio(st(i, 83, 1), 2, distinguo(non_est_volentis_neque_currentis, sensus(nisi_moveatur_et_iuvetur_a_deo), sensus(quasi_homo_non_velit_et_non_currat_libero_arbitrio))).
%   Ad 3: free choice is the cause of its own movement; liberty does not
%   require that the free be the first cause of itself, and God moving
%   voluntary causes does not take away that their acts are voluntary.
solutio(st(i, 83, 1), 3, distinguo(liberum_est_quod_sui_causa_est, sensus(si_non_sit_causa_sui_motus), sensus(quasi_requiratur_quod_sit_prima_causa_sui))).
%   Ad 4: man's way is not his in the execution of his choices, wherein
%   he may be hindered; the choices themselves are in us, presupposing
%   God's help.
solutio(st(i, 83, 1), 4, distinguo(non_est_in_homine_via_eius, sensus(quantum_ad_executiones_electionum), sensus(quantum_ad_ipsas_electiones))).
%   Ad 5: by a natural quality of the intellectual part man desires the
%   last end naturally; but the inclinations from bodily dispositions,
%   habits and passions are subject to the judgment of reason.
solutio(st(i, 83, 1), 5, distinguo(non_est_in_potestate_nostra_aliquales_esse, sensus(quantum_ad_ultimum_finem_ex_qualitate_naturali_partis_intellectivae), sensus(quantum_ad_inclinationes_quae_subiacent_iudicio_rationis))).

st_cite(quicumque_est_liberi_arbitrii_facit_quod_vult, 'quicumque enim est liberi arbitrii, facit quod vult', 'for whoever has free-will does what he wills').
st_cite(quod_volo_bonum_hoc_non_ago, 'sed homo non facit quod vult, dicitur enim Rom. VII, non enim quod volo bonum, hoc ago; sed quod odi malum, illud facio', 'but man does not what he wills; for it is written (Rm. 7:19): "For the good which I will I do not, but the evil which I will not, that I do"').
st_cite(eius_est_velle_et_non_velle, 'quicumque est liberi arbitrii, eius est velle et non velle, operari et non operari', 'whoever has free-will has in his power to will or not to will, to do or not to do').
st_cite(non_est_volentis_neque_currentis, 'sed hoc non est hominis, dicitur enim ad Rom. IX, non est volentis, scilicet velle, neque currentis, scilicet currere', 'but this is not in man\'s power: for it is written (Rm. 9:16): "It is not of him that willeth", namely, to will, "nor of him that runneth", namely, to run').
st_cite(liberum_est_quod_sui_causa_est, 'liberum est quod sui causa est, ut dicitur in I Metaphys. Quod ergo movetur ab alio, non est liberum', 'what is "free is cause of itself," as the Philosopher says (Metaph. i, 2). Therefore what is moved by another is not free').
st_cite(deus_movet_voluntatem, 'sed Deus movet voluntatem, dicitur enim Prov. XXI, cor regis in manu Dei, et quocumque voluerit vertet illud', 'but God moves the will, for it is written (Prov. 21:1): "The heart of the king is in the hand of the Lord; whithersoever He will He shall turn it"').
st_cite(quicumque_est_liberi_arbitrii_est_dominus_suorum_actuum, 'quicumque est liberi arbitrii, est dominus suorum actuum', 'whoever has free-will is master of his own actions').
st_cite(non_est_in_homine_via_eius, 'sed homo non est dominus suorum actuum, quia, ut dicitur Ierem. X, non est in homine via eius, nec viri est ut dirigat gressus suos', 'but man is not master of his own actions: for it is written (Jer. 10:23): "The way of a man is not his: neither is it in a man to walk"').
st_cite(qualis_unusquisque_est_talis_finis_videtur_ei, 'philosophus dicit, in III Ethic., qualis unusquisque est, talis finis videtur ei', 'the Philosopher says (Ethic. iii, 5): "According as each one is, such does the end seem to him"').
st_cite(non_est_in_potestate_nostra_aliquales_esse, 'sed non est in potestate nostra aliquales esse, sed hoc nobis est a natura. Ergo naturale est nobis quod aliquem finem sequamur', 'but it is not in our power to be of one quality or another; for this comes to us from nature. Therefore it is natural to us to follow some particular end').
st_cite(non_ergo_ex_libero_arbitrio, 'non ergo ex libero arbitrio', 'and therefore we are not free in so doing').
st_cite(reliquit_eum_in_manu_consilii_sui, 'dicitur Eccli. XV, Deus ab initio constituit hominem, et reliquit eum in manu consilii sui', 'it is written (Ecclus. 15:14): "God made man from the beginning, and left him in the hand of his own counsel"').
st_cite(glossa_idest_in_libertate_arbitrii, 'Glossa, idest in libertate arbitrii', 'and the gloss adds: "That is of his free-will"').
st_cite(homo_agit_iudicio_ex_collatione_rationis, 'sed homo agit iudicio, quia per vim cognoscitivam iudicat aliquid esse fugiendum vel prosequendum. Sed quia iudicium istud non est ex naturali instinctu in particulari operabili, sed ex collatione quadam rationis', 'but man acts from judgment, because by his apprehensive power he judges that something should be avoided or sought. But because this judgment, in the case of some particular act, is not from a natural instinct, but from some act of comparison in the reason').
st_cite(ratio_circa_contingentia_habet_viam_ad_opposita, 'ratio enim circa contingentia habet viam ad opposita ... particularia autem operabilia sunt quaedam contingentia, et ideo circa ea iudicium rationis ad diversa se habet, et non est determinatum ad unum', 'for reason in contingent matters may follow opposite courses ... now particular operations are contingent, and therefore in such matters the judgment of reason may follow opposite courses, and is not determinate to one').
st_cite(ideo_agit_libero_iudicio, 'ideo agit libero iudicio, potens in diversa ferri', 'therefore he acts from free judgment and retains the power of being inclined to various things').
st_cite(consilia_et_praecepta_homini_non_frustra, '(implicitum:) consilia, exhortationes, praecepta, prohibitiones, praemia et poenae homini non frustra dantur', '(implicit:) counsels, exhortations, commands, prohibitions, rewards and punishments are not given to man in vain').
st_cite(alioquin_frustra_essent_consilia, 'homo est liberi arbitrii, alioquin frustra essent consilia, exhortationes, praecepta, prohibitiones, praemia et poenae', 'man has free-will: otherwise counsels, exhortations, commands, prohibitions, rewards, and punishments would be in vain').

%   ================================================================
%   a.2  Utrum liberum arbitrium sit potentia.

conclusio(st(i, 83, 2), prop(a, liberum_arbitrium, a_power)).
conclusio(st(i, 83, 2), prop(e, liberum_arbitrium, a_habit)).

ratio(st(i, 83, 2), obj(1),
      [ arbitrium_liberum_nihil_aliud_quam_liberum_iudicium - prop(a, liberum_arbitrium, a_free_judgment),
        iudicium_non_nominat_potentiam_sed_actum - prop(e, a_free_judgment, a_power) ],
      prop(e, liberum_arbitrium, a_power)).
ratio(st(i, 83, 2), obj(2),
      [ liberum_arbitrium_facultas_voluntatis_et_rationis - prop(a, liberum_arbitrium, a_faculty_of_the_will_and_reason),
        facultas_nominat_facilitatem_potestatis_per_habitum - prop(a, a_faculty_of_the_will_and_reason, a_habit),
        habitus_non_est_potentia - prop(e, a_habit, a_power) ],
      prop(e, liberum_arbitrium, a_power)).
ratio(st(i, 83, 2), obj(3),
      [ nulla_potentia_naturalis_tollitur_per_peccatum - prop(e, a_power, forfeited_through_sin),
        homo_male_utens_libero_arbitrio_perdit_ipsum - prop(a, liberum_arbitrium, forfeited_through_sin) ],
      prop(e, liberum_arbitrium, a_power)).
ratio(st(i, 83, 2), sed_contra,
      [ liberum_arbitrium_est_subiectum_gratiae - prop(a, liberum_arbitrium, the_subject_of_a_habit),
        nihil_est_subiectum_habitus_nisi_potentia - prop(a, the_subject_of_a_habit, a_power) ],
      prop(a, liberum_arbitrium, a_power)).
%   First: if free choice were a habit, it would be a natural habit,
%   since it is natural to man to have free choice; but there is no
%   natural habit in us for what comes under free choice, for what we
%   have natural habits of, we are naturally inclined to.
ratio(st(i, 83, 2), respondeo(1),
      [ si_est_habitus_oportet_quod_sit_habitus_naturalis - if(prop(a, liberum_arbitrium, a_habit), prop(a, liberum_arbitrium, a_natural_habit)),
        liberum_arbitrium_respicit_ea_quae_subsunt_libero_arbitrio - prop(a, liberum_arbitrium, regarding_what_comes_under_free_choice),
        nullus_habitus_naturalis_ad_ea_quae_subsunt_libero_arbitrio - prop(e, regarding_what_comes_under_free_choice, a_natural_habit) ],
      prop(e, liberum_arbitrium, a_habit)).
%   Secondly: habits are that by which we are well or ill disposed,
%   while free choice is indifferent to good and evil choice; and the
%   principle of an act in us is either a power or a habit.
ratio(st(i, 83, 2), respondeo(2),
      [ principium_actus_in_nobis_est_potentia_et_habitus - if(prop(e, liberum_arbitrium, a_habit), prop(a, liberum_arbitrium, a_power)),
        liberum_arbitrium_indifferenter_se_habet - prop(a, liberum_arbitrium, indifferent_to_good_and_evil_choice),
        habitus_secundum_quos_nos_habemus_bene_vel_male - prop(e, indifferent_to_good_and_evil_choice, a_habit) ],
      prop(a, liberum_arbitrium, a_power)).

%   Ad 1: it is customary for a power to be named from its act; so the
%   power which is the principle of free judgment is named from it.
solutio(st(i, 83, 2), 1, distinguo(arbitrium_liberum_nihil_aliud_quam_liberum_iudicium, sensus(secundum_quod_potentia_nominatur_nomine_actus), sensus(secundum_quod_liberum_arbitrium_nominaret_actum))).
%   Ad 2: faculty sometimes denotes a power ready for operation; and
%   Bernard takes habit not as divided against power but as a certain
%   relation to an act.
solutio(st(i, 83, 2), 2, distinguo(facultas_nominat_facilitatem_potestatis_per_habitum, sensus(secundum_quod_habitus_significat_habitudinem_quandam_ad_actum), sensus(secundum_quod_habitus_dividitur_contra_potentiam))).
%   Ad 3: man lost free choice by sin not as to natural liberty, which is
%   from coercion, but as to liberty from fault and misery.
solutio(st(i, 83, 2), 3, distinguo(homo_male_utens_libero_arbitrio_perdit_ipsum, sensus(quantum_ad_libertatem_quae_est_a_culpa_et_a_miseria), sensus(quantum_ad_libertatem_naturalem_quae_est_a_coactione))).

st_cite(arbitrium_liberum_nihil_aliud_quam_liberum_iudicium, 'arbitrium enim liberum nihil est aliud quam liberum iudicium', 'for free-will is nothing but a free judgment').
st_cite(iudicium_non_nominat_potentiam_sed_actum, 'iudicium autem non nominat potentiam, sed actum', 'but judgment denominates an act, not a power').
st_cite(liberum_arbitrium_facultas_voluntatis_et_rationis, 'liberum arbitrium dicitur esse facultas voluntatis et rationis', 'free-will is defined as "the faculty of the will and reason"').
st_cite(facultas_nominat_facilitatem_potestatis_per_habitum, 'facultas autem nominat facilitatem potestatis, quae quidem est per habitum ... Bernardus etiam dicit quod liberum arbitrium est habitus animae liber sui', 'but faculty denominates a facility of power, which is due to a habit ... moreover Bernard says (De Gratia et Lib. Arb. 1,2) that free-will is "the soul\'s habit of disposing of itself"').
st_cite(habitus_non_est_potentia, '(implicitum:) habitus non est potentia', '(implicit:) a habit is not a power').
st_cite(nulla_potentia_naturalis_tollitur_per_peccatum, 'nulla potentia naturalis tollitur per peccatum', 'no natural power is forfeited through sin').
st_cite(homo_male_utens_libero_arbitrio_perdit_ipsum, 'sed liberum arbitrium tollitur per peccatum, Augustinus enim dicit quod homo male utens libero arbitrio, et se perdit et ipsum', 'but free-will is forfeited through sin; for Augustine says that "man, by abusing free-will, loses both it and himself"').
st_cite(liberum_arbitrium_est_subiectum_gratiae, 'sed liberum arbitrium est subiectum gratiae; qua sibi assistente, bonum eligit', 'but free-will is the subject of grace, by the help of which it chooses what is good').
st_cite(nihil_est_subiectum_habitus_nisi_potentia, 'nihil est subiectum habitus, ut videtur, nisi potentia', 'nothing but a power, seemingly, is the subject of a habit').
st_cite(si_est_habitus_oportet_quod_sit_habitus_naturalis, 'si est habitus, oportet quod sit habitus naturalis, hoc enim est naturale homini, quod sit liberi arbitrii', 'if it is a habit, it must be a natural habit; for it is natural to man to have a free-will').
st_cite(liberum_arbitrium_respicit_ea_quae_subsunt_libero_arbitrio, '(implicitum:) liberum arbitrium est ad ea quae subsunt libero arbitrio', '(implicit:) free-will regards those things which come under free-will').
st_cite(nullus_habitus_naturalis_ad_ea_quae_subsunt_libero_arbitrio, 'nullus autem habitus naturalis adest nobis ad ea quae subsunt libero arbitrio, quia ad ea respectu quorum habemus habitus naturales, naturaliter inclinamur', 'but there is not natural habit in us with respect to those things which come under free-will: for we are naturally inclined to those things of which we have natural habits').
st_cite(principium_actus_in_nobis_est_potentia_et_habitus, 'principium autem actus in nobis est et potentia et habitus ... oportet ergo quod liberum arbitrium vel sit potentia, vel sit habitus, vel sit potentia cum aliquo habitu', 'now in us the principle of an act is both power and habit ... therefore free-will must be either a power or a habit, or a power with a habit').
st_cite(liberum_arbitrium_indifferenter_se_habet, 'liberum autem arbitrium indifferenter se habet ad bene eligendum vel male', 'but the free-will is indifferent to good and evil choice').
st_cite(habitus_secundum_quos_nos_habemus_bene_vel_male, 'habitus dicuntur secundum quos nos habemus ad passiones vel ad actus bene vel male, ut dicitur in II Ethic.', 'habits are defined as that "by reason of which we are well or ill disposed with regard to actions and passions" (Ethic. ii, 5)').

%   ================================================================
%   a.3  Utrum liberum arbitrium sit potentia appetitiva.

conclusio(st(i, 83, 3), prop(a, liberum_arbitrium, an_appetitive_power)).
conclusio(st(i, 83, 3), prop(e, liberum_arbitrium, a_cognitive_power)).

ratio(st(i, 83, 3), obj(1),
      [ cum_rationali_confestim_comitatur_liberum_arbitrium - prop(a, liberum_arbitrium, accompanying_the_rational_nature),
        ratio_est_potentia_cognitiva - prop(a, accompanying_the_rational_nature, a_cognitive_power) ],
      prop(a, liberum_arbitrium, a_cognitive_power)).
ratio(st(i, 83, 3), obj(2),
      [ liberum_arbitrium_dicitur_quasi_liberum_iudicium - prop(a, liberum_arbitrium, so_called_as_a_free_judgment),
        iudicare_est_actus_cognitivae_virtutis - prop(a, so_called_as_a_free_judgment, a_cognitive_power) ],
      prop(a, liberum_arbitrium, a_cognitive_power)).
ratio(st(i, 83, 3), obj(3),
      [ ad_liberum_arbitrium_praecipue_pertinet_electio - prop(a, liberum_arbitrium, whose_principal_act_is_choice),
        electio_importat_comparationem_unius_ad_alterum - prop(a, whose_principal_act_is_choice, a_cognitive_power) ],
      prop(a, liberum_arbitrium, a_cognitive_power)).
ratio(st(i, 83, 3), sed_contra,
      [ liberum_arbitrium_est_secundum_quod_eligimus - prop(a, liberum_arbitrium, that_by_which_we_choose),
        electio_est_desiderium_eorum_quae_sunt_in_nobis - prop(a, that_by_which_we_choose, an_appetitive_power) ],
      prop(a, liberum_arbitrium, an_appetitive_power)).
%   The proper act of free choice is choice; the proper object of choice
%   is what is for the end, which has the aspect of the useful good; and
%   good as such is the object of the appetite.
ratio(st(i, 83, 3), respondeo(1),
      [ proprium_liberi_arbitrii_est_electio - prop(a, liberum_arbitrium, whose_proper_act_is_choice),
        proprium_obiectum_electionis_est_bonum_utile - prop(a, whose_proper_act_is_choice, having_an_act_whose_object_is_the_useful_good),
        bonum_inquantum_huiusmodi_obiectum_appetitus - prop(a, having_an_act_whose_object_is_the_useful_good, an_appetitive_power) ],
      prop(a, liberum_arbitrium, an_appetitive_power)).
ratio(st(i, 83, 3), respondeo(2),
      [ et_sic_liberum_arbitrium_est_appetitiva_potentia - prop(a, liberum_arbitrium, an_appetitive_power),
        vis_appetitiva_non_est_cognitiva - prop(e, an_appetitive_power, a_cognitive_power) ],
      prop(e, liberum_arbitrium, a_cognitive_power)).
%   Ad 1: the appetitive powers accompany the apprehensive, and in this
%   sense Damascene speaks.
ratio(st(i, 83, 3), ad(1),
      [ potentiae_appetitivae_concomitantur_apprehensivas - prop(a, voluntas, accompanying_the_rational_nature),
        voluntas_non_est_potentia_cognitiva - prop(e, voluntas, a_cognitive_power) ],
      prop(o, accompanying_the_rational_nature, a_cognitive_power)).
%   Ad 3: the comparison implied in choice belongs to the preceding
%   counsel, which is of reason; the appetite has only a likeness of
%   comparison, as moved by the comparing power.
ratio(st(i, 83, 3), ad(3),
      [ collatio_pertinet_ad_consilium_praecedens - prop(a, liberum_arbitrium, comparing_only_as_moved_by_the_power_that_compares),
        appetitus_non_est_collativus - prop(e, comparing_only_as_moved_by_the_power_that_compares, a_cognitive_power),
        ad_quod_pertinet_electio_liberum_arbitrium - prop(a, liberum_arbitrium, whose_principal_act_is_choice) ],
      prop(o, whose_principal_act_is_choice, a_cognitive_power)).

%   Ad 1.
solutio(st(i, 83, 3), 1, nego(ratio_est_potentia_cognitiva)).
%   Ad 2: judgment concludes counsel, first by the sentence of reason,
%   secondly by the acceptance of the appetite; in this second way
%   choice itself is a judgment, from which free choice is named.
solutio(st(i, 83, 3), 2, distinguo(iudicare_est_actus_cognitivae_virtutis, sensus(de_iudicio_quod_est_sententia_rationis), sensus(de_iudicio_quod_est_acceptatio_appetitus))).
%   Ad 3.
solutio(st(i, 83, 3), 3, nego(electio_importat_comparationem_unius_ad_alterum)).

st_cite(cum_rationali_confestim_comitatur_liberum_arbitrium, 'dicit enim Damascenus quod cum rationali confestim comitatur liberum arbitrium', 'for Damascene (De Fide Orth. ii, 27) says that "free-will straightway accompanies the rational nature"').
st_cite(ratio_est_potentia_cognitiva, 'sed ratio est potentia cognitiva', 'but reason is a cognitive power').
st_cite(liberum_arbitrium_dicitur_quasi_liberum_iudicium, 'liberum arbitrium dicitur quasi liberum iudicium', 'free-will is so called as though it were a free judgment').
st_cite(iudicare_est_actus_cognitivae_virtutis, 'sed iudicare est actus cognitivae virtutis', 'but to judge is an act of a cognitive power').
st_cite(ad_liberum_arbitrium_praecipue_pertinet_electio, 'ad liberum arbitrium praecipue pertinet electio', 'the principal function of free-will is to choose').
st_cite(electio_importat_comparationem_unius_ad_alterum, 'sed electio videtur ad cognitionem pertinere, quia electio importat quandam comparationem unius ad alterum, quod est proprium cognitivae virtutis', 'but choice seems to belong to knowledge, because it implies a certain comparison of one thing to another, which belongs to the cognitive power').
st_cite(liberum_arbitrium_est_secundum_quod_eligimus, 'liberum autem arbitrium est secundum quod eligimus', 'but free-will is that by which we choose').
st_cite(electio_est_desiderium_eorum_quae_sunt_in_nobis, 'philosophus dicit, in III Ethic., quod electio est desiderium eorum quae sunt in nobis. Sed desiderium est actus appetitivae virtutis. Ergo et electio', 'the Philosopher says (Ethic. iii, 3) that choice is "the desire of those things which are in us." But desire is an act of the appetitive power: therefore choice is also').
st_cite(proprium_liberi_arbitrii_est_electio, 'proprium liberi arbitrii est electio, ex hoc enim liberi arbitrii esse dicimur, quod possumus unum recipere, alio recusato, quod est eligere', 'the proper act of free-will is choice: for we say that we have a free-will because we can take one thing while refusing another; and this is to choose').
st_cite(proprium_obiectum_electionis_est_bonum_utile, 'proprium obiectum electionis est illud quod est ad finem, hoc autem, inquantum huiusmodi, habet rationem boni quod dicitur utile', 'the proper object of choice is the means to the end: and this, as such, is in the nature of that good which is called useful').
st_cite(bonum_inquantum_huiusmodi_obiectum_appetitus, 'unde cum bonum, inquantum huiusmodi, sit obiectum appetitus, sequitur quod electio sit principaliter actus appetitivae virtutis', 'wherefore since good, as such, is the object of the appetite, it follows that choice is principally an act of the appetitive power').
st_cite(et_sic_liberum_arbitrium_est_appetitiva_potentia, 'et sic liberum arbitrium est appetitiva potentia', 'and thus free-will is an appetitive power').
st_cite(vis_appetitiva_non_est_cognitiva, '(implicitum:) vis appetitiva non est vis cognitiva', '(implicit:) an appetitive power is not a cognitive power').
st_cite(potentiae_appetitivae_concomitantur_apprehensivas, 'potentiae appetitivae concomitantur apprehensivas', 'the appetitive powers accompany the apprehensive').
st_cite(voluntas_non_est_potentia_cognitiva, '(implicitum:) voluntas, quae est appetitus intellectivus, non est potentia cognitiva', '(implicit:) the will, which is the intellectual appetite, is not a cognitive power').
st_cite(collatio_pertinet_ad_consilium_praecedens, 'ista collatio quae importatur in nomine electionis, pertinet ad consilium praecedens, quod est rationis', 'this comparison which is implied in the choice belongs to the preceding counsel, which is an act of reason').
st_cite(appetitus_non_est_collativus, 'appetitus enim, quamvis non sit collativus, tamen inquantum a vi cognitiva conferente movetur, habet quandam collationis similitudinem', 'for though the appetite does not make comparisons, yet forasmuch as it is moved by the apprehensive power which does compare, it has some likeness of comparison').
st_cite(ad_quod_pertinet_electio_liberum_arbitrium, '(implicitum:) liberum arbitrium est ad quod praecipue pertinet electio', '(implicit:) free-will is that to which choice principally belongs').

%   ================================================================
%   a.4  Utrum liberum arbitrium sit alia potentia a voluntate.

conclusio(st(i, 83, 4), prop(e, liberum_arbitrium, a_power_other_than_the_will)).

ratio(st(i, 83, 4), obj(1),
      [ aliud_est_thelesis_aliud_bulesis - prop(a, liberum_arbitrium, distinct_from_the_will_as_boulesis_from_thelesis),
        quod_distinguitur_ut_bulesis_alia_potentia - prop(a, distinct_from_the_will_as_boulesis_from_thelesis, a_power_other_than_the_will) ],
      prop(a, liberum_arbitrium, a_power_other_than_the_will)).
ratio(st(i, 83, 4), obj(2),
      [ electio_est_aliud_a_voluntate - prop(a, liberum_arbitrium, having_an_act_distinct_from_the_act_of_willing),
        quod_habet_alium_actum_est_alia_potentia - prop(a, having_an_act_distinct_from_the_act_of_willing, a_power_other_than_the_will) ],
      prop(a, liberum_arbitrium, a_power_other_than_the_will)).
ratio(st(i, 83, 4), obj(3),
      [ sicut_ex_parte_intellectus_ita_ex_parte_appetitus - if(prop(a, intellectus_agens_et_possibilis, two_powers), prop(a, liberum_arbitrium, a_power_other_than_the_will)),
        ex_parte_intellectus_duae_potentiae - prop(a, intellectus_agens_et_possibilis, two_powers) ],
      prop(a, liberum_arbitrium, a_power_other_than_the_will)).
ratio(st(i, 83, 4), sed_contra,
      [ liberum_arbitrium_nihil_aliud_quam_voluntas - prop(e, liberum_arbitrium, a_power_other_than_the_will) ],
      prop(e, liberum_arbitrium, a_power_other_than_the_will)).
%   As the intellect is to reason, so is the will to the power of choice:
%   understanding regards principles, reasoning conclusions; willing the
%   end, choosing what is for the end.  And to understand and to reason
%   belong to the same power, as to rest and to be moved.
ratio(st(i, 83, 4), respondeo,
      [ sicut_intellectus_ad_rationem_ita_voluntas_ad_vim_electivam - prop(a, liberum_arbitrium, related_to_the_will_as_reason_to_the_intellect),
        eiusdem_potentiae_est_intelligere_et_ratiocinari - prop(e, related_to_the_will_as_reason_to_the_intellect, a_power_other_than_the_will) ],
      prop(e, liberum_arbitrium, a_power_other_than_the_will)).
%   Ad 2: choice and willing are different acts, but belong to one
%   power, as also to understand and to reason.
ratio(st(i, 83, 4), ad(2),
      [ electio_et_velle_sunt_diversi_actus - prop(a, liberum_arbitrium, having_an_act_distinct_from_the_act_of_willing),
        pertinent_tamen_ad_unam_potentiam - prop(e, liberum_arbitrium, a_power_other_than_the_will) ],
      prop(o, having_an_act_distinct_from_the_act_of_willing, a_power_other_than_the_will)).
%   Ad 3: the intellect is compared to the will as moving it, so there
%   is no need to distinguish in the will an active and a passive power.
ratio(st(i, 83, 4), ad(3),
      [ intellectus_comparatur_ad_voluntatem_ut_movens - prop(a, voluntas, moved_by_the_intellect_as_by_its_mover),
        non_oportet_in_voluntate_distinguere_agens_et_possibile - prop(e, moved_by_the_intellect_as_by_its_mover, needing_an_active_and_a_passive_power_of_its_own) ],
      prop(e, voluntas, needing_an_active_and_a_passive_power_of_its_own)).

%   Ad 1: boulesis is distinguished from thelesis on account of a
%   difference not of powers but of acts.
solutio(st(i, 83, 4), 1, distinguo(aliud_est_thelesis_aliud_bulesis, sensus(propter_differentiam_actuum), sensus(propter_diversitatem_potentiarum))).
%   Ad 2: St Thomas grants that powers are known by their acts, and
%   denies the step from distinct acts to distinct powers.
solutio(st(i, 83, 4), 2, nego(quod_habet_alium_actum_est_alia_potentia)).
%   Ad 3.
solutio(st(i, 83, 4), 3, nego(sicut_ex_parte_intellectus_ita_ex_parte_appetitus)).

st_cite(aliud_est_thelesis_aliud_bulesis, 'dicit enim Damascenus, in libro II, quod aliud est thelesis, aliud vero bulesis, thelesis autem est voluntas; bulesis autem videtur arbitrium liberum', 'for Damascene says (De Fide Orth. ii, 22) that thelesis is one thing and boulesis another. But thelesis is the will, while boulesis seems to be the free-will').
st_cite(quod_distinguitur_ut_bulesis_alia_potentia, '(implicitum:) quod distinguitur a voluntate sicut bulesis a thelesi, est alia potentia a voluntate', '(implicit:) what is distinct from the will as boulesis from thelesis is a power distinct from the will').
st_cite(electio_est_aliud_a_voluntate, 'sed electio, quae est actus liberi arbitrii, est aliud a voluntate, ut dicitur in III Ethic., quia voluntas est de fine, electio autem de iis quae sunt ad finem', 'but choice, which is the act of free-will, is distinct from the act of willing, because "the act of the will regards the end, whereas choice regards the means to the end" (Ethic. iii, 2)').
st_cite(quod_habet_alium_actum_est_alia_potentia, 'potentiae cognoscuntur per actus ... (implicitum:) ergo quod habet actum alium ab ipso velle, est alia potentia a voluntate', 'powers are known by their acts ... (implicit:) therefore what has an act distinct from the act of willing is a power distinct from the will').
st_cite(sicut_ex_parte_intellectus_ita_ex_parte_appetitus, 'voluntas est appetitus intellectivus ... ergo etiam ex parte appetitus intellectivi debet esse alia potentia praeter voluntatem. Et haec non videtur esse nisi liberum arbitrium', 'the will is the intellectual appetite ... therefore, also on the part of the intellectual appetite, there must be another power besides the will. And this, seemingly, can only be free-will').
st_cite(ex_parte_intellectus_duae_potentiae, 'sed ex parte intellectus sunt duae potentiae, scilicet agens et possibilis', 'but in the intellect there are two powers, the active and the passive').
st_cite(liberum_arbitrium_nihil_aliud_quam_voluntas, 'Damascenus dicit, in III libro, quod liberum arbitrium nihil aliud est quam voluntas', 'Damascene says (De Fide Orth. iii, 14) free-will is nothing else than the will').
st_cite(sicut_intellectus_ad_rationem_ita_voluntas_ad_vim_electivam, 'unde manifestum est quod sicut se habet intellectus ad rationem, ita se habet voluntas ad vim electivam, idest ad liberum arbitrium', 'wherefore it is evident that as the intellect is to reason, so is the will to the power of choice, which is free-will').
st_cite(eiusdem_potentiae_est_intelligere_et_ratiocinari, 'ostensum est autem supra quod eiusdem potentiae est intelligere et ratiocinari, sicut eiusdem virtutis est quiescere et moveri. Unde etiam eiusdem potentiae est velle et eligere', 'but it has been shown above that it belongs to the same power both to understand and to reason, even as it belongs to the same power to be at rest and to be in movement. Wherefore it belongs also to the same power to will and to choose').
st_cite(electio_et_velle_sunt_diversi_actus, 'electio et voluntas, idest ipsum velle, sunt diversi actus', 'choice and will, that is, the act of willing, are different acts').
st_cite(pertinent_tamen_ad_unam_potentiam, 'sed tamen pertinent ad unam potentiam, sicut etiam intelligere et ratiocinari', 'yet they belong to the same power, as also to understand and to reason').
st_cite(intellectus_comparatur_ad_voluntatem_ut_movens, 'intellectus comparatur ad voluntatem ut movens', 'the intellect is compared to the will as moving the will').
st_cite(non_oportet_in_voluntate_distinguere_agens_et_possibile, 'et ideo non oportet in voluntate distinguere agens et possibile', 'and therefore there is no need to distinguish in the will an active and a passive will').
