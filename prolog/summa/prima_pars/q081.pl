/*  summa/prima_pars/q081.pl -- I q.81, sensuality.

    De sensualitate: whether sensuality is only appetitive (a.1), whether
    it is divided into the irascible and concupiscible as distinct powers
    (a.2), and whether these obey reason (a.3).  Texts are in
    summa/data/prima_pars/q081.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum sensualitas sit vis appetitiva tantum.

conclusio(st(i, 81, 1), prop(a, sensualitas, an_appetitive_power)).
conclusio(st(i, 81, 1), prop(e, sensualitas, a_cognitive_power)).

ratio(st(i, 81, 1), obj(1),
      [ sensualis_motus_in_corporis_sensus_intenditur - prop(a, sensualitas, comprising_the_bodily_senses),
        corporis_sensus_sub_vi_cognitiva - prop(a, comprising_the_bodily_senses, a_cognitive_power) ],
      prop(a, sensualitas, a_cognitive_power)).
ratio(st(i, 81, 1), obj(2),
      [ quae_cadunt_sub_una_divisione_videntur_unius_generis - prop(a, divided_against_the_higher_and_lower_reason, a_cognitive_power),
        augustinus_dividit_sensualitatem_contra_rationem - prop(a, sensualitas, divided_against_the_higher_and_lower_reason) ],
      prop(a, sensualitas, a_cognitive_power)).
ratio(st(i, 81, 1), obj(3),
      [ sensualitas_tenet_locum_serpentis - prop(a, sensualitas, signified_by_the_serpent),
        serpens_nuntians_et_proponens_peccatum - prop(a, signified_by_the_serpent, a_cognitive_power) ],
      prop(a, sensualitas, a_cognitive_power)).
ratio(st(i, 81, 1), sed_contra,
      [ sensualitas_definitur_appetitus_rerum_ad_corpus_pertinentium - prop(a, sensualitas, an_appetitive_power) ],
      prop(a, sensualitas, an_appetitive_power)).
%   The name of sensuality is taken from the sensual movement, as the name
%   of a power from its act; and the sensual movement is the appetite
%   following sensitive apprehension.
ratio(st(i, 81, 1), respondeo(1),
      [ motus_sensualis_est_appetitus - prop(a, named_from_the_sensual_movement, an_appetitive_power),
        nomen_sensualitatis_a_sensuali_motu - prop(a, sensualitas, named_from_the_sensual_movement) ],
      prop(a, sensualitas, an_appetitive_power)).
%   The act of the apprehensive power is likened to rest, not to
%   movement.
ratio(st(i, 81, 1), respondeo(2),
      [ operatio_apprehensivae_assimilatur_quieti - prop(e, named_from_the_sensual_movement, a_cognitive_power),
        sicut_ab_actu_nomen_potentiae - prop(a, sensualitas, named_from_the_sensual_movement) ],
      prop(e, sensualitas, a_cognitive_power)).

%   Ad 1: the movement of sensuality is an inclination to the bodily
%   senses, which belong to it as a preamble, not as comprised in it.
solutio(st(i, 81, 1), 1, distinguo(sensualis_motus_in_corporis_sensus_intenditur, sensus(quasi_praeambuli), sensus(quasi_corporis_sensus_sub_sensualitate_comprehendantur))).
%   Ad 2: sensuality is divided against the higher and lower reason as
%   sharing with them in the act of moving.
solutio(st(i, 81, 1), 2, distinguo(quae_cadunt_sub_una_divisione_videntur_unius_generis, sensus(si_dividantur_ut_species_unius_generis), sensus(inquantum_communicant_in_actu_motionis))).
%   Ad 3: the serpent also inclined to the deed of sin, and in this
%   sensuality is signified by it.
solutio(st(i, 81, 1), 3, distinguo(serpens_nuntians_et_proponens_peccatum, sensus(quantum_ad_hoc_quod_serpens_ostendit_et_proposuit_peccatum), sensus(quantum_ad_hoc_quod_inclinavit_in_effectum_peccati))).

st_cite(sensualis_motus_in_corporis_sensus_intenditur, 'dicit enim Augustinus, XII de Trin., quod sensualis animae motus, qui in corporis sensus intenditur, nobis pecoribusque communis est', 'for Augustine says (De Trin. xii, 12) that "the sensual movement of the soul which is directed to the bodily senses is common to us and beasts"').
st_cite(corporis_sensus_sub_vi_cognitiva, 'sed corporis sensus sub vi cognitiva continentur', 'but the bodily senses belong to the apprehensive powers').
st_cite(quae_cadunt_sub_una_divisione_videntur_unius_generis, 'quae cadunt sub una divisione, videntur esse unius generis', 'things which come under one division seem to be of one genus').
st_cite(augustinus_dividit_sensualitatem_contra_rationem, 'sed Augustinus, in XII de Trin., dividit sensualitatem contra rationem superiorem et inferiorem; quae ad cognitionem pertinent', 'but Augustine (De Trin. xii, 12) divides sensuality against the higher and lower reason, which belong to knowledge').
st_cite(sensualitas_tenet_locum_serpentis, 'sensualitas in tentatione hominis tenet locum serpentis', 'in man\'s temptations sensuality stands in the place of the "serpent"').
st_cite(serpens_nuntians_et_proponens_peccatum, 'sed serpens in tentatione primorum parentum se habuit ut nuntians et proponens peccatum; quod est vis cognitivae', 'but in the temptation of our first parents, the serpent presented himself as one giving information and proposing sin, which belong to the cognitive power').
st_cite(sensualitas_definitur_appetitus_rerum_ad_corpus_pertinentium, 'sensualitas definitur esse appetitus rerum ad corpus pertinentium', 'sensuality is defined as "the appetite of things belonging to the body"').
st_cite(motus_sensualis_est_appetitus, 'motus autem sensualis est appetitus apprehensionem sensitivam consequens', 'now the sensual movement is an appetite following sensitive apprehension').
st_cite(nomen_sensualitatis_a_sensuali_motu, 'nomen sensualitatis sumptum videtur a sensuali motu, de quo Augustinus loquitur XII de Trin.', 'the name sensuality seems to be taken from the sensual movement, of which Augustine speaks (De Trin. xii, 12, 13)').
st_cite(operatio_apprehensivae_assimilatur_quieti, 'actus enim apprehensivae virtutis non ita proprie dicitur motus, sicut actio appetitus ... et ideo operatio apprehensivae virtutis assimilatur quieti', 'for the act of the apprehensive power is not so properly called a movement as the act of the appetite ... therefore the operation of the apprehensive power is likened to rest').
st_cite(sicut_ab_actu_nomen_potentiae, 'sicut ab actu sumitur nomen potentiae, ut a visione visus ... et sic sensualitas est nomen appetitus sensitivi', 'just as the name of a power is taken from its act; for instance, sight from seeing ... so that sensuality is the name of the sensitive appetite').

%   ================================================================
%   a.2  Utrum appetitus sensitivus distinguatur in irascibilem et
%   concupiscibilem, sicut in potentias diversas.

conclusio(st(i, 81, 2), prop(a, irascibilis_et_concupiscibilis, two_powers)).

ratio(st(i, 81, 2), obj(1),
      [ eadem_potentia_unius_contrarietatis - prop(e, regarding_the_two_sides_of_one_contrariety, two_powers),
        concupiscibilis_conveniens_irascibilis_nocivum - prop(a, irascibilis_et_concupiscibilis, regarding_the_two_sides_of_one_contrariety) ],
      prop(e, irascibilis_et_concupiscibilis, two_powers)).
ratio(st(i, 81, 2), obj(2),
      [ appetitus_sensitivus_non_nisi_convenientium_secundum_sensum - prop(a, irascibilis_et_concupiscibilis, regarding_only_what_is_suitable_according_to_sense),
        conveniens_secundum_sensum_obiectum_concupiscibilis - prop(e, regarding_only_what_is_suitable_according_to_sense, two_powers) ],
      prop(e, irascibilis_et_concupiscibilis, two_powers)).
ratio(st(i, 81, 2), obj(3),
      [ possideamus_in_irascibili_odium_vitiorum - prop(a, irascibilis_et_concupiscibilis, both_the_seat_of_hatred),
        odium_cum_contrarietur_amori_in_concupiscibili - prop(e, both_the_seat_of_hatred, two_powers) ],
      prop(e, irascibilis_et_concupiscibilis, two_powers)).
ratio(st(i, 81, 2), sed_contra,
      [ nyssenus_et_damascenus_ponunt_duas_vires - prop(a, irascibilis_et_concupiscibilis, two_powers) ],
      prop(a, irascibilis_et_concupiscibilis, two_powers)).
%   As natural corruptible things need an inclination not only to seek
%   the suitable and shun the harmful but also to resist what hinders the
%   suitable, so the sensitive appetite, which follows sensitive
%   apprehension as natural appetite follows the natural form.
ratio(st(i, 81, 2), respondeo(1),
      [ necesse_duae_appetitivae_potentiae_in_parte_sensitiva - prop(a, the_inclinations_to_seek_the_suitable_and_to_resist_what_attacks_it, two_powers),
        concupiscibilis_prosequitur_irascibilis_resistit - prop(a, irascibilis_et_concupiscibilis, the_inclinations_to_seek_the_suitable_and_to_resist_what_attacks_it) ],
      prop(a, irascibilis_et_concupiscibilis, two_powers)).
%   These two inclinations are not reduced to one principle: the soul
%   sometimes engages with painful things against the concupiscible, to
%   fight with the irascible.
ratio(st(i, 81, 2), respondeo(2),
      [ hae_duae_inclinationes_non_reducuntur_in_unum_principium - prop(a, inclinations_sometimes_going_against_each_other, two_powers),
        anima_tristibus_se_ingerit_contra_concupiscibilem - prop(a, irascibilis_et_concupiscibilis, inclinations_sometimes_going_against_each_other) ],
      prop(a, irascibilis_et_concupiscibilis, two_powers)).
%   Ad 1: the concupiscible regards both the suitable and the unsuitable;
%   the irascible, resistance to the unsuitable that attacks.
ratio(st(i, 81, 2), ad(1),
      [ concupiscibilis_est_convenientis_et_inconvenientis - prop(a, irascibilis_et_concupiscibilis, such_that_one_regards_both_contraries_and_the_other_resists_the_unsuitable),
        non_dividuntur_secundum_contraria - prop(e, such_that_one_regards_both_contraries_and_the_other_resists_the_unsuitable, regarding_the_two_sides_of_one_contrariety) ],
      prop(e, irascibilis_et_concupiscibilis, regarding_the_two_sides_of_one_contrariety)).
%   Ad 2: as the estimative perceives what does not impress the senses, so
%   the irascible desires what is useful to the animal for its defence,
%   not what pleases the senses.
ratio(st(i, 81, 2), ad(2),
      [ irascibilis_appetit_utile_ad_defensionem - prop(a, irascibilis_et_concupiscibilis, including_a_power_that_desires_what_is_useful_for_defence),
        includens_talem_non_tantum_convenientium_secundum_sensum - prop(e, including_a_power_that_desires_what_is_useful_for_defence, regarding_only_what_is_suitable_according_to_sense) ],
      prop(e, irascibilis_et_concupiscibilis, regarding_only_what_is_suitable_according_to_sense)).

%   Ad 1.
solutio(st(i, 81, 2), 1, nego(concupiscibilis_conveniens_irascibilis_nocivum)).
%   Ad 2.
solutio(st(i, 81, 2), 2, nego(appetitus_sensitivus_non_nisi_convenientium_secundum_sensum)).
%   Ad 3: hatred belongs simply to the concupiscible; by reason of the
%   strife it causes, it may belong to the irascible.
solutio(st(i, 81, 2), 3, distinguo(possideamus_in_irascibili_odium_vitiorum, sensus(ratione_impugnationis_quae_ex_odio_causatur), sensus(simpliciter))).

st_cite(eadem_potentia_unius_contrarietatis, 'eadem enim potentia animae est unius contrarietatis, ut visus albi et nigri, ut dicitur in II de anima ... videtur quod eadem potentia animae sit irascibilis et concupiscibilis', 'for the same power of the soul regards both sides of a contrariety, as sight regards both black and white, according to the Philosopher (De Anima ii, 11) ... it seems that irascible and concupiscible are the same power in the soul').
st_cite(concupiscibilis_conveniens_irascibilis_nocivum, 'sed conveniens et nocivum sunt contraria. Cum ergo concupiscibilis respiciat conveniens, irascibilis vero nocivum', 'but suitable and harmful are contraries. Since, then, the concupiscible power regards what is suitable, while the irascible is concerned with what is harmful').
st_cite(appetitus_sensitivus_non_nisi_convenientium_secundum_sensum, 'appetitus sensitivus non est nisi convenientium secundum sensum', 'the sensitive appetite regards only what is suitable according to the senses').
st_cite(conveniens_secundum_sensum_obiectum_concupiscibilis, 'sed conveniens secundum sensum est obiectum concupiscibilis', 'but such is the object of the concupiscible power').
st_cite(possideamus_in_irascibili_odium_vitiorum, 'odium est in irascibili, dicit enim Hieronymus, super Matth., possideamus in irascibili odium vitiorum', 'hatred is in the irascible part: for Jerome says on Mt. 13:33: "We ought to have the hatred of vice in the irascible power"').
st_cite(odium_cum_contrarietur_amori_in_concupiscibili, 'sed odium, cum contrarietur amori, est in concupiscibili. Ergo eadem vis est concupiscibilis et irascibilis', 'but hatred is contrary to love, and is in the concupiscible part. Therefore the concupiscible and irascible are the same powers').
st_cite(nyssenus_et_damascenus_ponunt_duas_vires, 'Gregorius Nyssenus et Damascenus ponunt duas vires, irascibilem et concupiscibilem, partes appetitus sensitivi', 'Gregory of Nyssa (Nemesius, De Natura Hominis) and Damascene (De Fide Orth. ii, 12) assign two parts to the sensitive appetite, the irascible and the concupiscible').
st_cite(necesse_duae_appetitivae_potentiae_in_parte_sensitiva, 'quia igitur appetitus sensitivus est inclinatio consequens apprehensionem sensitivam, sicut appetitus naturalis est inclinatio consequens formam naturalem; necesse est quod in parte sensitiva sint duae appetitivae potentiae', 'therefore, since the sensitive appetite is an inclination following sensitive apprehension, as natural appetite is an inclination following the natural form, there must needs be in the sensitive part two appetitive powers').
st_cite(concupiscibilis_prosequitur_irascibilis_resistit, 'una, per quam anima simpliciter inclinatur ad prosequendum ea quae sunt convenientia secundum sensum, et ad refugiendum nociva, et haec dicitur concupiscibilis. Alia vero, per quam animal resistit impugnantibus ... et haec vis vocatur irascibilis', 'one through which the soul is simply inclined to seek what is suitable, according to the senses, and to fly from what is hurtful, and this is called the concupiscible: and another, whereby an animal resists these attacks ... and this is called the irascible').
st_cite(hae_duae_inclinationes_non_reducuntur_in_unum_principium, 'hae autem duae inclinationes non reducuntur in unum principium', 'now these two are not to be reduced to one principle').
st_cite(anima_tristibus_se_ingerit_contra_concupiscibilem, 'quia interdum anima tristibus se ingerit, contra inclinationem concupiscibilis, ut secundum inclinationem irascibilis impugnet contraria', 'for sometimes the soul busies itself with unpleasant things, against the inclination of the concupiscible appetite, in order that, following the impulse of the irascible appetite, it may fight against obstacles').
st_cite(concupiscibilis_est_convenientis_et_inconvenientis, 'vis concupiscibilis est et convenientis et inconvenientis. Sed irascibilis est ad resistendum inconvenienti quod impugnat', 'the concupiscible power regards both what is suitable and what is unsuitable. But the object of the irascible power is to resist the onslaught of the unsuitable').
st_cite(non_dividuntur_secundum_contraria, '(implicitum:) quae sic se habent non dividuntur secundum duo contraria unius contrarietatis', '(implicit:) powers so related are not divided according to the two sides of one contrariety').
st_cite(irascibilis_appetit_utile_ad_defensionem, 'ita etiam in appetitu sensitivo est aliqua vis appetens aliquid quod non est conveniens secundum delectationem sensus, sed secundum quod est utile animali ad suam defensionem. Et haec est vis irascibilis', 'so also in the sensitive appetite there is a certain appetitive power which regards something as suitable, not because it pleases the senses, but because it is useful to the animal for self-defense: and this is the irascible power').
st_cite(includens_talem_non_tantum_convenientium_secundum_sensum, '(implicitum:) appetitus qui talem vim includit non est tantum convenientium secundum delectationem sensus', '(implicit:) an appetite that includes such a power is not only of what is suitable according to the pleasure of the senses').

%   ================================================================
%   a.3  Utrum irascibilis et concupiscibilis obediant rationi.

conclusio(st(i, 81, 3), prop(a, irascibilis_et_concupiscibilis, obeying_reason)).
conclusio(st(i, 81, 3), prop(a, irascibilis_et_concupiscibilis, subject_to_the_will_in_execution)).

ratio(st(i, 81, 3), obj(1),
      [ irascibilis_et_concupiscibilis_partes_sensualitatis - prop(a, irascibilis_et_concupiscibilis, parts_of_sensuality),
        sensualitas_non_obedit_rationi - prop(e, parts_of_sensuality, obeying_reason) ],
      prop(e, irascibilis_et_concupiscibilis, obeying_reason)).
ratio(st(i, 81, 3), obj(2),
      [ quod_obedit_alicui_non_repugnat_ei - prop(e, resisting_reason, obeying_reason),
        video_aliam_legem_in_membris_meis - prop(a, irascibilis_et_concupiscibilis, resisting_reason) ],
      prop(e, irascibilis_et_concupiscibilis, obeying_reason)).
ratio(st(i, 81, 3), obj(3),
      [ sicut_vis_sensitiva_ita_appetitiva - if(prop(e, sensus_exteriores, obeying_reason), prop(e, irascibilis_et_concupiscibilis, obeying_reason)),
        non_audimus_nec_videmus_quando_volumus - prop(e, sensus_exteriores, obeying_reason) ],
      prop(e, irascibilis_et_concupiscibilis, obeying_reason)).
ratio(st(i, 81, 3), sed_contra,
      [ obediens_rationi_dividitur_in_concupiscentiam_et_iram - prop(a, irascibilis_et_concupiscibilis, obeying_reason) ],
      prop(a, irascibilis_et_concupiscibilis, obeying_reason)).
%   In man the sensitive appetite is moved by the cogitative, the
%   particular reason, which is moved and directed by the universal
%   reason, as singular conclusions are drawn from universal
%   propositions.
ratio(st(i, 81, 3), respondeo(1),
      [ ratio_universalis_imperat_appetitui_sensitivo - prop(a, moved_by_the_particular_reason_directed_by_the_universal_reason, obeying_reason),
        ab_ea_natus_est_moveri_appetitus_sensitivus - prop(a, irascibilis_et_concupiscibilis, moved_by_the_particular_reason_directed_by_the_universal_reason) ],
      prop(a, irascibilis_et_concupiscibilis, obeying_reason)).
%   In execution, which is by the motive power: the lower appetite does
%   not suffice to move unless the higher consents, and man awaits the
%   command of the will.
ratio(st(i, 81, 3), respondeo(2),
      [ appetitus_inferior_non_sufficit_movere_nisi_superior_consentiat - prop(a, awaiting_the_command_of_the_will, subject_to_the_will_in_execution),
        homo_non_statim_movetur_secundum_appetitum - prop(a, irascibilis_et_concupiscibilis, awaiting_the_command_of_the_will) ],
      prop(a, irascibilis_et_concupiscibilis, subject_to_the_will_in_execution)).
%   Ad 3: the exterior senses need exterior sensibles, whose presence is
%   not in the power of reason; the interior powers do not.
ratio(st(i, 81, 3), ad(3),
      [ vires_interiores_non_indigent_exterioribus_rebus - prop(e, interior_powers, requiring_exterior_things_not_in_the_power_of_reason),
        irascibilis_et_concupiscibilis_vires_interiores - prop(a, irascibilis_et_concupiscibilis, interior_powers) ],
      prop(e, irascibilis_et_concupiscibilis, requiring_exterior_things_not_in_the_power_of_reason)).

%   Ad 1: sensuality is signified by the serpent as to what is proper to
%   it on the part of the sensitive; the irascible and concupiscible name
%   the appetite on the part of the act to which reason leads them.
solutio(st(i, 81, 3), 1, distinguo(sensualitas_non_obedit_rationi, sensus(quantum_ad_id_quod_est_proprium_sensualitati_ex_parte_sensitivae_partis), sensus(quantum_ad_actum_ad_quem_inducuntur_ex_ratione))).
%   Ad 2: the intellect rules the appetite by a politic and royal rule,
%   as over free subjects who can resist; so resisting in something does
%   not exclude obeying.
solutio(st(i, 81, 3), 2, distinguo(quod_obedit_alicui_non_repugnat_ei, sensus(de_principatu_despotico), sensus(de_principatu_politico_et_regali))).
%   Ad 3.
solutio(st(i, 81, 3), 3, nego(sicut_vis_sensitiva_ita_appetitiva)).

st_cite(irascibilis_et_concupiscibilis_partes_sensualitatis, 'irascibilis enim et concupiscibilis sunt partes sensualitatis', 'for irascible and concupiscible are parts of sensuality').
st_cite(sensualitas_non_obedit_rationi, 'sed sensualitas non obedit rationi, unde per serpentem significatur, ut dicit Augustinus, XII de Trin.', 'but sensuality does not obey reason, wherefore it is signified by the serpent, as Augustine says (De Trin. xii, 12,13)').
st_cite(quod_obedit_alicui_non_repugnat_ei, 'quod obedit alicui, non repugnat ei', 'what obeys a certain thing does not resist it').
st_cite(video_aliam_legem_in_membris_meis, 'sed irascibilis et concupiscibilis repugnant rationi; secundum illud apostoli, ad Rom. VII, video aliam legem in membris meis, repugnantem legi mentis meae', 'but the irascible and concupiscible appetites resist reason: according to the Apostle (Rm. 7:23): "I see another law in my members fighting against the law of my mind"').
st_cite(sicut_vis_sensitiva_ita_appetitiva, 'sicut rationali parte animae inferior est vis appetitiva, ita etiam et vis sensitiva ... ergo similiter neque vires sensitivi appetitus ... obediunt rationi', 'as the appetitive power is inferior to the rational part of the soul, so also is the sensitive power ... therefore, in like manner, neither do the powers of the sensitive appetite ... obey reason').
st_cite(non_audimus_nec_videmus_quando_volumus, 'sed sensitiva pars animae non obedit rationi, non enim audimus nec videmus quando volumus', 'but the sensitive part of the soul does not obey reason: for we neither hear nor see just when we wish').
st_cite(obediens_rationi_dividitur_in_concupiscentiam_et_iram, 'Damascenus dicit, quod obediens et persuasibile rationi dividitur in concupiscentiam et iram', 'Damascene says (De Fide Orth. ii, 12) that "the part of the soul which is obedient and amenable to reason is divided into concupiscence and anger"').
st_cite(ratio_universalis_imperat_appetitui_sensitivo, 'ipsa autem ratio particularis nata est moveri et dirigi secundum rationem universalem ... et ideo patet quod ratio universalis imperat appetitui sensitivo, qui distinguitur per concupiscibilem et irascibilem, et hic appetitus ei obedit', 'but this same particular reason is naturally guided and moved according to the universal reason ... therefore it is clear that the universal reason directs the sensitive appetite, which is divided into concupiscible and irascible; and this appetite obeys it').
st_cite(ab_ea_natus_est_moveri_appetitus_sensitivus, 'loco autem aestimativae virtutis est in homine ... vis cogitativa; quae dicitur a quibusdam ratio particularis ... unde ab ea natus est moveri in homine appetitus sensitivus', 'in man the estimative power ... is replaced by the cogitative power, which is called by some "the particular reason" ... wherefore in man the sensitive appetite is naturally moved by this particular reason').
st_cite(appetitus_inferior_non_sufficit_movere_nisi_superior_consentiat, 'in omnibus enim potentiis motivis ordinatis, secundum movens non movet nisi virtute primi moventis, unde appetitus inferior non sufficit movere, nisi appetitus superior consentiat', 'for wherever there is order among a number of motive powers, the second only moves by virtue of the first: wherefore the lower appetite is not sufficient to cause movement, unless the higher appetite consents').
st_cite(homo_non_statim_movetur_secundum_appetitum, 'sed homo non statim movetur secundum appetitum irascibilis et concupiscibilis; sed expectatur imperium voluntatis, quod est appetitus superior', 'on the contrary, man is not moved at once, according to the irascible and concupiscible appetites: but he awaits the command of the will, which is the superior appetite').
st_cite(vires_interiores_non_indigent_exterioribus_rebus, 'sed vires interiores, tam appetitivae quam apprehensivae, non indigent exterioribus rebus', 'but the interior powers, both appetitive and apprehensive, do not require exterior things').
st_cite(irascibilis_et_concupiscibilis_vires_interiores, '(implicitum:) irascibilis et concupiscibilis sunt vires interiores appetitivae', '(implicit:) the irascible and concupiscible are interior appetitive powers').
