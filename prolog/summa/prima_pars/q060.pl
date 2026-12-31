/*  summa/prima_pars/q060.pl -- I q.60, De amore seu dilectione
    angelorum: the arguments of the five articles.

    There is natural love in the angels, since every nature has an
    inclination, which in an intellectual nature is in the will (a.1);
    and elective love too, the love of what is willed for the end (a.2).
    An angel loves itself with both, by natural appetite and by choice,
    in different respects (a.3); it loves another angel naturally as
    itself, inasmuch as they agree in nature (a.4); and by natural love
    it loves God more than itself, since by nature it belongs to God, the
    universal good, as the part to the whole (a.5).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Utrum in Angelis sit amor seu dilectio naturalis.

conclusio(st(i, 60, 1), prop(a, angel, having_natural_love)).

ratio(st(i, 60, 1), obj(1),
      [ amor_naturalis_contra_intellectualem - prop(e, having_intellectual_love, having_natural_love),
        amor_angeli_intellectualis - prop(a, angel, having_intellectual_love) ],
      prop(e, angel, having_natural_love)).
ratio(st(i, 60, 1), obj(2),
      [ amantia_amore_naturali_aguntur - prop(a, having_natural_love, acted_upon_rather_than_acting),
        angeli_non_aguntur_sed_agunt - prop(e, angel, acted_upon_rather_than_acting) ],
      prop(e, angel, having_natural_love)).
ratio(st(i, 60, 1), obj(3),
      [ dilectio_recta_aut_non_recta - prop(a, love_of_an_angel, pertaining_to_charity_or_to_iniquity),
        neutrum_pertinet_ad_naturam - prop(e, pertaining_to_charity_or_to_iniquity, natural),
        si_nulla_naturalis_ergo_non_in_angelis - if(prop(e, love_of_an_angel, natural), prop(e, angel, having_natural_love)) ],
      prop(e, angel, having_natural_love)).
ratio(st(i, 60, 1), sed_contra,
      [ dilectio_sequitur_cognitionem - if(prop(a, angel, having_natural_knowledge), prop(a, angel, having_natural_love)),
        in_angelis_cognitio_naturalis - prop(a, angel, having_natural_knowledge) ],
      prop(a, angel, having_natural_love)).
%   What belongs to nature is preserved in what has intellect; every
%   nature has an inclination, natural appetite or love, which in an
%   intellectual nature is in the will; the angel is an intellectual
%   nature.
ratio(st(i, 60, 1), respondeo,
      [ in_natura_intellectuali_secundum_voluntatem - prop(a, having_an_intellectual_nature, having_natural_love),
        angelus_natura_intellectualis - prop(a, angel, having_an_intellectual_nature) ],
      prop(a, angel, having_natural_love)).
%   Ad 3: as natural knowledge is always true, natural love is always
%   right; but the rectitude of natural love is other than that of
%   charity and virtue.
ratio(st(i, 60, 1), ad(3),
      [ alia_rectitudo_naturalis_dilectionis - prop(o, love_of_an_angel, pertaining_to_charity_or_to_iniquity) ],
      prop(o, love_of_an_angel, pertaining_to_charity_or_to_iniquity)).

%   Ad 1: intellectual love is divided against the love that is natural
%   only, of a nature that adds no sense or intellect.
solutio(st(i, 60, 1), 1, distinguo(amor_naturalis_contra_intellectualem, sensus(de_amore_qui_est_solum_naturalis), sensus(de_amore_naturali_in_natura_intellectuali))).
%   Ad 2: the angel is acted upon inasmuch as its natural inclination is
%   given it by the author of its nature, yet not so as not to act, since
%   it has free will.
solutio(st(i, 60, 1), 2, distinguo(angeli_non_aguntur_sed_agunt, sensus(sic_quod_non_agant), sensus(inquantum_inclinatio_naturalis_est_eis_indita_ab_auctore_naturae))).
%   Ad 3: natural love is not right with the rectitude of charity nor
%   wrong, but has its own rectitude; so the premiss is denied.
solutio(st(i, 60, 1), 3, nego(dilectio_recta_aut_non_recta)).

st_cite(amor_naturalis_contra_intellectualem, 'amor enim naturalis dividitur contra intellectualem; ut patet per Dionysium, IV cap. de Div. Nom.', 'for natural love is contradistinguished from intellectual love, as Dionysius states (Div. Nom. iv)').
st_cite(amor_angeli_intellectualis, 'sed amor Angeli est intellectualis; ergo non est naturalis', 'but an angel\'s love is intellectual; therefore it is not natural').
st_cite(amantia_amore_naturali_aguntur, 'ea quae amant amore naturali, magis aguntur quam agant, nihil enim habet dominium suae naturae', 'those who love with natural love are more acted upon than active in themselves; because nothing has control over its own nature').
st_cite(angeli_non_aguntur_sed_agunt, 'sed Angeli non aguntur, sed agunt; cum sint liberi arbitrii, ut ostensum est; ergo in Angelis non est amor seu dilectio naturalis', 'now the angels are not acted upon, but act of themselves; because they have free-will, as was shown above; consequently there is no natural love in them').
st_cite(dilectio_recta_aut_non_recta, 'omnis dilectio aut est recta, aut non recta; dilectio autem recta pertinet ad caritatem, dilectio autem non recta pertinet ad iniquitatem', 'every love is either ordinate or inordinate; now ordinate love belongs to charity; while inordinate love belongs to wickedness').
st_cite(neutrum_pertinet_ad_naturam, 'neutrum autem horum pertinet ad naturam, quia caritas est supra naturam, iniquitas autem est contra naturam', 'but neither of these belongs to nature; because charity is above nature, while wickedness is against nature').
st_cite(si_nulla_naturalis_ergo_non_in_angelis, 'ergo nulla dilectio naturalis est in Angelis', 'therefore there is no natural love in the angels').
st_cite(dilectio_sequitur_cognitionem, 'dilectio sequitur cognitionem, nihil enim amatur nisi cognitum, ut Augustinus dicit, X de Trin.; ... ergo et dilectio naturalis', 'love results from knowledge; for, nothing is loved except it be first known, as Augustine says (De Trin. x); ... therefore there is also natural love').
st_cite(in_angelis_cognitio_naturalis, 'sed in Angelis est cognitio naturalis', 'but there is natural knowledge in the angels').
st_cite(in_natura_intellectuali_secundum_voluntatem, 'est autem hoc commune omni naturae, ut habeat aliquam inclinationem, quae est appetitus naturalis vel amor; ... unde in natura intellectuali invenitur inclinatio naturalis secundum voluntatem', 'now it is common to every nature to have some inclination; and this is its natural appetite or love; ... consequently in the intellectual nature there is to be found a natural inclination coming from the will').
st_cite(angelus_natura_intellectualis, 'unde cum Angelus sit natura intellectualis, oportet quod in voluntate eius sit naturalis dilectio', 'therefore, since an angel is an intellectual nature, there must be a natural love in his will').
st_cite(alia_rectitudo_naturalis_dilectionis, 'sicut cognitio naturalis semper est vera ita dilectio naturalis semper est recta; ... alia tamen est rectitudo naturalis dilectionis, et alia est rectitudo caritatis et virtutis, quia una rectitudo est perfectiva alterius', 'as natural knowledge is always true, so is natural love well regulated; ... still the rectitude of natural love is different from the rectitude of charity and virtue, because the one rectitude perfects the other').

%   ================================================================
%   a.2  Utrum in Angelis sit dilectio electiva.

conclusio(st(i, 60, 2), prop(a, angel, having_elective_love)).

ratio(st(i, 60, 2), obj(1),
      [ dilectio_electiva_amor_rationalis - prop(a, having_elective_love, having_rational_love),
        rationalis_contra_intellectualem - prop(e, angel, having_rational_love) ],
      prop(e, angel, having_elective_love)).
ratio(st(i, 60, 2), obj(2),
      [ praeter_gratuitam_non_nisi_naturalis - if(prop(a, angel, having_only_natural_knowledge_besides_infused), prop(e, angel, having_elective_love)),
        in_angelis_non_nisi_cognitio_naturalis - prop(a, angel, having_only_natural_knowledge_besides_infused) ],
      prop(e, angel, having_elective_love)).
ratio(st(i, 60, 2), sed_contra,
      [ naturalibus_neque_meremur - if(prop(a, angel, meriting_or_demeriting_by_its_love), prop(a, angel, having_elective_love)),
        angeli_dilectione_merentur - prop(a, angel, meriting_or_demeriting_by_its_love) ],
      prop(a, angel, having_elective_love)).
%   The will tends naturally to its last end, and from this all other
%   willing is caused; the love of what is willed for the end is
%   elective; and it is no imperfection of the appetite to desire one
%   thing naturally as end and another by choice.
ratio(st(i, 60, 2), respondeo,
      [ invenitur_dilectio_et_naturalis_et_electiva - prop(a, angel, having_a_perfect_will_tending_to_the_end_and_to_what_is_for_the_end),
        dilectio_ab_hac_derivata_electiva - prop(a, having_a_perfect_will_tending_to_the_end_and_to_what_is_for_the_end, having_elective_love) ],
      prop(a, angel, having_elective_love)).
%   Ad 2 ("patet ex dictis"): the intellect's knowledge is by the things
%   known being in the knower, but the will's act by the order of the
%   one desiring to things, some good in themselves, some for another.
ratio(st(i, 60, 2), ad(2),
      [ actus_appetitivae_e_converso - prop(a, angel, having_elective_love_though_knowing_only_naturally) ],
      prop(a, angel, having_elective_love_though_knowing_only_naturally)).

%   Ad 1: love is called rational which follows ratiocinative knowledge;
%   not every choice follows the discursion of reason, only man's.
solutio(st(i, 60, 2), 1, distinguo(dilectio_electiva_amor_rationalis, sensus(de_electione_secundum_quod_est_hominis), sensus(de_electione_per_subitam_acceptionem_veritatis))).
solutio(st(i, 60, 2), 2, nego(praeter_gratuitam_non_nisi_naturalis)).

st_cite(dilectio_electiva_amor_rationalis, 'dilectio enim electiva videtur esse amor rationalis, cum electio sequatur consilium, quod in inquisitione consistit, ut dicitur in III Ethic.', 'for elective love appears to be rational love; since choice follows counsel, which lies in inquiry, as stated in Ethic. iii').
st_cite(rationalis_contra_intellectualem, 'sed rationalis amor dividitur contra intellectualem (qui est proprius Angelorum); ut dicitur IV cap. de Div. Nom.; ergo in Angelis non est dilectio electiva', 'now rational love is contrasted with intellectual, which is proper to angels, as is said (Div. Nom. iv); therefore there is no elective love in the angels').
st_cite(praeter_gratuitam_non_nisi_naturalis, 'sed dilectio sequitur cognitionem, ut dictum est; ergo in Angelis, praeter dilectionem gratuitam, non est nisi dilectio naturalis; non ergo electiva', 'but love follows knowledge, as has been already stated; consequently, in the angels, besides their gratuitous love, there is only natural love; and so there is no elective love in them').
st_cite(in_angelis_non_nisi_cognitio_naturalis, 'in Angelis non est nisi cognitio naturalis, praeter cognitionem infusam, quia non discurrunt de principiis ad acquirendum conclusiones', 'besides natural knowledge the angels have only infused knowledge: since they do not advance from principles in order to acquire conclusions').
st_cite(naturalibus_neque_meremur, 'naturalibus neque meremur neque demeremur; ... ergo in eis est aliqua dilectio electiva', 'we neither merit nor demerit by our natural acts; ... therefore there is elective love in them').
st_cite(angeli_dilectione_merentur, 'sed Angeli sua dilectione aliqua merentur, vel demerentur', 'but by their love the angels merit or demerit').
st_cite(invenitur_dilectio_et_naturalis_et_electiva, 'unde non est ex imperfectione appetentis, quod aliquid appetat naturaliter ut finem, et aliquid per electionem, ut ordinatur in finem; quia igitur natura intellectualis in Angelis perfecta est, invenitur in eis sola cognitio naturalis, non autem ratiocinativa, sed invenitur in eis dilectio et naturalis et electiva', 'hence it is not owing to any imperfection in the one desiring, that anything is sought for naturally as the end, and something else from choice as ordained to such end; since, then, the intellectual nature of the angels is perfect, only natural and not deductive knowledge is to be found in them, but there is to be found in them both natural and elective love').
st_cite(dilectio_ab_hac_derivata_electiva, 'dilectio igitur boni quod homo naturaliter vult sicut finem, est dilectio naturalis, dilectio autem ab hac derivata, quae est boni quod diligitur propter finem, est dilectio electiva', 'so then the love of a thing which a man naturally wills as an end is his natural love; but the love which comes of this, which is of something loved for the end\'s sake, is the love of choice').
st_cite(actus_appetitivae_e_converso, 'cognitio intellectus fit secundum quod res cognitae sunt in cognoscente; ... sed actus appetitivae virtutis est, e converso, secundum ordinem appetentis ad res; quarum quaedam sunt secundum se bona, ... quaedam vero habent rationem bonitatis ex ordine ad aliud', 'intellectual knowledge is brought about by the inward presence of the objects known within the knower; ... but the act of the appetitive faculty, on the contrary, comes of the order of the appetite towards things; some of which are good in themselves, ... while others have a relative goodness from their relation to something else').

%   ================================================================
%   a.3  Utrum Angelus diligat seipsum dilectione naturali et electiva.

conclusio(st(i, 60, 3), prop(a, angel, loving_itself_with_natural_love)).
conclusio(st(i, 60, 3), prop(a, angel, loving_itself_with_elective_love)).
conclusio(st(i, 60, 3), prop(a, angel, loving_itself)).

ratio(st(i, 60, 3), obj(1),
      [ idem_non_finis_et_ad_finem - if(prop(a, angel, loving_itself_with_natural_love), prop(e, angel, loving_itself_with_elective_love)),
        dilectio_naturalis_ipsius_finis - prop(a, angel, loving_itself_with_natural_love) ],
      prop(e, angel, loving_itself_with_elective_love)).
ratio(st(i, 60, 3), obj(2),
      [ amor_virtus_unitiva - prop(a, loving_itself_with_natural_love, uniting_diverse_things_into_one),
        unitio_diversorum - prop(e, angel, uniting_diverse_things_into_one) ],
      prop(e, angel, loving_itself_with_natural_love)).
ratio(st(i, 60, 3), obj(3),
      [ omnis_motus_in_alterum - prop(a, loving_itself_with_natural_love, tending_into_another),
        angelus_amans_se_non_in_alterum - prop(e, angel, tending_into_another) ],
      prop(e, angel, loving_itself_with_natural_love)).
ratio(st(i, 60, 3), sed_contra,
      [ amicabilia_ex_amicabilibus_ad_seipsum - prop(a, loving_another_with_friendship, loving_itself),
        angelus_amicabilis_ad_alterum - prop(a, angel, loving_another_with_friendship) ],
      prop(a, angel, loving_itself)).
%   The angel naturally desires its good and perfection, and this is to
%   love itself; so far as it desires some good for itself naturally, it
%   loves itself with natural love; so far as by choice, with elective.
ratio(st(i, 60, 3), respondeo,
      [ angelus_appetit_suum_bonum - prop(a, angel, naturally_desiring_its_own_good_and_perfection),
        naturaliter_diligit_seipsum - prop(a, naturally_desiring_its_own_good_and_perfection, loving_itself_with_natural_love) ],
      prop(a, angel, loving_itself_with_natural_love)).
ratio(st(i, 60, 3), respondeo(2),
      [ sibi_desiderat_bonum_per_electionem - prop(a, angel, desiring_some_good_for_itself_by_choice),
        amat_seipsum_dilectione_electiva - prop(a, desiring_some_good_for_itself_by_choice, loving_itself_with_elective_love) ],
      prop(a, angel, loving_itself_with_elective_love)).
ratio(st(i, 60, 3), respondeo(3),
      [ hoc_est_amare_seipsum - prop(a, naturally_desiring_its_own_good_and_perfection, loving_itself),
        angelus_et_homo_appetunt_suum_bonum - prop(a, angel, naturally_desiring_its_own_good_and_perfection) ],
      prop(a, angel, loving_itself)).
ratio(st(i, 60, 3), ad(1),
      [ non_secundum_idem_sed_secundum_diversa - prop(a, angel, loving_itself_with_natural_and_elective_love_in_different_respects) ],
      prop(a, angel, loving_itself_with_natural_and_elective_love_in_different_respects)).
%   Ad 3: love is a movement remaining in the lover, not necessarily
%   tending to another, but able to reflect upon the lover.
ratio(st(i, 60, 3), ad(3),
      [ amor_motus_manens_in_amante - prop(o, loving_itself_with_natural_love, tending_into_another) ],
      prop(o, loving_itself_with_natural_love, tending_into_another)).

solutio(st(i, 60, 3), 1, distinguo(idem_non_finis_et_ad_finem, sensus(secundum_idem), sensus(secundum_diversa))).
%   Ad 2: as to be one is more than to be united, love is more one
%   towards itself than towards the diverse things united to it;
%   Dionysius spoke of union to show love derived from self to others.
solutio(st(i, 60, 3), 2, distinguo(amor_virtus_unitiva, sensus(de_amore_ad_alia_qui_a_se_derivatur), sensus(de_amore_ad_seipsum_qui_magis_unus_est))).
solutio(st(i, 60, 3), 3, nego(omnis_motus_in_alterum)).

st_cite(idem_non_finis_et_ad_finem, 'dilectio enim naturalis est ipsius finis, sicut dictum est; dilectio autem electiva, eorum quae sunt ad finem; sed idem non potest esse finis et ad finem, respectu eiusdem; ergo non potest esse eiusdem dilectio naturalis et electiva', 'for natural love regards the end itself, as was observed above; while elective love regards the means to the end; but the same thing cannot be both the end and the means with regard to the same; therefore natural and elective love cannot have the same object').
st_cite(dilectio_naturalis_ipsius_finis, '(implicitum:) Angelus diligit seipsum dilectione naturali', '(implicit:) an angel loves himself with natural love').
st_cite(amor_virtus_unitiva, 'amor est virtus unitiva et concretiva, ut Dionysius dicit, IV cap. de Div. Nom.', 'as Dionysius observes (Div. Nom. iv): Love is a uniting and a binding power').
st_cite(unitio_diversorum, 'sed unitio et concretio est diversorum in unum reductorum; ergo non potest Angelus diligere seipsum', 'but uniting and binding imply various things brought together into one; therefore the angel cannot love himself').
st_cite(omnis_motus_in_alterum, 'dilectio est quidam motus; sed omnis motus in alterum tendit', 'love is a kind of movement; but every movement tends towards something else').
st_cite(angelus_amans_se_non_in_alterum, '(implicitum:) Angelus amans seipsum non tendit in alterum; ergo videtur quod Angelus non possit amare seipsum dilectione naturali, nec electiva', '(implicit:) an angel loving himself does not tend to something else; therefore it seems that an angel cannot love himself with either natural or elective love').
st_cite(amicabilia_ex_amicabilibus_ad_seipsum, 'philosophus dicit, IX Ethic., quod amicabilia quae sunt ad alterum, veniunt ex amicabilibus quae sunt ad seipsum', 'the Philosopher says (Ethic. ix): Love for others comes of love for oneself').
st_cite(angelus_amicabilis_ad_alterum, '(implicitum:) Angelus amat alterum amicabiliter', '(implicit:) an angel loves another with love of friendship').
st_cite(angelus_appetit_suum_bonum, 'manifestum est autem quod in rebus cognitione carentibus, unumquodque naturaliter appetit consequi id quod est sibi bonum; sicut ignis locum sursum; unde et Angelus et homo naturaliter appetunt suum bonum et suam perfectionem', 'now it is manifest that in things devoid of knowledge, everything naturally seeks to procure what is good for itself; as fire seeks to mount upwards; consequently both angel and man naturally seek their own good and perfection').
st_cite(naturaliter_diligit_seipsum, 'unde naturaliter tam Angelus quam homo diligit seipsum, inquantum aliquod bonum naturali appetitu sibi desiderat', 'hence both angel and man naturally love self, in so far as by natural appetite each desires what is good for self').
st_cite(sibi_desiderat_bonum_per_electionem, '(implicitum:) Angelus aliquod bonum per electionem sibi desiderat', '(implicit:) an angel desires some good for himself from choice').
st_cite(amat_seipsum_dilectione_electiva, 'inquantum vero sibi desiderat aliquod bonum per electionem, intantum amat seipsum dilectione electiva', 'on the other hand, each loves self with the love of choice, in so far as from choice he wishes for something which will benefit himself').
st_cite(hoc_est_amare_seipsum, 'et hoc est amare seipsum', 'and this is to love self').
st_cite(angelus_et_homo_appetunt_suum_bonum, 'unde et Angelus et homo naturaliter appetunt suum bonum et suam perfectionem; et hoc est amare seipsum', 'consequently both angel and man naturally seek their own good and perfection; and this is to love self').
st_cite(non_secundum_idem_sed_secundum_diversa, 'Angelus aut homo non diligit se dilectione naturali et electiva secundum idem; sed secundum diversa, ut dictum est', 'it is not under the same but under quite different aspects that an angel or a man loves self with natural and with elective love, as was observed above').
st_cite(amor_motus_manens_in_amante, 'sicut amor est actio manens in agente, ita est motus manens in amante, non autem tendens in aliquid aliud ex necessitate; sed potest reflecti super amantem, ut amet seipsum', 'as love is an action which remains within the agent, so also is it a movement which abides within the lover, but does not of necessity tend towards something else; yet it can be reflected back upon the lover so that he loves himself').

%   ================================================================
%   a.4  Utrum unus Angelus diligat alium naturali dilectione sicut
%        seipsum.

conclusio(st(i, 60, 4), prop(a, angel, loving_another_angel_naturally_as_itself)).

ratio(st(i, 60, 4), obj(1),
      [ dilectio_sequitur_cognitionem_alterius - if(prop(e, angel, knowing_another_angel_as_itself), prop(e, angel, loving_another_angel_naturally_as_itself)),
        non_cognoscit_alium_sicut_seipsum - prop(e, angel, knowing_another_angel_as_itself) ],
      prop(e, angel, loving_another_angel_naturally_as_itself)).
ratio(st(i, 60, 4), obj(2),
      [ dilectio_ad_alium_derivatur - prop(a, angel, loving_another_with_a_love_derived_from_its_self_love),
        causa_potior_causato - prop(e, loving_another_with_a_love_derived_from_its_self_love, loving_another_angel_naturally_as_itself) ],
      prop(e, angel, loving_another_angel_naturally_as_itself)).
ratio(st(i, 60, 4), obj(3),
      [ dilectio_naturalis_finis_irremovibilis - prop(a, loving_another_angel_naturally_as_itself, loving_it_as_an_end_with_a_love_that_cannot_be_removed),
        unus_angelus_non_finis_alterius - prop(e, angel, loving_it_as_an_end_with_a_love_that_cannot_be_removed) ],
      prop(e, angel, loving_another_angel_naturally_as_itself)).
ratio(st(i, 60, 4), sed_contra,
      [ omne_animal_diligit_sibi_simile - prop(a, animal, loving_its_like),
        quod_in_omnibus_naturale - if(prop(a, animal, loving_its_like), prop(a, angel, loving_another_angel_naturally_as_itself)) ],
      prop(a, angel, loving_another_angel_naturally_as_itself)).
%   Each thing naturally loves what is one with it by nature, as in
%   species; one angel agrees with another in nature.
ratio(st(i, 60, 4), respondeo,
      [ unus_angelus_convenit_cum_alio_in_natura - prop(a, angel, agreeing_in_nature_with_another_angel),
        diligit_quod_est_secum_unum_secundum_speciem - prop(a, agreeing_in_nature_with_another_angel, loving_another_angel_naturally_as_itself) ],
      prop(a, angel, loving_another_angel_naturally_as_itself)).
%   Ad 1: "as itself" taken on the side of the thing known: it knows the
%   other as itself, knowing the other to be as it knows itself to be.
ratio(st(i, 60, 4), ad(1),
      [ cognoscit_alium_esse_sicut_seipsum - prop(a, angel, knowing_another_angel_as_itself) ],
      prop(a, angel, knowing_another_angel_as_itself)).
%   Ad 3: nor can this natural love be removed even from the bad angels.
ratio(st(i, 60, 4), ad(3),
      [ nec_removeri_potest_ab_angelis_malis - prop(a, daemones, having_natural_love_towards_the_other_angels) ],
      prop(a, daemones, having_natural_love_towards_the_other_angels)).

%   The minor holds of "as itself" on the part of the knower (itself by
%   its essence, another not), not on the part of the thing known.
solutio(st(i, 60, 4), 1, distinguo(non_cognoscit_alium_sicut_seipsum, sensus(ex_parte_diligentis_et_cognoscentis), sensus(ex_parte_cogniti_et_dilecti))).
%   Ad 2: "as" designates not equality but likeness: it naturally loves
%   more what is one in number than what is one in species.
solutio(st(i, 60, 4), 2, distinguo(causa_potior_causato, sensus(si_sicut_designet_aequalitatem), sensus(cum_sicut_designet_similitudinem))).
%   Ad 3: natural love is of the end not as that to which one wills
%   good, but as the good one wills to oneself and so to another, as one
%   with oneself.
solutio(st(i, 60, 4), 3, distinguo(dilectio_naturalis_finis_irremovibilis, sensus(tanquam_bonum_quod_quis_vult_sibi_et_per_consequens_alii), sensus(tanquam_cui_aliquis_velit_bonum))).

st_cite(dilectio_sequitur_cognitionem_alterius, 'dilectio enim sequitur cognitionem; ... ergo videtur quod unus Angelus non diligat alium sicut seipsum', 'for love follows knowledge; ... therefore it seems that one angel does not love another as himself').
st_cite(non_cognoscit_alium_sicut_seipsum, 'sed unus Angelus non cognoscit alium sicut seipsum, quia seipsum cognoscit per suam essentiam, alium vero per eius similitudinem, ut supra dictum est', 'but one angel does not know another as he knows himself: because he knows himself by his essence, while he knows another by his similitude, as was said above').
st_cite(dilectio_ad_alium_derivatur, 'sed dilectio quae est ad alium, derivatur ab ea quae est ad seipsum; sicut dicit philosophus, IX Ethic.', 'but love for another comes of love for self, as the Philosopher says (Ethic. ix)').
st_cite(causa_potior_causato, 'causa est potior causato, et principium eo quod ex principio derivatur; ... ergo Angelus non diligit alium sicut seipsum, sed seipsum magis', 'the cause is more powerful than the effect; and the principle than what is derived from it; ... therefore one angel does not love another as himself, but loves himself more').
st_cite(dilectio_naturalis_finis_irremovibilis, 'dilectio naturalis est alicuius tanquam finis; et non potest removeri', 'natural love is of something as an end, and is unremovable').
st_cite(unus_angelus_non_finis_alterius, 'sed unus Angelus non est finis alterius; et iterum haec dilectio potest removeri, ut patet in Daemonibus, qui non diligunt bonos Angelos; ergo unus Angelus non diligit alium naturali dilectione sicut seipsum', 'but no angel is the end of another; and again, such love can be severed from him, as is the case with the demons, who have no love for the good angels; therefore an angel does not love another with natural love as he loves himself').
st_cite(omne_animal_diligit_sibi_simile, 'sed sicut dicitur Eccli. XIII, omne animal diligit sibi simile', 'but, as it is written, Ecclus. 13:19: Every beast loveth its like').
st_cite(quod_in_omnibus_naturale, 'illud quod invenitur in omnibus, etiam ratione carentibus, videtur esse naturale; ... ergo Angelus diligit naturaliter alium sicut seipsum', 'that seems to be a natural property which is found in all, even in such as devoid of reason; ... therefore an angel naturally loves another as he loves himself').
st_cite(unus_angelus_convenit_cum_alio_in_natura, 'sic ergo dicendum est quod unus Angelus diligit alium naturali dilectione, inquantum convenit cum eo in natura', 'so, then, it must be said that one angel loves another with natural affection, in so far as he is one with him in nature').
st_cite(diligit_quod_est_secum_unum_secundum_speciem, 'manifestum est autem quod id quod est unum cum aliquo, genere vel specie, est unum per naturam; et ideo dilectione naturali quaelibet res diligit id quod est secum unum secundum speciem, inquantum diligit speciem suam', 'now it is manifest that what is one with another, generically or specifically, is the one according to nature; and so everything loves another which is one with it in species, with a natural affection, in so far as it loves its own species').
st_cite(cognoscit_alium_esse_sicut_seipsum, 'hoc quod dico sicut seipsum, potest uno modo determinare cognitionem seu dilectionem ex parte cogniti et dilecti; et sic cognoscit alium sicut seipsum, quia cognoscit alium esse, sicut cognoscit seipsum esse', 'the phrase as himself can in one way qualify the knowledge and the love on the part of the one known and loved: and thus one angel knows another as himself, because he knows the other to be even as he knows himself to be').
st_cite(nec_removeri_potest_ab_angelis_malis, 'nec ista dilectio naturalis removeri potest etiam ab Angelis malis, quin dilectionem naturalem habeant ad alios Angelos, inquantum cum eis communicant in natura', 'nor can this natural love be stripped from the wicked angels, without their still having a natural love towards the other angels, in so far as they share the same nature with them').

%   ================================================================
%   a.5  Utrum Angelus naturali dilectione diligat Deum plus quam
%        seipsum.

conclusio(st(i, 60, 5), prop(a, angel, loving_god_more_than_itself_with_natural_love)).

ratio(st(i, 60, 5), obj(1),
      [ dilectio_naturalis_super_unione_naturali - prop(a, loving_god_more_than_itself_with_natural_love, more_one_by_nature_with_god_than_with_itself),
        natura_divina_maxime_distat - prop(e, angel, more_one_by_nature_with_god_than_with_itself) ],
      prop(e, angel, loving_god_more_than_itself_with_natural_love)).
ratio(st(i, 60, 5), obj(2),
      [ quilibet_diligit_alium_propter_se - prop(a, angel, loving_god_naturally_inasmuch_as_he_is_good_to_it),
        propter_quod_unumquodque_et_illud_magis - prop(e, loving_god_naturally_inasmuch_as_he_is_good_to_it, loving_god_more_than_itself_with_natural_love) ],
      prop(e, angel, loving_god_more_than_itself_with_natural_love)).
ratio(st(i, 60, 5), obj(3),
      [ natura_reflectitur_in_seipsam - prop(a, angel, having_a_nature_reflected_upon_itself),
        non_reflecteretur_si_tenderet_in_aliud - prop(e, having_a_nature_reflected_upon_itself, loving_god_more_than_itself_with_natural_love) ],
      prop(e, angel, loving_god_more_than_itself_with_natural_love)).
ratio(st(i, 60, 5), obj(4),
      [ proprium_caritatis - if(prop(a, angel, loving_god_more_than_itself_with_natural_love), prop(a, angel, having_charity_by_nature)),
        caritas_non_naturalis_in_angelis - prop(e, angel, having_charity_by_nature) ],
      prop(o, angel, loving_god_more_than_itself_with_natural_love)).
ratio(st(i, 60, 5), obj(5),
      [ dilectio_naturalis_semper_manet - if(prop(a, angel, loving_god_more_than_itself_with_natural_love), prop(a, daemones, loving_god_more_than_themselves)),
        amores_duo_civitates_duas - prop(e, daemones, loving_god_more_than_themselves) ],
      prop(o, angel, loving_god_more_than_itself_with_natural_love)).
ratio(st(i, 60, 5), sed_contra,
      [ moralia_praecepta_de_lege_naturae - prop(a, a_moral_precept_of_the_law, of_the_law_of_nature),
        praeceptum_de_diligendo_deum_morale - prop(a, praeceptum_de_diligendo_deum_supra_seipsum, a_moral_precept_of_the_law),
        ergo_dilectione_naturali - if(prop(a, praeceptum_de_diligendo_deum_supra_seipsum, of_the_law_of_nature), prop(a, angel, loving_god_more_than_itself_with_natural_love)) ],
      prop(a, angel, loving_god_more_than_itself_with_natural_love)).
%   In natural things, what by nature belongs to another is inclined more
%   to that to which it belongs than to itself, as the part exposes
%   itself for the whole; every creature by nature belongs to God, the
%   universal good.
ratio(st(i, 60, 5), respondeo,
      [ omnis_creatura_naturaliter_dei_est - prop(a, angel, belonging_by_nature_to_god_the_universal_good),
        principalius_inclinatur_in_id_cuius_est - prop(a, belonging_by_nature_to_god_the_universal_good, loving_god_more_than_itself_with_natural_love) ],
      prop(a, angel, loving_god_more_than_itself_with_natural_love)).
%   Ad 4: God as the universal good, on which all natural good depends,
%   is loved by natural love; as beatifying with supernatural beatitude,
%   by charity.
ratio(st(i, 60, 5), ad(4),
      [ deus_ut_universale_bonum_diligitur_naturaliter - prop(a, angel, loving_god_as_the_universal_good_with_natural_love) ],
      prop(a, angel, loving_god_as_the_universal_good_with_natural_love)).

%   Ad 1: the argument holds of things equally divided, not where one is
%   the whole ratio of the other's existing and goodness.
solutio(st(i, 60, 5), 1, distinguo(dilectio_naturalis_super_unione_naturali, sensus(in_his_quae_ex_aequo_dividuntur), sensus(in_his_quorum_unum_est_tota_ratio_existendi_alteri))).
%   Ad 2: if "inasmuch as" names the end, it is false; if the ground of
%   love on the part of the lover, it is true.
solutio(st(i, 60, 5), 2, distinguo(quilibet_diligit_alium_propter_se, sensus(si_inquantum_dicat_rationem_amoris_ex_parte_amantis), sensus(si_inquantum_dicat_finem))).
%   Ad 3: nature is reflected upon itself not only as to what is
%   singular to it, but much more as to the common, and most of all to
%   the universal good simply.
solutio(st(i, 60, 5), 3, distinguo(non_reflecteretur_si_tenderet_in_aliud, sensus(quantum_ad_id_quod_est_ei_singulare), sensus(quantum_ad_commune_et_bonum_universale))).
solutio(st(i, 60, 5), 4, distinguo(proprium_caritatis, sensus(secundum_quod_deus_est_bonum_beatificans), sensus(secundum_quod_deus_est_universale_bonum))).
%   Ad 5: those who do not see God's essence know Him by particular
%   effects contrary to their will, and so are said to hate Him; yet as
%   the common good each naturally loves God more than itself.
solutio(st(i, 60, 5), 5, distinguo(amores_duo_civitates_duas, sensus(quantum_ad_effectus_particulares_voluntati_contrarios), sensus(inquantum_deus_est_bonum_commune_omnium))).

st_cite(dilectio_naturalis_super_unione_naturali, 'ut dictum est, dilectio naturalis fundatur super unione naturali', 'as was stated, natural love rests upon natural union').
st_cite(natura_divina_maxime_distat, 'sed natura divina maxime distat a natura Angeli; ergo naturali dilectione Angelus minus diligit Deum quam se, vel etiam alium Angelum', 'now the Divine nature is far above the angelic nature; therefore, according to natural love, the angel loves God less than self, or even than another angel').
st_cite(quilibet_diligit_alium_propter_se, 'sed naturali dilectione quilibet diligit alium propter se, unumquodque enim diligit aliquid inquantum est bonum sibi', 'but with natural love everyone loves another for his own sake: because one loves every thing as good for oneself').
st_cite(propter_quod_unumquodque_et_illud_magis, 'propter quod unumquodque, et illud magis; ... ergo dilectione naturali Angelus non diligit Deum plus quam seipsum', 'that on account of which a thing is such, is yet more so; ... therefore the angel does not love God more than self with natural love').
st_cite(natura_reflectitur_in_seipsam, 'natura reflectitur in seipsam, videmus enim quod omne agens naturaliter agit ad conservationem sui', 'nature is self-centred in its operation; for we observe that every agent acts naturally for its own preservation').
st_cite(non_reflecteretur_si_tenderet_in_aliud, 'non autem reflecteretur in seipsam natura, si tenderet in aliud plus quam in seipsam; non ergo naturali dilectione diligit Angelus Deum plus quam se', 'but nature\'s operation would not be self-centred were it to tend towards anything else more than to nature itself; therefore the angel does not love God more than himself from natural love').
st_cite(proprium_caritatis, 'hoc videtur esse proprium caritatis, ut aliquis Deum plus quam seipsum diligat; ... ergo non diligunt Deum Angeli dilectione naturali plus quam seipsos', 'it seems to be proper to charity to love God more than self; ... therefore the angels do not love God more than themselves by natural love').
st_cite(caritas_non_naturalis_in_angelis, 'sed dilectio caritatis non est naturalis in Angelis, sed diffunditur in cordibus eorum per spiritum sanctum, qui datus est eis, ut dicit Augustinus, XII de Civ. Dei', 'but the love of charity is not natural to the angels; for it is poured out upon their hearts by the Holy Spirit Who is given to them, as Augustine says (De Civ. Dei xii)').
st_cite(dilectio_naturalis_semper_manet, 'dilectio naturalis semper manet, manente natura; ... ergo diligere Deum supra seipsum non est naturale', 'natural love lasts while nature endures; ... therefore to love God more than self is not natural').
st_cite(amores_duo_civitates_duas, 'sed diligere Deum plus quam seipsum non manet in peccante Angelo vel homine, quia, ut Augustinus dicit, XIV de Civ. Dei, fecerunt civitates duas amores duo, terrenam scilicet amor sui usque ad Dei contemptum, caelestem vero amor Dei usque ad contemptum sui', 'but the love of God more than self does not remain in the angel or man who sins; for as Augustine says (De Civ. Dei xiv), Two loves have made two cities; namely, love of self unto the contempt of God has made the earthly city; while love of God unto the contempt of self has made the heavenly city').
st_cite(moralia_praecepta_de_lege_naturae, 'omnia moralia legis praecepta sunt de lege naturae', 'all the moral precepts of the law come of the law of nature').
st_cite(praeceptum_de_diligendo_deum_morale, 'sed praeceptum de diligendo Deum supra seipsum, est praeceptum morale legis; ergo est de lege naturae', 'but the precept of loving God more than self is a moral precept of the law; therefore, it is of the law of nature').
st_cite(ergo_dilectione_naturali, 'ergo dilectione naturali Angelus diligit Deum supra seipsum', 'consequently from natural love the angel loves God more than himself').
st_cite(omnis_creatura_naturaliter_dei_est, 'quia igitur bonum universale est ipse Deus, et sub hoc bono continetur etiam Angelus et homo et omnis creatura, quia omnis creatura naturaliter, secundum id quod est, Dei est', 'consequently, since God is the universal good, and under this good both man and angel and all creatures are comprised, because every creature in regard to its entire being naturally belongs to God').
st_cite(principalius_inclinatur_in_id_cuius_est, 'unumquodque autem in rebus naturalibus, quod secundum naturam hoc ipsum quod est, alterius est, principalius et magis inclinatur in id cuius est, quam in seipsum; ... sequitur quod naturali dilectione etiam Angelus et homo plus et principalius diligat Deum quam seipsum', 'now in natural things everything which, as such, naturally belongs to another, is principally, and more strongly inclined to that other to which it belongs, than towards itself; ... it follows that from natural love angel and man alike love God before themselves and with a greater love').
st_cite(deus_ut_universale_bonum_diligitur_naturaliter, 'Deus, secundum quod est universale bonum, a quo dependet omne bonum naturale, diligitur naturali dilectione ab unoquoque; inquantum vero est bonum beatificans naturaliter omnes supernaturali beatitudine, sic diligitur dilectione caritatis', 'God, in so far as He is the universal good, from Whom every natural good depends, is loved by everything with natural love; so far as He is the good which of its very nature beatifies all with supernatural beatitude, He is loved with the love of charity').
