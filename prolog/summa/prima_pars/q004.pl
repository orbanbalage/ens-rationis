/*  summa/prima_pars/q004.pl -- I q.4, De Dei perfectione: the
    arguments of the three articles.

    "Post considerationem divinae simplicitatis, de perfectione ipsius
    Dei dicendum est.  Et quia unumquodque, secundum quod perfectum est,
    sic dicitur bonum, primo agendum est de perfectione divina; secundo
    de eius bonitate" (prologue).  The perfection of God rests on the
    first efficient cause of q.2 a.3 and on the subsistent esse of
    q.3 a.4.
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, st_cite/3.

%   ================================================================
%   a.1  Utrum Deus sit perfectus.

conclusio(st(i, 4, 1), prop(a, god, perfect)).

ratio(st(i, 4, 1), obj(1),
      [ totaliter_factum - prop(a, perfect, made),
        deo_non_convenit_fieri - prop(e, god, made) ],
      prop(e, god, perfect)).
ratio(st(i, 4, 1), obj(2),
      [ primum_principium - prop(a, god, principle_of_things),
        semen - prop(e, principle_of_things, perfect) ],
      prop(e, god, perfect)).
ratio(st(i, 4, 1), obj(3),
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        communissimum - prop(e, subsistent_esse, perfect) ],
      prop(e, god, perfect)).
ratio(st(i, 4, 1), sed_contra,
      [ matthaeus_5_48 - prop(a, god, perfect) ],
      prop(a, god, perfect)).
%   The first principle is not material but in the genus of efficient
%   cause; as matter is in potency, the agent is in act; a thing is
%   perfect as far as it is in act.
ratio(st(i, 4, 1), respondeo,
      [ supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause),
        agens_in_actu - prop(a, first_uncaused_cause, maximally_in_act),
        perfectum_actu - prop(a, maximally_in_act, perfect) ],
      prop(a, god, perfect)).
%   Ad 3: esse itself is the most perfect of all, being compared to all
%   as act.
ratio(st(i, 4, 1), ad(3),
      [ actualitas_omnium - prop(a, subsistent_esse, maximally_in_act),
        perfectum_actu - prop(a, maximally_in_act, perfect) ],
      prop(a, subsistent_esse, perfect)).

%   Ad 1: "perfectum" properly signifies what has been brought from
%   potency to act, and is transferred to signify whatever does not
%   lack actual being, made or not.
solutio(st(i, 4, 1), 1, distinguo(totaliter_factum, sensus(perfectum_proprie), sensus(perfectum_transumptive))).
%   Ad 2: the material principle is imperfect, and is preceded by
%   something perfect; the first active principle is not.
solutio(st(i, 4, 1), 2, distinguo(semen, sensus(principium_materiale), sensus(principium_activum))).
solutio(st(i, 4, 1), 3, nego(communissimum)).

st_cite(totaliter_factum, 'perfectum dicitur quasi totaliter factum', 'perfect means as it were totally made').
st_cite(deo_non_convenit_fieri, 'Deo non convenit esse factum', 'it does not befit God to be made').
st_cite(primum_principium, 'Deus est primum rerum principium', 'God is the first principle of things').
st_cite(semen, 'principia rerum videntur esse imperfecta, ut semen', 'the principles of things seem to be imperfect, as seed').
st_cite(communissimum, 'ipsum esse videtur imperfectissimum, cum sit communissimum',
        'existence itself seems most imperfect, since it is most universal').
st_cite(matthaeus_5_48, 'Matth. V, 48', 'Mt. 5:48').
st_cite(agens_in_actu, 'primum principium activum oportet maxime esse in actu',
        'the first active principle must needs be most actual').
st_cite(perfectum_actu, 'secundum hoc dicitur aliquid esse perfectum, secundum quod est actu',
        'a thing is perfect in proportion to its state of actuality').
st_cite(actualitas_omnium, 'ipsum esse comparatur ad omnia ut actus', 'existence is compared to all things as that which is act').

%   ================================================================
%   a.2  Utrum in Deo sint perfectiones omnium rerum.

conclusio(st(i, 4, 2), prop(a, god, having_all_perfections)).

ratio(st(i, 4, 2), obj(1),
      [ supra(st(i, 3, 7)) - prop(e, god, composite),
        multae_perfectiones - prop(a, having_all_perfections, composite) ],
      prop(e, god, having_all_perfections)).
ratio(st(i, 4, 2), obj(2),
      [ differentiae_oppositae - prop(a, having_all_perfections, having_opposites_together),
        opposita_in_eodem - prop(e, god, having_opposites_together) ],
      prop(e, god, having_all_perfections)).
ratio(st(i, 4, 2), obj(3),
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        vivens_perfectius - prop(e, subsistent_esse, including_life_and_wisdom) ],
      prop(e, god, including_life_and_wisdom)).
ratio(st(i, 4, 2), sed_contra,
      [ dionysius_praehabet - prop(a, god, having_all_perfections) ],
      prop(a, god, having_all_perfections)).
%   First: whatever perfection is in an effect must be found in the
%   effective cause, in a more eminent way if the cause is equivocal.
ratio(st(i, 4, 2), respondeo(1),
      [ effectus_praeexistit - prop(a, first_uncaused_cause, having_all_perfections),
        supra(st(i, 2, 3)) - prop(a, god, first_uncaused_cause) ],
      prop(a, god, having_all_perfections)).
%   Second: God is subsistent esse itself, and so contains the whole
%   perfection of being; the perfections of all things pertain to the
%   perfection of being.
ratio(st(i, 4, 2), respondeo(2),
      [ supra(st(i, 3, 4)) - prop(a, god, subsistent_esse),
        totam_perfectionem - prop(a, subsistent_esse, having_whole_perfection_of_being),
        perfectio_essendi - prop(a, having_whole_perfection_of_being, having_all_perfections) ],
      prop(a, god, having_all_perfections)).
%   Ad 3: life and wisdom are not lacking to subsistent esse itself.
ratio(st(i, 4, 2), ad(3),
      [ totam_perfectionem - prop(a, subsistent_esse, having_whole_perfection_of_being),
        nulla_nobilitas_deest - prop(a, having_whole_perfection_of_being, including_life_and_wisdom) ],
      prop(a, subsistent_esse, including_life_and_wisdom)).

%   Ad 1 (and so ad 2): what is diverse and opposed in itself
%   pre-exists in God as one, without injury to His simplicity.
solutio(st(i, 4, 2), 1, distinguo(multae_perfectiones, sensus(perfectiones_ut_in_seipsis), sensus(perfectiones_ut_unum_in_causa))).
solutio(st(i, 4, 2), 2, distinguo(differentiae_oppositae, sensus(perfectiones_ut_in_seipsis), sensus(perfectiones_ut_unum_in_causa))).
%   Ad 3: the living is more perfect than what only is, because it
%   also is; but esse itself, in which a thing participates, is not
%   so; the divine esse includes life and wisdom.
solutio(st(i, 4, 2), 3, nego(vivens_perfectius)).

st_cite(multae_perfectiones, 'perfectiones rerum sunt multae et diversae', 'the perfections of things are many and diverse').
st_cite(differentiae_oppositae, 'perfectiones rerum sunt oppositae, sicut differentiae', 'the perfections of things are opposed, as the differences').
st_cite(opposita_in_eodem, 'opposita non possunt simul esse in eodem', 'opposites cannot coexist in the same thing').
st_cite(vivens_perfectius, 'vivere est perfectius quam esse, et sapere quam vivere',
        'to live is more perfect than to be, and to know than to live').
st_cite(dionysius_praehabet, 'Dionysius, Div. Nom. V: Deus in uno existentia omnia praehabet',
        'Dionysius, Div. Nom. v: God in His one existence prepossesses all things').
st_cite(effectus_praeexistit, 'quidquid perfectionis est in effectu, oportet inveniri in causa effectiva',
        'whatever perfection exists in an effect must be found in the effective cause').
st_cite(totam_perfectionem, 'Deus est ipsum esse per se subsistens: totam perfectionem essendi in se continet',
        'God is existence itself, of itself subsistent: He contains within Himself the whole perfection of being').
st_cite(perfectio_essendi, 'omnium perfectiones pertinent ad perfectionem essendi',
        'all perfections belong to the perfection of being').
st_cite(nulla_nobilitas_deest, 'ei qui est ipsum esse subsistens, nihil potest deesse de perfectione essendi',
        'to Him who is subsisting being itself nothing of the perfection of being can be wanting').

%   ================================================================
%   a.3  Utrum aliqua creatura possit esse similis Deo.

conclusio(st(i, 4, 3), prop(a, creature, like_god)).
conclusio(st(i, 4, 3), prop(i, creature, like_god)).

ratio(st(i, 4, 3), obj(1),
      [ psalmus_85_8 - prop(e, god_by_participation, like_god),
        multo_minus - if(prop(e, god_by_participation, like_god), prop(e, creature, like_god)) ],
      prop(e, creature, like_god)).
ratio(st(i, 4, 3), obj(2),
      [ comparatio_generis - prop(a, like_god, of_one_genus_with_god),
        ex(st(i, 3, 5)) - prop(e, creature, of_one_genus_with_god) ],
      prop(e, creature, like_god)).
ratio(st(i, 4, 3), obj(3),
      [ convenientia_in_forma - prop(a, like_god, agreeing_in_form_with_god),
        solius_dei_essentia - prop(e, creature, agreeing_in_form_with_god) ],
      prop(e, creature, like_god)).
ratio(st(i, 4, 3), obj(4),
      [ mutua_similitudo - if(prop(i, creature, like_god), prop(a, god, like_a_creature)),
        isaias_40_18 - prop(e, god, like_a_creature) ],
      prop(e, creature, like_god)).
ratio(st(i, 4, 3), sed_contra,
      [ genesis_1_26_imago - prop(a, man, like_god),
        subintellecta - prop(a, man, creature) ],
      prop(i, creature, like_god)).
%   Every agent acts to its like; God is an agent not contained in a
%   genus, so creatures are like Him by analogy, as beings by
%   participation are like the first and universal principle of being.
ratio(st(i, 4, 3), respondeo,
      [ creatura_a_deo - prop(a, creature, from_god),
        agens_non_univocum - prop(a, from_god, like_god) ],
      prop(a, creature, like_god)).
%   Ad 1: the same things are like God, as they imitate Him.
ratio(st(i, 4, 3), ad(1),
      [ dii_participative - prop(a, god_by_participation, creature),
        similia_secundum_imitationem - prop(a, creature, like_god) ],
      prop(a, god_by_participation, like_god)).
%   Ad 4: in cause and caused there is no mutual likeness: the image is
%   like the man, not the man like the image.
ratio(st(i, 4, 3), ad(4),
      [ non_mutua - prop(e, god, like_a_creature) ],
      prop(e, god, like_a_creature)).

solutio(st(i, 4, 3), 1, distinguo(psalmus_85_8, sensus(secundum_quod_deficiunt), sensus(secundum_quod_imitantur))).
%   Ad 2: God is not related to creatures as things of diverse genera,
%   but as what is outside every genus, the principle of all genera.
solutio(st(i, 4, 3), 2, distinguo(comparatio_generis, sensus(res_diversorum_generum), sensus(principium_omnium_generum))).
%   Ad 3: no community in form by the same notion of genus or species,
%   but by analogy only, as God is being by essence and others by
%   participation.
solutio(st(i, 4, 3), 3, distinguo(solius_dei_essentia, sensus(secundum_eandem_rationem), sensus(secundum_analogiam))).
solutio(st(i, 4, 3), 4, nego(mutua_similitudo)).

st_cite(psalmus_85_8, 'Psalm. LXXXV, 8', 'Ps. 85:8').
st_cite(multo_minus, 'multo ergo minus aliae creaturae possunt dici Deo similes',
        'much less can other creatures be said to be like God').
st_cite(comparatio_generis, 'non est similitudo eorum quae sunt diversorum generum',
        'there is no likeness of things of diverse genera').
st_cite(convenientia_in_forma, 'similia dicuntur quae conveniunt in forma', 'things are like which agree in form').
st_cite(solius_dei_essentia, 'nullius rei essentia est ipsum esse, nisi solius Dei',
        'nothing but God has its essence the same as its existence').
st_cite(mutua_similitudo, 'in similibus est mutua similitudo', 'in like things there is mutual likeness').
st_cite(isaias_40_18, 'Isai. XL, 18', 'Is. 40:18').
st_cite(genesis_1_26_imago, 'Gen. I, 26; I Ioann. III, 2', 'Gn. 1:26; 1 Jn. 3:2').
st_cite(creatura_a_deo, 'omnia sunt a Deo', 'all things are from God').
st_cite(agens_non_univocum, 'omne agens agit sibi simile, agens non univocum secundum analogiam',
        'every agent produces its like, an agent not univocal by analogy').
st_cite(dii_participative, 'excellentiores creaturae dicuntur dii participative',
        'the most excellent creatures are called gods by participation').
st_cite(similia_secundum_imitationem, 'eadem sunt similia Deo secundum quod imitantur ipsum',
        'the same things are like God as they imitate Him').
st_cite(non_mutua, 'in causa et causato non recipitur mutua similitudo',
        'mutual likeness is not found in cause and effect').
