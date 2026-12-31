/*  summa/prima_pars/q054.pl -- I q.54, De cognitione angelorum: the
    arguments of the five articles.

    The angel's action is not its substance, for only pure act is its
    own actuality, and subsistent understanding can only be one (a.1).
    Its understanding is not its being, since immanent action has of
    itself a certain infinity, while the being of every creature is
    determined to one genus and species (a.2).  Its intellective power
    is not its essence, since power answers to act and in the angel
    understanding is not being (a.3).  There is in the angel no active
    and possible intellect, except equivocally, for it neither
    understands sometimes in potency nor has objects intelligible only
    in potency (a.4).  It has no sensitive powers, having no body
    naturally united to it, but only intellect and will (a.5).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum intelligere Angeli sit eius substantia.

conclusio(st(i, 54, 1), prop(e, angel, whose_action_is_its_substance)).
conclusio(st(i, 54, 1), prop(e, intelligere_angeli, the_essence_of_the_angel)).

ratio(st(i, 54, 1), obj(1),
      [ multo_fortius_substantia_angeli - if(prop(a, intellectus_agens, whose_action_is_its_substance), prop(a, angel, whose_action_is_its_substance)),
        substantia_intellectus_agentis_actio - prop(a, intellectus_agens, whose_action_is_its_substance) ],
      prop(a, angel, whose_action_is_its_substance)).
ratio(st(i, 54, 1), obj(2),
      [ actio_intellectus_est_vita - prop(a, intelligere_angeli, the_life_of_the_angel),
        vita_est_essentia - prop(a, the_life_of_the_angel, the_essence_of_the_angel) ],
      prop(a, intelligere_angeli, the_essence_of_the_angel)).
ratio(st(i, 54, 1), obj(3),
      [ si_extrema_unum_medium_non_differt - if(prop(a, intellectus_et_intellectum_angeli, the_same), prop(a, intelligere_angeli, the_essence_of_the_angel)),
        in_angelo_idem_intellectus_et_intellectum - prop(a, intellectus_et_intellectum_angeli, the_same) ],
      prop(a, intelligere_angeli, the_essence_of_the_angel)).
ratio(st(i, 54, 1), sed_contra,
      [ plus_differt_actio_quam_esse - if(prop(e, angel, whose_being_is_its_substance), prop(e, angel, whose_action_is_its_substance)),
        nullius_creati_esse_substantia - prop(e, angel, whose_being_is_its_substance) ],
      prop(e, angel, whose_action_is_its_substance)).
%   Action is the actuality of a power, as being is of substance; what
%   is not pure act cannot be its own actuality; God alone is pure act.
ratio(st(i, 54, 1), respondeo,
      [ actualitas_potentialitati_repugnat - prop(a, whose_action_is_its_substance, pure_act),
        solus_deus_actus_purus - prop(e, angel, pure_act) ],
      prop(e, angel, whose_action_is_its_substance)).
%   Again, if the angel's understanding were its substance, it would be
%   subsistent understanding, which can only be one; so the angel would
%   not be distinguished from God nor from another angel.
ratio(st(i, 54, 1), respondeo(2),
      [ oporteret_intelligere_subsistens - if(prop(a, intelligere_angeli, the_essence_of_the_angel), prop(a, intelligere_angeli, subsistent_understanding)),
        intelligere_subsistens_unum - prop(e, intelligere_angeli, subsistent_understanding) ],
      prop(e, intelligere_angeli, the_essence_of_the_angel)).
%   Ad 3: an action that remains in the agent is a middle between agent
%   and object only in the mode of signifying, not really.
ratio(st(i, 54, 1), ad(3),
      [ actio_manens_non_realiter_media - prop(e, intelligere_angeli, really_a_middle_between_the_intellect_and_the_thing_understood) ],
      prop(e, intelligere_angeli, really_a_middle_between_the_intellect_and_the_thing_understood)).

%   Ad 1: "the active intellect is its action" is a predication by
%   concomitance, not by essence.
solutio(st(i, 54, 1), 1, distinguo(substantia_intellectus_agentis_actio, sensus(praedicatione_per_concomitantiam), sensus(praedicatione_per_essentiam))).
%   Ad 2: life is to living not as essence to being, but as running to
%   run; though life is sometimes put for essence, the Philosopher does
%   not so take it.
solutio(st(i, 54, 1), 2, distinguo(vita_est_essentia, sensus(secundum_quod_vita_pro_essentia_ponitur), sensus(secundum_quod_vita_significat_actum_vivendi_in_abstracto))).
solutio(st(i, 54, 1), 3, nego(si_extrema_unum_medium_non_differt)).

st_cite(multo_fortius_substantia_angeli, 'Angelus enim est sublimior et simplicior quam intellectus agens animae; ... ergo, multo fortius, substantia Angeli est sua actio, quae est intelligere', 'for an angel is both higher and simpler than the active intellect of a soul; ... much more, then, is the angel\'s substance his action, that is, his act of understanding').
st_cite(substantia_intellectus_agentis_actio, 'sed substantia intellectus agentis est sua actio; ut patet in III de anima per Aristotelem, et eius Commentatorem', 'but the substance of the active intellect is its own action; as is evident from Aristotle (De Anima iii) and his Commentator').
st_cite(actio_intellectus_est_vita, 'philosophus dicit, in XII Metaphys., quod actio intellectus est vita', 'the Philosopher says (Metaph. xii) that the action of the intellect is life').
st_cite(vita_est_essentia, 'sed cum vivere sit esse viventibus, ut dicitur in II de anima, videtur quod vita sit essentia; ergo actio intellectus est essentia intelligentis Angeli', 'but since to live is to be in living things, as is said in De Anima ii, it seems that life is essence; therefore the action of the intellect is the essence of an angel who understands').
st_cite(si_extrema_unum_medium_non_differt, 'si extrema sunt unum, medium non differt ab eis, quia extremum magis distat ab extremo, quam medium; ... ergo intelligere, quod cadit medium inter intellectum et rem intellectam, est idem cum substantia Angeli intelligentis', 'if the extremes be one, then the middle does not differ from them, because extreme is farther from extreme than the middle is; ... therefore the act of understanding, which lies between the intellect and the thing understood, is identical with the substance of the angel who understands').
st_cite(in_angelo_idem_intellectus_et_intellectum, 'sed in Angelo idem est intellectus et intellectum, ad minus inquantum intelligit essentiam suam', 'but in an angel the intellect and the object understood are the same, at least in so far as he understands his own essence').
st_cite(plus_differt_actio_quam_esse, 'plus differt actio rei a substantia eius, quam ipsum esse eius; ... ergo neque Angeli, neque alterius creaturae, sua actio est eius substantia', 'the action of anything differs more from its substance than does its existence; ... therefore neither the action of an angel, nor of any other creature, is its substance').
st_cite(nullius_creati_esse_substantia, 'sed nullius creati suum esse est sua substantia, hoc enim solius Dei proprium est, ut ex superioribus patet', 'but of no creature is its existence its substance, for this belongs to God only, as is evident from what was said above').
st_cite(actualitas_potentialitati_repugnat, 'actio enim est proprie actualitas virtutis; sicut esse est actualitas substantiae vel essentiae; impossibile est autem quod aliquid quod non est purus actus, sed aliquid habet de potentia admixtum, sit sua actualitas, quia actualitas potentialitati repugnat', 'for an action is properly the actuality of a power; just as existence is the actuality of a substance or of an essence; now it is impossible for anything which is not a pure act, but which has some admixture of potentiality, to be its own actuality: because actuality is opposed to potentiality').
st_cite(solus_deus_actus_purus, 'solus autem Deus est actus purus; unde in solo Deo sua substantia est suum esse et suum agere', 'but God alone is pure act; hence only in God is His substance the same as His existence and His action').
st_cite(oporteret_intelligere_subsistens, 'si intelligere Angeli esset sua substantia, oporteret quod intelligere Angeli esset subsistens', 'if the angel\'s act of understanding were his substance, it would be necessary for it to be subsisting').
st_cite(intelligere_subsistens_unum, 'intelligere autem subsistens non potest esse nisi unum; sicut nec aliquod abstractum subsistens; unde unius Angeli substantia non distingueretur neque a substantia Dei, quae est ipsum intelligere subsistens; neque a substantia alterius Angeli', 'now a subsisting act of intelligence can be but one; just as an abstract thing that subsists; consequently an angel\'s substance would neither be distinguished from God\'s substance, which is His very act of understanding subsisting in itself, nor from the substance of another angel').
st_cite(actio_manens_non_realiter_media, 'actio quae manet in agente, non est realiter medium inter agens et obiectum, sed secundum modum significandi tantum, realiter vero consequitur unionem obiecti cum agente', 'the action which remains within the agent is not really a medium between the agent and the object, but only according to the manner of signifying; for it really follows the union of the object with the agent').

%   ================================================================
%   a.2  Utrum intelligere Angeli sit eius esse.

conclusio(st(i, 54, 2), prop(e, intelligere_angeli, the_being_of_the_angel)).

ratio(st(i, 54, 2), obj(1),
      [ intelligere_quoddam_vivere - prop(a, intelligere_angeli, a_kind_of_living_of_the_angel),
        vivere_viventibus_est_esse - prop(a, a_kind_of_living_of_the_angel, the_being_of_the_angel) ],
      prop(a, intelligere_angeli, the_being_of_the_angel)).
ratio(st(i, 54, 2), obj(2),
      [ sicut_causa_ad_causam_effectus_ad_effectum - if(prop(a, forma_angeli, the_principle_both_of_its_being_and_of_its_understanding), prop(a, intelligere_angeli, the_being_of_the_angel)),
        eadem_forma_qua_est_et_intelligit - prop(a, forma_angeli, the_principle_both_of_its_being_and_of_its_understanding) ],
      prop(a, intelligere_angeli, the_being_of_the_angel)).
ratio(st(i, 54, 2), sed_contra,
      [ intelligere_angeli_motus - prop(a, intelligere_angeli, a_movement_of_the_angel),
        esse_non_est_motus - prop(e, a_movement_of_the_angel, the_being_of_the_angel) ],
      prop(e, intelligere_angeli, the_being_of_the_angel)).
%   Action that remains in the agent has of itself infinity, simply (as
%   understanding, whose object is the true, convertible with being) or
%   relatively; the being of every creature is determined to one genus
%   and species; only God's being is His understanding.
ratio(st(i, 54, 2), respondeo,
      [ secunda_actio_habet_infinitatem - prop(a, intelligere_angeli, having_infinity_of_its_very_nature),
        esse_creaturae_determinatum_ad_unum - prop(e, having_infinity_of_its_very_nature, the_being_of_the_angel) ],
      prop(e, intelligere_angeli, the_being_of_the_angel)).

%   Ad 1: "to live" is sometimes taken for the being of the living,
%   sometimes for a vital operation; the Philosopher calls understanding
%   a kind of living in the second way.
solutio(st(i, 54, 2), 1, distinguo(vivere_viventibus_est_esse, sensus(secundum_quod_vivere_sumitur_pro_ipso_esse_viventis), sensus(secundum_quod_vivere_sumitur_pro_operatione_vitae))).
%   Ad 2: the same form is the principle of being and of understanding,
%   but not under the same aspect: of its being by its proper nature, of
%   its understanding by the more universal object, the true or being.
solutio(st(i, 54, 2), 2, distinguo(eadem_forma_qua_est_et_intelligit, sensus(eadem_forma_sed_non_secundum_eandem_rationem), sensus(eadem_forma_secundum_eandem_rationem))).

st_cite(intelligere_quoddam_vivere, 'sed intelligere est quoddam vivere, ut in eodem dicitur; ergo intelligere Angeli est eius esse', 'but to understand is in a sense to live, as is said in the same place; therefore the angel\'s act of understanding is his existence').
st_cite(vivere_viventibus_est_esse, 'vivere enim viventibus est esse, ut dicitur in II de anima', 'for to live is to be, in living things, as is said in De Anima ii').
st_cite(sicut_causa_ad_causam_effectus_ad_effectum, 'sicut se habet causa ad causam, ita effectus ad effectum; ... ergo eius intelligere est idem cum suo esse', 'as cause bears to cause, so effect to effect; ... therefore his act of understanding is the same as his existence').
st_cite(eadem_forma_qua_est_et_intelligit, 'sed forma per quam Angelus est, est eadem cum forma per quam intelligit ad minus seipsum', 'but the form whereby the angel exists is the same as the form by which he understands at least himself').
st_cite(intelligere_angeli_motus, 'intelligere Angeli est motus eius; ut patet per Dionysius, IV cap. de Div. Nom.', 'the angel\'s act of understanding is his movement, as is clear from Dionysius (Div. Nom. iv)').
st_cite(esse_non_est_motus, 'sed esse non est motus; ergo esse Angeli non est intelligere eius', 'but to exist is not movement; therefore the angel\'s existence is not his act of understanding').
st_cite(secunda_actio_habet_infinitatem, 'alia vero actio est quae non transit in rem exteriorem, sed manet in ipso agente, sicut sentire, intelligere et velle; ... secunda autem actio de sui ratione habet infinitatem, vel simpliciter, vel secundum quid; simpliciter quidem, sicut intelligere, cuius obiectum est verum, et velle, cuius obiectum est bonum, quorum utrumque convertitur cum ente', 'but the other action does not pass outwards, but remains within the agent, as to feel, to understand, to will; ... the second kind of action has of its nature infinity, either simple or relative; as an example of simple infinity, we have the act of understanding, of which the object is the true, and the act of will, of which the object is the good; each of which is convertible with being').
st_cite(esse_creaturae_determinatum_ad_unum, 'esse autem cuiuslibet creaturae est determinatum ad unum secundum genus et speciem, esse autem solius Dei est simpliciter infinitum, in se omnia comprehendens; ... unde solum esse divinum est suum intelligere et suum velle', 'but the existence of every creature is restricted to one in genus and species; God\'s existence alone is simply infinite, comprehending all things in itself; ... hence the Divine nature alone is its own act of understanding and its own act of will').

%   ================================================================
%   a.3  Utrum potentia intellectiva Angeli sit eius essentia.

conclusio(st(i, 54, 3), prop(e, angel, whose_essence_is_its_intellective_power)).

ratio(st(i, 54, 3), obj(1),
      [ dionysius_nominat_angelos_intellectus - prop(a, angel, called_intellect_and_mind),
        mens_et_intellectus_nominant_potentiam - prop(a, called_intellect_and_mind, whose_essence_is_its_intellective_power) ],
      prop(a, angel, whose_essence_is_its_intellective_power)).
ratio(st(i, 54, 3), obj(2),
      [ potentia_praeter_essentiam_accidens - if(prop(e, angel, whose_essence_is_its_intellective_power), prop(a, angel, the_subject_of_an_accident)),
        forma_simplex_subiectum_esse_non_potest - prop(e, a_simple_form, the_subject_of_an_accident),
        supra(st(i, 50, 2)) - prop(a, angel, a_form_without_matter),
        quod_est_forma_sine_materia_est_simplex - prop(a, a_form_without_matter, a_simple_form) ],
      prop(i, angel, whose_essence_is_its_intellective_power)).
ratio(st(i, 54, 3), obj(3),
      [ multo_magis_angelus_sua_potentia - if(prop(a, materia_prima, its_own_potency), prop(a, angel, whose_essence_is_its_intellective_power)),
        materia_prima_sua_potentia - prop(a, materia_prima, its_own_potency) ],
      prop(a, angel, whose_essence_is_its_intellective_power)).
ratio(st(i, 54, 3), sed_contra,
      [ angeli_dividuntur_in_substantiam_virtutem_operationem - prop(a, angel, divided_into_substance_power_and_operation),
        aliud_substantia_aliud_virtus - prop(e, divided_into_substance_power_and_operation, whose_essence_is_its_intellective_power) ],
      prop(e, angel, whose_essence_is_its_intellective_power)).
%   Power is said in relation to act, so powers differ as acts; essence
%   is to being as potency to act, operative power to operation; in the
%   angel understanding is not being; so its essence is not its power.
ratio(st(i, 54, 3), respondeo,
      [ proprius_actus_respondet_propriae_potentiae - prop(a, whose_essence_is_its_intellective_power, whose_understanding_is_its_being),
        in_angelo_non_idem_intelligere_et_esse - prop(e, angel, whose_understanding_is_its_being) ],
      prop(e, angel, whose_essence_is_its_intellective_power)).
%   Ad 1: the angel is called intellect and mind because all its
%   knowledge is intellectual.
ratio(st(i, 54, 3), ad(1),
      [ angelus_dicitur_intellectus_et_mens - prop(a, angel, called_intellect_and_mind) ],
      prop(a, angel, called_intellect_and_mind)).
%   Ad 3: the potency of matter is to substantial being, operative
%   potency to accidental being; so there is no comparison.
ratio(st(i, 54, 3), ad(3),
      [ potentia_materiae_ad_esse_substantiale - prop(a, materia_prima, in_potency_to_substantial_being) ],
      prop(a, materia_prima, in_potency_to_substantial_being)).

solutio(st(i, 54, 3), 1, nego(mens_et_intellectus_nominant_potentiam)).
%   Ad 2: a simple form that is pure act cannot be the subject of an
%   accident; a simple form that is not its own being, as the angel,
%   can.
solutio(st(i, 54, 3), 2, distinguo(forma_simplex_subiectum_esse_non_potest, sensus(de_forma_simplici_quae_est_actus_purus), sensus(de_forma_simplici_quae_non_est_suum_esse))).
solutio(st(i, 54, 3), 3, nego(multo_magis_angelus_sua_potentia)).

st_cite(dionysius_nominat_angelos_intellectus, 'sed Dionysius in pluribus locis suorum librorum, nominat ipsos Angelos intellectus et mentes', 'but in many passages of his writings, Dionysius styles the angels intellects and minds').
st_cite(mens_et_intellectus_nominant_potentiam, 'mens enim et intellectus nominant potentiam intellectivam; ... ergo Angelus est sua potentia intellectiva', 'for mind and intellect express the intellective faculty; ... therefore the angel is his own intellective faculty').
st_cite(potentia_praeter_essentiam_accidens, 'si potentia intellectiva in Angelo est aliquid praeter eius essentiam, oportet quod sit accidens, hoc enim dicimus esse accidens alicuius, quod est praeter eius essentiam', 'if the intellective faculty of the angel be anything besides his essence, then it must be an accident; for that which is besides the essence of anything, we call an accident').
st_cite(forma_simplex_subiectum_esse_non_potest, 'sed forma simplex subiectum esse non potest, ut Boetius dicit, in libro de Trin.; ergo Angelus non esset forma simplex, quod est contra praemissa', 'but a simple form cannot be a subject, as Boethius states (De Trin. 1); thus an angel would not be a simple form, which is contrary to what has been previously said').
st_cite(quod_est_forma_sine_materia_est_simplex, '(implicitum:) quod est forma sine materia, est forma simplex; et sic Angelus est forma simplex, ut in praemissis dictum est', '(implicit:) what is a form without matter is a simple form; and so an angel is a simple form, as has been previously said').
st_cite(multo_magis_angelus_sua_potentia, 'Augustinus dicit, XII Confess., quod Deus fecit angelicam naturam prope se, materiam autem primam prope nihil, ex quo videtur quod Angelus sit simplicior quam materia prima, utpote Deo propinquior; ... ergo multo magis Angelus est sua potentia intellectiva', 'Augustine says (Confess. xii) that God made the angelic nature nigh unto Himself, while He made primary matter nigh unto nothing; from this it would seem that the angel is of a simpler nature than primary matter, as being closer to God; ... therefore much more is an angel his own intellective faculty').
st_cite(materia_prima_sua_potentia, 'sed materia prima est sua potentia', 'but primary matter is its own power').
st_cite(angeli_dividuntur_in_substantiam_virtutem_operationem, 'Dionysius dicit, XI cap. Angel. Hier., quod Angeli dividuntur in substantiam, virtutem et operationem', 'Dionysius says (Coel. Hier. xi) that the angels are divided into substance, power, and operation').
st_cite(aliud_substantia_aliud_virtus, 'ergo aliud est in eis substantia, et aliud virtus, et aliud operatio', 'therefore substance is one thing in them, power is another, and operation is another').
st_cite(proprius_actus_respondet_propriae_potentiae, 'cum enim potentia dicatur ad actum, oportet quod secundum diversitatem actuum sit diversitas potentiarum, propter quod dicitur quod proprius actus respondet propriae potentiae; in omni autem creato essentia differt a suo esse, et comparatur ad ipsum sicut potentia ad actum; ... actus autem ad quem comparatur potentia operativa, est operatio', 'for since a power is so called by reason of its being related to an act, it follows that there must be a difference between powers according to the difference of acts; and on this account it is said that each proper act responds to its proper power; but in every creature the essence differs from the existence, and is compared to it as potentiality is to act; ... now the act to which the operative power is compared is operation').
st_cite(in_angelo_non_idem_intelligere_et_esse, 'in Angelo autem non est idem intelligere et esse; ... unde essentia Angeli non est eius potentia intellectiva, nec alicuius creati essentia est eius operativa potentia', 'but in the angel to understand is not the same as to exist; ... hence the angel\'s essence is not his power of intelligence: nor is the essence of any creature its power of operation').
st_cite(angelus_dicitur_intellectus_et_mens, 'Angelus dicitur intellectus et mens, quia tota eius cognitio est intellectualis; cognitio autem animae partim est intellectualis, et partim sensitiva', 'an angel is called intellect and mind, because all his knowledge is intellectual: whereas the knowledge of a soul is partly intellectual and partly sensitive').
st_cite(potentia_materiae_ad_esse_substantiale, 'potentia materiae est ad ipsum esse substantiale, et non potentia operativa, sed ad esse accidentale; unde non est simile', 'the power of primary matter is a potentiality in regard to substantial being itself, whereas the power of operation regards accidental being; hence there is no comparison').

%   ================================================================
%   a.4  Utrum in Angelo sit intellectus agens et possibilis.

conclusio(st(i, 54, 4), prop(e, angel, having_an_active_and_a_possible_intellect)).

ratio(st(i, 54, 4), obj(1),
      [ in_omni_natura_quo_fieri_et_facere - prop(a, a_nature, having_an_active_and_a_possible_intellect),
        angelus_natura_quaedam - prop(a, angel, a_nature) ],
      prop(a, angel, having_an_active_and_a_possible_intellect)).
ratio(st(i, 54, 4), obj(2),
      [ angelus_recipit_et_illuminat - prop(a, angel, receiving_illumination_and_illuminating),
        recipere_possibilis_illuminare_agentis - prop(a, receiving_illumination_and_illuminating, having_an_active_and_a_possible_intellect) ],
      prop(a, angel, having_an_active_and_a_possible_intellect)).
ratio(st(i, 54, 4), sed_contra,
      [ per_comparationem_ad_phantasmata - prop(a, having_an_active_and_a_possible_intellect, related_to_phantasms),
        hoc_non_est_in_angelo - prop(e, angel, related_to_phantasms) ],
      prop(e, angel, having_an_active_and_a_possible_intellect)).
%   The possible intellect is posited because we sometimes understand
%   only in potency; the active, because material natures are
%   intelligible only in potency; both needs are wanting in the angels.
ratio(st(i, 54, 4), respondeo,
      [ necessitas_ponendi_intellectum_possibilem_et_agentem - prop(a, having_an_active_and_a_possible_intellect, understanding_in_potency_or_having_objects_intelligible_in_potency),
        utraque_necessitas_deest_in_angelis - prop(e, angel, understanding_in_potency_or_having_objects_intelligible_in_potency) ],
      prop(e, angel, having_an_active_and_a_possible_intellect)).

%   Ad 1: the Philosopher means every nature in which there is
%   generation or becoming; in the angel knowledge is not generated.
solutio(st(i, 54, 4), 1, distinguo(in_omni_natura_quo_fieri_et_facere, sensus(in_natura_in_qua_contingit_generari_vel_fieri), sensus(in_natura_in_qua_scientia_non_generatur_sed_naturaliter_adest))).
%   Ad 2: the active intellect enlightens not another who understands,
%   but things intelligible in potency; an angel's enlightening another
%   does not belong to the nature of the active intellect, nor its
%   being enlightened about supernatural mysteries to the possible.
solutio(st(i, 54, 4), 2, distinguo(recipere_possibilis_illuminare_agentis, sensus(de_illuminatione_intelligibilium_in_potentia_per_abstractionem), sensus(de_illuminatione_alterius_intelligentis))).

st_cite(in_omni_natura_quo_fieri_et_facere, 'dicit enim philosophus, in III de anima, quod sicut in omni natura est aliquid quo est omnia fieri, et aliquid quo est omnia facere, ita etiam in anima', 'the Philosopher says (De Anima iii) that, as in every nature there is something whereby it can become all things, and something whereby it can make all things, so also in the soul').
st_cite(angelus_natura_quaedam, 'sed Angelus est natura quaedam; ergo in eo est intellectus agens et possibilis', 'but an angel is a kind of nature; therefore there is an active and a passive intellect in the angel').
st_cite(angelus_recipit_et_illuminat, 'sed Angelus recipit illuminationem a superiori, et illuminat inferiorem; ergo in eo est intellectus agens et possibilis', 'but an angel receives enlightenment from a higher angel, and enlightens a lower one; therefore there is in him active and passive intellect').
st_cite(recipere_possibilis_illuminare_agentis, 'recipere est proprium intellectus possibilis, illuminare autem est proprium intellectus agentis, ut patet in III de anima', 'the proper function of the passive intellect is to receive; whereas to enlighten is the proper function of the active intellect, as is made clear in De Anima iii').
st_cite(per_comparationem_ad_phantasmata, 'in nobis intellectus agens et possibilis est per comparationem ad phantasmata; quae quidem comparantur ad intellectum possibilem ut colores ad visum, ad intellectum autem agentem ut colores ad lumen, ut patet ex III de anima', 'the active and passive intellect are in us in relation to the phantasms, which are compared to the passive intellect as colors to the sight; but to the active intellect as colors to the light, as is clear from De Anima iii').
st_cite(hoc_non_est_in_angelo, 'sed hoc non est in Angelo; ergo in Angelo non est intellectus agens et possibilis', 'but this is not so in the angel; therefore there is no active nor passive intellect in the angel').
st_cite(necessitas_ponendi_intellectum_possibilem_et_agentem, 'necessitas ponendi intellectum possibilem in nobis, fuit propter hoc, quod nos invenimur quandoque intelligentes in potentia et non in actu; ... necessitas autem ponendi intellectum agentem fuit, quia naturae rerum materialium, quas nos intelligimus, non subsistunt extra animam immateriales et intelligibiles in actu, sed sunt solum intelligibiles in potentia', 'the necessity for admitting a passive intellect in us is derived from the fact that we understand sometimes only in potentiality, and not actually; ... the necessity for admitting an active intellect is due to this, that the natures of the material things which we understand do not exist outside the soul as immaterial and actually intelligible, but are only intelligible in potentiality').
st_cite(utraque_necessitas_deest_in_angelis, 'utraque autem necessitas deest in Angelis; quia neque sunt quandoque intelligentes in potentia tantum, respectu eorum quae naturaliter intelligunt, neque intelligibilia eorum sunt intelligibilia in potentia, sed in actu; ... et ideo non potest in eis esse intellectus agens et possibilis, nisi aequivoce', 'but each of these necessities is absent from the angels; because they are neither sometimes understanding only in potentiality, with regard to such things as they naturally apprehend; nor are their intelligible objects intelligible in potentiality, but they are actually such; ... consequently there cannot be an active and a passive intellect in them, except equivocally').

%   ================================================================
%   a.5  Utrum in Angelis sit sola cognitio intellectiva.

conclusio(st(i, 54, 5), prop(e, angel, having_sensitive_powers)).

ratio(st(i, 54, 5), obj(1),
      [ vita_quae_intelligit_et_sentit - prop(a, angel, having_a_life_that_understands_and_senses),
        quod_sentit_habet_potentiam_sensitivam - prop(a, having_a_life_that_understands_and_senses, having_sensitive_powers) ],
      prop(a, angel, having_sensitive_powers)).
ratio(st(i, 54, 5), obj(2),
      [ angeli_noverunt_per_experientiam - prop(a, angel, knowing_many_things_by_experience),
        experientia_ex_multis_memoriis - prop(a, knowing_many_things_by_experience, having_sensitive_powers) ],
      prop(a, angel, having_sensitive_powers)).
ratio(st(i, 54, 5), obj(3),
      [ eadem_ratione_in_angelis - if(prop(a, daemones, having_an_imaginative_power), prop(a, angel, having_sensitive_powers)),
        in_daemonibus_phantasia_proterva - prop(a, daemones, having_an_imaginative_power) ],
      prop(a, angel, having_sensitive_powers)).
ratio(st(i, 54, 5), sed_contra,
      [ homo_sentit_cum_pecoribus - prop(e, angel, having_sensitive_powers) ],
      prop(e, angel, having_sensitive_powers)).
%   Powers whose operations are exercised through bodily organs are acts
%   of parts of the body; angels have no bodies naturally united to them;
%   so of the soul's powers only intellect and will can belong to them.
ratio(st(i, 54, 5), respondeo,
      [ vires_actus_partium_corporis - prop(a, having_sensitive_powers, having_a_body_naturally_united_to_it),
        supra(st(i, 51, 1)) - prop(e, angel, having_a_body_naturally_united_to_it) ],
      prop(e, angel, having_sensitive_powers)).

%   The closing reply: the authorities speak either by the opinion that
%   angels and demons have bodies naturally united, or by a likeness: to
%   "sense" is said of the certain apprehension of the intellect;
%   experience is ascribed by likeness of the things known, not of the
%   power; "wanton fancy" is ascribed to demons from their false
%   practical estimate of the true good.
solutio(st(i, 54, 5), 1, distinguo(vita_quae_intelligit_et_sentit, sensus(per_similitudinem_certae_apprehensionis_intellectus), sensus(proprie))).
solutio(st(i, 54, 5), 2, distinguo(angeli_noverunt_per_experientiam, sensus(per_similitudinem_cognitorum), sensus(per_similitudinem_virtutis_cognoscitivae))).
solutio(st(i, 54, 5), 3, distinguo(in_daemonibus_phantasia_proterva, sensus(ex_eo_quod_habent_falsam_practicam_existimationem_de_vero_bono), sensus(proprie))).

st_cite(vita_quae_intelligit_et_sentit, 'dicit enim Augustinus, VIII de Civ. Dei, quod in Angelis est vita quae intelligit et sentit', 'for Augustine says (De Civ. Dei viii) that in the angels there is life which understands and feels').
st_cite(quod_sentit_habet_potentiam_sensitivam, '(implicitum:) quod sentit, habet potentiam sensitivam; ergo in eis est potentia sensitiva', '(implicit:) what feels has a sensitive faculty; therefore there is a sensitive faculty in them as well').
st_cite(angeli_noverunt_per_experientiam, 'Isidorus dicit quod Angeli multa noverunt per experientiam', 'Isidore says that the angels have learnt many things by experience').
st_cite(experientia_ex_multis_memoriis, 'experientia autem fit ex multis memoriis, ut dicitur in I Metaphys.; ergo in eis est etiam memorativa potentia', 'but experience comes of many remembrances, as stated in Metaph. i; consequently they have likewise a power of memory').
st_cite(eadem_ratione_in_angelis, '(implicitum:) si in Daemonibus est vis imaginativa, eadem ratione in Angelis, quia sunt eiusdem naturae', '(implicit:) if there is an imaginative power in the demons, then for the same reason it is also in the angels, since they are of the same nature').
st_cite(in_daemonibus_phantasia_proterva, 'Dionysius dicit, IV cap. de Div. Nom., quod in Daemonibus est phantasia proterva; phantasia autem ad vim imaginativam pertinet; ergo in Daemonibus est vis imaginativa', 'Dionysius says (Div. Nom. iv) that there is a sort of perverted fancy in the demons; but fancy belongs to the imaginative faculty; therefore the power of the imagination is in the demons').
st_cite(homo_sentit_cum_pecoribus, 'Gregorius dicit, in homilia de ascensione, quod homo sentit cum pecoribus, et intelligit cum Angelis', 'Gregory says (Hom. 29 in Ev.) that man senses in common with the brutes, and understands with the angels').
st_cite(vires_actus_partium_corporis, 'in anima nostra sunt quaedam vires, quarum operationes per organa corporea exercentur, et huiusmodi vires sunt actus quarundam partium corporis, sicut est visus in oculo, et auditus in aure', 'in our soul there are certain powers whose operations are exercised by corporeal organs; such powers are acts of sundry parts of the body, as sight of the eye, and hearing of the ear').
