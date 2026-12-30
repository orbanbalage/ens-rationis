/*  summa/prima_pars/q013.pl -- I q.13, De nominibus Dei: the arguments
    of the twelve articles.

    "Secundum igitur quod aliquid a nobis intellectu cognosci potest, sic
    a nobis potest nominari" (a.1).  We know God from creatures (q.12
    a.12), and so name Him from them: the absolute and affirmative names
    signify His substance, imperfectly (a.2), and the names of
    perfections are said of Him properly as to the thing signified, not
    as to the mode of signifying (a.3); they are not synonyms (a.4), and
    are said of God and creatures analogically (a.5), first of God
    (a.6).  aa.7-12 treat relative names, the names "Deus" and "Qui
    est", and affirmative propositions about God.  The names "Deus",
    "Qui est" and "bonum" are singular terms, like the dictum
    `deum_esse` of q.2.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum aliquod nomen Deo conveniat.

conclusio(st(i, 13, 1), prop(a, god, nameable_by_us)).

ratio(st(i, 13, 1), obj(1),
      [ neque_nomen_eius - prop(e, god, nameable_by_us) ],
      prop(e, god, nameable_by_us)).
ratio(st(i, 13, 1), obj(2),
      [ abstractum_vel_concretum - prop(a, nameable_by_us, signified_in_abstract_or_concrete),
        neutrum_deo - prop(e, god, signified_in_abstract_or_concrete) ],
      prop(e, god, nameable_by_us)).
ratio(st(i, 13, 1), obj(3),
      [ partes_orationis - prop(a, nameable_by_us, signified_with_quality_time_or_demonstration),
        nihil_horum_deo - prop(e, god, signified_with_quality_time_or_demonstration) ],
      prop(e, god, nameable_by_us)).
ratio(st(i, 13, 1), sed_contra,
      [ omnipotens_nomen_eius - prop(a, god, nameable_by_us) ],
      prop(a, god, nameable_by_us)).
%   Words are signs of ideas, and ideas likenesses of things; so a thing
%   can be named by us as far as it can be known by our intellect.  God
%   is known from creatures (q.12 a.12), as their principle, by way of
%   excellence and remotion; so He can be named from them, though not
%   by a name expressing His essence as it is.
ratio(st(i, 13, 1), respondeo,
      [ ex(st(i, 12, 12)) - prop(a, god, known_from_sensible_effects),
        voces_signa_intellectuum - prop(a, known_from_sensible_effects, nameable_by_us) ],
      prop(a, god, nameable_by_us)).

%   Ad 1: God is said to have no name, or to be above being named,
%   because His essence is above all we understand of Him and signify.
solutio(st(i, 13, 1), 1, distinguo(neque_nomen_eius, sensus(nomen_exprimens_essentiam), sensus(nomen_ex_creaturis))).
%   Ad 2: concrete names are said of God for His subsistence, abstract
%   ones for His simplicity; both fall short of His mode of being.
solutio(st(i, 13, 1), 2, distinguo(neutrum_deo, sensus(quantum_ad_modum_significandi), sensus(quantum_ad_rem_significatam))).
solutio(st(i, 13, 1), 3, distinguo(nihil_horum_deo, sensus(ut_sunt_in_creaturis), sensus(ut_significant_in_deo))).

st_cite(neque_nomen_eius, 'Dionysius, I de Div. Nom.: neque nomen eius est, neque opinio; Prov. XXX: quod nomen eius, si nosti?',
        'Dionysius (Div. Nom. i): of Him there is neither name, nor can one be found of Him; Prov. 30:4: what is His name, if thou knowest?').
st_cite(abstractum_vel_concretum, 'omne nomen aut dicitur in abstracto, aut in concreto', 'every name is either abstract or concrete').
st_cite(neutrum_deo, 'nomina in concreto non competunt Deo, cum simplex sit; neque nomina in abstracto, quia non significant aliquid perfectum subsistens',
        'concrete names do not belong to God, since He is simple; nor abstract names, for they do not signify any perfect subsisting thing').
st_cite(partes_orationis, 'nomina significant substantiam cum qualitate; verba et participia cum tempore; pronomina cum demonstratione vel relatione',
        'nouns signify substance with quality; verbs and participles signify with time; pronouns, with demonstration or relation').
st_cite(nihil_horum_deo, 'quorum nihil competit Deo, quia sine qualitate est et sine omni accidente, et sine tempore; et sentiri non potest',
        'none of these belongs to God, for He has no quality, nor accident, nor time; and He cannot be felt, so as to be pointed out').
st_cite(omnipotens_nomen_eius, 'Exod. XV: dominus quasi vir pugnator, omnipotens nomen eius',
        'Ex. 15:3: the Lord is a man of war, Almighty is His name').
st_cite(voces_signa_intellectuum, 'voces sunt signa intellectuum, et intellectus sunt rerum similitudines; secundum quod aliquid a nobis intellectu cognosci potest, sic a nobis potest nominari',
        'words are signs of ideas, and ideas the similitudes of things; so a thing can be named by us according as it can be known by our intellect').

%   ================================================================
%   a.2  Utrum aliquod nomen dicatur de Deo substantialiter.

conclusio(st(i, 13, 2), prop(a, absolute_affirmative_name, signifying_the_divine_substance)).

ratio(st(i, 13, 2), obj(1),
      [ damascenus_non_quid_est - prop(e, absolute_affirmative_name, signifying_the_divine_substance) ],
      prop(e, absolute_affirmative_name, signifying_the_divine_substance)).
ratio(st(i, 13, 2), obj(2),
      [ secundum_processus - prop(a, absolute_affirmative_name, signifying_a_procession_of_god),
        processus_non_essentia - prop(e, signifying_a_procession_of_god, signifying_the_divine_substance) ],
      prop(e, absolute_affirmative_name, signifying_the_divine_substance)).
ratio(st(i, 13, 2), obj(3),
      [ nominatur_ut_intelligitur - if(prop(e, quidditas_dei, knowable_by_natural_reason),
                                      prop(e, absolute_affirmative_name, signifying_the_divine_substance)),
        supra(st(i, 12, 12)) - prop(e, quidditas_dei, knowable_by_natural_reason) ],
      prop(e, absolute_affirmative_name, signifying_the_divine_substance)).
ratio(st(i, 13, 2), sed_contra,
      [ deo_hoc_est_esse - prop(a, absolute_affirmative_name, signifying_the_divine_substance) ],
      prop(a, absolute_affirmative_name, signifying_the_divine_substance)).
%   Negative names and names of relation to creatures do not signify
%   the substance.  The absolute and affirmative names are not said
%   only to remove something from God, nor only as He is the cause of
%   goodness in things: they signify God as our intellect knows Him from
%   creatures, which represent Him, though imperfectly.
ratio(st(i, 13, 2), respondeo,
      [ significant_ut_cognoscitur - prop(a, absolute_affirmative_name, signifying_god_as_creatures_represent_him),
        creaturae_repraesentant - prop(a, signifying_god_as_creatures_represent_him, signifying_the_divine_substance) ],
      prop(a, absolute_affirmative_name, signifying_the_divine_substance)).
%   Ad 3: we know the essence of God as it is represented in the
%   perfections of creatures, and so the names signify it.
ratio(st(i, 13, 2), ad(3),
      [ significant_ut_cognoscitur - prop(a, absolute_affirmative_name, signifying_god_as_creatures_represent_him),
        creaturae_repraesentant - prop(a, signifying_god_as_creatures_represent_him, signifying_the_divine_substance) ],
      prop(a, absolute_affirmative_name, signifying_the_divine_substance)).

%   Ad 1: no name expresses perfectly what God is, but each signifies
%   Him imperfectly, as creatures represent Him imperfectly.
solutio(st(i, 13, 2), 1, distinguo(damascenus_non_quid_est, sensus(significans_perfecte), sensus(significans_imperfecte))).
%   Ad 2: the name is imposed from the processions, but not to signify
%   them; as "lapis" is imposed from hurting the foot.
solutio(st(i, 13, 2), 2, distinguo(secundum_processus, sensus(a_quo_imponitur), sensus(ad_quod_significandum_imponitur))).
solutio(st(i, 13, 2), 3, nego(nominatur_ut_intelligitur)).

st_cite(damascenus_non_quid_est, 'Damascenus: singulum eorum quae de Deo dicuntur, non quid est secundum substantiam significat, sed quid non est, aut habitudinem quandam',
        'Damascene: each name said of God signifies not what He is in substance, but what He is not, or some relation').
st_cite(secundum_processus, 'Dionysius, I de Div. Nom.: nomina in divinam laudem secundum processus ipsius Dei distinguuntur',
        'Dionysius (Div. Nom. i): the names in praise of God are distinguished according to His processions').
st_cite(processus_non_essentia, 'quod significat processum alicuius rei, nihil significat ad eius essentiam pertinens',
        'what signifies the procession of a thing signifies nothing belonging to its essence').
st_cite(nominatur_ut_intelligitur, 'secundum hoc nominatur aliquid a nobis, secundum quod intelligitur; non intelligitur Deus a nobis in hac vita secundum suam substantiam',
        'a thing is named by us as we understand it; but God is not understood by us in this life in His substance').
st_cite(deo_hoc_est_esse, 'Augustinus, VI de Trin.: Deo hoc est esse, quod fortem esse vel sapientem esse; quo eius substantia significatur',
        'Augustine (De Trin. vi): for God to be is to be strong or wise; by these His substance is signified').
st_cite(significant_ut_cognoscitur, 'nomina absolute et affirmative dicta significant Deum secundum quod intellectus noster cognoscit eum ex creaturis',
        'the absolute and affirmative names signify God as our intellect knows Him from creatures').
st_cite(creaturae_repraesentant, 'quaelibet creatura intantum eum repraesentat et est ei similis, inquantum perfectionem aliquam habet; unde significant substantiam divinam, sed deficiunt a repraesentatione ipsius',
        'every creature represents God and is like Him so far as it has some perfection; so these names signify the divine substance, but fall short of representing Him').

%   ================================================================
%   a.3  Utrum aliquod nomen dicatur de Deo proprie.

conclusio(st(i, 13, 3), prop(a, pure_perfection_name, said_properly_of_god)).
conclusio(st(i, 13, 3), prop(i, name_said_of_god, said_properly_of_god)).

ratio(st(i, 13, 3), obj(1),
      [ a_creaturis_accepta - prop(a, name_said_of_god, taken_from_creatures),
        nomina_creaturarum_metaphorice - prop(a, taken_from_creatures, said_metaphorically_of_god),
        subintellecta - prop(e, said_metaphorically_of_god, said_properly_of_god) ],
      prop(e, name_said_of_god, said_properly_of_god)).
ratio(st(i, 13, 3), obj(2),
      [ verius_removetur - prop(e, more_truly_denied_than_affirmed, said_properly_of_god),
        dionysius_removentur - prop(a, name_said_of_god, more_truly_denied_than_affirmed) ],
      prop(e, name_said_of_god, said_properly_of_god)).
ratio(st(i, 13, 3), obj(3),
      [ nomina_corporum - prop(a, implying_bodily_conditions, said_metaphorically_of_god),
        implicant_conditiones - prop(a, name_said_of_god, implying_bodily_conditions),
        subintellecta - prop(e, said_metaphorically_of_god, said_properly_of_god) ],
      prop(e, name_said_of_god, said_properly_of_god)).
ratio(st(i, 13, 3), sed_contra,
      [ ambrosius_proprietatem - prop(i, name_said_of_god, said_properly_of_god) ],
      prop(i, name_said_of_god, said_properly_of_god)).
%   In the names we give God there is the perfection signified, and the
%   mode of signifying.  As to what they signify, these names belong
%   properly to God, and more properly than to creatures; as to the
%   mode, they are not properly said of God.
ratio(st(i, 13, 3), respondeo,
      [ quantum_ad_significatum - prop(a, pure_perfection_name, said_properly_of_god),
        ens_bonum_vivens - prop(a, pure_perfection_name, name_said_of_god) ],
      prop(i, name_said_of_god, said_properly_of_god)).

%   Ad 1: names whose meaning includes the imperfect mode of
%   participation ("lapis") are said of God only metaphorically; names
%   of perfections absolutely ("ens, bonum, vivens"), properly.
solutio(st(i, 13, 3), 1, distinguo(nomina_creaturarum_metaphorice, sensus(nomina_cum_modo_participandi), sensus(nomina_perfectionum_absolute))).
%   Ad 2: Dionysius denies them of God because what they signify does
%   not belong to Him in the way the name signifies, but more excellently.
solutio(st(i, 13, 3), 2, distinguo(dionysius_removentur, sensus(quantum_ad_modum_significandi), sensus(quantum_ad_rem_significatam))).
solutio(st(i, 13, 3), 3, distinguo(implicant_conditiones, sensus(quantum_ad_modum_significandi), sensus(in_ipso_significato))).

st_cite(a_creaturis_accepta, 'omnia nomina quae de Deo dicimus, sunt a creaturis accepta', 'all names which we apply to God are taken from creatures').
st_cite(nomina_creaturarum_metaphorice, 'nomina creaturarum metaphorice dicuntur de Deo, sicut cum dicitur Deus est lapis, vel leo',
        'the names of creatures are applied to God metaphorically, as when we say, God is a stone, or a lion').
st_cite(verius_removetur, 'nullum nomen proprie dicitur de aliquo, a quo verius removetur quam de eo praedicetur',
        'no name is applied properly to anything if it should be more truly withheld from it than given to it').
st_cite(dionysius_removentur, 'omnia huiusmodi nomina, bonus, sapiens, verius removentur a Deo quam de eo praedicentur (Dionysius, II Cael. Hier.)',
        'all such names as good, wise, are more truly withheld from God than given to Him (Dionysius, Cael. Hier. ii)').
st_cite(nomina_corporum, 'nomina corporum non dicuntur de Deo nisi metaphorice, cum sit incorporeus', 'corporeal names are applied to God only metaphorically, since He is incorporeal').
st_cite(implicant_conditiones, 'omnia huiusmodi nomina implicant quasdam corporales conditiones, significant enim cum tempore et cum compositione',
        'all such names imply some kind of corporeal condition, for they signify with time and composition').
st_cite(ambrosius_proprietatem, 'Ambrosius, II de fide: sunt quaedam nomina quae evidenter proprietatem divinitatis ostendunt',
        'Ambrose (De Fide ii): some names clearly show forth the property of the divinity').
st_cite(quantum_ad_significatum, 'quantum ad id quod significant huiusmodi nomina, proprie competunt Deo, et magis proprie quam ipsis creaturis',
        'as regards what these names signify, they belong properly to God, and more properly than to creatures').
st_cite(ens_bonum_vivens, 'quaedam nomina significant ipsas perfectiones absolute, ut ens, bonum, vivens', 'some names signify the perfections themselves absolutely, as being, good, living').

%   ================================================================
%   a.4  Utrum nomina dicta de Deo sint nomina synonyma.

conclusio(st(i, 13, 4), prop(e, absolute_affirmative_name, synonymous)).

ratio(st(i, 13, 4), obj(1),
      [ omnino_idem - prop(a, absolute_affirmative_name, signifying_altogether_the_same),
        synonyma_idem - prop(a, signifying_altogether_the_same, synonymous) ],
      prop(a, absolute_affirmative_name, synonymous)).
ratio(st(i, 13, 4), obj(2),
      [ res_una - prop(e, idea_of_a_divine_name, answered_by_something_in_the_thing),
        ratio_vana - if(prop(e, idea_of_a_divine_name, answered_by_something_in_the_thing),
                        prop(a, idea_of_a_divine_name, vain)) ],
      prop(a, idea_of_a_divine_name, vain)).
ratio(st(i, 13, 4), obj(3),
      [ magis_unum - if(prop(a, god, maximally_one), prop(e, god, one_in_reality_and_many_in_idea)),
        supra(st(i, 11, 4)) - prop(a, god, maximally_one),
        sequitur_synonyma - if(prop(e, god, one_in_reality_and_many_in_idea), prop(a, absolute_affirmative_name, synonymous)) ],
      prop(a, absolute_affirmative_name, synonymous)).
ratio(st(i, 13, 4), sed_contra,
      [ synonyma_nugationem - prop(e, absolute_affirmative_name, synonymous) ],
      prop(e, absolute_affirmative_name, synonymous)).
%   The idea a name signifies is the conception of the intellect; our
%   intellect, knowing God from creatures, forms conceptions answering
%   to the perfections that flow from Him; so these names signify one
%   thing under many and diverse ideas, and are not synonyms.
ratio(st(i, 13, 4), respondeo,
      [ rationes_diversae - prop(a, absolute_affirmative_name, signifying_one_thing_under_diverse_ideas),
        synonyma_una_ratione - prop(e, signifying_one_thing_under_diverse_ideas, synonymous) ],
      prop(e, absolute_affirmative_name, synonymous)).
%   Ad 2: the many ideas are not empty and vain, for to all of them
%   answers one simple thing, represented by them manifoldly.
ratio(st(i, 13, 4), ad(2),
      [ unum_simplex_respondet - prop(a, idea_of_a_divine_name, answered_by_something_in_the_thing),
        non_cassae - prop(e, answered_by_something_in_the_thing, vain) ],
      prop(e, idea_of_a_divine_name, vain)).
%   Ad 3: it belongs to the perfect unity of God that what is manifold
%   and divided in others is in Him simply and united; so He is one in
%   reality and many in idea.
ratio(st(i, 13, 4), ad(3),
      [ perfecta_unitas - prop(a, god, one_in_reality_and_many_in_idea) ],
      prop(a, god, one_in_reality_and_many_in_idea)).

%   Ad 1: synonyms signify one thing under one idea.
solutio(st(i, 13, 4), 1, distinguo(omnino_idem, sensus(idem_secundum_rem), sensus(idem_secundum_rationem))).
solutio(st(i, 13, 4), 2, nego(res_una)).
solutio(st(i, 13, 4), 3, nego(magis_unum)).

st_cite(omnino_idem, 'ista nomina dicta de Deo omnino idem significant in Deo, quia bonitas Dei est eius essentia, et similiter sapientia',
        'these names applied to God mean exactly the same thing in God, for the goodness of God is His essence, and likewise His wisdom').
st_cite(synonyma_idem, 'synonyma nomina dicuntur, quae omnino idem significant', 'synonymous names are those which mean exactly the same').
st_cite(res_una, 'istis rationibus multis, cum res sit una, non respondet aliquid in re', 'to these many ideas, the thing being one, nothing in the thing corresponds').
st_cite(ratio_vana, 'ratio cui non respondet aliquid in re, est vana', 'an idea to which nothing in the thing corresponds is empty').
st_cite(magis_unum, 'magis est unum quod est unum re et ratione, quam quod est unum re et multiplex ratione; Deus est maxime unus',
        'a thing one in reality and in idea is more one than what is one in reality and many in idea; and God is supremely one').
st_cite(sequitur_synonyma, 'si Deus non est unus re et multiplex ratione, nomina dicta de Deo non significant rationes diversas, et ita sunt synonyma',
        'if God is not one in reality and many in idea, the names said of God do not signify diverse ideas, and so are synonymous').
st_cite(synonyma_nugationem, 'omnia synonyma sibi invicem adiuncta nugationem adducunt; scriptum est autem: fortissime, magne, potens, dominus exercituum nomen tibi',
        'all synonyms united with each other are redundant; but it is written: most mighty, great, powerful, the Lord of hosts is Thy name (Jer. 32:18)').
st_cite(rationes_diversae, 'intellectus noster, cum cognoscat Deum ex creaturis, format conceptiones proportionatas perfectionibus procedentibus a Deo in creaturas; nomina significant unam rem secundum rationes multas et diversas',
        'our intellect, knowing God from creatures, forms conceptions proportioned to the perfections flowing from God to creatures; the names signify one thing under many and diverse ideas').
st_cite(synonyma_una_ratione, 'nomina synonyma dicuntur, quae significant unum secundum unam rationem', 'synonymous names signify one thing under one idea').
st_cite(unum_simplex_respondet, 'omnibus eis respondet unum quid simplex, per omnia huiusmodi multipliciter et imperfecte repraesentatum',
        'to all of them corresponds one simple thing, represented by them in a manifold and imperfect manner').
st_cite(non_cassae, 'rationes plures horum nominum non sunt cassae et vanae', 'the many ideas of these names are not empty and vain').
st_cite(perfecta_unitas, 'hoc ipsum ad perfectam Dei unitatem pertinet, quod ea quae sunt multipliciter et divisim in aliis, in ipso sunt simpliciter et unite; et ex hoc contingit quod est unus re et plures secundum rationem',
        'it belongs to the perfect unity of God that what is manifold and divided in others exists in Him simply and unitedly; hence He is one in reality and many in idea').

%   ================================================================
%   a.5  Utrum ea quae dicuntur de Deo et creaturis, univoce dicantur de
%        ipsis.

conclusio(st(i, 13, 5), prop(e, name_said_of_god_and_creatures, univocal)).
conclusio(st(i, 13, 5), prop(e, name_said_of_god_and_creatures, equivocal)).
conclusio(st(i, 13, 5), prop(a, name_said_of_god_and_creatures, analogous)).

ratio(st(i, 13, 5), obj(1),
      [ primum_agens_univocum - prop(a, god, univocal_agent),
        ab_agente_univoco - if(prop(a, god, univocal_agent), prop(a, name_said_of_god_and_creatures, univocal)) ],
      prop(a, name_said_of_god_and_creatures, univocal)).
ratio(st(i, 13, 5), obj(2),
      [ ad_imaginem_et_similitudinem - prop(a, name_said_of_god_and_creatures, founded_on_a_likeness),
        univoca_si_similitudo - prop(a, founded_on_a_likeness, univocal) ],
      prop(i, name_said_of_god_and_creatures, univocal)).
ratio(st(i, 13, 5), obj(3),
      [ mensura_homogenea_mensurato - prop(a, measure_of_all_esse, homogeneous_with_creatures),
        deus_prima_mensura - prop(a, god, measure_of_all_esse),
        homogeneum_univoce - if(prop(a, god, homogeneous_with_creatures), prop(i, name_said_of_god_and_creatures, univocal)) ],
      prop(i, name_said_of_god_and_creatures, univocal)).
%   The sed contra concludes "equivocally"; ad 4: it proves only "not
%   univocally".  The ratio states what it proves, conclusio_dicta what
%   it says.
conclusio_dicta(st(i, 13, 5), sed_contra, prop(a, name_said_of_god_and_creatures, equivocal), ad(4)).
ratio(st(i, 13, 5), sed_contra,
      [ non_eadem_ratione - prop(a, name_said_of_god_and_creatures, said_not_according_to_the_same_idea),
        univocorum_eadem_ratio - prop(e, said_not_according_to_the_same_idea, univocal) ],
      prop(e, name_said_of_god_and_creatures, univocal)).
%   Every effect not equal to the power of its cause receives its
%   likeness deficiently; what is in creatures divided and manifold
%   pre-exists in God united; so no name is said univocally of God and
%   creatures.  Nor purely equivocally: else nothing could be known or
%   demonstrated of God from creatures.  They are said analogically,
%   according to the order of the creature to God as principle and
%   cause.
ratio(st(i, 13, 5), respondeo(1),
      [ non_eadem_ratione - prop(a, name_said_of_god_and_creatures, said_not_according_to_the_same_idea),
        univocorum_eadem_ratio - prop(e, said_not_according_to_the_same_idea, univocal) ],
      prop(e, name_said_of_god_and_creatures, univocal)).
ratio(st(i, 13, 5), respondeo(2),
      [ philosophi_probaverunt - prop(a, name_said_of_god_and_creatures, used_to_demonstrate_god_from_creatures),
        fallacia_aequivocationis - prop(e, used_to_demonstrate_god_from_creatures, equivocal) ],
      prop(e, name_said_of_god_and_creatures, equivocal)).
ratio(st(i, 13, 5), respondeo(3),
      [ ordo_ad_principium - prop(a, name_said_of_god_and_creatures, said_by_order_to_god_as_cause),
        secundum_analogiam - prop(a, said_by_order_to_god_as_cause, analogous) ],
      prop(a, name_said_of_god_and_creatures, analogous)).
%   Ad 1: the non-univocal agent, the universal cause of the whole
%   species, precedes the univocal agent; such is God, an analogical
%   agent.
ratio(st(i, 13, 5), ad(1),
      [ causa_universalis - prop(a, god, universal_cause_of_the_whole_species),
        universalis_non_univoca - prop(e, universal_cause_of_the_whole_species, univocal_agent) ],
      prop(e, god, univocal_agent)).

solutio(st(i, 13, 5), 1, nego(primum_agens_univocum)).
%   Ad 2: the likeness of the creature to God is imperfect, for it does
%   not represent the same thing even generically.
solutio(st(i, 13, 5), 2, distinguo(univoca_si_similitudo, sensus(similitudo_perfecta), sensus(similitudo_imperfecta))).
%   Ad 3: God is not a measure proportioned to things measured.
solutio(st(i, 13, 5), 3, distinguo(mensura_homogenea_mensurato, sensus(mensura_proportionata), sensus(mensura_non_proportionata))).

st_cite(primum_agens_univocum, 'primum agens, ad quod omnia agentia reducuntur, est agens univocum, sicut omne aequivocum reducitur ad univocum',
        'the first agent, to which all other agents are reduced, is a univocal agent, as every equivocal term is reduced to the univocal').
st_cite(ab_agente_univoco, 'si primum agens est univocum, quae de Deo et creaturis dicuntur, univoce praedicantur',
        'if the first agent is univocal, what is said of God and creatures is predicated univocally').
st_cite(ad_imaginem_et_similitudinem, 'creaturae ad Deum est aliqua similitudo, secundum illud Genes. I, faciamus hominem ad imaginem et similitudinem nostram',
        'there is some likeness of creatures to God, according to Gen. 1:26: let us make man to our image and likeness').
st_cite(univoca_si_similitudo, 'secundum aequivoca non attenditur aliqua similitudo; ergo quod in similitudine fundatur, univoce dicitur',
        'there is no likeness among equivocal things; so what is founded on a likeness is said univocally').
st_cite(mensura_homogenea_mensurato, 'mensura est homogenea mensurato (X Metaphys.)', 'measure is homogeneous with the thing measured (Metaph. x)').
st_cite(deus_prima_mensura, 'Deus est prima mensura omnium entium', 'God is the first measure of all beings').
st_cite(homogeneum_univoce, 'si Deus est homogeneus creaturis, aliquid univoce de Deo et creaturis dici potest',
        'if God is homogeneous with creatures, a name may be applied univocally to God and creatures').
st_cite(non_eadem_ratione, 'nullum nomen convenit Deo secundum illam rationem secundum quam dicitur de creatura; nam sapientia in creaturis est qualitas, non autem in Deo',
        'no name belongs to God in the same sense that it belongs to creatures; for wisdom in creatures is a quality, but not in God').
st_cite(univocorum_eadem_ratio, 'univocorum est omnino eadem ratio', 'in univocals the idea is altogether the same').
st_cite(philosophi_probaverunt, 'ex creaturis aliquid de Deo cognoscitur et demonstratur, sicut philosophi multa demonstrative de Deo probaverunt',
        'from creatures something is known and demonstrated of God, as the philosophers proved many things of God demonstratively').
st_cite(fallacia_aequivocationis, 'si nomina pure aequivoce dicerentur, ex creaturis nihil posset cognosci de Deo, sed semper incideret fallacia aequivocationis',
        'if names were said purely equivocally, nothing could be known of God from creatures, for the reasoning would always fall into the fallacy of equivocation').
st_cite(ordo_ad_principium, 'quidquid dicitur de Deo et creaturis, dicitur secundum quod est aliquis ordo creaturae ad Deum, ut ad principium et causam',
        'whatever is said of God and creatures is said according to the relation of the creature to God as its principle and cause').
st_cite(secundum_analogiam, 'huiusmodi nomina dicuntur de Deo et creaturis secundum analogiam, idest proportionem',
        'these names are said of God and creatures analogically, that is, according to proportion').
st_cite(causa_universalis, 'agens non univocum est causa universalis totius speciei, et praecedit agens univocum',
        'the non-univocal agent is the universal cause of the whole species, and precedes the univocal agent').
st_cite(universalis_non_univoca, 'causa universalis totius speciei non est agens univocum', 'the universal cause of the whole species is not a univocal agent').

%   ================================================================
%   a.6  Utrum nomina per prius dicantur de creaturis quam de Deo.

conclusio(st(i, 13, 6), prop(a, pure_perfection_name, said_first_of_god)).

ratio(st(i, 13, 6), obj(1),
      [ secundum_quod_cognoscimus - prop(a, pure_perfection_name, imposed_first_on_creatures),
        impositum_prius - prop(e, imposed_first_on_creatures, said_first_of_god) ],
      prop(e, pure_perfection_name, said_first_of_god)).
ratio(st(i, 13, 6), obj(2),
      [ ex_creaturis_nominamus - prop(a, pure_perfection_name, taken_from_creatures),
        translata_per_prius - prop(e, taken_from_creatures, said_first_of_god) ],
      prop(e, pure_perfection_name, said_first_of_god)).
ratio(st(i, 13, 6), obj(3),
      [ sicut_de_causa - prop(a, pure_perfection_name, said_of_god_as_cause),
        per_causam_posterius - prop(e, said_of_god_as_cause, said_first_of_god) ],
      prop(e, pure_perfection_name, said_first_of_god)).
ratio(st(i, 13, 6), sed_contra,
      [ ex_quo_omnis_paternitas - prop(a, pure_perfection_name, said_first_of_god) ],
      prop(a, pure_perfection_name, said_first_of_god)).
%   An analogous name is said first of that which is put in the
%   definition of the others.  Names like "good" and "wise" are said of
%   God not only causally but essentially; so as to the thing signified
%   they are said first of God, from whom these perfections flow into
%   creatures, though as to imposition they are first of creatures.
ratio(st(i, 13, 6), respondeo,
      [ non_solum_causaliter - prop(a, pure_perfection_name, said_of_god_essentially),
        perfectiones_a_deo_manant - prop(a, said_of_god_essentially, said_first_of_god) ],
      prop(a, pure_perfection_name, said_first_of_god)).

%   Ad 1: the objection holds as to the imposition of the name.
solutio(st(i, 13, 6), 1, distinguo(impositum_prius, sensus(quantum_ad_impositionem), sensus(quantum_ad_rem_significatam))).
solutio(st(i, 13, 6), 2, distinguo(translata_per_prius, sensus(de_nominibus_metaphoricis), sensus(de_aliis_nominibus))).
%   Ad 3: it would hold if these names were said of God only causally,
%   as "healthy" of medicine.
solutio(st(i, 13, 6), 3, distinguo(per_causam_posterius, sensus(solum_causaliter), sensus(essentialiter))).

st_cite(secundum_quod_cognoscimus, 'secundum quod cognoscimus aliquid, secundum hoc illud nominamus; per prius cognoscimus creaturam quam Deum',
        'we name a thing according as we know it; and we know creatures before we know God').
st_cite(impositum_prius, 'nomina a nobis imposita, per prius conveniunt creaturis quam Deo', 'the names imposed by us belong to creatures before they belong to God').
st_cite(ex_creaturis_nominamus, 'secundum Dionysium, Deum ex creaturis nominamus', 'according to Dionysius, we name God from creatures').
st_cite(translata_per_prius, 'nomina a creaturis translata in Deum, per prius dicuntur de creaturis quam de Deo, sicut leo, lapis',
        'names transferred from creatures to God are said primarily of creatures rather than of God, as "lion", "stone"').
st_cite(sicut_de_causa, 'omnia nomina quae communiter de Deo et creaturis dicuntur, dicuntur de Deo sicut de causa omnium (Dionysius)',
        'all names applied in common to God and creatures are applied to God as the cause of all (Dionysius)').
st_cite(per_causam_posterius, 'quod dicitur de aliquo per causam, per posterius de illo dicitur, per prius enim dicitur animal sanum quam medicina',
        'what is said of a thing through its cause is said of it secondarily; for "healthy" is said of the animal before medicine').
st_cite(ex_quo_omnis_paternitas, 'Ephes. III: ex quo omnis paternitas in caelo et in terra nominatur; et eadem ratio de aliis nominibus',
        'Eph. 3:15: of whom all paternity in heaven and earth is named; and the same holds of the other names').
st_cite(non_solum_causaliter, 'huiusmodi nomina non solum dicuntur de Deo causaliter, sed etiam essentialiter', 'these names are said of God not only causally, but also essentially').
st_cite(perfectiones_a_deo_manant, 'quantum ad rem significatam per nomen, per prius dicuntur de Deo quam de creaturis, quia a Deo huiusmodi perfectiones in creaturas manant',
        'as regards what the name signifies, these names are applied primarily to God rather than to creatures, because these perfections flow from God to creatures').

%   ================================================================
%   a.7  Utrum nomina quae important relationem ad creaturas, dicantur
%        de Deo ex tempore.

conclusio(st(i, 13, 7), prop(i, relative_name_to_creatures, said_of_god_in_time)).
conclusio(st(i, 13, 7), prop(e, god, really_related_to_creatures)).

ratio(st(i, 13, 7), obj(1),
      [ dominus_nomen_potestatis - prop(a, relative_name_to_creatures, signifying_the_divine_substance),
        substantia_aeterna - prop(e, signifying_the_divine_substance, said_of_god_in_time) ],
      prop(e, relative_name_to_creatures, said_of_god_in_time)).
ratio(st(i, 13, 7), obj(2),
      [ ex_tempore_factum - if(prop(i, relative_name_to_creatures, said_of_god_in_time), prop(a, god, made)),
        deus_non_factus - prop(e, god, made) ],
      prop(e, relative_name_to_creatures, said_of_god_in_time)).
ratio(st(i, 13, 7), obj(3),
      [ eadem_ratio_omnium - if(prop(i, relative_name_to_creatures, said_of_god_from_eternity),
                                prop(e, relative_name_to_creatures, said_of_god_in_time)),
        in_caritate_perpetua - prop(i, relative_name_to_creatures, said_of_god_from_eternity) ],
      prop(e, relative_name_to_creatures, said_of_god_in_time)).
ratio(st(i, 13, 7), obj(4),
      [ non_denominatur_ab_opposito - prop(a, god, really_related_to_creatures),
        supra_tempus - if(prop(a, god, really_related_to_creatures), prop(e, relative_name_to_creatures, said_of_god_in_time)) ],
      prop(e, relative_name_to_creatures, said_of_god_in_time)).
ratio(st(i, 13, 7), obj(5),
      [ secundum_relationem_relative - if(prop(e, god, really_related_to_creatures), prop(e, god, really_lord)),
        deus_realiter_dominus - prop(a, god, really_lord) ],
      prop(a, god, really_related_to_creatures)).
ratio(st(i, 13, 7), obj(6),
      [ non_simul_natura - if(prop(e, relative_name_to_creatures, simultaneous_by_nature),
                              prop(e, relative_name_to_creatures, said_of_god_in_time)),
        deus_et_creatura_non_simul - prop(e, relative_name_to_creatures, simultaneous_by_nature) ],
      prop(e, relative_name_to_creatures, said_of_god_in_time)).
ratio(st(i, 13, 7), sed_contra,
      [ dominus_ex_tempore - prop(i, relative_name_to_creatures, said_of_god_in_time) ],
      prop(i, relative_name_to_creatures, said_of_god_in_time)).
%   Since God is outside the whole order of creation, and all creatures
%   are ordered to Him and not conversely, the relation of creatures to
%   God is real, but in God there is no real relation to creatures,
%   only one of idea.  So nothing hinders such names, which follow the
%   change of the creature, from being said of God in time, without
%   change in Him.
ratio(st(i, 13, 7), respondeo(1),
      [ extra_ordinem_creaturae - prop(a, god, outside_the_order_of_creatures),
        relatio_rationis_tantum - prop(e, outside_the_order_of_creatures, really_related_to_creatures) ],
      prop(e, god, really_related_to_creatures)).
ratio(st(i, 13, 7), respondeo(2),
      [ propter_mutationem_creaturae - prop(i, relative_name_to_creatures, following_the_change_of_the_creature),
        nihil_prohibet_ex_tempore - prop(a, following_the_change_of_the_creature, said_of_god_in_time) ],
      prop(i, relative_name_to_creatures, said_of_god_in_time)).
%   Ad 3: names signifying relations that follow the acts of intellect
%   and will are said of God from eternity; those that follow actions
%   proceeding to external effects, as "Saviour", "Creator", in time.
ratio(st(i, 13, 7), ad(3),
      [ ad_exteriores_effectus - prop(a, following_an_action_to_external_effects, said_of_god_in_time),
        salvator_creator - prop(i, relative_name_to_creatures, following_an_action_to_external_effects) ],
      prop(i, relative_name_to_creatures, said_of_god_in_time)).
%   Ad 5: God is Lord in the way the creature is subject to Him; the
%   relation of subjection is real in the creature; so God is really
%   Lord.
ratio(st(i, 13, 7), ad(5),
      [ subiectio_realis - prop(a, god, named_from_the_real_subjection_of_creatures),
        eo_modo_dominus - prop(a, named_from_the_real_subjection_of_creatures, really_lord) ],
      prop(a, god, really_lord)).
%   Ad 6: relatives are simultaneous by nature when each includes the
%   other in its meaning, as lord and servant.
ratio(st(i, 13, 7), ad(6),
      [ dominus_et_servus - prop(i, relative_name_to_creatures, including_its_correlative),
        simul_natura - prop(a, including_its_correlative, simultaneous_by_nature) ],
      prop(i, relative_name_to_creatures, simultaneous_by_nature)).

%   Ad 1: "Lord" signifies the relation, and the substance only
%   indirectly, as presupposing the power which is the divine substance.
solutio(st(i, 13, 7), 1, distinguo(dominus_nomen_potestatis, sensus(indirecte_praesupponendo), sensus(directe))).
%   Ad 2: as these relations are in God only in idea, so to become or
%   be made is said of God only in idea, with no change in Him.
solutio(st(i, 13, 7), 2, distinguo(deus_non_factus, sensus(secundum_rem_factus), sensus(secundum_rationem_tantum))).
solutio(st(i, 13, 7), 3, nego(eadem_ratio_omnium)).
%   Ad 4: the relations are in God in idea only, the opposite relations
%   in creatures are real; God is named from these, as the knowable is
%   called relative because knowledge refers to it.
solutio(st(i, 13, 7), 4, nego(non_denominatur_ab_opposito)).
solutio(st(i, 13, 7), 5, nego(secundum_relationem_relative)).
solutio(st(i, 13, 7), 6, nego(deus_et_creatura_non_simul)).

st_cite(dominus_nomen_potestatis, 'Ambrosius: hoc nomen dominus est nomen potestatis, quae est divina substantia; et creator significat Dei actionem, quae est eius essentia',
        'Ambrose: this name "Lord" is the name of power, which is the divine substance; and "Creator" signifies the action of God, which is His essence').
st_cite(substantia_aeterna, 'divina substantia non est temporalis, sed aeterna', 'the divine substance is not temporal, but eternal').
st_cite(ex_tempore_factum, 'cuicumque convenit aliquid ex tempore, potest dici factum; quod enim ex tempore est album, fit album',
        'whatever applies to anything temporally can be described as made; for what is white temporally is made white').
st_cite(deus_non_factus, 'Deo non convenit esse factum', 'to be made does not apply to God').
st_cite(eadem_ratio_omnium, 'si aliqua nomina dicuntur de Deo ex tempore propter relationem ad creaturas, eadem ratio videtur de omnibus quae relationem ad creaturas important',
        'if any names are applied to God temporally because they imply relation to creatures, the same rule holds good of all things that imply relation to creatures').
st_cite(in_caritate_perpetua, 'quaedam nomina importantia relationem ad creaturas dicuntur de Deo ab aeterno; Ierem. XXXI: in caritate perpetua dilexi te',
        'some names implying relation to creatures are said of God from eternity; Jer. 31:3: I have loved thee with an everlasting love').
st_cite(non_denominatur_ab_opposito, 'relatio non est in creatura tantum, quia nihil denominatur a suo opposito; relinquitur quod relatio est etiam aliquid in Deo',
        'the relation is not in the creature only, for nothing is named from its opposite; so the relation is something in God also').
st_cite(supra_tempus, 'in Deo nihil potest esse ex tempore, cum ipse sit supra tempus', 'in God nothing can be temporal, since He is above time').
st_cite(secundum_relationem_relative, 'si relatio dominii non est in Deo secundum rem, sed solum secundum rationem, sequitur quod Deus non sit realiter dominus',
        'if the relation of lordship is not in God really, but only in idea, it follows that God is not really Lord').
st_cite(deus_realiter_dominus, 'Deum esse realiter dominum patet', 'that God is really Lord is plain').
st_cite(non_simul_natura, 'in relativis quae non sunt simul natura, unum potest esse altero non existente, sicut scibile non existente scientia',
        'in relatives not simultaneous by nature, one can exist without the other, as the knowable without knowledge').
st_cite(deus_et_creatura_non_simul, 'relativa quae dicuntur de Deo et creaturis, non sunt simul natura', 'the relatives said of God and creatures are not simultaneous by nature').
st_cite(dominus_ex_tempore, 'Augustinus, V de Trin.: haec relativa appellatio dominus Deo convenit ex tempore',
        'Augustine (De Trin. v): this relative appellation "Lord" applies to God temporally').
st_cite(extra_ordinem_creaturae, 'Deus est extra totum ordinem creaturae, et omnes creaturae ordinantur ad ipsum, et non e converso',
        'God is outside the whole order of creation, and all creatures are ordered to Him, and not conversely').
st_cite(relatio_rationis_tantum, 'in Deo non est aliqua realis relatio eius ad creaturas, sed secundum rationem tantum, inquantum creaturae referuntur ad ipsum',
        'in God there is no real relation to creatures, but a relation only in idea, inasmuch as creatures are referred to Him').
st_cite(propter_mutationem_creaturae, 'huiusmodi relationes dicuntur de Deo ex tempore, non propter aliquam eius mutationem, sed propter creaturae mutationem',
        'such relations are applied to God temporally, not by reason of any change in Him, but by reason of the change of the creature').
st_cite(nihil_prohibet_ex_tempore, 'nihil prohibet huiusmodi nomina importantia relationem ad creaturam praedicari de Deo ex tempore',
        'nothing prevents these names which import relation to the creature from being predicated of God temporally').
st_cite(ad_exteriores_effectus, 'nomina quae consequuntur actiones procedentes ad exteriores effectus, dicuntur de Deo ex tempore',
        'names that follow actions proceeding to external effects are applied to God temporally').
st_cite(salvator_creator, 'ut salvator, creator, et huiusmodi', 'as Saviour, Creator, and the like').
st_cite(subiectio_realis, 'relatio subiectionis realiter est in creatura; eo modo dicitur Deus dominus, quo creatura ei subiecta est',
        'the relation of subjection is real in the creature; and God is called Lord in the way the creature is subject to Him').
st_cite(eo_modo_dominus, 'Deus non secundum rationem tantum, sed realiter est dominus', 'God is Lord not in idea only, but really').
st_cite(dominus_et_servus, 'dominus et servus, pater et filius, unum in sui intellectu claudit aliud et e converso',
        'lord and servant, father and son: each includes the other in its meaning').
st_cite(simul_natura, 'si unum in sui intellectu claudat aliud et e converso, tunc sunt simul natura', 'if each includes the other in its meaning, they are simultaneous by nature').

%   ================================================================
%   a.8  Utrum hoc nomen Deus sit nomen naturae.

conclusio(st(i, 13, 8), prop(a, nomen_deus, name_of_a_nature)).

ratio(st(i, 13, 8), obj(1),
      [ a_theein - prop(a, nomen_deus, signifying_an_operation),
        operatio_non_natura - prop(e, signifying_an_operation, name_of_a_nature) ],
      prop(e, nomen_deus, name_of_a_nature)).
ratio(st(i, 13, 8), obj(2),
      [ natura_ignota - if(prop(e, quidditas_dei, knowable_by_natural_reason), prop(e, nomen_deus, name_of_a_nature)),
        supra(st(i, 12, 12)) - prop(e, quidditas_dei, knowable_by_natural_reason) ],
      prop(e, nomen_deus, name_of_a_nature)).
ratio(st(i, 13, 8), sed_contra,
      [ ambrosius_nomen_naturae - prop(a, nomen_deus, name_of_a_nature) ],
      prop(a, nomen_deus, name_of_a_nature)).
%   What a name is imposed from is not always what it is imposed to
%   signify.  God is not known to us in His nature, but from His
%   operations or effects; so "Deus" is imposed from His universal
%   providence to signify the divine nature.
ratio(st(i, 13, 8), respondeo,
      [ a_providentia_impositum - prop(a, nomen_deus, imposed_from_providence_to_signify_the_nature),
        ad_significandum_naturam - prop(a, imposed_from_providence_to_signify_the_nature, name_of_a_nature) ],
      prop(a, nomen_deus, name_of_a_nature)).
%   Ad 2: as we know the divine nature from its effects, by way of
%   eminence, causality and negation, so this name signifies it.
ratio(st(i, 13, 8), ad(2),
      [ per_modum_eminentiae - prop(a, nomen_deus, name_of_a_nature) ],
      prop(a, nomen_deus, name_of_a_nature)).

%   Ad 1: all Damascene says belongs to providence, from which the name
%   is imposed to signify.
solutio(st(i, 13, 8), 1, distinguo(a_theein, sensus(a_quo_imponitur), sensus(ad_quod_significandum_imponitur))).
solutio(st(i, 13, 8), 2, nego(natura_ignota)).

st_cite(a_theein, 'Damascenus: Deus dicitur a theein, quod est currere et fovere universa, vel ab aethein, ardere, vel a theasthai, considerare; haec omnia ad operationem pertinent',
        'Damascene: God is so called from theein, to run and to cherish all things, or from aethein, to burn, or from theasthai, to consider all things; all these belong to operation').
st_cite(operatio_non_natura, 'quod operationem significat, non significat naturam', 'what signifies an operation does not signify the nature').
st_cite(natura_ignota, 'secundum hoc aliquid nominatur a nobis, secundum quod cognoscitur; divina natura est nobis ignota',
        'a thing is named by us as it is known; but the divine nature is unknown to us').
st_cite(ambrosius_nomen_naturae, 'Ambrosius, I de fide: Deus est nomen naturae', 'Ambrose (De Fide i): "God" is a name of the nature').
st_cite(a_providentia_impositum, 'hoc nomen Deus imponitur ab operatione propria Deo, scilicet a providentia universali, ad significandum naturam divinam',
        'this name "God" is imposed from the operation proper to God, namely His universal providence, to signify the divine nature').
st_cite(ad_significandum_naturam, 'non est semper idem id a quo imponitur nomen ad significandum, et id ad quod significandum nomen imponitur; quod ad significandum naturam imponitur, est nomen naturae',
        'that from which a name is imposed is not always the same as that which it is imposed to signify; a name imposed to signify the nature is a name of the nature').
st_cite(per_modum_eminentiae, 'ex effectibus divinis divinam naturam cognoscimus per modum eminentiae et causalitatis et negationis; et sic hoc nomen Deus significat naturam divinam',
        'from the divine effects we know the divine nature by way of eminence, causality and negation; and so this name "God" signifies the divine nature').

%   ================================================================
%   a.9  Utrum hoc nomen Deus sit communicabile.

conclusio(st(i, 13, 9), prop(e, nomen_deus, properly_communicable)).
conclusio(st(i, 13, 9), prop(a, nomen_deus, communicable_by_likeness)).

ratio(st(i, 13, 9), obj(1),
      [ res_communicata - prop(a, signifying_a_communicable_nature, properly_communicable),
        divinae_consortes_naturae - prop(a, nomen_deus, signifying_a_communicable_nature) ],
      prop(a, nomen_deus, properly_communicable)).
ratio(st(i, 13, 9), obj(2),
      [ dii_estis - prop(a, nomen_deus, appellative_name),
        sola_propria_incommunicabilia - prop(a, appellative_name, properly_communicable) ],
      prop(a, nomen_deus, properly_communicable)).
ratio(st(i, 13, 9), obj(3),
      [ ab_operatione_impositum - prop(a, nomen_deus, imposed_from_an_operation),
        bonus_sapiens_communicabilia - prop(a, imposed_from_an_operation, properly_communicable) ],
      prop(a, nomen_deus, properly_communicable)).
ratio(st(i, 13, 9), sed_contra,
      [ incommunicabile_nomen - prop(e, nomen_deus, properly_communicable) ],
      prop(e, nomen_deus, properly_communicable)).
%   A name is properly communicable when its whole signification can be
%   given to many; the divine nature cannot be multiplied; so "Deus" is
%   incommunicable in reality, and communicable by likeness to those
%   who share something divine by participation.
ratio(st(i, 13, 9), respondeo(1),
      [ secundum_totam_significationem - prop(a, properly_communicable, signifying_a_multipliable_nature),
        natura_non_multiplicabilis - prop(e, nomen_deus, signifying_a_multipliable_nature) ],
      prop(e, nomen_deus, properly_communicable)).
ratio(st(i, 13, 9), respondeo(2),
      [ dii_per_participationem - prop(a, nomen_deus, communicable_by_likeness) ],
      prop(a, nomen_deus, communicable_by_likeness)).

solutio(st(i, 13, 9), 1, distinguo(divinae_consortes_naturae, sensus(secundum_similitudinis_participationem), sensus(proprie_communicata))).
%   Ad 2: "Deus" is appellative, signifying the divine nature as in its
%   possessor, for names follow our mode of knowing; yet in truth it is
%   incommunicable, as was said of "sol".
solutio(st(i, 13, 9), 2, distinguo(sola_propria_incommunicabilia, sensus(secundum_modum_significandi_nostrum), sensus(secundum_rei_veritatem))).
solutio(st(i, 13, 9), 3, distinguo(bonus_sapiens_communicabilia, sensus(ad_significandum_perfectiones_absolute), sensus(ad_significandum_naturam_divinam))).

st_cite(res_communicata, 'cuicumque communicatur res significata per nomen, communicatur et nomen ipsum', 'whenever the thing signified by a name is communicable, the name itself is communicable').
st_cite(divinae_consortes_naturae, 'hoc nomen Deus significat divinam naturam, quae est communicabilis aliis, secundum illud II Pet. I, ut efficiamur divinae consortes naturae',
        'this name "God" signifies the divine nature, which is communicable to others, according to 2 Pet. 1:4: that we may be made partakers of the divine nature').
st_cite(dii_estis, 'hoc nomen Deus non est nomen proprium, sed appellativum, quod patet ex hoc quod habet plurale: ego dixi, dii estis',
        'this name "God" is not a proper name, but appellative, as appears from its having a plural: I have said, You are gods (Ps. 81:6)').
st_cite(sola_propria_incommunicabilia, 'sola nomina propria non sunt communicabilia', 'only proper names are not communicable').
st_cite(ab_operatione_impositum, 'hoc nomen Deus imponitur ab operatione', 'this name "God" is imposed from an operation').
st_cite(bonus_sapiens_communicabilia, 'alia nomina quae imponuntur Deo ab operationibus, sive ab effectibus, sunt communicabilia, ut bonus, sapiens',
        'other names imposed on God from His operations or effects are communicable, as good, wise').
st_cite(incommunicabile_nomen, 'Sap. XIV: incommunicabile nomen lignis et lapidibus imposuerunt; et loquitur de nomine deitatis',
        'Wis. 14:21: they gave the incommunicable name to wood and stones; and this is said of the name of the Godhead').
st_cite(secundum_totam_significationem, 'proprie communicabile est, quod secundum totam significationem nominis est communicabile multis',
        'that is properly communicable which is communicable to many in the whole signification of the name').
st_cite(natura_non_multiplicabilis, 'natura divina non est multiplicabilis; unde hoc nomen Deus incommunicabile est secundum rem',
        'the divine nature cannot be multiplied; so this name "God" is incommunicable in reality').
st_cite(dii_per_participationem, 'hoc nomen Deus communicabile est per similitudinem, sicut dii dicuntur qui participant aliquid divinum per similitudinem',
        'this name "God" is communicable by likeness, as those are called gods who share in something divine by likeness').

%   ================================================================
%   a.10  Utrum hoc nomen Deus univoce dicatur de Deo per naturam, et
%         per participationem, et secundum opinionem.

conclusio(st(i, 13, 10), prop(a, nomen_deus, analogous)).
conclusio(st(i, 13, 10), prop(e, nomen_deus, univocal)).
conclusio(st(i, 13, 10), prop(e, nomen_deus, equivocal)).

ratio(st(i, 13, 10), obj(1),
      [ aequivocatio_impedit - prop(a, used_in_a_true_contradiction, univocal),
        catholicus_contradicit - prop(a, nomen_deus, used_in_a_true_contradiction) ],
      prop(a, nomen_deus, univocal)).
ratio(st(i, 13, 10), obj(2),
      [ sicut_felicitas - prop(a, nomen_deus, said_like_true_and_supposed_happiness),
        beatitudo_univoce - prop(a, said_like_true_and_supposed_happiness, univocal) ],
      prop(a, nomen_deus, univocal)).
ratio(st(i, 13, 10), obj(3),
      [ eadem_res_intellecta - prop(a, nomen_deus, having_one_idea_for_catholic_and_pagan),
        univoca_ratio_una - prop(a, having_one_idea_for_catholic_and_pagan, univocal) ],
      prop(a, nomen_deus, univocal)).
%   The sed contra concludes "equivocally"; ad 4: "animal" of the real
%   and the painted animal is not purely equivocal, but analogical.  So
%   it proves only "not univocally".
conclusio_dicta(st(i, 13, 10), sed_contra, prop(a, nomen_deus, equivocal), ad(4)).
ratio(st(i, 13, 10), sed_contra,
      [ animal_pictum - prop(e, nomen_deus, univocal) ],
      prop(e, nomen_deus, univocal)).
%   In analogicals the name taken in one signification is put in the
%   definition of the same name taken in the others: "Deus" of the true
%   God is put in its definition said of God by participation and by
%   opinion.  So it is said neither univocally nor equivocally, but
%   analogically.
ratio(st(i, 13, 10), respondeo(1),
      [ deus_verus_in_definitione - prop(a, nomen_deus, having_one_sense_in_the_definition_of_the_others),
        ratio_analogicorum - prop(a, having_one_sense_in_the_definition_of_the_others, analogous) ],
      prop(a, nomen_deus, analogous)).
ratio(st(i, 13, 10), respondeo(2),
      [ deus_verus_in_definitione - prop(a, nomen_deus, having_one_sense_in_the_definition_of_the_others),
        univocorum_omnino_eadem - prop(e, having_one_sense_in_the_definition_of_the_others, univocal) ],
      prop(e, nomen_deus, univocal)).
ratio(st(i, 13, 10), respondeo(3),
      [ deus_verus_in_definitione - prop(a, nomen_deus, having_one_sense_in_the_definition_of_the_others),
        aequivocorum_omnino_diversa - prop(e, having_one_sense_in_the_definition_of_the_others, equivocal) ],
      prop(e, nomen_deus, equivocal)).

%   Ad 1: the multiplicity of a name is by its signification, not its
%   predication; Catholic and pagan both use "Deus" to signify the true
%   God, and so contradict each other.
solutio(st(i, 13, 10), 1, distinguo(aequivocatio_impedit, sensus(eadem_significatione_in_contradictione), sensus(tribus_significationibus))).
%   Ad 2 (and 3): "similiter dicendum ad secundum et tertium": those
%   arguments go by diversity of predication, not of signification.
solutio(st(i, 13, 10), 2, distinguo(sicut_felicitas, sensus(secundum_diversitatem_praedicationis), sensus(secundum_diversam_significationem))).
solutio(st(i, 13, 10), 3, distinguo(eadem_res_intellecta, sensus(secundum_diversitatem_praedicationis), sensus(secundum_diversam_significationem))).

st_cite(aequivocatio_impedit, 'ubi est diversa significatio, non est contradictio affirmantis et negantis; aequivocatio enim impedit contradictionem',
        'where there is diverse signification, there is no contradiction of affirmation and negation; for equivocation prevents contradiction').
st_cite(catholicus_contradicit, 'Catholicus dicens idolum non est Deus, contradicit Pagano dicenti idolum est Deus',
        'a Catholic who says, An idol is not God, contradicts a pagan who says, An idol is God').
st_cite(sicut_felicitas, 'sicut idolum est Deus secundum opinionem, ita fruitio carnalium delectationum dicitur felicitas secundum opinionem',
        'as an idol is God in opinion and not in truth, so the enjoyment of carnal pleasures is called happiness in opinion and not in truth').
st_cite(beatitudo_univoce, 'hoc nomen beatitudo univoce dicitur de beatitudine opinata, et de beatitudine vera',
        'the name of happiness is applied univocally to this supposed happiness and to true happiness').
st_cite(eadem_res_intellecta, 'Catholicus et gentilis intelligunt nomine Dei rem omnipotentem et super omnia venerandam',
        'the Catholic and the heathen understand by the name of God a being omnipotent and venerated above all').
st_cite(univoca_ratio_una, 'univoca dicuntur quorum est ratio una', 'names are univocal which contain one idea').
st_cite(animal_pictum, 'animal, dictum de animali vero et de animali picto, aequivoce dicitur; ergo hoc nomen Deus non dicitur univoce de Deo vero et de Deo secundum opinionem',
        '"animal" said of the real and of the painted animal is said equivocally; so this name "God" is not said univocally of the true God and of God in opinion').
st_cite(deus_verus_in_definitione, 'hoc nomen Deus, prout sumitur pro Deo vero, ponitur in ratione Dei secundum quod dicitur de Deo per participationem vel secundum opinionem',
        'this name "God", taken for the true God, is included in its meaning as said of God by participation or in opinion').
st_cite(ratio_analogicorum, 'in analogicis oportet quod nomen secundum unam significationem acceptum ponatur in definitione eiusdem nominis secundum alias significationes accepti',
        'in analogical terms the name taken in one signification must be placed in the definition of the same name taken in its other significations').
st_cite(aequivocorum_omnino_diversa, 'aequivocorum est omnino ratio diversa; in analogicis vero non',
        'in equivocals the idea is absolutely diverse; not so in analogicals').
st_cite(univocorum_omnino_eadem, 'univocorum est omnino eadem ratio; in analogicis vero non', 'in univocals the idea is altogether the same; not so in analogicals').

%   ================================================================
%   a.11  Utrum hoc nomen qui est sit maxime proprium nomen Dei.

conclusio(st(i, 13, 11), prop(a, nomen_qui_est, most_proper_name_of_god)).

ratio(st(i, 13, 11), obj(1),
      [ maxime_proprium_incommunicabile - prop(a, most_proper_name_of_god, incommunicable_name),
        qui_est_communicabile - prop(e, nomen_qui_est, incommunicable_name) ],
      prop(e, nomen_qui_est, most_proper_name_of_god)).
ratio(st(i, 13, 11), obj(2),
      [ boni_nominatio - prop(a, nomen_bonum, most_proper_name_of_god),
        non_hoc_nomen_qui_est - if(prop(a, nomen_bonum, most_proper_name_of_god), prop(e, nomen_qui_est, most_proper_name_of_god)) ],
      prop(e, nomen_qui_est, most_proper_name_of_god)).
ratio(st(i, 13, 11), obj(3),
      [ omne_nomen_divinum_relationem - prop(a, most_proper_name_of_god, implying_relation_to_creatures),
        qui_est_nullam_habitudinem - prop(e, nomen_qui_est, implying_relation_to_creatures) ],
      prop(e, nomen_qui_est, most_proper_name_of_god)).
ratio(st(i, 13, 11), sed_contra,
      [ qui_est_misit_me - prop(a, nomen_qui_est, most_proper_name_of_god) ],
      prop(a, nomen_qui_est, most_proper_name_of_god)).
%   First, by its signification: it signifies not a form but being
%   itself; and God's being is His essence (q.3 a.4), which belongs to
%   no other.  Second, by its universality; third, by its
%   consignification of the present.
ratio(st(i, 13, 11), respondeo,
      [ significat_ipsum_esse - prop(a, nomen_qui_est, signifying_esse_itself),
        esse_dei_essentia - prop(a, signifying_esse_itself, most_proper_name_of_god) ],
      prop(a, nomen_qui_est, most_proper_name_of_god)).
%   Ad 3: not every divine name need imply relation to creatures; it is
%   enough that it be taken from some perfection flowing from God to
%   creatures, the first of which is being.
ratio(st(i, 13, 11), ad(3),
      [ qui_est_nullam_habitudinem - prop(e, nomen_qui_est, implying_relation_to_creatures) ],
      prop(e, nomen_qui_est, implying_relation_to_creatures)).

%   Ad 1: "Qui est" is more proper than "Deus" as to that from which it
%   is imposed, and as to the mode of signifying; "Deus" as to what it
%   is imposed to signify; still more the Tetragrammaton.
solutio(st(i, 13, 11), 1, distinguo(maxime_proprium_incommunicabile, sensus(quantum_ad_id_ad_quod_imponitur), sensus(quantum_ad_id_a_quo_imponitur))).
%   Ad 2: "bonum" is the principal name of God as He is cause, not
%   absolutely; for being is understood before cause.
solutio(st(i, 13, 11), 2, distinguo(boni_nominatio, sensus(inquantum_est_causa), sensus(simpliciter))).
solutio(st(i, 13, 11), 3, nego(omne_nomen_divinum_relationem)).

st_cite(maxime_proprium_incommunicabile, 'hoc nomen Deus est nomen incommunicabile; maxime proprium nomen Dei est incommunicabile',
        'this name "God" is an incommunicable name; and the most proper name of God is incommunicable').
st_cite(qui_est_communicabile, 'hoc nomen qui est non est nomen incommunicabile', 'this name "He Who Is" is not an incommunicable name').
st_cite(boni_nominatio, 'Dionysius: boni nominatio est manifestativa omnium Dei processionum; hoc maxime Deo convenit, quod sit universale rerum principium',
        'Dionysius: the name of good manifests all the processions of God; and it most of all belongs to God to be the universal principle of things').
st_cite(non_hoc_nomen_qui_est, 'si hoc nomen bonum est maxime proprium Dei, non est hoc nomen qui est', 'if this name "good" is most proper to God, then not this name "He Who Is"').
st_cite(omne_nomen_divinum_relationem, 'omne nomen divinum videtur importare relationem ad creaturas, cum Deus non cognoscatur a nobis nisi per creaturas',
        'every divine name seems to imply relation to creatures, since God is known to us only through creatures').
st_cite(qui_est_nullam_habitudinem, 'hoc nomen qui est nullam importat habitudinem ad creaturas', 'this name "He Who Is" imports no relation to creatures').
st_cite(qui_est_misit_me, 'Exod. III: sic dices eis, qui est misit me ad vos', 'Ex. 3:14: thus shalt thou say to them, He Who Is hath sent me to you').
st_cite(significat_ipsum_esse, 'hoc nomen qui est non significat formam aliquam, sed ipsum esse', 'this name "He Who Is" signifies not any form, but being itself').
st_cite(esse_dei_essentia, 'cum esse Dei sit ipsa eius essentia, et hoc nulli alii conveniat, quod ipsum esse significat maxime proprie nominat Deum; unumquodque enim denominatur a sua forma',
        'since the being of God is His essence itself, which can be said of no other, what signifies being itself most properly names God; for everything is denominated by its form').

%   ================================================================
%   a.12  Utrum propositiones affirmativae possint vere formari de Deo.

conclusio(st(i, 13, 12), prop(i, affirmative_proposition_about_god, true)).

ratio(st(i, 13, 12), obj(1),
      [ affirmationes_incompactae - prop(e, affirmative_proposition_about_god, true) ],
      prop(e, affirmative_proposition_about_god, true)).
ratio(st(i, 13, 12), obj(2),
      [ forma_simplex_non_subiectum - prop(e, simple_subsisting_form, able_to_be_a_subject),
        deus_forma_simplex - prop(a, god, simple_subsisting_form),
        affirmativa_de_subiecto - if(prop(e, god, able_to_be_a_subject), prop(e, affirmative_proposition_about_god, true)) ],
      prop(e, affirmative_proposition_about_god, true)).
ratio(st(i, 13, 12), obj(3),
      [ aliter_quam_sit_falsus - prop(e, understanding_otherwise_than_the_thing_is, true),
        intellectus_cum_compositione - prop(a, affirmative_proposition_about_god, understanding_otherwise_than_the_thing_is) ],
      prop(e, affirmative_proposition_about_god, true)).
ratio(st(i, 13, 12), sed_contra,
      [ fidei_non_subest_falsum - prop(i, affirmative_proposition_about_god, true) ],
      prop(i, affirmative_proposition_about_god, true)).
%   In every true affirmative proposition predicate and subject signify
%   the same thing in reality and diverse things in idea.  Our intellect
%   knows God, who is simple, by diverse conceptions, and represents His
%   unity by composition; so affirmative propositions can be formed of
%   Him truly.
ratio(st(i, 13, 12), respondeo,
      [ diversis_conceptionibus - prop(i, affirmative_proposition_about_god, uniting_diverse_ideas_of_one_simple_thing),
        idem_re_diversum_ratione - prop(a, uniting_diverse_ideas_of_one_simple_thing, true) ],
      prop(i, affirmative_proposition_about_god, true)).

%   Ad 1: Dionysius calls affirmations about God "incompact" because no
%   name belongs to God as to its mode of signifying.
solutio(st(i, 13, 12), 1, distinguo(affirmationes_incompactae, sensus(quantum_ad_modum_significandi), sensus(quantum_ad_rem_significatam))).
%   Ad 2: our intellect apprehends simple subsisting forms after the
%   manner of composite things, and so takes a simple form as subject.
solutio(st(i, 13, 12), 2, distinguo(forma_simplex_non_subiectum, sensus(secundum_quod_in_se_est), sensus(secundum_modum_apprehendendi))).
%   Ad 3: "otherwise" may qualify the thing understood (true) or the one
%   who understands (false); our intellect does not say God is
%   composite, but understands Him in its own composite mode.
solutio(st(i, 13, 12), 3, distinguo(aliter_quam_sit_falsus, sensus(ex_parte_intellecti), sensus(ex_parte_intelligentis))).

st_cite(affirmationes_incompactae, 'Dionysius, II Cael. Hier.: negationes de Deo sunt verae, affirmationes autem incompactae',
        'Dionysius (Cael. Hier. ii): negations about God are true, but affirmations are vague').
st_cite(forma_simplex_non_subiectum, 'Boetius, de Trin.: forma simplex subiectum esse non potest', 'Boethius (De Trin.): a simple form cannot be a subject').
st_cite(deus_forma_simplex, 'Deus maxime est forma simplex', 'God is most absolutely a simple form').
st_cite(affirmativa_de_subiecto, 'omne illud de quo propositio affirmativa formatur, accipitur ut subiectum', 'everything about which an affirmative proposition is made is taken as a subject').
st_cite(aliter_quam_sit_falsus, 'omnis intellectus intelligens rem aliter quam sit, est falsus', 'every intellect which understands a thing otherwise than it is, is false').
st_cite(intellectus_cum_compositione, 'Deus habet esse absque omni compositione; omnis intellectus affirmativus intelligit aliquid cum compositione',
        'God has being without any composition; and every affirmative intellect understands something with composition').
st_cite(fidei_non_subest_falsum, 'fidei non subest falsum; sed propositiones quaedam affirmativae subduntur fidei, utpote quod Deus est trinus et unus, et quod est omnipotens',
        'what is of faith cannot be false; but some affirmative propositions are of faith, as that God is Three and One, and that He is omnipotent').
st_cite(diversis_conceptionibus, 'intellectus noster Deum, qui est simplex, diversis conceptionibus cognoscit, et unitatem eius repraesentat per compositionem',
        'our intellect knows God, who is simple, by diverse conceptions, and represents His unity by composition').
st_cite(idem_re_diversum_ratione, 'in qualibet propositione affirmativa vera, oportet quod praedicatum et subiectum significent idem secundum rem aliquo modo, et diversum secundum rationem',
        'in every true affirmative proposition the predicate and subject must signify in some way the same thing in reality, and diverse things in idea').
