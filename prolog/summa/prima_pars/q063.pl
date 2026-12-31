/*  summa/prima_pars/q063.pl -- I q.63, De malo angelorum quantum ad
    culpam: the arguments of the nine articles.

    An angel, like every rational creature considered in its nature, can
    sin, since its will has rectitude only as ruled by the divine will
    (a.1).  The first sin of the angels could only be pride, and then envy
    (a.2).  The devil desired to be as God, not by equality but by
    likeness, seeking final beatitude by his own power (a.3).  No demon is
    evil by nature (a.4).  The devil was not evil in the first instant of
    his creation (a.5), but sinned at once after it, the more probable
    opinion (a.6).  The highest of the angels who sinned was, more
    probably, the highest of all (a.7); his sin induced the others to sin
    (a.8); and more angels stood firm than fell (a.9).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum malum culpae possit esse in Angelis.

%   Considered in its nature alone: not to be able to sin is a gift of
%   grace, not of the condition of nature.
conclusio(st(i, 63, 1), prop(a, angel, able_to_sin)).

ratio(st(i, 63, 1), obj(1),
      [ malum_nisi_in_potentia - prop(a, able_to_sin, being_in_potency),
        formae_subsistentes_non_in_potentia - prop(e, angel, being_in_potency) ],
      prop(e, angel, able_to_sin)).
ratio(st(i, 63, 1), obj(2),
      [ ergo_neque_in_angelis_malum - if(prop(e, heavenly_body, able_to_have_evil), prop(e, angel, able_to_sin)),
        in_corporibus_caelestibus_non_malum - prop(e, heavenly_body, able_to_have_evil) ],
      prop(e, angel, able_to_sin)).
ratio(st(i, 63, 1), obj(3),
      [ naturaliter_moventur_dilectione_in_deum - prop(a, angel, turning_to_god_naturally),
        naturale_semper_inest - prop(a, turning_to_god_naturally, always_moved_by_love_towards_god),
        diligendo_deum_non_peccant - prop(e, always_moved_by_love_towards_god, able_to_sin) ],
      prop(e, angel, able_to_sin)).
ratio(st(i, 63, 1), obj(4),
      [ non_appetunt_nisi_vere_bonum - prop(a, angel, desiring_only_what_is_truly_good),
        nullus_appetendo_vere_bonum_peccat - prop(e, desiring_only_what_is_truly_good, able_to_sin) ],
      prop(e, angel, able_to_sin)).
ratio(st(i, 63, 1), sed_contra,
      [ in_angelis_reperit_pravitatem - prop(a, angel, of_a_nature_in_which_god_found_wickedness),
        ubi_pravitas_ibi_posse_peccare - prop(a, of_a_nature_in_which_god_found_wickedness, able_to_sin) ],
      prop(a, angel, able_to_sin)).
%   Only an act whose rule is the very power of the agent cannot fail of
%   rectitude; the divine will alone is the rule of its act; every created
%   will has rectitude only as ruled by the divine will.
ratio(st(i, 63, 1), respondeo,
      [ voluntas_creaturae_regulatur_a_divina - prop(a, angel, having_a_will_whose_rule_is_not_itself),
        si_rectitudo_ab_alia_regula - prop(a, having_a_will_whose_rule_is_not_itself, able_to_sin) ],
      prop(a, angel, able_to_sin)).
%   Ad 2: above natural action the angel has the action of free choice.
ratio(st(i, 63, 1), ad(2),
      [ supra_actionem_naturalem_liberum_arbitrium - prop(a, angel, having_an_action_of_free_choice_above_natural_action),
        secundum_quam_contingit_malum - prop(a, having_an_action_of_free_choice_above_natural_action, able_to_sin) ],
      prop(a, angel, able_to_sin)).
%   Ad 4: the angel sinned by choosing a thing good in itself, its own
%   good, without order to the rule of the divine will.
ratio(st(i, 63, 1), ad(4),
      [ angelus_peccavit_convertendo_se_ad_proprium_bonum - prop(a, angelus_peccans, turning_to_its_own_good_without_order_to_the_rule_of_the_divine_will) ],
      prop(a, angelus_peccans, turning_to_its_own_good_without_order_to_the_rule_of_the_divine_will)).

%   Ad 1: no potency to natural being, but potency in the intellective
%   part to turn to this or that.
solutio(st(i, 63, 1), 1, distinguo(formae_subsistentes_non_in_potentia, sensus(quantum_ad_esse_naturale), sensus(quantum_ad_partem_intellectivam_ut_convertantur_in_hoc_vel_in_illud))).
%   Ad 2: the heavenly bodies have only natural operation; the angels
%   have free choice besides; so the consequence is denied, granting that
%   the angels are higher.
solutio(st(i, 63, 1), 2, nego(ergo_neque_in_angelis_malum)).
%   Ad 3: natural as to God the principle of natural being; as to God the
%   object of supernatural beatitude it is of gratuitous love, from which
%   the angel could turn away by sinning.
solutio(st(i, 63, 1), 3, distinguo(naturaliter_moventur_dilectione_in_deum, sensus(inquantum_deus_est_principium_naturalis_esse), sensus(secundum_quod_deus_est_obiectum_beatitudinis_supernaturalis))).
%   Ad 4: no sin on the part of the thing chosen, but on the part of a
%   choice that lacks its due order.
solutio(st(i, 63, 1), 4, distinguo(nullus_appetendo_vere_bonum_peccat, sensus(ex_parte_rei_electae), sensus(ex_parte_electionis_quae_non_habet_debitum_ordinem))).

st_cite(malum_nisi_in_potentia, 'malum non potest esse nisi in his quae sunt in potentia, ut dicitur in IX Metaphys., subiectum enim privationis est ens in potentia', 'there can be no evil except in things which are in potentiality, as is said by the Philosopher (Metaph. ix, text. 19), because the subject of privation is a being in potentiality').
st_cite(formae_subsistentes_non_in_potentia, 'sed Angeli, cum sint formae subsistentes, non habent esse in potentia; ergo in eis non potest esse malum', 'but the angels have not being in potentiality, since they are subsisting forms; therefore there can be no evil in them').
st_cite(ergo_neque_in_angelis_malum, 'Angeli sunt digniores quam corpora caelestia; ... ergo neque in Angelis', 'the angels are higher than the heavenly bodies; ... therefore neither can there be in the angels').
st_cite(in_corporibus_caelestibus_non_malum, 'sed in corporibus caelestibus non potest esse malum, ut philosophi dicunt', 'but philosophers say that there cannot be evil in the heavenly bodies').
st_cite(naturaliter_moventur_dilectione_in_deum, 'sed naturale est Angelis quod moveantur motu dilectionis in Deum', 'but it is natural for the angels to be moved by the movement of love towards God').
st_cite(naturale_semper_inest, 'id quod est naturale, semper inest; ... ergo hoc ab eis removeri non potest', 'what is natural to a thing is always in it; ... therefore such love cannot be withdrawn from them').
st_cite(diligendo_deum_non_peccant, 'sed diligendo Deum non peccant; ergo Angeli peccare non possunt', 'but in loving God they do not sin; consequently the angels cannot sin').
st_cite(non_appetunt_nisi_vere_bonum, 'appetitus non est nisi boni, vel apparentis boni; sed in Angelis non potest esse apparens bonum, quod non sit verum bonum, quia in eis vel omnino error esse non potest, vel saltem non potest praecedere culpam; ergo Angeli non possunt appetere nisi id quod est vere bonum', 'desire is only of what is good or apparently good; now for the angels there can be no apparent good which is not a true good; because in them either there can be no error at all, or at least not before guilt; therefore the angels can desire only what is truly good').
st_cite(nullus_appetendo_vere_bonum_peccat, 'sed nullus, appetendo id quod est vere bonum, peccat; ergo Angelus appetendo non peccat', 'but no one sins by desiring what is truly good; consequently the angel does not sin by desire').
st_cite(in_angelis_reperit_pravitatem, 'dicitur Iob IV, in Angelis suis reperit pravitatem', 'it is said (Job 4:18): In His angels He found wickedness').
st_cite(ubi_pravitas_ibi_posse_peccare, '(implicitum:) in quibus pravitas reperitur, ea peccare possunt', '(implicit:) those in whom wickedness is found can sin').
st_cite(voluntas_creaturae_regulatur_a_divina, 'omnis autem voluntas cuiuslibet creaturae rectitudinem in suo actu non habet, nisi secundum quod regulatur a voluntate divina, ad quam pertinet ultimus finis', 'but every created will has rectitude of act so far only as it is regulated according to the Divine will, to which the last end is to be referred').
st_cite(si_rectitudo_ab_alia_regula, 'si rectitudo incisionis sit ab alia regula, contingit incisionem esse rectam et non rectam; ... in qualibet autem voluntate creaturae potest esse peccatum, secundum conditionem suae naturae', 'if the rightness of engraving be judged by another rule, then the engraving may be right or faulty; ... whereas there can be sin in the will of every creature; considering the condition of its nature').
st_cite(supra_actionem_naturalem_liberum_arbitrium, 'sed supra actionem naturalem in Angelis est actio liberi arbitrii', 'but besides their natural action there is the action of free-will in the angels').
st_cite(secundum_quam_contingit_malum, 'secundum quam contingit in eis esse malum', 'by reason of which evil may be in them').
st_cite(angelus_peccavit_convertendo_se_ad_proprium_bonum, 'et hoc modo Angelus peccavit, convertendo se per liberum arbitrium ad proprium bonum, absque ordine ad regulam divinae voluntatis', 'in this way the angel sinned, by seeking his own good, from his own free-will, insubordinately to the rule of the Divine will').

%   ================================================================
%   a.2  Utrum in Angelis possit esse solum peccatum superbiae et
%        invidiae.

conclusio(st(i, 63, 2), prop(e, daemones, able_to_have_by_affection_sins_other_than_pride_and_envy)).
conclusio(st(i, 63, 2), prop(a, angelus_peccans, sinning_first_by_pride)).
conclusio(st(i, 63, 2), prop(a, daemones, incurring_the_guilt_of_all_sins)).

ratio(st(i, 63, 2), obj(1),
      [ daemones_delectantur_obscenitatibus - prop(a, daemones, delighting_in_the_obscenities_of_carnal_sins),
        in_quem_cadit_delectatio_cadit_peccatum - prop(a, delighting_in_the_obscenities_of_carnal_sins, able_to_have_carnal_sins_by_affection),
        peccata_carnalia_alia_a_superbia - prop(a, able_to_have_carnal_sins_by_affection, able_to_have_by_affection_sins_other_than_pride_and_envy) ],
      prop(a, daemones, able_to_have_by_affection_sins_other_than_pride_and_envy)).
ratio(st(i, 63, 2), obj(2),
      [ spiritui_conveniunt_peccata_spiritualia - prop(a, daemones, able_to_have_every_spiritual_sin_by_affection),
        acedia_avaritia_ira_spiritualia - prop(a, able_to_have_every_spiritual_sin_by_affection, able_to_have_by_affection_sins_other_than_pride_and_envy) ],
      prop(a, daemones, able_to_have_by_affection_sins_other_than_pride_and_envy)).
ratio(st(i, 63, 2), obj(3),
      [ si_superbia_et_invidia_in_angelis - prop(a, daemones, able_to_have_pride_and_envy),
        posita_causa_ponitur_effectus - prop(a, able_to_have_pride_and_envy, able_to_have_the_vices_born_of_pride_and_envy),
        pari_ratione_alia_vitia - prop(a, able_to_have_the_vices_born_of_pride_and_envy, able_to_have_by_affection_sins_other_than_pride_and_envy) ],
      prop(a, daemones, able_to_have_by_affection_sins_other_than_pride_and_envy)).
%   The sed contra speaks of the devil; Thomas takes it for the demons.
ratio(st(i, 63, 2), sed_contra,
      [ diabolus_non_fornicator_sed_superbus - prop(a, daemones, having_by_affection_only_pride_and_envy),
        sola_superbia_et_invidia - prop(e, having_by_affection_only_pride_and_envy, able_to_have_by_affection_sins_other_than_pride_and_envy) ],
      prop(e, daemones, able_to_have_by_affection_sins_other_than_pride_and_envy)).
%   By affection only those sins can be in the bad angels to which a
%   spiritual nature can be affected; in spiritual goods there is no sin
%   except by not keeping the rule of the superior, which is pride, and
%   consequently envy.
ratio(st(i, 63, 2), respondeo,
      [ illa_solum_peccata_ad_quae_spiritualis_natura - prop(a, daemones, able_to_have_by_affection_only_sins_a_spiritual_nature_can_be_affected_to),
        in_spiritualibus_non_nisi_superbia_et_invidia - prop(e, able_to_have_by_affection_only_sins_a_spiritual_nature_can_be_affected_to, able_to_have_by_affection_sins_other_than_pride_and_envy) ],
      prop(e, daemones, able_to_have_by_affection_sins_other_than_pride_and_envy)).
ratio(st(i, 63, 2), respondeo(2),
      [ affectus_ad_spiritualia_non_servata_regula - prop(a, angelus_peccans, sinning_first_by_not_keeping_the_rule_of_the_superior_in_spiritual_goods),
        hoc_est_peccatum_superbiae - prop(a, sinning_first_by_not_keeping_the_rule_of_the_superior_in_spiritual_goods, sinning_first_by_pride) ],
      prop(a, angelus_peccans, sinning_first_by_pride)).
ratio(st(i, 63, 2), respondeo(3),
      [ dum_homines_ad_omnia_peccata_inducunt - prop(a, daemones, leading_men_to_all_sins),
        omnium_peccatorum_reatum_incurrunt - prop(a, leading_men_to_all_sins, incurring_the_guilt_of_all_sins) ],
      prop(a, daemones, incurring_the_guilt_of_all_sins)).
%   Ad 3: under pride and envy, as they are in the demons, all the sins
%   derived from them are comprised.
ratio(st(i, 63, 2), ad(3),
      [ sub_superbia_et_invidia_comprehenduntur - prop(e, able_to_have_the_vices_born_of_pride_and_envy, able_to_have_by_affection_sins_other_than_pride_and_envy) ],
      prop(e, able_to_have_the_vices_born_of_pride_and_envy, able_to_have_by_affection_sins_other_than_pride_and_envy)).

%   Ad 1: they delight in men's sins through envy, as hindrances of man's
%   good, not as themselves affected to carnal pleasures.
solutio(st(i, 63, 2), 1, distinguo(daemones_delectantur_obscenitatibus, sensus(ex_invidia_inquantum_sunt_impedimenta_humani_boni), sensus(quasi_ipsi_afficiantur_ad_delectationes_carnales))).
%   Ad 2: avarice properly so called, anger and sloth are not purely
%   spiritual sins; only pride and envy are.
solutio(st(i, 63, 2), 2, distinguo(acedia_avaritia_ira_spiritualia, sensus(de_peccatis_quae_large_spiritualia_dicuntur), sensus(de_peccatis_pure_spiritualibus))).
%   Ad 3: the derived sins are comprised under pride and envy.
solutio(st(i, 63, 2), 3, nego(pari_ratione_alia_vitia)).

st_cite(daemones_delectantur_obscenitatibus, 'sed Daemones delectantur etiam in obscenitatibus carnalium peccatorum, ut Augustinus dicit, II de Civ. Dei', 'but the demons delight even in the obscenities of carnal sins; as Augustine says (De Civ. Dei xiv, 3)').
st_cite(in_quem_cadit_delectatio_cadit_peccatum, 'in quemcumque enim cadit delectatio alicuius peccati, potest cadere peccatum illud', 'because whosoever can delight in any kind of sin, can fall into the sin itself').
st_cite(peccata_carnalia_alia_a_superbia, 'ergo in Daemonibus etiam peccata carnalia possunt esse', 'therefore there can also be carnal sins in the demons').
st_cite(spiritui_conveniunt_peccata_spiritualia, 'sed spiritui conveniunt peccata spiritualia, sicut et carni peccata carnalia', 'but spiritual sins are concerned with the spirit, just as carnal sins are with the flesh').
st_cite(acedia_avaritia_ira_spiritualia, 'sicut superbia et invidia sunt peccata spiritualia, ita acedia et avaritia et ira; ... ergo non solum superbia et invidia in Angelis esse possunt, sed etiam acedia et avaritia', 'as pride and envy are spiritual sins, so are sloth, avarice, and anger; ... therefore not only can there be pride and envy in the angels; but likewise sloth and avarice').
st_cite(si_superbia_et_invidia_in_angelis, 'si ergo superbia et invidia in Angelis esse possunt', 'if, therefore, there can be pride and envy in the angels').
st_cite(posita_causa_ponitur_effectus, 'secundum Gregorium, in moralibus, ex superbia nascuntur plura vitia, et similiter ex invidia; posita autem causa, ponitur effectus', 'according to Gregory (Moral. xxxi), many vices spring from pride; and in like manner from envy; but, if the cause is granted, the effect follows').
st_cite(pari_ratione_alia_vitia, 'pari ratione et alia vitia in eis esse possunt', 'for the same reason there can likewise be other vices in them').
st_cite(diabolus_non_fornicator_sed_superbus, 'Augustinus dicit, XIV libro de Civ. Dei, quod Diabolus non est fornicator aut ebriosus, neque aliquid huiusmodi, est tamen superbus et invidus', 'Augustine says (De Civ. Dei xiv, 3) that the devil is not a fornicator nor a drunkard, nor anything of the like sort; yet he is proud and envious').
st_cite(sola_superbia_et_invidia, '(implicitum:) quod solum superbiae et invidiae affectum habet, alia peccata secundum affectum non habet', '(implicit:) what has only the affection of pride and envy has no other sins by affection').
st_cite(illa_solum_peccata_ad_quae_spiritualis_natura, 'secundum affectum vero illa solum peccata in malis Angelis esse possunt, ad quae contingit affici spiritualem naturam', 'but as to affection only those sins can be in the demons which can belong to a spiritual nature').
st_cite(in_spiritualibus_non_nisi_superbia_et_invidia, 'in spiritualibus autem bonis non potest esse peccatum dum aliquis ad ea afficitur, nisi per hoc quod in tali affectu superioris regula non servatur; et hoc est peccatum superbiae ... sed consequenter potuit in eis esse etiam invidia', 'but there can be no sin when anyone is incited to good of the spiritual order; unless in such affection the rule of the superior be not kept; such is precisely the sin of pride ... yet, as a consequence, it was possible for envy also to be in them').
st_cite(affectus_ad_spiritualia_non_servata_regula, 'spiritualem autem naturam affici non contingit ad bona quae sunt propria corpori, sed ad ea quae in rebus spiritualibus inveniri possunt; ... nisi per hoc quod in tali affectu superioris regula non servatur', 'now a spiritual nature cannot be affected by such pleasures as appertain to bodies, but only by such as are in keeping with spiritual things; ... unless in such affection the rule of the superior be not kept').
st_cite(hoc_est_peccatum_superbiae, 'et hoc est peccatum superbiae, non subdi superiori in eo quo debet; unde peccatum primum Angeli non potest esse aliud quam superbia', 'such is precisely the sin of pride, not to be subject to a superior when subjection is due; consequently the first sin of the angel can be none other than pride').
st_cite(dum_homines_ad_omnia_peccata_inducunt, 'secundum reatum quidem omnia peccata in Daemonibus esse contingit, quia dum homines ad omnia peccata inducunt', 'as to guilt, all sins are in the demons; since by leading men to sin').
st_cite(omnium_peccatorum_reatum_incurrunt, 'omnium peccatorum reatum incurrunt', 'they incur the guilt of all sins').
st_cite(sub_superbia_et_invidia_comprehenduntur, 'sub invidia et superbia, prout in Daemonibus ponuntur, comprehenduntur omnia peccata quae ab illis derivantur', 'under envy and pride, as found in the demons, are comprised all other sins derived from them').

%   ================================================================
%   a.3  Utrum Diabolus appetierit esse ut Deus.

conclusio(st(i, 63, 3), prop(a, diabolus, desiring_to_be_as_god)).
conclusio(st(i, 63, 3), prop(e, diabolus, desiring_to_be_equal_to_god)).
conclusio(st(i, 63, 3), prop(a, diabolus, sinning_by_desiring_to_be_as_god)).
conclusio(st(i, 63, 3), prop(a, diabolus, desiring_to_have_final_beatitude_by_his_own_power)).
conclusio(st(i, 63, 3), prop(a, diabolus, desiring_dominion_over_others)).

ratio(st(i, 63, 3), obj(1),
      [ quod_non_cadit_in_apprehensione - prop(a, desiring_to_be_as_god, apprehending_a_creature_equal_to_god),
        aequalem_deo_implicat_contradictionem - prop(e, diabolus, apprehending_a_creature_equal_to_god) ],
      prop(e, diabolus, desiring_to_be_as_god)).
ratio(st(i, 63, 3), obj(2),
      [ si_appetiit_per_similitudinem - prop(a, diabolus, desiring_to_be_like_god),
        finis_naturae_absque_peccato - prop(e, desiring_to_be_like_god, sinning_by_desiring_to_be_as_god) ],
      prop(e, diabolus, sinning_by_desiring_to_be_as_god)).
ratio(st(i, 63, 3), obj(3),
      [ in_maiori_plenitudine_sapientiae - prop(a, diabolus, created_with_fuller_wisdom_than_man),
        nullus_nisi_amens - prop(e, created_with_fuller_wisdom_than_man, desiring_to_be_as_god) ],
      prop(e, diabolus, desiring_to_be_as_god)).
ratio(st(i, 63, 3), sed_contra,
      [ ero_similis_altissimo - prop(a, diabolus, desiring_to_be_as_god) ],
      prop(a, diabolus, desiring_to_be_as_god)).
%   Not by equality: he knew it impossible by natural knowledge, and no
%   habit or passion bound his mind.
ratio(st(i, 63, 3), respondeo,
      [ scivit_hoc_esse_impossibile - prop(a, diabolus, knowing_by_natural_knowledge_that_equality_with_god_is_impossible),
        nec_habitus_vel_passio_ligans - prop(e, knowing_by_natural_knowledge_that_equality_with_god_is_impossible, desiring_to_be_equal_to_god) ],
      prop(e, diabolus, desiring_to_be_equal_to_god)).
%   And it would be against natural desire: what is in a lower degree of
%   nature cannot desire a higher degree, for it would cease to be.
ratio(st(i, 63, 3), respondeo(2),
      [ deus_excedit_angelum_secundum_gradum_naturae - prop(a, diabolus, exceeded_by_god_in_degree_of_nature),
        inferior_non_appetit_gradum_superioris - prop(e, exceeded_by_god_in_degree_of_nature, desiring_to_be_equal_to_god) ],
      prop(e, diabolus, desiring_to_be_equal_to_god)).
%   He desired likeness to God in what he is not apt by nature to be
%   likened in, and in such desire there is sin.
ratio(st(i, 63, 3), respondeo(3),
      [ hoc_modo_diabolus_appetiit - prop(a, diabolus, desiring_likeness_to_god_in_that_in_which_it_is_not_apt_to_be_likened),
        in_quo_appetitu_esset_peccatum - prop(a, desiring_likeness_to_god_in_that_in_which_it_is_not_apt_to_be_likened, sinning_by_desiring_to_be_as_god) ],
      prop(a, diabolus, sinning_by_desiring_to_be_as_god)).
%   Either way he sought final beatitude by his own power, which is
%   proper to God; so he desired to be as God.
ratio(st(i, 63, 3), respondeo(4),
      [ secundum_utrumque_per_suam_virtutem - prop(a, diabolus, desiring_to_have_final_beatitude_by_his_own_power) ],
      prop(a, diabolus, desiring_to_have_final_beatitude_by_his_own_power)).
ratio(st(i, 63, 3), respondeo(5),
      [ secundum_utrumque_per_suam_virtutem - prop(a, diabolus, desiring_to_have_final_beatitude_by_his_own_power),
        quod_est_proprium_dei - prop(a, desiring_to_have_final_beatitude_by_his_own_power, desiring_to_be_as_god) ],
      prop(a, diabolus, desiring_to_be_as_god)).
%   Since what is of itself is the cause of what is by another, he sought
%   dominion over others.
ratio(st(i, 63, 3), respondeo(6),
      [ secundum_utrumque_per_suam_virtutem - prop(a, diabolus, desiring_to_have_final_beatitude_by_his_own_power),
        appetiit_principatum_super_alia - prop(a, desiring_to_have_final_beatitude_by_his_own_power, desiring_dominion_over_others) ],
      prop(a, diabolus, desiring_dominion_over_others)).

%   "Et per hoc patet responsio ad omnia obiecta": the objections take
%   "as God" for equality, or likeness for the likeness that is the end
%   of nature.
solutio(st(i, 63, 3), 1, distinguo(quod_non_cadit_in_apprehensione, sensus(de_esse_ut_deus_per_aequiparantiam), sensus(de_esse_ut_deus_per_similitudinem))).
solutio(st(i, 63, 3), 2, distinguo(finis_naturae_absque_peccato, sensus(quantum_ad_id_in_quo_natus_est_deo_assimilari_debito_ordine), sensus(quantum_ad_id_in_quo_non_natus_est_assimilari))).
solutio(st(i, 63, 3), 3, distinguo(nullus_nisi_amens, sensus(de_esse_ut_deus_per_aequiparantiam), sensus(de_esse_ut_deus_per_similitudinem))).

st_cite(quod_non_cadit_in_apprehensione, 'illud enim quod non cadit in apprehensione, non cadit in appetitu, cum bonum apprehensum moveat appetitum', 'for what does not fall under apprehension, does not fall under desire; because the good which is apprehended moves the appetite').
st_cite(aequalem_deo_implicat_contradictionem, 'sed creaturam aliquam esse aequalem Deo, non cadit in apprehensione, implicat enim contradictionem, quia necesse est finitum esse infinitum, si aequatur infinito', 'but for any creature to be God\'s equal does not fall under apprehension, because it implies a contradiction; for if the finite equals the infinite, then it would itself be infinite').
st_cite(si_appetiit_per_similitudinem, 'si ergo Angelus appetiit esse ut Deus, non per aequalitatem, sed per similitudinem', 'if, therefore, the angel desired to be as God, not by equality, but by likeness').
st_cite(finis_naturae_absque_peccato, 'illud quod est finis naturae, absque peccato appeti potest; sed assimilari Deo est finis in quem tendit naturaliter quaelibet creatura', 'the natural end can always be desired without sin; but to be likened unto God is the end to which every creature naturally tends').
st_cite(in_maiori_plenitudine_sapientiae, 'Angelus in maiori plenitudine sapientiae conditus est quam homo', 'the angel was created with greater fulness of wisdom than man').
st_cite(nullus_nisi_amens, 'sed nullus homo, nisi omnino amens, eligit esse aequalis Angelo, nedum Deo, quia electio non est nisi possibilium, de quibus est consilium; ergo multo minus peccavit Angelus appetendo esse ut Deus', 'but no man, save a fool, ever makes choice of being the equal of an angel, still less of God; because choice regards only things which are possible, regarding which one takes deliberation; therefore much less did the angel sin by desiring to be as God').
st_cite(ero_similis_altissimo, 'dicitur Isaiae XIV, ex persona Diaboli, ascendam in caelum, et ero similis altissimo; et Augustinus dicit ... quod elatione inflatus, voluit dici Deus', 'it is said, in the person of the devil (Is. 14:13,14), I will ascend into heaven... I will be like the Most High; and Augustine (De Qu. Vet. Test. cxiii) says that being inflated with pride, he wished to be called God').
st_cite(scivit_hoc_esse_impossibile, 'primo quidem modo, non potuit appetere esse ut Deus, quia scivit hoc esse impossibile, naturali cognitione', 'he could not seek to be as God in the first way; because by natural knowledge he knew that this was impossible').
st_cite(nec_habitus_vel_passio_ligans, 'nec primum actum peccandi in ipso praecessit vel habitus vel passio ligans cognoscitivam ipsius virtutem, ut in particulari deficiens eligeret impossibile', 'and there was no habit preceding his first sinful act, nor any passion fettering his mind, so as to lead him to choose what was impossible by failing in some particular').
st_cite(deus_excedit_angelum_secundum_gradum_naturae, 'manifestum est autem quod Deus excedit Angelum, non secundum aliqua accidentalia, sed secundum gradum naturae', 'now it is quite evident that God surpasses the angels, not merely in accidentals, but also in degree of nature').
st_cite(inferior_non_appetit_gradum_superioris, 'unde nulla res quae est in inferiori gradu naturae, potest appetere superioris naturae gradum ... unde impossibile est quod Angelus inferior appetat esse aequalis superiori; nedum quod appetat esse aequalis Deo', 'consequently, no creature of a lower order can ever covet the grade of a higher nature ... consequently it is impossible for one angel of lower degree to desire equality with a higher; and still more to covet equality with God').
st_cite(hoc_modo_diabolus_appetiit, 'alio vero modo potest aliquis appetere similis esse Deo, quantum ad hoc in quo non natus est assimilari; ... et hoc modo Diabolus appetiit esse ut Deus', 'in another way one may desire to be like unto God in some respect which is not natural to one; ... it was in this way that the devil desired to be as God').
st_cite(in_quo_appetitu_esset_peccatum, 'sicut si quis appeteret creare caelum et terram, quod est proprium Dei; in quo appetitu esset peccatum', 'as if one were to desire to create heaven and earth, which is proper to God; in which desire there would be sin').
st_cite(secundum_utrumque_per_suam_virtutem, 'et haec duo quodammodo in idem redeunt, quia secundum utrumque appetiit finalem beatitudinem per suam virtutem habere', 'these two views in a manner coincide; because according to both, he sought to have final beatitude of his own power').
st_cite(quod_est_proprium_dei, 'quod est proprium Dei', 'whereas this is proper to God alone').
st_cite(appetiit_principatum_super_alia, 'quia vero quod est per se, est principium et causa eius quod est per aliud, ex hoc etiam consecutum est quod appetiit aliquem principatum super alia habere', 'since, then, what exists of itself is the cause of what exists of another, it follows from this furthermore that he sought to have dominion over others').

%   ================================================================
%   a.4  Utrum aliqui Daemones sint naturaliter mali.

conclusio(st(i, 63, 4), prop(e, demon, naturally_evil)).

ratio(st(i, 63, 4), obj(1),
      [ quoddam_genus_daemonum - prop(a, genus_daemonum_porphyrii, demon),
        natura_fallax - prop(a, genus_daemonum_porphyrii, naturally_deceitful),
        esse_fallacem_est_esse_malum - prop(a, naturally_deceitful, naturally_evil) ],
      prop(i, demon, naturally_evil)).
ratio(st(i, 63, 4), obj(2),
      [ sicut_angeli_ita_homines - if(prop(i, man, naturally_evil), prop(i, demon, naturally_evil)),
        erat_eorum_malitia_naturalis - prop(i, man, naturally_evil) ],
      prop(i, demon, naturally_evil)).
ratio(st(i, 63, 4), obj(3),
      [ vulpes_naturaliter_subdola - prop(a, vulpes, naturally_evil),
        tamen_sunt_creaturae_dei - prop(a, vulpes, made_by_god),
        et_daemones_licet_creaturae_dei - if(prop(i, made_by_god, naturally_evil), prop(i, demon, naturally_evil)) ],
      prop(i, demon, naturally_evil)).
ratio(st(i, 63, 4), sed_contra,
      [ daemones_non_sunt_natura_mali - prop(e, demon, naturally_evil) ],
      prop(e, demon, naturally_evil)).
%   Every intellectual nature is ordered to the universal good, which can
%   have no evil joined to it; what is so ordered cannot by its nature
%   tend to evil.
ratio(st(i, 63, 4), respondeo,
      [ daemones_substantiae_intellectuales - prop(a, demon, an_intellectual_substance),
        natura_intellectualis_ordinem_in_bonum_universale - prop(a, an_intellectual_substance, ordered_by_nature_to_the_universal_good),
        secundum_communem_boni_rationem_non_in_malum - prop(e, ordered_by_nature_to_the_universal_good, naturally_evil) ],
      prop(e, demon, naturally_evil)).
%   Ad 1: Augustine rebukes Porphyry: they are deceitful by their own
%   will, not by nature.
ratio(st(i, 63, 4), ad(1),
      [ non_naturaliter_fallaces_sed_propria_voluntate - prop(e, genus_daemonum_porphyrii, naturally_deceitful) ],
      prop(e, genus_daemonum_porphyrii, naturally_deceitful)).
%   Ad 3: to be sly is not evil to the fox, since it is natural to it.
ratio(st(i, 63, 4), ad(3),
      [ esse_dolosum_non_est_malum_vulpi - prop(e, vulpes, naturally_evil) ],
      prop(e, vulpes, naturally_evil)).

solutio(st(i, 63, 4), 1, nego(natura_fallax)).
%   Ad 2: the malice of some men is called natural by custom, or by the
%   sensitive nature's proclivity to passion, not on the part of the
%   intellectual nature.
solutio(st(i, 63, 4), 2, distinguo(erat_eorum_malitia_naturalis, sensus(propter_consuetudinem_vel_ex_parte_naturae_sensitivae), sensus(ex_parte_naturae_intellectualis))).
solutio(st(i, 63, 4), 3, nego(vulpes_naturaliter_subdola)).

st_cite(quoddam_genus_daemonum, 'dicit enim Porphyrius, ut Augustinus introducit X de Civ. Dei, quod est quoddam genus Daemonum', 'for Porphyry says, as quoted by Augustine (De Civ. Dei x, 11): There is a class of demons').
st_cite(natura_fallax, 'natura fallax, simulans deos et animas defunctorum', 'of crafty nature, pretending that they are gods and the souls of the dead').
st_cite(esse_fallacem_est_esse_malum, 'sed esse fallacem est esse malum; ergo aliqui Daemones sunt naturaliter mali', 'but to be deceitful is to be evil; therefore some demons are naturally wicked').
st_cite(sicut_angeli_ita_homines, 'sicut Angeli sunt creati a Deo, ita et homines; ... ergo et Angeli aliqui possunt esse naturaliter mali', 'as the angels are created by God, so are men; ... therefore some angels may be naturally wicked').
st_cite(erat_eorum_malitia_naturalis, 'sed aliqui homines sunt naturaliter mali, de quibus dicitur Sap. XII, erat eorum malitia naturalis', 'but some men are naturally wicked, of whom it is said (Ws. 12:10): Their malice is natural').
st_cite(vulpes_naturaliter_subdola, 'aliqua animalia irrationalia habent quasdam naturales malitias, sicut vulpes naturaliter est subdola, et lupus naturaliter est rapax', 'some irrational animals have wicked dispositions by nature: thus the fox is naturally sly, and the wolf naturally rapacious').
st_cite(tamen_sunt_creaturae_dei, 'et tamen sunt creaturae Dei', 'yet they are God\'s creatures').
st_cite(et_daemones_licet_creaturae_dei, 'ergo et Daemones, licet sint creaturae Dei, possunt esse naturaliter mali', 'therefore, although the demons are God\'s creatures, they may be naturally wicked').
st_cite(daemones_non_sunt_natura_mali, 'Dionysius dicit, IV cap. de Div. Nom., quod Daemones non sunt natura mali', 'Dionysius says (Div. Nom. iv) that the demons are not naturally wicked').
st_cite(daemones_substantiae_intellectuales, 'unde cum Daemones sint substantiae intellectuales', 'hence, since the demons are intellectual substances').
st_cite(natura_intellectualis_ordinem_in_bonum_universale, 'manifestum est autem quod quaelibet natura intellectualis habet ordinem in bonum universale, quod potest apprehendere, et quod est obiectum voluntatis', 'now it is manifest that every intellectual nature is inclined towards good in general, which it can apprehend and which is the object of the will').
st_cite(secundum_communem_boni_rationem_non_in_malum, 'bono universali nullum malum potest esse adiunctum; ... si vero aliquid sit cuius natura ordinetur in aliquod bonum secundum communem boni rationem, hoc secundum suam naturam non potest tendere in aliquod malum', 'with the universal good no evil can be connected; ... but if anything of its nature be inclined to good in general, then of its own nature it cannot be inclined to evil').
st_cite(non_naturaliter_fallaces_sed_propria_voluntate, 'Augustinus ibidem reprehendit Porphyrium de hoc quod dixit quod Daemones erant naturaliter fallaces, dicens eos non esse naturaliter fallaces, sed propria voluntate', 'Augustine rebukes Porphyry for saying that the demons are naturally deceitful; himself maintaining that they are not naturally so, but of their own will').
st_cite(esse_dolosum_non_est_malum_vulpi, 'unde esse dolosum non est malum vulpi, cum sit ei naturale', 'wherefore it is not evil in the fox to be sly, since it is natural to him').

%   ================================================================
%   a.5  Utrum Diabolus in primo instanti suae creationis fuerit malus
%        per culpam propriae voluntatis.

conclusio(st(i, 63, 5), prop(e, diabolus, evil_in_the_first_instant_of_its_creation)).

ratio(st(i, 63, 5), obj(1),
      [ homicida_ab_initio - prop(a, diabolus, a_murderer_from_the_beginning),
        ab_initio_malus - prop(a, a_murderer_from_the_beginning, evil_in_the_first_instant_of_its_creation) ],
      prop(a, diabolus, evil_in_the_first_instant_of_its_creation)).
ratio(st(i, 63, 5), obj(2),
      [ lux_distincta_a_tenebris - prop(a, diabolus, distinguished_as_darkness_from_light_when_light_was_made),
        simul_creata_et_facta_lux - prop(a, distinguished_as_darkness_from_light_when_light_was_made, evil_in_the_first_instant_of_its_creation) ],
      prop(a, diabolus, evil_in_the_first_instant_of_its_creation)).
ratio(st(i, 63, 5), obj(3),
      [ peccatum_opponitur_merito - if(prop(a, angeli_boni, meriting_in_the_first_instant_of_their_creation), prop(a, diabolus, evil_in_the_first_instant_of_its_creation)),
        boni_angeli_mereri_in_primo_instanti - prop(a, angeli_boni, meriting_in_the_first_instant_of_their_creation) ],
      prop(a, diabolus, evil_in_the_first_instant_of_its_creation)).
ratio(st(i, 63, 5), obj(4),
      [ si_rectam_numquam_peccassent - if(prop(a, diabolus, operating_rightly_in_the_first_instant_of_its_creation), prop(e, diabolus, having_sinned)),
        quod_est_falsum_numquam_peccasse - prop(a, diabolus, having_sinned),
        relinquitur_non_recte_operando - if(prop(e, diabolus, operating_rightly_in_the_first_instant_of_its_creation), prop(a, diabolus, evil_in_the_first_instant_of_its_creation)) ],
      prop(a, diabolus, evil_in_the_first_instant_of_its_creation)).
%   The devil is among the demons, whom Scripture counts among the works
%   God saw to be very good.
ratio(st(i, 63, 5), sed_contra,
      [ inter_ea_etiam_daemones - prop(a, diabolus, among_the_works_god_saw_to_be_very_good),
        cuncta_valde_bona - prop(e, among_the_works_god_saw_to_be_very_good, evil_in_the_first_instant_of_its_creation) ],
      prop(e, diabolus, evil_in_the_first_instant_of_its_creation)).
%   The operation that begins with a thing's being is from the agent that
%   gives it being; the agent that produced the angels, God, cannot be
%   the cause of sin.  (Thomas sets aside the two other opinions: the
%   first contradicts Scripture; the reason given for the second is not
%   sufficient, since creation and the act of angelic free choice are
%   both instantaneous.)
ratio(st(i, 63, 5), respondeo,
      [ operatio_simul_cum_esse_ab_agente - if(prop(a, diabolus, evil_in_the_first_instant_of_its_creation), prop(a, god, cause_of_the_sin)),
        deus_non_potest_esse_causa_peccati - prop(e, god, cause_of_the_sin) ],
      prop(e, diabolus, evil_in_the_first_instant_of_its_creation)).
%   Ad 3: whatever is in merit is from God, so the angel could merit in
%   the first instant; not so of sin.
ratio(st(i, 63, 5), ad(3),
      [ quidquid_est_in_merito_est_a_deo - prop(a, meriting_in_the_first_instant_of_their_creation, having_from_god_whatever_is_in_its_merit) ],
      prop(a, meriting_in_the_first_instant_of_their_creation, having_from_god_whatever_is_in_its_merit)).
%   Ad 4: all, created in grace, merited in the first instant; some at
%   once placed an impediment to their beatitude, mortifying the merit.
ratio(st(i, 63, 5), ad(4),
      [ statim_impedimentum_praestiterunt - prop(a, diabolus, placing_an_impediment_to_its_beatitude_at_once_after_meriting),
        praecedens_meritum_mortificantes - prop(a, placing_an_impediment_to_its_beatitude_at_once_after_meriting, deprived_of_the_beatitude_it_had_merited) ],
      prop(a, diabolus, deprived_of_the_beatitude_it_had_merited)).

%   Ad 1: from the beginning of sin, not of his creation.
solutio(st(i, 63, 5), 1, distinguo(homicida_ab_initio, sensus(ab_initio_peccati), sensus(ab_initio_creationis))).
%   Ad 2: the distinction of light and darkness is taken according to
%   God's foreknowledge.
solutio(st(i, 63, 5), 2, distinguo(lux_distincta_a_tenebris, sensus(secundum_dei_praescientiam), sensus(secundum_actum_peccati))).
solutio(st(i, 63, 5), 3, nego(peccatum_opponitur_merito)).
solutio(st(i, 63, 5), 4, nego(si_rectam_numquam_peccassent)).

st_cite(homicida_ab_initio, 'dicitur enim Ioan. VIII, de Diabolo, ille homicida erat ab initio', 'for it is said of the devil (Jn. 8:44): He was a murderer from the beginning').
st_cite(ab_initio_malus, '(implicitum:) qui ab initio homicida erat, in primo instanti suae creationis malus fuit', '(implicit:) he who was a murderer from the beginning was wicked in the first instant of his creation').
st_cite(lux_distincta_a_tenebris, 'sed simul dum facta est lux, distincta est a tenebris, per quas intelliguntur Angeli peccantes', 'but at the same moment that light was made, it was made distinct from darkness, whereby the angels who sinned are denoted').
st_cite(simul_creata_et_facta_lux, 'simul ergo natura Angeli creata est, et facta est lux; ... ergo in primo instanti suae creationis quidam Angeli fuerunt beati, et quidam peccaverunt', 'consequently, the nature of the angel was created, and light was made, in the one instant; ... therefore in the first instant of their creation some of the angels were made blessed, and some sinned').
st_cite(peccatum_opponitur_merito, 'peccatum opponitur merito; ... ergo et Daemones in primo instanti suae creationis potuerunt peccare', 'sin is opposed to merit; ... therefore the demons likewise could sin in the first instant of their creation').
st_cite(boni_angeli_mereri_in_primo_instanti, 'sed in primo instanti suae creationis aliqua natura intellectualis potest mereri; sicut anima Christi, vel etiam ipsi boni Angeli', 'but some intellectual nature can merit in the first instant of its creation; as the soul of Christ, or also the good angels').
st_cite(si_rectam_numquam_peccassent, 'si rectam, cum gratiam habuerint, per eam meruerunt beatitudinem; in Angelis autem statim ad meritum sequitur praemium; ... ergo fuissent statim beati, et ita nunquam peccassent', 'if ordinate, then, since he had grace, he thereby merited beatitude; but with the angels the reward follows immediately upon merit; ... consequently they would have become blessed at once; and so would never have sinned').
st_cite(quod_est_falsum_numquam_peccasse, 'quod est falsum', 'which is false').
st_cite(relinquitur_non_recte_operando, 'ergo et Angelus in primo instanti suae creationis potuit operari; aut ergo habuit operationem rectam, aut non rectam; ... relinquitur ergo quod in primo instanti, non recte operando, peccaverunt', 'therefore the angel could also have his operation in the first instant of his creation; now this operation was either ordinate or inordinate; ... it remains, then, that they sinned by inordinate action in their first instant').
st_cite(inter_ea_etiam_daemones, 'inter ea autem erant etiam Daemones', 'but among them were also the demons').
st_cite(cuncta_valde_bona, 'dicitur Gen. I, vidit Deus cuncta quae fecerat, et erant valde bona; ... ergo et Daemones aliquando fuerunt boni', 'it is written (Gn. 1:31): God saw all the things that He had made, and they were very good; ... therefore the demons were at some time good').
st_cite(operatio_simul_cum_esse_ab_agente, 'quamvis enim res aliqua in primo instanti quo esse incipit, simul incipere possit operari; tamen illa operatio quae simul incipit cum esse rei, est ei ab agente a quo habet esse; sicut moveri sursum inest igni a generante', 'for although a thing can begin to act in the first instant of its existence, nevertheless, that operation which begins with the existence comes of the agent from which it drew its nature; just as upward movement in fire comes of its productive cause').
st_cite(deus_non_potest_esse_causa_peccati, 'agens autem quod Angelos in esse produxit, scilicet Deus, non potest esse causa peccati; unde non potest dici quod Diabolus in primo instanti suae creationis fuerit malus', 'but the agent which brought the angels into existence, namely, God, cannot be the cause of sin; consequently it cannot be said that the devil was wicked in the first instant of his creation').
st_cite(quidquid_est_in_merito_est_a_deo, 'quidquid est in merito, est a Deo, et ideo in primo instanti suae creationis Angelus mereri potuit; sed non est similis ratio de peccato', 'all that is in merit is from God; and consequently an angel could merit in the first instant of his creation; the same reason does not hold good of sin').
st_cite(statim_impedimentum_praestiterunt, 'et ideo omnes, in gratia creati in primo instanti meruerunt; sed quidam eorum statim impedimentum praestiterunt suae beatitudinis', 'therefore, as all were created in grace, all merited in their first instant; but some of them at once placed an impediment to their beatitude').
st_cite(praecedens_meritum_mortificantes, 'praecedens meritum mortificantes; et ideo beatitudine quam meruerunt, sunt privati', 'thereby destroying their preceding merit; and consequently they were deprived of the beatitude which they had merited').

%   ================================================================
%   a.6  Utrum aliqua mora fuerit inter creationem et lapsum Angeli.

%   The more probable opinion, held if the devil was created in grace and
%   acted by free choice in the first instant: he sinned at once after
%   the first instant.
conclusio(st(i, 63, 6), prop(e, diabolus, falling_after_some_interval_from_its_creation)).

ratio(st(i, 63, 6), obj(1),
      [ ambulasti_perfectus_in_viis_tuis - prop(a, diabolus, walking_perfect_in_its_ways_until_iniquity_was_found),
        ambulatio_requirit_moram - prop(a, walking_perfect_in_its_ways_until_iniquity_was_found, falling_after_some_interval_from_its_creation) ],
      prop(a, diabolus, falling_after_some_interval_from_its_creation)).
ratio(st(i, 63, 6), obj(2),
      [ serpens_non_statim_supra_pectus - prop(a, diabolus, not_walking_upon_its_breast_and_belly_from_the_first),
        non_statim_post_primum_instans - prop(a, not_walking_upon_its_breast_and_belly_from_the_first, falling_after_some_interval_from_its_creation) ],
      prop(a, diabolus, falling_after_some_interval_from_its_creation)).
ratio(st(i, 63, 6), obj(3),
      [ posse_peccare_commune_homini_et_angelo - if(prop(a, primus_homo, falling_after_some_interval_from_its_creation), prop(a, diabolus, falling_after_some_interval_from_its_creation)),
        mora_inter_formationem_hominis_et_peccatum - prop(a, primus_homo, falling_after_some_interval_from_its_creation) ],
      prop(a, diabolus, falling_after_some_interval_from_its_creation)).
ratio(st(i, 63, 6), obj(4),
      [ aliud_instans_peccati - prop(a, diabolus, sinning_in_an_instant_other_than_that_of_its_creation),
        inter_duo_instantia_tempus_medium - prop(a, sinning_in_an_instant_other_than_that_of_its_creation, falling_after_some_interval_from_its_creation) ],
      prop(a, diabolus, falling_after_some_interval_from_its_creation)).
ratio(st(i, 63, 6), sed_contra,
      [ in_veritate_fuerit_sed_non_permanserit - prop(a, diabolus, in_the_truth_but_not_remaining_in_it),
        qui_non_permansit_non_stetit_per_moram - prop(e, in_the_truth_but_not_remaining_in_it, falling_after_some_interval_from_its_creation) ],
      prop(e, diabolus, falling_after_some_interval_from_its_creation)).
%   The angels reach beatitude by one meritorious act; the devil, created
%   in grace and meriting in the first instant, would at once after it
%   have received beatitude, had he not at once placed an impediment by
%   sinning; and he did not receive it.
ratio(st(i, 63, 6), respondeo,
      [ statim_beatitudinem_accepisset - if(prop(a, diabolus, falling_after_some_interval_from_its_creation), prop(a, diabolus, blessed_at_once_after_the_first_instant)),
        diabolus_beatitudinem_non_accepit - prop(e, diabolus, blessed_at_once_after_the_first_instant) ],
      prop(e, diabolus, falling_after_some_interval_from_its_creation)).
%   Ad 3: the angel's free choice is inflexible after choosing; had he
%   not at once placed an impediment, he would have been confirmed in
%   good; not so man.
ratio(st(i, 63, 6), ad(3),
      [ liberum_arbitrium_inflexibile_post_electionem - prop(a, angel, having_a_free_choice_inflexible_after_choosing),
        fuisset_firmatus_in_bono - prop(a, having_a_free_choice_inflexible_after_choosing, confirmed_in_good_unless_it_sinned_at_once_after_the_first_instant) ],
      prop(a, angel, confirmed_in_good_unless_it_sinned_at_once_after_the_first_instant)).

%   Ad 1: spiritual instantaneous movements are signified metaphorically
%   by corporeal movements measured by time.
solutio(st(i, 63, 6), 1, distinguo(ambulatio_requirit_moram, sensus(de_ambulatione_corporali_quae_tempore_mensuratur), sensus(de_ambulatione_metaphorice_pro_motu_liberi_arbitrii))).
%   Ad 2: Origen says so because of the first instant, in which he was
%   not wicked.
solutio(st(i, 63, 6), 2, distinguo(serpens_non_statim_supra_pectus, sensus(propter_primum_instans_in_quo_malus_non_fuit), sensus(propter_aliquam_moram_post_primum_instans))).
solutio(st(i, 63, 6), 3, nego(posse_peccare_commune_homini_et_angelo)).
%   Ad 4: true of continuous time; in the angels time is the succession
%   of their operations.
solutio(st(i, 63, 6), 4, distinguo(inter_duo_instantia_tempus_medium, sensus(inquantum_tempus_est_continuum), sensus(de_tempore_quod_in_angelis_est_successio_operationum))).

st_cite(ambulasti_perfectus_in_viis_tuis, 'dicitur enim Ezech. XXVIII, ambulasti perfectus in viis tuis a die conceptionis tuae, donec inventa est iniquitas in te', 'for, it is said (Ezech. 28:15): Thou didst walk perfect in thy ways from the day of thy creation until iniquity was found in thee').
st_cite(ambulatio_requirit_moram, 'sed ambulatio, cum sit motus continuus, requirit aliquam moram; ergo aliqua mora fuit inter creationem Diaboli et eius lapsum', 'but since walking is continuous movement, it requires an interval; therefore there was some interval between the devil\'s creation and his fall').
st_cite(serpens_non_statim_supra_pectus, 'Origenes dicit quod serpens antiquus non statim supra pectus et ventrem suum ambulavit', 'Origen says (Hom. i in Ezech.) that the serpent of old did not from the first walk upon his breast and belly').
st_cite(non_statim_post_primum_instans, 'per quod intelligitur eius peccatum; ergo Diabolus non statim post primum instans suae creationis peccavit', 'which refers to his sin; therefore the devil did not sin at once after the first instant of his creation').
st_cite(posse_peccare_commune_homini_et_angelo, 'posse peccare commune est homini et Angelo; ... ergo, pari ratione, fuit aliqua mora inter formationem Diaboli et eius peccatum', 'capability of sinning is common alike to man and angel; ... therefore, for the like reason there was some interval between the devil\'s formation and his sin').
st_cite(mora_inter_formationem_hominis_et_peccatum, 'fuit autem aliqua mora inter formationem hominis et eius peccatum', 'but there was some delay between man\'s formation and his sin').
st_cite(aliud_instans_peccati, 'aliud instans fuit in quo Diabolus peccavit, ab instanti in quo creatus fuit', 'the instant wherein the devil sinned was distinct from the instant wherein he was created').
st_cite(inter_duo_instantia_tempus_medium, 'sed inter quaelibet duo instantia cadit tempus medium; ergo aliqua mora fuit inter creationem eius et lapsum', 'but there is a middle time between every two instants; therefore there was an interval between his creation and his fall').
st_cite(in_veritate_fuerit_sed_non_permanserit, 'dicitur Ioan. VIII, de Diabolo, quod in veritate non stetit; et sicut Augustinus dicit, XI de Civ. Dei, oportet ut hoc sic accipiamus, quod in veritate fuerit, sed non permanserit', 'it is said of the devil (Jn. 8:44): He stood not in the truth: and, as Augustine says (De Civ. Dei xi, 15), we must understand this in the sense, that he was in the truth, but did not remain in it').
st_cite(qui_non_permansit_non_stetit_per_moram, '(implicitum:) qui in veritate non permansit, non per aliquam moram in ea stetit', '(implicit:) he who did not remain in the truth did not stand in it for any interval').
st_cite(statim_beatitudinem_accepisset, 'cum enim Angeli per unum actum meritorium ad beatitudinem perveniant, ut supra dictum est; si Diabolus in primo instanti, in gratia creatus, meruit, statim post primum instans beatitudinem accepisset, nisi statim impedimentum praestitisset peccando', 'for since the angels attain beatitude by one meritorious act, as was said above, if the devil, created in grace, merited in the first instant, he would at once have received beatitude after that first instant, if he had not placed an impediment by sinning').
st_cite(diabolus_beatitudinem_non_accepit, '(implicitum:) Diabolus beatitudinem non accepit', '(implicit:) the devil did not receive beatitude').
st_cite(liberum_arbitrium_inflexibile_post_electionem, 'Angelus habet liberum arbitrium inflexibile post electionem', 'an angel has an inflexible free-will after once choosing').
st_cite(fuisset_firmatus_in_bono, 'et ideo nisi statim post primum instans, in quo naturalem motum habuit ad bonum, impedimentum beatitudini praestitisset, fuisset firmatus in bono; sed non est simile de homine; et ideo ratio non sequitur', 'consequently, if after the first instant, in which he had a natural movement to good, he had not at once placed a barrier to beatitude, he would have been confirmed in good; it is not so with man; and therefore the argument does not hold good').

%   ================================================================
%   a.7  Utrum ille Angelus qui fuit supremus inter peccantes, fuerit
%        supremus inter omnes.

%   The more probable view (videtur probabilius), without prejudice to
%   the other.
conclusio(st(i, 63, 7), prop(a, angelus_peccans, highest_of_all_the_angels)).

ratio(st(i, 63, 7), obj(1),
      [ tu_cherub_extentus - prop(a, angelus_peccans, a_cherub),
        cherubim_sub_seraphim - prop(e, a_cherub, highest_of_all_the_angels) ],
      prop(e, angelus_peccans, highest_of_all_the_angels)).
ratio(st(i, 63, 7), obj(2),
      [ ordinatio_divina_frustrata - if(prop(a, angelus_peccans, highest_of_all_the_angels), prop(a, angelus_peccans, frustrating_the_divine_ordinance_in_the_noblest_creature)),
        quod_est_inconveniens_frustrari_ordinationem - prop(e, angelus_peccans, frustrating_the_divine_ordinance_in_the_noblest_creature) ],
      prop(e, angelus_peccans, highest_of_all_the_angels)).
ratio(st(i, 63, 7), obj(3),
      [ quanto_superior_tanto_magis_inclinatur - prop(a, highest_of_all_the_angels, most_inclined_towards_god),
        quanto_magis_inclinatur_minus_deficere - prop(e, most_inclined_towards_god, falling_away_from_god_by_sinning),
        angelus_peccans_deficit - prop(a, angelus_peccans, falling_away_from_god_by_sinning) ],
      prop(e, angelus_peccans, highest_of_all_the_angels)).
ratio(st(i, 63, 7), sed_contra,
      [ cunctis_agminibus_praelatus - prop(a, angelus_peccans, highest_of_all_the_angels) ],
      prop(a, angelus_peccans, highest_of_all_the_angels)).
%   The angel's sin came not of proneness but of free choice alone, so
%   the motive weighs more; the motive of pride is excellence, greater in
%   the higher.
ratio(st(i, 63, 7), respondeo,
      [ non_ex_pronitate_sed_ex_libero_arbitrio - prop(a, angelus_peccans, sinning_of_free_choice_alone_not_of_proneness),
        consideranda_ratio_a_motivo - prop(a, sinning_of_free_choice_alone_not_of_proneness, to_be_judged_by_the_motive_of_its_sin),
        motivum_superbiae_excellentia_maior_in_superioribus - prop(a, to_be_judged_by_the_motive_of_its_sin, highest_of_all_the_angels) ],
      prop(a, angelus_peccans, highest_of_all_the_angels)).
%   Ad 2: the intellectual creature, when it sins, falls from its due
%   end, without frustrating the divine intention.
ratio(st(i, 63, 7), ad(2),
      [ in_eius_arbitrio_agere_propter_finem - prop(a, angelus_peccans, an_intellectual_creature_with_acting_for_its_end_placed_in_its_choice),
        a_fine_debito_deficit_non_frustrata_intentione - prop(a, an_intellectual_creature_with_acting_for_its_end_placed_in_its_choice, able_to_fall_from_its_due_end_without_frustrating_the_divine_intention) ],
      prop(a, angelus_peccans, able_to_fall_from_its_due_end_without_frustrating_the_divine_intention)).

%   Ad 1: he is called Cherub from knowledge, which can be with mortal
%   sin, not Seraph from the ardour of charity, which cannot.
solutio(st(i, 63, 7), 1, distinguo(tu_cherub_extentus, sensus(quantum_ad_nomen_a_scientia_sumptum), sensus(quantum_ad_ordinem_sub_seraphim))).
solutio(st(i, 63, 7), 2, nego(ordinatio_divina_frustrata)).
%   Ad 3: however great the inclination to good, it imposed no necessity.
solutio(st(i, 63, 7), 3, distinguo(quanto_magis_inclinatur_minus_deficere, sensus(de_inclinatione_quae_necessitatem_inducit), sensus(de_inclinatione_quae_necessitatem_non_inducit))).

st_cite(tu_cherub_extentus, 'dicitur enim de eo Ezech. XXVIII, tu Cherub extentus et protegens, posui te in monte sancto Dei', 'for it is stated (Ezech. 28:14): Thou wast a cherub stretched out, and protecting, and I set thee in the holy mountain of God').
st_cite(cherubim_sub_seraphim, 'sed ordo Cherubim est sub ordine Seraphim, ut Dionysius dicit, VII cap. Ang. Hier.; ergo Angelus qui fuit supremus inter peccantes, non fuit supremus inter omnes', 'now the order of the Cherubim is under the order of the Seraphim, as Dionysius says (Coel. Hier. vi, vii); therefore, the highest angel among those who sinned was not the highest of all').
st_cite(ordinatio_divina_frustrata, 'Deus fecit naturam intellectualem propter beatitudinem consequendam; si igitur Angelus qui fuit supremus inter omnes, peccavit, sequitur quod ordinatio divina fuerit frustrata in nobilissima creatura', 'God made intellectual nature in order that it might attain to beatitude; if therefore the highest of the angels sinned, it follows that the Divine ordinance was frustrated in the noblest creature').
st_cite(quod_est_inconveniens_frustrari_ordinationem, 'quod est inconveniens', 'which is unfitting').
st_cite(quanto_superior_tanto_magis_inclinatur, 'sed Angelus quanto est superior, tanto magis inclinatur in Deum', 'but the higher an angel is, so much the more is he inclined towards God').
st_cite(quanto_magis_inclinatur_minus_deficere, 'quanto aliquid magis inclinatur in aliquid, tanto minus potest ab illo deficere; ... ergo minus potest a Deo peccando deficere', 'the more a subject is inclined towards anything, so much the less can it fall away from it; ... therefore so much the less can he turn away from God by sinning').
st_cite(angelus_peccans_deficit, '(implicitum:) Angelus qui peccavit, a Deo peccando defecit', '(implicit:) the angel who sinned fell away from God by sinning').
st_cite(cunctis_agminibus_praelatus, 'dicit Gregorius, in homilia de centum ovibus, quod primus Angelus qui peccavit, dum cunctis agminibus Angelorum praelatus, eorum claritatem transcenderet, ex eorum comparatione clarior fuit', 'Gregory (Hom. xxxiv in Ev.) says that the chief angel who sinned, being set over all the hosts of angels, surpassed them in brightness, and was by comparison the most illustrious among them').
st_cite(non_ex_pronitate_sed_ex_libero_arbitrio, 'quia peccatum Angeli non processit ex aliqua pronitate, sed ex solo libero arbitrio', 'because the angels\' sin did not come of any proneness, but of free choice alone').
st_cite(consideranda_ratio_a_motivo, 'unde magis videtur consideranda esse ratio quae sumitur a motivo ad peccandum', 'consequently that argument seems to have the more weight which is drawn from the motive in sinning').
st_cite(motivum_superbiae_excellentia_maior_in_superioribus, 'fuit enim Daemonum peccatum superbia, ut supra dictum est; cuius motivum est excellentia, quae fuit maior in superioribus; et ideo Gregorius dicit quod ille qui peccavit, fuit superior inter omnes; et hoc videtur probabilius', 'for, as has been said, the demons\' sin was pride; and the motive of pride is excellence, which was greater in the higher spirits; hence Gregory says that he who sinned was the very highest of all; this seems to be the more probable view').
st_cite(in_eius_arbitrio_agere_propter_finem, 'sic enim creatura intellectualis instituta est a Deo, ut in eius arbitrio positum sit agere propter finem', 'because the intellectual creature was so made by God, that it lies within its own will to act for its end').
st_cite(a_fine_debito_deficit_non_frustrata_intentione, 'divina intentio non frustratur nec in his qui peccant, nec in his qui salvantur; ... ipsa vero creatura intellectualis, dum peccat, a fine debito deficit; nec hoc est inconveniens in quacumque creatura sublimi', 'the Divine intention is not frustrated either in those who sin, or in those who are saved; ... but the intellectual creature, when it sins, falls away from its due end; nor is this unfitting in any exalted creature').

%   ================================================================
%   a.8  Utrum peccatum primi Angeli fuerit aliis causa peccandi.

conclusio(st(i, 63, 8), prop(a, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel)).

ratio(st(i, 63, 8), obj(1),
      [ causa_prior_causato - prop(a, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel, sinning_after_the_first_sinning_angel),
        omnes_simul_peccaverunt - prop(e, daemones, sinning_after_the_first_sinning_angel) ],
      prop(e, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel)).
ratio(st(i, 63, 8), obj(2),
      [ sic_causa_si_induxisset_ut_sibi_subiicerentur - prop(a, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel, willing_to_be_subject_to_the_first_sinning_angel),
        non_voluerunt_subesse_alicui_superiorum - prop(e, daemones, willing_to_be_subject_to_the_first_sinning_angel) ],
      prop(e, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel)).
ratio(st(i, 63, 8), obj(3),
      [ maius_peccatum_velle_subesse - if(prop(a, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel), prop(a, daemones, sinning_more_gravely_than_the_first_sinning_angel)),
        factus_est_in_malitia_maior - prop(e, daemones, sinning_more_gravely_than_the_first_sinning_angel) ],
      prop(e, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel)).
ratio(st(i, 63, 8), sed_contra,
      [ draco_traxit_tertiam_partem_stellarum - prop(a, daemones, drawn_after_it_by_the_dragon),
        trahere_est_inducere - prop(a, drawn_after_it_by_the_dragon, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel) ],
      prop(a, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel)).
%   A sign (signum): all the demons are subject to that highest one; and
%   the order of divine justice subjects in punishment him who consents
%   in fault to another's suggestion to that other's power.
ratio(st(i, 63, 8), respondeo,
      [ omnes_daemones_illi_supremo_subduntur - prop(a, daemones, subject_in_punishment_to_the_first_sinning_angel),
        cuius_suggestioni_consentit_eius_potestati_subditur - prop(a, subject_in_punishment_to_the_first_sinning_angel, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel) ],
      prop(a, daemones, induced_to_sin_by_the_exhortation_of_the_first_sinning_angel)).
%   Ad 2: they wished to have him as prince, to attain beatitude by their
%   natural power; and they were subject to him already in the order of
%   nature.
ratio(st(i, 63, 8), ad(2),
      [ subesse_inferiori_voluerunt - prop(a, daemones, willing_to_be_subject_to_the_first_sinning_angel) ],
      prop(a, daemones, willing_to_be_subject_to_the_first_sinning_angel)).
%   Ad 3: the highest had greater natural power, and an angel is moved
%   with his whole power, so he fell with intenser movement.
ratio(st(i, 63, 8), ad(3),
      [ maiorem_naturalem_virtutem - prop(a, angelus_peccans, having_greater_natural_power_than_the_lower_angels),
        intensiori_motu_prolapsus - prop(a, having_greater_natural_power_than_the_lower_angels, greater_in_malice_than_the_lower_angels) ],
      prop(a, angelus_peccans, greater_in_malice_than_the_lower_angels)).

%   Ad 1: the angel needs no time to choose, exhort or consent; in the
%   same instant the others could consent.
solutio(st(i, 63, 8), 1, distinguo(causa_prior_causato, sensus(prioritate_naturae), sensus(prioritate_temporis))).
%   Ad 2: pride seeks excellence, as the objection says; but the proud,
%   other things equal, would rather be subject to a superior, yet choose
%   an inferior if they gain under him an excellence they cannot gain
%   under the superior.  So the demons did will to be subject to him, and
%   the minor is denied.
solutio(st(i, 63, 8), 2, nego(non_voluerunt_subesse_alicui_superiorum)).
solutio(st(i, 63, 8), 3, nego(maius_peccatum_velle_subesse)).

st_cite(causa_prior_causato, 'causa enim prior est causato', 'for the cause precedes the effect').
st_cite(omnes_simul_peccaverunt, 'sed omnes simul peccaverunt, ut Damascenus dicit; ergo peccatum unius non fuit aliis causa peccandi', 'but, as Damascene observes (De Fide Orth. ii), they all sinned at one time; therefore the sin of one was not the cause of the others\' sinning').
st_cite(sic_causa_si_induxisset_ut_sibi_subiicerentur, 'sic autem peccatum unius Angeli fuisset aliis causa peccandi, si eos ad hoc induxisset ut sibi subiicerentur', 'yet the sin of one angel would have been the cause of the others sinning, if he had induced them to be his subjects').
st_cite(non_voluerunt_subesse_alicui_superiorum, 'sed superbia excellentiam quaerit; magis autem excellentiae repugnat quod aliquis inferiori subdatur, quam superiori, et sic non videtur quod Daemones peccaverint per hoc quod voluerunt subesse alicui superiorum Angelorum, potius quam Deo', 'but pride seeks excellence; now it is more contrary to excellence for anyone to be subject to an inferior than to a superior; and so it does not appear that the angels sinned by desiring to be subject to a higher angel rather than to God').
st_cite(maius_peccatum_velle_subesse, 'maius peccatum est velle subesse alteri contra Deum, quam contra Deum alteri velle praeesse, quia minus habet de motivo ad peccandum; si ergo peccatum primi Angeli fuit aliis causa peccandi in hoc, quod eos ut sibi subiicerentur induxit, gravius peccassent inferiores Angeli quam supremus', 'it is a greater sin to wish to be subject to another against God, than to wish to be over another against God; because there is less motive for sinning; if, therefore, the sin of the foremost angel was the cause of the others sinning, in that he induced them to subject themselves to him, then the lower angels would have sinned more deeply than the highest one').
st_cite(factus_est_in_malitia_maior, 'quod est contra hoc quod super illud Psalmi CIII, draco iste quem formasti, dicit Glossa, qui ceteris in esse erat excellentior, factus est in malitia maior', 'which is contrary to a gloss on Ps. 103:26: This dragon which Thou hast formed; He who was the more excellent than the rest in nature, became the greater in malice').
st_cite(draco_traxit_tertiam_partem_stellarum, 'dicitur Apoc. XII, quod draco traxit secum tertiam partem stellarum', 'it is said (Apoc. 12:4) that the dragon drew with him the third part of the stars of heaven').
st_cite(trahere_est_inducere, '(implicitum:) quos draco secum traxit, eos ad peccandum induxit', '(implicit:) those whom the dragon drew with him he induced to sin').
st_cite(omnes_daemones_illi_supremo_subduntur, 'cuius signum ex hoc apparet, quod omnes Daemones illi supremo subduntur; ut manifeste apparet per illud quod dicit dominus, Matth. XXV, ite, maledicti, in ignem aeternum, qui paratus est Diabolo et Angelis eius', 'a token thereof appears in this, that all the demons are subjects of that highest one; as is evident from our Lord\'s words: Go, you cursed, into everlasting fire, which was prepared for the devil and his angels (Mt. 25:41)').
st_cite(cuius_suggestioni_consentit_eius_potestati_subditur, 'habet enim hoc ordo divinae iustitiae, ut cuius suggestioni aliquis consentit in culpa, eius potestati subdatur in poena', 'for the order of Divine justice exacts that whosoever consents to another\'s evil suggestion, shall be subjected to him in his punishment').
st_cite(subesse_inferiori_voluerunt, 'sic igitur non fuit contra superbiam Daemonum quod subesse inferiori voluerunt, in eius principatum consentientes; ad hoc eum principem et ducem habere volentes, ut virtute naturali suam ultimam beatitudinem consequerentur', 'consequently it was not against the demons\' pride for them to wish to serve an inferior by yielding to his rule; for they wanted to have him as their prince and leader, so that they might attain their ultimate beatitude of their own natural powers').
st_cite(maiorem_naturalem_virtutem, 'Angelus non habet aliquid retardans, sed secundum suam totam virtutem movetur in illud ad quod movetur; ... quia igitur supremus Angelus maiorem habuit naturalem virtutem quam inferiores', 'an angel has nothing in him to retard his action, and with his whole might he is moved to whatsoever he is moved; ... consequently since the highest angel had greater natural energy than the lower angels').
st_cite(intensiori_motu_prolapsus, 'intensiori motu in peccatum prolapsus est; et ideo factus est etiam in malitia maior', 'he fell into sin with intenser energy, and therefore he became the greater in malice').

%   ================================================================
%   a.9  Utrum tot Angeli peccaverint, quot permanserunt.

conclusio(st(i, 63, 9), prop(a, daemones, fewer_than_the_good_of_their_kind)).

ratio(st(i, 63, 9), obj(1),
      [ daemones_mali - prop(a, daemones, evil),
        malum_ut_in_pluribus - prop(e, evil, fewer_than_the_good_of_their_kind) ],
      prop(e, daemones, fewer_than_the_good_of_their_kind)).
ratio(st(i, 63, 9), obj(2),
      [ eadem_ratione_in_angelis_et_hominibus - if(prop(e, homines_mali, fewer_than_the_good_of_their_kind), prop(e, daemones, fewer_than_the_good_of_their_kind)),
        stultorum_infinitus_numerus - prop(e, homines_mali, fewer_than_the_good_of_their_kind) ],
      prop(e, daemones, fewer_than_the_good_of_their_kind)).
ratio(st(i, 63, 9), obj(3),
      [ si_plures_remanserunt_non_de_omnibus_ordinibus - if(prop(a, daemones, fewer_than_the_good_of_their_kind), prop(a, daemones, fallen_from_only_some_orders)),
        de_omnibus_ordinibus_aliqui - prop(e, daemones, fallen_from_only_some_orders) ],
      prop(e, daemones, fewer_than_the_good_of_their_kind)).
ratio(st(i, 63, 9), sed_contra,
      [ plures_nobiscum_quam_cum_illis - prop(a, daemones, fewer_than_the_good_of_their_kind) ],
      prop(a, daemones, fewer_than_the_good_of_their_kind)).
%   Sin is against natural inclination; what is against nature happens
%   in the fewer cases.
ratio(st(i, 63, 9), respondeo,
      [ peccatum_contra_naturalem_inclinationem - prop(a, daemones, having_done_what_is_against_natural_inclination),
        quae_contra_naturam_ut_in_paucioribus - prop(a, having_done_what_is_against_natural_inclination, fewer_than_the_good_of_their_kind) ],
      prop(a, daemones, fewer_than_the_good_of_their_kind)).
%   Ad 1-2: in the angels there is only an intellectual nature, so the
%   reason taken from men does not hold.
ratio(st(i, 63, 9), ad(2),
      [ in_angelis_non_nisi_natura_intellectualis - prop(a, daemones, having_only_an_intellectual_nature) ],
      prop(a, daemones, having_only_an_intellectual_nature)).

%   Ad 1: the Philosopher speaks of men, who follow sensible goods known
%   to the many.
solutio(st(i, 63, 9), 1, distinguo(malum_ut_in_pluribus, sensus(quantum_ad_homines_qui_sequuntur_bona_sensibilia), sensus(quantum_ad_naturam_intellectualem))).
solutio(st(i, 63, 9), 2, nego(eadem_ratione_in_angelis_et_hominibus)).
%   Ad 3: on the view that the chief devil was of the lowest order, only
%   of that order fell; on the view that he was of the highest, it is
%   probable that some fell of every order.
solutio(st(i, 63, 9), 3, distinguo(de_omnibus_ordinibus_aliqui, sensus(secundum_illos_qui_ponunt_maiorem_diabolum_de_supremo_ordine), sensus(secundum_illos_qui_ponunt_maiorem_diabolum_de_infimo_ordine))).

st_cite(daemones_mali, '(implicitum:) Angeli qui peccaverunt mali sunt', '(implicit:) the angels who sinned are evil').
st_cite(malum_ut_in_pluribus, 'quia, ut dicit philosophus, malum est ut in pluribus, bonum ut in paucioribus', 'for, as the Philosopher says (Ethic. ii, 6): Evil is in many, but good is in few').
st_cite(eadem_ratione_in_angelis_et_hominibus, 'iustitia et peccatum eadem ratione inveniuntur in Angelis et hominibus; ... ergo pari ratione in Angelis', 'justice and sin are to be found in the same way in men and in angels; ... therefore for the same reason it is so with the angels').
st_cite(stultorum_infinitus_numerus, 'sed in hominibus plures inveniuntur mali quam boni; secundum illud Eccle. I, stultorum infinitus est numerus', 'but there are more wicked men to be found than good; according to Eccles. 1:15: The number of fools is infinite').
st_cite(si_plures_remanserunt_non_de_omnibus_ordinibus, 'Angeli distinguuntur secundum personas, et secundum ordines; si igitur plures personae angelicae remanserunt, videtur etiam quod non de omnibus ordinibus aliqui peccaverunt', 'the angels are distinguished according to persons and orders; therefore if more angelic persons stood firm, it would appear that those who sinned were not from all the orders').
st_cite(de_omnibus_ordinibus_aliqui, '(implicitum:) de omnibus ordinibus aliqui peccaverunt', '(implicit:) some of every order sinned').
st_cite(plures_nobiscum_quam_cum_illis, 'dicitur IV Reg. VI, plures nobiscum sunt quam cum illis; quod exponitur de bonis Angelis qui sunt nobiscum in auxilium, et de malis qui nobis adversantur', 'it is said (4 Kgs. 6:16): There are more with us than with them: which is expounded of the good angels who are with us to aid us, and the wicked spirits who are our foes').
st_cite(peccatum_contra_naturalem_inclinationem, 'plures Angeli permanserunt quam peccaverunt; quia peccatum est contra naturalem inclinationem', 'more angels stood firm than sinned; because sin is contrary to the natural inclination').
st_cite(quae_contra_naturam_ut_in_paucioribus, 'ea vero quae contra naturam fiunt, ut in paucioribus accidunt; natura enim consequitur suum effectum vel semper, vel ut in pluribus', 'while that which is against the natural order happens with less frequency; for nature procures its effects either always, or more often than not').
st_cite(in_angelis_non_nisi_natura_intellectualis, 'in Angelis autem non est nisi natura intellectualis; unde non est similis ratio', 'in the angels there is only an intellectual nature; hence the argument does not hold').
