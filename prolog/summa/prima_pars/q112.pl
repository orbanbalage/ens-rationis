/*  summa/prima_pars/q112.pl -- I q.112, the mission of the angels.

    De missione Angelorum: some angels are sent in ministry by God (a.1);
    the higher angels are never sent to the outward ministry (a.2); those
    who are sent see the divine essence, but do not assist as the first
    hierarchy does (a.3); the five lower orders are sent, the four higher
    are not (a.4).  Texts are in summa/data/prima_pars/q112.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum aliqui Angeli mittantur in ministerium.

conclusio(st(i, 112, 1), prop(i, angel, sent_into_ministry_by_god)).

%   Obj 1: every mission is to a determinate place, and the angels'
%   actions, being intellectual, determine no place.
ratio(st(i, 112, 1), obj(1),
      [ omnis_missio_est_ad_aliquem_determinatum_locum - prop(a, sent_into_ministry_by_god, acting_in_a_determinate_place),
        actiones_angelicae_intellectuales_non_determinant_locum - prop(e, angel, acting_in_a_determinate_place) ],
      prop(e, angel, sent_into_ministry_by_god)).
%   Obj 2: if they were sent to us, something of their dignity would be
%   lost.
ratio(st(i, 112, 1), obj(2),
      [ si_mittantur_eorum_dignitati_aliquid_depereat - prop(a, sent_into_ministry_by_god, losing_something_of_its_dignity),
        quod_angelorum_dignitati_aliquid_depereat_est_inconveniens - prop(e, angel, losing_something_of_its_dignity) ],
      prop(e, angel, sent_into_ministry_by_god)).
%   Obj 3: outward occupation would hinder their contemplation, in which
%   their whole beatitude consists.
ratio(st(i, 112, 1), obj(3),
      [ si_angeli_mittuntur_retardantur_a_contemplatione - prop(a, sent_into_ministry_by_god, hindered_from_contemplation),
        tota_eorum_beatitudo_in_contemplatione_dei_consistit - prop(e, angel, hindered_from_contemplation) ],
      prop(e, angel, sent_into_ministry_by_god)).
%   Obj 4: to minister is the part of an inferior, and the angels are
%   greater than we are.
ratio(st(i, 112, 1), obj(4),
      [ ministrare_est_inferioris - prop(e, greater_than_men, sent_into_ministry_by_god),
        angeli_sunt_maiores_nobis_ordine_naturae - prop(a, angel, greater_than_men) ],
      prop(e, angel, sent_into_ministry_by_god)).
ratio(st(i, 112, 1), sed_contra,
      [ ecce_ego_mittam_angelum_meum - prop(i, angel, sent_into_ministry_by_god) ],
      prop(i, angel, sent_into_ministry_by_god)).
%   The angel's power, a particular agent, reaches one thing and not
%   another; when an angel must work on a corporeal creature, he applies
%   himself anew to it by divine command, and so is sent by God.
ratio(st(i, 112, 1), respondeo,
      [ cum_aliquid_est_fiendum_per_angelum_circa_creaturam_corpoream_angelus_a_deo_mittitur - prop(a, angelus_operans_circa_creaturam_corpoream, sent_into_ministry_by_god),
        creatura_corporalis_per_angelos_administratur - prop(a, angelus_operans_circa_creaturam_corpoream, angel) ],
      prop(i, angel, sent_into_ministry_by_god)).
%   Ad 1: an operation regulated and commanded by an intellect sometimes
%   has a determinate place.
ratio(st(i, 112, 1), ad(1),
      [ operationes_intellectuales_ab_intellectu_imperatae_interdum_determinant_sibi_loca - prop(a, angelus_operans_circa_creaturam_corpoream, acting_in_a_determinate_place),
        creatura_corporalis_per_angelos_administratur - prop(a, angelus_operans_circa_creaturam_corpoream, angel) ],
      prop(i, angel, acting_in_a_determinate_place)).
%   Ad 2: the angel's dignity is not from the empyrean heaven, so nothing
%   of it is lost when he is not there.
ratio(st(i, 112, 1), ad(2),
      [ quando_actu_non_est_in_caelo_empyreo_nihil_eius_dignitati_subtrahitur - prop(e, angelus_operans_circa_creaturam_corpoream, losing_something_of_its_dignity),
        cum_aliquid_est_fiendum_per_angelum_circa_creaturam_corpoream_angelus_a_deo_mittitur - prop(a, angelus_operans_circa_creaturam_corpoream, sent_into_ministry_by_god) ],
      prop(o, sent_into_ministry_by_god, losing_something_of_its_dignity)).
%   Ad 3: the angel rules his outward actions by intellectual operation
%   alone, so they do not hinder his contemplation.
ratio(st(i, 112, 1), ad(3),
      [ actiones_exteriores_in_nullo_impediunt_contemplationem_angeli - prop(e, angelus_operans_circa_creaturam_corpoream, hindered_from_contemplation),
        cum_aliquid_est_fiendum_per_angelum_circa_creaturam_corpoream_angelus_a_deo_mittitur - prop(a, angelus_operans_circa_creaturam_corpoream, sent_into_ministry_by_god) ],
      prop(o, sent_into_ministry_by_god, hindered_from_contemplation)).
%   Ad 4: the angels minister chiefly to God, secondarily to us, not
%   because we are greater than they, absolutely speaking.
ratio(st(i, 112, 1), ad(4),
      [ cum_aliquid_est_fiendum_per_angelum_circa_creaturam_corpoream_angelus_a_deo_mittitur - prop(a, angelus_operans_circa_creaturam_corpoream, sent_into_ministry_by_god),
        non_quia_nos_sumus_superiores_eis_simpliciter_loquendo - prop(a, angelus_operans_circa_creaturam_corpoream, greater_than_men) ],
      prop(i, greater_than_men, sent_into_ministry_by_god)).

%   Ad 1: an operation dwelling in the intellect, as contemplation,
%   determines no place; one regulated by the intellect does.
solutio(st(i, 112, 1), 1, distinguo(actiones_angelicae_intellectuales_non_determinant_locum, sensus(operatio_in_ipso_intellectu_consistens), sensus(operatio_ab_intellectu_regulata_et_imperata))).
solutio(st(i, 112, 1), 2, nego(si_mittantur_eorum_dignitati_aliquid_depereat)).
solutio(st(i, 112, 1), 3, nego(si_angeli_mittuntur_retardantur_a_contemplatione)).
%   Ad 4: one who is greater does not minister to the lesser as to his
%   chief end; but he can minister to God chiefly and to him secondarily.
solutio(st(i, 112, 1), 4, distinguo(ministrare_est_inferioris, sensus(ministrando_principaliter_ei_cui_ministratur), sensus(ministrando_principaliter_deo_et_secundario_homini))).

st_cite(omnis_missio_est_ad_aliquem_determinatum_locum, 'omnis enim missio est ad aliquem determinatum locum', 'for every mission is to some determinate place').
st_cite(actiones_angelicae_intellectuales_non_determinant_locum, 'sed actiones intellectuales non determinant aliquem locum, quia intellectus abstrahit ab hic et nunc. Cum igitur actiones angelicae sint intellectuales', 'but intellectual actions do not determine a place, for intellect abstracts from the "here" and "now." Since therefore the angelic actions are intellectual').
st_cite(si_mittantur_eorum_dignitati_aliquid_depereat, 'caelum Empyreum est locus pertinens ad dignitatem Angelorum. Si igitur ad nos mittantur in ministerium, videtur quod eorum dignitati aliquid depereat', 'the empyrean heaven is the place that beseems the angelic dignity. Therefore if they are sent to us in ministry, it seems that something of their dignity would be lost').
st_cite(quod_angelorum_dignitati_aliquid_depereat_est_inconveniens, 'quod est inconveniens', 'which is unseemly').
st_cite(si_angeli_mittuntur_retardantur_a_contemplatione, 'exterior occupatio impedit sapientiae contemplationem ... Si igitur Angeli aliqui mittuntur ad exteriora ministeria, videtur quod retardentur a contemplatione', 'external occupation hinders the contemplation of wisdom ... So if some angels are sent on external ministrations, they would seemingly be hindered from contemplation').
st_cite(tota_eorum_beatitudo_in_contemplatione_dei_consistit, 'sed tota eorum beatitudo in contemplatione Dei consistit. Si ergo mitterentur, eorum beatitudo minueretur. Quod est inconveniens', 'but the whole of their beatitude consists in the contemplation of God. So if they were sent, their beatitude would be lessened; which is unfitting').
st_cite(ministrare_est_inferioris, 'ministrare est inferioris, unde dicitur Lucae XXII, quis maior est, qui recumbit, an ille qui ministrat? Nonne qui recumbit?', 'to minister is the part of an inferior; hence it is written (Lk. 22:27): "Which is the greater, he that sitteth at table, or he that serveth? is not he that sitteth at table?"').
st_cite(angeli_sunt_maiores_nobis_ordine_naturae, 'sed Angeli sunt maiores nobis ordine naturae', 'but the angels are naturally greater than we are').
st_cite(ecce_ego_mittam_angelum_meum, 'dicitur Exod. XXIII, ecce ego mittam Angelum meum, qui praecedat te', 'it is written (Ex. 23:20): "Behold I will send My angels who shall go before thee."').
st_cite(cum_aliquid_est_fiendum_per_angelum_circa_creaturam_corpoream_angelus_a_deo_mittitur, 'cum igitur aliquid est fiendum per aliquem Angelum circa aliquam creaturam corpoream, de novo applicatur Angelus illi corpori sua virtute; et sic Angelus de novo incipit ibi esse. Et hoc totum procedit ex imperio divino. Unde sequitur, secundum praemissa, quod Angelus a Deo mittatur', 'whenever an angel has to perform any work concerning a corporeal creature, the angel applies himself anew to that body by his power; and in that way begins to be there afresh. Now all this takes place by Divine command. Hence it follows that an angel is sent by God').
st_cite(creatura_corporalis_per_angelos_administratur, 'manifestum est autem per supra dicta, quod creatura corporalis per Angelos administratur', 'but it is clear from what was above stated ..., that the corporeal creature is governed by the angels').
st_cite(operationes_intellectuales_ab_intellectu_imperatae_interdum_determinant_sibi_loca, 'alio modo dicitur aliqua actio intellectualis, quia est ab aliquo intellectu regulata et imperata. Et sic manifestum est quod operationes intellectuales interdum determinant sibi loca', 'in another sense an action is said to be intellectual because it is regulated and commanded by some intellect; in that sense the intellectual operations evidently have sometimes a determinate place').
st_cite(quando_actu_non_est_in_caelo_empyreo_nihil_eius_dignitati_subtrahitur, 'non tamen Angelus aliquid dignitatis accipit a caelo Empyreo. Et ideo quando actu non est in caelo Empyreo, nihil eius dignitati subtrahitur', 'yet an angel does not derive his dignity from the empyrean heaven; so when he is not actually in the empyrean heaven, nothing of his dignity is lost').
st_cite(actiones_exteriores_in_nullo_impediunt_contemplationem_angeli, 'sed Angelus per solam intellectualem operationem regulat suas actiones exteriores. Unde actiones exteriores in nullo impediunt eius contemplationem', 'an angel, on the contrary, regulates his exterior actions by intellectual operation alone. Hence it follows that his external occupations in no respect impede his contemplation').
st_cite(non_quia_nos_sumus_superiores_eis_simpliciter_loquendo, 'Angeli in suis actionibus exterioribus ministrant principaliter Deo, et secundario nobis. Non quia nos sumus superiores eis, simpliciter loquendo', 'in their external actions the angels chiefly minister to God, and secondarily to us; not because we are superior to them, absolutely speaking').

%   ================================================================
%   a.2  Utrum omnes mittantur.

conclusio(st(i, 112, 2), prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry)).

%   Obj 1: "all are ministering spirits, sent to minister".
ratio(st(i, 112, 2), obj(1),
      [ omnes_sunt_administratorii_spiritus_in_ministerium_missi - prop(a, angel, sent_into_ministry_by_god),
        implicitum_qui_in_ministerium_mittitur_ad_exterius_ministerium_mittitur - prop(a, sent_into_ministry_by_god, sent_to_the_outward_ministry) ],
      prop(a, angel, sent_to_the_outward_ministry)).
%   Obj 2: a Seraph, of the highest order, was sent to purify the lips
%   of the prophet.
ratio(st(i, 112, 2), obj(2),
      [ angelus_missus_ad_isaiam_erat_de_ordine_seraphim - prop(a, angelus_qui_purgavit_labia_prophetae, angelus_ordinum_superiorum),
        seraphim_est_missus_ad_purgandum_labia_prophetae - prop(a, angelus_qui_purgavit_labia_prophetae, sent_to_the_outward_ministry) ],
      prop(i, angelus_ordinum_superiorum, sent_to_the_outward_ministry)).
%   Obj 3: the divine persons, who infinitely excel the angels, are
%   sent; much more then the highest angels.
ratio(st(i, 112, 2), obj(3),
      [ divinae_personae_mittuntur_in_ministerium - prop(a, persona_divina, sent_to_the_outward_ministry),
        ergo_multo_magis_supremi_angeli_mittuntur - if(prop(a, persona_divina, sent_to_the_outward_ministry), prop(a, angelus_ordinum_superiorum, sent_to_the_outward_ministry)) ],
      prop(a, angelus_ordinum_superiorum, sent_to_the_outward_ministry)).
%   Obj 4: the higher are not sent only because they execute through the
%   lower; but every angel save the last has one below him, so only the
%   last would be sent.
ratio(st(i, 112, 2), obj(4),
      [ implicitum_qui_divina_ministeria_per_inferiores_exequitur_non_mittitur - prop(e, executing_the_divine_ministries_through_the_inferior_angels, sent_to_the_outward_ministry),
        superiores_angeli_exequuntur_divina_ministeria_per_inferiores_et_quilibet_habet_inferiorem - prop(a, angelus_habens_inferiorem_angelum, executing_the_divine_ministries_through_the_inferior_angels) ],
      prop(e, angelus_habens_inferiorem_angelum, sent_to_the_outward_ministry)).
ratio(st(i, 112, 2), sed_contra,
      [ superiora_agmina_usum_exterioris_ministerii_nequaquam_habent - prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry) ],
      prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry)).
%   The angelic order is by the gifts of grace, and the order of grace
%   has no higher order for which it should be passed over; and nothing
%   in the divine ministries is beyond the lower orders.  So the higher
%   execute through the lower, and are never sent.
ratio(st(i, 112, 2), respondeo(1),
      [ implicitum_qui_divina_ministeria_per_inferiores_exequitur_non_mittitur - prop(e, executing_the_divine_ministries_through_the_inferior_angels, sent_to_the_outward_ministry),
        ordo_gratiae_non_praetermittitur_et_nihil_est_quod_per_inferiores_ordines_exerceri_non_possit - prop(a, angelus_ordinum_superiorum, executing_the_divine_ministries_through_the_inferior_angels) ],
      prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry)).
%   Hence not every angel is sent to the outward ministry.
ratio(st(i, 112, 2), respondeo(2),
      [ superiora_agmina_usum_exterioris_ministerii_nequaquam_habent - prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry),
        implicitum_angelus_superiorum_ordinum_est_angelus - prop(a, angelus_ordinum_superiorum, angel) ],
      prop(o, angel, sent_to_the_outward_ministry)).
%   Unequal angels may be sent immediately, the higher to the higher
%   ministries (ad 4).
ratio(st(i, 112, 2), respondeo(3),
      [ implicitum_angelus_missus_ad_altius_ministerium_ad_exterius_ministerium_mittitur - prop(a, angelus_missus_ad_altius_ministerium, sent_to_the_outward_ministry),
        superiores_mittuntur_ad_altiora_ministeria_inferiores_ad_inferiora - prop(a, angelus_missus_ad_altius_ministerium, angelus_habens_inferiorem_angelum) ],
      prop(i, angelus_habens_inferiorem_angelum, sent_to_the_outward_ministry)).
%   Ad 1: by the interior mission, as one angel enlightens another, all
%   are sent; by the exterior, not all.
ratio(st(i, 112, 2), ad(1),
      [ superiora_agmina_usum_exterioris_ministerii_nequaquam_habent - prop(e, angelus_ordinum_superiorum, sent_to_the_outward_ministry),
        missione_interiori_omnes_angeli_mittuntur - prop(a, angelus_ordinum_superiorum, sent_into_ministry_by_god) ],
      prop(o, sent_into_ministry_by_god, sent_to_the_outward_ministry)).
%   Ad 2: the angel sent to the prophet was of the lower angels, called a
%   Seraph equivocally.
ratio(st(i, 112, 2), ad(2),
      [ angelus_missus_ad_purgandum_labia_prophetae_fuit_de_inferioribus_angelis - prop(e, angelus_qui_purgavit_labia_prophetae, angelus_ordinum_superiorum) ],
      prop(e, angelus_qui_purgavit_labia_prophetae, angelus_ordinum_superiorum)).
%   Ad 3: the divine persons are not sent in ministry, but are said to be
%   sent equivocally.
ratio(st(i, 112, 2), ad(3),
      [ divinae_personae_non_mittuntur_in_ministerium - prop(e, persona_divina, sent_to_the_outward_ministry) ],
      prop(e, persona_divina, sent_to_the_outward_ministry)).
%   Ad 4: there are many grades in the divine ministries, so unequal
%   angels can be sent immediately.
ratio(st(i, 112, 2), ad(4),
      [ nihil_prohibet_inaequales_angelos_immediate_ad_ministeria_mitti - prop(e, angelus_missus_ad_altius_ministerium, executing_the_divine_ministries_through_the_inferior_angels),
        superiores_mittuntur_ad_altiora_ministeria_inferiores_ad_inferiora - prop(a, angelus_missus_ad_altius_ministerium, angelus_habens_inferiorem_angelum) ],
      prop(o, angelus_habens_inferiorem_angelum, executing_the_divine_ministries_through_the_inferior_angels)).

solutio(st(i, 112, 2), 1, nego(implicitum_qui_in_ministerium_mittitur_ad_exterius_ministerium_mittitur)).
%   Ad 2: following Dionysius, the angel sent was of a lower order and was
%   called a Seraph only equivocally ("incendens"), so the premiss that he
%   was of the highest order is denied.  St Thomas's other answer (the
%   Seraph purified the lips through a lower angel, as the Pope absolves
%   through another) denies instead that the Seraph was himself sent.
solutio(st(i, 112, 2), 2, nego(angelus_missus_ad_isaiam_erat_de_ordine_seraphim)).
solutio(st(i, 112, 2), 3, nego(divinae_personae_mittuntur_in_ministerium)).
solutio(st(i, 112, 2), 4, nego(superiores_angeli_exequuntur_divina_ministeria_per_inferiores_et_quilibet_habet_inferiorem)).

st_cite(omnes_sunt_administratorii_spiritus_in_ministerium_missi, 'dicit enim apostolus, ad Heb. I, omnes sunt administratorii spiritus, in ministerium missi', 'for the Apostle says (Heb. 1:14): "All are ministering spirits, sent to minister"').
st_cite(implicitum_qui_in_ministerium_mittitur_ad_exterius_ministerium_mittitur, '(implicitum:) qui in ministerium mittitur, ad exterius ministerium mittitur', '(implicit:) whoever is sent in ministry is sent to the external ministry').
st_cite(angelus_missus_ad_isaiam_erat_de_ordine_seraphim, 'inter ordines supremus est ordo Seraphim, ut ex supra dictis patet. Sed Seraphim est missus ad purgandum labia prophetae', 'among the orders, the highest is that of the Seraphim, as stated above .... But a Seraph was sent to purify the lips of the prophet').
st_cite(seraphim_est_missus_ad_purgandum_labia_prophetae, 'Seraphim est missus ad purgandum labia prophetae, ut habetur Isaiae VI', 'a Seraph was sent to purify the lips of the prophet (Is. 6:6,7)').
st_cite(divinae_personae_mittuntur_in_ministerium, 'sed divinae personae mittuntur, ut supra dictum est', 'but the Divine Persons are sent').
st_cite(ergo_multo_magis_supremi_angeli_mittuntur, 'divinae personae in infinitum excedunt omnes ordines Angelorum ... Ergo multo magis quicumque supremi Angeli', 'the Divine Persons infinitely excel all the angelic orders ... Therefore much more are even the highest angels sent').
st_cite(implicitum_qui_divina_ministeria_per_inferiores_exequitur_non_mittitur, '(implicitum:) qui divina ministeria per inferiores Angelos exequitur, ad exterius ministerium non mittitur', '(implicit:) he who executes the Divine ministries by means of the inferior angels is not sent to the external ministry').
st_cite(superiores_angeli_exequuntur_divina_ministeria_per_inferiores_et_quilibet_habet_inferiorem, 'si superiores Angeli non mittuntur ad exterius ministerium, hoc non est nisi quia superiores Angeli exequuntur divina ministeria per inferiores. Sed cum omnes Angeli sint inaequales, ut supra dictum est, quilibet Angelus habet inferiorem Angelum, praeter ultimum', 'if the superior angels are not sent to the external ministries, this can only be because the superior angels execute the Divine ministries by means of the inferior angels. But as all the angels are unequal, as stated above ..., each angel has an angel inferior to himself except the last one').
st_cite(superiora_agmina_usum_exterioris_ministerii_nequaquam_habent, 'Gregorius dicit, referens sententiam Dionysii, superiora agmina usum exterioris ministerii nequaquam habent', 'Gregory says (Hom. xxxiv in Evang.), quoting the statement of Dionysius (Coel. Hier. xiii), that "the higher ranks fulfil no exterior service."').
st_cite(ordo_gratiae_non_praetermittitur_et_nihil_est_quod_per_inferiores_ordines_exerceri_non_possit, 'ordo angelicus attenditur secundum dona gratiarum. Ordo autem gratiae non habet alium superiorem ordinem, propter quem praetermitti debeat ... Nihil etiam est ita magnum in ministeriis divinis, quod per inferiores ordines exerceri non possit', 'the angelic order is according to the gifts of grace. Now the order of grace has no order above itself for the sake of which it should be passed over ... Further, there is nothing in the Divine ministries above the capacity of the inferior orders').
st_cite(implicitum_angelus_superiorum_ordinum_est_angelus, '(implicitum:) Angelus superiorum ordinum est Angelus', '(implicit:) an angel of the higher orders is an angel').
st_cite(implicitum_angelus_missus_ad_altius_ministerium_ad_exterius_ministerium_mittitur, '(implicitum:) Angelus qui ad altius ministerium mittitur, ad exterius ministerium mittitur', '(implicit:) an angel sent to a higher ministry is sent to the external ministry').
st_cite(superiores_mittuntur_ad_altiora_ministeria_inferiores_ad_inferiora, 'ita tamen quod superiores mittantur ad altiora ministeria, inferiores vero ad inferiora', 'in such a manner however that the superior are sent to the higher ministries, and the lower to the inferior ministries').
st_cite(missione_interiori_omnes_angeli_mittuntur, 'alia est interior, secundum intellectuales effectus, prout scilicet unus Angelus illuminat alium, et sic omnes Angeli mittuntur', 'and an interior mission, in respect of some intellectual effect, just as one angel enlightens another—and in this way all the angels are sint').
st_cite(angelus_missus_ad_purgandum_labia_prophetae_fuit_de_inferioribus_angelis, 'secundum Dionysium, quod ille Angelus qui missus est ad purgandum labia prophetae, fuit de inferioribus Angelis; sed dictus est Seraphim, idest incendens, aequivoce', 'according to Dionysius (Coel. Hier. xiii), the angel who was sent to purify the prophet''s lips was one of the inferior order; but was called a "Seraph," that is, "kindling " in an equivocal sense').
st_cite(divinae_personae_non_mittuntur_in_ministerium, 'divinae personae non mittuntur in ministerium, sed aequivoce mitti dicuntur', 'the Divine Persons are not sent in ministry, but are said to be sent in an equivocal sense').
st_cite(nihil_prohibet_inaequales_angelos_immediate_ad_ministeria_mitti, 'in divinis ministeriis est multiplex gradus. Unde nihil prohibet etiam inaequales Angelos immediate ad ministeria mitti', 'a manifold grade exists in the Divine ministries. Hence there is nothing to prevent angels though unequal from being sent immediately in ministry').

%   ================================================================
%   a.3  Utrum illi qui mittuntur, assistant.

conclusio(st(i, 112, 3), prop(a, angelus_missus_in_ministerium, seeing_the_divine_essence_immediately)).
conclusio(st(i, 112, 3), prop(e, angelus_missus_in_ministerium, assisting_before_god)).

%   Obj 1: "the angels are sent, and assist".
ratio(st(i, 112, 3), obj(1),
      [ et_mittuntur_angeli_et_assistunt - prop(a, angelus_missus_in_ministerium, assisting_before_god) ],
      prop(a, angelus_missus_in_ministerium, assisting_before_god)).
%   Obj 2: Raphael was sent to Tobias, yet stands before God.
ratio(st(i, 112, 3), obj(2),
      [ angelus_tobiae_in_ministerium_missus_fuit - prop(a, raphael, angelus_missus_in_ministerium),
        ego_sum_raphael_unus_ex_septem_qui_adstamus_ante_deum - prop(a, raphael, assisting_before_god) ],
      prop(i, angelus_missus_in_ministerium, assisting_before_god)).
%   Obj 3: Satan assisted God, and every holy angel is nearer to God than
%   he.
ratio(st(i, 112, 3), obj(3),
      [ satan_assistit_deo - prop(a, diabolus, assisting_before_god),
        ergo_multo_magis_angeli_qui_mittuntur_assistunt - if(prop(a, diabolus, assisting_before_god), prop(a, angelus_missus_in_ministerium, assisting_before_god)) ],
      prop(a, angelus_missus_in_ministerium, assisting_before_god)).
%   Obj 4: the lower do not assist only because they are enlightened
%   through the higher; but every angel save the highest is so
%   enlightened, so only the highest would assist.
ratio(st(i, 112, 3), obj(4),
      [ si_inferiores_non_assistunt_hoc_est_quia_per_superiores_illuminationes_recipiunt - prop(e, enlightened_through_a_superior_angel, assisting_before_god),
        quilibet_angelus_per_superiorem_divinas_illuminationes_suscipit - prop(a, angelus_inferior_primae_hierarchiae, enlightened_through_a_superior_angel) ],
      prop(e, angelus_inferior_primae_hierarchiae, assisting_before_god)).
%   Those powers assist who do not go forth as messengers to men.
ratio(st(i, 112, 3), sed_contra,
      [ assistunt_potestates_quae_ad_nuntianda_non_exeunt - prop(e, going_forth_to_announce_things_to_men, assisting_before_god),
        implicitum_angelus_missus_exit_ad_nuntiandum - prop(a, angelus_missus_in_ministerium, going_forth_to_announce_things_to_men) ],
      prop(e, angelus_missus_in_ministerium, assisting_before_god)).
%   All the angels see the divine essence immediately, and in this
%   respect even those who minister are said to assist.
ratio(st(i, 112, 3), respondeo(1),
      [ omnes_angeli_divinam_essentiam_immediate_vident - prop(a, angel, seeing_the_divine_essence_immediately),
        implicitum_angelus_missus_est_angelus - prop(a, angelus_missus_in_ministerium, angel) ],
      prop(a, angelus_missus_in_ministerium, seeing_the_divine_essence_immediately)).
%   But only the higher angels of the first hierarchy perceive the
%   secrets of the divine mysteries in the divine essence itself, and in
%   this respect they alone are said to assist.
ratio(st(i, 112, 3), respondeo(2),
      [ soli_superiores_qui_sunt_primae_hierarchiae_assistere_dicuntur - prop(a, assisting_before_god, of_the_first_hierarchy),
        implicitum_angelus_missus_non_est_de_prima_hierarchia - prop(e, angelus_missus_in_ministerium, of_the_first_hierarchy) ],
      prop(e, angelus_missus_in_ministerium, assisting_before_god)).
%   Ad 3: Satan did not assist, but was present among the assistants.
ratio(st(i, 112, 3), ad(3),
      [ satan_non_dicitur_astitisse - prop(e, diabolus, assisting_before_god) ],
      prop(e, diabolus, assisting_before_god)).
%   Ad 4: all the assistants see some things immediately, though the
%   higher among them see more and enlighten the lower.
ratio(st(i, 112, 3), ad(4),
      [ omnes_assistentes_aliqua_immediate_vident_in_claritate_divinae_essentiae - prop(a, angelus_inferior_primae_hierarchiae, assisting_before_god),
        quilibet_angelus_per_superiorem_divinas_illuminationes_suscipit - prop(a, angelus_inferior_primae_hierarchiae, enlightened_through_a_superior_angel) ],
      prop(i, enlightened_through_a_superior_angel, assisting_before_god)).

%   Ad 1-2: they proceed from the first mode of assisting, seeing the
%   divine essence.
solutio(st(i, 112, 3), 1, distinguo(et_mittuntur_angeli_et_assistunt, sensus(primo_modo_assistendi), sensus(secundo_modo_assistendi))).
solutio(st(i, 112, 3), 2, distinguo(ego_sum_raphael_unus_ex_septem_qui_adstamus_ante_deum, sensus(primo_modo_assistendi), sensus(secundo_modo_assistendi))).
solutio(st(i, 112, 3), 3, nego(satan_assistit_deo)).
%   Ad 4: he does not assist who sees nothing immediately in the divine
%   essence; but one may receive some things through a higher and still
%   assist.
solutio(st(i, 112, 3), 4, distinguo(si_inferiores_non_assistunt_hoc_est_quia_per_superiores_illuminationes_recipiunt, sensus(qui_nihil_immediate_videt_in_claritate_divinae_essentiae), sensus(qui_plura_per_superiorem_percipit))).

st_cite(et_mittuntur_angeli_et_assistunt, 'dicit enim Gregorius, in homilia, et mittuntur igitur Angeli, et assistunt', 'for Gregory says (Hom. xxxiv in Evang.): "So the angels are sent, and assist"').
st_cite(angelus_tobiae_in_ministerium_missus_fuit, 'Angelus Tobiae in ministerium missus fuit', 'the angel was sent to administer to Tobias').
st_cite(ego_sum_raphael_unus_ex_septem_qui_adstamus_ante_deum, 'sed tamen ipse dixit, ego sum Raphael Angelus, unus ex septem qui adstamus ante Deum, ut habetur Tobiae XII', 'yet he said, "I am the angel Raphael, one of the seven who stand before the Lord" (Tob. 12:15)').
st_cite(satan_assistit_deo, 'sed Satan assistit Deo; secundum quod dicitur Iob I, cum assisterent filii Dei coram domino, affuit inter eos et Satan', 'yet Satan assisted God, according to Job 1:6: "When the sons of God came to stand before the Lord, Satan also was present among them."').
st_cite(ergo_multo_magis_angeli_qui_mittuntur_assistunt, 'quilibet Angelus beatus propinquior est Deo quam Satan ... Ergo multo magis Angeli qui mittuntur in ministerium, assistunt', 'every holy angel is nearer to God than Satan is ... Therefore much more do the angels, who are sent to minister, assist').
st_cite(si_inferiores_non_assistunt_hoc_est_quia_per_superiores_illuminationes_recipiunt, 'si inferiores Angeli non assistunt, hoc non est nisi quia non immediate, sed per superiores Angelos divinas illuminationes recipiunt', 'if the inferior angels do not assist, the reason is because they receive the Divine enlightenment, not immediately, but through the superior angels').
st_cite(quilibet_angelus_per_superiorem_divinas_illuminationes_suscipit, 'sed quilibet Angelus per superiorem divinas illuminationes suscipit, excepto eo qui est inter omnes supremus', 'but every angel receives the Divine enlightenment from a superior, except the one who is highest of all').
st_cite(assistunt_potestates_quae_ad_nuntianda_non_exeunt, 'assistunt, inquit, illae potestates, quae ad quaedam hominibus nuntianda non exeunt', '"Those powers assist, who do not go forth as messengers to men."').
st_cite(implicitum_angelus_missus_exit_ad_nuntiandum, '(implicitum:) Angelus qui in ministerium mittitur, exit ad aliqua hominibus nuntianda', '(implicit:) an angel who is sent in ministry goes forth as a messenger to men').
st_cite(omnes_angeli_divinam_essentiam_immediate_vident, 'considerandum est ergo quod omnes Angeli divinam essentiam immediate vident, et quantum ad hoc, omnes etiam qui ministrant, assistere dicuntur', 'we must therefore observe that all the angels gaze upon the Divine Essence immediately; in regard to which all, even those who minister, are said to assist').
st_cite(implicitum_angelus_missus_est_angelus, '(implicitum:) Angelus qui in ministerium mittitur est Angelus', '(implicit:) an angel who is sent in ministry is an angel').
st_cite(soli_superiores_qui_sunt_primae_hierarchiae_assistere_dicuntur, 'sed non omnes Angeli secreta divinorum mysteriorum in ipsa claritate divinae essentiae percipere possunt; sed soli superiores ... Et secundum hoc, soli superiores, qui sunt primae hierarchiae, assistere dicuntur', 'yet not all the angels can perceive the secrets of the Divine mysteries in the clearness itself of the Divine Essence; but only the superior angels ...: and in that respect only the superior angels belonging to the highest hierarchy are said to assist').
st_cite(implicitum_angelus_missus_non_est_de_prima_hierarchia, '(implicitum:) Angelus qui in ministerium mittitur non est de prima hierarchia', '(implicit:) an angel who is sent in ministry is not of the highest hierarchy').
st_cite(satan_non_dicitur_astitisse, 'Satan non dicitur astitisse, sed inter assistentes affuisse describitur', 'Satan is not described as having assisted, but as present among the assistants').
st_cite(omnes_assistentes_aliqua_immediate_vident_in_claritate_divinae_essentiae, 'omnes assistentes aliqua immediate vident in claritate divinae essentiae; et ideo totius primae hierarchiae proprium esse dicitur immediate illuminari a Deo', 'all the assistants see some things immediately in the glory of the Divine Essence; and so it may be said that it is the prerogative of the whole of the highest hierarchy to be immediately enlightened by God').

%   ================================================================
%   a.4  De quibus ordinibus mittantur.

conclusio(st(i, 112, 4), prop(e, angelus_ordinis_dominationum, sent_to_the_outward_ministry)).
conclusio(st(i, 112, 4), prop(a, angelus_quinque_inferiorum_ordinum, sent_to_the_outward_ministry)).

%   Obj 1: all the angels either assist or minister, and those of the
%   second hierarchy do not assist.
ratio(st(i, 112, 4), obj(1),
      [ implicitum_qui_ministrat_in_ministerium_mittitur - prop(a, ministering, sent_to_the_outward_ministry),
        angeli_secundae_hierarchiae_non_assistunt_ergo_ministrant - prop(a, angelus_secundae_hierarchiae, ministering) ],
      prop(a, angelus_secundae_hierarchiae, sent_to_the_outward_ministry)).
%   Obj 2: more minister than assist, which would not be unless the
%   second hierarchy were sent.
ratio(st(i, 112, 4), obj(2),
      [ plures_sunt_qui_ministrant_quam_qui_assistunt - prop(a, numerus_ministrantium, greater_than_the_number_of_the_assistants),
        hoc_non_esset_si_angeli_secundae_hierarchiae_non_mitterentur - if(prop(a, numerus_ministrantium, greater_than_the_number_of_the_assistants), prop(a, angelus_secundae_hierarchiae, sent_to_the_outward_ministry)) ],
      prop(a, angelus_secundae_hierarchiae, sent_to_the_outward_ministry)).
%   The dominations are above all subjection, and to be sent implies
%   subjection.
ratio(st(i, 112, 4), sed_contra,
      [ mitti_in_ministerium_ad_subiectionem_pertinet - prop(a, sent_to_the_outward_ministry, subject_to_another),
        dominationes_sunt_maiores_omni_subiectione - prop(e, angelus_ordinis_dominationum, subject_to_another) ],
      prop(e, angelus_ordinis_dominationum, sent_to_the_outward_ministry)).
%   To be sent belongs to the execution of a divine ministry, and the
%   angels' properties are shown by their names; the name "dominations"
%   signifies no execution, but only disposition and command.
ratio(st(i, 112, 4), respondeo(1),
      [ mitti_ad_exterius_ministerium_pertinet_ad_executionem_quae_ex_nomine_manifestatur - prop(a, sent_to_the_outward_ministry, having_a_name_that_signifies_some_execution),
        in_nomine_dominationum_non_importatur_aliqua_executio - prop(e, angelus_ordinis_dominationum, having_a_name_that_signifies_some_execution) ],
      prop(e, angelus_ordinis_dominationum, sent_to_the_outward_ministry)).
%   The names of the five lower orders signify some execution, and those
%   orders are sent whose names signify it.
ratio(st(i, 112, 4), respondeo(2),
      [ angeli_illorum_ordinum_mittuntur_ex_quorum_nominibus_aliqua_executio_datur_intelligi - prop(a, having_a_name_that_signifies_some_execution, sent_to_the_outward_ministry),
        in_nominibus_inferiorum_ordinum_intelligitur_aliqua_executio - prop(a, angelus_quinque_inferiorum_ordinum, having_a_name_that_signifies_some_execution) ],
      prop(a, angelus_quinque_inferiorum_ordinum, sent_to_the_outward_ministry)).
%   So not all of the second hierarchy are sent.
ratio(st(i, 112, 4), respondeo(3),
      [ dominationes_non_sunt_exequentes_ministerium - prop(e, angelus_ordinis_dominationum, sent_to_the_outward_ministry),
        implicitum_dominationes_sunt_de_secunda_hierarchia - prop(a, angelus_ordinis_dominationum, angelus_secundae_hierarchiae) ],
      prop(o, angelus_secundae_hierarchiae, sent_to_the_outward_ministry)).
%   Ad 1: the dominations are reckoned among the ministering angels, not
%   as executing but as disposing and commanding.
ratio(st(i, 112, 4), ad(1),
      [ dominationes_non_sunt_exequentes_ministerium - prop(e, angelus_ordinis_dominationum, sent_to_the_outward_ministry),
        dominationes_computantur_inter_angelos_ministrantes - prop(a, angelus_ordinis_dominationum, ministering) ],
      prop(o, ministering, sent_to_the_outward_ministry)).
%   Ad 2: Gregory's opinion is verified as to the number of orders: six
%   minister and three assist.
ratio(st(i, 112, 4), ad(2),
      [ haec_opinio_salvatur_quantum_ad_numerum_ordinum - prop(a, numerus_ministrantium, greater_than_the_number_of_the_assistants) ],
      prop(a, numerus_ministrantium, greater_than_the_number_of_the_assistants)).

solutio(st(i, 112, 4), 1, nego(implicitum_qui_ministrat_in_ministerium_mittitur)).
solutio(st(i, 112, 4), 2, nego(hoc_non_esset_si_angeli_secundae_hierarchiae_non_mitterentur)).

st_cite(implicitum_qui_ministrat_in_ministerium_mittitur, '(implicitum:) qui ministrat, ad exterius ministerium mittitur', '(implicit:) whoever ministers is sent to external ministry').
st_cite(angeli_secundae_hierarchiae_non_assistunt_ergo_ministrant, 'Angeli enim omnes vel assistunt vel ministrant; secundum quod habetur Dan. VII. Sed Angeli secundae hierarchiae non assistunt', 'for all the angels either assist, or minister, according to Dan. 7:10. But the angels of the second hierarchy do not assist').
st_cite(plures_sunt_qui_ministrant_quam_qui_assistunt, 'Gregorius dicit, XVII Moral., quod plures sunt qui ministrant, quam qui assistunt', 'Gregory says (Moral. xvii) that "there are more who minister than who assist."').
st_cite(hoc_non_esset_si_angeli_secundae_hierarchiae_non_mitterentur, 'sed hoc non esset, si Angeli secundae hierarchiae in ministerium non mitterentur', 'this would not be the case if the angels of the second hierarchy were not sent in ministry').
st_cite(mitti_in_ministerium_ad_subiectionem_pertinet, 'sed mitti in ministerium, ad subiectionem pertinet', 'but to be sent implies subjection').
st_cite(dominationes_sunt_maiores_omni_subiectione, 'Dionysius dicit, quod dominationes sunt maiores omni subiectione', 'Dionysius says (Coel. Hier. viii) that the "Dominations are above all subjection."').
st_cite(mitti_ad_exterius_ministerium_pertinet_ad_executionem_quae_ex_nomine_manifestatur, 'mitti ad exterius ministerium proprie convenit Angelo, secundum quod ex divino imperio operatur circa aliquam creaturam corporalem; quod quidem pertinet ad executionem divini ministerii. Proprietates autem Angelorum ex eorum nominibus manifestantur', 'to be sent to external ministry properly belongs to an angel according as he acts by Divine command in respect of any corporeal creature; which is part of the execution of the Divine ministry. Now the angelic properties are manifested by their names').
st_cite(in_nomine_dominationum_non_importatur_aliqua_executio, 'in nomine autem dominationum non importatur aliqua executio, sed sola dispositio et imperium de exequendis', 'but the name "dominations" does not signify any such administration, but only disposition and command in administering').
st_cite(angeli_illorum_ordinum_mittuntur_ex_quorum_nominibus_aliqua_executio_datur_intelligi, 'et ideo Angeli illorum ordinum ad exterius ministerium mittuntur, ex quorum nominibus aliqua executio datur intelligi', 'and therefore the angels of those orders are sent to external ministry whose names signify some kind of administration').
st_cite(in_nominibus_inferiorum_ordinum_intelligitur_aliqua_executio, 'sed in nominibus inferiorum ordinum intelligitur aliqua executio ... Unde ad hos quinque ordines pertinet in exterius ministerium mitti, non autem ad quatuor superiores', 'on the other hand, the names of the inferior orders imply administration ... Hence it belongs to these five orders to be sent to external ministry; not to the four superior orders').
st_cite(dominationes_non_sunt_exequentes_ministerium, 'dominationes computantur quidem inter Angelos ministrantes, non sicut exequentes ministerium', 'the Dominations are reckoned among the ministering angels, not as exercising').
st_cite(implicitum_dominationes_sunt_de_secunda_hierarchia, '(implicitum:) dominationes sunt de secunda hierarchia', '(implicit:) the Dominations are of the second hierarchy').
st_cite(dominationes_computantur_inter_angelos_ministrantes, 'dominationes computantur quidem inter Angelos ministrantes, non sicut exequentes ministerium, sed sicut disponentes et mandantes quid per alios fieri debeat', 'the Dominations are reckoned among the ministering angels, not as exercising but as disposing and commanding what is to be done by others').
st_cite(haec_opinio_salvatur_quantum_ad_numerum_ordinum, 'Gregorius enim dicit plures esse ministrantes quam assistentes ... Et haec opinio salvatur quantum ad numerum ordinum, dum sex ministrant, et tres assistunt', 'for Gregory says that those who minister are more numerous than those who assist ... This opinion is verified as regards the number of orders, as six administer and three assist').
