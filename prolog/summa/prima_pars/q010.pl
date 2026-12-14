/*  summa/prima_pars/q010.pl -- I q.10, De aeternitate Dei: the
    arguments of the six articles.

    "Ratio aeternitatis consequitur immutabilitatem, sicut ratio
    temporis consequitur motum" (a.2).  Eternity rests on the
    immutability of q.9: a.2 and a.3 cite its two articles.  Time,
    eternity and aevum are singular names here, so that "aeternitas non
    est tempus" is a singular negative.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum convenienter definiatur aeternitas quod est
%        interminabilis vitae tota simul et perfecta possessio.
%        (No sed contra.)

conclusio(st(i, 10, 1), prop(a, definitio_aeternitatis, fitting)).

ratio(st(i, 10, 1), obj(1),
      [ interminabile_negative - prop(a, definitio_aeternitatis, defining_by_negation),
        negatio_deficientium - prop(e, defining_by_negation, fitting) ],
      prop(e, definitio_aeternitatis, fitting)).
ratio(st(i, 10, 1), obj(2),
      [ ponit_vitam - prop(a, definitio_aeternitatis, naming_life_rather_than_being),
        duratio_respicit_esse - prop(e, naming_life_rather_than_being, fitting) ],
      prop(e, definitio_aeternitatis, fitting)).
ratio(st(i, 10, 1), obj(3),
      [ totum_habet_partes - prop(a, definitio_aeternitatis, ascribing_parts_to_eternity),
        aeternitas_simplex - prop(e, ascribing_parts_to_eternity, fitting) ],
      prop(e, definitio_aeternitatis, fitting)).
ratio(st(i, 10, 1), obj(4),
      [ dies_aeternitatis - prop(a, eternity, having_many_days),
        plures_dies - prop(e, having_many_days, whole_at_once) ],
      prop(e, eternity, whole_at_once)).
ratio(st(i, 10, 1), obj(5),
      [ totum_et_perfectum - prop(a, definitio_aeternitatis, containing_a_superfluous_member),
        subintellecta - prop(e, containing_a_superfluous_member, fitting) ],
      prop(e, definitio_aeternitatis, fitting)).
ratio(st(i, 10, 1), obj(6),
      [ vocat_possessionem - prop(a, definitio_aeternitatis, calling_eternity_a_possession),
        possessio_non_duratio - prop(e, calling_eternity_a_possession, fitting) ],
      prop(e, definitio_aeternitatis, fitting)).
%   As we come to the knowledge of the simple through the composite, so
%   to eternity through time, the numbering of before and after in
%   movement.  Eternity is the apprehension of the uniformity of what
%   is altogether outside movement: it is whole at once, and has
%   neither beginning nor end.  The two are expressed by "tota simul"
%   and "interminabilis".
ratio(st(i, 10, 1), respondeo,
      [ tota_simul - prop(a, eternity, whole_at_once),
        ratio_aeternitatis - prop(a, definitio_aeternitatis, expressing_interminability_and_simultaneity),
        subintellecta - prop(a, expressing_interminability_and_simultaneity, fitting) ],
      prop(a, definitio_aeternitatis, fitting)).
%   Ad 5: "tota simul" removes time; "perfecta" excludes the now of
%   time, which is imperfect.
ratio(st(i, 10, 1), ad(5),
      [ ad_excludendum_nunc - prop(e, definitio_aeternitatis, containing_a_superfluous_member) ],
      prop(e, definitio_aeternitatis, containing_a_superfluous_member)).

%   Ad 1: simple things are defined by negation, not because negation
%   is of their essence, but because our intellect comes to the simple
%   only by removing composition.
solutio(st(i, 10, 1), 1, distinguo(negatio_deficientium, sensus(negatio_de_essentia), sensus(negatio_propter_modum_intelligendi))).
%   Ad 2: what is truly eternal is not only being but living; and the
%   extension of duration follows operation rather than esse.
solutio(st(i, 10, 1), 2, distinguo(duratio_respicit_esse, sensus(duratio_secundum_esse), sensus(duratio_secundum_operationem))).
%   Ad 3: eternity is called whole, not as having parts, but as wanting
%   nothing.
solutio(st(i, 10, 1), 3, distinguo(totum_habet_partes, sensus(totum_quod_habet_partes), sensus(totum_cui_nihil_deest))).
%   Ad 4: as God, incorporeal, is named in Scripture by the names of
%   bodily things, so eternity, whole at once, by temporal names.
solutio(st(i, 10, 1), 4, distinguo(dies_aeternitatis, sensus(metaphorice), sensus(proprie))).
solutio(st(i, 10, 1), 5, nego(totum_et_perfectum)).
%   Ad 6: what is possessed is held firmly and quietly; the word is
%   used to designate the immutability and indefectibility of eternity.
solutio(st(i, 10, 1), 6, distinguo(possessio_non_duratio, sensus(possessio_proprie), sensus(possessio_ad_designandam_immutabilitatem))).

st_cite(interminabile_negative, 'interminabile negative dicitur', 'the word "interminable" is a negative one').
st_cite(negatio_deficientium, 'negatio non est de ratione nisi eorum quae sunt deficientia',
        'negation only belongs to what is defective').
st_cite(ponit_vitam, 'in definitione aeternitatis ponitur vita', 'life is put in the definition of eternity').
st_cite(duratio_respicit_esse, 'duratio magis respicit esse quam vitam', 'duration regards existence rather than life').
st_cite(totum_habet_partes, 'totum dicitur quod habet partes', 'a whole is that which has parts').
st_cite(aeternitas_simplex, 'hoc aeternitati non convenit, cum sit simplex', 'this does not belong to eternity, which is simple').
st_cite(dies_aeternitatis, 'in aeternitate pluraliter dicuntur dies et tempora (Mich. V, 2; Rom. XVI, 25)',
        'days and times are spoken of in eternity in the plural (Mic. 5:2; Rom. 16:25)').
st_cite(plures_dies, 'plures dies non possunt esse simul, nec plura tempora', 'many days and many times cannot exist all at once').
st_cite(totum_et_perfectum, 'totum et perfectum sunt idem: superflue additur quod sit perfecta',
        'the whole and the perfect are the same: "perfect" is superfluously added').
st_cite(vocat_possessionem, 'aeternitas dicitur possessio', 'eternity is called a possession').
st_cite(possessio_non_duratio, 'possessio ad durationem non pertinet; aeternitas quaedam duratio est',
        'possession does not belong to duration; eternity is a duration').
st_cite(tota_simul, 'aeternitas est tota simul, non habens successionem', 'eternity is simultaneously whole, without succession').
st_cite(ratio_aeternitatis, 'per interminabile, principium et finem removet; per tota simul, successionem',
        '"interminable" removes beginning and end; "simultaneously whole" removes succession').
st_cite(ad_excludendum_nunc, 'dicit tota simul, ad removendum tempus, et perfecta, ad excludendum nunc temporis',
        '"simultaneously whole" removes time, and "perfect" excludes the "now" of time').

%   ================================================================
%   a.2  Utrum Deus sit aeternus.

conclusio(st(i, 10, 2), prop(a, god, eternal)).

ratio(st(i, 10, 2), obj(1),
      [ aeternitas_facta - prop(a, eternal, made),
        deo_non_convenit_fieri - prop(e, god, made) ],
      prop(e, god, eternal)).
ratio(st(i, 10, 2), obj(2),
      [ ante_aeternitatem - prop(e, before_and_after_eternity, eternal),
        liber_de_causis_ante - prop(a, god, before_and_after_eternity) ],
      prop(e, god, eternal)).
ratio(st(i, 10, 2), obj(3),
      [ aeternitas_mensura - prop(a, eternal, measured),
        deo_non_mensurari - prop(e, god, measured) ],
      prop(e, god, eternal)).
ratio(st(i, 10, 2), obj(4),
      [ non_praeteritum - prop(e, eternal, varying_by_past_present_future),
        verba_temporum - prop(a, god, varying_by_past_present_future) ],
      prop(e, god, eternal)).
ratio(st(i, 10, 2), sed_contra,
      [ athanasius - prop(a, god, eternal) ],
      prop(a, god, eternal)).
%   Eternity follows immutability as time follows movement; God is
%   supremely immutable, and so supremely eternal.  He is His own
%   eternity, as He is His own uniform esse.
ratio(st(i, 10, 2), respondeo,
      [ supra(st(i, 9, 1)) - prop(e, god, mutable),
        consequitur_immutabilitatem - if(prop(e, god, mutable), prop(a, god, eternal)) ],
      prop(a, god, eternal)).

%   Ad 1: the "now standing still" makes eternity according to our
%   apprehension; God is the author of the eternity that is
%   participated.
solutio(st(i, 10, 2), 1, distinguo(aeternitas_facta, sensus(secundum_apprehensionem_nostram), sensus(secundum_rem))).
%   Ad 2 ("per hoc patet"): God is said to be before eternity as it is
%   participated by immaterial substances.
solutio(st(i, 10, 2), 2, distinguo(liber_de_causis_ante, sensus(aeternitas_participata), sensus(aeternitas_vere_et_proprie))).
%   Ad 3: eternity is nothing else than God; He is not called eternal
%   as measured: the notion of measure is in our apprehension only.
solutio(st(i, 10, 2), 3, distinguo(aeternitas_mensura, sensus(secundum_apprehensionem_nostram), sensus(secundum_rem))).
%   Ad 4: verbs of different tenses are applied to God because His
%   eternity includes all times, not as though He varied.
solutio(st(i, 10, 2), 4, distinguo(verba_temporum, sensus(inquantum_aeternitas_includit_omnia_tempora), sensus(quod_ipse_varietur))).

st_cite(aeternitas_facta, 'aeternitas est aliquid factum: nunc stans facit aeternitatem (Boethius); Deus est auctor aeternitatis (Augustinus)',
        'eternity is something made: the "now that stands still" makes eternity (Boethius); God is the author of eternity (Augustine)').
st_cite(ante_aeternitatem, 'quod est ante aeternitatem et post aeternitatem, non mensuratur aeternitate',
        'what is before eternity and after it is not measured by eternity').
st_cite(liber_de_causis_ante, 'Deus est ante aeternitatem (Liber de causis), et post (Exod. XV, 18)',
        'God is before eternity (De Causis), and after it (Ex. 15:18)').
st_cite(aeternitas_mensura, 'aeternitas mensura quaedam est', 'eternity is a kind of measure').
st_cite(deo_non_mensurari, 'Deo non convenit esse mensuratum', 'to be measured belongs not to God').
st_cite(non_praeteritum, 'in aeternitate non est praesens, praeteritum vel futurum', 'in eternity there is no present, past or future').
st_cite(verba_temporum, 'de Deo dicuntur in Scripturis verba praesentis temporis, praeteriti vel futuri',
        'words denoting present, past and future time are applied to God in Scripture').
st_cite(athanasius, 'Athanasius: aeternus Pater, aeternus Filius, aeternus Spiritus Sanctus',
        'Athanasius: the Father is eternal, the Son is eternal, the Holy Ghost is eternal').
st_cite(consequitur_immutabilitatem, 'ratio aeternitatis consequitur immutabilitatem; Deus maxime immutabilis, maxime aeternus',
        'the idea of eternity follows immutability; God is supremely immutable, and so supremely eternal').

%   ================================================================
%   a.3  Utrum esse aeternum sit proprium Dei.

conclusio(st(i, 10, 3), prop(e, other_than_god, eternal)).

ratio(st(i, 10, 3), obj(1),
      [ daniel_12_3 - prop(i, other_than_god, eternal) ],
      prop(i, other_than_god, eternal)).
ratio(st(i, 10, 3), obj(2),
      [ matthaeus_25_41 - prop(a, fire_of_hell, eternal),
        subintellecta - prop(a, fire_of_hell, other_than_god) ],
      prop(i, other_than_god, eternal)).
ratio(st(i, 10, 3), obj(3),
      [ omne_necessarium - prop(a, necessary, eternal),
        principia_demonstrationis - prop(a, principle_of_demonstration, necessary),
        subintellecta - prop(a, principle_of_demonstration, other_than_god) ],
      prop(i, other_than_god, eternal)).
ratio(st(i, 10, 3), sed_contra,
      [ exordium - prop(a, other_than_god, having_a_beginning),
        quidquid_exordium - prop(e, having_a_beginning, eternal) ],
      prop(e, other_than_god, eternal)).
%   Eternity follows immutability; God alone is altogether immutable.
%   Others participate in eternity as they receive immutability from
%   Him.
ratio(st(i, 10, 3), respondeo,
      [ aeternitas_immutabilitatem - prop(e, mutable, eternal),
        solus_deus_immutabilis - prop(a, other_than_god, mutable) ],
      prop(e, other_than_god, eternal)).

%   Ad 1: many eternities, as many share in eternity by the
%   contemplation of God.
solutio(st(i, 10, 3), 1, distinguo(daniel_12_3, sensus(aeternitas_participata), sensus(aeternitas_vere_et_proprie))).
%   Ad 2: the fire of hell is called eternal only because it never
%   ends; there is change in the pains, and so time rather.
solutio(st(i, 10, 3), 2, distinguo(matthaeus_25_41, sensus(propter_interminabilitatem_tantum), sensus(aeternitas_vere_et_proprie))).
%   Ad 3: the necessary is a mode of truth, and truth is in the
%   intellect; true and necessary things are eternal as in the eternal
%   intellect, the divine intellect alone.
solutio(st(i, 10, 3), 3, distinguo(omne_necessarium, sensus(in_intellectu_divino), sensus(extra_deum))).

st_cite(daniel_12_3, 'Dan. XII, 3: erunt quasi stellae in perpetuas aeternitates',
        'Dan. 12:3: they shall be as stars unto perpetual eternities').
st_cite(matthaeus_25_41, 'Matth. XXV, 41: ite, maledicti, in ignem aeternum', 'Mt. 25:41: depart, ye cursed, into eternal fire').
st_cite(omne_necessarium, 'omne necessarium est aeternum', 'everything necessary is eternal').
st_cite(principia_demonstrationis, 'multa sunt necessaria, sicut omnia principia demonstrationis',
        'there are many things necessary, as all principles of demonstration').
st_cite(exordium, 'Hieronymus, ad Marcellam: Deus solus est qui exordium non habet',
        'Jerome, ad Marcell.: God is the only one who has no beginning').
st_cite(quidquid_exordium, 'quidquid exordium habet, non est aeternum', 'whatever has a beginning is not eternal').
st_cite(aeternitas_immutabilitatem, 'aeternitas immutabilitatem consequitur', 'eternity follows on immutability').
st_cite(solus_deus_immutabilis, 'solus Deus est omnino immutabilis (q.9 a.2)', 'God alone is altogether immutable (q.9 a.2)').

%   ================================================================
%   a.4  Utrum aeternitas sit aliud a tempore.

conclusio(st(i, 10, 4), prop(e, eternity, time)).

ratio(st(i, 10, 4), obj(1),
      [ simul_mensurae - prop(a, eternity, measure_of_one_genus_with_time),
        duae_mensurae - prop(a, measure_of_one_genus_with_time, time) ],
      prop(a, eternity, time)).
ratio(st(i, 10, 4), obj(2),
      [ nunc_manet_idem - prop(a, eternity, now_of_time),
        nunc_non_aliud - prop(a, now_of_time, time) ],
      prop(a, eternity, time)).
ratio(st(i, 10, 4), obj(3),
      [ mensura_primi_esse - prop(a, eternity, measure_of_all_esse),
        omnis_esse - prop(a, measure_of_all_esse, measure_of_corruptible_esse),
        corruptibilia_tempore - prop(a, measure_of_corruptible_esse, time) ],
      prop(a, eternity, time)).
ratio(st(i, 10, 4), sed_contra,
      [ tota_simul - prop(a, eternity, whole_at_once),
        prius_et_posterius - prop(a, time, having_before_and_after),
        subintellecta - prop(e, having_before_and_after, whole_at_once) ],
      prop(e, eternity, time)).
%   Not that eternity lacks beginning and end and time has them: that
%   is a difference per accidens.  Eternity is whole at once, which
%   does not belong to time: eternity measures permanent being, time
%   movement.
ratio(st(i, 10, 4), respondeo,
      [ tota_simul - prop(a, eternity, whole_at_once),
        tempori_non_convenit - prop(e, time, whole_at_once) ],
      prop(e, eternity, time)).
%   Ad 1: the argument would hold if time and eternity were measures of
%   one genus, which is plainly false.
ratio(st(i, 10, 4), ad(1),
      [ non_unius_generis - prop(e, eternity, measure_of_one_genus_with_time) ],
      prop(e, eternity, measure_of_one_genus_with_time)).

solutio(st(i, 10, 4), 1, nego(simul_mensurae)).
%   Ad 2: the now of time is the same in subject through the whole of
%   time, but differs in aspect, as the thing moved is here and there.
solutio(st(i, 10, 4), 2, distinguo(nunc_manet_idem, sensus(idem_subiecto), sensus(idem_ratione))).
%   Ad 3: eternity is the proper measure of permanent being, time of
%   movement; as a being recedes from permanence and is subject to
%   change, it recedes from eternity and is subject to time.
solutio(st(i, 10, 4), 3, distinguo(mensura_primi_esse, sensus(esse_permanens), sensus(esse_transmutabile))).

st_cite(simul_mensurae, 'aeternitas et tempus sunt simul, mensurae durationis', 'eternity and time are simultaneous, measures of duration').
st_cite(duae_mensurae, 'impossibile est duas esse mensuras durationis simul, nisi una sit pars alterius',
        'two measures of duration cannot exist together, unless one is part of the other').
st_cite(nunc_manet_idem, 'nunc temporis manet idem in toto tempore (IV Physic.), quod constituit rationem aeternitatis',
        'the "now" of time remains the same in the whole of time (Phys. iv), which seems to constitute the nature of eternity').
st_cite(nunc_non_aliud, 'nunc temporis non est aliud secundum substantiam a tempore',
        'the "now" of time is not substantially different from time').
st_cite(mensura_primi_esse, 'aeternitas est mensura primi esse; mensura primi est mensura omnium',
        'eternity is the measure of the first being; the measure of the first is the measure of all').
st_cite(omnis_esse, 'mensura primi esse est mensura omnis esse', 'the measure of the first being is that of every being').
st_cite(corruptibilia_tempore, 'esse rerum corruptibilium mensuratur tempore', 'the being of corruptible things is measured by time').
st_cite(prius_et_posterius, 'in tempore est prius et posterius', 'in time there is before and after').
st_cite(tempori_non_convenit, 'esse totum simul tempori non convenit', 'to be simultaneously whole does not belong to time').
st_cite(non_unius_generis, 'tempus et aeternitas non sunt mensurae unius generis',
        'time and eternity are not measures of the same genus').

%   ================================================================
%   a.5  De differentia aevi et temporis.

conclusio(st(i, 10, 5), prop(e, aevum, time)).
conclusio(st(i, 10, 5), prop(e, aevum, eternity)).

ratio(st(i, 10, 5), obj(1),
      [ per_tempus - prop(a, measure_of_spiritual_substances, time),
        aevum_mensura - prop(a, aevum, measure_of_spiritual_substances) ],
      prop(a, aevum, time)).
ratio(st(i, 10, 5), obj(2),
      [ ante_aevum - prop(e, aevum, eternity),
        non_totum_simul - if(prop(e, aevum, eternity), prop(a, aevum, having_before_and_after)),
        quod_habet_prius - prop(a, having_before_and_after, time) ],
      prop(a, aevum, time)).
ratio(st(i, 10, 5), obj(3),
      [ esse_vel_fuisse - if(prop(e, aevum, having_before_and_after), prop(a, aeviternal, necessarily_future)),
        deus_potest_reducere - prop(e, aeviternal, necessarily_future),
        quod_habet_prius - prop(a, having_before_and_after, time) ],
      prop(a, aevum, time)).
ratio(st(i, 10, 5), obj(4),
      [ infinitum_ex_parte_post - if(prop(a, aevum, whole_at_once), prop(i, creature, infinite)),
        supra(st(i, 7, 2)) - prop(e, creature, infinite),
        non_differt - if(prop(e, aevum, whole_at_once), prop(a, aevum, time)) ],
      prop(a, aevum, time)).
ratio(st(i, 10, 5), sed_contra,
      [ qui_tempus_ab_aevo - prop(e, aevum, time) ],
      prop(e, aevum, time)).
%   The aevum is a mean between time and eternity: time has before and
%   after; the aevum has none in itself, but can have them joined to
%   it; eternity neither has nor admits them.
ratio(st(i, 10, 5), respondeo,
      [ aevum_totum_simul - prop(a, aevum, whole_at_once),
        tempori_non_convenit - prop(e, time, whole_at_once),
        compatitur - prop(a, aevum, compatible_with_before_and_after),
        aeternitas_non_compatitur - prop(e, eternity, compatible_with_before_and_after) ],
      prop(e, aevum, time)).
%   Ad 2: the aevum is whole at once, yet not eternity.
ratio(st(i, 10, 5), ad(2),
      [ aevum_totum_simul - prop(a, aevum, whole_at_once) ],
      prop(a, aevum, whole_at_once)).
%   Ad 3: in the being of an angel considered in itself there is no
%   difference of past and future, save as regards adjoined changes.
ratio(st(i, 10, 5), ad(3),
      [ in_esse_angeli - prop(e, aevum, having_before_and_after) ],
      prop(e, aevum, having_before_and_after)).
%   Ad 4: the duration of the aevum is infinite as not finished by time;
%   for a creature to be infinite so, not limited by something else, is
%   not unfitting.
ratio(st(i, 10, 5), ad(4),
      [ non_finitur_tempore - prop(a, aevum, not_finished_by_time) ],
      prop(a, aevum, not_finished_by_time)).

%   Ad 1: spiritual creatures as to their affections and
%   understandings, in which there is succession, are measured by time;
%   as to their natural being, by the aevum.
solutio(st(i, 10, 5), 1, distinguo(per_tempus, sensus(quantum_ad_affectiones), sensus(quantum_ad_esse_naturale))).
solutio(st(i, 10, 5), 2, nego(non_totum_simul)).
solutio(st(i, 10, 5), 3, nego(esse_vel_fuisse)).
solutio(st(i, 10, 5), 4, nego(infinitum_ex_parte_post)).

st_cite(per_tempus, 'Augustinus, VIII super Gen. ad litt.: Deus movet creaturam spiritualem per tempus',
        'Augustine, Gen. ad lit. viii: God moves the spiritual creature through time').
st_cite(aevum_mensura, 'aevum dicitur esse mensura spiritualium substantiarum', 'aeviternity is the measure of spiritual substances').
st_cite(ante_aevum, 'Eccli. I: sapientia aeterna est ante aevum', 'Ecclus. 1: eternal wisdom is before age').
st_cite(non_totum_simul, 'aevum non est aeternitas; ergo non est totum simul, sed habet prius et posterius',
        'aeviternity is not eternity; so it is not simultaneously whole, but has before and after').
st_cite(quod_habet_prius, 'de ratione temporis est quod habeat prius et posterius', 'it belongs to the nature of time to have before and after').
st_cite(esse_vel_fuisse, 'si in aevo non est prius et posterius, impossibile est aeviterna non futura esse',
        'if in aeviternity there is no before and after, it is impossible for aeviternal things not to be in the future').
st_cite(deus_potest_reducere, 'Deus potest ea reducere in nihilum', 'God can reduce them to nothing').
st_cite(infinitum_ex_parte_post, 'si aevum sit totum simul, aliquod creatum est infinitum in actu',
        'if aeviternity is simultaneously whole, some created thing is actually infinite').
st_cite(non_differt, 'non igitur aevum differt a tempore', 'aeviternity then does not differ from time').
st_cite(qui_tempus_ab_aevo, 'Boethius: qui tempus ab aevo ire iubes', 'Boethius: who commandest time to be separate from aeviternity').
st_cite(aevum_totum_simul, 'aevum est totum simul, non tamen est aeternitas', 'aeviternity is simultaneously whole, yet not eternity').
st_cite(compatitur, 'aevum compatitur secum prius et posterius', 'aeviternity admits of before and after').
st_cite(aeternitas_non_compatitur, 'aeternitas non habet prius et posterius, neque ei compatitur',
        'eternity has not before and after, nor is it compatible with them').
st_cite(in_esse_angeli, 'in ipso esse Angeli in se considerato non est differentia praeteriti et futuri',
        'in the being of an angel considered absolutely there is no difference of past and future').
st_cite(non_finitur_tempore, 'duratio aevi est infinita, quia non finitur tempore', 'the duration of aeviternity is infinite, as not finished by time').

%   ================================================================
%   a.6  Utrum sit tantum unum aevum.

conclusio(st(i, 10, 6), prop(a, aevum, one)).

ratio(st(i, 10, 6), obj(1),
      [ esdrae - prop(e, aevum, one) ],
      prop(e, aevum, one)).
ratio(st(i, 10, 6), obj(2),
      [ diversorum_generum - if(prop(o, aeviternal, of_one_genus_of_nature), prop(e, aevum, one)),
        caelestia_et_angeli - prop(o, aeviternal, of_one_genus_of_nature) ],
      prop(e, aevum, one)).
ratio(st(i, 10, 6), obj(3),
      [ una_duratio - if(prop(a, aevum, one), prop(a, aeviternal, beginning_together)),
        animae_humanae - prop(o, aeviternal, beginning_together) ],
      prop(e, aevum, one)).
ratio(st(i, 10, 6), obj(4),
      [ non_dependent - if(prop(a, aevum, one), prop(a, aeviternal, dependent_on_one_another)),
        angelus_non_causa - prop(e, aeviternal, dependent_on_one_another) ],
      prop(e, aevum, one)).
ratio(st(i, 10, 6), sed_contra,
      [ aevum_simplicius - if(prop(a, time, one), prop(a, aevum, one)),
        tempus_unum - prop(a, time, one) ],
      prop(a, aevum, one)).
%   Time is one by reason of the first movement, which is first
%   measured by time and is the simplest; so the aevum is one by reason
%   of the first and simplest aeviternal thing.
ratio(st(i, 10, 6), respondeo,
      [ tempus_unum - prop(a, time, one),
        propter_primum - if(prop(a, time, one), prop(a, aevum, one)) ],
      prop(a, aevum, one)).
%   Ad 2: heavenly bodies and spiritual beings differ in genus of
%   nature, but agree in having intransmutable being.
ratio(st(i, 10, 6), ad(2),
      [ esse_intransmutabile - prop(a, aeviternal, having_intransmutable_esse) ],
      prop(a, aeviternal, having_intransmutable_esse)).
%   Ad 3: not all temporal things begin together, and yet there is one
%   time for all, by reason of the first measured by time.
ratio(st(i, 10, 6), ad(3),
      [ nec_temporalia_simul - prop(o, temporal_thing, beginning_together),
        tempus_unum - prop(a, time, one) ],
      prop(a, time, one)).
%   Ad 4: for things to be measured by one, it is not required that the
%   one be the cause of all, but that it be simpler.
ratio(st(i, 10, 6), ad(4),
      [ non_requiritur_causa - prop(a, aevum, measure_by_what_is_simpler) ],
      prop(a, aevum, measure_by_what_is_simpler)).

%   Ad 1: aevum is sometimes taken for an age, a period of the duration
%   of something; so there are many aeva, as many ages.
solutio(st(i, 10, 6), 1, distinguo(esdrae, sensus(aevum_pro_saeculo), sensus(aevum_proprie))).
solutio(st(i, 10, 6), 2, nego(diversorum_generum)).
solutio(st(i, 10, 6), 3, nego(una_duratio)).
solutio(st(i, 10, 6), 4, nego(non_dependent)).

st_cite(esdrae, 'Esdr. apocryph.: maiestas et potestas aevorum est apud te, Domine',
        'Esdras (apocryphal): majesty and power of ages are with Thee, O Lord').
st_cite(diversorum_generum, 'diversorum generum diversae sunt mensurae', 'diverse genera have diverse measures').
st_cite(caelestia_et_angeli, 'quaedam aeviterna sunt corpora caelestia, quaedam spirituales substantiae',
        'some aeviternal things are heavenly bodies, others spiritual substances').
st_cite(una_duratio, 'quorum est unum aevum, est una duratio', 'what have one aeviternity have one duration').
st_cite(animae_humanae, 'quaedam aeviterna post alia esse incipiunt, ut animae humanae',
        'some aeviternal things begin to exist after others, as human souls').
st_cite(non_dependent, 'ea quae non dependent ab invicem, non habent unam mensuram durationis',
        'things not dependent on each other have not one measure of duration').
st_cite(angelus_non_causa, 'unus Angelus non est causa alterius', 'one angel is not the cause of another').
st_cite(aevum_simplicius, 'aevum est simplicius tempore, et propinquius aeternitati', 'aeviternity is simpler than time, and nearer to eternity').
st_cite(tempus_unum, 'tempus est unum tantum', 'time is one only').
st_cite(propter_primum, 'sicut tempus est unum propter primum quod mensuratur tempore, ita aevum propter primum aeviternum',
        'as time is one by reason of the first measured by time, so aeviternity by reason of the first aeviternal thing').
st_cite(esse_intransmutabile, 'corpora caelestia et spiritualia conveniunt in hoc, quod habent esse intransmutabile',
        'heavenly and spiritual bodies agree in having an unchangeable being').
st_cite(nec_temporalia_simul, 'nec omnia temporalia simul incipiunt', 'not all temporal things begin together').
st_cite(non_requiritur_causa, 'non requiritur quod illud unum sit causa omnium, sed quod sit simplicius',
        'it is not required that the one be the cause of all, but that it be simpler').
