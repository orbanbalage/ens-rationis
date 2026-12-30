/*  summa/prima_pars/q034.pl -- I q.34, De verbo: the arguments of
    the three articles.

    "Word", properly said in God, signifies the concept of the
    intellect, which of its ratio proceeds from another, the knowledge
    of the one conceiving: so it is a personal name, and in no way
    essential (a.1).  It signifies an emanation of the intellect, and
    the person proceeding by that emanation is called Son: so "Word" is
    the proper name of the Son alone (a.2).  God, knowing Himself, knows
    every creature, and His one Word is expressive of the Father and of
    creatures, of these also operative: so "Word" implies a relation to
    creatures (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum verbum in divinis sit nomen personale.

conclusio(st(i, 34, 1), prop(a, nomen_verbi, a_personal_name_in_god)).

ratio(st(i, 34, 1), obj(1),
      [ personalia_proprie - prop(a, a_personal_name_in_god, said_properly_of_god),
        verbum_metaphorice - prop(e, nomen_verbi, said_properly_of_god) ],
      prop(e, nomen_verbi, a_personal_name_in_god)).
ratio(st(i, 34, 1), obj(2),
      [ verbum_notitia_cum_amore - prop(a, nomen_verbi, signifying_knowledge_or_thought),
        notitia_essentialiter - prop(e, signifying_knowledge_or_thought, a_personal_name_in_god) ],
      prop(e, nomen_verbi, a_personal_name_in_god)).
ratio(st(i, 34, 1), obj(3),
      [ de_ratione_verbi_quod_dicatur - prop(a, nomen_verbi, implying_saying_and_being_said),
        quilibet_dicens_et_dicitur - prop(e, implying_saying_and_being_said, a_personal_name_in_god) ],
      prop(e, nomen_verbi, a_personal_name_in_god)).
ratio(st(i, 34, 1), obj(4),
      [ nulla_persona_facta - prop(e, signifying_something_made, a_personal_name_in_god),
        faciunt_verbum_eius - prop(a, nomen_verbi, signifying_something_made) ],
      prop(e, nomen_verbi, a_personal_name_in_god)).
ratio(st(i, 34, 1), sed_contra,
      [ sicut_filius_refertur - prop(a, nomen_verbi, said_relatively_as_the_son_to_the_father),
        filius_personale_quia_relative - prop(a, said_relatively_as_the_son_to_the_father, a_personal_name_in_god) ],
      prop(a, nomen_verbi, a_personal_name_in_god)).
%   "Word" is said properly in God as it signifies the concept of the
%   intellect, which of its ratio proceeds from another; the divine
%   persons are distinguished by origin.
ratio(st(i, 34, 1), respondeo,
      [ verbum_ab_alio_procedens - prop(a, nomen_verbi, signifying_something_proceeding_from_another),
        ratio_nominum_personalium - prop(a, signifying_something_proceeding_from_another, a_personal_name_in_god) ],
      prop(a, nomen_verbi, a_personal_name_in_god)).

%   Ad 1: if "word" is said metaphorically of God, a word properly said
%   must be posited, since nothing is called a word metaphorically but
%   by reason of manifestation.
solutio(st(i, 34, 1), 1, distinguo(verbum_metaphorice, sensus(quantum_ad_verbum_aliquando_metaphorice_dictum), sensus(quantum_ad_verbum_proprie_dictum_quod_oportet_poni))).
%   Ad 2: "knowledge" in "the word is knowledge" is not the act or
%   habit of the intellect, but what the intellect conceives in
%   knowing, begotten wisdom; and "thought" is said improperly for
%   contemplation.
solutio(st(i, 34, 1), 2, distinguo(notitia_essentialiter, sensus(de_notitia_pro_actu_vel_habitu_intellectus_accepta), sensus(de_notitia_pro_eo_quod_intellectus_concipit_cognoscendo))).
%   Ad 3: properly speaking, "to speak" is personal as "word" is; to be
%   spoken belongs to each person as the thing understood in the word;
%   Anselm took "to speak" improperly for "to understand".
solutio(st(i, 34, 1), 3, distinguo(quilibet_dicens_et_dicitur, sensus(si_dicere_improprie_pro_intelligere_et_dici_pro_re_in_verbo_intellecta_sumatur), sensus(proprie_loquendo_prout_dicere_est_proferre_verbum))).
%   Ad 4: "word" is taken there figuratively, for the effect of the
%   word, as one is said to do the king's word.
solutio(st(i, 34, 1), 4, distinguo(faciunt_verbum_eius, sensus(figurative_prout_effectus_verbi_dicitur_verbum), sensus(proprie_prout_verbum_significat_conceptum_intellectus))).

st_cite(personalia_proprie, 'nomina enim personalia proprie dicuntur in divinis, ut pater et filius', 'personal names are applied to God in a proper sense, as Father and Son').
st_cite(verbum_metaphorice, 'sed verbum metaphorice dicitur in divinis, ut Origenes dicit, super Ioannem; ergo verbum non est personale in divinis', 'but Word is applied to God metaphorically, as Origen says on John 1:1; therefore Word is not personal in God').
st_cite(verbum_notitia_cum_amore, 'secundum Augustinum, in libro de Trin., verbum est notitia cum amore; et secundum Anselmum, in Monol., dicere summo spiritui nihil aliud est quam cogitando intueri', 'according to Augustine (De Trin. ix), the Word is knowledge with love; and according to Anselm (Monol. lx), to speak is to the Supreme Spirit nothing but to see by thought').
st_cite(notitia_essentialiter, 'sed notitia et cogitatio et intuitus in divinis essentialiter dicuntur; ergo verbum non dicitur personaliter in divinis', 'but knowledge and thought, and sight, are essential terms in God; therefore Word is not a personal term in God').
st_cite(de_ratione_verbi_quod_dicatur, 'de ratione verbi est quod dicatur', 'it is essential to word to be spoken').
st_cite(quilibet_dicens_et_dicitur, 'sed, secundum Anselmum, sicut pater est intelligens, et filius est intelligens, et spiritus sanctus est intelligens; ita pater est dicens, filius est dicens, et spiritus sanctus est dicens; et similiter quilibet eorum dicitur; ergo nomen verbi essentialiter dicitur in divinis, et non personaliter', 'but, according to Anselm (Monol. lix), as the Father is intelligent, the Son is intelligent, and the Holy Ghost is intelligent, so the Father speaks, the Son speaks, and the Holy Ghost speaks; and likewise, each one of them is spoken; therefore, the name Word is applied to God essentially, and not in a personal sense').
st_cite(nulla_persona_facta, 'nulla persona divina est facta', 'no divine person is made').
st_cite(faciunt_verbum_eius, 'sed verbum Dei est aliquid factum, dicitur enim in Psalmo CXLVIII, ignis, grando, nix, glacies, spiritus procellarum, quae faciunt verbum eius; ergo verbum non est nomen personale in divinis', 'but the Word of God is something made; for it is said, Fire, hail, snow, ice, the storms which do His Word (Ps. 148:8); therefore the Word is not a personal name in God').
st_cite(sicut_filius_refertur, 'dicit Augustinus, in VII de Trin., sicut filius refertur ad patrem, ita et verbum ad id cuius est verbum', 'Augustine says (De Trin. vii): as the Son is related to the Father, so also is the Word to Him Whose Word He is').
st_cite(filius_personale_quia_relative, 'sed filius est nomen personale, quia relative dicitur; ergo et verbum', 'but the Son is a personal name, since it is said relatively; therefore so also is the Word').
st_cite(verbum_ab_alio_procedens, 'dicitur autem proprie verbum in Deo, secundum quod verbum significat conceptum intellectus; ipse autem conceptus cordis de ratione sua habet quod ab alio procedat, scilicet a notitia concipientis; unde verbum, secundum quod proprie dicitur in divinis, significat aliquid ab alio procedens', 'Word is applied to God in its proper sense, as signifying the concept of the intellect; now the concept of the heart has of its own nature to proceed from something other than itself, namely, from the knowledge of the one conceiving; hence Word, according as we use the term strictly of God, signifies something proceeding from another').
st_cite(ratio_nominum_personalium, 'quod pertinet ad rationem nominum personalium in divinis, eo quod personae divinae distinguuntur secundum originem; unde oportet quod nomen verbi, secundum quod proprie in divinis accipitur, non sumatur essentialiter, sed personaliter tantum', 'which belongs to the nature of personal terms in God, inasmuch as the divine persons are distinguished by origin; hence the term Word, according as applied to God in its strict sense, is not taken essentially, but personally only').

%   ================================================================
%   a.2  Utrum verbum sit proprium nomen filii.

conclusio(st(i, 34, 2), prop(a, nomen_verbi, the_proper_name_of_the_son)).

ratio(st(i, 34, 2), obj(1),
      [ filius_persona_subsistens - prop(a, the_proper_name_of_the_son, signifying_something_subsisting),
        verbum_non_subsistens - prop(e, nomen_verbi, signifying_something_subsisting) ],
      prop(e, nomen_verbi, the_proper_name_of_the_son)).
ratio(st(i, 34, 2), obj(2),
      [ per_modum_prolationis - if(prop(a, nomen_verbi, the_proper_name_of_the_son), prop(a, filius, proceeding_from_the_father_by_way_of_utterance)),
        haeresis_valentini - prop(e, filius, proceeding_from_the_father_by_way_of_utterance) ],
      prop(e, nomen_verbi, the_proper_name_of_the_son)).
ratio(st(i, 34, 2), obj(3),
      [ plures_proprietates - if(prop(a, nomen_verbi, the_proper_name_of_the_son), prop(a, god, having_more_properties_than_were_enumerated)),
        non_plures_quam_enumeratae - prop(e, god, having_more_properties_than_were_enumerated) ],
      prop(e, nomen_verbi, the_proper_name_of_the_son)).
ratio(st(i, 34, 2), obj(4),
      [ quicumque_intelligit_concipit - prop(a, understanding, conceiving_a_word_in_understanding),
        filius_intelligit - prop(a, filius, understanding),
        non_proprium_filii_verbum - if(prop(a, filius, conceiving_a_word_in_understanding), prop(e, nomen_verbi, the_proper_name_of_the_son)) ],
      prop(e, nomen_verbi, the_proper_name_of_the_son)).
ratio(st(i, 34, 2), obj(5),
      [ spiritus_verbum_filii - prop(a, spiritus_sanctus, called_the_word_of_the_son),
        non_proprium_filii - if(prop(a, spiritus_sanctus, called_the_word_of_the_son), prop(e, nomen_verbi, the_proper_name_of_the_son)) ],
      prop(e, nomen_verbi, the_proper_name_of_the_son)).
ratio(st(i, 34, 2), sed_contra,
      [ verbum_solus_filius - prop(a, nomen_verbi, the_proper_name_of_the_son) ],
      prop(a, nomen_verbi, the_proper_name_of_the_son)).
%   "Word" signifies an emanation of the intellect; the person who
%   proceeds by emanation of the intellect is called Son, and the
%   procession generation.
ratio(st(i, 34, 2), respondeo,
      [ emanatio_intellectus - prop(a, nomen_verbi, signifying_an_emanation_of_the_intellect),
        procedens_dicitur_filius - prop(a, signifying_an_emanation_of_the_intellect, the_proper_name_of_the_son) ],
      prop(a, nomen_verbi, the_proper_name_of_the_son)).
%   Ad 3: "Word" implies the same property as "Son", His nativity,
%   signified by diverse names to express His perfection diversely:
%   Son as connatural, Splendour as coeternal, Image as wholly like,
%   Word as immaterially begotten.
ratio(st(i, 34, 2), ad(3),
      [ eo_dicitur_verbum_quo_filius - prop(a, nomen_verbi, implying_the_same_property_as_the_name_son) ],
      prop(a, nomen_verbi, implying_the_same_property_as_the_name_son)).

%   Ad 1: in us to be and to understand are not the same; but God's
%   being is His understanding, so His Word is not an accident but
%   belongs to His nature, and subsists.
solutio(st(i, 34, 2), 1, distinguo(verbum_non_subsistens, sensus(de_verbis_nostris_quae_sunt_virtutes_animae), sensus(de_verbo_dei_quod_est_substantiale_et_in_hypostasi_ens))).
%   Ad 2: Valentinus was condemned not for saying the Son was born by
%   utterance, as the Arians slandered, but for the varied mode of
%   utterance he posited.
solutio(st(i, 34, 2), 2, distinguo(haeresis_valentini, sensus(secundum_varium_modum_prolationis_quem_valentinus_posuit), sensus(quia_filium_dixit_prolatione_natum))).
solutio(st(i, 34, 2), 3, nego(plures_proprietates)).
%   Ad 4: to understand is said essentially, and the Son is God begotten,
%   not God begetting; so He understands not as producing a word, but
%   as the Word proceeding.
solutio(st(i, 34, 2), 4, distinguo(quicumque_intelligit_concipit, sensus(de_intelligente_ut_producente_verbum), sensus(de_filio_qui_est_intelligens_ut_verbum_procedens))).
%   Ad 5: in "upholding all things by the word of His power" word is
%   taken figuratively for its effect; Basil spoke improperly and
%   figuratively, as whatever manifests another may be called its word.
solutio(st(i, 34, 2), 5, distinguo(spiritus_verbum_filii, sensus(improprie_et_figurate_prout_verbum_dicitur_omne_manifestativum), sensus(proprie_prout_verbum_significat_emanationem_intellectus))).

st_cite(filius_persona_subsistens, 'filius enim est persona subsistens in divinis', 'the Son is a subsisting person in God').
st_cite(verbum_non_subsistens, 'sed verbum non significat rem subsistentem, ut in nobis patet; ergo verbum non potest esse proprium nomen personae filii', 'but word does not signify a subsisting thing, as appears in ourselves; therefore word cannot be the proper name of the person of the Son').
st_cite(per_modum_prolationis, 'verbum prolatione quadam procedit a dicente; si ergo filius est proprie verbum, non procedit a patre nisi per modum prolationis', 'the word proceeds from the speaker by being uttered; therefore if the Son is properly the word, He proceeds from the Father, by way only of utterance').
st_cite(haeresis_valentini, 'quod est haeresis Valentini, ut patet per Augustinum, in libro de haeresibus', 'which is the heresy of Valentine; as appears from Augustine (De Haeres. xi)').
st_cite(plures_proprietates, 'omne nomen proprium alicuius personae significat proprietatem aliquam eius; si igitur verbum sit proprium nomen filii, significabit aliquam proprietatem eius; et sic erunt plures proprietates in divinis quam supra enumeratae sunt', 'every proper name of a person signifies some property of that person; therefore, if the Word is the Son''s proper name, it signifies some property of His; and thus there will be several more properties in God than those above mentioned').
st_cite(non_plures_quam_enumeratae, '(implicitum:) non sunt plures proprietates in divinis quam supra enumeratae sunt', '(implied:) there are not more properties in God than those above mentioned').
st_cite(quicumque_intelligit_concipit, 'quicumque intelligit, intelligendo concipit verbum', 'whoever understands conceives a word in the act of understanding').
st_cite(filius_intelligit, 'sed filius intelligit', 'but the Son understands').
st_cite(non_proprium_filii_verbum, 'ergo filii est aliquod verbum; et sic non est proprium filii esse verbum', 'therefore some word belongs to the Son; and consequently to be Word is not proper to the Son').
st_cite(spiritus_verbum_filii, 'Hebr. I dicitur de filio, portans omnia verbo virtutis suae, ex quo Basilius accipit quod spiritus sanctus sit verbum filii', 'it is said of the Son (Heb. 1:3): bearing all things by the word of His power; whence Basil infers (Cont. Eunom. v, 11) that the Holy Ghost is the Son''s Word').
st_cite(non_proprium_filii, 'non est ergo proprium filii esse verbum', 'therefore to be Word is not proper to the Son').
st_cite(verbum_solus_filius, 'Augustinus dicit, VI de Trin., verbum solus filius accipitur', 'Augustine says (De Trin. vi, 11): by Word we understand the Son alone').
st_cite(emanatio_intellectus, 'verbum proprie dictum in divinis personaliter accipitur; significat enim quandam emanationem intellectus', 'Word, said of God in its proper sense, is used personally; for it signifies an emanation of the intellect').
st_cite(procedens_dicitur_filius, 'persona autem quae procedit in divinis secundum emanationem intellectus, dicitur filius, et huiusmodi processio dicitur generatio; unde relinquitur quod solus filius proprie dicatur verbum in divinis', 'the person Who proceeds in God, by way of emanation of the intellect, is called the Son; and this procession is called generation; hence it follows that the Son alone is properly called Word in God').
st_cite(eo_dicitur_verbum_quo_filius, 'in nomine verbi eadem proprietas importatur quae in nomine filii, unde dicit Augustinus, eo dicitur verbum, quo filius; ipsa enim nativitas filii, quae est proprietas personalis eius, diversis nominibus significatur, quae filio attribuuntur ad exprimendum diversimode perfectionem eius', 'the name Word implies the same property as the name Son; hence Augustine says (De Trin. vii, 11): Word and Son express the same; for the Son''s nativity, which is His personal property, is signified by different names, which are attributed to the Son to express His perfection in various ways').

%   ================================================================
%   a.3  Utrum in nomine verbi importetur respectus ad creaturam.

conclusio(st(i, 34, 3), prop(a, nomen_verbi, implying_a_relation_to_creatures)).

ratio(st(i, 34, 3), obj(1),
      [ connotans_effectum_essentialiter - prop(a, implying_a_relation_to_creatures, said_essentially_of_god),
        verbum_personaliter - prop(e, nomen_verbi, said_essentially_of_god) ],
      prop(e, nomen_verbi, implying_a_relation_to_creatures)).
ratio(st(i, 34, 3), obj(2),
      [ respectus_ex_tempore - prop(a, implying_a_relation_to_creatures, said_of_god_from_time),
        verbum_ab_aeterno - prop(e, nomen_verbi, said_of_god_from_time) ],
      prop(e, nomen_verbi, implying_a_relation_to_creatures)).
ratio(st(i, 34, 3), obj(3),
      [ procedat_a_creatura - if(prop(a, nomen_verbi, implying_a_relation_to_creatures), prop(a, nomen_verbi, signifying_something_proceeding_from_creatures)),
        non_procedit_a_creatura - prop(e, nomen_verbi, signifying_something_proceeding_from_creatures) ],
      prop(e, nomen_verbi, implying_a_relation_to_creatures)).
ratio(st(i, 34, 3), obj(4),
      [ sicut_ideae_plures - if(prop(a, nomen_verbi, implying_a_relation_to_creatures), prop(a, god, having_many_words)),
        non_plura_verba - prop(e, god, having_many_words) ],
      prop(e, nomen_verbi, implying_a_relation_to_creatures)).
ratio(st(i, 34, 3), obj(5),
      [ respectus_ad_non_entia - if(prop(a, nomen_verbi, implying_a_relation_to_creatures), prop(a, nomen_verbi, implying_a_relation_to_non_beings)),
        quod_videtur_falsum - prop(e, nomen_verbi, implying_a_relation_to_non_beings) ],
      prop(e, nomen_verbi, implying_a_relation_to_creatures)).
ratio(st(i, 34, 3), sed_contra,
      [ respectus_ad_facta - prop(a, nomen_verbi, implying_a_relation_to_creatures) ],
      prop(a, nomen_verbi, implying_a_relation_to_creatures)).
%   God, knowing Himself, knows every creature; the word conceived
%   represents all that is actually understood; God understands Himself
%   and all things by one act, so His one Word is expressive of the
%   Father and of creatures, and of these also operative.
ratio(st(i, 34, 3), respondeo,
      [ unicum_verbum_expressivum - prop(a, nomen_verbi, signifying_the_one_word_expressive_of_all_that_god_understands_by_one_act),
        deus_cognoscendo_se - prop(a, signifying_the_one_word_expressive_of_all_that_god_understands_by_one_act, implying_a_relation_to_creatures) ],
      prop(a, nomen_verbi, implying_a_relation_to_creatures)).
%   Ad 2: names implying a relation that follows an action passing into
%   an exterior effect (to create, to govern) are said from time; those
%   following an action remaining in the agent (to know, to will) are
%   not, and such is the relation "Word" implies.
ratio(st(i, 34, 3), ad(2),
      [ relatio_actionem_manentem - prop(a, nomen_verbi, implying_a_relation_following_an_action_remaining_in_the_agent),
        talia_non_ex_tempore - prop(e, implying_a_relation_following_an_action_remaining_in_the_agent, said_of_god_from_time) ],
      prop(e, nomen_verbi, said_of_god_from_time)).
%   Ad 3: God knows creatures not by knowledge received from them, but
%   by His essence.
ratio(st(i, 34, 3), ad(3),
      [ per_essentiam_suam - prop(a, nomen_verbi, expressive_of_creatures_without_proceeding_from_them) ],
      prop(a, nomen_verbi, expressive_of_creatures_without_proceeding_from_them)).
%   Ad 4: "idea" is imposed chiefly to signify the relation to
%   creatures, so is said in the plural and is not personal; "Word" is
%   imposed chiefly to signify the relation to the speaker, and
%   consequently to creatures.
ratio(st(i, 34, 3), ad(4),
      [ nomen_ideae_et_nomen_verbi - prop(a, nomen_verbi, imposed_chiefly_to_signify_the_relation_to_the_speaker_and_consequently_to_creatures) ],
      prop(a, nomen_verbi, imposed_chiefly_to_signify_the_relation_to_the_speaker_and_consequently_to_creatures)).

%   Ad 1: the name of a person includes the nature obliquely; as to the
%   personal relation no relation to creatures is implied, but it is as
%   to what pertains to the nature: the Son is properly begotten God,
%   begotten Creator.
solutio(st(i, 34, 3), 1, distinguo(connotans_effectum_essentialiter, sensus(quantum_ad_id_quod_in_nomine_pertinet_ad_naturam), sensus(ita_ut_nomen_personale_essentiam_in_significatione_includere_non_possit))).
%   Ad 2: "nec est verum quod nomina importantia relationem Dei ad
%   creaturas, omnia dicantur ex tempore".
solutio(st(i, 34, 3), 2, nego(respectus_ex_tempore)).
solutio(st(i, 34, 3), 3, nego(procedat_a_creatura)).
solutio(st(i, 34, 3), 4, nego(sicut_ideae_plures)).
%   Ad 5: as God's knowledge is of non-beings, so is His Word; but the
%   Word is of beings as expressive and operative, of non-beings as
%   expressive and manifestative.
solutio(st(i, 34, 3), 5, distinguo(quod_videtur_falsum, sensus(ut_expressivum_et_factivum), sensus(ut_expressivum_et_manifestativum))).

st_cite(connotans_effectum_essentialiter, 'omne enim nomen connotans effectum in creatura, essentialiter in divinis dicitur', 'every name that connotes some effect in creatures, is said of God essentially').
st_cite(verbum_personaliter, 'sed verbum non dicitur essentialiter, sed personaliter, ut dictum est; ergo verbum non importat respectum ad creaturam', 'but Word is not said essentially, but personally; therefore Word does not imply relation to creatures').
st_cite(respectus_ex_tempore, 'quae important respectum ad creaturas, dicuntur de Deo ex tempore, ut dominus et creator', 'whatever implies relation to creatures is said of God in time; as Lord and Creator').
st_cite(verbum_ab_aeterno, 'sed verbum dicitur de Deo ab aeterno; ergo non importat respectum ad creaturam', 'but Word is said of God from eternity; therefore it does not imply relation to the creature').
st_cite(procedat_a_creatura, 'verbum importat respectum ad id a quo procedit; si ergo importat respectum ad creaturam, sequitur quod procedat a creatura', 'Word implies relation to the source whence it proceeds; therefore, if it implies relation to the creature, it follows that the Word proceeds from the creature').
st_cite(non_procedit_a_creatura, '(implicitum:) verbum non procedit a creatura', '(implied:) the Word does not proceed from the creature').
st_cite(sicut_ideae_plures, 'ideae sunt plures secundum diversos respectus ad creaturas; si igitur verbum importat respectum ad creaturas, sequitur quod in Deo non sit unum verbum tantum, sed plura', 'ideas in God are many according to their various relations to creatures; therefore if Word imports relation to creatures, it follows that in God there is not one Word only, but many').
st_cite(non_plura_verba, '(implicitum:) in Deo est unum verbum tantum', '(implied:) in God there is one Word only').
st_cite(respectus_ad_non_entia, 'si verbum importat respectum ad creaturam, hoc non est nisi inquantum creaturae cognoscuntur a Deo; sed Deus non solum cognoscit entia, sed etiam non entia; ergo in verbo importabitur respectus ad non entia', 'if Word imports relation to the creature, this can only be because creatures are known by God; but God does not know beings only; He knows also non-beings; therefore in the Word are implied relations to non-beings').
st_cite(quod_videtur_falsum, 'quod videtur falsum', 'which appears to be false').
st_cite(respectus_ad_facta, 'dicit Augustinus, in libro octoginta trium quaest., quod in nomine verbi significatur non solum respectus ad patrem, sed etiam ad illa quae per verbum facta sunt operativa potentia', 'Augustine says (Qq. lxxxiii, qu. 63), that the name Word signifies not only relation to the Father, but also relation to those beings which are made through the Word, by His operative power').
st_cite(unicum_verbum_expressivum, 'sed quia Deus uno actu et se et omnia intelligit, unicum verbum eius est expressivum non solum patris, sed etiam creaturarum', 'but because God by one act understands Himself and all things, His one only Word is expressive not only of the Father, but of all creatures').
st_cite(deus_cognoscendo_se, 'in verbo importatur respectus ad creaturam; Deus enim, cognoscendo se, cognoscit omnem creaturam; verbum autem in mente conceptum, est repraesentativum omnis eius quod actu intelligitur', 'Word implies relation to creatures; for God by knowing Himself, knows every creature; now the word conceived in the mind is representative of everything that is actually understood').
st_cite(relatio_actionem_manentem, 'quaedam vero relationem quae consequitur actionem non transeuntem in exteriorem effectum, sed manentem in agente, ut scire et velle; et huiusmodi relatio ad creaturam importatur in nomine verbi', 'some import a relation which follows from an action which does not pass into an exterior effect, but abides in the agent, as to know and to will; and it is this kind of relation to creatures that is implied in the name of the Word').
st_cite(talia_non_ex_tempore, 'et talia non dicuntur de Deo ex tempore; nec est verum quod nomina importantia relationem Dei ad creaturas, omnia dicantur ex tempore, sed sola illa nomina quae important relationem consequentem actionem Dei in exteriorem effectum transeuntem, ex tempore dicuntur', 'such are not applied to God in time; and it is not true that all names which import the relation of God to creatures are applied to Him in time; but only those names are applied in time which import relation following on the action of God passing into exterior effect').
st_cite(per_essentiam_suam, 'creaturae non cognoscuntur a Deo per scientiam a creaturis acceptam, sed per essentiam suam; unde non oportet quod a creaturis procedat verbum, licet verbum sit expressivum creaturarum', 'creatures are known to God not by a knowledge derived from the creatures themselves, but by His own essence; hence it is not necessary that the Word should proceed from creatures, although the Word is expressive of creatures').
st_cite(nomen_ideae_et_nomen_verbi, 'nomen ideae principaliter est impositum ad significandum respectum ad creaturam, et ideo pluraliter dicitur in divinis, neque est personale; sed nomen verbi principaliter impositum est ad significandam relationem ad dicentem, et ex consequenti ad creaturas, inquantum Deus, intelligendo se, intelligit omnem creaturam; et propter hoc in divinis est unicum tantum verbum, et personaliter dictum', 'the name of Idea is imposed chiefly to signify relation to creatures; and therefore it is applied in a plural sense to God; and it is not said personally; but the name of Word is imposed chiefly to signify relation to the speaker, and consequently, relation to creatures, inasmuch as God, by understanding Himself, understands every creature; and so there is only one Word in God, and that is a personal one').
