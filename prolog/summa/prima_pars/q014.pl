/*  summa/prima_pars/q014.pl -- I q.14, De scientia Dei: the arguments
    of the sixteen articles.

    "Immaterialitas alicuius rei est ratio quod sit cognoscitiva" (a.1).
    God is in the highest degree of immateriality, and so in the highest
    degree of knowledge.  He understands Himself through Himself (a.2)
    and comprehends Himself (a.3); His understanding is His substance
    (a.4).  Knowing His power perfectly He knows all other things
    (a.5), and properly, as His essence is imitable by each (a.6); not
    discursively (a.7).  His knowledge, with His will joined, is the
    cause of things (a.8).  aa.9-16 treat what He knows: things that
    are not, evils, singulars, infinite things, future contingents,
    enunciables; and the invariability and the kind of His knowledge.
    "Intelligere Dei" and "scientia Dei" are singular terms.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in Deo sit scientia.

conclusio(st(i, 14, 1), prop(a, god, having_knowledge_most_perfectly)).

ratio(st(i, 14, 1), obj(1),
      [ scientia_habitus - prop(a, having_knowledge_most_perfectly, having_a_habit),
        habitus_non_deo - prop(e, god, having_a_habit) ],
      prop(e, god, having_knowledge_most_perfectly)).
ratio(st(i, 14, 1), obj(2),
      [ scientia_conclusionum - prop(a, having_knowledge_most_perfectly, having_caused_knowledge),
        nihil_causatum_in_deo - prop(e, god, having_caused_knowledge) ],
      prop(e, god, having_knowledge_most_perfectly)).
ratio(st(i, 14, 1), obj(3),
      [ universalis_aut_particularis - prop(a, having_knowledge_most_perfectly, having_universal_or_particular_knowledge),
        neutra_in_deo - prop(e, god, having_universal_or_particular_knowledge) ],
      prop(e, god, having_knowledge_most_perfectly)).
ratio(st(i, 14, 1), sed_contra,
      [ o_altitudo - prop(a, god, having_knowledge_most_perfectly) ],
      prop(a, god, having_knowledge_most_perfectly)).
%   Knowers have the forms of other things as well; the narrowing of a
%   form comes from matter, and so immateriality is the root of
%   knowledge.  God is in the highest degree of immateriality (q.3
%   a.1), so He is in the highest degree of knowledge.
ratio(st(i, 14, 1), respondeo,
      [ ex(st(i, 3, 1)) - prop(a, god, in_the_highest_degree_of_immateriality),
        immaterialitas_ratio_cognitionis - prop(a, in_the_highest_degree_of_immateriality, having_knowledge_most_perfectly) ],
      prop(a, god, having_knowledge_most_perfectly)).

%   What is divided and multiplied in creatures is in God simply and
%   unitedly: His knowledge is not a quality or habit but His substance
%   and pure act (ad 1); not caused, but one simple knowledge (ad 2);
%   neither universal nor particular as ours, but after His own mode
%   (ad 3).
solutio(st(i, 14, 1), 1, distinguo(scientia_habitus, sensus(scientia_creata), sensus(scientia_divina))).
solutio(st(i, 14, 1), 2, distinguo(scientia_conclusionum, sensus(scientia_creata), sensus(scientia_divina))).
solutio(st(i, 14, 1), 3, distinguo(universalis_aut_particularis, sensus(scientia_creata), sensus(scientia_divina))).

st_cite(scientia_habitus, 'scientia habitus est; qui Deo non competit, cum sit medius inter potentiam et actum',
        'knowledge is a habit; and habit does not belong to God, since it is the mean between potentiality and act').
st_cite(habitus_non_deo, 'habitus Deo non competit', 'habit does not belong to God').
st_cite(scientia_conclusionum, 'scientia, cum sit conclusionum, est quaedam cognitio ab alio causata, scilicet a cognitione principiorum',
        'knowledge, being of conclusions, is a kind of knowledge caused by something else, namely by the knowledge of principles').
st_cite(nihil_causatum_in_deo, 'in Deo autem nihil est causatum', 'nothing is caused in God').
st_cite(universalis_aut_particularis, 'omnis scientia vel est universalis vel particularis',
        'all knowledge is either universal or particular').
st_cite(neutra_in_deo, 'in Deo non est universale et particulare', 'in God there is no universal or particular').
st_cite(o_altitudo, 'Apostolus dicit, ad Rom. XI: o altitudo divitiarum sapientiae et scientiae Dei',
        'the Apostle says (Rom. 11:33): O the depth of the riches of the wisdom and of the knowledge of God').
st_cite(immaterialitas_ratio_cognitionis, 'immaterialitas alicuius rei est ratio quod sit cognoscitiva; cum Deus sit in summo immaterialitatis, sequitur quod ipse sit in summo cognitionis',
        'the immateriality of a thing is the reason why it is cognitive; since God is in the highest degree of immateriality, it follows that He occupies the highest place in knowledge').

%   ================================================================
%   a.2  Utrum Deus intelligat se.

conclusio(st(i, 14, 2), prop(a, god, understanding_himself)).

ratio(st(i, 14, 2), obj(1),
      [ redit_ad_essentiam - prop(a, understanding_himself, returning_to_its_essence),
        deus_non_exit - prop(e, god, returning_to_its_essence) ],
      prop(e, god, understanding_himself)).
ratio(st(i, 14, 2), obj(2),
      [ intelligere_pati - prop(a, understanding_himself, moved_and_perfected_by_its_object),
        nihil_a_seipso_movetur - prop(e, god, moved_and_perfected_by_its_object) ],
      prop(e, god, understanding_himself)).
ratio(st(i, 14, 2), obj(3),
      [ intellectus_noster_se - prop(a, human_intellect, understanding_itself_through_another_species),
        similes_secundum_intellectum - if(prop(a, human_intellect, understanding_itself_through_another_species),
                                          prop(a, god, understanding_itself_through_another_species)),
        subintellecta - prop(e, understanding_itself_through_another_species, understanding_himself) ],
      prop(e, god, understanding_himself)).
ratio(st(i, 14, 2), sed_contra,
      [ spiritus_dei_novit - prop(a, god, understanding_himself) ],
      prop(a, god, understanding_himself)).
%   The intelligible in act is the intellect in act; God is pure act
%   (q.3 a.1), with nothing of potentiality, so His intellect and its
%   object are the same, and He understands Himself through Himself.
ratio(st(i, 14, 2), respondeo,
      [ supra(st(i, 3, 1)) - prop(a, god, pure_act),
        actus_purus_se_intelligit - prop(a, pure_act, understanding_himself) ],
      prop(a, god, understanding_himself)).
%   Ad 3: our possible intellect is only in potency, like prime matter;
%   God is pure act.
ratio(st(i, 14, 2), ad(3),
      [ supra(st(i, 3, 1)) - prop(a, god, pure_act),
        actus_purus_se_intelligit - prop(a, pure_act, understanding_himself) ],
      prop(a, god, understanding_himself)).

%   Ad 1: to return to its essence means only that a thing subsists in
%   itself; God, most of all subsisting, most of all returns.
solutio(st(i, 14, 2), 1, distinguo(deus_non_exit, sensus(per_motum), sensus(subsistendo_in_seipso))).
%   Ad 2: to be moved and to suffer are said equivocally of
%   understanding, which is not the act of the imperfect but of the
%   perfect, existing in the agent itself.
solutio(st(i, 14, 2), 2, distinguo(intelligere_pati, sensus(actus_perfecti), sensus(motus_imperfecti))).
solutio(st(i, 14, 2), 3, nego(similes_secundum_intellectum)).

st_cite(redit_ad_essentiam, 'in libro de Causis: omnis sciens qui scit suam essentiam, est rediens ad essentiam suam reditione completa',
        'it is said in De Causis: every knower who knows his own essence returns completely to his own essence').
st_cite(deus_non_exit, 'Deus autem non exit extra essentiam suam, nec aliquo modo movetur; et sic non competit sibi redire ad essentiam suam',
        'God does not go out from His own essence, nor is He moved in any way; so it does not befit Him to return to His essence').
st_cite(intelligere_pati, 'intelligere est quoddam pati et moveri; scientia etiam est assimilatio ad rem scitam, et scitum est perfectio scientis',
        'to understand is a kind of passion and movement; knowledge also is an assimilation to the thing known, and the thing known is the perfection of the knower').
st_cite(nihil_a_seipso_movetur, 'nihil autem a seipso movetur vel patitur aut perficitur', 'nothing is moved, or suffers, or is made perfect by itself').
st_cite(intellectus_noster_se, 'intellectus noster non intelligit se nisi inquantum intelligit alia', 'our intellect does not understand itself except as it understands other things').
st_cite(similes_secundum_intellectum, 'praecipue Deo similes sumus secundum intellectum; ergo nec Deus intelligit se, nisi forte intelligendo alia',
        'we are like God chiefly in our intellect; so neither does God understand Himself, except perhaps by understanding other things').
st_cite(spiritus_dei_novit, 'I ad Cor. II: quae sunt Dei, nemo novit nisi spiritus Dei',
        '1 Cor. 2:11: the things that are of God no man knoweth, but the Spirit of God').
st_cite(actus_purus_se_intelligit, 'cum Deus nihil potentialitatis habeat, sed sit actus purus, oportet quod in eo intellectus et intellectum sint idem omnibus modis; et sic seipsum per seipsum intelligit',
        'since God has nothing in Him of potentiality, but is pure act, His intellect and its object are altogether the same; and so He understands Himself through Himself').

%   ================================================================
%   a.3  Utrum Deus comprehendat se.

conclusio(st(i, 14, 3), prop(a, god, comprehending_himself)).

ratio(st(i, 14, 3), obj(1),
      [ comprehendens_se_finitum - prop(a, comprehending_himself, finite_to_itself),
        supra(st(i, 7, 1)) - prop(a, god, infinite),
        subintellecta - prop(e, infinite, finite_to_itself) ],
      prop(e, god, comprehending_himself)).
ratio(st(i, 14, 3), obj(2),
      [ si_comprehendit_finitus - if(prop(a, god, comprehending_himself), prop(a, god, finite_to_itself)),
        verius_apud_deum - if(prop(a, god, finite_to_itself), prop(e, god, infinite)),
        supra(st(i, 7, 1)) - prop(a, god, infinite) ],
      prop(e, god, comprehending_himself)).
ratio(st(i, 14, 3), sed_contra,
      [ supra(st(i, 14, 2)) - prop(a, god, understanding_himself),
        omne_se_intelligens - prop(a, understanding_himself, comprehending_himself) ],
      prop(a, god, comprehending_himself)).
%   A thing is comprehended when the knowledge of it reaches its end,
%   that is, when it is known as perfectly as it is knowable.  The
%   power of God in knowing is as great as His actuality in existing,
%   so He knows Himself as much as He is knowable.
ratio(st(i, 14, 3), respondeo,
      [ virtus_quanta_actualitas - prop(a, god, not_exceeding_his_own_intellect),
        hoc_est_comprehendere - prop(a, not_exceeding_his_own_intellect, comprehending_himself) ],
      prop(a, god, comprehending_himself)).
ratio(st(i, 14, 3), ad(2),
      [ virtus_quanta_actualitas - prop(a, god, not_exceeding_his_own_intellect),
        hoc_est_comprehendere - prop(a, not_exceeding_his_own_intellect, comprehending_himself) ],
      prop(a, god, comprehending_himself)).

%   Ad 1: "comprehended" is "finite" by negation only: nothing of it is
%   hidden from the comprehender; not as included and bounded.
solutio(st(i, 14, 3), 1, distinguo(comprehendens_se_finitum, sensus(comprehensio_per_negationem), sensus(comprehensio_ut_inclusio))).
%   Ad 2: God is called finite to Himself as His knowledge does not
%   exceed Him, not as if He were something finite.
solutio(st(i, 14, 3), 2, distinguo(si_comprehendit_finitus, sensus(comprehensio_per_negationem), sensus(comprehensio_ut_inclusio))).

st_cite(comprehendens_se_finitum, 'Augustinus, in libro Octoginta trium Quaest.: id quod comprehendit se, finitum est sibi',
        'Augustine says (Qq. 83): whatever comprehends itself is finite as regards itself').
st_cite(si_comprehendit_finitus, 'si Deus comprehendit se, finitus est sibi', 'if God comprehends Himself, He is finite to Himself').
st_cite(verius_apud_deum, 'verius est unumquodque secundum quod est apud Deum, quam secundum quod est apud nos; si igitur Deus sibi ipsi est finitus, verius est quod sit finitus quam infinitus',
        'everything is truer as it is with God than as it is with us; if then God is finite to Himself, it is truer that He is finite than infinite').
st_cite(omne_se_intelligens, 'Augustinus dicit ibidem: omne quod intelligit se, comprehendit se; Deus autem intelligit se',
        'Augustine says (ibid.): everything that understands itself, comprehends itself; but God understands Himself').
st_cite(virtus_quanta_actualitas, 'tanta est virtus Dei in cognoscendo, quanta est actualitas eius in existendo; unde manifestum est quod tantum seipsum cognoscit, quantum cognoscibilis est',
        'the power of God in knowing is as great as His actuality in existing; so it is plain that He knows Himself as much as He is knowable').
st_cite(hoc_est_comprehendere, 'tunc aliquid comprehenditur, quando pervenitur ad finem cognitionis ipsius, hoc est quando ita perfecte cognoscitur, sicut cognoscibile est',
        'a thing is comprehended when the end of the knowledge of it is attained, that is, when it is known as perfectly as it is knowable').

%   ================================================================
%   a.4  Utrum ipsum intelligere Dei sit eius substantia.

conclusio(st(i, 14, 4), prop(a, intelligere_dei, the_substance_of_god)).

ratio(st(i, 14, 4), obj(1),
      [ operatio_procedens - prop(a, intelligere_dei, proceeding_from_the_agent),
        procedens_non_substantia - prop(e, proceeding_from_the_agent, the_substance_of_god) ],
      prop(e, intelligere_dei, the_substance_of_god)).
ratio(st(i, 14, 4), obj(2),
      [ intelligere_se_intelligere - if(prop(a, intelligere_dei, the_substance_of_god),
                                       prop(e, intelligere_dei, something_great_to_understand)),
        subintellecta - prop(a, intelligere_dei, something_great_to_understand) ],
      prop(e, intelligere_dei, the_substance_of_god)).
ratio(st(i, 14, 4), obj(3),
      [ intelligit_se_in_infinitum - if(prop(a, intelligere_dei, the_substance_of_god),
                          prop(a, intelligere_dei, proceeding_to_infinity)),
        subintellecta - prop(e, intelligere_dei, proceeding_to_infinity) ],
      prop(e, intelligere_dei, the_substance_of_god)).
ratio(st(i, 14, 4), sed_contra,
      [ deo_esse_sapientem_esse - prop(a, intelligere_dei, the_substance_of_god) ],
      prop(a, intelligere_dei, the_substance_of_god)).
%   If His understanding were other than His substance, something else
%   would be the act and perfection of the divine substance, to which
%   it would be related as potency to act; but God is pure act.
ratio(st(i, 14, 4), respondeo,
      [ si_aliud_actus - if(prop(e, intelligere_dei, the_substance_of_god),
                            prop(a, god, in_potency_to_another_act)),
        supra(st(i, 3, 1)) - prop(a, god, pure_act),
        subintellecta - prop(e, pure_act, in_potency_to_another_act) ],
      prop(a, intelligere_dei, the_substance_of_god)).
%   Ad 2: the subsistent understanding of God is something great.
ratio(st(i, 14, 4), ad(2),
      [ intelligere_divinum_subsistens - prop(a, intelligere_dei, subsistent_understanding),
        subintellecta - prop(a, subsistent_understanding, something_great_to_understand) ],
      prop(a, intelligere_dei, something_great_to_understand)).
%   Ad 3: the understanding of God, subsisting in itself, is of
%   itself; there is no going on to infinity.
ratio(st(i, 14, 4), ad(3),
      [ si_aliud_actus - if(prop(e, intelligere_dei, the_substance_of_god),
                            prop(a, god, in_potency_to_another_act)),
        supra(st(i, 3, 1)) - prop(a, god, pure_act),
        subintellecta - prop(e, pure_act, in_potency_to_another_act) ],
      prop(a, intelligere_dei, the_substance_of_god)).

%   Ad 1: understanding is not an action passing into outward matter,
%   but remains in the agent as its act and perfection.
solutio(st(i, 14, 4), 1, distinguo(operatio_procedens, sensus(actio_transiens), sensus(actio_manens))).
solutio(st(i, 14, 4), 2, distinguo(intelligere_se_intelligere, sensus(intelligere_non_subsistens), sensus(intelligere_subsistens))).
solutio(st(i, 14, 4), 3, nego(intelligit_se_in_infinitum)).

st_cite(operatio_procedens, 'intelligere est operatio quaedam; operatio autem significat aliquid ab operante egrediens',
        'to understand is an operation; and an operation signifies something proceeding from the operator').
st_cite(procedens_non_substantia, 'ergo ipsum intelligere Dei non est ipsa eius substantia', 'therefore the understanding of God is not His substance').
st_cite(intelligere_se_intelligere, 'cum aliquis intelligit se intelligere, non intelligit aliquid magnum; si igitur Dei intelligere sit ipse Deus, intelligere Dei non erit aliquid magnum',
        'when one understands that he understands, he understands nothing great; if then God\'s understanding were God Himself, God\'s understanding would not be anything great').
st_cite(intelligit_se_in_infinitum, 'si intelligere Dei non sit aliud quam ipse, intelligit se intelligere, et sic in infinitum',
        'if the understanding of God is nothing else than Himself, He understands that He understands, and so on to infinity').
st_cite(deo_esse_sapientem_esse, 'Augustinus dicit, in VII de Trin.: Deo hoc est esse quod sapientem esse; hoc autem est sapientem esse quod intelligere',
        'Augustine says (De Trin. vii): in God to be is the same as to be wise; and to be wise is the same thing as to understand').
st_cite(si_aliud_actus, 'si intelligere Dei esset aliud quam eius substantia, oporteret quod aliquid aliud esset actus et perfectio substantiae divinae, ad quod comparetur sicut potentia ad actum',
        'if God\'s act of understanding were other than His substance, something else would be the act and perfection of the divine substance, to which it would be related as potentiality to act').
st_cite(intelligere_divinum_subsistens, 'intelligere divinum, quod est in seipso subsistens, est sicut aliquid magnum', 'the divine act of understanding, which subsists in itself, is something great').

%   ================================================================
%   a.5  Utrum Deus cognoscat alia a se.

conclusio(st(i, 14, 5), prop(a, god, knowing_things_other_than_himself)).

ratio(st(i, 14, 5), obj(1),
      [ alia_extra_se - prop(a, knowing_things_other_than_himself, seeing_what_is_outside_himself),
        nihil_extra_se_intuetur - prop(e, god, seeing_what_is_outside_himself) ],
      prop(e, god, knowing_things_other_than_himself)).
ratio(st(i, 14, 5), obj(2),
      [ intellectum_perfectio - prop(a, knowing_things_other_than_himself, perfected_by_another),
        deus_non_perficitur - prop(e, god, perfected_by_another) ],
      prop(e, god, knowing_things_other_than_himself)).
ratio(st(i, 14, 5), obj(3),
      [ specificatur_ab_intelligibili - prop(a, knowing_things_other_than_himself, specified_by_another),
        deus_non_specificatur - prop(e, god, specified_by_another) ],
      prop(e, god, knowing_things_other_than_himself)).
ratio(st(i, 14, 5), sed_contra,
      [ omnia_nuda_et_aperta - prop(a, god, knowing_things_other_than_himself) ],
      prop(a, god, knowing_things_other_than_himself)).
%   God knows Himself perfectly (a.3), and so His power; His power
%   extends to other things, as He is the first effective cause of all;
%   so He knows them.
ratio(st(i, 14, 5), respondeo,
      [ supra(st(i, 14, 3)) - prop(a, god, comprehending_himself),
        cognoscit_virtutem - prop(a, comprehending_himself, knowing_his_power_perfectly),
        virtus_ad_alia - prop(a, knowing_his_power_perfectly, knowing_things_other_than_himself) ],
      prop(a, god, knowing_things_other_than_himself)).

%   Ad 1: the things He knows are outside Him, but He does not see them
%   as looking outside Himself: He sees them in Himself.
solutio(st(i, 14, 5), 1, distinguo(alia_extra_se, sensus(quod_est_extra_se), sensus(intuendo_extra_se))).
%   Ad 2: the thing understood perfects the intellect by its species,
%   which in God is His essence; not by its substance.
solutio(st(i, 14, 5), 2, distinguo(intellectum_perfectio, sensus(secundum_speciem), sensus(secundum_substantiam))).
%   Ad 3: the act is specified by its principal object; the other
%   things are understood in it.
solutio(st(i, 14, 5), 3, distinguo(specificatur_ab_intelligibili, sensus(si_alia_essent_principale_intellectum), sensus(alia_in_principali_intellecta))).

st_cite(alia_extra_se, 'omnia alia a Deo sunt extra ipsum', 'all other things but God are outside of God').
st_cite(nihil_extra_se_intuetur, 'Augustinus dicit, in libro Octoginta trium Quaest.: neque quidquam extra seipsum intuetur Deus',
        'Augustine says (Qq. 83): God does not behold anything out of Himself').
st_cite(intellectum_perfectio, 'intellectum est perfectio intelligentis; si ergo Deus intelligat alia a se, aliquid aliud erit perfectio Dei, et nobilius ipso',
        'the object understood is the perfection of the one who understands; if then God understands other things, something else will be the perfection of God, and nobler than He').
st_cite(deus_non_perficitur, 'quod est impossibile', 'which is impossible').
st_cite(specificatur_ab_intelligibili, 'ipsum intelligere habet speciem ab intelligibili; si ergo Deus intelligeret aliud a se, ipsum intelligere Dei specificaretur per aliud',
        'the act of understanding is specified by the intelligible object; if then God understood anything other than Himself, His act of understanding would be specified by something else').
st_cite(deus_non_specificatur, 'quod est impossibile', 'which is impossible').
st_cite(omnia_nuda_et_aperta, 'Hebr. IV: omnia nuda et aperta sunt oculis eius', 'Heb. 4:13: all things are naked and open to His eyes').
st_cite(cognoscit_virtutem, 'si Deus perfecte intelligit seipsum, oportet quod perfecte cognoscat virtutem suam', 'if God understands Himself perfectly, He must know His power perfectly').
st_cite(virtus_ad_alia, 'virtus divina se extendit ad alia, eo quod ipsa est prima causa effectiva omnium entium; unde necesse est quod Deus alia a se cognoscat',
        'the divine power extends to other things by the very fact that it is the first effective cause of all beings; so God must know things other than Himself').

%   ================================================================
%   a.6  Utrum Deus cognoscat alia a se propria cognitione.

conclusio(st(i, 14, 6), prop(a, god, knowing_things_with_proper_knowledge)).

ratio(st(i, 14, 6), obj(1),
      [ sicut_in_causa_universali - prop(a, god, knowing_things_as_in_a_universal_cause),
        sic_non_proprie - prop(e, knowing_things_as_in_a_universal_cause, knowing_things_with_proper_knowledge) ],
      prop(e, god, knowing_things_with_proper_knowledge)).
ratio(st(i, 14, 6), obj(2),
      [ tantum_distat - if(prop(e, created_essence, leading_to_knowledge_of_gods_essence),
                           prop(e, quidditas_dei, leading_to_knowledge_of_created_essences)),
        essentia_creata_non_ducit - prop(e, created_essence, leading_to_knowledge_of_gods_essence),
        subintellecta - if(prop(e, quidditas_dei, leading_to_knowledge_of_created_essences),
                           prop(e, god, knowing_things_with_proper_knowledge)) ],
      prop(e, god, knowing_things_with_proper_knowledge)).
ratio(st(i, 14, 6), obj(3),
      [ per_propriam_rationem - if(prop(e, quidditas_dei, proper_idea_of_many_diverse_things),
                                   prop(e, god, knowing_things_with_proper_knowledge)),
        essentia_communis - prop(e, quidditas_dei, proper_idea_of_many_diverse_things) ],
      prop(e, god, knowing_things_with_proper_knowledge)).
ratio(st(i, 14, 6), sed_contra,
      [ nulla_creatura_invisibilis - prop(a, god, knowing_things_with_proper_knowledge) ],
      prop(a, god, knowing_things_with_proper_knowledge)).
%   God knows His essence perfectly (a.3), and so every way in which it
%   can be imitated; each creature has its proper species as it
%   participates in some way in the likeness of the divine essence; so
%   He knows each thing with proper knowledge.
ratio(st(i, 14, 6), respondeo,
      [ supra(st(i, 14, 3)) - prop(a, god, comprehending_himself),
        omnem_modum_imitabilitatis - prop(a, comprehending_himself, knowing_how_his_essence_is_imitable),
        propria_species_ex_imitatione - prop(a, knowing_how_his_essence_is_imitable, knowing_things_with_proper_knowledge) ],
      prop(a, god, knowing_things_with_proper_knowledge)).
%   Ad 2: the created essence is to the divine as the imperfect to the
%   perfect, and so leads less to it than the converse.
ratio(st(i, 14, 6), ad(2),
      [ perfectum_ducit_in_imperfectum - prop(a, quidditas_dei, leading_to_knowledge_of_created_essences) ],
      prop(a, quidditas_dei, leading_to_knowledge_of_created_essences)).

%   Ad 1: to know a thing "as it is in its cause" may name the mode of
%   knowing, which would be general; or its medium, which in God is
%   His essence, the proper likeness of each.
solutio(st(i, 14, 6), 1, distinguo(sic_non_proprie, sensus(sic_ut_modus), sensus(sic_ut_medium))).
solutio(st(i, 14, 6), 2, nego(tantum_distat)).
%   Ad 3: the divine essence is not the proper idea of each thing as
%   equalling it, but as exceeding all and diversely imitable.
solutio(st(i, 14, 6), 3, distinguo(essentia_communis, sensus(per_modum_adaequationis), sensus(ut_excedens_et_imitabile))).

st_cite(sicut_in_causa_universali, 'Deus cognoscit alia a se, secundum quod sunt in ipso; sunt autem in eo sicut in causa communi et universali',
        'God knows things other than Himself as they are in Himself; and they are in Him as in their common and universal cause').
st_cite(sic_non_proprie, 'cognoscere aliquid in causa universali, est cognoscere in communi, et non secundum propriam cognitionem',
        'to know a thing in its universal cause is to know it in general, and not by proper knowledge').
st_cite(tantum_distat, 'quantum distat essentia creaturae ab essentia divina, tantum essentia divina distat ab essentia creaturae',
        'the created essence is as distant from the divine essence as the divine essence is from the created essence').
st_cite(essentia_creata_non_ducit, 'per essentiam creatam non potest cognosci essentia divina', 'the divine essence cannot be known by the created essence').
st_cite(per_propriam_rationem, 'propria cognitio rei non habetur nisi per propriam rationem eius', 'proper knowledge of a thing can only be had through its proper ratio').
st_cite(essentia_communis, 'divina essentia non est propria ratio unius, sed communis omnium', 'the divine essence is not the proper ratio of each thing, but the common ratio of all').
st_cite(nulla_creatura_invisibilis, 'Hebr. IV: non est ulla creatura invisibilis in conspectu eius', 'Heb. 4:13: neither is there any creature invisible in His sight').
st_cite(omnem_modum_imitabilitatis, 'Deus perfecte cognoscit essentiam suam; unde cognoscit eam secundum omnem modum quo cognoscibilis est; potest autem cognosci secundum quod est participabilis secundum aliquem modum similitudinis a creaturis',
        'God knows His essence perfectly, and so in every mode in which it can be known; and it can be known as it can be participated by creatures according to some degree of likeness').
st_cite(propria_species_ex_imitatione, 'unaquaeque creatura habet propriam speciem, secundum quod aliquo modo participat divinae essentiae similitudinem; sic igitur Deus cognoscit omnes res propria cognitione',
        'every creature has its own proper species, according to which it participates in some degree in the likeness of the divine essence; so God knows all things with proper knowledge').
st_cite(perfectum_ducit_in_imperfectum, 'essentia creata comparatur ad essentiam Dei ut actus imperfectus ad perfectum; et ideo essentia creata non sufficienter ducit in cognitionem essentiae divinae, sed e converso',
        'the created essence is compared to the essence of God as the imperfect to the perfect act; so the created essence cannot sufficiently lead to the knowledge of the divine essence, but rather the converse').

%   ================================================================
%   a.7  Utrum scientia Dei sit discursiva.

conclusio(st(i, 14, 7), prop(e, god, discursive_by_succession)).
conclusio(st(i, 14, 7), prop(e, god, discursive_by_causality)).

ratio(st(i, 14, 7), obj(1),
      [ scientia_actualis - prop(a, god, intellect_always_in_act),
        unum_tantum_actu - prop(e, intellect_always_in_act, understanding_many_in_act),
        subintellecta - if(prop(e, god, understanding_many_in_act), prop(a, god, discursive_by_succession)) ],
      prop(a, god, discursive_by_succession)).
ratio(st(i, 14, 7), obj(2),
      [ cognoscit_per_se_alia - prop(a, god, knowing_effects_through_the_cause),
        per_causam_discursiva - prop(a, knowing_effects_through_the_cause, discursive_by_causality) ],
      prop(a, god, discursive_by_causality)).
ratio(st(i, 14, 7), obj(3),
      [ nos_discurrimus - prop(a, human_intellect, discursive_by_causality),
        deus_perfectius - if(prop(a, human_intellect, discursive_by_causality), prop(a, god, discursive_by_causality)) ],
      prop(a, god, discursive_by_causality)).
ratio(st(i, 14, 7), sed_contra,
      [ omnia_simul_videt - prop(e, god, discursive_by_succession) ],
      prop(e, god, discursive_by_succession)).
%   God sees all things in one, His essence; so all together, not
%   successively.  And He sees the effects in Himself as in their
%   cause, not passing from the known cause to the unknown effect.
ratio(st(i, 14, 7), respondeo(1),
      [ videt_omnia_in_uno - prop(a, god, understanding_many_in_act),
        simul_non_successive - prop(e, understanding_many_in_act, discursive_by_succession) ],
      prop(e, god, discursive_by_succession)).
ratio(st(i, 14, 7), respondeo(2),
      [ videt_effectus_in_causa - prop(a, god, seeing_effects_in_the_cause),
        in_causa_non_discursus - prop(e, seeing_effects_in_the_cause, discursive_by_causality) ],
      prop(e, god, discursive_by_causality)).
ratio(st(i, 14, 7), ad(3),
      [ videt_effectus_in_causa - prop(a, god, seeing_effects_in_the_cause),
        in_causa_non_discursus - prop(e, seeing_effects_in_the_cause, discursive_by_causality) ],
      prop(e, god, discursive_by_causality)).

%   Ad 1: many things are not understood together if understood by
%   different species; but by one species they are, and God sees all
%   in one.
solutio(st(i, 14, 7), 1, distinguo(unum_tantum_actu, sensus(per_diversas_species), sensus(per_unam_speciem))).
%   Ad 2: to know effects through a cause known first is discursive; to
%   know them in the cause itself is not.
solutio(st(i, 14, 7), 2, distinguo(per_causam_discursiva, sensus(per_causam_prius_cognitam), sensus(in_causa))).
solutio(st(i, 14, 7), 3, nego(deus_perfectius)).

st_cite(scientia_actualis, 'scientia Dei non est secundum habitum, sed secundum actum intelligere', 'the knowledge of God is not habitual knowledge, but actual understanding').
st_cite(unum_tantum_actu, 'secundum Philosophum, contingit multa scire simul, sed unum tantum intelligere', 'according to the Philosopher, we may know many things at once, but we understand only one').
st_cite(cognoscit_per_se_alia, 'Deus cognoscit alia per seipsum, sicut effectus per causam', 'God knows other things through Himself, as effects through their cause').
st_cite(per_causam_discursiva, 'cognoscere effectum per causam est scientiae discursivae', 'to know an effect through its cause belongs to discursive knowledge').
st_cite(nos_discurrimus, 'nos in causis creatis cognoscimus effectus earum, et sic ex causis ad causata discurrimus',
        'we know effects in their created causes, and so go discursively from causes to things caused').
st_cite(deus_perfectius, 'perfectius scit Deus unamquamque creaturam, quam nos; ergo et ipse discurrit', 'God knows each creature more perfectly than we know it; so it seems that He too reasons discursively').
st_cite(omnia_simul_videt, 'Augustinus dicit, XV de Trin.: non particulares vel singulas cogitationes Deus habet, sed omnia simul videt',
        'Augustine says (De Trin. xv): God does not see all things in their particularity or separately, but all things together at once').
st_cite(videt_omnia_in_uno, 'Deus omnia videt in uno, quod est ipse; unde simul, et non successive omnia videt', 'God sees all things in one thing alone, which is Himself; so He sees all things together, and not successively').
st_cite(simul_non_successive, 'in scientia divina nullus est discursus secundum successionem', 'in the divine knowledge there is no discursion by succession').
st_cite(videt_effectus_in_causa, 'Deus videt effectus in seipso sicut in causa', 'God sees His effects in Himself as in their cause').
st_cite(in_causa_non_discursus, 'non procedit ex causa cognita ad effectus incognitos; unde eius cognitio non est discursiva',
        'He does not proceed from the known cause to unknown effects; so His knowledge is not discursive').

%   ================================================================
%   a.8  Utrum scientia Dei sit causa rerum.

conclusio(st(i, 14, 8), prop(a, scientia_dei, cause_of_things)).

ratio(st(i, 14, 8), obj(1),
      [ origenes_futura - prop(e, scientia_dei, cause_of_things) ],
      prop(e, scientia_dei, cause_of_things)).
ratio(st(i, 14, 8), obj(2),
      [ posita_causa - if(prop(a, scientia_dei, cause_of_things), prop(a, creature, from_eternity)),
        subintellecta - prop(e, creature, from_eternity) ],
      prop(e, scientia_dei, cause_of_things)).
ratio(st(i, 14, 8), obj(3),
      [ scibile_mensura - prop(a, scientia_dei, measured_by_things),
        mensuratum_non_causa - prop(e, measured_by_things, cause_of_things) ],
      prop(e, scientia_dei, cause_of_things)).
ratio(st(i, 14, 8), sed_contra,
      [ ideo_sunt_quia_novit - prop(a, scientia_dei, cause_of_things) ],
      prop(a, scientia_dei, cause_of_things)).
%   God's knowledge is to all creatures as the artist's to the things
%   he makes; the artist's knowledge is the cause of them, as he works
%   by his intellect, with his will inclining it.
ratio(st(i, 14, 8), respondeo,
      [ sicut_artifex - prop(a, scientia_dei, like_the_knowledge_of_an_artist),
        scientia_artificis_causa - prop(a, like_the_knowledge_of_an_artist, cause_of_things) ],
      prop(a, scientia_dei, cause_of_things)).
ratio(st(i, 14, 8), ad(2),
      [ sicut_artifex - prop(a, scientia_dei, like_the_knowledge_of_an_artist),
        scientia_artificis_causa - prop(a, like_the_knowledge_of_an_artist, cause_of_things) ],
      prop(a, scientia_dei, cause_of_things)).

%   Ad 1: Origen spoke of knowledge to which the notion of cause does
%   not belong unless the will is joined to it.
solutio(st(i, 14, 8), 1, distinguo(origenes_futura, sensus(scientia_sine_voluntate), sensus(scientia_voluntate_adiuncta))).
%   Ad 2: things follow from God's knowledge as they are in it; and it
%   was not in His knowledge that they should be from eternity.
solutio(st(i, 14, 8), 2, distinguo(posita_causa, sensus(sicut_sunt_in_scientia), sensus(ut_ab_aeterno_fiant))).
%   Ad 3: natural things are midway between the knowledge of God and
%   ours: they measure ours, and are measured by His.
solutio(st(i, 14, 8), 3, distinguo(scibile_mensura, sensus(scientia_creata), sensus(scientia_divina))).

st_cite(origenes_futura, 'Origenes, super Epist. ad Rom.: non propterea aliquid erit, quia id scit Deus futurum; sed quia futurum est, ideo scitur a Deo antequam fiat',
        'Origen says (on Rom. 8:30): a thing will not happen because God knows it as future; but because it is future, it is known by God before it exists').
st_cite(posita_causa, 'posita causa, ponitur effectus; scientia autem Dei est aeterna; si ergo scientia Dei est causa rerum creatarum, videtur quod creaturae sint ab aeterno',
        'given the cause, the effect follows; but the knowledge of God is eternal; if then the knowledge of God is the cause of things created, it seems that creatures are eternal').
st_cite(scibile_mensura, 'scibile est prius scientia, et mensura eius', 'the thing known is prior to knowledge, and is its measure').
st_cite(mensuratum_non_causa, 'quod autem est posterius et mensuratum, non potest esse causa', 'what is posterior and measured cannot be a cause').
st_cite(ideo_sunt_quia_novit, 'Augustinus dicit, XV de Trin.: universas creaturas, et spirituales et corporales, non quia sunt, ideo novit Deus; sed ideo sunt, quia novit',
        'Augustine says (De Trin. xv): not because they are, does God know all creatures spiritual and temporal, but because He knows them, therefore they are').
st_cite(sicut_artifex, 'scientia Dei sic se habet ad omnes res creatas, sicut scientia artificis se habet ad artificiata',
        'the knowledge of God is to all creatures what the knowledge of the artificer is to things made by his art').
st_cite(scientia_artificis_causa, 'scientia artificis est causa artificiatorum, eo quod artifex operatur per suum intellectum, secundum quod habet inclinationem ad effectum per voluntatem',
        'the knowledge of the artificer is the cause of the things made by his art, from the fact that the artificer works by his intellect, as it has an inclination to the effect through the will').

%   ================================================================
%   a.9  Utrum Deus habeat scientiam non entium.

conclusio(st(i, 14, 9), prop(a, god, knowing_things_that_are_not)).

ratio(st(i, 14, 9), obj(1),
      [ scientia_veri - if(prop(a, god, knowing_things_that_are_not), prop(a, god, knowing_what_is_not_true)),
        subintellecta - prop(e, god, knowing_what_is_not_true) ],
      prop(e, god, knowing_things_that_are_not)).
ratio(st(i, 14, 9), obj(2),
      [ scientia_per_similitudinem - prop(a, knowing_things_that_are_not, having_likeness_to_what_is_not),
        non_entia_dissimilia - prop(e, god, having_likeness_to_what_is_not) ],
      prop(e, god, knowing_things_that_are_not)).
ratio(st(i, 14, 9), obj(3),
      [ scientia_causa_sciti - if(prop(a, god, knowing_things_that_are_not), prop(a, god, causing_what_is_not)),
        non_causa_non_entium - prop(e, god, causing_what_is_not) ],
      prop(e, god, knowing_things_that_are_not)).
ratio(st(i, 14, 9), sed_contra,
      [ vocat_ea_quae_non_sunt - prop(a, god, knowing_things_that_are_not) ],
      prop(a, god, knowing_things_that_are_not)).
%   God knows all things that are in any way whatever; and what is not
%   absolutely may be in some way, in the power of God or of a
%   creature.  So He knows the things that are not: by the knowledge
%   of vision those that are, were or will be; by simple intelligence
%   those that are only possible.
ratio(st(i, 14, 9), respondeo,
      [ scit_omnia_quocumque_modo - prop(a, god, knowing_all_that_is_in_any_way),
        non_entia_aliquo_modo_sunt - prop(a, knowing_all_that_is_in_any_way, knowing_things_that_are_not) ],
      prop(a, god, knowing_things_that_are_not)).
ratio(st(i, 14, 9), ad(1),
      [ scit_omnia_quocumque_modo - prop(a, god, knowing_all_that_is_in_any_way),
        non_entia_aliquo_modo_sunt - prop(a, knowing_all_that_is_in_any_way, knowing_things_that_are_not) ],
      prop(a, god, knowing_things_that_are_not)).
ratio(st(i, 14, 9), ad(3),
      [ scit_omnia_quocumque_modo - prop(a, god, knowing_all_that_is_in_any_way),
        non_entia_aliquo_modo_sunt - prop(a, knowing_all_that_is_in_any_way, knowing_things_that_are_not) ],
      prop(a, god, knowing_things_that_are_not)).

%   Ad 1: things that are not in act have truth as they are in potency.
solutio(st(i, 14, 9), 1, distinguo(scientia_veri, sensus(quae_nullo_modo_sunt), sensus(quae_sunt_in_potentia))).
%   Ad 2: God is being itself, and everything is as it participates in
%   His likeness; so what is in potency has a likeness to Him too.
solutio(st(i, 14, 9), 2, distinguo(non_entia_dissimilia, sensus(quae_nullo_modo_sunt), sensus(quae_sunt_in_potentia))).
%   Ad 3: God's knowledge is a cause with His will joined; what He knows
%   and does not will to be, He knows by simple intelligence.
solutio(st(i, 14, 9), 3, distinguo(scientia_causa_sciti, sensus(scientia_voluntate_adiuncta), sensus(scientia_sine_voluntate))).

st_cite(scientia_veri, 'scientia Dei non est nisi verorum; verum autem et ens convertuntur; ergo scientia Dei non est non entium',
        'the knowledge of God is of true things only; but truth and being are convertible; so the knowledge of God is not of things that are not').
st_cite(non_entia_dissimilia, 'ea quae non sunt, non habent aliquam similitudinem ad Deum, qui est ipsum esse',
        'the things that are not can have no likeness to God, who is being itself').
st_cite(scientia_per_similitudinem, 'scientia requirit similitudinem inter scientem et scitum', 'knowledge requires likeness between the knower and the thing known').
st_cite(scientia_causa_sciti, 'scientia Dei est causa scitorum ab ipso; non autem est causa non entium, quia non ens non habet causam',
        'the knowledge of God is the cause of what is known by Him; but it is not the cause of things that are not, because a thing that is not has no cause').
st_cite(non_causa_non_entium, 'non ens non habet causam', 'a thing that is not has no cause').
st_cite(vocat_ea_quae_non_sunt, 'Apostolus dicit, ad Rom. IV: qui vocat ea quae non sunt, tanquam ea quae sunt',
        'the Apostle says (Rom. 4:17): who calleth those things that are not as those that are').
st_cite(scit_omnia_quocumque_modo, 'Deus scit omnia quaecumque sunt quocumque modo', 'God knows all things whatsoever that in any way are').
st_cite(non_entia_aliquo_modo_sunt, 'nihil autem prohibet ea quae non sunt simpliciter, aliquo modo esse; quaecumque possunt per Deum fieri vel cogitari, vel per creaturam, Deus cognoscit',
        'nothing prevents things that simply are not from being in a certain sense; and whatever can be made, or thought, by God or by a creature, God knows').

%   ================================================================
%   a.10  Utrum Deus cognoscat mala.

conclusio(st(i, 14, 10), prop(a, god, knowing_evil)).

ratio(st(i, 14, 10), obj(1),
      [ scientia_actualis - prop(a, god, intellect_always_in_act),
        non_cognoscit_privationem - prop(e, intellect_always_in_act, knowing_privation),
        malum_privatio_boni - prop(a, knowing_evil, knowing_privation) ],
      prop(e, god, knowing_evil)).
ratio(st(i, 14, 10), obj(2),
      [ causa_vel_causata - prop(a, knowing_evil, cause_or_effect_of_evil),
        neutrum_mali - prop(e, god, cause_or_effect_of_evil) ],
      prop(e, god, knowing_evil)).
ratio(st(i, 14, 10), obj(3),
      [ per_similitudinem_vel_oppositum - prop(a, knowing_evil, having_an_essence_like_or_opposed_to_evil),
        essentia_nec_similis_nec_opposita - prop(e, god, having_an_essence_like_or_opposed_to_evil) ],
      prop(e, god, knowing_evil)).
ratio(st(i, 14, 10), obj(4),
      [ per_aliud_imperfecte - if(prop(a, god, knowing_evil), prop(a, god, knowing_imperfectly)),
        subintellecta - prop(e, god, knowing_imperfectly) ],
      prop(e, god, knowing_evil)).
ratio(st(i, 14, 10), sed_contra,
      [ infernus_et_perditio - prop(a, god, knowing_evil) ],
      prop(a, god, knowing_evil)).
%   Whoever knows a thing perfectly must know all that can befall it;
%   some goods can be corrupted by evils; so God, knowing all goods
%   perfectly, knows evils, as a thing is known through its opposite.
ratio(st(i, 14, 10), respondeo,
      [ cognoscit_bona_perfecte - prop(a, god, knowing_goods_perfectly),
        quae_accidere_possunt - prop(a, knowing_goods_perfectly, knowing_evil) ],
      prop(a, god, knowing_evil)).
ratio(st(i, 14, 10), ad(4),
      [ cognoscit_bona_perfecte - prop(a, god, knowing_goods_perfectly),
        quae_accidere_possunt - prop(a, knowing_goods_perfectly, knowing_evil) ],
      prop(a, god, knowing_evil)).

%   Ad 1: an intellect not in potency does not know privation by a
%   privation existing in it; it knows it by knowing the opposite.
solutio(st(i, 14, 10), 1, distinguo(non_cognoscit_privationem, sensus(per_privationem_in_ipso), sensus(per_habitum_oppositum))).
%   Ad 2: God's knowledge is not the cause of evil, but of the good by
%   which evil is known.
solutio(st(i, 14, 10), 2, distinguo(causa_vel_causata, sensus(de_scito_per_se), sensus(de_scito_per_aliud))).
%   Ad 3: evils are opposed, not to the divine essence, which cannot be
%   corrupted, but to the effects of God, which He knows by His essence.
solutio(st(i, 14, 10), 3, distinguo(essentia_nec_similis_nec_opposita, sensus(ipsi_essentiae), sensus(effectibus_dei))).
%   Ad 4: to know a thing through another only is imperfect if it is
%   knowable in itself; evil is not, being the privation of good.
solutio(st(i, 14, 10), 4, distinguo(per_aliud_imperfecte, sensus(si_per_se_cognoscibile), sensus(malum_non_per_se_cognoscibile))).

st_cite(non_cognoscit_privationem, 'Philosophus dicit, in III de Anima, quod intellectus qui non est in potentia, non cognoscit privationem',
        'the Philosopher says (De Anima iii) that the intellect which is not in potentiality does not know privation').
st_cite(malum_privatio_boni, 'malum est privatio boni', 'evil is the privation of good').
st_cite(causa_vel_causata, 'omnis scientia vel est causa sciti, vel causata ab eo; scientia autem Dei non est causa mali, nec causata a malo',
        'all knowledge is either the cause of the thing known, or is caused by it; but the knowledge of God is not the cause of evil, nor is it caused by evil').
st_cite(neutrum_mali, 'scientia Dei non est causa mali, nec causata a malo', 'the knowledge of God is not the cause of evil, nor caused by evil').
st_cite(per_similitudinem_vel_oppositum, 'omne quod cognoscitur, cognoscitur per suam similitudinem, vel per suum oppositum',
        'everything known is known either by its likeness, or by its opposite').
st_cite(essentia_nec_similis_nec_opposita, 'quidquid cognoscit Deus, cognoscit per suam essentiam; divina autem essentia neque est similitudo mali, neque ei malum contrariatur',
        'whatever God knows, He knows through His essence; but the divine essence neither is the likeness of evil, nor is evil contrary to it').
st_cite(per_aliud_imperfecte, 'quod non cognoscitur per se, sed per aliud, imperfecte cognoscitur; sed malum non cognoscitur a Deo per se; ergo imperfecte',
        'what is known through another and not through itself is imperfectly known; but evil is not known by God through itself; so imperfectly').
st_cite(infernus_et_perditio, 'Prov. XV: infernus et perditio coram Domino', 'Prov. 15:11: hell and destruction are before the Lord').
st_cite(cognoscit_bona_perfecte, 'Deus cognoscit omnia bona perfecte', 'God knows all good things perfectly').
st_cite(quae_accidere_possunt, 'quicumque perfecte cognoscit aliquid, oportet quod cognoscat omnia quae possunt illi accidere; sunt autem quaedam bona quibus accidere potest ut per mala corrumpantur; unde Deus non cognosceret perfecte bona, nisi etiam cognosceret mala',
        'whoever knows a thing perfectly must know all that can occur to it; there are some good things to which corruption by evil may occur; so God would not know good things perfectly, unless He also knew evil things').

%   ================================================================
%   a.11  Utrum Deus cognoscat singularia.

conclusio(st(i, 14, 11), prop(a, god, knowing_singulars)).

ratio(st(i, 14, 11), obj(1),
      [ intellectus_noster_non_singularia - prop(e, human_intellect, knowing_singulars),
        divinus_immaterialior - if(prop(e, human_intellect, knowing_singulars), prop(e, god, knowing_singulars)) ],
      prop(e, god, knowing_singulars)).
ratio(st(i, 14, 11), obj(2),
      [ sensus_recipiunt - prop(a, knowing_singulars, receiving_species_not_abstracted_from_matter),
        deus_maxime_abstractus - prop(e, god, receiving_species_not_abstracted_from_matter) ],
      prop(e, god, knowing_singulars)).
ratio(st(i, 14, 11), obj(3),
      [ similitudo_singularis - prop(a, knowing_singulars, having_a_likeness_of_matter),
        materia_dissimilis - prop(e, god, having_a_likeness_of_matter) ],
      prop(e, god, knowing_singulars)).
ratio(st(i, 14, 11), sed_contra,
      [ omnes_viae_hominis - prop(a, god, knowing_singulars) ],
      prop(a, god, knowing_singulars)).
%   God's knowledge is the cause of things (a.8) and extends as far as
%   His causality; His active power extends not only to forms but to
%   matter, the principle of singularity; so He knows singulars.
ratio(st(i, 14, 11), respondeo,
      [ ex(st(i, 14, 8)) - prop(a, god, causing_the_things_known),
        quantum_causalitas - prop(a, causing_the_things_known, knowing_singulars) ],
      prop(a, god, knowing_singulars)).
ratio(st(i, 14, 11), ad(1),
      [ ex(st(i, 14, 8)) - prop(a, god, causing_the_things_known),
        quantum_causalitas - prop(a, causing_the_things_known, knowing_singulars) ],
      prop(a, god, knowing_singulars)).

%   Ad 1: our intellect abstracts the species from what individuates
%   it, and so does not know singulars; God's intellect is not
%   immaterial by abstraction.
solutio(st(i, 14, 11), 1, distinguo(divinus_immaterialior, sensus(immaterialis_per_abstractionem), sensus(immaterialis_per_seipsum))).
solutio(st(i, 14, 11), 2, distinguo(sensus_recipiunt, sensus(in_nobis), sensus(in_deo))).
%   Ad 3: matter, though it recedes from God's likeness by its
%   potentiality, keeps some likeness of the divine being inasmuch as
%   it has being even so.
solutio(st(i, 14, 11), 3, distinguo(materia_dissimilis, sensus(secundum_potentialitatem), sensus(inquantum_esse_habet))).

st_cite(intellectus_noster_non_singularia, 'intellectus noster non cognoscit singularia', 'our intellect does not know singulars').
st_cite(divinus_immaterialior, 'intellectus divinus est immaterialior quam intellectus humanus; ergo, sicut intellectus noster non cognoscit singularia, ita multo minus intellectus divinus',
        'the divine intellect is more immaterial than the human intellect; so, as our intellect does not know singulars, much less does the divine intellect').
st_cite(sensus_recipiunt, 'in nobis illae solae virtutes sunt singularium cognoscitivae, quae recipiunt species non abstractas a materialibus conditionibus',
        'in us those faculties alone know singulars which receive the species not abstracted from material conditions').
st_cite(deus_maxime_abstractus, 'res in Deo sunt maxime abstractae ab omni materialitate', 'in God things are in the highest degree abstracted from all materiality').
st_cite(similitudo_singularis, 'omnis cognitio est per aliquam similitudinem; similitudo autem singularium, inquantum sunt singularia, non videtur esse in Deo, quia principium singularitatis est materia',
        'all knowledge comes about through some likeness; but the likeness of singular things as singular does not seem to be in God, for the principle of singularity is matter').
st_cite(materia_dissimilis, 'materia, cum sit ens in potentia tantum, omnino est dissimilis Deo, qui est actus purus',
        'matter, being in potentiality only, is altogether unlike God, who is pure act').
st_cite(omnes_viae_hominis, 'Prov. XVI: omnes viae hominis patent oculis eius', 'Prov. 16:2: all the ways of a man are open to His eyes').
st_cite(quantum_causalitas, 'cum scientia Dei sit causa rerum, intantum se extendit scientia Dei, inquantum se extendit eius causalitas; virtus activa Dei se extendit non solum ad formas, sed etiam ad materiam; unde necesse est quod scientia eius usque ad singularia se extendat',
        'since God\'s knowledge is the cause of things, it extends as far as His causality extends; and the active power of God extends not only to forms but also to matter; so His knowledge must extend to singular things').

%   ================================================================
%   a.12  Utrum Deus possit cognoscere infinita.

conclusio(st(i, 14, 12), prop(a, god, knowing_infinite_things)).

ratio(st(i, 14, 12), obj(1),
      [ infinitum_ignotum - prop(a, knowing_infinite_things, finiting_the_infinite),
        subintellecta - prop(e, god, finiting_the_infinite) ],
      prop(e, god, knowing_infinite_things)).
ratio(st(i, 14, 12), obj(2),
      [ pertransiretur - if(prop(a, god, knowing_infinite_things), prop(a, god, traversing_the_infinite)),
        non_pertransibile - prop(e, god, traversing_the_infinite) ],
      prop(e, god, knowing_infinite_things)).
ratio(st(i, 14, 12), obj(3),
      [ scientia_mensura_sciti - prop(a, knowing_infinite_things, measuring_the_infinite),
        infinitum_sine_mensura - prop(e, god, measuring_the_infinite) ],
      prop(e, god, knowing_infinite_things)).
ratio(st(i, 14, 12), sed_contra,
      [ infinitatem_numerorum - prop(a, god, knowing_infinite_things) ],
      prop(a, god, knowing_infinite_things)).
%   God knows not only what is in act but what is in His power or the
%   creature's; and these are infinite: the thoughts and affections of
%   rational creatures, which go on without end.
ratio(st(i, 14, 12), respondeo,
      [ scit_quae_sunt_in_potentia - prop(a, god, knowing_all_in_the_power_of_creatures),
        haec_infinita - prop(a, knowing_all_in_the_power_of_creatures, knowing_infinite_things) ],
      prop(a, god, knowing_infinite_things)).
ratio(st(i, 14, 12), ad(2),
      [ scit_quae_sunt_in_potentia - prop(a, god, knowing_all_in_the_power_of_creatures),
        haec_infinita - prop(a, knowing_all_in_the_power_of_creatures, knowing_infinite_things) ],
      prop(a, god, knowing_infinite_things)).

%   Ad 1: the infinite is unknown as it is measured part after part; God
%   does not know it so, but all at once.
solutio(st(i, 14, 12), 1, distinguo(infinitum_ignotum, sensus(enumerando_partem_post_partem), sensus(simul_omnia))).
solutio(st(i, 14, 12), 2, distinguo(pertransiretur, sensus(enumerando_partem_post_partem), sensus(simul_omnia))).
%   Ad 3: the infinite has no quantitative measure; God's knowledge is
%   the measure of its essence and truth.
solutio(st(i, 14, 12), 3, distinguo(infinitum_sine_mensura, sensus(mensura_quantitativa), sensus(mensura_essentiae_et_veritatis))).

st_cite(infinitum_ignotum, 'infinitum, secundum quod est infinitum, est ignotum; Augustinus: quidquid scientia comprehenditur, scientis comprehensione finitur',
        'the infinite, as such, is unknown; and Augustine says: whatever is comprehended by knowledge is bounded by the comprehension of the knower').
st_cite(pertransiretur, 'si infinita scientia Dei cognoscerentur, pertransiret ea', 'if infinite things were known by the knowledge of God, His knowledge would pass through them').
st_cite(non_pertransibile, 'infinitum non est pertransibile', 'the infinite cannot be passed through').
st_cite(scientia_mensura_sciti, 'scientia Dei est mensura scitorum', 'the knowledge of God is the measure of what is known').
st_cite(infinitum_sine_mensura, 'contra rationem infiniti est, quod sit mensuratum', 'it is contrary to the notion of the infinite that it be measured').
st_cite(infinitatem_numerorum, 'Augustinus, XII de Civ. Dei: quamvis infinitorum numerorum nullus sit numerus, non est tamen incomprehensibilis ei cuius intelligentiae non est numerus',
        'Augustine says (De Civ. Dei xii): although there is no number of infinite numbers, yet it is not incomprehensible to Him whose understanding is without number').
st_cite(scit_quae_sunt_in_potentia, 'Deus scit non solum ea quae sunt actu, sed etiam ea quae sunt in potentia vel sua vel creaturae',
        'God knows not only things actually existing, but also things in His own power or in that of creatures').
st_cite(haec_infinita, 'haec autem constat esse infinita', 'and these are infinite').

%   ================================================================
%   a.13  Utrum scientia Dei sit futurorum contingentium.

conclusio(st(i, 14, 13), prop(a, future_contingent, known_by_god)).

ratio(st(i, 14, 13), obj(1),
      [ effectus_necessarius - prop(a, effect_of_a_necessary_cause, absolutely_necessary),
        scientia_causa_scitorum_13 - prop(a, known_by_god, effect_of_a_necessary_cause),
        subintellecta - prop(e, future_contingent, absolutely_necessary) ],
      prop(e, future_contingent, known_by_god)).
%   Obj. 2 argues through the conditional "si Deus scivit hoc futurum
%   esse, hoc erit" to its conclusion "quidquid scitur a Deo, est
%   necessarium"; that conclusion is the premiss stated here.
ratio(st(i, 14, 13), obj(2),
      [ si_deus_scivit - prop(a, known_by_god, absolutely_necessary),
        subintellecta - prop(e, future_contingent, absolutely_necessary) ],
      prop(e, future_contingent, known_by_god)).
ratio(st(i, 14, 13), obj(3),
      [ scitum_necesse_esse - prop(a, known_by_god, absolutely_necessary),
        contingens_non_necesse - prop(e, future_contingent, absolutely_necessary) ],
      prop(e, future_contingent, known_by_god)).
ratio(st(i, 14, 13), sed_contra,
      [ qui_finxit_corda - prop(a, future_contingent, known_by_god) ],
      prop(a, future_contingent, known_by_god)).
%   God knows all things as they are in act, as His knowledge is
%   measured by eternity, which embraces all time; so all things are
%   present to Him, and the contingent, as present, is infallibly known.
ratio(st(i, 14, 13), respondeo,
      [ praesentia_aeternitati - prop(a, future_contingent, present_to_eternity),
        praesens_infallibiliter - prop(a, present_to_eternity, known_by_god) ],
      prop(a, future_contingent, known_by_god)).
%   Ad 1: the first cause is necessary, but the effect is contingent by
%   reason of its proximate contingent cause.
solutio(st(i, 14, 13), 1, distinguo(effectus_necessarius, sensus(quantum_ad_causam_primam), sensus(quantum_ad_causas_proximas))).
%   Ad 2: the antecedent is granted absolutely necessary; the consequent
%   is necessary as it is subject to the divine
%   knowledge, not as considered in itself.
solutio(st(i, 14, 13), 2, distinguo(si_deus_scivit, sensus(ut_subest_divinae_scientiae), sensus(in_seipso_consideratum))).
%   Ad 3: "what is known by God must be" is true in the composite sense,
%   of the saying; false in the divided sense, of the thing.
solutio(st(i, 14, 13), 3, distinguo(scitum_necesse_esse, sensus(in_sensu_composito), sensus(in_sensu_diviso))).

st_cite(effectus_necessarius, 'a causa necessaria procedit effectus necessarius', 'from a necessary cause proceeds a necessary effect').
st_cite(scientia_causa_scitorum_13, 'scientia Dei est causa scitorum; cum ergo ipsa sit necessaria, sequitur scita eius esse necessaria',
        'the knowledge of God is the cause of things known by Him; since that knowledge is necessary, what He knows must also be necessary').
st_cite(si_deus_scivit, 'omnis conditionalis cuius antecedens est necessarium absolute, consequens est necessarium absolute; haec autem est vera: si Deus scivit hoc futurum, hoc erit; antecedens est necessarium absolute, cum sit aeternum; igitur quidquid scitur a Deo, est necessarium',
        'every conditional proposition of which the antecedent is absolutely necessary must have an absolutely necessary consequent; this is true: if God knew that this thing will be, it will be; and the antecedent is absolutely necessary, as it is eternal; so whatever is known by God is necessary').
st_cite(scitum_necesse_esse, 'omne scitum a Deo necesse est esse; quia etiam omne scitum a nobis necesse est esse, cum tamen scientia Dei certior sit quam scientia nostra',
        'everything known by God must necessarily be; because even what we ourselves know must necessarily be; and the knowledge of God is much more certain than ours').
st_cite(contingens_non_necesse, 'nullum contingens futurum necesse est esse', 'no future contingent thing must necessarily be').
st_cite(qui_finxit_corda, 'Ps. XXXII: qui finxit singillatim corda eorum, qui intelligit omnia opera eorum, scilicet hominum; sed opera hominum sunt contingentia',
        'Ps. 32:15: He who hath made the hearts of every one of them, who understandeth all their works, i.e. of men; and the works of men are contingent').
st_cite(praesentia_aeternitati, 'aeternitas, tota simul existens, ambit totum tempus; unde omnia quae sunt in tempore, sunt Deo ab aeterno praesentia',
        'eternity, being simultaneously whole, comprises all time; so all things that are in time are present to God from eternity').
st_cite(praesens_infallibiliter, 'contingens, prout est praesens, infallibiliter sub certitudine alicuius aspectus cadere potest; unde contingentia infallibiliter a Deo cognoscuntur',
        'the contingent, as present, can be infallibly the object of a certain knowledge; so contingent things are infallibly known by God').

%   ================================================================
%   a.14  Utrum Deus cognoscat enuntiabilia.

conclusio(st(i, 14, 14), prop(a, god, knowing_enuntiables)).

ratio(st(i, 14, 14), obj(1),
      [ componendo_et_dividendo - prop(a, knowing_enuntiables, knowing_by_composition),
        nulla_compositio_in_deo - prop(e, god, knowing_by_composition) ],
      prop(e, god, knowing_enuntiables)).
ratio(st(i, 14, 14), obj(2),
      [ cognitio_per_similitudinem - prop(a, knowing_enuntiables, having_a_likeness_of_enuntiables),
        nulla_similitudo_enuntiabilium - prop(e, god, having_a_likeness_of_enuntiables) ],
      prop(e, god, knowing_enuntiables)).
ratio(st(i, 14, 14), sed_contra,
      [ scit_cogitationes - prop(a, god, knowing_enuntiables) ],
      prop(a, god, knowing_enuntiables)).
%   God knows all that is in His power or the creature's (a.12), and
%   among these are the enunciables formed by our intellect; so He
%   knows them, not by composition but by simple intelligence.
ratio(st(i, 14, 14), respondeo,
      [ ex(st(i, 14, 12)) - prop(a, god, knowing_all_in_the_power_of_creatures),
        enuntiabilia_in_potentia_creaturae - prop(a, knowing_all_in_the_power_of_creatures, knowing_enuntiables) ],
      prop(a, god, knowing_enuntiables)).

solutio(st(i, 14, 14), 1, distinguo(componendo_et_dividendo, sensus(per_modum_enuntiabilium), sensus(per_simplicem_intelligentiam))).
%   Ad 2: the divine essence is not a likeness of composition, but of
%   what the enunciables signify, as His being is the likeness of all.
solutio(st(i, 14, 14), 2, distinguo(nulla_similitudo_enuntiabilium, sensus(similitudo_compositionis), sensus(similitudo_eius_quod_significatur))).

st_cite(componendo_et_dividendo, 'cognoscere enuntiabilia convenit intellectui nostro secundum quod componit et dividit', 'to know enunciable things belongs to our intellect as it composes and divides').
st_cite(nulla_compositio_in_deo, 'in intellectu divino nulla est compositio', 'in the divine intellect there is no composition').
st_cite(cognitio_per_similitudinem, 'omnis cognitio fit per aliquam similitudinem', 'every kind of knowledge is made through some likeness').
st_cite(nulla_similitudo_enuntiabilium, 'in Deo nulla est similitudo enuntiabilium, cum sit omnino simplex', 'in God there is no likeness of enunciable things, since He is altogether simple').
st_cite(scit_cogitationes, 'Ps. XCIII: Dominus scit cogitationes hominum; sed enuntiabilia continentur in cogitationibus hominum',
        'Ps. 93:11: the Lord knoweth the thoughts of men; but enunciable things are contained in the thoughts of men').
st_cite(enuntiabilia_in_potentia_creaturae, 'cum formare enuntiabilia sit in potestate intellectus nostri, Deus autem scit quidquid est in potentia sua vel creaturae, necesse est quod Deus sciat omnia enuntiabilia quae formari possunt',
        'since it is in the power of our intellect to form enunciations, and God knows whatever is in His own power or in that of creatures, God must know all enunciations that can be formed').

%   ================================================================
%   a.15  Utrum scientia Dei sit variabilis.

conclusio(st(i, 14, 15), prop(e, scientia_dei, variable)).

ratio(st(i, 14, 15), obj(1),
      [ scientia_relativa - if(prop(i, relative_name_to_creatures, said_of_god_in_time), prop(a, scientia_dei, variable)),
        supra(st(i, 13, 7)) - prop(i, relative_name_to_creatures, said_of_god_in_time) ],
      prop(a, scientia_dei, variable)).
ratio(st(i, 14, 15), obj(2),
      [ potest_plura_scire - if(prop(a, god, able_to_make_more_than_he_makes), prop(a, scientia_dei, variable)),
        potest_plura_facere - prop(a, god, able_to_make_more_than_he_makes) ],
      prop(a, scientia_dei, variable)).
ratio(st(i, 14, 15), obj(3),
      [ christum_nasciturum - if(prop(a, god, ceasing_to_know_what_it_knew), prop(a, scientia_dei, variable)),
        nunc_non_scit - prop(a, god, ceasing_to_know_what_it_knew) ],
      prop(a, scientia_dei, variable)).
ratio(st(i, 14, 15), sed_contra,
      [ non_est_transmutatio - prop(e, scientia_dei, variable) ],
      prop(e, scientia_dei, variable)).
%   The knowledge of God is His substance (a.4); His substance is
%   altogether immutable (q.9 a.1); so His knowledge is altogether
%   invariable.
ratio(st(i, 14, 15), respondeo,
      [ ex(st(i, 14, 4)) - prop(a, scientia_dei, the_substance_of_god),
        ex(st(i, 9, 1)) - prop(e, the_substance_of_god, variable) ],
      prop(e, scientia_dei, variable)).
ratio(st(i, 14, 15), ad(1),
      [ ex(st(i, 14, 4)) - prop(a, scientia_dei, the_substance_of_god),
        ex(st(i, 9, 1)) - prop(e, the_substance_of_god, variable) ],
      prop(e, scientia_dei, variable)).
ratio(st(i, 14, 15), ad(2),
      [ ex(st(i, 14, 4)) - prop(a, scientia_dei, the_substance_of_god),
        ex(st(i, 9, 1)) - prop(e, the_substance_of_god, variable) ],
      prop(e, scientia_dei, variable)).

%   Ad 1: "Lord", "Creator" imply relations to creatures as they are in
%   themselves; knowledge and love, to creatures as they are in God.
solutio(st(i, 14, 15), 1, distinguo(scientia_relativa, sensus(ad_creaturas_ut_in_seipsis), sensus(ad_creaturas_ut_in_deo))).
%   Ad 2: God knows also what He can make and does not; so from His
%   power to make more it follows only of the knowledge of vision.
solutio(st(i, 14, 15), 2, distinguo(potest_plura_scire, sensus(scientia_visionis), sensus(scientia_simplicis_intelligentiae))).
%   Ad 3: "whatever God knew, He knows" is not true if referred to
%   enunciables: "Christ will be born" is no longer true.  But this is
%   no variation in His knowledge, which would vary only if He knew
%   enunciables by composing and dividing, as we do.
solutio(st(i, 14, 15), 3, distinguo(nunc_non_scit, sensus(ad_enuntiabilia_relatum), sensus(variatio_scientiae_divinae))).

st_cite(scientia_relativa, 'scientia relativum est ad scibile; ea quae important relationem ad creaturas, dicuntur de Deo ex tempore, et variantur secundum variationem creaturarum; ergo scientia Dei est variabilis',
        'knowledge is related to what is knowable; but whatever imports relation to the creature is applied to God from time, and varies according to the variation of creatures; so the knowledge of God is variable').
st_cite(potest_plura_scire, 'quidquid Deus potest facere, potest scire; sed Deus potest plura facere quam faciat; ergo potest plura scire quam sciat; et sic scientia eius potest variari',
        'whatever God can make, He can know; but God can make more than He does; so He can know more than He knows; and thus His knowledge can vary').
st_cite(potest_plura_facere, 'Deus potest plura facere quam faciat', 'God can make more than He does').
st_cite(christum_nasciturum, 'Deus scivit Christum nasciturum; nunc autem nescit Christum nasciturum, quia Christus nasciturus non est; ergo non quidquid Deus scivit, scit; et ita scientia Dei videtur esse variabilis',
        'God knew that Christ would be born; but He does not know now that Christ will be born, because Christ is not to be born in the future; so God does not know everything He once knew; and thus the knowledge of God is variable').
st_cite(nunc_non_scit, 'nunc nescit Christum nasciturum', 'He does not know now that Christ will be born').
st_cite(non_est_transmutatio, 'Iac. I: apud Deum non est transmutatio, nec vicissitudinis obumbratio', 'James 1:17: with God there is no change nor shadow of alteration').

%   ================================================================
%   a.16  Utrum Deus de rebus habeat scientiam speculativam.

conclusio(st(i, 14, 16), prop(a, god, having_speculative_knowledge)).
conclusio(st(i, 14, 16), prop(a, god, having_practical_knowledge)).

ratio(st(i, 14, 16), obj(1),
      [ scientia_causa_rerum - prop(a, god, causing_the_things_known),
        speculativa_non_causa - prop(e, causing_the_things_known, having_speculative_knowledge) ],
      prop(e, god, having_speculative_knowledge)).
ratio(st(i, 14, 16), obj(2),
      [ speculativa_per_abstractionem - prop(a, having_speculative_knowledge, taking_knowledge_by_abstraction),
        deus_non_abstrahit - prop(e, god, taking_knowledge_by_abstraction) ],
      prop(e, god, having_speculative_knowledge)).
ratio(st(i, 14, 16), sed_contra,
      [ nobilior_speculativa - prop(a, god, having_speculative_knowledge) ],
      prop(a, god, having_speculative_knowledge)).
%   Knowledge is speculative of what is not operable by the knower, as
%   God Himself; and of things He makes, known as operable, it is
%   practical too (actually of what He makes at some time, virtually of
%   what He can make and never does).
ratio(st(i, 14, 16), respondeo(1),
      [ de_seipso_speculativa - prop(a, god, knowing_what_is_not_operable_by_him),
        non_operabile_speculative - prop(a, knowing_what_is_not_operable_by_him, having_speculative_knowledge) ],
      prop(a, god, having_speculative_knowledge)).
ratio(st(i, 14, 16), respondeo(2),
      [ de_operabilibus_practica - prop(a, god, knowing_operables_as_operable),
        operabilia_practice - prop(a, knowing_operables_as_operable, having_practical_knowledge) ],
      prop(a, god, having_practical_knowledge)).

%   Ad 1: His knowledge is the cause, not of Himself, but of other
%   things; it is speculative of what it does not cause.
solutio(st(i, 14, 16), 1, distinguo(speculativa_non_causa, sensus(aliorum_scitorum), sensus(eorum_quae_speculative_scit))).
%   Ad 2: knowledge taken from things by abstraction is speculative
%   accidentally, as it is human, not as it is speculative.
solutio(st(i, 14, 16), 2, distinguo(speculativa_per_abstractionem, sensus(scientia_humana), sensus(scientia_per_se))).

st_cite(scientia_causa_rerum, 'scientia Dei est causa rerum', 'the knowledge of God is the cause of things').
st_cite(speculativa_non_causa, 'scientia speculativa non est causa rerum scitarum', 'speculative knowledge is not the cause of the things known').
st_cite(speculativa_per_abstractionem, 'scientia speculativa est per abstractionem a rebus', 'speculative knowledge comes by abstraction from things').
st_cite(deus_non_abstrahit, 'quod divinae scientiae non competit', 'which does not belong to the divine knowledge').
st_cite(nobilior_speculativa, 'omne quod est nobilius, Deo est attribuendum; sed scientia speculativa est nobilior quam practica',
        'whatever is the more excellent must be attributed to God; but speculative knowledge is more excellent than practical').
st_cite(de_seipso_speculativa, 'de seipso Deus habet scientiam speculativam tantum, ipse enim operabilis non est', 'of Himself God has speculative knowledge only; for He Himself is not operable').
st_cite(non_operabile_speculative, 'quando res scita non est operabilis per scientem, est scientia speculativa', 'when the thing known is not operable by the knower, the knowledge is speculative').
st_cite(de_operabilibus_practica, 'de omnibus vero aliis habet scientiam et speculativam et practicam; eorum quae aliquo tempore facit, actu practicam; eorum quae facere potest et nunquam facit, virtute practicam',
        'of all other things He has both speculative and practical knowledge; of what He makes at some time, actually practical; of what He can make yet never makes, virtually practical').
st_cite(operabilia_practice, 'scientia quae est de operabilibus prout operabilia sunt, est practica', 'knowledge of things operable, considered as operable, is practical').
