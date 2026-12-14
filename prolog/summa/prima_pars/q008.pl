/*  summa/prima_pars/q008.pl -- I q.8, De existentia Dei in rebus: the
    arguments of the four articles.

    "Quia vero infinito convenire videtur quod ubique et in omnibus sit,
    considerandum est utrum hoc Deo conveniat" (prologue).  God is in
    all things as the agent is present to that in which it acts, and
    created esse is His proper effect (a.1, resting on q.3 a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum Deus sit in omnibus rebus.

conclusio(st(i, 8, 1), prop(a, god, in_all_things)).

ratio(st(i, 8, 1), obj(1),
      [ supra_omnia - prop(e, above_all_things, in_all_things),
        psalmus_112_4 - prop(a, god, above_all_things) ],
      prop(e, god, in_all_things)).
ratio(st(i, 8, 1), obj(2),
      [ quod_est_in_aliquo - prop(a, in_all_things, contained_by_things),
        non_continetur - prop(e, god, contained_by_things) ],
      prop(e, god, in_all_things)).
ratio(st(i, 8, 1), obj(3),
      [ virtuosius_agens - prop(a, most_powerful_agent, acting_on_what_is_distant),
        deus_virtuosissimum - prop(a, god, most_powerful_agent),
        nec_oportet - if(prop(a, god, acting_on_what_is_distant), prop(e, god, in_all_things)) ],
      prop(e, god, in_all_things)).
ratio(st(i, 8, 1), obj(4),
      [ daemones_res - if(prop(e, god, in_demons), prop(e, god, in_all_things)),
        ii_cor_6_14 - prop(e, god, in_demons) ],
      prop(e, god, in_all_things)).
ratio(st(i, 8, 1), sed_contra,
      [ ubi_operatur - prop(a, operating_in_all_things, in_all_things),
        isaias_26_12 - prop(a, god, operating_in_all_things) ],
      prop(a, god, in_all_things)).
%   Every agent must be joined to that in which it acts immediately;
%   God is esse itself by His essence, so created esse is His proper
%   effect, which He causes as long as things are; esse is innermost
%   in each thing.
ratio(st(i, 8, 1), respondeo,
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        proprius_effectus - prop(a, subsistent_esse, cause_of_esse_in_all_things),
        agens_coniungi - prop(a, cause_of_esse_in_all_things, in_all_things) ],
      prop(a, god, in_all_things)).

%   Ad 1: God is above all by the excellence of His nature, and yet in
%   all as causing their esse.
solutio(st(i, 8, 1), 1, distinguo(supra_omnia, sensus(supra_secundum_locum), sensus(supra_per_excellentiam_naturae))).
%   Ad 2: bodily things are in something as in what contains them;
%   spiritual things contain that in which they are, as the soul the
%   body.
solutio(st(i, 8, 1), 2, distinguo(quod_est_in_aliquo, sensus(corporalia), sensus(spiritualia))).
%   Ad 3: no agent acts on what is distant except through media; it
%   belongs to the greatest power of God that He acts immediately in
%   all.
solutio(st(i, 8, 1), 3, distinguo(virtuosius_agens, sensus(per_media), sensus(immediate))).
%   Ad 4: in demons there is their nature, from God, and the deformity
%   of sin, not from Him; so it is not to be granted absolutely that God
%   is in demons, but with the addition "inasmuch as they are things".
solutio(st(i, 8, 1), 4, distinguo(ii_cor_6_14, sensus(absolute), sensus(inquantum_sunt_res_quaedam))).

st_cite(supra_omnia, 'quod est supra omnia, non est in omnibus rebus', 'what is above all things is not in all things').
st_cite(psalmus_112_4, 'Psalm. CXII, 4', 'Ps. 112:4').
st_cite(quod_est_in_aliquo, 'quod est in aliquo, continetur ab eo', 'what is in anything is contained by it').
st_cite(non_continetur, 'Deus non continetur a rebus, sed magis continet res', 'God is not contained by things, but rather contains them').
st_cite(virtuosius_agens, 'quanto aliquod agens est virtuosius, tanto ad magis distans eius actio procedit',
        'the more powerful an agent is, the more extended is its action').
st_cite(deus_virtuosissimum, 'Deus est virtuosissimum agens', 'God is the most powerful of all agents').
st_cite(nec_oportet, 'nec oportet quod sit in omnibus', 'nor need He be in all things').
st_cite(daemones_res, 'Daemones res aliquae sunt', 'the demons are beings').
st_cite(ii_cor_6_14, 'II Cor. VI, 14: non est conventio lucis ad tenebras', '2 Cor. 6:14: what fellowship hath light with darkness?').
st_cite(ubi_operatur, 'ubicumque operatur aliquid, ibi est', 'a thing is wherever it operates').
st_cite(isaias_26_12, 'Isai. XXVI, 12', 'Is. 26:12').
st_cite(proprius_effectus, 'cum Deus sit ipsum esse per suam essentiam, oportet quod esse creatum sit proprius effectus eius',
        'since God is very being by His own essence, created being must be His proper effect').
st_cite(agens_coniungi, 'oportet omne agens coniungi ei in quod immediate agit (VII Physic.)',
        'an agent must be joined to that wherein it acts immediately (Phys. vii)').

%   ================================================================
%   a.2  Utrum Deus sit ubique.

conclusio(st(i, 8, 2), prop(a, god, everywhere)).

ratio(st(i, 8, 2), obj(1),
      [ esse_in_omni_loco - prop(a, everywhere, in_place),
        incorporalia_non_in_loco - prop(e, god, in_place) ],
      prop(e, god, everywhere)).
ratio(st(i, 8, 2), obj(2),
      [ indivisibile_permanens - prop(e, indivisible_permanent, everywhere),
        esse_divinum_permanens - prop(a, god, indivisible_permanent) ],
      prop(e, god, everywhere)).
ratio(st(i, 8, 2), obj(3),
      [ totus_ibi - prop(a, god, whole_in_one_place),
        nihil_extra - prop(e, whole_in_one_place, everywhere) ],
      prop(e, god, everywhere)).
ratio(st(i, 8, 2), sed_contra,
      [ ieremias_23_24 - prop(a, god, everywhere) ],
      prop(a, god, everywhere)).
%   Place is a thing; as God is in all things giving them esse, power
%   and operation, so He is in every place, giving it esse and its
%   power to contain; and He fills every place, not excluding other
%   things from it.
ratio(st(i, 8, 2), respondeo,
      [ supra(st(i, 8, 1)) - prop(a, god, in_all_things),
        locus_res - prop(a, in_all_things, in_every_place),
        quod_est_esse_ubique - prop(a, in_every_place, everywhere) ],
      prop(a, god, everywhere)).

%   Ad 1: incorporeal things are in place not by contact of dimensive
%   quantity, as bodies are, but by contact of power.
solutio(st(i, 8, 2), 1, distinguo(incorporalia_non_in_loco, sensus(per_contactum_quantitatis), sensus(per_contactum_virtutis))).
%   Ad 2: one indivisible is the term of a continuum (the point), with
%   a determinate site; another is outside the genus of the continuum,
%   as God, angels and souls.
solutio(st(i, 8, 2), 2, distinguo(indivisibile_permanens, sensus(indivisibile_terminus_continui), sensus(indivisibile_extra_genus_continui))).
%   Ad 3: what is whole in a place by totality of quantity is nowhere
%   outside it; God is whole everywhere by totality of essence.
solutio(st(i, 8, 2), 3, distinguo(nihil_extra, sensus(totalitate_quantitatis), sensus(totalitate_essentiae))).

st_cite(esse_in_omni_loco, 'esse ubique significat esse in omni loco', 'to be everywhere means to be in every place').
st_cite(incorporalia_non_in_loco, 'Boethius, De Hebdom.: incorporalia non sunt in loco',
        'Boethius, De Hebdom.: incorporeal things are not in place').
st_cite(indivisibile_permanens, 'unum indivisibile in genere rerum permanentium non potest esse in omnibus locis',
        'one indivisible thing among permanent things cannot be in every place').
st_cite(esse_divinum_permanens, 'esse divinum non est successivum, sed permanens', 'the divine being is not successive, but permanent').
st_cite(totus_ibi, 'Deus, si est in aliquo loco, totus est ibi, non enim habet partes',
        'God, if He is in any place, is there whole, for He has no parts').
st_cite(nihil_extra, 'quod est totum alicubi, nihil eius est extra locum illum',
        'what is wholly in one place has no part of itself outside that place').
st_cite(ieremias_23_24, 'Ierem. XXIII, 24: caelum et terram ego impleo', 'Jer. 23:24: I fill heaven and earth').
st_cite(locus_res, 'locus est res quaedam: Deus est in omni loco ut dans ei esse et virtutem locativam',
        'place is a thing: God is in every place, giving it existence and locative power').
st_cite(quod_est_esse_ubique, 'Deus est in omni loco, quod est esse ubique', 'God is in every place, and this is to be everywhere').

%   ================================================================
%   a.3  Utrum Deus sit ubique per essentiam, praesentiam et potentiam.

conclusio(st(i, 8, 3), prop(a, modi_essendi_dei_in_rebus, fitting)).

ratio(st(i, 8, 3), obj(1),
      [ essentialiter_in_rebus - if(prop(e, god, of_the_essence_of_things), prop(e, god, in_all_things_by_essence)),
        non_de_essentia - prop(e, god, of_the_essence_of_things) ],
      prop(e, god, in_all_things_by_essence)).
ratio(st(i, 8, 3), obj(2),
      [ non_deesse - prop(a, modi_essendi_dei_in_rebus, containing_a_superfluous_member),
        subintellecta - prop(e, containing_a_superfluous_member, fitting) ],
      prop(e, modi_essendi_dei_in_rebus, fitting)).
ratio(st(i, 8, 3), obj(3),
      [ sicut_per_potentiam - if(prop(e, god, in_all_things_by_knowledge_and_will),
                                 prop(e, god, in_all_things_by_power)),
        non_per_scientiam - prop(e, god, in_all_things_by_knowledge_and_will) ],
      prop(e, god, in_all_things_by_power)).
ratio(st(i, 8, 3), obj(4),
      [ sicut_gratia - prop(a, superadded_perfection, ground_of_a_special_mode),
        quamlibet_perfectionem - if(prop(a, superadded_perfection, ground_of_a_special_mode),
                                    prop(e, modi_essendi_dei_in_rebus, fitting)) ],
      prop(e, modi_essendi_dei_in_rebus, fitting)).
ratio(st(i, 8, 3), sed_contra,
      [ gregorius_super_cant - prop(a, modi_essendi_dei_in_rebus, fitting) ],
      prop(a, modi_essendi_dei_in_rebus, fitting)).
%   As a king is in his kingdom by power, and in his house by presence:
%   God is in all things by His power, as all are subject to it; by His
%   presence, as all are bare and open to His eyes; by His essence, as
%   He is present to all as the cause of their being.
ratio(st(i, 8, 3), respondeo,
      [ per_potentiam - prop(a, god, in_all_things_by_power),
        per_praesentiam - prop(a, god, in_all_things_by_presence),
        per_essentiam - prop(a, god, in_all_things_by_essence),
        sicut_rex - if(and([ prop(a, god, in_all_things_by_power),
                             prop(a, god, in_all_things_by_presence),
                             prop(a, god, in_all_things_by_essence) ]),
                       prop(a, modi_essendi_dei_in_rebus, fitting)) ],
      prop(a, modi_essendi_dei_in_rebus, fitting)).
%   Ad 1: by His own essence, not that of things.
ratio(st(i, 8, 3), ad(1),
      [ substantia_adest - prop(a, god, in_all_things_by_essence) ],
      prop(a, god, in_all_things_by_essence)).
%   Ad 2: a thing can be present to another as in its sight, though
%   distant in substance; so two modes were needed.
ratio(st(i, 8, 3), ad(2),
      [ subiacet_conspectui - prop(e, modi_essendi_dei_in_rebus, containing_a_superfluous_member) ],
      prop(e, modi_essendi_dei_in_rebus, containing_a_superfluous_member)).
%   Ad 3: by knowledge and will things are rather in God; power is a
%   principle of acting on another, and so the agent is in the thing.
ratio(st(i, 8, 3), ad(3),
      [ principium_agendi_in_aliud - prop(a, god, in_all_things_by_power) ],
      prop(a, god, in_all_things_by_power)).
%   Ad 4: no superadded perfection but grace makes God to be in a thing
%   as the object known and loved.
ratio(st(i, 8, 3), ad(4),
      [ sola_gratia - prop(o, superadded_perfection, ground_of_a_special_mode) ],
      prop(o, superadded_perfection, ground_of_a_special_mode)).

solutio(st(i, 8, 3), 1, nego(essentialiter_in_rebus)).
solutio(st(i, 8, 3), 2, nego(non_deesse)).
solutio(st(i, 8, 3), 3, nego(sicut_per_potentiam)).
solutio(st(i, 8, 3), 4, nego(sicut_gratia)).

st_cite(essentialiter_in_rebus, 'id per essentiam est in aliquo, quod essentialiter est in eo',
        'that is in anything by essence which is essentially in it').
st_cite(non_de_essentia, 'Deus non est de essentia alicuius rei', 'God is not of the essence of any thing').
st_cite(non_deesse, 'idem est esse Deum in omnibus per essentiam et praesentiam: non deesse alicui rei',
        'it is the same for God to be in all things by essence and by presence: not to be absent from anything').
st_cite(sicut_per_potentiam, 'sicut Deus est principium omnium per potentiam, ita per scientiam et voluntatem',
        'as God is the principle of all things by His power, so is He by His knowledge and will').
st_cite(non_per_scientiam, 'non dicitur Deus esse in rebus per scientiam et voluntatem',
        'God is not said to be in things by His knowledge and will').
st_cite(sicut_gratia, 'sicut gratia est perfectio superaddita substantiae rei, ita multae aliae perfectiones',
        'as grace is a perfection added to the substance of a thing, so are many other perfections').
st_cite(quamlibet_perfectionem, 'secundum quamlibet perfectionem deberet accipi specialis modus essendi Deum in rebus',
        'every perfection ought to make God present in a special way').
st_cite(gregorius_super_cant, 'Gregorius, super Cant.: Deus communi modo est in omnibus rebus praesentia, potentia et substantia',
        'Gregory, on the Canticle: God by a common mode is in all things by His presence, power and substance').
st_cite(per_potentiam, 'est in omnibus per potentiam, inquantum omnia eius potestati subduntur',
        'He is in all things by His power, inasmuch as all things are subject to His power').
st_cite(per_praesentiam, 'est per praesentiam in omnibus, inquantum omnia nuda sunt et aperta oculis eius',
        'He is by His presence in all things, as all things are bare and open to His eyes').
st_cite(per_essentiam, 'est in omnibus per essentiam, inquantum adest omnibus ut causa essendi',
        'He is in all things by His essence, inasmuch as He is present to all as the cause of their being').
st_cite(sicut_rex, 'sicut rex dicitur esse in toto regno suo per suam potentiam',
        'as a king is said to be in the whole kingdom by his power').
st_cite(substantia_adest, 'per essentiam suam, quia substantia sua adest omnibus ut causa essendi',
        'by His own essence, because His substance is present to all things as the cause of their being').
st_cite(subiacet_conspectui, 'aliquid potest dici praesens alicui, inquantum subiacet eius conspectui, quod tamen distat ab eo secundum suam substantiam',
        'a thing can be present to another, as within its range of vision, though distant from it in substance').
st_cite(principium_agendi_in_aliud, 'de ratione potentiae est quod sit principium agendi in aliud',
        'it is of the nature of power to be the principle of acting on another').
st_cite(sola_gratia, 'nulla alia perfectio superaddita facit Deum esse in aliquo sicut obiectum cognitum et amatum, nisi gratia',
        'no other perfection, except grace, added to substance, renders God present in anything as the object known and loved').

%   ================================================================
%   a.4  Utrum esse ubique sit proprium Dei.

conclusio(st(i, 8, 4), prop(a, god, everywhere_primarily_and_per_se)).
conclusio(st(i, 8, 4), prop(e, other_than_god, everywhere_primarily_and_per_se)).

ratio(st(i, 8, 4), obj(1),
      [ universale_ubique - prop(a, universal, everywhere_primarily_and_per_se),
        neutrum_deus - prop(a, universal, other_than_god) ],
      prop(i, other_than_god, everywhere_primarily_and_per_se)).
ratio(st(i, 8, 4), obj(2),
      [ numerus_in_universo - prop(a, number_of_the_universe, everywhere_primarily_and_per_se),
        subintellecta - prop(a, number_of_the_universe, other_than_god) ],
      prop(i, other_than_god, everywhere_primarily_and_per_se)).
ratio(st(i, 8, 4), obj(3),
      [ universum_ubique - prop(a, whole_universe, everywhere_primarily_and_per_se),
        subintellecta - prop(a, whole_universe, other_than_god) ],
      prop(i, other_than_god, everywhere_primarily_and_per_se)).
ratio(st(i, 8, 4), obj(4),
      [ corpus_infinitum - prop(a, infinite_body, everywhere_primarily_and_per_se),
        subintellecta - prop(a, infinite_body, other_than_god) ],
      prop(i, other_than_god, everywhere_primarily_and_per_se)).
ratio(st(i, 8, 4), obj(5),
      [ anima_tota_in_toto - prop(a, soul_of_the_only_animal, everywhere_primarily_and_per_se),
        subintellecta - prop(a, soul_of_the_only_animal, other_than_god) ],
      prop(i, other_than_god, everywhere_primarily_and_per_se)).
ratio(st(i, 8, 4), obj(6),
      [ ubi_videt_ibi_est - prop(a, seeing_everywhere, everywhere_primarily_and_per_se),
        anima_videt_ubique - prop(a, soul, seeing_everywhere),
        subintellecta - prop(a, soul, other_than_god) ],
      prop(i, other_than_god, everywhere_primarily_and_per_se)).
ratio(st(i, 8, 4), sed_contra,
      [ ambrosius_de_spiritu_sancto - prop(e, other_than_god, everywhere_primarily_and_per_se) ],
      prop(e, other_than_god, everywhere_primarily_and_per_se)).
%   To be everywhere primarily is to be so as a whole, not by parts; per
%   se, not by some supposition.  However many places be supposed, God
%   must be in all of them, not by a part but by Himself.  Anything
%   else that is everywhere is so by its parts or by accident.
ratio(st(i, 8, 4), respondeo,
      [ quotcumque_loca - prop(a, god, everywhere_primarily_and_per_se),
        aliud_per_partes - prop(a, other_than_god, everywhere_by_parts_or_by_accident),
        subintellecta - prop(e, everywhere_by_parts_or_by_accident, everywhere_primarily_and_per_se) ],
      prop(e, other_than_god, everywhere_primarily_and_per_se)).

%   Ad 1: the universal and prime matter are everywhere, but not by the
%   same esse.
solutio(st(i, 8, 4), 1, distinguo(universale_ubique, sensus(secundum_diversum_esse), sensus(secundum_idem_esse))).
%   Ad 2: number, an accident, is in place per accidens, and not whole
%   in each thing numbered but by parts.
solutio(st(i, 8, 4), 2, distinguo(numerus_in_universo, sensus(per_accidens_et_secundum_partes), sensus(primo_et_per_se))).
%   Ad 3: the whole body of the universe is everywhere, not primarily,
%   as by its parts, nor per se, as other places supposed would not
%   contain it.
solutio(st(i, 8, 4), 3, distinguo(universum_ubique, sensus(secundum_partes), sensus(primo_et_per_se))).
%   Ad 4: an infinite body would be everywhere, but by its parts.
solutio(st(i, 8, 4), 4, distinguo(corpus_infinitum, sensus(secundum_partes), sensus(primo_et_per_se))).
%   Ad 5: the soul of the only animal would be everywhere primarily,
%   but per accidens.
solutio(st(i, 8, 4), 5, distinguo(anima_tota_in_toto, sensus(primo_sed_per_accidens), sensus(primo_et_per_se))).
%   Ad 6: "where it sees" determines the act of seeing on the part of
%   the object; so the soul sees in heaven, but does not live or exist
%   there.
solutio(st(i, 8, 4), 6, distinguo(ubi_videt_ibi_est, sensus(ex_parte_videntis), sensus(ex_parte_obiecti))).

st_cite(universale_ubique, 'universale est ubique et semper; materia prima, cum sit in omnibus corporibus, est ubique',
        'the universal is everywhere and always; primary matter, being in all bodies, is everywhere').
st_cite(neutrum_deus, 'neutrum horum est Deus', 'neither of these is God').
st_cite(numerus_in_universo, 'aliquis numerus est qui est in toto universo, et ita ubique (Sap. XI)',
        'there is a number in the whole universe, and so everywhere (Wis. 11)').
st_cite(universum_ubique, 'totum universum est ubique, quia extra ipsum nullus locus est',
        'the whole universe is everywhere, because outside it there is no place').
st_cite(corpus_infinitum, 'si aliquod corpus esset infinitum, nullus locus esset extra ipsum',
        'if any body were infinite, no place would exist outside of it').
st_cite(anima_tota_in_toto, 'anima est tota in toto corpore; si esset unum solum animal, anima eius esset ubique',
        'the soul is whole in the whole body; if there were but one animal, its soul would be everywhere').
st_cite(ubi_videt_ibi_est, 'Augustinus, ad Volusianum: anima ubi videt, ibi sentit, ibi vivit, ibi est',
        'Augustine, to Volusianus: where the soul sees, there it feels, there it lives, there it is').
st_cite(anima_videt_ubique, 'anima videt quasi ubique, quia successive videt totum caelum',
        'the soul sees as it were everywhere, for in succession it sees the whole heavens').
st_cite(ambrosius_de_spiritu_sancto, 'Ambrosius, De Spir. Sancto: in omnibus et ubique et semper esse divinitatis est proprium',
        'Ambrose, De Spir. Sancto: to be in all things, everywhere and always, is proper to the Godhead').
st_cite(quotcumque_loca, 'quotcumque loca ponantur, oportet in omnibus esse Deum, non secundum partem, sed secundum seipsum',
        'however many places be supposed, God must be in all of them, not as to a part of Him, but as to His very self').
st_cite(aliud_per_partes, 'quidquid aliud est ubique, est secundum partes, vel per accidens, propter aliquam suppositionem',
        'whatever else is everywhere is so by its parts, or by accident, on some supposition').
