/*  summa/prima_pars/q118.pl -- I q.118, the production of man from man
    as to the soul.

    De traductione hominis ex homine quantum ad animam: the sensitive
    soul is caused by the power in the semen, derived from the soul of
    the generator (a.1); the intellectual soul is not, but is created by
    God (a.2); human souls were not created before their bodies, but are
    created as they are infused into them (a.3).  Texts are in
    summa/data/prima_pars/q118.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum anima sensitiva traducatur cum semine.

conclusio(st(i, 118, 1), prop(a, anima_sensitiva, caused_by_the_power_in_the_semen)).

%   Obj 1: every perfect substance not composed of matter and form that
%   begins to be is created; and the sensitive soul is such.
ratio(st(i, 118, 1), obj(1),
      [ substantia_perfecta_non_composita_si_esse_incipiat_est_per_creationem - prop(a, substantia_perfecta_non_composita, produced_by_creation),
        anima_sensitiva_est_substantia_perfecta_non_composita - prop(a, anima_sensitiva, substantia_perfecta_non_composita) ],
      prop(a, anima_sensitiva, produced_by_creation)).
%   Obj 2: the generative power is below the sensitive soul, and nothing
%   acts beyond its species.
ratio(st(i, 118, 1), obj(2),
      [ nihil_agit_ultra_suam_speciem - prop(e, below_the_sensitive_soul, causing_the_sensitive_soul),
        potentia_generativa_est_infra_animam_sensitivam - prop(a, virtus_generativa_animalis, below_the_sensitive_soul) ],
      prop(e, virtus_generativa_animalis, causing_the_sensitive_soul)).
%   Obj 3: the form of what is generated must be actually in the cause of
%   generation; and the sensitive soul is not actually in the semen.
ratio(st(i, 118, 1), obj(3),
      [ forma_generati_oportet_quod_sit_actu_in_causa_generationis - prop(a, caused_by_the_power_in_the_semen, actually_in_the_semen),
        anima_sensitiva_non_est_actu_in_semine - prop(e, anima_sensitiva, actually_in_the_semen) ],
      prop(e, anima_sensitiva, caused_by_the_power_in_the_semen)).
%   Obj 4: the active principle in the semen cannot remain once the
%   animal is generated; and if it does not remain, an agent would act
%   to its own corruption.
ratio(st(i, 118, 1), obj(4),
      [ si_principium_non_manet_non_potest_anima_sensitiva_generari_ex_semine - if(prop(e, virtus_activa_seminis, remaining_after_the_animal_is_generated), prop(e, anima_sensitiva, caused_by_the_power_in_the_semen)),
        principium_activum_seminis_manere_non_potest - prop(e, virtus_activa_seminis, remaining_after_the_animal_is_generated) ],
      prop(e, anima_sensitiva, caused_by_the_power_in_the_semen)).
%   Sed contra: as the power in the elements is to the animals generated
%   from putrefaction, so the power in the semen to those generated from
%   semen; and the souls of the former are produced by the power in the
%   elements.
ratio(st(i, 118, 1), sed_contra,
      [ ita_se_habet_virtus_seminis_sicut_virtus_elementorum - if(prop(a, anima_animalis_ex_putrefactione_generati, produced_by_the_power_in_the_elements), prop(a, anima_sensitiva, caused_by_the_power_in_the_semen)),
        in_animalibus_ex_putrefactione_animae_producuntur_ex_virtute_elementorum - prop(a, anima_animalis_ex_putrefactione_generati, produced_by_the_power_in_the_elements) ],
      prop(a, anima_sensitiva, caused_by_the_power_in_the_semen)).
%   What is created has being of itself and subsists; and the sensitive
%   soul is not a subsisting form.
ratio(st(i, 118, 1), respondeo(1),
      [ implicitum_quod_per_creationem_fit_est_subsistens - prop(a, produced_by_creation, subsisting),
        anima_sensitiva_non_est_forma_subsistens - prop(e, anima_sensitiva, subsisting) ],
      prop(e, anima_sensitiva, produced_by_creation)).
%   So, like the other corporeal forms, it is brought into being by
%   corporeal agents through a corporeal power.
ratio(st(i, 118, 1), respondeo(2),
      [ anima_sensitiva_producitur_a_corporalibus_agentibus - prop(a, anima_sensitiva, produced_by_corporeal_agents_through_a_corporeal_power) ],
      prop(a, anima_sensitiva, produced_by_corporeal_agents_through_a_corporeal_power)).
%   And it makes no difference whether the soul of the generated is said
%   to be caused by the soul of the generator, or by the power derived
%   from it that is in the semen.
ratio(st(i, 118, 1), respondeo(3),
      [ anima_generati_causatur_a_virtute_derivata_quae_est_in_semine - prop(a, anima_sensitiva, caused_by_the_power_in_the_semen) ],
      prop(a, anima_sensitiva, caused_by_the_power_in_the_semen)).
%   Ad 1: the sensitive soul is not a perfect substance subsisting of
%   itself.
ratio(st(i, 118, 1), ad(1),
      [ anima_sensitiva_non_est_substantia_perfecta_per_se_subsistens - prop(e, anima_sensitiva, substantia_perfecta_non_composita) ],
      prop(e, anima_sensitiva, substantia_perfecta_non_composita)).
%   Ad 2: the generative power, though below the sensitive soul, acts in
%   virtue of the whole soul, so that an animal's generates an animal.
ratio(st(i, 118, 1), ad(2),
      [ potentia_generativa_est_infra_animam_sensitivam - prop(a, virtus_generativa_animalis, below_the_sensitive_soul),
        virtus_generativa_animalis_generat_animal - prop(a, virtus_generativa_animalis, causing_the_sensitive_soul) ],
      prop(i, below_the_sensitive_soul, causing_the_sensitive_soul)).
%   Ad 3: the active force in the semen is a motion of the generator's
%   soul, and is the soul only virtually, as the form of a bed is not in
%   the saw.
ratio(st(i, 118, 1), ad(3),
      [ vis_activa_seminis_nec_est_anima_nisi_in_virtute - prop(e, anima_sensitiva, actually_in_the_semen),
        anima_generati_causatur_a_virtute_derivata_quae_est_in_semine - prop(a, anima_sensitiva, caused_by_the_power_in_the_semen) ],
      prop(o, caused_by_the_power_in_the_semen, actually_in_the_semen)).
%   Ad 4: the active power in the semen ceases when the semen is
%   dissolved; which is not unfitting, as it is an instrument.
ratio(st(i, 118, 1), ad(4),
      [ virtus_activa_quae_erat_in_semine_esse_desinit - prop(e, virtus_activa_seminis, remaining_after_the_animal_is_generated) ],
      prop(e, virtus_activa_seminis, remaining_after_the_animal_is_generated)).

solutio(st(i, 118, 1), 1, nego(anima_sensitiva_est_substantia_perfecta_non_composita)).
%   Ad 2: nothing below the sensitive soul causes it by its own power;
%   acting in virtue of the whole soul it can.
solutio(st(i, 118, 1), 2, distinguo(nihil_agit_ultra_suam_speciem, sensus(si_agat_virtute_propria), sensus(si_agat_in_virtute_totius_animae))).
solutio(st(i, 118, 1), 3, nego(forma_generati_oportet_quod_sit_actu_in_causa_generationis)).
solutio(st(i, 118, 1), 4, nego(si_principium_non_manet_non_potest_anima_sensitiva_generari_ex_semine)).

st_cite(substantia_perfecta_non_composita_si_esse_incipiat_est_per_creationem, 'Omnis enim substantia perfecta quae non est composita ex materia et forma, si esse incipiat, hoc non est per generationem, sed per creationem, quia nihil generatur nisi ex materia', 'For every perfect substance, not composed of matter and form, that begins to exist, acquires existence not by generation, but by creation: for nothing is generated save from matter').
st_cite(anima_sensitiva_est_substantia_perfecta_non_composita, 'Sed anima sensitiva est substantia perfecta, alioquin non posset movere corpus, et cum sit forma corporis, non est ex materia et forma composita', 'But the sensitive soul is a perfect substance, otherwise it could not move the body; and since it is the form of a body, it is not composed of matter and form').
st_cite(nihil_agit_ultra_suam_speciem, 'Nihil autem agit ultra suam speciem', 'Now nothing acts beyond its species').
st_cite(potentia_generativa_est_infra_animam_sensitivam, 'principium generationis in rebus viventibus est per potentiam generativam; quae, cum numeretur inter vires animae vegetabilis, est infra animam sensitivam', 'in living things the principle of generation is the generating power; which, since it is one of the powers of the vegetative soul, is of a lower order than the sensitive soul').
st_cite(forma_generati_oportet_quod_sit_actu_in_causa_generationis, 'generans generat sibi simile, et sic oportet quod forma generati sit actu in causa generationis', 'the generator begets its like: so that the form of the generator must be actually in the cause of generation').
st_cite(anima_sensitiva_non_est_actu_in_semine, 'Sed anima sensitiva non est actu in semine, nec ipsa nec aliqua pars eius', 'But neither the sensitive soul itself nor any part thereof is actually in the semen').
st_cite(si_principium_non_manet_non_potest_anima_sensitiva_generari_ex_semine, 'Si autem non manet, hoc etiam videtur impossibile, quia sic aliquod agens ageret ad corruptionem sui ipsius, quod est impossibile. Non ergo anima sensitiva potest generari ex semine', 'If on the other hand the aforesaid principle does not remain, this again seems to be impossible: for thus an agent would act to its own destruction, which cannot be. Therefore the sensitive soul cannot be generated from the semen').
st_cite(principium_activum_seminis_manere_non_potest, 'si in semine est aliquod principium activum animae sensitivae, aut illud principium manet, generato iam animali; aut non manet. Sed manere non potest', 'if there be in the semen any principle productive of the sensitive soul, this principle either remains after the animal is begotten, or it does not remain. Now it cannot remain').
st_cite(ita_se_habet_virtus_seminis_sicut_virtus_elementorum, 'ita se habet virtus quae est in semine, ad animalia quae ex semine generantur, sicut se habet virtus quae est in elementis mundi, ad animalia quae ex elementis mundi producuntur ... Ergo et animalium quae generantur ex semine, animae producuntur ex virtute quae est in semine', 'The power in the semen is to the animal seminally generated, as the power in the elements of the world is to animals produced from these elements ... Therefore also the souls of animals seminally generated are produced by the seminal power').
st_cite(in_animalibus_ex_putrefactione_animae_producuntur_ex_virtute_elementorum, 'Sed in huiusmodi animalibus animae producuntur ex virtute quae est in elementis', 'But in the latter animals the soul is produced by the elemental power').
st_cite(implicitum_quod_per_creationem_fit_est_subsistens, '(implicitum:) quod per creationem fit, per se habet esse, et ita est subsistens', '(implicit:) what is made by creation has being of itself, and so subsists').
st_cite(anima_sensitiva_non_est_forma_subsistens, 'Sed ista radix est falsa, scilicet quod anima sensitiva per se habeat esse et operationem ... Et ideo, cum non sit forma subsistens', 'But this principle is false ... namely, that being and operation are proper to the sensitive soul ... Since, therefore, it is not a subsistent form').
st_cite(anima_sensitiva_producitur_a_corporalibus_agentibus, 'necesse est quod naturaliter tam anima sensitiva, quam aliae huiusmodi formae, producantur in esse ab aliquibus corporalibus agentibus transmutantibus materiam de potentia in actum, per aliquam virtutem corpoream quae est in eis', 'both the sensitive soul and all other like forms are naturally brought into existence by certain corporeal agents that reduce the matter from potentiality to act, through some corporeal power of which they are possessed').
st_cite(anima_generati_causatur_a_virtute_derivata_quae_est_in_semine, 'non refert dicere quod anima generati causetur ab anima generantis, vel a virtute derivata ab ipsa, quae est in semine', 'neither does it matter whether we say that the soul of the generated is caused by the soul of the generator, or by some seminal power derived therefrom').
st_cite(anima_sensitiva_non_est_substantia_perfecta_per_se_subsistens, 'anima sensitiva non est substantia perfecta per se subsistens', 'The sensitive soul is not a perfect self-subsistent substance').
st_cite(virtus_generativa_animalis_generat_animal, 'virtus generativa non generat solum in virtute propria, sed in virtute totius animae, cuius est potentia. Et ideo virtus generativa plantae generat plantam; virtus vero generativa animalis generat animal', 'The generating power begets not only by its own virtue but by that of the whole soul, of which it is a power. Therefore the generating power of a plant generates a plant, and that of an animal begets an animal').
st_cite(vis_activa_seminis_nec_est_anima_nisi_in_virtute, 'illa vis activa quae est in semine, ex anima generantis derivata, est quasi quaedam motio ipsius animae generantis, nec est anima, aut pars animae, nisi in virtute; sicut in serra vel securi non est forma lecti, sed motio quaedam ad talem formam', 'This active force which is in the semen, and which is derived from the soul of the generator, is, as it were, a certain movement of this soul itself: nor is it the soul or a part of the soul, save virtually; thus the form of a bed is not in the saw or the axe, but a certain movement towards that form').
st_cite(virtus_activa_quae_erat_in_semine_esse_desinit, 'Virtus autem activa quae erat in semine, esse desinit, dissoluto semine, et evanescente spiritu qui inerat. Nec hoc est inconveniens, quia vis ista non est principale agens, sed instrumentale', 'As to the active power which was in the semen, it ceases to exist, when the semen is dissolved and the (vital) spirit thereof vanishes. Nor is there anything unreasonable in this, because this force is not the principal but the instrumental agent').

%   ================================================================
%   a.2  Utrum anima intellectiva causetur ex semine.

conclusio(st(i, 118, 2), prop(e, anima_intellectiva, caused_by_the_power_in_the_semen)).
conclusio(st(i, 118, 2), prop(a, anima_intellectiva, produced_by_creation)).

%   Obj 1: "All the souls that came out of Jacob's thigh"; and nothing
%   comes out of a man's thigh save as caused from the semen.
ratio(st(i, 118, 2), obj(1),
      [ nihil_egreditur_de_femore_hominis_nisi_causatum_ex_semine - prop(a, coming_out_of_the_thigh_of_a_man, caused_by_the_power_in_the_semen),
        cunctae_animae_quae_egressae_sunt_de_femore_iacob - prop(a, anima_intellectiva, coming_out_of_the_thigh_of_a_man) ],
      prop(a, anima_intellectiva, caused_by_the_power_in_the_semen)).
%   Obj 2: in man there is one soul, intellectual, sensitive and
%   nutritive; and the sensitive soul in man is generated from the
%   semen.
ratio(st(i, 118, 2), obj(2),
      [ in_homine_est_una_anima_intellectiva_sensitiva_et_nutritiva - if(prop(a, anima_sensitiva_hominis, caused_by_the_power_in_the_semen), prop(a, anima_intellectiva, caused_by_the_power_in_the_semen)),
        anima_sensitiva_in_homine_generatur_ex_semine - prop(a, anima_sensitiva_hominis, caused_by_the_power_in_the_semen) ],
      prop(a, anima_intellectiva, caused_by_the_power_in_the_semen)).
%   Obj 3: one and the same agent's action terminates in the form and in
%   the matter; and the intellectual soul is the form of the human body,
%   which is formed by the power of the semen.
ratio(st(i, 118, 2), obj(3),
      [ unum_et_idem_agens_est_cuius_actio_terminatur_ad_formam_et_materiam - if(prop(a, corpus_humanum, formed_by_the_power_of_the_semen), prop(a, anima_intellectiva, caused_by_the_power_in_the_semen)),
        corpus_humanum_formatur_per_virtutem_seminis - prop(a, corpus_humanum, formed_by_the_power_of_the_semen) ],
      prop(a, anima_intellectiva, caused_by_the_power_in_the_semen)).
%   Obj 4: man begets his like in species; and the human species is
%   constituted by the rational soul.
ratio(st(i, 118, 2), obj(4),
      [ homo_generat_sibi_simile_secundum_speciem - prop(a, constituting_the_human_species, caused_by_the_generator),
        species_humana_constituitur_per_animam_rationalem - prop(a, anima_intellectiva, constituting_the_human_species) ],
      prop(a, anima_intellectiva, caused_by_the_generator)).
%   Obj 5: if rational souls were created by God, He would sometimes
%   co-operate with adulterers; and it is unfitting that God should
%   co-operate with sinners.
ratio(st(i, 118, 2), obj(5),
      [ si_animae_rationales_crearentur_deus_cooperaretur_adulteris - if(prop(a, anima_intellectiva, produced_by_creation), prop(a, god, cooperating_with_sinners)),
        inconveniens_est_quod_deus_cooperetur_peccantibus - prop(e, god, cooperating_with_sinners) ],
      prop(e, anima_intellectiva, produced_by_creation)).
%   Sed contra: rational souls are not sown by intercourse.
ratio(st(i, 118, 2), sed_contra,
      [ animae_rationales_non_seminantur_per_coitum - prop(e, anima_intellectiva, caused_by_the_power_in_the_semen) ],
      prop(e, anima_intellectiva, caused_by_the_power_in_the_semen)).
%   An active power in matter cannot produce an immaterial effect; and
%   the intellectual principle in man transcends matter.
ratio(st(i, 118, 2), respondeo(1),
      [ virtus_activa_in_materia_non_producit_immaterialem_effectum - prop(e, principium_transcendens_materiam, caused_by_the_power_in_the_semen),
        principium_intellectivum_est_principium_transcendens_materiam - prop(a, anima_intellectiva, principium_transcendens_materiam) ],
      prop(e, anima_intellectiva, caused_by_the_power_in_the_semen)).
%   Being a subsisting immaterial substance, it can be caused only by
%   creation by God.
ratio(st(i, 118, 2), respondeo(2),
      [ immaterialis_substantia_non_potest_causari_nisi_per_creationem - prop(a, substantia_immaterialis_subsistens, produced_by_creation),
        anima_intellectiva_est_substantia_immaterialis_subsistens - prop(a, anima_intellectiva, substantia_immaterialis_subsistens) ],
      prop(a, anima_intellectiva, produced_by_creation)).
%   To say it is caused by the generator is to say it does not subsist.
ratio(st(i, 118, 2), respondeo(3),
      [ ponere_animam_a_generante_causari_est_ponere_eam_non_subsistentem - prop(e, subsisting, caused_by_the_generator),
        anima_intellectiva_est_subsistens - prop(a, anima_intellectiva, subsisting) ],
      prop(e, anima_intellectiva, caused_by_the_generator)).
%   Ad 2: the intellectual soul is created at the end of human generation,
%   and is at once sensitive and nutritive, the preceding forms being
%   corrupted.
ratio(st(i, 118, 2), ad(2),
      [ anima_intellectiva_creatur_in_fine_generationis_quae_simul_est_sensitiva - prop(e, anima_sensitiva_hominis, caused_by_the_power_in_the_semen) ],
      prop(e, anima_sensitiva_hominis, caused_by_the_power_in_the_semen)).
%   Ad 3: the formation of the body may be from a corporeal power, and
%   the intellectual soul from God alone.
ratio(st(i, 118, 2), ad(3),
      [ formatio_corporis_est_ab_aliqua_virtute_corporali - prop(a, corpus_humanum, formed_by_the_power_of_the_semen) ],
      prop(a, corpus_humanum, formed_by_the_power_of_the_semen)).
%   Ad 5: God co-operates with what is of nature in the act of
%   adulterers, which is good.
ratio(st(i, 118, 2), ad(5),
      [ in_actione_adulterorum_illud_quod_est_naturae_huic_cooperatur_deus - prop(a, god, cooperating_with_sinners) ],
      prop(a, god, cooperating_with_sinners)).

%   Ad 1: by synecdoche the soul is put for the whole man.
solutio(st(i, 118, 2), 1, distinguo(cunctae_animae_quae_egressae_sunt_de_femore_iacob, sensus(per_synecdochen_anima_pro_toto_homine), sensus(de_anima_proprie_sumpta))).
%   Ad 2: of the sensitive soul that precedes in the embryo, which is
%   corrupted; not of the soul that is at once intellectual and
%   sensitive.
solutio(st(i, 118, 2), 2, distinguo(anima_sensitiva_in_homine_generatur_ex_semine, sensus(de_anima_sensitiva_in_embryone_praeexistente), sensus(de_anima_quae_simul_est_intellectiva_et_sensitiva))).
%   Ad 3: the argument holds of agents not ordered to one another.
solutio(st(i, 118, 2), 3, distinguo(unum_et_idem_agens_est_cuius_actio_terminatur_ad_formam_et_materiam, sensus(in_agentibus_non_ordinatis), sensus(in_agentibus_ordinatis))).
%   Ad 4: man begets his like inasmuch as the semen disposes the matter
%   to such a form.
solutio(st(i, 118, 2), 4, distinguo(homo_generat_sibi_simile_secundum_speciem, sensus(quantum_ad_dispositionem_materiae), sensus(quantum_ad_ipsam_formam))).
%   Ad 5: God does not co-operate with the inordinate pleasure, but with
%   what is of nature.
solutio(st(i, 118, 2), 5, distinguo(inconveniens_est_quod_deus_cooperetur_peccantibus, sensus(quantum_ad_inordinatam_voluptatem), sensus(quantum_ad_id_quod_est_naturae))).

st_cite(nihil_egreditur_de_femore_hominis_nisi_causatum_ex_semine, 'Sed nihil egreditur de femore hominis, nisi inquantum causatur ex semine', 'But nothing is produced from the thigh of a man, except from the semen').
st_cite(cunctae_animae_quae_egressae_sunt_de_femore_iacob, 'Dicitur enim Gen. XLVI, cunctae animae quae egressae sunt de femore Iacob, sexaginta sex', 'For it is written (Gn. 46:26): "All the souls that came out of Jacob''s thigh, sixty-six"').
st_cite(in_homine_est_una_anima_intellectiva_sensitiva_et_nutritiva, 'in homine est una et eadem anima secundum substantiam, intellectiva, sensitiva et nutritiva ... Ergo et anima intellectiva causatur ex semine', 'the intellectual, sensitive, and nutritive souls are, in substance, one soul in man ... Therefore the intellectual soul is produced from the semen').
st_cite(anima_sensitiva_in_homine_generatur_ex_semine, 'Sed anima sensitiva in homine generatur ex semine, sicut in aliis animalibus', 'But the sensitive soul in man is generated from the semen, as in other animals').
st_cite(unum_et_idem_agens_est_cuius_actio_terminatur_ad_formam_et_materiam, 'unum et idem agens, est cuius actio terminatur ad formam, et materiam, alioquin ex forma et materia non fieret unum simpliciter. Sed anima intellectiva est forma corporis humani ... Ergo et anima intellectiva per virtutem seminis causatur', 'it is one and the same agent whose action is directed to the matter and to the form: else from the matter and the form there would not result something simply one. But the intellectual soul is the form of the human body ... Therefore the intellectual soul also is produced by the power of the semen').
st_cite(corpus_humanum_formatur_per_virtutem_seminis, 'corporis humani, quod formatur per virtutem seminis', 'which is produced by the power of the semen').
st_cite(homo_generat_sibi_simile_secundum_speciem, 'homo generat sibi simile secundum speciem', 'man begets his like in species').
st_cite(species_humana_constituitur_per_animam_rationalem, 'Sed species humana constituitur per animam rationalem', 'But the human species is constituted by the rational soul').
st_cite(si_animae_rationales_crearentur_deus_cooperaretur_adulteris, 'si animae rationales crearentur a Deo, Deus interdum cooperaretur adulteris, de quorum illicito coitu proles interdum generatur', 'if the rational soul be created by God, sometimes God concurs in the sin of adultery, since sometimes offspring is begotten of illicit intercourse').
st_cite(inconveniens_est_quod_deus_cooperetur_peccantibus, 'inconveniens est dicere quod Deus cooperetur peccantibus', 'it cannot be said that God concurs in sin').
st_cite(animae_rationales_non_seminantur_per_coitum, 'dicitur in libro de Eccles. Dogmat., quod animae rationales non seminantur per coitum', 'It is written in De Eccl. Dogmat. xiv that "the rational soul is not engendered by coition."').
st_cite(virtus_activa_in_materia_non_producit_immaterialem_effectum, 'impossibile est virtutem activam quae est in materia, extendere suam actionem ad producendum immaterialem effectum', 'It is impossible for an active power existing in matter to extend its action to the production of an immaterial effect').
st_cite(principium_intellectivum_est_principium_transcendens_materiam, 'principium intellectivum in homine est principium transcendens materiam, habet enim operationem in qua non communicat corpus', 'the intellectual principle in man transcends matter; for it has an operation in which the body takes no part whatever').
st_cite(immaterialis_substantia_non_potest_causari_nisi_per_creationem, 'cum sit immaterialis substantia, non potest causari per generationem, sed solum per creationem a Deo', 'since it is an immaterial substance it cannot be caused through generation, but only through creation by God').
st_cite(anima_intellectiva_est_substantia_immaterialis_subsistens, 'anima intellectiva, cum habeat operationem sine corpore, est subsistens ... Et cum sit immaterialis substantia', 'since the intellectual soul has an operation independent of the body, it is subsistent ... Moreover, since it is an immaterial substance').
st_cite(ponere_animam_a_generante_causari_est_ponere_eam_non_subsistentem, 'Ponere ergo animam intellectivam a generante causari, nihil est aliud quam ponere eam non subsistentem', 'Therefore to hold that the intellectual soul is caused by the begetter, is nothing else than to hold the soul to be non-subsistent').
st_cite(anima_intellectiva_est_subsistens, 'anima intellectiva, cum habeat operationem sine corpore, est subsistens, ut supra habitum est', 'since the intellectual soul has an operation independent of the body, it is subsistent, as proved above').
st_cite(anima_intellectiva_creatur_in_fine_generationis_quae_simul_est_sensitiva, 'anima intellectiva creatur a Deo in fine generationis humanae, quae simul est et sensitiva et nutritiva, corruptis formis praeexistentibus', 'the intellectual soul is created by God at the end of human generation, and this soul is at the same time sensitive and nutritive, the pre-existing forms being corrupted').
st_cite(formatio_corporis_est_ab_aliqua_virtute_corporali, 'nihil prohibet quin formatio corporis sit ab aliqua virtute corporali, anima autem intellectiva sit a solo Deo', 'nothing hinders the formation of the body from being due to a corporeal power, while the intellectual soul is from God alone').
st_cite(in_actione_adulterorum_illud_quod_est_naturae_huic_cooperatur_deus, 'in actione adulterorum, illud quod est naturae, bonum est, et huic cooperatur Deus', 'In the action of the adulterer, what is of nature is good; in this God concurs').

%   ================================================================
%   a.3  Utrum omnes animae fuerint simul creatae.

conclusio(st(i, 118, 3), prop(e, anima_humana, created_before_the_body)).
conclusio(st(i, 118, 3), prop(a, anima_humana, created_together_with_the_body)).

%   Obj 1: God rested from all His work; which would not be, if He
%   created new souls every day.
ratio(st(i, 118, 3), obj(1),
      [ hoc_non_esset_si_quotidie_novas_animas_crearet - if(prop(a, anima_humana, created_together_with_the_body), prop(e, god, resting_from_all_his_work)),
        requievit_deus_ab_omni_opere_quod_patrarat - prop(a, god, resting_from_all_his_work) ],
      prop(e, anima_humana, created_together_with_the_body)).
%   Obj 2: if souls were created with bodies, countless spiritual
%   substances would be added daily, and the universe would have been
%   imperfect at the beginning; against "God completed all His work".
ratio(st(i, 118, 3), obj(2),
      [ si_animae_crearentur_cum_corporibus_universum_a_principio_fuisset_imperfectum - if(prop(a, anima_humana, created_together_with_the_body), prop(e, universum, perfect_from_the_beginning)),
        deus_omne_opus_suum_complevit - prop(a, universum, perfect_from_the_beginning) ],
      prop(e, anima_humana, created_together_with_the_body)).
%   Obj 3: the end of a thing corresponds to its beginning; and the
%   intellectual soul remains when the body is destroyed.
ratio(st(i, 118, 3), obj(3),
      [ si_anima_remanet_post_corpus_incoepit_esse_ante_corpus - if(prop(a, anima_humana, remaining_when_the_body_is_destroyed), prop(a, anima_humana, created_before_the_body)),
        anima_intellectiva_remanet_destructo_corpore - prop(a, anima_humana, remaining_when_the_body_is_destroyed) ],
      prop(a, anima_humana, created_before_the_body)).
%   Sed contra: the soul is created together with the body.
ratio(st(i, 118, 3), sed_contra,
      [ simul_anima_creatur_cum_corpore - prop(a, anima_humana, created_together_with_the_body) ],
      prop(a, anima_humana, created_together_with_the_body)).
%   Without the body the soul has not the perfection of its nature; and
%   God did not begin His work with things imperfect and outside nature:
%   much less did He make the soul without the body.
ratio(st(i, 118, 3), respondeo(1),
      [ sine_corpore_existens_anima_non_habet_suae_naturae_perfectionem - prop(a, created_before_the_body, beginning_to_be_without_the_perfection_of_its_nature),
        non_fuit_conveniens_ut_deus_ab_imperfectis_suum_opus_inchoaret - prop(e, anima_humana, beginning_to_be_without_the_perfection_of_its_nature) ],
      prop(e, anima_humana, created_before_the_body)).
%   The human soul is not of the same nature as the angels, as its mode
%   of understanding shows.
ratio(st(i, 118, 3), respondeo(2),
      [ anima_humana_non_est_eiusdem_naturae_cum_angelis - prop(e, anima_humana, of_the_same_nature_as_the_angels) ],
      prop(e, anima_humana, of_the_same_nature_as_the_angels)).
%   Souls are not created before bodies, but are created as they are
%   infused into them.
ratio(st(i, 118, 3), respondeo(3),
      [ animae_simul_creantur_cum_corporibus_infunduntur - prop(a, anima_humana, created_together_with_the_body) ],
      prop(a, anima_humana, created_together_with_the_body)).
%   Ad 1: God rested not from all work, since "My Father worketh until
%   now", but from making new genera and species.
ratio(st(i, 118, 3), ad(1),
      [ deus_cessavit_non_ab_omni_opere - prop(e, god, resting_from_all_his_work) ],
      prop(e, god, resting_from_all_his_work)).
%   Ad 2: something can be added daily to the perfection of the universe
%   as to the number of individuals, not as to the number of species.
ratio(st(i, 118, 3), ad(2),
      [ perfectioni_universi_quantum_ad_numerum_specierum_non_additur - prop(a, universum, perfect_from_the_beginning_as_to_the_number_of_species) ],
      prop(a, universum, perfect_from_the_beginning_as_to_the_number_of_species)).
%   Ad 3: the soul's remaining without the body comes from the body's
%   corruption, consequent on sin; God's works did not begin thus.
ratio(st(i, 118, 3), ad(3),
      [ anima_remanet_sine_corpore_per_corruptionem_ex_peccato - prop(a, anima_humana, remaining_when_the_body_is_destroyed) ],
      prop(a, anima_humana, remaining_when_the_body_is_destroyed)).

%   Ad 1: God rested from making new kinds of things, not from all work.
solutio(st(i, 118, 3), 1, distinguo(requievit_deus_ab_omni_opere_quod_patrarat, sensus(a_novis_rerum_generibus_et_speciebus_condendis), sensus(ab_omni_opere))).
solutio(st(i, 118, 3), 2, nego(si_animae_crearentur_cum_corporibus_universum_a_principio_fuisset_imperfectum)).
solutio(st(i, 118, 3), 3, nego(si_anima_remanet_post_corpus_incoepit_esse_ante_corpus)).

st_cite(hoc_non_esset_si_quotidie_novas_animas_crearet, 'Hoc autem non esset, si quotidie novas animas crearet', 'This would not be true if He created new souls every day').
st_cite(requievit_deus_ab_omni_opere_quod_patrarat, 'Dicitur enim Gen. II, requievit Deus ab omni opere quod patrarat', 'For it is written (Gn. 2:2): "God rested Him from all His work which He had done."').
st_cite(si_animae_crearentur_cum_corporibus_universum_a_principio_fuisset_imperfectum, 'Si igitur animae simul crearentur cum corporibus, quotidie innumerabiles spirituales substantiae perfectioni universi adderentur, et sic universum a principio fuisset imperfectum', 'If, therefore, souls were created with the bodies, every day innumerable spiritual substances would be added to the perfection of the universe: consequently at the beginning the universe would have been imperfect').
st_cite(deus_omne_opus_suum_complevit, 'Quod est contra illud quod dicitur Gen. II, Deum omne opus suum complesse', 'This is contrary to Gn. 2:2, where it is said that "God ended" all "His work."').
st_cite(si_anima_remanet_post_corpus_incoepit_esse_ante_corpus, 'finis rei respondet eius principio ... Ergo incoepit esse ante corpus', 'the end of a thing corresponds to its beginning ... Therefore it began to exist before the body').
st_cite(anima_intellectiva_remanet_destructo_corpore, 'Sed anima intellectiva remanet, destructo corpore', 'But the intellectual soul remains, when the body perishes').
st_cite(simul_anima_creatur_cum_corpore, 'dicitur in libro de Eccles. Dogmat., quod simul anima creatur cum corpore', 'It is said (De Eccl. Dogmat. xiv, xviii) that "the soul is created together with the body."').
st_cite(sine_corpore_existens_anima_non_habet_suae_naturae_perfectionem, 'Si enim animae naturale est corpori uniri, esse sine corpore est sibi contra naturam, et sine corpore existens non habet suae naturae perfectionem', 'For if it is natural to the soul to be united to the body, it is unnatural to it to be without a body, and as long as it is without a body it is deprived of its natural perfection').
st_cite(non_fuit_conveniens_ut_deus_ab_imperfectis_suum_opus_inchoaret, 'Non fuit autem conveniens ut Deus ab imperfectis suum opus inchoaret, et ab his quae sunt praeter naturam ... Multo igitur minus fecit animam sine corpore', 'Now it was not fitting that God should begin His work with things imperfect and unnatural ... Much less, therefore, did He make the soul without a body').
st_cite(anima_humana_non_est_eiusdem_naturae_cum_angelis, 'Quod etiam anima humana non sit eiusdem naturae cum Angelis, ipse diversus modus intelligendi ostendit', 'Moreover, that the human soul is not of the same nature as the angels, is proved from the different mode of understanding').
st_cite(animae_simul_creantur_cum_corporibus_infunduntur, 'simpliciter confitendum est quod animae non sunt creatae ante corpora, sed simul creantur cum corporibus infunduntur', 'we must simply confess that souls were not created before bodies, but are created at the same time as they are infused into them').
st_cite(deus_cessavit_non_ab_omni_opere, 'Deus dicitur cessasse die septimo, non quidem ab omni opere, cum dicatur Ioan. V, pater meus usque modo operatur; sed a novis rerum generibus et speciebus condendis', 'God is said to have rested on the seventh day, not from all work, since we read (Jn. 5:17): "My Father worketh until now"; but from the creation of any new genera and species').
st_cite(perfectioni_universi_quantum_ad_numerum_specierum_non_additur, 'perfectioni universi, quantum ad numerum individuorum, quotidie potest addi aliquid, non autem quantum ad numerum specierum', 'Something can be added every day to the perfection of the universe, as to the number of individuals, but not as to the number of species').
st_cite(anima_remanet_sine_corpore_per_corruptionem_ex_peccato, 'hoc quod anima remanet sine corpore, contingit per corporis corruptionem, quae consecuta est ex peccato. Unde non fuit conveniens quod ab hoc inciperent Dei opera', 'That the soul remains without the body is due to the corruption of the body, which was a result of sin. Consequently it was not fitting that God should make the soul without the body from the beginning').
