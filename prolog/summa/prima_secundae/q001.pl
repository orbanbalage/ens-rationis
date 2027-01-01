/*  summa/prima_secundae/q001.pl -- I-II q.1, man's last end.

    De ultimo fine hominis: every human action is for an end (a.1); every
    agent acts for an end, the rational nature moving itself, the
    irrational moved by another (a.2); human acts are specified by the
    end (a.3); in the essential order of ends there is no infinite
    process (a.4); one man's will cannot tend to several things as last
    ends (a.5); whatever man desires, he desires for the last end (a.6);
    all men agree in desiring the last end as to its aspect, not as to
    the thing in which it is sought (a.7); other creatures concur in
    man's last end as to the thing, which is God, but not as to its
    attainment (a.8).  Texts are in summa/data/prima_secundae/q001.pl.
    This opens the Prima Secundae.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum homini conveniat agere propter finem.

conclusio(st(i_ii, 1, 1), prop(a, actus_humanus, done_for_an_end)).

%   Obj 1: a cause is naturally first; the end is last; so the end is no
%   cause; and that for which a man acts is the cause of his action.
ratio(st(i_ii, 1, 1), obj(1),
      [ causa_naturaliter_prior_est - prop(a, causa, primum),
        finis_habet_rationem_ultimi - prop(e, finis, primum),
        propter_illud_agit_homo_quod_est_causa_actionis - if(prop(e, finis, causa), prop(o, actus_humanus, done_for_an_end)) ],
      prop(o, actus_humanus, done_for_an_end)).
%   Obj 2: what is the last end is not for an end; and some actions are
%   the last end.
ratio(st(i_ii, 1, 1), obj(2),
      [ illud_quod_est_ultimus_finis_non_est_propter_finem - prop(e, actio_quae_est_ultimus_finis, done_for_an_end),
        in_quibusdam_actiones_sunt_ultimus_finis - prop(a, actio_quae_est_ultimus_finis, actus_humanus) ],
      prop(o, actus_humanus, done_for_an_end)).
%   Obj 3: a man acts for an end when he deliberates; and he does many
%   things without deliberation.
ratio(st(i_ii, 1, 1), obj(3),
      [ tunc_homo_agit_propter_finem_quando_deliberat - prop(a, done_for_an_end, done_with_deliberation),
        multa_homo_agit_absque_deliberatione - prop(e, actio_absque_deliberatione, done_with_deliberation),
        implicitum_actiones_absque_deliberatione_sunt_actus_humani - prop(a, actio_absque_deliberatione, actus_humanus) ],
      prop(o, actus_humanus, done_for_an_end)).
%   Sed contra: what is in a genus derives from its principle; and the
%   end is the principle in human operations.
ratio(st(i_ii, 1, 1), sed_contra,
      [ finis_est_principium_in_operabilibus_ab_homine - prop(a, actus_humanus, done_for_an_end) ],
      prop(a, actus_humanus, done_for_an_end)).
%   Human actions proceed from a deliberate will, whose object is the end
%   and the good; and actions are caused by a power according to its
%   object.
ratio(st(i_ii, 1, 1), respondeo,
      [ actiones_causantur_a_potentia_secundum_rationem_sui_obiecti - prop(a, proceeding_from_a_deliberate_will, done_for_an_end),
        actiones_proprie_humanae_ex_voluntate_deliberata_procedunt - prop(a, actus_humanus, proceeding_from_a_deliberate_will) ],
      prop(a, actus_humanus, done_for_an_end)).
%   Ad 1: the end, last in execution, is first in intention, and so has
%   the nature of a cause.
ratio(st(i_ii, 1, 1), ad(1),
      [ finis_est_primus_in_intentione_et_hoc_modo_habet_rationem_causae - prop(a, finis, causa) ],
      prop(a, finis, causa)).
%   Ad 3: such actions are not properly human.
ratio(st(i_ii, 1, 1), ad(3),
      [ huiusmodi_actiones_non_sunt_proprie_humanae - prop(e, actio_absque_deliberatione, actus_humanus) ],
      prop(e, actio_absque_deliberatione, actus_humanus)).

solutio(st(i_ii, 1, 1), 1, distinguo(finis_habet_rationem_ultimi, sensus(in_executione), sensus(in_intentione_agentis))).
%   Ad 2: the commanded action that is the last end is not for an end;
%   but what man does includes at least the act of willing, which is.
solutio(st(i_ii, 1, 1), 2, distinguo(illud_quod_est_ultimus_finis_non_est_propter_finem, sensus(de_actione_imperata_secundum_se), sensus(de_agere_hominis_cum_ipso_velle))).
solutio(st(i_ii, 1, 1), 3, nego(implicitum_actiones_absque_deliberatione_sunt_actus_humani)).

st_cite(causa_naturaliter_prior_est, 'Causa enim naturaliter prior est', 'For a cause is naturally first').
st_cite(finis_habet_rationem_ultimi, 'Sed finis habet rationem ultimi, ut ipsum nomen sonat', 'But an end, in its very name, implies something that is last').
st_cite(propter_illud_agit_homo_quod_est_causa_actionis, 'Ergo finis non habet rationem causae. Sed propter illud agit homo, quod est causa actionis ... Ergo homini non convenit agere propter finem', 'Therefore an end is not a cause. But that for which a man acts, is the cause of his action ... Therefore it does not belong to man to act for an end').
st_cite(illud_quod_est_ultimus_finis_non_est_propter_finem, 'illud quod est ultimus finis, non est propter finem', 'that which is itself the last end is not for an end').
st_cite(in_quibusdam_actiones_sunt_ultimus_finis, 'Sed in quibusdam actiones sunt ultimus finis; ut patet per philosophum in I Ethic.', 'But in some cases the last end is an action, as the Philosopher states').
st_cite(tunc_homo_agit_propter_finem_quando_deliberat, 'tunc videtur homo agere propter finem, quando deliberat', 'then does a man seem to act for an end, when he acts deliberately').
st_cite(multa_homo_agit_absque_deliberatione, 'Sed multa homo agit absque deliberatione, de quibus etiam quandoque nihil cogitat; sicut cum aliquis movet pedem vel manum aliis intentus, vel fricat barbam', 'But man does many things without deliberation, sometimes not even thinking of what he is doing; for instance when one moves one''s foot or hand, or scratches one''s beard, while intent on something else').
st_cite(implicitum_actiones_absque_deliberatione_sunt_actus_humani, '(implicitum:) actiones quas homo agit absque deliberatione sunt actus humani', '(implicit:) the actions that man does without deliberation are human actions').
st_cite(finis_est_principium_in_operabilibus_ab_homine, 'omnia quae sunt in aliquo genere, derivantur a principio illius generis. Sed finis est principium in operabilibus ab homine ... Ergo homini convenit omnia agere propter finem', 'All things contained in a genus are derived from the principle of that genus. Now the end is the principle in human operations ... Therefore it belongs to man to do everything for an end').
st_cite(actiones_causantur_a_potentia_secundum_rationem_sui_obiecti, 'omnes actiones quae procedunt ab aliqua potentia, causantur ab ea secundum rationem sui obiecti. Obiectum autem voluntatis est finis et bonum', 'whatever actions proceed from a power, are caused by that power in accordance with the nature of its object. But the object of the will is the end and the good').
st_cite(actiones_proprie_humanae_ex_voluntate_deliberata_procedunt, 'Illae ergo actiones proprie humanae dicuntur, quae ex voluntate deliberata procedunt', 'Therefore those actions are properly called human which proceed from a deliberate will').
st_cite(finis_est_primus_in_intentione_et_hoc_modo_habet_rationem_causae, 'finis, etsi sit postremus in executione, est tamen primus in intentione agentis. Et hoc modo habet rationem causae', 'Although the end be last in the order of execution, yet it is first in the order of the agent''s intention. And it is this way that it is a cause').
st_cite(huiusmodi_actiones_non_sunt_proprie_humanae, 'huiusmodi actiones non sunt proprie humanae, quia non procedunt ex deliberatione rationis, quae est proprium principium humanorum actuum', 'Such like actions are not properly human actions; since they do not proceed from deliberation of the reason, which is the proper principle of human actions').

%   ================================================================
%   a.2  Utrum agere propter finem sit proprium rationalis naturae.

conclusio(st(i_ii, 1, 2), prop(a, agens, acting_for_an_end)).
conclusio(st(i_ii, 1, 2), prop(a, quod_ratione_caret, acting_for_an_end)).

%   Obj 1: man, who acts for an end, never acts for an unknown end; and
%   many things do not know the end.
ratio(st(i_ii, 1, 2), obj(1),
      [ homo_nunquam_agit_propter_finem_ignotum - prop(a, acting_for_an_end, knowing_the_end),
        multa_sunt_quae_non_cognoscunt_finem - prop(e, quod_ratione_caret, knowing_the_end) ],
      prop(e, quod_ratione_caret, acting_for_an_end)).
%   Obj 2: to act for an end is to order one's action to an end; and
%   that is the work of reason.
ratio(st(i_ii, 1, 2), obj(2),
      [ agere_propter_finem_est_ordinare_suam_actionem_ad_finem - prop(a, acting_for_an_end, ordering_its_action_to_an_end),
        ordinare_ad_finem_est_rationis_opus - prop(a, ordering_its_action_to_an_end, having_reason),
        implicitum_quod_ratione_caret_rationem_non_habet - prop(e, quod_ratione_caret, having_reason) ],
      prop(e, quod_ratione_caret, acting_for_an_end)).
%   Obj 3: the good and the end are the object of the will; and the will
%   is in the reason.
ratio(st(i_ii, 1, 2), obj(3),
      [ implicitum_quod_agit_propter_finem_voluntatem_habet - prop(a, acting_for_an_end, having_a_will),
        voluntas_in_ratione_est_ergo_agere_propter_finem_est_rationalis_naturae - prop(a, having_a_will, having_reason),
        implicitum_quod_ratione_caret_rationem_non_habet - prop(e, quod_ratione_caret, having_reason) ],
      prop(e, quod_ratione_caret, acting_for_an_end)).
%   Sed contra: the Philosopher proves that not only mind but also
%   nature acts for an end (nature: the agents that act without mind).
ratio(st(i_ii, 1, 2), sed_contra,
      [ non_solum_intellectus_sed_etiam_natura_agit_propter_finem - prop(a, quod_ratione_caret, acting_for_an_end) ],
      prop(a, quod_ratione_caret, acting_for_an_end)).
%   Every agent acts for an end: the first of causes is the final cause,
%   for an agent moves only out of intention of an end.
ratio(st(i_ii, 1, 2), respondeo(1),
      [ omnia_agentia_necesse_est_agere_propter_finem - prop(a, agens, acting_for_an_end) ],
      prop(a, agens, acting_for_an_end)).
%   Things that lack reason tend to the end by natural inclination, as
%   moved by another.
ratio(st(i_ii, 1, 2), respondeo(2),
      [ quae_ratione_carent_tendunt_in_finem_per_naturalem_inclinationem - prop(a, quod_ratione_caret, acting_for_an_end) ],
      prop(a, quod_ratione_caret, acting_for_an_end)).
%   Ad 3: there is no will in things that lack reason; and yet they are
%   moved to their particular ends by the divine will.
ratio(st(i_ii, 1, 2), ad(3),
      [ non_potest_esse_voluntas_in_his_quae_carent_ratione - prop(e, quod_ratione_caret, having_a_will),
        omnia_quae_carent_ratione_moventur_in_fines_particulares_a_voluntate_divina - prop(a, quod_ratione_caret, acting_for_an_end) ],
      prop(o, acting_for_an_end, having_a_will)).

%   Ad 1: a man knows the end when he acts of himself, not when he is
%   led by another; and so it is with irrational creatures.
solutio(st(i_ii, 1, 2), 1, distinguo(homo_nunquam_agit_propter_finem_ignotum, sensus(de_agente_per_seipsum), sensus(de_eo_quod_ab_alio_agitur))).
%   Ad 2: to ordain towards an end belongs to what directs itself; to be
%   ordained, to what is directed by another.
solutio(st(i_ii, 1, 2), 2, distinguo(agere_propter_finem_est_ordinare_suam_actionem_ad_finem, sensus(de_eo_quod_seipsum_agit_in_finem), sensus(de_eo_quod_ab_alio_in_finem_agitur))).
solutio(st(i_ii, 1, 2), 3, nego(implicitum_quod_agit_propter_finem_voluntatem_habet)).

st_cite(homo_nunquam_agit_propter_finem_ignotum, 'Homo enim, cuius est agere propter finem, nunquam agit propter finem ignotum', 'For man, to whom it belongs to act for an end, never acts for an unknown end').
st_cite(multa_sunt_quae_non_cognoscunt_finem, 'Sed multa sunt quae non cognoscunt finem, vel quia omnino carent cognitione, sicut creaturae insensibiles; vel quia non apprehendunt rationem finis, sicut bruta animalia', 'On the other hand, there are many things that have no knowledge of an end; either because they are altogether without knowledge, as insensible creatures: or because they do not apprehend the idea of an end as such, as irrational animals').
st_cite(agere_propter_finem_est_ordinare_suam_actionem_ad_finem, 'agere propter finem est ordinare suam actionem ad finem', 'to act for an end is to order one''s action to an end').
st_cite(ordinare_ad_finem_est_rationis_opus, 'Sed hoc est rationis opus', 'But this is the work of reason').
st_cite(implicitum_quod_ratione_caret_rationem_non_habet, '(implicitum:) quod ratione caret, rationem non habet', '(implicit:) what lacks reason has not reason').
st_cite(implicitum_quod_agit_propter_finem_voluntatem_habet, '(implicitum:) quod agit propter finem, voluntatem habet, quia bonum et finis est obiectum voluntatis', '(implicit:) what acts for an end has a will, because the good and the end is the object of the will').
st_cite(voluntas_in_ratione_est_ergo_agere_propter_finem_est_rationalis_naturae, 'Sed voluntas in ratione est, ut dicitur in III de anima', 'But "the will is in the reason"').
st_cite(non_solum_intellectus_sed_etiam_natura_agit_propter_finem, 'philosophus probat in II Physic., quod non solum intellectus, sed etiam natura agit propter finem', 'The Philosopher proves ... that "not only mind but also nature acts for an end."').
st_cite(omnia_agentia_necesse_est_agere_propter_finem, 'omnia agentia necesse est agere propter finem ... Agens autem non movet nisi ex intentione finis', 'Every agent, of necessity, acts for an end ... But an agent does not move except out of intention for an end').
st_cite(quae_ratione_carent_tendunt_in_finem_per_naturalem_inclinationem, 'Illa vero quae ratione carent, tendunt in finem per naturalem inclinationem, quasi ab alio mota, non autem a seipsis', 'But those things that lack reason tend to an end, by natural inclination, as being moved by another and not by themselves').
st_cite(non_potest_esse_voluntas_in_his_quae_carent_ratione, 'non potest esse voluntas in his quae carent ratione et intellectu, cum non possint apprehendere universale', 'there can be no will in those things that lack reason and intellect, since they cannot apprehend the universal').
st_cite(omnia_quae_carent_ratione_moventur_in_fines_particulares_a_voluntate_divina, 'necesse est quod omnia quae carent ratione, moveantur in fines particulares ab aliqua voluntate rationali, quae se extendit in bonum universale, scilicet a voluntate divina', 'all things that lack reason are, of necessity, moved to their particular ends by some rational will which extends to the universal good, namely by the Divine will').

%   ================================================================
%   a.3  Utrum actus hominis recipiant speciem ex fine.

conclusio(st(i_ii, 1, 3), prop(a, actus_humanus, specified_by_the_end)).

%   Obj 1: the end is an extrinsic cause; and everything is specified by
%   an intrinsic principle.
ratio(st(i_ii, 1, 3), obj(1),
      [ unumquodque_habet_speciem_ab_aliquo_principio_intrinseco - prop(a, quod_dat_speciem, intrinsecum),
        finis_est_causa_extrinseca - prop(e, finis, intrinsecum),
        implicitum_si_finis_non_dat_speciem_actus_humani_non_recipiunt_speciem_a_fine - if(prop(e, finis, quod_dat_speciem), prop(e, actus_humanus, specified_by_the_end)) ],
      prop(e, actus_humanus, specified_by_the_end)).
%   Obj 2: what gives the species should be prior; and the end comes
%   into being afterwards.
ratio(st(i_ii, 1, 3), obj(2),
      [ illud_quod_dat_speciem_oportet_esse_prius - prop(a, quod_dat_speciem, prius),
        finis_est_posterior_in_esse - prop(e, finis, prius),
        implicitum_si_finis_non_dat_speciem_actus_humani_non_recipiunt_speciem_a_fine - if(prop(e, finis, quod_dat_speciem), prop(e, actus_humanus, specified_by_the_end)) ],
      prop(e, actus_humanus, specified_by_the_end)).
%   Obj 3: one thing is in one species only; and the same act may be
%   ordained to various ends.
ratio(st(i_ii, 1, 3), obj(3),
      [ si_finis_daret_speciem_idem_actus_esset_in_pluribus_speciebus - if(prop(a, actus_humanus, specified_by_the_end), prop(i, actus_ad_diversos_fines_ordinatus, in_more_than_one_species)),
        idem_non_potest_esse_nisi_in_una_specie - prop(e, actus_ad_diversos_fines_ordinatus, in_more_than_one_species) ],
      prop(o, actus_humanus, specified_by_the_end)).
%   Sed contra: Augustine: as the end is blameworthy or praiseworthy, so
%   are our deeds.
ratio(st(i_ii, 1, 3), sed_contra,
      [ secundum_quod_finis_est_culpabilis_vel_laudabilis_sunt_opera_nostra - prop(a, actus_humanus, specified_by_the_end) ],
      prop(a, actus_humanus, specified_by_the_end)).
%   Human acts proceed from a deliberate will, whose object is the end:
%   so the end is their principle and their terminus, and either way
%   they are specified by it.
ratio(st(i_ii, 1, 3), respondeo,
      [ principium_et_terminus_humanorum_actuum_est_finis - prop(a, proceeding_from_a_deliberate_will, specified_by_the_end),
        actus_dicuntur_humani_inquantum_procedunt_a_voluntate_deliberata - prop(a, actus_humanus, proceeding_from_a_deliberate_will) ],
      prop(a, actus_humanus, specified_by_the_end)).
%   Ad 1: the end is not altogether extrinsic to the act, being related
%   to it as principle or terminus.
ratio(st(i_ii, 1, 3), ad(1),
      [ finis_non_est_omnino_aliquid_extrinsecum_ab_actu - prop(a, finis, intrinsecum) ],
      prop(a, finis, intrinsecum)).
%   Ad 2: the end, as prior in intention, pertains to the will.
ratio(st(i_ii, 1, 3), ad(2),
      [ finis_secundum_quod_est_prior_in_intentione_dat_speciem - prop(a, finis, prius) ],
      prop(a, finis, prius)).
%   Ad 3: one act, as it proceeds once from the agent, is ordained to one
%   proximate end, from which it has its species.
ratio(st(i_ii, 1, 3), ad(3),
      [ idem_actus_non_ordinatur_nisi_ad_unum_finem_proximum_a_quo_habet_speciem - prop(a, actus_humanus, specified_by_the_end) ],
      prop(a, actus_humanus, specified_by_the_end)).

solutio(st(i_ii, 1, 3), 1, distinguo(finis_est_causa_extrinseca, sensus(finis_ut_res_extra_actum), sensus(finis_omnino_extrinsecus_ab_actu))).
solutio(st(i_ii, 1, 3), 2, distinguo(finis_est_posterior_in_esse, sensus(finis_in_esse), sensus(finis_in_intentione))).
%   Ad 3: the act one in its natural species may be several in the
%   species of morality; so the same act is not in several species in
%   the same respect.
solutio(st(i_ii, 1, 3), 3, nego(si_finis_daret_speciem_idem_actus_esset_in_pluribus_speciebus)).

st_cite(unumquodque_habet_speciem_ab_aliquo_principio_intrinseco, 'Sed unumquodque habet speciem ab aliquo principio intrinseco', 'But everything is specified by an intrinsic principle').
st_cite(finis_est_causa_extrinseca, 'Finis enim est causa extrinseca', 'For the end is an extrinsic cause').
st_cite(implicitum_si_finis_non_dat_speciem_actus_humani_non_recipiunt_speciem_a_fine, '(implicitum:) si finis non dat speciem, actus humani non recipiunt speciem a fine', '(implicit:) if the end does not give the species, human acts are not specified by their end').
st_cite(illud_quod_dat_speciem_oportet_esse_prius, 'illud quod dat speciem, oportet esse prius', 'that which gives a thing its species should exist before it').
st_cite(finis_est_posterior_in_esse, 'Sed finis est posterior in esse', 'But the end comes into existence afterwards').
st_cite(si_finis_daret_speciem_idem_actus_esset_in_pluribus_speciebus, 'Sed eundem numero actum contingit ordinari ad diversos fines. Ergo finis non dat speciem actibus humanis', 'But one and the same act may happen to be ordained to various ends. Therefore the end does not give the species to human acts').
st_cite(idem_non_potest_esse_nisi_in_una_specie, 'idem non potest esse nisi in una specie', 'one thing cannot be in more than one species').
st_cite(secundum_quod_finis_est_culpabilis_vel_laudabilis_sunt_opera_nostra, 'dicit Augustinus ... secundum quod finis est culpabilis vel laudabilis, secundum hoc sunt opera nostra culpabilia vel laudabilia', 'Augustine says ...: "According as their end is worthy of blame or praise so are our deeds worthy of blame or praise."').
st_cite(principium_et_terminus_humanorum_actuum_est_finis, 'Obiectum autem voluntatis est bonum et finis. Et ideo manifestum est quod principium humanorum actuum, inquantum sunt humani, est finis. Et similiter est terminus eorundem', 'Now the object of the will is the good and the end. And hence it is clear that the principle of human acts, in so far as they are human, is the end. In like manner it is their terminus').
st_cite(actus_dicuntur_humani_inquantum_procedunt_a_voluntate_deliberata, 'Dictum est autem supra quod actus dicuntur humani, inquantum procedunt a voluntate deliberata', 'Now it has been stated above ... that acts are called human, inasmuch as they proceed from a deliberate will').
st_cite(finis_non_est_omnino_aliquid_extrinsecum_ab_actu, 'finis non est omnino aliquid extrinsecum ab actu, quia comparatur ad actum ut principium vel terminus', 'The end is not altogether extrinsic to the act, because it is related to the act as principle or terminus').
st_cite(finis_secundum_quod_est_prior_in_intentione_dat_speciem, 'finis secundum quod est prior in intentione, ut dictum est, secundum hoc pertinet ad voluntatem. Et hoc modo dat speciem actui humano sive morali', 'The end, in so far as it pre-exists in the intention, pertains to the will ... And it is thus that it gives the species to the human or moral act').
st_cite(idem_actus_non_ordinatur_nisi_ad_unum_finem_proximum_a_quo_habet_speciem, 'idem actus numero, secundum quod semel egreditur ab agente, non ordinatur nisi ad unum finem proximum, a quo habet speciem', 'One and the same act, in so far as it proceeds once from the agent, is ordained to but one proximate end, from which it has its species').

%   ================================================================
%   a.4  Utrum sit aliquis ultimus finis humanae vitae.

%   Per se loquendo: there may be an accidental infinity of ends (ad 2,
%   ad 3), not in the essential order.
conclusio(st(i_ii, 1, 4), prop(e, ordo_finium, proceeding_to_infinity)).

%   Obj 1: good is diffusive of itself, so its diffusion goes on to
%   infinity; and the good has the nature of an end.
ratio(st(i_ii, 1, 4), obj(1),
      [ processus_boni_est_in_infinitum - prop(a, processus_boni, proceeding_to_infinity),
        bonum_habet_rationem_finis_ergo_in_finibus_est_processus_in_infinitum - if(prop(a, processus_boni, proceeding_to_infinity), prop(a, ordo_finium, proceeding_to_infinity)) ],
      prop(a, ordo_finium, proceeding_to_infinity)).
%   Obj 2: what pertains to the reason can be multiplied to infinity;
%   and desire of the end follows the apprehension of the reason.
ratio(st(i_ii, 1, 4), obj(2),
      [ ea_quae_sunt_rationis_in_infinitum_multiplicari_possunt - prop(a, pertaining_to_reason, proceeding_to_infinity),
        desiderium_finis_sequitur_apprehensionem_rationis - prop(a, ordo_finium, pertaining_to_reason) ],
      prop(a, ordo_finium, proceeding_to_infinity)).
%   Obj 3: the will can react on itself infinitely; and the good and the
%   end is its object.
ratio(st(i_ii, 1, 4), obj(3),
      [ voluntas_infinities_potest_reflecti_supra_seipsam - prop(a, reflexio_voluntatis, proceeding_to_infinity),
        ergo_in_finibus_humanae_voluntatis_proceditur_in_infinitum - if(prop(a, reflexio_voluntatis, proceeding_to_infinity), prop(a, ordo_finium, proceeding_to_infinity)) ],
      prop(a, ordo_finium, proceeding_to_infinity)).
%   Sed contra: to make a thing infinite is to take away the nature of
%   good; and the good has the nature of an end.
ratio(st(i_ii, 1, 4), sed_contra,
      [ qui_infinitum_faciunt_auferunt_naturam_boni - prop(e, having_the_nature_of_good, proceeding_to_infinity),
        bonum_est_quod_habet_rationem_finis - prop(a, ordo_finium, having_the_nature_of_good) ],
      prop(e, ordo_finium, proceeding_to_infinity)).
%   In things essentially ordered, if the first is removed, the rest are
%   removed; and the order of ends, of intention and of execution, is
%   such; and what has something first does not go on to infinity.
ratio(st(i_ii, 1, 4), respondeo,
      [ in_omnibus_quae_per_se_habent_ordinem_oportet_esse_primum - prop(a, per_se_ordinatum, having_a_first_term),
        in_finibus_invenitur_duplex_ordo_et_in_utroque_oportet_esse_aliquid_primum - prop(a, ordo_finium, per_se_ordinatum),
        implicitum_quod_aliquid_primum_habet_non_procedit_in_infinitum - prop(e, having_a_first_term, proceeding_to_infinity) ],
      prop(e, ordo_finium, proceeding_to_infinity)).
%   Ad 1: the diffusion of good has a certain measure, since the first
%   good diffuses itself according to the intellect.
ratio(st(i_ii, 1, 4), ad(1),
      [ diffusio_bonorum_non_procedit_in_infinitum - prop(e, processus_boni, proceeding_to_infinity) ],
      prop(e, processus_boni, proceeding_to_infinity)).
%   Ad 3: the multiplication of the will's reflex acts is accidental to
%   the order of ends.
ratio(st(i_ii, 1, 4), ad(3),
      [ illa_multiplicatio_actuum_voluntatis_per_accidens_se_habet_ad_ordinem_finium - prop(a, reflexio_voluntatis, accidental_to_the_order_of_ends) ],
      prop(a, reflexio_voluntatis, accidental_to_the_order_of_ends)).

solutio(st(i_ii, 1, 4), 1, nego(processus_boni_est_in_infinitum)).
%   Ad 2: reason proceeds to infinity only in what is accidentally
%   connected; in what is of itself it advances to some term.
solutio(st(i_ii, 1, 4), 2, distinguo(ea_quae_sunt_rationis_in_infinitum_multiplicari_possunt, sensus(in_his_quae_per_accidens_connectuntur), sensus(in_his_quae_sunt_per_se))).
solutio(st(i_ii, 1, 4), 3, nego(ergo_in_finibus_humanae_voluntatis_proceditur_in_infinitum)).

st_cite(processus_boni_est_in_infinitum, 'Bonum enim, secundum suam rationem, est diffusivum sui ... et sic processus boni est in infinitum', 'For good is essentially diffusive ... so that the diffusion of good goes on indefinitely').
st_cite(bonum_habet_rationem_finis_ergo_in_finibus_est_processus_in_infinitum, 'Sed bonum habet rationem finis. Ergo in finibus est processus in infinitum', 'But good has the nature of an end. Therefore there is an indefinite series of ends').
st_cite(ea_quae_sunt_rationis_in_infinitum_multiplicari_possunt, 'ea quae sunt rationis, in infinitum multiplicari possunt', 'things pertaining to the reason can be multiplied to infinity').
st_cite(desiderium_finis_sequitur_apprehensionem_rationis, 'Sed desiderium finis sequitur apprehensionem rationis', 'But desire of the end is consequent on the apprehension of the reason').
st_cite(voluntas_infinities_potest_reflecti_supra_seipsam, 'voluntas infinities potest reflecti supra seipsam, possum enim velle aliquid, et velle me velle illud, et sic in infinitum', 'the will can react on itself an infinite number of times: for I can will something, and will to will it, and so on indefinitely').
st_cite(ergo_in_finibus_humanae_voluntatis_proceditur_in_infinitum, 'bonum et finis est obiectum voluntatis ... Ergo in finibus humanae voluntatis proceditur in infinitum', 'the good and the end is the object of the will ... Therefore there is an infinite series of ends of the human will').
st_cite(qui_infinitum_faciunt_auferunt_naturam_boni, 'philosophus dicit, II Metaphys., quod qui infinitum faciunt, auferunt naturam boni', 'The Philosopher says ... that "to suppose a thing to be indefinite is to deny that it is good."').
st_cite(bonum_est_quod_habet_rationem_finis, 'Sed bonum est quod habet rationem finis', 'But the good is that which has the nature of an end').
st_cite(in_omnibus_quae_per_se_habent_ordinem_oportet_esse_primum, 'In omnibus enim quae per se habent ordinem ad invicem, oportet quod, remoto primo, removeantur ea quae sunt ad primum', 'For in whatsoever things there is an essential order of one to another, if the first be removed, those that are ordained to the first, must of necessity be removed also').
st_cite(in_finibus_invenitur_duplex_ordo_et_in_utroque_oportet_esse_aliquid_primum, 'In finibus autem invenitur duplex ordo, scilicet ordo intentionis, et ordo executionis, et in utroque ordine oportet esse aliquid primum', 'Now there is to be observed a twofold order in ends ... the order of intention and the order of execution: and in either of these orders there must be something first').
st_cite(implicitum_quod_aliquid_primum_habet_non_procedit_in_infinitum, '(implicitum:) Sic ergo ex neutra parte possibile est in infinitum procedere', '(implicit:) what has something first in either order does not proceed to infinity').
st_cite(diffusio_bonorum_non_procedit_in_infinitum, 'quia primum bonum habet diffusionem secundum intellectum ... aliquis certus modus adhibetur bonorum effluxui a primo bono', 'since the First Good diffuses itself according to the intellect ... it follows that there is a certain measure to the flow of good things from the First Good').
st_cite(illa_multiplicatio_actuum_voluntatis_per_accidens_se_habet_ad_ordinem_finium, 'illa multiplicatio actuum voluntatis reflexae supra seipsam, per accidens se habet ad ordinem finium', 'This multiplication of acts of the will reacting on itself, is accidental to the order of ends').

%   ================================================================
%   a.5  Utrum unius hominis possint esse plures ultimi fines.

conclusio(st(i_ii, 1, 5), prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).

%   Obj 1: Augustine: some placed man's last end in four things; and
%   these are clearly several.
ratio(st(i_ii, 1, 5), obj(1),
      [ haec_autem_manifeste_sunt_plura - prop(a, placing_the_last_end_in_four_things, tending_at_once_to_several_last_ends),
        quidam_ultimum_hominis_finem_posuerunt_in_quatuor - prop(a, voluntas_unius_hominis, placing_the_last_end_in_four_things) ],
      prop(a, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Obj 2: things not opposed do not exclude one another; and many things
%   are not opposed.
ratio(st(i_ii, 1, 5), obj(2),
      [ ea_quae_non_opponuntur_se_invicem_non_excludunt - prop(a, non_oppositum_ultimo_fini, not_excluded_by_the_last_end),
        si_unum_ponatur_ultimus_finis_non_propter_hoc_alia_excluduntur - if(prop(a, non_oppositum_ultimo_fini, not_excluded_by_the_last_end), prop(a, voluntas_unius_hominis, tending_at_once_to_several_last_ends)) ],
      prop(a, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Obj 3: the will keeps its freedom; and before it placed its last end
%   in pleasure, it could place it in riches.
ratio(st(i_ii, 1, 5), obj(3),
      [ voluntas_suam_liberam_potentiam_non_amittit - prop(a, able_to_place_its_last_end_in_something_else, tending_at_once_to_several_last_ends),
        poterat_constituere_finem_suum_ultimum_in_alio - prop(a, voluntas_unius_hominis, able_to_place_its_last_end_in_something_else) ],
      prop(a, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Sed contra: that in which one rests as in his last end rules his
%   affections; and no man can serve two masters.
ratio(st(i_ii, 1, 5), sed_contra,
      [ nemo_potest_duobus_dominis_servire - prop(e, ruled_by_its_last_end, tending_at_once_to_several_last_ends),
        illud_in_quo_quiescit_aliquis_sicut_in_ultimo_fine_affectui_dominatur - prop(a, voluntas_unius_hominis, ruled_by_its_last_end) ],
      prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   First reason: the last end is desired as the perfect good, which so
%   fills the appetite that nothing is left besides it to desire.
ratio(st(i_ii, 1, 5), respondeo(1),
      [ non_potest_esse_quod_in_duo_sic_tendat_appetitus_ac_si_utrumque_sit_bonum_perfectum - prop(e, tending_to_its_last_end_as_its_perfect_good, tending_at_once_to_several_last_ends),
        illud_appetit_aliquis_ut_ultimum_finem_quod_appetit_ut_bonum_perfectum - prop(a, voluntas_unius_hominis, tending_to_its_last_end_as_its_perfect_good) ],
      prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Second reason: the principle of the rational appetite is what is
%   naturally desired, and that is one, since nature tends to one thing.
ratio(st(i_ii, 1, 5), respondeo(2),
      [ natura_non_tendit_nisi_ad_unum - prop(e, tending_to_one_thing_naturally_desired, tending_at_once_to_several_last_ends),
        in_processu_rationalis_appetitus_principium_est_id_quod_naturaliter_desideratur - prop(a, voluntas_unius_hominis, tending_to_one_thing_naturally_desired) ],
      prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Third reason: all the objects of the will, as such, are of one genus,
%   and in every genus there is one first principle.
ratio(st(i_ii, 1, 5), respondeo(3),
      [ in_quolibet_genere_est_unum_primum_principium - prop(e, desiring_all_its_objects_as_of_one_genus, tending_at_once_to_several_last_ends),
        omnia_appetibilia_voluntatis_sunt_unius_generis - prop(a, voluntas_unius_hominis, desiring_all_its_objects_as_of_one_genus) ],
      prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Ad 2: it is contrary to the perfect good that anything besides be
%   required for the thing's perfection.
ratio(st(i_ii, 1, 5), ad(2),
      [ bono_perfecto_opponitur_quod_sit_aliquid_de_perfectione_rei_extra_ipsum - prop(e, tending_to_its_last_end_as_its_perfect_good, tending_at_once_to_several_last_ends),
        illud_appetit_aliquis_ut_ultimum_finem_quod_appetit_ut_bonum_perfectum - prop(a, voluntas_unius_hominis, tending_to_its_last_end_as_its_perfect_good) ],
      prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends)).
%   Ad 3: the power of the will does not extend to making opposites
%   exist at the same time.
ratio(st(i_ii, 1, 5), ad(3),
      [ potestas_voluntatis_non_habet_ut_faciat_opposita_esse_simul - prop(e, voluntas_unius_hominis, tending_at_once_to_several_last_ends),
        poterat_constituere_finem_suum_ultimum_in_alio - prop(a, voluntas_unius_hominis, able_to_place_its_last_end_in_something_else) ],
      prop(o, able_to_place_its_last_end_in_something_else, tending_at_once_to_several_last_ends)).

%   Ad 1: those who placed the last end in these took them all as one
%   perfect good made up of them.
solutio(st(i_ii, 1, 5), 1, distinguo(haec_autem_manifeste_sunt_plura, sensus(quoad_res_secundum_se_plures), sensus(quoad_rationem_unius_boni_perfecti))).
solutio(st(i_ii, 1, 5), 2, nego(si_unum_ponatur_ultimus_finis_non_propter_hoc_alia_excluduntur)).
solutio(st(i_ii, 1, 5), 3, nego(voluntas_suam_liberam_potentiam_non_amittit)).

st_cite(haec_autem_manifeste_sunt_plura, 'Haec autem manifeste sunt plura. Ergo unus homo potest constituere ultimum finem suae voluntatis in multis', 'But these are clearly more than one thing. Therefore one man can place the last end of his will in many things').
st_cite(quidam_ultimum_hominis_finem_posuerunt_in_quatuor, 'Dicit enim Augustinus, XIX de Civ. Dei, quod quidam ultimum hominis finem posuerunt in quatuor, scilicet in voluptate, in quiete, in primis naturae, et in virtute', 'For Augustine says ... that some held man''s last end to consist in four things, viz. "in pleasure, repose, the gifts of nature, and virtue."').
st_cite(ea_quae_non_opponuntur_se_invicem_non_excludunt, 'ea quae non opponuntur ad invicem, se invicem non excludunt', 'things not in opposition to one another do not exclude one another').
st_cite(si_unum_ponatur_ultimus_finis_non_propter_hoc_alia_excluduntur, 'Sed multa inveniuntur in rebus quae sibi invicem non opponuntur. Ergo si unum ponatur ultimus finis voluntatis, non propter hoc alia excluduntur', 'Now there are many things which are not in opposition to one another. Therefore the supposition that one thing is the last end of the will does not exclude others').
st_cite(voluntas_suam_liberam_potentiam_non_amittit, 'voluntas per hoc quod constituit ultimum finem in aliquo, suam liberam potentiam non amittit ... Ergo etiam postquam constituit aliquis ultimum finem suae voluntatis in voluptate, potest simul constituere ultimum finem in divitiis', 'by the fact that it places its last end in one thing, the will does not lose its freedom ... Therefore even after having placed his last end in pleasure, a man can at the same time place his last end in riches').
st_cite(poterat_constituere_finem_suum_ultimum_in_alio, 'Sed antequam constitueret ultimum finem suum in illo, puta in voluptate, poterat constituere finem suum ultimum in alio, puta in divitiis', 'But before it placed its last end in that thing, e.g. pleasure, it could place it in something else, e.g. riches').
st_cite(nemo_potest_duobus_dominis_servire, 'Sed sicut dicitur Matth. VI, nemo potest duobus dominis servire, ad invicem scilicet non ordinatis', 'Now according to Mt. 6:24, "No man can serve two masters," such, namely, as are not ordained to one another').
st_cite(illud_in_quo_quiescit_aliquis_sicut_in_ultimo_fine_affectui_dominatur, 'illud in quo quiescit aliquis sicut in ultimo fine, hominis affectui dominatur, quia ex eo totius vitae suae regulas accipit', 'That in which a man rests as in his last end, is master of his affections, since he takes therefrom his entire rule of life').
st_cite(non_potest_esse_quod_in_duo_sic_tendat_appetitus_ac_si_utrumque_sit_bonum_perfectum, 'Oportet igitur quod ultimus finis ita impleat totum hominis appetitum, quod nihil extra ipsum appetendum relinquatur ... Unde non potest esse quod in duo sic tendat appetitus, ac si utrumque sit bonum perfectum ipsius', 'It is therefore necessary for the last end so to fill man''s appetite, that nothing is left besides it for man to desire ... Consequently it is not possible for the appetite so to tend to two things, as though each were its perfect good').
st_cite(illud_appetit_aliquis_ut_ultimum_finem_quod_appetit_ut_bonum_perfectum, 'illud appetit aliquis ut ultimum finem, quod appetit, ut bonum perfectum et completivum sui ipsius', 'a man desires for his ultimate end, that which he desires as his perfect and crowning good').
st_cite(natura_non_tendit_nisi_ad_unum, 'Hoc autem oportet esse unum, quia natura non tendit nisi ad unum', 'Now this must needs be one: since nature tends to one thing only').
st_cite(in_processu_rationalis_appetitus_principium_est_id_quod_naturaliter_desideratur, 'in processu rationalis appetitus, qui est voluntas, oportet esse principium id quod naturaliter desideratur', 'in the process of the rational appetite, i.e. the will, the principle needs to be that which is naturally desired').
st_cite(in_quolibet_genere_est_unum_primum_principium, 'Et praecipue quia in quolibet genere est unum primum principium, ultimus autem finis habet rationem primi principii', 'And all the more because in every genus there is one first principle; and the last end has the nature of a first principle').
st_cite(omnia_appetibilia_voluntatis_sunt_unius_generis, 'Cum igitur omnia appetibilia voluntatis, inquantum huiusmodi, sint unius generis, oportet ultimum finem esse unum', 'Since, then, all things that can be desired by the will, belong, as such, to one genus, the last end must needs be one').
st_cite(bono_perfecto_opponitur_quod_sit_aliquid_de_perfectione_rei_extra_ipsum, 'etsi plura accipi possint quae ad invicem oppositionem non habeant, tamen bono perfecto opponitur quod sit aliquid de perfectione rei extra ipsum', 'Although it is possible to find several things which are not in opposition to one another, yet it is contrary to a thing''s perfect good, that anything besides be required for that thing''s perfection').
st_cite(potestas_voluntatis_non_habet_ut_faciat_opposita_esse_simul, 'potestas voluntatis non habet ut faciat opposita esse simul. Quod contingeret, si tenderet in plura disparata sicut in ultimos fines', 'The power of the will does not extend to making opposites exist at the same time. Which would be the case were it to tend to several diverse objects as last ends').

%   ================================================================
%   a.6  Utrum homo omnia quaecumque vult, velit propter ultimum finem.

conclusio(st(i_ii, 1, 6), prop(a, quod_homo_appetit, desired_for_the_last_end)).

%   Obj 1: what is ordained to the last end is serious; and jests are
%   distinguished from serious things.
ratio(st(i_ii, 1, 6), obj(1),
      [ ea_quae_ad_finem_ultimum_ordinantur_seriosa_dicuntur - prop(a, desired_for_the_last_end, serious),
        iocosa_a_seriis_distinguuntur - prop(e, iocosum, serious),
        implicitum_quod_homo_iocose_agit_est_aliquid_quod_homo_appetit - prop(a, iocosum, quod_homo_appetit) ],
      prop(o, quod_homo_appetit, desired_for_the_last_end)).
%   Obj 2: speculative sciences are sought for their own sake; and not
%   each of them is the last end.
ratio(st(i_ii, 1, 6), obj(2),
      [ scientiae_speculativae_propter_seipsas_quaeruntur - prop(a, scientia_speculativa, sought_for_its_own_sake),
        implicitum_quod_propter_se_quaeritur_nec_est_ultimus_finis_non_appetitur_propter_ultimum_finem - prop(e, sought_for_its_own_sake, desired_for_the_last_end),
        implicitum_scientia_speculativa_est_aliquid_quod_homo_appetit - prop(a, scientia_speculativa, quod_homo_appetit) ],
      prop(o, quod_homo_appetit, desired_for_the_last_end)).
%   Obj 3: whoever ordains something to an end thinks of it; and man does
%   not always think of the last end.
ratio(st(i_ii, 1, 6), obj(3),
      [ quicumque_ordinat_aliquid_in_finem_cogitat_de_illo_fine - prop(a, desired_for_the_last_end, desired_with_thought_of_the_last_end),
        non_semper_homo_cogitat_de_ultimo_fine - prop(e, appetitum_sine_cogitatione_ultimi_finis, desired_with_thought_of_the_last_end),
        implicitum_quod_appetitur_sine_cogitatione_ultimi_finis_est_aliquid_quod_homo_appetit - prop(a, appetitum_sine_cogitatione_ultimi_finis, quod_homo_appetit) ],
      prop(o, quod_homo_appetit, desired_for_the_last_end)).
%   Sed contra: Augustine: that is the end of our good, for whose sake
%   other things are loved.
ratio(st(i_ii, 1, 6), sed_contra,
      [ illud_est_finis_boni_nostri_propter_quod_amantur_cetera - prop(a, quod_homo_appetit, desired_for_the_last_end) ],
      prop(a, quod_homo_appetit, desired_for_the_last_end)).
%   First reason: whatever man desires, he desires as the perfect good or
%   as tending to it; and every beginning of perfection is ordained to
%   the complete perfection, which is through the last end.
ratio(st(i_ii, 1, 6), respondeo(1),
      [ omnis_inchoatio_perfectionis_ordinatur_in_perfectionem_consummatam - prop(a, desired_as_the_perfect_good_or_as_tending_to_it, desired_for_the_last_end),
        quidquid_homo_appetit_appetit_sub_ratione_boni - prop(a, quod_homo_appetit, desired_as_the_perfect_good_or_as_tending_to_it) ],
      prop(a, quod_homo_appetit, desired_for_the_last_end)).
%   Second reason: the last end moves the appetite as the first mover;
%   secondary objects move it only as ordained to the first.
ratio(st(i_ii, 1, 6), respondeo(2),
      [ secunda_appetibilia_non_movent_appetitum_nisi_in_ordine_ad_primum - prop(a, moving_the_appetite, desired_for_the_last_end),
        implicitum_quod_homo_appetit_movet_appetitum - prop(a, quod_homo_appetit, moving_the_appetite) ],
      prop(a, quod_homo_appetit, desired_for_the_last_end)).
%   Ad 1: jests are ordained to the good of the jester, and man's
%   consummate good is his last end.
ratio(st(i_ii, 1, 6), ad(1),
      [ actiones_ludicrae_ordinantur_ad_bonum_ipsius_ludentis - prop(a, iocosum, desired_for_the_last_end) ],
      prop(a, iocosum, desired_for_the_last_end)).
%   Ad 2: speculative science is desired as the scientist's good,
%   included in the perfect good, which is the last end.
ratio(st(i_ii, 1, 6), ad(2),
      [ scientia_speculativa_appetitur_ut_bonum_quoddam_speculantis - prop(a, scientia_speculativa, desired_for_the_last_end),
        scientiae_speculativae_propter_seipsas_quaeruntur - prop(a, scientia_speculativa, sought_for_its_own_sake) ],
      prop(i, sought_for_its_own_sake, desired_for_the_last_end)).
%   Ad 3: the virtue of the first intention remains in every desire, even
%   when the last end is not actually thought of.
ratio(st(i_ii, 1, 6), ad(3),
      [ virtus_primae_intentionis_manet_in_quolibet_appetitu - prop(a, appetitum_sine_cogitatione_ultimi_finis, desired_for_the_last_end),
        non_semper_homo_cogitat_de_ultimo_fine - prop(e, appetitum_sine_cogitatione_ultimi_finis, desired_with_thought_of_the_last_end) ],
      prop(o, desired_for_the_last_end, desired_with_thought_of_the_last_end)).

%   Ad 1: jests are foreign to serious matter in that they are not
%   directed to an external end; not as if they were not directed to the
%   good of the jester.
solutio(st(i_ii, 1, 6), 1, distinguo(iocosa_a_seriis_distinguuntur, sensus(iocosa_quantum_ad_finem_extrinsecum), sensus(iocosa_quantum_ad_bonum_ludentis))).
solutio(st(i_ii, 1, 6), 2, nego(implicitum_quod_propter_se_quaeritur_nec_est_ultimus_finis_non_appetitur_propter_ultimum_finem)).
solutio(st(i_ii, 1, 6), 3, nego(quicumque_ordinat_aliquid_in_finem_cogitat_de_illo_fine)).

st_cite(ea_quae_ad_finem_ultimum_ordinantur_seriosa_dicuntur, 'Ea enim quae ad finem ultimum ordinantur, seriosa dicuntur, quasi utilia', 'For things ordained to the last end are said to be serious matter, as being useful').
st_cite(iocosa_a_seriis_distinguuntur, 'Sed iocosa a seriis distinguuntur', 'But jests are foreign to serious matter').
st_cite(implicitum_quod_homo_iocose_agit_est_aliquid_quod_homo_appetit, '(implicitum:) ea quae homo iocose agit, sunt aliquid quod homo appetit', '(implicit:) what man does in jest is something that man desires').
st_cite(scientiae_speculativae_propter_seipsas_quaeruntur, 'philosophus dicit, in principio Metaphys., quod scientiae speculativae propter seipsas quaeruntur', 'the Philosopher says at the beginning of his Metaphysics ... that speculative science is sought for its own sake').
st_cite(implicitum_quod_propter_se_quaeritur_nec_est_ultimus_finis_non_appetitur_propter_ultimum_finem, '(implicitum:) Nec tamen potest dici quod quaelibet earum sit ultimus finis; quod autem propter seipsum quaeritur, non appetitur propter ultimum finem', '(implicit:) Now it cannot be said that each speculative science is the last end; and what is sought for its own sake is not desired for the last end').
st_cite(implicitum_scientia_speculativa_est_aliquid_quod_homo_appetit, '(implicitum:) scientia speculativa est aliquid quod homo appetit', '(implicit:) speculative science is something that man desires').
st_cite(quicumque_ordinat_aliquid_in_finem_cogitat_de_illo_fine, 'quicumque ordinat aliquid in finem aliquem, cogitat de illo fine', 'whosoever ordains something to an end, thinks of that end').
st_cite(non_semper_homo_cogitat_de_ultimo_fine, 'Sed non semper homo cogitat de ultimo fine in omni eo quod appetit aut facit', 'But man does not always think of the last end in all that he desires or does').
st_cite(implicitum_quod_appetitur_sine_cogitatione_ultimi_finis_est_aliquid_quod_homo_appetit, '(implicitum:) id quod homo appetit non cogitans de ultimo fine, est aliquid quod homo appetit', '(implicit:) what man desires without thinking of the last end is something that man desires').
st_cite(illud_est_finis_boni_nostri_propter_quod_amantur_cetera, 'dicit Augustinus, XIX de Civ. Dei, illud est finis boni nostri, propter quod amantur cetera, illud autem propter seipsum', 'Augustine says ...: "That is the end of our good, for the sake of which we love other things, whereas we love it for its own sake."').
st_cite(omnis_inchoatio_perfectionis_ordinatur_in_perfectionem_consummatam, 'Et ideo omnis inchoatio perfectionis ordinatur in perfectionem consummatam, quae est per ultimum finem', 'Wherefore every beginning of perfection is ordained to complete perfection which is achieved through the last end').
st_cite(quidquid_homo_appetit_appetit_sub_ratione_boni, 'quidquid homo appetit, appetit sub ratione boni. Quod quidem si non appetitur ut bonum perfectum, quod est ultimus finis, necesse est ut appetatur ut tendens in bonum perfectum', 'whatever man desires, he desires it under the aspect of good. And if he desire it, not as his perfect good, which is the last end, he must, of necessity, desire it as tending to the perfect good').
st_cite(secunda_appetibilia_non_movent_appetitum_nisi_in_ordine_ad_primum, 'Unde secunda appetibilia non movent appetitum nisi in ordine ad primum appetibile, quod est ultimus finis', 'Therefore secondary objects of the appetite do not move the appetite, except as ordained to the first object of the appetite, which is the last end').
st_cite(implicitum_quod_homo_appetit_movet_appetitum, '(implicitum:) quidquid homo appetit, movet appetitum', '(implicit:) whatever man desires moves the appetite').
st_cite(actiones_ludicrae_ordinantur_ad_bonum_ipsius_ludentis, 'actiones ludicrae non ordinantur ad aliquem finem extrinsecum; sed tamen ordinantur ad bonum ipsius ludentis ... Bonum autem consummatum hominis est ultimus finis eius', 'Actions done jestingly are not directed to any external end; but merely to the good of the jester ... But man''s consummate good is his last end').
st_cite(scientia_speculativa_appetitur_ut_bonum_quoddam_speculantis, 'de scientia speculativa; quae appetitur ut bonum quoddam speculantis, quod comprehenditur sub bono completo et perfecto, quod est ultimus finis', 'speculative science; which is desired as the scientist''s good, included in complete and perfect good, which is the ultimate end').
st_cite(virtus_primae_intentionis_manet_in_quolibet_appetitu, 'virtus primae intentionis, quae est respectu ultimi finis, manet in quolibet appetitu cuiuscumque rei, etiam si de ultimo fine actu non cogitetur', 'the virtue of the first intention, which was in respect of the last end, remains in every desire directed to any object whatever, even though one''s thoughts be not actually directed to the last end').

%   ================================================================
%   a.7  Utrum sit unus ultimus finis omnium hominum.

%   As to the aspect of last end; as to the thing in which it is sought,
%   men differ (riches, pleasure, ...).
conclusio(st(i_ii, 1, 7), prop(a, man, desiring_the_last_end)).

%   Obj 1: the last end of man seems above all to be the unchangeable
%   good; and some turn away from it by sinning.
ratio(st(i_ii, 1, 7), obj(1),
      [ maxime_videtur_hominis_ultimus_finis_esse_incommutabile_bonum - prop(a, desiring_the_last_end, tending_to_the_unchangeable_good),
        quidam_avertuntur_ab_incommutabili_bono_peccando - prop(e, homo_peccans, tending_to_the_unchangeable_good),
        implicitum_homo_peccans_est_homo - prop(a, homo_peccans, man) ],
      prop(o, man, desiring_the_last_end)).
%   Obj 2: man's whole life is ruled by his last end; so if all had one
%   last end, they would not have various pursuits in life; which is
%   false.
ratio(st(i_ii, 1, 7), obj(2),
      [ si_esset_unus_ultimus_finis_omnium_non_essent_diversa_studia_vivendi - if(prop(a, man, desiring_the_last_end), prop(e, man, having_various_pursuits_in_life)),
        implicitum_in_hominibus_sunt_diversa_studia_vivendi - prop(i, man, having_various_pursuits_in_life) ],
      prop(o, man, desiring_the_last_end)).
%   Obj 3: the end is the term of action, and actions are of individuals;
%   and men differ in what belongs to individuals.
ratio(st(i_ii, 1, 7), obj(3),
      [ finis_est_actionis_terminus_actiones_autem_sunt_singularium - prop(e, differing_from_others_in_what_belongs_to_the_individual, desiring_the_last_end),
        homines_differunt_secundum_ea_quae_ad_individua_pertinent - prop(a, man, differing_from_others_in_what_belongs_to_the_individual) ],
      prop(e, man, desiring_the_last_end)).
%   Sed contra: Augustine: all men agree in desiring the last end, which
%   is happiness.
ratio(st(i_ii, 1, 7), sed_contra,
      [ omnes_homines_conveniunt_in_appetendo_ultimum_finem - prop(a, man, desiring_the_last_end) ],
      prop(a, man, desiring_the_last_end)).
%   As to the aspect of last end, all agree: all desire the fulfilment
%   of their perfection, which is the aspect of last end.
ratio(st(i_ii, 1, 7), respondeo,
      [ omnes_appetunt_suam_perfectionem_adimpleri_quae_est_ratio_ultimi_finis - prop(a, man, desiring_the_last_end) ],
      prop(a, man, desiring_the_last_end)).
%   Ad 2: various pursuits arise from the various things in which men
%   seek the highest good.
ratio(st(i_ii, 1, 7), ad(2),
      [ diversa_studia_vivendi_contingunt_propter_diversas_res_in_quibus_quaeritur_summum_bonum - prop(i, man, having_various_pursuits_in_life) ],
      prop(i, man, having_various_pursuits_in_life)).
%   Ad 3: the first principle of action in individuals is nature, which
%   tends to one thing.
ratio(st(i_ii, 1, 7), ad(3),
      [ primum_principium_agendi_est_natura_quae_tendit_ad_unum - prop(a, man, desiring_the_last_end),
        homines_differunt_secundum_ea_quae_ad_individua_pertinent - prop(a, man, differing_from_others_in_what_belongs_to_the_individual) ],
      prop(i, differing_from_others_in_what_belongs_to_the_individual, desiring_the_last_end)).

%   Ad 1: sinners turn from that in which the last end is really found,
%   not from the intention of the last end, which they seek falsely in
%   other things.
solutio(st(i_ii, 1, 7), 1, distinguo(maxime_videtur_hominis_ultimus_finis_esse_incommutabile_bonum, sensus(secundum_id_in_quo_vere_invenitur_ratio_ultimi_finis), sensus(secundum_ipsam_ultimi_finis_intentionem))).
solutio(st(i_ii, 1, 7), 2, nego(si_esset_unus_ultimus_finis_omnium_non_essent_diversa_studia_vivendi)).
solutio(st(i_ii, 1, 7), 3, nego(finis_est_actionis_terminus_actiones_autem_sunt_singularium)).

st_cite(maxime_videtur_hominis_ultimus_finis_esse_incommutabile_bonum, 'Maxime enim videtur hominis ultimus finis esse incommutabile bonum', 'For before all else the unchangeable good seems to be the last end of man').
st_cite(quidam_avertuntur_ab_incommutabili_bono_peccando, 'Sed quidam avertuntur ab incommutabili bono, peccando', 'But some turn away from the unchangeable good, by sinning').
st_cite(implicitum_homo_peccans_est_homo, '(implicitum:) homo peccans est homo', '(implicit:) a man who sins is a man').
st_cite(si_esset_unus_ultimus_finis_omnium_non_essent_diversa_studia_vivendi, 'secundum ultimum finem tota vita hominis regulatur. Si igitur esset unus ultimus finis omnium hominum, sequeretur quod in hominibus non essent diversa studia vivendi', 'man''s entire life is ruled according to his last end. If, therefore, all men had the same last end, they would not have various pursuits in life').
st_cite(implicitum_in_hominibus_sunt_diversa_studia_vivendi, '(implicitum:) Quod patet esse falsum', '(implicit:) Which is evidently false').
st_cite(finis_est_actionis_terminus_actiones_autem_sunt_singularium, 'finis est actionis terminus. Actiones autem sunt singularium', 'the end is the term of action. But actions are of individuals').
st_cite(homines_differunt_secundum_ea_quae_ad_individua_pertinent, 'Homines autem, etsi conveniant in natura speciei, tamen differunt secundum ea quae ad individua pertinent', 'Now although men agree in their specific nature, yet they differ in things pertaining to individuals').
st_cite(omnes_homines_conveniunt_in_appetendo_ultimum_finem, 'Augustinus dicit, XIII de Trin., quod omnes homines conveniunt in appetendo ultimum finem, qui est beatitudo', 'Augustine says ... that all men agree in desiring the last end, which is happiness').
st_cite(omnes_appetunt_suam_perfectionem_adimpleri_quae_est_ratio_ultimi_finis, 'Quantum igitur ad rationem ultimi finis, omnes conveniunt in appetitu finis ultimi, quia omnes appetunt suam perfectionem adimpleri, quae est ratio ultimi finis', 'So, then, as to the aspect of last end, all agree in desiring the last end: since all desire the fulfilment of their perfection, and it is precisely this fulfilment in which the last end consists').
st_cite(diversa_studia_vivendi_contingunt_propter_diversas_res_in_quibus_quaeritur_summum_bonum, 'diversa studia vivendi contingunt in hominibus propter diversas res in quibus quaeritur ratio summi boni', 'Various pursuits in life are found among men by reason of the various things in which men seek to find their last end').
st_cite(primum_principium_agendi_est_natura_quae_tendit_ad_unum, 'etsi actiones sint singularium, tamen primum principium agendi in eis est natura, quae tendit ad unum', 'Although actions are of individuals, yet their first principle of action is nature, which tends to one thing').

%   ================================================================
%   a.8  Utrum in illo fine ultimo alia conveniant.

conclusio(st(i_ii, 1, 8), prop(a, irrational_creature, concurring_in_mans_last_end)).
conclusio(st(i_ii, 1, 8), prop(e, irrational_creature, concurring_in_the_attainment_of_mans_last_end)).

%   The objections prove that other things concur in man's last end; the
%   reply ("per hoc patet responsio ad obiecta") is that this holds of
%   the end as a thing, not of its attainment, which is happiness.  Each
%   objection is encoded with the tacit step from the one to the other.
%   Obj 1: the end corresponds to the beginning; and God, the beginning
%   of men, is the beginning of all else.
ratio(st(i_ii, 1, 8), obj(1),
      [ finis_respondet_principio_ergo_omnia_conveniunt_in_ultimo_fine - prop(a, having_god_as_beginning, concurring_in_mans_last_end),
        principium_hominum_scilicet_deus_est_principium_omnium_aliorum - prop(a, irrational_creature, having_god_as_beginning),
        implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione - prop(a, concurring_in_mans_last_end, concurring_in_the_attainment_of_mans_last_end) ],
      prop(a, irrational_creature, concurring_in_the_attainment_of_mans_last_end)).
%   Obj 2: Dionysius: God turns all things to Himself as to their last
%   end; and He is man's last end.
ratio(st(i_ii, 1, 8), obj(2),
      [ ipse_est_etiam_ultimus_finis_hominis - prop(a, having_god_as_last_end, concurring_in_mans_last_end),
        deus_convertit_omnia_ad_seipsum_tanquam_ad_ultimum_finem - prop(a, irrational_creature, having_god_as_last_end),
        implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione - prop(a, concurring_in_mans_last_end, concurring_in_the_attainment_of_mans_last_end) ],
      prop(a, irrational_creature, concurring_in_the_attainment_of_mans_last_end)).
%   Obj 3: man's last end is the object of the will; and that is the
%   universal good, which is the end of all.
ratio(st(i_ii, 1, 8), obj(3),
      [ finis_ultimus_hominis_est_obiectum_voluntatis_quod_est_bonum_universale - prop(a, ordered_to_the_universal_good, concurring_in_mans_last_end),
        bonum_universale_est_finis_omnium - prop(a, irrational_creature, ordered_to_the_universal_good),
        implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione - prop(a, concurring_in_mans_last_end, concurring_in_the_attainment_of_mans_last_end) ],
      prop(a, irrational_creature, concurring_in_the_attainment_of_mans_last_end)).
%   Sed contra: man's last end is happiness; and happiness is not
%   possible for animals bereft of reason.
ratio(st(i_ii, 1, 8), sed_contra,
      [ ultimus_finis_hominum_est_beatitudo - prop(a, concurring_in_the_attainment_of_mans_last_end, capable_of_happiness),
        non_cadit_in_animalia_rationis_expertia_ut_beata_sint - prop(e, irrational_creature, capable_of_happiness) ],
      prop(e, irrational_creature, concurring_in_the_attainment_of_mans_last_end)).
%   As to the thing which is the end, all things concur in man's last
%   end, since God is the last end of man and of all other things.
ratio(st(i_ii, 1, 8), respondeo(1),
      [ quantum_ad_ipsam_rem_quae_est_finis_omnia_alia_conveniunt - prop(a, having_god_as_last_end, concurring_in_mans_last_end),
        deus_est_ultimus_finis_hominis_et_omnium_aliarum_rerum - prop(a, irrational_creature, having_god_as_last_end) ],
      prop(a, irrational_creature, concurring_in_mans_last_end)).
%   As to its attainment, irrational creatures do not concur: man and
%   the rational creatures attain it by knowing and loving God, which is
%   not possible to the others.
ratio(st(i_ii, 1, 8), respondeo(2),
      [ rationales_creaturae_consequuntur_ultimum_finem_cognoscendo_et_amando_deum - prop(a, concurring_in_the_attainment_of_mans_last_end, knowing_and_loving_god),
        quod_non_competit_aliis_creaturis - prop(e, irrational_creature, knowing_and_loving_god) ],
      prop(e, irrational_creature, concurring_in_the_attainment_of_mans_last_end)).

solutio(st(i_ii, 1, 8), 1, nego(implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione)).
solutio(st(i_ii, 1, 8), 2, nego(implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione)).
solutio(st(i_ii, 1, 8), 3, nego(implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione)).

st_cite(finis_respondet_principio_ergo_omnia_conveniunt_in_ultimo_fine, 'Finis enim respondet principio', 'For the end corresponds to the beginning').
st_cite(principium_hominum_scilicet_deus_est_principium_omnium_aliorum, 'Sed illud quod est principium hominum, scilicet Deus, est etiam principium omnium aliorum', 'But man''s beginning ... i.e. God ... is also the beginning of all else').
st_cite(implicitum_quod_convenit_in_ultimo_fine_hominis_convenit_in_eius_consecutione, '(implicitum:) quod convenit in ultimo fine hominis, convenit cum homine quantum ad consecutionem finis', '(implicit:) what concurs in man''s last end concurs with man in the attainment of that end').
st_cite(ipse_est_etiam_ultimus_finis_hominis, 'Sed ipse est etiam ultimus finis hominis, quia solo ipso fruendum est, ut Augustinus dicit', 'But He is also man''s last end; because He alone is to be enjoyed by man, as Augustine says').
st_cite(deus_convertit_omnia_ad_seipsum_tanquam_ad_ultimum_finem, 'Dionysius dicit, in libro de Div. Nom., quod Deus convertit omnia ad seipsum, tanquam ad ultimum finem', 'Dionysius says ... that "God turns all things to Himself as to their last end."').
st_cite(finis_ultimus_hominis_est_obiectum_voluntatis_quod_est_bonum_universale, 'finis ultimus hominis est obiectum voluntatis. Sed obiectum voluntatis est bonum universale', 'man''s last end is the object of the will. But the object of the will is the universal good').
st_cite(bonum_universale_est_finis_omnium, 'bonum universale, quod est finis omnium', 'the universal good, which is the end of all').
st_cite(ultimus_finis_hominum_est_beatitudo, 'ultimus finis hominum est beatitudo; quam omnes appetunt, ut Augustinus dicit', 'man''s last end is happiness; which all men desire, as Augustine says').
st_cite(non_cadit_in_animalia_rationis_expertia_ut_beata_sint, 'Sed non cadit in animalia rationis expertia ut beata sint, sicut Augustinus dicit in libro octoginta trium quaest.', 'But "happiness is not possible for animals bereft of reason," as Augustine says').
st_cite(quantum_ad_ipsam_rem_quae_est_finis_omnia_alia_conveniunt, 'Si ergo loquamur de ultimo fine hominis quantum ad ipsam rem quae est finis, sic in ultimo fine hominis omnia alia conveniunt', 'If, therefore, we speak of man''s last end as of the thing which is the end, thus all other things concur in man''s last end').
st_cite(deus_est_ultimus_finis_hominis_et_omnium_aliarum_rerum, 'quia Deus est ultimus finis hominis et omnium aliarum rerum', 'since God is the last end of man and of all other things').
st_cite(rationales_creaturae_consequuntur_ultimum_finem_cognoscendo_et_amando_deum, 'Nam homo et aliae rationales creaturae consequuntur ultimum finem cognoscendo et amando Deum', 'For man and other rational creatures attain to their last end by knowing and loving God').
st_cite(quod_non_competit_aliis_creaturis, 'quod non competit aliis creaturis, quae adipiscuntur ultimum finem inquantum participant aliquam similitudinem Dei', 'this is not possible to other creatures, which acquire their last end, in so far as they share in the Divine likeness').
