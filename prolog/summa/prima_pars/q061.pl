/*  summa/prima_pars/q061.pl -- I q.61, De productione angelorum in esse
    naturae: the arguments of the four articles.

    The angels were made by God, since they are beings by participation,
    caused by Him who is being by essence (a.1).  They are not from
    eternity, since God made creatures from nothing, after nothing had
    been (a.2).  They were not created before the corporeal world, since
    they are a part of the one universe, and no part is perfect apart
    from its whole; St Thomas holds this as the more probable opinion,
    without calling the contrary erroneous (a.3).  They were created in
    the highest body, the empyrean heaven, as presiding over the whole of
    corporeal nature (a.4).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum Angeli habeant causam sui esse.

conclusio(st(i, 61, 1), prop(a, angel, made_by_god)).

ratio(st(i, 61, 1), obj(1),
      [ de_creatis_agitur_genesis - prop(a, made_by_god, mentioned_in_the_account_of_creation_in_genesis),
        nulla_mentio_de_angelis - prop(e, angel, mentioned_in_the_account_of_creation_in_genesis) ],
      prop(e, angel, made_by_god)).
ratio(st(i, 61, 1), obj(2),
      [ forma_sine_materia_statim_ens_et_unum - prop(a, a_form_without_matter, having_no_cause_of_its_being_and_unity),
        angeli_formae_immateriales - prop(a, angel, a_form_without_matter),
        si_non_habent_causam_non_facti - if(prop(a, angel, having_no_cause_of_its_being_and_unity), prop(e, angel, made_by_god)) ],
      prop(e, angel, made_by_god)).
ratio(st(i, 61, 1), obj(3),
      [ a_deo_factum_ab_agente - prop(a, made_by_god, made_by_an_agent),
        quod_fit_accipit_formam - prop(a, made_by_an_agent, receiving_its_form_from_the_agent),
        angeli_non_accipiunt_formam - prop(e, angel, receiving_its_form_from_the_agent) ],
      prop(e, angel, made_by_god)).
ratio(st(i, 61, 1), sed_contra,
      [ ipse_dixit_et_facta_sunt - prop(a, angel, made_by_god) ],
      prop(a, angel, made_by_god)).
%   God alone is His own being; all else are beings by participation;
%   and whatever is by participation is caused by what is by essence.
ratio(st(i, 61, 1), respondeo,
      [ angeli_entia_per_participationem - prop(a, angel, being_by_participation),
        quod_per_participationem_causatur - prop(a, being_by_participation, made_by_god) ],
      prop(a, angel, made_by_god)).
%   Ad 2 (and ad 3, "per hoc patet"): subsistent forms have no formal
%   cause of their being, nor an agent cause by transmutation of matter,
%   but a cause producing the whole substance.
ratio(st(i, 61, 1), ad(2),
      [ habent_causam_producentem_totam_substantiam - prop(a, angel, having_a_cause_producing_its_whole_substance),
        causa_producens_est_causa_esse - prop(e, having_a_cause_producing_its_whole_substance, having_no_cause_of_its_being_and_unity) ],
      prop(e, angel, having_no_cause_of_its_being_and_unity)).

%   Ad 1: the angels are not passed over there, but signified by the name
%   of heaven or of light; or Moses passed them over, speaking to an
%   unlettered people prone to idolatry.
solutio(st(i, 61, 1), 1, distinguo(nulla_mentio_de_angelis, sensus(quantum_ad_expressam_mentionem), sensus(quantum_ad_significationem_nomine_caeli_aut_lucis))).
solutio(st(i, 61, 1), 2, distinguo(forma_sine_materia_statim_ens_et_unum, sensus(de_causa_formali_aut_agente_per_transmutationem_materiae), sensus(de_causa_producente_totam_substantiam))).
solutio(st(i, 61, 1), 3, distinguo(quod_fit_accipit_formam, sensus(de_agente_per_transmutationem_materiae), sensus(de_causa_producente_totam_substantiam))).

st_cite(de_creatis_agitur_genesis, 'de his enim quae sunt a Deo creata, agitur Genesis I', 'for the things created by God are treated of in Gn. 1').
st_cite(nulla_mentio_de_angelis, 'sed nulla mentio fit ibi de Angelis; ergo Angeli non sunt creati a Deo', 'but there is no mention of angels there; therefore the angels were not created by God').
st_cite(forma_sine_materia_statim_ens_et_unum, 'philosophus dicit, in VIII Metaphys., quod si aliqua substantia sit forma sine materia, statim per seipsam est ens et unum, et non habet causam quae faciat eam ens et unum', 'the Philosopher says (Metaph. viii) that if any substance be a form without matter, straightway it has being and unity of itself, and has no cause of its being and unity').
st_cite(angeli_formae_immateriales, 'sed Angeli sunt formae immateriales, ut supra ostensum est', 'but the angels are immaterial forms, as was shown above').
st_cite(si_non_habent_causam_non_facti, 'ergo non habent causam sui esse', 'therefore they have no cause of their being').
st_cite(a_deo_factum_ab_agente, '(implicitum:) quod a Deo factum est, ab aliquo agente fit', '(implicit:) what is made by God is made by some agent').
st_cite(quod_fit_accipit_formam, 'omne quod fit ab aliquo agente, per hoc quod fit, accipit formam ab eo', 'whatever is produced by any agent, from the very fact of its being produced, receives form from it').
st_cite(angeli_non_accipiunt_formam, 'sed Angeli, cum sint formae, non accipiunt formam ab aliquo agente; ergo Angeli non habent causam agentem', 'but because the angels are forms, they do not derive their form from any agent; therefore the angels have no active cause').
st_cite(ipse_dixit_et_facta_sunt, 'dicitur in Psalmo CXLVIII, laudate eum, omnes Angeli eius; et postea subdit, quoniam ipse dixit, et facta sunt', 'it is said (Ps. 148:2): Praise ye Him, all His angels; and further on, verse 5: For He spoke and they were made').
st_cite(angeli_entia_per_participationem, 'solus enim Deus est suum esse, in omnibus autem aliis differt essentia rei et esse eius; ... et ex hoc manifestum est quod solus Deus est ens per suam essentiam, omnia vero alia sunt entia per participationem', 'for God alone is His own existence; while in everything else the essence differs from the existence; ... from this it is clear that God alone is a being by His essence: while all other things are beings by participation').
st_cite(quod_per_participationem_causatur, 'omne autem quod est per participationem causatur ab eo quod est per essentiam, sicut omne ignitum causatur ab igne; unde necesse est Angelos a Deo creatos esse', 'now whatever exists by participation is caused by what exists essentially; as everything ignited is caused by fire; consequently the angels, of necessity, were created by God').
st_cite(habent_causam_producentem_totam_substantiam, 'substantiae quae sunt formae subsistentes, non habent causam aliquam formalem sui esse et suae unitatis, nec causam agentem per transmutationem materiae de potentia in actum, sed habent causam producentem totam substantiam', 'substances that are subsisting forms have no formal cause of their existence and unity, nor such active cause as produces its effect by changing the matter from a state of potentiality to actuality; but they have a cause productive of their entire substance').
st_cite(causa_producens_est_causa_esse, '(implicitum:) quod habet causam producentem totam substantiam, habet causam sui esse', '(implicit:) what has a cause productive of its entire substance has a cause of its being').

%   ================================================================
%   a.2  Utrum Angelus sit productus a Deo ab aeterno.

conclusio(st(i, 61, 2), prop(e, angel, existing_from_eternity)).

ratio(st(i, 61, 2), obj(1),
      [ deus_causa_angeli_per_suum_esse - prop(a, angel, produced_by_god_through_his_being),
        esse_eius_aeternum - prop(a, produced_by_god_through_his_being, existing_from_eternity) ],
      prop(a, angel, existing_from_eternity)).
ratio(st(i, 61, 2), obj(2),
      [ quandoque_est_subiacet_tempori - prop(a, sometimes_being_and_sometimes_not, subject_to_time),
        angelus_supra_tempus - prop(e, angel, subject_to_time),
        ergo_semper - if(prop(e, angel, sometimes_being_and_sometimes_not), prop(a, angel, existing_from_eternity)) ],
      prop(a, angel, existing_from_eternity)).
ratio(st(i, 61, 2), obj(3),
      [ capax_veritatis_per_intellectum - prop(a, angel, capable_of_truth_by_its_intellect),
        veritas_aeterna - prop(a, capable_of_truth_by_its_intellect, existing_from_eternity) ],
      prop(a, angel, existing_from_eternity)).
ratio(st(i, 61, 2), sed_contra,
      [ antequam_quidquam_faceret - prop(e, made_by_god, existing_from_eternity),
        supra(st(i, 61, 1)) - prop(a, angel, made_by_god) ],
      prop(e, angel, existing_from_eternity)).
%   God alone, Father, Son and Holy Ghost, is from eternity, as the
%   Catholic faith holds; for God so produced creatures as to make them
%   from nothing, that is, after nothing had been.
ratio(st(i, 61, 2), respondeo,
      [ ex_nihilo_postquam_nihil_fuerat - prop(a, angel, made_from_nothing_after_nothing_had_been),
        solus_deus_ab_aeterno - prop(e, made_from_nothing_after_nothing_had_been, existing_from_eternity) ],
      prop(e, angel, existing_from_eternity)).
%   Ad 2: the angel is under the time that numbers the succession of its
%   being after non-being, and of its operations.
ratio(st(i, 61, 2), ad(2),
      [ non_supra_tempus_successionis - prop(a, angel, under_the_time_that_numbers_the_succession_of_its_being_after_non_being),
        tempus_successionis_tempus - prop(a, under_the_time_that_numbers_the_succession_of_its_being_after_non_being, subject_to_time) ],
      prop(a, angel, subject_to_time)).
%   Ad 3: they are incorruptible by having a nature capable of truth;
%   but they did not have this nature from eternity.
ratio(st(i, 61, 2), ad(3),
      [ capaces_veritatis_incorruptibiles - prop(a, angel, capable_of_truth_by_its_intellect),
        hanc_naturam_non_ab_aeterno - prop(e, angel, existing_from_eternity) ],
      prop(o, capable_of_truth_by_its_intellect, existing_from_eternity)).

%   Ad 1: God's being is His willing; He produced creatures by His will,
%   which is not related to them of necessity, and so produced what He
%   willed and when He willed.
solutio(st(i, 61, 2), 1, distinguo(esse_eius_aeternum, sensus(si_produceret_per_esse_ex_necessitate_naturae), sensus(cum_esse_dei_sit_eius_velle_non_necessario_se_habens_ad_creaturas))).
%   Ad 2: the angel is above the time that numbers the movement of the
%   heavens, not above the time of the succession of its being.
solutio(st(i, 61, 2), 2, distinguo(angelus_supra_tempus, sensus(de_tempore_quod_est_numerus_motus_caeli), sensus(de_tempore_quod_est_numerus_successionis_esse_eius_post_non_esse))).
solutio(st(i, 61, 2), 3, nego(veritas_aeterna)).

st_cite(deus_causa_angeli_per_suum_esse, 'Deus enim est causa Angeli per suum esse, non enim agit per aliquid additum suae essentiae', 'for God is the cause of the angels by His being: for He does not act through something besides His essence').
st_cite(esse_eius_aeternum, 'sed esse eius est aeternum; ergo ab aeterno Angelos produxit', 'but His being is eternal; therefore He created the angels from eternity').
st_cite(quandoque_est_subiacet_tempori, 'omne quod quandoque est et quandoque non est, subiacet tempori', 'everything which exists at one time and not at another, is subject to time').
st_cite(angelus_supra_tempus, 'sed Angelus est supra tempus, ut dicitur in libro de causis', 'but the angel is above time, as is laid down in the book De Causis').
st_cite(ergo_semper, 'ergo Angelus non quandoque est, et quandoque non est, sed semper', 'therefore the angel is not at one time existing and at another non-existing, but exists always').
st_cite(capax_veritatis_per_intellectum, 'Augustinus probat incorruptibilitatem animae per hoc, quod per intellectum est capax veritatis', 'Augustine (Soliloq. ii) proves the soul\'s incorruptibility by the fact that the mind is capable of truth').
st_cite(veritas_aeterna, 'sed sicut veritas est incorruptibilis, ita est aeterna; ergo natura intellectualis et animae et Angeli, non solum est incorruptibilis, sed etiam aeterna', 'but as truth is incorruptible, so is it eternal; therefore the intellectual nature of the soul and of the angel is not only incorruptible, but likewise eternal').
st_cite(antequam_quidquam_faceret, 'dicitur Prov. VIII, ex persona sapientiae genitae, dominus possedit me ab initio viarum suarum, antequam quidquam faceret a principio; ... ergo Angeli aliquando non fuerunt', 'it is said (Prov. 8:22), in the person of begotten Wisdom: The Lord possessed me in the beginning of His ways, before He made anything from the beginning; ... therefore at one time the angels were not').
st_cite(ex_nihilo_postquam_nihil_fuerat, 'sic enim Deus creaturas produxit, quod eas ex nihilo fecit, idest postquam nihil fuerat', 'for God so produced creatures that He made them from nothing; that is, after they had not been').
st_cite(solus_deus_ab_aeterno, 'solus Deus, pater et filius et spiritus sanctus, est ab aeterno; hoc enim fides Catholica indubitanter tenet; et omne contrarium est sicut haereticum refutandum', 'God alone, Father, Son, and Holy Ghost, is from eternity; Catholic Faith holds this without doubt; and everything to the contrary must be rejected as heretical').
st_cite(non_supra_tempus_successionis, 'Angelus est supra tempus quod est numerus motus caeli, quia est supra omnem motum corporalis naturae; non tamen est supra tempus quod est numerus successionis esse eius post non esse, et etiam quod est numerus successionis quae est in operationibus eius', 'the angel is above that time which is the measure of the movement of the heavens; because he is above every movement of a corporeal nature; but he is not above time which is the measure of the succession of his existence after his non-existence, and which is also the measure of the succession which is in his operations').
st_cite(tempus_successionis_tempus, 'unde Augustinus dicit, VIII super Gen. ad Litt., quod Deus movet creaturam spiritualem per tempus', 'hence Augustine says (Gen. ad lit. viii) that God moves the spiritual creature according to time').
st_cite(capaces_veritatis_incorruptibiles, 'Angeli et animae intellectivae, ex hoc ipso quod habent naturam per quam sunt capaces veritatis, sunt incorruptibiles', 'angels and intellectual souls are incorruptible by the very fact of their having a nature whereby they are capable of truth').
st_cite(hanc_naturam_non_ab_aeterno, 'sed hanc naturam non habuerunt ab aeterno; sed data fuit eis a Deo quando ipse voluit; unde non sequitur quod Angeli sint ab aeterno', 'but they did not possess this nature from eternity; it was bestowed upon them when God Himself willed it; consequently it does not follow that the angels existed from eternity').

%   ================================================================
%   a.3  Utrum Angeli sint creati ante mundum corporeum.

%   St Thomas holds this as the more probable of two opinions of the
%   holy doctors, not calling the contrary erroneous.
conclusio(st(i, 61, 3), prop(e, angel, created_before_the_corporeal_world)).

ratio(st(i, 61, 3), obj(1),
      [ quanta_tempora_angeli_servierunt - prop(a, angel, created_before_the_corporeal_world) ],
      prop(a, angel, created_before_the_corporeal_world)).
ratio(st(i, 61, 3), obj(2),
      [ angelica_natura_media - prop(a, angel, midway_between_the_divine_and_the_corporeal_nature),
        ante_tempus_post_aeternitatem - prop(a, midway_between_the_divine_and_the_corporeal_nature, created_before_the_corporeal_world) ],
      prop(a, angel, created_before_the_corporeal_world)).
ratio(st(i, 61, 3), obj(3),
      [ plus_distat_angelica_a_corporali - prop(a, angel, differing_from_corporeal_nature_more_than_one_corporeal_nature_from_another),
        multo_magis_ante_omnem_naturam_corporalem - prop(a, differing_from_corporeal_nature_more_than_one_corporeal_nature_from_another, created_before_the_corporeal_world) ],
      prop(a, angel, created_before_the_corporeal_world)).
ratio(st(i, 61, 3), sed_contra,
      [ in_principio_creavit_caelum_et_terram - prop(e, angel, created_before_the_corporeal_world) ],
      prop(e, angel, created_before_the_corporeal_world)).
%   The angels are a part of the universe, which they and the corporeal
%   creature together constitute; no part is perfect apart from its
%   whole; so it is not probable that God created the angelic creature
%   apart before the others.
ratio(st(i, 61, 3), respondeo,
      [ angeli_pars_universi - prop(a, angel, a_part_of_the_one_universe_with_the_corporeal_creature),
        nulla_pars_perfecta_a_toto_separata - prop(e, a_part_of_the_one_universe_with_the_corporeal_creature, created_before_the_corporeal_world) ],
      prop(e, angel, created_before_the_corporeal_world)).
%   Ad 3: corporeal creatures are all one in matter, but the angels do
%   not share matter with them; with the angels created, the universe
%   would not have been created.
ratio(st(i, 61, 3), ad(3),
      [ angeli_non_conveniunt_in_materia - prop(a, angel, differing_from_corporeal_nature_more_than_one_corporeal_nature_from_another),
        non_probabile_seorsum_creaverit - prop(e, angel, created_before_the_corporeal_world) ],
      prop(o, differing_from_corporeal_nature_more_than_one_corporeal_nature_from_another, created_before_the_corporeal_world)).

%   Ad 1: Jerome speaks according to the opinion of the Greek doctors.
solutio(st(i, 61, 3), 1, distinguo(quanta_tempora_angeli_servierunt, sensus(secundum_sententiam_doctorum_graecorum), sensus(secundum_sententiam_probabiliorem))).
%   Ad 2: God is not a part of the universe but above it; the angel is a
%   part of it; so the reason is not the same.
solutio(st(i, 61, 3), 2, distinguo(ante_tempus_post_aeternitatem, sensus(si_deus_esset_pars_universi_sicut_angelus), sensus(cum_deus_non_sit_pars_universi_sed_supra_totum))).
solutio(st(i, 61, 3), 3, nego(multo_magis_ante_omnem_naturam_corporalem)).

st_cite(quanta_tempora_angeli_servierunt, 'dicit enim Hieronymus, super epistolam ad Titum, sex millia nondum nostri temporis complentur annorum; et quanta tempora, quantasque saeculorum origines fuisse arbitrandum est, in quibus Angeli, throni, dominationes, ceterique ordines Deo servierunt?', 'for Jerome says (In Ep. ad Tit. i, 2): Six thousand years of our time have not yet elapsed; yet how shall we measure the time, how shall we count the ages, in which the Angels, Thrones, Dominations, and the other orders served God?').
st_cite(angelica_natura_media, 'angelica natura est media inter naturam divinam et naturam corpoream; sed natura divina est ab aeterno, natura autem corporea ex tempore', 'the angelic nature is the midway between the Divine and the corporeal natures; but the Divine nature is from eternity; while corporeal nature is from time').
st_cite(ante_tempus_post_aeternitatem, 'ergo natura angelica facta est ante creationem temporis, et post aeternitatem', 'therefore the angelic nature was produced ere time was made, and after eternity').
st_cite(plus_distat_angelica_a_corporali, 'plus distat natura angelica a natura corporali, quam una natura corporalis ab alia', 'the angelic nature is more remote from the corporeal nature than one corporeal nature is from another').
st_cite(multo_magis_ante_omnem_naturam_corporalem, 'sed una natura corporalis fuit facta ante aliam, unde et sex dies productionis rerum in principio Genesis describuntur; ergo multo magis natura angelica facta est ante omnem naturam corporalem', 'but one corporeal nature was made before another; hence the six days of the production of things are set forth in the opening of Genesis; much more, therefore, was the angelic nature made before every corporeal nature').
st_cite(in_principio_creavit_caelum_et_terram, 'dicitur Gen. I, in principio creavit Deus caelum et terram; non autem hoc esset verum, si aliquid creasset antea; ergo Angeli non sunt ante naturam corpoream creati', 'it is said (Gn. 1:1): In the beginning God created heaven and earth; now, this would not be true if anything had been created previously; consequently the angels were not created before corporeal nature').
st_cite(angeli_pars_universi, 'Angeli enim sunt quaedam pars universi, non enim constituunt per se unum universum, sed tam ipsi quam creatura corporea in constitutionem unius universi conveniunt', 'for the angels are part of the universe: they do not constitute a universe of themselves; but both they and corporeal nature unite in constituting one universe').
st_cite(nulla_pars_perfecta_a_toto_separata, 'nulla autem pars perfecta est a suo toto separata; non est igitur probabile ut Deus, cuius perfecta sunt opera, ut dicitur Deut. XXXII, creaturam angelicam seorsum ante alias creaturas creaverit', 'but no part is perfect if separate from the whole; consequently it is improbable that God, Whose works are perfect, as it is said Dt. 32:4, should have created the angelic creature before other creatures by itself').
st_cite(angeli_non_conveniunt_in_materia, 'creaturae corporeae omnes sunt unum in materia, sed Angeli non conveniunt in materia cum creatura corporea', 'all corporeal things are one in matter; while the angels do not agree with them in matter').
st_cite(non_probabile_seorsum_creaverit, 'unde, creata materia corporalis creaturae, omnia quodammodo sunt creata, non autem, creatis Angelis, esset ipsum universum creatum', 'consequently the creation of the matter of the corporeal creature involved in a manner the creation of all things; but the creation of the angels did not involve creation of the universe').

%   ================================================================
%   a.4  Utrum Angeli sint creati in caelo Empyreo.

conclusio(st(i, 61, 4), prop(a, angel, created_in_the_highest_body)).
conclusio(st(i, 61, 4), prop(a, angel, created_in_a_corporeal_place)).

ratio(st(i, 61, 4), obj(1),
      [ angeli_substantiae_incorporeae - prop(a, angel, incorporeal_substance),
        non_dependet_a_corpore - prop(e, incorporeal_substance, depending_on_a_body_in_its_being_or_becoming),
        ergo_non_in_loco_corporeo - if(prop(e, angel, depending_on_a_body_in_its_being_or_becoming), prop(e, angel, created_in_a_corporeal_place)) ],
      prop(e, angel, created_in_a_corporeal_place)).
ratio(st(i, 61, 4), obj(2),
      [ in_superiori_parte_aeris - prop(a, angel, created_in_the_upper_air),
        non_ergo_in_caelo_empyreo - prop(e, created_in_the_upper_air, created_in_the_highest_body) ],
      prop(e, angel, created_in_the_highest_body)).
ratio(st(i, 61, 4), obj(3),
      [ non_convenisset_ascendere - if(prop(a, angel, created_in_the_highest_body), prop(e, angelus_peccans, willing_to_ascend_into_a_higher_heaven)),
        ascendam_in_caelum - prop(a, angelus_peccans, willing_to_ascend_into_a_higher_heaven) ],
      prop(o, angel, created_in_the_highest_body)).
ratio(st(i, 61, 4), sed_contra,
      [ empyreum_angelis_repletum - prop(a, angel, created_in_the_highest_body) ],
      prop(a, angel, created_in_the_highest_body)).
%   Corporeal and spiritual creatures make one universe; the spiritual
%   preside over the whole corporeal creature; so it was fitting that the
%   angels be created in the highest body, whether called the empyrean
%   heaven or by any other name.
ratio(st(i, 61, 4), respondeo,
      [ toti_creaturae_corporali_praesident - prop(a, angel, presiding_over_the_whole_corporeal_creature),
        in_supremo_corpore_crearentur - prop(a, presiding_over_the_whole_corporeal_creature, created_in_the_highest_body) ],
      prop(a, angel, created_in_the_highest_body)).
ratio(st(i, 61, 4), respondeo(2),
      [ supremum_corpus_locus_corporeus - prop(a, created_in_the_highest_body, created_in_a_corporeal_place),
        angeli_in_supremo_corpore - prop(a, angel, created_in_the_highest_body) ],
      prop(a, angel, created_in_a_corporeal_place)).
%   Ad 1: they were made in a corporeal place to show their order to
%   corporeal nature, and that they touch bodies by their power.
ratio(st(i, 61, 4), ad(1),
      [ ad_ostendendum_ordinem_ad_naturam_corpoream - prop(a, angel, made_in_a_corporeal_place_to_show_its_order_to_corporeal_nature) ],
      prop(a, angel, made_in_a_corporeal_place_to_show_its_order_to_corporeal_nature)).

solutio(st(i, 61, 4), 1, distinguo(ergo_non_in_loco_corporeo, sensus(quasi_dependentes_a_corpore_secundum_esse_vel_fieri), sensus(ad_ostendendum_ordinem_eorum_ad_naturam_corpoream))).
%   Ad 2: Augustine perhaps means by the highest part of the air the
%   highest part of the heaven; or he speaks not of all the angels, but
%   of those who sinned, who according to some were of the lower orders.
solutio(st(i, 61, 4), 2, distinguo(in_superiori_parte_aeris, sensus(de_angelis_qui_peccaverunt_de_inferioribus_ordinibus), sensus(de_omnibus_angelis))).
%   Ad 3: Isaiah speaks not of any corporeal heaven, but of the heaven of
%   the Holy Trinity, to which the sinning angel willed to ascend, in
%   willing to be in some way equal to God.
solutio(st(i, 61, 4), 3, distinguo(ascendam_in_caelum, sensus(de_caelo_sanctae_trinitatis), sensus(de_caelo_aliquo_corporeo))).

st_cite(angeli_substantiae_incorporeae, 'Angeli enim sunt substantiae incorporeae', 'for the angels are incorporeal substances').
st_cite(non_dependet_a_corpore, 'sed substantia incorporea non dependet a corpore secundum suum esse, et per consequens neque secundum suum fieri', 'now a substance which is incorporeal is not dependent upon a body for its existence; and as a consequence, neither is it for its creation').
st_cite(ergo_non_in_loco_corporeo, 'ergo Angeli non sunt creati in loco corporeo', 'therefore the angels were not created in any corporeal place').
st_cite(in_superiori_parte_aeris, 'Augustinus dicit, III super Gen. ad Litt., quod Angeli fuerunt creati in superiori parte aeris', 'Augustine remarks (Gen. ad lit. iii), that the angels were created in the upper atmosphere').
st_cite(non_ergo_in_caelo_empyreo, 'non ergo in caelo Empyreo', 'therefore not in the empyrean heaven').
st_cite(non_convenisset_ascendere, 'caelum Empyreum dicitur esse caelum supremum; si igitur Angeli creati fuissent in caelo Empyreo, non convenisset eis in superius caelum ascendere', 'the empyrean heaven is said to be the highest heaven; if therefore the angels had been created in the empyrean heaven, it would not have been fitting for them to mount up to a still higher heaven').
st_cite(ascendam_in_caelum, 'quod est contra id quod ex persona Angeli peccantis dicitur Isaiae XIV, ascendam in caelum', 'and this is contrary to what is said in Isaias, speaking in the person of the sinning angel: I will ascend into heaven (Is. 14:13)').
st_cite(empyreum_angelis_repletum, 'Strabus dicit, super illud, in principio creavit Deus caelum et terram, caelum non visibile firmamentum hic appellat, sed Empyreum, idest igneum vel intellectuale, quod non ab ardore, sed a splendore dicitur, quod statim factum, Angelis est repletum', 'Strabus, commenting on the text In the beginning God created heaven and earth, says: By heaven he does not mean the visible firmament, but the empyrean, that is, the fiery or intellectual firmament, which is not so styled from its heat, but from its splendor; and which was filled with angels directly it was made').
st_cite(toti_creaturae_corporali_praesident, 'ex creaturis corporalibus et spiritualibus unum universum constituitur; unde sic creatae sunt spirituales creaturae, quod ad creaturam corporalem aliquem ordinem habent, et toti creaturae corporali praesident', 'the universe is made up of corporeal and spiritual creatures; consequently spiritual creatures were so created as to bear some relationship to the corporeal creature, and to rule over every corporeal creature').
st_cite(in_supremo_corpore_crearentur, 'unde conveniens fuit quod Angeli in supremo corpore crearentur, tanquam toti naturae corporeae praesidentes; sive id dicatur caelum Empyreum, sive qualitercumque nominetur', 'hence it was fitting for the angels to be created in the highest corporeal place, as presiding over all corporeal nature; whether it be styled the empyrean heaven, or whatever else it be called').
st_cite(supremum_corpus_locus_corporeus, '(implicitum:) quod in supremo corpore creatum est, in loco corporeo creatum est', '(implicit:) what was created in the highest body was created in a corporeal place').
st_cite(angeli_in_supremo_corpore, 'unde Isidorus dicit quod supremum caelum est caelum Angelorum, super illud Deut. X, domini Dei tui est caelum, et caelum caeli', 'so Isidore says that the highest heaven is the heaven of the angels, explaining the passage of Dt. 10:14: Behold heaven is the Lord\'s thy God, and the heaven of heaven').
st_cite(ad_ostendendum_ordinem_ad_naturam_corpoream, 'Angeli non sunt creati in loco corporeo, quasi dependentes a corpore secundum suum esse vel secundum suum fieri; ... sed facti sunt in loco corporeo, ad ostendendum ordinem eorum ad naturam corpoream, et quod sua virtute corpora contingunt', 'the angels were created in a corporeal place, not as if depending upon a body either as to their existence or as to their being made; ... but they were made in a corporeal place in order to show their relationship to corporeal nature, and that they are by their power in touch with bodies').
