/*  summa/prima_pars/q015.pl -- I q.15, De ideis: the arguments of the
    three articles.

    "Necesse est quod in mente divina sit forma, ad similitudinem cuius
    mundus est factus" (a.1).  God acts through His intellect, not by
    chance, and so has ideas; the idea in God is nothing else than His
    essence, as the likeness of all things.  There are many ideas
    (a.2), as God knows His essence as imitable by each creature (q.14
    a.6): many as understood by Him, not as species by which He
    understands, so that they are no real plurality in God.  As ratio
    the idea extends to all that God knows by its proper ratio, as
    exemplar to all He makes at some time (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum ideae sint.

conclusio(st(i, 15, 1), prop(a, god, having_ideas)).

ratio(st(i, 15, 1), obj(1),
      [ non_secundum_ideam - prop(e, god, knowing_things_by_an_idea),
        ideae_ad_cognoscendum - if(prop(e, god, knowing_things_by_an_idea), prop(e, god, having_ideas)) ],
      prop(e, god, having_ideas)).
ratio(st(i, 15, 1), obj(2),
      [ seipsum_non_per_ideam - prop(e, god, knowing_himself_by_an_idea),
        sicut_se_ita_alia - if(prop(e, god, knowing_himself_by_an_idea), prop(e, god, having_ideas)) ],
      prop(e, god, having_ideas)).
ratio(st(i, 15, 1), obj(3),
      [ essentia_sufficiens - prop(a, quidditas_dei, sufficient_principle_of_knowing_and_operating),
        non_necesse_ideas - if(prop(a, quidditas_dei, sufficient_principle_of_knowing_and_operating), prop(e, god, having_ideas)) ],
      prop(e, god, having_ideas)).
ratio(st(i, 15, 1), sed_contra,
      [ tanta_vis_in_ideis - prop(a, god, having_ideas) ],
      prop(a, god, having_ideas)).
%   In all that is not made by chance the form is the end of the making,
%   and the agent acts for the form only as its likeness is in him; in
%   agents by intellect, in his mind.  The world is not made by chance
%   but by God acting through His intellect; so there is in the divine
%   mind a form in whose likeness the world is made.
ratio(st(i, 15, 1), respondeo,
      [ mundus_non_casu - prop(a, god, acting_through_intellect),
        forma_in_mente_agentis - prop(a, acting_through_intellect, having_ideas) ],
      prop(a, god, having_ideas)).
%   Ad 2: the essence of God is the operative principle of other things,
%   not of Himself; so it has the nature of an idea as compared to them.
ratio(st(i, 15, 1), ad(2),
      [ principium_operativum_aliorum - prop(a, quidditas_dei, operative_principle_of_other_things),
        subintellecta - prop(a, operative_principle_of_other_things, having_the_ratio_of_an_idea) ],
      prop(a, quidditas_dei, having_the_ratio_of_an_idea)).
%   Ad 3: God by His essence is the likeness of all things, so the idea
%   in God is nothing else than His essence.
ratio(st(i, 15, 1), ad(3),
      [ similitudo_omnium - prop(a, quidditas_dei, likeness_of_all_things),
        idea_est_essentia_dei - prop(a, likeness_of_all_things, having_the_ratio_of_an_idea) ],
      prop(a, quidditas_dei, having_the_ratio_of_an_idea)).

%   Ad 1: God does not understand things by an idea existing outside
%   Himself, as Plato held; by an idea in His intellect He does.
solutio(st(i, 15, 1), 1, distinguo(non_secundum_ideam, sensus(idea_extra_se_existens), sensus(idea_in_intellectu))).
solutio(st(i, 15, 1), 2, nego(sicut_se_ita_alia)).
solutio(st(i, 15, 1), 3, nego(non_necesse_ideas)).

st_cite(non_secundum_ideam, 'Dionysius, VII cap. de Div. Nom.: Deus non cognoscit res secundum ideam',
        'Dionysius says (Div. Nom. vii) that God does not know things by ideas').
st_cite(ideae_ad_cognoscendum, 'ideae non ponuntur ad aliud, nisi ut per eas cognoscantur res; ergo ideae non sunt',
        'ideas are posited for nothing else except that things may be known through them; therefore there are no ideas').
st_cite(seipsum_non_per_ideam, 'Deus in seipso cognoscit omnia; sed seipsum non cognoscit per ideam', 'God knows all things in Himself; but He does not know Himself through an idea').
st_cite(sicut_se_ita_alia, 'ergo nec alia', 'neither therefore other things').
st_cite(essentia_sufficiens, 'essentia divina est sufficiens principium cognoscendi et operandi omnia', 'the divine essence is a sufficient principle of knowing and making all things').
st_cite(non_necesse_ideas, 'idea ponitur ut principium cognoscendi et operandi; non ergo necesse est ponere ideas',
        'an idea is posited as the principle of knowing and making; it is not then necessary to posit ideas').
st_cite(tanta_vis_in_ideis, 'Augustinus, in libro Octoginta trium Quaest.: tanta vis in ideis constituitur, ut, nisi his intellectis, sapiens esse nemo possit',
        'Augustine says (Qq. 83): such is the power inherent in ideas, that no one can be wise unless they are understood').
st_cite(mundus_non_casu, 'mundus non est casu factus, sed est factus a Deo per intellectum agente', 'the world was not made by chance, but by God acting by His intellect').
st_cite(forma_in_mente_agentis, 'agens non ageret propter formam, nisi inquantum similitudo formae est in ipso; in agentibus per intellectum praeexistit secundum esse intelligibile; necesse est quod in mente divina sit forma, ad similitudinem cuius mundus est factus',
        'an agent does not act on account of the form except as the likeness of the form is in him; in agents by intellect it pre-exists intelligibly; so there must exist in the divine mind a form to the likeness of which the world was made').
st_cite(principium_operativum_aliorum, 'essentia sua est principium operativum aliorum, non autem sui ipsius; et ideo habet rationem ideae secundum quod ad alia comparatur',
        'His essence is the operative principle of all things except Himself; and so it has the nature of an idea with respect to other things').
st_cite(similitudo_omnium, 'Deus secundum essentiam suam est similitudo omnium rerum', 'God is the likeness of all things according to His essence').
st_cite(idea_est_essentia_dei, 'idea in Deo nihil est aliud quam Dei essentia', 'an idea in God is nothing else than His essence').

%   ================================================================
%   a.2  Utrum sint plures ideae.

conclusio(st(i, 15, 2), prop(a, god, having_many_ideas)).

ratio(st(i, 15, 2), obj(1),
      [ idea_est_essentia - prop(a, idea_in_god, the_substance_of_god),
        essentia_una_tantum - prop(a, the_substance_of_god, one_only),
        ergo_idea_una - if(prop(a, idea_in_god, one_only), prop(e, god, having_many_ideas)) ],
      prop(e, god, having_many_ideas)).
ratio(st(i, 15, 2), obj(2),
      [ sicut_ars_et_sapientia - if(prop(e, god, having_many_arts), prop(e, god, having_many_ideas)),
        non_plures_artes - prop(e, god, having_many_arts) ],
      prop(e, god, having_many_ideas)).
ratio(st(i, 15, 2), obj(3),
      [ temporale_causa_aeterni - if(prop(a, god, having_many_ideas), prop(i, creature, cause_of_something_eternal)),
        subintellecta - prop(e, creature, cause_of_something_eternal) ],
      prop(e, god, having_many_ideas)).
ratio(st(i, 15, 2), obj(4),
      [ respectus_reales - if(prop(a, god, having_many_ideas), prop(a, god, having_real_plurality_besides_the_persons)),
        contra_damascenum - prop(e, god, having_real_plurality_besides_the_persons) ],
      prop(e, god, having_many_ideas)).
ratio(st(i, 15, 2), sed_contra,
      [ ideae_principales_formae - prop(a, god, having_many_ideas) ],
      prop(a, god, having_many_ideas)).
%   The order of the universe is intended by God for itself, so He has
%   the idea of it; and the idea of a whole cannot be had without the
%   proper ideas of its parts.  And so: God knows His essence as
%   imitable by each creature (q.14 a.6), and so as the proper idea of
%   each; these are many ideas.
ratio(st(i, 15, 2), respondeo(1),
      [ ordo_universi_intentus - prop(a, god, intending_the_order_of_the_universe),
        ratio_totius - prop(a, intending_the_order_of_the_universe, having_proper_ideas_of_all_parts),
        plures_rationes - prop(a, having_proper_ideas_of_all_parts, having_many_ideas) ],
      prop(a, god, having_many_ideas)).
ratio(st(i, 15, 2), respondeo(2),
      [ supra(st(i, 14, 6)) - prop(a, god, knowing_things_with_proper_knowledge),
        ut_imitabilem_a_tali_creatura - prop(a, knowing_things_with_proper_knowledge, having_many_ideas) ],
      prop(a, god, having_many_ideas)).
ratio(st(i, 15, 2), ad(1),
      [ supra(st(i, 14, 6)) - prop(a, god, knowing_things_with_proper_knowledge),
        ut_imitabilem_a_tali_creatura - prop(a, knowing_things_with_proper_knowledge, having_many_ideas) ],
      prop(a, god, having_many_ideas)).
ratio(st(i, 15, 2), ad(2),
      [ supra(st(i, 14, 6)) - prop(a, god, knowing_things_with_proper_knowledge),
        ut_imitabilem_a_tali_creatura - prop(a, knowing_things_with_proper_knowledge, having_many_ideas) ],
      prop(a, god, having_many_ideas)).
%   Ad 3: the relations multiplying the ideas are caused not by things
%   but by the divine intellect, comparing its essence to things.
ratio(st(i, 15, 2), ad(3),
      [ respectus_ab_intellectu - prop(a, relation_multiplying_ideas, caused_by_the_divine_intellect) ],
      prop(a, relation_multiplying_ideas, caused_by_the_divine_intellect)).
%   Ad 4: they are in God, but not real relations, as those by which the
%   Persons are distinguished: relations understood by God.
ratio(st(i, 15, 2), ad(4),
      [ respectus_intellecti - prop(a, relation_multiplying_ideas, in_god_as_understood_by_him),
        subintellecta - prop(e, in_god_as_understood_by_him, real_relation) ],
      prop(e, relation_multiplying_ideas, real_relation)).

%   Ad 1: the idea is the divine essence, but "idea" names it, not as it
%   is the essence, but as it is the likeness or ratio of this or that
%   thing; so one essence does not make one idea.
solutio(st(i, 15, 2), 1, distinguo(ergo_idea_una, sensus(inquantum_est_essentia), sensus(inquantum_similitudo_rei))).
%   Ad 2: wisdom and art are signified as that by which God understands,
%   the idea as that which He understands.
solutio(st(i, 15, 2), 2, distinguo(sicut_ars_et_sapientia, sensus(ut_quo_intelligit), sensus(ut_quod_intelligit))).
solutio(st(i, 15, 2), 3, nego(temporale_causa_aeterni)).
solutio(st(i, 15, 2), 4, nego(respectus_reales)).

st_cite(idea_est_essentia, 'idea in Deo est eius essentia', 'an idea in God is His essence').
st_cite(ergo_idea_una, 'ergo et idea est una', 'therefore there is only one idea').
st_cite(essentia_una_tantum, 'essentia Dei est una tantum', 'God\'s essence is one only').
st_cite(sicut_ars_et_sapientia, 'sicut idea est principium cognoscendi et operandi, ita ars et sapientia; sed in Deo non sunt plures artes et sapientiae; ergo nec plures ideae',
        'as the idea is the principle of knowing and making, so are art and wisdom; but in God there are not several arts or wisdoms; therefore in Him there is no plurality of ideas').
st_cite(non_plures_artes, 'in Deo non sunt plures artes et sapientiae', 'in God there are not several arts or wisdoms').
st_cite(temporale_causa_aeterni, 'si ideae multiplicantur secundum respectus ad diversas creaturas: pluralitas idearum est ab aeterno; creaturae autem sunt temporales; ergo temporale erit causa aeterni',
        'if the ideas are multiplied according to their relations to different creatures: the plurality of ideas is eternal; but creatures are temporal; so the temporal would be the cause of the eternal').
st_cite(respectus_reales, 'si respectus isti realiter sunt in Deo, sequitur quod alia pluralitas realis sit in Deo quam pluralitas personarum',
        'if these relations are really in God, it follows that there is in God a real plurality other than the plurality of Persons').
st_cite(contra_damascenum, 'Damascenus: in divinis omnia unum sunt, praeter ingenerationem, generationem et processionem',
        'Damascene says: in God all things are one, except ingenerability, generation and procession').
st_cite(ideae_principales_formae, 'Augustinus, in libro Octoginta trium Quaest.: ideae sunt principales quaedam formae vel rationes rerum stabiles atque incommutabiles, quae divina intelligentia continentur; secundum eas formari dicitur omne quod oriri et interire potest',
        'Augustine says (Qq. 83): ideas are certain principal forms, or permanent and immutable types of things, contained in the divine intelligence; according to them everything is said to be formed that can rise or perish').
st_cite(ordo_universi_intentus, 'ordo universi est proprie a Deo intentus, et non per accidens proveniens secundum successionem agentium',
        'the order of the universe is properly intended by God, and is not the accidental result of a succession of agents').
st_cite(ratio_totius, 'ratio alicuius totius haberi non potest, nisi habeantur propriae rationes eorum ex quibus totum constituitur',
        'the idea of any whole cannot be had unless the particular ideas are had of those parts of which the whole is made').
st_cite(plures_rationes, 'oportet quod in mente divina sint propriae rationes omnium rerum; unde sequitur quod in mente divina sint plures ideae',
        'there must be in the divine mind the proper ideas of all things; hence it follows that in the divine mind there are many ideas').
st_cite(ut_imitabilem_a_tali_creatura, 'inquantum Deus cognoscit suam essentiam ut sic imitabilem a tali creatura, cognoscit eam ut propriam rationem et ideam huius creaturae; et sic Deus intelligit plures rationes proprias plurium rerum, quae sunt plures ideae',
        'inasmuch as God knows His essence as capable of such imitation by any creature, He knows it as the particular type and idea of that creature; and so God understands many particular types of things, and these are many ideas').
st_cite(respectus_ab_intellectu, 'respectus quibus multiplicantur ideae, non causantur a rebus, sed ab intellectu divino, comparante essentiam suam ad res',
        'the relations by which the ideas are multiplied are caused not by things, but by the divine intellect comparing its own essence with things').
st_cite(respectus_intellecti, 'respectus multiplicantes ideas non sunt in rebus creatis, sed in Deo; non tamen sunt reales respectus, sicut illi quibus distinguuntur personae, sed respectus intellecti a Deo',
        'the relations multiplying the ideas are not in created things, but in God; yet they are not real relations, such as those whereby the Persons are distinguished, but relations understood by God').

%   ================================================================
%   a.3  Utrum omnium quae cognoscit Deus, sint ideae.

conclusio(st(i, 15, 3), prop(a, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
conclusio(st(i, 15, 3), prop(a, made_by_god_at_some_time, having_an_exemplar_in_god)).

ratio(st(i, 15, 3), obj(1),
      [ mali_non_idea - prop(e, evil, having_an_idea_in_god),
        mala_cognoscuntur - prop(a, evil, known_by_god_by_its_proper_ratio) ],
      prop(o, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
ratio(st(i, 15, 3), obj(2),
      [ exemplaria_voluntates - prop(e, never_made_by_god, having_an_idea_in_god),
        ex(st(i, 14, 9)) - prop(a, never_made_by_god, known_by_god_by_its_proper_ratio) ],
      prop(o, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
ratio(st(i, 15, 3), obj(3),
      [ materia_sine_idea - prop(e, prime_matter, having_an_idea_in_god),
        cognoscit_materiam - prop(a, prime_matter, known_by_god_by_its_proper_ratio) ],
      prop(o, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
ratio(st(i, 15, 3), obj(4),
      [ secundum_platonem - prop(e, genus_singular_or_accident, having_an_idea_in_god),
        scit_genera_et_singularia - prop(a, genus_singular_or_accident, known_by_god_by_its_proper_ratio) ],
      prop(o, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
%   The minor as stated ("omnium quae cognoscit, Deus habet proprias
%   rationes") holds of what He knows by its proper ratio (ad 1); so
%   encoded.
ratio(st(i, 15, 3), sed_contra,
      [ omnium_proprias_rationes - prop(a, known_by_god_by_its_proper_ratio, known_through_its_ratio_in_god),
        ideae_sunt_rationes - prop(a, known_through_its_ratio_in_god, having_an_idea_in_god) ],
      prop(a, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
%   As a principle of knowledge the idea is properly a ratio, and
%   extends to all that God knows by its proper ratio, even what is made
%   at no time.  As a principle of making it is an exemplar, belonging
%   to practical knowledge (q.14 a.16), and extends to all that God
%   makes at some time.
ratio(st(i, 15, 3), respondeo(1),
      [ ut_principium_cognoscitivum - prop(a, known_by_god_by_its_proper_ratio, known_through_its_ratio_in_god),
        ideae_sunt_rationes - prop(a, known_through_its_ratio_in_god, having_an_idea_in_god) ],
      prop(a, known_by_god_by_its_proper_ratio, having_an_idea_in_god)).
ratio(st(i, 15, 3), respondeo(2),
      [ ex(st(i, 14, 16)) - prop(a, made_by_god_at_some_time, made_by_gods_practical_knowledge),
        ut_exemplar - prop(a, made_by_gods_practical_knowledge, having_an_exemplar_in_god) ],
      prop(a, made_by_god_at_some_time, having_an_exemplar_in_god)).

%   Ad 1: evil is known by God, not by its proper ratio, but by the
%   ratio of the good; so it has no idea in God.
solutio(st(i, 15, 3), 1, distinguo(mala_cognoscuntur, sensus(per_rationem_boni), sensus(per_propriam_rationem))).
%   Ad 2: of what never is, God has practical knowledge only virtually;
%   so of it there is an idea as ratio, not as exemplar.
solutio(st(i, 15, 3), 2, distinguo(exemplaria_voluntates, sensus(idea_ut_exemplar), sensus(idea_ut_ratio))).
%   Ad 3: matter, created by God but not without form, has an idea in
%   God, but not other than the idea of the composite.
solutio(st(i, 15, 3), 3, distinguo(materia_sine_idea, sensus(idea_distincta_a_composito), sensus(idea_compositi))).
%   Ad 4: genera and inseparable accidents have no exemplar other than
%   that of the species; but supervening accidents have their own, and
%   individuals too, as providence extends to singulars.
solutio(st(i, 15, 3), 4, distinguo(secundum_platonem, sensus(secundum_positionem_platonis), sensus(secundum_providentiam_divinam))).

st_cite(mali_non_idea, 'mali idea non est in Deo, quia sequeretur malum esse in Deo', 'the idea of evil is not in God; since it would follow that evil was in God').
st_cite(mala_cognoscuntur, 'sed mala cognoscuntur a Deo', 'but evil things are known by God').
st_cite(exemplaria_voluntates, 'Dionysius, V cap. de Div. Nom.: exemplaria sunt divinae voluntates, determinativae et effectivae rerum; horum quae nec sunt nec erunt nec fuerunt non sunt ideae',
        'Dionysius says (Div. Nom. v) that exemplars are divine wills, determining and effecting things; of what neither is, nor will be, nor has been there are no ideas').
st_cite(materia_sine_idea, 'materia prima non potest habere ideam, cum nullam habeat formam', 'primary matter can have no idea, since it has no form').
st_cite(cognoscit_materiam, 'Deus cognoscit materiam primam', 'God knows primary matter').
st_cite(secundum_platonem, 'horum non sunt ideae, secundum positionem Platonis, qui primus ideas introduxit', 'of these there are no ideas, according to Plato\'s teaching, who first taught ideas').
st_cite(scit_genera_et_singularia, 'Deus scit non solum species, sed etiam genera et singularia et accidentia', 'God knows not only species, but also genera, singulars and accidents').
st_cite(omnium_proprias_rationes, 'omnium quae cognoscit, Deus habet proprias rationes', 'God has the proper types of all things that He knows').
st_cite(ideae_sunt_rationes, 'ideae sunt rationes in mente divina existentes', 'ideas are types existing in the divine mind').
st_cite(ut_principium_cognoscitivum, 'secundum quod principium cognoscitivum est, proprie dicitur ratio, et se habet ad omnia quae a Deo cognoscuntur secundum propriam rationem, etiam si nullo tempore fiant',
        'as a principle of knowledge it is properly called a type, and extends to all things known by God according to their proper type, even if they never come to be in time').
st_cite(ut_exemplar, 'secundum quod est principium factionis rerum, exemplar dici potest, et ad practicam cognitionem pertinet; et se habet ad omnia quae a Deo fiunt secundum aliquod tempus',
        'as it is the principle of the making of things, it may be called an exemplar, and belongs to practical knowledge; and so it extends to all things made by God in any period of time').
