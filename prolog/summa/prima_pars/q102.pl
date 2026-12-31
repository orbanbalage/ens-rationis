/*  summa/prima_pars/q102.pl -- I q.102, man's abode, which is
    paradise.

    De loco hominis, qui est Paradisus: paradise is a corporeal place,
    in the east (a.1), fit for human habitation in the state of the first
    immortality (a.2); man was placed there to dress and keep it (a.3),
    but was not made there (a.4).  Texts are in
    summa/data/prima_pars/q102.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum Paradisus sit locus corporeus.

conclusio(st(i, 102, 1), prop(a, paradisus, a_corporeal_place)).
conclusio(st(i, 102, 1), prop(a, paradisus, situated_in_the_east)).

ratio(st(i, 102, 1), obj(1),
      [ paradisus_pertingit_usque_ad_lunarem_circulum - prop(a, paradisus, reaching_to_the_lunar_circle),
        nullus_locus_terrenus_talis_esse_potest - prop(e, reaching_to_the_lunar_circle, a_corporeal_place) ],
      prop(e, paradisus, a_corporeal_place)).
ratio(st(i, 102, 1), obj(2),
      [ scriptura_commemorat_quatuor_flumina_in_paradiso_oriri - prop(a, paradisus, a_place_where_the_four_rivers_rise),
        illa_flumina_alibi_habent_manifestas_origines - prop(e, a_place_where_the_four_rivers_rise, a_corporeal_place) ],
      prop(e, paradisus, a_corporeal_place)).
ratio(st(i, 102, 1), obj(3),
      [ nullam_mentionem_faciunt_de_loco_paradisi - prop(a, paradisus, unmentioned_by_those_who_explored_the_habitable_earth),
        implicitum_locus_corporeus_ab_inquirentibus_mentionem_haberet - prop(e, unmentioned_by_those_who_explored_the_habitable_earth, a_corporeal_place) ],
      prop(e, paradisus, a_corporeal_place)).
ratio(st(i, 102, 1), obj(4),
      [ in_paradiso_describitur_lignum_vitae_esse - prop(a, paradisus, a_place_where_the_tree_of_life_is),
        lignum_vitae_est_aliquid_spirituale - prop(e, a_place_where_the_tree_of_life_is, a_corporeal_place) ],
      prop(e, paradisus, a_corporeal_place)).
%   Obj 5: if paradise is corporeal its trees are, and corporeal trees
%   were produced on the third day; but its trees were planted after the
%   six days.
ratio(st(i, 102, 1), obj(5),
      [ si_paradisus_est_locus_corporalis_ligna_producta_tertio_die - if(prop(a, paradisus, a_corporeal_place), prop(a, paradisus, a_place_whose_trees_were_produced_on_the_third_day)),
        de_plantatione_lignorum_paradisi_legitur_post_opera_sex_dierum - prop(e, paradisus, a_place_whose_trees_were_produced_on_the_third_day) ],
      prop(e, paradisus, a_corporeal_place)).
%   Sed contra: of the three opinions Augustine favours the one that
%   takes paradise both corporeally and spiritually.
ratio(st(i, 102, 1), sed_contra,
      [ tertia_eorum_qui_utroque_modo_paradisum_accipiunt - prop(a, paradisus, both_corporeal_and_spiritual),
        implicitum_quod_utroque_modo_accipitur_est_locus_corporeus - prop(a, both_corporeal_and_spiritual, a_corporeal_place) ],
      prop(a, paradisus, a_corporeal_place)).
%   What Scripture says of paradise is set down as history, and there the
%   truth of the history is held as the foundation of every spiritual
%   exposition.
ratio(st(i, 102, 1), respondeo(1),
      [ ea_quae_de_paradiso_dicuntur_per_modum_narrationis_historicae_proponuntur - prop(a, paradisus, set_forth_in_scripture_as_history),
        est_pro_fundamento_tenenda_veritas_historiae - prop(a, set_forth_in_scripture_as_history, a_corporeal_place) ],
      prop(a, paradisus, a_corporeal_place)).
%   It is fittingly in the east, for it was set in the noblest part of
%   the earth, and the east is the right hand of the heavens.
ratio(st(i, 102, 1), respondeo(2),
      [ credendum_est_quod_in_nobilissimo_loco_totius_terrae_sit_constitutus - prop(a, paradisus, situated_in_the_noblest_place_of_the_whole_earth),
        oriens_est_dextera_caeli_dextera_nobilior_quam_sinistra - prop(a, situated_in_the_noblest_place_of_the_whole_earth, situated_in_the_east) ],
      prop(a, paradisus, situated_in_the_east)).
%   Ad 2: the rivers whose sources are known went underground and broke
%   out elsewhere.
ratio(st(i, 102, 1), ad(2),
      [ flumina_alicubi_isse_sub_terras_et_locis_aliis_erupisse - prop(i, a_place_where_the_four_rivers_rise, a_corporeal_place) ],
      prop(i, a_place_where_the_four_rivers_rise, a_corporeal_place)).
%   Ad 3: the place is shut off from our habitation by mountains, seas
%   or a torrid region.
ratio(st(i, 102, 1), ad(3),
      [ locus_ille_seclusus_est_a_nostra_habitatione - prop(i, unmentioned_by_those_who_explored_the_habitable_earth, a_corporeal_place) ],
      prop(i, unmentioned_by_those_who_explored_the_habitable_earth, a_corporeal_place)).
%   Ad 4: the tree of life is a material tree, which also signified
%   something spiritually.
ratio(st(i, 102, 1), ad(4),
      [ lignum_vitae_est_quaedam_materialis_arbor - prop(i, a_place_where_the_tree_of_life_is, a_corporeal_place) ],
      prop(i, a_place_where_the_tree_of_life_is, a_corporeal_place)).
%   Ad 5: by Augustine, on the third day the plants were produced only in
%   their seminal reasons, and after the six days in act (by the other
%   saints, the planting is told by recapitulation).
ratio(st(i, 102, 1), ad(5),
      [ post_opera_sex_dierum_productae_sunt_plantae_paradisi_in_actu - prop(a, paradisus, a_place_whose_trees_were_produced_in_act_after_the_six_days) ],
      prop(a, paradisus, a_place_whose_trees_were_produced_in_act_after_the_six_days)).

solutio(st(i, 102, 1), 1, distinguo(paradisus_pertingit_usque_ad_lunarem_circulum, sensus(secundum_similitudinem_perpetuae_temperiei_aeris), sensus(secundum_situs_eminentiam))).
solutio(st(i, 102, 1), 2, nego(illa_flumina_alibi_habent_manifestas_origines)).
solutio(st(i, 102, 1), 3, nego(implicitum_locus_corporeus_ab_inquirentibus_mentionem_haberet)).
solutio(st(i, 102, 1), 4, nego(lignum_vitae_est_aliquid_spirituale)).
solutio(st(i, 102, 1), 5, nego(si_paradisus_est_locus_corporalis_ligna_producta_tertio_die)).

st_cite(paradisus_pertingit_usque_ad_lunarem_circulum, 'dicit enim Beda quod Paradisus pertingit usque ad lunarem circulum', 'says that "paradise reaches to the lunar circle."').
st_cite(nullus_locus_terrenus_talis_esse_potest, 'sed nullus locus terrenus talis esse potest, tum quia contra naturam terrae esset quod tantum elevaretur; tum etiam quia sub globo lunari est regio ignis, qui terram consumeret', 'but no earthly place answers that description, both because it is contrary to the nature of the earth to be raised up so high, and because beneath the moon is the region of fire, which would consume the earth').
st_cite(scriptura_commemorat_quatuor_flumina_in_paradiso_oriri, 'Scriptura commemorat quatuor flumina in Paradiso oriri, ut patet Gen. II', 'Scripture mentions four rivers as rising in paradise (Gn. 2:10)').
st_cite(illa_flumina_alibi_habent_manifestas_origines, 'illa autem flumina quae ibi nominantur, alibi habent manifestas origines; ut patet etiam per philosophum in libro Meteor.', 'but the rivers there mentioned have visible sources elsewhere, as is clear from the Philosopher (Meteor. i)').
st_cite(nullam_mentionem_faciunt_de_loco_paradisi, 'aliqui diligentissime inquisierunt omnia loca terrae habitabilis, qui tamen nullam mentionem faciunt de loco Paradisi', 'although men have explored the entire habitable world, yet none have made mention of the place of paradise').
st_cite(implicitum_locus_corporeus_ab_inquirentibus_mentionem_haberet, '(implicitum:) locus corporeus terrae habitabilis ab his qui omnia loca diligentissime inquisierunt, mentionem haberet', '(implicit:) a corporeal place on the habitable earth would be mentioned by those who explored every place').
st_cite(in_paradiso_describitur_lignum_vitae_esse, 'in Paradiso describitur lignum vitae esse', 'the tree of life is described as growing in paradise').
st_cite(lignum_vitae_est_aliquid_spirituale, 'sed lignum vitae est aliquid spirituale, dicitur enim Prov. III, de sapientia, quod est lignum vitae his qui apprehendunt eam', 'but the tree of life is a spiritual thing, for it is written of Wisdom that "She is a tree of life to them that lay hold on her" (Prov. 3:18)').
st_cite(si_paradisus_est_locus_corporalis_ligna_producta_tertio_die, 'si Paradisus est locus corporalis, oportet quod et ligna Paradisi sint corporalia ... cum corporalia ligna sint producta tertio die', 'if paradise be a corporeal place, the trees also of paradise must be corporeal ... for corporeal trees were produced on the third day').
st_cite(de_plantatione_lignorum_paradisi_legitur_post_opera_sex_dierum, 'de plantatione autem lignorum Paradisi legitur Gen. II, post opera sex dierum', 'while the planting of the trees of paradise is recorded after the work of the six days').
st_cite(tertia_eorum_qui_utroque_modo_paradisum_accipiunt, 'tres sunt de Paradiso generales sententiae ... tertia eorum qui utroque modo Paradisum accipiunt, quam mihi fateor placere sententiam', '"Three general opinions prevail about paradise ... while others, whose opinion, I confess, hold that paradise was both corporeal and spiritual."').
st_cite(implicitum_quod_utroque_modo_accipitur_est_locus_corporeus, '(implicitum:) quod et corporaliter et spiritualiter accipitur, est locus corporeus', '(implicit:) what is both corporeal and spiritual is a corporeal place').
st_cite(ea_quae_de_paradiso_dicuntur_per_modum_narrationis_historicae_proponuntur, 'ea enim quae de Paradiso in Scriptura dicuntur, per modum narrationis historicae proponuntur', 'for whatever Scripture tells us about paradise is set down as matter of history').
st_cite(est_pro_fundamento_tenenda_veritas_historiae, 'in omnibus autem quae sic Scriptura tradit, est pro fundamento tenenda veritas historiae, et desuper spirituales expositiones fabricandae. Est ergo Paradisus, ut Isidorus dicit in libro Etymol., locus in orientis partibus constitutus', 'and wherever Scripture makes use of this method, we must hold to the historical truth of the narrative as a foundation of whatever spiritual explanation we may offer. And so paradise, as Isidore says (Etym. xiv, 3), "is a place situated in the east"').
st_cite(credendum_est_quod_in_nobilissimo_loco_totius_terrae_sit_constitutus, 'quia credendum est quod in nobilissimo loco totius terrae sit constitutus', 'for it is to be believed that it was situated in the most excellent part of the earth').
st_cite(oriens_est_dextera_caeli_dextera_nobilior_quam_sinistra, 'cum autem oriens sit dextera caeli, ut patet per philosophum in II de caelo; dextera autem est nobilior quam sinistra', 'now the east is the right hand on the heavens, as the Philosopher explains (De Coel. ii, 2); and the right hand is nobler than the left').
st_cite(flumina_alicubi_isse_sub_terras_et_locis_aliis_erupisse, 'credendum est, quoniam locus Paradisi a cognitione hominum est remotissimus, flumina, quorum fontes noti esse dicuntur, alicubi isse sub terras, et post tractus prolixarum regionum, locis aliis erupisse', '"It is probable that man has no idea where paradise was, and that the rivers, whose sources are said to be known, flowed for some distance underground, and then sprang up elsewhere."').
st_cite(locus_ille_seclusus_est_a_nostra_habitatione, 'locus ille seclusus est a nostra habitatione aliquibus impedimentis vel montium, vel marium, vel alicuius aestuosae regionis, quae pertransiri non potest', 'the situation of paradise is shut off from the habitable world by mountains, or seas, or some torrid region, which cannot be crossed').
st_cite(lignum_vitae_est_quaedam_materialis_arbor, 'lignum vitae est quaedam materialis arbor, sic dicta quia eius fructus habebat virtutem conservandi vitam', 'the tree of life is a material tree, and so called because its fruit was endowed with a life-preserving power').
st_cite(post_opera_sex_dierum_productae_sunt_plantae_paradisi_in_actu, 'secundum Augustinum, tertio die productae sunt plantae non in actu, sed secundum quasdam rationes seminales; sed post opera sex dierum productae sunt plantae tam Paradisi quam aliae in actu', 'according to Augustine (Gen. ad lit. v, 5, viii, 3), the plants were not actually produced on the third day, but in their seminal virtues; whereas, after the work of the six days, the plants, both of paradise and others, were actually produced').

%   ================================================================
%   a.2  Utrum Paradisus sit locus conveniens habitationi humanae.

conclusio(st(i, 102, 2), prop(a, paradisus, a_place_fit_for_human_habitation)).

%   Obj 1: man and angel are alike ordered to beatitude, and the angel
%   dwelt from the first in the place of the blessed.
ratio(st(i, 102, 2), obj(1),
      [ angelus_statim_factus_est_habitator_loci_beatorum - prop(a, a_place_fit_for_human_habitation, the_abode_of_the_blessed),
        implicitum_paradisus_non_est_caelum_empyreum - prop(e, paradisus, the_abode_of_the_blessed) ],
      prop(e, paradisus, a_place_fit_for_human_habitation)).
%   Obj 2: a place is due to man either by his soul (heaven) or by his
%   body (no other than the other animals').
ratio(st(i, 102, 2), obj(2),
      [ si_locus_debetur_homini_aut_ratione_animae_aut_ratione_corporis - prop(a, a_place_fit_for_human_habitation, either_heaven_or_a_place_common_to_the_other_animals),
        implicitum_paradisus_neque_caelum_neque_locus_communis_animalibus - prop(e, paradisus, either_heaven_or_a_place_common_to_the_other_animals) ],
      prop(e, paradisus, a_place_fit_for_human_habitation)).
%   Obj 3: a place in which nothing is contained is in vain, and after
%   sin paradise is not man's dwelling.
ratio(st(i, 102, 2), obj(3),
      [ frustra_est_locus_in_quo_nullum_locatum_continetur - if(prop(a, paradisus, a_place_fit_for_human_habitation), prop(a, paradisus, instituted_by_god_in_vain)),
        implicitum_nihil_a_deo_in_vanum_institutum - prop(e, paradisus, instituted_by_god_in_vain) ],
      prop(e, paradisus, a_place_fit_for_human_habitation)).
ratio(st(i, 102, 2), obj(4),
      [ homini_cum_sit_temperatae_complexionis_congruus_est_locus_temperatus - prop(a, a_place_fit_for_human_habitation, a_temperate_place),
        locus_paradisi_non_est_locus_temperatus - prop(e, paradisus, a_temperate_place) ],
      prop(e, paradisus, a_place_fit_for_human_habitation)).
ratio(st(i, 102, 2), sed_contra,
      [ est_divina_regio_et_digna_eius_qui_secundum_imaginem_dei_erat_conversatio - prop(a, paradisus, a_dwelling_worthy_of_him_who_was_made_to_gods_image),
        implicitum_digna_conversatio_hominis_est_locus_conveniens - prop(a, a_dwelling_worthy_of_him_who_was_made_to_gods_image, a_place_fit_for_human_habitation) ],
      prop(a, paradisus, a_place_fit_for_human_habitation)).
%   Man was immortal by a power of the soul preserving the body; the body
%   is corrupted from within (warded off by food) and chiefly from
%   without by distempered air (warded off by temperate air); and in
%   paradise both were found.
ratio(st(i, 102, 2), respondeo,
      [ est_locus_temperato_et_tenuissimo_et_purissimo_aere_circumfulgens - prop(a, paradisus, a_place_of_temperate_air_and_ever_flowering_plants),
        huic_corruptioni_maxime_occurritur_per_temperiem_aeris - prop(a, a_place_of_temperate_air_and_ever_flowering_plants, a_place_fit_for_human_habitation) ],
      prop(a, paradisus, a_place_fit_for_human_habitation)).
%   Ad 2: there is no natural place of the soul; paradise was fit for
%   man both as to soul and body, inasmuch as his soul could preserve
%   his body, which belonged to no other animal.
ratio(st(i, 102, 2), ad(2),
      [ implicitum_paradisus_neque_caelum_neque_locus_communis_animalibus - prop(e, paradisus, either_heaven_or_a_place_common_to_the_other_animals),
        paradisus_terrestris_erat_locus_congruens_homini_quantum_ad_animam_et_corpus - prop(a, paradisus, a_place_fit_for_human_habitation) ],
      prop(o, a_place_fit_for_human_habitation, either_heaven_or_a_place_common_to_the_other_animals)).
%   Ad 3: it is not in vain, as the immortality man would not keep was
%   not given in vain: they show God's kindness and what man lost.
ratio(st(i, 102, 2), ad(3),
      [ per_huiusmodi_ostenditur_benignitas_dei_ad_hominem - prop(a, paradisus, a_place_showing_gods_kindness_to_man_and_what_man_lost_by_sin) ],
      prop(a, paradisus, a_place_showing_gods_kindness_to_man_and_what_man_lost_by_sin)).
%   Ad 4: whatever be the truth about the equator, paradise is to be held
%   to be in a most temperate place.
ratio(st(i, 102, 2), ad(4),
      [ credendum_est_paradisum_in_loco_temperatissimo_constitutum_esse - prop(a, paradisus, a_temperate_place) ],
      prop(a, paradisus, a_temperate_place)).

solutio(st(i, 102, 2), 1, distinguo(angelus_statim_factus_est_habitator_loci_beatorum, sensus(homini_ratione_beatitudinis_finalis), sensus(homini_secundum_suam_naturam_a_principio))).
solutio(st(i, 102, 2), 2, nego(si_locus_debetur_homini_aut_ratione_animae_aut_ratione_corporis)).
solutio(st(i, 102, 2), 3, nego(frustra_est_locus_in_quo_nullum_locatum_continetur)).
solutio(st(i, 102, 2), 4, nego(locus_paradisi_non_est_locus_temperatus)).

st_cite(angelus_statim_factus_est_habitator_loci_beatorum, 'homo enim et Angelus similiter ad beatitudinem ordinantur. Sed Angelus statim a principio factus est habitator loci beatorum, scilicet caeli Empyrei', 'for man and angels are similarly ordered to beatitude. But the angels from the very beginning of their existence were made to dwell in the abode of the blessed ... the empyrean heaven').
st_cite(implicitum_paradisus_non_est_caelum_empyreum, '(implicitum:) Paradisus terrestris non est caelum Empyreum', '(implicit:) the earthly paradise is not the empyrean heaven').
st_cite(si_locus_debetur_homini_aut_ratione_animae_aut_ratione_corporis, 'si locus aliquis debetur homini, aut debetur ei ratione animae, aut ratione corporis. Si ratione animae, debetur ei pro loco caelum ... Ratione autem corporis, non debetur ei alius locus quam aliis animalibus', 'if some definite place were required for man''s abode, this would be required on the part either of the soul or of the body. If on the part of the soul, the place would be in heaven ... On the part of the body, there was no need for any other place than the one provided for other animals').
st_cite(implicitum_paradisus_neque_caelum_neque_locus_communis_animalibus, '(implicitum:) Paradisus neque caelum est, neque locus aliis animalibus communis', '(implicit:) paradise is neither heaven nor a place common to the other animals').
st_cite(frustra_est_locus_in_quo_nullum_locatum_continetur, 'frustra est locus in quo nullum locatum continetur. Sed post peccatum Paradisus non est locus habitationis humanae', 'a place which contains nothing is useless. But after sin, paradise was not occupied by man').
st_cite(implicitum_nihil_a_deo_in_vanum_institutum, '(implicitum:) nihil a Deo in vanum institutum est', '(implicit:) nothing was made by God to no purpose').
st_cite(homini_cum_sit_temperatae_complexionis_congruus_est_locus_temperatus, 'homini, cum sit temperatae complexionis congruus est locus temperatus', 'since man is of an even temperament, a fitting place for him should be of even temperature').
st_cite(locus_paradisi_non_est_locus_temperatus, 'sed locus Paradisi non est locus temperatus, dicitur enim esse sub aequinoctiali circulo, qui locus videtur esse calidissimus', 'but paradise was not of an even temperature; for it is said to have been on the equator, a situation of extreme heat').
st_cite(est_divina_regio_et_digna_eius_qui_secundum_imaginem_dei_erat_conversatio, 'Damascenus dicit de Paradiso, quod est divina regio, et digna eius qui secundum imaginem Dei erat, conversatio', 'Damascene says (De Fide Orth. ii, 11): "Paradise was a divinely ordered region, and worthy of him who was made to God''s image."').
st_cite(implicitum_digna_conversatio_hominis_est_locus_conveniens, '(implicitum:) conversatio digna eius qui secundum imaginem Dei erat, est locus conveniens habitationi humanae', '(implicit:) a dwelling worthy of him who was made to God''s image is a place fit for human habitation').
st_cite(est_locus_temperato_et_tenuissimo_et_purissimo_aere_circumfulgens, 'in Paradiso autem utrumque invenitur, quia, ut Damascenus dicit, est locus temperato et tenuissimo et purissimo aere circumfulgens, plantis semper floridis comatus', 'in paradise both conditions were found; because, as Damascene says (De Fide Orth. ii, 11): "Paradise was permeated with the all pervading brightness of a temperate, pure, and exquisite atmosphere, and decked with ever-flowering plants."').
st_cite(huic_corruptioni_maxime_occurritur_per_temperiem_aeris, 'ab interiori quidem corrumpitur per consumptionem humidi, et per senectutem, ut supra dictum est, cui corruptioni occurrere poterat primus homo per esum ciborum. Inter ea vero quae exterius corrumpunt, praecipuum videtur esse distemperatus aer, unde huic corruptioni maxime occurritur per temperiem aeris', 'from within, the body is corrupted by the consumption of the humors, and by old age ... and man was able to ward off such corruption by food. Among those things which corrupt the body from without, the chief seems to be an atmosphere of unequal temperature; and to such corruption a remedy is found in an atmosphere of equable nature').
st_cite(paradisus_terrestris_erat_locus_congruens_homini_quantum_ad_animam_et_corpus, 'Paradisus ergo terrestris erat locus congruens homini et quantum ad animam et quantum ad corpus, inquantum scilicet in anima erat vis praeservandi corpus humanum a corruptione. Quod non competebat aliis animalibus', 'for the earthly paradise was a place adapted to man, as regards both his body and his soul, that is, inasmuch as in his soul was the force which preserved the human body from corruption. This could not be said of the other animals').
st_cite(per_huiusmodi_ostenditur_benignitas_dei_ad_hominem, 'non propter hoc locus est frustra, quia non est ibi hominum habitatio post peccatum, sicut etiam non frustra fuit homini attributa immortalitas quaedam, quam conservaturus non erat. Per huiusmodi enim ostenditur benignitas Dei ad hominem, et quid homo peccando amiserit', 'paradise did not become useless through being unoccupied by man after sin, just as immortality was not conferred on man in vain, though he was to lose it. For thereby we learn God''s kindness to man, and what man lost by sin').
st_cite(credendum_est_paradisum_in_loco_temperatissimo_constitutum_esse, 'quidquid autem de hoc sit, credendum est Paradisum in loco temperatissimo constitutum esse, vel sub aequinoctiali vel alibi', 'but whatever be the truth of the matter, we must hold that paradise was situated in a most temperate situation, whether on the equator or elsewhere').

%   ================================================================
%   a.3  Utrum homo sit positus in Paradiso ut operaretur et custodiret
%        illum.  The objections are answered together ("per hoc patet
%        responsio ad obiecta"), so each denied premiss is shown false
%        by a respondeo ratio.

conclusio(st(i, 102, 3), prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it)).

ratio(st(i, 102, 3), obj(1),
      [ agricultura_introducta_est_in_poenam_peccati - prop(a, placed_in_paradise_to_dress_and_keep_it, subject_to_a_punishment_of_sin),
        quod_introductum_est_in_poenam_peccati_non_fuisset_in_paradiso - prop(e, primus_homo, subject_to_a_punishment_of_sin) ],
      prop(e, primus_homo, placed_in_paradise_to_dress_and_keep_it)).
ratio(st(i, 102, 3), obj(2),
      [ custodia_non_est_necessaria_ubi_non_timetur_violentus_invasor - prop(a, placed_in_paradise_to_dress_and_keep_it, fearing_a_violent_invader),
        in_paradiso_nullus_timebatur_violentus_invasor - prop(e, primus_homo, fearing_a_violent_invader) ],
      prop(e, primus_homo, placed_in_paradise_to_dress_and_keep_it)).
ratio(st(i, 102, 3), obj(3),
      [ videtur_sequi_quod_homo_factus_sit_propter_paradisum - prop(a, placed_in_paradise_to_dress_and_keep_it, made_for_the_sake_of_paradise),
        et_non_e_converso_quod_videtur_esse_falsum - prop(e, primus_homo, made_for_the_sake_of_paradise) ],
      prop(e, primus_homo, placed_in_paradise_to_dress_and_keep_it)).
ratio(st(i, 102, 3), sed_contra,
      [ posuit_illum_in_paradiso_voluptatis_ut_operaretur_et_custodiret_illum - prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it) ],
      prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it)).
%   Of Augustine's two readings, the second: man dressed and kept
%   paradise (the first, that God worked in man and kept him, is granted
%   too).
ratio(st(i, 102, 3), respondeo(1),
      [ alio_modo_ut_homo_operaretur_et_custodiret_paradisum - prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it) ],
      prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it)).
%   That dressing would not have been laborious, as after sin, but
%   pleasant (against obj 1).
ratio(st(i, 102, 3), respondeo(2),
      [ nec_illa_operatio_esset_laboriosa_sed_iucunda - prop(e, primus_homo, subject_to_a_punishment_of_sin),
        alio_modo_ut_homo_operaretur_et_custodiret_paradisum - prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it) ],
      prop(o, placed_in_paradise_to_dress_and_keep_it, subject_to_a_punishment_of_sin)).
%   That keeping was not against invaders, but lest he lose paradise by
%   sin (against obj 2).
ratio(st(i, 102, 3), respondeo(3),
      [ custodia_non_esset_contra_invasores - prop(e, primus_homo, fearing_a_violent_invader),
        alio_modo_ut_homo_operaretur_et_custodiret_paradisum - prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it) ],
      prop(o, placed_in_paradise_to_dress_and_keep_it, fearing_a_violent_invader)).
%   All this was for man's good: paradise is ordered to man, not
%   conversely (against obj 3).
ratio(st(i, 102, 3), respondeo(4),
      [ paradisus_ordinatur_ad_bonum_hominis_et_non_e_converso - prop(e, primus_homo, made_for_the_sake_of_paradise),
        alio_modo_ut_homo_operaretur_et_custodiret_paradisum - prop(a, primus_homo, placed_in_paradise_to_dress_and_keep_it) ],
      prop(o, placed_in_paradise_to_dress_and_keep_it, made_for_the_sake_of_paradise)).

solutio(st(i, 102, 3), 1, nego(agricultura_introducta_est_in_poenam_peccati)).
solutio(st(i, 102, 3), 2, nego(custodia_non_est_necessaria_ubi_non_timetur_violentus_invasor)).
solutio(st(i, 102, 3), 3, nego(videtur_sequi_quod_homo_factus_sit_propter_paradisum)).

st_cite(agricultura_introducta_est_in_poenam_peccati, 'sed agricultura introducta est in poenam peccati, ut dicitur Gen. III', 'but the cultivation of the soil was a punishment of sin (Gn. 3:17)').
st_cite(quod_introductum_est_in_poenam_peccati_non_fuisset_in_paradiso, 'quod enim introductum est in poenam peccati, non fuisset in Paradiso in statu innocentiae', 'for what was brought on him as a punishment of sin would not have existed in paradise in the state of innocence').
st_cite(custodia_non_est_necessaria_ubi_non_timetur_violentus_invasor, 'custodia non est necessaria, ubi non timetur violentus invasor', 'there is no need of a keeper when there is no fear of trespass with violence').
st_cite(in_paradiso_nullus_timebatur_violentus_invasor, 'sed in Paradiso nullus timebatur violentus invasor', 'but in paradise there was no fear of trespass with violence').
st_cite(videtur_sequi_quod_homo_factus_sit_propter_paradisum, 'si homo positus est in Paradiso ut operaretur et custodiret ipsum, videtur sequi quod homo factus sit propter Paradisum', 'if man was placed in paradise to dress and keep it, man would apparently have been made for the sake of paradise').
st_cite(et_non_e_converso_quod_videtur_esse_falsum, 'et non e converso, quod videtur esse falsum', 'and not contrariwise; which seems to be false').
st_cite(posuit_illum_in_paradiso_voluptatis_ut_operaretur_et_custodiret_illum, 'dicitur Gen. II, tulit dominus Deus hominem, et posuit illum in Paradiso voluptatis, ut operaretur et custodiret illum', 'it is written (Gn. 2: 15): "The Lord God took man and placed in the paradise of pleasure, to dress and keep it."').
st_cite(alio_modo_ut_homo_operaretur_et_custodiret_paradisum, 'alio modo potest intelligi, ut homo operaretur et custodiret Paradisum', 'secondly, that man might dress and keep paradise').
st_cite(nec_illa_operatio_esset_laboriosa_sed_iucunda, 'nec tamen illa operatio esset laboriosa, sicut post peccatum, sed fuisset iucunda, propter experientiam virtutis naturae', 'which dressing would not have involved labor, as it did after sin; but would have been pleasant on account of man''s practical knowledge of the powers of nature').
st_cite(custodia_non_esset_contra_invasores, 'custodia etiam illa non esset contra invasores, sed esset ad hoc quod homo sibi Paradisum custodiret, ne ipsum peccando amitteret', 'nor would man have kept paradise against a trespasser; but he would have striven to keep paradise for himself lest he should lose it by sin').
st_cite(paradisus_ordinatur_ad_bonum_hominis_et_non_e_converso, 'et hoc totum in bonum hominis cedebat, et sic Paradisus ordinatur ad bonum hominis, et non e converso', 'all of which was for man''s good; wherefore paradise was ordered to man''s benefit, and not conversely').

%   ================================================================
%   a.4  Utrum homo sit factus in Paradiso.

conclusio(st(i, 102, 4), prop(e, primus_homo, made_in_paradise)).

ratio(st(i, 102, 4), obj(1),
      [ paradisus_fuit_locus_congruus_habitationi_humanae_ante_peccatum - prop(a, primus_homo, one_for_whom_paradise_was_a_fitting_abode),
        angelus_in_loco_suae_habitationis_creatus_fuit - prop(a, one_for_whom_paradise_was_a_fitting_abode, made_in_paradise) ],
      prop(a, primus_homo, made_in_paradise)).
ratio(st(i, 102, 4), obj(2),
      [ homo_conservatus_fuisset_in_paradiso - prop(a, primus_homo, one_who_would_have_been_preserved_in_paradise),
        alia_animalia_conservantur_in_loco_suae_generationis - prop(a, one_who_would_have_been_preserved_in_paradise, made_in_paradise) ],
      prop(a, primus_homo, made_in_paradise)).
ratio(st(i, 102, 4), obj(3),
      [ vir_dignior_est_muliere - prop(a, primus_homo, worthier_than_the_woman),
        mulier_in_paradiso_facta_fuit - prop(a, worthier_than_the_woman, made_in_paradise) ],
      prop(a, primus_homo, made_in_paradise)).
%   Sed contra: God "took man and placed him in paradise".
ratio(st(i, 102, 4), sed_contra,
      [ tulit_deus_hominem_et_posuit_eum_in_paradiso - prop(a, primus_homo, taken_by_god_and_placed_in_paradise),
        implicitum_quod_in_locum_transfertur_non_est_in_eo_factum - prop(e, taken_by_god_and_placed_in_paradise, made_in_paradise) ],
      prop(e, primus_homo, made_in_paradise)).
%   Paradise befitted man by the incorruption of the first state, which
%   was not his by nature but by a supernatural gift; so that it might be
%   imputed to grace, God made him outside paradise and then placed him
%   there.
ratio(st(i, 102, 4), respondeo,
      [ incorruptio_illa_non_erat_hominis_secundum_naturam_sed_ex_supernaturali_dono - prop(a, primus_homo, one_whose_incorruption_was_by_a_supernatural_gift_of_god),
        ut_hoc_gratiae_dei_imputaretur_deus_hominem_extra_paradisum_fecit - prop(e, one_whose_incorruption_was_by_a_supernatural_gift_of_god, made_in_paradise) ],
      prop(e, primus_homo, made_in_paradise)).
%   Ad 3: the woman was made in paradise not for her own dignity but for
%   that of the principle from which her body was formed.
ratio(st(i, 102, 4), ad(3),
      [ mulier_facta_fuit_in_paradiso_non_propter_dignitatem_suam - prop(e, primus_homo, made_in_paradise),
        vir_dignior_est_muliere - prop(a, primus_homo, worthier_than_the_woman) ],
      prop(o, worthier_than_the_woman, made_in_paradise)).

solutio(st(i, 102, 4), 1, distinguo(angelus_in_loco_suae_habitationis_creatus_fuit, sensus(de_loco_qui_congruit_secundum_naturam), sensus(de_loco_qui_congruit_ex_supernaturali_dono))).
solutio(st(i, 102, 4), 2, distinguo(alia_animalia_conservantur_in_loco_suae_generationis, sensus(de_locis_quae_congruunt_animalibus_secundum_naturam), sensus(de_loco_conservationis_ex_dono_gratiae))).
solutio(st(i, 102, 4), 3, nego(mulier_in_paradiso_facta_fuit)).

st_cite(paradisus_fuit_locus_congruus_habitationi_humanae_ante_peccatum, 'sed Paradisus fuit locus congruus habitationi humanae ante peccatum', 'but before sin paradise was a fitting abode for man').
st_cite(angelus_in_loco_suae_habitationis_creatus_fuit, 'Angelus enim in loco suae habitationis creatus fuit, scilicet in caelo Empyreo', 'for the angel was created in his dwelling-place, namely, the empyrean heaven').
st_cite(homo_conservatus_fuisset_in_paradiso, 'homo autem conservatus fuisset in Paradiso, ut dictum est', 'now man would have remained in paradise after he was created').
st_cite(alia_animalia_conservantur_in_loco_suae_generationis, 'alia animalia conservantur in loco suae generationis; sicut pisces in aquis, et animalia gressibilia in terra, unde producta sunt', 'other animals remain in the place where they are produced, as the fish in the water, and walking animals on the earth from which they were made').
st_cite(vir_dignior_est_muliere, 'sed vir dignior est muliere', 'but man is greater than woman').
st_cite(mulier_in_paradiso_facta_fuit, 'mulier in Paradiso facta fuit', 'woman was made in paradise').
st_cite(tulit_deus_hominem_et_posuit_eum_in_paradiso, 'dicitur Gen. II, tulit Deus hominem, et posuit eum in Paradiso', 'it is written (Gn. 2:15): "God took man and placed him in paradise."').
st_cite(implicitum_quod_in_locum_transfertur_non_est_in_eo_factum, '(implicitum:) quod in aliquem locum transfertur et ponitur, non est in eo factum', '(implicit:) what is taken and placed in a place was not made in it').
st_cite(incorruptio_illa_non_erat_hominis_secundum_naturam_sed_ex_supernaturali_dono, 'Paradisus fuit locus congruus habitationi humanae, quantum ad incorruptionem primi status. Incorruptio autem illa non erat hominis secundum naturam, sed ex supernaturali Dei dono', 'paradise was a fitting abode for man as regards the incorruptibility of the primitive state. Now this incorruptibility was man''s, not by nature, but by a supernatural gift of God').
st_cite(ut_hoc_gratiae_dei_imputaretur_deus_hominem_extra_paradisum_fecit, 'ut ergo hoc gratiae Dei imputaretur, non humanae naturae, Deus hominem extra Paradisum fecit, et postea ipsum in Paradiso posuit', 'therefore that this might be attributed to God, and not to human nature, God made man outside of paradise, and afterwards placed him there').
st_cite(mulier_facta_fuit_in_paradiso_non_propter_dignitatem_suam, 'mulier facta fuit in Paradiso non propter dignitatem suam, sed propter dignitatem principii ex quo corpus eius formabatur', 'woman was made in paradise, not by reason of her own dignity, but on account of the dignity of the principle from which her body was formed').
