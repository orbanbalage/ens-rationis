/*  summa/prima_pars/q090.pl -- I q.90, the first production of man as
    to the soul.

    De prima hominis productione quantum ad animam: the soul is made,
    not of the substance of God (a.1); the rational soul is brought into
    being only by creation (a.2), immediately by God, not by the angels
    (a.3); and the human soul was created together with the body, not
    before it (a.4).  Texts are in summa/data/prima_pars/q090.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum anima sit facta, vel sit de substantia Dei.

conclusio(st(i, 90, 1), prop(e, anima_humana, of_the_substance_of_god)).

ratio(st(i, 90, 1), obj(1),
      [ inspiravit_in_faciem_eius_spiraculum_vitae - prop(a, anima_humana, breathed_forth_by_god),
        ille_qui_spirat_aliquid_a_se_emittit - prop(a, breathed_forth_by_god, of_the_substance_of_god) ],
      prop(a, anima_humana, of_the_substance_of_god)).
ratio(st(i, 90, 1), obj(2),
      [ anima_est_forma_simplex_ergo_actus - prop(a, anima_humana, a_simple_form),
        forma_est_actus_ergo_anima_est_actus_purus - prop(a, a_simple_form, a_pure_act),
        actus_purus_est_solius_dei - prop(a, a_pure_act, of_the_substance_of_god) ],
      prop(a, anima_humana, of_the_substance_of_god)).
ratio(st(i, 90, 1), obj(3),
      [ quaecumque_sunt_et_nullo_modo_differunt_sunt_idem - if(prop(a, deus_et_mens_humana, existing_and_in_no_way_differing), prop(a, anima_humana, of_the_substance_of_god)),
        deus_et_mens_sunt_et_nullo_modo_differunt - prop(a, deus_et_mens_humana, existing_and_in_no_way_differing) ],
      prop(a, anima_humana, of_the_substance_of_god)).
ratio(st(i, 90, 1), sed_contra,
      [ deum_animam_non_de_nihilo_sed_de_seipso_fecisse_perversum - prop(e, anima_humana, of_the_substance_of_god) ],
      prop(e, anima_humana, of_the_substance_of_god)).
%   The human soul is sometimes understanding in potency, acquires its
%   knowledge from things, and has diverse powers: all foreign to the
%   nature of God, who is pure act, receives nothing from another, and
%   has no diversity in Himself.
ratio(st(i, 90, 1), respondeo,
      [ anima_humana_est_quandoque_intelligens_in_potentia - prop(a, anima_humana, sometimes_in_potency_receiving_knowledge_from_things_and_having_diverse_powers),
        quae_omnia_aliena_sunt_a_dei_natura - prop(e, sometimes_in_potency_receiving_knowledge_from_things_and_having_diverse_powers, of_the_substance_of_god) ],
      prop(e, anima_humana, of_the_substance_of_god)).
%   Ad 1: "to breathe" is not taken bodily: for God to breathe is to make
%   a spirit; and even a man breathing bodily sends forth not his own
%   substance but something extraneous.
ratio(st(i, 90, 1), ad(1),
      [ idem_est_deum_inspirare_quod_spiritum_facere - prop(e, anima_humana, of_the_substance_of_god),
        anima_est_spiraculum_vitae_quod_deus_inspiravit - prop(a, anima_humana, breathed_forth_by_god) ],
      prop(o, breathed_forth_by_god, of_the_substance_of_god)).
%   Ad 2: the soul, though a simple form in its essence, is not its own
%   being but a being by participation, and so not pure act.
ratio(st(i, 90, 1), ad(2),
      [ anima_non_est_actus_purus_sicut_deus - prop(e, anima_humana, a_pure_act),
        anima_etsi_sit_forma_simplex_secundum_suam_essentiam - prop(a, anima_humana, a_simple_form) ],
      prop(o, a_simple_form, a_pure_act)).
%   Ad 3: what differs, properly, differs by something; simple things
%   are diverse by themselves, not by differences of which they are
%   composed.
ratio(st(i, 90, 1), ad(3),
      [ simplicia_diversa_sunt_seipsis - prop(a, deus_et_mens_humana, diverse_by_themselves_though_not_differing_by_differences) ],
      prop(a, deus_et_mens_humana, diverse_by_themselves_though_not_differing_by_differences)).

solutio(st(i, 90, 1), 1, nego(ille_qui_spirat_aliquid_a_se_emittit)).
solutio(st(i, 90, 1), 2, nego(forma_est_actus_ergo_anima_est_actus_purus)).
solutio(st(i, 90, 1), 3, nego(quaecumque_sunt_et_nullo_modo_differunt_sunt_idem)).

st_cite(inspiravit_in_faciem_eius_spiraculum_vitae, 'dicitur enim Gen. II, formavit Deus hominem de limo terrae, et inspiravit in faciem eius spiraculum vitae, et factus est homo in animam viventem', 'for it is written (Gn. 2:7): "God formed man of the slime of the earth, and breathed into his face the breath of life, and man was made a living soul"').
st_cite(ille_qui_spirat_aliquid_a_se_emittit, 'sed ille qui spirat, aliquid a se emittit. Ergo anima qua homo vivit, est aliquid de substantia Dei', 'but he who breathes sends forth something of himself. Therefore the soul, whereby man lives, is of the Divine substance').
st_cite(anima_est_forma_simplex_ergo_actus, 'sicut supra habitum est, anima est forma simplex', 'as above explained, the soul is a simple form').
st_cite(forma_est_actus_ergo_anima_est_actus_purus, 'sed forma est actus. Ergo anima est actus purus', 'but a form is an act. Therefore the soul is a pure act').
st_cite(actus_purus_est_solius_dei, 'quod est solius Dei. Ergo anima est de substantia Dei', 'which applies to God alone. Therefore the soul is of God''s substance').
st_cite(quaecumque_sunt_et_nullo_modo_differunt_sunt_idem, 'quaecumque sunt, et nullo modo differunt, sunt idem', 'things that exist and do not differ are the same').
st_cite(deus_et_mens_sunt_et_nullo_modo_differunt, 'sed Deus et mens sunt, et nullo modo differunt, quia oporteret quod aliquibus differentiis differrent, et sic essent composita', 'but God and the mind exist, and in no way differ, for they could only be differentiated by certain differences, and thus would be composite').
st_cite(deum_animam_non_de_nihilo_sed_de_seipso_fecisse_perversum, 'Augustinus, in libro de origine animae, enumerat quaedam quae dicit esse multum aperteque perversa, et fidei Catholicae adversa; inter quae primum est, quod quidam dixerunt Deum animam non de nihilo, sed de seipso fecisse', 'Augustine (De Orig. Animae iii, 15) mentions certain opinions which he calls "exceedingly and evidently perverse, and contrary to the Catholic Faith," among which the first is the opinion that "God made the soul not out of nothing, but from Himself"').
st_cite(anima_humana_est_quandoque_intelligens_in_potentia, 'anima humana est quandoque intelligens in potentia, et scientiam quodammodo a rebus acquirit, et habet diversas potentias', 'the human soul is sometimes in a state of potentiality to the act of intelligence').
st_cite(quae_omnia_aliena_sunt_a_dei_natura, 'quae omnia aliena sunt a Dei natura, qui est actus purus, et nihil ab alio accipiens, et nullam in se diversitatem habens', 'all of which are incompatible with the Divine Nature, Which is a pure act').
st_cite(idem_est_deum_inspirare_quod_spiritum_facere, 'inspirare non est accipiendum corporaliter, sed idem est Deum inspirare, quod spiritum facere. Quamvis et homo corporaliter spirans non emittat aliquid de sua substantia, sed de natura extranea', 'the term "breathe" is not to be taken in the material sense; but as regards the act of God, to breathe, is the same as to "make a spirit." Moreover, in the material sense, man by breathing does not send forth anything of his own substance, but an extraneous thing').
st_cite(anima_est_spiraculum_vitae_quod_deus_inspiravit, '(implicitum:) anima est spiraculum vitae quod Deus inspiravit in faciem hominis', '(implicit:) the soul is the breath of life which God breathed into the face of man').
st_cite(anima_non_est_actus_purus_sicut_deus, 'non tamen est suum esse, sed est ens per participationem ... et ideo non est actus purus, sicut Deus', 'yet it is not its own existence, but is a being by participation ... therefore it is not a pure act like God').
st_cite(anima_etsi_sit_forma_simplex_secundum_suam_essentiam, 'anima, etsi sit forma simplex secundum suam essentiam', 'although the soul is a simple form in its essence').
st_cite(simplicia_diversa_sunt_seipsis, 'licet omne differens sit diversum, non tamen omne diversum est differens ... nam simplicia diversa sunt seipsis, non autem differunt aliquibus differentiis, ex quibus componantur', 'although all that differ are diverse, yet all things that are diverse do not differ. For simple things are diverse; yet do not differ from one another by differences which enter into their composition').

%   ================================================================
%   a.2  Utrum anima sit producta in esse per creationem.

%   "Anima rationalis non potest fieri nisi per creationem."
conclusio(st(i, 90, 2), prop(a, anima_rationalis, made_by_creation)).
conclusio(st(i, 90, 2), prop(e, anima_rationalis, made_of_preexisting_matter)).

ratio(st(i, 90, 2), obj(1),
      [ quod_in_se_habet_aliquid_materiale_fit_ex_materia - prop(a, having_something_material_in_itself, made_of_preexisting_matter),
        anima_habet_in_se_aliquid_materiale - prop(a, anima_rationalis, having_something_material_in_itself) ],
      prop(a, anima_rationalis, made_of_preexisting_matter)).
ratio(st(i, 90, 2), obj(2),
      [ omnis_actus_materiae_educitur_de_potentia_materiae - prop(a, the_act_of_some_matter, made_of_preexisting_matter),
        anima_est_actus_materiae_corporalis - prop(a, anima_rationalis, the_act_of_some_matter) ],
      prop(a, anima_rationalis, made_of_preexisting_matter)).
ratio(st(i, 90, 2), obj(3),
      [ si_anima_fit_per_creationem_pari_ratione_omnes_alia_forma_quaelibet - if(prop(a, anima_rationalis, made_by_creation), prop(a, alia_forma_quaelibet, made_by_creation)),
        nulla_forma_exibit_in_esse_per_generationem_quod_est_inconveniens - prop(e, alia_forma_quaelibet, made_by_creation) ],
      prop(e, anima_rationalis, made_by_creation)).
ratio(st(i, 90, 2), sed_contra,
      [ est_homo_ad_imaginem_dei_secundum_animam - prop(a, anima_rationalis, that_by_which_man_is_to_the_image_of_god),
        creavit_deus_hominem_ad_imaginem_suam - prop(a, that_by_which_man_is_to_the_image_of_god, made_by_creation) ],
      prop(a, anima_rationalis, made_by_creation)).
%   To be made belongs to a thing as being does: properly to subsistent
%   things.  The rational soul is a subsistent form, and so properly is
%   and is made; and it cannot be made of pre-existing matter, neither
%   corporeal, for then it would be of a corporeal nature, nor
%   spiritual, for then spiritual substances would be transmuted into
%   one another.
ratio(st(i, 90, 2), respondeo(1),
      [ quod_fit_ex_materia_praeiacente_esset_naturae_corporeae_vel_ex_substantia_spirituali_transmutata - prop(a, made_of_preexisting_matter, either_of_a_corporeal_nature_or_transmuted_from_a_spiritual_substance),
        anima_rationalis_non_est_naturae_corporeae_neque_ex_spirituali_transmutatur - prop(e, anima_rationalis, either_of_a_corporeal_nature_or_transmuted_from_a_spiritual_substance) ],
      prop(e, anima_rationalis, made_of_preexisting_matter)).
ratio(st(i, 90, 2), respondeo(2),
      [ anima_rationalis_est_forma_subsistens_unde_sibi_proprie_competit_fieri - prop(a, anima_rationalis, properly_made_but_not_of_preexisting_matter),
        necesse_est_dicere_quod_non_fiat_nisi_per_creationem - prop(a, properly_made_but_not_of_preexisting_matter, made_by_creation) ],
      prop(a, anima_rationalis, made_by_creation)).
%   Ad 3: of non-subsistent forms it is not proper to be made: they are
%   said to be made because the subsistent composites are made.
ratio(st(i, 90, 2), ad(3),
      [ nulli_formae_non_subsistenti_proprie_competit_fieri - prop(a, alia_forma_quaelibet, said_to_be_made_only_because_the_composites_are_made) ],
      prop(a, alia_forma_quaelibet, said_to_be_made_only_because_the_composites_are_made)).

%   Ad 1: in the soul the simple essence is as the material element and
%   participated being as the formal; and were it composed of a
%   spiritual matter, that matter would not be in potency to another
%   form.
solutio(st(i, 90, 2), 1, distinguo(anima_habet_in_se_aliquid_materiale, sensus(sicut_materiale_est_ipsa_simplex_essentia), sensus(materia_quae_est_in_potentia_ad_aliam_formam))).
%   Ad 2: to be educed from the potency of matter is for what was in
%   potency to become actual; but the rational soul does not depend on
%   corporeal matter for its being, which is subsistent.
solutio(st(i, 90, 2), 2, distinguo(omnis_actus_materiae_educitur_de_potentia_materiae, sensus(de_actu_qui_habet_esse_dependens_a_materia), sensus(de_actu_qui_habet_esse_subsistens))).
solutio(st(i, 90, 2), 3, nego(si_anima_fit_per_creationem_pari_ratione_omnes_alia_forma_quaelibet)).

st_cite(quod_in_se_habet_aliquid_materiale_fit_ex_materia, 'quod enim in se habet aliquid materiale, fit ex materia', 'for that which has in itself something material is produced from matter').
st_cite(anima_habet_in_se_aliquid_materiale, 'sed anima habet in se aliquid materiale, cum non sit actus purus', 'but the soul is in part material, since it is not a pure act').
st_cite(omnis_actus_materiae_educitur_de_potentia_materiae, 'omnis actus materiae alicuius videtur educi de potentia materiae, cum enim materia sit in potentia ad actum, actus quilibet praeexistit in materia in potentia', 'every actuality of matter is educed from the potentiality of that matter; for since matter is in potentiality to act, any act pre-exists in matter potentially').
st_cite(anima_est_actus_materiae_corporalis, 'sed anima est actus materiae corporalis, ut ex eius definitione apparet', 'but the soul is the act of corporeal matter, as is clear from its definition').
st_cite(si_anima_fit_per_creationem_pari_ratione_omnes_alia_forma_quaelibet, 'anima est forma quaedam. Si igitur anima fit per creationem, pari ratione omnes aliae formae', 'the soul is a form. Therefore, if the soul is created, all other forms also are created').
st_cite(nulla_forma_exibit_in_esse_per_generationem_quod_est_inconveniens, 'et sic nulla forma exibit in esse per generationem. Quod est inconveniens', 'thus no forms would come into existence by generation; which is not true').
st_cite(est_homo_ad_imaginem_dei_secundum_animam, 'est autem homo ad imaginem Dei secundum animam', 'but man is like to God in his soul').
st_cite(creavit_deus_hominem_ad_imaginem_suam, 'dicitur Gen. I, creavit Deus hominem ad imaginem suam', 'it is written (Gn. 1:27): "God created man to His own image"').
st_cite(quod_fit_ex_materia_praeiacente_esset_naturae_corporeae_vel_ex_substantia_spirituali_transmutata, 'non potest fieri ex materia praeiacente, neque corporali, quia sic esset naturae corporeae; neque spirituali, quia sic substantiae spirituales in invicem transmutarentur', 'it cannot be made of pre-existing matter, whether corporeal, which would render it a corporeal being, or spiritual, which would involve the transmutation of one spiritual substance into another').
st_cite(anima_rationalis_non_est_naturae_corporeae_neque_ex_spirituali_transmutatur, '(implicitum:) anima rationalis neque est naturae corporeae, neque fit ex alia substantia spirituali transmutata', '(implicit:) the rational soul is neither a corporeal being nor made by the transmutation of another spiritual substance').
st_cite(anima_rationalis_est_forma_subsistens_unde_sibi_proprie_competit_fieri, 'anima autem rationalis est forma subsistens, ut supra habitum est. Unde sibi proprie competit esse et fieri. Et quia non potest fieri ex materia praeiacente', 'on the other hand, the rational soul is a subsistent form ... wherefore it is competent to be and to be made. And since it cannot be made of pre-existing matter').
st_cite(necesse_est_dicere_quod_non_fiat_nisi_per_creationem, 'necesse est dicere quod non fiat nisi per creationem', 'we must conclude that it cannot exist except by creation').
st_cite(nulli_formae_non_subsistenti_proprie_competit_fieri, 'nulli formae non subsistenti proprie competit fieri, sed dicuntur fieri per hoc quod composita subsistentia fiunt', 'properly speaking, it does not belong to any non-existing form to be made; but such are said to be made through the composite substances being made').

%   ================================================================
%   a.3  Utrum anima rationalis sit producta a Deo immediate.

conclusio(st(i, 90, 3), prop(a, anima_rationalis, produced_immediately_by_god)).
conclusio(st(i, 90, 3), prop(e, anima_rationalis, produced_by_means_of_a_higher_creature)).

ratio(st(i, 90, 3), obj(1),
      [ corpora_inferiora_producuntur_per_corpora_superiora - prop(a, a_lower_thing_in_an_order_of_things, produced_by_means_of_a_higher_creature),
        inferiores_spiritus_qui_sunt_animae_rationales - prop(a, anima_rationalis, a_lower_thing_in_an_order_of_things) ],
      prop(a, anima_rationalis, produced_by_means_of_a_higher_creature)).
ratio(st(i, 90, 3), obj(2),
      [ exitus_rerum_a_principio_respondet_reductioni_rerum_in_finem - prop(a, a_lower_thing_forwarded_to_its_end_by_higher_things, produced_by_means_of_a_higher_creature),
        infima_reducuntur_per_prima - prop(a, anima_rationalis, a_lower_thing_forwarded_to_its_end_by_higher_things) ],
      prop(a, anima_rationalis, produced_by_means_of_a_higher_creature)).
ratio(st(i, 90, 3), obj(3),
      [ angeli_poterunt_facere_aliquid_infra_se_secundum_speciem_naturae - prop(a, specifically_inferior_to_the_angels, produced_by_means_of_a_higher_creature),
        anima_rationalis_est_infra_angelos_secundum_speciem_naturae - prop(a, anima_rationalis, specifically_inferior_to_the_angels) ],
      prop(a, anima_rationalis, produced_by_means_of_a_higher_creature)).
ratio(st(i, 90, 3), sed_contra,
      [ deus_ipse_inspiravit_in_faciem_hominis_spiraculum_vitae - prop(a, anima_rationalis, produced_immediately_by_god) ],
      prop(a, anima_rationalis, produced_immediately_by_god)).
%   The rational soul can be produced only by creation (a.2); God alone
%   can create, the first agent alone acting without presupposing
%   anything; every other agent acts by transmutation.
ratio(st(i, 90, 3), respondeo(1),
      [ anima_rationalis_non_potest_produci_nisi_per_creationem - prop(a, anima_rationalis, producible_only_by_creation),
        solus_deus_potest_creare - prop(a, producible_only_by_creation, produced_immediately_by_god) ],
      prop(a, anima_rationalis, produced_immediately_by_god)).
ratio(st(i, 90, 3), respondeo(2),
      [ anima_rationalis_non_potest_produci_per_transmutationem - prop(a, anima_rationalis, producible_only_by_creation),
        nullum_aliud_agens_agit_nisi_transmutando - prop(e, producible_only_by_creation, produced_by_means_of_a_higher_creature) ],
      prop(e, anima_rationalis, produced_by_means_of_a_higher_creature)).
%   The closing reply: that bodies cause their like or lower things, and
%   that the higher lead the lower to their end, all comes about by a
%   certain transmutation.
ratio(st(i, 90, 3), ad(all),
      [ totum_hoc_provenit_per_quandam_transmutationem - prop(a, causalitas_corporum_et_superiorum, effected_through_a_certain_transmutation) ],
      prop(a, causalitas_corporum_et_superiorum, effected_through_a_certain_transmutation)).

solutio(st(i, 90, 3), 1, distinguo(corpora_inferiora_producuntur_per_corpora_superiora, sensus(per_quandam_transmutationem), sensus(per_creationem))).
solutio(st(i, 90, 3), 2, distinguo(exitus_rerum_a_principio_respondet_reductioni_rerum_in_finem, sensus(per_quandam_transmutationem), sensus(per_creationem))).
solutio(st(i, 90, 3), 3, distinguo(angeli_poterunt_facere_aliquid_infra_se_secundum_speciem_naturae, sensus(per_quandam_transmutationem), sensus(per_creationem))).

st_cite(corpora_inferiora_producuntur_per_corpora_superiora, 'maior enim ordo est in spiritualibus quam in corporalibus. Sed corpora inferiora producuntur per corpora superiora, ut Dionysius dicit, IV cap. de Div. Nom.', 'for spiritual things have more order than corporeal things. But inferior bodies are produced by means of the superior, as Dionysius says (Div. Nom. iv)').
st_cite(inferiores_spiritus_qui_sunt_animae_rationales, 'inferiores spiritus, qui sunt animae rationales', 'the inferior spirits, who are the rational souls').
st_cite(exitus_rerum_a_principio_respondet_reductioni_rerum_in_finem, 'finis rerum respondet principio, Deus enim est principium et finis rerum. Ergo et exitus rerum a principio respondet reductioni rerum in finem', 'the end corresponds to the beginning of things; for God is the beginning and end of all. Therefore the issue of things from their beginning corresponds to the forwarding of them to their end').
st_cite(infima_reducuntur_per_prima, 'sed infima reducuntur per prima, ut Dionysius dicit', 'but "inferior things are forwarded by the higher," as Dionysius says').
st_cite(angeli_poterunt_facere_aliquid_infra_se_secundum_speciem_naturae, 'perfectum est quod potest sibi simile facere, ut dicitur in IV Meteor. Sed spirituales substantiae sunt multo magis perfectae quam corporales. Cum ergo corpora faciant sibi similia secundum speciem, multo magis Angeli poterunt facere aliquid infra se secundum speciem naturae', '"perfect is that which can produce its like," as is stated Metaph. v. But spiritual substances are much more perfect than corporeal. Therefore, since bodies produce their like in their own species, much more are angels able to produce something specifically inferior to themselves').
st_cite(anima_rationalis_est_infra_angelos_secundum_speciem_naturae, 'scilicet animam rationalem', 'and such is the rational soul').
st_cite(deus_ipse_inspiravit_in_faciem_hominis_spiraculum_vitae, 'dicitur Gen. II, quod Deus ipse inspiravit in faciem hominis spiraculum vitae', 'it is written (Gn. 2:7) that God Himself "breathed into the face of man the breath of life"').
st_cite(anima_rationalis_non_potest_produci_nisi_per_creationem, 'ostensum est enim quod anima rationalis non potest produci nisi per creationem', 'for it has been proved that the rational soul cannot be produced except by creation').
st_cite(solus_deus_potest_creare, 'solus autem Deus potest creare. Quia solius primi agentis est agere, nullo praesupposito', 'now, God alone can create; for the first agent alone can act without presupposing the existence of anything').
st_cite(anima_rationalis_non_potest_produci_per_transmutationem, 'et quia anima rationalis non potest produci per transmutationem alicuius materiae, ideo non potest produci nisi a Deo immediate', 'since, therefore, the rational soul cannot be produced by a change in matter, it cannot be produced, save immediately by God').
st_cite(nullum_aliud_agens_agit_nisi_transmutando, 'quod autem agit aliquid ex aliquo praesupposito, agit transmutando. Et ideo nullum aliud agens agit nisi transmutando; sed solus Deus agit creando', 'and every agent, that presupposes something to its act, acts by making a change therein. Therefore everything else acts by producing a change, whereas God alone acts by creation').
st_cite(totum_hoc_provenit_per_quandam_transmutationem, 'nam quod corpora causant vel sibi similia vel inferiora, et quod superiora reducunt inferiora, totum hoc provenit per quandam transmutationem', 'for that bodies produce their like or something inferior to themselves, and that the higher things lead forward the inferior—all these things are effected through a certain transmutation').

%   ================================================================
%   a.4  Utrum anima humana fuerit producta ante corpus.

conclusio(st(i, 90, 4), prop(e, anima_humana, created_before_the_body)).
conclusio(st(i, 90, 4), prop(a, anima_humana, created_in_the_body)).

ratio(st(i, 90, 4), obj(1),
      [ opus_creationis_praecessit_opus_distinctionis_et_ornatus - prop(a, made_by_the_work_of_creation_that_preceded_the_work_of_adornment, created_before_the_body),
        anima_producta_est_in_esse_per_creationem - prop(a, anima_humana, made_by_the_work_of_creation_that_preceded_the_work_of_adornment) ],
      prop(a, anima_humana, created_before_the_body)).
ratio(st(i, 90, 4), obj(2),
      [ anima_rationalis_magis_convenit_cum_angelis_quam_cum_animalibus_brutis - prop(a, anima_humana, having_more_in_common_with_the_angels_than_with_brute_animals),
        angeli_creati_fuerunt_ante_corpora - prop(a, having_more_in_common_with_the_angels_than_with_brute_animals, created_before_the_body) ],
      prop(a, anima_humana, created_before_the_body)).
ratio(st(i, 90, 4), obj(3),
      [ finis_proportionatur_principio - if(prop(a, anima_humana, outlasting_the_body_in_the_end), prop(a, anima_humana, created_before_the_body)),
        anima_in_fine_remanet_post_corpus - prop(a, anima_humana, outlasting_the_body_in_the_end) ],
      prop(a, anima_humana, created_before_the_body)).
ratio(st(i, 90, 4), sed_contra,
      [ anima_est_proprius_actus_corporis - prop(a, anima_humana, the_proper_act_of_the_body),
        actus_proprius_fit_in_potentia_propria - prop(a, the_proper_act_of_the_body, created_in_the_body) ],
      prop(a, anima_humana, created_in_the_body)).
%   God made the first things in the perfect state of their nature; the
%   soul, a part of human nature, has its natural perfection only as
%   united to the body: so it would not have been fitting for it to be
%   created without the body.
ratio(st(i, 90, 4), respondeo(1),
      [ anima_non_habet_naturalem_perfectionem_nisi_corpori_unita - prop(a, anima_humana, having_its_natural_perfection_only_as_united_to_the_body),
        non_fuisset_conveniens_animam_sine_corpore_creari - prop(e, having_its_natural_perfection_only_as_united_to_the_body, created_before_the_body) ],
      prop(e, anima_humana, created_before_the_body)).
%   Holding Augustine's opinion of the six days, the soul preceded only
%   by a generic likeness to the angels, in intellectual nature; but it
%   was itself created together with the body.
ratio(st(i, 90, 4), respondeo(2),
      [ anima_unitur_corpori_ut_forma_et_est_naturaliter_pars_humanae_naturae - prop(a, anima_humana, united_to_the_body_as_its_form_and_naturally_a_part_of_human_nature),
        ipsa_vero_fuit_creata_simul_cum_corpore - prop(a, united_to_the_body_as_its_form_and_naturally_a_part_of_human_nature, created_in_the_body) ],
      prop(a, anima_humana, created_in_the_body)).
%   Ad 3: that the soul remains after the body is due to a defect of the
%   body, death, which was not due at the soul's creation.
ratio(st(i, 90, 4), ad(3),
      [ animam_remanere_post_corpus_accidit_per_defectum_corporis - prop(a, anima_humana, outlasting_the_body_by_a_defect_not_due_at_its_creation) ],
      prop(a, anima_humana, outlasting_the_body_by_a_defect_not_due_at_its_creation)).

%   Ad 1: the argument would hold if the soul had a complete species of
%   its own; but being naturally the form of the body, it was to be
%   created in the body.
solutio(st(i, 90, 4), 1, distinguo(opus_creationis_praecessit_opus_distinctionis_et_ornatus, sensus(si_anima_haberet_integram_speciem), sensus(inquantum_anima_est_naturaliter_forma_corporis))).
%   Ad 2: likewise; as the form of the body it belongs to the genus of
%   animals, as their formal principle.
solutio(st(i, 90, 4), 2, distinguo(angeli_creati_fuerunt_ante_corpora, sensus(si_anima_haberet_integram_speciem), sensus(inquantum_anima_est_naturaliter_forma_corporis))).
solutio(st(i, 90, 4), 3, nego(finis_proportionatur_principio)).

st_cite(opus_creationis_praecessit_opus_distinctionis_et_ornatus, 'opus enim creationis praecessit opus distinctionis et ornatus, ut supra habitum est ... corpus autem factum est in fine ornatus', 'for the work of creation preceded the work of distinction and adornment ... whereas the body was made at the end of the work of adornment').
st_cite(anima_producta_est_in_esse_per_creationem, 'sed anima producta est in esse per creationem', 'but the soul was made by creation').
st_cite(anima_rationalis_magis_convenit_cum_angelis_quam_cum_animalibus_brutis, 'anima rationalis magis convenit cum Angelis quam cum animalibus brutis', 'the rational soul has more in common with the angels than with the brute animals').
st_cite(angeli_creati_fuerunt_ante_corpora, 'sed Angeli creati fuerunt ante corpora, vel statim a principio cum corporali materia; corpus autem hominis formatum est sexto die, quando et bruta animalia sunt producta', 'but angels were created before bodies, or at least, at the beginning with corporeal matter; whereas the body of man was formed on the sixth day, when also the animals were made').
st_cite(finis_proportionatur_principio, 'finis proportionatur principio ... ergo et in principio fuit creata ante corpus', 'the end is proportionate to the beginning ... therefore in the beginning it was created before the body').
st_cite(anima_in_fine_remanet_post_corpus, 'sed anima in fine remanet post corpus', 'but in the end the soul outlasts the body').
st_cite(anima_est_proprius_actus_corporis, 'cum ergo anima sit proprius actus corporis, anima producta est in corpore', 'therefore since the soul is the proper act of the body, the soul was produced in the body').
st_cite(actus_proprius_fit_in_potentia_propria, 'actus proprius fit in potentia propria', 'the proper act is produced in its proper potentiality').
st_cite(anima_non_habet_naturalem_perfectionem_nisi_corpori_unita, 'manifestum est enim quod Deus primas res instituit in perfecto statu suae naturae ... anima autem, cum sit pars humanae naturae, non habet naturalem perfectionem nisi secundum quod est corpori unita', 'for it is clear that God made the first things in their perfect natural state ... now the soul, as a part of human nature, has its natural perfection only as united to the body').
st_cite(non_fuisset_conveniens_animam_sine_corpore_creari, 'unde non fuisset conveniens animam sine corpore creari', 'therefore it would have been unfitting for the soul to be created without the body').
st_cite(anima_unitur_corpori_ut_forma_et_est_naturaliter_pars_humanae_naturae, 'si autem anima unitur corpori ut forma, et est naturaliter pars humanae naturae, hoc omnino esse non potest', 'but if the soul is united to the body as its form, and is naturally a part of human nature, the above supposition is quite impossible').
st_cite(ipsa_vero_fuit_creata_simul_cum_corpore, 'dici poterit quod anima humana praecessit in operibus sex dierum secundum quandam similitudinem generis, prout convenit cum Angelis in intellectuali natura; ipsa vero fuit creata simul cum corpore', 'we may say that the human soul preceded in the work of the six days by a certain generic similitude, so far as it has intellectual nature in common with the angels; but was itself created at the same time as the body').
st_cite(animam_remanere_post_corpus_accidit_per_defectum_corporis, 'animam remanere post corpus, accidit per defectum corporis, qui est mors. Qui quidem defectus in principio creationis animae, esse non debuit', 'that the soul remains after the body, is due to a defect of the body, namely, death. Which defect was not due when the soul was first created').
