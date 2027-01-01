/*  summa/prima_secundae/q011.pl -- I-II q.11, enjoyment.

    De fruitione: enjoyment is an act of the appetitive power, not of an
    apprehensive one (a.1); it belongs to rational nature perfectly, to
    brute animals imperfectly, to things lacking knowledge not at all
    (a.2); properly it is of the last end only (a.3); perfect enjoyment
    is of the end possessed in reality, imperfect also of the end
    possessed in intention only (a.4).
    Texts are in summa/data/prima_secundae/q011.pl.
*/

:- encoding(utf8).

%   ================================================================
%   a.1  Utrum frui sit actus appetitivae potentiae.

conclusio(st(i_ii, 11, 1), prop(a, fruitio, actus_potentiae_appetitivae)).
conclusio(st(i_ii, 11, 1), prop(e, potentia_apprehensiva, potentia_fruens)).

%   Obj 1: to enjoy is to take fruit; the fruit of human life,
%   happiness, the intellect takes.
ratio(st(i_ii, 11, 1), obj(1),
      [ frui_nihil_aliud_esse_videtur_quam_fructum_capere - prop(a, fruitio, captio_fructus_humanae_vitae),
        fructum_humanae_vitae_capit_intellectus - prop(e, captio_fructus_humanae_vitae, actus_potentiae_appetitivae) ],
      prop(e, fruitio, actus_potentiae_appetitivae)).
%   Obj 2: every power, as sight and hearing, has its own end, which is
%   its fruit; so every power enjoys.
ratio(st(i_ii, 11, 1), obj(2),
      [ quaelibet_potentia_habet_proprium_finem_qui_est_eius_fructus - prop(a, potentia_apprehensiva, potentia_habens_proprium_fructum),
        implicitum_potentia_quae_habet_proprium_fructum_eo_fruitur - if(prop(a, potentia_apprehensiva, potentia_habens_proprium_fructum), prop(a, potentia_apprehensiva, potentia_fruens)) ],
      prop(a, potentia_apprehensiva, potentia_fruens)).
%   Obj 3: enjoyment implies delight; delight belongs to sense or to the
%   intellect.
ratio(st(i_ii, 11, 1), obj(3),
      [ fruitio_delectationem_quandam_importat - prop(a, fruitio, delectatio_quaelibet),
        delectatio_sensibilis_pertinet_ad_sensum_intellectualis_ad_intellectum - prop(e, delectatio_quaelibet, actus_potentiae_appetitivae) ],
      prop(e, fruitio, actus_potentiae_appetitivae)).
%   Sed contra: Augustine, to enjoy is to cleave with love to a thing for
%   its own sake; and love belongs to the appetitive power.
ratio(st(i_ii, 11, 1), sed_contra,
      [ frui_est_amore_inhaerere_alicui_rei_propter_seipsam - prop(a, fruitio, inhaesio_amoris_rei_propter_seipsam),
        amor_pertinet_ad_appetitivam_potentiam - prop(a, inhaesio_amoris_rei_propter_seipsam, actus_potentiae_appetitivae) ],
      prop(a, fruitio, actus_potentiae_appetitivae)).
%   Enjoyment, named from sensible fruit, is the love or delight in the
%   last thing looked for, the end; and the end and the good is the
%   object of the appetitive power.
ratio(st(i_ii, 11, 1), respondeo(1),
      [ fruitio_pertinere_videtur_ad_amorem_vel_delectationem_de_ultimo_expectato - prop(a, fruitio, amor_vel_delectatio_de_ultimo_expectato),
        finis_autem_et_bonum_est_obiectum_appetitivae_potentiae - prop(a, amor_vel_delectatio_de_ultimo_expectato, actus_potentiae_appetitivae) ],
      prop(a, fruitio, actus_potentiae_appetitivae)).
%   So the power that enjoys is the one whose object is the end and the
%   good; and the end and the good, as such, are the object of the will,
%   not of an apprehensive power.
ratio(st(i_ii, 11, 1), respondeo(2),
      [ implicitum_potentia_fruens_est_cuius_obiectum_est_finis_et_bonum - prop(a, potentia_fruens, potentia_cuius_obiectum_est_finis_et_bonum),
        visio_inquantum_est_bonum_et_finis_est_voluntatis_obiectum - prop(e, potentia_apprehensiva, potentia_cuius_obiectum_est_finis_et_bonum) ],
      prop(e, potentia_apprehensiva, potentia_fruens)).
%   Ad 2: the end of every other power, as a good, belongs to the
%   appetitive, which attains the end when any of the others does.
ratio(st(i_ii, 11, 1), ad(2),
      [ perfectio_et_finis_cuiuslibet_potentiae_inquantum_est_bonum_pertinet_ad_appetitivam - prop(a, potentia_habens_proprium_fructum, potentia_cuius_obiectum_est_finis_et_bonum) ],
      prop(a, potentia_habens_proprium_fructum, potentia_cuius_obiectum_est_finis_et_bonum)).

%   Ad 1: one and the same thing may belong to diverse powers under
%   diverse aspects: the vision of God, as vision, is an act of the
%   intellect; as good and end, the object of the will, which enjoys it.
solutio(st(i_ii, 11, 1), 1, distinguo(fructum_humanae_vitae_capit_intellectus, sensus(inquantum_est_visio), sensus(inquantum_est_bonum_et_finis))).
%   Ad 2: the power attains its own end, but the end, as a good, is
%   enjoyed by the appetitive power.
solutio(st(i_ii, 11, 1), 2, nego(implicitum_potentia_quae_habet_proprium_fructum_eo_fruitur)).
%   Ad 3: in delight there is the perception of what is suitable, which
%   belongs to the apprehensive power, and the complacency in it, which
%   belongs to the appetitive, where the notion of delight is completed.
solutio(st(i_ii, 11, 1), 3, distinguo(delectatio_sensibilis_pertinet_ad_sensum_intellectualis_ad_intellectum, sensus(quantum_ad_perceptionem_convenientis), sensus(quantum_ad_complacentiam_convenientis))).

st_cite(frui_nihil_aliud_esse_videtur_quam_fructum_capere, 'Frui enim nihil aliud esse videtur quam fructum capere', 'For to enjoy seems nothing else than to receive the fruit').
st_cite(fructum_humanae_vitae_capit_intellectus, 'Sed fructum humanae vitae, qui est beatitudo, capit intellectus, in cuius actu beatitudo consistit', 'But it is the intellect, in whose act Happiness consists ... that receives the fruit of human life, which is Happiness').
st_cite(quaelibet_potentia_habet_proprium_finem_qui_est_eius_fructus, 'Praeterea, quaelibet potentia habet proprium finem, qui est eius perfectio, sicut visus finis est cognoscere visibile, auditus percipere sonos, et sic de aliis. Sed finis rei est fructus eius', 'Further, each power has its proper end, which is its perfection: thus the end of sight is to know the visible; of the hearing, to perceive sounds; and so forth. But the end of a thing is its fruit').
st_cite(implicitum_potentia_quae_habet_proprium_fructum_eo_fruitur, '(implicitum:) si quaelibet potentia habet proprium fructum, frui est potentiae cuiuslibet', '(implicit:) if each power has its own fruit, to enjoy belongs to any power').
st_cite(fruitio_delectationem_quandam_importat, 'Praeterea, fruitio delectationem quandam importat', 'Further, enjoyment implies a certain delight').
st_cite(delectatio_sensibilis_pertinet_ad_sensum_intellectualis_ad_intellectum, 'Sed delectatio sensibilis pertinet ad sensum, qui delectatur in suo obiecto, et eadem ratione, delectatio intellectualis ad intellectum', 'But sensible delight belongs to sense, which delights in its object: and for the same reason, intellectual delight belongs to the intellect').
st_cite(frui_est_amore_inhaerere_alicui_rei_propter_seipsam, 'Sed contra est quod Augustinus dicit, I de Doctr. Christ., et in X de Trin., frui est amore inhaerere alicui rei propter seipsam', 'Augustine says (De Doctr. Christ. i, 4; and De Trin. x, 10,11): "To enjoy is to adhere lovingly to something for its own sake."').
st_cite(amor_pertinet_ad_appetitivam_potentiam, 'Sed amor pertinet ad appetitivam potentiam', 'But love belongs to the appetitive power').
st_cite(fruitio_pertinere_videtur_ad_amorem_vel_delectationem_de_ultimo_expectato, 'Unde fruitio pertinere videtur ad amorem vel delectationem quam aliquis habet de ultimo expectato, quod est finis', 'Hence fruition seems to have relation to love, or to the delight which one has in realizing the longed-for term, which is the end').
st_cite(finis_autem_et_bonum_est_obiectum_appetitivae_potentiae, 'Finis autem et bonum est obiectum appetitivae potentiae', 'Now the end and the good is the object of the appetitive power').
st_cite(implicitum_potentia_fruens_est_cuius_obiectum_est_finis_et_bonum, '(implicitum:) potentia fruens est potentia cuius obiectum est finis et bonum, cum fruitio sit de fine', '(implicit:) the power that enjoys is the power whose object is the end and the good, since enjoyment is of the end').
st_cite(visio_inquantum_est_bonum_et_finis_est_voluntatis_obiectum, 'Ipsa igitur visio Dei, inquantum est visio, est actus intellectus, inquantum autem est bonum et finis, est voluntatis obiectum', 'Accordingly the vision of God, as vision, is an act of the intellect, but as a good and an end, is the object of the will').
st_cite(perfectio_et_finis_cuiuslibet_potentiae_inquantum_est_bonum_pertinet_ad_appetitivam, 'Unde perfectio et finis cuiuslibet potentiae, inquantum est quoddam bonum, pertinet ad appetitivam', 'Hence the perfection and end of each power, in so far as it is a good, belongs to the appetitive power').

%   ================================================================
%   a.2  Utrum frui conveniat tantum rationali creaturae, an etiam
%   animalibus brutis.

conclusio(st(i_ii, 11, 2), prop(e, res_cognitione_carens, capax_fruitionis)).
conclusio(st(i_ii, 11, 2), prop(a, natura_rationalis, capax_fruitionis_perfectae)).
conclusio(st(i_ii, 11, 2), prop(a, animal_brutum, capax_fruitionis)).
conclusio(st(i_ii, 11, 2), prop(e, animal_brutum, capax_fruitionis_perfectae)).

%   Obj 1: Augustine, "it is we men who enjoy and use".
ratio(st(i_ii, 11, 2), obj(1),
      [ nos_homines_sumus_qui_fruimur_et_utimur - prop(a, capax_fruitionis, homo_in_genere),
        implicitum_nullum_animal_brutum_est_homo - prop(e, animal_brutum, homo_in_genere) ],
      prop(e, animal_brutum, capax_fruitionis)).
%   Obj 2: to enjoy is of the last end, which brutes cannot attain.
ratio(st(i_ii, 11, 2), obj(2),
      [ frui_est_ultimi_finis - prop(a, capax_fruitionis, potens_pertingere_ad_ultimum_finem),
        ad_ultimum_finem_non_possunt_pertingere_bruta_animalia - prop(e, animal_brutum, potens_pertingere_ad_ultimum_finem) ],
      prop(e, animal_brutum, capax_fruitionis)).
%   Obj 3: if to enjoy belonged to the sensitive appetite, by parity it
%   would belong to the natural, which does not delight; so not to the
%   sensitive, nor to brutes.
ratio(st(i_ii, 11, 2), obj(3),
      [ si_frui_pertinet_ad_appetitum_sensitivum_pari_ratione_ad_naturalem - if(prop(a, appetitus_sensitivus, capax_fruitionis), prop(a, appetitus_naturalis, capax_fruitionis)),
        quod_patet_esse_falsum_quia_eius_non_est_delectari - prop(e, appetitus_naturalis, capax_fruitionis),
        implicitum_si_appetitus_sensitivi_non_est_frui_non_convenit_brutis - if(prop(e, appetitus_sensitivus, capax_fruitionis), prop(e, animal_brutum, capax_fruitionis)) ],
      prop(e, animal_brutum, capax_fruitionis)).
%   Sed contra: Augustine, not absurdly are beasts thought to enjoy food
%   and bodily pleasure.
ratio(st(i_ii, 11, 2), sed_contra,
      [ frui_cibo_non_absurde_existimantur_et_bestiae - prop(a, animal_brutum, capax_fruitionis) ],
      prop(a, animal_brutum, capax_fruitionis)).
%   To enjoy is of the power that commands execution, the appetite; no
%   such power is in things lacking knowledge.
ratio(st(i_ii, 11, 2), respondeo(1),
      [ frui_est_actus_potentiae_imperantis_executionem - prop(a, capax_fruitionis, habens_potentiam_imperantem_executionem),
        potentia_ad_quam_pertineat_finis_per_modum_imperantis_non_invenitur_in_eis - prop(e, res_cognitione_carens, habens_potentiam_imperantem_executionem) ],
      prop(e, res_cognitione_carens, capax_fruitionis)).
%   Perfect knowledge of the end, of its universal aspect, is of the
%   rational nature alone; to which perfect enjoyment therefore belongs.
ratio(st(i_ii, 11, 2), respondeo(2),
      [ perfecta_cognitio_finis_est_solius_rationalis_naturae - prop(a, natura_rationalis, cognoscens_universalem_rationem_finis),
        implicitum_cui_est_perfecta_cognitio_finis_convenit_fruitio_perfecta - prop(a, cognoscens_universalem_rationem_finis, capax_fruitionis_perfectae) ],
      prop(a, natura_rationalis, capax_fruitionis_perfectae)).
%   Imperfect knowledge, of the end in the particular, is in brutes; and
%   enjoyment is found in those that have knowledge.
ratio(st(i_ii, 11, 2), respondeo(3),
      [ imperfecta_cognitio_finis_est_in_brutis_animalibus - prop(a, animal_brutum, cognoscens_finem_particulariter),
        implicitum_fruitio_invenitur_in_his_quae_cognitionem_finis_habent - prop(a, cognoscens_finem_particulariter, capax_fruitionis) ],
      prop(a, animal_brutum, capax_fruitionis)).
%   The appetitive powers of brutes do not command freely, but are moved
%   by natural instinct.
ratio(st(i_ii, 11, 2), respondeo(4),
      [ implicitum_fruitio_perfecta_est_eius_cuius_virtutes_appetitivae_imperant_libere - prop(a, capax_fruitionis_perfectae, habens_virtutem_appetitivam_libere_imperantem),
        quorum_virtutes_appetitivae_non_sunt_imperantes_libere - prop(e, animal_brutum, habens_virtutem_appetitivam_libere_imperantem) ],
      prop(e, animal_brutum, capax_fruitionis_perfectae)).
%   Ad 3: the sensitive appetite follows upon some knowledge, the natural
%   appetite does not.
ratio(st(i_ii, 11, 2), ad(3),
      [ appetitus_sensitivus_consequitur_aliquam_cognitionem - prop(a, appetitus_sensitivus, consequens_aliquam_cognitionem) ],
      prop(a, appetitus_sensitivus, consequens_aliquam_cognitionem)).

%   Ad 1: Augustine speaks of perfect enjoyment.
solutio(st(i_ii, 11, 2), 1, distinguo(nos_homines_sumus_qui_fruimur_et_utimur, sensus(de_fruitione_perfecta), sensus(de_fruitione_imperfecta))).
%   Ad 2: enjoyment need not be of the last end simply, but of what each
%   holds as his last end.
solutio(st(i_ii, 11, 2), 2, distinguo(frui_est_ultimi_finis, sensus(de_eo_quod_habetur_pro_ultimo_fine), sensus(de_ultimo_fine_simpliciter))).
%   Ad 3: the parity fails, since the sensitive appetite follows upon
%   knowledge and the natural does not.
solutio(st(i_ii, 11, 2), 3, nego(si_frui_pertinet_ad_appetitum_sensitivum_pari_ratione_ad_naturalem)).

st_cite(nos_homines_sumus_qui_fruimur_et_utimur, 'Dicit enim Augustinus, in I de Doct. Christ., quod nos homines sumus qui fruimur et utimur', 'For Augustine says (De Doctr. Christ. i, 22) that "it is given to us men to enjoy and to use"').
st_cite(implicitum_nullum_animal_brutum_est_homo, '(implicitum:) nullum animal brutum est homo', '(implicit:) no irrational animal is a man').
st_cite(frui_est_ultimi_finis, 'Praeterea, frui est ultimi finis', 'Further, to enjoy relates to the last end').
st_cite(ad_ultimum_finem_non_possunt_pertingere_bruta_animalia, 'Sed ad ultimum finem non possunt pertingere bruta animalia', 'But irrational animals cannot obtain the last end').
st_cite(si_frui_pertinet_ad_appetitum_sensitivum_pari_ratione_ad_naturalem, 'Si igitur frui pertinet ad appetitum sensitivum, videtur quod pari ratione possit ad naturalem pertinere', 'If, therefore, to enjoy belongs to the sensitive appetite, it seems that for the same reason it can belong to the natural appetite').
st_cite(quod_patet_esse_falsum_quia_eius_non_est_delectari, 'Quod patet esse falsum, quia eius non est delectari', 'But this is evidently false, since the latter cannot delight in anything').
st_cite(implicitum_si_appetitus_sensitivi_non_est_frui_non_convenit_brutis, '(implicitum:) si appetitus sensitivi non est frui, frui non convenit brutis animalibus', '(implicit:) if to enjoy does not belong to the sensitive appetite, it is not in irrational animals').
st_cite(frui_cibo_non_absurde_existimantur_et_bestiae, 'Sed contra est quod Augustinus dicit, in libro octoginta trium quaest., frui quidem cibo et qualibet corporali voluptate, non absurde existimantur et bestiae', 'Augustine says (Questions. 83, qu. 30): "It is not so absurd to suppose that even beasts enjoy their food and any bodily pleasure."').
st_cite(frui_est_actus_potentiae_imperantis_executionem, 'frui non est actus potentiae pervenientis ad finem sicut exequentis, sed potentiae imperantis executionem', 'to enjoy is not the act of the power that achieves the end as executor, but of the power that commands the achievement').
st_cite(potentia_ad_quam_pertineat_finis_per_modum_imperantis_non_invenitur_in_eis, 'Sed potentia ad quam pertineat finis per modum imperantis, non invenitur in eis', 'Yet the power of command in respect of the end is not in them').
st_cite(perfecta_cognitio_finis_est_solius_rationalis_naturae, 'Perfecta quidem, qua non solum cognoscitur id quod est finis et bonum, sed universalis ratio finis et boni, et talis cognitio est solius rationalis naturae', 'Perfect knowledge of the end is that whereby not only is that known which is the end and the good, but also the universal formality of the end and the good; and such knowledge belongs to the rational nature alone').
st_cite(implicitum_cui_est_perfecta_cognitio_finis_convenit_fruitio_perfecta, '(implicitum:) cui convenit perfecta cognitio finis, convenit fruitio secundum rationem perfectam', '(implicit:) to what has perfect knowledge of the end, enjoyment belongs in its perfect nature').
st_cite(imperfecta_cognitio_finis_est_in_brutis_animalibus, 'Imperfecta autem cognitio est qua cognoscitur particulariter finis et bonum, et talis cognitio est in brutis animalibus', 'On the other hand, imperfect knowledge is that by which the end and the good are known in the particular. Such knowledge is in irrational animals').
st_cite(implicitum_fruitio_invenitur_in_his_quae_cognitionem_finis_habent, '(implicitum:) fruitio invenitur in his quae cognitionem finis habent, etiam particularem', '(implicit:) enjoyment is found in those that have knowledge of the end, even in the particular').
st_cite(implicitum_fruitio_perfecta_est_eius_cuius_virtutes_appetitivae_imperant_libere, '(implicitum:) fruitio secundum rationem perfectam est eius cuius virtutes appetitivae libere imperant', '(implicit:) enjoyment in its perfect nature belongs to that whose appetitive powers command freely').
st_cite(quorum_virtutes_appetitivae_non_sunt_imperantes_libere, 'Quorum etiam virtutes appetitivae non sunt imperantes libere; sed secundum naturalem instinctum ad ea quae apprehenduntur, moventur', 'whose appetitive powers do not command with freedom, but are moved according to a natural instinct to whatever they apprehend').
st_cite(appetitus_sensitivus_consequitur_aliquam_cognitionem, 'appetitus sensitivus consequitur aliquam cognitionem, non autem appetitus naturalis', 'The sensitive appetite follows some knowledge; not so the natural appetite').

%   ================================================================
%   a.3  Utrum fruitio sit tantum ultimi finis.

conclusio(st(i_ii, 11, 3), prop(a, id_quo_aliquis_proprie_fruitur, ultimus_finis)).
conclusio(st(i_ii, 11, 3), prop(o, id_quo_aliquis_fruitur, id_quo_aliquis_proprie_fruitur)).

%   Obj 1: "Yea, brother, may I enjoy thee in the Lord"; and Paul had not
%   placed his last end in a man.
ratio(st(i_ii, 11, 3), obj(1),
      [ ita_frater_ego_te_fruar_in_domino - prop(a, philemon, id_quo_aliquis_fruitur),
        implicitum_quo_aliquis_fruitur_eo_proprie_fruitur - prop(a, id_quo_aliquis_fruitur, id_quo_aliquis_proprie_fruitur),
        paulus_non_posuerat_ultimum_suum_finem_in_homine - prop(e, philemon, ultimus_finis) ],
      prop(o, id_quo_aliquis_proprie_fruitur, ultimus_finis)).
%   Obj 2: fruit is what one enjoys; the fruits of the Spirit, charity,
%   joy, peace, are not the last end.
ratio(st(i_ii, 11, 3), obj(2),
      [ fructus_est_quo_aliquis_fruitur - prop(a, fructus_in_genere, id_quo_aliquis_proprie_fruitur),
        fructus_spiritus_est_caritas_gaudium_pax - prop(a, fructus_spiritus, fructus_in_genere),
        quae_non_habent_rationem_ultimi_finis - prop(e, fructus_spiritus, ultimus_finis) ],
      prop(o, id_quo_aliquis_proprie_fruitur, ultimus_finis)).
%   Obj 3: acts of the will reflect on themselves, so one enjoys one's
%   enjoyment; and enjoyment is not the last end, God alone is.
ratio(st(i_ii, 11, 3), obj(3),
      [ actus_voluntatis_supra_seipsos_reflectuntur_ergo_aliquis_fruitur_sua_fruitione - prop(a, fruitio, id_quo_aliquis_proprie_fruitur),
        fruitio_non_est_ultimus_finis_hominis_sed_solum_bonum_increatum - prop(e, fruitio, ultimus_finis) ],
      prop(o, id_quo_aliquis_proprie_fruitur, ultimus_finis)).
%   Sed contra: Augustine, one does not enjoy what one desires for
%   something else; only the last end is not desired for something else.
ratio(st(i_ii, 11, 3), sed_contra,
      [ non_fruitur_si_quis_id_propter_aliud_appetit - prop(a, id_quo_aliquis_proprie_fruitur, non_appetitum_propter_aliud),
        solum_ultimus_finis_est_qui_non_propter_aliud_appetitur - prop(a, non_appetitum_propter_aliud, ultimus_finis) ],
      prop(a, id_quo_aliquis_proprie_fruitur, ultimus_finis)).
%   We enjoy what the will, delighted, rests in; it rests simply only in
%   the last.
ratio(st(i_ii, 11, 3), respondeo(1),
      [ fruimur_cognitis_in_quibus_voluntas_delectata_conquiescit - prop(a, id_quo_aliquis_proprie_fruitur, in_quo_voluntas_simpliciter_quiescit),
        non_autem_quiescit_simpliciter_nisi_in_ultimo - prop(a, in_quo_voluntas_simpliciter_quiescit, ultimus_finis) ],
      prop(a, id_quo_aliquis_proprie_fruitur, ultimus_finis)).
%   What is delightful in itself, with preceding things referred to it,
%   can in some way be called fruit, but not properly.
ratio(st(i_ii, 11, 3), respondeo(2),
      [ quod_in_se_habet_delectationem_potest_aliquo_modo_dici_fructus - prop(a, delectabile_in_se_ad_quod_alia_referuntur, id_quo_aliquis_fruitur),
        sed_non_proprie_eo_dicimur_frui - prop(e, delectabile_in_se_ad_quod_alia_referuntur, id_quo_aliquis_proprie_fruitur) ],
      prop(o, id_quo_aliquis_fruitur, id_quo_aliquis_proprie_fruitur)).

%   Ad 1: "in the Lord": he placed his end in the Lord and enjoyed his
%   brother not as a term but as a means.
solutio(st(i_ii, 11, 3), 1, nego(implicitum_quo_aliquis_fruitur_eo_proprie_fruitur)).
%   Ad 2: the things the Apostle lists are called fruits as effects of
%   the Holy Ghost in us, not so that we enjoy them as the last end.
solutio(st(i_ii, 11, 3), 2, distinguo(fructus_spiritus_est_caritas_gaudium_pax, sensus(ut_effectus_spiritus_sancti_in_nobis), sensus(ut_ultimum_expectatum_et_delectans))).
%   Ad 3: God is the last end as the thing ultimately sought, enjoyment as
%   the attainment of it: not two ends, but one.
solutio(st(i_ii, 11, 3), 3, distinguo(fruitio_non_est_ultimus_finis_hominis_sed_solum_bonum_increatum, sensus(sicut_res_quae_ultimo_quaeritur), sensus(sicut_adeptio_ultimi_finis))).

st_cite(ita_frater_ego_te_fruar_in_domino, 'Dicit enim apostolus, ad Philem., ita, frater, ego te fruar in domino', 'For the Apostle says (Philem. 20): "Yea, brother, may I enjoy thee in the Lord"').
st_cite(implicitum_quo_aliquis_fruitur_eo_proprie_fruitur, '(implicitum:) quo aliquis fruitur, eo proprie fruitur', '(implicit:) what one enjoys, one enjoys properly').
st_cite(paulus_non_posuerat_ultimum_suum_finem_in_homine, 'Sed manifestum est quod Paulus non posuerat ultimum suum finem in homine', 'But it is evident that Paul had not placed his last end in a man').
st_cite(fructus_est_quo_aliquis_fruitur, 'Praeterea, fructus est quo aliquis fruitur', 'Further, what we enjoy is the fruit').
st_cite(fructus_spiritus_est_caritas_gaudium_pax, 'Sed apostolus dicit, ad Galat. V, fructus spiritus est caritas, gaudium, pax, et cetera huiusmodi', 'But the Apostle says (Gal. 5:22): "The fruit of the Spirit is charity, joy, peace," and other like things').
st_cite(quae_non_habent_rationem_ultimi_finis, 'quae non habent rationem ultimi finis', 'which are not in the nature of the last end').
st_cite(actus_voluntatis_supra_seipsos_reflectuntur_ergo_aliquis_fruitur_sua_fruitione, 'Praeterea, actus voluntatis supra seipsos reflectuntur, volo enim me velle, et amo me amare. Sed frui est actus voluntatis, voluntas enim est per quam fruimur, ut Augustinus dicit X de Trin. Ergo aliquis fruitur sua fruitione', 'Further, the acts of the will reflect on one another; for I will to will, and I love to love. But to enjoy is an act of the will: since "it is the will with which we enjoy," as Augustine says (De Trin. x, 10). Therefore a man enjoys his enjoyment').
st_cite(fruitio_non_est_ultimus_finis_hominis_sed_solum_bonum_increatum, 'Sed fruitio non est ultimus finis hominis, sed solum bonum increatum, quod est Deus', 'But the last end of man is not enjoyment, but the uncreated good alone, which is God').
st_cite(non_fruitur_si_quis_id_propter_aliud_appetit, 'Sed contra est quod Augustinus dicit, X de Trin., non fruitur si quis id quod in facultatem voluntatis assumit, propter aliud appetit', 'Augustine says (De Trin. x, 11): "A man does not enjoy that which he desires for the sake of something else."').
st_cite(solum_ultimus_finis_est_qui_non_propter_aliud_appetitur, 'Sed solum ultimus finis est qui non propter aliud appetitur', 'But the last end alone is that which man does not desire for the sake of something else').
st_cite(fruimur_cognitis_in_quibus_voluntas_delectata_conquiescit, 'Unde Augustinus, in X de Trin., dicit quod fruimur cognitis in quibus voluntas delectata conquiescit', 'Hence Augustine says (De Trin. x, 10) that "we enjoy what we know, when the delighted will is at rest therein."').
st_cite(non_autem_quiescit_simpliciter_nisi_in_ultimo, 'Non autem quiescit simpliciter nisi in ultimo', 'But its rest is not absolute save in the possession of the last end').
st_cite(quod_in_se_habet_delectationem_potest_aliquo_modo_dici_fructus, 'Quod autem in se habet quandam delectationem, ad quam quaedam praecedentia referuntur, potest quidem aliquo modo dici fructus', 'And that which has something delightful about it, to which a number of preceding things are referred, may indeed by called fruit in a certain manner').
st_cite(sed_non_proprie_eo_dicimur_frui, 'sed non proprie, et secundum completam rationem fructus, eo dicimur frui', 'but we cannot be said to enjoy it properly or as though it answered perfectly to the notion of fruit').

%   ================================================================
%   a.4  Utrum fruitio sit solum finis habiti.

conclusio(st(i_ii, 11, 4), prop(a, id_quo_aliquis_perfecte_fruitur, finis_realiter_habitus)).
conclusio(st(i_ii, 11, 4), prop(o, id_quo_aliquis_fruitur, finis_realiter_habitus)).

%   Obj 1: Augustine, to enjoy is to use with joy, no longer of hope but
%   of the thing; and while the end is not had, the joy is of hope.
ratio(st(i_ii, 11, 4), obj(1),
      [ frui_est_cum_gaudio_uti_non_adhuc_spei_sed_iam_rei - prop(a, id_quo_aliquis_fruitur, de_quo_est_gaudium_rei),
        quandiu_non_habetur_non_est_gaudium_rei_sed_spei - prop(a, de_quo_est_gaudium_rei, finis_realiter_habitus) ],
      prop(a, id_quo_aliquis_fruitur, finis_realiter_habitus)).
%   Obj 2: enjoyment is properly of the last end, which alone sets the
%   appetite at rest; and the appetite rests only in the end possessed.
ratio(st(i_ii, 11, 4), obj(2),
      [ fruitio_non_est_proprie_nisi_ultimi_finis_quia_solus_ultimus_finis_quietat_appetitum - prop(a, id_quo_aliquis_fruitur, quietans_appetitum),
        appetitus_non_quietatur_nisi_in_fine_iam_habito - prop(a, quietans_appetitum, finis_realiter_habitus) ],
      prop(a, id_quo_aliquis_fruitur, finis_realiter_habitus)).
%   Obj 3: to enjoy is to take the fruit; and the fruit is not taken till
%   the end is had.
ratio(st(i_ii, 11, 4), obj(3),
      [ frui_est_capere_fructum - prop(a, id_quo_aliquis_fruitur, fructus_captus),
        non_capitur_fructus_nisi_quando_iam_finis_habetur - prop(a, fructus_captus, finis_realiter_habitus) ],
      prop(a, id_quo_aliquis_fruitur, finis_realiter_habitus)).
%   Sed contra: to enjoy is to cleave with love to a thing for its own
%   sake; and this can be even of a thing not possessed.
ratio(st(i_ii, 11, 4), sed_contra,
      [ frui_est_amore_inhaerere_rei_propter_seipsam_ut_augustinus_dicit - prop(a, res_non_habita_amore_inhaesa, id_quo_aliquis_fruitur),
        hoc_potest_fieri_etiam_de_re_non_habita - prop(e, res_non_habita_amore_inhaesa, finis_realiter_habitus) ],
      prop(o, id_quo_aliquis_fruitur, finis_realiter_habitus)).
%   The end is possessed perfectly when in reality as well as in
%   intention; perfect enjoyment is of the end so possessed.
ratio(st(i_ii, 11, 4), respondeo(1),
      [ implicitum_fruitio_perfecta_est_finis_perfecte_habiti - prop(a, id_quo_aliquis_perfecte_fruitur, finis_perfecte_habitus),
        perfecte_quando_habetur_non_solum_in_intentione_sed_etiam_in_re - prop(a, finis_perfecte_habitus, finis_realiter_habitus) ],
      prop(a, id_quo_aliquis_perfecte_fruitur, finis_realiter_habitus)).
%   Imperfect enjoyment is of the end possessed in intention only, not
%   in reality.
ratio(st(i_ii, 11, 4), respondeo(2),
      [ imperfecta_est_etiam_finis_non_habiti_realiter_sed_in_intentione_tantum - prop(a, finis_in_intentione_tantum_habitus, id_quo_aliquis_fruitur),
        imperfecte_quando_habetur_in_intentione_tantum - prop(e, finis_in_intentione_tantum_habitus, finis_realiter_habitus) ],
      prop(o, id_quo_aliquis_fruitur, finis_realiter_habitus)).

%   Ad 1: Augustine speaks of perfect enjoyment.
solutio(st(i_ii, 11, 4), 1, distinguo(frui_est_cum_gaudio_uti_non_adhuc_spei_sed_iam_rei, sensus(de_fruitione_perfecta), sensus(de_fruitione_imperfecta))).
%   Ad 2: the will's rest is hindered on the side of the one desiring,
%   who has not yet attained the end: enjoyment of the last end not yet
%   possessed is proper, but imperfect.
solutio(st(i_ii, 11, 4), 2, distinguo(appetitus_non_quietatur_nisi_in_fine_iam_habito, sensus(de_quiete_perfecta_in_fine_habito), sensus(de_quiete_imperfecta_propter_modum_habendi))).
%   Ad 3: one takes or has the end not only in reality but also in
%   intention.
solutio(st(i_ii, 11, 4), 3, distinguo(non_capitur_fructus_nisi_quando_iam_finis_habetur, sensus(fructus_capitur_secundum_rem), sensus(fructus_capitur_secundum_intentionem))).

st_cite(frui_est_cum_gaudio_uti_non_adhuc_spei_sed_iam_rei, 'Dicit enim Augustinus, X de Trin., quod frui est cum gaudio uti, non adhuc spei, sed iam rei', 'For Augustine says (De Trin. x, 1) that "to enjoy is to use joyfully, with the joy, not of hope, but of possession."').
st_cite(quandiu_non_habetur_non_est_gaudium_rei_sed_spei, 'Sed quandiu non habetur, non est gaudium rei, sed spei', 'But so long as a thing is not had, there is joy, not of possession, but of hope').
st_cite(fruitio_non_est_proprie_nisi_ultimi_finis_quia_solus_ultimus_finis_quietat_appetitum, 'Praeterea, sicut dictum est, fruitio non est proprie nisi ultimi finis, quia solus ultimus finis quietat appetitum', 'Further ... enjoyment is not properly otherwise than of the last end: because this alone gives rest to the appetite').
st_cite(appetitus_non_quietatur_nisi_in_fine_iam_habito, 'Sed appetitus non quietatur nisi in fine iam habito', 'But the appetite has no rest save in the possession of the end').
st_cite(frui_est_capere_fructum, 'Praeterea, frui est capere fructum', 'Further, to enjoy is to lay hold of the fruit').
st_cite(non_capitur_fructus_nisi_quando_iam_finis_habetur, 'Sed non capitur fructus, nisi quando iam finis habetur', 'But one does not lay hold of the fruit until one is in possession of the end').
st_cite(frui_est_amore_inhaerere_rei_propter_seipsam_ut_augustinus_dicit, 'Sed contra, frui est amore inhaerere alicui rei propter seipsam, ut Augustinus dicit', '"to enjoy is to adhere lovingly to something for its own sake," as Augustine says (De Doctr. Christ. i, 4)').
st_cite(hoc_potest_fieri_etiam_de_re_non_habita, 'Sed hoc potest fieri etiam de re non habita', 'But this is possible, even in regard to a thing which is not in our possession').
st_cite(implicitum_fruitio_perfecta_est_finis_perfecte_habiti, '(implicitum:) fruitio perfecta est finis perfecte habiti', '(implicit:) perfect enjoyment is of the end perfectly possessed').
st_cite(perfecte_quando_habetur_non_solum_in_intentione_sed_etiam_in_re, 'Perfecte quidem, quando habetur non solum in intentione, sed etiam in re', 'Perfectly, when it is possessed not only in intention but also in reality').
st_cite(imperfecta_est_etiam_finis_non_habiti_realiter_sed_in_intentione_tantum, 'Sed imperfecta est etiam finis non habiti realiter, sed in intentione tantum', 'but imperfect enjoyment is also of the end possessed not really, but only in intention').
st_cite(imperfecte_quando_habetur_in_intentione_tantum, 'imperfecte autem, quando habetur in intentione tantum', 'imperfectly, when it is possessed in intention only').
