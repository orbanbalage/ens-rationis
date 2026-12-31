/*  summa/prima_pars/q051.pl -- I q.51, De comparatione angelorum ad
    corpora: the arguments of the three articles.

    Angels have no bodies naturally united to them: the human soul is
    united to a body because it is imperfect among intellectual
    substances, and where there is the imperfect there is the perfect,
    intellectual substances separate from bodies (a.1).  They sometimes
    assume bodies, since Scripture shows them seen by all, which is
    bodily sight (a.2).  They do not exercise vital functions in assumed
    bodies as to what is proper to the living, for what has the faculty
    has the action (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angeli habeant corpora naturaliter sibi unita.

conclusio(st(i, 51, 1), prop(e, angel, having_a_body_naturally_united_to_it)).

ratio(st(i, 51, 1), obj(1),
      [ omnis_spiritus_creatus_indiget_corpore - prop(a, angel, needing_a_corporeal_substance),
        quod_indiget_corpore_habet_unitum - prop(a, needing_a_corporeal_substance, having_a_body_naturally_united_to_it) ],
      prop(a, angel, having_a_body_naturally_united_to_it)).
ratio(st(i, 51, 1), obj(2),
      [ angelus_rationale_animal - prop(a, angel, a_rational_animal),
        omne_animal_ex_corpore_et_anima - prop(a, a_rational_animal, having_a_body_naturally_united_to_it) ],
      prop(a, angel, having_a_body_naturally_united_to_it)).
ratio(st(i, 51, 1), obj(3),
      [ perfectior_vita_in_angelis - prop(a, angel, living_more_perfectly_than_souls),
        anima_vivificat_corpus - prop(a, living_more_perfectly_than_souls, having_a_body_naturally_united_to_it) ],
      prop(a, angel, having_a_body_naturally_united_to_it)).
ratio(st(i, 51, 1), sed_contra,
      [ angeli_sicut_incorporales - prop(e, angel, having_a_body_naturally_united_to_it) ],
      prop(e, angel, having_a_body_naturally_united_to_it)).
%   To have a body united is not of the nature of an intellectual
%   substance as such; it befits the human soul, which is imperfect
%   and acquires knowledge through the senses; where there is the
%   imperfect, the perfect pre-exists: intellectual substances not
%   needing to acquire knowledge from sensible things, separate from
%   bodies; these we call angels.
ratio(st(i, 51, 1), respondeo,
      [ substantiae_perfectae_intellectuales - prop(a, angel, a_perfect_intellectual_substance_not_needing_the_senses),
        aliquae_a_corporibus_separatae - prop(e, a_perfect_intellectual_substance_not_needing_the_senses, having_a_body_naturally_united_to_it) ],
      prop(e, angel, having_a_body_naturally_united_to_it)).

%   Ad 1: Origen followed the opinion that all is body; Bernard means
%   created spirits need a bodily instrument assumed for some purpose,
%   not naturally united; Augustine uses the Platonists' opinion.
%   Ad 3: to give life effectively is a perfection simply; to give life
%   formally belongs to a substance that is part of some nature; so the
%   intellectual substance not united to a body is the more perfect.
ratio(st(i, 51, 1), ad(3),
      [ substantia_non_unita_perfectior - prop(a, angel, living_more_perfectly_than_souls) ],
      prop(a, angel, living_more_perfectly_than_souls)).

solutio(st(i, 51, 1), 1, distinguo(omnis_spiritus_creatus_indiget_corpore, sensus(corpore_ad_aliquid_assumpto), sensus(corpore_naturaliter_unito))).
solutio(st(i, 51, 1), 2, distinguo(angelus_rationale_animal, sensus(metaphorice_propter_similitudinem_rationis), sensus(proprie))).
solutio(st(i, 51, 1), 3, nego(anima_vivificat_corpus)).

st_cite(omnis_spiritus_creatus_indiget_corpore, 'Bernardus etiam dicit, in VI homilia super Cant., demus Deo soli, sicut immortalitatem sic incorporeitatem, ... liquet autem omnem spiritum creatum corporeo indigere solatio', 'Bernard likewise says (Hom. vi super Cant.): Let us assign incorporeity to God alone even as we do immortality; ... but it is clear that every created spirit needs corporeal substance').
st_cite(quod_indiget_corpore_habet_unitum, 'Augustinus etiam dicit, super Gen. ad Litt., Daemones aerea dicuntur animalia, quia corporum aereorum natura vigent; eadem autem est natura Daemonis et Angeli; ergo Angeli habent corpora naturaliter sibi unita', 'Augustine also says (Gen. ad lit. iii): The demons are called animals of the atmosphere because their nature is akin to that of aerial bodies; but the nature of demon and angel is the same; therefore angels have bodies naturally united to them').
st_cite(angelus_rationale_animal, 'Gregorius, in homilia Epiphaniae, nominat Angelum rationale animal', 'Gregory (Hom. x in Ev.) calls an angel a rational animal').
st_cite(omne_animal_ex_corpore_et_anima, 'omne autem animal componitur ex corpore et anima; ergo Angeli habent corpora naturaliter sibi unita', 'but every animal is composed of body and soul; therefore angels have bodies naturally united to them').
st_cite(perfectior_vita_in_angelis, 'perfectior est vita in Angelis quam in animabus', 'life is more perfect in the angels than in souls').
st_cite(anima_vivificat_corpus, 'sed anima non solum vivit, sed etiam vivificat corpus; ergo Angeli vivificant corpora naturaliter sibi unita', 'but the soul not only lives, but gives life to the body; therefore the angels animate bodies which are naturally united to them').
st_cite(substantia_non_unita_perfectior, 'vivificare effective simpliciter perfectionis est; ... sed vivificare formaliter est substantiae quae est pars alicuius naturae, et non habentis in se integram naturam speciei; unde substantia intellectualis quae non est unita corpori, est perfectior quam ea quae est corpori unita', 'to give life effectively is a perfection simply speaking; ... but to give life formally belongs to a substance which is part of some nature, and which has not within itself the full nature of the species; hence an intellectual substance which is not united to a body is more perfect than one which is united to a body').
st_cite(angeli_sicut_incorporales, 'Dionysius, IV cap. de Div. Nom., quod Angeli sicut incorporales intelliguntur', 'Dionysius says (Div. Nom. iv) that the angels are understood to be incorporeal').
st_cite(substantiae_perfectae_intellectuales, 'in quocumque autem genere invenitur aliquid imperfectum, oportet praeexistere aliquid perfectum in genere illo; sunt igitur aliquae substantiae perfectae intellectuales in natura intellectuali, non indigentes acquirere scientiam a sensibilibus rebus', 'but whenever we find something imperfect in any genus we must presuppose something perfect in that genus; therefore in the intellectual nature there are some perfectly intellectual substances, which do not need to acquire knowledge from sensible things').
st_cite(aliquae_a_corporibus_separatae, 'habere corpus unitum non est de ratione substantiae intellectualis inquantum huiusmodi; ... non igitur omnes substantiae intellectuales sunt unitae corporibus; sed aliquae sunt a corporibus separatae; et has dicimus Angelos', 'to have a body united to it is not of the nature of an intellectual substance, as such; ... consequently not all intellectual substances are united to bodies; but some are quite separated from bodies, and these we call angels').

%   ================================================================
%   a.2  Utrum Angeli assumant corpora.

conclusio(st(i, 51, 2), prop(a, angeli, sometimes_assuming_bodies)).

ratio(st(i, 51, 2), obj(1),
      [ in_opere_angeli_nihil_superfluum - prop(e, angeli, doing_anything_superfluous),
        superfluum_esset_assumere - prop(a, sometimes_assuming_bodies, doing_anything_superfluous) ],
      prop(e, angeli, sometimes_assuming_bodies)).
ratio(st(i, 51, 2), obj(2),
      [ omnis_assumptio_ad_unionem - prop(a, sometimes_assuming_bodies, uniting_a_body_to_themselves),
        corpus_non_unitur_ut_formae_nec_ut_motori - prop(e, angeli, uniting_a_body_to_themselves) ],
      prop(e, angeli, sometimes_assuming_bodies)).
ratio(st(i, 51, 2), obj(3),
      [ non_de_terra_aqua_igne_aere - prop(e, angeli, assuming_bodies_from_some_element),
        quod_assumit_ex_elemento_assumit - prop(a, sometimes_assuming_bodies, assuming_bodies_from_some_element) ],
      prop(e, angeli, sometimes_assuming_bodies)).
ratio(st(i, 51, 2), sed_contra,
      [ in_assumptis_corporibus_abrahae - prop(a, angeli, sometimes_assuming_bodies) ],
      prop(a, angeli, sometimes_assuming_bodies)).
%   Scripture brings in angels seen by all, which is bodily sight, by
%   which only a body is seen; angels are not bodies nor have bodies
%   naturally united; so they sometimes assume bodies.
ratio(st(i, 51, 2), respondeo,
      [ visi_ab_omnibus - prop(a, angeli, appearing_so_as_to_be_seen_by_all_in_bodily_vision),
        relinquitur_quod_corpora_assumant - prop(a, appearing_so_as_to_be_seen_by_all_in_bodily_vision, sometimes_assuming_bodies) ],
      prop(a, angeli, sometimes_assuming_bodies)).

%   Ad 1: angels need an assumed body not for themselves but for us.
solutio(st(i, 51, 2), 1, distinguo(superfluum_esset_assumere, sensus(si_assumerent_propter_seipsos), sensus(cum_assumant_propter_nos))).
%   Ad 2: the assumed body is united to the angel neither as form nor
%   merely as mover, but as mover represented by the assumed body.
solutio(st(i, 51, 2), 2, distinguo(corpus_non_unitur_ut_formae_nec_ut_motori, sensus(neque_ut_formae_neque_solum_ut_motori), sensus(ut_motori_repraesentato_per_corpus_assumptum))).
%   Ad 3: air in its rarity has no shape or colour, but condensed by
%   divine power it can be shaped and coloured, as in clouds.
solutio(st(i, 51, 2), 3, distinguo(non_de_terra_aqua_igne_aere, sensus(de_aere_in_sua_raritate_manente), sensus(de_aere_condensato_virtute_divina))).

st_cite(in_opere_angeli_nihil_superfluum, 'in opere enim Angeli nihil est superfluum; sicut neque in opere naturae', 'for there is nothing superfluous in the work of an angel, as there is nothing of the kind in the work of nature').
st_cite(superfluum_esset_assumere, 'sed superfluum esset quod Angeli corpora assumerent, Angelus enim non indiget corpore, cum eius virtus omnem virtutem corporis excedat; ergo Angelus non assumit corpus', 'but it would be superfluous for the angels to assume bodies, because an angel has no need for a body, since his own power exceeds all bodily power; therefore an angel does not assume a body').
st_cite(omnis_assumptio_ad_unionem, 'omnis assumptio ad aliquam unionem terminatur, quia assumere dicitur quasi ad se sumere', 'every assumption is terminated in some union; because to assume implies a taking to oneself').
st_cite(corpus_non_unitur_ut_formae_nec_ut_motori, 'sed corpus non unitur Angelo ut formae, sicut dictum est; ex eo autem quod unitur sibi ut motori, non dicitur assumi; ... ergo Angeli non assumunt corpora', 'but a body is not united to an angel as to a form, as stated; while in so far as it is united to the angel as to a mover, it is not said to be assumed; ... therefore the angels do not assume bodies').
st_cite(non_de_terra_aqua_igne_aere, 'Angeli non assumunt corpora de terra vel aqua, quia non subito disparerent; neque iterum de igne, quia comburerent ea quae contingerent; neque iterum ex aere, quia aer infigurabilis est et incolorabilis', 'angels do not assume bodies from the earth or water, or they could not suddenly disappear; nor again from fire, otherwise they would burn whatever things they touched; nor again from air, because air is without shape or color').
st_cite(quod_assumit_ex_elemento_assumit, '(implicitum:) quidquid corpus assumit, ex aliquo elemento assumit; ergo Angeli corpora non assumunt', '(implicit:) whatever assumes a body assumes it from some element; therefore the angels do not assume bodies').
st_cite(in_assumptis_corporibus_abrahae, 'Augustinus dicit, XVI de Civ. Dei, quod Angeli in assumptis corporibus Abrahae apparuerunt', 'Augustine says (De Civ. Dei xvi) that angels appeared to Abraham under assumed bodies').
st_cite(visi_ab_omnibus, 'Scriptura autem divina sic introducit interdum Angelos apparentes, ut communiter ab omnibus viderentur; ... ex quo manifestum fit huiusmodi contigisse secundum corpoream visionem, qua videtur id quod positum est extra videntem', 'yet Divine Scripture from time to time introduces angels so apparent as to be seen commonly by all; ... from all this it is clearly shown that such apparitions were beheld by bodily vision, whereby the object seen exists outside the person beholding it').
st_cite(relinquitur_quod_corpora_assumant, 'tali autem visione non videtur nisi corpus; cum igitur Angeli neque corpora sint, neque habeant corpora naturaliter sibi unita, ut ex dictis patet, relinquitur quod interdum corpora assumant', 'now by such a vision only bodies can be beheld; since, then, the angels are not bodies, nor have they bodies naturally united with them, as is clear from what has been said, it follows that they sometimes assume bodies').

%   ================================================================
%   a.3  Utrum Angeli in corporibus assumptis exerceant opera vitae.

conclusio(st(i, 51, 3), prop(e, angeli, exercising_vital_functions_in_assumed_bodies)).

ratio(st(i, 51, 3), obj(1),
      [ esset_fictio - if(prop(e, angeli, exercising_vital_functions_in_assumed_bodies), prop(a, angeli, using_pretence)),
        angelos_veritatis_non_decet_fictio - prop(e, angeli, using_pretence) ],
      prop(a, angeli, exercising_vital_functions_in_assumed_bodies)).
ratio(st(i, 51, 3), obj(2),
      [ frustra_formarentur_organa - if(prop(e, angeli, exercising_vital_functions_in_assumed_bodies), prop(a, angeli, fashioning_organs_in_vain)),
        in_operibus_angeli_nihil_frustra - prop(e, angeli, fashioning_organs_in_vain) ],
      prop(a, angeli, exercising_vital_functions_in_assumed_bodies)).
ratio(st(i, 51, 3), obj(3),
      [ moveri_motu_processivo_opus_vitae - prop(a, moving_hither_and_thither_in_assumed_bodies, exercising_vital_functions_in_assumed_bodies),
        angeli_apparent_moveri - prop(a, angeli, moving_hither_and_thither_in_assumed_bodies) ],
      prop(a, angeli, exercising_vital_functions_in_assumed_bodies)).
ratio(st(i, 51, 3), obj(4),
      [ locutio_opus_viventis - prop(a, speaking_in_assumed_bodies, exercising_vital_functions_in_assumed_bodies),
        angeli_locuti_in_corporibus - prop(a, angeli, speaking_in_assumed_bodies) ],
      prop(a, angeli, exercising_vital_functions_in_assumed_bodies)).
ratio(st(i, 51, 3), obj(5),
      [ comedere_opus_animalis - prop(a, eating_in_assumed_bodies, exercising_vital_functions_in_assumed_bodies),
        angeli_comederunt - prop(a, angeli, eating_in_assumed_bodies) ],
      prop(a, angeli, exercising_vital_functions_in_assumed_bodies)).
ratio(st(i, 51, 3), obj(6),
      [ generare_actus_vitae - prop(a, begetting_men_in_assumed_bodies, exercising_vital_functions_in_assumed_bodies),
        filii_dei_ad_filias_hominum - prop(a, angeli, begetting_men_in_assumed_bodies) ],
      prop(a, angeli, exercising_vital_functions_in_assumed_bodies)).
ratio(st(i, 51, 3), sed_contra,
      [ corpora_assumpta_non_vivunt - prop(e, angeli, exercising_vital_functions_in_assumed_bodies) ],
      prop(e, angeli, exercising_vital_functions_in_assumed_bodies)).
%   Vital functions can be done in assumed bodies as to what they have
%   in common with other operations (sound, movement), not as to what
%   is proper to the living; for what has the faculty has the action.
ratio(st(i, 51, 3), respondeo,
      [ angeli_non_vivificant_corpora_assumpta - prop(a, angeli, not_giving_life_to_the_bodies_they_assume),
        cuius_est_potentia_eius_est_actio - prop(e, not_giving_life_to_the_bodies_they_assume, exercising_vital_functions_in_assumed_bodies) ],
      prop(e, angeli, exercising_vital_functions_in_assumed_bodies)).
%   Ad 1: the bodies are assumed only that the spiritual properties and
%   works of the angels may be signified by those of man.
ratio(st(i, 51, 3), ad(1),
      [ ut_spirituales_proprietates_designentur - prop(a, angeli, assuming_bodies_to_signify_their_spiritual_properties) ],
      prop(a, angeli, assuming_bodies_to_signify_their_spiritual_properties)).
%   Ad 2: sensation is wholly a vital function; the organs are formed
%   to signify the spiritual powers of the angels.
ratio(st(i, 51, 3), ad(2),
      [ sentire_totaliter_opus_vitae - prop(a, angeli, fashioning_organs_to_signify_their_spiritual_powers) ],
      prop(a, angeli, fashioning_organs_to_signify_their_spiritual_powers)).
%   Ad 6: by the sons of God are meant the sons of Seth; the holy
%   angels could in no way so fall.
ratio(st(i, 51, 3), ad(6),
      [ filii_dei_filii_seth - prop(e, angeli, begetting_men_in_assumed_bodies) ],
      prop(e, angeli, begetting_men_in_assumed_bodies)).

solutio(st(i, 51, 3), 1, distinguo(esset_fictio, sensus(si_assumerentur_ad_adstruendum_quod_sint_homines_viventes), sensus(cum_assumantur_ut_spirituales_proprietates_designentur))).
solutio(st(i, 51, 3), 2, distinguo(frustra_formarentur_organa, sensus(si_organa_formarentur_ut_per_ea_sentiatur), sensus(cum_formentur_ut_virtutes_spirituales_designentur))).
%   Ad 3: movement from a united mover is a proper function of life;
%   the assumed bodies are not so moved, the angels not being their
%   forms.
solutio(st(i, 51, 3), 3, distinguo(moveri_motu_processivo_opus_vitae, sensus(de_motu_a_motore_coniuncto), sensus(de_motu_quo_moventur_corpora_assumpta))).
%   Ad 4: properly they do not speak, but form sounds in the air like
%   human voices.
solutio(st(i, 51, 3), 4, distinguo(angeli_locuti_in_corporibus, sensus(formando_sonos_in_aere_similes_vocibus_humanis), sensus(proprie_loquendo))).
%   Ad 5: theirs was not true eating, but figurative of spiritual
%   eating.
solutio(st(i, 51, 3), 5, distinguo(angeli_comederunt, sensus(comestione_figurativa_spiritualis_comestionis), sensus(vera_comestione))).
solutio(st(i, 51, 3), 6, nego(filii_dei_ad_filias_hominum)).

st_cite(esset_fictio, 'angelos enim veritatis non decet aliqua fictio; esset autem fictio, si corpus ab eis assumptum, quod vivum videtur et opera vitae habens, non haberet huiusmodi', 'for pretence is unbecoming in angels of truth; but it would be pretence if the body assumed by them, which seems to live and to exercise vital functions, did not possess these functions').
st_cite(angelos_veritatis_non_decet_fictio, 'angelos veritatis non decet aliqua fictio; ergo Angeli in assumpto corpore opera vitae exercent', 'pretence is unbecoming in angels of truth; therefore the angels exercise functions of life in the assumed body').
st_cite(frustra_formarentur_organa, 'frustra autem in corpore assumpto per Angelum formarentur oculi et nares et alia sensuum instrumenta, nisi per ea Angelus sentiret', 'but eyes, nostrils, and the other instruments of the senses, would be fashioned without a purpose in the body assumed by the angel, if he perceived nothing by their means').
st_cite(in_operibus_angeli_nihil_frustra, 'in operibus Angeli non sunt aliqua frustra; ... ergo Angelus sentit per corpus assumptum, quod est propriissimum opus vitae', 'in the works of the angels there is nothing without a purpose; ... consequently, the angel perceives by the assumed body; and this is the most special function of life').
st_cite(moveri_motu_processivo_opus_vitae, 'moveri motu processivo est unum de operibus vitae, ut patet in II de anima', 'to move hither and thither is one of the functions of life, as the Philosopher says (De Anima ii)').
st_cite(angeli_apparent_moveri, 'manifeste autem Angeli apparent in assumptis corporibus moveri; dicitur enim Gen. XVIII, quod Abraham simul gradiebatur, deducens Angelos qui ei apparuerant', 'but the angels are manifestly seen to move in their assumed bodies; for it was said (Gn. 18:16) that Abraham walked with the angels, who had appeared to him, bringing them on the way').
st_cite(locutio_opus_viventis, 'locutio est opus viventis, fit enim per vocem, quae est sonus ab ore animalis prolatus ut dicitur in II de anima', 'speech is the function of a living subject, for it is produced by the voice, while the voice itself is a sound conveyed from the mouth').
st_cite(angeli_locuti_in_corporibus, 'manifestum est autem ex multis locis Scripturae, Angelos in assumptis corporibus locutos fuisse', 'but it is evident from many passages of Sacred Scripture that angels spoke in assumed bodies').
st_cite(comedere_opus_animalis, 'comedere est proprium opus animalis, unde dominus post resurrectionem, in argumentum resumptae vitae, cum discipulis manducavit, ut habetur Lucae ultimo', 'eating is a purely animal function; hence the Lord after His Resurrection ate with His disciples in proof of having resumed life (Lk. 24)').
st_cite(angeli_comederunt, 'sed Angeli in assumptis corporibus apparentes comederunt, et Abraham eis cibos obtulit, quos tamen prius adoraverat, ut habetur Gen. XVIII', 'now when angels appeared in their assumed bodies they ate, and Abraham offered them food, after having previously adored them as God (Gn. 18)').
st_cite(generare_actus_vitae, 'generare hominem est actus vitae', 'to beget offspring is a vital act').
st_cite(filii_dei_ad_filias_hominum, 'sed hoc competit Angelis in assumptis corporibus dicitur enim Gen. VI, postquam ingressi sunt filii Dei ad filias hominum, illaeque genuerunt, isti sunt potentes a saeculo viri famosi', 'but this has befallen the angels in their assumed bodies; for it is related: After the sons of God went in to the daughters of men, and they brought forth children, these are the mighty men of old, men of renown (Gn. 6:4)').
st_cite(corpora_assumpta_non_vivunt, 'corpora assumpta ab Angelis non vivunt, ut supra dictum est; ergo nec opera vitae per ea exerceri possunt', 'the bodies assumed by angels have no life, as was stated in the previous article; therefore they cannot exercise functions of life through assumed bodies').
st_cite(angeli_non_vivificant_corpora_assumpta, '(implicitum:) corpora assumpta ab Angelis non vivunt, ut in sed contra dicitur; quantum ergo ad id quod est commune utrisque operibus, possunt opera vitae fieri ab Angelis per corpora assumpta; non autem quantum ad id quod est proprium viventium', '(implicit:) the bodies assumed by angels have no life, as the sed contra says; consequently vital functions can be performed in assumed bodies by the angels, as to that which is common in such operations; but not as to that which is special to living subjects').
st_cite(cuius_est_potentia_eius_est_actio, 'quia secundum philosophum, in libro de Somn. et Vig., cuius est potentia, eius est actio; unde nihil potest habere opus vitae, quod non habet vitam, quae est potentiale principium talis actionis', 'because, according to the Philosopher (De Somn. et Vig. i), that which has the faculty has the action; hence nothing can have a function of life except what has life, which is the potential principle of such action').
st_cite(ut_spirituales_proprietates_designentur, 'non enim assumuntur nisi ut per proprietates hominis et operum hominis, spirituales proprietates Angelorum et eorum spiritualia opera designentur', 'for the bodies are assumed merely for this purpose, that the spiritual properties and works of the angels may be manifested by the properties of man and of his works').
st_cite(sentire_totaliter_opus_vitae, 'sentire est totaliter opus vitae, unde nullo modo est dicendum quod Angeli per organa assumptorum corporum sentiant; nec tamen superflue sunt formata; ... sed ad hoc ut per huiusmodi organa virtutes spirituales Angelorum designentur', 'sensation is entirely a vital function; consequently it can in no way be said that the angels perceive through the organs of their assumed bodies; yet such bodies are not fashioned in vain; ... but to this end, that by such bodily organs the spiritual powers of the angels may be made manifest').
st_cite(filii_dei_filii_seth, 'sed Angeli Dei sancti nullo modo sic labi ante diluvium potuerunt; unde per filios Dei intelliguntur filii Seth, qui boni erant, filias autem hominum nominat Scriptura eas quae natae erant de stirpe Cain', 'but God\'s holy angels could not fall in such fashion before the deluge; hence by the sons of God are to be understood the sons of Seth, who were good; while by the daughters of men the Scripture designates those who sprang from the race of Cain').
