/*  summa/prima_pars/q091.pl -- I q.91, the production of the first
    man's body.

    De productione corporis primi hominis: the body of the first man was
    made of the slime of the earth (a.1), immediately by God (a.2), and
    given an apt disposition (a.3); and Scripture fittingly describes
    its production (a.4).  Texts are in summa/data/prima_pars/q091.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum corpus primi hominis sit factum de limo terrae.

conclusio(st(i, 91, 1), prop(a, corpus_primi_hominis, made_of_the_slime_of_the_earth)).

ratio(st(i, 91, 1), obj(1),
      [ maioris_virtutis_est_facere_ex_nihilo - if(prop(a, corpus_primi_hominis, a_body_in_whose_production_gods_power_should_be_shown_most), prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)),
        decuit_ut_virtus_dei_maxime_ostenderetur - prop(a, corpus_primi_hominis, a_body_in_whose_production_gods_power_should_be_shown_most) ],
      prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)).
ratio(st(i, 91, 1), obj(2),
      [ non_debuit_fieri_de_corpore_terrestri - if(prop(a, corpus_primi_hominis, a_body_of_the_greatest_nobility), prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)),
        corpus_humanum_habet_maximam_nobilitatem - prop(a, corpus_primi_hominis, a_body_of_the_greatest_nobility) ],
      prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)).
ratio(st(i, 91, 1), obj(3),
      [ magis_debuit_fieri_ex_igne_et_aere - if(prop(a, corpus_primi_hominis, a_body_of_the_greatest_nobility), prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)),
        corpus_humanum_est_dignissimum - prop(a, corpus_primi_hominis, a_body_of_the_greatest_nobility) ],
      prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)).
ratio(st(i, 91, 1), obj(4),
      [ non_est_factum_ex_limo_sed_ex_omnibus_elementis - if(prop(a, corpus_primi_hominis, composed_of_the_four_elements), prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)),
        corpus_humanum_est_compositum_ex_quatuor_elementis - prop(a, corpus_primi_hominis, composed_of_the_four_elements) ],
      prop(e, corpus_primi_hominis, made_of_the_slime_of_the_earth)).
ratio(st(i, 91, 1), sed_contra,
      [ formavit_deus_hominem_de_limo_terrae - prop(a, corpus_primi_hominis, made_of_the_slime_of_the_earth) ],
      prop(a, corpus_primi_hominis, made_of_the_slime_of_the_earth)).
%   Man is in a manner composed of all things: like the heavenly bodies
%   he is removed from contraries by the most equable temperament; such
%   an even mingling needs the lower elements, of less power, to abound
%   in quantity; and earth mingled with water is called slime.
ratio(st(i, 91, 1), respondeo,
      [ habet_elongationem_a_contrariis_per_maximam_aequalitatem - prop(a, corpus_primi_hominis, a_body_of_the_most_equable_mingling_of_the_elements),
        aliter_non_posset_esse_mixtionis_aequalitas - prop(a, a_body_of_the_most_equable_mingling_of_the_elements, a_body_in_which_the_lower_elements_abound_in_quantity),
        limus_dicitur_terra_aquae_permixta - prop(a, a_body_in_which_the_lower_elements_abound_in_quantity, made_of_the_slime_of_the_earth) ],
      prop(a, corpus_primi_hominis, made_of_the_slime_of_the_earth)).
%   Ad 1: the power of God creating was shown in man's body, since its
%   matter was produced by creation.
ratio(st(i, 91, 1), ad(1),
      [ eius_materia_est_per_creationem_producta - prop(a, corpus_primi_hominis, a_body_whose_matter_was_produced_by_creation),
        virtus_dei_creantis_manifestata_est - prop(a, a_body_whose_matter_was_produced_by_creation, a_body_in_whose_production_gods_power_is_shown) ],
      prop(a, corpus_primi_hominis, a_body_in_whose_production_gods_power_is_shown)).
%   Ad 2: though the heavenly body is nobler simply, it is less fitted
%   to the acts of the rational soul, which knows through the senses;
%   and their organs cannot be formed of an impassible body.
ratio(st(i, 91, 1), ad(2),
      [ anima_rationalis_accipit_notitiam_per_sensus - prop(a, corpus_primi_hominis, a_body_having_the_organs_of_the_senses),
        organa_formari_non_possunt_ex_corpore_caelesti - prop(e, a_body_having_the_organs_of_the_senses, made_of_a_heavenly_body) ],
      prop(e, corpus_primi_hominis, made_of_a_heavenly_body)).
%   Ad 3: if fire and air abounded in quantity too, they would draw the
%   rest into themselves, and there would be no even mingling, which
%   the sense of touch requires.
ratio(st(i, 91, 1), ad(3),
      [ aequalitas_commixtionis_est_necessaria_ad_tactum - prop(a, corpus_primi_hominis, a_body_of_the_most_equable_mingling_of_the_elements),
        ignis_et_aer_omnino_ad_se_traherent_alia - prop(e, a_body_of_the_most_equable_mingling_of_the_elements, a_body_in_which_fire_and_air_abound_in_quantity) ],
      prop(e, corpus_primi_hominis, a_body_in_which_fire_and_air_abound_in_quantity)).
%   Ad 4: in the slime of the earth are earth and water binding it; the
%   other elements are less in quantity in man's body, and Scripture,
%   given to an uncultured people, does not name fire and air.
ratio(st(i, 91, 1), ad(4),
      [ alia_elementa_minus_abundant_in_corpore_hominis - prop(a, corpus_primi_hominis, a_body_in_which_the_lower_elements_abound_in_quantity),
        in_limo_terrae_est_terra_et_aqua - prop(a, a_body_in_which_the_lower_elements_abound_in_quantity, made_of_the_slime_of_the_earth) ],
      prop(a, corpus_primi_hominis, made_of_the_slime_of_the_earth)).

solutio(st(i, 91, 1), 1, nego(maioris_virtutis_est_facere_ex_nihilo)).
solutio(st(i, 91, 1), 2, nego(non_debuit_fieri_de_corpore_terrestri)).
solutio(st(i, 91, 1), 3, nego(magis_debuit_fieri_ex_igne_et_aere)).
solutio(st(i, 91, 1), 4, nego(non_est_factum_ex_limo_sed_ex_omnibus_elementis)).

st_cite(maioris_virtutis_est_facere_ex_nihilo, 'maioris enim virtutis est facere aliquid ex nihilo, quam ex aliquo, quia plus distat ab actu non ens quam ens in potentia', 'for it is an act of greater power to make something out of nothing than out of something; because "not being" is farther off from actual existence than "being in potentiality"').
st_cite(decuit_ut_virtus_dei_maxime_ostenderetur, 'sed cum homo sit dignissima creaturarum inferiorum, decuit ut virtus Dei maxime ostenderetur in productione corporis eius', 'but since man is the most honorable of God''s lower creatures, it was fitting that in the production of man''s body, the power of God should be most clearly shown').
st_cite(non_debuit_fieri_de_corpore_terrestri, 'corpora caelestia sunt nobiliora terrenis', 'the heavenly bodies are nobler than earthly bodies').
st_cite(corpus_humanum_habet_maximam_nobilitatem, 'sed corpus humanum habet maximam nobilitatem, cum perficiatur a nobilissima forma, quae est anima rationalis', 'but the human body has the greatest nobility; since it is perfected by the noblest form, which is the rational soul').
st_cite(magis_debuit_fieri_ex_igne_et_aere, 'ignis et aer sunt nobiliora corpora quam terra et aqua, quod ex eorum subtilitate apparet', 'fire and air are nobler than earth and water, as is clear from their subtlety').
st_cite(corpus_humanum_est_dignissimum, 'cum igitur corpus humanum sit dignissimum', 'since the human body is most noble').
st_cite(non_est_factum_ex_limo_sed_ex_omnibus_elementis, 'non ergo est factum ex limo terrae, sed ex omnibus elementis', 'therefore it was not made of the slime of the earth, but of the four elements').
st_cite(corpus_humanum_est_compositum_ex_quatuor_elementis, 'corpus humanum est compositum ex quatuor elementis', 'the human body is composed of the four elements').
st_cite(formavit_deus_hominem_de_limo_terrae, 'formavit Deus hominem de limo terrae', 'God made man of the slime of the earth').
st_cite(habet_elongationem_a_contrariis_per_maximam_aequalitatem, 'de similitudine vero caelestium corporum habet elongationem a contrariis per maximam aequalitatem complexionis', 'in likeness to the heavenly bodies he is removed from contraries by an equable temperament').
st_cite(aliter_non_posset_esse_mixtionis_aequalitas, 'aliter enim non posset esse mixtionis aequalitas, nisi inferiora elementa, quae sunt minoris virtutis, secundum quantitatem in homine abundarent', 'otherwise the mingling of elements would not be evenly balanced, unless the inferior elements, which have the less power, predominated in quantity').
st_cite(limus_dicitur_terra_aquae_permixta, 'et ideo dicitur corpus hominis de limo terrae formatum, quia limus dicitur terra aquae permixta', 'therefore the body of man is said to have been formed from the slime of the earth; because earth and water mingled are called slime').
st_cite(eius_materia_est_per_creationem_producta, 'dum eius materia est per creationem producta', 'when its matter was produced by creation').
st_cite(virtus_dei_creantis_manifestata_est, 'virtus Dei creantis manifestata est in corpore hominis', 'the power of the Divine Creator was manifested in man''s body').
st_cite(anima_rationalis_accipit_notitiam_per_sensus, 'nam anima rationalis accipit notitiam veritatis quodammodo per sensus', 'for the rational soul receives the knowledge of truth in a certain way through the senses').
st_cite(organa_formari_non_possunt_ex_corpore_caelesti, 'quorum organa formari non possunt ex corpore caelesti, cum sit impassibile', 'the organs of which cannot be formed of a heavenly body which is impassible').
st_cite(aequalitas_commixtionis_est_necessaria_ad_tactum, 'aequalitas commixtionis, quae est necessaria in compositione hominis ad bonitatem sensus tactus, qui est fundamentum sensuum aliorum', 'equality in the mingling, such as is required in the composition of man, for the sense of touch, which is the foundation of the other senses').
st_cite(ignis_et_aer_omnino_ad_se_traherent_alia, 'si ignis et aer, quae sunt maioris virtutis in agendo, etiam secundum quantitatem in compositione humani corporis abundarent, omnino ad se traherent alia, et non posset fieri aequalitas commixtionis', 'if fire and air, whose action is of greater power, predominated also in quantity in the human body, they would entirely draw the rest into themselves, and there would be no equality in the mingling').
st_cite(alia_elementa_minus_abundant_in_corpore_hominis, 'de aliis autem elementis Scriptura mentionem non fecit, tum quia minus abundant secundum quantitatem in corpore hominis', 'of the other elements, Scripture makes no mention, because they are less in quantity in the human body').
st_cite(in_limo_terrae_est_terra_et_aqua, 'in limo terrae est terra, et aqua conglutinans partes terrae', 'in the slime of the earth are earth, and water binding the earth together').

%   ================================================================
%   a.2  Utrum corpus humanum sit immediate a Deo productum.

conclusio(st(i, 91, 2), prop(a, corpus_primi_hominis, produced_immediately_by_god)).

ratio(st(i, 91, 2), obj(1),
      [ corpus_humanum_formatum_fuit_ex_materia_corporali - prop(a, corpus_primi_hominis, formed_of_corporeal_matter),
        corporalia_disponuntur_a_deo_per_angelicam_creaturam - prop(e, formed_of_corporeal_matter, produced_immediately_by_god) ],
      prop(e, corpus_primi_hominis, produced_immediately_by_god)).
%   The major says only that what a created power can make need not be
%   made immediately by God; taken with the minor it concludes that the
%   human body was not.
ratio(st(i, 91, 2), obj(2),
      [ corpus_humanum_produci_potest_per_virtutem_caelestis_corporis - prop(a, corpus_primi_hominis, producible_by_the_sole_power_of_a_heavenly_body),
        quod_fieri_potest_virtute_creata - prop(e, producible_by_the_sole_power_of_a_heavenly_body, produced_immediately_by_god) ],
      prop(e, corpus_primi_hominis, produced_immediately_by_god)).
ratio(st(i, 91, 2), obj(3),
      [ corpus_humanum_est_productum_ex_materia_corporali - prop(a, corpus_primi_hominis, formed_of_corporeal_matter),
        omnis_transmutatio_corporalis_causatur_ex_motu_caeli - prop(a, formed_of_corporeal_matter, made_through_a_change_caused_by_the_movement_of_the_heavens),
        ad_eius_formationem_aliquid_operatum_fuerit_corpus_caeleste - prop(e, made_through_a_change_caused_by_the_movement_of_the_heavens, produced_immediately_by_god) ],
      prop(e, corpus_primi_hominis, produced_immediately_by_god)).
ratio(st(i, 91, 2), obj(4),
      [ homo_factus_est_secundum_causales_rationes - prop(a, corpus_primi_hominis, preexisting_in_the_causal_virtues_of_the_corporeal_creature),
        quod_praeexistit_secundum_causales_rationes_produci_potest_virtute_corporea - prop(e, preexisting_in_the_causal_virtues_of_the_corporeal_creature, produced_immediately_by_god) ],
      prop(e, corpus_primi_hominis, produced_immediately_by_god)).
ratio(st(i, 91, 2), sed_contra,
      [ deus_de_terra_creavit_hominem - prop(a, corpus_primi_hominis, produced_immediately_by_god) ],
      prop(a, corpus_primi_hominis, produced_immediately_by_god)).
%   A form in matter is caused by a form in matter, composite from
%   composite; God alone, producing matter by creation, can produce a
%   form in matter without a preceding material form.  No human body had
%   yet been formed by whose power another of its species could be
%   generated; so the first was made immediately by God.
ratio(st(i, 91, 2), respondeo,
      [ corpus_humanum_nunquam_formatum_fuerat - prop(a, corpus_primi_hominis, a_body_of_a_species_none_of_which_had_yet_been_formed),
        ipsius_solius_est_formam_producere_in_materia - prop(a, a_body_of_a_species_none_of_which_had_yet_been_formed, produced_immediately_by_god) ],
      prop(a, corpus_primi_hominis, produced_immediately_by_god)).
%   Ad 1: God does some things in bodies that the angels can in no way
%   do, and by that power He formed the first man's body; though the
%   angels may have ministered in it, as they will by collecting the
%   dust at the resurrection.
ratio(st(i, 91, 2), ad(1),
      [ aliqua_deus_facit_quae_angeli_facere_non_possunt - prop(a, corpus_primi_hominis, formed_by_a_power_the_angels_in_no_way_have) ],
      prop(a, corpus_primi_hominis, formed_by_a_power_the_angels_in_no_way_have)).
%   Ad 2: perfect animals, generated from seed, cannot be made by the
%   sole power of a heavenly body, though it cooperates in their natural
%   generation; it suffices only for some imperfect animals.
ratio(st(i, 91, 2), ad(2),
      [ corpus_humanum_est_animalis_perfecti - prop(a, corpus_primi_hominis, the_body_of_a_perfect_animal_produced_from_seed),
        animalia_perfecta_non_generantur_per_solam_virtutem_caeli - prop(e, the_body_of_a_perfect_animal_produced_from_seed, producible_by_the_sole_power_of_a_heavenly_body) ],
      prop(e, corpus_primi_hominis, producible_by_the_sole_power_of_a_heavenly_body)).
%   Ad 3: the movement of the heavens causes natural changes, not those
%   beyond the order of nature, by the divine power alone, like raising
%   the dead and forming man from the slime of the earth.
ratio(st(i, 91, 2), ad(3),
      [ motus_caeli_non_est_causa_transmutationum_praeter_naturam - prop(e, corpus_primi_hominis, made_through_a_change_caused_by_the_movement_of_the_heavens),
        homo_ex_limo_terrae_formatur - prop(a, corpus_primi_hominis, formed_of_corporeal_matter) ],
      prop(o, formed_of_corporeal_matter, made_through_a_change_caused_by_the_movement_of_the_heavens)).
%   Ad 4: a thing pre-exists in causal virtues either in active and
%   passive potency, so that a creature can make it, or in passive
%   potency only, so that God can make it of pre-existing matter; the
%   human body pre-existed in the second way.
ratio(st(i, 91, 2), ad(4),
      [ corpus_hominis_praeextitit_secundum_potentiam_passivam - prop(a, corpus_primi_hominis, preexisting_in_causal_virtues_in_passive_potentiality_only) ],
      prop(a, corpus_primi_hominis, preexisting_in_causal_virtues_in_passive_potentiality_only)).

solutio(st(i, 91, 2), 1, distinguo(corporalia_disponuntur_a_deo_per_angelicam_creaturam, sensus(quantum_ad_ministerium_angelorum_circa_corpora), sensus(quantum_ad_omnia_quae_deus_in_creatura_corporea_facit))).
solutio(st(i, 91, 2), 2, nego(corpus_humanum_produci_potest_per_virtutem_caelestis_corporis)).
solutio(st(i, 91, 2), 3, distinguo(omnis_transmutatio_corporalis_causatur_ex_motu_caeli, sensus(de_transmutationibus_naturalibus), sensus(de_transmutationibus_praeter_naturae_ordinem))).
solutio(st(i, 91, 2), 4, distinguo(quod_praeexistit_secundum_causales_rationes_produci_potest_virtute_corporea, sensus(secundum_potentiam_activam_et_passivam), sensus(secundum_potentiam_passivam_tantum))).

st_cite(corpus_humanum_formatum_fuit_ex_materia_corporali, 'sed corpus humanum formatum fuit ex materia corporali, ut dictum est', 'but the human body was made of corporeal matter, as stated above').
st_cite(corporalia_disponuntur_a_deo_per_angelicam_creaturam, 'dicit enim Augustinus, in III de Trin., quod corporalia disponuntur a Deo per angelicam creaturam', 'for Augustine says (De Trin. iii, 4), that "corporeal things are disposed by God through the angels"').
st_cite(corpus_humanum_produci_potest_per_virtutem_caelestis_corporis, 'sed corpus humanum produci potest per virtutem creatam caelestis corporis', 'but the human body can be produced by the created power of a heavenly body').
st_cite(quod_fieri_potest_virtute_creata, 'quod fieri potest virtute creata, non est necessarium quod immediate producatur a Deo', 'whatever can be made by a created power, is not necessarily produced immediately by God').
st_cite(corpus_humanum_est_productum_ex_materia_corporali, 'cum igitur corpus humanum sit productum ex materia corporali', 'since the human body was produced from corporeal matter').
st_cite(omnis_transmutatio_corporalis_causatur_ex_motu_caeli, 'nihil fit ex materia corporali nisi per aliquam materiae transmutationem. Sed omnis transmutatio corporalis causatur ex motu caelestis corporis, qui est primus motuum', 'nothing is made of corporeal matter except by some material change. But all corporeal change is caused by a movement of a heavenly body, which is the first movement').
st_cite(ad_eius_formationem_aliquid_operatum_fuerit_corpus_caeleste, '(implicitum:) quod per transmutationem ex motu caeli causatam fit, non est immediate a Deo productum, sed ad eius formationem aliquid operatum est corpus caeleste', '(implicit:) what is made through a change caused by the movement of the heavens is not produced immediately by God, but a heavenly body had part in its production').
st_cite(homo_factus_est_secundum_causales_rationes, 'homo factus est secundum corpus, in operibus sex dierum, secundum causales rationes quas Deus inseruit creaturae corporali', 'man''s body was made during the work of the six days, according to the causal virtues which God inserted in corporeal creatures').
st_cite(quod_praeexistit_secundum_causales_rationes_produci_potest_virtute_corporea, 'sed quod praeexistit in corporali creatura secundum causales rationes, per aliquam virtutem corpoream produci potest', 'but what pre-exists in the corporeal creature by reason of causal virtues can be produced by some corporeal body').
st_cite(deus_de_terra_creavit_hominem, 'Deus de terra creavit hominem', 'God created man out of the earth').
st_cite(corpus_humanum_nunquam_formatum_fuerat, 'quia igitur corpus humanum nunquam formatum fuerat, cuius virtute per viam generationis aliud simile in specie formaretur', 'therefore as no pre-existing body has been formed whereby another body of the same species could be generated').
st_cite(ipsius_solius_est_formam_producere_in_materia, 'unde ipsius solius est formam producere in materia absque adminiculo praecedentis formae materialis', 'wherefore He alone can produce a form in matter, without the aid of any preceding material form').
st_cite(aliqua_deus_facit_quae_angeli_facere_non_possunt, 'aliqua tamen Deus in creatura corporea facit, quae nullo modo Angeli facere possunt ... Secundum quam virtutem etiam corpus primi hominis de limo terrae formavit', 'yet God does something in bodies beyond the angels'' power ... and by this power He formed the body of the first man from the slime of the earth').
st_cite(corpus_humanum_est_animalis_perfecti, '(implicitum:) corpus humanum est corpus animalis perfecti, quod generatur ex semine', '(implicit:) the human body is the body of a perfect animal, produced from seed').
st_cite(animalia_perfecta_non_generantur_per_solam_virtutem_caeli, 'animalia perfecta, quae generantur ex semine, non possunt generari per solam virtutem caelestis corporis, ut Avicenna fingit', 'perfect animals, produced from seed, cannot be made by the sole power of a heavenly body, as Avicenna imagined').
st_cite(motus_caeli_non_est_causa_transmutationum_praeter_naturam, 'motus caeli est causa transmutationum naturalium, non tamen transmutationum quae fiunt praeter naturae ordinem, et sola virtute divina ... Quibus est simile quod homo ex limo terrae formatur', 'the movement of the heavens causes natural changes; but not changes that surpass the order of nature, and are caused by the Divine Power alone ... like to which also is the making of man from the slime of the earth').
st_cite(homo_ex_limo_terrae_formatur, '(implicitum:) corpus primi hominis ex materia corporali, scilicet ex limo terrae, formatur', '(implicit:) the body of the first man is formed of corporeal matter, namely of the slime of the earth').
st_cite(corpus_hominis_praeextitit_secundum_potentiam_passivam, 'alio modo, secundum potentiam passivam tantum, ut scilicet de materia praeexistenti fieri possit a Deo. Et hoc modo, secundum Augustinum, corpus hominis praeextitit in operibus productis secundum causales rationes', 'secondly, in passive potentiality only; that is, that out of pre-existing matter it can be produced by God. In this sense, according to Augustine, the human body pre-existed in the previous work in their causal virtues').

%   ================================================================
%   a.3  Utrum corpus hominis habuerit convenientem dispositionem.

conclusio(st(i, 91, 3), prop(a, corpus_humanum, aptly_disposed)).

ratio(st(i, 91, 3), obj(1),
      [ quaedam_animalia_acutioris_sensus_et_velocioris_motus - prop(a, corpus_humanum, a_body_surpassed_by_some_animals_in_sense_and_movement),
        corpus_hominis_debuit_esse_dispositum_optime_ad_sensum_et_motum - prop(e, a_body_surpassed_by_some_animals_in_sense_and_movement, aptly_disposed) ],
      prop(e, corpus_humanum, aptly_disposed)).
ratio(st(i, 91, 3), obj(2),
      [ plura_desunt_humano_corpori - prop(a, corpus_humanum, a_body_lacking_natural_covering_and_arms),
        perfectum_est_cui_nihil_deest - prop(e, a_body_lacking_natural_covering_and_arms, aptly_disposed) ],
      prop(e, corpus_humanum, aptly_disposed)).
ratio(st(i, 91, 3), obj(3),
      [ homo_plus_distat_a_plantis_quam_a_brutis - prop(a, corpus_humanum, the_body_of_one_more_distant_from_plants_than_from_brutes),
        plantae_habent_staturam_rectam_bruta_pronam - prop(e, the_body_of_one_more_distant_from_plants_than_from_brutes, fittingly_of_erect_stature) ],
      prop(e, corpus_humanum, fittingly_of_erect_stature)).
ratio(st(i, 91, 3), sed_contra,
      [ deus_fecit_hominem_rectum - prop(a, corpus_humanum, aptly_disposed) ],
      prop(a, corpus_humanum, aptly_disposed)).
%   All natural things are works of the divine art; an artist gives his
%   work the best disposition, not simply, but as regards its end; so
%   God gave the human body the best disposition for the rational soul
%   and its operations, and any defect follows from the necessity of
%   matter.
ratio(st(i, 91, 3), respondeo,
      [ omnes_res_naturales_productae_sunt_ab_arte_divina - prop(a, corpus_humanum, a_natural_thing_produced_by_the_divine_art),
        deus_unicuique_rei_naturali_dedit_optimam_dispositionem - prop(a, a_natural_thing_produced_by_the_divine_art, given_the_best_disposition_in_view_of_its_proper_end),
        deus_instituit_corpus_humanum_in_optima_dispositione - prop(a, given_the_best_disposition_in_view_of_its_proper_end, aptly_disposed) ],
      prop(a, corpus_humanum, aptly_disposed)).
%   Ad 1: man excels in touch and the interior senses; he falls short in
%   some exterior senses by necessity: he needs the largest brain, and
%   its humidity hinders smell.
ratio(st(i, 91, 3), ad(1),
      [ homo_habet_maximum_cerebrum - prop(a, corpus_humanum, a_body_needing_the_largest_brain),
        magnitudo_cerebri_est_impedimentum_olfactus - prop(a, a_body_needing_the_largest_brain, a_body_hindered_in_smell) ],
      prop(a, corpus_humanum, a_body_hindered_in_smell)).
%   Ad 2: horns, claws, hide and hair show an abundance of the earthly
%   element, against the equable human temperament; instead man has
%   reason and hands, with which to make arms and clothing.
ratio(st(i, 91, 3), ad(2),
      [ loco_horum_habet_rationem_et_manus - prop(a, corpus_humanum, a_body_given_reason_and_hands_in_place_of_these) ],
      prop(a, corpus_humanum, a_body_given_reason_and_hands_in_place_of_these)).
%   Ad 3: erect stature suits man for four reasons: his senses are for
%   knowing too, so his face is raised to survey sensible things on
%   every side; the interior powers work more freely with the brain
%   raised; his hands are free; and his mouth is fit for speech.  And,
%   though erect, he is the farthest from plants, his head turned to the
%   upper part of the world, their roots to the lower.
ratio(st(i, 91, 3), ad(3),
      [ habere_staturam_rectam_conveniens_fuit_homini - prop(a, corpus_humanum, fittingly_of_erect_stature),
        homo_staturam_rectam_habens_maxime_distat_a_plantis - prop(a, corpus_humanum, the_body_of_one_more_distant_from_plants_than_from_brutes) ],
      prop(i, the_body_of_one_more_distant_from_plants_than_from_brutes, fittingly_of_erect_stature)).

solutio(st(i, 91, 3), 1, distinguo(corpus_hominis_debuit_esse_dispositum_optime_ad_sensum_et_motum, sensus(si_dispositio_optima_simpliciter_requiratur), sensus(si_dispositio_optima_per_comparationem_ad_finem))).
solutio(st(i, 91, 3), 2, distinguo(perfectum_est_cui_nihil_deest, sensus(si_nihil_loco_eorum_haberet), sensus(cum_loco_horum_habeat_rationem_et_manus))).
solutio(st(i, 91, 3), 3, nego(plantae_habent_staturam_rectam_bruta_pronam)).

st_cite(quaedam_animalia_acutioris_sensus_et_velocioris_motus, 'sed quaedam animalia inveniuntur acutioris sensus quam homo, et velocioris motus; sicut canes melius odorant, et aves velocius moventur', 'but some animals have sharper senses and quicker movement than man; thus dogs have a keener smell, and birds a swifter flight').
st_cite(corpus_hominis_debuit_esse_dispositum_optime_ad_sensum_et_motum, 'cum enim homo sit nobilissimum animalium, corpus hominis debuit esse dispositum optime ad ea quae sunt propria animalis, scilicet ad sensum et motum', 'for since man is the noblest of animals, his body ought to be the best disposed in what is proper to an animal, that is, in sense and movement').
st_cite(plura_desunt_humano_corpori, 'sed plura desunt humano corpori quam corporibus aliorum animalium, quae habent tegumenta et arma naturalia ad sui protectionem, quae homini desunt', 'but the human body lacks more than the body of other animals, for these are provided with covering and natural arms of defense, in which man is lacking').
st_cite(perfectum_est_cui_nihil_deest, 'perfectum est cui nihil deest', 'perfect is what lacks nothing').
st_cite(homo_plus_distat_a_plantis_quam_a_brutis, 'homo plus distat a plantis quam ab animalibus brutis', 'man is more distant from plants than he is from the brutes').
st_cite(plantae_habent_staturam_rectam_bruta_pronam, 'sed plantae habent staturam rectam; animalia autem bruta pronam', 'but plants are erect in stature, while brutes are prone in stature').
st_cite(deus_fecit_hominem_rectum, 'Deus fecit hominem rectum', 'God made man right').
st_cite(omnes_res_naturales_productae_sunt_ab_arte_divina, 'omnes res naturales productae sunt ab arte divina, unde sunt quodammodo artificiata ipsius Dei', 'all natural things were produced by the Divine art, and so may be called God''s works of art').
st_cite(deus_unicuique_rei_naturali_dedit_optimam_dispositionem, 'sic igitur Deus unicuique rei naturali dedit optimam dispositionem, non quidem simpliciter, sed secundum ordinem ad proprium finem', 'therefore God gave to each natural being the best disposition; not absolutely so, but in the view of its proper end').
st_cite(deus_instituit_corpus_humanum_in_optima_dispositione, 'dico ergo quod Deus instituit corpus humanum in optima dispositione secundum convenientiam ad talem formam et ad tales operationes', 'I say, therefore, that God fashioned the human body in that disposition which was best, as most suited to such a form and to such operations').
st_cite(homo_habet_maximum_cerebrum, 'necessarium enim fuit quod homo, inter omnia animalia, respectu sui corporis haberet maximum cerebrum', 'for man needs the largest brain as compared to the body').
st_cite(magnitudo_cerebri_est_impedimentum_olfactus, 'magnitudo autem cerebri, propter eius humiditatem, est impedimentum olfactus, qui requirit siccitatem', 'so that size of the brain, by reason of its humidity, is an impediment to the smell, which requires dryness').
st_cite(loco_horum_habet_rationem_et_manus, 'sed loco horum habet rationem et manus, quibus potest parare sibi arma et tegumenta et alia vitae necessaria, infinitis modis', 'instead of these, he has reason and hands whereby he can make himself arms and clothes, and other necessaries of life, of infinite variety').
st_cite(homo_staturam_rectam_habens_maxime_distat_a_plantis, 'et tamen homo staturam rectam habens, maxime distat a plantis. Nam homo habet superius sui, idest caput, versus superius mundi, et inferius sui versus inferius mundi', 'nevertheless, though of erect stature, man is far above plants. For man\'s superior part, his head, is turned towards the superior part of the world, and his inferior part is turned towards the inferior world').
st_cite(habere_staturam_rectam_conveniens_fuit_homini, 'habere staturam rectam conveniens fuit homini propter quatuor', 'an upright stature was becoming to man for four reasons').

%   ================================================================
%   a.4  Utrum convenienter corporis humani productio in Scriptura
%        describatur.

%   No respondeo, and a sed contra that states no argument ("In
%   contrarium est auctoritas Scripturae"): St Thomas answers the five
%   objections one by one ("Respondeo dicendum ad primum"), so each
%   reply carries its own argument.

ratio(st(i, 91, 4), obj(1),
      [ in_aliis_operibus_dicitur_dixit_deus_fiat - prop(a, descriptio_productionis_corporis_humani, an_account_not_saying_let_it_be_made_as_of_the_other_works),
        similiter_dici_debuit_de_hominis_productione - prop(e, an_account_not_saying_let_it_be_made_as_of_the_other_works, fitting) ],
      prop(e, descriptio_productionis_corporis_humani, fitting)).
ratio(st(i, 91, 4), obj(2),
      [ dicitur_faciamus_hominem - prop(a, descriptio_productionis_corporis_humani, an_account_saying_let_us_make_man),
        corpus_humanum_a_deo_immediate_est_factum - prop(e, an_account_saying_let_us_make_man, fitting) ],
      prop(e, descriptio_productionis_corporis_humani, fitting)).
ratio(st(i, 91, 4), obj(3),
      [ subiunxit_et_inspiravit - prop(a, descriptio_productionis_corporis_humani, an_account_adding_he_breathed_the_breath_of_life_after_god_formed_man),
        forma_humani_corporis_est_spiraculum_vitae - prop(e, an_account_adding_he_breathed_the_breath_of_life_after_god_formed_man, fitting) ],
      prop(e, descriptio_productionis_corporis_humani, fitting)).
ratio(st(i, 91, 4), obj(4),
      [ inspiravit_in_faciem_eius - prop(a, descriptio_productionis_corporis_humani, an_account_saying_he_breathed_into_his_face),
        anima_est_principaliter_in_corde - prop(e, an_account_saying_he_breathed_into_his_face, fitting) ],
      prop(e, descriptio_productionis_corporis_humani, fitting)).
ratio(st(i, 91, 4), obj(5),
      [ sexus_pertinet_ad_corpus_imago_ad_animam - prop(a, descriptio_productionis_corporis_humani, an_account_adding_what_belongs_to_the_body_after_what_belongs_to_the_soul),
        anima_fuit_facta_ante_corpus - prop(e, an_account_adding_what_belongs_to_the_body_after_what_belongs_to_the_soul, fitting) ],
      prop(e, descriptio_productionis_corporis_humani, fitting)).
%   Ad 1: man excels other things not in that God Himself made him, but
%   in that he is made to God's image; Scripture speaks of his
%   production in a special way to show that the rest were made for
%   man, as we do with more care what we chiefly intend.
ratio(st(i, 91, 4), ad(1),
      [ utitur_scriptura_speciali_modo_loquendi - prop(a, descriptio_productionis_corporis_humani, an_account_not_saying_let_it_be_made_as_of_the_other_works),
        quae_principaliter_intendimus_cum_maiori_deliberatione_facimus - prop(a, descriptio_productionis_corporis_humani, fitting) ],
      prop(i, an_account_not_saying_let_it_be_made_as_of_the_other_works, fitting)).
%   Ad 2: "Let us make man" was not said to the angels, but signifies the
%   plurality of the divine Persons, whose image is found more expressly
%   in man.
ratio(st(i, 91, 4), ad(2),
      [ hoc_dicitur_ad_significandum_pluralitatem_personarum - prop(a, descriptio_productionis_corporis_humani, an_account_signifying_the_plurality_of_the_divine_persons) ],
      prop(a, descriptio_productionis_corporis_humani, an_account_signifying_the_plurality_of_the_divine_persons)).
%   Ad 3: God made neither the body without the soul nor the soul
%   without the body, each being a part of human nature; and the breath
%   of life is not the Holy Spirit, as Augustine shows, but the soul, so
%   that "He breathed" expounds what went before.
ratio(st(i, 91, 4), ad(3),
      [ inspiravit_est_quasi_expositio_eius_quod_praemiserat - prop(a, descriptio_productionis_corporis_humani, an_account_in_which_he_breathed_expounds_what_went_before) ],
      prop(a, descriptio_productionis_corporis_humani, an_account_in_which_he_breathed_expounds_what_went_before)).
%   Ad 4: the operations of life are more manifest in the face, because
%   of the senses there.
ratio(st(i, 91, 4), ad(4),
      [ operationes_vitae_magis_manifestantur_in_facie - prop(a, descriptio_productionis_corporis_humani, an_account_naming_the_face_where_the_operations_of_life_are_more_manifest) ],
      prop(a, descriptio_productionis_corporis_humani, an_account_naming_the_face_where_the_operations_of_life_are_more_manifest)).
%   Ad 5: for Augustine all the works of the six days were made at once,
%   and the soul of the first man, made with the angels, was not made
%   before the sixth day; on it the soul was made in act and the body in
%   its causal virtues.  Other doctors hold both were made in act on the
%   sixth day.
ratio(st(i, 91, 4), ad(5),
      [ in_ipso_sexto_die_anima_facta_est_in_actu - prop(a, descriptio_productionis_corporis_humani, an_account_of_the_sixth_day_on_which_the_soul_of_the_first_man_was_made) ],
      prop(a, descriptio_productionis_corporis_humani, an_account_of_the_sixth_day_on_which_the_soul_of_the_first_man_was_made)).

solutio(st(i, 91, 4), 1, nego(similiter_dici_debuit_de_hominis_productione)).
solutio(st(i, 91, 4), 2, distinguo(corpus_humanum_a_deo_immediate_est_factum, sensus(si_deus_angelis_diceret_faciamus), sensus(ad_significandum_pluralitatem_divinarum_personarum))).
solutio(st(i, 91, 4), 3, distinguo(forma_humani_corporis_est_spiraculum_vitae, sensus(si_anima_corpori_iam_formato_postmodum_infusa_esset), sensus(si_inspiravit_sit_expositio_eius_quod_praemiserat))).
solutio(st(i, 91, 4), 4, distinguo(anima_est_principaliter_in_corde, sensus(si_designaretur_ubi_anima_principaliter_est), sensus(si_designetur_ubi_operationes_vitae_magis_manifestantur))).
solutio(st(i, 91, 4), 5, distinguo(anima_fuit_facta_ante_corpus, sensus(si_anima_facta_esset_ante_sextum_diem), sensus(si_anima_in_ipso_sexto_die_facta_sit))).

st_cite(in_aliis_operibus_dicitur_dixit_deus_fiat, 'sicut enim corpus humanum est factum a Deo, ita et alia opera sex dierum. Sed in aliis operibus dicitur, dixit Deus, fiat, et factum est', 'for, as the human body was made by God, so also were the other works of the six days. But in the other works it is written, "God said; Let it be made, and it was made."').
st_cite(similiter_dici_debuit_de_hominis_productione, 'ergo similiter dici debuit de hominis productione', 'therefore the same should have been said of man').
st_cite(dicitur_faciamus_hominem, '(implicitum:) Scriptura dicit, faciamus hominem', '(implicit:) Scripture says, "Let us make man"').
st_cite(corpus_humanum_a_deo_immediate_est_factum, 'corpus humanum a Deo immediate est factum, ut supra dictum est', 'the human body was made by God immediately, as explained above').
st_cite(subiunxit_et_inspiravit, '(implicitum:) postquam dixerat, formavit Deus hominem de limo terrae, subiunxit, et inspiravit in faciem eius spiraculum vitae', '(implicit:) having said, "God made man of the slime of the earth," he added: "And He breathed into him the breath of life"').
st_cite(forma_humani_corporis_est_spiraculum_vitae, 'forma humani corporis est ipsa anima, quae est spiraculum vitae', 'the form of the human body is the soul itself which is the breath of life').
st_cite(inspiravit_in_faciem_eius, '(implicitum:) Scriptura dicit, quod inspiravit in faciem eius spiraculum vitae', '(implicit:) Scripture says, "He breathed into his face the breath of life"').
st_cite(anima_est_principaliter_in_corde, 'anima, quae est spiraculum vitae, est in toto corpore, et principaliter in corde', 'the soul, which is the breath of life, is in the whole body, and chiefly in the heart').
st_cite(sexus_pertinet_ad_corpus_imago_ad_animam, 'sexus masculinus et femininus pertinent ad corpus, imago vero Dei ad animam', 'the male and female sex belong to the body, while the image of God belongs to the soul').
st_cite(anima_fuit_facta_ante_corpus, 'sed anima, secundum Augustinum, fuit facta ante corpus', 'but the soul, according to Augustine (Gen. ad lit. vii, 24), was made before the body').
st_cite(utitur_scriptura_speciali_modo_loquendi, 'utitur tamen Scriptura in productione hominis speciali modo loquendi, ad ostendendum quod alia propter hominem facta sunt', 'yet in describing man''s production, Scripture uses a special way of speaking, to show that other things were made for man''s sake').
st_cite(quae_principaliter_intendimus_cum_maiori_deliberatione_facimus, 'ea enim quae principaliter intendimus, cum maiori deliberatione et studio consuevimus facere', 'for we are accustomed to do with more deliberation and care what we have chiefly in mind').
st_cite(hoc_dicitur_ad_significandum_pluralitatem_personarum, 'non est intelligendum Deum Angelis dixisse, faciamus hominem; ut quidam perverse intellexerunt. Sed hoc dicitur ad significandum pluralitatem divinarum personarum, quarum imago expressius invenitur in homine', 'we must not imagine that when God said "Let us make man," He spoke to the angels, as some were perverse enough to think. But by these words is signified the plurality of the Divine Person, Whose image is more clearly expressed in man').
st_cite(inspiravit_est_quasi_expositio_eius_quod_praemiserat, 'per spiraculum ergo vitae intelligitur anima, ut sic quod dicitur, inspiravit in faciem eius spiraculum vitae, sit quasi expositio eius quod praemiserat; nam anima est corporis forma', 'therefore, by breath of life we must understand the soul, so that the words, "He breathed into his face the breath of life," are a sort of exposition of what goes before; for the soul is the form of the body').
st_cite(operationes_vitae_magis_manifestantur_in_facie, 'quia operationes vitae magis manifestantur in facie hominis, propter sensus ibi existentes; ideo dicit in faciem hominis inspiratum esse spiraculum vitae', 'since vital operations are more clearly seen in man''s face, on account of the senses which are there expressed; therefore Scripture says that the breath of life was breathed into man''s face').
st_cite(in_ipso_sexto_die_anima_facta_est_in_actu, 'unde animam primi hominis, quam ponit simul factam cum Angelis, non ponit factam ante sextum diem; sed in ipso sexto die ponit esse factam et animam primi hominis in actu, et corpus eius secundum rationes causales', 'wherefore according to him man''s soul, which he holds to have been made with the angels, was not made before the sixth day; but on the sixth day both the soul of the first man was made actually, and his body in its causal elements').
