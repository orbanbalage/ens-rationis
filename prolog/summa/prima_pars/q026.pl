/*  summa/prima_pars/q026.pl -- I q.26, De divina beatitudine: the
    arguments of the four articles, the last of De Deo uno.

    Beatitude is the perfect good of an intellectual nature; to be
    perfect and to understand belong to God most excellently, so
    beatitude belongs to Him most (a.1).  It is attributed to Him
    according to intellect, as the perfect good of an intellectual
    nature is its intellectual operation (a.2, on a.1).  On the part of
    the object, God alone is beatitude; on the part of the act, created
    beatitude is something created, and so not God (a.3).  Whatever is
    desirable in any beatitude, true or false, pre-exists more
    eminently in the divine beatitude (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum beatitudo Deo competat.

conclusio(st(i, 26, 1), prop(a, god, blessed)).

ratio(st(i, 26, 1), obj(1),
      [ status_bonorum_aggregatione - prop(a, blessed, having_an_aggregation_of_all_goods),
        aggregatio_non_in_deo - prop(e, god, having_an_aggregation_of_all_goods) ],
      prop(e, god, blessed)).
ratio(st(i, 26, 1), obj(2),
      [ praemium_virtutis - prop(a, blessed, having_beatitude_as_the_reward_of_virtue),
        deo_non_praemium - prop(e, god, having_beatitude_as_the_reward_of_virtue) ],
      prop(e, god, blessed)).
ratio(st(i, 26, 1), sed_contra,
      [ deus_beatus_et_solus_potens - prop(a, god, blessed) ],
      prop(a, god, blessed)).
%   Beatitude is the perfect good of an intellectual nature; both, to be
%   perfect and to understand, belong to God most excellently.
ratio(st(i, 26, 1), respondeo,
      [ perfectum_et_intelligentem - prop(a, god, perfect_and_intelligent),
        bonum_perfectum_intellectualis_naturae - prop(a, perfect_and_intelligent, blessed) ],
      prop(a, god, blessed)).

%   Ad 1: the aggregation of goods is in God not by way of composition,
%   but of simplicity (q.4 a.2).
solutio(st(i, 26, 1), 1, distinguo(aggregatio_non_in_deo, sensus(per_modum_compositionis), sensus(per_modum_simplicitatis))).
%   Ad 2: to be the reward of virtue is accidental to beatitude,
%   inasmuch as one acquires it; as God has being though not generated,
%   so He has beatitude though He does not merit it.
solutio(st(i, 26, 1), 2, distinguo(praemium_virtutis, sensus(inquantum_aliquis_beatitudinem_acquirit), sensus(ex_ratione_beatitudinis))).

st_cite(status_bonorum_aggregatione, 'beatitudo enim, secundum Boetium, in III de Consol., est status omnium bonorum aggregatione perfectus', 'beatitude according to Boethius (De Consol. iv) is a state made perfect by the aggregation of all good things').
st_cite(aggregatio_non_in_deo, 'sed aggregatio bonorum non habet locum in Deo, sicut nec compositio; ergo Deo non convenit beatitudo', 'but the aggregation of goods has no place in God; nor has composition; therefore beatitude does not belong to God').
st_cite(praemium_virtutis, 'beatitudo, sive felicitas, est praemium virtutis, secundum philosophum, in I Ethic.', 'beatitude or happiness is the reward of virtue, according to the Philosopher (Ethic. i, 9)').
st_cite(deo_non_praemium, 'sed Deo non convenit praemium, sicut nec meritum; ergo nec beatitudo', 'but reward does not apply to God; as neither does merit; therefore neither does beatitude').
st_cite(deus_beatus_et_solus_potens, 'dicit apostolus, I ad Tim. ultimo, quem suis temporibus ostendet Deus beatus et solus potens, rex regum et dominus dominantium', 'the Apostle says: which in His times He shall show, who is the Blessed and only Almighty, the King of Kings and Lord of Lords (1 Tim. 6:15)').
st_cite(perfectum_et_intelligentem, 'utrumque autem istorum excellentissime Deo convenit, scilicet perfectum esse, et intelligentem', 'now both of these things belong to God in the most excellent manner, namely, to be perfect, and to possess intelligence').
st_cite(bonum_perfectum_intellectualis_naturae, 'nihil enim aliud sub nomine beatitudinis intelligitur, nisi bonum perfectum intellectualis naturae; unde beatitudo maxime convenit Deo', 'for nothing else is understood to be meant by the term beatitude than the perfect good of an intellectual nature; whence beatitude belongs to God in the highest degree').

%   ================================================================
%   a.2  Utrum Deus dicatur beatus secundum intellectum.

conclusio(st(i, 26, 2), prop(a, beatitudo_dei, said_of_god_according_to_intellect)).

ratio(st(i, 26, 2), obj(1),
      [ beatitudo_summum_bonum - prop(a, beatitudo_dei, the_highest_good),
        bonum_secundum_essentiam - prop(a, the_highest_good, said_of_god_according_to_essence),
        et_non_secundum_intellectum - prop(e, said_of_god_according_to_essence, said_of_god_according_to_intellect) ],
      prop(e, beatitudo_dei, said_of_god_according_to_intellect)).
ratio(st(i, 26, 2), obj(2),
      [ beatitudo_rationem_finis - prop(a, beatitudo_dei, having_the_ratio_of_end),
        finis_obiectum_voluntatis - prop(a, having_the_ratio_of_end, said_of_god_according_to_will),
        voluntatem_non_intellectum - prop(e, said_of_god_according_to_will, said_of_god_according_to_intellect) ],
      prop(e, beatitudo_dei, said_of_god_according_to_intellect)).
ratio(st(i, 26, 2), sed_contra,
      [ seipso_perfruitur - prop(a, beatitudo_dei, an_enjoyment_of_god),
        fruamur_secundum_intellectum - prop(a, an_enjoyment_of_god, said_of_god_according_to_intellect) ],
      prop(a, beatitudo_dei, said_of_god_according_to_intellect)).
%   Beatitude signifies the perfect good of an intellectual nature
%   (a.1); the most perfect thing in an intellectual nature is its
%   intellectual operation; and in God being and understanding are not
%   other in reality.
ratio(st(i, 26, 2), respondeo,
      [ ex(st(i, 26, 1)) - prop(a, beatitudo_dei, the_perfect_good_of_an_intellectual_nature),
        perfectissimum_intellectualis_operatio - prop(a, the_perfect_good_of_an_intellectual_nature, said_of_god_according_to_intellect) ],
      prop(a, beatitudo_dei, said_of_god_according_to_intellect)).

%   Ad 1: the argument proves that God is blessed according to His
%   essence, not that beatitude belongs to Him under the aspect of
%   essence, but rather of intellect.
solutio(st(i, 26, 2), 1, distinguo(bonum_secundum_essentiam, sensus(ut_deus_sit_beatus_secundum_suam_essentiam), sensus(secundum_rationem_essentiae))).
%   Ad 2: beatitude, as a good, is the object of the will; but the
%   object is understood before the act of the power, so divine
%   beatitude is prior to the act of will resting in it, which can only
%   be the act of intellect.
solutio(st(i, 26, 2), 2, distinguo(finis_obiectum_voluntatis, sensus(ut_obiectum_voluntatis), sensus(ut_consistens_in_actu_voluntatis))).

st_cite(beatitudo_summum_bonum, 'beatitudo enim est summum bonum', 'beatitude is the highest good').
st_cite(bonum_secundum_essentiam, 'sed bonum dicitur in Deo secundum essentiam, quia bonum respicit esse, quod est secundum essentiam, secundum Boetium, in libro de Hebdomad.', 'but good is said to be in God as regards His essence, because good has reference to being which is according to essence, according to Boethius (De Hebdom.)').
st_cite(et_non_secundum_intellectum, '(implicitum:) ergo et beatitudo dicitur in Deo secundum essentiam, et non secundum intellectum', '(implied:) therefore beatitude also is said to be in God as regards His essence, and not as regards His intellect').
st_cite(beatitudo_rationem_finis, 'beatitudo habet rationem finis', 'beatitude has the character of end').
st_cite(finis_obiectum_voluntatis, 'finis autem est obiectum voluntatis, sicut et bonum', 'now the end is the object of the will, as also is the good').
st_cite(voluntatem_non_intellectum, '(implicitum:) ergo beatitudo dicitur in Deo secundum voluntatem, et non secundum intellectum', '(implied:) therefore beatitude is said to be in God with reference to His will, and not with reference to His intellect').
st_cite(seipso_perfruitur, 'Gregorius dicit, XXXII Moralium, ipse gloriosus est, qui, dum seipso perfruitur, accedentis laudis indigens non est; esse autem gloriosum significat esse beatum', 'Gregory says (Moral. xxxii, 7): He is glorious, Who whilst He rejoices in Himself, needs not further praise; to be glorious, however, is the same as to be blessed').
st_cite(fruamur_secundum_intellectum, 'cum igitur Deo fruamur secundum intellectum, quia visio est tota merces, ut dicit Augustinus, videtur quod beatitudo dicatur in Deo secundum intellectum', 'therefore, since we enjoy God in respect to our intellect, because vision is the whole of the reward, as Augustine says, it would seem that beatitude is said to be in God in respect of His intellect').
st_cite(perfectissimum_intellectualis_operatio, 'id autem quod est perfectissimum in qualibet intellectuali natura, est intellectualis operatio; in Deo autem non est aliud esse et intelligere secundum rem; attribuenda ergo est Deo beatitudo secundum intellectum, sicut et aliis beatis', 'now that which is most perfect in any intellectual nature is the intellectual operation; in God, to be and to understand are one and the same thing; beatitude, therefore, must be assigned to God as regards His intellect; as also to the blessed').

%   ================================================================
%   a.3  Utrum Deus sit beatitudo cuiuslibet beati.

conclusio(st(i, 26, 3), prop(a, beatitudo_ex_parte_obiecti, identical_with_god)).
conclusio(st(i, 26, 3), prop(e, beatitudo_creata, identical_with_god)).
conclusio(st(i, 26, 3), prop(e, beatitudo_dei, something_created)).

ratio(st(i, 26, 3), obj(1),
      [ de_ratione_beatitudinis_summum_bonum - prop(a, beatitudo_creata, the_highest_good),
        non_plura_summa_bona - prop(a, the_highest_good, identical_with_god) ],
      prop(a, beatitudo_creata, identical_with_god)).
ratio(st(i, 26, 3), obj(2),
      [ finis_rationalis_naturae_ultimus - prop(a, beatitudo_creata, the_last_end_of_rational_nature),
        soli_deo_convenit - prop(a, the_last_end_of_rational_nature, identical_with_god) ],
      prop(a, beatitudo_creata, identical_with_god)).
ratio(st(i, 26, 3), sed_contra,
      [ stella_differt_a_stella - prop(a, beatitudo_creata, greater_in_one_than_in_another),
        deo_nihil_maius - prop(e, identical_with_god, greater_in_one_than_in_another) ],
      prop(e, beatitudo_creata, identical_with_god)).
%   Beatitude consists in the act of intellect, in which the object and
%   the act can be considered: on the part of the object, God alone is
%   beatitude.
ratio(st(i, 26, 3), respondeo(1),
      [ ex_parte_obiecti_solus_deus - prop(a, beatitudo_ex_parte_obiecti, identical_with_god) ],
      prop(a, beatitudo_ex_parte_obiecti, identical_with_god)).
%   On the part of the act of understanding, beatitude is something
%   created in the blessed creatures.
ratio(st(i, 26, 3), respondeo(2),
      [ ex_parte_actus_creatum - prop(a, beatitudo_creata, something_created),
        nihil_creatum_deus - prop(e, something_created, identical_with_god) ],
      prop(e, beatitudo_creata, identical_with_god)).
%   In God, even on the part of the act, it is something uncreated.
ratio(st(i, 26, 3), respondeo(3),
      [ in_deo_increatum - prop(e, beatitudo_dei, something_created) ],
      prop(e, beatitudo_dei, something_created)).

%   Ad 1: beatitude, as to its object, is the highest good simply; as
%   to the act, in the blessed creatures, it is the highest good not
%   simply, but in the genus of goods a creature can share.
solutio(st(i, 26, 3), 1, distinguo(de_ratione_beatitudinis_summum_bonum, sensus(quantum_ad_obiectum_beatitudinis), sensus(quantum_ad_actum_in_creaturis_beatis))).
%   Ad 2: the end is twofold, "cuius" and "quo": the thing itself and
%   its use; God is the last end of the rational creature as the thing,
%   created beatitude as the use, or rather the enjoyment, of it.
solutio(st(i, 26, 3), 2, distinguo(finis_rationalis_naturae_ultimus, sensus(ut_finis_quo), sensus(ut_finis_cuius))).

st_cite(de_ratione_beatitudinis_summum_bonum, 'cum igitur de ratione beatitudinis sit, quod sit summum bonum', 'since therefore it is of the nature of beatitude to be the highest good').
st_cite(non_plura_summa_bona, 'Deus enim est summum bonum, ut supra ostensum est; impossibile est autem esse plura summa bona; videtur quod beatitudo non sit aliud quam Deus', 'God is the supreme good, as was said above; but it is quite impossible that there should be many supreme goods; it seems that beatitude is the same as God').
st_cite(finis_rationalis_naturae_ultimus, 'beatitudo est finis rationalis naturae ultimus', 'beatitude is the last end of the rational nature').
st_cite(soli_deo_convenit, 'sed esse ultimum finem rationalis naturae, soli Deo convenit; ergo beatitudo cuiuslibet beati est solus Deus', 'but to be the last end of the rational nature belongs only to God; therefore the beatitude of every blessed is God alone').
st_cite(stella_differt_a_stella, 'beatitudo unius est maior beatitudine alterius, secundum illud I Cor. XV, stella differt a stella in claritate', 'the beatitude of one is greater than that of another, according to 1 Cor. 15:41: star differeth from star in glory').
st_cite(deo_nihil_maius, 'sed Deo nihil est maius; ergo beatitudo est aliquid aliud quam Deus', 'but nothing is greater than God; therefore beatitude is something different from God').
st_cite(ex_parte_obiecti_solus_deus, 'si igitur beatitudo consideretur ex parte ipsius obiecti, sic solus Deus est beatitudo, quia ex hoc solo est aliquis beatus, quod Deum intelligit', 'if then beatitude be considered on the side of the object, God alone is beatitude; for everyone is blessed from this sole fact, that he understands God').
st_cite(ex_parte_actus_creatum, 'sed ex parte actus intelligentis, beatitudo est quid creatum in creaturis beatis', 'but as regards the act of understanding, beatitude is a created thing in beatified creatures').
st_cite(nihil_creatum_deus, '(implicitum:) nihil creatum est Deus', '(implied:) nothing created is God').
st_cite(in_deo_increatum, 'in Deo autem est etiam secundum hoc, aliquid increatum', 'but in God, even in this way, it is an uncreated thing').

%   ================================================================
%   a.4  Utrum in beatitudine divina omnis beatitudo includatur.

conclusio(st(i, 26, 4), prop(a, beatitudo_dei, comprising_every_beatitude)).

ratio(st(i, 26, 4), obj(1),
      [ beatitudines_falsae - prop(i, a_beatitude, false),
        in_deo_nihil_falsum - prop(e, false, in_god),
        non_complectitur_falsas - if(prop(o, a_beatitude, in_god), prop(e, beatitudo_dei, comprising_every_beatitude)) ],
      prop(e, beatitudo_dei, comprising_every_beatitude)).
ratio(st(i, 26, 4), obj(2),
      [ in_rebus_corporalibus - prop(i, a_beatitude, consisting_in_bodily_things),
        deus_incorporeus - prop(e, consisting_in_bodily_things, befitting_god),
        non_complectitur_corporales - if(prop(o, a_beatitude, befitting_god), prop(e, beatitudo_dei, comprising_every_beatitude)) ],
      prop(e, beatitudo_dei, comprising_every_beatitude)).
ratio(st(i, 26, 4), sed_contra,
      [ beatitudo_perfectio - prop(a, a_beatitude, a_perfection),
        perfectio_divina_complectitur - prop(a, a_perfection, comprised_in_the_divine_perfection),
        ergo_omnem_beatitudinem - if(prop(a, a_beatitude, comprised_in_the_divine_perfection), prop(a, beatitudo_dei, comprising_every_beatitude)) ],
      prop(a, beatitudo_dei, comprising_every_beatitude)).
%   Whatever is desirable in any beatitude, true or false, pre-exists
%   wholly and more eminently in the divine beatitude: of contemplative
%   happiness, the contemplation of Himself and all things; of active,
%   the government of the universe; of earthly, joy, sufficiency,
%   omnipotence, the rule of all, the admiration of all creation.
ratio(st(i, 26, 4), respondeo,
      [ totum_eminentius_praeexistit - prop(a, beatitudo_dei, having_more_eminently_whatever_is_desirable_in_any_beatitude),
        de_contemplativa_activa_terrena - prop(a, having_more_eminently_whatever_is_desirable_in_any_beatitude, comprising_every_beatitude) ],
      prop(a, beatitudo_dei, comprising_every_beatitude)).
%   Ad 1: whatever likeness of beatitude, however faint, a false
%   beatitude has, pre-exists wholly in the divine beatitude.
ratio(st(i, 26, 4), ad(1),
      [ quidquid_similitudinis_praeexistit - prop(a, likeness_of_beatitude, pre_existing_in_the_divine_beatitude) ],
      prop(a, likeness_of_beatitude, pre_existing_in_the_divine_beatitude)).
%   Ad 2: the goods that are in bodily things bodily are in God
%   spiritually, after His mode.
ratio(st(i, 26, 4), ad(2),
      [ in_deo_spiritualiter - prop(a, good_in_bodily_things, in_god_spiritually) ],
      prop(a, good_in_bodily_things, in_god_spiritually)).

%   Ad 1: a beatitude is false as it falls short of the ratio of true
%   beatitude, and so it is not in God.
solutio(st(i, 26, 4), 1, distinguo(non_complectitur_falsas, sensus(quantum_ad_defectum_a_ratione_verae_beatitudinis), sensus(quantum_ad_similitudinem_beatitudinis))).
solutio(st(i, 26, 4), 2, distinguo(non_complectitur_corporales, sensus(corporaliter), sensus(spiritualiter_secundum_modum_suum))).

st_cite(beatitudines_falsae, 'sunt enim quaedam beatitudines falsae', 'there are some false beatitudes').
st_cite(in_deo_nihil_falsum, 'sed in Deo nihil potest esse falsum', 'but nothing false can be in God').
st_cite(non_complectitur_falsas, 'ergo divina beatitudo non complectitur omnem beatitudinem', 'therefore the divine beatitude does not include all beatitudes').
st_cite(in_rebus_corporalibus, 'quaedam beatitudo, secundum quosdam, consistit in rebus corporalibus, sicut in voluptatibus, divitiis, et huiusmodi', 'a certain beatitude, according to some, consists in things corporeal; as in pleasure, riches, and such like').
st_cite(deus_incorporeus, 'quae quidem Deo convenire non possunt, cum sit incorporeus', 'now none of these have to do with God, since He is incorporeal').
st_cite(non_complectitur_corporales, 'ergo beatitudo eius non complectitur omnem beatitudinem', 'therefore His beatitude does not include all beatitudes').
st_cite(beatitudo_perfectio, 'beatitudo est perfectio quaedam', 'beatitude is a certain perfection').
st_cite(perfectio_divina_complectitur, 'divina autem perfectio complectitur omnem perfectionem, ut supra ostensum est', 'but the divine perfection embraces all other perfection, as was shown above').
st_cite(ergo_omnem_beatitudinem, 'ergo divina beatitudo complectitur omnem beatitudinem', 'therefore the divine beatitude embraces all other beatitudes').
st_cite(totum_eminentius_praeexistit, 'quidquid est desiderabile in quacumque beatitudine, vel vera vel falsa, totum eminentius in divina beatitudine praeexistit', 'whatever is desirable in whatsoever beatitude, whether true or false, pre-exists wholly and in a more eminent degree in the divine beatitude').
st_cite(de_contemplativa_activa_terrena, 'de contemplativa enim felicitate, habet continuam et certissimam contemplationem sui et omnium aliorum, de activa vero, gubernationem totius universi; de terrena vero felicitate habet gaudium de se et de omnibus aliis, pro delectatione, pro divitiis, habet omnimodam sufficientiam, pro potestate, omnipotentiam, pro dignitate, omnium regimen, pro fama vero, admirationem totius creaturae', 'as to contemplative happiness, God possesses a continual and most certain contemplation of Himself and of all things else; and as to that which is active, He has the governance of the whole universe; as to earthly happiness, He has joy in Himself and all things else for delight; instead of riches He has that complete self-sufficiency, which is promised by riches; in place of power, He has omnipotence; for dignities, the government of all things; and in place of fame, He possesses the admiration of all creatures').
st_cite(quidquid_similitudinis_praeexistit, 'beatitudo aliqua secundum hoc est falsa, secundum quod deficit a ratione verae beatitudinis, et sic non est in Deo; sed quidquid habet de similitudine, quantumcumque tenui, beatitudinis, totum praeexistit in divina beatitudine', 'a particular kind of beatitude is false according as it falls short of the idea of true beatitude; and thus it is not in God; but whatever it has of likeness, howsoever slight, of beatitude, the whole of it pre-exists in the divine beatitude').
st_cite(in_deo_spiritualiter, 'bona quae sunt in corporalibus corporaliter, in Deo sunt spiritualiter, secundum modum suum', 'the good that exists in things corporeal in a corporeal manner, is also in God, but in a spiritual manner').
