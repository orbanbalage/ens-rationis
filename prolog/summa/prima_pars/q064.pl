/*  summa/prima_pars/q064.pl -- I q.64, De poena daemonum: the arguments
    of the four articles.

    The demons keep their natural knowledge undiminished, since nothing
    can be taken from a simple nature; the speculative knowledge of grace
    is lessened in them, and the affective knowledge that produces love
    is taken away (a.1).  Their will is obstinate in evil, since an
    angel's free choice, apprehending immovably, cannot turn back after
    choosing (a.2).  There is sorrow in them as a simple act of the will,
    not as a passion (a.3).  Their place of punishment is hell by reason
    of their sin, and the dark atmosphere, for the exercise of men, until
    the day of judgment (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum intellectus Daemonis sit obtenebratus per privationem
%        cognitionis omnis veritatis.

conclusio(st(i, 64, 1), prop(a, daemones, having_some_knowledge_of_truth)).
conclusio(st(i, 64, 1), prop(a, daemones, having_their_natural_knowledge_undiminished)).
conclusio(st(i, 64, 1), prop(a, daemones, having_the_speculative_knowledge_of_grace_lessened_not_taken_away)).
conclusio(st(i, 64, 1), prop(e, daemones, having_the_affective_knowledge_that_produces_love_of_god)).

ratio(st(i, 64, 1), obj(1),
      [ maxime_cognoscerent_seipsos - if(prop(a, daemones, having_some_knowledge_of_truth), prop(a, daemones, knowing_separated_substances)),
        ad_magnam_beatitudinem_pertinere - prop(a, knowing_separated_substances, having_great_happiness),
        eorum_miseriae_non_convenit - prop(e, daemones, having_great_happiness) ],
      prop(e, daemones, having_some_knowledge_of_truth)).
ratio(st(i, 64, 1), obj(2),
      [ ergo_nec_alia_cognoscere_possunt - if(prop(e, daemones, knowing_god), prop(e, daemones, having_some_knowledge_of_truth)),
        non_habent_mundum_cor - prop(e, daemones, knowing_god) ],
      prop(e, daemones, having_some_knowledge_of_truth)).
ratio(st(i, 64, 1), obj(3),
      [ ergo_nullam_cognitionem_de_rebus - if(prop(e, daemones, having_morning_or_evening_knowledge), prop(e, daemones, having_some_knowledge_of_truth)),
        nec_matutina_nec_vespertina - prop(e, daemones, having_morning_or_evening_knowledge) ],
      prop(e, daemones, having_some_knowledge_of_truth)).
ratio(st(i, 64, 1), obj(4),
      [ pari_ratione_omni_alia_cognitione - if(prop(e, daemones, knowing_the_mystery_of_the_kingdom_of_god), prop(e, daemones, having_some_knowledge_of_truth)),
        si_cognovissent_non_crucifixissent - prop(e, daemones, knowing_the_mystery_of_the_kingdom_of_god) ],
      prop(e, daemones, having_some_knowledge_of_truth)).
ratio(st(i, 64, 1), obj(5),
      [ quamcumque_veritatem_tribus_modis - prop(a, having_some_knowledge_of_truth, knowing_by_nature_or_by_learning_or_by_experience),
        nec_natura_nec_revelatione_nec_experientia - prop(e, daemones, knowing_by_nature_or_by_learning_or_by_experience) ],
      prop(e, daemones, having_some_knowledge_of_truth)).
ratio(st(i, 64, 1), sed_contra,
      [ dona_angelica_integra - prop(a, daemones, having_their_natural_gifts_entire),
        inter_naturalia_dona_cognitio_veritatis - prop(a, having_their_natural_gifts_entire, having_some_knowledge_of_truth) ],
      prop(a, daemones, having_some_knowledge_of_truth)).
%   The angel is by nature an intellect or mind, and by the simplicity of
%   its substance nothing can be withdrawn from its nature by way of
%   punishment.
ratio(st(i, 64, 1), respondeo,
      [ secundum_naturam_quidam_intellectus - prop(a, daemones, by_nature_an_intellect_of_simple_substance),
        a_natura_nihil_subtrahi - prop(a, by_nature_an_intellect_of_simple_substance, having_their_natural_knowledge_undiminished) ],
      prop(a, daemones, having_their_natural_knowledge_undiminished)).
ratio(st(i, 64, 1), respondeo(2),
      [ naturalis_cognitio_non_diminuta - prop(a, daemones, having_their_natural_knowledge_undiminished),
        naturalis_cognitio_est_veritatis - prop(a, having_their_natural_knowledge_undiminished, having_some_knowledge_of_truth) ],
      prop(a, daemones, having_some_knowledge_of_truth)).
ratio(st(i, 64, 1), respondeo(3),
      [ tantum_revelatur_quantum_oportet - prop(a, daemones, having_the_speculative_knowledge_of_grace_lessened_not_taken_away) ],
      prop(a, daemones, having_the_speculative_knowledge_of_grace_lessened_not_taken_away)).
ratio(st(i, 64, 1), respondeo(4),
      [ a_tertia_totaliter_privati - prop(e, daemones, having_the_affective_knowledge_that_produces_love_of_god) ],
      prop(e, daemones, having_the_affective_knowledge_that_produces_love_of_god)).
%   Ad 2: by the perfection of its intellect the angel has by nature a
%   higher knowledge of God than man, and it remains in the demons.
ratio(st(i, 64, 1), ad(2),
      [ talis_cognitio_dei_remanet - prop(a, daemones, knowing_god) ],
      prop(a, daemones, knowing_god)).
%   Ad 3: their knowledge of things in their own nature, not referred to
%   God, is called not evening but nocturnal.
ratio(st(i, 64, 1), ad(3),
      [ non_vespertina_sed_nocturna - prop(a, daemones, having_nocturnal_knowledge_of_things_in_their_own_nature) ],
      prop(a, daemones, having_nocturnal_knowledge_of_things_in_their_own_nature)).
%   Ad 4: all the angels knew the mystery somewhat from the beginning;
%   the demons much less perfectly.
ratio(st(i, 64, 1), ad(4),
      [ omnes_angeli_aliquo_modo_cognoverunt - prop(a, daemones, knowing_the_mystery_of_the_kingdom_of_god) ],
      prop(a, daemones, knowing_the_mystery_of_the_kingdom_of_god)).
%   Ad 5: the demons know truth in all three ways: by the subtlety of
%   their nature, by revelation from the holy angels, and by long
%   experience, not as taking it from the senses.
ratio(st(i, 64, 1), ad(5),
      [ daemones_tribus_modis_cognoscunt - prop(a, daemones, knowing_by_nature_or_by_learning_or_by_experience) ],
      prop(a, daemones, knowing_by_nature_or_by_learning_or_by_experience)).

%   Ad 1: knowing separated substances is some happiness for man, to
%   whom they are higher; for a separated substance it is connatural.
solutio(st(i, 64, 1), 1, distinguo(ad_magnam_beatitudinem_pertinere, sensus(quantum_ad_hominem_cui_substantiae_separatae_sunt_superiores), sensus(quantum_ad_substantiam_separatam_cui_est_connaturale))).
%   Ad 2: they cannot know God's substance by nature, but they keep the
%   knowledge of God that belongs to them from nature.
solutio(st(i, 64, 1), 2, distinguo(non_habent_mundum_cor, sensus(quantum_ad_substantiam_dei_et_cognitionem_per_gratiam), sensus(quantum_ad_cognitionem_dei_quae_eis_competit_ex_natura))).
solutio(st(i, 64, 1), 3, nego(ergo_nullam_cognitionem_de_rebus)).
%   Ad 4: they did not know it perfectly and with certainty; they knew
%   it in some way, by temporal effects.
solutio(st(i, 64, 1), 4, distinguo(si_cognovissent_non_crucifixissent, sensus(perfecte_et_per_certitudinem), sensus(aliquo_modo_per_quaedam_temporalia_effecta))).
solutio(st(i, 64, 1), 5, nego(nec_natura_nec_revelatione_nec_experientia)).

st_cite(maxime_cognoscerent_seipsos, 'si enim aliquam veritatem cognoscerent, maxime cognoscerent seipsos, quod est cognoscere substantias separatas', 'for if they knew any truth at all, they would most of all know themselves; which is to know separated substances').
st_cite(ad_magnam_beatitudinem_pertinere, 'cum ad magnam beatitudinem pertinere videatur, intantum quod quidam ultimam beatitudinem hominis posuerunt in cognoscendo substantias separatas', 'for this seems to belong to great happiness, insomuch as that some writers have assigned as man\'s last happiness the knowledge of the separated substances').
st_cite(eorum_miseriae_non_convenit, 'hoc autem eorum miseriae non convenit; ... ergo Daemones privantur omni cognitione veritatis', 'but this is not in keeping with their unhappiness; ... therefore the demons are deprived of all knowledge of truth').
st_cite(ergo_nec_alia_cognoscere_possunt, 'id quod est manifestissimum in natura, videtur esse maxime manifestum Angelis, sive bonis sive malis; ... ergo nec alia cognoscere possunt', 'what is most manifest in its nature, seems to be specially manifest to the angels, whether good or bad; ... therefore neither can they know other things').
st_cite(non_habent_mundum_cor, 'sed Daemones non possunt cognoscere Deum, qui est secundum se manifestissimus, cum sit in summo veritatis, eo quod non habent mundum cor, quo solo videtur Deus', 'but the demons cannot know God, Who is most manifest of Himself, because He is the sovereign truth; and this is because they are not clean of heart, whereby alone can God be seen').
st_cite(ergo_nullam_cognitionem_de_rebus, 'cognitio rerum Angelis conveniens est duplex, secundum Augustinum, scilicet matutina, et vespertina; ... ergo Daemones non possunt cognitionem de rebus habere', 'according to Augustine (Gen. ad lit. iv, 22), the proper knowledge of the angels is twofold; namely, morning and evening; ... therefore the demons can have no knowledge of things').
st_cite(nec_matutina_nec_vespertina, 'sed cognitio matutina non competit Daemonibus, quia non vident res in verbo, nec etiam cognitio vespertina, quia cognitio vespertina refert res cognitas ad laudem creatoris', 'but the demons have no morning knowledge, because they do not see things in the Word; nor have they the evening knowledge, because this evening knowledge refers the things known to the Creator\'s praise').
st_cite(pari_ratione_omni_alia_cognitione, 'Angeli in sua conditione cognoverunt mysterium regni Dei, ut Augustinus dicit; ... ergo, pari ratione, omni alia cognitione veritatis sunt privati', 'the angels at their creation knew the mystery of the kingdom of God, as Augustine says; ... therefore, for the same reason, they are deprived of all other knowledge of truth').
st_cite(si_cognovissent_non_crucifixissent, 'sed Daemones hac cognitione privati sunt, quia si cognovissent, nequaquam dominum gloriae crucifixissent, ut dicitur I Cor. II', 'but the demons are deprived of such knowledge: for if they had known it, they would never have crucified the Lord of glory, as is said 1 Cor. 2:8').
st_cite(quamcumque_veritatem_tribus_modis, 'quamcumque veritatem aliquis scit, aut cognoscit eam naturaliter, sicut nos cognoscimus prima principia; aut accipiendo ab alio, sicut quae scimus addiscendo; aut per experientiam longi temporis, sicut quae scimus inveniendo', 'whatever truth anyone knows is known either naturally, as we know first principles; or by deriving it from someone else, as we know by learning; or by long experience, as the things we learn by discovery').
st_cite(nec_natura_nec_revelatione_nec_experientia, 'sed Daemones non possunt cognoscere veritatem per suam naturam, quia ab eis divisi sunt boni Angeli sicut lux a tenebris; ... similiter etiam neque per revelationem, neque addiscendo a bonis Angelis; ... neque etiam per experientiam longi temporis, quia experientia a sensu oritur', 'now, the demons cannot know the truth by their own nature, because the good angels are separated from them as light is from darkness; ... in like manner they cannot learn by revelation, nor by learning from the good angels; ... nor can they learn by long experience: because experience comes of the senses').
st_cite(dona_angelica_integra, 'Dionysius dicit, IV cap. de Div. Nom., quod data Daemonibus angelica dona nequaquam mutata esse dicimus, sed sunt integra et splendidissima', 'Dionysius says (Div. Nom. iv) that certain gifts were bestowed upon the demons which, we say, have not been changed at all, but remain entire and most brilliant').
st_cite(inter_naturalia_dona_cognitio_veritatis, 'inter ista autem naturalia dona est cognitio veritatis; ergo in eis est aliqua veritatis cognitio', 'now, the knowledge of truth stands among those natural gifts; consequently there is some knowledge of truth in them').
st_cite(secundum_naturam_quidam_intellectus, 'consequitur enim ipsam naturam Angeli, qui secundum suam naturam est quidam intellectus vel mens', 'for it follows from the very nature of the angel, who, according to his nature, is an intellect or mind').
st_cite(a_natura_nihil_subtrahi, 'propter simplicitatem autem suae substantiae, a natura eius aliquid subtrahi non potest, ut sic per subtractionem naturalium puniatur', 'since on account of the simplicity of his substance, nothing can be withdrawn from his nature, so as to punish him by subtracting from his natural powers').
st_cite(naturalis_cognitio_non_diminuta, 'et ideo dicit Dionysius quod dona naturalia in eis integra manent; unde naturalis cognitio in eis non est diminuta', 'therefore Dionysius says that the natural gifts remain entire in them; consequently their natural knowledge was not diminished').
st_cite(naturalis_cognitio_est_veritatis, 'duplex est cognitio veritatis, una quidem quae habetur per gratiam; alia vero quae habetur per naturam', 'the knowledge of truth is twofold: one which comes of nature, and one which comes of grace').
st_cite(tantum_revelatur_quantum_oportet, 'secunda autem cognitio, quae est per gratiam, in speculatione consistens, non est in eis totaliter ablata, sed diminuta, quia de huiusmodi secretis divinis tantum revelatur eis quantum oportet', 'the second kind of knowledge, however, which comes of grace, and consists in speculation, has not been utterly taken away from them, but lessened; because, of these Divine secrets only so much is revealed to them as is necessary').
st_cite(a_tertia_totaliter_privati, 'a tertia vero cognitione sunt totaliter privati, sicut et a caritate', 'but of the third knowledge, as likewise of charity, they are utterly deprived').
st_cite(talis_cognitio_dei_remanet, 'potest tamen altiorem cognitionem de Deo habere per suam naturam quam homo, propter perfectionem sui intellectus; et talis cognitio Dei remanet etiam in Daemonibus', 'yet on account of the perfection of his intellect he can of his nature have a higher knowledge of God than man can have; such knowledge of God remains also in the demons').
st_cite(non_vespertina_sed_nocturna, 'si autem non referatur in Deum, sicut in Daemonibus, non dicitur vespertina, sed nocturna', 'but if it be not referred to God, as is the case with the demons, it is not called evening, but nocturnal knowledge').
st_cite(omnes_angeli_aliquo_modo_cognoverunt, 'mysterium regni Dei, quod est impletum per Christum, omnes quidem Angeli a principio aliquo modo cognoverunt; ... unde Daemones multo minus, Christo existente in mundo, perfecte mysterium incarnationis cognoverunt', 'all the angels had some knowledge from the very beginning respecting the mystery of God\'s kingdom, which found its completion in Christ; ... hence the demons much less fully understood the mystery of the Incarnation, when Christ was in the world').
st_cite(daemones_tribus_modis_cognoscunt, 'Daemones tribus modis cognoscunt veritatem aliquam; uno modo, subtilitate suae naturae; ... secundo, per revelationem a sanctis Angelis; ... tertio modo cognoscunt per experientiam longi temporis; non quasi a sensu accipientes', 'the demons know a truth in three ways: first of all by the subtlety of their nature; ... secondly, by revelation from the holy angels; ... thirdly, they know by long experience; not as deriving it from the senses').

%   ================================================================
%   a.2  Utrum voluntas Daemonum sit obstinata in malo.

conclusio(st(i, 64, 2), prop(a, daemones, obstinate_in_evil)).
conclusio(st(i, 64, 2), prop(a, angel, having_a_free_choice_inflexible_after_choosing)).

ratio(st(i, 64, 2), obj(1),
      [ libertas_arbitrii_manet_in_daemonibus - prop(a, daemones, having_free_choice),
        libertas_prius_ordinatur_ad_bonum - prop(e, having_free_choice, obstinate_in_evil) ],
      prop(e, daemones, obstinate_in_evil)).
ratio(st(i, 64, 2), obj(2),
      [ misericordia_maior_quam_malitia - prop(a, daemones, having_a_malice_less_than_the_mercy_of_god),
        nullus_redit_nisi_per_misericordiam - prop(e, having_a_malice_less_than_the_mercy_of_god, obstinate_in_evil) ],
      prop(e, daemones, obstinate_in_evil)).
ratio(st(i, 64, 2), obj(3),
      [ maxime_obstinati_in_peccato_quo_peccaverunt - if(prop(a, daemones, obstinate_in_evil), prop(a, diabolus, retaining_the_sin_by_which_he_first_sinned)),
        superbia_non_manet - prop(e, diabolus, retaining_the_sin_by_which_he_first_sinned) ],
      prop(e, daemones, obstinate_in_evil)).
ratio(st(i, 64, 2), obj(4),
      [ homo_per_alium_reparari - prop(a, homines, restorable_through_another),
        ergo_casus_daemonum_per_alium_reparari - if(prop(a, homines, restorable_through_another), prop(a, daemones, restorable_through_another)),
        ergo_non_obstinati - prop(e, restorable_through_another, obstinate_in_evil) ],
      prop(e, daemones, obstinate_in_evil)).
ratio(st(i, 64, 2), obj(5),
      [ obstinatus_nunquam_bonum_opus - prop(e, obstinate_in_evil, doing_some_good_work),
        daemon_aliqua_bona_opera_facit - prop(a, daemones, doing_some_good_work) ],
      prop(e, daemones, obstinate_in_evil)).
ratio(st(i, 64, 2), sed_contra,
      [ superbia_ascendit_semper - prop(a, daemones, whose_pride_ascends_continually),
        semper_obstinati_perseverant - prop(a, whose_pride_ascends_continually, obstinate_in_evil) ],
      prop(a, daemones, obstinate_in_evil)).
%   The angel's free choice is flexible to either opposite before choice
%   but not after; the wicked angels, having sinned, cling immovably.
%   (Origen's opinion, that every created will can turn either way, is
%   rejected as taking away the stability of beatitude and as contrary
%   to Scripture.)
ratio(st(i, 64, 2), respondeo,
      [ mali_peccantes_in_peccato_obstinati - prop(a, daemones, having_chosen_evil_with_a_free_choice_inflexible_after_choosing),
        postquam_adhaesit_immobiliter_adhaeret - prop(a, having_chosen_evil_with_a_free_choice_inflexible_after_choosing, obstinate_in_evil) ],
      prop(a, daemones, obstinate_in_evil)).
%   The cause is the condition of the nature, not the gravity of the
%   sin: the appetite is proportioned to the apprehension that moves it,
%   and the angel apprehends immovably by intellect.
ratio(st(i, 64, 2), respondeo(2),
      [ angelus_apprehendit_immobiliter - prop(a, angel, apprehending_immovably_by_intellect),
        voluntas_angeli_adhaeret_fixe - prop(a, apprehending_immovably_by_intellect, having_a_free_choice_inflexible_after_choosing) ],
      prop(a, angel, having_a_free_choice_inflexible_after_choosing)).
%   Ad 3: the first sin remains in the devil as to desire.
ratio(st(i, 64, 2), ad(3),
      [ manet_peccatum_quantum_ad_appetitum - prop(a, diabolus, retaining_the_sin_by_which_he_first_sinned) ],
      prop(a, diabolus, retaining_the_sin_by_which_he_first_sinned)).
%   Ad 4: that man sinned at another's suggestion is not the whole cause
%   of his sin being remissible.
ratio(st(i, 64, 2), ad(4),
      [ non_est_tota_causa - prop(o, fallen_through_another, restorable_through_another) ],
      prop(o, fallen_through_another, restorable_through_another)).

%   Ad 1: they have free choice, but according to the manner and
%   condition of their nature.
solutio(st(i, 64, 2), 1, distinguo(libertas_prius_ordinatur_ad_bonum, sensus(de_libero_arbitrio_hominis_flexibili_et_ante_et_post_electionem), sensus(de_libero_arbitrio_secundum_modum_et_conditionem_naturae_angelicae))).
%   Ad 2: God's mercy frees from sin those who repent; not those who are
%   not capable of repentance.
solutio(st(i, 64, 2), 2, distinguo(nullus_redit_nisi_per_misericordiam, sensus(de_poenitentibus), sensus(de_his_qui_poenitentiae_capaces_non_sunt))).
%   Ad 3: not as to believing he can obtain it, but as to desire.
solutio(st(i, 64, 2), 3, distinguo(superbia_non_manet, sensus(quantum_ad_hoc_quod_credat_se_posse_obtinere), sensus(quantum_ad_appetitum))).
%   Ad 4: Gregory's saying of man is granted; but falling through
%   another is not the whole cause why man's sin is remissible, so the
%   consequence to the demons does not follow.
solutio(st(i, 64, 2), 4, nego(ergo_casus_daemonum_per_alium_reparari)).
%   Ad 5: his deliberate act is always evil, even when he does something
%   good; his natural act can be good.
solutio(st(i, 64, 2), 5, distinguo(daemon_aliqua_bona_opera_facit, sensus(de_actu_naturali), sensus(de_actu_ex_voluntate_deliberata_procedente))).

st_cite(libertas_arbitrii_manet_in_daemonibus, 'libertas enim arbitrii ad naturam intellectualis naturae pertinet, quae manet in Daemonibus, ut dictum est', 'for liberty of will belongs to the nature of an intellectual being, which nature remains in the demons, as we said above').
st_cite(libertas_prius_ordinatur_ad_bonum, 'sed libertas arbitrii per se et prius ordinatur ad bonum quam ad malum; ergo voluntas Daemonis non est ita obstinata in malo, quin possit redire ad bonum', 'but liberty of will is directly and firstly ordained to good rather than to evil; therefore the demons\' will is not so obstinate in evil as not to be able to return to what is good').
st_cite(misericordia_maior_quam_malitia, 'maior est misericordia Dei, quae est infinita, quam Daemonis malitia, quae est finita', 'since God\'s mercy is infinite, it is greater than the demons\' malice, which is finite').
st_cite(nullus_redit_nisi_per_misericordiam, 'a malitia autem culpae ad bonitatem iustitiae nullus redit nisi per Dei misericordiam; ergo etiam Daemones a statu malitiae possunt redire ad statum iustitiae', 'but no one returns from the malice of sin to the goodness of justice save through God\'s mercy; therefore the demons can likewise return from their state of malice to the state of justice').
st_cite(maxime_obstinati_in_peccato_quo_peccaverunt, 'si Daemones habent voluntatem obstinatam in malo, maxime haberent eam obstinatam in peccato quo peccaverunt', 'if the demons have a will obstinate in evil, then their will would be especially obstinate in the sin whereby they fell').
st_cite(superbia_non_manet, 'sed illud peccatum in eis nunc non manet, scilicet superbia quia nec motivum manet, scilicet excellentia', 'but that sin, namely, pride, is in them no longer; because the motive for the sin no longer endures, namely, excellence').
st_cite(ergo_casus_daemonum_per_alium_reparari, 'sed Daemones inferiores per primum ceciderunt, ut supra dictum est; ergo eorum casus per alium reparari potest', 'but, as was observed already, the lower demons fell through the highest one; therefore their fall can be repaired by another').
st_cite(homo_per_alium_reparari, 'Gregorius dicit quod homo per alium reparari potuit, quia per alium cecidit', 'Gregory says (Moral. iv) that man can be reinstated by another, since he fell through another').
st_cite(ergo_non_obstinati, 'ergo non sunt in malitia obstinati', 'consequently they are not obstinate in malice').
st_cite(obstinatus_nunquam_bonum_opus, 'quicumque est in malitia obstinatus, nunquam aliquod bonum opus operatur', 'whoever is obstinate in malice, never performs any good work').
st_cite(daemon_aliqua_bona_opera_facit, 'sed Daemon aliqua bona opera facit, confitetur enim veritatem, dicens Christo, scio quia sis sanctus Dei; ... Daemones etiam credunt et contremiscunt', 'but the demon performs some good works: for he confesses the truth, saying to Christ: I know Who Thou art, the holy one of God; ... the demons also believe and tremble').
st_cite(superbia_ascendit_semper, 'dicitur in Psalmo LXXIII, superbia eorum qui te oderunt, ascendit semper; quod de Daemonibus exponitur', 'it is said (Ps. 73:23): The pride of them that hate Thee, ascendeth continually; and this is understood of the demons').
st_cite(semper_obstinati_perseverant, 'ergo semper obstinati in malitia perseverant', 'therefore they remain ever obstinate in their malice').
st_cite(mali_peccantes_in_peccato_obstinati, 'liberum autem arbitrium Angeli est flexibile ad utrumque oppositum ante electionem, sed non post; sic igitur et boni Angeli, semper adhaerentes iustitiae, sunt in illa confirmati, mali vero, peccantes, sunt in peccato obstinati', 'but the angel\'s free-will is flexible either opposite before the choice, but not after; therefore the good angels who adhered to justice, were confirmed therein; whereas the wicked ones, sinning, are obstinate in sin').
st_cite(postquam_adhaesit_immobiliter_adhaeret, 'si consideretur ante adhaesionem, potest libere adhaerere et huic et opposito, ... sed postquam iam adhaesit, immobiliter adhaeret', 'if his will be considered before its adhesion, it can freely adhere either to this or to its opposite, ... but after he has once adhered, he clings immovably').
st_cite(angelus_apprehendit_immobiliter, 'differt autem apprehensio Angeli ab apprehensione hominis in hoc, quod Angelus apprehendit immobiliter per intellectum, sicut et nos immobiliter apprehendimus prima principia', 'now the angel\'s apprehension differs from man\'s in this respect, that the angel by his intellect apprehends immovably, as we apprehend immovably first principles').
st_cite(voluntas_angeli_adhaeret_fixe, 'vis appetitiva in omnibus proportionatur apprehensivae a qua movetur, sicut mobile motori; ... unde et voluntas hominis adhaeret alicui mobiliter, ... voluntas autem Angeli adhaeret fixe et immobiliter', 'the appetitive power is in all things proportioned to the apprehensive, whereby it is moved, as the movable by its mover; ... consequently man\'s will adheres to a thing movably, ... whereas the angel\'s will adheres fixedly and immovably').
st_cite(manet_peccatum_quantum_ad_appetitum, 'adhuc manet in Diabolo peccatum quo primo peccavit, quantum ad appetitum; licet non quantum ad hoc quod credat se posse obtinere', 'the devil\'s first sin still remains in him according to desire; although not as to his believing that he can obtain what he desired').
st_cite(non_est_tota_causa, 'non est tota causa quare peccatum hominis sit remissibile, quia alio suggerente peccavit; et ideo ratio non sequitur', 'the fact that man sinned from another\'s suggestion, is not the whole cause of man\'s sin being pardonable; consequently the argument does not hold good').

%   ================================================================
%   a.3  Utrum in Daemonibus sit dolor.

conclusio(st(i, 64, 3), prop(a, daemones, having_sorrow)).
conclusio(st(i, 64, 3), prop(e, daemones, having_sorrow_as_a_passion)).

ratio(st(i, 64, 3), obj(1),
      [ diabolus_laetatur - prop(a, daemones, having_joy),
        dolor_et_gaudium_opponuntur - prop(e, having_joy, having_sorrow) ],
      prop(e, daemones, having_sorrow)).
ratio(st(i, 64, 3), obj(2),
      [ dolor_causa_timoris - prop(a, having_sorrow, having_fear),
        factus_est_ut_nullum_timeret - prop(e, daemones, having_fear) ],
      prop(e, daemones, having_sorrow)).
ratio(st(i, 64, 3), obj(3),
      [ dolor_est_de_malo - prop(a, having_sorrow, sorrowing_for_evil),
        dolere_de_malo_est_bonum - prop(a, sorrowing_for_evil, doing_a_good_action),
        daemones_non_possunt_bene_facere - prop(e, daemones, doing_a_good_action) ],
      prop(e, daemones, having_sorrow)).
ratio(st(i, 64, 3), sed_contra,
      [ peccatum_daemonis_gravius - prop(a, daemones, sinning_more_gravely_than_man),
        homo_punitur_dolore - prop(a, sinning_more_gravely_than_man, having_sorrow) ],
      prop(a, daemones, having_sorrow)).
%   Sorrow as a simple act of the will is the will's resistance to what
%   is or is not; the demons would wish many things not to be that are,
%   and others to be that are not.
ratio(st(i, 64, 3), respondeo,
      [ multa_vellent_non_esse_quae_sunt - prop(a, daemones, resisting_by_will_what_is_or_is_not),
        dolor_renisus_voluntatis - prop(a, resisting_by_will_what_is_or_is_not, having_sorrow) ],
      prop(a, daemones, having_sorrow)).
%   And especially because punishment is repugnant to the will by its
%   notion; and they are deprived of the beatitude they naturally desire.
ratio(st(i, 64, 3), respondeo(2),
      [ privantur_beatitudine - prop(a, daemones, punished_with_what_is_repugnant_to_their_will),
        de_ratione_poenae_quod_voluntati_repugnet - prop(a, punished_with_what_is_repugnant_to_their_will, having_sorrow) ],
      prop(a, daemones, having_sorrow)).
%   As passions, fear, sorrow and joy belong to the sensitive appetite,
%   a power in a bodily organ.
ratio(st(i, 64, 3), respondeo(3),
      [ passiones_propriae_appetitus_sensitivi - prop(a, having_sorrow_as_a_passion, having_a_sensitive_appetite_in_a_bodily_organ),
        daemones_non_habent_appetitum_sensitivum - prop(e, daemones, having_a_sensitive_appetite_in_a_bodily_organ) ],
      prop(e, daemones, having_sorrow_as_a_passion)).
%   Ad 2: as there is sorrow in them for present evil, so there is fear
%   of future evil.
ratio(st(i, 64, 3), ad(2),
      [ timor_de_futuro - prop(a, daemones, having_fear) ],
      prop(a, daemones, having_fear)).
%   Ad 3: sorrow for the evil of sin on its own account witnesses to a
%   good will; so the demon, of perverse and obstinate will, does not
%   sorrow for the evil of sin.
ratio(st(i, 64, 3), ad(3),
      [ daemon_perversae_voluntatis - prop(a, daemones, having_a_perverse_and_obstinate_will),
        dolere_de_culpa_attestatur_bonitati_voluntatis - prop(e, having_a_perverse_and_obstinate_will, sorrowing_for_the_evil_of_sin_on_account_of_the_sin) ],
      prop(e, daemones, sorrowing_for_the_evil_of_sin_on_account_of_the_sin)).

%   Ad 1: joy and sorrow are opposed about the same thing, not about
%   different things.
solutio(st(i, 64, 3), 1, distinguo(dolor_et_gaudium_opponuntur, sensus(de_eodem), sensus(de_diversis))).
%   Ad 2: "fear no one" is said of the fear of God that restrains from
%   sin.
solutio(st(i, 64, 3), 2, distinguo(factus_est_ut_nullum_timeret, sensus(de_timore_dei_cohibente_a_peccato), sensus(de_timore_mali_futuri))).
%   Ad 3: sorrow for the evil of sin on its own account is good, and
%   witnesses to a good will; sorrow for the evil of punishment witnesses
%   only to a good nature.
solutio(st(i, 64, 3), 3, distinguo(dolere_de_malo_est_bonum, sensus(de_dolore_de_malo_culpae_propter_se), sensus(de_dolore_de_malo_poenae_vel_culpae_propter_poenam))).

st_cite(diabolus_laetatur, 'sed in Daemonibus est gaudium, dicit enim Augustinus, contra Manichaeos, Diabolus potestatem habet in eos qui Dei praecepta contemnunt, et de hac tam infelici potestate laetatur', 'but there is joy in the demons: for Augustine writing against the Manichees says: The devil has power over them who despise God\'s commandments, and he rejoices over this sinister power').
st_cite(dolor_et_gaudium_opponuntur, 'cum enim dolor et gaudium opponantur, non possunt esse simul in eodem', 'for since sorrow and joy are opposites, they cannot be together in the same subject').
st_cite(dolor_causa_timoris, 'dolor est causa timoris, de his enim timemus dum futura sunt, de quibus dolemus dum praesentia sunt', 'sorrow is the cause of fear, for those things cause fear while they are future, which cause sorrow when they are present').
st_cite(factus_est_ut_nullum_timeret, 'sed in Daemonibus non est timor; secundum illud Iob XLI, factus est ut nullum timeret', 'but there is no fear in the demons, according to Job 41:24, Who was made to fear no one').
st_cite(dolor_est_de_malo, '(implicitum:) dolor est de malo', '(implicit:) sorrow is for evil').
st_cite(dolere_de_malo_est_bonum, 'dolere de malo est bonum', 'it is a good thing to be sorry for evil').
st_cite(daemones_non_possunt_bene_facere, 'sed Daemones non possunt bene facere; ergo non possunt dolere, ad minus de malo culpae', 'but the demons can do no good action; therefore they cannot be sorry, at least for the evil of sin').
st_cite(peccatum_daemonis_gravius, 'peccatum Daemonis est gravius quam peccatum hominis', 'the demon\'s sin is greater than man\'s sin').
st_cite(homo_punitur_dolore, 'sed homo punitur dolore pro delectatione peccati; ... ergo multo magis Diabolus, qui maximo se glorificavit, punitur doloris luctu', 'but man is punished with sorrow on account of the pleasure taken in sin; ... consequently much more is the devil punished with the grief of sorrow, because he especially glorified himself').
st_cite(multa_vellent_non_esse_quae_sunt, 'patet autem quod Daemones multa vellent non esse quae sunt, et esse quae non sunt, vellent enim, cum sint invidi, damnari eos qui salvantur', 'now it is evident that the demons would wish many things not to be, which are, and others to be, which are not: for, out of envy, they would wish others to be damned, who are saved').
st_cite(dolor_renisus_voluntatis, 'quia dolor, secundum quod significat simplicem actum voluntatis, nihil est aliud quam renisus voluntatis ad id quod est vel non est', 'because sorrow, as denoting a simple act of the will, is nothing else than the resistance of the will to what is, or to what is not').
st_cite(privantur_beatitudine, 'privantur etiam beatitudine quam naturaliter appetunt; et in multis eorum iniqua voluntas cohibetur', 'moreover, they are deprived of happiness, which they desire naturally; and their wicked will is curbed in many respects').
st_cite(de_ratione_poenae_quod_voluntati_repugnet, 'unde oportet dicere quod in eis sit dolor, et praecipue quia de ratione poenae est, quod voluntati repugnet', 'consequently, sorrow must be said to exist in them: and especially because it is of the very notion of punishment for it to be repugnant to the will').
st_cite(passiones_propriae_appetitus_sensitivi, 'timor, dolor, gaudium, et huiusmodi, secundum quod sunt passiones, in Daemonibus esse non possunt, sic enim sunt propriae appetitus sensitivi, qui est virtus in organo corporali', 'fear, sorrow, joy, and the like, so far as they are passions, cannot exist in the demons; for thus they are proper to the sensitive appetite, which is a power in a corporeal organ').
st_cite(daemones_non_habent_appetitum_sensitivum, '(implicitum:) Daemones appetitum sensitivum, qui est virtus in organo corporali, non habent', '(implicit:) the demons have no sensitive appetite, which is a power in a corporeal organ').
st_cite(timor_de_futuro, 'sicut in Daemonibus est dolor de praesenti, ita et timor de futuro', 'as there is sorrow in the demons over present evil, so also there is fear of future evil').
st_cite(daemon_perversae_voluntatis, 'Daemon ergo, cum perversae sit voluntatis et obstinatae', 'consequently, since the demon has a perverse and obstinate will').
st_cite(dolere_de_culpa_attestatur_bonitati_voluntatis, 'dolere de malo culpae propter se attestatur voluntatis bonitati, cui malum culpae opponitur; ... de malo culpae non dolet', 'to be sorry for the evil of sin on account of the sin bears witness to the goodness of the will, to which the evil of sin is opposed; ... he is not sorry for the evil of sin').

%   ================================================================
%   a.4  Utrum aer iste sit locus poenalis Daemonum.

conclusio(st(i, 64, 4), prop(a, daemones, having_the_dark_atmosphere_as_a_place_of_punishment)).
conclusio(st(i, 64, 4), prop(a, daemones, having_hell_as_a_place_of_punishment_by_reason_of_their_sin)).

ratio(st(i, 64, 4), obj(1),
      [ daemon_natura_spiritualis - prop(a, daemones, a_spiritual_nature),
        natura_spiritualis_non_afficitur_loco - prop(e, a_spiritual_nature, having_a_place_of_punishment),
        aer_locus_poenalis_est_locus - prop(a, having_the_dark_atmosphere_as_a_place_of_punishment, having_a_place_of_punishment) ],
      prop(e, daemones, having_the_dark_atmosphere_as_a_place_of_punishment)).
ratio(st(i, 64, 4), obj(2),
      [ locus_poenalis_hominis_infernus - prop(a, homines_mali, having_hell_as_their_only_place_of_punishment),
        ergo_multo_magis_daemonis - if(prop(a, homines_mali, having_hell_as_their_only_place_of_punishment), prop(a, daemones, having_hell_as_their_only_place_of_punishment)),
        ergo_non_aer_caliginosus - prop(e, having_hell_as_their_only_place_of_punishment, having_the_dark_atmosphere_as_a_place_of_punishment) ],
      prop(e, daemones, having_the_dark_atmosphere_as_a_place_of_punishment)).
ratio(st(i, 64, 4), obj(3),
      [ daemones_puniuntur_poena_ignis - if(prop(a, daemones, having_the_dark_atmosphere_as_a_place_of_punishment), prop(a, daemones, punished_with_fire_in_the_dark_atmosphere)),
        in_aere_caliginoso_non_est_ignis - prop(e, daemones, punished_with_fire_in_the_dark_atmosphere) ],
      prop(e, daemones, having_the_dark_atmosphere_as_a_place_of_punishment)).
ratio(st(i, 64, 4), sed_contra,
      [ aer_caliginosus_quasi_carcer - prop(a, daemones, having_the_dark_atmosphere_as_a_place_of_punishment) ],
      prop(a, daemones, having_the_dark_atmosphere_as_a_place_of_punishment)).
%   Providence procures the good of the lower through the higher; man's
%   good is procured indirectly by his being exercised against the
%   assault of an opponent, and this it was fitting to do through the
%   wicked angels, lest they fall wholly from the usefulness of the
%   natural order; so the dark atmosphere is due to them, until the day
%   of judgment.
ratio(st(i, 64, 4), respondeo,
      [ procuratio_boni_humani_per_malos_angelos - prop(a, daemones, procuring_the_good_of_men_indirectly_by_exercising_them),
        ratione_exercitationis_aer_caliginosus - prop(a, procuring_the_good_of_men_indirectly_by_exercising_them, having_the_dark_atmosphere_as_a_place_of_punishment) ],
      prop(a, daemones, having_the_dark_atmosphere_as_a_place_of_punishment)).
ratio(st(i, 64, 4), respondeo(2),
      [ ratione_suae_culpae_infernus - prop(a, daemones, having_hell_as_a_place_of_punishment_by_reason_of_their_sin) ],
      prop(a, daemones, having_hell_as_a_place_of_punishment_by_reason_of_their_sin)).
%   Ad 2: one soul is not set over another in the order of nature, as the
%   demons are over men.
ratio(st(i, 64, 4), ad(2),
      [ daemones_ordine_naturae_praeferuntur_hominibus - prop(a, daemones, set_over_men_in_the_order_of_nature) ],
      prop(a, daemones, set_over_men_in_the_order_of_nature)).

%   Ad 1: a place is penal to an angel not by altering its nature but by
%   saddening its will.
solutio(st(i, 64, 4), 1, distinguo(natura_spiritualis_non_afficitur_loco, sensus(quasi_afficiens_alterando_naturam), sensus(quasi_afficiens_voluntatem_contristando))).
solutio(st(i, 64, 4), 2, nego(ergo_multo_magis_daemonis)).
%   Ad 3: they are not actually bound in the fire of hell while in the
%   dark atmosphere, yet their punishment is not lessened, since they
%   know that confinement is due to them: they carry the fire of hell
%   with them.
solutio(st(i, 64, 4), 3, distinguo(in_aere_caliginoso_non_est_ignis, sensus(quantum_ad_alligationem_actualem_igni_gehennali), sensus(quantum_ad_poenam_ignis_quam_secum_portant))).

st_cite(daemon_natura_spiritualis, 'Daemon enim est natura spiritualis', 'for a demon is a spiritual nature').
st_cite(natura_spiritualis_non_afficitur_loco, 'natura autem spiritualis non afficitur loco; ergo nullus locus est Daemonibus poenalis', 'but a spiritual nature is not affected by place; therefore there is no place of punishment for demons').
st_cite(aer_locus_poenalis_est_locus, '(implicitum:) si aer iste esset locus poenalis Daemonum, aliquis locus esset eis poenalis', '(implicit:) if this atmosphere were the demons\' place of punishment, some place would be penal to them').
st_cite(locus_poenalis_hominis_infernus, 'sed locus poenalis hominis est Infernus', 'but man\'s place of punishment is hell').
st_cite(ergo_multo_magis_daemonis, 'peccatum hominis non est gravius quam peccatum Daemonis; ... ergo multo magis Daemonis', 'man\'s sin is not graver than the demons\'; ... much more, therefore, is it the demons\' place of punishment').
st_cite(ergo_non_aer_caliginosus, 'ergo non aer caliginosus', 'and consequently not the darksome atmosphere').
st_cite(daemones_puniuntur_poena_ignis, 'Daemones puniuntur poena ignis; ... ergo aer caliginosus non est locus poenae Daemonum', 'the demons are punished with the pain of fire; ... therefore the darksome atmosphere is not the place of punishment for the demons').
st_cite(in_aere_caliginoso_non_est_ignis, 'sed in aere caliginoso non est ignis', 'but there is no fire in the darksome atmosphere').
st_cite(aer_caliginosus_quasi_carcer, 'Augustinus dicit, III super Gen. ad Litt., quod aer caliginosus est quasi carcer Daemonibus usque ad tempus iudicii', 'Augustine says (Gen. ad lit. iii, 10), that the darksome atmosphere is as a prison to the demons until the judgment day').
st_cite(procuratio_boni_humani_per_malos_angelos, 'alio modo indirecte, dum scilicet aliquis exercetur, impugnatus, per impugnationem contrarii; et hanc procurationem boni humani conveniens fuit per malos Angelos fieri, ne totaliter post peccatum ab utilitate naturalis ordinis exciderent', 'in another way, indirectly, as when anyone assailed is exercised by fighting against opposition; it was fitting for this procuring of man\'s welfare to be brought about through the wicked spirits, lest they should cease to be of service in the natural order').
st_cite(ratione_exercitationis_aer_caliginosus, 'alius autem ratione exercitationis humanae, et sic debetur eis caliginosus aer', 'and another, in order that they may tempt men, and thus the darksome atmosphere is their due place of punishment').
st_cite(ratione_suae_culpae_infernus, 'sic ergo Daemonibus duplex locus poenalis debetur; unus quidem ratione suae culpae, et hic est Infernus', 'consequently a twofold place of punishment is due to the demons: one, by reason of their sin, and this is hell').
st_cite(daemones_ordine_naturae_praeferuntur_hominibus, 'anima secundum ordinem naturae non praefertur alteri animae, sicut Daemones ordine naturae praeferuntur hominibus; unde non est similis ratio', 'one soul is not set over another in the order of nature, as the demons are over men in the order of nature; consequently there is no parallel').
