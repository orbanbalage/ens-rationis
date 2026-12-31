/*  summa/prima_pars/q101.pl -- I q.101, the condition of the offspring
    as to knowledge.

    De conditione prolis quantum ad scientiam: children in the state of
    innocence would not have been born perfect in knowledge (a.1), nor
    with the perfect use of reason (a.2).  Texts are in
    summa/data/prima_pars/q101.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum pueri in statu innocentiae nati fuissent in scientia
%        perfecti.

conclusio(st(i, 101, 1), prop(e, puer_in_statu_innocentiae, born_with_perfect_knowledge)).

ratio(st(i, 101, 1), obj(1),
      [ adam_fuit_in_scientia_perfectus - prop(a, puer_in_statu_innocentiae, begotten_by_a_parent_perfect_in_knowledge),
        qualis_fuit_adam_tales_filios_generasset - prop(a, begotten_by_a_parent_perfect_in_knowledge, born_with_perfect_knowledge) ],
      prop(a, puer_in_statu_innocentiae, born_with_perfect_knowledge)).
%   Obj 2: ignorance is caused by sin, and ignorance is the privation of
%   knowledge: so before sin children would have had all knowledge.
ratio(st(i, 101, 1), obj(2),
      [ ignorantia_ex_peccato_causatur - prop(a, puer_in_statu_innocentiae, free_of_ignorance),
        ignorantia_est_privatio_scientiae - prop(a, free_of_ignorance, born_with_perfect_knowledge) ],
      prop(a, puer_in_statu_innocentiae, born_with_perfect_knowledge)).
ratio(st(i, 101, 1), obj(3),
      [ pueri_mox_nati_iustitiam_habuissent - prop(a, puer_in_statu_innocentiae, born_with_original_righteousness),
        ad_iustitiam_requiritur_scientia_quae_dirigit_in_agendis - prop(a, born_with_original_righteousness, born_with_perfect_knowledge) ],
      prop(a, puer_in_statu_innocentiae, born_with_perfect_knowledge)).
ratio(st(i, 101, 1), sed_contra,
      [ anima_nostra_per_naturam_est_sicut_tabula_rasa - prop(e, one_whose_soul_is_by_nature_like_a_blank_tablet, born_with_perfect_knowledge),
        eadem_animae_natura_est_modo_quae_tunc_fuisset - prop(a, puer_in_statu_innocentiae, one_whose_soul_is_by_nature_like_a_blank_tablet) ],
      prop(e, puer_in_statu_innocentiae, born_with_perfect_knowledge)).
%   Where authority is wanting we follow the condition of nature; and it
%   is natural to man to acquire knowledge through the senses, which is
%   why the soul is united to the body: it would not need the body if it
%   had knowledge from the first not acquired through the senses.  So
%   they would acquire it in time, without difficulty, by discovery or
%   learning.
ratio(st(i, 101, 1), respondeo,
      [ naturale_est_homini_ut_scientiam_per_sensus_acquirat - prop(a, puer_in_statu_innocentiae, one_whose_soul_needs_the_body_to_acquire_knowledge_through_the_senses),
        quod_non_esset_si_statim_a_principio_scientiam_haberet - prop(e, one_whose_soul_needs_the_body_to_acquire_knowledge_through_the_senses, born_with_perfect_knowledge) ],
      prop(e, puer_in_statu_innocentiae, born_with_perfect_knowledge)).
%   Ad 1: perfection of knowledge was an individual accident of the
%   first parent, as father and instructor of the whole race; in this he
%   did not beget children like himself.
ratio(st(i, 101, 1), ad(1),
      [ quantum_ad_hoc_non_generabat_filios_similes_sibi - prop(e, puer_in_statu_innocentiae, born_with_perfect_knowledge),
        adam_fuit_in_scientia_perfectus - prop(a, puer_in_statu_innocentiae, begotten_by_a_parent_perfect_in_knowledge) ],
      prop(o, begotten_by_a_parent_perfect_in_knowledge, born_with_perfect_knowledge)).
%   Ad 2: ignorance is the privation of the knowledge due at that time;
%   they would have had no ignorance, but only nescience of some things.
ratio(st(i, 101, 1), ad(2),
      [ sed_nescientia_respectu_aliquorum - prop(e, puer_in_statu_innocentiae, born_with_perfect_knowledge),
        ignorantia_in_eis_non_fuisset - prop(a, puer_in_statu_innocentiae, free_of_ignorance) ],
      prop(o, free_of_ignorance, born_with_perfect_knowledge)).
%   Ad 3: they would have had knowledge enough to direct them in deeds of
%   righteousness, by the universal principles of right, which is not
%   perfect knowledge.
ratio(st(i, 101, 1), ad(3),
      [ implicitum_pueri_non_nascerentur_perfecti_in_scientia - prop(e, puer_in_statu_innocentiae, born_with_perfect_knowledge),
        pueri_mox_nati_iustitiam_habuissent - prop(a, puer_in_statu_innocentiae, born_with_original_righteousness) ],
      prop(o, born_with_original_righteousness, born_with_perfect_knowledge)).

solutio(st(i, 101, 1), 1, nego(qualis_fuit_adam_tales_filios_generasset)).
solutio(st(i, 101, 1), 2, nego(ignorantia_est_privatio_scientiae)).
solutio(st(i, 101, 1), 3, nego(ad_iustitiam_requiritur_scientia_quae_dirigit_in_agendis)).

st_cite(adam_fuit_in_scientia_perfectus, 'sed Adam fuit in scientia perfectus, ut supra dictum est', 'but Adam was gifted with perfect knowledge').
st_cite(qualis_fuit_adam_tales_filios_generasset, 'qualis enim fuit Adam, tales filios generasset', 'for Adam would have begotten children like himself').
st_cite(ignorantia_ex_peccato_causatur, 'ignorantia ex peccato causatur, ut Beda dicit', 'ignorance is a result of sin, as Bede says').
st_cite(ignorantia_est_privatio_scientiae, 'sed ignorantia est privatio scientiae', 'but ignorance is privation of knowledge').
st_cite(pueri_mox_nati_iustitiam_habuissent, 'pueri mox nati iustitiam habuissent', 'children would have been gifted with righteousness from birth').
st_cite(ad_iustitiam_requiritur_scientia_quae_dirigit_in_agendis, 'sed ad iustitiam requiritur scientia, quae dirigit in agendis', 'but knowledge is required for righteousness, since it directs our actions').
st_cite(anima_nostra_per_naturam_est_sicut_tabula_rasa, 'anima nostra per naturam est sicut tabula rasa in qua nihil est scriptum, ut dicitur in III de anima', 'the human soul is naturally "like a blank tablet on which nothing is written," as the Philosopher says (De Anima iii, 4)').
st_cite(eadem_animae_natura_est_modo_quae_tunc_fuisset, 'sed eadem animae natura est modo, quae tunc fuisset', 'but the nature of the soul is the same now as it would have been in the state of innocence').
st_cite(naturale_est_homini_ut_scientiam_per_sensus_acquirat, 'est autem naturale homini ut scientiam per sensus acquirat, sicut supra dictum est, et ideo anima unitur corpori, quia indiget eo ad suam propriam operationem', 'now it is natural for man to acquire knowledge through the senses ... and for this reason is the soul united to the body, that it needs it for its proper operation').
st_cite(quod_non_esset_si_statim_a_principio_scientiam_haberet, 'quod non esset, si statim a principio scientiam haberet non acquisitam per sensitivas virtutes', 'and this would not be so if the soul were endowed at birth with knowledge not acquired through the sensitive powers').
st_cite(quantum_ad_hoc_non_generabat_filios_similes_sibi, 'esse perfectum in scientia fuit individuale accidens primi parentis, inquantum scilicet ipse instituebatur ut pater et instructor totius humani generis. Et ideo quantum ad hoc, non generabat filios similes sibi', 'the perfection of knowledge was an individual accident of our first parent, so far as he was established as the father and instructor of the whole human race. Therefore he begot children like himself, not in that respect').
st_cite(sed_nescientia_respectu_aliquorum, 'sed nescientia respectu aliquorum', 'but only nescience in regard to certain matters').
st_cite(ignorantia_in_eis_non_fuisset, 'ignorantia est privatio scientiae quae debet haberi pro tempore illo ... Unde ignorantia in eis non fuisset', 'ignorance is privation of knowledge due at some particular time ... Hence, no ignorance would have been in them').
st_cite(implicitum_pueri_non_nascerentur_perfecti_in_scientia, '(implicitum:) pueri habuissent sufficientem scientiam ad dirigendum eos in operibus iustitiae, non tamen perfecti in scientia nascerentur', '(implicit:) children would have had sufficient knowledge to direct them to deeds of righteousness, yet would not have been born with perfect knowledge').

%   ================================================================
%   a.2  Utrum pueri mox nati habuissent perfectum usum rationis.

conclusio(st(i, 101, 2), prop(e, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason)).

ratio(st(i, 101, 2), obj(1),
      [ pueri_perfectum_usum_rationis_non_habent_quod_anima_per_corpus_aggravatur - prop(a, free_of_the_burden_of_a_corruptible_body, having_at_birth_the_perfect_use_of_reason),
        corpus_quod_corrumpitur_aggravat_animam - prop(a, puer_in_statu_innocentiae, free_of_the_burden_of_a_corruptible_body) ],
      prop(a, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason)).
%   Obj 2: some other animals at birth have the use of their natural
%   skill, as the lamb flees the wolf; much more man.
ratio(st(i, 101, 2), obj(2),
      [ agnus_statim_fugit_lupum - prop(a, animal_nobilius, having_at_birth_the_perfect_use_of_reason),
        implicitum_homo_est_animal_nobilius - prop(a, puer_in_statu_innocentiae, animal_nobilius) ],
      prop(a, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason)).
ratio(st(i, 101, 2), sed_contra,
      [ natura_procedit_ab_imperfecto_ad_perfectum_in_omnibus_generatis - prop(e, begotten_by_generation, having_at_birth_the_perfect_use_of_reason),
        implicitum_pueri_per_generationem_producti - prop(a, puer_in_statu_innocentiae, begotten_by_generation) ],
      prop(e, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason)).
%   The use of reason depends on the use of the sensitive powers, which
%   are in bodily organs; in children these are hindered by the excessive
%   humidity of the brain.  (Yet they would have had a more perfect use
%   than now, in what belongs to them in that state.)
ratio(st(i, 101, 2), respondeo,
      [ usus_rationis_dependet_ex_usu_virium_sensitivarum - prop(e, one_whose_interior_sensitive_powers_are_hindered, having_at_birth_the_perfect_use_of_reason),
        in_pueris_est_impedimentum_harum_virium_propter_humiditatem_cerebri - prop(a, puer_in_statu_innocentiae, one_whose_interior_sensitive_powers_are_hindered) ],
      prop(e, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason)).
%   Ad 1: the burden of the corruptible body is added, hindering reason
%   even in what belongs to man at every age; the hindrance of infancy
%   remains without it.
ratio(st(i, 101, 2), ad(1),
      [ aggravatio_additur_ex_corruptione_corporis - prop(e, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason),
        corpus_quod_corrumpitur_aggravat_animam - prop(a, puer_in_statu_innocentiae, free_of_the_burden_of_a_corruptible_body) ],
      prop(o, free_of_the_burden_of_a_corruptible_body, having_at_birth_the_perfect_use_of_reason)).
%   Ad 2: even other animals have not so perfect a use of natural skill
%   at first, and in man there is the special hindrance of the humidity
%   of the brain.
ratio(st(i, 101, 2), ad(2),
      [ in_homine_est_speciale_impedimentum_propter_abundantiam_humiditatis_cerebri - prop(e, puer_in_statu_innocentiae, having_at_birth_the_perfect_use_of_reason),
        implicitum_homo_est_animal_nobilius - prop(a, puer_in_statu_innocentiae, animal_nobilius) ],
      prop(o, animal_nobilius, having_at_birth_the_perfect_use_of_reason)).

solutio(st(i, 101, 2), 1, nego(pueri_perfectum_usum_rationis_non_habent_quod_anima_per_corpus_aggravatur)).
solutio(st(i, 101, 2), 2, nego(agnus_statim_fugit_lupum)).

st_cite(pueri_perfectum_usum_rationis_non_habent_quod_anima_per_corpus_aggravatur, 'nunc enim pueri perfectum usum rationis non habent propter hoc, quod anima per corpus aggravatur', 'for that children have not perfect use of reason in our present state, is due to the soul being weighed down by the body').
st_cite(corpus_quod_corrumpitur_aggravat_animam, 'hoc autem tunc non erat, quia, ut dicitur Sap. IX, corpus quod corrumpitur, aggravat animam', 'which was not the case in paradise, because, as it is written, "The corruptible body is a load upon the soul" (Wis. 9:15)').
st_cite(agnus_statim_fugit_lupum, 'quaedam alia animalia mox nata habent naturalis industriae usum, sicut agnus statim fugit lupum', 'some animals at birth have the use of their natural powers, as the lamb at once flees from the wolf').
st_cite(implicitum_homo_est_animal_nobilius, '(implicitum:) homo est nobilior aliis animalibus', '(implicit:) man is nobler than the other animals').
st_cite(natura_procedit_ab_imperfecto_ad_perfectum_in_omnibus_generatis, 'natura procedit ab imperfecto ad perfectum in omnibus generatis', 'in all things produced by generation nature proceeds from the imperfect to the perfect').
st_cite(implicitum_pueri_per_generationem_producti, '(implicitum:) pueri in statu innocentiae per generationem producti fuissent', '(implicit:) children in the state of innocence would have been produced by generation').
st_cite(usus_rationis_dependet_ex_usu_virium_sensitivarum, 'usus rationis dependet quodammodo ex usu virium sensitivarum, unde ligato sensu, et impeditis interioribus viribus sensitivis, homo perfectum usum rationis non habet', 'the use of reason depends in a certain manner on the use of the sensitive powers; wherefore, while the senses are tired and the interior sensitive powers hampered, man has not the perfect use of reason').
st_cite(in_pueris_est_impedimentum_harum_virium_propter_humiditatem_cerebri, 'in pueris autem est impedimentum harum virium, propter nimiam humiditatem cerebri', 'now children are hindered in the use of these powers on account of the humidity of the brain').
st_cite(aggravatio_additur_ex_corruptione_corporis, 'aggravatio additur ex corruptione corporis in hoc, quod usus rationis impeditur quantum ad ea etiam quae pertinent ad hominem secundum quamcumque aetatem', 'the corruptible body is a load upon the soul, because it hinders the use of reason even in those matters which belong to man at all ages').
st_cite(in_homine_est_speciale_impedimentum_propter_abundantiam_humiditatis_cerebri, 'etiam alia animalia non habent ita perfectum usum industriae naturalis statim a principio, sicut postea ... Et tamen in homine est speciale impedimentum propter abundantiam humiditatis cerebri', 'even other animals have not at birth such a perfect use of their natural powers as they have later on ... Moreover a special impediment exists in man from the humidity of the brain').
