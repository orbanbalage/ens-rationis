/*  summa/prima_pars/q065.pl -- I q.65, De opere creationis creaturae
    corporalis: the arguments of the four articles.

    Corporeal creatures are from God, since being, common to all things
    however diverse, must come from one principle of being (a.1).  They
    were made for God's goodness, which the whole universe with its parts
    represents, and not, as Origen held, to punish spiritual creatures
    (a.2).  They were produced immediately by God, since their first
    production is by creation, which belongs to God alone (a.3).  Their
    forms are not poured into matter by the angels: forms are not made
    but the composite is, and the forms bodies had in their first
    production are immediately from God (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum creatura corporalis sit a Deo.

conclusio(st(i, 65, 1), prop(a, corporeal_creature, made_by_god)).

ratio(st(i, 65, 1), obj(1),
      [ omnia_quae_fecit_deus_perseverant - prop(a, made_by_god, continuing_for_ever),
        quae_videntur_temporalia_sunt - prop(e, corporeal_creature, continuing_for_ever) ],
      prop(e, corporeal_creature, made_by_god)).
ratio(st(i, 65, 1), obj(2),
      [ cuncta_quae_fecerat_valde_bona - prop(a, made_by_god, good_by_its_nature),
        creaturae_corporales_sunt_malae - prop(e, corporeal_creature, good_by_its_nature) ],
      prop(e, corporeal_creature, made_by_god)).
ratio(st(i, 65, 1), obj(3),
      [ quod_est_a_deo_non_retrahit - prop(e, made_by_god, withdrawing_from_god),
        creaturae_corporales_retrahunt - prop(a, corporeal_creature, withdrawing_from_god) ],
      prop(e, corporeal_creature, made_by_god)).
ratio(st(i, 65, 1), sed_contra,
      [ qui_fecit_caelum_et_terram - prop(a, corporeal_creature, made_by_god) ],
      prop(a, corporeal_creature, made_by_god)).
%   Whatever one thing is found in diverse things they receive from one
%   cause; being is found in all things however diverse; so there is one
%   principle of being, from which visible and corporeal things too have
%   their being.  (The devil is called god of this world not by creation
%   but because worldlings serve him.)
ratio(st(i, 65, 1), respondeo,
      [ esse_communiter_invenitur_in_omnibus - prop(a, corporeal_creature, having_being_common_to_all_things_however_diverse),
        unum_essendi_principium - prop(a, having_being_common_to_all_things_however_diverse, having_its_being_from_the_one_principle_of_being),
        principium_essendi_deus - prop(a, having_its_being_from_the_one_principle_of_being, made_by_god) ],
      prop(a, corporeal_creature, made_by_god)).
%   Ad 2: corporeal creatures are good by their nature, though with a
%   particular and limited good.
ratio(st(i, 65, 1), ad(2),
      [ secundum_suam_naturam_bona - prop(a, corporeal_creature, good_by_its_nature) ],
      prop(a, corporeal_creature, good_by_its_nature)).

%   Ad 1: all God's creatures continue for ever at least as to matter;
%   the Apostle speaks of visible things as they are man's rewards.
solutio(st(i, 65, 1), 1, distinguo(quae_videntur_temporalia_sunt, sensus(secundum_formam_vel_ut_sunt_hominis_praemia), sensus(secundum_materiam))).
solutio(st(i, 65, 1), 2, nego(creaturae_corporales_sunt_malae)).
%   Ad 3: of themselves they lead to God; that they withdraw from Him is
%   the fault of those who use them foolishly.
solutio(st(i, 65, 1), 3, distinguo(creaturae_corporales_retrahunt, sensus(ex_culpa_eorum_qui_insipienter_eis_utuntur), sensus(quantum_est_de_se))).

st_cite(omnia_quae_fecit_deus_perseverant, 'dicitur enim Eccle. III, didici quod omnia quae fecit Deus, perseverant in aeternum', 'for it is said (Eccles. 3:14): I have learned that all the works which God hath made, continue for ever').
st_cite(quae_videntur_temporalia_sunt, 'sed corpora visibilia non perseverant in aeternum, dicitur enim II Cor. IV, quae videntur temporalia sunt; quae autem non videntur, aeterna; ergo Deus non fecit corpora visibilia', 'but visible bodies do not continue for ever, for it is said (2 Cor. 4:18): The things which are seen are temporal, but the things which are not seen are eternal; therefore God did not make visible bodies').
st_cite(cuncta_quae_fecerat_valde_bona, 'Gen. I, dicitur, vidit Deus cuncta quae fecerat, et erant valde bona', 'it is said (Gn. 1:31): God saw all things that He had made, and they were very good').
st_cite(creaturae_corporales_sunt_malae, 'sed creaturae corporales sunt malae, experimur enim eas in multis noxias; ... creaturae igitur corporales non sunt a Deo', 'but corporeal creatures are evil, since we find them harmful in many ways; ... corporeal creatures, therefore, are not from God').
st_cite(quod_est_a_deo_non_retrahit, 'id quod est a Deo, non retrahit a Deo, sed ducit in ipsum', 'what is from God does not withdraw us from God, but leads us to Him').
st_cite(creaturae_corporales_retrahunt, 'sed creaturae corporales retrahunt a Deo, unde apostolus dicit, II Cor. IV, non contemplantibus nobis quae videntur; ergo creaturae corporales non sunt a Deo', 'but corporeal creatures withdraw us from God; hence the Apostle (2 Cor. 4:18): While we look not at the things which are seen; corporeal creatures, therefore, are not from God').
st_cite(qui_fecit_caelum_et_terram, 'dicitur in Psalmo CXLV, qui fecit caelum et terram, mare, et omnia quae in eis sunt', 'it is said (Ps. 145:6): Who made heaven and earth, the sea, and all things that are in them').
st_cite(esse_communiter_invenitur_in_omnibus, 'hoc autem quod est esse, communiter invenitur in omnibus rebus, quantumcumque diversis', 'but being is found to be common to all things, however otherwise different').
st_cite(unum_essendi_principium, 'quandocumque in diversis invenitur aliquid unum, oportet quod illa diversa illud unum ab aliqua una causa recipiant; ... necesse est ergo esse unum essendi principium, a quo esse habeant quaecumque sunt quocumque modo', 'whenever in different things some one thing common to all is found, it must be that these different things receive that one thing from some one cause; ... there must, therefore, be one principle of being from which all things in whatever way existing have their being').
st_cite(principium_essendi_deus, '(implicitum:) unum essendi principium Deus est; sive sint invisibilia et spiritualia, sive sint visibilia et corporalia', '(implicit:) the one principle of being is God; whether they are invisible and spiritual, or visible and corporeal').
st_cite(secundum_suam_naturam_bona, 'creatura corporalis, secundum suam naturam, est bona, sed non est bonum universale, sed est quoddam bonum particulare et contractum', 'corporeal creatures according to their nature are good, though this good is not universal, but partial and limited').

%   ================================================================
%   a.2  Utrum creatura corporalis sit facta propter Dei bonitatem.

conclusio(st(i, 65, 2), prop(a, corporeal_creature, made_for_the_goodness_of_god)).
conclusio(st(i, 65, 2), prop(e, corporeal_creature, made_to_punish_the_sin_of_spiritual_creatures)).

ratio(st(i, 65, 2), obj(1),
      [ creavit_deus_ut_essent_omnia - prop(a, corporeal_creature, created_that_it_might_be),
        propter_suum_proprium_esse - prop(e, created_that_it_might_be, made_for_the_goodness_of_god) ],
      prop(e, corporeal_creature, made_for_the_goodness_of_god)).
ratio(st(i, 65, 2), obj(2),
      [ maius_bonum_finis_minoris - prop(a, corporeal_creature, made_for_the_spiritual_creature),
        et_non_propter_dei_bonitatem - prop(e, made_for_the_spiritual_creature, made_for_the_goodness_of_god) ],
      prop(e, corporeal_creature, made_for_the_goodness_of_god)).
ratio(st(i, 65, 2), obj(3),
      [ corporales_inaequales_spiritualibus - prop(a, corporeal_creature, unequal_to_spiritual_creatures),
        iustitia_non_dat_inaequalia_nisi_inaequalibus - prop(a, unequal_to_spiritual_creatures, made_on_account_of_movements_of_free_choice),
        propter_motus_liberi_arbitrii_non_bonitatem - prop(e, made_on_account_of_movements_of_free_choice, made_for_the_goodness_of_god) ],
      prop(e, corporeal_creature, made_for_the_goodness_of_god)).
ratio(st(i, 65, 2), sed_contra,
      [ universa_propter_semetipsum - prop(a, corporeal_creature, made_for_the_goodness_of_god) ],
      prop(a, corporeal_creature, made_for_the_goodness_of_god)).
%   Every creature is for its own act, the less noble for the nobler,
%   each for the perfection of the universe; and the whole universe with
%   its parts is ordered to God as end, as representing His goodness.
ratio(st(i, 65, 2), respondeo,
      [ creatura_pars_universi - prop(a, corporeal_creature, a_part_of_the_universe),
        universum_ordinatur_in_deum_sicut_in_finem - prop(a, a_part_of_the_universe, ordered_to_god_as_end_by_representing_his_goodness),
        divina_bonitas_finis_omnium_corporalium - prop(a, ordered_to_god_as_end_by_representing_his_goodness, made_for_the_goodness_of_god) ],
      prop(a, corporeal_creature, made_for_the_goodness_of_god)).
%   Origen erred: Scripture says of each kind "God saw that it was good",
%   that is, each was made because it is good that it be; on Origen's
%   view it was made that the evil of another might be punished.
ratio(st(i, 65, 2), respondeo(2),
      [ vidit_deus_quia_esset_bonum - prop(a, corporeal_creature, made_because_it_is_good_that_it_be),
        secundum_origenem_ut_malum_puniretur - prop(e, made_because_it_is_good_that_it_be, made_to_punish_the_sin_of_spiritual_creatures) ],
      prop(e, corporeal_creature, made_to_punish_the_sin_of_spiritual_creatures)).
%   Secondly, the present arrangement of the corporeal world would be by
%   chance (there would be as many suns as spirits sinning alike), which
%   is wholly unfitting.
ratio(st(i, 65, 2), respondeo(3),
      [ mundi_dispositio_esset_a_casu - prop(a, made_to_punish_the_sin_of_spiritual_creatures, arranged_by_chance),
        haec_omnino_inconvenientia - prop(e, corporeal_creature, arranged_by_chance) ],
      prop(e, corporeal_creature, made_to_punish_the_sin_of_spiritual_creatures)).
%   Ad 1: in having being a creature represents the divine being and its
%   goodness.
ratio(st(i, 65, 2), ad(1),
      [ in_hoc_quod_habet_esse_repraesentat - prop(a, created_that_it_might_be, representing_the_divine_being_and_its_goodness),
        non_excluditur_quin_propter_bonitatem - prop(a, representing_the_divine_being_and_its_goodness, made_for_the_goodness_of_god) ],
      prop(a, created_that_it_might_be, made_for_the_goodness_of_god)).
%   Ad 2: the proximate end does not exclude the ultimate.
ratio(st(i, 65, 2), ad(2),
      [ quodammodo_propter_spiritualem - prop(a, corporeal_creature, made_for_the_spiritual_creature),
        finis_proximus_non_excludit_ultimum - prop(a, corporeal_creature, made_for_the_goodness_of_god) ],
      prop(i, made_for_the_spiritual_creature, made_for_the_goodness_of_god)).

solutio(st(i, 65, 2), 1, nego(propter_suum_proprium_esse)).
solutio(st(i, 65, 2), 2, nego(et_non_propter_dei_bonitatem)).
%   Ad 3: equality of justice has its place in retribution, not in the
%   first institution of things.
solutio(st(i, 65, 2), 3, distinguo(iustitia_non_dat_inaequalia_nisi_inaequalibus, sensus(in_retribuendo), sensus(in_prima_rerum_institutione))).

st_cite(creavit_deus_ut_essent_omnia, 'dicitur enim Sap. I, creavit Deus ut essent omnia', 'for it is said (Wis. 1:14) that God created all things that they might be').
st_cite(propter_suum_proprium_esse, 'ergo omnia sunt creata propter suum proprium esse, et non propter Dei bonitatem', 'therefore all things were created for their own being\'s sake, and not on account of God\'s goodness').
st_cite(maius_bonum_finis_minoris, 'bonum habet rationem finis; ergo id quod est magis bonum in rebus, est finis minus boni; creatura autem spiritualis comparatur ad corporalem, sicut maius bonum ad minus bonum; ergo creatura corporalis est propter spiritualem', 'good has the nature of an end; therefore the greater good in things is the end of the lesser good; but spiritual creatures are related to corporeal creatures, as the greater good to the lesser; corporeal creatures, therefore, are created for the sake of spiritual creatures').
st_cite(et_non_propter_dei_bonitatem, 'et non propter Dei bonitatem', 'and not on account of God\'s goodness').
st_cite(corporales_inaequales_spiritualibus, 'creaturae autem corporales sunt inaequales spiritualibus', 'now, corporeal creatures are unequal to spiritual creatures').
st_cite(iustitia_non_dat_inaequalia_nisi_inaequalibus, 'iustitia non dat inaequalia nisi inaequalibus; sed Deus est iustus; ... sed inaequalitas a Deo non creata, non potest esse nisi quae est ex libero arbitrio; ergo omnis inaequalitas sequitur ex diversis motibus liberi arbitrii', 'justice does not give unequal things except to the unequal; now God is just; ... but an inequality not created by God can only arise from free-will, and consequently all inequality results from the different movements of free-will').
st_cite(propter_motus_liberi_arbitrii_non_bonitatem, 'ergo creaturae corporales sunt factae propter aliquos motus liberi arbitrii, et non propter Dei bonitatem', 'therefore the former were made on account of movements of free-will, and not on account of God\'s goodness').
st_cite(universa_propter_semetipsum, 'dicitur Prov. XVI, universa propter semetipsum operatus est dominus', 'it is said (Prov. 16:4): The Lord hath made all things for Himself').
st_cite(creatura_pars_universi, 'considerandum est quod ex omnibus creaturis constituitur totum universum sicut totum ex partibus', 'consider that the entire universe is constituted by all creatures, as a whole consists of its parts').
st_cite(universum_ordinatur_in_deum_sicut_in_finem, 'ulterius autem, totum universum, cum singulis suis partibus, ordinatur in Deum sicut in finem, inquantum in eis per quandam imitationem divina bonitas repraesentatur ad gloriam Dei', 'furthermore, the entire universe, with all its parts, is ordained towards God as its end, inasmuch as it imitates, as it were, and shows forth the Divine goodness, to the glory of God').
st_cite(divina_bonitas_finis_omnium_corporalium, 'et sic patet quod divina bonitas est finis omnium corporalium', 'thus it is plain that the Divine goodness is the end of all corporeal things').
st_cite(vidit_deus_quia_esset_bonum, 'primo quidem, quia contrariatur Scripturae, quae, enarrata productione cuiuslibet speciei creaturae corporalis subiungit, vidit Deus quia hoc esset bonum; quasi diceret quod unumquodque ideo factum est, quia bonum est ipsum esse', 'in the first place, because it is contrary to Scripture, which, after narrating the production of each kind of corporeal creatures, subjoins, God saw that it was good, as if to say that everything was brought into being for the reason that it was good for it to be').
st_cite(secundum_origenem_ut_malum_puniretur, 'secundum autem opinionem Origenis, creatura corporalis facta est, non quia bonum est eam esse, sed ut malum alterius puniretur', 'but according to Origen\'s opinion, the corporeal creature was made, not because it was good that it should be, but that the evil in another might be punished').
st_cite(mundi_dispositio_esset_a_casu, 'secundo, quia sequeretur quod mundi corporalis dispositio quae nunc est, esset a casu; si enim ideo corpus solis tale factum est, ut congrueret alicui peccato spiritualis creaturae puniendo; si plures creaturae spirituales similiter peccassent ..., sequeretur quod essent plures soles in mundo', 'secondly, because it would follow that the arrangement, which now exists, of the corporeal world would arise from mere chance; for if the sun\'s body was made what it is, that it might serve for a punishment suitable to some sin of a spiritual creature, it would follow, if other spiritual creatures had sinned in the same way ..., that many suns would exist in the world').
st_cite(haec_omnino_inconvenientia, 'haec autem sunt omnino inconvenientia', 'but such a consequence is altogether inadmissible').
st_cite(in_hoc_quod_habet_esse_repraesentat, 'in hoc ipso quod creatura aliqua habet esse, repraesentat divinum esse et bonitatem eius', 'in the very fact of any creature possessing being, it represents the Divine being and Its goodness').
st_cite(non_excluditur_quin_propter_bonitatem, 'et ideo per hoc quod Deus creavit omnia ut essent, non excluditur quin creaverit omnia propter suam bonitatem', 'and, therefore, that God created all things, that they might have being, does not exclude that He created them for His own goodness').
st_cite(quodammodo_propter_spiritualem, 'finis proximus non excludit finem ultimum; unde per hoc quod creatura corporalis facta est quodammodo propter spiritualem', 'the proximate end does not exclude the ultimate end; therefore that corporeal creatures were, in a manner, made for the sake of the spiritual').
st_cite(finis_proximus_non_excludit_ultimum, 'non removetur quin sit facta propter Dei bonitatem', 'does not prevent their being made on account of God\'s goodness').

%   ================================================================
%   a.3  Utrum creatura corporalis sit producta a Deo mediantibus
%        Angelis.

conclusio(st(i, 65, 3), prop(e, corporeal_creature, produced_by_god_through_the_medium_of_the_angels)).

ratio(st(i, 65, 3), obj(1),
      [ inferiora_per_superiora_reguntur - prop(a, corporeal_creature, ordered_by_divine_wisdom_as_lower_to_higher),
        talis_ordo_in_rerum_productione - prop(a, ordered_by_divine_wisdom_as_lower_to_higher, produced_by_god_through_the_medium_of_the_angels) ],
      prop(a, corporeal_creature, produced_by_god_through_the_medium_of_the_angels)).
ratio(st(i, 65, 3), obj(2),
      [ nulla_esset_inter_creaturas_diversitas - if(prop(e, corporeal_creature, produced_by_god_through_the_medium_of_the_angels), prop(e, corporeal_creature, further_removed_from_god_than_spiritual_creatures)),
        quaedam_longe_distant_a_deo - prop(a, corporeal_creature, further_removed_from_god_than_spiritual_creatures) ],
      prop(i, corporeal_creature, produced_by_god_through_the_medium_of_the_angels)).
ratio(st(i, 65, 3), obj(3),
      [ omne_corpus_finitum - prop(a, corporeal_creature, a_finite_effect),
        ad_effectum_finitum_non_requiritur_virtus_infinita - prop(a, a_finite_effect, producible_by_the_finite_power_of_a_spiritual_creature),
        in_talibus_non_differt_esse_et_posse - prop(a, producible_by_the_finite_power_of_a_spiritual_creature, produced_by_god_through_the_medium_of_the_angels) ],
      prop(a, corporeal_creature, produced_by_god_through_the_medium_of_the_angels)).
ratio(st(i, 65, 3), sed_contra,
      [ in_principio_creavit_deus_caelum_et_terram - prop(a, corporeal_creature, signified_by_the_heaven_and_earth_god_created_in_the_beginning),
        ergo_immediate_a_deo - prop(e, signified_by_the_heaven_and_earth_god_created_in_the_beginning, produced_by_god_through_the_medium_of_the_angels) ],
      prop(e, corporeal_creature, produced_by_god_through_the_medium_of_the_angels)).
%   The first production of the corporeal creature is by creation, by
%   which matter itself is produced; creation presupposes nothing; and no
%   second cause can produce anything without presupposing something
%   caused by a higher cause; so God alone creates.
ratio(st(i, 65, 3), respondeo,
      [ prima_productio_per_creationem - prop(a, corporeal_creature, first_produced_by_creation),
        creatio_nullo_praesupposito - prop(a, first_produced_by_creation, produced_with_nothing_presupposed),
        nulla_secunda_causa_non_praesupposito - prop(e, produced_with_nothing_presupposed, produced_by_god_through_the_medium_of_the_angels) ],
      prop(e, corporeal_creature, produced_by_god_through_the_medium_of_the_angels)).
%   Ad 2: God, though one, knows diverse things, and by His wisdom is the
%   cause of diverse things, as an artificer of diverse works.
ratio(st(i, 65, 3), ad(2),
      [ deus_diversorum_productorum_causa - prop(a, god, the_cause_of_diverse_things_by_his_wisdom) ],
      prop(a, god, the_cause_of_diverse_things_by_his_wisdom)).

%   Ad 1: there is an order in the production of things, not that one
%   creature is created by another, but that by the divine wisdom diverse
%   grades are constituted in creatures.
solutio(st(i, 65, 3), 1, distinguo(talis_ordo_in_rerum_productione, sensus(ut_diversi_gradus_in_creaturis_constituantur), sensus(ut_una_creatura_creetur_ab_alia))).
solutio(st(i, 65, 3), 2, nego(nulla_esset_inter_creaturas_diversitas)).
%   Ad 3: power is measured also by the mode of making: to produce a
%   finite thing with nothing presupposed is of infinite power.
solutio(st(i, 65, 3), 3, distinguo(ad_effectum_finitum_non_requiritur_virtus_infinita, sensus(si_aliquid_praesupponatur), sensus(hoc_modo_ut_nihil_praesupponatur))).

st_cite(inferiora_per_superiora_reguntur, 'sicut enim res gubernantur per divinam sapientiam, ita omnia sunt per Dei sapientiam facta; ... sed ordinare est sapientis; ... unde in gubernatione rerum, inferiora per superiora reguntur quodam ordine', 'for, as all things are governed by the Divine wisdom, so by it were all things made; ... but it belongs to wisdom to ordain; ... hence in the government of things the lower is ruled by the higher in a certain fitting order').
st_cite(talis_ordo_in_rerum_productione, 'ergo et in rerum productione talis ordo fuit, quod creatura corporalis, tanquam inferior, per spiritualem, tanquam superiorem, est producta', 'therefore in the production of things it was ordained that the corporeal should be produced by the spiritual, as the lower by the higher').
st_cite(nulla_esset_inter_creaturas_diversitas, 'diversitas effectuum demonstrat diversitatem causarum, quia idem semper facit idem; si ergo omnes creaturae, tam spirituales quam corporales, sunt immediate a Deo productae, nulla esset inter creaturas diversitas, nec una magis distaret a Deo quam alia', 'diversity of effects shows diversity of causes, since like always produces like; if then all creatures, both spiritual and corporeal, were produced immediately by God, there would be no diversity in creatures, for one would not be further removed from God than another').
st_cite(quaedam_longe_distant_a_deo, 'quod patet esse falsum, cum propter longe distare a Deo dicat philosophus quaedam corruptibilia esse', 'but this is clearly false; for the Philosopher says that some things are corruptible because they are far removed from God').
st_cite(omne_corpus_finitum, 'sed omne corpus finitum est', 'but every corporeal thing is finite').
st_cite(ad_effectum_finitum_non_requiritur_virtus_infinita, 'ad producendum effectum finitum, non requiritur virtus infinita; ... ergo per finitam virtutem spiritualis creaturae produci potuit', 'infinite power is not required to produce a finite effect; ... therefore, it could be produced by the finite power of spiritual creatures').
st_cite(in_talibus_non_differt_esse_et_posse, 'et productum fuit, quia in talibus non differt esse et posse; praesertim quia nulla dignitas competens alicui secundum suam naturam, ei denegatur, nisi forte ob culpam', 'and was, produced: for in suchlike beings there is no distinction between what is and what is possible: especially as no dignity befitting a nature is denied to that nature, unless it be in punishment of a fault').
st_cite(in_principio_creavit_deus_caelum_et_terram, 'dicitur Gen. I, in principio creavit Deus caelum et terram, per quae creatura corporalis intelligitur', 'it is said (Gn. 1:1): In the beginning God created heaven and earth; by which are understood corporeal creatures').
st_cite(ergo_immediate_a_deo, 'ergo creatura corporalis est immediate a Deo producta', 'these, therefore, were produced immediately by God').
st_cite(prima_productio_per_creationem, 'quia prima corporalis creaturae productio est per creationem per quam etiam ipsa materia producitur, imperfectum enim est prius quam perfectum in fieri', 'since the first production of corporeal creatures is by creation, by which matter itself is produced: for in the act of coming into being the imperfect must be made before the perfect').
st_cite(creatio_nullo_praesupposito, 'creatio autem est productio alicuius rei secundum suam totam substantiam, nullo praesupposito quod sit vel increatum vel ab aliquo creatum', 'but creation is the production of a thing in its entire substance, nothing being presupposed either uncreated or created').
st_cite(nulla_secunda_causa_non_praesupposito, 'nulla igitur secunda causa potest aliquid producere, non praesupposito in re producta aliquo quod causatur a superiori causa; ... unde relinquitur quod nihil potest aliquid creare nisi solus Deus, qui est prima causa', 'therefore no secondary cause can produce anything, unless there is presupposed in the thing produced something that is caused by a higher cause; ... hence it remains that nothing can create except God alone, Who is the first cause').
st_cite(deus_diversorum_productorum_causa, 'ipse Deus unus, absque suae simplicitatis detrimento, diversorum cognoscitivus est; ... et ideo etiam est, secundum diversa cognita, diversorum productorum causa per suam sapientiam', 'God Himself, though one, has knowledge of many and different things without detriment to the simplicity of His nature; ... so that by His wisdom He is the cause of diverse things as known by Him').

%   ================================================================
%   a.4  Utrum formae corporum sint ab Angelis.

conclusio(st(i, 65, 4), prop(e, corporeal_form, poured_into_matter_by_the_angels)).
conclusio(st(i, 65, 4), prop(a, first_corporeal_form, produced_immediately_by_god)).
conclusio(st(i, 65, 4), prop(a, generated_corporeal_form, derived_from_spiritual_substances_as_moving_to_forms)).

ratio(st(i, 65, 4), obj(1),
      [ a_formis_sine_materia_veniunt_formae_in_materia - prop(a, corporeal_form, coming_from_the_forms_that_are_without_matter),
        formae_sine_materia_substantiae_spirituales - prop(a, coming_from_the_forms_that_are_without_matter, poured_into_matter_by_the_angels) ],
      prop(a, corporeal_form, poured_into_matter_by_the_angels)).
ratio(st(i, 65, 4), obj(2),
      [ creaturae_corporales_participant_formas - prop(a, corporeal_form, a_form_by_participation),
        per_participationem_ad_per_essentiam - prop(a, a_form_by_participation, reduced_to_what_is_such_by_its_essence),
        formae_participatae_a_substantiis_spiritualibus - if(prop(a, a_form_by_participation, reduced_to_what_is_such_by_its_essence), prop(a, a_form_by_participation, poured_into_matter_by_the_angels)) ],
      prop(a, corporeal_form, poured_into_matter_by_the_angels)).
ratio(st(i, 65, 4), obj(3),
      [ multo_magis_a_spiritualibus_substantiis - if(prop(a, corporeal_form, caused_by_the_heavenly_bodies), prop(a, corporeal_form, poured_into_matter_by_the_angels)),
        corpora_caelestia_causant_formas - prop(a, corporeal_form, caused_by_the_heavenly_bodies) ],
      prop(a, corporeal_form, poured_into_matter_by_the_angels)).
ratio(st(i, 65, 4), sed_contra,
      [ a_quo_speciem_recipit_ei_ad_nutum_servit - prop(a, poured_into_matter_by_the_angels, a_form_of_matter_serving_the_angels_at_their_nod),
        non_angelis_ad_nutum_servire - prop(e, corporeal_form, a_form_of_matter_serving_the_angels_at_their_nod) ],
      prop(e, corporeal_form, poured_into_matter_by_the_angels)).
%   What properly comes to be is the composite; forms have being only as
%   the composite has being by them, and so come to be only as it does;
%   since like is made by like, the cause of corporeal forms is not an
%   immaterial form but a composite agent.
ratio(st(i, 65, 4), respondeo,
      [ formae_non_habent_esse_sed_composita - prop(a, corporeal_form, having_being_only_as_the_composite_has_being_by_it),
        non_quaerenda_causa_forma_immaterialis - prop(e, having_being_only_as_the_composite_has_being_by_it, poured_into_matter_by_the_angels) ],
      prop(e, corporeal_form, poured_into_matter_by_the_angels)).
%   In the first production of the corporeal creature there was no
%   change from potency to act; so its forms were immediately from God,
%   whose bidding alone matter obeys.
ratio(st(i, 65, 4), respondeo(2),
      [ in_prima_productione_nulla_transmutatio - prop(a, first_corporeal_form, given_without_any_change_from_potency_to_act),
        formae_primae_productionis_immediate_a_deo - prop(a, given_without_any_change_from_potency_to_act, produced_immediately_by_god) ],
      prop(a, first_corporeal_form, produced_immediately_by_god)).
%   The composite agent, a body, is moved by a created spiritual
%   substance; so corporeal forms are derived from spiritual substances,
%   not as pouring in forms but as moving to them.
ratio(st(i, 65, 4), respondeo(3),
      [ agens_compositum_movetur_a_substantia_spirituali - prop(a, generated_corporeal_form, caused_by_a_composite_agent_moved_by_a_spiritual_substance),
        non_influentibus_sed_moventibus - prop(a, caused_by_a_composite_agent_moved_by_a_spiritual_substance, derived_from_spiritual_substances_as_moving_to_forms) ],
      prop(a, generated_corporeal_form, derived_from_spiritual_substances_as_moving_to_forms)).
%   Ad 2: participated forms are reduced not to self-subsisting forms of
%   the same type, but to the intelligible forms of the angelic intellect,
%   from which they proceed by movement, or to the types in the divine
%   intellect.
ratio(st(i, 65, 4), ad(2),
      [ non_ad_formas_per_se_subsistentes - prop(e, a_form_by_participation, poured_into_matter_by_the_angels) ],
      prop(e, a_form_by_participation, poured_into_matter_by_the_angels)).

%   Ad 1: Boethius means by forms without matter the types in the divine
%   mind; or, if the angels, forms come from them by movement, not by
%   influx.
solutio(st(i, 65, 4), 1, distinguo(a_formis_sine_materia_veniunt_formae_in_materia, sensus(a_rationibus_in_mente_divina_vel_ab_angelis_per_motum), sensus(ab_angelis_per_influxum))).
%   St Thomas grants the axiom (participated forms are reduced to the
%   intelligible forms of the angels, or to the divine types) and denies
%   that this is to be poured in by self-subsisting forms.
solutio(st(i, 65, 4), 2, nego(formae_participatae_a_substantiis_spiritualibus)).
%   Ad 3: the heavenly bodies cause forms here below by moving, not by
%   pouring them in.
solutio(st(i, 65, 4), 3, distinguo(corpora_caelestia_causant_formas, sensus(movendo), sensus(influendo))).

st_cite(a_formis_sine_materia_veniunt_formae_in_materia, 'dicit enim Boetius, in libro de Trin., quod a formis quae sunt sine materia, veniunt formae quae sunt in materia; ... formae autem quae sunt in materia, sunt formae corporum', 'for Boethius says (De Trin. i): From forms that are without matter come the forms that are in matter; ... and forms that are in matter are the forms of bodies').
st_cite(formae_sine_materia_substantiae_spirituales, 'formae autem quae sunt sine materia, sunt substantiae spirituales; ... ergo formae corporum sunt a spiritualibus substantiis', 'but forms that are without matter are spiritual substances; ... therefore, the forms of bodies are from spiritual substances').
st_cite(creaturae_corporales_participant_formas, 'creaturae autem corporales participant formas', 'whereas corporeal creatures have forms by participation').
st_cite(per_participationem_ad_per_essentiam, 'omne quod est per participationem, reducitur ad id quod est per essentiam', 'all that is such by participation is reduced to that which is such by its essence').
st_cite(formae_participatae_a_substantiis_spiritualibus, 'sed spirituales substantiae per suam essentiam sunt formae', 'but spiritual substances are forms essentially').
st_cite(multo_magis_a_spiritualibus_substantiis, 'spirituales substantiae magis habent virtutem causandi quam corpora caelestia; ... ergo multo magis a spiritualibus substantiis formae quae sunt in materia, derivantur', 'spiritual substances have more power of causation than the heavenly bodies; ... much more, therefore, are material forms derived from spiritual substances').
st_cite(corpora_caelestia_causant_formas, 'sed corpora caelestia causant formas in istis inferioribus, unde dicuntur esse generationis et corruptionis causa', 'but the heavenly bodies give form to things here below, for which reason they are said to cause generation and corruption').
st_cite(a_quo_speciem_recipit_ei_ad_nutum_servit, 'illi autem ad nutum dicitur servire corporalis materia, a quo speciem recipit', 'but corporeal matter may be said thus to serve that from which it receives its form').
st_cite(non_angelis_ad_nutum_servire, 'Augustinus dicit, III de Trin., quod non est putandum Angelis ad nutum servire hanc corporalem materiam, sed potius Deo; ... non ergo formae corporales sunt ab Angelis, sed a Deo', 'Augustine says (De Trin. iii, 8): We must not suppose that this corporeal matter serves the angels at their nod, but rather that it obeys God thus; ... corporeal forms, then, are not from the angels, but from God').
st_cite(formae_non_habent_esse_sed_composita, 'sed sicut probat Aristoteles in VII Metaphys., id quod proprie fit, est compositum; ... quia etiam formae non habent esse, sed composita habent esse per eas, sic enim alicui competit fieri, sicut et esse', 'whereas, as Aristotle (Metaph. vii) proves, what is, properly speaking, made, is the composite; ... since even forms have not being, but composites have being through forms: for, according to a thing\'s mode of being, is the mode in which it is brought into being').
st_cite(non_quaerenda_causa_forma_immaterialis, 'et ideo, cum simile fiat a suo simili, non est quaerenda causa formarum corporalium aliqua forma immaterialis; sed aliquod compositum', 'since, then, like is produced from like, we must not look for the cause of corporeal forms in any immaterial form, but in something that is composite').
st_cite(in_prima_productione_nulla_transmutatio, 'in prima autem corporalis creaturae productione non consideratur aliqua transmutatio de potentia in actum', 'but in the first production of corporeal creatures no transmutation from potentiality to act can have taken place').
st_cite(formae_primae_productionis_immediate_a_deo, 'et ideo formae corporales quas in prima productione corpora habuerunt, sunt immediate a Deo productae, cui soli ad nutum obedit materia, tanquam propriae causae', 'and accordingly, the corporeal forms that bodies had when first produced came immediately form God, whose bidding alone matter obeys, as its own proper cause').
st_cite(agens_compositum_movetur_a_substantia_spirituali, 'sic igitur formae corporales causantur, ... quasi materia reducta de potentia in actum ab aliquo agente composito; sed quia agens compositum, quod est corpus, movetur a substantia spirituali creata', 'corporeal forms, therefore, are caused ... by matter being brought from potentiality into act by some composite agent; but since the composite agent, which is a body, is moved by a created spiritual substance').
st_cite(non_influentibus_sed_moventibus, 'sequitur ulterius quod etiam formae corporales a substantiis spiritualibus deriventur, non tanquam influentibus formas, sed tanquam moventibus ad formas', 'it follows further that even corporeal forms are derived from spiritual substances, not emanating from them, but as the term of their movement').
st_cite(non_ad_formas_per_se_subsistentes, 'formae participatae in materia reducuntur, non ad formas aliquas per se subsistentes rationis eiusdem, ut Platonici posuerunt; sed ad formas intelligibiles vel intellectus angelici, a quibus per motum procedunt; vel ulterius ad rationes intellectus divini', 'forms received into matter are to be referred, not to self-subsisting forms of the same type, as the Platonists held, but either to intelligible forms of the angelic intellect, from which they proceed by movement, or, still higher, to the types in the Divine intellect').
