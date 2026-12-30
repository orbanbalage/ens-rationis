/*  summa/prima_pars/q024.pl -- I q.24, De libro vitae: the arguments
    of the three articles.

    The book of life is said of God metaphorically: as those chosen
    for something are written in a book, and all the predestined are
    chosen by God for eternal life (q.23 a.4), the knowledge by which
    God firmly holds that He has predestined some is called the book of
    life; it is the knowledge of predestination (a.1).  As one is chosen
    for an end above nature, it regards properly the life of glory; the
    life of grace only relatively (a.2).  Those written in it by divine
    predestination are never blotted out; those written only by grace
    can be, not as to God's knowledge, but as to the thing known (a.3).
*/

:- encoding(utf8).

:- discontiguous conclusio/2, ratio/4, solutio/3, conclusio_dicta/4, st_cite/3.

%   ================================================================
%   a.1  Quid sit liber vitae.

conclusio(st(i, 24, 1), prop(a, liber_vitae, said_of_god_metaphorically)).
conclusio(st(i, 24, 1), prop(a, liber_vitae, the_knowledge_of_predestination)).

ratio(st(i, 24, 1), obj(1),
      [ haec_omnia_liber_vitae - prop(a, liber_vitae, the_old_and_new_testament),
        hoc_non_est_praedestinatio - prop(e, the_old_and_new_testament, the_knowledge_of_predestination) ],
      prop(e, liber_vitae, the_knowledge_of_predestination)).
ratio(st(i, 24, 1), obj(2),
      [ vis_divina_in_memoriam - prop(a, liber_vitae, a_divine_power_recalling_to_each_his_deeds),
        vis_ad_attributum_potentiae - prop(e, a_divine_power_recalling_to_each_his_deeds, the_knowledge_of_predestination) ],
      prop(e, liber_vitae, the_knowledge_of_predestination)).
ratio(st(i, 24, 1), obj(3),
      [ inveniretur_liber_mortis - if(prop(a, liber_vitae, the_knowledge_of_predestination), prop(a, reprobatio, having_a_book_of_death_answering_to_it)),
        nullus_liber_mortis - prop(e, reprobatio, having_a_book_of_death_answering_to_it) ],
      prop(e, liber_vitae, the_knowledge_of_predestination)).
ratio(st(i, 24, 1), sed_contra,
      [ notitia_dei_qua_praedestinavit - prop(a, liber_vitae, the_knowledge_of_predestination) ],
      prop(a, liber_vitae, the_knowledge_of_predestination)).
%   The book of life is said in God metaphorically, by a likeness taken
%   from human things: those chosen for something are written in a book.
ratio(st(i, 24, 1), respondeo(1),
      [ dicitur_metaphorice - prop(a, liber_vitae, said_of_god_metaphorically) ],
      prop(a, liber_vitae, said_of_god_metaphorically)).
%   All the predestined are chosen by God to have eternal life (q.23
%   a.4); the writing down of the predestined, the knowledge by which
%   God firmly retains that He has predestined some, is the book of
%   life; and it implies the knowledge of predestination (ad 4).
ratio(st(i, 24, 1), respondeo(2),
      [ notitia_qua_firmiter_retinet - prop(a, liber_vitae, the_knowledge_by_which_god_firmly_retains_that_he_predestined_some),
        importat_notitiam_praedestinationis - prop(a, the_knowledge_by_which_god_firmly_retains_that_he_predestined_some, the_knowledge_of_predestination) ],
      prop(a, liber_vitae, the_knowledge_of_predestination)).
%   Ad 3: it is not customary to write down those rejected, but those
%   chosen; so no book of death answers to reprobation.
ratio(st(i, 24, 1), ad(3),
      [ non_conscribi_qui_repudiantur - prop(e, reprobatio, having_a_book_of_death_answering_to_it) ],
      prop(e, reprobatio, having_a_book_of_death_answering_to_it)).
%   Ad 4: the book of life differs in idea from predestination.
ratio(st(i, 24, 1), ad(4),
      [ differt_secundum_rationem - prop(a, liber_vitae, differing_in_idea_from_predestination) ],
      prop(a, liber_vitae, differing_in_idea_from_predestination)).

%   Ad 1-2: the book of life is said in two ways: the writing down of
%   those chosen for life, as here; or the writing down of what leads to
%   life, either of what is to be done (the Old and New Testament), or
%   of what has been done (the divine power by which each one's deeds are
%   recalled).
solutio(st(i, 24, 1), 1, distinguo(haec_omnia_liber_vitae, sensus(conscriptio_agendorum_quae_ducunt_in_vitam), sensus(conscriptio_electorum_ad_vitam))).
solutio(st(i, 24, 1), 2, distinguo(vis_divina_in_memoriam, sensus(conscriptio_iam_factorum), sensus(conscriptio_electorum_ad_vitam))).
solutio(st(i, 24, 1), 3, nego(inveniretur_liber_mortis)).

st_cite(haec_omnia_liber_vitae, 'dicitur enim Eccli. XXIV, haec omnia liber vitae; Glossa, idest novum et vetus testamentum', 'it is said (Ecclus. 24:32): all these things are the book of life, i.e. the Old and New Testament, according to a gloss').
st_cite(hoc_non_est_praedestinatio, 'hoc autem non est praedestinatio', 'this is not predestination').
st_cite(vis_divina_in_memoriam, 'Augustinus, in libro XX de Civ. Dei, ait quod liber vitae est quaedam vis divina, qua fiet ut cuique opera sua bona vel mala in memoriam reducantur', 'Augustine says (De Civ. Dei xx, 14) that the book of life is a certain divine energy, by which it will happen that to each one his good or evil works will be recalled to memory').
st_cite(vis_ad_attributum_potentiae, 'sed vis divina non videtur pertinere ad praedestinationem, sed magis ad attributum potentiae', 'but a divine energy belongs seemingly not to predestination, but rather to divine power').
st_cite(inveniretur_liber_mortis, 'praedestinationi opponitur reprobatio; si igitur liber vitae esset praedestinatio, inveniretur liber mortis, sicut liber vitae', 'reprobation is opposed to predestination; so, if the book of life were the same as predestination, there should also be a book of death, as there is a book of life').
st_cite(nullus_liber_mortis, '(implicitum:) non invenitur liber mortis, sicut liber vitae', '(implied:) there is no book of death, as there is a book of life').
st_cite(notitia_dei_qua_praedestinavit, 'dicitur in Glossa, super illud Psalmi LXVIII, deleantur de libro viventium: liber iste est notitia Dei, qua praedestinavit ad vitam, quos praescivit', 'it is said in a gloss on Ps. 68:29, let them be blotted out of the book of the living: this book is the knowledge of God, by which He hath predestined to life those whom He foreknew').
st_cite(dicitur_metaphorice, 'liber vitae in Deo dicitur metaphorice, secundum similitudinem a rebus humanis acceptam; est enim consuetum apud homines, quod illi qui ad aliquid eliguntur, conscribuntur in libro', 'the book of life is applied metaphorically to God, according to a comparison with human affairs; for it is usual among men that they who are chosen for any office should be inscribed in a book').
st_cite(notitia_qua_firmiter_retinet, 'patet autem ex praemissis quod omnes praedestinati eliguntur a Deo ad habendum vitam aeternam; ipsa ergo praedestinatorum conscriptio dicitur liber vitae; unde ipsa Dei notitia, qua firmiter retinet se aliquos praedestinasse ad vitam aeternam, dicitur liber vitae', 'it is clear from the preceding that all the predestined are chosen by God to possess eternal life; this conscription, therefore, of the predestined is called the book of life; hence the knowledge of God, by which He firmly remembers that He has predestined some to eternal life, is called the book of life').
st_cite(importat_notitiam_praedestinationis, 'importat enim notitiam praedestinationis, sicut etiam ex Glossa inducta apparet', 'for it implies the knowledge of predestination; as also appears from the gloss quoted above').
st_cite(non_conscribi_qui_repudiantur, 'non est consuetum conscribi eos qui repudiantur, sed eos qui eliguntur; unde reprobationi non respondet liber mortis, sicut praedestinationi liber vitae', 'it is the custom to inscribe not those who are rejected, but those who are chosen; hence there is no book of death corresponding to reprobation, as the book of life to predestination').
st_cite(differt_secundum_rationem, 'secundum rationem differt liber vitae a praedestinatione', 'predestination and the book of life are different aspects of the same thing').

%   ================================================================
%   a.2  Utrum liber vitae sit solum respectu vitae gloriae
%   praedestinatorum.

conclusio(st(i, 24, 2), prop(a, liber_vitae, regarding_properly_only_the_life_of_glory)).

ratio(st(i, 24, 2), obj(1),
      [ notitia_vitae - prop(a, liber_vitae, a_knowledge_of_life),
        per_vitam_suam_cognoscit - prop(a, a_knowledge_of_life, regarding_chiefly_the_divine_life),
        praecipue_vitae_divinae - prop(e, regarding_chiefly_the_divine_life, regarding_properly_only_the_life_of_glory) ],
      prop(e, liber_vitae, regarding_properly_only_the_life_of_glory)).
ratio(st(i, 24, 2), obj(2),
      [ sicut_vita_gloriae_ita_naturae - if(prop(a, liber_vitae, a_knowledge_of_the_life_of_glory), prop(a, liber_vitae, a_knowledge_of_the_life_of_nature)),
        si_notitia_vitae_gloriae - prop(a, liber_vitae, a_knowledge_of_the_life_of_glory),
        vita_naturae_non_gloriae - prop(e, a_knowledge_of_the_life_of_nature, regarding_properly_only_the_life_of_glory) ],
      prop(e, liber_vitae, regarding_properly_only_the_life_of_glory)).
ratio(st(i, 24, 2), obj(3),
      [ conscriptio_electionis - prop(a, liber_vitae, the_writing_down_of_divine_election),
        eliguntur_ad_gratiam - prop(a, the_writing_down_of_divine_election, regarding_also_the_life_of_grace),
        ergo_respectu_gratiae - prop(e, regarding_also_the_life_of_grace, regarding_properly_only_the_life_of_glory) ],
      prop(e, liber_vitae, regarding_properly_only_the_life_of_glory)).
%   The book of life is the knowledge of predestination (a.1); and
%   predestination regards the life of grace only as ordered to glory.
ratio(st(i, 24, 2), sed_contra,
      [ supra(st(i, 24, 1)) - prop(a, liber_vitae, the_knowledge_of_predestination),
        praedestinatio_non_respicit_gratiam - prop(a, the_knowledge_of_predestination, regarding_properly_only_the_life_of_glory) ],
      prop(a, liber_vitae, regarding_properly_only_the_life_of_glory)).
%   The book of life implies a writing down of those chosen to life; one
%   is chosen for what does not belong to him by nature, and for an end;
%   the end existing above nature is the life of glory.
ratio(st(i, 24, 2), respondeo,
      [ notitia_electorum_ad_vitam - prop(a, liber_vitae, the_writing_down_of_divine_election),
        eligitur_ad_finem_supra_naturam - prop(a, the_writing_down_of_divine_election, regarding_an_end_above_nature),
        finis_supra_naturam_vita_gloriae - prop(a, regarding_an_end_above_nature, regarding_properly_only_the_life_of_glory) ],
      prop(a, liber_vitae, regarding_properly_only_the_life_of_glory)).
%   Ad 2: as to natural life there is no election, nor book of life.
ratio(st(i, 24, 2), ad(2),
      [ respectu_vitae_naturalis - prop(e, liber_vitae, a_knowledge_of_the_life_of_nature) ],
      prop(e, liber_vitae, a_knowledge_of_the_life_of_nature)).

%   Ad 1: the divine life, even as glorious, is natural to God; so as to
%   it there is no election, and no book of life.
solutio(st(i, 24, 2), 1, distinguo(notitia_vitae, sensus(notitia_vitae_ad_quam_aliquis_eligitur), sensus(notitia_cuiuslibet_vitae))).
solutio(st(i, 24, 2), 2, nego(sicut_vita_gloriae_ita_naturae)).
%   Ad 3: the life of grace has not the nature of an end, but of what is
%   for the end; those who have grace and fall from glory are not chosen
%   simply, but relatively, and so written in the book of life
%   relatively.
solutio(st(i, 24, 2), 3, distinguo(eliguntur_ad_gratiam, sensus(secundum_quid), sensus(simpliciter))).

st_cite(notitia_vitae, 'liber enim vitae est notitia vitae', 'the book of life is the knowledge of life').
st_cite(per_vitam_suam_cognoscit, 'sed Deus per vitam suam cognoscit omnem aliam vitam; ergo liber vitae praecipue dicitur respectu vitae divinae', 'but God, through His own life, knows all other life; therefore the book of life is so called chiefly in regard to divine life').
st_cite(praecipue_vitae_divinae, '(implicitum:) et non solum respectu vitae praedestinatorum', '(implied:) and not only in regard to the life of the predestined').
st_cite(sicut_vita_gloriae_ita_naturae, 'sicut vita gloriae est a Deo, ita vita naturae; si igitur notitia vitae gloriae dicitur liber vitae, etiam notitia vitae naturae dicetur liber vitae', 'as the life of glory comes from God, so does the life of nature; therefore, if the knowledge of the life of glory is called the book of life, so also should the knowledge of the life of nature be so called').
st_cite(si_notitia_vitae_gloriae, '(implicitum:) notitia vitae gloriae dicitur liber vitae', '(implied:) the knowledge of the life of glory is called the book of life').
st_cite(vita_naturae_non_gloriae, '(implicitum:) notitia vitae naturae non est solum respectu vitae gloriae', '(implied:) the knowledge of the life of nature is not in regard to the life of glory only').
st_cite(conscriptio_electionis, 'sed liber vitae est conscriptio electionis divinae, ut dictum est', 'but the book of life is the inscription of the divine election, as stated above').
st_cite(eliguntur_ad_gratiam, 'aliqui eliguntur ad gratiam, qui non eliguntur ad vitam gloriae; ut patet per id quod dicitur Ioan. VI, nonne duodecim vos elegi, et unus ex vobis Diabolus est?', 'some are chosen to the life of grace who are not chosen to the life of glory; as it is clear from what is said: have not I chosen you twelve, and one of you is a devil? (Jn. 6:71)').
st_cite(ergo_respectu_gratiae, '(implicitum:) ergo etiam est respectu vitae gratiae', '(implied:) therefore it applies also to the life of grace').
st_cite(praedestinatio_non_respicit_gratiam, 'sed praedestinatio non respicit vitam gratiae, nisi secundum quod ordinatur ad gloriam, non enim sunt praedestinati, qui habent gratiam et deficiunt a gloria; liber igitur vitae non dicitur nisi respectu gloriae', 'predestination does not regard the life of grace, except so far as it is directed to glory; for those are not predestined who have grace and yet fail to obtain glory; the book of life altogether is only so called in regard to glory').
st_cite(notitia_electorum_ad_vitam, 'liber vitae, ut dictum est, importat conscriptionem quandam sive notitiam electorum ad vitam', 'the book of life, as stated above, implies a conscription or a knowledge of those chosen to life').
st_cite(eligitur_ad_finem_supra_naturam, 'eligitur autem aliquis ad id quod non competit sibi secundum suam naturam; et iterum, id ad quod eligitur aliquis, habet rationem finis', 'now a man is chosen for something which does not belong to him by nature; and again that to which a man is chosen has the aspect of an end').
st_cite(finis_supra_naturam_vita_gloriae, 'finis autem supra naturam existens, est vita gloriae, ut supra dictum est; unde proprie liber vitae respicit vitam gloriae', 'now the end which exceeds the faculty of nature is the life of glory, as stated above; hence the book of life properly regards the life of glory').
st_cite(respectu_vitae_naturalis, 'respectu enim vitae naturalis non est electio, neque liber vitae', 'for there is no choosing, nor a book of life, as regards the life of nature').

%   ================================================================
%   a.3  Utrum aliquis deleatur de libro vitae.

conclusio(st(i, 24, 3), prop(i, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)).
conclusio(st(i, 24, 3), prop(e, ordained_to_eternal_life_by_divine_predestination, able_to_be_blotted_out_of_the_book_of_life)).

ratio(st(i, 24, 3), obj(1),
      [ praescientia_liber_vitae - prop(a, liber_vitae, a_foreknowledge),
        a_praescientia_non_subtrahi - prop(e, a_foreknowledge, able_to_have_something_taken_from_it),
        nec_de_libro_deleri - if(prop(e, liber_vitae, able_to_have_something_taken_from_it), prop(e, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)) ],
      prop(e, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)).
ratio(st(i, 24, 3), obj(2),
      [ per_modum_eius_in_quo_est - prop(a, written_in_the_book_of_life, being_in_it_after_the_mode_of_the_book_of_life),
        liber_aeternus_immutabilis - prop(a, being_in_it_after_the_mode_of_the_book_of_life, being_in_it_immovably_and_indelibly),
        indelebiliter_non_deletur - prop(e, being_in_it_immovably_and_indelibly, able_to_be_blotted_out_of_the_book_of_life) ],
      prop(e, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)).
ratio(st(i, 24, 3), obj(3),
      [ deletio_scripturae_opponitur - if(prop(e, man, written_anew_in_the_book_of_life), prop(e, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)),
        non_de_novo_scribi - prop(e, man, written_anew_in_the_book_of_life) ],
      prop(e, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)).
ratio(st(i, 24, 3), sed_contra,
      [ deleantur_de_libro_viventium - prop(i, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life) ],
      prop(i, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)).
%   One is ordained to eternal life by divine predestination, which
%   never fails; those so ordained are written in the book of life
%   simply, and are never blotted out.
ratio(st(i, 24, 3), respondeo(1),
      [ isti_nunquam_delentur - prop(e, ordained_to_eternal_life_by_divine_predestination, able_to_be_blotted_out_of_the_book_of_life) ],
      prop(e, ordained_to_eternal_life_by_divine_predestination, able_to_be_blotted_out_of_the_book_of_life)).
%   One is ordained to it also by grace, which sometimes fails, by
%   mortal sin; those ordained only by grace are written in the book
%   relatively, as to have eternal life in its cause, and can be blotted
%   out, not as to God's knowledge, but as to the thing known.
ratio(st(i, 24, 3), respondeo(2),
      [ scripti_secundum_quid - prop(i, written_in_the_book_of_life, ordained_to_eternal_life_by_grace_only),
        tales_possunt_deleri - prop(a, ordained_to_eternal_life_by_grace_only, able_to_be_blotted_out_of_the_book_of_life) ],
      prop(i, written_in_the_book_of_life, able_to_be_blotted_out_of_the_book_of_life)).
%   Ad 1: blotting out refers to the book of life on the side of the
%   things foreknown, which are mutable.
ratio(st(i, 24, 3), ad(1),
      [ praescita_mutabilia - prop(a, foreknown_by_god, mutable) ],
      prop(a, foreknown_by_god, mutable)).

solutio(st(i, 24, 3), 1, distinguo(nec_de_libro_deleri, sensus(si_deletio_ex_parte_praescientiae), sensus(cum_deletio_ex_parte_praescitorum))).
%   Ad 2: though things are in God immutably, in themselves they are
%   mutable; and to this belongs the blotting out of the book of life.
solutio(st(i, 24, 3), 2, distinguo(liber_aeternus_immutabilis, sensus(prout_res_sunt_in_deo), sensus(prout_res_sunt_in_seipsis))).
%   Ad 3: as one is blotted out, so one can be said to be written anew,
%   by men's opinion or by beginning anew to have an order to eternal
%   life by grace; which too is comprised under the divine knowledge,
%   though not anew.
solutio(st(i, 24, 3), 3, distinguo(non_de_novo_scribi, sensus(quantum_ad_notitiam_divinam), sensus(quantum_ad_ordinem_per_gratiam_de_novo_incoeptum))).

st_cite(praescientia_liber_vitae, 'dicit enim Augustinus, in XX de Civ. Dei, quod praescientia Dei, quae non potest falli, liber vitae est', 'Augustine says (De Civ. Dei xx, 15): God\'s foreknowledge, which cannot be deceived, is the book of life').
st_cite(a_praescientia_non_subtrahi, 'sed a praescientia Dei non potest aliquid subtrahi, similiter neque a praedestinatione', 'but nothing can be taken away from the foreknowledge of God, nor from predestination').
st_cite(nec_de_libro_deleri, 'ergo nec de libro vitae potest aliquis deleri', 'therefore neither can anyone be blotted out from the book of life').
st_cite(per_modum_eius_in_quo_est, 'quidquid est in aliquo, est in eo per modum eius in quo est', 'whatever is in a thing is in it according to the disposition of that thing').
st_cite(liber_aeternus_immutabilis, 'sed liber vitae est quid aeternum et immutabile; ergo quidquid est in eo, est ibi non temporaliter, sed immobiliter et indelebiliter', 'but the book of life is something eternal and immutable; therefore whatsoever is written therein, is there not in a temporary way, but immovably, and indelibly').
st_cite(indelebiliter_non_deletur, '(implicitum:) quod est alicubi indelebiliter, inde deleri non potest', '(implied:) what is somewhere indelibly cannot be blotted out from there').
st_cite(deletio_scripturae_opponitur, 'deletio Scripturae opponitur', 'blotting out is the contrary to inscription').
st_cite(non_de_novo_scribi, 'sed aliquis non potest de novo scribi in libro vitae; ergo neque inde deleri potest', 'but nobody can be written a second time in the book of life; neither therefore can he be blotted out').
st_cite(deleantur_de_libro_viventium, 'dicitur in Psalmo LXVIII, deleantur de libro viventium', 'it is said, let them be blotted out from the book of the living (Ps. 68:29)').
st_cite(isti_nunquam_delentur, 'illi igitur qui sunt ordinati ad habendum vitam aeternam ex praedestinatione divina, sunt simpliciter scripti in libro vitae, quia sunt ibi scripti ut habituri vitam aeternam in seipsa; et isti nunquam delentur de libro vitae', 'those who are ordained to possess eternal life through divine predestination are written down in the book of life simply, because they are written therein to have eternal life in reality; such are never blotted out from the book of life').
st_cite(scripti_secundum_quid, 'illi qui sunt ordinati ad habendum vitam aeternam, non ex praedestinatione divina, sed solum ex gratia, dicuntur esse scripti in libro vitae, non simpliciter, sed secundum quid, quia sunt ibi scripti ut habituri vitam aeternam, non in seipsa, sed in sua causa', 'those who are ordained to eternal life, not through divine predestination, but through grace, are said to be written in the book of life not simply, but relatively, for they are written therein not to have eternal life in itself, but in its cause only').
st_cite(tales_possunt_deleri, 'et tales possunt deleri de libro vitae, ut deletio non referatur ad notitiam Dei, quasi Deus aliquid praesciat, et postea nesciat; sed ad rem scitam', 'such as these can be blotted out of the book of life, this blotting out not being referred to the knowledge of God, as if God foreknew, and afterwards knew not; but to the thing known').
st_cite(praescita_mutabilia, 'deletio non refertur ad librum vitae ex parte praescientiae, quasi in Deo sit aliqua mutabilitas, sed ex parte praescitorum, quae sunt mutabilia', 'the act of blotting out does not refer to the book of life as regards God\'s foreknowledge, as if in God there were any mutability; but as regards things foreknown, which can change').
