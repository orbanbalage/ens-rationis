/*  summa/prima_pars/q098.pl -- I q.98, the preservation of the species.

    De his quae pertinent ad conservationem speciei: in the state of
    innocence there would have been generation, for the multiplication
    of the human race (a.1), and by coition, without the deformity of
    immoderate concupiscence (a.2).  Texts are in
    summa/data/prima_pars/q098.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum in statu innocentiae fuisset generatio.

conclusio(st(i, 98, 1), prop(a, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).

ratio(st(i, 98, 1), obj(1),
      [ generationi_corruptio_est_contraria - prop(a, begetting_offspring_for_the_multiplication_of_the_human_race, subject_to_corruption),
        in_statu_innocentiae_non_fuisset_corruptio - prop(e, homo_in_statu_innocentiae, subject_to_corruption) ],
      prop(e, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).
ratio(st(i, 98, 1), obj(2),
      [ in_individuis_quae_in_perpetuum_durant_generatio_non_invenitur - prop(e, living_for_ever, begetting_offspring_for_the_multiplication_of_the_human_race),
        homo_in_perpetuum_absque_morte_vixisset - prop(a, homo_in_statu_innocentiae, living_for_ever) ],
      prop(e, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).
ratio(st(i, 98, 1), obj(3),
      [ multiplicatis_dominis_necesse_est_fieri_possessionum_divisionem - if(prop(a, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race), prop(a, homo_in_statu_innocentiae, requiring_a_division_of_possessions)),
        divisio_dominii_contraria_iuri_naturali - prop(e, homo_in_statu_innocentiae, requiring_a_division_of_possessions) ],
      prop(e, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).
ratio(st(i, 98, 1), sed_contra,
      [ crescite_et_multiplicamini - prop(a, homo_in_statu_innocentiae, commanded_to_increase_and_multiply),
        multiplicatio_absque_nova_generatione_fieri_non_potuisset - prop(a, commanded_to_increase_and_multiply, begetting_offspring_for_the_multiplication_of_the_human_race) ],
      prop(a, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).
%   Man is midway between corruptible and incorruptible creatures.
%   Generation belongs to him on the part of the body, naturally
%   corruptible.
ratio(st(i, 98, 1), respondeo(1),
      [ corpus_naturaliter_corruptibile - prop(a, homo_in_statu_innocentiae, having_a_body_naturally_corruptible),
        homini_ex_parte_corporis_competit_generatio - prop(a, having_a_body_naturally_corruptible, begetting_offspring_for_the_multiplication_of_the_human_race) ],
      prop(a, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).
%   On the part of the incorruptible soul, the multitude of individuals
%   is intended by the Author of nature, who alone creates human souls;
%   so He established generation for the multiplication of the race.
ratio(st(i, 98, 1), respondeo(2),
      [ anima_eius_est_naturaliter_incorruptibilis - prop(a, homo_in_statu_innocentiae, one_whose_individuals_are_directly_intended_by_the_author_of_nature),
        ad_multiplicationem_humani_generis_generationem_statuit - prop(a, one_whose_individuals_are_directly_intended_by_the_author_of_nature, begetting_offspring_for_the_multiplication_of_the_human_race) ],
      prop(a, homo_in_statu_innocentiae, begetting_offspring_for_the_multiplication_of_the_human_race)).
%   Ad 3: in that state men's wills would have been so ordered that they
%   would have used in common, without danger of strife, the things they
%   were masters of.
ratio(st(i, 98, 1), ad(3),
      [ absque_omni_periculo_discordiae_communiter_usi_fuissent - prop(a, homo_in_statu_innocentiae, one_who_would_use_things_in_common_without_strife) ],
      prop(a, homo_in_statu_innocentiae, one_who_would_use_things_in_common_without_strife)).

solutio(st(i, 98, 1), 1, distinguo(in_statu_innocentiae_non_fuisset_corruptio, sensus(quantum_ad_praeservationem_corporis_per_animam), sensus(quantum_ad_corpus_quantum_erat_de_se))).
solutio(st(i, 98, 1), 2, distinguo(in_individuis_quae_in_perpetuum_durant_generatio_non_invenitur, sensus(de_generatione_propter_conservationem_speciei), sensus(de_generatione_propter_multiplicationem_individuorum))).
solutio(st(i, 98, 1), 3, nego(multiplicatis_dominis_necesse_est_fieri_possessionum_divisionem)).

st_cite(generationi_corruptio_est_contraria, 'generationi enim corruptio est contraria, ut dicitur in V Physic. Contraria autem sunt circa idem', 'for, as stated in Phys. v, 5, "corruption is contrary to generation." But contraries affect the same subject').
st_cite(in_statu_innocentiae_non_fuisset_corruptio, 'in statu autem innocentiae non fuisset corruptio', 'also there would have been no corruption in the state of innocence').
st_cite(in_individuis_quae_in_perpetuum_durant_generatio_non_invenitur, 'generatio ordinatur ad hoc quod conservetur in specie quod secundum individuum conservari non potest, unde et in illis individuis quae in perpetuum durant, generatio non invenitur', 'the object of generation is the preservation in the species of that which is corruptible in the individual. Wherefore there is no generation in those individual things which last for ever').
st_cite(homo_in_perpetuum_absque_morte_vixisset, 'sed in statu innocentiae homo in perpetuum absque morte vixisset', 'but in the state of innocence man would have lived for ever').
st_cite(multiplicatis_dominis_necesse_est_fieri_possessionum_divisionem, 'sed multiplicatis dominis, necesse est fieri possessionum divisionem, ad evitandam confusionem dominii', 'but the multiplication of masters requires the division of property, to avoid confusion of mastership').
st_cite(divisio_dominii_contraria_iuri_naturali, 'quod videtur esse contrarium iuri naturali, secundum quod omnia sunt communia, ut Isidorus dicit', 'this is against the natural law, according to which all things are in common, as Isidore says (Etym. v, 4)').
st_cite(crescite_et_multiplicamini, 'dicitur Gen. I, crescite et multiplicamini, et replete terram', 'it is written (Gn. 1:28): "Increase and multiply, and fill the earth."').
st_cite(multiplicatio_absque_nova_generatione_fieri_non_potuisset, 'huiusmodi autem multiplicatio absque nova generatione fieri non potuisset, cum duo tantum fuerint primitus instituti', 'but this increase could not come about save by generation, since the original number of mankind was two only').
st_cite(corpus_naturaliter_corruptibile, 'nam anima eius est naturaliter incorruptibilis, corpus vero naturaliter corruptibile', 'his soul being naturally incorruptible, while his body is naturally corruptible').
st_cite(homini_ex_parte_corporis_competit_generatio, 'sic igitur homini ex parte corporis, quod corruptibile est secundum naturam suam, competit generatio', 'hence it belongs to man to beget offspring, on the part of the naturally corruptible body').
st_cite(anima_eius_est_naturaliter_incorruptibilis, 'ex parte vero animae, quae incorruptibilis est, competit ei quod multitudo individuorum sit per se intenta a natura, vel potius a naturae auctore, qui solus est humanarum animarum creator', 'but on the part of the soul, which is incorruptible, it is fitting that the multitude of individuals should be the direct purpose of nature, or rather of the Author of nature, Who alone is the Creator of the human soul').
st_cite(ad_multiplicationem_humani_generis_generationem_statuit, 'et ideo, ad multiplicationem humani generis, generationem in humano genere statuit, etiam in statu innocentiae', 'wherefore, to provide for the multiplication of the human race, He established the begetting of offspring even in the state of innocence').
st_cite(absque_omni_periculo_discordiae_communiter_usi_fuissent, 'sed in statu innocentiae fuissent voluntates hominum sic ordinatae, quod absque omni periculo discordiae communiter usi fuissent, secundum quod unicuique eorum competeret, rebus quae eorum dominio subdebantur', 'in the state of innocence, however, the will of men would have been so ordered that without any danger of strife they would have used in common, according to each one''s need, those things of which they were masters').

%   ================================================================
%   a.2  Utrum in statu innocentiae fuisset generatio per coitum.

conclusio(st(i, 98, 2), prop(a, homo_in_statu_innocentiae, begetting_by_coition)).
conclusio(st(i, 98, 2), prop(e, homo_in_statu_innocentiae, subject_to_the_deformity_of_immoderate_concupiscence)).

ratio(st(i, 98, 2), obj(1),
      [ primus_homo_erat_in_paradiso_sicut_angelus_quidam - prop(a, homo_in_statu_innocentiae, like_an_angel),
        neque_nubent_neque_nubentur - prop(e, like_an_angel, begetting_by_coition) ],
      prop(e, homo_in_statu_innocentiae, begetting_by_coition)).
ratio(st(i, 98, 2), obj(2),
      [ fuissent_in_paradiso_carnaliter_coniuncti - if(prop(a, homo_in_statu_innocentiae, begetting_by_coition), prop(a, homo_in_statu_innocentiae, one_who_had_intercourse_in_paradise)),
        quod_patet_esse_falsum_secundum_scripturam - prop(e, homo_in_statu_innocentiae, one_who_had_intercourse_in_paradise) ],
      prop(e, homo_in_statu_innocentiae, begetting_by_coition)).
ratio(st(i, 98, 2), obj(3),
      [ in_coniunctione_carnali_maxime_efficitur_homo_similis_bestiis - prop(a, begetting_by_coition, made_like_the_beasts),
        bestiis_homo_comparatur_propter_peccatum - prop(e, homo_in_statu_innocentiae, made_like_the_beasts) ],
      prop(e, homo_in_statu_innocentiae, begetting_by_coition)).
ratio(st(i, 98, 2), obj(4),
      [ per_coitum_corrumpitur_integritas_virginalis - prop(a, begetting_by_coition, one_in_whom_virginal_integrity_is_corrupted),
        in_statu_innocentiae_nulla_fuisset_corruptio - prop(e, homo_in_statu_innocentiae, one_in_whom_virginal_integrity_is_corrupted) ],
      prop(e, homo_in_statu_innocentiae, begetting_by_coition)).
ratio(st(i, 98, 2), sed_contra,
      [ deus_ante_peccatum_masculum_et_feminam_fecit - prop(a, homo_in_statu_innocentiae, made_male_and_female_before_sin),
        nihil_est_frustra_in_operibus_dei - prop(a, made_male_and_female_before_sin, begetting_by_coition) ],
      prop(a, homo_in_statu_innocentiae, begetting_by_coition)).
%   What is natural to man is neither taken away nor given by sin; and
%   by his animal life, which he had before sin, it is natural to man to
%   beget by coition, as to the other perfect animals.
ratio(st(i, 98, 2), respondeo(1),
      [ homini_secundum_animalem_vitam_quam_ante_peccatum_habebat - prop(a, homo_in_statu_innocentiae, having_an_animal_life),
        naturale_est_generare_per_coitum - prop(a, having_an_animal_life, begetting_by_coition) ],
      prop(a, homo_in_statu_innocentiae, begetting_by_coition)).
%   The deformity of immoderate concupiscence would not have been in the
%   state of innocence, when the lower powers were wholly subject to
%   reason.
ratio(st(i, 98, 2), respondeo(2),
      [ inferiores_vires_omnino_rationi_subdebantur - prop(a, homo_in_statu_innocentiae, having_the_lower_appetite_wholly_subject_to_reason),
        deformitas_immoderatae_concupiscentiae_non_fuisset - prop(e, having_the_lower_appetite_wholly_subject_to_reason, subject_to_the_deformity_of_immoderate_concupiscence) ],
      prop(e, homo_in_statu_innocentiae, subject_to_the_deformity_of_immoderate_concupiscence)).
%   Ad 2: our first parents did not come together in paradise because
%   they were cast out soon after the woman was formed, or because they
%   awaited the divine command as to the time.
ratio(st(i, 98, 2), ad(2),
      [ expectabatur_divina_auctoritas_ad_determinatum_tempus_commixtionis - prop(a, homo_in_statu_innocentiae, one_who_awaited_the_divine_command_as_to_the_time_of_union) ],
      prop(a, homo_in_statu_innocentiae, one_who_awaited_the_divine_command_as_to_the_time_of_union)).
%   Ad 4: in that state intercourse would have been without prejudice to
%   virginal integrity.
ratio(st(i, 98, 2), ad(4),
      [ nulla_corruptione_integritatis_infunderetur_gremio_maritus_uxoris - prop(o, begetting_by_coition, one_in_whom_virginal_integrity_is_corrupted) ],
      prop(o, begetting_by_coition, one_in_whom_virginal_integrity_is_corrupted)).

solutio(st(i, 98, 2), 1, distinguo(primus_homo_erat_in_paradiso_sicut_angelus_quidam, sensus(per_spiritualem_mentem), sensus(secundum_vitam_animalem_quantum_ad_corpus))).
solutio(st(i, 98, 2), 2, nego(fuissent_in_paradiso_carnaliter_coniuncti)).
solutio(st(i, 98, 2), 3, distinguo(in_coniunctione_carnali_maxime_efficitur_homo_similis_bestiis, sensus(inquantum_fervorem_concupiscentiae_ratione_moderari_non_potest), sensus(in_statu_in_quo_nihil_fuisset_quod_ratione_non_moderaretur))).
solutio(st(i, 98, 2), 4, nego(per_coitum_corrumpitur_integritas_virginalis)).

st_cite(primus_homo_erat_in_paradiso_sicut_angelus_quidam, 'ut Damascenus dicit, primus homo erat in Paradiso terrestri sicut Angelus quidam', 'as Damascene says (De Fide Orth. ii, 11; iv, 25), the first man in the terrestrial Paradise was "like an angel."').
st_cite(neque_nubent_neque_nubentur, 'sed in futuro resurrectionis statu, quando erunt homines Angelis similes, neque nubent neque nubentur', 'but in the future state of the resurrection, when men will be like the angels, "they shall neither marry nor be married,"').
st_cite(fuissent_in_paradiso_carnaliter_coniuncti, 'primi homines in perfecta aetate conditi fuerunt. Si igitur in eis ante peccatum generatio fuisset per coitum, fuissent etiam in Paradiso carnaliter coniuncti', 'our first parents were created at the age of perfect development. Therefore, if generation by coition had existed before sin, they would have had intercourse while still in paradise').
st_cite(quod_patet_esse_falsum_secundum_scripturam, 'quod patet esse falsum, secundum Scripturam', 'which was not the case according to Scripture (Gn. 4:1)').
st_cite(in_coniunctione_carnali_maxime_efficitur_homo_similis_bestiis, 'in coniunctione carnali maxime efficitur homo similis bestiis, propter vehementiam delectationis', 'in carnal intercourse, more than at any other time, man becomes like the beasts, on account of the vehement delight which he takes therein').
st_cite(bestiis_homo_comparatur_propter_peccatum, 'sed bestiis homo comparatur propter peccatum', 'but man is compared to beasts by reason of sin').
st_cite(per_coitum_corrumpitur_integritas_virginalis, 'sed per coitum corrumpitur integritas virginalis', 'but virginal integrity is corrupted by intercourse').
st_cite(in_statu_innocentiae_nulla_fuisset_corruptio, 'in statu innocentiae nulla fuisset corruptio', 'in the state of innocence there would have been no corruption').
st_cite(deus_ante_peccatum_masculum_et_feminam_fecit, 'Deus ante peccatum masculum et feminam fecit, ut dicitur Gen. I et II', 'God made man and woman before sin (Gn. 1,2)').
st_cite(nihil_est_frustra_in_operibus_dei, 'nihil autem est frustra in operibus Dei. Ergo etiam si homo non peccasset, fuisset coitus, ad quem distinctio sexuum ordinatur', 'but nothing is void in God''s works. Therefore, even if man had not sinned, there would have been such intercourse, to which the distinction of sex is ordained').
st_cite(homini_secundum_animalem_vitam_quam_ante_peccatum_habebat, 'manifestum est autem quod homini, secundum animalem vitam, quam etiam ante peccatum habebat', 'now it is clear that ... by reason of his animal life, which he possessed even before sin').
st_cite(naturale_est_generare_per_coitum, 'naturale est generare per coitum, sicut et ceteris animalibus perfectis', 'generation by coition is natural to man ... just as it is natural to other perfect animals').
st_cite(inferiores_vires_omnino_rationi_subdebantur, 'quando inferiores vires omnino rationi subdebantur', 'when the lower powers were entirely subject to reason').
st_cite(deformitas_immoderatae_concupiscentiae_non_fuisset, 'aliud autem quod considerari potest, est quaedam deformitas immoderatae concupiscentiae. Quae in statu innocentiae non fuisset', 'the second thing to be observed is a certain deformity of excessive concupiscence, which in the state of innocence would not have existed').
st_cite(expectabatur_divina_auctoritas_ad_determinatum_tempus_commixtionis, 'ideo primi parentes in Paradiso non coierunt, quia, formata muliere, post modicum propter peccatum de Paradiso eiecti sunt, vel quia expectabatur divina auctoritas ad determinatum tempus commixtionis', 'our first parents did not come together in paradise, because on account of sin they were ejected from paradise shortly after the creation of the woman; or because, having received the general Divine command relative to generation, they awaited the special command relative to time').
st_cite(nulla_corruptione_integritatis_infunderetur_gremio_maritus_uxoris, 'in illo statu nulla corruptione integritatis infunderetur gremio maritus uxoris', 'in that state "intercourse would have been without prejudice to virginal integrity').
