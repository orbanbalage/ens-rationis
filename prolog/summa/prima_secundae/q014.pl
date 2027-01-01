/*  summa/prima_secundae/q014.pl -- I-II q.14, counsel.

    De consilio, quod electionem praecedit: counsel is an inquiry (a.1);
    it is not of the end as such, but of the means (a.2); it is of what
    is done by us or ordered to it (a.3); not of everything we do (a.4);
    it proceeds by analysis (a.5); and it is actually finite (a.6).
    Texts are in summa/data/prima_secundae/q014.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum consilium sit inquisitio.

conclusio(st(i_ii, 14, 1), prop(a, consilium, inquisitio)).

%   Obj 1: Damascene, counsel is an appetite; and to inquire does not
%   belong to the appetite.
ratio(st(i_ii, 14, 1), obj(1),
      [ damascenus_dicit_quod_consilium_est_appetitus - prop(a, consilium, actus_appetitus),
        ad_appetitum_non_pertinet_inquirere - prop(e, inquisitio, actus_appetitus) ],
      prop(e, consilium, inquisitio)).
%   Obj 2: to inquire belongs to the discursive intellect, not to God;
%   and counsel is ascribed to God.
ratio(st(i_ii, 14, 1), obj(2),
      [ inquirere_intellectus_discurrentis_est_et_sic_deo_non_convenit - prop(e, inquisitio, quod_deo_convenit),
        consilium_deo_attribuitur - prop(a, consilium, quod_deo_convenit) ],
      prop(e, consilium, inquisitio)).
%   Obj 3: inquiry is of doubtful things; and counsel is given of things
%   certainly good.
ratio(st(i_ii, 14, 1), obj(3),
      [ inquisitio_est_de_rebus_dubiis - prop(a, inquisitio, de_rebus_dubiis),
        consilium_datur_de_his_quae_sunt_certa_bona - prop(e, consilium, de_rebus_dubiis) ],
      prop(e, consilium, inquisitio)).
%   Sed contra: Gregory of Nyssa, every counsel is a question.
ratio(st(i_ii, 14, 1), sed_contra,
      [ omne_consilium_quaestio_est - prop(a, consilium, inquisitio) ],
      prop(a, consilium, inquisitio)).
%   In doubtful and uncertain things reason gives no judgment without a
%   preceding inquiry; this inquiry before the judgment on what is to be
%   chosen is called counsel.
ratio(st(i_ii, 14, 1), respondeo,
      [ haec_inquisitio_consilium_vocatur - prop(a, consilium, inquisitio_rationis_ante_iudicium_de_eligendis),
        in_rebus_dubiis_ratio_non_profert_iudicium_absque_inquisitione - prop(a, inquisitio_rationis_ante_iudicium_de_eligendis, inquisitio) ],
      prop(a, consilium, inquisitio)).

%   Ad 1: counsel, an act of reason, has something of the will, as its
%   matter and its motive; so Damascene calls it an inquiring appetite.
solutio(st(i_ii, 14, 1), 1, distinguo(damascenus_dicit_quod_consilium_est_appetitus, sensus(quantum_ad_aliquid_voluntatis_in_consilio), sensus(quantum_ad_substantiam_actus_consilii))).
%   Ad 2: counsel is ascribed to God as to the certainty of judgment,
%   not as to inquiry.
solutio(st(i_ii, 14, 1), 2, distinguo(consilium_deo_attribuitur, sensus(quantum_ad_certitudinem_sententiae_vel_iudicii), sensus(quantum_ad_inquisitionem_consilii))).
%   Ad 3: what is most certainly good to the wise and spiritual is not
%   certainly good to many.
solutio(st(i_ii, 14, 1), 3, distinguo(consilium_datur_de_his_quae_sunt_certa_bona, sensus(secundum_sententiam_sapientum_et_spiritualium), sensus(secundum_sententiam_plurium_vel_carnalium))).

st_cite(damascenus_dicit_quod_consilium_est_appetitus, 'Dicit enim Damascenus quod consilium est appetitus', 'For Damascene says (De Fide Orth. ii, 22) that counsel is "an act of the appetite."').
st_cite(ad_appetitum_non_pertinet_inquirere, 'Sed ad appetitum non pertinet inquirere', 'But inquiry is not an act of the appetite').
st_cite(inquirere_intellectus_discurrentis_est_et_sic_deo_non_convenit, 'Praeterea, inquirere intellectus discurrentis est; et sic Deo non convenit, cuius cognitio non est discursiva', 'Further, inquiry is a discursive act of the intellect: for which reason it is not found in God, Whose knowledge is not discursive').
st_cite(consilium_deo_attribuitur, 'Sed consilium Deo attribuitur, dicitur enim ad Ephes. I, quod operatur omnia secundum consilium voluntatis suae', 'But counsel is ascribed to God: for it is written (Eph. 1:11) that "He worketh all things according to the counsel of His will."').
st_cite(inquisitio_est_de_rebus_dubiis, 'Praeterea, inquisitio est de rebus dubiis', 'Further, inquiry is of doubtful matters').
st_cite(consilium_datur_de_his_quae_sunt_certa_bona, 'Sed consilium datur de his quae sunt certa bona', 'But counsel is given in matters that are certainly good').
st_cite(omne_consilium_quaestio_est, 'Sed contra est quod Gregorius Nyssenus dicit, omne quidem consilium quaestio est; non autem omnis quaestio consilium', 'Every counsel is an inquiry; but not every inquiry is a counsel').
st_cite(haec_inquisitio_consilium_vocatur, 'Et ideo necessaria est inquisitio rationis ante iudicium de eligendis, et haec inquisitio consilium vocatur', 'wherefore the reason must of necessity institute an inquiry before deciding on the objects of choice; and this inquiry is called counsel').
st_cite(in_rebus_dubiis_ratio_non_profert_iudicium_absque_inquisitione, 'In rebus autem dubiis et incertis ratio non profert iudicium absque inquisitione praecedente', 'Now in things doubtful and uncertain the reason does not pronounce judgment, without previous inquiry').

%   ================================================================
%   a.2  Utrum consilium sit de fine, an solum de his quae sunt ad
%   finem.

conclusio(st(i_ii, 14, 2), prop(e, finis_inquantum_est_finis, cadens_sub_consilio)).

%   Obj 1: whatever is doubtful can be inquired into; and there is
%   sometimes doubt about the end.
ratio(st(i_ii, 14, 2), obj(1),
      [ quaecumque_dubitationem_habent_de_his_potest_inquiri - prop(a, dubium, cadens_sub_consilio),
        contingit_esse_dubitationem_de_fine - prop(i, finis_inquantum_est_finis, dubium) ],
      prop(i, finis_inquantum_est_finis, cadens_sub_consilio)).
%   Obj 2: the matter of counsel is human operations; and some human
%   operations are ends.
ratio(st(i_ii, 14, 2), obj(2),
      [ materia_consilii_sunt_operationes_humanae - prop(a, operatio_humana, cadens_sub_consilio),
        quaedam_operationes_humanae_sunt_fines - prop(i, finis_inquantum_est_finis, operatio_humana) ],
      prop(i, finis_inquantum_est_finis, cadens_sub_consilio)).
%   Sed contra: Gregory of Nyssa, counsel is not of the end.
ratio(st(i_ii, 14, 2), sed_contra,
      [ non_de_fine_sed_de_his_quae_sunt_ad_finem_est_consilium - prop(e, finis_inquantum_est_finis, cadens_sub_consilio) ],
      prop(e, finis_inquantum_est_finis, cadens_sub_consilio)).
%   The end has the nature of a principle in practical matters; and a
%   principle does not fall under question, but is presupposed.
ratio(st(i_ii, 14, 2), respondeo,
      [ finis_in_operabilibus_habet_rationem_principii - prop(a, finis_inquantum_est_finis, principium_in_operabilibus),
        principium_non_cadit_sub_quaestione - prop(e, principium_in_operabilibus, cadens_sub_consilio) ],
      prop(e, finis_inquantum_est_finis, cadens_sub_consilio)).
%   Ad 1: what is taken as an end is already fixed; while it is doubtful
%   it is not taken as an end.
ratio(st(i_ii, 14, 2), ad(1),
      [ quandiu_habetur_ut_dubium_non_habetur_ut_finis - prop(e, finis_inquantum_est_finis, dubium) ],
      prop(e, finis_inquantum_est_finis, dubium)).
%   Ad 2: a human operation that is an end is not, as such, matter of
%   counsel.
ratio(st(i_ii, 14, 2), ad(2),
      [ si_aliqua_operatio_humana_sit_finis_de_ea_non_est_consilium - prop(e, operatio_humana_quae_est_finis, cadens_sub_consilio),
        implicitum_operatio_quae_est_finis_est_operatio_humana - prop(a, operatio_humana_quae_est_finis, operatio_humana) ],
      prop(o, operatio_humana, cadens_sub_consilio)).

%   Ad 1: there is no doubt about the end taken as end; if there is
%   counsel about it, it is about it as a means.
solutio(st(i_ii, 14, 2), 1, nego(contingit_esse_dubitationem_de_fine)).
%   Ad 2: there is counsel about operations as they are ordered to some
%   end.
solutio(st(i_ii, 14, 2), 2, distinguo(materia_consilii_sunt_operationes_humanae, sensus(inquantum_ordinantur_ad_aliquem_finem), sensus(inquantum_operatio_est_finis))).

st_cite(quaecumque_dubitationem_habent_de_his_potest_inquiri, 'Quaecumque enim dubitationem habent, de his potest inquiri', 'For whatever is doubtful, can be the subject of inquiry').
st_cite(contingit_esse_dubitationem_de_fine, 'Sed circa operabilia humana contingit esse dubitationem de fine, et non solum de his quae sunt ad finem', 'Now in things to be done by man there happens sometimes a doubt as to the end and not only as to the means').
st_cite(materia_consilii_sunt_operationes_humanae, 'Praeterea, materia consilii sunt operationes humanae', 'Further, the matter of counsel is human actions').
st_cite(quaedam_operationes_humanae_sunt_fines, 'Sed quaedam operationes humanae sunt fines, ut dicitur in I Ethic.', 'But some human actions are ends, as stated in Ethic. i, 1').
st_cite(non_de_fine_sed_de_his_quae_sunt_ad_finem_est_consilium, 'Sed contra est quod Gregorius Nyssenus dicit, quod non de fine, sed de his quae sunt ad finem, est consilium', 'Gregory of Nyssa ... says that "counsel is not of the end, but of the means."').
st_cite(finis_in_operabilibus_habet_rationem_principii, 'Respondeo dicendum quod finis in operabilibus habet rationem principii, eo quod rationes eorum quae sunt ad finem, ex fine sumuntur', 'The end is the principle in practical matters: because the reason of the means is to be found in the end').
st_cite(principium_non_cadit_sub_quaestione, 'Principium autem non cadit sub quaestione, sed principia oportet supponere in omni inquisitione', 'Now the principle cannot be called in question, but must be presupposed in every inquiry').
st_cite(quandiu_habetur_ut_dubium_non_habetur_ut_finis, 'Ad primum ergo dicendum quod id quod accipitur ut finis, est iam determinatum. Unde quandiu habetur ut dubium, non habetur ut finis', 'That which is looked upon as an end, is already fixed: consequently as long as there is any doubt about it, it is not looked upon as an end').
st_cite(si_aliqua_operatio_humana_sit_finis_de_ea_non_est_consilium, 'Unde si aliqua operatio humana sit finis, de ea, inquantum huiusmodi, non est consilium', 'Consequently if any human act be an end, it will not, as such, be the matter of counsel').
st_cite(implicitum_operatio_quae_est_finis_est_operatio_humana, '(implicitum:) operatio humana quae est finis, est operatio humana', '(implicit:) a human act that is an end is a human act').

%   ================================================================
%   a.3  Utrum consilium sit solum de his quae aguntur a nobis.

conclusio(st(i_ii, 14, 3), prop(a, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).

%   Obj 1: counsel implies a conference; and many can confer about
%   unchangeable things, as the natures of things.
ratio(st(i_ii, 14, 3), obj(1),
      [ consilium_collationem_quandam_importat - prop(a, collatum_inter_plures, cadens_sub_consilio),
        collatio_potest_fieri_de_naturis_rerum - prop(a, natura_rerum, collatum_inter_plures),
        implicitum_naturae_rerum_non_fiunt_a_nobis - prop(e, natura_rerum, pertinens_ad_ea_quae_a_nobis_aguntur) ],
      prop(o, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).
%   Obj 2: men seek counsel about what the law lays down, which they do
%   not make.
ratio(st(i_ii, 14, 3), obj(2),
      [ homines_consilium_quaerunt_de_his_quae_sunt_lege_statuta - prop(a, lege_statutum, cadens_sub_consilio),
        eorum_qui_quaerunt_consilium_non_est_leges_facere - prop(e, lege_statutum, pertinens_ad_ea_quae_a_nobis_aguntur) ],
      prop(o, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).
%   Obj 3: there is consultation about future events, which are not in
%   our power.
ratio(st(i_ii, 14, 3), obj(3),
      [ consultationes_fiunt_de_futuris_eventibus - prop(a, futurus_eventus, cadens_sub_consilio),
        futuri_eventus_non_sunt_in_potestate_nostra - prop(e, futurus_eventus, pertinens_ad_ea_quae_a_nobis_aguntur) ],
      prop(o, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).
%   Obj 4: if counsel were only of what we do, no one would take counsel
%   about what another is to do, which is false.
ratio(st(i_ii, 14, 3), obj(4),
      [ consiliamur_de_his_quae_sunt_per_alium_agenda - prop(a, per_alium_agendum, cadens_sub_consilio),
        implicitum_quod_per_alium_agitur_non_agitur_a_nobis - prop(e, per_alium_agendum, pertinens_ad_ea_quae_a_nobis_aguntur) ],
      prop(o, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).
%   Sed contra: Gregory of Nyssa, we take counsel of what is in us and
%   can be done by us.
ratio(st(i_ii, 14, 3), sed_contra,
      [ consiliamur_de_his_quae_sunt_in_nobis - prop(a, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur) ],
      prop(a, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).
%   The inquiry of counsel properly bears on contingent singulars, whose
%   knowledge is desired as useful for action; and such things belong to
%   what is done by us.
ratio(st(i_ii, 14, 3), respondeo,
      [ inquisitio_consilii_proprie_pertinet_ad_contingentia_singularia - prop(a, cadens_sub_consilio, singulare_contingens_utile_ad_operationem),
        appetitur_secundum_quod_est_utilis_ad_operationem - prop(a, singulare_contingens_utile_ad_operationem, pertinens_ad_ea_quae_a_nobis_aguntur) ],
      prop(a, cadens_sub_consilio, pertinens_ad_ea_quae_a_nobis_aguntur)).

%   Ad 1: counsel implies a conference about what is to be done, not any
%   conference.
solutio(st(i_ii, 14, 3), 1, distinguo(consilium_collationem_quandam_importat, sensus(de_collatione_de_rebus_agendis), sensus(de_qualibet_collatione))).
%   Ad 2: what the law lays down is not made by the seeker, yet it
%   directs his action.
solutio(st(i_ii, 14, 3), 2, distinguo(eorum_qui_quaerunt_consilium_non_est_leges_facere, sensus(quantum_ad_ipsam_legis_positionem), sensus(quantum_ad_directionem_operationis))).
%   Ad 3: counsel is also of what is ordered to our actions, and so of
%   future events as known.
solutio(st(i_ii, 14, 3), 3, distinguo(futuri_eventus_non_sunt_in_potestate_nostra, sensus(de_his_quae_a_nobis_aguntur), sensus(de_his_quae_ordinantur_ad_operationes))).
%   Ad 4: we take counsel about others' acts as they are in some way one
%   with us.
solutio(st(i_ii, 14, 3), 4, distinguo(implicitum_quod_per_alium_agitur_non_agitur_a_nobis, sensus(secundum_quod_sunt_aliorum), sensus(inquantum_sunt_quodammodo_unum_nobiscum))).

st_cite(consilium_collationem_quandam_importat, 'Consilium enim collationem quandam importat', 'For counsel implies some kind of conference').
st_cite(collatio_potest_fieri_de_naturis_rerum, 'Sed collatio inter multos potest fieri etiam de rebus immobilibus, quae non fiunt a nobis, puta de naturis rerum', 'But it is possible for many to confer about things that are not subject to movement, and are not the result of our actions, such as the nature of various things').
st_cite(implicitum_naturae_rerum_non_fiunt_a_nobis, '(implicitum:) naturae rerum immobilium non fiunt a nobis, nec ad ea quae a nobis aguntur ordinantur', '(implicit:) the natures of unchangeable things are not done by us, nor ordered to what we do').
st_cite(homines_consilium_quaerunt_de_his_quae_sunt_lege_statuta, 'Praeterea, homines interdum consilium quaerunt de his quae sunt lege statuta', 'Further, men sometimes seek counsel about things that are laid down by law').
st_cite(eorum_qui_quaerunt_consilium_non_est_leges_facere, 'Et tamen eorum qui quaerunt huiusmodi consilium, non est leges facere', 'And yet those who seek counsel thus, have nothing to do in making the laws').
st_cite(consultationes_fiunt_de_futuris_eventibus, 'Praeterea, dicuntur etiam quidam consultationes facere de futuris eventibus', 'Further, some are said to take consultation about future events').
st_cite(futuri_eventus_non_sunt_in_potestate_nostra, 'qui tamen non sunt in potestate nostra', 'which, however, are not in our power').
st_cite(nullus_consiliaretur_de_alienis_sed_hoc_falsum, 'nullus consiliaretur de his quae sunt per alium agenda. Sed hoc patet esse falsum', 'no would take counsel about what another does. But this is clearly untrue').
st_cite(implicitum_quod_per_alium_agitur_non_agitur_a_nobis, '(implicitum:) quod per alium agendum est, non agitur a nobis, nec ad ea quae a nobis aguntur ordinatur', '(implicit:) what is to be done by another is not done by us, nor ordered to what we do').
st_cite(consiliamur_de_his_quae_sunt_in_nobis, 'Sed contra est quod Gregorius Nyssenus dicit, consiliamur de his quae sunt in nobis, et per nos fieri possunt', 'We take counsel of things that are within our competency and that we are able to do').
st_cite(inquisitio_consilii_proprie_pertinet_ad_contingentia_singularia, 'Et ideo inquisitio consilii proprie pertinet ad contingentia singularia', 'Wherefore the inquiry of counsel is concerned, properly speaking, with contingent singulars').
st_cite(appetitur_secundum_quod_est_utilis_ad_operationem, 'sed appetitur secundum quod est utilis ad operationem, quia actiones sunt circa contingentia singularia. Et ideo dicendum est quod proprie consilium est circa ea quae aguntur a nobis', 'but it is desired as being useful towards action, because actions bear on things singular and contingent. Consequently, properly speaking, counsel is about things done by us').

%   ================================================================
%   a.4  Utrum consilium sit de omnibus quae per nos aguntur.

conclusio(st(i_ii, 14, 4), prop(o, id_quod_agimus, cadens_sub_consilio)).

%   Obj 1: choice is the desire of what is counselled; and choice is of
%   all we do.
ratio(st(i_ii, 14, 4), obj(1),
      [ electio_est_appetitus_praeconsiliati - prop(a, cadens_sub_electione, cadens_sub_consilio),
        electio_est_de_omnibus_quae_per_nos_aguntur - prop(a, id_quod_agimus, cadens_sub_electione) ],
      prop(a, id_quod_agimus, cadens_sub_consilio)).
%   Obj 2: counsel implies the inquiry of reason; and in all we do not
%   from passion we proceed from the inquiry of reason.
ratio(st(i_ii, 14, 4), obj(2),
      [ consilium_importat_inquisitionem_rationis - prop(a, quod_agitur_ex_inquisitione_rationis, cadens_sub_consilio),
        in_omnibus_procedimus_ex_inquisitione_rationis - prop(a, id_quod_agimus, quod_agitur_ex_inquisitione_rationis) ],
      prop(a, id_quod_agimus, cadens_sub_consilio)).
%   Obj 3: the Philosopher, counsel inquires by which of many means, or
%   how by one means, a thing is done; and whatever is done is done by
%   one means or by many.
ratio(st(i_ii, 14, 4), obj(3),
      [ si_per_plura_vel_per_unum_consilio_inquiritur - prop(a, quod_fit_per_unum_vel_per_multa, cadens_sub_consilio),
        omne_quod_fit_fit_per_unum_vel_per_multa - prop(a, id_quod_agimus, quod_fit_per_unum_vel_per_multa) ],
      prop(a, id_quod_agimus, cadens_sub_consilio)).
%   Sed contra: Gregory of Nyssa, there is no counsel of works done by
%   science or art; and these are things we do.
ratio(st(i_ii, 14, 4), sed_contra,
      [ de_operibus_secundum_artem_non_est_consilium - prop(e, quod_fit_secundum_disciplinam_vel_artem, cadens_sub_consilio),
        implicitum_opus_artis_est_quod_agimus - prop(a, quod_fit_secundum_disciplinam_vel_artem, id_quod_agimus) ],
      prop(o, id_quod_agimus, cadens_sub_consilio)).
%   We do not take counsel of small things, nor of things determined as
%   to how they should be done, though they are ordered to the end.
ratio(st(i_ii, 14, 4), respondeo,
      [ de_duobus_non_consiliamur - prop(e, parvum_vel_determinatum_qualiter_fieri_debet, cadens_sub_consilio),
        quamvis_ordinentur_ad_finem - prop(a, parvum_vel_determinatum_qualiter_fieri_debet, id_quod_agimus) ],
      prop(o, id_quod_agimus, cadens_sub_consilio)).

%   Ad 1: choice presupposes counsel by reason of its judgment; when the
%   judgment is evident without inquiry, no counsel is needed.
solutio(st(i_ii, 14, 4), 1, distinguo(electio_est_appetitus_praeconsiliati, sensus(quando_iudicium_non_est_manifestum_absque_inquisitione), sensus(quando_iudicium_est_manifestum_absque_inquisitione))).
%   Ad 2: in evident matters reason does not inquire, but judges at once.
solutio(st(i_ii, 14, 4), 2, distinguo(in_omnibus_procedimus_ex_inquisitione_rationis, sensus(in_rebus_non_manifestis), sensus(in_rebus_manifestis))).
%   Ad 3: when not only the thing but the way is fixed, there is no need
%   of counsel.
solutio(st(i_ii, 14, 4), 3, distinguo(si_per_plura_vel_per_unum_consilio_inquiritur, sensus(quando_modus_non_est_determinatus), sensus(quando_determinatur_non_solum_res_sed_modus))).

st_cite(electio_est_appetitus_praeconsiliati, 'Electio enim est appetitus praeconsiliati, ut dictum est', 'For choice is the "desire of what is counselled"').
st_cite(electio_est_de_omnibus_quae_per_nos_aguntur, 'Sed electio est de omnibus quae per nos aguntur', 'But choice is about all things that we do').
st_cite(consilium_importat_inquisitionem_rationis, 'Praeterea, consilium importat inquisitionem rationis', 'Further, counsel implies the reason''s inquiry').
st_cite(in_omnibus_procedimus_ex_inquisitione_rationis, 'Sed in omnibus quae non per impetum passionis agimus, procedimus ex inquisitione rationis', 'But, whenever we do not act through the impulse of passion, we act in virtue of the reason''s inquiry').
st_cite(si_per_plura_vel_per_unum_consilio_inquiritur, 'quod si per plura aliquid fieri potest, consilio inquiritur per quod facillime et optime fiat; si autem per unum, qualiter per illud fiat', 'if it appears that something can be done by more means than one, we take counsel by inquiring whereby it may be done most easily and best; but if it can be accomplished by one means, how it can be done by this').
st_cite(omne_quod_fit_fit_per_unum_vel_per_multa, 'Sed omne quod fit, fit per unum vel per multa', 'But whatever is done, is done by one means or by several').
st_cite(de_operibus_secundum_artem_non_est_consilium, 'quod de his quae secundum disciplinam vel artem sunt operibus, non est consilium', 'counsel has no place in things that are done according to science or art').
st_cite(implicitum_opus_artis_est_quod_agimus, '(implicitum:) opera quae secundum disciplinam vel artem sunt, per nos aguntur', '(implicit:) works done according to science or art are done by us').
st_cite(de_duobus_non_consiliamur, 'Et ideo de duobus non consiliamur ... scilicet de rebus parvis; et de his quae sunt determinata qualiter fieri debent', 'Consequently there are two things of which we do not take counsel ... namely, minute things, and those which have a fixed way of being done').
st_cite(quamvis_ordinentur_ad_finem, 'quamvis ordinentur ad finem', 'although they conduce to the end').

%   ================================================================
%   a.5  Utrum consilium procedat modo resolutorio.

conclusio(st(i_ii, 14, 5), prop(a, consilium, procedens_modo_resolutorio)).

%   Obj 1: counsel is of what we do; and our operations proceed by
%   synthesis, not by analysis.
ratio(st(i_ii, 14, 5), obj(1),
      [ consilium_est_de_his_quae_a_nobis_aguntur - prop(a, consilium, inquisitio_de_operationibus),
        operationes_nostrae_non_procedunt_modo_resolutorio - prop(e, inquisitio_de_operationibus, procedens_modo_resolutorio) ],
      prop(e, consilium, procedens_modo_resolutorio)).
%   Obj 2: counsel is an inquiry of reason; and reason proceeds from the
%   prior, so from past and present to future, which is not analysis.
ratio(st(i_ii, 14, 5), obj(2),
      [ consilium_est_inquisitio_rationis - prop(a, consilium, inquisitio_rationis),
        ratio_a_prioribus_incipit_quod_non_pertinet_ad_ordinem_resolutorium - prop(e, inquisitio_rationis, procedens_modo_resolutorio) ],
      prop(e, consilium, procedens_modo_resolutorio)).
%   Obj 3: counsel is only of what is possible to us; and whether a thing
%   is possible is weighed from what we can do, so the inquiry begins
%   from the present.
ratio(st(i_ii, 14, 5), obj(3),
      [ consilium_non_est_nisi_de_possibilibus - prop(a, consilium, inquisitio_de_possibilibus),
        an_sit_possibile_perpenditur_ex_eo_quod_possumus_facere - prop(e, inquisitio_de_possibilibus, procedens_modo_resolutorio) ],
      prop(e, consilium, procedens_modo_resolutorio)).
%   Sed contra: the Philosopher, he who takes counsel seems to inquire
%   and analyse.
ratio(st(i_ii, 14, 5), sed_contra,
      [ qui_consiliatur_videtur_quaerere_et_resolvere - prop(a, consilium, procedens_modo_resolutorio) ],
      prop(a, consilium, procedens_modo_resolutorio)).
%   The principle of counsel's inquiry is the end, prior in intention and
%   later in being; and an inquiry whose principle is prior in knowledge
%   and later in being is analytic.
ratio(st(i_ii, 14, 5), respondeo,
      [ principium_in_inquisitione_consilii_est_finis - prop(a, consilium, inquisitio_cuius_principium_est_prius_in_cognitione_posterius_in_esse),
        si_prius_in_cognitione_sit_posterius_in_esse_est_processus_resolutorius - prop(a, inquisitio_cuius_principium_est_prius_in_cognitione_posterius_in_esse, procedens_modo_resolutorio) ],
      prop(a, consilium, procedens_modo_resolutorio)).

%   Ad 1: the order of reasoning about actions is contrary to the order
%   of acting.
solutio(st(i_ii, 14, 5), 1, distinguo(operationes_nostrae_non_procedunt_modo_resolutorio, sensus(quantum_ad_ordinem_operandi), sensus(quantum_ad_ordinem_ratiocinandi_de_operationibus))).
%   Ad 2: reason begins with what is first according to reason, not
%   always with what is first in time.
solutio(st(i_ii, 14, 5), 2, distinguo(ratio_a_prioribus_incipit_quod_non_pertinet_ad_ordinem_resolutorium, sensus(si_incipiat_ab_eo_quod_est_prius_tempore), sensus(cum_incipit_ab_eo_quod_est_prius_secundum_rationem))).
%   Ad 3: we must first ask whether a thing leads to the end, before
%   asking whether it is possible.
solutio(st(i_ii, 14, 5), 3, distinguo(an_sit_possibile_perpenditur_ex_eo_quod_possumus_facere, sensus(si_prius_quaeratur_an_sit_possibile), sensus(cum_prius_quaeratur_an_conveniat_ad_ducendum_in_finem))).

st_cite(consilium_est_de_his_quae_a_nobis_aguntur, 'Consilium enim est de his quae a nobis aguntur', 'For counsel is about things that we do').
st_cite(operationes_nostrae_non_procedunt_modo_resolutorio, 'Sed operationes nostrae non procedunt modo resolutorio, sed magis modo compositivo, scilicet de simplicibus ad composita', 'But the process of our actions is not one of analysis, but rather one of synthesis, viz. from the simple to the composite').
st_cite(consilium_est_inquisitio_rationis, 'Praeterea, consilium est inquisitio rationis', 'Further, counsel is an inquiry of the reason').
st_cite(ratio_a_prioribus_incipit_quod_non_pertinet_ad_ordinem_resolutorium, 'Sed ratio a prioribus incipit, et ad posteriora devenit ... in consiliando videtur esse procedendum a praesentibus et praeteritis in futura. Quod non pertinet ad ordinem resolutorium', 'But reason proceeds from things that precede to things that follow ... it seems that in taking counsel one should proceed from the past and present to the future: which is not an analytical process').
st_cite(consilium_non_est_nisi_de_possibilibus, 'Praeterea, consilium non est nisi de his quae sunt nobis possibilia', 'Further, counsel is only of such things as are possible to us').
st_cite(an_sit_possibile_perpenditur_ex_eo_quod_possumus_facere, 'Sed an sit nobis aliquid possibile, perpenditur ex eo quod possumus facere, vel non possumus facere, ut perveniamus in illud. Ergo in inquisitione consilii a praesentibus incipere oportet', 'But the question as to whether a certain thing is possible to us, depends on what we are able or unable to do, in order to gain such and such an end. Therefore the inquiry of counsel should begin from things present').
st_cite(qui_consiliatur_videtur_quaerere_et_resolvere, 'quod ille qui consiliatur, videtur quaerere et resolvere', 'he who takes counsel seems to inquire and analyze').
st_cite(principium_in_inquisitione_consilii_est_finis, 'Principium autem in inquisitione consilii est finis, qui quidem est prior in intentione, posterior tamen in esse', 'Now the principle in the inquiry of counsel is the end, which precedes indeed in intention, but comes afterwards into execution').
st_cite(si_prius_in_cognitione_sit_posterius_in_esse_est_processus_resolutorius, 'Si autem id quod est prius in cognitione, sit posterius in esse, est processus resolutorius', 'But if that which precedes in knowledge is later in the order of being, the process is one of analysis').

%   ================================================================
%   a.6  Utrum inquisitio consilii sit infinita.

conclusio(st(i_ii, 14, 6), prop(a, consilium, finitum_in_actu)).

%   Obj 1: counsel is an inquiry about particulars; and singulars are
%   infinite.
ratio(st(i_ii, 14, 6), obj(1),
      [ consilium_est_inquisitio_de_particularibus - prop(a, consilium, inquisitio_de_particularibus),
        singularia_sunt_infinita - prop(e, inquisitio_de_particularibus, finitum_in_actu) ],
      prop(e, consilium, finitum_in_actu)).
%   Obj 2: counsel also considers how obstacles are removed; and every
%   human action can be hindered, and every obstacle removed.
ratio(st(i_ii, 14, 6), obj(2),
      [ sub_inquisitione_consilii_cadit_quomodo_impedimenta_tollantur - prop(a, consilium, inquisitio_de_impedimentis_tollendis),
        quaelibet_humana_actio_potest_impediri - prop(e, inquisitio_de_impedimentis_tollendis, finitum_in_actu) ],
      prop(e, consilium, finitum_in_actu)).
%   Obj 3: demonstrative inquiry ends in self-evident, wholly certain
%   principles; and such certainty is not found in contingent singulars.
ratio(st(i_ii, 14, 6), obj(3),
      [ implicitum_consilium_est_de_singularibus_contingentibus - prop(a, consilium, inquisitio_de_singularibus_contingentibus),
        talis_certitudo_non_potest_inveniri_in_singularibus_contingentibus - prop(e, inquisitio_de_singularibus_contingentibus, finitum_in_actu) ],
      prop(e, consilium, finitum_in_actu)).
%   Sed contra: the infinite cannot be passed through; so if counsel were
%   infinite, no one would begin to take counsel, which is clearly false.
ratio(st(i_ii, 14, 6), sed_contra,
      [ si_inquisitio_consilii_sit_infinita_nullus_consiliari_inciperet - if(prop(e, consilium, finitum_in_actu), prop(a, consilium, quod_nullus_consiliari_inciperet)),
        sed_quod_nullus_consiliari_inciperet_patet_esse_falsum - prop(e, consilium, quod_nullus_consiliari_inciperet) ],
      prop(a, consilium, finitum_in_actu)).
%   The inquiry of counsel has its principle taken for granted (the end,
%   and what sense or science gives) and its term in what is at once in
%   our power; such an inquiry is actually finite.
ratio(st(i_ii, 14, 6), respondeo,
      [ terminus_inquisitionis_est_id_quod_statim_est_in_potestate_nostra - prop(a, consilium, inquisitio_cuius_principium_supponitur_et_terminus_est_in_potestate),
        implicitum_inquisitio_cum_principio_et_termino_est_finita_in_actu - prop(a, inquisitio_cuius_principium_supponitur_et_terminus_est_in_potestate, finitum_in_actu) ],
      prop(a, consilium, finitum_in_actu)).

%   Ad 1: singulars are infinite only potentially, not actually.
solutio(st(i_ii, 14, 6), 1, distinguo(singularia_sunt_infinita, sensus(infinita_in_potentia), sensus(infinita_in_actu))).
%   Ad 2: the hindrance is not always at hand.
solutio(st(i_ii, 14, 6), 2, distinguo(quaelibet_humana_actio_potest_impediri, sensus(si_impedimentum_semper_esset_paratum), sensus(cum_impedimentum_non_semper_sit_paratum))).
%   Ad 3: in contingent singulars something can be taken as certain, not
%   simply, but for the time being, as it is taken in the work.
solutio(st(i_ii, 14, 6), 3, distinguo(talis_certitudo_non_potest_inveniri_in_singularibus_contingentibus, sensus(certitudo_simpliciter), sensus(certitudo_ut_nunc))).

st_cite(consilium_est_inquisitio_de_particularibus, 'Consilium enim est inquisitio de particularibus, in quibus est operatio', 'For counsel is an inquiry about the particular things with which action is concerned').
st_cite(singularia_sunt_infinita, 'Sed singularia sunt infinita', 'But singulars are infinite').
st_cite(sub_inquisitione_consilii_cadit_quomodo_impedimenta_tollantur, 'Praeterea, sub inquisitione consilii cadit considerare non solum quid agendum sit, sed etiam quomodo impedimenta tollantur', 'Further, the inquiry of counsel has to consider not only what is to be done, but how to avoid obstacles').
st_cite(quaelibet_humana_actio_potest_impediri, 'Sed quaelibet humana actio potest impediri, et impedimentum tolli potest per aliquam rationem humanam', 'But every human action can be hindered, and an obstacle can be removed by some human reason').
st_cite(implicitum_consilium_est_de_singularibus_contingentibus, '(implicitum:) inquisitio consilii est de singularibus contingentibus', '(implicit:) the inquiry of counsel is about contingent singulars').
st_cite(talis_certitudo_non_potest_inveniri_in_singularibus_contingentibus, 'inquisitio scientiae demonstrativae non procedit in infinitum, quia est devenire in aliqua principia per se nota, quae omnimodam certitudinem habent. Sed talis certitudo non potest inveniri in singularibus contingentibus', 'the inquiry of demonstrative science does not go on indefinitely, because one can come to principles that are self-evident, which are absolutely certain. But such like certainty is not to be had in contingent singulars').
st_cite(si_inquisitio_consilii_sit_infinita_nullus_consiliari_inciperet, 'Sed infinitum impossibile est transire. Si igitur inquisitio consilii sit infinita, nullus consiliari inciperet', 'But it is impossible to pass through the infinite. If therefore the inquiry of counsel is infinite, no one would begin to take counsel').
st_cite(sed_quod_nullus_consiliari_inciperet_patet_esse_falsum, 'nullus consiliari inciperet. Quod patet esse falsum', 'no one would begin to take counsel. Which is clearly untrue').
st_cite(terminus_inquisitionis_est_id_quod_statim_est_in_potestate_nostra, 'Et de istis non inquirit consiliator. Terminus autem inquisitionis est id quod statim est in potestate nostra ut faciamus', 'Of such things counsel makes no inquiry. But the term of inquiry is that which we are able to do at once').
st_cite(implicitum_inquisitio_cum_principio_et_termino_est_finita_in_actu, '(implicitum:) inquisitio cuius principium supponitur, et cuius terminus statim est in potestate nostra, est finita in actu', '(implicit:) an inquiry whose principle is taken for granted and whose term is at once in our power is actually finite').
