/*  summa/prima_secundae/q002.pl -- I-II q.2, the things in which man's
    happiness consists.

    De his in quibus hominis beatitudo consistit: not in riches (a.1),
    honour (a.2), fame or glory (a.3), power (a.4, with the four general
    reasons against all external goods), the goods of the body (a.5),
    pleasure (a.6), nor in any good of the soul as the thing that makes
    happy, though happiness itself is something of the soul (a.7), nor in
    any created good, but in God alone (a.8).  Texts are in
    summa/data/prima_secundae/q002.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum beatitudo hominis consistat in divitiis.

conclusio(st(i_ii, 2, 1), prop(e, divitiae, in_quo_consistit_beatitudo)).

%   Obj 1: happiness consists in what has the greatest hold on man's
%   affections; and that is money, which all things obey.
ratio(st(i_ii, 2, 1), obj(1),
      [ beatitudo_consistit_in_eo_quod_maxime_in_hominis_affectu_dominatur - prop(a, maxime_dominans_in_affectu, in_quo_consistit_beatitudo),
        pecuniae_obediunt_omnia - prop(a, divitiae, maxime_dominans_in_affectu) ],
      prop(a, divitiae, in_quo_consistit_beatitudo)).
%   Obj 2: happiness is a state made perfect by the aggregate of all
%   goods; and in money all things seem to be possessed.
ratio(st(i_ii, 2, 1), obj(2),
      [ beatitudo_est_status_omnium_bonorum_aggregatione_perfectus - prop(a, in_quo_omnia_possidentur, in_quo_consistit_beatitudo),
        in_pecuniis_omnia_possideri_videntur - prop(a, divitiae, in_quo_omnia_possidentur) ],
      prop(a, divitiae, in_quo_consistit_beatitudo)).
%   Obj 3: the desire of the sovereign good is infinite; and the miser
%   is never filled with money.
ratio(st(i_ii, 2, 1), obj(3),
      [ desiderium_summi_boni_videtur_esse_infinitum - prop(a, infinite_desideratum, in_quo_consistit_beatitudo),
        avarus_non_implebitur_pecunia - prop(a, divitiae, infinite_desideratum) ],
      prop(a, divitiae, in_quo_consistit_beatitudo)).
%   Sed contra: man's good is in keeping happiness rather than in
%   spending it; and riches shine more in spending than in hoarding.
ratio(st(i_ii, 2, 1), sed_contra,
      [ bonum_hominis_in_retinendo_beatitudinem_magis_consistit - prop(e, melius_nitens_effundendo, in_quo_consistit_beatitudo),
        divitiae_effundendo_magis_quam_coacervando_nitent - prop(a, divitiae, melius_nitens_effundendo) ],
      prop(e, divitiae, in_quo_consistit_beatitudo)).
%   Natural riches are sought for something else, to sustain man's
%   nature; artificial riches only for the natural: so they cannot be
%   the last end, which happiness is.
ratio(st(i_ii, 2, 1), respondeo,
      [ quod_quaeritur_propter_aliud_non_potest_esse_ultimus_finis - prop(e, quaesitum_propter_aliud, in_quo_consistit_beatitudo),
        divitiae_naturales_et_artificiales_quaeruntur_propter_aliud - prop(a, divitiae, quaesitum_propter_aliud) ],
      prop(e, divitiae, in_quo_consistit_beatitudo)).

%   Ad 1: all bodily things obey money as to the multitude of fools;
%   the judgment of human goods is to be taken from the wise.
solutio(st(i_ii, 2, 1), 1, distinguo(pecuniae_obediunt_omnia, sensus(quantum_ad_multitudinem_stultorum), sensus(secundum_iudicium_sapientium))).
%   Ad 2: all saleable things can be had for money, not spiritual things.
solutio(st(i_ii, 2, 1), 2, distinguo(in_pecuniis_omnia_possideri_videntur, sensus(omnia_venalia), sensus(etiam_spiritualia_quae_vendi_non_possunt))).
%   Ad 3: the desire of the sovereign good is infinite in that the more
%   it is possessed the more it is loved; the desire of riches, in that
%   when had they are despised and others sought.
solutio(st(i_ii, 2, 1), 3, distinguo(desiderium_summi_boni_videtur_esse_infinitum, sensus(de_desiderio_summi_boni_quod_possessum_magis_amatur), sensus(de_desiderio_quod_habitis_contemptis_alia_quaerit))).

st_cite(beatitudo_consistit_in_eo_quod_maxime_in_hominis_affectu_dominatur, 'Cum enim beatitudo sit ultimus finis hominis, in eo consistit quod maxime in hominis affectu dominatur', 'For since happiness is man''s last end, it must consist in that which has the greatest hold on man''s affections').
st_cite(pecuniae_obediunt_omnia, 'Huiusmodi autem sunt divitiae, dicitur enim Eccle. X, pecuniae obediunt omnia', 'Now this is wealth: for it is written ...: "All things obey money."').
st_cite(beatitudo_est_status_omnium_bonorum_aggregatione_perfectus, 'secundum Boetium, in III de Consol., beatitudo est status omnium bonorum aggregatione perfectus', 'according to Boethius ..., happiness is "a state of life made perfect by the aggregate of all good things."').
st_cite(in_pecuniis_omnia_possideri_videntur, 'Sed in pecuniis omnia possideri videntur', 'Now money seems to be the means of possessing all things').
st_cite(desiderium_summi_boni_videtur_esse_infinitum, 'desiderium summi boni, cum nunquam deficiat, videtur esse infinitum', 'since the desire for the sovereign good never fails, it seems to be infinite').
st_cite(avarus_non_implebitur_pecunia, 'Sed hoc maxime in divitiis invenitur, quia avarus non implebitur pecunia, ut dicitur Eccle. V', 'But this is the case with riches more than anything else; since "a covetous man shall not be satisfied with riches"').
st_cite(bonum_hominis_in_retinendo_beatitudinem_magis_consistit, 'bonum hominis in retinendo beatitudinem magis consistit quam in emittendo ipsam', 'Man''s good consists in retaining happiness rather than in spreading it').
st_cite(divitiae_effundendo_magis_quam_coacervando_nitent, 'Sed sicut Boetius in II de Consol. dicit, divitiae effundendo, magis quam coacervando, melius nitent', 'But as Boethius says ..., "wealth shines in giving rather than in hoarding').
st_cite(quod_quaeritur_propter_aliud_non_potest_esse_ultimus_finis, 'Quaeruntur enim huiusmodi divitiae propter aliud, scilicet ad sustentandam naturam hominis, et ideo non possunt esse ultimus finis hominis', 'For wealth of this kind is sought for the sake of something else, viz. as a support of human nature: consequently it cannot be man''s last end').
st_cite(divitiae_naturales_et_artificiales_quaeruntur_propter_aliud, 'Sunt enim duplices divitiae ... scilicet naturales, et artificiales ... Divitiae autem artificiales non quaeruntur nisi propter naturales', 'For wealth is twofold ... viz. natural and artificial ... And as to artificial wealth, it is not sought save for the sake of natural wealth').

%   ================================================================
%   a.2  Utrum beatitudo hominis consistat in honoribus.

conclusio(st(i_ii, 2, 2), prop(e, honor, in_quo_consistit_beatitudo)).

%   Obj 1: happiness is the reward of virtue; and honour seems above all
%   to be that reward.
ratio(st(i_ii, 2, 2), obj(1),
      [ beatitudo_est_praemium_virtutis - prop(a, praemium_virtutis, in_quo_consistit_beatitudo),
        honor_maxime_videtur_esse_virtutis_praemium - prop(a, honor, praemium_virtutis) ],
      prop(a, honor, in_quo_consistit_beatitudo)).
%   Obj 2: what belongs to God and the most excellent seems to be
%   happiness; and that is honour.
ratio(st(i_ii, 2, 2), obj(2),
      [ illud_quod_convenit_deo_et_excellentissimis_videtur_esse_beatitudo - prop(a, conveniens_deo_et_excellentissimis, in_quo_consistit_beatitudo),
        soli_deo_honor_et_gloria - prop(a, honor, conveniens_deo_et_excellentissimis) ],
      prop(a, honor, in_quo_consistit_beatitudo)).
%   Obj 3: what men desire most is happiness; and nothing seems more
%   desirable than honour.
ratio(st(i_ii, 2, 2), obj(3),
      [ illud_quod_est_maxime_desideratum_ab_hominibus_est_beatitudo - prop(a, maxime_desideratum_ab_hominibus, in_quo_consistit_beatitudo),
        nihil_videtur_esse_magis_desiderabile_quam_honor - prop(a, honor, maxime_desideratum_ab_hominibus) ],
      prop(a, honor, in_quo_consistit_beatitudo)).
%   Sed contra: happiness is in the happy; honour is not in the one
%   honoured but in him who honours.
ratio(st(i_ii, 2, 2), sed_contra,
      [ beatitudo_est_in_beato - prop(a, in_quo_consistit_beatitudo, existens_in_beato),
        honor_non_est_in_eo_qui_honoratur - prop(e, honor, existens_in_beato) ],
      prop(e, honor, in_quo_consistit_beatitudo)).
%   Honour is a sign and testimony of excellence, which is chiefly by
%   happiness; so honour can result from happiness, but happiness cannot
%   principally consist in it.
ratio(st(i_ii, 2, 2), respondeo,
      [ honor_potest_consequi_beatitudinem_sed_in_eo_beatitudo_consistere_non_potest - prop(e, signum_excellentiae, in_quo_consistit_beatitudo),
        honor_est_signum_et_testimonium_excellentiae - prop(a, honor, signum_excellentiae) ],
      prop(e, honor, in_quo_consistit_beatitudo)).

%   Ad 1: men give honour by way of reward, having nothing greater to
%   give; the true reward, for which the virtuous work, is happiness.
solutio(st(i_ii, 2, 2), 1, distinguo(honor_maxime_videtur_esse_virtutis_praemium, sensus(loco_praemii_ab_hominibus_datum), sensus(praemium_propter_quod_virtuosi_operantur))).
%   Ad 2: honour is due to God and the most excellent as a sign of
%   pre-existing excellence, not as making them excellent.
solutio(st(i_ii, 2, 2), 2, distinguo(illud_quod_convenit_deo_et_excellentissimis_videtur_esse_beatitudo, sensus(quod_facit_eos_excellentes), sensus(in_signum_excellentiae_praeexistentis))).
%   Ad 3: men desire honour most out of the natural desire of happiness,
%   which honour follows.
solutio(st(i_ii, 2, 2), 3, distinguo(illud_quod_est_maxime_desideratum_ab_hominibus_est_beatitudo, sensus(quod_maxime_propter_se_desideratur), sensus(quod_desideratur_ex_desiderio_beatitudinis_quam_consequitur))).

st_cite(beatitudo_est_praemium_virtutis, 'Beatitudo enim, sive felicitas, est praemium virtutis, ut philosophus dicit in I Ethic.', 'For happiness or bliss is "the reward of virtue," as the Philosopher says').
st_cite(honor_maxime_videtur_esse_virtutis_praemium, 'Sed honor maxime videtur esse id quod est virtutis praemium, ut philosophus dicit in IV Ethic.', 'But honor more than anything else seems to be that by which virtue is rewarded, as the Philosopher says').
st_cite(illud_quod_convenit_deo_et_excellentissimis_videtur_esse_beatitudo, 'illud quod convenit Deo et excellentissimis, maxime videtur esse beatitudo, quae est bonum perfectum', 'that which belongs to God and to persons of great excellence seems especially to be happiness, which is the perfect good').
st_cite(soli_deo_honor_et_gloria, 'Sed huiusmodi est honor, ut philosophus dicit in IV Ethic. Et etiam I Tim. I, dicit apostolus, soli Deo honor et gloria', 'But that is honor, as the Philosopher says ... Moreover, the Apostle says ...: "To... the only God be honor and glory."').
st_cite(illud_quod_est_maxime_desideratum_ab_hominibus_est_beatitudo, 'illud quod est maxime desideratum ab hominibus, est beatitudo', 'that which man desires above all is happiness').
st_cite(nihil_videtur_esse_magis_desiderabile_quam_honor, 'Sed nihil videtur esse magis desiderabile ab hominibus quam honor, quia homines patiuntur iacturam in omnibus aliis rebus ne patiantur aliquod detrimentum sui honoris', 'But nothing seems more desirable to man than honor: since man suffers loss in all other things, lest he should suffer loss of honor').
st_cite(beatitudo_est_in_beato, 'beatitudo est in beato', 'Happiness is in the happy').
st_cite(honor_non_est_in_eo_qui_honoratur, 'Honor autem non est in eo qui honoratur, sed magis in honorante, qui reverentiam exhibet honorato', 'But honor is not in the honored, but rather in him who honors, and who offers deference to the person honored').
st_cite(honor_potest_consequi_beatitudinem_sed_in_eo_beatitudo_consistere_non_potest, 'Excellentia autem hominis maxime attenditur secundum beatitudinem ... Et ideo honor potest quidem consequi beatitudinem, sed principaliter in eo beatitudo consistere non potest', 'Now a man''s excellence is in proportion, especially to his happiness ... And therefore honor can result from happiness, but happiness cannot principally consist therein').
st_cite(honor_est_signum_et_testimonium_excellentiae, 'Honor enim exhibetur alicui propter aliquam eius excellentiam; et ita est signum et testimonium quoddam illius excellentiae quae est in honorato', 'For honor is given to a man on account of some excellence in him; and consequently it is a sign and attestation of the excellence that is in the person honored').

%   ================================================================
%   a.3  Utrum beatitudo hominis consistat in fama, sive gloria.

conclusio(st(i_ii, 2, 3), prop(e, gloria_humana, in_quo_consistit_beatitudo)).

%   Obj 1: happiness consists in what is paid to the saints for their
%   trials; and that is glory.
ratio(st(i_ii, 2, 3), obj(1),
      [ beatitudo_consistit_in_eo_quod_redditur_sanctis_pro_tribulationibus - prop(a, redditum_sanctis, in_quo_consistit_beatitudo),
        huiusmodi_est_gloria_quae_revelabitur_in_nobis - prop(a, gloria_humana, redditum_sanctis) ],
      prop(a, gloria_humana, in_quo_consistit_beatitudo)).
%   Obj 2: good is diffusive of itself; and by glory man's good is most
%   spread abroad in the knowledge of others.
ratio(st(i_ii, 2, 3), obj(2),
      [ bonum_est_diffusivum_sui_ergo_beatitudo_in_eo_per_quod_maxime_diffunditur - prop(a, maxime_diffundens_bonum_hominis, in_quo_consistit_beatitudo),
        per_gloriam_bonum_hominis_maxime_diffunditur_in_notitiam_aliorum - prop(a, gloria_humana, maxime_diffundens_bonum_hominis) ],
      prop(a, gloria_humana, in_quo_consistit_beatitudo)).
%   Obj 3: happiness is the most enduring of goods; and that seems to be
%   fame, by which men attain a kind of eternity.
ratio(st(i_ii, 2, 3), obj(3),
      [ beatitudo_est_stabilissimum_bonorum - prop(a, stabilissimum_bonorum, in_quo_consistit_beatitudo),
        hoc_videtur_esse_fama_vel_gloria - prop(a, gloria_humana, stabilissimum_bonorum) ],
      prop(a, gloria_humana, in_quo_consistit_beatitudo)).
%   Sed contra: happiness is man's true good; and fame or glory may be
%   false.
ratio(st(i_ii, 2, 3), sed_contra,
      [ beatitudo_est_verum_hominis_bonum - prop(a, in_quo_consistit_beatitudo, semper_verum),
        famam_seu_gloriam_contingit_esse_falsam - prop(e, gloria_humana, semper_verum) ],
      prop(e, gloria_humana, in_quo_consistit_beatitudo)).
%   Human knowledge is caused by the things known, so the perfection of
%   man's good cannot be caused by it; and glory is being well known and
%   praised.
ratio(st(i_ii, 2, 3), respondeo(1),
      [ perfectio_humani_boni_non_potest_causari_a_notitia_humana - prop(e, notitia_humana, in_quo_consistit_beatitudo),
        gloria_est_clara_notitia_cum_laude - prop(a, gloria_humana, notitia_humana) ],
      prop(e, gloria_humana, in_quo_consistit_beatitudo)).
%   Human knowledge often fails, above all in contingent singulars; so
%   human glory is frequently deceptive.
ratio(st(i_ii, 2, 3), respondeo(2),
      [ implicitum_in_eo_quod_frequenter_fallax_est_non_consistit_beatitudo - prop(e, frequenter_fallax, in_quo_consistit_beatitudo),
        frequenter_humana_gloria_fallax_est - prop(a, gloria_humana, frequenter_fallax) ],
      prop(e, gloria_humana, in_quo_consistit_beatitudo)).
%   Ad 1: the Apostle speaks of the glory from God, not from men.
ratio(st(i_ii, 2, 3), ad(1),
      [ apostolus_non_loquitur_de_gloria_quae_est_ab_hominibus - prop(e, gloria_humana, redditum_sanctis) ],
      prop(e, gloria_humana, redditum_sanctis)).
%   Ad 2: true fame presupposes happiness, false fame has no good in the
%   man; so fame can nowise make man happy.
ratio(st(i_ii, 2, 3), ad(2),
      [ fama_nullo_modo_potest_facere_hominem_beatum - prop(e, gloria_humana, in_quo_consistit_beatitudo),
        per_gloriam_bonum_hominis_maxime_diffunditur_in_notitiam_aliorum - prop(a, gloria_humana, maxime_diffundens_bonum_hominis) ],
      prop(o, maxime_diffundens_bonum_hominis, in_quo_consistit_beatitudo)).
%   Ad 3: fame has no stability.
ratio(st(i_ii, 2, 3), ad(3),
      [ fama_non_habet_stabilitatem - prop(e, gloria_humana, stabilissimum_bonorum) ],
      prop(e, gloria_humana, stabilissimum_bonorum)).

solutio(st(i_ii, 2, 3), 1, nego(huiusmodi_est_gloria_quae_revelabitur_in_nobis)).
solutio(st(i_ii, 2, 3), 2, nego(bonum_est_diffusivum_sui_ergo_beatitudo_in_eo_per_quod_maxime_diffunditur)).
solutio(st(i_ii, 2, 3), 3, nego(hoc_videtur_esse_fama_vel_gloria)).

st_cite(beatitudo_consistit_in_eo_quod_redditur_sanctis_pro_tribulationibus, 'In eo enim videtur beatitudo consistere, quod redditur sanctis pro tribulationibus quas in mundo patiuntur', 'For happiness seems to consist in that which is paid to the saints for the trials they have undergone in the world').
st_cite(huiusmodi_est_gloria_quae_revelabitur_in_nobis, 'Huiusmodi autem est gloria, dicit enim apostolus, Rom. VIII, non sunt condignae passiones huius temporis ad futuram gloriam, quae revelabitur in nobis', 'But this is glory: for the Apostle says ...: "The sufferings of this time are not worthy to be compared with the glory to come, that shall be revealed in us."').
st_cite(bonum_est_diffusivum_sui_ergo_beatitudo_in_eo_per_quod_maxime_diffunditur, 'bonum est diffusivum sui, ut patet per Dionysium ... Ergo beatitudo hominis consistit in gloria', 'good is diffusive of itself, as stated by Dionysius ... Therefore man''s happiness consists in glory').
st_cite(per_gloriam_bonum_hominis_maxime_diffunditur_in_notitiam_aliorum, 'Sed per gloriam bonum hominis maxime diffunditur in notitiam aliorum, quia gloria, ut Ambrosius dicit, nihil aliud est quam clara cum laude notitia', 'But man''s good is spread abroad in the knowledge of others by glory more than by anything else').
st_cite(beatitudo_est_stabilissimum_bonorum, 'beatitudo est stabilissimum bonorum', 'happiness is the most enduring good').
st_cite(hoc_videtur_esse_fama_vel_gloria, 'Hoc autem videtur esse fama vel gloria, quia per hanc quodammodo homines aeternitatem sortiuntur', 'Now this seems to be fame or glory; because by this men attain to eternity after a fashion').
st_cite(beatitudo_est_verum_hominis_bonum, 'beatitudo est verum hominis bonum', 'Happiness is man''s true good').
st_cite(famam_seu_gloriam_contingit_esse_falsam, 'Sed famam seu gloriam contingit esse falsam', 'But it happens that fame or glory is false').
st_cite(perfectio_humani_boni_non_potest_causari_a_notitia_humana, 'humana enim cognitio a rebus cognitis causatur ... Unde perfectio humani boni, quae beatitudo dicitur, non potest causari a notitia humana', 'for human knowledge is caused by the things known ... Wherefore the perfection of human good, which is called happiness, cannot be caused by human knowledge').
st_cite(gloria_est_clara_notitia_cum_laude, 'Nam gloria nihil aliud est quam clara notitia cum laude, ut Ambrosius dicit', 'For glory consists "in being well known and praised," as Ambrose').
st_cite(implicitum_in_eo_quod_frequenter_fallax_est_non_consistit_beatitudo, '(implicitum:) in eo quod frequenter fallax est, non consistit beatitudo, quae est verum hominis bonum', '(implicit:) happiness, which is man''s true good, does not consist in what is frequently deceptive').
st_cite(frequenter_humana_gloria_fallax_est, 'humana notitia saepe fallitur, et praecipue in singularibus contingentibus, cuiusmodi sunt actus humani. Et ideo frequenter humana gloria fallax est', 'human knowledge often fails, especially in contingent singulars, such as are human acts. For this reason human glory is frequently deceptive').
st_cite(apostolus_non_loquitur_de_gloria_quae_est_ab_hominibus, 'apostolus non loquitur ibi de gloria quae est ab hominibus, sed de gloria quae est a Deo coram Angelis eius', 'The Apostle speaks, then, not of the glory which is with men, but of the glory which is from God, with His Angels').
st_cite(fama_nullo_modo_potest_facere_hominem_beatum, 'si cognitio quidem vera sit, oportet quod derivetur a bono existente in ipso homine, et sic praesupponit beatitudinem perfectam vel inchoatam ... Unde patet quod fama nullo modo potest facere hominem beatum', 'if this knowledge be true, must needs be derived from good existing in the man himself: and hence it presupposes perfect or inchoate happiness ... Hence it follows that fame can nowise make man happy').
st_cite(fama_non_habet_stabilitatem, 'fama non habet stabilitatem, immo falso rumore de facili perditur', 'Fame has no stability; in fact, it is easily ruined by false report').

%   ================================================================
%   a.4  Utrum beatitudo consistat in potestate.

conclusio(st(i_ii, 2, 4), prop(e, potestas_humana, in_quo_consistit_beatitudo)).
conclusio(st(i_ii, 2, 4), prop(e, bona_exteriora, in_quo_consistit_beatitudo)).

%   Obj 1: all things desire to become like God; and men in power seem
%   most like Him, and are called gods.
ratio(st(i_ii, 2, 4), obj(1),
      [ omnia_appetunt_assimilari_deo_tanquam_ultimo_fini - prop(a, quo_homo_maxime_deo_assimilatur, in_quo_consistit_beatitudo),
        homines_qui_in_potestatibus_sunt_maxime_videntur_esse_deo_conformes - prop(a, potestas_humana, quo_homo_maxime_deo_assimilatur) ],
      prop(a, potestas_humana, in_quo_consistit_beatitudo)).
%   Obj 2: happiness is the perfect good; and it is most perfect for man
%   to be able to rule others, which belongs to those in power.
ratio(st(i_ii, 2, 4), obj(2),
      [ beatitudo_est_bonum_perfectum_quod_in_potestate - prop(a, perfectissimum_bonum, in_quo_consistit_beatitudo),
        perfectissimum_est_quod_homo_etiam_alios_regere_possit - prop(a, potestas_humana, perfectissimum_bonum) ],
      prop(a, potestas_humana, in_quo_consistit_beatitudo)).
%   Obj 3: happiness is contrary to what is most to be shunned; and men
%   most shun servitude, to which power is contrary.
ratio(st(i_ii, 2, 4), obj(3),
      [ quod_opponitur_ei_quod_maxime_est_fugiendum_in_eo_consistit_beatitudo - prop(a, oppositum_maxime_fugiendo, in_quo_consistit_beatitudo),
        homines_maxime_fugiunt_servitutem_cui_contraponitur_potestas - prop(a, potestas_humana, oppositum_maxime_fugiendo) ],
      prop(a, potestas_humana, in_quo_consistit_beatitudo)).
%   Sed contra: happiness is the perfect good; and power is most
%   imperfect.
ratio(st(i_ii, 2, 4), sed_contra,
      [ beatitudo_est_perfectum_bonum - prop(a, in_quo_consistit_beatitudo, bonum_perfectum),
        potestas_est_maxime_imperfecta - prop(e, potestas_humana, bonum_perfectum) ],
      prop(e, potestas_humana, in_quo_consistit_beatitudo)).
%   First: power has the nature of a principle, happiness of a last end.
ratio(st(i_ii, 2, 4), respondeo(1),
      [ beatitudo_habet_rationem_ultimi_finis - prop(a, in_quo_consistit_beatitudo, habens_rationem_ultimi_finis),
        potestas_habet_rationem_principii - prop(e, potestas_humana, habens_rationem_ultimi_finis) ],
      prop(e, potestas_humana, in_quo_consistit_beatitudo)).
%   Second: power is to good and to evil; happiness is man's proper and
%   perfect good.
ratio(st(i_ii, 2, 4), respondeo(2),
      [ beatitudo_est_proprium_et_perfectum_hominis_bonum - prop(a, in_quo_consistit_beatitudo, proprium_et_perfectum_bonum),
        potestas_se_habet_ad_bonum_et_ad_malum - prop(e, potestas_humana, proprium_et_perfectum_bonum) ],
      prop(e, potestas_humana, in_quo_consistit_beatitudo)).
%   The four general reasons against all the foregoing external goods.
%   First: happiness suffers no evil with it; and these are found in good
%   and evil men alike.
ratio(st(i_ii, 2, 4), respondeo(3),
      [ beatitudo_non_compatitur_secum_aliquod_malum - prop(a, in_quo_consistit_beatitudo, incompatibile_cum_malo),
        praedicta_possunt_inveniri_et_in_bonis_et_in_malis - prop(e, bona_exteriora, incompatibile_cum_malo) ],
      prop(e, bona_exteriora, in_quo_consistit_beatitudo)).
%   Second: happiness is self-sufficing; and with each of these many
%   necessary goods may still be lacking.
ratio(st(i_ii, 2, 4), respondeo(4),
      [ de_ratione_beatitudinis_est_quod_sit_per_se_sufficiens - prop(a, in_quo_consistit_beatitudo, per_se_sufficiens),
        adeptis_singulis_praemissorum_possunt_adhuc_multa_bona_deesse - prop(e, bona_exteriora, per_se_sufficiens) ],
      prop(e, bona_exteriora, in_quo_consistit_beatitudo)).
%   Third: no evil can come to anyone from happiness; and riches are
%   kept to the hurt of their owner, and so with the other three.
ratio(st(i_ii, 2, 4), respondeo(5),
      [ ex_beatitudine_non_potest_aliquod_malum_alicui_provenire - prop(a, in_quo_consistit_beatitudo, ex_quo_nullum_malum_provenit),
        divitiae_interdum_conservantur_in_malum_domini_sui - prop(e, bona_exteriora, ex_quo_nullum_malum_provenit) ],
      prop(e, bona_exteriora, in_quo_consistit_beatitudo)).
%   Fourth: man is ordained to happiness by interior principles; and
%   these goods are from exterior causes, mostly from fortune.
ratio(st(i_ii, 2, 4), respondeo(6),
      [ ad_beatitudinem_homo_ordinatur_per_principia_interiora - prop(a, in_quo_consistit_beatitudo, ad_quod_per_principia_interiora),
        praemissa_bona_sunt_a_causis_exterioribus - prop(e, bona_exteriora, ad_quod_per_principia_interiora) ],
      prop(e, bona_exteriora, in_quo_consistit_beatitudo)).
%   Ad 3: servitude is shunned as a hindrance to the good use of power,
%   not because man's supreme good is in power.
ratio(st(i_ii, 2, 4), ad(3),
      [ non_quasi_in_potestate_hominis_sit_summum_bonum - prop(e, potestas_humana, in_quo_consistit_beatitudo),
        homines_maxime_fugiunt_servitutem_cui_contraponitur_potestas - prop(a, potestas_humana, oppositum_maxime_fugiendo) ],
      prop(o, oppositum_maxime_fugiendo, in_quo_consistit_beatitudo)).

%   Ad 1: God's power is His goodness; it is not enough for man to be
%   like God in power, unless also in goodness.
solutio(st(i_ii, 2, 4), 1, distinguo(homines_qui_in_potestatibus_sunt_maxime_videntur_esse_deo_conformes, sensus(quantum_ad_similitudinem_potestatis), sensus(quantum_ad_similitudinem_bonitatis))).
%   Ad 2: it is best to use power well in ruling many, and worst to use
%   it ill; so power is to good and to evil.
solutio(st(i_ii, 2, 4), 2, distinguo(perfectissimum_est_quod_homo_etiam_alios_regere_possit, sensus(de_bono_usu_potestatis), sensus(de_ipsa_potestate))).
solutio(st(i_ii, 2, 4), 3, nego(quod_opponitur_ei_quod_maxime_est_fugiendum_in_eo_consistit_beatitudo)).

st_cite(omnia_appetunt_assimilari_deo_tanquam_ultimo_fini, 'Omnia enim appetunt assimilari Deo, tanquam ultimo fini et primo principio', 'For all things desire to become like to God, as to their last end and first beginning').
st_cite(homines_qui_in_potestatibus_sunt_maxime_videntur_esse_deo_conformes, 'Sed homines qui in potestatibus sunt, propter similitudinem potestatis, maxime videntur esse Deo conformes, unde et in Scriptura dii vocantur', 'But men who are in power, seem, on account of the similarity of power, to be most like to God: hence also in Scripture they are called "gods"').
st_cite(beatitudo_est_bonum_perfectum_quod_in_potestate, 'beatitudo est bonum perfectum ... Ergo beatitudo consistit in potestate', 'happiness is the perfect good ... Therefore happiness consists in power').
st_cite(perfectissimum_est_quod_homo_etiam_alios_regere_possit, 'Sed perfectissimum est quod homo etiam alios regere possit, quod convenit his qui in potestatibus sunt constituti', 'But the highest perfection for man is to be able to rule others; which belongs to those who are in power').
st_cite(quod_opponitur_ei_quod_maxime_est_fugiendum_in_eo_consistit_beatitudo, 'beatitudo, cum sit maxime appetibilis, opponitur ei quod maxime est fugiendum', 'since happiness is supremely desirable, it is contrary to that which is before all to be shunned').
st_cite(homines_maxime_fugiunt_servitutem_cui_contraponitur_potestas, 'Sed homines maxime fugiunt servitutem, cui contraponitur potestas', 'But, more than aught else, men shun servitude, which is contrary to power').
st_cite(beatitudo_est_perfectum_bonum, 'beatitudo est perfectum bonum', 'Happiness is the perfect good').
st_cite(potestas_est_maxime_imperfecta, 'Sed potestas est maxime imperfecta. Ut enim dicit Boetius, III de Consol., potestas humana sollicitudinum morsus expellere, formidinum aculeos vitare nequit', 'But power is most imperfect. For as Boethius says ..., "the power of man cannot relieve the gnawings of care, nor can it avoid the thorny path of anxiety"').
st_cite(beatitudo_habet_rationem_ultimi_finis, 'Beatitudo autem habet rationem ultimi finis', 'whereas happiness has the nature of last end').
st_cite(potestas_habet_rationem_principii, 'Primo quidem, quia potestas habet rationem principii, ut patet in V Metaphys.', 'First because power has the nature of principle').
st_cite(beatitudo_est_proprium_et_perfectum_hominis_bonum, 'Beatitudo autem est proprium et perfectum hominis bonum', 'whereas happiness is man''s proper and perfect good').
st_cite(potestas_se_habet_ad_bonum_et_ad_malum, 'Secundo, quia potestas se habet ad bonum et ad malum', 'Secondly, because power has relation to good and evil').
st_cite(beatitudo_non_compatitur_secum_aliquod_malum, 'cum beatitudo sit summum hominis bonum, non compatitur secum aliquod malum', 'since happiness is man''s supreme good, it is incompatible with any evil').
st_cite(praedicta_possunt_inveniri_et_in_bonis_et_in_malis, 'Omnia autem praedicta possunt inveniri et in bonis et in malis', 'Now all the foregoing can be found both in good and in evil men').
st_cite(de_ratione_beatitudinis_est_quod_sit_per_se_sufficiens, 'cum de ratione beatitudinis sit quod sit per se sufficiens ... necesse est quod, beatitudine adepta, nullum bonum homini necessarium desit', 'since it is the nature of happiness to "satisfy of itself," ... having gained happiness, man cannot lack any needful good').
st_cite(adeptis_singulis_praemissorum_possunt_adhuc_multa_bona_deesse, 'Adeptis autem singulis praemissorum, possunt adhuc multa bona homini necessaria deesse, puta sapientia, sanitas corporis, et huiusmodi', 'But after acquiring any one of the foregoing, man may still lack many goods that are necessary to him; for instance, wisdom, bodily health, and such like').
st_cite(ex_beatitudine_non_potest_aliquod_malum_alicui_provenire, 'cum beatitudo sit bonum perfectum, ex beatitudine non potest aliquod malum alicui provenire', 'since happiness is the perfect good, no evil can accrue to anyone therefrom').
st_cite(divitiae_interdum_conservantur_in_malum_domini_sui, 'Quod non convenit praemissis, dicitur enim Eccle. V, quod divitiae interdum conservantur in malum domini sui; et simile patet in aliis tribus', 'This cannot be said of the foregoing: for it is written ... that "riches" are sometimes "kept to the hurt of the owner"; and the same may be said of the other three').
st_cite(ad_beatitudinem_homo_ordinatur_per_principia_interiora, 'ad beatitudinem homo ordinatur per principia interiora, cum ad ipsam naturaliter ordinetur', 'man is ordained to happiness through principles that are in him; since he is ordained thereto naturally').
st_cite(praemissa_bona_sunt_a_causis_exterioribus, 'Praemissa autem quatuor bona magis sunt a causis exterioribus, et ut plurimum a fortuna, unde et bona fortunae dicuntur', 'Now the four goods mentioned above are due rather to external causes, and in most cases to fortune; for which reason they are called goods of fortune').
st_cite(non_quasi_in_potestate_hominis_sit_summum_bonum, 'servitus est impedimentum boni usus potestatis, et ideo naturaliter homines eam fugiunt, et non quasi in potestate hominis sit summum bonum', 'Servitude is a hindrance to the good use of power: therefore is it that men naturally shun it; not because man''s supreme good consists in power').

%   ================================================================
%   a.5  Utrum beatitudo hominis consistat in bonis corporis.

conclusio(st(i_ii, 2, 5), prop(e, bona_corporis, in_quo_consistit_beatitudo)).

%   Obj 1: there are no riches above the health of the body; and
%   happiness consists in what is best.
ratio(st(i_ii, 2, 5), obj(1),
      [ in_eo_quod_est_optimum_consistit_beatitudo - prop(a, optimum, in_quo_consistit_beatitudo),
        non_est_census_supra_censum_salutis_corporis - prop(a, bona_corporis, optimum) ],
      prop(a, bona_corporis, in_quo_consistit_beatitudo)).
%   Obj 2: to be is better than to live; health of body is required for
%   man's being and living; and happiness is his supreme good.
ratio(st(i_ii, 2, 5), obj(2),
      [ esse_est_melius_quam_vivere_et_beatitudo_est_summum_bonum - prop(a, requisitum_ad_esse_et_vivere, in_quo_consistit_beatitudo),
        ad_esse_et_vivere_hominis_requiritur_salus_corporis - prop(a, bona_corporis, requisitum_ad_esse_et_vivere) ],
      prop(a, bona_corporis, in_quo_consistit_beatitudo)).
%   Obj 3: the last end is what all desire, as the first cause flows into
%   all; and being is what all desire most.
ratio(st(i_ii, 2, 5), obj(3),
      [ ipsum_esse_est_quod_maxime_desideratur_ab_omnibus - prop(a, pertinens_ad_esse_hominis, in_quo_consistit_beatitudo),
        salus_corporis_pertinet_ad_esse_hominis - prop(a, bona_corporis, pertinens_ad_esse_hominis) ],
      prop(a, bona_corporis, in_quo_consistit_beatitudo)).
%   Sed contra: by happiness man excels all other animals; and in bodily
%   goods many animals surpass him.
ratio(st(i_ii, 2, 5), sed_contra,
      [ secundum_beatitudinem_homo_excellit_omnia_alia_animalia - prop(a, in_quo_consistit_beatitudo, quo_homo_excellit_animalia),
        secundum_bona_corporis_a_multis_animalibus_superatur - prop(e, bona_corporis, quo_homo_excellit_animalia) ],
      prop(e, bona_corporis, in_quo_consistit_beatitudo)).
%   First: man is ordained to something as his end, so the last end of
%   his reason and will cannot be the preservation of his being.
ratio(st(i_ii, 2, 5), respondeo(1),
      [ ultimus_finis_rationis_et_voluntatis_non_est_conservatio_humani_esse - prop(e, pertinens_ad_conservationem_esse, in_quo_consistit_beatitudo),
        implicitum_bona_corporis_pertinent_ad_conservationem_humani_esse - prop(a, bona_corporis, pertinens_ad_conservationem_esse) ],
      prop(e, bona_corporis, in_quo_consistit_beatitudo)).
%   Second: the body is for the soul, as matter for form; so all goods of
%   the body are ordained to the goods of the soul as to their end.
ratio(st(i_ii, 2, 5), respondeo(2),
      [ implicitum_quod_ordinatur_ad_aliud_sicut_ad_finem_non_est_ultimus_finis - prop(e, ordinatum_ad_bona_animae, in_quo_consistit_beatitudo),
        omnia_bona_corporis_ordinantur_ad_bona_animae - prop(a, bona_corporis, ordinatum_ad_bona_animae) ],
      prop(e, bona_corporis, in_quo_consistit_beatitudo)).

%   Ad 1: the good of the body is rightly preferred to external goods,
%   as the good of the soul to all goods of the body.
solutio(st(i_ii, 2, 5), 1, distinguo(non_est_census_supra_censum_salutis_corporis, sensus(respectu_bonorum_exteriorum), sensus(simpliciter_etiam_respectu_bonorum_animae))).
%   Ad 2: being taken simply, with all perfection of being, surpasses
%   life; being as participated imperfectly is surpassed by being with an
%   added perfection.
solutio(st(i_ii, 2, 5), 2, distinguo(esse_est_melius_quam_vivere_et_beatitudo_est_summum_bonum, sensus(de_esse_simpliciter_accepto), sensus(de_esse_prout_participatur_in_hac_re))).
%   Ad 3: the argument proves that the last end is the first principle of
%   being, in which is all perfection of being.
solutio(st(i_ii, 2, 5), 3, distinguo(ipsum_esse_est_quod_maxime_desideratur_ab_omnibus, sensus(de_primo_principio_essendi), sensus(de_esse_participato_hominis))).

st_cite(in_eo_quod_est_optimum_consistit_beatitudo, 'Sed in eo quod est optimum, consistit beatitudo', 'But happiness consists in that which is best').
st_cite(non_est_census_supra_censum_salutis_corporis, 'Dicitur enim Eccli. XXX, non est census supra censum salutis corporis', 'For it is written ...: "There is no riches above the riches of the health of the body."').
st_cite(esse_est_melius_quam_vivere_et_beatitudo_est_summum_bonum, 'Dionysius dicit ... quod esse est melius quam vivere, et vivere melius quam alia quae consequuntur ... Cum ergo beatitudo sit summum bonum hominis, videtur quod salus corporis maxime pertineat ad beatitudinem', 'Dionysius says ..., that "to be" is better than "to live," and "to live" is better than all that follows ... Since, therefore, happiness is man''s supreme good, it seems that health of the body belongs more than anything else to happiness').
st_cite(ad_esse_et_vivere_hominis_requiritur_salus_corporis, 'Sed ad esse et vivere hominis requiritur salus corporis', 'But for man''s being and living, the health of the body is necessary').
st_cite(ipsum_esse_est_quod_maxime_desideratur_ab_omnibus, 'ita ultimus finis est quod ab omnibus desideratur. Sed ipsum esse est quod maxime desideratur ab omnibus', 'so the last end is that which attracts the desire of all. But being itself is that which is most desired by all').
st_cite(salus_corporis_pertinet_ad_esse_hominis, 'Ergo in his quae pertinent ad esse hominis, sicut est salus corporis, maxime consistit eius beatitudo', 'Therefore man''s happiness consists most of all in things pertaining to his being, such as the health of the body').
st_cite(secundum_beatitudinem_homo_excellit_omnia_alia_animalia, 'secundum beatitudinem homo excellit omnia alia animalia', 'Man surpasses all other animals in regard to happiness').
st_cite(secundum_bona_corporis_a_multis_animalibus_superatur, 'Sed secundum bona corporis, a multis animalibus superatur, sicut ab elephante in diuturnitate vitae, a leone in fortitudine, a cervo in cursu', 'But in bodily goods he is surpassed by many animals; for instance, by the elephant in longevity, by the lion in strength, by the stag in fleetness').
st_cite(ultimus_finis_rationis_et_voluntatis_non_est_conservatio_humani_esse, 'Manifestum est autem quod homo ordinatur ad aliquid sicut ad finem, non enim homo est summum bonum. Unde impossibile est quod ultimus finis rationis et voluntatis humanae sit conservatio humani esse', 'Now it is evident that man is ordained to something as his end: since man is not the supreme good. Therefore the last end of man''s reason and will cannot be the preservation of man''s being').
st_cite(implicitum_bona_corporis_pertinent_ad_conservationem_humani_esse, '(implicitum:) bona corporis pertinent ad conservationem humani esse', '(implicit:) the goods of the body pertain to the preservation of man''s being').
st_cite(implicitum_quod_ordinatur_ad_aliud_sicut_ad_finem_non_est_ultimus_finis, '(implicitum:) quod ordinatur ad aliud sicut ad finem, non est ultimus finis hominis', '(implicit:) what is ordained to another as to its end is not man''s last end').
st_cite(omnia_bona_corporis_ordinantur_ad_bona_animae, 'ipsumque corpus est propter animam, sicut materia propter formam ... Unde omnia bona corporis ordinantur ad bona animae, sicut ad finem', 'and the very body is for the soul, as matter for its form ... Wherefore all goods of the body are ordained to the goods of the soul, as to their end').

%   ================================================================
%   a.6  Utrum beatitudo hominis consistat in voluptate.

conclusio(st(i_ii, 2, 6), prop(e, delectatio, in_quo_consistit_beatitudo)).
conclusio(st(i_ii, 2, 6), prop(e, voluptas_corporalis, in_quo_consistit_beatitudo)).

%   Obj 1: happiness is not desired for something else; and this most
%   befits delight, for it is absurd to ask why one wishes to be pleased.
ratio(st(i_ii, 2, 6), obj(1),
      [ beatitudo_non_appetitur_propter_aliud - prop(a, non_appetitum_propter_aliud, in_quo_consistit_beatitudo),
        ridiculum_est_quaerere_propter_quid_velit_delectari - prop(a, delectatio, non_appetitum_propter_aliud) ],
      prop(a, delectatio, in_quo_consistit_beatitudo)).
%   Obj 2: what most moves the appetite has the nature of last end; and
%   that is pleasure, which makes man despise other goods.
ratio(st(i_ii, 2, 6), obj(2),
      [ illud_videtur_habere_rationem_finis_ultimi_quod_maxime_movet_appetitum - prop(a, maxime_movens_appetitum, in_quo_consistit_beatitudo),
        delectatio_absorbet_hominis_voluntatem_et_rationem - prop(a, delectatio, maxime_movens_appetitum) ],
      prop(a, delectatio, in_quo_consistit_beatitudo)).
%   Obj 3: what all desire seems best; and all desire delight.
ratio(st(i_ii, 2, 6), obj(3),
      [ illud_quod_omnia_appetunt_videtur_esse_optimum - prop(a, quod_omnia_appetunt, in_quo_consistit_beatitudo),
        delectationem_omnia_appetunt - prop(a, delectatio, quod_omnia_appetunt) ],
      prop(a, delectatio, in_quo_consistit_beatitudo)).
%   Sed contra: Boethius: if pleasures could make men happy, the beasts
%   too would be called happy.
ratio(st(i_ii, 2, 6), sed_contra,
      [ si_voluptates_beatos_efficere_possent_pecudes_quoque_beatae_dicerentur - if(prop(a, voluptas_corporalis, in_quo_consistit_beatitudo), prop(a, pecudes, called_happy)),
        implicitum_pecudes_non_sunt_beatae - prop(e, pecudes, called_happy) ],
      prop(e, voluptas_corporalis, in_quo_consistit_beatitudo)).
%   Every delight is a proper accident following happiness or some part
%   of it; and what is a proper accident is not the essence.
ratio(st(i_ii, 2, 6), respondeo(1),
      [ aliud_est_quod_pertinet_ad_essentiam_aliud_proprium_accidens - prop(e, proprium_accidens_beatitudinis, in_quo_consistit_beatitudo),
        omnis_delectatio_est_proprium_accidens_quod_consequitur_beatitudinem - prop(a, delectatio, proprium_accidens_beatitudinis) ],
      prop(e, delectatio, in_quo_consistit_beatitudo)).
%   Bodily pleasure follows the good apprehended by sense; and good
%   pertaining to the body, apprehended by sense, cannot be man's perfect
%   good.
ratio(st(i_ii, 2, 6), respondeo(2),
      [ bonum_quod_apprehenditur_secundum_sensum_non_potest_esse_perfectum_hominis_bonum - prop(e, sequens_bonum_sensus, in_quo_consistit_beatitudo),
        voluptas_corporalis_sequitur_bonum_quod_apprehendit_sensus - prop(a, voluptas_corporalis, sequens_bonum_sensus) ],
      prop(e, voluptas_corporalis, in_quo_consistit_beatitudo)).

%   Ad 1: delight is desired for itself if "for" denotes the final
%   cause; if the formal or motive cause, it is desired for the good.
solutio(st(i_ii, 2, 6), 1, distinguo(ridiculum_est_quaerere_propter_quid_velit_delectari, sensus(si_propter_dicat_causam_finalem), sensus(si_propter_dicat_causam_formalem_vel_motivam))).
%   Ad 2: the vehemence of the desire comes from the operations of the
%   senses being more perceptible.
solutio(st(i_ii, 2, 6), 2, distinguo(delectatio_absorbet_hominis_voluntatem_et_rationem, sensus(quantum_ad_vehementiam_appetitus), sensus(quasi_delectatio_habeat_rationem_finis_ultimi))).
%   Ad 3: all desire delight as they desire good, but delight by reason
%   of the good, not conversely.
solutio(st(i_ii, 2, 6), 3, distinguo(illud_quod_omnia_appetunt_videtur_esse_optimum, sensus(de_bono_ratione_cuius_omnia_appetuntur), sensus(de_delectatione_quae_appetitur_ratione_boni))).

st_cite(beatitudo_non_appetitur_propter_aliud, 'Beatitudo enim, cum sit ultimus finis, non appetitur propter aliud, sed alia propter ipsam', 'For since happiness is the last end, it is not desired for something else, but other things for it').
st_cite(ridiculum_est_quaerere_propter_quid_velit_delectari, 'Sed hoc maxime convenit delectationi, ridiculum est enim ab aliquo quaerere propter quid velit delectari', 'But this answers to pleasure more than to anything else: "for it is absurd to ask anyone what is his motive in wishing to be pleased"').
st_cite(illud_videtur_habere_rationem_finis_ultimi_quod_maxime_movet_appetitum, 'Influentia autem finis attenditur secundum eius appetitum. Illud ergo videtur habere rationem finis ultimi, quod maxime movet appetitum', 'Now the causality of the end consists in its attracting the appetite. Therefore, seemingly that which moves most the appetite, answers to the notion of the last end').
st_cite(delectatio_absorbet_hominis_voluntatem_et_rationem, 'Hoc autem est voluptas, cuius signum est quod delectatio intantum absorbet hominis voluntatem et rationem, quod alia bona contemnere facit', 'Now this is pleasure: and a sign of this is that delight so far absorbs man''s will and reason, that it causes him to despise other goods').
st_cite(illud_quod_omnia_appetunt_videtur_esse_optimum, 'cum appetitus sit boni, illud quod omnia appetunt, videtur esse optimum', 'since desire is for good, it seems that what all desire is best').
st_cite(delectationem_omnia_appetunt, 'Sed delectationem omnia appetunt, et sapientes et insipientes, et etiam ratione carentia', 'But all desire delight; both wise and foolish, and even irrational creatures').
st_cite(si_voluptates_beatos_efficere_possent_pecudes_quoque_beatae_dicerentur, 'Quae si beatos efficere possent, nihil causae est quin pecudes quoque beatae esse dicantur', 'and if they can render a man happy, there is no reason why we should not say that the very beasts are happy too').
st_cite(implicitum_pecudes_non_sunt_beatae, '(implicitum:) pecudes non sunt beatae dicendae', '(implicit:) the beasts are not to be called happy').
st_cite(aliud_est_quod_pertinet_ad_essentiam_aliud_proprium_accidens, 'in unaquaque re aliud est quod pertinet ad essentiam eius, aliud est proprium accidens ipsius', 'in every thing, that which pertains to its essence is distinct from its proper accident').
st_cite(omnis_delectatio_est_proprium_accidens_quod_consequitur_beatitudinem, 'omnis delectatio est quoddam proprium accidens quod consequitur beatitudinem, vel aliquam beatitudinis partem', 'every delight is a proper accident resulting from happiness, or from some part of happiness').
st_cite(bonum_quod_apprehenditur_secundum_sensum_non_potest_esse_perfectum_hominis_bonum, 'Bonum autem quod pertinet ad corpus, quod apprehenditur secundum sensum, non potest esse perfectum hominis bonum', 'Now good pertaining to the body, and apprehended by sense, cannot be man''s perfect good').
st_cite(voluptas_corporalis_sequitur_bonum_quod_apprehendit_sensus, 'Voluptas autem corporalis non potest etiam modo praedicto sequi bonum perfectum. Nam sequitur bonum quod apprehendit sensus', 'But bodily pleasure cannot result from the perfect good even in that way. For it results from a good apprehended by sense').

%   ================================================================
%   a.7  Utrum beatitudo hominis consistat in aliquo bono animae.

%   As the thing which makes happy; happiness itself, the attainment of
%   that thing, is something of the soul.
conclusio(st(i_ii, 2, 7), prop(e, bonum_animae, in_quo_consistit_beatitudo)).
conclusio(st(i_ii, 2, 7), prop(a, beatitudo_hominis, aliquid_animae)).

%   Obj 1: man's good is threefold, external, of the body, of the soul;
%   and happiness is not in the first two.
ratio(st(i_ii, 2, 7), obj(1),
      [ bonum_hominis_per_tria_dividitur - if(prop(e, bonum_exterius_vel_corporis, in_quo_consistit_beatitudo), prop(i, bonum_animae, in_quo_consistit_beatitudo)),
        beatitudo_non_consistit_in_bonis_exterioribus_neque_in_bonis_corporis - prop(e, bonum_exterius_vel_corporis, in_quo_consistit_beatitudo) ],
      prop(i, bonum_animae, in_quo_consistit_beatitudo)).
%   Obj 2: man loves himself more than all other goods, and happiness is
%   loved above all; so it consists in some good of man himself, and
%   that, not of the body, is of the soul.
ratio(st(i_ii, 2, 7), obj(2),
      [ beatitudo_consistit_in_aliquo_bono_ipsius_hominis - prop(a, in_quo_consistit_beatitudo, bonum_ipsius_hominis),
        sed_non_in_bonis_corporis_ergo_in_bonis_animae - if(prop(a, in_quo_consistit_beatitudo, bonum_ipsius_hominis), prop(i, bonum_animae, in_quo_consistit_beatitudo)) ],
      prop(i, bonum_animae, in_quo_consistit_beatitudo)).
%   Obj 3: perfection belongs to the perfected, and happiness is a
%   perfection of man; not of his body; so of his soul.
ratio(st(i_ii, 2, 7), obj(3),
      [ beatitudo_est_quaedam_perfectio_hominis - prop(a, beatitudo_hominis, aliquid_hominis),
        beatitudo_est_aliquid_animae_et_ita_consistit_in_bonis_animae - if(prop(a, beatitudo_hominis, aliquid_hominis), prop(i, bonum_animae, in_quo_consistit_beatitudo)) ],
      prop(i, bonum_animae, in_quo_consistit_beatitudo)).
%   Sed contra: Augustine: what makes the happy life is to be loved for
%   its own sake; and whatever is in man is to be loved for God.
ratio(st(i_ii, 2, 7), sed_contra,
      [ id_in_quo_constituitur_beata_vita_propter_se_diligendum_est - prop(a, in_quo_consistit_beatitudo, diligendum_propter_se),
        quidquid_est_in_homine_est_diligendum_propter_deum - prop(e, bonum_animae, diligendum_propter_se) ],
      prop(e, bonum_animae, in_quo_consistit_beatitudo)).
%   The soul in itself is as existing in potentiality, and what is of
%   itself in potentiality cannot be the last end.
ratio(st(i_ii, 2, 7), respondeo(1),
      [ id_quod_est_secundum_se_in_potentia_existens_non_habet_rationem_ultimi_finis - prop(e, in_potentia_existens, in_quo_consistit_beatitudo),
        ipsa_anima_in_se_considerata_est_ut_in_potentia_existens - prop(a, anima_in_se_considerata, in_potentia_existens) ],
      prop(e, anima_in_se_considerata, in_quo_consistit_beatitudo)).
%   Nor anything of the soul: the last end is the perfect good filling an
%   appetite that is for the universal good, and every good inhering in
%   the soul is participated and so particularized.
ratio(st(i_ii, 2, 7), respondeo(2),
      [ bonum_quod_est_ultimus_finis_est_bonum_perfectum_complens_appetitum - prop(e, bonum_participatum, in_quo_consistit_beatitudo),
        quodlibet_bonum_inhaerens_ipsi_animae_est_bonum_participatum - prop(a, bonum_animae, bonum_participatum) ],
      prop(e, bonum_animae, in_quo_consistit_beatitudo)).
%   As to its attainment something of man belongs to the last end, since
%   man attains happiness through his soul.
ratio(st(i_ii, 2, 7), respondeo(3),
      [ beatitudo_est_aliquid_animae - prop(a, beatitudo_hominis, aliquid_animae) ],
      prop(a, beatitudo_hominis, aliquid_animae)).
%   Ad 1: as the division includes all goods man can desire, the good of
%   the soul is also the object, which is outside.
ratio(st(i_ii, 2, 7), ad(1),
      [ bonum_animae_dicitur_etiam_obiectum_quod_est_extrinsecum - prop(a, obiectum_extrinsecum, bonum_animae_late) ],
      prop(a, obiectum_extrinsecum, bonum_animae_late)).
%   Ad 2: happiness is loved as the good desired; a friend, and so a man
%   himself, as that for which good is desired: not the same love.
ratio(st(i_ii, 2, 7), ad(2),
      [ non_est_eadem_ratio_amoris_utrobique - prop(o, in_quo_consistit_beatitudo, bonum_ipsius_hominis) ],
      prop(o, in_quo_consistit_beatitudo, bonum_ipsius_hominis)).
%   Ad 3: happiness itself is a good inhering in the soul; but what makes
%   man happy is outside the soul.
ratio(st(i_ii, 2, 7), ad(3),
      [ beatitudo_ipsa_est_quoddam_animae_bonum_inhaerens - prop(a, beatitudo_hominis, aliquid_animae) ],
      prop(a, beatitudo_hominis, aliquid_animae)).

%   Ad 1: the good of the soul taken to include its object, which is
%   outside, may be called what happiness consists in; a good inhering
%   in the soul may not.
solutio(st(i_ii, 2, 7), 1, distinguo(bonum_hominis_per_tria_dividitur, sensus(de_bono_animae_prout_comprehendit_obiectum), sensus(de_bono_animae_inhaerente))).
solutio(st(i_ii, 2, 7), 2, nego(beatitudo_consistit_in_aliquo_bono_ipsius_hominis)).
%   Ad 3: happiness itself is something of the soul; what it consists in
%   is not.
solutio(st(i_ii, 2, 7), 3, distinguo(beatitudo_est_aliquid_animae_et_ita_consistit_in_bonis_animae, sensus(de_ipsa_beatitudine), sensus(de_eo_in_quo_beatitudo_consistit))).

st_cite(bonum_hominis_per_tria_dividitur, 'Beatitudo enim est quoddam hominis bonum. Hoc autem per tria dividitur, quae sunt bona exteriora, bona corporis, et bona animae', 'For happiness is man''s good. Now this is threefold: external goods, goods of the body, and goods of the soul').
st_cite(beatitudo_non_consistit_in_bonis_exterioribus_neque_in_bonis_corporis, 'Sed beatitudo non consistit in bonis exterioribus, neque in bonis corporis, sicut supra ostensum est', 'But happiness does not consist in external goods, nor in goods of the body').
st_cite(beatitudo_consistit_in_aliquo_bono_ipsius_hominis, 'unusquisque quodcumque bonum sibi appetit. Ergo seipsum amat magis quam omnia alia bona. Sed beatitudo est quod maxime amatur ... Ergo beatitudo consistit in aliquo bono ipsius hominis', 'whatever good a man desires, he desires it for himself. Therefore he loves himself more than all other goods. Now happiness is what is loved above all ... Therefore happiness consists in some good of man himself').
st_cite(sed_non_in_bonis_corporis_ergo_in_bonis_animae, 'Sed non in bonis corporis. Ergo in bonis animae', 'not, however, in goods of the body; therefore, in goods of the soul').
st_cite(beatitudo_est_quaedam_perfectio_hominis, 'perfectio est aliquid eius quod perficitur. Sed beatitudo est quaedam perfectio hominis. Ergo beatitudo est aliquid hominis', 'perfection is something belonging to that which is perfected. But happiness is a perfection of man. Therefore happiness is something belonging to man').
st_cite(beatitudo_est_aliquid_animae_et_ita_consistit_in_bonis_animae, 'Sed non est aliquid corporis, ut ostensum est. Ergo beatitudo est aliquid animae. Et ita consistit in bonis animae', 'But it is not something belonging to the body ... Therefore it is something belonging to the soul; and thus it consists in goods of the soul').
st_cite(id_in_quo_constituitur_beata_vita_propter_se_diligendum_est, 'sicut Augustinus dicit in libro de Doctr. Christ., id in quo constituitur beata vita, propter se diligendum est', 'As Augustine says ..., "that which constitutes the life of happiness is to be loved for its own sake."').
st_cite(quidquid_est_in_homine_est_diligendum_propter_deum, 'Sed homo non est propter seipsum diligendus, sed quidquid est in homine, est diligendum propter Deum', 'But man is not to be loved for his own sake, but whatever is in man is to be loved for God''s sake').
st_cite(id_quod_est_secundum_se_in_potentia_existens_non_habet_rationem_ultimi_finis, 'Cum autem potentia sit propter actum, sicut propter complementum, impossibile est quod id quod est secundum se in potentia existens, habeat rationem ultimi finis', 'Now since potentiality is for the sake of act as for its fulfilment, that which in itself is in potentiality cannot be the last end').
st_cite(ipsa_anima_in_se_considerata_est_ut_in_potentia_existens, 'Ipsa enim anima, in se considerata, est ut in potentia existens', 'Because the soul, considered in itself, is as something existing in potentiality').
st_cite(bonum_quod_est_ultimus_finis_est_bonum_perfectum_complens_appetitum, 'Bonum enim quod est ultimus finis, est bonum perfectum complens appetitum. Appetitus autem humanus, qui est voluntas, est boni universalis', 'For that good which is the last end, is the perfect good fulfilling the desire. Now man''s appetite, otherwise the will, is for the universal good').
st_cite(quodlibet_bonum_inhaerens_ipsi_animae_est_bonum_participatum, 'Quodlibet bonum autem inhaerens ipsi animae, est bonum participatum, et per consequens particulatum', 'And any good inherent to the soul is a participated good, and consequently a portioned good').
st_cite(beatitudo_est_aliquid_animae, 'Unde dicendum est quod beatitudo est aliquid animae; sed id in quo consistit beatitudo, est aliquid extra animam', 'Consequently we must say that happiness is something belonging to the soul; but that which constitutes happiness is something outside the soul').
st_cite(bonum_animae_dicitur_etiam_obiectum_quod_est_extrinsecum, 'secundum quod sub illa divisione comprehenduntur omnia bona quae homini sunt appetibilia, sic bonum animae dicitur non solum potentia aut habitus aut actus, sed etiam obiectum, quod est extrinsecum', 'Inasmuch as this division includes all goods that man can desire, thus the good of the soul is not only power, habit, or act, but also the object of these, which is something outside').
st_cite(non_est_eadem_ratio_amoris_utrobique, 'beatitudo maxime amatur tanquam bonum concupitum, amicus autem amatur tanquam id cui concupiscitur bonum; et sic etiam homo amat seipsum. Unde non est eadem ratio amoris utrobique', 'happiness is loved above all, as the good desired; whereas a friend is loved as that for which good is desired; and thus, too, man loves himself. Consequently it is not the same kind of love in both cases').
st_cite(beatitudo_ipsa_est_quoddam_animae_bonum_inhaerens, 'beatitudo ipsa, cum sit perfectio animae, est quoddam animae bonum inhaerens, sed id in quo beatitudo consistit, quod scilicet beatum facit, est aliquid extra animam', 'Happiness, itself, since it is a perfection of the soul, is an inherent good of the soul; but that which constitutes happiness, viz. which makes man happy, is something outside his soul').

%   ================================================================
%   a.8  Utrum beatitudo hominis consistat in aliquo bono creato.

conclusio(st(i_ii, 2, 8), prop(e, bonum_creatum, in_quo_consistit_beatitudo)).
conclusio(st(i_ii, 2, 8), prop(a, god, in_quo_consistit_beatitudo)).

%   Obj 1: Dionysius: the summit of a lower nature touches the base of
%   the higher; man's highest good is happiness; and the angel is above
%   man.
ratio(st(i_ii, 2, 8), obj(1),
      [ summum_inferioris_naturae_est_attingere_infimum_naturae_superioris - prop(a, infimum_naturae_superioris, in_quo_consistit_beatitudo),
        angelus_naturae_ordine_est_supra_hominem - prop(a, infimum_naturae_angelicae, infimum_naturae_superioris) ],
      prop(a, infimum_naturae_angelicae, in_quo_consistit_beatitudo)).
%   Obj 2: the last end of each thing is in its perfect, the part being
%   for the whole; and the universe is compared to man as perfect to
%   imperfect.
ratio(st(i_ii, 2, 8), obj(2),
      [ ultimus_finis_cuiuslibet_rei_est_in_suo_perfecto - prop(a, totum_ad_quod_homo_est_pars, in_quo_consistit_beatitudo),
        universitas_creaturarum_comparatur_ad_hominem_sicut_perfectum_ad_imperfectum - prop(a, universitas_creaturarum, totum_ad_quod_homo_est_pars) ],
      prop(a, universitas_creaturarum, in_quo_consistit_beatitudo)).
%   Obj 3: man is made happy by what lulls his natural desire, which
%   reaches no further than his capacity; and he is not capable of a good
%   beyond all creation.
ratio(st(i_ii, 2, 8), obj(3),
      [ naturale_desiderium_hominis_non_extenditur_ad_maius_bonum_quam_quod_capere_potest - prop(a, capabile_ab_homine, in_quo_consistit_beatitudo),
        homo_non_est_capax_boni_quod_excedit_limites_totius_creaturae - prop(a, capabile_ab_homine, bonum_creatum) ],
      prop(i, bonum_creatum, in_quo_consistit_beatitudo)).
%   Sed contra: Augustine: as the soul is the life of the body, so God is
%   man's life of happiness.
ratio(st(i_ii, 2, 8), sed_contra,
      [ beata_vita_hominis_deus_est - prop(a, god, in_quo_consistit_beatitudo) ],
      prop(a, god, in_quo_consistit_beatitudo)).
%   Naught lulls the will, whose object is the universal good, save the
%   universal good; and every creature has goodness by participation.
ratio(st(i_ii, 2, 8), respondeo(1),
      [ nihil_potest_quietare_voluntatem_hominis_nisi_bonum_universale - prop(e, bonum_participatum, in_quo_consistit_beatitudo),
        omnis_creatura_habet_bonitatem_participatam - prop(a, bonum_creatum, bonum_participatum) ],
      prop(e, bonum_creatum, in_quo_consistit_beatitudo)).
%   God alone can fill the will of man.
ratio(st(i_ii, 2, 8), respondeo(2),
      [ id_quod_voluntatem_implet_est_in_quo_beatitudo_consistit - prop(a, implens_voluntatem, in_quo_consistit_beatitudo),
        solus_deus_voluntatem_hominis_implere_potest - prop(a, god, implens_voluntatem) ],
      prop(a, god, in_quo_consistit_beatitudo)).
%   Ad 1: man does not rest in the base of the angelic nature as in his
%   last end, but reaches to the universal fount of good.
ratio(st(i_ii, 2, 8), ad(1),
      [ non_tamen_ibi_sistit_sicut_in_ultimo_fine - prop(e, infimum_naturae_angelicae, in_quo_consistit_beatitudo) ],
      prop(e, infimum_naturae_angelicae, in_quo_consistit_beatitudo)).
%   Ad 2: the universe is not the last end but is ordained to God.
ratio(st(i_ii, 2, 8), ad(2),
      [ bonum_universi_non_est_ultimus_finis_hominis - prop(e, universitas_creaturarum, in_quo_consistit_beatitudo) ],
      prop(e, universitas_creaturarum, in_quo_consistit_beatitudo)).

%   Ad 1: man's summit touches the base of the angelic nature by a kind
%   of likeness, but does not rest there as in its last end.
solutio(st(i_ii, 2, 8), 1, distinguo(summum_inferioris_naturae_est_attingere_infimum_naturae_superioris, sensus(per_quandam_similitudinem), sensus(sicut_in_ultimo_fine))).
%   Ad 2: the last end of a part is the whole, if the whole is the last
%   end; not if it is ordained to a further end.
solutio(st(i_ii, 2, 8), 2, distinguo(ultimus_finis_cuiuslibet_rei_est_in_suo_perfecto, sensus(si_totum_sit_ultimus_finis), sensus(si_totum_ordinetur_ad_finem_ulteriorem))).
%   Ad 3: created good is not less than the good man can hold as
%   something intrinsic; it is less than the good he can hold as object,
%   which is infinite.
solutio(st(i_ii, 2, 8), 3, distinguo(homo_non_est_capax_boni_quod_excedit_limites_totius_creaturae, sensus(ut_rei_intrinsecae_et_inhaerentis), sensus(ut_obiecti_quod_est_infinitum))).

st_cite(summum_inferioris_naturae_est_attingere_infimum_naturae_superioris, 'ex quo potest accipi quod summum inferioris naturae sit attingere infimum naturae superioris. Sed summum hominis bonum est beatitudo', 'from which we may gather that the summit of a lower nature touches the base of the higher nature. But man''s highest good is happiness').
st_cite(angelus_naturae_ordine_est_supra_hominem, 'Cum ergo Angelus naturae ordine sit supra hominem ... videtur quod beatitudo hominis consistat in hoc quod aliquo modo attingit ad Angelum', 'Since then the angel is above man in the order of nature ... it seems that man''s happiness consists in man somehow reaching the angel').
st_cite(ultimus_finis_cuiuslibet_rei_est_in_suo_perfecto, 'ultimus finis cuiuslibet rei est in suo perfecto, unde pars est propter totum, sicut propter finem', 'the last end of each thing is that which, in relation to it, is perfect: hence the part is for the whole, as for its end').
st_cite(universitas_creaturarum_comparatur_ad_hominem_sicut_perfectum_ad_imperfectum, 'Sed tota universitas creaturarum, quae dicitur maior mundus, comparatur ad hominem, qui in VIII Physic. dicitur minor mundus, sicut perfectum ad imperfectum', 'But the universe of creatures which is called the macrocosm, is compared to man who is called the microcosm ..., as perfect to imperfect').
st_cite(naturale_desiderium_hominis_non_extenditur_ad_maius_bonum_quam_quod_capere_potest, 'per hoc homo efficitur beatus, quod eius naturale desiderium quietat. Sed naturale desiderium hominis non extenditur ad maius bonum quam quod ipse capere potest', 'man is made happy by that which lulls his natural desire. But man''s natural desire does not reach out to a good surpassing his capacity').
st_cite(homo_non_est_capax_boni_quod_excedit_limites_totius_creaturae, 'Cum ergo homo non sit capax boni quod excedit limites totius creaturae, videtur quod per aliquod bonum creatum homo beatus fieri possit', 'Since then man''s capacity does not include that good which surpasses the limits of all creation, it seems that man can be made happy by some created good').
st_cite(beata_vita_hominis_deus_est, 'Augustinus dicit, XIX de Civ. Dei, ut vita carnis anima est, ita beata vita hominis Deus est', 'Augustine says ...: "As the soul is the life of the body, so God is man''s life of happiness').
st_cite(nihil_potest_quietare_voluntatem_hominis_nisi_bonum_universale, 'Ex quo patet quod nihil potest quietare voluntatem hominis, nisi bonum universale. Quod non invenitur in aliquo creato, sed solum in Deo', 'Hence it is evident that naught can lull man''s will, save the universal good. This is to be found, not in any creature, but in God alone').
st_cite(omnis_creatura_habet_bonitatem_participatam, 'quia omnis creatura habet bonitatem participatam', 'because every creature has goodness by participation').
st_cite(id_quod_voluntatem_implet_est_in_quo_beatitudo_consistit, 'Beatitudo enim est bonum perfectum, quod totaliter quietat appetitum, alioquin non esset ultimus finis, si adhuc restaret aliquid appetendum', 'For happiness is the perfect good, which lulls the appetite altogether; else it would not be the last end, if something yet remained to be desired').
st_cite(solus_deus_voluntatem_hominis_implere_potest, 'Unde solus Deus voluntatem hominis implere potest ... In solo igitur Deo beatitudo hominis consistit', 'Wherefore God alone can satisfy the will of man ... Therefore God alone constitutes man''s happiness').
st_cite(non_tamen_ibi_sistit_sicut_in_ultimo_fine, 'superius hominis attingit quidem infimum angelicae naturae per quandam similitudinem; non tamen ibi sistit sicut in ultimo fine, sed procedit usque ad ipsum universalem fontem boni', 'The summit of man does indeed touch the base of the angelic nature, by a kind of likeness; but man does not rest there as in his last end, but reaches out to the universal fount itself of good').
st_cite(bonum_universi_non_est_ultimus_finis_hominis, 'Universitas autem creaturarum ... non est ultimus finis, sed ordinatur in Deum sicut in ultimum finem. Unde bonum universi non est ultimus finis hominis, sed ipse Deus', 'Now the universe of creatures ... is not the last end, but is ordained to God, as to its last end. Therefore the last end of man is not the good of the universe, but God himself').
