/*  summa/prima_pars/q100.pl -- I q.100, the condition of the offspring
    as to righteousness.

    De conditione prolis generandae quantum ad iustitiam: children in
    the state of innocence would have been born with original
    righteousness (a.1), but not confirmed in it (a.2).  Texts are in
    summa/data/prima_pars/q100.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homines fuissent cum iustitia nati.

conclusio(st(i, 100, 1), prop(a, puer_in_statu_innocentiae, born_with_original_righteousness)).

ratio(st(i, 100, 1), obj(1),
      [ generaret_filios_sine_peccato_sed_non_paternae_iustitiae_haeredes - prop(e, puer_in_statu_innocentiae, born_with_original_righteousness) ],
      prop(e, puer_in_statu_innocentiae, born_with_original_righteousness)).
%   Obj 2: righteousness is by grace, and grace is not transfused from
%   the parents but infused by God alone.
ratio(st(i, 100, 1), obj(2),
      [ iustitia_per_gratiam_ergo_gratia_a_parentibus_transfusa - if(prop(a, puer_in_statu_innocentiae, born_with_original_righteousness), prop(a, puer_in_statu_innocentiae, having_grace_transfused_from_the_parents)),
        gratia_non_transfunditur_sed_a_solo_deo_infunditur - prop(e, puer_in_statu_innocentiae, having_grace_transfused_from_the_parents) ],
      prop(o, puer_in_statu_innocentiae, born_with_original_righteousness)).
%   Obj 3: righteousness is in the soul, and the soul is not transmitted
%   from the parents.
ratio(st(i, 100, 1), obj(3),
      [ iustitia_in_anima_ergo_anima_ex_traduce - if(prop(a, puer_in_statu_innocentiae, born_with_original_righteousness), prop(a, puer_in_statu_innocentiae, having_a_soul_transmitted_from_the_parents)),
        anima_non_est_ex_traduce - prop(e, puer_in_statu_innocentiae, having_a_soul_transmitted_from_the_parents) ],
      prop(o, puer_in_statu_innocentiae, born_with_original_righteousness)).
ratio(st(i, 100, 1), sed_contra,
      [ simul_cum_rationalem_haberent_animam_iusti_essent - prop(a, puer_in_statu_innocentiae, born_with_original_righteousness) ],
      prop(a, puer_in_statu_innocentiae, born_with_original_righteousness)).
%   Man begets his like in species, and in the accidents that follow the
%   nature of the species children resemble their parents; and original
%   righteousness was such an accident, a gift given by God to the whole
%   nature.
ratio(st(i, 100, 1), respondeo(1),
      [ in_accidentibus_quae_consequuntur_naturam_speciei_filii_parentibus_similentur - prop(a, puer_in_statu_innocentiae, resembling_his_parents_in_the_accidents_of_the_nature_of_the_species),
        iustitia_originalis_fuit_accidens_naturae_speciei - prop(a, resembling_his_parents_in_the_accidents_of_the_nature_of_the_species, born_with_original_righteousness) ],
      prop(a, puer_in_statu_innocentiae, born_with_original_righteousness)).
%   The sign: opposites are of one genus, and original sin, opposed to
%   original righteousness, is called the sin of nature.
ratio(st(i, 100, 1), respondeo(2),
      [ peccatum_originale_quod_opponitur_illi_iustitiae_dicitur_peccatum_naturae - prop(a, iustitia_originalis, opposed_to_a_sin_of_nature),
        opposita_sunt_unius_generis_ergo_iustitia_originalis_naturae - prop(a, opposed_to_a_sin_of_nature, an_accident_of_the_nature_of_the_species) ],
      prop(a, iustitia_originalis, an_accident_of_the_nature_of_the_species)).
%   Ad 2: the grace would not have been transfused by the semen, but
%   conferred as soon as the child had a rational soul.
ratio(st(i, 100, 1), ad(2),
      [ gratia_fuisset_collata_homini_statim_cum_habuisset_animam_rationalem - prop(a, puer_in_statu_innocentiae, receiving_grace_from_god_as_soon_as_he_has_a_rational_soul) ],
      prop(a, puer_in_statu_innocentiae, receiving_grace_from_god_as_soon_as_he_has_a_rational_soul)).
%   Ad 3: likewise the rational soul, which is not transmitted, is
%   infused by God as soon as the body is disposed.
ratio(st(i, 100, 1), ad(3),
      [ statim_cum_corpus_est_dispositum_infunditur_a_deo_anima_rationalis - prop(a, puer_in_statu_innocentiae, one_whose_rational_soul_god_infuses_as_soon_as_the_body_is_disposed) ],
      prop(a, puer_in_statu_innocentiae, one_whose_rational_soul_god_infuses_as_soon_as_the_body_is_disposed)).

solutio(st(i, 100, 1), 1, distinguo(generaret_filios_sine_peccato_sed_non_paternae_iustitiae_haeredes, sensus(quantum_ad_executionem_actus_iustitiae), sensus(quantum_ad_habitum_iustitiae))).
solutio(st(i, 100, 1), 2, nego(iustitia_per_gratiam_ergo_gratia_a_parentibus_transfusa)).
solutio(st(i, 100, 1), 3, nego(iustitia_in_anima_ergo_anima_ex_traduce)).

st_cite(generaret_filios_sine_peccato_sed_non_paternae_iustitiae_haeredes, 'dicit enim Hugo de sancto Victore quod primus homo ante peccatum generaret quidem filios sine peccato, sed non paternae iustitiae haeredes', 'for Hugh of St. Victor says (De Sacram. i): "Before sin the first man would have begotten children sinless; but not heirs to their father''s righteousness."').
st_cite(iustitia_per_gratiam_ergo_gratia_a_parentibus_transfusa, 'iustitia est per gratiam, ut apostolus dicit ad Rom. V', 'righteousness is effected by grace, as the Apostle says (Rm. 5:16,21)').
st_cite(gratia_non_transfunditur_sed_a_solo_deo_infunditur, 'sed gratia non transfunditur, quia sic esset naturalis; sed a solo Deo infunditur', 'now grace is not transfused from one to another, for thus it would be natural; but is infused by God alone').
st_cite(iustitia_in_anima_ergo_anima_ex_traduce, 'iustitia in anima est', 'righteousness is in the soul').
st_cite(anima_non_est_ex_traduce, 'sed anima non est ex traduce', 'but the soul is not transmitted from the parent').
st_cite(simul_cum_rationalem_haberent_animam_iusti_essent, 'Anselmus dicit, in libro de conceptu Virg., quod simul cum rationalem haberent animam, iusti essent quos generaret homo, si non peccaret', 'Anselm says (De Concep. Virg. x): "As long as man did not sin, he would have begotten children endowed with righteousness together with the rational soul."').
st_cite(in_accidentibus_quae_consequuntur_naturam_speciei_filii_parentibus_similentur, 'naturaliter homo generat sibi simile secundum speciem. Unde quaecumque accidentia consequuntur naturam speciei, in his necesse est quod filii parentibus similentur, nisi sit error in operatione naturae, qui in statu innocentiae non fuisset', 'man naturally begets a specific likeness to himself. Hence whatever accidental qualities result from the nature of the species, must be alike in parent and child, unless nature fails in its operation, which would not have occurred in the state of innocence').
st_cite(iustitia_originalis_fuit_accidens_naturae_speciei, 'iustitia autem originalis, in qua primus homo conditus fuit, fuit accidens naturae speciei, non quasi ex principiis speciei causatum, sed sicut quoddam donum divinitus datum toti naturae', 'now original righteousness, in which the first man was created, was an accident pertaining to the nature of the species, not as caused by the principles of the species, but as a gift conferred by God on the entire human nature').
st_cite(peccatum_originale_quod_opponitur_illi_iustitiae_dicitur_peccatum_naturae, 'peccatum autem originale, quod opponitur illi iustitiae, dicitur esse peccatum naturae; unde traducitur a parente in posteros', 'and original sin, which is opposed to original righteousness, is called the sin of nature, wherefore it is transmitted from the parent to the offspring').
st_cite(opposita_sunt_unius_generis_ergo_iustitia_originalis_naturae, 'et hoc apparet, quia opposita sunt unius generis', 'this is clear from the fact that opposites are of the same genus').
st_cite(gratia_fuisset_collata_homini_statim_cum_habuisset_animam_rationalem, 'non tamen fuisset propter hoc gratia naturalis, quia non fuisset transfusa per virtutem seminis, sed fuisset collata homini statim cum habuisset animam rationalem', 'this grace, however, would not have been natural, for it would not have been transfused by virtue of the semen; but would have been conferred on man immediately on his receiving a rational soul').
st_cite(statim_cum_corpus_est_dispositum_infunditur_a_deo_anima_rationalis, 'sicut etiam statim cum corpus est dispositum infunditur a Deo anima rationalis, quae tamen non est ex traduce', 'in the same way the rational soul, which is not transmitted by the parent, is infused by God as soon as the human body is apt to receive it').

%   ================================================================
%   a.2  Utrum pueri in statu innocentiae nati fuissent in iustitia
%        confirmati.

conclusio(st(i, 100, 2), prop(e, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).

%   Obj 1: Gregory, Adam unfallen "would not have begotten children of
%   hell"; and (tacitly) whoever is no child of hell is confirmed.
ratio(st(i, 100, 2), obj(1),
      [ nequaquam_ex_se_filios_gehennae_generaret - prop(a, puer_in_statu_innocentiae, one_who_would_not_become_a_child_of_hell),
        implicitum_qui_filius_gehennae_non_fit_in_iustitia_confirmatus_nascitur - prop(a, one_who_would_not_become_a_child_of_hell, born_confirmed_in_righteousness) ],
      prop(a, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).
ratio(st(i, 100, 2), obj(2),
      [ ita_confirmarentur_cum_omni_propagine_sua_ut_ultra_peccare_non_possent - prop(a, puer_in_statu_innocentiae, born_confirmed_in_righteousness) ],
      prop(a, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).
%   Obj 3: good is stronger than evil; as the first sin brought the
%   necessity of sin to those born of him, so perseverance would have
%   brought the necessity of keeping righteousness.
ratio(st(i, 100, 2), obj(3),
      [ bonum_est_potentius_quam_malum - prop(a, descended_from_a_first_parent_who_persevered_in_righteousness, born_confirmed_in_righteousness),
        implicitum_pueri_descenderent_a_primo_parente_qui_in_iustitia_perstitisset - prop(a, puer_in_statu_innocentiae, descended_from_a_first_parent_who_persevered_in_righteousness) ],
      prop(a, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).
%   Obj 4: as the angel adhering to God was confirmed, so man resisting
%   temptation; and he would have begotten others like himself.
ratio(st(i, 100, 2), obj(4),
      [ similiter_homo_si_tentationi_restitisset_confirmatus_fuisset - prop(a, puer_in_statu_innocentiae, begotten_by_a_parent_confirmed_in_righteousness),
        qualis_ipse_fuit_tales_alios_generasset - prop(a, begotten_by_a_parent_confirmed_in_righteousness, born_confirmed_in_righteousness) ],
      prop(a, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).
%   Sed contra: Augustine implies that, had our first parents not
%   sinned, some of their race could have done evil.
ratio(st(i, 100, 2), sed_contra,
      [ implicitum_confirmatus_in_iustitia_peccare_non_potest - prop(a, born_confirmed_in_righteousness, unable_to_sin),
        aliqui_ex_eorum_stirpe_potuissent_iniquitatem_committere - prop(e, puer_in_statu_innocentiae, unable_to_sin) ],
      prop(e, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).
%   Children at birth would have had no more perfection than their
%   parents at the time of begetting, and these were not confirmed.
ratio(st(i, 100, 2), respondeo(1),
      [ parentes_quandiu_generassent_non_fuissent_confirmati_in_iustitia - prop(a, puer_in_statu_innocentiae, begotten_by_parents_not_confirmed_in_righteousness),
        pueri_non_habuissent_plus_perfectionis_quam_eorum_parentes - prop(e, begotten_by_parents_not_confirmed_in_righteousness, born_confirmed_in_righteousness) ],
      prop(e, puer_in_statu_innocentiae, born_confirmed_in_righteousness)).
%   Why the parents, while begetting, were not confirmed: the rational
%   creature is confirmed by the open vision of God (by the common law,
%   save a special privilege, as of the Virgin Mother of God); and once
%   Adam saw God in His essence his animal life, in which alone is
%   generation, would have ceased.
ratio(st(i, 100, 2), respondeo(2),
      [ creatura_rationalis_in_iustitia_confirmatur_per_apertam_dei_visionem - prop(a, confirmed_in_righteousness_by_the_common_law, seeing_god_in_his_essence),
        animalis_vita_cessaret_in_qua_sola_generationis_usus_fuisset - prop(e, begetting_children, seeing_god_in_his_essence) ],
      prop(e, begetting_children, confirmed_in_righteousness_by_the_common_law)).
%   Ad 1: if they did not become children of hell, it would be by divine
%   providence keeping them from sin, not by confirmation.
ratio(st(i, 100, 2), ad(1),
      [ non_esset_quia_essent_in_iustitia_confirmati_sed_propter_divinam_providentiam - prop(o, one_who_would_not_become_a_child_of_hell, born_confirmed_in_righteousness) ],
      prop(o, one_who_would_not_become_a_child_of_hell, born_confirmed_in_righteousness)).
%   Ad 3: the necessity of sinning the descendants incur is not such that
%   they cannot return to righteousness; so neither would the necessity
%   of not sinning have been such that they could not sin at all.
ratio(st(i, 100, 2), ad(3),
      [ nec_necessitatem_non_peccandi_transmisisset_ad_posteros - prop(e, puer_in_statu_innocentiae, born_confirmed_in_righteousness),
        implicitum_pueri_descenderent_a_primo_parente_qui_in_iustitia_perstitisset - prop(a, puer_in_statu_innocentiae, descended_from_a_first_parent_who_persevered_in_righteousness) ],
      prop(o, descended_from_a_first_parent_who_persevered_in_righteousness, born_confirmed_in_righteousness)).
%   Ad 4: there is no likeness of man and angel, for man's free choice is
%   changeable before and after choice, the angel's not.
ratio(st(i, 100, 2), ad(4),
      [ homo_habet_liberum_arbitrium_vertibile_et_ante_electionem_et_post - prop(o, puer_in_statu_innocentiae, begotten_by_a_parent_confirmed_in_righteousness) ],
      prop(o, puer_in_statu_innocentiae, begotten_by_a_parent_confirmed_in_righteousness)).

solutio(st(i, 100, 2), 1, nego(implicitum_qui_filius_gehennae_non_fit_in_iustitia_confirmatus_nascitur)).
solutio(st(i, 100, 2), 2, nego(ita_confirmarentur_cum_omni_propagine_sua_ut_ultra_peccare_non_possent)).
solutio(st(i, 100, 2), 3, nego(bonum_est_potentius_quam_malum)).
solutio(st(i, 100, 2), 4, nego(similiter_homo_si_tentationi_restitisset_confirmatus_fuisset)).

st_cite(nequaquam_ex_se_filios_gehennae_generaret, 'si parentem primum nulla putredo peccati corrumperet, nequaquam ex se filios Gehennae generaret', 'if no sinful corruption had infected our first parent, he would not have begotten "children of hell"').
st_cite(implicitum_qui_filius_gehennae_non_fit_in_iustitia_confirmatus_nascitur, '(implicitum:) qui filius Gehennae non fit, in iustitia confirmatus nascitur', '(implicit:) whoever does not become a child of hell is born confirmed in righteousness').
st_cite(ita_confirmarentur_cum_omni_propagine_sua_ut_ultra_peccare_non_possent, 'Anselmus dicit, in libro cur Deus homo, quod si primi parentes sic vixissent ut tentati non peccassent, ita confirmarentur cum omni propagine sua, ut ultra peccare non possent', 'Anselm says (Cur Deus Homo i, 18): "If our first parents had lived so as not to yield to temptation, they would have been confirmed in grace, so that with their offspring they would have been unable to sin any more."').
st_cite(bonum_est_potentius_quam_malum, 'bonum est potentius quam malum. Sed propter peccatum primi hominis consecuta est necessitas peccandi in his qui nascuntur ex eo', 'good is stronger than evil. But by the sin of the first man there resulted, in those born of him, the necessity of sin').
st_cite(implicitum_pueri_descenderent_a_primo_parente_qui_in_iustitia_perstitisset, '(implicitum:) si primus homo in iustitia perstitisset, pueri ab eo descenderent', '(implicit:) if the first man had persevered in righteousness, the children would have descended from him').
st_cite(similiter_homo_si_tentationi_restitisset_confirmatus_fuisset, 'Angelus adhaerens Deo aliis peccantibus, statim est in iustitia confirmatus, ut ulterius peccare non posset. Ergo similiter et homo, si tentationi restitisset, confirmatus fuisset', 'the angels who remained faithful to God, while the others sinned, were at once confirmed in grace, so as to be unable henceforth to sin. In like manner, therefore, man would have been confirmed in grace if he had persevered').
st_cite(qualis_ipse_fuit_tales_alios_generasset, 'sed qualis ipse fuit, tales alios generasset', 'but he would have begotten children like himself').
st_cite(implicitum_confirmatus_in_iustitia_peccare_non_potest, '(implicitum:) qui in iustitia confirmatus est, peccare non potest', '(implicit:) whoever is confirmed in righteousness is unable to sin').
st_cite(aliqui_ex_eorum_stirpe_potuissent_iniquitatem_committere, 'ex quo datur intelligi quod, etiam si primi homines non peccassent, aliqui ex eorum stirpe potuissent iniquitatem committere', 'from which words we gather that even if our first parents had not sinned, any of their descendants might have done evil').
st_cite(parentes_quandiu_generassent_non_fuissent_confirmati_in_iustitia, 'parentes autem, quandiu generassent, non fuissent confirmati in iustitia', 'now the parents, as long as they begot children, would not have been confirmed in righteousness').
st_cite(pueri_non_habuissent_plus_perfectionis_quam_eorum_parentes, 'manifestum est enim quod pueri in sua nativitate non habuissent plus perfectionis quam eorum parentes in statu generationis', 'for it is clear that at their birth they would not have had greater perfection than their parents at the time of begetting').
st_cite(creatura_rationalis_in_iustitia_confirmatur_per_apertam_dei_visionem, 'ex hoc enim creatura rationalis in iustitia confirmatur, quod efficitur beata per apertam Dei visionem ... Et hoc dico secundum legem communem', 'for the rational creature is confirmed in righteousness through the beatitude given by the clear vision of God ... I say this according to the general law').
st_cite(animalis_vita_cessaret_in_qua_sola_generationis_usus_fuisset, 'quam cito autem Adam ad illam beatitudinem pervenisset quod Deum per essentiam videret, efficeretur spiritualis et mente et corpore, et animalis vita cessaret, in qua sola generationis usus fuisset', 'and as soon as Adam had attained to that happy state of seeing God in His Essence, he would have become spiritual in soul and body; and his animal life would have ceased, wherein alone there is generation').
st_cite(non_esset_quia_essent_in_iustitia_confirmati_sed_propter_divinam_providentiam, 'vel, si filii Gehennae non fierent per peccatum, hoc non esset propter hoc, quia essent in iustitia confirmati; sed propter divinam providentiam, per quam a peccato conservarentur immunes', 'if, however, they did not become "children of hell" by falling into sin, this would not have been owing to their being confirmed in righteousness, but to Divine Providence preserving them free from sin').
st_cite(nec_necessitatem_non_peccandi_transmisisset_ad_posteros, 'unde nec ita necessitatem non peccandi transmisisset ad posteros, quod omnino peccare non possent, quod est tantum in beatis', 'wherefore neither would the parents have transmitted to their descendants the necessity of not sinning, which is only in the blessed').
st_cite(homo_habet_liberum_arbitrium_vertibile_et_ante_electionem_et_post, 'non est simile de homine et Angelo. Nam homo habet liberum arbitrium vertibile et ante electionem et post, non autem Angelus', 'there is no comparison between man and the angels; for man''s free-will is changeable, both before and after choice; whereas the angel''s is not changeable').
