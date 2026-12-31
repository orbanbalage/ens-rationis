/*  summa/prima_pars/q106.pl -- I q.106, how one creature moves another:
    the illumination of the angels.

    Quomodo una creatura moveat aliam: a higher angel enlightens a lower
    one by manifesting the truth it knows (a.1); no angel can change the
    will of another (a.2); the lower never enlighten the higher (a.3);
    the higher impart to the lower all they receive from God (a.4).
    Texts are in summa/data/prima_pars/q106.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum unus Angelus illuminet alium.

conclusio(st(i, 106, 1), prop(a, angelus_superior, illuminating_another_angel)).

%   Obj 1: the angels have now the beatitude we hope for, and then no man
%   will teach another (Jer. 31:34).
ratio(st(i, 106, 1), obj(1),
      [ angeli_eandem_beatitudinem_possident_nunc_quam_nos_expectamus - prop(a, angelus_superior, possessing_now_the_beatitude_we_hope_for),
        tunc_unus_homo_non_illuminabit_alium - prop(e, possessing_now_the_beatitude_we_hope_for, illuminating_another_angel) ],
      prop(e, angelus_superior, illuminating_another_angel)).
%   Obj 2: the light of nature, of grace and of glory are all from God.
ratio(st(i, 106, 1), obj(2),
      [ triplex_est_lumen_in_angelis_naturae_gratiae_et_gloriae - prop(a, illuminating_another_angel, giving_it_the_light_of_nature_grace_or_glory),
        lumen_naturae_gratiae_et_gloriae_totum_dei_est - prop(e, angelus_superior, giving_it_the_light_of_nature_grace_or_glory) ],
      prop(e, angelus_superior, illuminating_another_angel)).
%   Obj 3: light is a form of the mind, and the rational mind is formed
%   by God alone, no creature coming between (Augustine).
ratio(st(i, 106, 1), obj(3),
      [ lumen_est_forma_quaedam_mentis - prop(a, illuminating_another_angel, forming_the_mind_of_another),
        mens_rationalis_a_solo_deo_formatur_nulla_interposita_creatura - prop(e, angelus_superior, forming_the_mind_of_another) ],
      prop(e, angelus_superior, illuminating_another_angel)).
ratio(st(i, 106, 1), sed_contra,
      [ angeli_secundae_hierarchiae_illuminantur_per_angelos_primae_hierarchiae - prop(a, angelus_superior, illuminating_another_angel) ],
      prop(a, angelus_superior, illuminating_another_angel)).
%   To enlighten is to hand on to another the manifestation of known
%   truth; and the higher angel, by strengthening the lower one's
%   intellect and by dividing the truth it conceives universally, makes
%   it known to the lower.
ratio(st(i, 106, 1), respondeo,
      [ superior_angelus_veritatem_quam_universaliter_concipit_distinguit_et_inferiori_proponit - prop(a, angelus_superior, manifesting_to_another_the_truth_it_knows),
        illuminare_nihil_aliud_est_quam_manifestationem_cognitae_veritatis_alteri_tradere - prop(a, manifesting_to_another_the_truth_it_knows, illuminating_another_angel) ],
      prop(a, angelus_superior, illuminating_another_angel)).
%   Ad 2: an angel does not enlighten another by giving the light of
%   nature, grace or glory, but by strengthening his natural light and
%   manifesting truth.
ratio(st(i, 106, 1), ad(2),
      [ lumen_naturae_gratiae_et_gloriae_totum_dei_est - prop(e, angelus_superior, giving_it_the_light_of_nature_grace_or_glory),
        angelus_illuminat_alium_confortando_lumen_naturale_et_manifestando_veritatem - prop(a, angelus_superior, illuminating_another_angel) ],
      prop(o, illuminating_another_angel, giving_it_the_light_of_nature_grace_or_glory)).

solutio(st(i, 106, 1), 1, distinguo(tunc_unus_homo_non_illuminabit_alium, sensus(quantum_ad_visionem_divinae_essentiae), sensus(quantum_ad_rationes_divinorum_operum))).
solutio(st(i, 106, 1), 2, nego(triplex_est_lumen_in_angelis_naturae_gratiae_et_gloriae)).
solutio(st(i, 106, 1), 3, distinguo(mens_rationalis_a_solo_deo_formatur_nulla_interposita_creatura, sensus(ultima_forma_completiva_vel_sicut_imago_ab_exemplari), sensus(per_dispositiones_ad_ultimam_formam))).

st_cite(angeli_eandem_beatitudinem_possident_nunc_quam_nos_expectamus, 'Angeli enim eandem beatitudinem possident nunc, quam nos in futuro expectamus', 'for the angels possess now the same beatitude which we hope to obtain').
st_cite(tunc_unus_homo_non_illuminabit_alium, 'sed tunc unus homo non illuminabit alium; secundum illud Ierem. XXXI, non docebit ultra vir proximum suum, et vir fratrem suum', 'but one man will not then enlighten another, according to Jer. 31:34: "They shall teach no more every man his neighbor, and every man his brother."').
st_cite(triplex_est_lumen_in_angelis_naturae_gratiae_et_gloriae, 'triplex est lumen in Angelis, naturae, gratiae et gloriae', 'light in the angels is threefold; of nature, of grace, and of glory').
st_cite(lumen_naturae_gratiae_et_gloriae_totum_dei_est, 'sed Angelus illuminatur lumine naturae, a creante; lumine gratiae, a iustificante; lumine gloriae, a beatificante; quod totum Dei est', 'but an angel is enlightened in the light of nature by the Creator; in the light of grace by the Justifier; in the light of glory by the Beatifier; all of which comes from God').
st_cite(lumen_est_forma_quaedam_mentis, 'lumen est forma quaedam mentis', 'light is a form in the mind').
st_cite(mens_rationalis_a_solo_deo_formatur_nulla_interposita_creatura, 'sed mens rationalis a solo Deo formatur, nulla interposita creatura, ut Augustinus dicit in libro octoginta trium quaest.', 'but the rational mind is "informed by God alone, without created intervention," as Augustine says (Questions. 83, qu. 51)').
st_cite(angeli_secundae_hierarchiae_illuminantur_per_angelos_primae_hierarchiae, 'Dionysius, VIII cap. Cael. Hier., quod Angeli secundae hierarchiae purgantur et illuminantur et perficiuntur per Angelos primae hierarchiae', 'Dionysius says (Coel. Hier. viii) that "the angels of the second hierarchy are cleansed, enlightened and perfected by the angels of the first hierarchy."').
st_cite(superior_angelus_veritatem_quam_universaliter_concipit_distinguit_et_inferiori_proponit, 'superior ergo Angelus veritatem quam universaliter concipit, quodammodo distinguit, ut ab inferiori capi possit; et sic eam cognoscendam illi proponit', 'therefore the superior angel distinguishes, in a way, the truth which he conceives universally, so that it can be grasped by the inferior angel; and thus he proposes it to his knowledge').
st_cite(illuminare_nihil_aliud_est_quam_manifestationem_cognitae_veritatis_alteri_tradere, 'unde illuminare nihil aliud est quam manifestationem cognitae veritatis alteri tradere ... Sic igitur unus Angelus dicitur illuminare alium, inquantum ei manifestat veritatem quam ipse cognoscit', 'hence to enlighten means nothing else but to communicate to others the manifestation of the known truth ... Therefore one angel is said to enlighten another by manifesting the truth which he knows himself').
st_cite(angelus_illuminat_alium_confortando_lumen_naturale_et_manifestando_veritatem, 'unus Angelus non illuminat alium tradendo ei lumen naturae vel gratiae vel gloriae; sed confortando lumen naturale ipsius, et manifestando ei veritatem', 'an angel does not enlighten another by giving him the light of nature, grace, or glory; but by strengthening his natural light, and by manifesting to him the truth').

%   ================================================================
%   a.2  Utrum unus Angelus possit movere voluntatem alterius.

conclusio(st(i, 106, 2), prop(e, angel, able_to_change_the_will_of_another_angel)).
conclusio(st(i, 106, 2), prop(e, angelus_superior, able_to_change_the_will_of_another_angel)).

%   Obj 1: as an angel enlightens another, so he cleanses and perfects
%   him; and cleansing (from sin) and perfecting (in the end) belong to
%   the will.
ratio(st(i, 106, 2), obj(1),
      [ sicut_unus_angelus_illuminat_alium_ita_purgat_et_perficit - prop(a, angelus_superior, cleansing_and_perfecting_another_angel),
        purgatio_et_perfectio_videntur_pertinere_ad_voluntatem - prop(a, cleansing_and_perfecting_another_angel, able_to_change_the_will_of_another_angel) ],
      prop(a, angelus_superior, able_to_change_the_will_of_another_angel)).
%   Obj 2: the Seraphim are so called as kindling, which is by love, and
%   love belongs to the will.
ratio(st(i, 106, 2), obj(2),
      [ seraphim_incendentes_dicuntur_aut_calefacientes - prop(a, angelus_superior, kindling_others_by_love),
        quod_est_per_amorem_qui_ad_voluntatem_pertinet - prop(a, kindling_others_by_love, able_to_change_the_will_of_another_angel) ],
      prop(a, angelus_superior, able_to_change_the_will_of_another_angel)).
%   Obj 3: the higher appetite moves the lower (Aristotle), and the will
%   of the higher angel is higher.
ratio(st(i, 106, 2), obj(3),
      [ sicut_intellectus_angeli_superioris_superior_est_ita_etiam_appetitus - prop(a, angelus_superior, having_a_higher_appetite_than_the_lower_angel),
        appetitus_superior_movet_appetitum_inferiorem - prop(a, having_a_higher_appetite_than_the_lower_angel, able_to_change_the_will_of_another_angel) ],
      prop(a, angelus_superior, able_to_change_the_will_of_another_angel)).
%   Sed contra: to change the will belongs to him who justifies, since
%   justice is rightness of will; and God alone justifies.
ratio(st(i, 106, 2), sed_contra,
      [ eius_est_immutare_voluntatem_cuius_est_iustificare - prop(a, able_to_change_the_will_of_another_angel, able_to_justify),
        solus_deus_est_qui_iustificat - prop(e, angel, able_to_justify) ],
      prop(e, angel, able_to_change_the_will_of_another_angel)).
%   On the part of the power, the will is moved by God alone: only He
%   who gave the creature the power of willing can change its
%   inclination, and God alone, the author of the intellectual nature,
%   gave it.  (On the part of the object an angel can incline the will,
%   as something lovable or by persuasion, but not move it sufficiently.)
ratio(st(i, 106, 2), respondeo(1),
      [ hanc_inclinationem_solus_ille_immutare_potest_qui_virtutem_volendi_creaturae_contulit - prop(a, able_to_change_the_will_of_another_angel, giver_to_the_creature_of_the_power_of_willing),
        solus_deus_potentiam_volendi_tribuit_creaturae - prop(e, angel, giver_to_the_creature_of_the_power_of_willing) ],
      prop(e, angel, able_to_change_the_will_of_another_angel)).
ratio(st(i, 106, 2), respondeo(2),
      [ hanc_inclinationem_solus_ille_immutare_potest_qui_virtutem_volendi_creaturae_contulit - prop(a, able_to_change_the_will_of_another_angel, giver_to_the_creature_of_the_power_of_willing),
        solus_deus_est_auctor_intellectualis_naturae - prop(e, angelus_superior, giver_to_the_creature_of_the_power_of_willing) ],
      prop(e, angelus_superior, able_to_change_the_will_of_another_angel)).
%   Ad 3: the Philosopher speaks of the sensitive appetite, moved by the
%   intellectual in the same soul, being a power in a bodily organ;
%   which has no place in the angels.
ratio(st(i, 106, 2), ad(3),
      [ quod_in_angelis_locum_non_habet - prop(e, angelus_superior, able_to_change_the_will_of_another_angel),
        sicut_intellectus_angeli_superioris_superior_est_ita_etiam_appetitus - prop(a, angelus_superior, having_a_higher_appetite_than_the_lower_angel) ],
      prop(o, having_a_higher_appetite_than_the_lower_angel, able_to_change_the_will_of_another_angel)).

solutio(st(i, 106, 2), 1, distinguo(purgatio_et_perfectio_videntur_pertinere_ad_voluntatem, sensus(sicut_deus_purgat_et_perficit_immutando_intellectum_et_voluntatem), sensus(sicut_angelus_purgat_a_nescientia_et_perficit_in_veritatem_cognitam))).
solutio(st(i, 106, 2), 2, distinguo(seraphim_incendentes_dicuntur_aut_calefacientes, sensus(inducendo_ad_amorem_dei_per_modum_persuadentis), sensus(immutando_ipsam_voluntatem))).
solutio(st(i, 106, 2), 3, nego(appetitus_superior_movet_appetitum_inferiorem)).

st_cite(sicut_unus_angelus_illuminat_alium_ita_purgat_et_perficit, 'secundum Dionysium, sicut unus Angelus illuminat alium, ita purgat et perficit', 'as one angel enlightens another, so does he cleanse and perfect another').
st_cite(purgatio_et_perfectio_videntur_pertinere_ad_voluntatem, 'sed purgatio et perfectio videntur pertinere ad voluntatem, nam purgatio videtur esse a sordibus culpae, quae pertinet ad voluntatem; perfectio autem videtur esse per consecutionem finis, qui est obiectum voluntatis', 'but cleansing and perfecting seem to belong to the will: for the former seems to point to the stain of sin which appertains to will; while to be perfected is to obtain an end, which is the object of the will').
st_cite(seraphim_incendentes_dicuntur_aut_calefacientes, 'nomina Angelorum designant eorum proprietates. Seraphim autem incendentes dicuntur, aut calefacientes', '"The names of the angels designate their properties." Now the Seraphim are so called because they "kindle" or "give heat"').
st_cite(quod_est_per_amorem_qui_ad_voluntatem_pertinet, 'quod est per amorem, qui ad voluntatem pertinet. Unus ergo Angelus movet voluntatem alterius', 'and this is by love which belongs to the will. Therefore one angel moves another angel''s will').
st_cite(sicut_intellectus_angeli_superioris_superior_est_ita_etiam_appetitus, 'sed sicut intellectus Angeli superioris superior est, ita etiam appetitus', 'but as the intellect of the superior angel is higher, so also is his will').
st_cite(appetitus_superior_movet_appetitum_inferiorem, 'philosophus dicit, in III de anima, quod appetitus superior movet appetitum inferiorem', 'the Philosopher says (De Anima iii, 11) that the higher appetite moves the lower').
st_cite(eius_est_immutare_voluntatem_cuius_est_iustificare, 'eius est immutare voluntatem, cuius est iustificare, cum iustitia sit rectitudo voluntatis', 'to him it belongs to change the will, to whom it belongs to bestow righteousness: for righteousness is the rightness of the will').
st_cite(solus_deus_est_qui_iustificat, 'sed solus Deus est qui iustificat', 'but God alone bestows righteousness').
st_cite(hanc_inclinationem_solus_ille_immutare_potest_qui_virtutem_volendi_creaturae_contulit, 'operatio enim voluntatis est inclinatio quaedam volentis in volitum. Hanc autem inclinationem solus ille immutare potest, qui virtutem volendi creaturae contulit', 'for the operation of the will is a certain inclination of the willer to the thing willed. And He alone can change this inclination, Who bestowed on the creature the power to will').
st_cite(solus_deus_potentiam_volendi_tribuit_creaturae, 'solus autem Deus est qui potentiam volendi tribuit creaturae, quia ipse solus est auctor intellectualis naturae', 'now God alone gave to the creature the power to will, because He alone is the author of the intellectual nature').
st_cite(solus_deus_est_auctor_intellectualis_naturae, 'quia ipse solus est auctor intellectualis naturae. Unde unus Angelus voluntatem alterius movere non potest', 'because He alone is the author of the intellectual nature. Therefore an angel cannot move another angel''s will').
st_cite(quod_in_angelis_locum_non_habet, 'philosophus loquitur de appetitu inferiori sensitivo, qui potest moveri a superiori intellectivo ... Quod in Angelis locum non habet', 'the Philosopher speaks of the lower sensitive appetite which can be moved by the superior intellectual appetite ... But this does not apply to the angels').

%   ================================================================
%   a.3  Utrum inferior Angelus possit illuminare superiorem.

conclusio(st(i, 106, 3), prop(e, angelus_inferior, illuminating_a_higher_angel)).

%   Obj 1: the ecclesiastical hierarchy is derived from the heavenly and
%   represents it, and in the Church superiors are taught by inferiors.
ratio(st(i, 106, 3), obj(1),
      [ ecclesiastica_hierarchia_derivata_est_a_caelesti_et_eam_repraesentat - if(prop(i, inferior_in_ecclesiastica_hierarchia, teaching_his_superiors), prop(a, angelus_inferior, illuminating_a_higher_angel)),
        in_ecclesia_superiores_illuminantur_ab_inferioribus_et_docentur - prop(i, inferior_in_ecclesiastica_hierarchia, teaching_his_superiors) ],
      prop(a, angelus_inferior, illuminating_a_higher_angel)).
%   Obj 2: the order of spiritual substances depends on God's will as
%   does that of bodies, outside which He sometimes acts; so He may
%   enlighten the lower not through the higher, and these may then
%   enlighten the higher.
ratio(st(i, 106, 3), obj(2),
      [ ergo_quandoque_operatur_praeter_ordinem_spiritualium_substantiarum - if(prop(a, god, acting_sometimes_outside_the_order_of_corporeal_substances), prop(a, angelus_inferior, illuminating_a_higher_angel)),
        deus_quandoque_praeter_ordinem_substantiarum_corporalium_operatur - prop(a, god, acting_sometimes_outside_the_order_of_corporeal_substances) ],
      prop(a, angelus_inferior, illuminating_a_higher_angel)).
%   Obj 3: an angel enlightens the one he turns to, and turning is
%   voluntary: the highest can turn to the lowest, passing over the
%   middle, and then the lowest can enlighten his superiors.
ratio(st(i, 106, 3), obj(3),
      [ et_ita_potest_illuminare_superiores - if(prop(a, angelus_superior, able_to_enlighten_the_lowest_passing_over_the_middle), prop(a, angelus_inferior, illuminating_a_higher_angel)),
        potest_supremus_angelus_ad_infimum_se_convertere_mediis_praetermissis - prop(a, angelus_superior, able_to_enlighten_the_lowest_passing_over_the_middle) ],
      prop(a, angelus_inferior, illuminating_a_higher_angel)).
ratio(st(i, 106, 3), sed_contra,
      [ hanc_legem_esse_divinitatis_ut_inferiora_reducantur_in_deum_per_superiora - prop(e, angelus_inferior, illuminating_a_higher_angel) ],
      prop(e, angelus_inferior, illuminating_a_higher_angel)).
%   The inferior angels never enlighten the superior, but are always
%   enlightened by them.
ratio(st(i, 106, 3), respondeo(1),
      [ inferiores_angeli_nunquam_illuminant_superiores - prop(e, angelus_inferior, illuminating_a_higher_angel) ],
      prop(e, angelus_inferior, illuminating_a_higher_angel)).
%   The reason: a lower order is passed over only to order to a higher
%   cause, as God works miracles outside the order of bodies to bring men
%   to know Him; but passing over the order of spiritual substances
%   would not serve this, since their operations are not manifest to us.
ratio(st(i, 106, 3), respondeo(2),
      [ praetermissio_ordinis_spiritualium_substantiarum_non_pertinet_ad_ordinationem_hominum_in_deum - prop(a, ordo_spiritualium_substantiarum, an_order_whose_passing_over_would_not_serve_to_order_men_to_god),
        aliquid_fit_praeter_ordinem_inferioris_causae_ad_ordinandum_in_superiorem_causam - prop(a, an_order_whose_passing_over_would_not_serve_to_order_men_to_god, never_passed_over_by_god) ],
      prop(a, ordo_spiritualium_substantiarum, never_passed_over_by_god)).
%   Ad 1: the ecclesiastical hierarchy imitates the heavenly imperfectly;
%   in the heavenly the whole order is by nearness to God, so superiors
%   are never enlightened by inferiors.
ratio(st(i, 106, 3), ad(1),
      [ in_caelesti_hierarchia_superiores_nunquam_ab_inferioribus_illuminantur - prop(e, angelus_inferior, illuminating_a_higher_angel) ],
      prop(e, angelus_inferior, illuminating_a_higher_angel)).
%   Ad 2: what God does outside the order of corporeal nature and of
%   spiritual nature is not alike.
ratio(st(i, 106, 3), ad(2),
      [ non_est_similis_ratio_de_ordine_naturae_corporalis_et_spiritualis - prop(a, ordo_spiritualium_substantiarum, never_passed_over_by_god) ],
      prop(a, ordo_spiritualium_substantiarum, never_passed_over_by_god)).
%   Ad 3: an angel turns by his will to enlighten another, but his will
%   is always ruled by the divine law that set the order in the angels.
ratio(st(i, 106, 3), ad(3),
      [ voluntas_angeli_semper_regulatur_lege_divina_quae_ordinem_in_angelis_instituit - prop(e, angelus_superior, able_to_enlighten_the_lowest_passing_over_the_middle) ],
      prop(e, angelus_superior, able_to_enlighten_the_lowest_passing_over_the_middle)).

solutio(st(i, 106, 3), 1, nego(ecclesiastica_hierarchia_derivata_est_a_caelesti_et_eam_repraesentat)).
solutio(st(i, 106, 3), 2, nego(ergo_quandoque_operatur_praeter_ordinem_spiritualium_substantiarum)).
solutio(st(i, 106, 3), 3, nego(potest_supremus_angelus_ad_infimum_se_convertere_mediis_praetermissis)).

st_cite(ecclesiastica_hierarchia_derivata_est_a_caelesti_et_eam_repraesentat, 'ecclesiastica enim hierarchia derivata est a caelesti, et eam repraesentat ... Ergo et in caelesti hierarchia superiores ab inferioribus possunt illuminari', 'for the ecclesiastical hierarchy is derived from, and represents the heavenly hierarchy ... Therefore, likewise in the heavenly hierarchy, the superiors can be enlightened by inferiors').
st_cite(in_ecclesia_superiores_illuminantur_ab_inferioribus_et_docentur, 'sed in Ecclesia etiam superiores illuminantur ab inferioribus et docentur', 'but in the Church even superiors are enlightened and taught by their inferiors').
st_cite(ergo_quandoque_operatur_praeter_ordinem_spiritualium_substantiarum, 'sicut ordo corporalium substantiarum dependet ex Dei voluntate, ita et ordo substantiarum spiritualium ... Ergo quandoque etiam operatur praeter ordinem spiritualium substantiarum, illuminando inferiores non per medios superiores. Sic ergo inferiores illuminati a Deo, possunt superiores illuminare', 'as the order of corporeal substances depends on the will of God, so also does the order of spiritual substances ... Therefore He also sometimes acts outside the order of spiritual substances, by enlightening inferior otherwise than through their superiors. Therefore in that way the inferiors enlightened by God can enlighten superiors').
st_cite(deus_quandoque_praeter_ordinem_substantiarum_corporalium_operatur, 'sed sicut dictum est, Deus quandoque praeter ordinem substantiarum corporalium operatur', 'God sometimes acts outside the order of corporeal substances').
st_cite(et_ita_potest_illuminare_superiores, 'ergo potest eum immediate illuminare, et ita potest illuminare superiores', 'therefore he can enlighten him immediately; and thus the latter can enlighten his superiors').
st_cite(potest_supremus_angelus_ad_infimum_se_convertere_mediis_praetermissis, 'unus Angelus alium illuminat, ad quem se convertit ... Sed cum ista conversio sit voluntaria, potest supremus Angelus ad infimum se convertere, mediis praetermissis', 'one angel enlightens the other to whom he turns ... But since this turning to another is voluntary, the highest angel can turn to the lowest passing over the others').
st_cite(hanc_legem_esse_divinitatis_ut_inferiora_reducantur_in_deum_per_superiora, 'Dionysius dicit hanc legem esse divinitatis immobiliter firmatam, ut inferiora reducantur in Deum per superiora', 'Dionysius says that "this is the Divine unalterable law, that inferior things are led to God by the superior"').
st_cite(inferiores_angeli_nunquam_illuminant_superiores, 'inferiores Angeli nunquam illuminant superiores, sed semper ab eis illuminantur', 'the inferior angels never enlighten the superior, but are always enlightened by them').
st_cite(praetermissio_ordinis_spiritualium_substantiarum_non_pertinet_ad_ordinationem_hominum_in_deum, 'sed praetermissio ordinis qui debetur spiritualibus substantiis, in nullo pertinet ad ordinationem hominum in Deum, cum operationes Angelorum non sint nobis manifestae, sicut operationes visibilium corporum', 'but the passing over of the order that belongs to spiritual substances in no way belongs to the ordering of men to God; since the angelic operations are not made known to us; as are the operations of sensible bodies').
st_cite(aliquid_fit_praeter_ordinem_inferioris_causae_ad_ordinandum_in_superiorem_causam, 'et ideo non est inconveniens, si aliquando aliquid fiat praeter ordinem inferioris causae, ad ordinandum in superiorem causam ... Et ideo ordo qui convenit spiritualibus substantiis, nunquam a Deo praetermittitur', 'therefore there is no incongruity if sometimes anything is done outside the order of the inferior cause, to be ordered to the superior cause ... Thus the order which belongs to spiritual substances is never passed over by God').
st_cite(in_caelesti_hierarchia_superiores_nunquam_ab_inferioribus_illuminantur, 'in caelesti enim hierarchia tota ratio ordinis est ex propinquitate ad Deum ... et propter hoc superiores nunquam ab inferioribus illuminantur', 'for in the heavenly hierarchy the perfection of the order is in proportion to its nearness to God ... and on that account the superiors are never enlightened by the inferiors').
st_cite(non_est_similis_ratio_de_ordine_naturae_corporalis_et_spiritualis, 'non est similis ratio de hoc quod Deus agat praeter ordinem naturae corporalis, et naturae spiritualis, ut dictum est. Unde ratio non sequitur', 'as above explained, there is no similarity between what God does outside the order of corporeal nature, and that of spiritual nature. Hence the argument does not hold').
st_cite(voluntas_angeli_semper_regulatur_lege_divina_quae_ordinem_in_angelis_instituit, 'Angelus voluntate convertitur ad alium Angelum illuminandum; sed voluntas Angeli semper regulatur lege divina, quae ordinem in Angelis instituit', 'an angel turns voluntarily to enlighten another angel, but the angel''s will is ever regulated by the Divine law which made the order in the angels').

%   ================================================================
%   a.4  Utrum superior Angelus illuminet inferiorem de omnibus quae
%        cognoscit.

conclusio(st(i, 106, 4), prop(a, angelus_superior, imparting_to_the_lower_all_it_receives_from_god)).

%   Obj 1: the higher angels have a more universal knowledge, and more is
%   contained under the universal than under the particular.
ratio(st(i, 106, 4), obj(1),
      [ angeli_superiores_habent_scientiam_magis_universalem - prop(a, angelus_superior, having_a_more_universal_knowledge),
        plura_continentur_sub_scientia_universali_quam_sub_particulari - prop(e, having_a_more_universal_knowledge, imparting_to_the_lower_all_it_receives_from_god) ],
      prop(e, angelus_superior, imparting_to_the_lower_all_it_receives_from_god)).
%   Obj 2: the higher angels knew the mystery of the Incarnation from the
%   ages, the lower not until it was fulfilled (the Master).
ratio(st(i, 106, 4), obj(2),
      [ hoc_non_esset_si_superiores_illuminarent_inferiores_de_omnibus - if(prop(a, angelus_superior, imparting_to_the_lower_all_it_receives_from_god), prop(a, angelus_inferior, knowing_the_mystery_of_the_incarnation_before_it_was_fulfilled)),
        mysterium_incarnationis_inferioribus_ignotum_fuit_usquequo_completum_est - prop(e, angelus_inferior, knowing_the_mystery_of_the_incarnation_before_it_was_fulfilled) ],
      prop(o, angelus_superior, imparting_to_the_lower_all_it_receives_from_god)).
%   Obj 3: if the higher told the lower all they know, they would have
%   nothing more to enlighten them about; which seems unfitting.
ratio(st(i, 106, 4), obj(3),
      [ non_ergo_de_cetero_superiores_poterunt_illuminare_inferiores - if(prop(a, angelus_superior, imparting_to_the_lower_all_it_receives_from_god), prop(a, angelus_superior, having_nothing_left_to_enlighten_the_lower_about)),
        quod_videtur_inconveniens - prop(e, angelus_superior, having_nothing_left_to_enlighten_the_lower_about) ],
      prop(o, angelus_superior, imparting_to_the_lower_all_it_receives_from_god)).
ratio(st(i, 106, 4), sed_contra,
      [ unaquaeque_caelestis_essentia_intelligentiam_sibi_a_superiori_datam_inferiori_communicat - prop(a, angelus_superior, imparting_to_the_lower_all_it_receives_from_god) ],
      prop(a, angelus_superior, imparting_to_the_lower_all_it_receives_from_god)).
%   It is of the nature of good to communicate itself, and the more an
%   agent shares in the divine goodness, the more it strives to pour its
%   perfections into others; the holy angels share in it most fully.
ratio(st(i, 106, 4), respondeo(1),
      [ sancti_angeli_sunt_in_plenissima_participatione_divinae_bonitatis - prop(a, angelus_superior, in_the_fullest_participation_of_the_divine_goodness),
        quanto_agentia_magis_in_participatione_divinae_bonitatis_tanto_magis_perfectiones_in_alios_transfundunt - prop(a, in_the_fullest_participation_of_the_divine_goodness, imparting_to_the_lower_all_it_receives_from_god) ],
      prop(a, angelus_superior, imparting_to_the_lower_all_it_receives_from_god)).
%   Yet the lower do not receive it so excellently, and the higher always
%   remain in a higher order, with a more perfect knowledge.
ratio(st(i, 106, 4), respondeo(2),
      [ superiores_semper_remanent_in_altiori_ordine_et_perfectiorem_scientiam_habentes - prop(a, angelus_superior, having_always_a_more_perfect_knowledge_than_the_lower) ],
      prop(a, angelus_superior, having_always_a_more_perfect_knowledge_than_the_lower)).
%   Ad 3: till the Judgment new things are always revealed to the highest
%   angels, so there is always something to enlighten the lower about.
ratio(st(i, 106, 4), ad(3),
      [ semper_remanet_unde_superiores_angeli_inferiores_illuminent - prop(e, angelus_superior, having_nothing_left_to_enlighten_the_lower_about) ],
      prop(e, angelus_superior, having_nothing_left_to_enlighten_the_lower_about)).

solutio(st(i, 106, 4), 1, distinguo(angeli_superiores_habent_scientiam_magis_universalem, sensus(quantum_ad_eminentiorem_modum_intelligendi), sensus(quantum_ad_plura_scita))).
solutio(st(i, 106, 4), 2, distinguo(mysterium_incarnationis_inferioribus_ignotum_fuit_usquequo_completum_est, sensus(non_ita_plene_sicut_superioribus), sensus(penitus_ignotum))).
solutio(st(i, 106, 4), 3, nego(non_ergo_de_cetero_superiores_poterunt_illuminare_inferiores)).

st_cite(angeli_superiores_habent_scientiam_magis_universalem, 'dicit enim Dionysius, XII cap. Cael. Hier., quod Angeli superiores habent scientiam magis universalem, inferiores vero magis particularem et subiectam', 'for Dionysius says (Coel. Hier. xii) that the superior angels have a more universal knowledge; and the inferior a more particular and individual knowledge').
st_cite(plura_continentur_sub_scientia_universali_quam_sub_particulari, 'sed plura continentur sub scientia universali quam sub particulari. Ergo non omnia quae sciunt superiores Angeli, cognoscunt inferiores per superiorum illuminationem', 'but more is contained under a universal knowledge than under a particular knowledge. Therefore not all that the superior angels know, is known by the inferior, through these being enlightened by the former').
st_cite(hoc_non_esset_si_superiores_illuminarent_inferiores_de_omnibus, 'hoc autem non esset, si superiores Angeli illuminarent inferiores de omnibus quae ipsi cognoscunt', 'but this would not apply if the superior angels enlightened the inferior concerning all they know themselves').
st_cite(mysterium_incarnationis_inferioribus_ignotum_fuit_usquequo_completum_est, 'Magister dicit, in XI distinctione II Sent., quod superiores Angeli cognoverunt a saeculis mysterium incarnationis, inferioribus vero ignotum fuit usquequo completum est', 'the Master of the Sentences (ii, D, 11) says that the superior angels had long known the Mystery of the Incarnation, whereas the inferior angels did not know it until it was accomplished').
st_cite(non_ergo_de_cetero_superiores_poterunt_illuminare_inferiores, 'si omnia superiores Angeli inferioribus annuntiant quae cognoscunt, nihil inferioribus ignotum remanet, quod superiores cognoscant. Non ergo de cetero superiores poterunt illuminare inferiores', 'if the superior angels enlighten the inferior about all they know, nothing that the superior angels know would be unknown to the inferior angels. Therefore the superior angels could communicate nothing more to the inferior').
st_cite(quod_videtur_inconveniens, 'quod videtur inconveniens', 'which appears open to objection').
st_cite(unaquaeque_caelestis_essentia_intelligentiam_sibi_a_superiori_datam_inferiori_communicat, 'Dionysius dicit, XV cap. Cael. Hier., quod unaquaeque caelestis essentia intelligentiam sibi a superiori datam, inferiori communicat', 'Dionysius says: "Each heavenly essence communicates to the inferior the gift derived from the superior"').
st_cite(sancti_angeli_sunt_in_plenissima_participatione_divinae_bonitatis, 'multo igitur magis sancti Angeli, qui sunt in plenissima participatione divinae bonitatis, quidquid a Deo percipiunt, subiectis impartiuntur', 'much more therefore do the holy angels, who enjoy the plenitude of participation of the Divine goodness, impart the same to those below them').
st_cite(quanto_agentia_magis_in_participatione_divinae_bonitatis_tanto_magis_perfectiones_in_alios_transfundunt, 'nam de ratione boni est quod se aliis communicet ... Quanto igitur aliqua agentia magis in participatione divinae bonitatis constituuntur, tanto magis perfectiones suas nituntur in alios transfundere, quantum possibile est', 'for it is of the nature of good to communicate itself to others ... So the more an agent is established in the share of the Divine goodness, so much the more does it strive to transmit its perfections to others as far as possible').
st_cite(superiores_semper_remanent_in_altiori_ordine_et_perfectiorem_scientiam_habentes, 'non tamen recipitur ab inferioribus ita excellenter sicut est in superioribus. Et ideo superiores semper remanent in altiori ordine, et perfectiorem scientiam habentes', 'nevertheless this gift is not received so excellently by the inferior as by the superior angels; and therefore the superior ever remain in a higher order, and have a more perfect knowledge').
st_cite(semper_remanet_unde_superiores_angeli_inferiores_illuminent, 'usque ad diem iudicii, semper nova aliqua supremis Angelis revelantur divinitus ... Unde semper remanet unde superiores Angeli inferiores illuminent', 'till the Judgment Day some new things are always being revealed by God to the highest angels ... Hence there is always something for the superior angels to make known to the inferior').
