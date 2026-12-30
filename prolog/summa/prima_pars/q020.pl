/*  summa/prima_pars/q020.pl -- I q.20, De amore Dei: the arguments of
    the four articles.

    Love is the first movement of the will, so wherever there is will
    there is love; there is will in God (a.1, on q.19 a.1).  To love is
    to will good to someone, and God wills some good to every existing
    thing, so He loves all things, not as we do, but infusing and
    creating goodness in them (a.2).  He loves all by one simple act of
    will, but wills a greater good to some than to others, and so loves
    some more (a.3); and since His love is the cause of goodness in
    things, the better are better because He wills them a greater good,
    and so He loves the better more (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum amor sit in Deo.

conclusio(st(i, 20, 1), prop(a, god, having_love)).

ratio(st(i, 20, 1), obj(1),
      [ nulla_passio_in_deo - prop(e, god, having_a_passion),
        amor_est_passio - prop(a, having_love, having_a_passion) ],
      prop(e, god, having_love)).
ratio(st(i, 20, 1), obj(2),
      [ amor_ira_tristitia_dividuntur - if(prop(e, god, having_anger_and_sadness_properly), prop(e, god, having_love)),
        ira_tristitia_metaphorice - prop(e, god, having_anger_and_sadness_properly) ],
      prop(e, god, having_love)).
ratio(st(i, 20, 1), obj(3),
      [ amor_vis_unitiva - prop(a, having_love, having_a_uniting_and_binding_force),
        deus_simplex_non_unitur - prop(e, god, having_a_uniting_and_binding_force) ],
      prop(e, god, having_love)).
ratio(st(i, 20, 1), sed_contra,
      [ deus_caritas_est - prop(a, god, having_love) ],
      prop(a, god, having_love)).
%   Love regards good in common, whether possessed or not, and so is
%   naturally the first act of the will and of every appetite; all other
%   appetitive movements presuppose it as their first root.  So wherever
%   there is will there must be love; and there is will in God.
ratio(st(i, 20, 1), respondeo,
      [ supra(st(i, 19, 1)) - prop(a, god, having_will),
        amor_primus_actus_voluntatis - prop(a, having_will, having_love) ],
      prop(a, god, having_love)).
%   Ad 2: of the passions, those that imply imperfection even formally,
%   as desire, sadness and anger, are said of God only metaphorically;
%   those that imply none, as love and joy, are said of Him properly,
%   though without passion.
ratio(st(i, 20, 1), ad(2),
      [ amor_nullam_imperfectionem - prop(a, amor_et_gaudium, implying_no_imperfection),
        proprie_de_deo_dicuntur - prop(a, implying_no_imperfection, said_properly_of_god) ],
      prop(a, amor_et_gaudium, said_properly_of_god)).

%   Ad 1: acts of the sensitive appetite, having a bodily change joined
%   to them, are passions; acts of the will are not.  Love as an act of
%   the intellectual appetite is in God, without passion.
solutio(st(i, 20, 1), 1, distinguo(amor_est_passio, sensus(actus_appetitus_sensitivi), sensus(actus_appetitus_intellectivi))).
solutio(st(i, 20, 1), 2, nego(amor_ira_tristitia_dividuntur)).
%   Ad 3: love is called a uniting force even in God, but without
%   composition: the good He wills to Himself is nothing other than
%   Himself; and a binding force, as He wills good to others.
solutio(st(i, 20, 1), 3, distinguo(deus_simplex_non_unitur, sensus(cum_compositione), sensus(absque_compositione))).

st_cite(nulla_passio_in_deo, 'nulla enim passio est in Deo', 'in God there are no passions').
st_cite(amor_est_passio, 'amor est passio; ergo amor non est in Deo', 'love is a passion; therefore love is not in God').
st_cite(amor_ira_tristitia_dividuntur, 'amor, ira, tristitia, et huiusmodi, contra se dividuntur; sed tristitia et ira non dicuntur de Deo nisi metaphorice; ergo nec amor', 'love, anger, sorrow and the like, are mutually divided against one another; but sorrow and anger are not attributed to God, unless by metaphor; therefore neither is love').
st_cite(ira_tristitia_metaphorice, 'tristitia et ira non dicuntur de Deo nisi metaphorice', 'sorrow and anger are not attributed to God, unless by metaphor').
st_cite(amor_vis_unitiva, 'Dionysius dicit, IV cap. de Div. Nom.: amor est vis unitiva et concretiva', 'Dionysius says (Div. Nom. iv): love is a uniting and binding force').
st_cite(deus_simplex_non_unitur, 'hoc autem in Deo locum habere non potest, cum sit simplex', 'this cannot take place in God, since He is simple').
st_cite(deus_caritas_est, 'dicitur I Ioan. IV: Deus caritas est', 'it is written (1 Jn. 4:16): God is love').
st_cite(amor_primus_actus_voluntatis, 'amor naturaliter est primus actus voluntatis et appetitus; et propter hoc, omnes alii motus appetitivi praesupponunt amorem, quasi primam radicem; unde in quocumque est voluntas vel appetitus, oportet esse amorem; ostensum est autem in Deo esse voluntatem; unde necesse est in eo ponere amorem',
        'love is naturally the first act of the will and appetite; for which reason all the other appetitive movements presuppose love, as their root and origin; hence in whomsoever there is will or appetite, there must also be love; now it has been shown that will is in God, and hence we must attribute love to Him').
st_cite(amor_nullam_imperfectionem, 'quaedam vero nullam imperfectionem designant, ut amor et gaudium', 'some imply no imperfection, as love and joy').
st_cite(proprie_de_deo_dicuntur, 'quae autem imperfectionem non important, de Deo proprie dicuntur, ut amor et gaudium, tamen sine passione', 'those that do not imply imperfection are attributed to God properly, as love and joy, yet without passion').

%   ================================================================
%   a.2  Utrum Deus omnia amet.

conclusio(st(i, 20, 2), prop(a, god, loving_all_things)).
conclusio(st(i, 20, 2), prop(a, god, loving_things_other_than_itself)).
conclusio(st(i, 20, 2), prop(a, amor_dei, infusing_and_creating_goodness_in_things)).

ratio(st(i, 20, 2), obj(1),
      [ amor_extra_se_ponit - prop(a, loving_things_other_than_itself, placed_outside_itself_into_the_beloved),
        inconveniens_extra_se - prop(e, god, placed_outside_itself_into_the_beloved) ],
      prop(e, god, loving_things_other_than_itself)).
ratio(st(i, 20, 2), obj(2),
      [ non_amat_nisi_in_seipso - prop(a, god, loving_creatures_only_as_they_are_in_himself),
        in_eo_non_aliud - prop(e, loving_creatures_only_as_they_are_in_himself, loving_things_other_than_itself) ],
      prop(e, god, loving_things_other_than_itself)).
ratio(st(i, 20, 2), obj(3),
      [ duplex_amor - if(prop(a, god, loving_all_things), prop(a, god, loving_irrational_creatures_with_love_of_concupiscence_or_of_friendship)),
        neque_concupiscentiae_neque_amicitiae - prop(e, god, loving_irrational_creatures_with_love_of_concupiscence_or_of_friendship) ],
      prop(e, god, loving_all_things)).
ratio(st(i, 20, 2), obj(4),
      [ odisti_omnes - prop(a, god, hating_those_who_work_iniquity),
        nihil_simul_odio_et_amatur - prop(e, hating_those_who_work_iniquity, loving_all_things) ],
      prop(e, god, loving_all_things)).
ratio(st(i, 20, 2), sed_contra,
      [ diligis_omnia - prop(a, god, loving_all_things) ],
      prop(a, god, loving_all_things)).
%   All existing things, inasmuch as they are, are good; and they have
%   being and any good inasmuch as they are willed by God, whose will is
%   the cause of all things (q.19 a.4).  So God wills some good to every
%   existing thing; and to love is nothing else than to will good to
%   someone.
ratio(st(i, 20, 2), respondeo(1),
      [ cuilibet_existenti_vult_bonum - prop(a, god, willing_some_good_to_every_existing_thing),
        amare_velle_bonum - prop(a, willing_some_good_to_every_existing_thing, loving_all_things),
        subintellecta - prop(a, loving_all_things, loving_things_other_than_itself) ],
      prop(a, god, loving_all_things)).
%   Not as we love: our love is moved by the goodness of the thing; the
%   love of God infuses and creates goodness in things.
ratio(st(i, 20, 2), respondeo(2),
      [ amor_dei_infundens - prop(a, amor_dei, infusing_and_creating_goodness_in_things) ],
      prop(a, amor_dei, infusing_and_creating_goodness_in_things)).

%   Ad 1: the lover is placed outside himself into the beloved inasmuch
%   as he wills the beloved good and works for it by providence; so God
%   "goes out of Himself" to all things by His providence (Dionysius).
solutio(st(i, 20, 2), 1, distinguo(inconveniens_extra_se, sensus(extra_se_secundum_esse), sensus(extra_se_per_providentiam))).
%   Ad 2: creatures were from eternity only in God, but by their being
%   in Him He knew them from eternity in their own natures, and for the
%   same reason loved them.
solutio(st(i, 20, 2), 2, distinguo(non_amat_nisi_in_seipso, sensus(quantum_ad_esse_ab_aeterno), sensus(quantum_ad_res_in_propriis_naturis))).
%   Ad 3: God does not, properly speaking, love irrational creatures
%   with the love of friendship, but with a love as it were of
%   concupiscence, ordering them to rational creatures and to Himself,
%   not as needing them.
solutio(st(i, 20, 2), 3, distinguo(neque_concupiscentiae_neque_amicitiae, sensus(amore_concupiscentiae_proprie_vel_amicitiae), sensus(amore_quasi_concupiscentiae))).
%   Ad 4: nothing prevents the same from being loved in one respect and
%   hated in another: God loves sinners as natures, and hates them as
%   sinners, which they are not from Him.
solutio(st(i, 20, 2), 4, distinguo(nihil_simul_odio_et_amatur, sensus(secundum_idem), sensus(secundum_aliud_et_aliud))).

st_cite(amor_extra_se_ponit, 'secundum Dionysium, IV cap. de Div. Nom., amor amantem extra se ponit, et eum quodammodo in amatum transfert', 'according to Dionysius (Div. Nom. iv), love places the lover outside himself, and causes him to pass, as it were, into the object of his love').
st_cite(inconveniens_extra_se, 'inconveniens autem est dicere quod Deus, extra se positus, in alia transferatur; ergo inconveniens est dicere quod Deus alia a se amet', 'it is not admissible to say that God is placed outside of Himself, and passes into other things; therefore it is inadmissible to say that God loves things other than Himself').
st_cite(non_amat_nisi_in_seipso, 'amor Dei aeternus est; sed ea quae sunt alia a Deo, non sunt ab aeterno nisi in Deo; ergo Deus non amat ea nisi in seipso', 'the love of God is eternal; but things apart from God are not from eternity, except in God; therefore God does not love anything, except as it exists in Himself').
st_cite(in_eo_non_aliud, 'sed secundum quod sunt in eo, non sunt aliud ab eo; ergo Deus non amat alia a seipso', 'but as existing in Him, they are not other than Himself; therefore God does not love things other than Himself').
st_cite(duplex_amor, 'duplex est amor, scilicet concupiscentiae, et amicitiae; ergo Deus non omnia amat', 'love is twofold, the love, namely, of desire, and the love of friendship; therefore God does not love all things').
st_cite(neque_concupiscentiae_neque_amicitiae, 'Deus creaturas irrationales non amat amore concupiscentiae, quia nullius extra se eget, nec etiam amore amicitiae, quia non potest ad res irrationales haberi, ut patet per philosophum, in VIII Ethic.',
        'God does not love irrational creatures with the love of desire, since He needs no creature outside Himself; nor with the love of friendship, since there can be no friendship with irrational creatures, as the Philosopher shows (Ethic. viii)').
st_cite(odisti_omnes, 'in Psalmo dicitur: odisti omnes qui operantur iniquitatem', 'it is written (Ps. 5:7): Thou hatest all the workers of iniquity').
st_cite(nihil_simul_odio_et_amatur, 'nihil autem simul odio habetur et amatur; ergo Deus non omnia amat', 'nothing is at the same time hated and loved; therefore God does not love all things').
st_cite(diligis_omnia, 'dicitur Sap. XI: diligis omnia quae sunt, et nihil odisti eorum quae fecisti', 'it is said (Wis. 11:25): Thou lovest all things that are, and hatest none of the things which Thou hast made').
st_cite(cuilibet_existenti_vult_bonum, 'omnia existentia, inquantum sunt, bona sunt; voluntas Dei est causa omnium rerum, et sic oportet quod intantum habeat aliquid esse, aut quodcumque bonum, inquantum est volitum a Deo; cuilibet igitur existenti Deus vult aliquod bonum',
        'all existing things, in so far as they exist, are good; the will of God is the cause of all things, and so a thing must needs have existence, or any kind of good, only inasmuch as it is willed by God; to every existing thing, then, God wills some good').
st_cite(amare_velle_bonum, 'unde, cum amare nil aliud sit quam velle bonum alicui, manifestum est quod Deus omnia quae sunt, amat', 'hence, since to love anything is nothing else than to will good to that thing, it is manifest that God loves everything that exists').
st_cite(amor_dei_infundens, 'non tamen eo modo sicut nos; amor noster non est causa bonitatis ipsius, sed e converso bonitas eius provocat amorem; sed amor Dei est infundens et creans bonitatem in rebus',
        'yet not as we love; our love, whereby we will good to anything, is not the cause of its goodness, but conversely its goodness calls forth our love; but the love of God infuses and creates goodness in things').

%   ================================================================
%   a.3  Utrum Deus aequaliter diligat omnia.

conclusio(st(i, 20, 3), prop(a, god, loving_some_things_more_than_others)).
conclusio(st(i, 20, 3), prop(e, god, loving_some_things_more_by_a_more_intense_act)).

ratio(st(i, 20, 3), obj(1),
      [ aequaliter_cura - prop(a, god, having_equal_care_of_all_things),
        providentia_ex_amore - prop(e, having_equal_care_of_all_things, loving_some_things_more_than_others) ],
      prop(e, god, loving_some_things_more_than_others)).
ratio(st(i, 20, 3), obj(2),
      [ amor_dei_essentia - prop(a, god, loving_by_his_essence),
        essentia_non_magis_et_minus - prop(e, loving_by_his_essence, loving_some_things_more_than_others) ],
      prop(e, god, loving_some_things_more_than_others)).
ratio(st(i, 20, 3), obj(3),
      [ sicut_scientia_et_voluntas - if(prop(e, god, knowing_some_things_more_than_others), prop(e, god, loving_some_things_more_than_others)),
        non_magis_scire - prop(e, god, knowing_some_things_more_than_others) ],
      prop(e, god, loving_some_things_more_than_others)).
ratio(st(i, 20, 3), sed_contra,
      [ magis_diligit_rationales - prop(a, god, loving_some_things_more_than_others) ],
      prop(a, god, loving_some_things_more_than_others)).
%   To love is to will good to someone, so a thing may be loved more or
%   less in two ways.  On the part of the act of will, more or less
%   intense: so God does not love some more, loving all by one simple act
%   always the same.
ratio(st(i, 20, 3), respondeo(1),
      [ uno_et_simplici_actu - prop(a, god, loving_all_things_by_one_simple_act),
        semper_eodem_modo - prop(e, loving_all_things_by_one_simple_act, loving_some_things_more_by_a_more_intense_act) ],
      prop(e, god, loving_some_things_more_by_a_more_intense_act)).
%   On the part of the good willed to the beloved: so God loves some
%   more, since His love is the cause of goodness in things, and nothing
%   would be better than another if He did not will it a greater good.
ratio(st(i, 20, 3), respondeo(2),
      [ maius_bonum_vult - prop(a, god, willing_a_greater_good_to_some_than_to_others),
        magis_amare_maius_bonum - prop(a, willing_a_greater_good_to_some_than_to_others, loving_some_things_more_than_others) ],
      prop(a, god, loving_some_things_more_than_others)).
%   Ad 3: understanding and willing signify acts only, and do not
%   include objects in their signification, from the diversity of which
%   God might be said to know or will more or less, as is said of love.
ratio(st(i, 20, 3), ad(3),
      [ maius_bonum_vult - prop(a, god, willing_a_greater_good_to_some_than_to_others),
        magis_amare_maius_bonum - prop(a, willing_a_greater_good_to_some_than_to_others, loving_some_things_more_than_others) ],
      prop(a, god, loving_some_things_more_than_others)).

%   Ad 1: God has equal care of all, not as dispensing equal goods to
%   all, but as governing all with equal wisdom and goodness.
solutio(st(i, 20, 3), 1, distinguo(aequaliter_cura, sensus(ex_aequali_sapientia_et_bonitate), sensus(aequalia_bona_dispensans))).
%   Ad 2: the argument holds of the intensity of love on the part of the
%   act of will, which is the divine essence; the good God wills to the
%   creature is not the divine essence.
solutio(st(i, 20, 3), 2, distinguo(essentia_non_magis_et_minus, sensus(ex_parte_actus_voluntatis), sensus(ex_parte_boni_voliti))).
solutio(st(i, 20, 3), 3, nego(sicut_scientia_et_voluntas)).

st_cite(aequaliter_cura, 'dicitur Sap. VI: aequaliter est ei cura de omnibus', 'it is said (Wis. 6:8): He hath equally care of all').
st_cite(providentia_ex_amore, 'providentia Dei, quam habet de rebus, est ex amore quo amat res; ergo aequaliter amat omnia', 'God\'s providence over things comes from the love wherewith He loves them; therefore He loves all things equally').
st_cite(amor_dei_essentia, 'amor Dei est eius essentia', 'the love of God is His essence').
st_cite(essentia_non_magis_et_minus, 'essentia Dei magis et minus non recipit; ergo nec amor eius', 'God\'s essence does not admit of degree; neither therefore does His love').
st_cite(sicut_scientia_et_voluntas, 'sicut amor Dei se extendit ad res creatas, ita et scientia et voluntas; ergo nec magis quaedam aliis diligit', 'as God\'s love extends to created things, so do His knowledge and will extend to them; therefore neither does He love some things more than others').
st_cite(non_magis_scire, 'Deus non dicitur scire quaedam magis quam alia, neque magis velle', 'God is not said to know some things more than others, nor will one thing more than another').
st_cite(magis_diligit_rationales, 'dicit Augustinus, super Ioann.: omnia diligit Deus quae fecit; et inter ea magis diligit creaturas rationales; et de illis eas amplius, quae sunt membra unigeniti sui; et multo magis ipsum unigenitum suum',
        'Augustine says (Tract. in Joan. cx): God loves all things that He has made, and amongst them rational creatures more, and of these especially those who are members of His only-begotten Son; and much more than all, His only-begotten Son Himself').
st_cite(uno_et_simplici_actu, 'Deus non magis quaedam aliis amat, quia omnia amat uno et simplici actu voluntatis', 'God does not love some things more than others, because He loves all things by an act of the will that is one, simple').
st_cite(semper_eodem_modo, 'uno modo, ex parte ipsius actus voluntatis, qui est magis vel minus intensus; et sic Deus non magis quaedam aliis amat, quia omnia amat uno et simplici actu voluntatis, et semper eodem modo se habente',
        'in one way on the part of the act of the will itself, which is more or less intense; in this way God does not love some things more than others, because He loves all things by an act of the will that is one, simple, and always the same').
st_cite(maius_bonum_vult, 'cum enim amor Dei sit causa bonitatis rerum, non esset aliquid alio melius, si Deus non vellet uni maius bonum quam alteri', 'since God\'s love is the cause of goodness in things, no one thing would be better than another, if God did not will greater good for one than for another').
st_cite(magis_amare_maius_bonum, 'alio modo, ex parte ipsius boni quod aliquis vult amato; et sic dicimur aliquem magis alio amare, cui volumus maius bonum; et hoc modo necesse est dicere quod Deus quaedam aliis magis amat',
        'in another way on the part of the good itself that a person wills for the beloved; in this way we are said to love that one more than another, for whom we will a greater good; in this way we must needs say that God loves some things more than others').

%   ================================================================
%   a.4  Utrum Deus semper magis diligat meliora.

conclusio(st(i, 20, 4), prop(a, better_thing, loved_more_by_god)).

ratio(st(i, 20, 4), obj(1),
      [ christus_melior - prop(a, christus_comparatus_generi_humano, better_thing),
        proprio_filio_non_pepercit - prop(e, christus_comparatus_generi_humano, loved_more_by_god) ],
      prop(o, better_thing, loved_more_by_god)).
ratio(st(i, 20, 4), obj(2),
      [ angelus_melior_homine - prop(a, angelus_comparatus_homini, better_thing),
        semen_abrahae_apprehendit - prop(e, angelus_comparatus_homini, loved_more_by_god) ],
      prop(o, better_thing, loved_more_by_god)).
ratio(st(i, 20, 4), obj(3),
      [ petrus_melior_ioanne - prop(a, petrus_comparatus_ioanni, better_thing),
        plus_dilexit_ioannem - prop(e, petrus_comparatus_ioanni, loved_more_by_god) ],
      prop(o, better_thing, loved_more_by_god)).
ratio(st(i, 20, 4), obj(4),
      [ innocens_melior_poenitente - prop(a, innocens_comparatus_poenitenti, better_thing),
        plus_gaudet_de_poenitente - prop(e, innocens_comparatus_poenitenti, loved_more_by_god) ],
      prop(o, better_thing, loved_more_by_god)).
ratio(st(i, 20, 4), obj(5),
      [ iustus_praescitus_melior - prop(a, iustus_praescitus_comparatus_peccatori_praedestinato, better_thing),
        peccatori_praedestinato_maius_bonum - prop(e, iustus_praescitus_comparatus_peccatori_praedestinato, loved_more_by_god) ],
      prop(o, better_thing, loved_more_by_god)).
ratio(st(i, 20, 4), sed_contra,
      [ similius_deo - prop(a, better_thing, more_like_god),
        diligit_sibi_simile - prop(a, more_like_god, loved_more_by_god) ],
      prop(a, better_thing, loved_more_by_god)).
%   For God to love one thing more is to will it a greater good (a.3);
%   and since His will is the cause of goodness in things, some things
%   are better from His willing them a greater good.
ratio(st(i, 20, 4), respondeo,
      [ ex_hoc_meliora - prop(a, better_thing, thing_to_which_god_wills_a_greater_good),
        diligere_magis_est_maius_bonum_velle - prop(a, thing_to_which_god_wills_a_greater_good, loved_more_by_god) ],
      prop(a, better_thing, loved_more_by_god)).

%   Ad 1: God loves Christ more than the whole human race, and more than
%   the whole universe of creatures, willing Him the greater good, the
%   name above every name; His excellence was not lessened by being
%   given to death.
solutio(st(i, 20, 4), 1, distinguo(proprio_filio_non_pepercit, sensus(quantum_ad_traditionem_in_mortem), sensus(quantum_ad_bonum_ei_volitum))).
%   Ad 2: God did not assume human nature because He loved man more
%   absolutely, but because man needed it more.
solutio(st(i, 20, 4), 2, distinguo(semen_abrahae_apprehendit, sensus(quantum_ad_indigentiam), sensus(quantum_ad_dilectionem_absolute))).
%   Ad 3: of the several solutions, the last: Peter was better simply
%   and more loved; John secundum quid.
solutio(st(i, 20, 4), 3, distinguo(plus_dilexit_ioannem, sensus(secundum_quid), sensus(simpliciter))).
%   Ad 4: those with more grace are better and more loved, whether
%   innocent or penitent; other things being equal, innocence is more
%   loved.  God is said to rejoice more over the penitent, as they often
%   rise more careful, humble and fervent.
solutio(st(i, 20, 4), 4, distinguo(plus_gaudet_de_poenitente, sensus(quantum_ad_gaudium), sensus(quantum_ad_dilectionem))).
%   Ad 5: goodness is to be weighed at the time when some good is to be
%   given from the divine goodness; at that time the predestined sinner
%   is the better.
solutio(st(i, 20, 4), 5, distinguo(iustus_praescitus_melior, sensus(secundum_aliud_tempus), sensus(secundum_tempus_quo_bonum_dandum))).

st_cite(christus_melior, 'manifestum est enim quod Christus est melior toto genere humano, cum sit Deus et homo', 'it is manifest that Christ is better than the whole human race, being God and man').
st_cite(proprio_filio_non_pepercit, 'Deus magis dilexit genus humanum quam Christum, quia dicitur Rom. VIII: proprio filio suo non pepercit, sed pro nobis omnibus tradidit illum', 'God loved the human race more than He loved Christ; for it is said (Rom. 8:32): He spared not His own Son, but delivered Him up for us all').
st_cite(angelus_melior_homine, 'Angelus est melior homine, unde in Psalmo VIII dicitur de homine: minuisti eum paulo minus ab Angelis', 'an angel is better than a man; hence it is said of man (Ps. 8:6): Thou hast made him a little less than the angels').
st_cite(semen_abrahae_apprehendit, 'Deus plus dilexit hominem quam Angelum, dicitur enim Hebr. II: nusquam Angelos apprehendit, sed semen Abrahae apprehendit', 'God loved men more than He did the angels, for it is said (Heb. 2:16): nowhere doth He take hold of the angels, but of the seed of Abraham He taketh hold').
st_cite(petrus_melior_ioanne, 'Petrus fuit melior Ioanne, quia plus Christum diligebat', 'Peter was better than John, since he loved Christ more').
st_cite(plus_dilexit_ioannem, 'Christus plus dilexit Ioannem quam Petrum, ut enim dicit Augustinus, super illud Ioan. XXI: hoc ipso signo Ioannes a ceteris discipulis discernitur; non quod solum eum, sed quod plus eum ceteris diligebat', 'Christ loved John more than He loved Peter; for as Augustine says: by this very mark is John distinguished from the other disciples, not that He loved him only, but that He loved him more than the rest').
st_cite(innocens_melior_poenitente, 'melior est innocens poenitente; cum poenitentia sit secunda tabula post naufragium, ut dicit Hieronymus', 'the innocent man is better than the repentant, since repentance is, as Jerome says, a second plank after shipwreck').
st_cite(plus_gaudet_de_poenitente, 'Deus plus diligit poenitentem quam innocentem, quia plus de eo gaudet, dicitur enim Luc. XV: maius gaudium erit in caelo super uno peccatore poenitentiam agente, quam super nonaginta novem iustis',
        'God loves the penitent more than the innocent, since He rejoices over him the more; for it is said (Lk. 15:7): there shall be joy in heaven upon one sinner that doth penance, more than upon ninety-nine just').
st_cite(iustus_praescitus_melior, 'melior est iustus praescitus, quam peccator praedestinatus', 'the just man who is foreknown is better than the predestined sinner').
st_cite(peccatori_praedestinato_maius_bonum, 'Deus plus diligit peccatorem praedestinatum, quia vult ei maius bonum, scilicet vitam aeternam', 'God loves the predestined sinner more, since He wills for him a greater good, life eternal').
st_cite(similius_deo, 'intantum aliquid est melius, inquantum est Deo similius', 'the better a thing is, the more like is it to God').
st_cite(diligit_sibi_simile, 'unumquodque diligit sibi simile; ut patet per illud quod habetur Eccli. XIII: omne animal diligit sibi simile; ergo meliora magis diliguntur a Deo', 'everything loves what is like itself, as appears from Ecclus. 13:19: every beast loveth its like; therefore the better things are more loved by God').
st_cite(ex_hoc_meliora, 'voluntas enim Dei est causa bonitatis in rebus; et sic, ex hoc sunt aliqua meliora, quod Deus eis maius bonum vult', 'the will of God is the cause of goodness in things; and the reason why some things are better than others is that God wills for them a greater good').
st_cite(diligere_magis_est_maius_bonum_velle, 'Deum diligere magis aliquid, nihil aliud est quam ei maius bonum velle; unde sequitur quod meliora plus amet', 'for God to love one thing more than another is nothing else than to will that thing a greater good; hence it follows that He loves more the better things').
