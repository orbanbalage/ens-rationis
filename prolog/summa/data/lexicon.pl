/*  summa/data/lexicon.pl -- the terms of the arguments of the Summa, in
    Latin and English.

    The arguments (summa/prima_pars/) are stated over neutral IDs, as in
    the Logic and the metaphysics; terms already defined there (god,
    body, being, pure_act, material_composite, subsistent_esse,
    composite, prime_matter) are reused.  The terms are St Thomas's own
    phrases made into nouns, so that each premiss renders as a
    proposition close to his wording.  The English follows the
    Dominican Fathers where they have a phrase for it.

    One fact per term, both languages side by side:

      st_noun(Id, La, Gender, En, Article)
      st_adjective(Id, la(M, F, N), En, EnNoun)
          used as predicate it agrees with the subject (Latin) or stands
          bare (English); used as subject, Latin takes the neuter and
          English EnNoun.
      st_name(Id, La, En)
          a singular term: a dictum ("Deum esse") or one thing ("esse
          Dei"); Latin neuter.
      st_sense(Id, La, En)
          a sense distinguished in a reply (distinguo).
      st_cite(Id, La, En)
          how a premiss is cited in a rendered proof (in the files of
          the arguments).

    label/3, lex/3, concept/2 and singular_name/1 are derived below.
*/

:- encoding(utf8).

:- discontiguous st_noun/5, st_adjective/4, st_name/3, st_sense/3.
:- multifile st_cite/3.
:- dynamic st_cite/3.

%   ---------------------------------------------------------------- I q.2

st_name(deum_esse,        'Deum esse',      'That God exists').
st_name(veritatem_esse,   'veritatem esse', 'that truth exists').

st_adjective(per_se_notum_quoad_nos,
          la('per se notus quoad nos', 'per se nota quoad nos', 'per se notum quoad nos'),
          'self-evident to us', 'proposition self-evident to us').
st_adjective(per_se_notum_secundum_se,
          la('per se notus secundum se', 'per se nota secundum se', 'per se notum secundum se'),
          'self-evident in itself', 'proposition self-evident in itself').
st_adjective(naturally_known,
          la('naturaliter cognitus', 'naturaliter cognita', 'naturaliter cognitum'),
          'known by nature', 'thing known by nature').
st_noun(known_once_terms_known, 'quod statim cognitis terminis cognoscitur', n,
     'proposition known as soon as its terms are known', a).
st_noun(proposition_with_predicate_in_subject,
     'propositio cuius praedicatum includitur in ratione subiecti', f,
     'proposition whose predicate is included in the essence of the subject', a).
st_noun(proposition_whose_terms_we_know,
     'propositio de cuius praedicato et subiecto scimus quid sit', f,
     'proposition of whose predicate and subject we know the essence', a).
st_adjective(having_thinkable_opposite,
          la('cuius oppositum cogitari potest', 'cuius oppositum cogitari potest',
             'cuius oppositum cogitari potest'),
          'such that its opposite can be thought', 'proposition whose opposite can be thought').

st_adjective(demonstrable,
          la(demonstrabilis, demonstrabilis, demonstrabile),
          'demonstrable', 'demonstrable thing').
st_noun(article_of_faith,  'articulus fidei', m, 'article of faith', an).
st_noun(preamble_to_the_articles, 'praeambulum ad articulos', n,
     'preamble to the articles', a).
st_adjective(demonstrable_through_quiddity,
          la('per quod quid est demonstrabilis', 'per quod quid est demonstrabilis',
             'per quod quid est demonstrabile'),
          'demonstrable through what it is', 'thing demonstrable through what it is').
st_noun(provable_only_by_unproportioned_effects,
     'quod non nisi per effectus sibi non proportionatos probari potest', n,
     'what can be proved only by effects not proportionate to it', none).
st_adjective(understood_through_things_made,
          la('per ea quae facta sunt intellectus', 'per ea quae facta sunt intellecta',
             'per ea quae facta sunt intellectum'),
          'understood by the things that are made', 'thing understood by the things that are made').
st_noun(existence_of_cause_with_known_effects,
     'esse causae cuius effectus sunt nobis noti', n,
     'existence of a cause whose effects are known to us', the).

st_adjective(existent,
          la('in rerum natura', 'in rerum natura', 'in rerum natura'),
          'actually existent', 'thing actually existent').
st_adjective(evil, la(malus, mala, malum), 'evil', 'evil thing').
st_adjective(permitting_evil_to_bring_good,
          la('permittens mala ut ex eis eliciat bona', 'permittens mala ut ex eis eliciat bona',
             'permittens mala ut ex eis eliciat bona'),
          'allowing evil to exist and out of it producing good',
          'being that allows evil to exist and out of it produces good').
st_noun(effect_of_nature_or_human_will, 'effectus naturae vel rationis et voluntatis humanae', m,
     'effect of nature or of human reason and will', an).
st_noun(thing_in_the_world, 'res quae apparet in mundo', f,
     'thing that appears in the world', a).
st_adjective(reducible_to_god,
          la('in Deum reducendus', 'in Deum reducenda', 'in Deum reducendum'),
          'to be traced back to God', 'thing to be traced back to God').
st_noun(effect_of_mutable_and_defectible_cause, 'effectus causae mobilis et defectibilis', m,
     'effect of a cause that is changeable and capable of defect', an).

st_adjective(moved, la(motus, mota, motum), 'in motion', 'thing in motion').
st_adjective(reduced_from_potency_to_act,
          la('de potentia in actum reductus', 'de potentia in actum reducta',
             'de potentia in actum reductum'),
          'reduced from potentiality to actuality',
          'thing reduced from potentiality to actuality').
st_adjective(moved_by_another,
          la('ab alio motus', 'ab alio mota', 'ab alio motum'),
          'put in motion by another', 'thing put in motion by another').
st_noun(first_unmoved_mover, 'primum movens quod a nullo movetur', n,
     'first mover, put in motion by no other', the).
st_adjective(caused_by_another,
          la('ab alio causatus', 'ab alio causata', 'ab alio causatum'),
          'caused by another', 'thing caused by another').
st_noun(first_uncaused_cause, 'prima causa efficiens', f, 'first efficient cause', the).
st_adjective(necessary, la(necessarius, necessaria, necessarium), 'necessary', 'necessary thing').
st_noun(absolutely_necessary_being,
     'per se necessarium, non habens causam necessitatis aliunde', n,
     'being having of itself its own necessity, and not receiving it from another', a).
st_adjective(more_or_less_perfect,
          la('magis et minus perfectus', 'magis et minus perfecta', 'magis et minus perfectum'),
          'more or less good, true, noble', 'thing more or less good, true, noble').
st_adjective(approaching_the_maximum,
          la('appropinquans ad id quod maxime est', 'appropinquans ad id quod maxime est',
             'appropinquans ad id quod maxime est'),
          'resembling in its different way something which is the maximum',
          'thing resembling something which is the maximum').
st_noun(maximally_being, 'maxime ens', n, 'being in the uttermost degree', a).
st_noun(cause_of_being_in_all, 'causa esse et bonitatis et cuiuslibet perfectionis in omnibus entibus', f,
     'cause of the being, goodness, and every other perfection of all beings', the).
st_adjective(acting_for_an_end_without_knowledge,
          la('cognitione carens et propter finem operans', 'cognitione carens et propter finem operans',
             'cognitione carens et propter finem operans'),
          'lacking intelligence and acting for an end',
          'thing that lacks intelligence and acts for an end').
st_adjective(directed_by_a_knower,
          la('ab aliquo cognoscente et intelligente directus', 'ab aliquo cognoscente et intelligente directa',
             'ab aliquo cognoscente et intelligente directum'),
          'directed by some being endowed with knowledge and intelligence',
          'thing directed by some being endowed with knowledge and intelligence').
st_noun(governing_intellect, 'aliquid intelligens a quo omnes res naturales ordinantur ad finem', n,
     'intelligent being by whom all natural things are directed to their end', an).

%   ---------------------------------------------------------------- I q.3

st_adjective(three_dimensional,
          la('trinam dimensionem habens', 'trinam dimensionem habens', 'trinam dimensionem habens'),
          'having three dimensions', 'thing having three dimensions').
st_adjective(figured, la(figuratus, figurata, figuratum), 'figured', 'figured thing').
st_adjective(having_bodily_parts,
          la('partes corporeas habens', 'partes corporeas habens', 'partes corporeas habens'),
          'having corporeal parts', 'thing having corporeal parts').
st_adjective(having_position,
          la('situm habens', 'situm habens', 'situm habens'),
          'having position (sitting, standing)', 'thing having position').
st_noun(local_term_of_motion, 'terminus localis a quo vel ad quem', m,
     'local term from which or to which', a).
st_noun(spirit, 'spiritus', m, 'spirit', a).
st_noun(unmoved_mover, 'movens non motum', n, 'mover not itself moved', a).
st_noun(first_being, 'primum ens', n, 'first being', the).
st_noun(noblest_being, 'nobilissimum in entibus', n, 'most noble of beings', the).

st_adjective(ensouled, la(animatus, animata, animatum), 'having a soul', 'thing having a soul').
st_adjective(subject_to_anger,
          la('irae et gaudio subiectus', 'irae et gaudio subiecta', 'irae et gaudio subiectum'),
          'subject to anger, joy and the like', 'thing subject to anger, joy and the like').
st_noun(individuum, 'individuum', n, 'individual', an).
st_adjective(good_by_participation,
          la('bonus per participationem', 'bona per participationem', 'bonum per participationem'),
          'good by participation', 'thing good by participation').
st_noun(form_by_essence, 'forma per essentiam suam', f, 'form by its essence', a).

st_noun(in_god, 'aliquid quod est in Deo', n, 'something that is in God', none).
st_name(deitas, 'deitas', 'the Godhead').
st_noun(supposit_distinct_from_nature, 'suppositum a natura sua differens', n,
     'suppositum differing from its nature', a).
st_noun(cause_of_effects_with_supposit_distinct,
     'causa effectuum in quibus suppositum a natura differt', f,
     'cause of effects in which suppositum and nature differ', a).
st_noun(life, 'vita', f, 'life', none).

st_name(esse_dei,       'esse Dei',      'the existence of God').
st_name(quidditas_dei,  'quidditas Dei', 'the essence of God').
st_adjective(known_to_us,
          la('nobis notus', 'nobis nota', 'nobis notum'),
          'known to us', 'thing known to us').
st_noun(esse_without_addition, 'esse cui nulla fit additio', n,
     'being to which no addition is made', none).
st_noun(common_esse, 'esse commune quod de omnibus praedicatur', n,
     'universal being which is predicated of all things', none).
st_adjective(having_esse_caused_by_another,
          la('habens esse ab alio causatum', 'habens esse ab alio causatum', 'habens esse ab alio causatum'),
          'caused in its existence by another', 'thing caused in its existence by another').
st_noun(being_by_participation, 'ens per participationem', n, 'being by participation', a).

st_adjective(in_genus,
          la('in genere', 'in genere', 'in genere'),
          'in a genus', 'thing in a genus').
st_noun(per_se_subsistent, 'ens per se subsistens', n, 'self-subsisting being', a).
st_noun(measure_of_a_genus, 'mensura eorum quae sunt in genere', f,
     'measure of the things in a genus', the).
st_adjective(posterior_to_something,
          la('aliquid prius se habens', 'aliquid prius se habens', 'aliquid prius se habens'),
          'having something prior to it', 'thing having something prior to it').
st_noun(composite_of_genus_and_difference, 'compositum ex genere et differentia', n,
     'composite of genus and difference', a).
st_noun(having_esse_distinct_from_quiddity, 'cuius esse est aliud a quidditate', n,
     'that whose existence differs from its essence', none).
st_name(ratio_entis, 'ratio entis', 'being (as such)').

st_noun(accidens, 'accidens', n, 'accident', an).
st_adjective(attributed_to_god,
          la('Deo attributus', 'Deo attributa', 'Deo attributum'),
          'attributed to God', 'thing attributed to God').
st_noun(first_of_a_genus, 'primum in aliquo genere', n, 'first in a genus', the).
st_noun(subject, 'subiectum', n, 'subject', a).
st_noun(having_something_added, 'quod aliquid aliud adiunctum habere potest', n,
     'what can have something else added to it', none).

st_noun(cause_whose_effects_are_composite, 'causa cuius omnes effectus sunt compositi', f,
     'cause all of whose effects are composite', a).
st_adjective(better, la(melior, melior, melius), 'better', 'better thing').
st_adjective(to_be_attributed_to_god,
          la('Deo attribuendus', 'Deo attribuenda', 'Deo attribuendum'),
          'to be attributed to God', 'thing to be attributed to God').
st_adjective(simple, la(simplex, simplex, simplex), 'simple', 'simple thing').
st_adjective(posterior_to_its_components,
          la('posterior suis componentibus', 'posterior suis componentibus', 'posterius suis componentibus'),
          'posterior to its component parts', 'thing posterior to its component parts').
st_adjective(caused, la(causatus, causata, causatum), 'caused', 'caused thing').

st_noun(part_of_a_composite, 'pars alicuius compositi', f, 'part of a compound', a).
st_noun(esse_of_all, 'esse omnium', n, 'being of all', the).
st_noun(form, 'forma', f, 'form', a).
st_adjective(differing_from_prime_matter,
          la('a materia prima differens', 'a materia prima differens', 'a materia prima differens'),
          'differing from primary matter', 'thing differing from primary matter').
st_noun(identical_with_prime_matter, 'idem materiae primae', n,
     'the same as primary matter', none).
st_adjective(diverse_from_prime_matter_by_itself,
          la('a materia prima seipso diversus', 'a materia prima seipsa diversa',
             'a materia prima seipso diversum'),
          'diverse from primary matter by itself', 'thing diverse from primary matter by itself').
st_noun(first_agent, 'primum agens per se', n, 'primal agent, acting of itself', a).

%   Terms of the Logic used with a noun form.
lex(predicable(genus), la, noun(genus, n)).
lex(predicable(genus), en, noun(genus, a)).

%   ---------------------------------------------------------------- senses

st_sense(sensus(in_communi_confuse),  'in aliquo communi, sub quadam confusione',
                                   'in a general and confused way').
st_sense(sensus(simpliciter),         'simpliciter', 'absolutely').
st_sense(sensus(in_apprehensione),    'in apprehensione intellectus tantum',
                                   'mentally only').
st_sense(sensus(in_rerum_natura),     'in rerum natura', 'actually').
st_sense(sensus(veritas_in_communi),  'veritas in communi', 'truth in general').
st_sense(sensus(prima_veritas),       'prima veritas', 'the Primal Truth').
st_sense(sensus(demonstratio_propter_quid), 'demonstratio propter quid, per causam',
                                   'demonstration through the cause ("a priori")').
st_sense(sensus(demonstratio_quia),   'demonstratio quia, per effectum',
                                   'demonstration through the effect ("a posteriori")').
st_sense(sensus(perfecta_cognitio_causae), 'perfecta cognitio de causa',
                                   'perfect knowledge of the cause').
st_sense(sensus(causam_esse),         'causam esse', 'that the cause exists').
st_sense(sensus(per_similitudinem),   'per similitudinem', 'by way of similitude').
st_sense(sensus(proprie),             'proprie', 'properly').
st_sense(sensus(secundum_intellectum), 'secundum intellectum et rationem',
                                   'as regards intellect and reason').
st_sense(sensus(secundum_corpus),     'secundum corpus', 'as regards the body').
st_sense(sensus(forma_receptibilis),  'forma receptibilis in materia',
                                   'forms that can be received into matter').
st_sense(sensus(forma_per_se_subsistens), 'forma per se subsistens',
                                   'a form which is self-subsisting').
st_sense(sensus(secundum_modum_intelligendi), 'secundum diversitatem in acceptione intellectus',
                                   'as regards the diversity in our mental apprehension').
st_sense(sensus(secundum_rem),        'secundum diversitatem rei', 'as regards any diversity in the reality').
st_sense(sensus(sine_additione_negative), 'esse cui non fit additio quia non est de ratione eius',
                                   'being to which addition belongs not of its essence (universal being)').
st_sense(sensus(sine_additione_praecise), 'esse de cuius ratione est quod non fiat ei additio',
                                   'being to which it belongs of its essence that nothing be added (divine being)').
st_sense(sensus(esse_compositio),     'esse ut compositio propositionis',
                                   'being as the composition of a proposition').
st_sense(sensus(esse_actus_essendi),  'esse ut actus essendi', 'being as the act of essence').
st_sense(sensus(essentia_cui_competit_per_se_esse), 'essentia cui competit per se esse',
                                   'an essence to which it belongs to exist of itself').
st_sense(sensus(ipsum_per_se_esse),   'ipsum per se esse', 'existence of itself').
st_sense(sensus(mensura_proportionata), 'mensura proportionata', 'proportionate measure').
st_sense(sensus(mensura_non_proportionata), 'mensura omnium quia omnia ei appropinquant',
                                   'measure of all, because all things approach Him').
st_sense(sensus(univoce),             'univoce', 'univocally').
st_sense(sensus(analogice),           'non univoce', 'not univocally').
st_sense(sensus(ut_in_causa),         'ut in principio priori', 'as in a prior principle').
st_sense(sensus(ut_in_subiecto),      'ut in subiecto', 'as in a subject').
st_sense(sensus(imitatio_deficiens), 'imitatio secundum quod possunt, non perfecte',
                                   'imitation not perfect, but as far as they can').
st_sense(sensus(imitatio_perfecta), 'imitatio perfecta', 'perfect imitation').
st_sense(sensus(apud_nos),            'apud nos', 'with us').
st_sense(sensus(in_deo),              'in Deo', 'in God').
st_sense(sensus(effective_et_exemplariter), 'effective et exemplariter',
                                   'effectively and as a model').
st_sense(sensus(per_essentiam),       'per essentiam', 'by essence').
st_sense(sensus(forma_exemplaris),    'forma exemplaris', 'exemplar form').
st_sense(sensus(forma_pars_compositi), 'forma quae est pars compositi',
                                   'form that is part of a compound').

%   ---------------------------------------------------------------- I q.4

st_adjective(perfect, la(perfectus, perfecta, perfectum), 'perfect', 'perfect thing').
st_adjective(made, la(factus, facta, factum), 'made', 'thing made').
st_noun(principle_of_things, 'principium rerum', n, 'principle of things', a).
st_adjective(maximally_in_act,
          la('maxime in actu', 'maxime in actu', 'maxime in actu'),
          'most actual', 'thing most actual').
st_adjective(having_all_perfections,
          la('omnes perfectiones habens', 'omnes perfectiones habens', 'omnes perfectiones habens'),
          'having the perfections of all things', 'thing having the perfections of all things').
st_adjective(having_opposites_together,
          la('opposita simul habens', 'opposita simul habens', 'opposita simul habens'),
          'having opposites together', 'thing having opposites together').
st_adjective(including_life_and_wisdom,
          la('vitam et sapientiam includens', 'vitam et sapientiam includens', 'vitam et sapientiam includens'),
          'including life and wisdom', 'thing including life and wisdom').
st_adjective(having_whole_perfection_of_being,
          la('totam perfectionem essendi continens', 'totam perfectionem essendi continens',
             'totam perfectionem essendi continens'),
          'containing the whole perfection of being', 'thing containing the whole perfection of being').
st_adjective(like_god, la('Deo similis', 'Deo similis', 'Deo simile'), 'like God', 'thing like God').
st_adjective(like_a_creature,
          la('alicui creaturae similis', 'alicui creaturae similis', 'alicui creaturae simile'),
          'like a creature', 'thing like a creature').
st_noun(god_by_participation, 'deus participative dictus', m, 'god by participation', a).
st_adjective(of_one_genus_with_god,
          la('eiusdem generis cum Deo', 'eiusdem generis cum Deo', 'eiusdem generis cum Deo'),
          'of the same genus as God', 'thing of the same genus as God').
st_adjective(agreeing_in_form_with_god,
          la('cum Deo in forma conveniens', 'cum Deo in forma conveniens', 'cum Deo in forma conveniens'),
          'agreeing with God in form', 'thing agreeing with God in form').
st_noun(from_god, 'quod est a Deo', n, 'thing that is from God', a).

st_sense(sensus(perfectum_proprie), 'perfectum proprie, quod de potentia educitur in actum',
                                   'perfect properly, what is brought from potentiality to act').
st_sense(sensus(perfectum_transumptive), 'perfectum transumptive, cui non deest esse in actu',
                                   'perfect by extension, whatever is not wanting in actual being').
st_sense(sensus(principium_materiale), 'principium materiale', 'the material principle').
st_sense(sensus(principium_activum),  'primum principium activum', 'the first active principle').
st_sense(sensus(perfectiones_ut_in_seipsis), 'perfectiones ut sunt diversae et oppositae in seipsis',
                                   'perfections as diverse and opposed in themselves').
st_sense(sensus(perfectiones_ut_unum_in_causa), 'perfectiones ut praeexistunt in Deo ut unum',
                                   'perfections as they pre-exist in God as one').
st_sense(sensus(secundum_quod_deficiunt), 'secundum quod deficiunt a sua causa',
                                   'as they fall short of their cause').
st_sense(sensus(secundum_quod_imitantur), 'secundum quod imitantur ipsum', 'as they imitate Him').
st_sense(sensus(res_diversorum_generum), 'sicut res diversorum generum', 'as things of different genera').
st_sense(sensus(principium_omnium_generum), 'sicut id quod est extra omne genus et principium omnium generum',
                                   'as that which is outside every genus and the principle of all genera').
st_sense(sensus(secundum_eandem_rationem), 'secundum eandem rationem generis et speciei',
                                   'according to the same aspect of genus or species').
st_sense(sensus(secundum_analogiam),  'secundum analogiam tantum', 'according to analogy only').

%   ---------------------------------------------------------------- I q.5

st_adjective(really_distinct_from_being,
          la('ab ente secundum rem differens', 'ab ente secundum rem differens', 'ab ente secundum rem differens'),
          'really distinct from being', 'thing really distinct from being').
st_adjective(informing_being,
          la('per informationem entis dictus', 'per informationem entis dicta', 'per informationem entis dictum'),
          'said by the informing of being', 'thing said by the informing of being').
st_adjective(admitting_more_and_less,
          la('magis et minus suscipiens', 'magis et minus suscipiens', 'magis et minus suscipiens'),
          'admitting of more and less', 'thing admitting of more and less').
st_adjective(in_act, la('in actu', 'in actu', 'in actu'), 'in act', 'thing in act').
st_adjective(appetible, la(appetibilis, appetibilis, appetibile), 'desirable', 'desirable thing').

st_name(ratio_boni, 'ratio boni', 'goodness (as such)').
st_adjective(prior_in_idea_to_good,
          la('prior secundum rationem quam bonum', 'prior secundum rationem quam bonum',
             'prius secundum rationem quam bonum'),
          'prior in idea to goodness', 'thing prior in idea to goodness').
st_adjective(prior_in_idea_to_being,
          la('prior secundum rationem quam ens', 'prior secundum rationem quam ens',
             'prius secundum rationem quam ens'),
          'prior in idea to being', 'thing prior in idea to being').
st_adjective(named_before_being,
          la('ante ens nominatus', 'ante ens nominata', 'ante ens nominatum'),
          'named before being', 'thing named before being').
st_adjective(extending_to_more_than_being,
          la('ad plura quam ens se extendens', 'ad plura quam ens se extendens', 'ad plura quam ens se extendens'),
          'extending to more things than being', 'thing extending to more things than being').
st_adjective(more_universal_than_being,
          la('universalior quam ens', 'universalior quam ens', 'universalius quam ens'),
          'more universal than being', 'thing more universal than being').
st_noun(first_of_created_things, 'prima rerum creatarum', f, 'first of created things', the).
st_adjective(first_in_conception,
          la('primo in conceptione intellectus cadens', 'primo in conceptione intellectus cadens',
             'primo in conceptione intellectus cadens'),
          'first conceived by the intellect', 'thing first conceived by the intellect').

st_adjective(adding_to_being,
          la('aliquid supra ens addens', 'aliquid supra ens addens', 'aliquid supra ens addens'),
          'adding something to being', 'thing adding something to being').
st_adjective(contracting_being,
          la('ens contrahens', 'ens contrahens', 'ens contrahens'),
          'contracting being', 'thing contracting being').
st_noun(mathematical_thing, 'mathematicum', n, 'mathematical entity', a).

st_adjective(beautiful, la(pulcher, pulchra, pulchrum), 'beautiful', 'beautiful thing').
st_adjective(having_ratio_of_formal_cause,
          la('rationem causae formalis habens', 'rationem causae formalis habens', 'rationem causae formalis habens'),
          'having the aspect of a formal cause', 'thing having the aspect of a formal cause').
st_adjective(having_ratio_of_efficient_cause,
          la('rationem causae efficientis habens', 'rationem causae efficientis habens',
             'rationem causae efficientis habens'),
          'having the aspect of an efficient cause', 'thing having the aspect of an efficient cause').
st_adjective(having_ratio_of_final_cause,
          la('rationem causae finalis habens', 'rationem causae finalis habens', 'rationem causae finalis habens'),
          'having the aspect of a final cause', 'thing having the aspect of a final cause').
st_adjective(diffusive_of_itself,
          la('diffusivus sui', 'diffusiva sui', 'diffusivum sui'),
          'self-diffusive', 'self-diffusive thing').
st_noun(cause_of_our_being, 'causa quod sumus', f, 'cause of our existence', the).

st_name(mode_species_order, 'modus, species et ordo', 'mode, species and order').
st_adjective(consisting_in_mode_species_order,
          la('in modo, specie et ordine consistens', 'in modo, specie et ordine consistens',
             'in modo, specie et ordine consistens'),
          'consisting in mode, species and order', 'thing consisting in mode, species and order').
st_adjective(having_mode_species_order,
          la('modum, speciem et ordinem habens', 'modum, speciem et ordinem habens', 'modum, speciem et ordinem habens'),
          'having mode, species and order', 'thing having mode, species and order').
st_adjective(consisting_in_perfection,
          la('in perfectione consistens', 'in perfectione consistens', 'in perfectione consistens'),
          'consisting in perfection', 'thing consisting in perfection').
st_adjective(taking_away_good_totally,
          la('bonum totaliter tollens', 'bonum totaliter tollens', 'bonum totaliter tollens'),
          'altogether without good', 'thing altogether without good').
st_adjective(having_number_weight_measure,
          la('numerum, pondus et mensuram habens', 'numerum, pondus et mensuram habens',
             'numerum, pondus et mensuram habens'),
          'having number, weight and measure', 'thing having number, weight and measure').
st_noun(privation_of_some_esse, 'privatio alicuius esse', f, 'privation of some being', a).
st_noun(privation_of_some_mode_species_order, 'privatio alicuius modi, speciei et ordinis', f,
     'privation of some mode, species and order', a).

st_name(divisio_boni, 'divisio boni per honestum, utile et delectabile',
        'the division of good into the befitting, the useful and the pleasant').
st_name(utile, 'utile', 'the useful').
st_adjective(fitting, la(conveniens, conveniens, conveniens), 'fitting', 'fitting thing').
st_noun(division_within_one_predicament, 'divisio intra unum praedicamentum', f,
     'division within one predicament', a).
st_noun(division_by_opposites, 'divisio per opposita', f, 'division by opposites', a).
st_adjective(good_only_for_the_sake_of_another,
          la('non bonus nisi propter alterum', 'non bona nisi propter alterum', 'non bonum nisi propter alterum'),
          'good only for the sake of another', 'thing good only for the sake of another').
st_noun(division_by_the_terms_of_appetite, 'divisio secundum terminos motus appetitus', f,
     'division by the terms of the movement of the appetite', a).
st_noun(division_of_an_analogue, 'divisio analogi', f, 'division of an analogous term', a).

st_sense(sensus(secundum_rationem),   'secundum rationem', 'in idea').
st_sense(sensus(bonum_simpliciter),   'bonum simpliciter, secundum ultimum actum',
                                   'good simply, by the ultimate act').
st_sense(sensus(bonum_inquantum_ens), 'bonum inquantum est ens, secundum primum actum',
                                   'good as it is being, by the first act').
st_sense(sensus(in_ordine_causandi),  'in ordine causandi', 'in the order of causality').
st_sense(sensus(in_ordine_rationis),  'in ordine rationis', 'in the order of idea').
st_sense(sensus(secundum_causalitatem), 'secundum causalitatem', 'by causality').
st_sense(sensus(secundum_praedicationem), 'secundum praedicationem', 'by predication').
st_sense(sensus(per_accidens),        'per accidens', 'accidentally').
st_sense(sensus(per_se),              'per se', 'of itself').
st_sense(sensus(addens_naturam),      'addens aliquam quidditatem seu naturam',
                                   'adding some quiddity or nature').
st_sense(sensus(addens_rationem_tantum), 'addens rationem tantum', 'adding a notion only').
st_sense(sensus(inquantum_caret_esse), 'inquantum caret quodam esse', 'inasmuch as it lacks some being').
st_sense(sensus(inquantum_ens),       'inquantum est ens', 'inasmuch as it is being').
st_sense(sensus(in_potentia),         'in potentia', 'potentially').
st_sense(sensus(in_actu),             'in actu', 'actually').
st_sense(sensus(ens_rationis),        'separata secundum rationem tantum', 'separated in idea only').
st_sense(sensus(ens_reale),           'subsistentia separata secundum esse', 'subsisting separately in being').
st_sense(sensus(in_subiecto),         'in subiecto', 'in subject').
st_sense(sensus(ratione),             'ratione', 'logically').
st_sense(sensus(sicut_finis_movet),   'eo modo quo finis dicitur movere', 'in the way an end is said to move').
st_sense(sensus(sicut_agens),         'sicut agens', 'as an agent').
st_sense(sensus(deus_ut_agens),       'Deus ut causa efficiens', 'God as efficient cause').
st_sense(sensus(bonitas_ut_finis),    'bonitas Dei ut finis', 'the goodness of God as end').
st_sense(sensus(ens_inquantum_perfectum), 'ens inquantum est perfectum', 'being as it is perfect').
st_sense(sensus(ens_inquantum_ens),   'ens inquantum est ens', 'being as being').
st_sense(sensus(minor_quam_debuit),   'quia minora sunt quam esse debuerunt, aut non accommodantur',
                                   'because they are less than they ought to be, or not fitted').
st_sense(sensus(inquantum_modus),     'inquantum modus', 'as mode').
st_sense(sensus(per_comparationem_ad_corporalia), 'per comparationem ad corporalia',
                                   'in comparison with bodily things').
st_sense(sensus(bonum_ut_idem_subiecto_cum_ente), 'bonum inquantum est idem subiecto cum ente',
                                   'good as identical in subject with being').
st_sense(sensus(bonum_secundum_propriam_rationem), 'bonum secundum propriam rationem',
                                   'good according to its proper notion').
st_sense(sensus(per_oppositas_res),   'per oppositas res', 'by opposite things').
st_sense(sensus(per_oppositas_rationes), 'per oppositas rationes', 'by opposite aspects').

%   ---------------------------------------------------------------- I q.6

st_adjective(desired_by_all,
          la('ab omnibus appetitus', 'ab omnibus appetita', 'ab omnibus appetitum'),
          'desired by all', 'thing desired by all').
st_noun(highest_good, 'summum bonum', n, 'supreme good', the).
st_adjective(adding_to_good,
          la('aliquid supra bonum addens', 'aliquid supra bonum addens', 'aliquid supra bonum addens'),
          'adding something to good', 'thing adding something to good').
st_adjective(comparable_with_other_goods,
          la('cum aliis bonis comparabilis', 'cum aliis bonis comparabilis', 'cum aliis bonis comparabile'),
          'comparable with other good things', 'thing comparable with other good things').
st_noun(first_non_univocal_cause_of_all, 'prima causa omnium non univoca', f,
     'first cause of all things, not univocal', the).
st_adjective(having_good_most_excellently,
          la('bonum excellentissimo modo habens', 'bonum excellentissimo modo habens',
             'bonum excellentissimo modo habens'),
          'having good in the most excellent way', 'thing having good in the most excellent way').

st_adjective(good_by_essence,
          la('per suam essentiam bonus', 'per suam essentiam bona', 'per suam essentiam bonum'),
          'good by its essence', 'thing good by its essence').
st_adjective(one_by_essence,
          la('per suam essentiam unus', 'per suam essentiam una', 'per suam essentiam unum'),
          'one by its essence', 'thing one by its essence').
st_adjective(being_by_essence,
          la('per suam essentiam ens', 'per suam essentiam ens', 'per suam essentiam ens'),
          'a being by its essence', 'thing that is a being by its essence').
st_noun(goodness_of_a_thing, 'bonitas rei', f, 'goodness of a thing', the).
st_adjective(superadded_to_essence,
          la('essentiae superadditus', 'essentiae superaddita', 'essentiae superadditum'),
          'superadded to the essence', 'thing superadded to the essence').
st_adjective(having_threefold_perfection_by_essence,
          la('triplicem perfectionem per essentiam habens', 'triplicem perfectionem per essentiam habens',
             'triplicem perfectionem per essentiam habens'),
          'having the threefold perfection by its essence', 'thing having the threefold perfection by its essence').

st_adjective(good_by_divine_goodness_as_principle,
          la('bonitate divina sicut principio bonus', 'bonitate divina sicut principio bona',
             'bonitate divina sicut principio bonum'),
          'good by the divine goodness as by its principle', 'thing good by the divine goodness as by its principle').
st_adjective(formally_good_by_own_goodness,
          la('bonitate sua formaliter bonus', 'bonitate sua formaliter bona', 'bonitate sua formaliter bonum'),
          'formally good by its own goodness', 'thing formally good by its own goodness').
st_adjective(formally_good_by_divine_goodness,
          la('bonitate divina formaliter bonus', 'bonitate divina formaliter bona', 'bonitate divina formaliter bonum'),
          'formally good by the divine goodness', 'thing formally good by the divine goodness').
st_adjective(ordered_to_god,
          la('ad Deum ordinatus', 'ad Deum ordinata', 'ad Deum ordinatum'),
          'ordered to God', 'thing ordered to God').
st_adjective(being_by_divine_esse,
          la('per esse divinum ens', 'per esse divinum ens', 'per esse divinum ens'),
          'a being by the divine being', 'thing that is a being by the divine being').

st_sense(sensus(bonum_causatum),      'bonum causatum', 'caused good').
st_sense(sensus(bonum_ut_in_causa),   'bonum ut in causa', 'good as in its cause').
st_sense(sensus(additio_rei_absolutae), 'additio rei absolutae', 'the addition of an absolute thing').
st_sense(sensus(additio_relationis_tantum), 'additio relationis tantum', 'the addition of a relation only').
st_sense(sensus(bonum_per_essentiam), 'bonum per essentiam', 'good by essence').
st_sense(sensus(bonum_per_participationem), 'bonum per participationem', 'good by participation').
st_sense(sensus(exemplariter_effective_finaliter), 'sicut primo principio exemplari, effectivo et finali',
                                   'as by the first exemplar, effective and final principle').
st_sense(sensus(formaliter),          'formaliter', 'formally').

%   ---------------------------------------------------------------- I q.7

%   `infinite` is the divine attribute of the metaphysics, labelled
%   there; only its forms are given here.
lex(infinite, la, adj(infinitus, infinita, infinitum)).
lex(infinite, en, adj(infinite)).
lex(infinite, en, noun('infinite thing', an)).

st_adjective(having_quantity,
          la('quantitatem habens', 'quantitatem habens', 'quantitatem habens'),
          'having quantity', 'thing having quantity').
st_adjective(this_and_not_another,
          la('hoc et non aliud', 'hoc et non aliud', 'hoc et non aliud'),
          'this and not another', 'thing that is this and not another').
st_adjective(not_received_in_anything,
          la('non receptus in aliquo', 'non recepta in aliquo', 'non receptum in aliquo'),
          'not received in anything', 'thing not received in anything').
st_adjective(infinite_secundum_quid,
          la('infinitus secundum quid', 'infinita secundum quid', 'infinitum secundum quid'),
          'relatively infinite', 'relatively infinite thing').
st_adjective(having_infinite_power,
          la('virtutem infinitam habens', 'virtutem infinitam habens', 'virtutem infinitam habens'),
          'having infinite power', 'thing having infinite power').
st_noun(created_intellectual_substance, 'substantia intellectualis creata', f,
     'created intellectual substance', a).
st_adjective(from_a_principle,
          la('ex principio aliquo', 'ex principio aliquo', 'ex principio aliquo'),
          'from some principle', 'thing from some principle').
st_adjective(having_received_esse,
          la('esse receptum habens', 'esse receptum habens', 'esse receptum habens'),
          'having received being', 'thing having received being').
st_noun(magnitude, magnitudo, f, magnitude, a).
st_adjective(actually_infinite,
          la('actu infinitus', 'actu infinita', 'actu infinitum'),
          'actually infinite', 'actually infinite thing').
st_noun(line_of_the_geometer, 'linea quam geometra infinitam nominat', f,
     'line the geometer calls infinite', a).
st_adjective(repugnant_to_infinity,
          la('infinito repugnans', 'infinito repugnans', 'infinito repugnans'),
          'repugnant to infinity', 'thing repugnant to infinity').
st_adjective(divisible_to_infinity,
          la('in infinitum divisibilis', 'in infinitum divisibilis', 'in infinitum divisibile'),
          'infinitely divisible', 'infinitely divisible thing').
st_name(motion_and_time, 'motus et tempus', 'motion and time').
st_adjective(having_a_surface,
          la('superficiem habens', 'superficiem habens', 'superficiem habens'),
          'having a surface', 'thing having a surface').
st_adjective(having_quantity_determined_by_form,
          la('quantitatem per formam determinatam habens', 'quantitatem per formam determinatam habens',
             'quantitatem per formam determinatam habens'),
          'having a quantity determined by its form', 'thing having a quantity determined by its form').
st_adjective(infinite_by_addition,
          la('per additionem infinitus', 'per additionem infinita', 'per additionem infinitum'),
          'infinite by addition', 'thing infinite by addition').
st_adjective(wholly_in_act,
          la('tota in actu', 'tota in actu', 'totum in actu'),
          'wholly in act', 'thing wholly in act').
st_noun(multitude, multitudo, f, multitude, a).
st_adjective(infinite_in_potency,
          la('in potentia infinitus', 'in potentia infinita', 'in potentia infinitum'),
          'potentially infinite', 'potentially infinite thing').
st_noun(multitude_of_figures, 'multitudo figurarum', f, 'multitude of figures', a).
st_adjective(opposed_to_further_addition,
          la('additioni ulteriori oppositus', 'additioni ulteriori opposita', 'additioni ulteriori oppositum'),
          'opposed to further addition', 'thing opposed to further addition').
st_adjective(under_number,
          la('in numero dispositus', 'in numero disposita', 'in numero dispositum'),
          'ordered in number', 'thing ordered in number').
st_adjective(in_some_species_of_number,
          la('in aliqua specie numeri', 'in aliqua specie numeri', 'in aliqua specie numeri'),
          'in some species of number', 'thing in some species of number').
st_adjective(actually_infinite_all_at_once,
          la('actu infinitus totus simul', 'actu infinita tota simul', 'actu infinitum totum simul'),
          'actually infinite all at once', 'thing actually infinite all at once').

st_sense(sensus(infinitum_ex_parte_materiae), 'infinitum ex parte materiae', 'the infinite on the part of matter').
st_sense(sensus(infinitum_ex_parte_formae), 'infinitum ex parte formae', 'the infinite on the part of the form').
st_sense(sensus(distinctum_per_receptionem), 'distinctum quia receptum et terminatum in alio',
                                   'distinct as received and limited in another').
st_sense(sensus(distinctum_per_non_receptionem), 'distinctum ex hoc ipso quod non est receptum in aliquo',
                                   'distinct by the very fact that it is not received in anything').
st_sense(sensus(quodammodo),          'quodammodo', 'in a way').
st_sense(sensus(secundum_quid),       'secundum quid', 'relatively').
st_sense(sensus(linea_a_qua_subtrahi_potest), 'linea finita actu, a qua subtrahi potest quantum necesse est',
                                   'a line actually finite, from which as much as is needed can be taken').
st_sense(sensus(infinita_actu),       'linea infinita actu', 'a line actually infinite').
st_sense(sensus(magnitudo_in_communi), 'magnitudo in communi', 'magnitude in general').
st_sense(sensus(quaelibet_species_magnitudinis), 'quaelibet species magnitudinis',
                                   'any species of magnitude').
st_sense(sensus(successive),          'successive', 'successively').
st_sense(sensus(totum_simul),         'totum simul', 'all at once').

%   ---------------------------------------------------------------- I q.8

st_adjective(in_all_things,
          la('in omnibus rebus', 'in omnibus rebus', 'in omnibus rebus'),
          'in all things', 'thing in all things').
st_adjective(above_all_things,
          la('supra omnia', 'supra omnia', 'supra omnia'),
          'above all things', 'thing above all things').
st_adjective(contained_by_things,
          la('a rebus contentus', 'a rebus contenta', 'a rebus contentum'),
          'contained by things', 'thing contained by things').
st_noun(most_powerful_agent, 'agens virtuosissimum', n, 'most powerful agent', the).
st_adjective(acting_on_what_is_distant,
          la('in distans agens', 'in distans agens', 'in distans agens'),
          'acting on what is distant', 'thing acting on what is distant').
st_adjective(in_demons,
          la('in Daemonibus', 'in Daemonibus', 'in Daemonibus'),
          'in the demons', 'thing in the demons').
st_adjective(operating_in_all_things,
          la('in omnibus operans', 'in omnibus operans', 'in omnibus operans'),
          'operating in all things', 'thing operating in all things').
st_noun(cause_of_esse_in_all_things, 'causa esse in omnibus rebus', f,
     'cause of the being of all things', the).

st_adjective(everywhere, la(ubique, ubique, ubique), 'everywhere', 'thing everywhere').
st_adjective(in_place, la('in loco', 'in loco', 'in loco'), 'in place', 'thing in place').
st_adjective(in_every_place, la('in omni loco', 'in omni loco', 'in omni loco'),
          'in every place', 'thing in every place').
st_noun(indivisible_permanent, 'indivisibile in genere rerum permanentium', n,
     'indivisible thing among permanent things', an).
st_adjective(whole_in_one_place,
          la('totus alicubi', 'tota alicubi', 'totum alicubi'),
          'whole in one place', 'thing whole in one place').

st_name(modi_essendi_dei_in_rebus,
        'assignatio modorum quibus Deus est in rebus per essentiam, praesentiam et potentiam',
        'the assignment of the modes of God\'s existence in things by essence, presence and power').
st_adjective(of_the_essence_of_things,
          la('de essentia rerum', 'de essentia rerum', 'de essentia rerum'),
          'of the essence of things', 'thing of the essence of things').
st_adjective(in_all_things_by_essence,
          la('in omnibus per essentiam', 'in omnibus per essentiam', 'in omnibus per essentiam'),
          'in all things by essence', 'thing in all things by essence').
st_adjective(in_all_things_by_presence,
          la('in omnibus per praesentiam', 'in omnibus per praesentiam', 'in omnibus per praesentiam'),
          'in all things by presence', 'thing in all things by presence').
st_adjective(in_all_things_by_power,
          la('in omnibus per potentiam', 'in omnibus per potentiam', 'in omnibus per potentiam'),
          'in all things by power', 'thing in all things by power').
st_adjective(in_all_things_by_knowledge_and_will,
          la('in rebus per scientiam et voluntatem', 'in rebus per scientiam et voluntatem',
             'in rebus per scientiam et voluntatem'),
          'in things by knowledge and will', 'thing in things by knowledge and will').
st_adjective(containing_a_superfluous_member,
          la('aliquid superfluum continens', 'aliquid superfluum continens', 'aliquid superfluum continens'),
          'containing something superfluous', 'thing containing something superfluous').
st_noun(superadded_perfection, 'perfectio superaddita substantiae rei', f,
     'perfection added to the substance of a thing', a).
st_noun(ground_of_a_special_mode, 'ratio specialis modi essendi Deum in rebus', f,
     'ground of a special mode of God\'s being in things', a).

st_adjective(everywhere_primarily_and_per_se,
          la('ubique primo et per se', 'ubique primo et per se', 'ubique primo et per se'),
          'everywhere primarily and absolutely', 'thing everywhere primarily and absolutely').
st_noun(other_than_god, 'aliud a Deo', n, 'thing other than God', a).
st_adjective(everywhere_by_parts_or_by_accident,
          la('ubique secundum partes vel per accidens', 'ubique secundum partes vel per accidens',
             'ubique secundum partes vel per accidens'),
          'everywhere by its parts or by accident', 'thing everywhere by its parts or by accident').
st_noun(universal, universale, n, 'universal', a).
st_noun(number_of_the_universe, 'numerus totius universi', m, 'number of the whole universe', the).
st_noun(whole_universe, 'totum universum', n, 'whole universe', the).
st_noun(infinite_body, 'corpus infinitum', n, 'infinite body', an).
st_noun(soul_of_the_only_animal, 'anima unius solius animalis', f, 'soul of a sole animal', the).
st_noun(soul, anima, f, soul, a).
st_adjective(seeing_everywhere,
          la('quasi ubique videns', 'quasi ubique videns', 'quasi ubique videns'),
          'seeing as it were everywhere', 'thing seeing as it were everywhere').

st_sense(sensus(supra_secundum_locum), 'supra secundum locum', 'above in place').
st_sense(sensus(supra_per_excellentiam_naturae), 'supra per excellentiam suae naturae',
                                   'above by the excellence of its nature').
st_sense(sensus(corporalia),          'corporalia, quae sunt in aliquo sicut in continente',
                                   'bodily things, which are in another as in what contains them').
st_sense(sensus(spiritualia),         'spiritualia, quae continent ea in quibus sunt',
                                   'spiritual things, which contain that in which they are').
st_sense(sensus(per_media),           'per media', 'through media').
st_sense(sensus(immediate),           'immediate', 'immediately').
st_sense(sensus(absolute),            'absolute', 'absolutely').
st_sense(sensus(inquantum_sunt_res_quaedam), 'inquantum sunt res quaedam', 'inasmuch as they are things').
st_sense(sensus(per_contactum_quantitatis), 'per contactum quantitatis dimensivae',
                                   'by contact of dimensive quantity').
st_sense(sensus(per_contactum_virtutis), 'per contactum virtutis', 'by contact of power').
st_sense(sensus(indivisibile_terminus_continui), 'indivisibile quod est terminus continui',
                                   'the indivisible that is the term of a continuum').
st_sense(sensus(indivisibile_extra_genus_continui), 'indivisibile quod est extra genus continui',
                                   'the indivisible outside the genus of the continuum').
st_sense(sensus(totalitate_quantitatis), 'totum totalitate quantitatis', 'whole by totality of quantity').
st_sense(sensus(totalitate_essentiae), 'totum totalitate essentiae', 'whole by totality of essence').
st_sense(sensus(secundum_diversum_esse), 'secundum diversum esse', 'not according to the same being').
st_sense(sensus(secundum_idem_esse),  'secundum idem esse', 'according to the same being').
st_sense(sensus(per_accidens_et_secundum_partes), 'per accidens et secundum partem',
                                   'accidentally and by parts').
st_sense(sensus(primo_et_per_se),     'primo et per se', 'primarily and absolutely').
st_sense(sensus(secundum_partes),     'secundum partes', 'by its parts').
st_sense(sensus(primo_sed_per_accidens), 'primo quidem, sed per accidens', 'primarily, but accidentally').
st_sense(sensus(ex_parte_videntis),   'alicubi ex parte videntis', '"somewhere" on the part of the seer').
st_sense(sensus(ex_parte_obiecti),    'alicubi ex parte obiecti', '"somewhere" on the part of the object').

%   ---------------------------------------------------------------- I q.9

st_adjective(mutable, la(mutabilis, mutabilis, mutabile), 'mutable', 'mutable thing').
st_adjective(moving_itself, la('movens seipsum', 'movens seipsum', 'movens seipsum'),
          'moving itself', 'thing that moves itself').
st_name(divine_wisdom, 'ipsa sapientia', 'wisdom itself').
st_adjective(drawing_near_and_receding,
          la('appropinquans et elongans', 'appropinquans et elongans', 'appropinquans et elongans'),
          'drawing near and receding', 'thing that draws near and recedes').
st_adjective(in_potency_in_some_way,
          la('aliquo modo in potentia', 'aliquo modo in potentia', 'aliquo modo in potentia'),
          'in some way in potentiality', 'thing in some way in potentiality').
st_adjective(acquiring_something_new,
          la('aliquid acquirens', 'aliquid acquirens', 'aliquid acquirens'),
          'acquiring something new', 'thing acquiring something new').
st_adjective(having_matter, la('materiam habens', 'materiam habens', 'materiam habens'),
          'having matter', 'thing having matter').
st_adjective(having_reached_the_last_end,
          la('ad ultimum finem perveniens', 'ad ultimum finem perveniens', 'ad ultimum finem perveniens'),
          'having attained the last end', 'thing that has attained its last end').
st_adjective(variable, la(variabilis, variabilis, variabile), 'variable', 'variable thing').
st_adjective(mutable_by_a_potency_in_another,
          la('per potentiam in altero mutabilis', 'per potentiam in altero mutabilis',
             'per potentiam in altero mutabile'),
          'mutable by a potency in another', 'thing mutable by a potency in another').
st_adjective(mutable_by_a_potency_in_itself,
          la('per potentiam in ipso mutabilis', 'per potentiam in ipso mutabilis', 'per potentiam in ipso mutabile'),
          'mutable by a potency in itself', 'thing mutable by a potency in itself').

st_sense(sensus(motus_ut_operatio),   'motus large, omnis operatio', 'movement in the wide sense, any operation').
st_sense(sensus(motus_proprie),       'motus proprie', 'movement properly').
st_sense(sensus(similitudinarie),     'similitudinarie', 'by similitude').
st_sense(sensus(metaphorice),         'metaphorice', 'metaphorically').
st_sense(sensus(mutabile_secundum_esse), 'mutabile secundum esse substantiale vel accidentale',
                                   'mutable in substantial or accidental being').
st_sense(sensus(mutabile_quocumque_modo), 'mutabile quocumque modo', 'mutable in any way').
st_sense(sensus(quantum_ad_electionem), 'quantum ad electionem', 'as to choice').
st_sense(sensus(quantum_ad_locum),    'quantum ad locum', 'as to place').
st_sense(sensus(ut_subiectum_variationis), 'ut subiectum variationis', 'as the subject of variation').
st_sense(sensus(inquantum_subiectum_secundum_eas_variatur), 'inquantum subiectum secundum eas variatur',
                                   'as the subject varies according to them').

%   ---------------------------------------------------------------- I q.10

st_adjective(eternal, la(aeternus, aeterna, aeternum), 'eternal', 'eternal thing').
st_name(eternity, aeternitas, 'eternity').
st_name(time, tempus, 'time').
st_name(aevum, aevum, 'aeviternity').
st_name(definitio_aeternitatis, 'definitio aeternitatis: interminabilis vitae tota simul et perfecta possessio',
        'the definition of eternity: the simultaneously-whole and perfect possession of interminable life').
st_adjective(expressing_interminability_and_simultaneity,
          la('interminabilitatem et totam simultatem exprimens', 'interminabilitatem et totam simultatem exprimens',
             'interminabilitatem et totam simultatem exprimens'),
          'expressing interminability and simultaneous wholeness',
          'thing expressing interminability and simultaneous wholeness').
st_adjective(defining_by_negation,
          la('per negationem definiens', 'per negationem definiens', 'per negationem definiens'),
          'defining by negation', 'thing defining by negation').
st_adjective(naming_life_rather_than_being,
          la('vitam magis quam esse ponens', 'vitam magis quam esse ponens', 'vitam magis quam esse ponens'),
          'naming life rather than being', 'thing naming life rather than being').
st_adjective(ascribing_parts_to_eternity,
          la('partes aeternitati attribuens', 'partes aeternitati attribuens', 'partes aeternitati attribuens'),
          'ascribing parts to eternity', 'thing ascribing parts to eternity').
st_adjective(having_many_days,
          la('plures dies habens', 'plures dies habens', 'plures dies habens'),
          'having many days', 'thing having many days').
st_adjective(whole_at_once, la('totus simul', 'tota simul', 'totum simul'),
          'simultaneously whole', 'simultaneously whole thing').
st_adjective(calling_eternity_a_possession,
          la('aeternitatem possessionem dicens', 'aeternitatem possessionem dicens', 'aeternitatem possessionem dicens'),
          'calling eternity a possession', 'thing calling eternity a possession').
st_adjective(before_and_after_eternity,
          la('ante et post aeternitatem', 'ante et post aeternitatem', 'ante et post aeternitatem'),
          'before and after eternity', 'thing before and after eternity').
st_adjective(measured, la(mensuratus, mensurata, mensuratum), 'measured', 'thing measured').
st_adjective(varying_by_past_present_future,
          la('per praesens, praeteritum et futurum variatus', 'per praesens, praeteritum et futurum variata',
             'per praesens, praeteritum et futurum variatum'),
          'varying by present, past and future', 'thing varying by present, past and future').
st_noun(fire_of_hell, 'ignis Inferni', m, 'fire of hell', the).
st_noun(principle_of_demonstration, 'principium demonstrationis', n, 'principle of demonstration', a).
st_adjective(having_a_beginning, la('exordium habens', 'exordium habens', 'exordium habens'),
          'having a beginning', 'thing having a beginning').
st_noun(measure_of_one_genus_with_time, 'mensura unius generis cum tempore', f,
     'measure of the same genus as time', a).
st_name(now_of_time, 'nunc temporis', 'the "now" of time').
st_noun(measure_of_all_esse, 'mensura omnis esse', f, 'measure of every being', the).
st_noun(measure_of_corruptible_esse, 'mensura esse rerum corruptibilium', f,
     'measure of the being of corruptible things', the).
st_adjective(having_before_and_after,
          la('prius et posterius habens', 'prius et posterius habens', 'prius et posterius habens'),
          'having before and after', 'thing having before and after').
st_noun(measure_of_spiritual_substances, 'mensura spiritualium substantiarum', f,
     'measure of spiritual substances', the).
st_noun(aeviternal, aeviternum, n, 'aeviternal thing', an).
st_adjective(necessarily_future,
          la('necessario futurus', 'necessario futura', 'necessario futurum'),
          'necessarily future', 'thing necessarily future').
st_adjective(compatible_with_before_and_after,
          la('secum prius et posterius compatiens', 'secum prius et posterius compatiens',
             'secum prius et posterius compatiens'),
          'admitting of before and after', 'thing admitting of before and after').
st_adjective(not_finished_by_time,
          la('non finitus tempore', 'non finita tempore', 'non finitum tempore'),
          'not finished by time', 'thing not finished by time').
st_adjective(of_one_genus_of_nature,
          la('unius generis naturae', 'unius generis naturae', 'unius generis naturae'),
          'of one genus of nature', 'thing of one genus of nature').
st_adjective(beginning_together, la('simul incipiens', 'simul incipiens', 'simul incipiens'),
          'beginning together', 'thing beginning together').
st_adjective(dependent_on_one_another,
          la('ab invicem dependens', 'ab invicem dependens', 'ab invicem dependens'),
          'dependent on one another', 'thing dependent on one another').
st_adjective(having_intransmutable_esse,
          la('esse intransmutabile habens', 'esse intransmutabile habens', 'esse intransmutabile habens'),
          'having unchangeable being', 'thing having unchangeable being').
st_noun(temporal_thing, temporale, n, 'temporal thing', a).
st_adjective(measure_by_what_is_simpler,
          la('per id quod simplicius est mensura', 'per id quod simplicius est mensura',
             'per id quod simplicius est mensura'),
          'a measure by what is simpler', 'thing that is a measure by what is simpler').

st_sense(sensus(negatio_de_essentia), 'negatio quae est de essentia', 'negation as of the essence').
st_sense(sensus(negatio_propter_modum_intelligendi), 'negatio propter modum intellectus nostri',
                                   'negation because of the way our intellect knows').
st_sense(sensus(duratio_secundum_esse), 'duratio quae respicit esse tantum', 'duration as regarding existence only').
st_sense(sensus(duratio_secundum_operationem), 'duratio quae attenditur secundum operationem',
                                   'duration as regarding operation').
st_sense(sensus(totum_quod_habet_partes), 'totum quod habet partes', 'whole as having parts').
st_sense(sensus(totum_cui_nihil_deest), 'totum inquantum nihil ei deest', 'whole as wanting nothing').
st_sense(sensus(possessio_proprie),   'possessio proprie', 'possession properly').
st_sense(sensus(possessio_ad_designandam_immutabilitatem), 'possessio ad designandam immutabilitatem et indeficientiam',
                                   'possession as designating immutability and indefectibility').
st_sense(sensus(secundum_apprehensionem_nostram), 'secundum apprehensionem nostram', 'according to our apprehension').
st_sense(sensus(aeternitas_participata), 'aeternitas participata', 'eternity as participated').
st_sense(sensus(aeternitas_vere_et_proprie), 'aeternitas vere et proprie', 'eternity truly and properly').
st_sense(sensus(inquantum_aeternitas_includit_omnia_tempora), 'inquantum eius aeternitas omnia tempora includit',
                                   'as His eternity includes all times').
st_sense(sensus(quod_ipse_varietur),  'quod ipse varietur per praesens, praeteritum et futurum',
                                   'as if He were altered through present, past and future').
st_sense(sensus(propter_interminabilitatem_tantum), 'propter interminabilitatem tantum', 'only because it never ends').
st_sense(sensus(in_intellectu_divino), 'ut sunt in intellectu aeterno, qui est intellectus divinus solus',
                                   'as they are in the eternal intellect, which is the divine intellect alone').
st_sense(sensus(extra_deum),          'ut sunt extra Deum', 'as they are outside God').
st_sense(sensus(idem_subiecto),       'idem subiecto', 'the same in subject').
st_sense(sensus(idem_ratione),        'idem ratione', 'the same in aspect').
st_sense(sensus(esse_permanens),      'esse permanens', 'permanent being').
st_sense(sensus(esse_transmutabile),  'esse transmutabile', 'changeable being').
st_sense(sensus(quantum_ad_affectiones), 'quantum ad affectiones et intelligentias',
                                   'as regards their affections and intellections').
st_sense(sensus(quantum_ad_esse_naturale), 'quantum ad esse naturale', 'as regards their natural being').
st_sense(sensus(aevum_pro_saeculo),   'aevum pro saeculo, periodo durationis', 'aeviternity taken for an age, a period of duration').
st_sense(sensus(aevum_proprie),       'aevum proprie', 'aeviternity properly').

%   ---------------------------------------------------------------- I q.11

st_adjective(adding_a_thing_to_being,
          la('rem aliquam supra ens addens', 'rem aliquam supra ens addens', 'rem aliquam supra ens addens'),
          'adding a reality to being', 'thing adding a reality to being').
st_adjective(in_a_determinate_genus,
          la('in genere determinato', 'in genere determinato', 'in genere determinato'),
          'in a determinate genus', 'thing in a determinate genus').
st_adjective(dividing_something_common,
          la('aliquod commune dividens', 'aliquod commune dividens', 'aliquod commune dividens'),
          'dividing something common', 'thing dividing something common').
st_name(saying_being_one, 'dicere ens unum', 'to say "being one"').
st_adjective(nugatory, la(nugatorius, nugatoria, nugatorium), 'nugatory', 'nugatory thing').
st_adjective(adding_only_the_negation_of_division,
          la('tantum negationem divisionis addens', 'tantum negationem divisionis addens',
             'tantum negationem divisionis addens'),
          'adding only the negation of division', 'thing adding only the negation of division').
st_adjective(undivided, la(indivisus, indivisa, indivisum), 'undivided', 'undivided thing').
st_adjective(adding_something_in_idea_to_being,
          la('aliquid secundum rationem supra ens addens', 'aliquid secundum rationem supra ens addens',
             'aliquid secundum rationem supra ens addens'),
          'adding an idea to being', 'thing adding an idea to being').
st_adjective(opposed_to_many,
          la('multis oppositus', 'multis opposita', 'multis oppositum'),
          'opposed to many', 'thing opposed to many').
st_adjective(predicated_of_multitude,
          la('de multitudine praedicatus', 'de multitudine praedicata', 'de multitudine praedicatum'),
          'predicated of multitude', 'thing predicated of multitude').
st_adjective(constituting_multitude,
          la('multitudinem constituens', 'multitudinem constituens', 'multitudinem constituens'),
          'constituting multitude', 'thing constituting multitude').
st_name(few, paucum, 'few').
st_adjective(defined_by_multitude,
          la('per multitudinem definitus', 'per multitudinem definita', 'per multitudinem definitum'),
          'defined by multitude', 'thing defined by multitude').
st_adjective(having_a_notion_opposed_to_multitude,
          la('rationem multitudini oppositam habens', 'rationem multitudini oppositam habens',
             'rationem multitudini oppositam habens'),
          'having an idea opposed to that of multitude', 'thing having an idea opposed to that of multitude').
st_adjective(one_convertible_with_being,
          la('unus ut convertitur cum ente', 'una ut convertitur cum ente', 'unum ut convertitur cum ente'),
          'one as one is convertible with being', 'thing one as one is convertible with being').
st_name(world, mundus, 'the world').
st_adjective(ordered_to_one, la('ad unum ordinatus', 'ad unum ordinata', 'ad unum ordinatum'),
          'ordered to one', 'thing ordered to one').
st_adjective(maximally_one, la('maxime unus', 'maxime una', 'maxime unum'),
          'supremely one', 'thing supremely one').
st_adjective(said_by_privation,
          la('secundum privationem dictus', 'secundum privationem dicta', 'secundum privationem dictum'),
          'so called from a privation', 'thing so called from a privation').
st_name(point_and_unit, 'punctus et unitas', 'the point and unity').
st_adjective(maximally_undivided, la('maxime indivisus', 'maxime indivisa', 'maxime indivisum'),
          'supremely undivided', 'thing supremely undivided').

st_sense(sensus(unum_principium_numeri), 'unum quod est principium numeri', 'the one that is the principle of number').
st_sense(sensus(unum_convertibile_cum_ente), 'unum quod convertitur cum ente', 'the one convertible with being').
st_sense(sensus(dividens_per_rem),    'dividens per rem additam', 'dividing by an added reality').
st_sense(sensus(dividens_per_rationem), 'dividens per rationem tantum', 'dividing by an idea only').
st_sense(sensus(privationes_formarum_specialium), 'privationes formarum specialium',
                                   'privations of special forms').
st_sense(sensus(privatio_entis),      'privatio entis, quae fundatur in ente', 'privation of being, founded in being').
st_sense(sensus(totum_homogeneum),    'totum homogeneum', 'a homogeneous whole').
st_sense(sensus(totum_heterogeneum),  'totum heterogeneum', 'a heterogeneous whole').
st_sense(sensus(secundum_errorem_colentium), 'secundum errorem eorum qui multos deos colebant',
                                   'according to the error of those who worshipped many gods').
st_sense(sensus(secundum_veritatem),  'secundum veritatem', 'in truth').
st_sense(sensus(privatio_secundum_se), 'privatio secundum se', 'privation in itself').
st_sense(sensus(secundum_quod_oppositum_recipit), 'secundum quod eius oppositum recipit magis et minus',
                                   'as its opposite admits of more and less').
st_sense(sensus(substantia_simplex),  'substantia simplex', 'a simple substance').
st_sense(sensus(substantia_ex_multis_composita), 'substantia ex multis composita', 'a substance composed of many').

%   ---------------------------------------------------------------- I q.12

st_noun(created_intellect, 'intellectus creatus', m, 'created intellect', a).
st_noun(intellect_seeing_gods_essence, 'intellectus Dei essentiam videns', m,
     'intellect seeing the essence of God', an).
st_noun(thing_seen_in_god, 'res in Deo visa', f, 'thing seen in God', a).
st_noun(man_in_this_life, 'homo in hac vita mortali sensibus carnis utens', m,
     'man in this mortal life using the senses of the flesh', a).
st_noun(glorified_eye, 'oculus glorificatus', m, 'glorified eye', a).
st_name(light_of_glory, 'lumen gloriae', 'the light of glory').
st_name(cognitio_dei_per_gratiam, 'cognitio Dei per gratiam', 'the knowledge of God by grace').

st_adjective(able_to_see_gods_essence,
          la('Dei essentiam videre potens', 'Dei essentiam videre potens', 'Dei essentiam videre potens'),
          'able to see the essence of God', 'thing able to see the essence of God').
st_adjective(maximally_knowable_in_itself,
          la('secundum se maxime cognoscibilis', 'secundum se maxime cognoscibilis',
             'secundum se maxime cognoscibile'),
          'supremely knowable in itself', 'thing supremely knowable in itself').
st_adjective(unknown_in_itself,
          la('secundum se ignotus', 'secundum se ignota', 'secundum se ignotum'),
          'unknown in itself', 'thing unknown in itself').
st_adjective(infinite_by_form,
          la('ex parte formae infinitus', 'ex parte formae infinita', 'ex parte formae infinitum'),
          'infinite on the part of the form', 'thing infinite on the part of the form').
st_adjective(attaining_beatitude,
          la('beatitudinem consequens', 'beatitudinem consequens', 'beatitudinem consequens'),
          'attaining beatitude', 'thing that attains beatitude').
st_adjective(seen_through_a_created_likeness,
          la('per similitudinem creatam visus', 'per similitudinem creatam visa', 'per similitudinem creatam visum'),
          'seen through a created likeness', 'thing seen through a created likeness').
st_adjective(seen_in_a_mirror,
          la('per speculum et in aenigmate visus', 'per speculum et in aenigmate visa',
             'per speculum et in aenigmate visum'),
          'seen through a glass and in a dark manner', 'thing seen through a glass and in a dark manner').
st_adjective(actually_understood_by_created_intellect,
          la('ab intellectu creato actu intellectus', 'ab intellectu creato actu intellecta',
             'ab intellectu creato actu intellectum'),
          'actually understood by a created intellect', 'thing actually understood by a created intellect').
st_adjective(visible_by_sense,
          la('sensu visibilis', 'sensu visibilis', 'sensu visibile'),
          'visible by sense', 'thing visible by sense').
st_adjective(seen_by_imaginary_vision,
          la('visione imaginaria visus', 'visione imaginaria visa', 'visione imaginaria visum'),
          'seen by imaginary vision', 'thing seen by imaginary vision').
st_adjective(seeing_incorporeal_things,
          la('incorporalia videns', 'incorporalia videns', 'incorporalia videns'),
          'seeing incorporeal things', 'thing that sees incorporeal things').
st_adjective(seeing_gods_essence_by_natural_powers,
          la('per sua naturalia Dei essentiam videns', 'per sua naturalia Dei essentiam videns',
             'per sua naturalia Dei essentiam videns'),
          'seeing the essence of God by its natural powers', 'thing seeing the essence of God by its natural powers').
st_adjective(knowing_by_nature_a_pure_mirror_of_god,
          la('speculum purum Dei naturaliter intelligens', 'speculum purum Dei naturaliter intelligens',
             'speculum purum Dei naturaliter intelligens'),
          'naturally understanding a pure mirror of God', 'thing naturally understanding a pure mirror of God').
st_adjective(having_a_defective_intellect,
          la('intellectum deficientem habens', 'intellectum deficientem habens', 'intellectum deficientem habens'),
          'having a defective intellect', 'thing having a defective intellect').
st_adjective(raised_somewhat_above_matter,
          la('a materia aliqualiter elevatus', 'a materia aliqualiter elevata', 'a materia aliqualiter elevatum'),
          'raised somewhat above matter', 'thing raised somewhat above matter').
st_adjective(elevable_by_grace,
          la('per gratiam ultra suam naturam elevabilis', 'per gratiam ultra suam naturam elevabilis',
             'per gratiam ultra suam naturam elevabile'),
          'able to be raised above its nature by grace', 'thing able to be raised above its nature by grace').
st_adjective(seen_under_a_created_light,
          la('sub lumine creato visus', 'sub lumine creato visa', 'sub lumine creato visum'),
          'seen under a created light', 'thing seen under a created light').
st_adjective(seen_above_the_nature_of_the_created_intellect,
          la('supra naturam intellectus creati visus', 'supra naturam intellectus creati visa',
             'supra naturam intellectus creati visum'),
          'seen above the nature of the created intellect', 'thing seen above the nature of the created intellect').
st_adjective(seen_through_a_medium,
          la('per medium visus', 'per medium visa', 'per medium visum'),
          'seen through a medium', 'thing seen through a medium').
st_adjective(seen_by_essence,
          la('per suam essentiam visus', 'per suam essentiam visa', 'per suam essentiam visum'),
          'seen in its essence', 'thing seen in its essence').
st_adjective(making_deiform,
          la('creaturam deiformem faciens', 'creaturam deiformem faciens', 'creaturam deiformem faciens'),
          'making the creature deiform', 'thing making the creature deiform').
st_adjective(natural_to_some_creature,
          la('alicui creaturae naturalis', 'alicui creaturae naturalis', 'alicui creaturae naturale'),
          'natural to some creature', 'thing natural to some creature').
st_adjective(seeing_more_perfectly,
          la('Deum alio perfectius videns', 'Deum alio perfectius videns', 'Deum alio perfectius videns'),
          'seeing God more perfectly than another', 'thing seeing God more perfectly than another').
st_adjective(having_more_light_of_glory,
          la('plus de lumine gloriae participans', 'plus de lumine gloriae participans',
             'plus de lumine gloriae participans'),
          'participating more of the light of glory', 'thing participating more of the light of glory').
st_adjective(seeing_god_as_he_is,
          la('Deum sicuti est videns', 'Deum sicuti est videns', 'Deum sicuti est videns'),
          'seeing God as He is', 'thing seeing God as He is').
st_adjective(understanding_one_and_the_same_thing,
          la('unam et eandem rem intelligens', 'unam et eandem rem intelligens', 'unam et eandem rem intelligens'),
          'understanding one and the same thing', 'thing understanding one and the same thing').
st_adjective(differing_by_object_or_faculty,
          la('ex parte obiecti vel facultatis differens', 'ex parte obiecti vel facultatis differens',
             'ex parte obiecti vel facultatis differens'),
          'differing on the part of the object or of the faculty',
          'thing differing on the part of the object or of the faculty').
st_adjective(comprehending_god,
          la('Deum comprehendens', 'Deum comprehendens', 'Deum comprehendens'),
          'comprehending God', 'thing that comprehends God').
st_adjective(seeing_god_whole,
          la('Deum totum videns', 'Deum totum videns', 'Deum totum videns'),
          'seeing God whole', 'thing that sees God whole').
st_adjective(seeing_god_totally,
          la('Deum totaliter videns', 'Deum totaliter videns', 'Deum totaliter videns'),
          'seeing God wholly', 'thing that sees God wholly').
st_adjective(knowing_infinitely,
          la('infinite cognoscens', 'infinite cognoscens', 'infinite cognoscens'),
          'knowing infinitely', 'thing that knows infinitely').
st_adjective(seeing_all_in_god,
          la('omnia quae Deus facit vel facere potest in eo videns',
             'omnia quae Deus facit vel facere potest in eo videns',
             'omnia quae Deus facit vel facere potest in eo videns'),
          'seeing in God all that He does or can do', 'thing seeing in God all that He does or can do').
st_adjective(seeing_god,
          la('Deum videns', 'Deum videns', 'Deum videns'),
          'seeing God', 'thing that sees God').
st_adjective(having_natural_desire_at_rest,
          la('naturale desiderium quietatum habens', 'naturale desiderium quietatum habens',
             'naturale desiderium quietatum habens'),
          'having its natural desire at rest', 'thing having its natural desire at rest').
st_adjective(ignorant_of_future_contingents,
          la('futura contingentia et cogitationes cordium nesciens',
             'futura contingentia et cogitationes cordium nesciens',
             'futura contingentia et cogitationes cordium nesciens'),
          'ignorant of future contingents and the thoughts of hearts',
          'thing ignorant of future contingents and the thoughts of hearts').
st_adjective(seen_through_its_own_species,
          la('per propriam speciem visus', 'per propriam speciem visa', 'per propriam speciem visum'),
          'seen through a species of its own', 'thing seen through a species of its own').
st_adjective(known_by_a_created_intellect,
          la('ab intellectu creato cognitus', 'ab intellectu creato cognita', 'ab intellectu creato cognitum'),
          'known by a created intellect', 'thing known by a created intellect').
st_adjective(remembered_after_being_seen,
          la('post visionem memoriter retentus', 'post visionem memoriter retenta', 'post visionem memoriter retentum'),
          'remembered after it was seen', 'thing remembered after it was seen').
st_adjective(seen_through_the_divine_essence,
          la('per ipsam essentiam divinam visus', 'per ipsam essentiam divinam visa',
             'per ipsam essentiam divinam visum'),
          'seen through the divine essence itself', 'thing seen through the divine essence itself').
st_adjective(seen_simultaneously,
          la('simul visus', 'simul visa', 'simul visum'),
          'seen all at once', 'thing seen all at once').
st_adjective(seen_through_one_species,
          la('per unam speciem visus', 'per unam speciem visa', 'per unam speciem visum'),
          'seen through one species', 'thing seen through one species').
st_adjective(understood_by_an_angel,
          la('ab Angelo intellectus', 'ab Angelo intellecta', 'ab Angelo intellectum'),
          'understood by an angel', 'thing understood by an angel').
st_adjective(seen_successively,
          la('successive visus', 'successive visa', 'successive visum'),
          'seen successively', 'thing seen successively').
st_adjective(seeing_gods_essence,
          la('Dei essentiam videns', 'Dei essentiam videns', 'Dei essentiam videns'),
          'seeing the essence of God', 'thing that sees the essence of God').
st_adjective(seeing_god_face_to_face,
          la('Deum facie ad faciem videns', 'Deum facie ad faciem videns', 'Deum facie ad faciem videns'),
          'seeing God face to face', 'thing that sees God face to face').
st_adjective(knowing_naturally_only_forms_in_matter,
          la('naturaliter non nisi formas in materia cognoscens',
             'naturaliter non nisi formas in materia cognoscens',
             'naturaliter non nisi formas in materia cognoscens'),
          'naturally knowing only what has its form in matter',
          'thing naturally knowing only what has its form in matter').
st_adjective(knowing_all_things_in_god,
          la('omnia in Deo cognoscens', 'omnia in Deo cognoscens', 'omnia in Deo cognoscens'),
          'knowing all things in God', 'thing that knows all things in God').
st_adjective(in_our_soul_as_intelligible,
          la('in anima nostra per essentiam sicut intelligibile in intellectu existens',
             'in anima nostra per essentiam sicut intelligibile in intellectu existens',
             'in anima nostra per essentiam sicut intelligibile in intellectu existens'),
          'in our soul by its essence as the intelligible in the intellect',
          'thing in our soul by its essence as the intelligible in the intellect').
st_adjective(knowable_by_natural_reason,
          la('per rationem naturalem cognoscibilis', 'per rationem naturalem cognoscibilis',
             'per rationem naturalem cognoscibile'),
          'knowable by natural reason', 'thing knowable by natural reason').
st_adjective(known_from_sensible_effects,
          la('ex effectibus sensibilibus cognitus', 'ex effectibus sensibilibus cognita',
             'ex effectibus sensibilibus cognitum'),
          'known from sensible effects', 'thing known from sensible effects').
st_adjective(known_through_a_phantasm,
          la('per phantasma cognitus', 'per phantasma cognita', 'per phantasma cognitum'),
          'known through a phantasm', 'thing known through a phantasm').
st_adjective(knowable_to_good_and_wicked,
          la('bonis et malis cognoscibilis', 'bonis et malis cognoscibilis', 'bonis et malis cognoscibile'),
          'knowable to the good and the wicked alike', 'thing knowable to the good and the wicked alike').
st_adjective(helped_in_light_and_phantasms,
          la('lumine confortato et phantasmatibus divinitus formatis iuvatus',
             'lumine confortato et phantasmatibus divinitus formatis iuvata',
             'lumine confortato et phantasmatibus divinitus formatis iuvatum'),
          'helped by a strengthened light and divinely formed phantasms',
          'thing helped by a strengthened light and divinely formed phantasms').
st_adjective(more_perfect_than_natural_knowledge,
          la('cognitione naturali perfectior', 'cognitione naturali perfectior', 'cognitione naturali perfectius'),
          'more perfect than natural knowledge', 'thing more perfect than natural knowledge').
st_adjective(ignorant_of_what_god_is,
          la('de Deo quid est ignorans', 'de Deo quid est ignorans', 'de Deo quid est ignorans'),
          'ignorant of what God is', 'thing ignorant of what God is').
st_adjective(proceeding_through_phantasms,
          la('per phantasmata procedens', 'per phantasmata procedens', 'per phantasmata procedens'),
          'proceeding through phantasms', 'thing proceeding through phantasms').
st_adjective(adhering_by_faith,
          la('per fidem Deo adhaerens', 'per fidem Deo adhaerens', 'per fidem Deo adhaerens'),
          'adhering to God by faith', 'thing adhering to God by faith').
st_adjective(proportioned_to_god,
          la('Deo proportionatus', 'Deo proportionata', 'Deo proportionatum'),
          'proportioned to God', 'thing proportioned to God').

st_sense(sensus(de_visione_comprehensionis), 'de visione comprehensionis', 'of the vision of comprehension').
st_sense(sensus(de_visione_simplici),  'de visione simpliciter', 'of vision simply').
st_sense(sensus(supra_omne_existens),  'supra omne existens, inquantum est suum esse',
                                   'above all that exists, as being His own being').
st_sense(sensus(nullo_modo_existens),  'quasi nullo modo existens', 'as if in no way existing').
st_sense(sensus(proportio_quantitatis), 'proportio ut certa habitudo unius quantitatis ad alteram',
                                   'proportion as a certain relation of one quantity to another').
st_sense(sensus(quaelibet_habitudo),   'proportio ut quaelibet habitudo unius ad alterum',
                                   'proportion as any relation of one thing to another').
st_sense(sensus(similitudo_luminis_gloriae), 'similitudo per participationem luminis gloriae',
                                   'likeness by participation of the light of glory').
st_sense(sensus(similitudo_repraesentans_essentiam), 'similitudo per quam essentia Dei videatur',
                                   'a likeness through which the essence of God is seen').
st_sense(sensus(in_via),               'de cognitione Dei quae habetur in via',
                                   'of the knowledge of God had in this life').
st_sense(sensus(in_patria),            'de visione Dei in patria', 'of the vision of God in heaven').
st_sense(sensus(forma_quae_non_est_suum_esse), 'de formis intelligibilibus quae non sunt suum esse',
                                   'of intelligible forms which are not their own being').
st_sense(sensus(essentia_quae_est_ipsum_esse), 'de divina essentia, quae est ipsum esse',
                                   'of the divine essence, which is being itself').
st_sense(sensus(oculo_mentis),         'oculo mentis', 'with the eye of the mind').
st_sense(sensus(oculo_carnis),         'oculo carnis', 'with the eye of the flesh').
st_sense(sensus(inquirendo_sub_conditione), 'inquirendo et sub conditione', 'by way of inquiry and conditionally').
st_sense(sensus(determinando),         'determinando', 'by way of settled assertion').
st_sense(sensus(in_figura_repraesentante), 'in figura Deum repraesentante', 'in a figure representing God').
st_sense(sensus(in_ipsa_essentia_divina), 'in ipsa essentia divina', 'in the divine essence itself').
st_sense(sensus(per_similitudinem_creatam), 'per similitudinem creatam', 'through a created likeness').
st_sense(sensus(privative),            'defectus privative acceptus', 'defect taken privatively').
st_sense(sensus(negative),             'defectus negative acceptus', 'defect taken negatively').
st_sense(sensus(ex_parte_obiecti_intelligibilis), 'ut obiectum fiat intelligibile',
                                   'that the object may become intelligible').
st_sense(sensus(ut_intellectus_fiat_potens), 'ut intellectus fiat potens ad intelligendum',
                                   'that the intellect may become able to understand').
st_sense(sensus(medium_sub_quo),       'medium sub quo videtur', 'a medium under which one sees').
st_sense(sensus(medium_in_quo),        'medium in quo videtur', 'a medium in which one sees').
st_sense(sensus(ex_parte_rei_visae),   'ex parte rei visae', 'on the part of the thing seen').
st_sense(sensus(modus_ex_parte_videntis), 'modus visionis ex parte videntis', 'the mode of vision on the part of the seer').
st_sense(sensus(ad_modum_rei_intellectae), 'ad modum rei intellectae', 'as to the mode of the thing understood').
st_sense(sensus(ad_modum_intelligendi), 'ad modum intelligendi', 'as to the mode of understanding').
st_sense(sensus(facultas_naturalis),   'quantum ad facultatem naturalem', 'as to the natural faculty').
st_sense(sensus(facultas_gloriosa),    'quantum ad facultatem gloriosam', 'as to the glorious faculty').
st_sense(sensus(comprehensio_large),   'comprehensio largius sumpta, ut tentio', 'comprehension taken broadly, as attainment').
st_sense(sensus(comprehensio_stricte), 'comprehensio stricte et proprie', 'comprehension strictly and properly').
st_sense(sensus(nihil_eius_latens),    'ita ut nihil eius lateat', 'so that nothing of it is hidden').
st_sense(sensus(tam_perfecte_quam_visibile), 'tam perfecte quam visibile est', 'as perfectly as it is visible').
st_sense(sensus(modus_obiecti),        'totaliter ut modus obiecti', '"wholly" as the mode of the object').
st_sense(sensus(modus_cognoscentis),   'totaliter ut modus cognoscentis', '"wholly" as the mode of the knower').
st_sense(sensus(sufficientia_obiecti), 'quantum ad sufficientiam obiecti', 'as to the sufficiency of the object').
st_sense(sensus(quantum_ad_videntem),  'quantum ad videntem', 'as to the one who sees').
st_sense(sensus(si_deus_comprehenditur), 'si Deus sic videtur quod omnia in eo cognoscantur',
                                   'if God is seen so that all things are known in Him').
st_sense(sensus(si_deus_utcumque_videtur), 'si Deus quocumque modo videtur', 'if God is seen in any way whatever').
st_sense(sensus(ad_perfectionem_intellectus), 'de his quae ad perfectionem intellectus pertinent',
                                   'of what belongs to the perfection of the intellect').
st_sense(sensus(de_singularibus),      'de singularibus et cogitatis et factis eorum',
                                   'of singulars and their thoughts and deeds').
st_sense(sensus(per_similitudines_in_deo_praeexistentes), 'per similitudines rerum in essentia divina praeexistentes',
                                   'through the likenesses of things pre-existing in the divine essence').
st_sense(sensus(per_speciem_propriam), 'per speciem propriam', 'through a species of its own').
st_sense(sensus(species_postea_formatae), 'de speciebus postea formatis', 'of species formed afterwards').
st_sense(sensus(species_in_visione),   'de speciebus per quas in raptu videbat', 'of species through which he saw in the rapture').
st_sense(sensus(per_diversas_species), 'per diversas species', 'through diverse species').
st_sense(sensus(per_unam_speciem),     'per unam speciem', 'through one species').
st_sense(sensus(cognitio_naturalis_angeli), 'quantum ad cognitionem naturalem per species inditas',
                                   'as to natural knowledge through infused species').
st_sense(sensus(res_visae_in_deo),     'secundum quod vident res in Deo', 'as they see things in God').
st_sense(sensus(supernaturaliter_non_utens_sensibus), 'supernaturaliter, non sensibus carnis utens',
                                   'supernaturally, not using the senses of the flesh').
st_sense(sensus(secundum_communem_ordinem), 'secundum communem ordinem', 'according to the common order').
st_sense(sensus(per_participationem_luminis), 'per participationem divini luminis',
                                   'by participation of the divine light').
st_sense(sensus(videndo_essentiam),    'videndo ipsam Dei essentiam', 'by seeing the essence of God itself').
st_sense(sensus(per_praesentiam_essentiam_potentiam), 'per praesentiam, essentiam et potentiam',
                                   'by presence, essence and power').
st_sense(sensus(ut_intelligibile_in_intellectu), 'sicut intelligibile in intellectu',
                                   'as the intelligible in the intellect').
st_sense(sensus(ut_sciatur_quid_est),  'ut sciatur de ea quid est', 'so as to know what it is').
st_sense(sensus(ut_sciatur_an_est),    'ut sciatur an est', 'so as to know that it is').
st_sense(sensus(phantasma_sui),        'phantasma ipsius Dei', 'a phantasm of God Himself').
st_sense(sensus(phantasma_effectus),   'phantasma effectus eius', 'a phantasm of His effects').
st_sense(sensus(cognitio_per_gratiam), 'cognitio per essentiam, quae est per gratiam',
                                   'knowledge by essence, which is by grace').
st_sense(sensus(cognitio_per_rationem_naturalem), 'cognitio per rationem naturalem', 'knowledge by natural reason').
st_sense(sensus(quantum_ad_quid_est),  'quantum ad cognitionem quid est', 'as to knowing what He is').
st_sense(sensus(quantum_ad_effectus_et_revelata), 'quantum ad effectus demonstratos et revelata',
                                   'as to the effects shown and what is revealed').
st_sense(sensus(lumine_aequali),       'lumine intelligibili aequali', 'with an equal intelligible light').
st_sense(sensus(lumine_fortiore),      'lumine intelligibili fortiore', 'with a stronger intelligible light').
st_sense(sensus(cognitio_ut_scientia), 'cognitio quae est in scientia per visionem',
                                   'the knowledge of science, by vision').
st_sense(sensus(cognitio_ut_determinatio), 'cognitio ut determinatio intellectus ad aliquod cognoscibile',
                                   'knowledge as the determination of the intellect to something knowable').

st_adjective(self_luminous,
          la('per se lucidus', 'per se lucida', 'per se lucidum'),
          'lucid of itself', 'thing lucid of itself').

%   ---------------------------------------------------------------- I q.13

lex(univocal, la, adj(univocus, univoca, univocum)).
lex(univocal, en, adj('said univocally')).
lex(univocal, en, noun('univocal term', a)).
lex(equivocal, la, adj(aequivocus, aequivoca, aequivocum)).
lex(equivocal, en, adj('said purely equivocally')).
lex(equivocal, en, noun('equivocal term', an)).
lex(analogous, la, adj(analogus, analoga, analogum)).
lex(analogous, en, adj('said analogically')).
lex(analogous, en, noun('analogous term', an)).

st_noun(name_said_of_god, 'nomen de Deo dictum', n, 'name said of God', a).
st_noun(pure_perfection_name, 'nomen perfectionem absolute significans', n,
     'name signifying a perfection absolutely', a).
st_noun(absolute_affirmative_name, 'nomen absolute et affirmative de Deo dictum', n,
     'name said of God absolutely and affirmatively', a).
st_noun(name_said_of_god_and_creatures, 'nomen de Deo et creaturis dictum', n,
     'name said of God and of creatures', a).
st_noun(idea_of_a_divine_name, 'ratio nominis divini', f, 'idea signified by a divine name', an).
st_noun(relative_name_to_creatures, 'nomen relationem ad creaturam importans', n,
     'name implying relation to creatures', a).
st_noun(affirmative_proposition_about_god, 'propositio affirmativa de Deo formata', f,
     'affirmative proposition formed about God', an).
st_name(nomen_deus, 'hoc nomen Deus', 'the name "God"').
st_name(nomen_qui_est, 'hoc nomen Qui est', 'the name "He Who Is"').
st_name(nomen_bonum, 'hoc nomen bonum', 'the name "good"').

st_adjective(nameable_by_us,
          la('a nobis nominabilis', 'a nobis nominabilis', 'a nobis nominabile'),
          'nameable by us', 'thing nameable by us').
st_adjective(signified_in_abstract_or_concrete,
          la('in abstracto vel in concreto significatus', 'in abstracto vel in concreto significata',
             'in abstracto vel in concreto significatum'),
          'signified in the abstract or in the concrete', 'thing signified in the abstract or in the concrete').
st_adjective(signified_with_quality_time_or_demonstration,
          la('cum qualitate, tempore vel demonstratione significatus',
             'cum qualitate, tempore vel demonstratione significata',
             'cum qualitate, tempore vel demonstratione significatum'),
          'signified with quality, time or demonstration', 'thing signified with quality, time or demonstration').
st_adjective(signifying_the_divine_substance,
          la('substantiam divinam significans', 'substantiam divinam significans', 'substantiam divinam significans'),
          'signifying the divine substance', 'thing signifying the divine substance').
st_adjective(signifying_god_as_creatures_represent_him,
          la('Deum significans secundum quod creaturae eum repraesentant',
             'Deum significans secundum quod creaturae eum repraesentant',
             'Deum significans secundum quod creaturae eum repraesentant'),
          'signifying God as creatures represent Him', 'thing signifying God as creatures represent Him').
st_adjective(signifying_a_procession_of_god,
          la('processum Dei significans', 'processum Dei significans', 'processum Dei significans'),
          'signifying a procession of God', 'thing signifying a procession of God').
st_adjective(said_properly_of_god,
          la('de Deo proprie dictus', 'de Deo proprie dicta', 'de Deo proprie dictum'),
          'said of God properly', 'thing said of God properly').
st_adjective(taken_from_creatures,
          la('a creaturis acceptus', 'a creaturis accepta', 'a creaturis acceptum'),
          'taken from creatures', 'thing taken from creatures').
st_adjective(said_metaphorically_of_god,
          la('de Deo metaphorice dictus', 'de Deo metaphorice dicta', 'de Deo metaphorice dictum'),
          'said of God metaphorically', 'thing said of God metaphorically').
st_adjective(more_truly_denied_than_affirmed,
          la('a Deo verius remotus quam de eo praedicatus', 'a Deo verius remota quam de eo praedicata',
             'a Deo verius remotum quam de eo praedicatum'),
          'more truly denied of God than affirmed', 'thing more truly denied of God than affirmed').
st_adjective(implying_bodily_conditions,
          la('conditiones corporales implicans', 'conditiones corporales implicans', 'conditiones corporales implicans'),
          'implying bodily conditions', 'thing implying bodily conditions').
st_adjective(synonymous,
          la(synonymus, synonyma, synonymum), 'synonymous', 'synonymous name').
st_adjective(signifying_one_thing_under_diverse_ideas,
          la('unam rem secundum rationes diversas significans', 'unam rem secundum rationes diversas significans',
             'unam rem secundum rationes diversas significans'),
          'signifying one thing under diverse ideas', 'thing signifying one thing under diverse ideas').
st_adjective(signifying_altogether_the_same,
          la('omnino idem significans', 'omnino idem significans', 'omnino idem significans'),
          'signifying altogether the same', 'thing signifying altogether the same').
st_adjective(answered_by_something_in_the_thing,
          la('cui aliquid in re respondet', 'cui aliquid in re respondet', 'cui aliquid in re respondet'),
          'answered by something in the thing', 'thing answered by something in the thing').
st_adjective(vain,
          la('vanus', 'vana', 'vanum'), 'vain', 'vain thing').
st_adjective(one_in_reality_and_many_in_idea,
          la('unus re et plures ratione', 'una re et plures ratione', 'unum re et plura ratione'),
          'one in reality and many in idea', 'thing one in reality and many in idea').
st_adjective(said_not_according_to_the_same_idea,
          la('non secundum eandem rationem dictus', 'non secundum eandem rationem dicta',
             'non secundum eandem rationem dictum'),
          'said not according to the same idea', 'thing said not according to the same idea').
st_adjective(used_to_demonstrate_god_from_creatures,
          la('ad aliquid de Deo ex creaturis demonstrandum adhibitus', 'ad aliquid de Deo ex creaturis demonstrandum adhibita',
             'ad aliquid de Deo ex creaturis demonstrandum adhibitum'),
          'used to demonstrate something of God from creatures',
          'thing used to demonstrate something of God from creatures').
st_adjective(said_by_order_to_god_as_cause,
          la('secundum ordinem creaturae ad Deum ut ad principium et causam dictus',
             'secundum ordinem creaturae ad Deum ut ad principium et causam dicta',
             'secundum ordinem creaturae ad Deum ut ad principium et causam dictum'),
          'said according to the relation of the creature to God as principle and cause',
          'thing said according to the relation of the creature to God as principle and cause').
st_adjective(univocal_agent,
          la('agens univocum', 'agens univocum', 'agens univocum'), 'a univocal agent', 'univocal agent').
st_adjective(universal_cause_of_the_whole_species,
          la('causa universalis totius speciei', 'causa universalis totius speciei', 'causa universalis totius speciei'),
          'the universal cause of the whole species', 'universal cause of the whole species').
st_adjective(founded_on_a_likeness,
          la('in aliqua similitudine fundatus', 'in aliqua similitudine fundata', 'in aliqua similitudine fundatum'),
          'founded on some likeness', 'thing founded on some likeness').
st_adjective(homogeneous_with_creatures,
          la('creaturis homogeneus', 'creaturis homogenea', 'creaturis homogeneum'),
          'homogeneous with creatures', 'thing homogeneous with creatures').
st_adjective(said_first_of_god,
          la('per prius de Deo dictus', 'per prius de Deo dicta', 'per prius de Deo dictum'),
          'said primarily of God', 'thing said primarily of God').
st_adjective(said_of_god_essentially,
          la('de Deo essentialiter dictus', 'de Deo essentialiter dicta', 'de Deo essentialiter dictum'),
          'said of God essentially', 'thing said of God essentially').
st_adjective(imposed_first_on_creatures,
          la('primo creaturis impositus', 'primo creaturis imposita', 'primo creaturis impositum'),
          'first imposed on creatures', 'thing first imposed on creatures').
st_adjective(said_of_god_as_cause,
          la('de Deo sicut de causa dictus', 'de Deo sicut de causa dicta', 'de Deo sicut de causa dictum'),
          'said of God as of the cause', 'thing said of God as of the cause').
st_adjective(said_of_god_in_time,
          la('de Deo ex tempore dictus', 'de Deo ex tempore dicta', 'de Deo ex tempore dictum'),
          'said of God temporally', 'thing said of God temporally').
st_adjective(said_of_god_from_eternity,
          la('de Deo ab aeterno dictus', 'de Deo ab aeterno dicta', 'de Deo ab aeterno dictum'),
          'said of God from eternity', 'thing said of God from eternity').
st_adjective(following_the_change_of_the_creature,
          la('mutationem creaturae consequens', 'mutationem creaturae consequens', 'mutationem creaturae consequens'),
          'following upon the change of the creature', 'thing following upon the change of the creature').
st_adjective(outside_the_order_of_creatures,
          la('extra totum ordinem creaturae existens', 'extra totum ordinem creaturae existens',
             'extra totum ordinem creaturae existens'),
          'outside the whole order of creation', 'thing outside the whole order of creation').
st_adjective(really_related_to_creatures,
          la('realiter ad creaturas relatus', 'realiter ad creaturas relata', 'realiter ad creaturas relatum'),
          'really related to creatures', 'thing really related to creatures').
st_adjective(following_an_action_to_external_effects,
          la('actionem ad exteriores effectus procedentem consequens',
             'actionem ad exteriores effectus procedentem consequens',
             'actionem ad exteriores effectus procedentem consequens'),
          'following upon an action that proceeds to external effects',
          'thing following upon an action that proceeds to external effects').
st_adjective(really_lord,
          la('realiter dominus', 'realiter domina', 'realiter dominum'), 'really Lord', 'thing that is really Lord').
st_adjective(named_from_the_real_subjection_of_creatures,
          la('a subiectione creaturae reali denominatus', 'a subiectione creaturae reali denominata',
             'a subiectione creaturae reali denominatum'),
          'named from the real subjection of the creature', 'thing named from the real subjection of the creature').
st_adjective(simultaneous_by_nature,
          la('simul natura cum suo correlativo', 'simul natura cum suo correlativo', 'simul natura cum suo correlativo'),
          'simultaneous by nature with its correlative', 'thing simultaneous by nature with its correlative').
st_adjective(including_its_correlative,
          la('in sui intellectu correlativum claudens', 'in sui intellectu correlativum claudens',
             'in sui intellectu correlativum claudens'),
          'including its correlative in its meaning', 'thing including its correlative in its meaning').
st_adjective(name_of_a_nature,
          la('nomen naturae', 'nomen naturae', 'nomen naturae'), 'a name of nature', 'name of nature').
st_adjective(imposed_from_providence_to_signify_the_nature,
          la('a providentia impositus ad significandum naturam divinam',
             'a providentia imposita ad significandum naturam divinam',
             'a providentia impositum ad significandum naturam divinam'),
          'imposed from providence to signify the divine nature',
          'thing imposed from providence to signify the divine nature').
st_adjective(signifying_an_operation,
          la('operationem significans', 'operationem significans', 'operationem significans'),
          'signifying an operation', 'thing signifying an operation').
st_adjective(properly_communicable,
          la('proprie communicabilis', 'proprie communicabilis', 'proprie communicabile'),
          'properly communicable', 'thing properly communicable').
st_adjective(communicable_by_likeness,
          la('per similitudinem communicabilis', 'per similitudinem communicabilis', 'per similitudinem communicabile'),
          'communicable by likeness', 'thing communicable by likeness').
st_adjective(signifying_a_multipliable_nature,
          la('naturam multiplicabilem significans', 'naturam multiplicabilem significans',
             'naturam multiplicabilem significans'),
          'signifying a nature that can be multiplied', 'thing signifying a nature that can be multiplied').
st_adjective(signifying_a_communicable_nature,
          la('naturam aliis communicabilem significans', 'naturam aliis communicabilem significans',
             'naturam aliis communicabilem significans'),
          'signifying a nature communicable to others', 'thing signifying a nature communicable to others').
st_adjective(appellative_name,
          la('nomen appellativum', 'nomen appellativum', 'nomen appellativum'), 'an appellative name', 'appellative name').
st_adjective(imposed_from_an_operation,
          la('ab operatione impositus', 'ab operatione imposita', 'ab operatione impositum'),
          'imposed from an operation', 'thing imposed from an operation').
st_adjective(having_one_sense_in_the_definition_of_the_others,
          la('secundum unam significationem in definitione aliarum positus',
             'secundum unam significationem in definitione aliarum posita',
             'secundum unam significationem in definitione aliarum positum'),
          'put in one signification in the definition of the others',
          'thing put in one signification in the definition of the others').
st_adjective(used_in_a_true_contradiction,
          la('in contradictione affirmantis et negantis adhibitus', 'in contradictione affirmantis et negantis adhibita',
             'in contradictione affirmantis et negantis adhibitum'),
          'used in a contradiction of affirmer and denier', 'thing used in a contradiction of affirmer and denier').
st_adjective(said_like_true_and_supposed_happiness,
          la('sicut beatitudo vera et opinata dictus', 'sicut beatitudo vera et opinata dicta',
             'sicut beatitudo vera et opinata dictum'),
          'said as happiness is said of the true and the supposed',
          'thing said as happiness is said of the true and the supposed').
st_adjective(having_one_idea_for_catholic_and_pagan,
          la('eandem rationem Catholico et Pagano habens', 'eandem rationem Catholico et Pagano habens',
             'eandem rationem Catholico et Pagano habens'),
          'having one idea for the Catholic and the pagan', 'thing having one idea for the Catholic and the pagan').
st_adjective(most_proper_name_of_god,
          la('maxime proprium nomen Dei', 'maxime proprium nomen Dei', 'maxime proprium nomen Dei'),
          'the most proper name of God', 'most proper name of God').
st_adjective(incommunicable_name,
          la('nomen incommunicabile', 'nomen incommunicabile', 'nomen incommunicabile'),
          'an incommunicable name', 'incommunicable name').
st_adjective(implying_relation_to_creatures,
          la('habitudinem ad creaturas importans', 'habitudinem ad creaturas importans', 'habitudinem ad creaturas importans'),
          'implying relation to creatures', 'thing implying relation to creatures').
st_adjective(signifying_esse_itself,
          la('ipsum esse significans', 'ipsum esse significans', 'ipsum esse significans'),
          'signifying being itself', 'thing signifying being itself').
st_adjective(uniting_diverse_ideas_of_one_simple_thing,
          la('diversas rationes unius rei simplicis componens', 'diversas rationes unius rei simplicis componens',
             'diversas rationes unius rei simplicis componens'),
          'joining diverse ideas of one simple thing', 'thing joining diverse ideas of one simple thing').
st_adjective(able_to_be_a_subject,
          la('subiectum esse potens', 'subiectum esse potens', 'subiectum esse potens'),
          'able to be a subject', 'thing able to be a subject').
st_adjective(simple_subsisting_form,
          la('forma simplex', 'forma simplex', 'forma simplex'), 'a simple form', 'simple form').
st_adjective(understanding_otherwise_than_the_thing_is,
          la('rem aliter quam sit intelligens', 'rem aliter quam sit intelligens', 'rem aliter quam sit intelligens'),
          'understanding a thing otherwise than it is', 'thing understanding a thing otherwise than it is').

st_sense(sensus(nomen_exprimens_essentiam), 'nomen essentiam eius exprimens', 'a name expressing His essence').
st_sense(sensus(nomen_ex_creaturis),   'nomen ex creaturis impositum', 'a name taken from creatures').
st_sense(sensus(quantum_ad_modum_significandi), 'quantum ad modum significandi', 'as to the mode of signification').
st_sense(sensus(quantum_ad_rem_significatam), 'quantum ad rem significatam', 'as to the thing signified').
st_sense(sensus(ut_sunt_in_creaturis), 'ut sunt in creaturis', 'as they are in creatures').
st_sense(sensus(ut_significant_in_deo), 'ut de Deo significant suppositum, aeternitatem, id quod intelligitur',
                                   'as said of God they signify the supposit, eternity, what is understood').
st_sense(sensus(significans_perfecte), 'perfecte significans quid est Deus', 'signifying perfectly what God is').
st_sense(sensus(significans_imperfecte), 'imperfecte significans substantiam Dei', 'signifying the substance of God imperfectly').
st_sense(sensus(a_quo_imponitur),      'id a quo imponitur nomen', 'that from which the name is imposed').
st_sense(sensus(ad_quod_significandum_imponitur), 'id ad quod significandum nomen imponitur',
                                   'that which the name is imposed to signify').
st_sense(sensus(nomina_cum_modo_participandi), 'de nominibus quorum significato includitur modus participandi',
                                   'of names whose meaning includes the mode of participation').
st_sense(sensus(nomina_perfectionum_absolute), 'de nominibus perfectiones absolute significantibus',
                                   'of names signifying perfections absolutely').
st_sense(sensus(in_ipso_significato),  'in ipso significato nominis', 'in the very meaning of the name').
st_sense(sensus(idem_secundum_rem),    'idem secundum rem', 'the same in reality').
st_sense(sensus(idem_secundum_rationem), 'idem secundum rationem', 'the same in idea').
st_sense(sensus(similitudo_perfecta),  'similitudo perfecta, secundum idem genus', 'a perfect likeness, in the same genus').
st_sense(sensus(similitudo_imperfecta), 'similitudo imperfecta', 'an imperfect likeness').
st_sense(sensus(quantum_ad_impositionem), 'quantum ad impositionem nominis', 'as to the imposition of the name').
st_sense(sensus(de_nominibus_metaphoricis), 'de nominibus metaphorice dictis', 'of names said metaphorically').
st_sense(sensus(de_aliis_nominibus),   'de aliis nominibus', 'of the other names').
st_sense(sensus(solum_causaliter),     'si solum causaliter dicerentur', 'if they were said only causally').
st_sense(sensus(essentialiter),        'cum essentialiter dicantur', 'since they are said essentially').
st_sense(sensus(indirecte_praesupponendo), 'indirecte, inquantum substantiam praesupponunt',
                                   'indirectly, as presupposing the substance').
st_sense(sensus(directe),              'directe', 'directly').
st_sense(sensus(secundum_rem_factus),  'factus secundum rem, per mutationem in ipso', 'made in reality, by a change in Himself').
st_sense(sensus(secundum_rationem_tantum), 'secundum rationem tantum, nulla mutatione circa ipsum existente',
                                   'in idea only, with no change in Him').
st_sense(sensus(secundum_similitudinis_participationem), 'secundum similitudinis participationem',
                                   'by participation of likeness').
st_sense(sensus(proprie_communicata),  'proprie communicata', 'properly communicated').
st_sense(sensus(secundum_modum_significandi_nostrum), 'secundum modum essendi quem habet in cognitione nostra',
                                   'according to the mode of being it has in our knowledge').
st_sense(sensus(secundum_rei_veritatem), 'secundum rei veritatem', 'in truth').
st_sense(sensus(ad_significandum_perfectiones_absolute), 'de nominibus impositis ad significandum perfectiones absolute',
                                   'of names imposed to signify the perfections absolutely').
st_sense(sensus(ad_significandum_naturam_divinam), 'de nomine imposito ad significandum naturam divinam',
                                   'of a name imposed to signify the divine nature').
st_sense(sensus(eadem_significatione_in_contradictione), 'de nomine in eadem significatione ab utroque accepto',
                                   'of a name taken by both in the same signification').
st_sense(sensus(tribus_significationibus), 'de nomine secundum tres significationes accepto',
                                   'of a name taken in its three significations').
st_sense(sensus(secundum_diversitatem_praedicationis), 'secundum diversitatem praedicationis',
                                   'according to diversity of predication').
st_sense(sensus(secundum_diversam_significationem), 'secundum diversam significationem',
                                   'according to diversity of signification').
st_sense(sensus(quantum_ad_id_ad_quod_imponitur), 'quantum ad id ad quod significandum imponitur',
                                   'as to what it is imposed to signify').
st_sense(sensus(quantum_ad_id_a_quo_imponitur), 'quantum ad id a quo imponitur et modum significandi',
                                   'as to that from which it is imposed, and its mode of signification').
st_sense(sensus(inquantum_est_causa),  'inquantum Deus est causa', 'as God is cause').
st_sense(sensus(secundum_quod_in_se_est), 'secundum quod in seipsa est', 'as it is in itself').
st_sense(sensus(secundum_modum_apprehendendi), 'secundum modum apprehendendi nostrum', 'according to our mode of apprehending').
st_sense(sensus(ex_parte_intellecti),  'aliter ex parte intellecti', '"otherwise" on the part of the thing understood').
st_sense(sensus(ex_parte_intelligentis), 'aliter ex parte intelligentis', '"otherwise" on the part of the one who understands').

%   ---------------------------------------------------------------- I q.14

st_noun(human_intellect, 'intellectus noster possibilis', m, 'our possible intellect', none).
st_noun(created_essence, 'essentia creaturae', f, 'essence of a creature', an).
st_noun(future_contingent, 'futurum contingens', n, 'future contingent thing', a).
st_name(intelligere_dei, 'intelligere Dei', 'the understanding of God').
st_name(scientia_dei, 'scientia Dei', 'the knowledge of God').
st_adjective(having_knowledge_most_perfectly, la('perfectissime sciens', 'perfectissime sciens', 'perfectissime sciens'), 'having knowledge most perfectly', 'thing having knowledge most perfectly').
st_adjective(having_a_habit, la('habitum habens', 'habitum habens', 'habitum habens'), 'having a habit', 'thing having a habit').
st_adjective(having_caused_knowledge, la('cognitionem ab alio causatam habens', 'cognitionem ab alio causatam habens', 'cognitionem ab alio causatam habens'), 'having knowledge caused by another', 'thing having knowledge caused by another').
st_adjective(having_universal_or_particular_knowledge, la('scientiam universalem vel particularem habens', 'scientiam universalem vel particularem habens', 'scientiam universalem vel particularem habens'), 'having universal or particular knowledge', 'thing having universal or particular knowledge').
st_adjective(in_the_highest_degree_of_immateriality, la('in summo immaterialitatis existens', 'in summo immaterialitatis existens', 'in summo immaterialitatis existens'), 'in the highest degree of immateriality', 'thing in the highest degree of immateriality').
st_adjective(understanding_himself, la('seipsum per seipsum intelligens', 'seipsum per seipsum intelligens', 'seipsum per seipsum intelligens'), 'understanding itself through itself', 'thing understanding itself through itself').
st_adjective(returning_to_its_essence, la('ad essentiam suam rediens', 'ad essentiam suam rediens', 'ad essentiam suam rediens'), 'returning to its essence', 'thing returning to its essence').
st_adjective(understanding_itself_through_another_species, la('se per speciem alterius intelligens', 'se per speciem alterius intelligens', 'se per speciem alterius intelligens'), 'understanding itself through the species of another', 'thing understanding itself through the species of another').
st_adjective(comprehending_himself, la('seipsum comprehendens', 'seipsum comprehendens', 'seipsum comprehendens'), 'comprehending itself', 'thing comprehending itself').
st_adjective(not_exceeding_his_own_intellect, la('intellectum suum non excedens', 'intellectum suum non excedens', 'intellectum suum non excedens'), 'not exceeding its own intellect', 'thing not exceeding its own intellect').
st_adjective(knowing_things_other_than_himself, la('alia a se cognoscens', 'alia a se cognoscens', 'alia a se cognoscens'), 'knowing things other than itself', 'thing knowing things other than itself').
st_adjective(knowing_his_power_perfectly, la('virtutem suam perfecte cognoscens', 'virtutem suam perfecte cognoscens', 'virtutem suam perfecte cognoscens'), 'knowing its power perfectly', 'thing knowing its power perfectly').
st_adjective(seeing_what_is_outside_himself, la('id quod extra se est intuens', 'id quod extra se est intuens', 'id quod extra se est intuens'), 'seeing what is outside itself', 'thing seeing what is outside itself').
st_adjective(knowing_things_with_proper_knowledge, la('res propria cognitione cognoscens', 'res propria cognitione cognoscens', 'res propria cognitione cognoscens'), 'knowing things with proper knowledge', 'thing knowing things with proper knowledge').
st_adjective(knowing_how_his_essence_is_imitable, la('cognoscens quomodo essentia sua a singulis imitabilis est', 'cognoscens quomodo essentia sua a singulis imitabilis est', 'cognoscens quomodo essentia sua a singulis imitabilis est'), 'knowing how its essence is imitable by each thing', 'thing knowing how its essence is imitable by each thing').
st_adjective(knowing_things_as_in_a_universal_cause, la('res sicut in causa universali cognoscens', 'res sicut in causa universali cognoscens', 'res sicut in causa universali cognoscens'), 'knowing things as in a universal cause', 'thing knowing things as in a universal cause').
st_adjective(leading_to_knowledge_of_gods_essence, la('in cognitionem essentiae divinae ducens', 'in cognitionem essentiae divinae ducens', 'in cognitionem essentiae divinae ducens'), 'leading to the knowledge of the divine essence', 'thing leading to the knowledge of the divine essence').
st_adjective(leading_to_knowledge_of_created_essences, la('in cognitionem essentiae creaturae ducens', 'in cognitionem essentiae creaturae ducens', 'in cognitionem essentiae creaturae ducens'), 'leading to the knowledge of the essence of the creature', 'thing leading to the knowledge of the essence of the creature').
st_adjective(seeing_effects_in_the_cause, la('effectus in ipsa causa videns', 'effectus in ipsa causa videns', 'effectus in ipsa causa videns'), 'seeing the effects in the cause itself', 'thing seeing the effects in the cause itself').
st_adjective(understanding_many_in_act, la('multa actu intelligens', 'multa actu intelligens', 'multa actu intelligens'), 'understanding many things in act', 'thing understanding many things in act').
st_adjective(knowing_effects_through_the_cause, la('effectus per causam cognoscens', 'effectus per causam cognoscens', 'effectus per causam cognoscens'), 'knowing effects through their cause', 'thing knowing effects through their cause').
st_adjective(knowing_things_that_are_not, la('ea quae non sunt sciens', 'ea quae non sunt sciens', 'ea quae non sunt sciens'), 'knowing the things that are not', 'thing knowing the things that are not').
st_adjective(knowing_all_that_is_in_any_way, la('omnia quae sunt quocumque modo sciens', 'omnia quae sunt quocumque modo sciens', 'omnia quae sunt quocumque modo sciens'), 'knowing all that is in any way whatever', 'thing knowing all that is in any way whatever').
st_adjective(knowing_what_is_not_true, la('id quod non est verum sciens', 'id quod non est verum sciens', 'id quod non est verum sciens'), 'knowing what is not true', 'thing knowing what is not true').
st_adjective(knowing_evil, la('mala cognoscens', 'mala cognoscens', 'mala cognoscens'), 'knowing evil things', 'thing knowing evil things').
st_adjective(knowing_goods_perfectly, la('bona perfecte cognoscens', 'bona perfecte cognoscens', 'bona perfecte cognoscens'), 'knowing good things perfectly', 'thing knowing good things perfectly').
st_adjective(knowing_privation, la('privationem cognoscens', 'privationem cognoscens', 'privationem cognoscens'), 'knowing privation', 'thing knowing privation').
st_adjective(knowing_imperfectly, la('imperfecte cognoscens', 'imperfecte cognoscens', 'imperfecte cognoscens'), 'knowing imperfectly', 'thing knowing imperfectly').
st_adjective(knowing_singulars, la('singularia cognoscens', 'singularia cognoscens', 'singularia cognoscens'), 'knowing singulars', 'thing knowing singulars').
st_adjective(receiving_species_not_abstracted_from_matter, la('species a materialibus conditionibus non abstractas recipiens', 'species a materialibus conditionibus non abstractas recipiens', 'species a materialibus conditionibus non abstractas recipiens'), 'receiving species not abstracted from material conditions', 'thing receiving species not abstracted from material conditions').
st_adjective(knowing_infinite_things, la('infinita sciens', 'infinita sciens', 'infinita sciens'), 'knowing infinite things', 'thing knowing infinite things').
st_adjective(finiting_the_infinite, la('infinitum finiens', 'infinitum finiens', 'infinitum finiens'), 'bounding the infinite', 'thing bounding the infinite').
st_adjective(traversing_the_infinite, la('infinitum pertransiens', 'infinitum pertransiens', 'infinitum pertransiens'), 'passing through the infinite', 'thing passing through the infinite').
st_adjective(measuring_the_infinite, la('infinitum mensurans', 'infinitum mensurans', 'infinitum mensurans'), 'measuring the infinite', 'thing measuring the infinite').
st_adjective(knowing_enuntiables, la('enuntiabilia cognoscens', 'enuntiabilia cognoscens', 'enuntiabilia cognoscens'), 'knowing enunciable things', 'thing knowing enunciable things').
st_adjective(knowing_all_in_the_power_of_creatures, la('quidquid est in potentia sua vel creaturae sciens', 'quidquid est in potentia sua vel creaturae sciens', 'quidquid est in potentia sua vel creaturae sciens'), 'knowing whatever is in its own power or the creature''s', 'thing knowing whatever is in its own power or the creature''s').
st_adjective(knowing_by_composition, la('componendo et dividendo cognoscens', 'componendo et dividendo cognoscens', 'componendo et dividendo cognoscens'), 'knowing by composition and division', 'thing knowing by composition and division').
st_adjective(ceasing_to_know_what_it_knew, la('aliquid quod scivit nesciens', 'aliquid quod scivit nesciens', 'aliquid quod scivit nesciens'), 'not knowing something it knew', 'thing not knowing something it knew').
st_adjective(having_speculative_knowledge, la('scientiam speculativam habens', 'scientiam speculativam habens', 'scientiam speculativam habens'), 'having speculative knowledge', 'thing having speculative knowledge').
st_adjective(having_practical_knowledge, la('scientiam practicam habens', 'scientiam practicam habens', 'scientiam practicam habens'), 'having practical knowledge', 'thing having practical knowledge').
st_adjective(knowing_what_is_not_operable_by_him, la('id quod a se operabile non est cognoscens', 'id quod a se operabile non est cognoscens', 'id quod a se operabile non est cognoscens'), 'knowing what is not operable by it', 'thing knowing what is not operable by it').
st_adjective(knowing_operables_as_operable, la('operabilia inquantum operabilia sunt sciens', 'operabilia inquantum operabilia sunt sciens', 'operabilia inquantum operabilia sunt sciens'), 'knowing things that can be made as they can be made', 'thing knowing things that can be made as they can be made').
st_adjective(causing_the_things_known, la('res scitas causans', 'res scitas causans', 'res scitas causans'), 'causing the things known', 'thing causing the things known').
st_adjective(taking_knowledge_by_abstraction, la('scientiam per abstractionem a rebus accipiens', 'scientiam per abstractionem a rebus accipiens', 'scientiam per abstractionem a rebus accipiens'), 'taking knowledge by abstraction from things', 'thing taking knowledge by abstraction from things').
st_adjective(like_the_knowledge_of_an_artist, la('sicut scientia artificis se habens', 'sicut scientia artificis se habens', 'sicut scientia artificis se habens'), 'related as the knowledge of the artist', 'thing related as the knowledge of the artist').
st_adjective(causing_what_is_not, la('non entia causans', 'non entia causans', 'non entia causans'), 'causing what is not', 'thing causing what is not').
st_adjective(cause_or_effect_of_evil, la('causa vel effectus mali existens', 'causa vel effectus mali existens', 'causa vel effectus mali existens'), 'cause or effect of evil', 'thing that is cause or effect of evil').
st_adjective(having_an_essence_like_or_opposed_to_evil, la('essentiam malo similem vel oppositam habens', 'essentiam malo similem vel oppositam habens', 'essentiam malo similem vel oppositam habens'), 'having an essence like or opposed to evil', 'thing having an essence like or opposed to evil').
st_adjective(having_a_likeness_of_matter, la('similitudinem materiae habens', 'similitudinem materiae habens', 'similitudinem materiae habens'), 'having a likeness of matter', 'thing having a likeness of matter').
st_adjective(having_a_likeness_of_enuntiables, la('similitudinem enuntiabilium habens', 'similitudinem enuntiabilium habens', 'similitudinem enuntiabilium habens'), 'having a likeness of enunciables', 'thing having a likeness of enunciables').
st_adjective(having_likeness_to_what_is_not, la('similitudinem ad ea quae non sunt habens', 'similitudinem ad ea quae non sunt habens', 'similitudinem ad ea quae non sunt habens'), 'having a likeness to what is not', 'thing having a likeness to what is not').
st_adjective(able_to_make_more_than_he_makes, la('plura facere potens quam facit', 'plura facere potens quam facit', 'plura facere potens quam facit'), 'able to make more than it makes', 'thing able to make more than it makes').
st_adjective(moved_and_perfected_by_its_object, la('ab obiecto motus et perfectus', 'ab obiecto mota et perfecta', 'ab obiecto motum et perfectum'), 'moved and perfected by its object', 'thing moved and perfected by its object').
st_adjective(finite_to_itself, la('sibi finitus', 'sibi finita', 'sibi finitum'), 'finite to itself', 'thing finite to itself').
st_adjective(perfected_by_another, la('ab alio perfectus', 'ab alio perfecta', 'ab alio perfectum'), 'perfected by another', 'thing perfected by another').
st_adjective(specified_by_another, la('per aliud specificatus', 'per aliud specificata', 'per aliud specificatum'), 'specified by another', 'thing specified by another').
st_adjective(proper_idea_of_many_diverse_things, la('propria ratio multorum et diversorum', 'propria ratio multorum et diversorum', 'propria ratio multorum et diversorum'), 'the proper idea of many diverse things', 'proper idea of many diverse things').
st_adjective(discursive_by_succession, la('secundum successionem discursivus', 'secundum successionem discursiva', 'secundum successionem discursivum'), 'discursive by succession', 'thing discursive by succession').
st_adjective(discursive_by_causality, la('secundum causalitatem discursivus', 'secundum causalitatem discursiva', 'secundum causalitatem discursivum'), 'discursive by causality', 'thing discursive by causality').
st_adjective(cause_of_things, la('causa rerum', 'causa rerum', 'causa rerum'), 'the cause of things', 'cause of things').
st_adjective(measured_by_things, la('a rebus mensuratus', 'a rebus mensurata', 'a rebus mensuratum'), 'measured by things', 'thing measured by things').
st_adjective(from_eternity, la('ab aeterno existens', 'ab aeterno existens', 'ab aeterno existens'), 'existing from eternity', 'thing existing from eternity').
st_adjective(intellect_always_in_act, la('intellectus semper in actu', 'intellectus semper in actu', 'intellectus semper in actu'), 'an intellect always in act', 'intellect always in act').
st_adjective(known_by_god, la('a Deo scitus', 'a Deo scita', 'a Deo scitum'), 'known by God', 'thing known by God').
st_adjective(effect_of_a_necessary_cause, la('a causa necessaria procedens', 'a causa necessaria procedens', 'a causa necessaria procedens'), 'proceeding from a necessary cause', 'thing proceeding from a necessary cause').
st_adjective(absolutely_necessary, la('absolute necessarius', 'absolute necessaria', 'absolute necessarium'), 'absolutely necessary', 'thing absolutely necessary').
st_adjective(present_to_eternity, la('aeternitati praesens', 'aeternitati praesens', 'aeternitati praesens'), 'present to eternity', 'thing present to eternity').
st_adjective(subsistent_understanding, la('intelligere subsistens', 'intelligere subsistens', 'intelligere subsistens'), 'a subsistent act of understanding', 'subsistent act of understanding').
st_adjective(something_great_to_understand, la('aliquid magnum ad intelligendum', 'aliquid magnum ad intelligendum', 'aliquid magnum ad intelligendum'), 'something great to understand', 'thing great to understand').
st_adjective(proceeding_from_the_agent, la('ab operante procedens', 'ab operante procedens', 'ab operante procedens'), 'proceeding from the agent', 'thing proceeding from the agent').
st_adjective(proceeding_to_infinity, la('in infinitum procedens', 'in infinitum procedens', 'in infinitum procedens'), 'going on to infinity', 'thing going on to infinity').
st_adjective(in_potency_to_another_act, la('in potentia ad alium actum', 'in potentia ad alium actum', 'in potentia ad alium actum'), 'in potency to another act', 'thing in potency to another act').
st_sense(sensus(scientia_creata), 'de scientia creata', 'of created knowledge').
st_sense(sensus(scientia_divina), 'de scientia divina', 'of the divine knowledge').
st_sense(sensus(per_motum), 'per motum', 'by movement').
st_sense(sensus(subsistendo_in_seipso), 'subsistendo in seipso', 'by subsisting in itself').
st_sense(sensus(actus_perfecti), 'ut actus perfecti in ipso agente', 'as the act of the perfect, in the agent itself').
st_sense(sensus(motus_imperfecti), 'ut motus, qui est actus imperfecti', 'as movement, the act of the imperfect').
st_sense(sensus(comprehensio_ut_inclusio), 'comprehendere proprie, ut habens et includens', 'to comprehend properly, as holding and including').
st_sense(sensus(comprehensio_per_negationem), 'comprehendi per negationem expositum: nihil sui latet', 'comprehended in the negative sense: nothing of it is hidden').
st_sense(sensus(intuendo_extra_se), 'quasi extra se intuendo', 'as looking outside itself').
st_sense(sensus(quod_est_extra_se), 'quod extra se est', 'what is outside itself').
st_sense(sensus(secundum_speciem), 'secundum speciem', 'according to its species').
st_sense(sensus(secundum_substantiam), 'secundum substantiam', 'according to its substance').
st_sense(sensus(si_alia_essent_principale_intellectum), 'si alia essent principale intellectum', 'if the other things were the principal object understood').
st_sense(sensus(alia_in_principali_intellecta), 'alia in principali intellecto intellecta', 'the other things understood in the principal object').
st_sense(sensus(per_modum_adaequationis), 'per modum adaequationis', 'by way of equality').
st_sense(sensus(ut_excedens_et_imitabile), 'ut excedens et diversimode imitabile', 'as exceeding and diversely imitable').
st_sense(sensus(per_causam_prius_cognitam), 'per causam prius cognitam', 'through a cause known first').
st_sense(sensus(in_causa), 'in ipsa causa', 'in the cause itself').
st_sense(sensus(in_nobis), 'in nobis', 'in us').
st_sense(sensus(scientia_sine_voluntate), 'de scientia sine voluntate', 'of knowledge without the will').
st_sense(sensus(scientia_voluntate_adiuncta), 'de scientia voluntate adiuncta', 'of knowledge with the will joined').
st_sense(sensus(quae_nullo_modo_sunt), 'de his quae nullo modo sunt', 'of what in no way is').
st_sense(sensus(quae_sunt_in_potentia), 'de his quae sunt in potentia', 'of what is in potency').
st_sense(sensus(per_privationem_in_ipso), 'per privationem in ipso existentem', 'by a privation existing in it').
st_sense(sensus(per_habitum_oppositum), 'per habitum oppositum', 'by the opposite habit').
st_sense(sensus(de_scito_per_se), 'de eo quod per se scitur', 'of what is known in itself').
st_sense(sensus(de_scito_per_aliud), 'de eo quod per aliud scitur', 'of what is known through another').
st_sense(sensus(ipsi_essentiae), 'ipsi essentiae divinae', 'to the divine essence itself').
st_sense(sensus(effectibus_dei), 'effectibus Dei', 'to the effects of God').
st_sense(sensus(si_per_se_cognoscibile), 'si sit per se cognoscibile', 'if it is knowable in itself').
st_sense(sensus(malum_non_per_se_cognoscibile), 'de malo, quod non est per se cognoscibile', 'of evil, which is not knowable in itself').
st_sense(sensus(immaterialis_per_abstractionem), 'immaterialis per abstractionem', 'immaterial by abstraction').
st_sense(sensus(immaterialis_per_seipsum), 'immaterialis per seipsum', 'immaterial of itself').
st_sense(sensus(secundum_potentialitatem), 'secundum suam potentialitatem', 'according to its potentiality').
st_sense(sensus(inquantum_esse_habet), 'inquantum vel sic esse habet', 'inasmuch as it has being even so').
st_sense(sensus(enumerando_partem_post_partem), 'enumerando partem post partem', 'by numbering part after part').
st_sense(sensus(simul_omnia), 'omnia simul', 'all at once').
st_sense(sensus(mensura_quantitativa), 'mensura quantitativa', 'quantitative measure').
st_sense(sensus(mensura_essentiae_et_veritatis), 'mensura essentiae et veritatis rei', 'measure of the essence and truth of a thing').
st_sense(sensus(quantum_ad_causam_primam), 'quantum ad causam primam', 'as to the first cause').
st_sense(sensus(quantum_ad_causas_proximas), 'quantum ad causas proximas', 'as to the proximate causes').
st_sense(sensus(ut_subest_divinae_scientiae), 'ut subest divinae scientiae', 'as it is subject to the divine knowledge').
st_sense(sensus(in_seipso_consideratum), 'in seipso consideratum', 'considered in itself').
st_sense(sensus(in_sensu_composito), 'in sensu composito, de dicto', 'in the composite sense, of the saying').
st_sense(sensus(in_sensu_diviso), 'in sensu diviso, de re', 'in the divided sense, of the thing').
st_sense(sensus(per_modum_enuntiabilium), 'per modum enuntiabilium', 'in the manner of enunciables').
st_sense(sensus(per_simplicem_intelligentiam), 'per simplicem intelligentiam', 'by simple intelligence').
st_sense(sensus(similitudo_compositionis), 'similitudo compositionis', 'a likeness of composition').
st_sense(sensus(similitudo_eius_quod_significatur), 'similitudo eius quod per enuntiabilia significatur', 'a likeness of what enunciables signify').
st_sense(sensus(ad_creaturas_ut_in_seipsis), 'ad creaturas secundum quod in seipsis sunt', 'to creatures as they are in themselves').
st_sense(sensus(ad_creaturas_ut_in_deo), 'ad creaturas secundum quod sunt in Deo', 'to creatures as they are in God').
st_sense(sensus(eorum_quae_speculative_scit), 'eorum quae speculative scit', 'of what it knows speculatively').
st_sense(sensus(aliorum_scitorum), 'aliorum', 'of other things').
st_sense(sensus(scientia_humana), 'per accidens, inquantum est humana', 'accidentally, as it is human').
st_sense(sensus(scientia_per_se), 'per se, inquantum est speculativa', 'of itself, as it is speculative').

st_adjective(the_substance_of_god, la('ipsa substantia Dei', 'ipsa substantia Dei', 'ipsa substantia Dei'), 'the very substance of God', 'thing that is the very substance of God').
st_sense(sensus(actio_transiens), 'de actione in exteriorem materiam transeunte', 'of action passing into outward matter').
st_sense(sensus(actio_manens), 'de actione manente in agente', 'of action remaining in the agent').
st_sense(sensus(intelligere_non_subsistens), 'de intelligere non subsistente', 'of an act of understanding that is not subsistent').
st_sense(sensus(intelligere_subsistens), 'de intelligere subsistente', 'of a subsistent act of understanding').
st_sense(sensus(sic_ut_modus), 'si "sic" dicat modum cognitionis', 'if "so" names the mode of knowledge').
st_sense(sensus(sic_ut_medium), 'si "sic" dicat medium cognitionis', 'if "so" names the medium of knowledge').
st_sense(sensus(sicut_sunt_in_scientia), 'effectus sequitur sicut est in scientia', 'the effect follows as it is in the knowledge').
st_sense(sensus(ut_ab_aeterno_fiant), 'ut effectus ab aeterno sit', 'that the effect be from eternity').
st_sense(sensus(ad_enuntiabilia_relatum), 'si ad enuntiabilia referatur', 'if referred to enunciables').
st_sense(sensus(variatio_scientiae_divinae), 'quasi variatio sit in scientia Dei', 'as if there were a change in the knowledge of God').
st_sense(sensus(scientia_visionis), 'de scientia visionis', 'of the knowledge of vision').
st_sense(sensus(scientia_simplicis_intelligentiae), 'de scientia simplicis intelligentiae', 'of the knowledge of simple intelligence').

%   ---------------------------------------------------------------- I q.15

st_noun(idea_in_god, 'idea in Deo', f, 'idea in God', an).
st_noun(relation_multiplying_ideas, 'respectus multiplicans ideas', m, 'relation by which the ideas are multiplied', a).
st_noun(genus_singular_or_accident, 'genus, singulare vel accidens', n, 'genus, singular or accident', a).
st_adjective(having_ideas, la('ideas in mente habens', 'ideas in mente habens', 'ideas in mente habens'), 'having ideas in its mind', 'thing having ideas in its mind').
st_adjective(knowing_things_by_an_idea, la('res secundum ideam cognoscens', 'res secundum ideam cognoscens', 'res secundum ideam cognoscens'), 'knowing things by an idea', 'thing knowing things by an idea').
st_adjective(knowing_himself_by_an_idea, la('seipsum per ideam cognoscens', 'seipsum per ideam cognoscens', 'seipsum per ideam cognoscens'), 'knowing itself by an idea', 'thing knowing itself by an idea').
st_adjective(acting_through_intellect, la('per intellectum agens, non a casu', 'per intellectum agens, non a casu', 'per intellectum agens, non a casu'), 'acting through intellect, not by chance', 'thing acting through intellect, not by chance').
st_adjective(having_many_ideas, la('plures ideas habens', 'plures ideas habens', 'plures ideas habens'), 'having many ideas', 'thing having many ideas').
st_adjective(having_many_arts, la('plures artes et sapientias habens', 'plures artes et sapientias habens', 'plures artes et sapientias habens'), 'having many arts and wisdoms', 'thing having many arts and wisdoms').
st_adjective(having_real_plurality_besides_the_persons, la('aliam pluralitatem realem quam personarum habens', 'aliam pluralitatem realem quam personarum habens', 'aliam pluralitatem realem quam personarum habens'), 'having a real plurality other than that of the persons', 'thing having a real plurality other than that of the persons').
st_adjective(intending_the_order_of_the_universe, la('ordinem universi per se intendens', 'ordinem universi per se intendens', 'ordinem universi per se intendens'), 'intending the order of the universe for itself', 'thing intending the order of the universe for itself').
st_adjective(having_proper_ideas_of_all_parts, la('propriam rationem cuiuslibet partis habens', 'propriam rationem cuiuslibet partis habens', 'propriam rationem cuiuslibet partis habens'), 'having the proper idea of each part', 'thing having the proper idea of each part').
st_adjective(having_an_idea_in_god, la('ideam in Deo habens', 'ideam in Deo habens', 'ideam in Deo habens'), 'having an idea in God', 'thing having an idea in God').
st_adjective(having_an_exemplar_in_god, la('exemplar in Deo habens', 'exemplar in Deo habens', 'exemplar in Deo habens'), 'having an exemplar in God', 'thing having an exemplar in God').
st_adjective(sufficient_principle_of_knowing_and_operating, la('sufficiens principium cognoscendi et operandi omnia', 'sufficiens principium cognoscendi et operandi omnia', 'sufficiens principium cognoscendi et operandi omnia'), 'the sufficient principle of knowing and making all things', 'sufficient principle of knowing and making all things').
st_adjective(likeness_of_all_things, la('similitudo omnium rerum', 'similitudo omnium rerum', 'similitudo omnium rerum'), 'the likeness of all things', 'likeness of all things').
st_adjective(having_the_ratio_of_an_idea, la('rationem ideae habens', 'rationem ideae habens', 'rationem ideae habens'), 'having the nature of an idea', 'thing having the nature of an idea').
st_adjective(operative_principle_of_other_things, la('principium operativum aliorum', 'principium operativum aliorum', 'principium operativum aliorum'), 'the operative principle of other things', 'operative principle of other things').
st_adjective(one_only, la('unus tantum', 'una tantum', 'unum tantum'), 'one only', 'thing that is one only').
st_adjective(cause_of_something_eternal, la('causa aeterni', 'causa aeterni', 'causa aeterni'), 'the cause of something eternal', 'cause of something eternal').
st_adjective(caused_by_the_divine_intellect, la('ab intellectu divino causatus', 'ab intellectu divino causata', 'ab intellectu divino causatum'), 'caused by the divine intellect', 'thing caused by the divine intellect').
st_adjective(in_god_as_understood_by_him, la('in Deo ut intellectus ab ipso', 'in Deo ut intellecta ab ipso', 'in Deo ut intellectum ab ipso'), 'in God as understood by Him', 'thing in God as understood by Him').
st_adjective(real_relation, la('realis respectus', 'realis respectus', 'realis respectus'), 'a real relation', 'real relation').
st_adjective(known_by_god_by_its_proper_ratio, la('a Deo secundum propriam rationem cognitus', 'a Deo secundum propriam rationem cognita', 'a Deo secundum propriam rationem cognitum'), 'known by God according to its proper nature', 'thing known by God according to its proper nature').
st_adjective(never_made_by_god, la('nullo tempore a Deo factus', 'nullo tempore a Deo facta', 'nullo tempore a Deo factum'), 'made by God at no time', 'thing made by God at no time').
st_adjective(known_through_its_ratio_in_god, la('per rationem suam in Deo cognitus', 'per rationem suam in Deo cognita', 'per rationem suam in Deo cognitum'), 'known through its ratio in God', 'thing known through its ratio in God').
st_adjective(made_by_god_at_some_time, la('aliquo tempore a Deo factus', 'aliquo tempore a Deo facta', 'aliquo tempore a Deo factum'), 'made by God at some time', 'thing made by God at some time').
st_adjective(made_by_gods_practical_knowledge, la('per practicam Dei cognitionem factus', 'per practicam Dei cognitionem facta', 'per practicam Dei cognitionem factum'), 'made through the practical knowledge of God', 'thing made through the practical knowledge of God').
st_sense(sensus(idea_extra_se_existens), 'secundum ideam extra se existentem', 'by an idea existing outside Him').
st_sense(sensus(idea_in_intellectu), 'secundum ideam in intellectu suo', 'by an idea in His own intellect').
st_sense(sensus(ut_ad_ipsum_deum), 'secundum quod essentia comparatur ad ipsum Deum', 'as the essence is compared to God Himself').
st_sense(sensus(inquantum_est_essentia), 'inquantum est essentia', 'as it is the essence').
st_sense(sensus(inquantum_similitudo_rei), 'inquantum est similitudo vel ratio huius vel illius rei', 'as it is the likeness or ratio of this or that thing').
st_sense(sensus(ut_quo_intelligit), 'ut quo Deus intelligit', 'as that by which God understands').
st_sense(sensus(ut_quod_intelligit), 'ut quod Deus intelligit', 'as that which God understands').
st_sense(sensus(per_rationem_boni), 'per rationem boni', 'through the ratio of the good').
st_sense(sensus(per_propriam_rationem), 'per propriam rationem', 'through its own proper ratio').
st_sense(sensus(idea_ut_exemplar), 'secundum quod idea significat exemplar', 'as idea signifies exemplar').
st_sense(sensus(idea_ut_ratio), 'secundum quod idea significat rationem', 'as idea signifies ratio').
st_sense(sensus(idea_distincta_a_composito), 'de idea alia ab idea compositi', 'of an idea other than that of the composite').
st_sense(sensus(idea_compositi), 'de idea compositi', 'of the idea of the composite').
st_sense(sensus(secundum_positionem_platonis), 'secundum positionem Platonis', 'according to the position of Plato').
st_sense(sensus(secundum_providentiam_divinam), 'secundum providentiam divinam, quae ad singularia se extendit', 'according to divine providence, which extends to singulars').


%   ---------------------------------------------------------------- I q.16

st_noun(truth, 'veritas', f, 'truth', none).
st_noun(truth_of_our_intellect, 'veritas intellectus nostri', f, 'truth of our intellect', none).
st_noun(natural_thing, 'res naturalis', f, 'natural thing', a).
st_noun(sense_and_simple_apprehension, 'sensus vel intellectus cognoscens quod quid est', m, 'sense, or intellect knowing what a thing is', none).
st_noun(intellect_composing_and_dividing, 'intellectus componens et dividens', m, 'intellect composing and dividing', an).
st_noun(non_being, 'non ens', n, 'non-being', none).
st_noun(virtue, 'virtus', f, 'virtue', a).
st_noun(created_truth, 'veritas creata', f, 'created truth', none).
st_noun(truth_by_which_the_mind_judges, 'veritas secundum quam mens iudicat', f, 'truth by which the mind judges', none).
st_noun(truth_of_mathematical_propositions, 'veritas rationis circuli et duo et tria esse quinque', f, 'truth of the nature of a circle, and that two and three make five', none).
st_noun(truth_of_a_future_proposition, 'veritas propositionis de futuro', f, 'truth of a proposition about the future', none).
st_noun(truth_of_enuntiables, 'veritas enuntiabilium', f, 'truth of enunciables', none).
st_noun(truth_of_a_proposition, 'veritas propositionis', f, 'truth of a proposition', none).
st_name(veritas_divini_intellectus, 'veritas divini intellectus', 'the truth of the divine intellect').
st_adjective(in_things_and_not_in_the_intellect, la('in rebus et non in intellectu existens', 'in rebus et non in intellectu existens', 'in rebus et non in intellectu existens'), 'in things and not in the intellect', 'thing in things and not in the intellect').
st_adjective(true_only_as_understood_by_us, la('non verum nisi secundum quod a nobis intelligitur', 'non verum nisi secundum quod a nobis intelligitur', 'non verum nisi secundum quod a nobis intelligitur'), 'not true except as understood by us', 'thing not true except as understood by us').
st_adjective(knowing_truth, la('verum cognoscens', 'verum cognoscens', 'verum cognoscens'), 'knowing the truth', 'thing knowing the truth').
st_adjective(knowing_the_conformity, la('conformitatem sui ad rem cognoscens', 'conformitatem sui ad rem cognoscens', 'conformitatem sui ad rem cognoscens'), 'knowing its conformity to the thing', 'thing knowing its conformity to the thing').
st_adjective(having_truth, la('veritatem habens', 'veritatem habens', 'veritatem habens'), 'having truth', 'thing having truth').
st_adjective(having_its_own_truth, la('propriam veritatem habens', 'propriam veritatem habens', 'propriam veritatem habens'), 'having a truth of its own', 'thing having a truth of its own').
st_adjective(always_and_everywhere, la('semper et ubique existens', 'semper et ubique existens', 'semper et ubique existens'), 'existing always and everywhere', 'thing existing always and everywhere').
st_adjective(remaining_after_every_change, la('post omnem mutationem remanens', 'post omnem mutationem remanens', 'post omnem mutationem remanens'), 'remaining after every change', 'thing remaining after every change').
st_adjective(signifying_as_ordered_by_the_divine_mind, la('significans id quod a mente divina accipit ut significet', 'significans id quod a mente divina accipit ut significet', 'significans id quod a mente divina accipit ut significet'), 'signifying what it receives from the divine mind to signify', 'thing signifying what it receives from the divine mind to signify').
st_adjective(conformed_to_the_thing, la('rei adaequabilis', 'rei adaequabilis', 'rei adaequabilis'), 'that can be conformed to the thing', 'thing that can be conformed to the thing').
st_adjective(principally_in_the_intellect, la('principaliter in intellectu', 'principaliter in intellectu', 'principaliter in intellectu'), 'principally in the intellect', 'thing principally in the intellect').
st_adjective(caused_by_the_thing, la('a re causatus', 'a re causata', 'a re causatum'), 'caused by the thing', 'thing caused by the thing').
st_adjective(caused_by_the_being_of_the_thing, la('ab esse rei causatus', 'ab esse rei causata', 'ab esse rei causatum'), 'caused by the being of the thing', 'thing caused by the being of the thing').
st_adjective(term_of_knowledge, la('terminus cognitionis', 'terminus cognitionis', 'terminus cognitionis'), 'the term of knowledge', 'term of knowledge').
st_adjective(dependent_on_the_divine_intellect, la('secundum esse ab intellectu divino dependens', 'secundum esse ab intellectu divino dependens', 'secundum esse ab intellectu divino dependens'), 'dependent in being on the divine intellect', 'thing dependent in being on the divine intellect').
st_adjective(true_by_relation_to_the_divine_intellect, la('verus per ordinem ad intellectum divinum', 'vera per ordinem ad intellectum divinum', 'verum per ordinem ad intellectum divinum'), 'true by its relation to the divine intellect', 'thing true by its relation to the divine intellect').
st_adjective(always_true, la('semper verus', 'semper vera', 'semper verum'), 'always true', 'thing always true').
st_adjective(knowable, la('cognoscibilis', 'cognoscibilis', 'cognoscibile'), 'knowable', 'knowable thing').
st_adjective(prior_in_notion_to_being, la('ratione prior ente', 'ratione prior ente', 'ratione prius ente'), 'prior in notion to being', 'thing prior in notion to being').
st_adjective(prior_in_notion_to_good, la('ratione prior bono', 'ratione prior bono', 'ratione prius bono'), 'prior in notion to the good', 'thing prior in notion to the good').
st_adjective(a_kind_of_good, la('quoddam bonum', 'quoddam bonum', 'quoddam bonum'), 'a kind of good', 'kind of good').
st_adjective(in_things, la('in rebus', 'in rebus', 'in rebus'), 'in things', 'thing in things').
st_adjective(nearer_to_being_than_good, la('propinquior enti quam bonum', 'propinquior enti quam bonum', 'propinquius enti quam bonum'), 'nearer to being than the good is', 'thing nearer to being than the good is').
st_adjective(supreme_and_first_truth, la('ipsa summa et prima veritas', 'ipsa summa et prima veritas', 'ipsa summa et prima veritas'), 'the supreme and first truth itself', 'supreme and first truth').
st_adjective(whose_being_is_his_understanding, la('cuius esse est ipsum suum intelligere', 'cuius esse est ipsum suum intelligere', 'cuius esse est ipsum suum intelligere'), 'that whose being is its own understanding', 'thing whose being is its own understanding').
st_adjective(likeness_to_a_principle, la('similitudo principii', 'similitudo principii', 'similitudo principii'), 'the likeness to a principle', 'likeness to a principle').
st_adjective(cause_of_the_sin, la('causa peccati', 'causa peccati', 'causa peccati'), 'the cause of sin', 'cause of sin').
st_adjective(true_by_the_one_first_truth, la('una prima veritate verus', 'una prima veritate vera', 'una prima veritate verum'), 'true by the one first truth', 'thing true by the one first truth').
st_adjective(greater_than_the_mind, la('mente humana maior', 'mente humana maior', 'mente humana maius'), 'greater than the human mind', 'thing greater than the human mind').
st_adjective(measured_by_one_time, la('uno tempore mensuratus', 'uno tempore mensurata', 'uno tempore mensuratum'), 'measured by one time', 'thing measured by one time').
st_adjective(without_beginning_or_end, la('principio et fine carens', 'principio et fine carens', 'principio et fine carens'), 'without beginning or end', 'thing without beginning or end').
st_adjective(truth_of_a_created_intellect, la('veritas intellectus creati', 'veritas intellectus creati', 'veritas intellectus creati'), 'the truth of a created intellect', 'truth of a created intellect').
st_adjective(caused_by_the_same_thing_in_every_tense, la('ab eadem re causatus in praesenti, praeterito et futuro', 'ab eadem re causata in praesenti, praeterito et futuro', 'ab eadem re causatum in praesenti, praeterito et futuro'), 'caused by the same thing in present, past and future', 'thing caused by the same thing in present, past and future').
st_adjective(conformity_that_cannot_vary, la('conformitas quae variari non potest', 'conformitas quae variari non potest', 'conformitas quae variari non potest'), 'a conformity that cannot vary', 'conformity that cannot vary').
st_adjective(conformity_that_can_vary, la('conformitas quae ex utroque extremo variari potest', 'conformitas quae ex utroque extremo variari potest', 'conformitas quae ex utroque extremo variari potest'), 'a conformity that can vary from either extreme', 'conformity that can vary from either extreme').
st_sense(sensus(de_veritate_rei), 'de veritate rei', 'of the truth of the thing').
st_sense(sensus(de_veritate_intellectus), 'de veritate intellectus', 'of the truth of the intellect').
st_sense(sensus(ad_intellectum_nostrum), 'per comparationem ad intellectum nostrum', 'by relation to our intellect').
st_sense(sensus(ad_intellectum_divinum), 'per comparationem ad intellectum divinum', 'by relation to the divine intellect').
st_sense(sensus(ut_in_re_vera), 'ut in quadam re vera', 'as in a true thing').
st_sense(sensus(ut_cognitum_in_cognoscente), 'ut cognitum in cognoscente', 'as known in the knower').
st_sense(sensus(de_vero_in_intellectu), 'de vero quod est in intellectu', 'of the true as in the intellect').
st_sense(sensus(de_vero_in_rebus), 'de vero quod est in rebus, quod convertitur cum ente secundum substantiam', 'of the true as in things, which is convertible with being in substance').
st_sense(sensus(de_ente_reali), 'de ente reali', 'of real being').
st_sense(sensus(de_ente_rationis), 'de ente rationis', 'of a being of reason').
st_sense(sensus(ratio_veri_assequitur), 'quod ratio veri assequatur apprehensionem entis', 'that the notion of the true follows the apprehension of being').
st_sense(sensus(ratio_veri_apprehenditur), 'quod ens non apprehendatur nisi apprehendatur ratio veri', 'that being is not apprehended unless the notion of the true is apprehended').
st_sense(sensus(in_ordine_appetibilium), 'in ordine appetibilium', 'in the order of things desirable').
st_sense(sensus(in_ordine_intelligibilium), 'in ordine intelligibilium, ubi verum est universale', 'in the order of things intelligible, where the true is the universal').
st_sense(sensus(prius_in_re), 'prius in re', 'prior in the thing').
st_sense(sensus(prius_ratione), 'prius ratione, quod prius cadit in intellectu', 'prior in notion, what first falls into the intellect').
st_sense(sensus(veritas_particularis), 'de veritate particulari, in dictis et factis', 'of a particular truth, in words and deeds').
st_sense(sensus(veritas_communis), 'de veritate communi', 'of truth in general').
st_sense(sensus(proprie_loquendo), 'proprie loquendo', 'properly speaking').
st_sense(sensus(resolvendo_in_negativam), 'resolvendo affirmativam in negativam: esse suum non est suo intellectui dissimile', 'resolving the affirmative into a negative: His being is not unlike His intellect').
st_sense(sensus(quantum_ad_veritatem_apprehensionis), 'quantum ad veritatem quae est in apprehensione', 'as to the truth that is in the apprehension').
st_sense(sensus(quantum_ad_ipsum_actum), 'quantum ad ipsum actum, per fallaciam accidentis', 'as to the act itself, by a fallacy of accident').
st_sense(sensus(de_veritate_prima), 'de veritate prima, quae in anima resultat sicut in speculo', 'of the first truth, reflected in the soul as in a mirror').
st_sense(sensus(de_veritate_creata), 'de veritate creata', 'of created truth').
st_sense(sensus(de_veritate_rerum), 'secundum quod res dicuntur verae per comparationem ad intellectum divinum', 'as things are called true by relation to the divine intellect').
st_sense(sensus(in_mente_divina), 'in mente divina', 'in the divine mind').
st_sense(sensus(in_seipsis), 'in seipsis', 'in themselves').
st_sense(sensus(habens_unde_se_extendat), 'quod habet in se unde se extendat ad omne tempus', 'what has in itself the means to extend to all time').
st_sense(sensus(per_abstractionem_ab_hic_et_nunc), 'quod abstrahit ab hic et nunc', 'what abstracts from here and now').
st_sense(sensus(in_causa_sempiterna), 'in causa sempiterna', 'in its eternal cause').
st_sense(sensus(in_intellectu_nostro), 'in intellectu nostro', 'in our intellect').
st_sense(sensus(de_veritate_divina), 'de veritate divina', 'of the divine truth').
st_sense(sensus(de_veritate_humana), 'de veritate intellectus nostri', 'of the truth of our intellect').
st_sense(sensus(aliqua_veritas_remanet), 'quod aliqua veritas remaneat', 'that some truth remains').
st_sense(sensus(eadem_veritas_remanet), 'quod eadem veritas remaneat quae prius erat', 'that the same truth remains that was before').
st_sense(sensus(veritate_rei), 'veritate rei, inquantum est vox significativa', 'with the truth of a thing, as a significant sound').
st_sense(sensus(veritate_significationis), 'veritate significationis, inquantum significat opinionem veram', 'with the truth of signification, as it signifies a true opinion').
st_sense(sensus(eadem_res), 'quod sit eadem res', 'that it is the same thing').
st_sense(sensus(eodem_modo_se_habens), 'quod eodem modo se habeat', 'that it stands in the same way').


%   ---------------------------------------------------------------- I q.17

st_noun(sense_power, 'sensus', m, 'sense', none).
st_noun(intellect_knowing_quiddity, 'intellectus cognoscens quod quid est', m, 'intellect knowing what a thing is', an).
st_adjective(deceiving, la('fallens', 'fallens', 'fallens'), 'deceiving', 'thing that deceives').
st_adjective(reporting_as_it_is_affected, la('ita nuntians ut afficitur', 'ita nuntians ut afficitur', 'ita nuntians ut afficitur'), 'reporting as it is affected', 'thing reporting as it is affected').
st_adjective(judging_common_and_accidental_sensibles, la('de sensibilibus communibus et per accidens iudicans', 'de sensibilibus communibus et per accidens iudicans', 'de sensibilibus communibus et per accidens iudicans'), 'judging of common and accidental sensibles', 'thing judging of common and accidental sensibles').
st_adjective(able_to_attribute_what_does_not_follow, la('rei attribuere potens aliquid quod eam non consequitur', 'rei attribuere potens aliquid quod eam non consequitur', 'rei attribuere potens aliquid quod eam non consequitur'), 'able to attribute to a thing what does not follow from it', 'thing able to attribute to a thing what does not follow from it').
st_adjective(positing_an_unadequated_acceptance, la('acceptionem rei non adaequatam ponens', 'acceptionem rei non adaequatam ponens', 'acceptionem rei non adaequatam ponens'), 'positing an acceptance not equated to the thing', 'thing positing an acceptance not equated to the thing').
st_adjective(false_by_relation_to_the_divine_intellect, la('falsus per comparationem ad intellectum divinum', 'falsa per comparationem ad intellectum divinum', 'falsum per comparationem ad intellectum divinum'), 'false by relation to the divine intellect', 'thing false by relation to the divine intellect').
st_adjective(false_by_relation_to_our_intellect, la('secundum quid falsus per comparationem ad intellectum nostrum', 'secundum quid falsa per comparationem ad intellectum nostrum', 'secundum quid falsum per comparationem ad intellectum nostrum'), 'false in a certain respect, by relation to our intellect', 'thing false in a certain respect, by relation to our intellect').
st_adjective(dependent_on_the_divine_ordering, la('ex ordinatione divini intellectus procedens', 'ex ordinatione divini intellectus procedens', 'ex ordinatione divini intellectus procedens'), 'proceeding from the ordering of the divine intellect', 'thing proceeding from the ordering of the divine intellect').
st_adjective(false_as_to_what_does_not_belong_to_it, la('falsus quantum ad id quod ei non inest', 'falsa quantum ad id quod ei non inest', 'falsum quantum ad id quod ei non inest'), 'false as to what does not belong to it', 'thing false as to what does not belong to it').
st_adjective(capable_of_false_apprehension, la('falsitatis capax', 'falsitatis capax', 'falsitatis capax'), 'capable of falsity', 'thing capable of falsity').
st_adjective(always_right, la('semper rectus', 'semper recta', 'semper rectum'), 'always right', 'thing always right').
st_adjective(informed_by_the_likeness_of_its_proper_object, la('similitudine proprii obiecti directe informatus', 'similitudine proprii obiecti directe informata', 'similitudine proprii obiecti directe informatum'), 'directly informed by the likeness of its proper object', 'thing directly informed by the likeness of its proper object').
st_adjective(false, la('falsus', 'falsa', 'falsum'), 'false', 'false thing').
st_adjective(contrary_to_the_true, la('vero contrarius', 'vero contraria', 'vero contrarium'), 'contrary to the true', 'thing contrary to the true').
st_adjective(opposed_as_non_being_to_being, la('oppositus sicut quod non est ei quod est', 'opposita sicut quod non est ei quod est', 'oppositum sicut quod non est ei quod est'), 'opposed as what is not to what is', 'thing opposed as what is not to what is').
st_adjective(founded_on_the_true, la('in vero fundatus', 'in vero fundata', 'in vero fundatum'), 'founded on the true', 'thing founded on the true').
st_adjective(not_contrary_to_what_it_is_founded_on, la('ei in quo fundatur non contrarius', 'ei in quo fundatur non contraria', 'ei in quo fundatur non contrarium'), 'not contrary to that on which it is founded', 'thing not contrary to that on which it is founded').
st_adjective(opposed_to_the_divine_truth, la('veritati divinae oppositus', 'veritati divinae opposita', 'veritati divinae oppositum'), 'opposed to the divine truth', 'thing opposed to the divine truth').
st_sense(sensus(secundum_id_quod_est), 'secundum id quod est', 'according to what it is').
st_sense(sensus(secundum_id_quod_non_est), 'secundum id quod non est', 'according to what it is not').
st_sense(sensus(per_se_fallere), 'per se', 'of themselves').
st_sense(sensus(per_accidens_fallere), 'per accidens, dando occasionem falsitatis', 'accidentally, by giving occasion of falsity').
st_sense(sensus(circa_ipsum_sentire), 'circa ipsum sentire', 'about the sensing itself').
st_sense(sensus(circa_rem), 'circa rem', 'about the thing').
st_sense(sensus(circa_proprium_obiectum), 'circa proprium obiectum', 'about its proper object').
st_sense(sensus(circa_sensibilia_communia), 'circa sensibilia communia et per accidens', 'about common and accidental sensibles').
st_sense(sensus(falsitas_ut_cognita), 'de falsitate ut cognita, sicut in cognoscente verum et falsum', 'of falsity as known, as in what knows the true and the false').
st_sense(sensus(falsitas_in_apprehensione), 'de falsitate in apprehensione, quae res aliter quam sint apprehendit', 'of falsity in an apprehension of things otherwise than they are').
st_sense(sensus(proprie_intelligendo), 'proprie intelligendo, reducendo in quod quid est', 'understanding properly, by reducing to what a thing is').
st_sense(sensus(in_omni_operatione_intellectus), 'in omni operatione intellectus', 'in every operation of the intellect').
st_sense(sensus(intellectus_principiorum), 'secundum quod intellectus est principiorum', 'as intellect is of principles').
st_sense(sensus(intellectus_componens), 'secundum quod intellectus componit et dividit', 'as intellect composes and divides').
st_sense(sensus(in_vero_sibi_contrario), 'in vero sibi contrario', 'in the true contrary to it').
st_sense(sensus(deus_in_se_consideratus), 'Deo prout in se consideratur', 'to God as considered in Himself').
st_sense(sensus(in_apprehensione_nostra), 'in apprehensione nostra, ubi verae opinioni contrariatur falsa', 'in our apprehension, where a false opinion is contrary to the true').


%   ---------------------------------------------------------------- I q.18

st_noun(inanimate_body, 'corpus inanimatum', n, 'inanimate body', an).
st_noun(element, 'elementum', n, 'element', an).
st_noun(life_properly, 'vita proprie sumpta', f, 'life properly taken', none).
st_adjective(living, la('vivens', 'vivens', 'vivens'), 'living', 'living thing').
st_adjective(having_a_principle_of_local_motion, la('principium motus localis habens', 'principium motus localis habens', 'principium motus localis habens'), 'having a principle of local motion', 'thing having a principle of local motion').
st_adjective(having_life_most_properly, la('maxime proprie vitam habens', 'maxime proprie vitam habens', 'maxime proprie vitam habens'), 'having life most properly', 'thing having life most properly').
st_adjective(having_a_principle_of_life, la('aliquod vivendi principium habens', 'aliquod vivendi principium habens', 'aliquod vivendi principium habens'), 'having some principle of life', 'thing having some principle of life').
st_adjective(having_a_vegetative_soul, la('animam vegetabilem habens', 'animam vegetabilem habens', 'animam vegetabilem habens'), 'having a vegetative soul', 'thing having a vegetative soul').
st_adjective(signifying_the_substance_that_moves_itself, la('substantiam significans cui convenit movere seipsam', 'substantiam significans cui convenit movere seipsam', 'substantiam significans cui convenit movere seipsam'), 'signifying the substance to which it belongs to move itself', 'thing signifying the substance to which it belongs to move itself').
st_adjective(below_plants, la('infra plantas', 'infra plantas', 'infra plantas'), 'below plants', 'thing below plants').
st_adjective(moved_only_by_another, la('ab alio tantum motus', 'ab alio tantum mota', 'ab alio tantum motum'), 'moved only by another', 'thing moved only by another').
st_adjective(the_being_of_the_living, la('ipsum esse viventium', 'ipsum esse viventium', 'ipsum esse viventium'), 'the very being of living things', 'being of living things').
st_adjective(an_operation, la('operatio quaedam', 'operatio quaedam', 'operatio quaedam'), 'an operation', 'operation').
st_adjective(divided_into_operations, la('per operationes divisus', 'per operationes divisa', 'per operationes divisum'), 'divided by operations', 'thing divided by operations').
st_adjective(distinguished_by_operations, la('secundum operationes diversificatus', 'secundum operationes diversificata', 'secundum operationes diversificatum'), 'distinguished by operations', 'thing distinguished by operations').
st_adjective(substantial_predicate, la('praedicatum substantiale', 'praedicatum substantiale', 'praedicatum substantiale'), 'a substantial predicate', 'substantial predicate').
st_adjective(the_divine_life_as_in_god, la('in Deo ipsa vita divina', 'in Deo ipsa vita divina', 'in Deo ipsa vita divina'), 'in God the divine life itself', 'thing that is in God the divine life itself').
st_adjective(motion_in_god, la('in Deo motus', 'in Deo motus', 'in Deo motus'), 'motion in God', 'thing that is motion in God').
st_adjective(truer_in_god_than_in_itself, la('verius in Deo quam in seipso', 'verius in Deo quam in seipsa', 'verius in Deo quam in seipso'), 'truer in God than in itself', 'thing truer in God than in itself').
st_sense(sensus(per_proprietatem), 'per proprietatem', 'properly').
st_sense(sensus(a_movente_intrinseco), 'de his quae a movente intrinseco, seipsis, moventur', 'of what is moved by an intrinsic mover, by itself').
st_sense(sensus(a_movente_extrinseco), 'de his quae a motore extrinseco moventur', 'of what is moved by an extrinsic mover').
st_sense(sensus(pro_esse_sic_operantium), 'pro ipso esse sic operantium, idest habere naturam ad operandum', 'for the being of what so operates, that is, having a nature for operating').
st_sense(sensus(pro_operationibus), 'pro ipsis operationibus', 'for the operations themselves').
st_sense(sensus(in_natura_corruptibili), 'in natura corruptibili', 'in a corruptible nature').
st_sense(sensus(in_rebus_incorruptibilibus), 'in rebus incorruptibilibus', 'in incorruptible things').
st_sense(sensus(ut_contenta_virtute_divina), 'inquantum continentur et conservantur virtute divina', 'as they are contained and preserved by the divine power').
st_sense(sensus(ut_in_cognoscente), 'sicut in cognoscente, per proprias rationes', 'as in the knower, by their proper ideas').
st_sense(sensus(secundum_rationem_formae), 'secundum rationem formae', 'as to the nature of the form').
st_sense(sensus(secundum_modum_essendi), 'secundum modum essendi', 'as to the mode of being').
st_sense(sensus(esse_hoc_ut_homo), 'quantum ad esse hoc, utpote hominem vel equum', 'as to being this, as man or horse').
st_sense(sensus(esse_simpliciter), 'quantum ad esse simpliciter, quod in mente divina est increatum', 'as to being simply, which in the divine mind is uncreated').


%   ---------------------------------------------------------------- I q.19

st_name(velle_dei, 'velle Dei', 'the willing of God').
st_name(voluntas_dei, 'voluntas Dei', 'the will of God').
st_name(operatio_dei, 'operatio Dei', 'the operation of God').
st_name(salus_omnium_hominum, 'salus omnium hominum', 'the salvation of all men').
st_name(quinque_signa_voluntatis, 'quinque signa voluntatis divinae: prohibitio, praeceptum, consilium, operatio et permissio', 'the five signs of the divine will: prohibition, precept, counsel, operation and permission').
st_noun(evil_of_fault, 'malum culpae', n, 'evil of fault', an).
st_noun(evil_of_natural_defect_or_penalty, 'malum naturalis defectus vel poenae', n, 'evil of natural defect or of penalty', an).
st_noun(possible_good, 'bonum quod fieri potest', n, 'good that can be done', a).
st_noun(science_assigning_causes, 'scientia causas effectuum assignans', f, 'science assigning the causes of effects', a).
st_noun(sign_of_knowledge_in_us, 'quod in nobis solet esse signum scientiae', n, 'what in us is usually a sign of knowledge', none).
st_noun(sign_of_will_in_us, 'quod in nobis solet esse signum voluntatis', n, 'what in us is usually a sign of will', none).
st_noun(willed_by_god, 'a Deo volitum', n, 'thing willed by God', a).
st_noun(willed_by_god_other_than_himself, 'aliud a se a Deo volitum', n, 'thing other than Himself willed by God', a).
st_noun(rational_will, 'voluntas rationabilis', f, 'reasonable will', a).
st_noun(good_that_comes_about, 'bonum quod fit', n, 'good that comes about', a).
st_noun(means_without_which_the_end_can_be, 'id ad finem sine quo finis esse potest', n, 'means without which the end can be', a).
st_noun(effect_of_a_cause_that_cannot_be_hindered, 'effectus causae quae non potest impediri', m, 'effect of a cause that cannot be hindered', an).
st_noun(way_of_showing_that_one_wills_something, 'modus quo declaratur aliquem velle aliquid', m, 'way of showing that one wills something', a).
st_noun(universal_cause_of_all_things, 'universalis causa omnium rerum', f, 'universal cause of all things', a).
st_noun(first_cause_not_excluding_secondary_causes, 'causa prima non excludens causas medias', f, 'first cause not excluding intermediate causes', a).
st_noun(cause_as_commanding, 'causa ut imperans', f, 'cause as commanding', a).
st_noun(sign_of_the_divine_will, 'signum divinae voluntatis', n, 'sign of the divine will', a).
st_noun(moved_mover, 'movens motum', n, 'mover that is moved', a).
st_adjective(able_to_be_bent_either_way, la('in utramque partem flecti potens', 'in utramque partem flecti potens', 'in utramque partem flecti potens'), 'able to be inclined to either side', 'thing able to be inclined to either side').
st_adjective(able_to_choose_evil, la('malum eligere potens', 'malum eligere potens', 'malum eligere potens'), 'able to choose evil', 'thing able to choose evil').
st_adjective(able_to_will_and_not_to_will_the_same, la('idem velle et non velle potens', 'idem velle et non velle potens', 'idem velle et non velle potens'), 'able to will and not to will the same thing', 'thing able to will and not to will the same thing').
st_adjective(acting_by_his_essence, la('per essentiam suam agens', 'per essentiam suam agens', 'per essentiam suam agens'), 'acting by its essence', 'thing acting by its essence').
st_adjective(acting_by_necessity_of_nature, la('per necessitatem naturae agens', 'per necessitatem naturae agens', 'per necessitatem naturae agens'), 'acting by necessity of nature', 'thing acting by necessity of nature').
st_adjective(acting_by_will, la('per voluntatem agens', 'per voluntatem agens', 'per voluntatem agens'), 'acting by will', 'thing acting by will').
st_adjective(assigning_fewer_signs_to_evil_than_to_good, la('pauciora signa respectu mali quam respectu boni assignans', 'pauciora signa respectu mali quam respectu boni assignans', 'pauciora signa respectu mali quam respectu boni assignans'), 'assigning fewer signs to evil than to good', 'thing assigning fewer signs to evil than to good').
st_adjective(bearing_at_times_on_the_same_thing, la('quandoque circa idem existens', 'quandoque circa idem existens', 'quandoque circa idem existens'), 'bearing at times on the same thing', 'thing bearing at times on the same thing').
st_adjective(called_metaphorically_the_knowledge_of_god, la('metaphorice scientia Dei dictum', 'metaphorice scientia Dei dictum', 'metaphorice scientia Dei dictum'), 'metaphorically called the knowledge of God', 'thing metaphorically called the knowledge of God').
st_adjective(called_metaphorically_the_will_of_god, la('metaphorice voluntas Dei dictum', 'metaphorice voluntas Dei dictum', 'metaphorice voluntas Dei dictum'), 'metaphorically called the will of God', 'thing metaphorically called the will of God').
st_adjective(cause_of_things_because_he_is_good, la('causa rerum per hoc quod bonus est', 'causa rerum per hoc quod bonus est', 'causa rerum per hoc quod bonus est'), 'the cause of things by being good', 'thing the cause of things by being good').
st_adjective(cause_of_things_only_through_the_will, la('causa rerum non nisi per voluntatem', 'causa rerum non nisi per voluntatem', 'causa rerum non nisi per voluntatem'), 'the cause of things only through the will', 'thing the cause of things only through the will').
st_adjective(changing_his_sentence, la('sententiam suam mutans', 'sententiam suam mutans', 'sententiam suam mutans'), 'changing what he has pronounced', 'thing changing what he has pronounced').
st_adjective(choosing, la('praeeligens', 'praeeligens', 'praeeligens'), 'choosing', 'thing choosing').
st_adjective(coming_about_of_necessity, la('ex necessitate eveniens', 'ex necessitate eveniens', 'ex necessitate eveniens'), 'coming about of necessity', 'thing coming about of necessity').
st_adjective(coming_to_pass, la('eveniens', 'eveniens', 'eveniens'), 'coming to pass', 'thing coming to pass').
st_adjective(contributing_to_the_perfection_of_the_universe, la('ad perfectionem universi conferens', 'ad perfectionem universi conferens', 'ad perfectionem universi conferens'), 'conducing to the perfection of the universe', 'thing conducing to the perfection of the universe').
st_adjective(depending_on_the_divine_will_alone, la('ex sola divina voluntate dependens', 'ex sola divina voluntate dependens', 'ex sola divina voluntate dependens'), 'depending on the divine will alone', 'thing depending on the divine will alone').
st_adjective(depriving_of_order_to_the_divine_good, la('ordinem ad bonum divinum privans', 'ordinem ad bonum divinum privans', 'ordinem ad bonum divinum privans'), 'depriving of order to the divine good', 'thing depriving of order to the divine good').
st_adjective(desiring_what_it_has_not, la('rem non habitam appetens', 'rem non habitam appetens', 'rem non habitam appetens'), 'desiring what it has not', 'thing desiring what it has not').
st_adjective(false_or_superfluous_if_assigned_to_god, la('circa voluntatem divinam assignatum aut falsum aut superfluum', 'circa voluntatem divinam assignatum aut falsum aut superfluum', 'circa voluntatem divinam assignatum aut falsum aut superfluum'), 'false or superfluous if assigned to the divine will', 'thing false or superfluous if assigned to the divine will').
st_adjective(first_in_the_order_of_agents, la('primum in ordine agentium', 'primum in ordine agentium', 'primum in ordine agentium'), 'first in the order of agents', 'thing first in the order of agents').
st_adjective(fittingly_assigned_as_signs_of_the_divine_will, la('convenienter signa divinae voluntatis positum', 'convenienter signa divinae voluntatis positum', 'convenienter signa divinae voluntatis positum'), 'fittingly assigned as signs of the divine will', 'thing fittingly assigned as signs of the divine will').
st_adjective(having_a_cause_of_its_willing, la('causam volendi habens', 'causam volendi habens', 'causam volendi habens'), 'having a cause of its willing', 'thing having a cause of its willing').
st_adjective(having_a_mutable_will, la('mutabilem voluntatem habens', 'mutabilem voluntatem habens', 'mutabilem voluntatem habens'), 'having a changeable will', 'thing having a changeable will').
st_adjective(having_a_will_determined_by_another, la('voluntatem ab alio determinatam habens', 'voluntatem ab alio determinatam habens', 'voluntatem ab alio determinatam habens'), 'having a will determined by another', 'thing having a will determined by another').
st_adjective(having_a_will_moved_by_another, la('voluntatem ab alio motam habens', 'voluntatem ab alio motam habens', 'voluntatem ab alio motam habens'), 'having a will moved by another', 'thing having a will moved by another').
st_adjective(having_a_will_that_determines_itself, la('voluntatem seipsam determinantem habens', 'voluntatem seipsam determinantem habens', 'voluntatem seipsam determinantem habens'), 'having a will that determines itself', 'thing having a will that determines itself').
st_adjective(having_an_end, la('aliquem finem habens', 'aliquem finem habens', 'aliquem finem habens'), 'having an end', 'thing having an end').
st_adjective(having_an_intellect, la('intellectum habens', 'intellectum habens', 'intellectum habens'), 'having an intellect', 'thing having an intellect').
st_adjective(having_determinate_being, la('esse determinatum habens', 'esse determinatum habens', 'esse determinatum habens'), 'having a determinate being', 'thing having a determinate being').
st_adjective(having_free_choice, la('liberum arbitrium habens', 'liberum arbitrium habens', 'liberum arbitrium habens'), 'having free choice', 'thing having free choice').
st_adjective(having_necessity_from_something_prior, la('necessitatem ex priori habens', 'necessitatem ex priori habens', 'necessitatem ex priori habens'), 'having necessity from something prior', 'thing having necessity from something prior').
st_adjective(having_something_greater_than_itself, la('aliquid se maius habens', 'aliquid se maius habens', 'aliquid se maius habens'), 'having something greater than itself', 'thing having something greater than itself').
st_adjective(having_will, la('voluntatem habens', 'voluntatem habens', 'voluntatem habens'), 'having will', 'thing having will').
st_adjective(impeded_by_a_defect_of_secondary_causes, la('per defectum causarum secundarum impedibilis', 'per defectum causarum secundarum impedibilis', 'per defectum causarum secundarum impedibilis'), 'able to be hindered by a defect of secondary causes', 'thing able to be hindered by a defect of secondary causes').
st_adjective(imperfect_in_will, la('secundum voluntatem imperfectum', 'secundum voluntatem imperfectum', 'secundum voluntatem imperfectum'), 'imperfect in will', 'thing imperfect in will').
st_adjective(inclining_to_produce_what_the_intellect_conceives, la('ad agendum quod intellectu conceptum est inclinans', 'ad agendum quod intellectu conceptum est inclinans', 'ad agendum quod intellectu conceptum est inclinans'), 'inclining to put in act what the intellect has conceived', 'thing inclining to put in act what the intellect has conceived').
st_adjective(joined_to_a_good_god_wills, la('alicui bono a Deo volito coniunctum', 'alicui bono a Deo volito coniunctum', 'alicui bono a Deo volito coniunctum'), 'joined to some good that God wills', 'thing joined to some good that God wills').
st_adjective(knowing_every_truth, la('omne verum sciens', 'omne verum sciens', 'omne verum sciens'), 'knowing every truth', 'thing knowing every truth').
st_adjective(knowing_of_necessity_whatever_he_knows, la('quidquid scit ex necessitate sciens', 'quidquid scit ex necessitate sciens', 'quidquid scit ex necessitate sciens'), 'knowing of necessity whatever He knows', 'thing knowing of necessity whatever it knows').
st_adjective(making_something_worse, la('aliquid deterius faciens', 'aliquid deterius faciens', 'aliquid deterius faciens'), 'making something worse', 'thing making something worse').
st_adjective(manifold, la('multiplex', 'multiplex', 'multiplex'), 'manifold', 'thing manifold').
st_adjective(not_always_doing_the_same_things_voluntarily, la('non semper eadem voluntarie faciens', 'non semper eadem voluntarie faciens', 'non semper eadem voluntarie faciens'), 'not always doing the same things, and doing them voluntarily', 'thing not always doing the same things, and doing them voluntarily').
st_adjective(of_one_order, la('unius ordinis', 'unius ordinis', 'unius ordinis'), 'of one order', 'thing of one order').
st_adjective(of_the_will_of_good_pleasure, la('de voluntate beneplaciti', 'de voluntate beneplaciti', 'de voluntate beneplaciti'), 'of the will of good pleasure', 'thing of the will of good pleasure').
st_adjective(one_and_simple, la('unum et simplex', 'unum et simplex', 'unum et simplex'), 'one and simple', 'thing one and simple').
st_adjective(other_than_itself, la('aliud a se', 'aliud a se', 'aliud a se'), 'other than itself', 'thing other than itself').
st_adjective(repenting_of_what_he_has_made, la('de eo quod fecit poenitens', 'de eo quod fecit poenitens', 'de eo quod fecit poenitens'), 'repenting of what he has done', 'thing repenting of what he has done').
st_adjective(satisfied_by_its_own_goodness, la('sua bonitate satiatus', 'sua bonitate satiatus', 'sua bonitate satiatus'), 'satisfied by its own goodness', 'thing satisfied by its own goodness').
st_adjective(superfluous, la('supervacuus', 'supervacuus', 'supervacuus'), 'superfluous', 'thing superfluous').
st_adjective(willed_by_counsel, la('ex consilio voluntatis volitum', 'ex consilio voluntatis volitum', 'ex consilio voluntatis volitum'), 'willed by the counsel of the will', 'thing willed by the counsel of the will').
st_adjective(willed_by_god_as_such, la('a Deo inquantum huiusmodi volitum', 'a Deo inquantum huiusmodi volitum', 'a Deo inquantum huiusmodi volitum'), 'willed by God as such', 'thing willed by God as such').
st_adjective(willed_by_god_by_accident, la('a Deo per accidens volitum', 'a Deo per accidens volitum', 'a Deo per accidens volitum'), 'willed by God by accident', 'thing willed by God by accident').
st_adjective(willed_by_god_from_eternity, la('a Deo ab aeterno volitum', 'a Deo ab aeterno volitum', 'a Deo ab aeterno volitum'), 'willed by God from eternity', 'thing willed by God from eternity').
st_adjective(willed_by_god_in_any_way, la('a Deo aliquo modo volitum', 'a Deo aliquo modo volitum', 'a Deo aliquo modo volitum'), 'willed by God in any way', 'thing willed by God in any way').
st_adjective(willed_by_god_naturally, la('a Deo naturaliter volitum', 'a Deo naturaliter volitum', 'a Deo naturaliter volitum'), 'willed by God naturally', 'thing willed by God naturally').
st_adjective(willed_by_god_with_absolute_necessity, la('a Deo ex necessitate absoluta volitum', 'a Deo ex necessitate absoluta volitum', 'a Deo ex necessitate absoluta volitum'), 'willed by God with absolute necessity', 'thing willed by God with absolute necessity').
st_adjective(willed_by_god_with_necessity_of_supposition, la('a Deo ex necessitate suppositionis volitum', 'a Deo ex necessitate suppositionis volitum', 'a Deo ex necessitate suppositionis volitum'), 'willed by God with necessity of supposition', 'thing willed by God with necessity of supposition').
st_adjective(willed_to_come_about_contingently, la('a Deo contingenter fieri volitum', 'a Deo contingenter fieri volitum', 'a Deo contingenter fieri volitum'), 'willed by God to come about contingently', 'thing willed by God to come about contingently').
st_adjective(willed_to_come_about_necessarily, la('a Deo necessario fieri volitum', 'a Deo necessario fieri volitum', 'a Deo necessario fieri volitum'), 'willed by God to come about necessarily', 'thing willed by God to come about necessarily').
st_adjective(willing_effects_to_proceed_from_definite_causes, la('effectus ex causis certis provenire volens', 'effectus ex causis certis provenire volens', 'effectus ex causis certis provenire volens'), 'willing effects to proceed from definite causes', 'thing willing effects to proceed from definite causes').
st_adjective(willing_end_and_means_in_one_act, la('uno actu finem et ea quae sunt ad finem volens', 'uno actu finem et ea quae sunt ad finem volens', 'uno actu finem et ea quae sunt ad finem volens'), 'willing in one act the end and what is for the end', 'thing willing in one act the end and what is for the end').
st_adjective(willing_every_good_only_in_willing_himself, la('omne bonum non nisi volendo se volens', 'omne bonum non nisi volendo se volens', 'omne bonum non nisi volendo se volens'), 'willing every good only in willing Himself', 'thing willing every good only in willing itself').
st_adjective(willing_his_own_goodness_of_necessity, la('bonitatem suam ex necessitate volens', 'bonitatem suam ex necessitate volens', 'bonitatem suam ex necessitate volens'), 'willing His own goodness of necessity', 'thing willing its own goodness of necessity').
st_adjective(willing_many_only_through_one, la('multa non nisi per unum volens', 'multa non nisi per unum volens', 'multa non nisi per unum volens'), 'willing the many only through the one', 'thing willing the many only through the one').
st_adjective(willing_others_only_for_his_goodness, la('alia non nisi propter suam bonitatem volens', 'alia non nisi propter suam bonitatem volens', 'alia non nisi propter suam bonitatem volens'), 'willing other things only for the sake of His goodness', 'thing willing other things only for the sake of its goodness').
st_adjective(willing_some_things_not_of_necessity, la('aliqua non ex necessitate volens', 'aliqua non ex necessitate volens', 'aliqua non ex necessitate volens'), 'willing some things not of necessity', 'thing willing some things not of necessity').
st_adjective(willing_that_evils_of_fault_come_about, la('mala culpae fieri volens', 'mala culpae fieri volens', 'mala culpae fieri volens'), 'willing that evils of fault be done', 'thing willing that evils of fault be done').
st_adjective(willing_that_evils_of_fault_do_not_come_about, la('mala culpae non fieri volens', 'mala culpae non fieri volens', 'mala culpae non fieri volens'), 'willing that evils of fault be not done', 'thing willing that evils of fault be not done').
st_adjective(said_of_god_both_properly_and_metaphorically, la('de Deo et proprie et metaphorice dictum', 'de Deo et proprie et metaphorice dicta', 'de Deo et proprie et metaphorice dictum'), 'said of God both properly and metaphorically', 'thing said of God both properly and metaphorically').
st_adjective(distinguished_into_will_of_good_pleasure_and_will_of_sign, la('in voluntatem beneplaciti et voluntatem signi distinctus', 'in voluntatem beneplaciti et voluntatem signi distincta', 'in voluntatem beneplaciti et voluntatem signi distinctum'), 'distinguished into the will of good pleasure and the will of sign', 'thing distinguished into the will of good pleasure and the will of sign').
st_adjective(willing_things_other_than_itself, la('alia a se volens', 'alia a se volens', 'alia a se volens'), 'willing things other than itself', 'thing willing things other than itself').
st_adjective(willing_to_communicate_its_good_to_others, la('bonum suum aliis communicare volens', 'bonum suum aliis communicare volens', 'bonum suum aliis communicare volens'), 'willing to communicate its good to others', 'thing willing to communicate its good to others').
st_adjective(willing_to_permit_evils_to_come_about, la('mala fieri permittere volens', 'mala fieri permittere volens', 'mala fieri permittere volens'), 'willing to permit evils to be done', 'thing willing to permit evils to be done').
st_sense(sensus(ab_appetendo_nominata), 'quantum ad nomen, quod ab appetendo sumitur', 'as to the name, which is taken from desiring').
st_sense(sensus(hunc_solum_actum_habens), 'quasi hunc solum actum habeat, ut appetat quae non habet', 'as if it had only this act, to desire what it has not').
st_sense(sensus(finis_aliud_a_deo), 'de fine qui sit aliud a Deo', 'of an end that is other than God').
st_sense(sensus(finis_ipse_deus), 'de fine qui est ipse Deus, finis omnium quae ab eo fiunt', 'of the end that is God Himself, the end of all things made by Him').
st_sense(sensus(obiecto_extra_voluntatem), 'de voluntate cuius obiectum principale est bonum extra voluntatem', 'of a will whose principal object is a good outside the will').
st_sense(sensus(obiecto_ipsa_essentia), 'de voluntate cuius obiectum est bonitas sua, quae est eius essentia', 'of a will whose object is its own goodness, which is its essence').
st_sense(sensus(volita_propter_se), 'de volitis etiam propter se', 'of things willed also for their own sake').
st_sense(sensus(volita_tantum_propter_finem), 'de volitis tantum propter finem', 'of things willed only for the sake of the end').
st_sense(sensus(nisi_ratione_suae_bonitatis), 'nihil aliud vult nisi ratione suae bonitatis', 'it wills nothing else except by reason of its goodness').
st_sense(sensus(nihil_aliud_simpliciter), 'nihil aliud vult simpliciter', 'it wills nothing else at all').
st_sense(sensus(multa_per_multa_volita), 'si multa per multa volerentur', 'if the many were willed through many').
st_sense(sensus(multa_per_unum_volita), 'cum multa non velit nisi per unum, quod est bonitas sua', 'since He wills the many only through the one, His goodness').
st_sense(sensus(ex_suppositione), 'ex suppositione', 'by supposition').
st_sense(sensus(non_praeter_naturam), 'non innaturale aut contra naturam, quia in Deo nihil est praeter naturam', 'not unnatural or against nature, as nothing in God is over and above His nature').
st_sense(sensus(ex_necessitate_naturae), 'naturale, quasi ex necessitate naturae', 'natural, as from necessity of nature').
st_sense(sensus(ex_defectu_voliti), 'ex defectu qui competit volito', 'from a defect belonging to the thing willed').
st_sense(sensus(ex_defectu_voluntatis), 'ex defectu voluntatis divinae', 'from a defect of the divine will').
st_sense(sensus(causa_ex_se_contingens), 'de causa quae est ex se contingens', 'of a cause that is contingent of itself').
st_sense(sensus(causa_ex_se_necessaria), 'de voluntate quae ex se necessitatem habet', 'of a will that is necessary of itself').
st_sense(sensus(quantum_ad_actum_in_se), 'quantum ad ipsum velle, quod in se est necessarium', 'as to the willing itself, which is necessary in itself').
st_sense(sensus(quantum_ad_habitudinem_ad_obiecta), 'quantum ad habitudinem ad volita', 'as to the relation to the things willed').
st_sense(sensus(electio_ut_discretio), 'electio prout discretionem quandam importat', 'choice as it implies a certain discrimination').
st_sense(sensus(electio_simpliciter), 'electio simpliciter', 'choice simply').
st_sense(sensus(essentia_quae_non_est_velle), 'si essentia agentis non esset eius velle', 'if the agent''s essence were not its willing').
st_sense(sensus(essentia_quae_est_velle), 'cum essentia Dei sit eius intelligere et velle', 'since the essence of God is His understanding and willing').
st_sense(sensus(sicut_ignis_quia_calidus), 'sicut ignis causa est calefactionis, quia est calidus', 'as fire is the cause of heat, being hot').
st_sense(sensus(bonitas_ut_ratio_volendi), 'inquantum bonitas sua est ei ratio volendi omnia alia', 'inasmuch as His goodness is His reason for willing all other things').
st_sense(sensus(diversis_actibus_volendi), 'in eo qui alio actu vult finem et alio ea quae sunt ad finem', 'in one who wills the end by one act and the means by another').
st_sense(sensus(uno_actu_volendi), 'in eo qui uno actu vult finem et ea quae sunt ad finem', 'in one who wills the end and the means in one act').
st_sense(sensus(causae_quaesitae_ut_primae), 'si aliae causae quaererentur ut primae, et non dependentes a divina voluntate', 'if other causes were sought as first, and not dependent on the divine will').
st_sense(sensus(causae_dependentes_a_voluntate_divina), 'de causis dependentibus a divina voluntate', 'of causes dependent on the divine will').
st_sense(sensus(de_primis_effectibus), 'de primis effectibus', 'of the first effects').
st_sense(sensus(de_effectibus_praesupponentibus_alium), 'de effectibus qui praesupponunt aliquem alium effectum', 'of effects that presuppose some other effect').
st_sense(sensus(voluntate_antecedente), 'de voluntate antecedente', 'of the antecedent will').
st_sense(sensus(voluntate_consequente), 'de voluntate consequente, qua simpliciter volumus', 'of the consequent will, by which we will simply').
st_sense(sensus(ut_res_in_seipsis), 'prout res sunt in seipsis', 'as things are in themselves').
st_sense(sensus(causa_non_universaliter_prima), 'de causa quae non est universaliter prima', 'of a cause that is not universally first').
st_sense(sensus(causa_universaliter_prima), 'de causa universaliter prima, sub se omnes causas comprehendente', 'of a cause universally first, comprehending all causes under itself').
st_sense(sensus(sententia_secundum_causam_primam), 'de sententia secundum causam primam', 'of a sentence according to the first cause').
st_sense(sensus(sententia_secundum_causas_inferiores), 'de sententia secundum causas inferiores', 'of a sentence according to lower causes').
st_sense(sensus(mutare_voluntatem), 'quod mutationem velit', 'that he wills a change').
st_sense(sensus(velle_mutationem), 'quod mutabilem voluntatem habeat', 'that he has a changeable will').
st_sense(sensus(necessitas_conditionalis), 'de necessitate conditionali', 'of conditional necessity').
st_sense(sensus(necessitas_absoluta), 'de necessitate absoluta', 'of absolute necessity').
st_sense(sensus(de_causa_naturali), 'de causa naturali, quae semper idem operatur', 'of a natural cause, which always works in the same way').
st_sense(sensus(de_voluntate_efficacissima), 'de voluntate efficacissima, qua fiunt res eo modo quo vult', 'of the most efficacious will, by which things come about in the mode it wills').
st_sense(sensus(necessitas_quam_deus_absolutam_vult), 'de necessitate quam Deus vult esse absolutam', 'of the necessity that God wills to be absolute').
st_sense(sensus(necessitas_conditionalis_tantum), 'de necessitate quam Deus vult esse conditionalem tantum', 'of the necessity that God wills to be conditional only').
st_sense(sensus(liberum_arbitrium_creaturae), 'de libero arbitrio quantum ad hoc quod est deflecti in peccatum', 'of free choice as to being turned aside to sin').
st_sense(sensus(liberum_arbitrium_simpliciter), 'de libero arbitrio simpliciter', 'of free choice simply').
st_sense(sensus(ad_opposita), 'quantum ad hoc quod ad opposita se habet', 'as to being related to opposites').
st_sense(sensus(ad_malum_culpae), 'quantum ad malum culpae', 'as to the evil of fault').
st_sense(sensus(ut_signum_quod_deus_velit), 'quasi sint signa quod Deus velit', 'as if they were signs that God wills').
st_sense(sensus(ut_quod_in_nobis_signum_est), 'quia ea quae in nobis solent esse signa volendi, in Deo divinae voluntates dicuntur', 'because what in us are signs of willing are called divine wills in God').
st_sense(sensus(idem_modus_declarandi), 'si eodem modo declararetur', 'if it were shown in the same way').
st_sense(sensus(diversi_modi_declarandi), 'cum circa eandem rem diversimode declaretur', 'since it is shown in diverse ways about the same thing').
st_sense(sensus(ut_de_eodem_esse_non_possint), 'quasi de eodem esse non possint', 'as if they could not be of the same thing').
st_sense(sensus(quantum_ad_creaturas_quas_respiciunt), 'quantum ad creaturas circa quas assignantur', 'as to the creatures regarding which they are assigned').
st_sense(sensus(quantum_ad_modos_declarandi), 'quantum ad modos declarandi voluntatem', 'as to the ways of showing the will').
st_sense(sensus(mala_ut_multipliciter_contingunt), 'de malis prout multipliciter contingunt', 'of evils as they happen in many ways').
st_sense(sensus(mala_ut_discordant_a_voluntate_divina), 'de malis prout conveniunt in hoc quod discordant a voluntate divina', 'of evils as they agree in being at variance with the divine will').


%   ---------------------------------------------------------------- I q.20

st_name(amor_et_gaudium, 'amor et gaudium', 'love and joy').
st_name(amor_dei, 'amor Dei', 'the love of God').
st_name(christus_comparatus_generi_humano, 'Christus, toti generi humano comparatus', 'Christ, compared with the whole human race').
st_name(angelus_comparatus_homini, 'Angelus, homini comparatus', 'an angel, compared with a man').
st_name(petrus_comparatus_ioanni, 'Petrus, Ioanni comparatus', 'Peter, compared with John').
st_name(innocens_comparatus_poenitenti, 'innocens, poenitenti comparatus', 'the innocent, compared with the penitent').
st_name(iustus_praescitus_comparatus_peccatori_praedestinato, 'iustus praescitus, peccatori praedestinato comparatus', 'the just man foreknown, compared with the predestined sinner').
st_noun(better_thing, 'melius', n, 'better thing', a).
st_adjective(having_love, la('amorem habens', 'amorem habens', 'amorem habens'), 'having love', 'thing having love').
st_adjective(having_a_passion, la('passionem habens', 'passionem habens', 'passionem habens'), 'having a passion', 'thing having a passion').
st_adjective(having_anger_and_sadness_properly, la('iram et tristitiam proprie habens', 'iram et tristitiam proprie habens', 'iram et tristitiam proprie habens'), 'having anger and sorrow properly', 'thing having anger and sorrow properly').
st_adjective(having_a_uniting_and_binding_force, la('vim unitivam et concretivam habens', 'vim unitivam et concretivam habens', 'vim unitivam et concretivam habens'), 'having a uniting and binding force', 'thing having a uniting and binding force').
st_adjective(implying_no_imperfection, la('nullam imperfectionem designans', 'nullam imperfectionem designans', 'nullam imperfectionem designans'), 'implying no imperfection', 'thing implying no imperfection').
st_adjective(loving_all_things, la('omnia amans', 'omnia amans', 'omnia amans'), 'loving all things', 'thing loving all things').
st_adjective(loving_things_other_than_itself, la('alia a se amans', 'alia a se amans', 'alia a se amans'), 'loving things other than itself', 'thing loving things other than itself').
st_adjective(infusing_and_creating_goodness_in_things, la('bonitatem in rebus infundens et creans', 'bonitatem in rebus infundens et creans', 'bonitatem in rebus infundens et creans'), 'infusing and creating goodness in things', 'thing infusing and creating goodness in things').
st_adjective(placed_outside_itself_into_the_beloved, la('extra se positum et in amatum translatum', 'extra se positum et in amatum translatum', 'extra se positum et in amatum translatum'), 'placed outside itself and passing into the beloved', 'thing placed outside itself and passing into the beloved').
st_adjective(loving_creatures_only_as_they_are_in_himself, la('res non nisi in seipso amans', 'res non nisi in seipso amans', 'res non nisi in seipso amans'), 'loving things only as they are in Himself', 'thing loving things only as they are in Himself').
st_adjective(loving_irrational_creatures_with_love_of_concupiscence_or_of_friendship, la('creaturas irrationales amore concupiscentiae vel amicitiae amans', 'creaturas irrationales amore concupiscentiae vel amicitiae amans', 'creaturas irrationales amore concupiscentiae vel amicitiae amans'), 'loving irrational creatures with the love of desire or of friendship', 'thing loving irrational creatures with the love of desire or of friendship').
st_adjective(hating_those_who_work_iniquity, la('omnes qui operantur iniquitatem odio habens', 'omnes qui operantur iniquitatem odio habens', 'omnes qui operantur iniquitatem odio habens'), 'hating all the workers of iniquity', 'thing hating all the workers of iniquity').
st_adjective(willing_some_good_to_every_existing_thing, la('cuilibet existenti aliquod bonum volens', 'cuilibet existenti aliquod bonum volens', 'cuilibet existenti aliquod bonum volens'), 'willing some good to every existing thing', 'thing willing some good to every existing thing').
st_adjective(loving_some_things_more_than_others, la('quaedam aliis magis amans', 'quaedam aliis magis amans', 'quaedam aliis magis amans'), 'loving some things more than others', 'thing loving some things more than others').
st_adjective(loving_some_things_more_by_a_more_intense_act, la('quaedam aliis magis amans actu voluntatis magis intenso', 'quaedam aliis magis amans actu voluntatis magis intenso', 'quaedam aliis magis amans actu voluntatis magis intenso'), 'loving some things more than others by a more intense act of will', 'thing loving some things more than others by a more intense act of will').
st_adjective(having_equal_care_of_all_things, la('aequaliter curam de omnibus habens', 'aequaliter curam de omnibus habens', 'aequaliter curam de omnibus habens'), 'having equal care of all things', 'thing having equal care of all things').
st_adjective(loving_by_his_essence, la('per essentiam suam amans', 'per essentiam suam amans', 'per essentiam suam amans'), 'loving by His essence', 'thing loving by His essence').
st_adjective(knowing_some_things_more_than_others, la('quaedam magis quam alia sciens', 'quaedam magis quam alia sciens', 'quaedam magis quam alia sciens'), 'knowing some things more than others', 'thing knowing some things more than others').
st_adjective(loving_all_things_by_one_simple_act, la('omnia uno et simplici actu voluntatis amans', 'omnia uno et simplici actu voluntatis amans', 'omnia uno et simplici actu voluntatis amans'), 'loving all things by one simple act of will', 'thing loving all things by one simple act of will').
st_adjective(willing_a_greater_good_to_some_than_to_others, la('uni maius bonum quam alteri volens', 'uni maius bonum quam alteri volens', 'uni maius bonum quam alteri volens'), 'willing a greater good to one than to another', 'thing willing a greater good to one than to another').
st_adjective(loved_more_by_god, la('a Deo magis dilectum', 'a Deo magis dilectum', 'a Deo magis dilectum'), 'loved more by God', 'thing loved more by God').
st_adjective(more_like_god, la('Deo similius', 'Deo similius', 'Deo similius'), 'more like God', 'thing more like God').
st_adjective(thing_to_which_god_wills_a_greater_good, la('cui Deus maius bonum vult', 'cui Deus maius bonum vult', 'cui Deus maius bonum vult'), 'such that God wills it a greater good', 'thing such that God wills it a greater good').
st_sense(sensus(actus_appetitus_sensitivi), 'secundum quod significat actum appetitus sensitivi, cum transmutatione corporali annexa', 'as it signifies an act of the sensitive appetite, with a bodily change annexed').
st_sense(sensus(actus_appetitus_intellectivi), 'secundum quod significat actum appetitus intellectivi', 'as it signifies an act of the intellectual appetite').
st_sense(sensus(cum_compositione), 'cum compositione', 'with composition').
st_sense(sensus(absque_compositione), 'absque compositione', 'without composition').
st_sense(sensus(extra_se_secundum_esse), 'quasi extra se positus secundum esse', 'as if placed outside Himself in being').
st_sense(sensus(extra_se_per_providentiam), 'inquantum vult amato bonum, et operatur per suam providentiam', 'inasmuch as He wills good to the beloved and works for it by His providence').
st_sense(sensus(quantum_ad_esse_ab_aeterno), 'quantum ad esse quod ab aeterno habuerunt', 'as to the being they had from eternity').
st_sense(sensus(quantum_ad_res_in_propriis_naturis), 'quantum ad res, quas ab aeterno in propriis naturis cognovit et amavit', 'as to the things, which He knew and loved from eternity in their own natures').
st_sense(sensus(amore_concupiscentiae_proprie_vel_amicitiae), 'de amore amicitiae, vel concupiscentiae quasi eis indigeat', 'of the love of friendship, or of desire as if needing them').
st_sense(sensus(amore_quasi_concupiscentiae), 'de amore quasi concupiscentiae, inquantum ordinat eas ad rationales creaturas et ad seipsum', 'of a love as it were of desire, inasmuch as He orders them to rational creatures and to Himself').
st_sense(sensus(secundum_idem), 'secundum idem', 'in the same respect').
st_sense(sensus(secundum_aliud_et_aliud), 'secundum aliud et aliud, ut peccatores inquantum sunt naturae et inquantum sunt peccatores', 'in different respects, as sinners are natures and as they are sinners').
st_sense(sensus(ex_aequali_sapientia_et_bonitate), 'quia ex aequali sapientia et bonitate omnia administrat', 'as He governs all things with equal wisdom and goodness').
st_sense(sensus(aequalia_bona_dispensans), 'quasi aequalia bona sua cura omnibus dispenset', 'as if by His care He dealt out equal good to all').
st_sense(sensus(ex_parte_actus_voluntatis), 'de intensione amoris ex parte actus voluntatis, qui est divina essentia', 'of the intensity of love on the part of the act of will, which is the divine essence').
st_sense(sensus(ex_parte_boni_voliti), 'de bono quod Deus creaturae vult, quod non est divina essentia', 'of the good that God wills for the creature, which is not the divine essence').
st_sense(sensus(quantum_ad_traditionem_in_mortem), 'quantum ad hoc quod Deus dedit eum in mortem pro salute humani generis', 'as to God''s giving Him to death for the salvation of the human race').
st_sense(sensus(quantum_ad_bonum_ei_volitum), 'quantum ad bonum quod ei voluit, nomen quod est super omne nomen', 'as to the good He willed Him, the name which is above every name').
st_sense(sensus(quantum_ad_indigentiam), 'quantum ad hoc quod plus indigebat', 'as to his needing it more').
st_sense(sensus(quantum_ad_dilectionem_absolute), 'quasi hominem absolute plus diligeret', 'as if He loved man more absolutely').
st_sense(sensus(quantum_ad_gaudium), 'quantum ad gaudium, quia poenitentes plerumque cautiores, humiliores et ferventiores resurgunt', 'as to joy, since penitents often rise more cautious, humble and fervent').
st_sense(sensus(quantum_ad_dilectionem), 'quantum ad dilectionem, quae est secundum quod plus habent de gratia', 'as to love, which goes with their having more grace').
st_sense(sensus(secundum_aliud_tempus), 'secundum aliquod aliud tempus', 'at some other time').
st_sense(sensus(secundum_tempus_quo_bonum_dandum), 'secundum illud tempus quo ei dandum est ex divina voluntate maius bonum', 'at the time when a greater good is to be given him by the divine will').


%   ---------------------------------------------------------------- I q.21

st_name(iustitia_dei, 'iustitia Dei', 'the justice of God').
st_name(iustitia_liberalitas_magnificentia, 'iustitia, liberalitas et magnificentia', 'justice, liberality and magnificence').
st_name(damnatio_impiorum, 'damnatio impiorum', 'the damnation of the wicked').
st_name(conversio_gentium, 'conversio gentium', 'the conversion of the Gentiles').
st_name(afflictio_iustorum, 'afflictio iustorum in hoc mundo', 'the affliction of the just in this world').
st_name(creatio, 'creatio', 'creation').
st_noun(work_of_god, 'opus Dei', n, 'work of God', a).
st_noun(moral_virtue_about_operations_in_the_will, 'virtus moralis circa operationes in voluntate existens', f, 'moral virtue about operations, residing in the will', a).
st_adjective(having_commutative_justice, la('iustitiam commutativam habens', 'iustitiam commutativam habens', 'iustitiam commutativam habens'), 'having commutative justice', 'thing having commutative justice').
st_adjective(having_distributive_justice, la('iustitiam distributivam habens', 'iustitiam distributivam habens', 'iustitiam distributivam habens'), 'having distributive justice', 'thing having distributive justice').
st_adjective(having_justice, la('iustitiam habens', 'iustitiam habens', 'iustitiam habens'), 'having justice', 'thing having justice').
st_adjective(having_temperance, la('temperantiam habens', 'temperantiam habens', 'temperantiam habens'), 'having temperance', 'thing having temperance').
st_adjective(doing_all_things_at_the_pleasure_of_his_will, la('omnia pro libito suae voluntatis faciens', 'omnia pro libito suae voluntatis faciens', 'omnia pro libito suae voluntatis faciens'), 'doing all things at the pleasure of his will', 'thing doing all things at the pleasure of his will').
st_adjective(rendering_what_is_due, la('debitum reddens', 'debitum reddens', 'debitum reddens'), 'paying what is due', 'thing paying what is due').
st_adjective(the_essence_of_god, la('essentia Dei', 'essentia Dei', 'essentia Dei'), 'the essence of God', 'thing the essence of God').
st_adjective(exchanging_by_mutual_giving_and_receiving, la('in mutua datione et acceptione communicans', 'in mutua datione et acceptione communicans', 'in mutua datione et acceptione communicans'), 'exchanging by mutual giving and receiving', 'thing exchanging by mutual giving and receiving').
st_adjective(giving_to_each_according_to_its_dignity, la('unicuique secundum suam dignitatem dans', 'unicuique secundum suam dignitatem dans', 'unicuique secundum suam dignitatem dans'), 'giving to each according to its dignity', 'thing giving to each according to its dignity').
st_adjective(attributable_to_god_properly, la('Deo proprie attribuendum', 'Deo proprie attribuendum', 'Deo proprie attribuendum'), 'attributable to God properly', 'thing attributable to God properly').
st_adjective(fittingly_called_truth, la('convenienter veritas nominatum', 'convenienter veritas nominatum', 'convenienter veritas nominatum'), 'fittingly called truth', 'thing fittingly called truth').
st_adjective(residing_in_the_will, la('in voluntate existens', 'in voluntate existens', 'in voluntate existens'), 'residing in the will', 'thing residing in the will').
st_adjective(the_virtue_of_truth, la('veritas quae est virtus a iustitia alia', 'veritas quae est virtus a iustitia alia', 'veritas quae est virtus a iustitia alia'), 'the virtue of truth distinct from justice', 'thing the virtue of truth distinct from justice').
st_adjective(setting_up_an_order_conformable_to_his_wisdom, la('ordinem in rebus conformem rationi sapientiae suae constituens', 'ordinem in rebus conformem rationi sapientiae suae constituens', 'ordinem in rebus conformem rationi sapientiae suae constituens'), 'establishing in things an order conformable to the rule of His wisdom', 'thing establishing in things an order conformable to the rule of His wisdom').
st_adjective(merciful, la('misericors', 'misericors', 'misericors'), 'merciful', 'thing merciful').
st_adjective(merciful_as_to_effect, la('misericors secundum effectum', 'misericors secundum effectum', 'misericors secundum effectum'), 'merciful as to effect', 'thing merciful as to effect').
st_adjective(merciful_as_to_the_affection_of_passion, la('misericors secundum passionis affectum', 'misericors secundum passionis affectum', 'misericors secundum passionis affectum'), 'merciful as to the affection of passion', 'thing merciful as to the affection of passion').
st_adjective(sorrowing_over_the_misery_of_another, la('de miseria alterius tristatus', 'de miseria alterius tristatus', 'de miseria alterius tristatus'), 'sorrowing over the misery of another', 'thing sorrowing over the misery of another').
st_adjective(relaxing_what_belongs_to_justice, la('id quod ad iustitiam pertinet praetermittens', 'id quod ad iustitiam pertinet praetermittens', 'id quod ad iustitiam pertinet praetermittens'), 'remitting what appertains to justice', 'thing remitting what appertains to justice').
st_adjective(dispelling_the_misery_of_another, la('miseriam alterius repellens', 'miseriam alterius repellens', 'miseriam alterius repellens'), 'dispelling the misery of another', 'thing dispelling the misery of another').
st_adjective(showing_justice, la('in quo iustitia invenitur', 'in quo iustitia invenitur', 'in quo iustitia invenitur'), 'one in which justice is found', 'thing one in which justice is found').
st_adjective(showing_mercy, la('in quo misericordia invenitur', 'in quo misericordia invenitur', 'in quo misericordia invenitur'), 'one in which mercy is found', 'thing one in which mercy is found').
st_adjective(presupposing_nothing, la('nihil praesupponens', 'nihil praesupponens', 'nihil praesupponens'), 'presupposing nothing', 'thing presupposing nothing').
st_adjective(done_in_fitting_order_and_proportion, la('secundum convenientem ordinem et proportionem factum', 'secundum convenientem ordinem et proportionem factum', 'secundum convenientem ordinem et proportionem factum'), 'done according to proper order and proportion', 'thing done according to proper order and proportion').
st_adjective(rooted_first_in_the_divine_goodness_alone, la('in sola bonitate divinae voluntatis prima radice fundatum', 'in sola bonitate divinae voluntatis prima radice fundatum', 'in sola bonitate divinae voluntatis prima radice fundatum'), 'rooted at first in the goodness of the divine will alone', 'thing rooted at first in the goodness of the divine will alone').
st_sense(sensus(voluntas_non_regulata_lege), 'de voluntate quae non regulatur lege sapientiae', 'of a will not ruled by the law of wisdom').
st_sense(sensus(voluntas_quae_sibi_ipsi_est_lex), 'de voluntate quae non vult nisi quod ratio suae sapientiae habet, sibi ipsi lex', 'of a will that wills only what the ratio of its wisdom holds, a law unto itself').
st_sense(sensus(ut_debitor_ad_alia_ordinatus), 'ut debitor, quasi ad alia ordinatus', 'as a debtor, as if ordered to others').
st_sense(sensus(reddens_debitum_sibi_et_creaturis), 'ut reddens debitum et sibi et creaturis', 'as paying what is due both to Himself and to creatures').
st_sense(sensus(quantum_ad_hoc_quod_respicit_actum), 'quantum ad hoc quod iustitia respicit actum', 'as to justice regarding act').
st_sense(sensus(quasi_excludatur_esse_essentiam), 'quasi per hoc excludatur quin sit essentia Dei', 'as if this excluded its being the essence of God').
st_sense(sensus(quantum_ad_imperium), 'quantum ad imperium, quo opera regulantur secundum legem', 'as to the command by which works are regulated by the law').
st_sense(sensus(quantum_ad_legem_regulantem), 'quantum ad legem regulantem', 'as to the law that regulates').
st_sense(sensus(conformitas_signi_ad_significatum), 'de veritate quae consistit in conformitate signi ad significatum', 'of the truth that consists in the conformity of sign to signified').
st_sense(sensus(conformitas_effectus_ad_regulam), 'de veritate quae consistit in conformitate effectus ad causam et regulam', 'of the truth that consists in the conformity of effect to cause and rule').
st_sense(sensus(quantum_ad_passionis_affectum), 'de misericordia quantum ad passionis affectum', 'of mercy as to the affection of passion').
st_sense(sensus(quantum_ad_effectum), 'de misericordia quantum ad effectum', 'of mercy as to its effect').
st_sense(sensus(supra_iustitiam_operando), 'aliquid supra iustitiam operando', 'by doing something above justice').
st_sense(sensus(contra_iustitiam_faciendo), 'contra iustitiam faciendo', 'by acting against justice').
st_sense(sensus(misericordia_totaliter_relaxans), 'de misericordia totaliter relaxante', 'of mercy wholly remitting').
st_sense(sensus(misericordia_aliqualiter_allevians), 'de misericordia aliqualiter alleviante, dum punit citra condignum', 'of mercy somewhat alleviating, in punishing short of what is deserved').
st_sense(sensus(quantum_ad_promissiones_patribus_factas), 'quantum ad rationem iustitiae ex promissionibus patribus factis', 'as to the ratio of justice from the promises made to the fathers').
st_sense(sensus(secundum_apparentiam), 'secundum quod apparet', 'as it appears').
st_sense(sensus(inquantum_levia_purgantur), 'inquantum per huiusmodi afflictiones aliqua levia in eis purgantur, et in Deum magis eriguntur', 'inasmuch as by such afflictions light faults are cleansed in them, and they are raised up more to God').
st_sense(sensus(in_dei_cognitione), 'in Dei cognitione', 'in the knowledge of God').


%   ---------------------------------------------------------------- I q.22

st_name(providentia_dei, 'providentia Dei', 'the providence of God').
st_noun(irrational_creature, 'creatura irrationalis', f, 'irrational creature', an).
st_noun(secondary_cause, 'causa secunda', f, 'secondary cause', a).
st_noun(provided_by_god, 'a Deo provisum', n, 'thing provided for by God', a).
st_noun(effect_of_an_existing_per_se_cause_that_it_follows_necessarily, 'effectus habens causam per se, quae iam est vel fuit, ad quam de necessitate sequitur', m, 'effect having a per se cause, present or past, which it necessarily follows', an).
st_adjective(having_providence, la('providentiam habens', 'providentiam habens', 'providentiam habens'), 'having providence', 'thing having providence').
st_adjective(having_prudence, la('prudentiam habens', 'prudentiam habens', 'prudentiam habens'), 'having prudence', 'thing having prudence').
st_adjective(taking_counsel, la('consilians', 'consilians', 'consilians'), 'taking counsel', 'thing taking counsel').
st_adjective(having_in_mind_the_ratio_of_the_order_of_things_to_their_end, la('rationem ordinis rerum in finem in mente habens', 'rationem ordinis rerum in finem in mente habens', 'rationem ordinis rerum in finem in mente habens'), 'having in mind the type of the order of things towards their end', 'thing having in mind the type of the order of things towards their end').
st_adjective(having_being_in_any_way, la('quocumque modo esse habens', 'quocumque modo esse habens', 'quocumque modo esse habens'), 'having being in any way', 'thing having being in any way').
st_adjective(subject_to_divine_providence, la('divinae providentiae subiectum', 'divinae providentiae subiectum', 'divinae providentiae subiectum'), 'subject to divine providence', 'thing subject to divine providence').
st_adjective(fortuitous, la('fortuitum', 'fortuitum', 'fortuitum'), 'happening by chance', 'thing happening by chance').
st_adjective(suffering_defect_or_evil, la('defectum vel malum patiens', 'defectum vel malum patiens', 'defectum vel malum patiens'), 'suffering defect or evil', 'thing suffering defect or evil').
st_adjective(left_to_itself, la('sibi dimissum', 'sibi dimissum', 'sibi dimissum'), 'left to itself', 'thing left to itself').
st_adjective(within_the_causality_of_god, la('sub causalitate Dei cadens', 'sub causalitate Dei cadens', 'sub causalitate Dei cadens'), 'falling under the causality of God', 'thing falling under the causality of God').
st_adjective(ordered_by_god_to_an_end, la('a Deo in finem ordinatum', 'a Deo in finem ordinatum', 'a Deo in finem ordinatum'), 'directed by God towards an end', 'thing directed by God towards an end').
st_adjective(providing_for_all_things_immediately, la('immediate omnibus providens', 'immediate omnibus providens', 'immediate omnibus providens'), 'having immediate providence over all things', 'thing having immediate providence over all things').
st_adjective(governing_lower_things_through_higher, la('inferiora per superiora gubernans', 'inferiora per superiora gubernans', 'inferiora per superiora gubernans'), 'governing things inferior by superior', 'thing governing things inferior by superior').
st_adjective(having_ministers_through_whom_he_provides, la('ministros habens quibus mediantibus providet', 'ministros habens quibus mediantibus providet', 'ministros habens quibus mediantibus providet'), 'having ministers through whose mediation He provides', 'thing having ministers through whose mediation He provides').
st_adjective(cause_of_an_effect_of_providence, la('causa effectus providentiae', 'causa effectus providentiae', 'causa effectus providentiae'), 'a cause of the effect of providence', 'thing a cause of the effect of providence').
st_adjective(having_whatever_is_better, la('quidquid melius est habens', 'quidquid melius est habens', 'quidquid melius est habens'), 'having whatever is the better', 'thing having whatever is the better').
st_adjective(not_knowing_vile_things, la('vilia nesciens', 'vilia nesciens', 'vilia nesciens'), 'ignorant of vile things', 'thing ignorant of vile things').
st_adjective(having_in_his_intellect_the_ratio_of_all_things_even_the_least, la('in suo intellectu rationem omnium etiam minimorum habens', 'in suo intellectu rationem omnium etiam minimorum habens', 'in suo intellectu rationem omnium etiam minimorum habens'), 'having in His intellect the types of everything, even the smallest', 'thing having in His intellect the types of everything, even the smallest').
st_adjective(executor_of_the_order_of_providence, la('executrix ordinis providentiae', 'executrix ordinis providentiae', 'executrix ordinis providentiae'), 'an executor of the order of providence', 'thing an executor of the order of providence').
st_adjective(provided_by_a_most_powerful_provider, la('a provisore summe potente provisum', 'a provisore summe potente provisum', 'a provisore summe potente provisum'), 'provided for by a most powerful provider', 'thing provided for by a most powerful provider').
st_adjective(contingent_by_nature, la('secundum suam naturam contingens', 'secundum suam naturam contingens', 'secundum suam naturam contingens'), 'contingent by its nature', 'thing contingent by its nature').
st_adjective(having_contingent_causes_prepared_by_god, la('causas contingentes a Deo praeparatas habens', 'causas contingentes a Deo praeparatas habens', 'causas contingentes a Deo praeparatas habens'), 'having contingent causes prepared for it by God', 'thing having contingent causes prepared for it by God').
st_adjective(having_necessary_causes_prepared_by_god, la('causas necessarias a Deo praeparatas habens', 'causas necessarias a Deo praeparatas habens', 'causas necessarias a Deo praeparatas habens'), 'having necessary causes prepared for it by God', 'thing having necessary causes prepared for it by God').
st_sense(sensus(consilium_ut_inquisitio_de_dubiis), 'de consilio secundum quod est inquisitio de rebus dubiis', 'of counsel as inquiry into doubtful things').
st_sense(sensus(consilium_ut_certitudo_cognitionis), 'de consilio propter certitudinem cognitionis, ad quam consiliantes inquirendo perveniunt', 'of counsel by reason of the certainty of knowledge that those who take counsel reach by inquiring').
st_sense(sensus(quantum_ad_executionem_ordinis), 'quantum ad executionem ordinis, quae dicitur gubernatio', 'as to the execution of order, which is called government').
st_sense(sensus(quantum_ad_rationem_ordinis), 'quantum ad rationem ordinis, quae dicitur providentia et dispositio', 'as to the type of order, which is called providence and disposition').
st_sense(sensus(si_voluntas_et_intellectus_differrent), 'si voluntas et intellectus in Deo differrent', 'if will and intellect differed in God').
st_sense(sensus(cum_voluntas_et_intellectus_sint_idem), 'cum voluntas et intellectus in Deo sint idem', 'since will and intellect in God are the same').
st_sense(sensus(fortuitum_respectu_causae_universalis), 'de fortuito respectu causae universalis', 'of what is by chance with respect to the universal cause').
st_sense(sensus(fortuitum_respectu_causae_particularis), 'de fortuito respectu causae particularis', 'of what is by chance with respect to a particular cause').
st_sense(sensus(de_provisore_particulari), 'de eo qui habet curam alicuius particularis', 'of one who has the care of something particular').
st_sense(sensus(de_provisore_universali), 'de provisore universali, qui permittit aliquem defectum ne impediatur bonum totius', 'of the universal provider, who permits some defect lest the good of the whole be hindered').
st_sense(sensus(de_providentia_humana), 'de providentia humana', 'of human providence').
st_sense(sensus(de_providentia_auctoris_naturae), 'de providentia Dei, qui est auctor naturae', 'of the providence of God, the author of nature').
st_sense(sensus(totaliter_a_providentia_exclusus), 'de eo qui totaliter a providentia excluditur', 'of what is wholly excluded from providence').
st_sense(sensus(relictus_in_manu_consilii_sui), 'de eo cui non praefigitur virtus operativa determinata ad unum', 'of one for whom no operative power determined to one is fixed').
st_sense(sensus(quantum_ad_culpam_et_meritum), 'quantum ad hoc ut ei imputetur aliquid ad culpam vel ad meritum', 'as to something being imputed to it as fault or merit').
st_sense(sensus(quantum_ad_individua), 'quantum ad individua irrationalium creaturarum', 'as to individual irrational creatures').
st_sense(sensus(evenire_infallibiliter_eo_modo_quo_providetur), 'evenire infallibiliter eo modo quo providetur, vel contingenter vel necessario', 'to happen infallibly in the way it is provided, contingently or necessarily').
st_sense(sensus(evenire_ex_necessitate), 'evenire ex necessitate', 'to happen of necessity').
st_sense(sensus(ut_eveniat_eo_modo_quo_providet), 'ut cuncta eveniant eo modo quo ipse providet', 'that all things happen in the way He provides').
st_sense(sensus(ut_omnia_necessario_eveniant), 'ut omnia necessario eveniant', 'that all things happen necessarily').
st_sense(sensus(quantum_ad_certitudinem_providentiae), 'quantum ad certitudinem providentiae, quae non deficit a suo effectu neque a modo eveniendi', 'as to the certainty of providence, which fails neither of its effect nor of the mode of its happening').
st_sense(sensus(quantum_ad_necessitatem_effectuum), 'quantum ad necessitatem effectuum', 'as to the necessity of the effects').


%   ---------------------------------------------------------------- I q.23

st_name(praedestinatio, 'praedestinatio', 'predestination').
st_name(reprobatio, 'reprobatio', 'reprobation').
st_name(divina_bonitas, 'divina bonitas', 'the divine goodness').
st_name(numerus_praedestinatorum, 'numerus praedestinatorum', 'the number of the predestined').
st_name(petrus_praedestinatus, 'Petrus praedestinatus', 'Peter, one predestined').
st_name(praeordinatio_divina, 'ipsa praeordinatio divina', 'the divine preordination itself').
st_noun(predestined_by_god, 'praedestinatus a Deo', m, 'one predestined by God', none).
st_noun(reprobated_by_god, 'reprobatus a Deo', m, 'one reprobated by God', none).
st_noun(loved_by_god, 'dilectus a Deo', m, 'one loved by God', none).
st_noun(brought_to_eternal_life_as_sent_by_god, 'in vitam aeternam quasi a Deo transmissus perductus', m, 'one led to eternal life as directed by God', none).
st_noun(permitted_by_god_to_fall_away_from_eternal_life, 'permissus a Deo a fine vitae aeternae deficere', m, 'one permitted by God to fall away from eternal life', none).
st_noun(receiving_grace_and_glory_from_god, 'gratiam et gloriam a Deo participans', m, 'one receiving grace and glory from God', none).
st_noun(one_whose_salvation_god_wills_before_others, 'cuius salutem Deus prae aliis vult', m, 'one whose salvation God wills in preference to others', none).
st_noun(a_reason_of_predestination, 'ratio praedestinationis', f, 'reason of predestination', a).
st_noun(foreseen_merit, 'meritum praescitum', n, 'foreseen merit', a).
st_noun(an_action, 'actio', f, 'action', an).
st_noun(a_preparation, 'praeparatio', f, 'preparation', a).
st_noun(a_foreknowledge, 'praescientia', f, 'foreknowledge', a).
st_noun(part_of_providence, 'pars providentiae', f, 'part of providence', a).
st_noun(the_ratio_of_sending_the_rational_creature_to_eternal_life, 'ratio transmissionis creaturae rationalis in finem vitae aeternae', f, 'type of the direction of a rational creature towards the end of life eternal', a).
st_noun(the_reason_of_predestination_as_a_whole, 'ratio totius effectus praedestinationis in communi', f, 'reason of the whole effect of predestination in general', a).
st_noun(a_ratio_existing_in_the_divine_mind, 'ratio ordinis in salutem aeternam in mente divina existens', f, 'type of ordering towards eternal salvation existing in the divine mind', a).
st_noun(cause_of_fault, 'causa culpae', f, 'cause of guilt', a).
st_noun(cause_of_the_perdition_of_the_reprobate, 'causa perditionis reproborum', f, 'cause of the loss of the reprobate', a).
st_adjective(capable_of_eternal_life, la('vitae aeternae capax', 'vitae aeternae capax', 'vitae aeternae capax'), 'capable of eternal life', 'thing capable of eternal life').
st_adjective(in_our_power_through_free_choice, la('in nobis per liberum arbitrium', 'in nobis per liberum arbitrium', 'in nobis per liberum arbitrium'), 'in our power through free will', 'thing in our power through free will').
st_adjective(pertaining_to_merit_or_demerit, la('ad meritum vel demeritum pertinens', 'ad meritum vel demeritum pertinens', 'ad meritum vel demeritum pertinens'), 'pertaining to merit or demerit', 'thing pertaining to merit or demerit').
st_adjective(predestined_from_a_state_of_misery, la('ex statu miseriae praedestinatum', 'ex statu miseriae praedestinatum', 'ex statu miseriae praedestinatum'), 'predestined from a state of unhappiness', 'thing predestined from a state of unhappiness').
st_adjective(knowing_his_own_predestination, la('suam praedestinationem noscens', 'suam praedestinationem noscens', 'suam praedestinationem noscens'), 'knowing his own predestination', 'thing knowing his own predestination').
st_adjective(putting_something_in_the_things_it_concerns, la('aliquid in eis de quibus est ponens', 'aliquid in eis de quibus est ponens', 'aliquid in eis de quibus est ponens'), 'putting something in those it concerns', 'thing putting something in those it concerns').
st_adjective(only_of_what_exists, la('non nisi alicuius existentis', 'non nisi alicuius existentis', 'non nisi alicuius existentis'), 'only of someone who exists', 'thing only of someone who exists').
st_adjective(having_something_temporal_in_its_definition, la('aliquid temporale in definitione habens', 'aliquid temporale in definitione habens', 'aliquid temporale in definitione habens'), 'having something temporal in its definition', 'thing having something temporal in its definition').
st_adjective(perishing_without_its_being_imputed_to_him, la('pereuns sine imputatione', 'pereuns sine imputatione', 'pereuns sine imputatione'), 'perishing without its being imputed to him', 'thing perishing without its being imputed to him').
st_adjective(falling_into_sin_by_his_own_free_will, la('ex libero arbitrio in peccatum labens', 'ex libero arbitrio in peccatum labens', 'ex libero arbitrio in peccatum labens'), 'falling into sin through his own free will', 'thing falling into sin through his own free will').
st_adjective(chosen_and_loved_by_god, la('a Deo electum et dilectum', 'a Deo electum et dilectum', 'a Deo electum et dilectum'), 'chosen and loved by God', 'thing chosen and loved by God').
st_adjective(not_existing_when_predestined, la('cum praedestinatur non existens', 'cum praedestinatur non existens', 'cum praedestinatur non existens'), 'not existing when predestined', 'thing not existing when predestined').
st_adjective(discriminated_from_others_in_gods_will_to_save, la('in voluntate salvandi Dei ab aliis discretum', 'in voluntate salvandi Dei ab aliis discretum', 'in voluntate salvandi Dei ab aliis discretum'), 'discriminated from others in God''s will to save', 'thing discriminated from others in God''s will to save').
st_adjective(having_a_reason, la('rationem habens', 'rationem habens', 'rationem habens'), 'having a reason', 'thing having a reason').
st_adjective(giving_unequal_things_to_equals_unjustly, la('aequalibus inaequalia inique dans', 'aequalibus inaequalia inique dans', 'aequalibus inaequalia inique dans'), 'unjustly giving unequal things to equals', 'thing unjustly giving unequal things to equals').
st_adjective(comprised_under_the_effect_of_predestination, la('sub effectu praedestinationis comprehensum', 'sub effectu praedestinationis comprehensum', 'sub effectu praedestinationis comprehensum'), 'included under the effect of predestination', 'thing included under the effect of predestination').
st_adjective(certain_of_its_effect, la('suum effectum certissime consequens', 'suum effectum certissime consequens', 'suum effectum certissime consequens'), 'certain of its effect', 'thing certain of its effect').
st_adjective(imposing_necessity_on_its_effect, la('effectui necessitatem imponens', 'effectui necessitatem imponens', 'effectui necessitatem imponens'), 'imposing necessity on its effect', 'thing imposing necessity on its effect').
st_adjective(having_an_effect_that_can_be_lost, la('effectum qui perdi potest habens', 'effectum qui perdi potest habens', 'effectum qui perdi potest habens'), 'having an effect that can be lost', 'thing having an effect that can be lost').
st_adjective(able_to_die_in_mortal_sin, la('in peccato mortali mori potens', 'in peccato mortali mori potens', 'in peccato mortali mori potens'), 'able to die in mortal sin', 'thing able to die in mortal sin').
st_adjective(able_now_not_to_predestine_whom_he_predestined, la('nunc potens non praedestinare quem praedestinavit', 'nunc potens non praedestinare quem praedestinavit', 'nunc potens non praedestinare quem praedestinavit'), 'able now not to predestine whom He predestined', 'thing able now not to predestine whom He predestined').
st_adjective(certain_to_god, la('Deo certum', 'Deo certum', 'Deo certum'), 'certain to God', 'thing certain to God').
st_adjective(admitting_of_addition, la('additionem recipiens', 'additionem recipiens', 'additionem recipiens'), 'admitting of addition', 'thing admitting of addition').
st_adjective(disposing_something_without_reason, la('aliquid sine ratione disponens', 'aliquid sine ratione disponens', 'aliquid sine ratione disponens'), 'arranging something without a reason', 'thing arranging something without a reason').
st_adjective(greater_than_the_number_of_the_damned, la('numero damnandorum maior', 'numero damnandorum maior', 'numero damnandorum maior'), 'greater than the number of the lost', 'thing greater than the number of the lost').
st_adjective(fixed_by_a_principal_predefinition, la('per modum principalis praefinitionis definitum', 'per modum principalis praefinitionis definitum', 'per modum principalis praefinitionis definitum'), 'fixed by way of a principal pre-ordination', 'thing fixed by way of a principal pre-ordination').
st_adjective(having_its_reason_in_the_proportion_of_parts_to_the_good_of_the_universe, la('rationem habens ex proportione partium ad bonum universi', 'rationem habens ex proportione partium ad bonum universi', 'rationem habens ex proportione partium ad bonum universi'), 'having its reason in the proportion of the parts to the good of the whole', 'thing having its reason in the proportion of the parts to the good of the whole').
st_adjective(helped_by_the_prayers_of_the_saints, la('precibus sanctorum iutum', 'precibus sanctorum iutum', 'precibus sanctorum iutum'), 'helped by the prayers of the saints', 'thing helped by the prayers of the saints').
st_adjective(defective_in_power, la('virtute deficiens', 'virtute deficiens', 'virtute deficiens'), 'defective in power', 'thing defective in power').
st_adjective(able_to_be_hindered, la('impediri potens', 'impediri potens', 'impediri potens'), 'able to be hindered', 'thing able to be hindered').
st_adjective(comprising_under_its_order_whatever_promotes_salvation, la('sub suo ordine comprehendens quidquid hominem promovet in salutem', 'sub suo ordine comprehendens quidquid hominem promovet in salutem', 'sub suo ordine comprehendens quidquid hominem promovet in salutem'), 'including under its order whatever helps a man towards salvation', 'thing including under its order whatever helps a man towards salvation').
st_sense(sensus(praedeterminatio_ut_impositio_necessitatis), 'de praedeterminatione ut impositione necessitatis, sicut in rebus naturalibus quae sunt praedeterminatae ad unum', 'of predetermination as the imposition of necessity, as in natural things predetermined to one').
st_sense(sensus(praedestinatio_ut_transmissio_in_finem), 'de praedestinatione ut transmissione creaturae rationalis in finem vitae aeternae', 'of predestination as the direction of the rational creature to the end of eternal life').
st_sense(sensus(misericordia_ut_collatio_boni_supra_debitum), 'prout omnis collatio boni supra debitum ad misericordiam pertinet', 'inasmuch as every bestowal of good beyond what is due belongs to mercy').
st_sense(sensus(ut_a_statu_miseriae), 'ut si praedestinatio semper esset ex statu miseriae', 'as if predestination were always from a state of unhappiness').
st_sense(sensus(ex_speciali_privilegio_aliquibus), 'de revelatione aliquibus ex speciali privilegio', 'of revelation to some by special privilege').
st_sense(sensus(omnibus), 'de revelatione omnibus', 'of revelation to all').
st_sense(sensus(actio_in_exteriorem_materiam_transiens), 'de actione in exteriorem materiam transeunte, ut calefacere', 'of action passing into external matter, as heating').
st_sense(sensus(actio_in_agente_manens), 'de actione in agente manente, ut intelligere et velle', 'of action remaining in the agent, as understanding and willing').
st_sense(sensus(destinatio_ut_realis_missio), 'de destinatione ut reali missione', 'of destination as an actual sending').
st_sense(sensus(destinatio_ut_missio_mente_concepta), 'de destinatione ut missione quam aliquis mente concipit', 'of destination as a sending conceived in the mind').
st_sense(sensus(praeparatio_patientis), 'de praeparatione patientis, ut patiatur', 'of the preparation of a patient, that it may undergo').
st_sense(sensus(praeparatio_agentis), 'de praeparatione agentis per intellectum, qui praeconcipit rationem operis', 'of the preparation of an agent by intellect, which preconceives the type of the work').
st_sense(sensus(quasi_de_essentia_eius), 'quasi aliquid de essentia eius', 'as part of its essence').
st_sense(sensus(ut_respectus_ad_effectum), 'inquantum praedestinatio importat respectum ad gratiam ut causae ad effectum', 'inasmuch as predestination implies a relation to grace as of cause to effect').
st_sense(sensus(dilectus_quantum_ad_vitam_aeternam), 'de dilectione qua alicui vult bonum vitae aeternae', 'of the love by which one wills to someone the good of eternal life').
st_sense(sensus(dilectus_quantum_ad_aliquod_bonum), 'de dilectione qua omnibus vult aliquod bonum, non tamen omne bonum', 'of the love by which He wills to all some good, though not every good').
st_sense(sensus(causa_derelictionis_et_poenae), 'ut causa derelictionis a Deo et poenae aeternae', 'as the cause of abandonment by God and of eternal punishment').
st_sense(sensus(causa_culpae), 'ut causa culpae', 'as the cause of guilt').
st_sense(sensus(impossibilitas_absoluta), 'de impossibilitate absoluta', 'of absolute impossibility').
st_sense(sensus(impossibilitas_conditionata), 'de impossibilitate conditionata', 'of conditional impossibility').
st_sense(sensus(communicatio_bonitatis_in_communi), 'quantum ad communicationem bonitatis in communi', 'as to the communication of goodness in general').
st_sense(sensus(communicatio_istius_vel_illius_boni), 'quantum ad communicationem istius vel illius boni, ut gratiae et gloriae', 'as to the communication of this or that particular good, as grace and glory').
st_sense(sensus(electio_provocata_a_bono_praeexistente), 'de electione ubi voluntas eligentis provocatur ad eligendum a bono praeexistente in re', 'of a choice where the will of the chooser is provoked to choose by a good pre-existing in the thing').
st_sense(sensus(electio_divina), 'de electione divina, cuius voluntas est causa boni in rebus', 'of divine choice, whose will is the cause of good in things').
st_sense(sensus(secundum_rationem_causae_finalis_in_particulari), 'secundum rationem causae finalis, ut unus effectus sit ratio alterius', 'by way of final cause, one effect being the reason of another').
st_sense(sensus(ut_ratio_totius_effectus), 'ut ratio totius effectus praedestinationis in communi', 'as the reason of the whole effect of predestination in general').
st_sense(sensus(si_effectus_ex_debito_redderetur), 'si praedestinationis effectus ex debito redderetur', 'if the effect of predestination were granted as a debt').
st_sense(sensus(cum_effectus_ex_gratia_detur), 'cum praedestinationis effectus ex gratia detur', 'since the effect of predestination is given gratuitously').
st_sense(sensus(ex_merito_gratiae), 'corona ut alicuius ex merito gratiae', 'the crown as one''s own by the merit of grace').
st_sense(sensus(ex_praedestinatione_divina), 'corona ut alicuius ex praedestinatione divina', 'the crown as one''s own by divine predestination').
st_sense(sensus(secundum_se_consideratum), 'praedestinato secundum se considerato', 'the predestined considered in himself').
st_sense(sensus(posito_eum_esse_praedestinatum), 'posito eum esse praedestinatum', 'supposing that he is predestined').
st_sense(sensus(absolute_considerando), 'absolute considerando', 'considered absolutely').
st_sense(sensus(de_praenotatis_respectu_praesentis_iustitiae), 'de praenotatis a Deo respectu praesentis iustitiae', 'of those foreknown by God with respect to present justice').
st_sense(sensus(de_praedestinatis), 'de praedestinatis', 'of the predestined').
st_sense(sensus(quantum_ad_ipsam_praeordinationem), 'quantum ad ipsam praeordinationem', 'as to the preordination itself').
st_sense(sensus(quantum_ad_effectum_praedestinationis), 'quantum ad effectum praedestinationis', 'as to the effect of predestination').
st_sense(sensus(adiuvari_accipiendo_virtutem), 'de eo qui adiuvatur accipiendo ab alio virtutem', 'of one helped by receiving power from another').
st_sense(sensus(adiuvari_per_exsequentem), 'de eo qui adiuvatur per aliquem per quem suam operationem exsequitur', 'of one helped by another through whom he carries out his work').
st_sense(sensus(per_causas_ordinem_egredientes), 'per causas quae ordinem causae primae egredi possint', 'by causes that could go outside the order of the first cause').
st_sense(sensus(per_causas_secundas_exsequentes), 'per causas secundas quae ordinem causae primae exsequuntur', 'by secondary causes that carry out the order of the first cause').

%   ---------------------------------------------------------------- I q.24

st_name(liber_vitae, 'liber vitae', 'the book of life').
st_noun(the_old_and_new_testament, 'novum et vetus testamentum', n, 'Old and New Testament', the).
st_noun(a_divine_power_recalling_to_each_his_deeds, 'vis divina qua cuique opera sua in memoriam reducantur', f, 'divine energy by which each one''s works are recalled to memory', a).
st_noun(the_knowledge_of_predestination, 'notitia praedestinationis', f, 'knowledge of predestination', the).
st_noun(the_knowledge_by_which_god_firmly_retains_that_he_predestined_some, 'notitia Dei qua firmiter retinet se aliquos praedestinasse ad vitam aeternam', f, 'knowledge of God by which He firmly remembers that He has predestined some to eternal life', the).
st_noun(a_knowledge_of_life, 'notitia vitae', f, 'knowledge of life', a).
st_noun(a_knowledge_of_the_life_of_glory, 'notitia vitae gloriae', f, 'knowledge of the life of glory', a).
st_noun(a_knowledge_of_the_life_of_nature, 'notitia vitae naturae', f, 'knowledge of the life of nature', a).
st_noun(the_writing_down_of_divine_election, 'conscriptio electionis divinae', f, 'inscription of the divine election', the).
st_noun(written_in_the_book_of_life, 'scriptus in libro vitae', m, 'one written in the book of life', none).
st_noun(ordained_to_eternal_life_by_divine_predestination, 'ordinatus ad habendum vitam aeternam ex praedestinatione divina', m, 'one ordained to possess eternal life through divine predestination', none).
st_noun(ordained_to_eternal_life_by_grace_only, 'ordinatus ad habendum vitam aeternam solum ex gratia', m, 'one ordained to eternal life through grace only', none).
st_noun(foreknown_by_god, 'a Deo praescitum', n, 'thing foreknown by God', a).
st_adjective(said_of_god_metaphorically, la('de Deo metaphorice dictum', 'de Deo metaphorice dictum', 'de Deo metaphorice dictum'), 'said of God metaphorically', 'thing said of God metaphorically').
st_adjective(having_a_book_of_death_answering_to_it, la('librum mortis sibi respondentem habens', 'librum mortis sibi respondentem habens', 'librum mortis sibi respondentem habens'), 'having a book of death corresponding to it', 'thing having a book of death corresponding to it').
st_adjective(differing_in_idea_from_predestination, la('secundum rationem a praedestinatione differens', 'secundum rationem a praedestinatione differens', 'secundum rationem a praedestinatione differens'), 'differing in idea from predestination', 'thing differing in idea from predestination').
st_adjective(regarding_properly_only_the_life_of_glory, la('proprie solum vitam gloriae respiciens', 'proprie solum vitam gloriae respiciens', 'proprie solum vitam gloriae respiciens'), 'properly regarding the life of glory only', 'thing properly regarding the life of glory only').
st_adjective(regarding_chiefly_the_divine_life, la('praecipue vitam divinam respiciens', 'praecipue vitam divinam respiciens', 'praecipue vitam divinam respiciens'), 'regarding chiefly the divine life', 'thing regarding chiefly the divine life').
st_adjective(regarding_also_the_life_of_grace, la('etiam vitam gratiae respiciens', 'etiam vitam gratiae respiciens', 'etiam vitam gratiae respiciens'), 'regarding also the life of grace', 'thing regarding also the life of grace').
st_adjective(regarding_an_end_above_nature, la('finem supra naturam existentem respiciens', 'finem supra naturam existentem respiciens', 'finem supra naturam existentem respiciens'), 'regarding an end which exceeds the faculty of nature', 'thing regarding an end which exceeds the faculty of nature').
st_adjective(able_to_be_blotted_out_of_the_book_of_life, la('de libro vitae deleri potens', 'de libro vitae deleri potens', 'de libro vitae deleri potens'), 'able to be blotted out of the book of life', 'thing able to be blotted out of the book of life').
st_adjective(able_to_have_something_taken_from_it, la('a quo aliquid subtrahi potest', 'a quo aliquid subtrahi potest', 'a quo aliquid subtrahi potest'), 'such that something can be taken away from it', 'thing such that something can be taken away from it').
st_adjective(being_in_it_after_the_mode_of_the_book_of_life, la('in eo per modum libri vitae existens', 'in eo per modum libri vitae existens', 'in eo per modum libri vitae existens'), 'in it according to the disposition of the book of life', 'thing in it according to the disposition of the book of life').
st_adjective(being_in_it_immovably_and_indelibly, la('in eo immobiliter et indelebiliter existens', 'in eo immobiliter et indelebiliter existens', 'in eo immobiliter et indelebiliter existens'), 'in it immovably and indelibly', 'thing in it immovably and indelibly').
st_adjective(written_anew_in_the_book_of_life, la('de novo in libro vitae scriptus', 'de novo in libro vitae scriptus', 'de novo in libro vitae scriptus'), 'written anew in the book of life', 'thing written anew in the book of life').
st_sense(sensus(conscriptio_electorum_ad_vitam), 'ut conscriptio eorum qui sunt electi ad vitam', 'as the inscription of those chosen to life').
st_sense(sensus(conscriptio_agendorum_quae_ducunt_in_vitam), 'ut conscriptio eorum quae ducunt in vitam, sicut agendorum', 'as the inscription of what leads to life, as of things to be done').
st_sense(sensus(conscriptio_iam_factorum), 'ut conscriptio eorum quae ducunt in vitam, sicut iam factorum', 'as the inscription of what leads to life, as of things already done').
st_sense(sensus(notitia_vitae_ad_quam_aliquis_eligitur), 'de notitia vitae ad quam aliquis eligitur', 'of the knowledge of a life to which one is chosen').
st_sense(sensus(notitia_cuiuslibet_vitae), 'de notitia cuiuslibet vitae, etiam Deo naturalis', 'of the knowledge of any life, even that natural to God').
st_sense(sensus(si_deletio_ex_parte_praescientiae), 'si deletio referretur ad librum vitae ex parte praescientiae', 'if blotting out referred to the book of life as regards foreknowledge').
st_sense(sensus(cum_deletio_ex_parte_praescitorum), 'cum deletio referatur ad librum vitae ex parte praescitorum, quae sunt mutabilia', 'since blotting out refers to it as regards the things foreknown, which can change').
st_sense(sensus(prout_res_sunt_in_deo), 'prout res sunt in Deo', 'as things are in God').
st_sense(sensus(prout_res_sunt_in_seipsis), 'prout res sunt in seipsis', 'as things are in themselves').
st_sense(sensus(quantum_ad_notitiam_divinam), 'quantum ad notitiam divinam, sub qua etiam hoc comprehenditur, licet non de novo', 'as to the divine knowledge, under which this too falls, though not anew').
st_sense(sensus(quantum_ad_ordinem_per_gratiam_de_novo_incoeptum), 'secundum quod aliquis de novo incipit habere ordinem ad vitam aeternam per gratiam', 'as one begins anew to have an order to eternal life through grace').

%   ---------------------------------------------------------------- I q.25

st_name(potentia_dei, 'potentia Dei', 'the power of God').
st_name(scientia_et_voluntas_dei, 'scientia et voluntas Dei', 'God''s knowledge and will').
st_name(universum, 'universum', 'the universe').
st_name(humanitas_christi, 'humanitas Christi', 'the humanity of Christ').
st_noun(a_principle_of_things, 'principium rerum', n, 'principle of things', a).
st_noun(a_sinner, 'peccator', m, 'sinner', a).
st_noun(an_active_principle, 'principium activum', n, 'active principle', an).
st_noun(another_course_for_the_things_made, 'alius cursus rebus factis', m, 'other course for the things made', an).
st_noun(incorporeal_mover, 'movens incorporeum', n, 'incorporeal mover', an).
st_noun(lost_charity, 'caritas amissa', f, 'charity that is lost', a).
st_noun(lost_virginity, 'virginitas amissa', f, 'virginity that is lost', a).
st_noun(thing_in_nature, 'res', f, 'thing in nature', a).
st_noun(the_past_not_having_been, 'praeterita non fuisse', n, 'past''s not having been', the).
st_noun(the_corrupted_not_having_been_corrupted, 'corruptam non fuisse corruptam', n, 'corrupted thing''s not having been corrupted', the).
st_noun(the_power_of_an_agent_acting_by_an_infinite_form, 'potentia agentis per formam infinitam', f, 'power of an agent acting by an infinite form', a).
st_adjective(having_power, la('potentiam habens', 'potentiam habens', 'potentiam habens'), 'endowed with power', 'thing endowed with power').
st_adjective(having_active_power, la('potentiam activam habens', 'potentiam activam habens', 'potentiam activam habens'), 'endowed with active power', 'thing endowed with active power').
st_adjective(having_passive_power, la('potentiam passivam habens', 'potentiam passivam habens', 'potentiam passivam habens'), 'subject to passive power', 'thing subject to passive power').
st_adjective(having_act, la('actum habens', 'actum habens', 'actum habens'), 'in act', 'thing in act').
st_adjective(having_in_it_something_better_than_its_power, la('aliquid sua potentia melius in se habens', 'aliquid sua potentia melius in se habens', 'aliquid sua potentia melius in se habens'), 'such as to have in it something better than its power', 'thing that has in it something better than its power').
st_adjective(having_a_principle_of_its_operation, la('principium suae operationis habens', 'principium suae operationis habens', 'principium suae operationis habens'), 'such as to have a principle of its operation', 'thing that has a principle of its operation').
st_adjective(deficient_and_imperfect, la('deficiens et imperfectum', 'deficiens et imperfectum', 'deficiens et imperfectum'), 'deficient and imperfect', 'thing deficient and imperfect').
st_adjective(divided_against_act, la('contra actum divisum', 'contra actum divisum', 'contra actum divisum'), 'contrary to act', 'thing contrary to act').
st_adjective(differing_from_gods_knowledge_and_will_only_in_idea, la('a scientia et voluntate Dei solum secundum rationem differens', 'a scientia et voluntate Dei solum secundum rationem differens', 'a scientia et voluntate Dei solum secundum rationem differens'), 'differing from God''s knowledge and will only logically', 'thing differing from God''s knowledge and will only logically').
st_adjective(imperfect, la('imperfectum', 'imperfectum', 'imperfectum'), 'imperfect', 'thing imperfect').
st_adjective(immense, la('immensum', 'immensum', 'immensum'), 'beyond measure', 'thing beyond measure').
st_adjective(able_to_produce_an_infinite_effect, la('effectum infinitum facere potens', 'effectum infinitum facere potens', 'effectum infinitum facere potens'), 'able to produce an infinite effect', 'thing able to produce an infinite effect').
st_adjective(moving_in_an_instant, la('in instanti movens', 'in instanti movens', 'in instanti movens'), 'causing instantaneous movement', 'thing causing instantaneous movement').
st_adjective(omnipotent, la('omnipotens', 'omnipotens', 'omnipotens'), 'omnipotent', 'thing omnipotent').
st_adjective(omnipotent_by_active_power, la('secundum potentiam activam omnipotens', 'secundum potentiam activam omnipotens', 'secundum potentiam activam omnipotens'), 'omnipotent in respect of active power', 'thing omnipotent in respect of active power').
st_adjective(subject_to_divine_omnipotence, la('divinae omnipotentiae subiectum', 'divinae omnipotentiae subiectum', 'divinae omnipotentiae subiectum'), 'within the scope of the divine omnipotence', 'thing within the scope of the divine omnipotence').
st_adjective(implying_contradiction, la('contradictionem implicans', 'contradictionem implicans', 'contradictionem implicans'), 'implying a contradiction', 'thing implying a contradiction').
st_adjective(lacking_the_ratio_of_the_possible, la('a ratione possibilis deficiens', 'a ratione possibilis deficiens', 'a ratione possibilis deficiens'), 'falling short of the nature of possibility', 'thing falling short of the nature of possibility').
st_adjective(able_to_do_whatever_does_not_imply_contradiction, la('omnia quae contradictionem non implicant facere potens', 'omnia quae contradictionem non implicant facere potens', 'omnia quae contradictionem non implicant facere potens'), 'able to do whatever implies not a contradiction', 'thing able to do whatever implies not a contradiction').
st_adjective(able_to_be_moved_and_to_suffer, la('moveri et pati potens', 'moveri et pati potens', 'moveri et pati potens'), 'able to be moved and to be passive', 'thing able to be moved and to be passive').
st_adjective(able_to_sin, la('peccare potens', 'peccare potens', 'peccare potens'), 'able to sin', 'thing able to sin').
st_adjective(able_to_fail_in_acting, la('in agendo deficere potens', 'in agendo deficere potens', 'in agendo deficere potens'), 'able to fall short in action', 'thing able to fall short in action').
st_adjective(manifesting_his_omnipotence_most_in_sparing_and_having_mercy, la('omnipotentiam suam parcendo maxime et miserando manifestans', 'omnipotentiam suam parcendo maxime et miserando manifestans', 'omnipotentiam suam parcendo maxime et miserando manifestans'), 'one who manifests His omnipotence especially by sparing and having mercy', 'one who manifests His omnipotence especially by sparing and having mercy').
st_adjective(necessary_in_its_being, la('in suo esse necessarium', 'in suo esse necessarium', 'in suo esse necessarium'), 'necessary', 'thing necessary').
st_adjective(impossible_per_se, la('impossibile per se', 'impossibile per se', 'impossibile per se'), 'impossible in itself', 'thing impossible in itself').
st_adjective(impossible_per_accidens, la('impossibile per accidens', 'impossibile per accidens', 'impossibile per accidens'), 'impossible accidentally', 'thing impossible accidentally').
st_adjective(able_now_to_do_whatever_he_could_do, la('nunc quidquid potuit facere potens', 'nunc quidquid potuit facere potens', 'nunc quidquid potuit facere potens'), 'able now to do whatever He could do', 'thing able now to do whatever He could do').
st_adjective(restorable_by_god, la('a Deo reparabile', 'a Deo reparabile', 'a Deo reparabile'), 'such as God can supply', 'thing such as God can supply').
st_adjective(made_by_god_not_to_have_sinned, la('a Deo factus ut non peccaverit', 'a Deo factus ut non peccaverit', 'a Deo factus ut non peccaverit'), 'made by God not to have sinned', 'thing made by God not to have sinned').
st_adjective(able_to_do_other_things_than_he_does, la('alia facere quam quae facit potens', 'alia facere quam quae facit potens', 'alia facere quam quae facit potens'), 'able to do other things than He does', 'thing able to do other things than He does').
st_adjective(having_preordained_other_things_than_he_does, la('alia quam quae facit se facturum praeordinans', 'alia quam quae facit se facturum praeordinans', 'alia quam quae facit se facturum praeordinans'), 'such as to have pre-ordained that He would do other things than He does', 'one who has pre-ordained that He would do other things than He does').
st_adjective(owing_to_do_what_he_does_not_do, la('debens facere quae non facit', 'debens facere quae non facit', 'debens facere quae non facit'), 'bound to do what He does not', 'thing bound to do what He does not').
st_adjective(good_and_fitting, la('bonum et conveniens', 'bonum et conveniens', 'bonum et conveniens'), 'good and befitting', 'thing good and befitting').
st_adjective(having_for_end_a_goodness_exceeding_creatures_beyond_proportion, la('bonitatem res creatas improportionabiliter excedentem pro fine habens', 'bonitatem res creatas improportionabiliter excedentem pro fine habens', 'bonitatem res creatas improportionabiliter excedentem pro fine habens'), 'having for His end a goodness exceeding created things beyond all proportion', 'thing having for His end a goodness exceeding created things beyond all proportion').
st_adjective(having_a_wisdom_not_determined_to_a_certain_order_of_things, la('sapientiam ad aliquem certum ordinem rerum non determinatam habens', 'sapientiam ad aliquem certum ordinem rerum non determinatam habens', 'sapientiam ad aliquem certum ordinem rerum non determinatam habens'), 'having a wisdom not restricted to any particular order of things', 'thing having a wisdom not restricted to any particular order of things').
st_adjective(able_by_his_nature_not_because_he_wills, la('non quia vult, sed quia talis est in sua natura potens', 'non quia vult, sed quia talis est in sua natura potens', 'non quia vult, sed quia talis est in sua natura potens'), 'able not from His will but from His nature', 'one able not from His will but from His nature').
st_adjective(owing_anything_to_anyone_but_himself, la('aliquid alicui nisi sibi debens', 'aliquid alicui nisi sibi debens', 'aliquid alicui nisi sibi debens'), 'bound to anybody but Himself', 'thing bound to anybody but Himself').
st_adjective(able_to_make_other_things_and_impose_another_order_on_them, la('alias res facere et alium eis ordinem imponere potens', 'alias res facere et alium eis ordinem imponere potens', 'alias res facere et alium eis ordinem imponere potens'), 'able to do other things and impose upon them another order', 'thing able to do other things and impose upon them another order').
st_adjective(able_to_make_something_better_than_anything_he_has_made, la('qualibet re a se facta aliam meliorem facere potens', 'qualibet re a se facta aliam meliorem facere potens', 'qualibet re a se facta aliam meliorem facere potens'), 'able to make something else better than each thing made by Him', 'thing able to make something else better than each thing made by Him').
st_adjective(able_to_be_made_better_by_god_in_goodness_outside_its_essence, la('secundum bonitatem extra essentiam a Deo melius fieri potens', 'secundum bonitatem extra essentiam a Deo melius fieri potens', 'secundum bonitatem extra essentiam a Deo melius fieri potens'), 'such that God can make it better in a goodness over and above its essence', 'thing such that God can make it better in a goodness over and above its essence').
st_adjective(such_that_god_can_make_something_better_than_it, la('quo Deus aliquid melius facere potest', 'qua Deus aliquid melius facere potest', 'quo Deus aliquid melius facere potest'), 'such that God can make something better than it', 'thing such that God can make something better than it').
st_adjective(able_to_be_made_better_by_god, la('a Deo melius fieri potens', 'a Deo melius fieri potens', 'a Deo melius fieri potens'), 'such that God can make it better', 'thing such that God can make it better').
st_adjective(able_to_make_a_thing_better_in_its_essence_than_it_is, la('aliquam rem quantum ad bonum essentiae meliorem quam ipsa sit facere potens', 'aliquam rem quantum ad bonum essentiae meliorem quam ipsa sit facere potens', 'aliquam rem quantum ad bonum essentiae meliorem quam ipsa sit facere potens'), 'able to make a thing better than it is itself as regards the good of its essence', 'thing able to make a thing better than it is itself as regards the good of its essence').
st_adjective(made_by_god, la('a Deo factum', 'a Deo factum', 'a Deo factum'), 'made by God', 'thing made by God').
st_adjective(made_most_powerfully_and_wisely, la('potentissime et sapientissime factum', 'potentissime et sapientissime factum', 'potentissime et sapientissime factum'), 'made in a most powerful and wise way', 'thing made in a most powerful and wise way').
st_adjective(envious, la('invidus', 'invidus', 'invidus'), 'envious', 'thing envious').
st_adjective(very_good_as_a_whole, la('simul universa valde bonum', 'simul universa valde bonum', 'simul universa valde bonum'), 'very good taken all together', 'thing very good taken all together').
st_adjective(such_that_it_is_of_its_ratio_to_be_better_than_god_made_it, la('de cuius ratione est quod sit melius quam a Deo factum est', 'de cuius ratione est quod sit melius quam a Deo factum est', 'de cuius ratione est quod sit melius quam a Deo factum est'), 'such that it is of its nature to be better than God made it', 'thing such that it is of its nature to be better than God made it').
st_sense(sensus(de_potentia_passiva), 'de potentia passiva, quae dividitur contra actum', 'of passive power, which is contrary to act').
st_sense(sensus(de_potentia_activa), 'de potentia activa, quae fundatur in actu', 'of active power, which is founded on act').
st_sense(sensus(quandocumque_actus_est_aliud_a_potentia), 'quandocumque actus est aliud a potentia', 'whenever act is something other than power').
st_sense(sensus(ubi_actio_non_est_aliud_a_potentia), 'ubi actio non est aliud a potentia, sed utrumque est essentia divina', 'where action is not other than power, but both are the divine essence').
st_sense(sensus(in_rebus_creatis), 'in rebus creatis, ubi potentia est principium actionis et effectus', 'in created things, where power is the principle both of action and of effect').
st_sense(sensus(si_potentia_differret_secundum_rem), 'si potentia differret a scientia et voluntate secundum rem', 'if power differed really from knowledge and will').
st_sense(sensus(cum_potentia_differat_solum_secundum_rationem), 'cum potentia differat a scientia et voluntate solum secundum rationem', 'since power differs from knowledge and will only logically').
st_sense(sensus(infinitum_ex_parte_materiae_non_terminatae), 'de infinito quod est ex parte materiae non terminatae per formam', 'of the infinite on the part of matter not terminated by form').
st_sense(sensus(infinitum_ut_essentia_divina), 'de infinito sicut divina essentia infinita est', 'of the infinite as the divine essence is infinite').
st_sense(sensus(de_potentia_agentis_univoci), 'de potentia agentis univoci', 'of the power of a univocal agent').
st_sense(sensus(de_potentia_agentis_non_univoci), 'de potentia agentis non univoci', 'of the power of an agent not univocal').
st_sense(sensus(de_potentia_corporis), 'de potentia corporis', 'of the power of a body').
st_sense(sensus(de_potentia_motoris_incorporei), 'de potentia motoris incorporei', 'of the power of an incorporeal mover').
st_sense(sensus(si_omnipotens_secundum_potentiam_passivam), 'si Deus diceretur omnipotens secundum potentiam passivam', 'if God were called omnipotent in respect of passive power').
st_sense(sensus(cum_omnipotens_secundum_potentiam_activam), 'cum Deus dicatur omnipotens secundum potentiam activam', 'since God is called omnipotent in respect of active power').
st_sense(sensus(si_possibile_diceretur_secundum_potentiam_divinam), 'si possibile absolutum diceretur secundum potentiam divinam', 'if the absolutely possible were named after the divine power').
st_sense(sensus(cum_possibile_absolutum_dicatur_secundum_seipsum), 'cum possibile absolutum dicatur secundum seipsum, et possibile secundum aliquam potentiam secundum proximam causam', 'since the absolutely possible is so called in itself, and the possible by some power after the proximate cause').
st_sense(sensus(si_consideretur_id_quod_est_praeteritum), 'si consideretur id quod est praeteritum, ut cursus Socratis', 'if what is past be considered, as the running of Socrates').
st_sense(sensus(si_consideretur_praeteritum_sub_ratione_praeteriti), 'si consideretur praeteritum sub ratione praeteriti', 'if the past be considered as past').
st_sense(sensus(dum_erant_fienda), 'de his dum erant fienda', 'of things while they were yet to be done').
st_sense(sensus(dum_sunt_facta), 'de his dum sunt facta', 'of things when they have been done').
st_sense(sensus(quantum_ad_auferendam_omnem_corruptionem), 'quantum ad auferendam omnem corruptionem mentis et corporis', 'as to taking away all corruption of mind and body').
st_sense(sensus(quantum_ad_hoc_quod_corrupta_non_fuerit), 'quantum ad hoc quod corrupta non fuerit', 'as to her not having been corrupted').
st_sense(sensus(de_potentia_ordinata), 'de potentia ordinata, secundum quod exequitur imperium voluntatis iustae', 'of ordained power, as it carries out the command of the just will').
st_sense(sensus(de_potentia_absoluta), 'de potentia absoluta, secundum se considerata', 'of absolute power, considered in itself').
st_sense(sensus(quod_si_faceret_esset_conveniens_et_iustum), 'id quod, si faceret, esset conveniens et iustum', 'what, if He did it, would be suitable and just').
st_sense(sensus(quod_modo_conveniens_est_et_iustum), 'quod modo conveniens est et iustum', 'what is now suitable and just').
st_sense(sensus(si_potentia_dei_ad_istas_res_limitaretur), 'si divina potentia ad istas res quae nunc sunt limitaretur', 'if the divine power were limited to the things that now exist').
st_sense(sensus(cum_possit_alias_res_facere), 'cum Deus possit alias res facere et alium eis imponere ordinem', 'since God can do other things and impose another order upon them').
st_sense(sensus(melius_ut_adverbium_ex_parte_facientis), 'si ly melius sit adverbium et importet modum ex parte facientis', 'if better is an adverb implying the manner on the part of the maker').
st_sense(sensus(melius_ut_nomen_vel_ex_parte_facti), 'si ly melius sit nomen, vel importet modum ex parte facti', 'if better is a noun, or implies the manner on the part of the thing made').
st_sense(sensus(suppositis_istis_rebus), 'suppositis istis rebus', 'supposing these things').
st_sense(sensus(si_deus_alias_res_faceret_vel_adderet), 'si Deus alias res faceret, vel alias adderet istis rebus factis', 'if God made other things, or added something to the present creation').
st_sense(sensus(ex_parte_dignitatis_ex_bono_infinito), 'ex parte dignitatis infinitae ex bono infinito quod est Deus', 'on the side of the infinite dignity from the infinite good which is God').
st_sense(sensus(secundum_se_ut_res_creata), 'secundum se, ut res creata', 'in itself, as a created thing').

%   ---------------------------------------------------------------- I q.26

st_name(beatitudo_dei, 'beatitudo divina', 'the divine beatitude').
st_name(beatitudo_creata, 'beatitudo creata', 'created beatitude').
st_name(beatitudo_ex_parte_obiecti, 'beatitudo ex parte obiecti considerata', 'beatitude considered on the side of its object').
st_noun(a_beatitude, 'beatitudo', f, 'beatitude', a).
st_noun(a_perfection, 'perfectio', f, 'perfection', a).
st_noun(an_enjoyment_of_god, 'fruitio Dei', f, 'enjoyment of God', an).
st_noun(the_highest_good, 'summum bonum', n, 'highest good', the).
st_noun(the_last_end_of_rational_nature, 'finis rationalis naturae ultimus', m, 'last end of the rational nature', the).
st_noun(the_perfect_good_of_an_intellectual_nature, 'bonum perfectum intellectualis naturae', n, 'perfect good of an intellectual nature', the).
st_noun(something_created, 'quid creatum', n, 'created thing', a).
st_noun(likeness_of_beatitude, 'similitudo beatitudinis', f, 'likeness of beatitude', a).
st_noun(good_in_bodily_things, 'bonum quod est in corporalibus corporaliter', n, 'good that exists in things corporeal in a corporeal manner', a).
st_adjective(blessed, la('beatus', 'beatus', 'beatus'), 'blessed', 'thing blessed').
st_adjective(perfect_and_intelligent, la('perfectum et intelligens', 'perfectum et intelligens', 'perfectum et intelligens'), 'perfect and possessed of intelligence', 'thing perfect and possessed of intelligence').
st_adjective(having_an_aggregation_of_all_goods, la('omnium bonorum aggregationem habens', 'omnium bonorum aggregationem habens', 'omnium bonorum aggregationem habens'), 'possessed of the aggregation of all good things', 'thing possessed of the aggregation of all good things').
st_adjective(having_beatitude_as_the_reward_of_virtue, la('beatitudinem ut praemium virtutis habens', 'beatitudinem ut praemium virtutis habens', 'beatitudinem ut praemium virtutis habens'), 'such as to have beatitude as the reward of virtue', 'thing that has beatitude as the reward of virtue').
st_adjective(said_of_god_according_to_intellect, la('in Deo secundum intellectum dictum', 'in Deo secundum intellectum dictum', 'in Deo secundum intellectum dictum'), 'said of God as regards His intellect', 'thing said of God as regards His intellect').
st_adjective(said_of_god_according_to_essence, la('in Deo secundum essentiam dictum', 'in Deo secundum essentiam dictum', 'in Deo secundum essentiam dictum'), 'said of God as regards His essence', 'thing said of God as regards His essence').
st_adjective(said_of_god_according_to_will, la('in Deo secundum voluntatem dictum', 'in Deo secundum voluntatem dictum', 'in Deo secundum voluntatem dictum'), 'said of God as regards His will', 'thing said of God as regards His will').
st_adjective(having_the_ratio_of_end, la('rationem finis habens', 'rationem finis habens', 'rationem finis habens'), 'having the character of end', 'thing having the character of end').
st_adjective(identical_with_god, la('idem quod Deus', 'idem quod Deus', 'idem quod Deus'), 'the same as God', 'thing the same as God').
st_adjective(greater_in_one_than_in_another, la('in uno maius quam in altero', 'in uno maius quam in altero', 'in uno maius quam in altero'), 'greater in one than in another', 'thing greater in one than in another').
st_adjective(comprising_every_beatitude, la('omnem beatitudinem complectens', 'omnem beatitudinem complectens', 'omnem beatitudinem complectens'), 'inclusive of all beatitudes', 'thing inclusive of all beatitudes').
st_adjective(consisting_in_bodily_things, la('in rebus corporalibus consistens', 'in rebus corporalibus consistens', 'in rebus corporalibus consistens'), 'consisting in things corporeal', 'thing consisting in things corporeal').
st_adjective(befitting_god, la('Deo conveniens', 'Deo conveniens', 'Deo conveniens'), 'such as can belong to God', 'thing such as can belong to God').
st_adjective(comprised_in_the_divine_perfection, la('in divina perfectione comprehensum', 'in divina perfectione comprehensum', 'in divina perfectione comprehensum'), 'embraced by the divine perfection', 'thing embraced by the divine perfection').
st_adjective(having_more_eminently_whatever_is_desirable_in_any_beatitude, la('quidquid in quacumque beatitudine desiderabile est eminentius habens', 'quidquid in quacumque beatitudine desiderabile est eminentius habens', 'quidquid in quacumque beatitudine desiderabile est eminentius habens'), 'having in a more eminent degree whatever is desirable in any beatitude', 'thing having in a more eminent degree whatever is desirable in any beatitude').
st_adjective(pre_existing_in_the_divine_beatitude, la('in divina beatitudine praeexistens', 'in divina beatitudine praeexistens', 'in divina beatitudine praeexistens'), 'pre-existing in the divine beatitude', 'thing pre-existing in the divine beatitude').
st_adjective(in_god_spiritually, la('in Deo spiritualiter existens', 'in Deo spiritualiter existens', 'in Deo spiritualiter existens'), 'in God in a spiritual manner', 'thing in God in a spiritual manner').
st_sense(sensus(per_modum_compositionis), 'per modum compositionis', 'by way of composition').
st_sense(sensus(per_modum_simplicitatis), 'per modum simplicitatis, quia quae in creaturis multiplicia sunt, in Deo praeexistunt simpliciter et unite', 'by way of simplicity, since what is manifold in creatures pre-exists in God simply and in unity').
st_sense(sensus(inquantum_aliquis_beatitudinem_acquirit), 'inquantum aliquis beatitudinem acquirit', 'inasmuch as someone acquires beatitude').
st_sense(sensus(ex_ratione_beatitudinis), 'ex ipsa ratione beatitudinis', 'from the very nature of beatitude').
st_sense(sensus(ut_deus_sit_beatus_secundum_suam_essentiam), 'ut Deus sit beatus secundum suam essentiam', 'that God is blessed according to His essence').
st_sense(sensus(secundum_rationem_essentiae), 'ut beatitudo ei conveniat secundum rationem essentiae', 'that beatitude belongs to Him under the aspect of His essence').
st_sense(sensus(ut_obiectum_voluntatis), 'ut beatitudo, cum sit bonum, sit obiectum voluntatis', 'that beatitude, being good, is the object of the will').
st_sense(sensus(ut_consistens_in_actu_voluntatis), 'ut beatitudo consistat in actu voluntatis, qui obiectum praeintellectum requirit', 'that beatitude consists in the act of the will, which presupposes the object understood').
st_sense(sensus(quantum_ad_obiectum_beatitudinis), 'quantum ad obiectum, ut summum bonum simpliciter', 'as regards its object, as the highest good absolutely').
st_sense(sensus(quantum_ad_actum_in_creaturis_beatis), 'quantum ad actum in creaturis beatis, ubi est summum bonum non simpliciter sed in genere bonorum participabilium', 'as regards the act in beatified creatures, where it is the highest good not absolutely but among goods a creature can share').
st_sense(sensus(ut_finis_quo), 'ut finis quo, scilicet usus vel fruitio rei', 'as the end by which, namely the use or enjoyment of the thing').
st_sense(sensus(ut_finis_cuius), 'ut finis cuius, scilicet ipsa res', 'as the end which, namely the thing itself').
st_sense(sensus(quantum_ad_defectum_a_ratione_verae_beatitudinis), 'quantum ad id quod deficit a ratione verae beatitudinis', 'as to what falls short of the idea of true beatitude').
st_sense(sensus(quantum_ad_similitudinem_beatitudinis), 'quantum ad id quod habet de similitudine beatitudinis', 'as to what it has of likeness of beatitude').
st_sense(sensus(corporaliter), 'de bonis prout sunt corporaliter', 'of goods as they are in a corporeal manner').
st_sense(sensus(spiritualiter_secundum_modum_suum), 'de bonis prout sunt in Deo spiritualiter, secundum modum suum', 'of goods as they are in God spiritually, after His mode').

%   ---------------------------------------------------------------- I q.27

st_name(processio_verbi, 'processio verbi', 'the procession of the Word').
st_name(processio_amoris, 'processio amoris', 'the procession of love').
st_name(natura_divina, 'natura divina', 'the divine nature').
st_name(spiritus_sanctus, 'Spiritus Sanctus', 'the Holy Ghost').
st_noun(first_principle, 'primum principium', n, 'first principle', a).
st_noun(a_generation, 'generatio', f, 'generation', a).
st_noun(a_change_from_non_being_to_being, 'mutatio de non esse in esse', f, 'change from non-existence to existence', a).
st_noun(an_intelligible_procession, 'processio secundum modum intelligibilem', f, 'procession according to an intelligible mode', a).
st_noun(begotten, 'genitum', n, 'thing generated', a).
st_noun(an_origin_of_a_living_thing_from_a_conjoined_living_principle_in_likeness_of_nature, 'origo alicuius viventis a principio vivente coniuncto secundum similitudinem in eadem natura', f, 'origin of a living being from a conjoined living principle, by way of similitude, in the same nature', an).
st_noun(a_nature, 'natura', f, 'nature', a).
st_noun(a_proceeding_person_other_than_the_son, 'procedens alius a Filio', m, 'one who proceeds and is distinct from the Son', none).
st_noun(a_procession_in_likeness_of_nature, 'processio in similitudine naturae', f, 'procession in the likeness of nature', a).
st_noun(a_procession_by_reason_of_likeness, 'processio ratione similitudinis', f, 'procession by way of likeness', a).
st_noun(a_procession_according_to_the_ratio_of_will, 'processio secundum rationem voluntatis', f, 'procession by way of the will', a).
st_noun(a_principle_of_action_upon_another, 'principium agendi in aliud', n, 'principle whereby one thing acts on another', a).
st_adjective(having_procession, la('processionem habens', 'processionem habens', 'processionem habens'), 'such that there is procession in Him', 'one in whom there is procession').
st_adjective(proceeding_from_another, la('ab alio procedens', 'ab alio procedens', 'ab alio procedens'), 'proceeding from another', 'thing proceeding from another').
st_adjective(having_movement_towards_something_outside, la('motum ad extra habens', 'motum ad extra habens', 'motum ad extra habens'), 'such as to move outward', 'thing that moves outward').
st_adjective(having_something_proceeding_diverse_from_him, la('aliquid a se diversum procedens habens', 'aliquid a se diversum procedens habens', 'aliquid a se diversum procedens habens'), 'such that what proceeds from it differs from it', 'thing such that what proceeds from it differs from it').
st_adjective(understanding_by_an_action_remaining_in_him, la('per actionem in se manentem intelligens', 'per actionem in se manentem intelligens', 'per actionem in se manentem intelligens'), 'understanding by an action that remains within Him', 'thing understanding by an action that remains within Him').
st_adjective(having_received_being, la('esse receptum habens', 'esse receptum habens', 'esse receptum habens'), 'having a derived existence', 'thing having a derived existence').
st_adjective(having_self_subsistent_being, la('esse per se subsistens habens', 'esse per se subsistens habens', 'esse per se subsistens habens'), 'having a self-subsisting existence', 'thing having a self-subsisting existence').
st_adjective(having_a_procession_of_love_besides_that_of_the_word, la('praeter processionem verbi processionem amoris habens', 'praeter processionem verbi processionem amoris habens', 'praeter processionem verbi processionem amoris habens'), 'such that there is in Him a procession of love besides the procession of the Word', 'one in whom there is a procession of love besides the procession of the Word').
st_adjective(having_processions_to_infinity, la('processiones in infinitum habens', 'processiones in infinitum habens', 'processiones in infinitum habens'), 'having processions going on to infinitude', 'thing having processions going on to infinitude').
st_adjective(communicated_in_one_mode_only, la('uno tantum modo communicatum', 'uno tantum modo communicatum', 'uno tantum modo communicatum'), 'communicated in one mode only', 'thing communicated in one mode only').
st_adjective(other_than_the_divine_intellect, la('aliud ab intellectu divino', 'aliud ab intellectu divino', 'aliud ab intellectu divino'), 'other than the divine intellect', 'thing other than the divine intellect').
st_adjective(having_an_operation_of_will_remaining_in_him, la('operationem voluntatis in se manentem habens', 'operationem voluntatis in se manentem habens', 'operationem voluntatis in se manentem habens'), 'having an operation of the will that remains within Him', 'thing having an operation of the will that remains within Him').
st_adjective(terminating_the_processions_within_an_intellectual_nature, la('processiones ad intra in natura intellectuali terminans', 'processiones ad intra in natura intellectuali terminans', 'processiones ad intra in natura intellectuali terminans'), 'terminating the processions within an intellectual nature', 'thing terminating the processions within an intellectual nature').
st_adjective(proceeding_only_from_a_conception_of_the_intellect, la('non nisi a conceptione intellectus procedens', 'non nisi a conceptione intellectus procedens', 'non nisi a conceptione intellectus procedens'), 'proceeding only from a conception of the intellect', 'thing proceeding only from a conception of the intellect').
st_adjective(having_a_special_name, la('nomen speciale habens', 'nomen speciale habens', 'nomen speciale habens'), 'having a special name', 'thing having a special name').
st_adjective(able_to_be_called_spiration, la('spiratio nominari potens', 'spiratio nominari potens', 'spiratio nominari potens'), 'such as can be called spiration', 'thing such as can be called spiration').
st_adjective(having_more_than_two_processions, la('plures processiones quam duas habens', 'plures processiones quam duas habens', 'plures processiones quam duas habens'), 'such that there are more than two processions in Him', 'one in whom there are more than two processions').
st_adjective(having_processions_by_intellect_and_will, la('processiones secundum intellectum et voluntatem habens', 'processiones secundum intellectum et voluntatem habens', 'processiones secundum intellectum et voluntatem habens'), 'such that there are processions in Him of intellect and will', 'one in whom there are processions of intellect and will').
st_adjective(having_greater_power_of_fecundity_than_we, la('maiorem fecunditatis virtutem quam nos habens', 'maiorem fecunditatis virtutem quam nos habens', 'maiorem fecunditatis virtutem quam nos habens'), 'having greater power of fecundity than we', 'thing having greater power of fecundity than we').
st_adjective(having_only_two_actions_remaining_in_him, la('non nisi duas actiones in se manentes habens', 'non nisi duas actiones in se manentes habens', 'non nisi duas actiones in se manentes habens'), 'having only two actions that remain within Him', 'thing having only two actions that remain within Him').
st_adjective(pertaining_to_the_essence_and_not_to_operation, la('ad essentiam et non ad operationem pertinens', 'ad essentiam et non ad operationem pertinens', 'ad essentiam et non ad operationem pertinens'), 'belonging to the essence and not to the operation', 'thing belonging to the essence and not to the operation').
st_adjective(understanding_and_willing_all_things_by_one_simple_act, la('uno simplici actu omnia intelligens et volens', 'uno simplici actu omnia intelligens et volens', 'uno simplici actu omnia intelligens et volens'), 'understanding and willing all things by one simple act', 'thing understanding and willing all things by one simple act').
st_sense(sensus(de_processione_motus_localis_vel_actionis_in_exteriorem), 'de processione quae est motus localis, vel secundum actionem tendentem in exteriorem materiam vel effectum', 'of procession as local movement, or as action tending to external matter or effect').
st_sense(sensus(de_processione_intelligibili_ad_intra), 'de processione secundum emanationem intelligibilem, quae manet in ipso', 'of procession by way of an intelligible emanation, which remains within').
st_sense(sensus(de_processione_ad_extra), 'de processione quae est ad extra', 'of procession outward').
st_sense(sensus(de_processione_ad_intra), 'de processione quae est ad intra, processu intelligibili', 'of procession within, by an intelligible process').
st_sense(sensus(procedere_ut_extraneum_et_diversum), 'procedere a principio ut extraneum et diversum', 'to proceed from a principle as something extraneous and distinct').
st_sense(sensus(procedere_ut_intimum_absque_diversitate), 'procedere ut intimum et absque diversitate, per modum intelligibilem', 'to proceed as something intimate and without distinction, in an intelligible manner').
st_sense(sensus(generatio_communiter_in_generabilibus_et_corruptibilibus), 'de generatione communiter, ut mutatio de non esse ad esse, prout importat exitum de potentia in actum', 'of generation in general, as change from non-existence to existence, implying a passage from potentiality to act').
st_sense(sensus(generatio_proprie_in_viventibus), 'de generatione proprie in viventibus', 'of generation in its proper sense in living things').
st_sense(sensus(acceptum_ut_receptum_in_subiecto), 'de esse accepto ut recepto in aliqua materia vel subiecto', 'of existence derived as received in some matter or subject').
st_sense(sensus(acceptum_ut_habens_esse_divinum_ab_alio), 'de esse accepto inquantum procedens ab alio habet esse divinum', 'of existence derived inasmuch as what proceeds from another has the divine existence').
st_sense(sensus(in_aliis_rebus), 'in aliis rebus, quarum natura non est quidquid est in eis', 'in other things, whose nature is not all that is in them').
st_sense(sensus(in_deo_ubi_quidquid_est_deus_est), 'in Deo, ubi quidquid est, Deus est', 'in God, where whatever is, is God').
st_sense(sensus(si_processiones_distinguerentur_solum_secundum_rem), 'si processiones distinguerentur solum secundum rem', 'if the processions were distinguished only by the reality of will and intellect').
st_sense(sensus(cum_distinguantur_ordine_ex_ratione_voluntatis_et_intellectus), 'cum ex ratione voluntatis et intellectus processiones se habeant secundum quendam ordinem', 'since by the nature of will and intellect the processions stand in a certain order').
st_sense(sensus(in_viventibus_creatis), 'in viventibus creatis', 'in created living things').
st_sense(sensus(in_divinis_ubi_ratio_processionis_ex_ordine_accipitur), 'in divinis, ubi propria ratio processionis ex ordine unius ad aliam accipitur', 'in God, where the proper nature of each procession is taken from the order of one to the other').
st_sense(sensus(ut_similitudo_sit_principium_amandi), 'inquantum similitudo est principium amandi', 'inasmuch as likeness is the principle of loving').
st_sense(sensus(ut_amor_ipse_sit_similitudo), 'ut ipse amor sit similitudo', 'as if love itself were a likeness').

%   ---------------------------------------------------------------- I q.28

st_name(paternitas, 'paternitas', 'paternity').
st_name(trinitas, 'Trinitas', 'the Trinity').
st_name(aequalitas_et_similitudo_in_deo, 'aequalitas et similitudo in Deo', 'equality and likeness in God').
st_noun(a_relation_taken_according_to_the_divine_processions, 'relatio quae secundum processiones divinas accipitur', f, 'relation taken according to the divine processions', a).
st_noun(a_relation_between_a_proceeding_one_and_its_principle_of_the_same_nature, 'relatio inter procedentem et principium eiusdem naturae', f, 'relation between one proceeding and its principle of the same nature', a).
st_noun(a_relation_of_principle, 'relatio principii', f, 'relation of a principle', a).
st_noun(a_relation_following_an_operation_of_the_intellect, 'relatio consequens operationem intellectus', f, 'relation following upon the operation of the intellect', a).
st_noun(a_relation_really_existing_in_god, 'relatio realiter existens in Deo', f, 'relation really existing in God', a).
st_noun(a_relation_in_god_from_eternity_besides_the_four, 'relatio in Deo ab aeterno praeter quatuor dictas', f, 'relation in God from eternity besides the four named', a).
st_adjective(real_in_god, la('realiter in Deo', 'realiter in Deo', 'realiter in Deo'), 'really in God', 'thing really in God').
st_adjective(predicated_of_god, la('de Deo praedicabilis', 'de Deo praedicabilis', 'de Deo praedicabilis'), 'predicated of God', 'thing predicated of God').
st_adjective(like_the_relation_of_the_same_to_the_same, la('similis relationi eius quod est idem ad id quod est idem', 'similis relationi eius quod est idem ad id quod est idem', 'similis relationi eius quod est idem ad id quod est idem'), 'like the relation of the same to the same', 'thing like the relation of the same to the same').
st_adjective(really_father, la('realiter pater', 'realiter pater', 'realiter pater'), 'really Father', 'one who is really Father').
st_adjective(identical_in_reality_with_the_divine_essence, la('idem secundum rem cum divina essentia', 'idem secundum rem cum divina essentia', 'idem secundum rem cum divina essentia'), 'the same in reality as the divine essence', 'thing the same in reality as the divine essence').
st_adjective(said_according_to_substance, la('secundum substantiam dictus', 'secundum substantiam dictus', 'secundum substantiam dictus'), 'said according to substance', 'thing said according to substance').
st_adjective(having_the_essence_as_something_other_besides_it, la('essentiam ut aliud praeter se habens', 'essentiam ut aliud praeter se habens', 'essentiam ut aliud praeter se habens'), 'such as to have the essence as something else besides it', 'thing that has the essence as something else besides it').
st_adjective(having_its_being_towards_another, la('esse ad aliud se habens', 'esse ad aliud se habens', 'esse ad aliud se habens'), 'such that its being is to be referred to another', 'thing whose being is to be referred to another').
st_adjective(existing_in_god, la('in Deo existens', 'in Deo existens', 'in Deo existens'), 'in God', 'thing existing in God').
st_adjective(really_distinct_from_its_opposite_relation, la('realiter distinctus a relatione sibi opposita', 'realiter distinctus a relatione sibi opposita', 'realiter distinctus a relatione sibi opposita'), 'really distinct from the relation opposed to it', 'thing really distinct from the relation opposed to it').
st_adjective(distinguished_from_the_essence_only_by_the_ratio_of_the_name, la('secundum nominis rationem tantum ab essentia distinctus', 'secundum nominis rationem tantum ab essentia distinctus', 'secundum nominis rationem tantum ab essentia distinctus'), 'distinguished from the essence only by the meaning of the name', 'thing distinguished from the essence only by the meaning of the name').
st_adjective(distinct_by_origin_from_it, la('secundum originem ab ea distinctus', 'secundum originem ab ea distinctus', 'secundum originem ab ea distinctus'), 'distinct from it by origin', 'thing distinct from it by origin').
st_adjective(real_and_not_of_reason_only, la('realis et non rationis tantum', 'realis et non rationis tantum', 'realis et non rationis tantum'), 'real, and not ideal only', 'thing real, and not ideal only').
st_adjective(really_opposed_relatively_to_another, la('alteri realiter relative oppositus', 'alteri realiter relative oppositus', 'alteri realiter relative oppositus'), 'really and relatively opposed to another', 'thing really and relatively opposed to another').
st_adjective(having_more_than_four_real_relations, la('plures quam quatuor relationes reales habens', 'plures quam quatuor relationes reales habens', 'plures quam quatuor relationes reales habens'), 'such that there are more than four real relations in Him', 'one in whom there are more than four real relations').
st_adjective(having_fewer_than_four_real_relations, la('pauciores quam quatuor relationes reales habens', 'pauciores quam quatuor relationes reales habens', 'pauciores quam quatuor relationes reales habens'), 'such that there are fewer than four real relations in Him', 'one in whom there are fewer than four real relations').
st_adjective(having_real_relations_of_knower_to_known_and_willer_to_willed, la('relationes reales intelligentis ad intellectum et volentis ad volitum habens', 'relationes reales intelligentis ad intellectum et volentis ad volitum habens', 'relationes reales intelligentis ad intellectum et volentis ad volitum habens'), 'such that there are in Him real relations of the knower to the known and of the one willing to the thing willed', 'one in whom there are real relations of the knower to the known and of the one willing to the thing willed').
st_adjective(having_real_relations_according_to_the_intelligible_procession_of_the_word, la('relationes reales secundum processionem intelligibilem verbi habens', 'relationes reales secundum processionem intelligibilem verbi habens', 'relationes reales secundum processionem intelligibilem verbi habens'), 'such that there are real relations in Him according to the intelligible procession of the Word', 'one in whom there are real relations according to the intelligible procession of the Word').
st_adjective(having_eternal_ideas_distinguished_by_respect_to_things, la('ideas aeternas secundum respectum ad res distinctas habens', 'ideas aeternas secundum respectum ad res distinctas habens', 'ideas aeternas secundum respectum ad res distinctas habens'), 'such that there are eternal ideas in Him, distinguished by their regard to things', 'one in whom there are eternal ideas, distinguished by their regard to things').
st_adjective(having_real_relations_only_according_to_two_processions_each_giving_two_opposed_relations, la('relationes reales non nisi secundum duas processiones habens, secundum quamlibet duas oppositas', 'relationes reales non nisi secundum duas processiones habens, secundum quamlibet duas oppositas', 'relationes reales non nisi secundum duas processiones habens, secundum quamlibet duas oppositas'), 'such that there are real relations in Him only according to two processions, each giving two opposed relations', 'one in whom there are real relations only according to two processions, each giving two opposed relations').
st_adjective(the_same_relation_as_filiation, la('eadem relatio cum filiatione', 'eadem relatio cum filiatione', 'eadem relatio cum filiatione'), 'the same relation as filiation', 'thing that is the same relation as filiation').
st_sense(sensus(per_modum_inhaerentis_secundum_propriam_rationem_relationis), 'per modum inhaerentis, secundum propriam relationis rationem', 'by way of inherence, according to the proper nature of relation').
st_sense(sensus(per_modum_ad_aliud_se_habentis), 'per modum ad aliud se habentis', 'by way of being referred to another').
st_sense(sensus(quantum_ad_hoc_quod_non_diversificatur_substantia), 'quantum ad hoc solum, quod per huiusmodi relationes non diversificatur substantia', 'only in this, that the substance is not diversified by such relations').
st_sense(sensus(quantum_ad_omnia), 'quantum ad omnia', 'in all respects').
st_sense(sensus(de_principio_procedentis_in_diversitate_naturae), 'de principio eius quod procedit in diversitate naturae, ut creatura a Deo', 'of the principle of what proceeds in diversity of nature, as the creature from God').
st_sense(sensus(de_principio_procedentis_in_eadem_natura), 'de principio eius quod procedit in eadem natura', 'of the principle of what proceeds in the same nature').
st_sense(sensus(quae_consequuntur_solam_operationem_intellectus_in_rebus_intellectis), 'de relationibus quae consequuntur solam operationem intellectus in ipsis rebus intellectis', 'of the relations which follow only the operation of the intellect in the things understood').
st_sense(sensus(quae_sunt_inter_verbum_procedens_et_id_a_quo_procedit), 'de relationibus quae sunt inter verbum intellectualiter procedens et illud a quo procedit', 'of the relations between the word intellectually proceeding and that from which it proceeds').
st_sense(sensus(non_praedicatur_per_modum_substantiae_ut_existens_in_eo_de_quo_dicitur), 'non praedicatur secundum modum substantiae, ut existens in eo de quo dicitur', 'it is not predicated by way of substance, as existing in that of which it is said').
st_sense(sensus(secundum_esse_suum_non_est_idem_divinae_essentiae), 'secundum esse suum non est idem quod divina essentia', 'in its being it is not the same as the divine essence').
st_sense(sensus(considerata_nominum_ratione), 'considerata nominum ratione', 'considering the meaning of the names').
st_sense(sensus(quantum_ad_id_quod_significat_nomen_relativum), 'quantum ad id quod significat nomen relativum', 'as to what the relative name signifies').
st_sense(sensus(quasi_nihil_plus_contineatur_in_perfectione_divina), 'quasi in perfectione divina nihil plus contineatur quam quod significat nomen relativum', 'as if the divine perfection contained nothing more than what the relative name signifies').
st_sense(sensus(in_his_quae_sunt_idem_re_et_ratione), 'in his quae sunt idem re et ratione', 'in things that are the same in reality and in idea').
st_sense(sensus(in_his_quae_differunt_ratione_et_oppositos_respectus_important), 'in his quae differunt ratione, et in suis propriis rationibus important oppositos respectus', 'in things that differ in idea, and in their proper notions imply opposite relations').
st_sense(sensus(in_his_quae_non_important_in_suis_rationibus_oppositionem), 'in his quae non important in suis rationibus aliquam oppositionem, ut potentia et bonitas', 'in things which imply no opposition in their notions, as power and goodness').
st_sense(sensus(in_his_quae_important_oppositionem_relativam), 'in his quae important oppositionem relativam', 'in things which imply relative opposition').
st_sense(sensus(proprie_loquendo_ut_relatio_oriatur_ex_relatione), 'proprie loquendo, ut relatio oriatur vel procedat ex relatione', 'properly speaking, as if one relation arose or proceeded from another').
st_sense(sensus(ut_accipiuntur_per_oppositum_secundum_processionem_alicuius_ab_alio), 'ut relationes accipiuntur per oppositum secundum processionem alicuius ab alio', 'as relations are understood by opposition according to the procession of one from another').
st_sense(sensus(de_relatione_ad_verbum_ut_procedens_per_actionem_intelligibilem), 'de relatione ad verbum, quod intelligitur ut procedens per actionem intelligibilem', 'of the relation to the word, which is understood as proceeding by an intelligible action').
st_sense(sensus(de_relatione_ad_rem_intellectam_vel_volitam), 'de relatione intelligentis ad rem intellectam, vel volentis ad rem volitam', 'of the relation of the knower to the thing understood, or of the one willing to the thing willed').
st_sense(sensus(in_deo_qui_uno_actu_tantum_omnia_intelligit), 'in Deo, qui uno actu tantum omnia intelligit', 'in God, who understands all things by one act only').
st_sense(sensus(ut_deus_cognoscat_plures_relationes), 'ut Deus cognoscat plures relationes', 'in the sense that God knows many relations').
st_sense(sensus(ut_sint_plures_relationes_in_deo), 'ut sint plures relationes in Deo', 'in the sense that there are many relations in God').
st_sense(sensus(de_relatione_rationis_tantum), 'de relatione rationis tantum', 'of a relation of reason only').
st_sense(sensus(de_relatione_reali), 'de relatione reali', 'of a real relation').
st_sense(sensus(de_aliquo_absoluto_medio_inter_patrem_et_filium), 'de aliquo absoluto, si esset medium inter patrem et filium', 'of something absolute, if it were midway between Father and Son').
st_sense(sensus(de_ipsis_respectibus_patris_ad_filium_et_e_converso), 'de ipsis respectibus patris ad filium et e converso', 'of the very relations of the Father to the Son and conversely').

%   ---------------------------------------------------------------- I q.29

st_name(definitio_boetii, 'definitio personae quam Boetius assignat', 'the definition of person given by Boethius').
st_name(substantia_in_definitione_personae, 'substantia prout ponitur in definitione personae', 'substance as placed in the definition of person').
st_name(anima_separata, 'anima separata', 'the separated soul').
st_name(nomen_personae, 'hoc nomen persona', 'the name "person"').
st_name(nomen_hypostasis, 'hoc nomen hypostasis', 'the name "hypostasis"').
st_name(nomen_subsistentiae, 'hoc nomen subsistentia', 'the name "subsistence"').
st_name(nomen_essentiae, 'hoc nomen essentia', 'the name "essence"').
st_name(nomen_personae_in_divinis, 'hoc nomen persona in divinis', 'the name "person" in God').
st_noun(a_fitting_definition_of_person, 'conveniens definitio personae', f, 'fitting definition of person', a).
st_noun(a_singular, 'singulare', n, 'singular', a).
st_noun(a_person, 'persona', f, 'person', a).
st_noun(a_principle_of_motion_and_rest, 'principium motus et quietis', n, 'principle of motion and rest', a).
st_noun(an_individual_substance_of_a_rational_nature, 'rationalis naturae individua substantia', f, 'individual substance of a rational nature', an).
st_noun(a_name_pertaining_to_the_persons, 'nomen ad personas pertinens', n, 'word that refers to the persons', a).
st_adjective(definable, la('definibilis', 'definibilis', 'definibilis'), 'subject to definition', 'thing subject to definition').
st_adjective(taken_either_for_first_or_for_second_substance, la('aut pro substantia prima aut pro substantia secunda sumptus', 'aut pro substantia prima aut pro substantia secunda sumptus', 'aut pro substantia prima aut pro substantia secunda sumptus'), 'taken either for first substance or for second substance', 'thing taken either for first substance or for second substance').
st_adjective(making_the_definition_superfluous_or_false, la('definitionem superfluam vel falsam faciens', 'definitionem superfluam vel falsam faciens', 'definitionem superfluam vel falsam faciens'), 'such as to make the definition superfluous or false', 'thing that makes the definition superfluous or false').
st_adjective(containing_a_name_of_intention, la('nomen intentionis continens', 'nomen intentionis continens', 'nomen intentionis continens'), 'containing an intentional term', 'thing containing an intentional term').
st_adjective(signifying_the_singular_in_the_genus_of_substance_and_among_rational_substances, la('singulare in genere substantiae et in rationalibus substantiis significans', 'singulare in genere substantiae et in rationalibus substantiis significans', 'singulare in genere substantiae et in rationalibus substantiis significans'), 'a name signifying the singular in the genus of substance and in rational substances', 'name signifying the singular in the genus of substance and in rational substances').
st_adjective(signifying_a_subsistence_and_hypostasis_of_a_rational_nature, la('subsistentiam et hypostasim rationalis naturae significans', 'subsistentiam et hypostasim rationalis naturae significans', 'subsistentiam et hypostasim rationalis naturae significans'), 'a name signifying a subsistence and hypostasis of a rational nature', 'name signifying a subsistence and hypostasis of a rational nature').
st_adjective(the_same_in_signification_as_hypostasis, la('idem significans quod hypostasis', 'idem significans quod hypostasis', 'idem significans quod hypostasis'), 'the same in meaning as "hypostasis"', 'thing the same in meaning as "hypostasis"').
st_adjective(the_same_in_signification_as_subsistence, la('idem significans quod subsistentia', 'idem significans quod subsistentia', 'idem significans quod subsistentia'), 'the same in meaning as "subsistence"', 'thing the same in meaning as "subsistence"').
st_adjective(the_same_in_signification_as_essence, la('idem significans quod essentia', 'idem significans quod essentia', 'idem significans quod essentia'), 'the same in meaning as "essence"', 'thing the same in meaning as "essence"').
st_adjective(signifying_an_individual_substance_of_a_rational_nature, la('rationalis naturae individuam substantiam significans', 'rationalis naturae individuam substantiam significans', 'rationalis naturae individuam substantiam significans'), 'a name signifying the individual substance of the rational nature', 'name signifying the individual substance of the rational nature').
st_adjective(said_of_god_in_the_plural_as_three_persons, la('pluraliter de Deo dictus sicut tres personae', 'pluraliter de Deo dictus sicut tres personae', 'pluraliter de Deo dictus sicut tres personae'), 'said of God in the plural, as three persons are', 'thing said of God in the plural, as three persons are').
st_adjective(signifying_the_composite_of_matter_and_form, la('compositum ex materia et forma significans', 'compositum ex materia et forma significans', 'compositum ex materia et forma significans'), 'a name signifying a being composed of matter and form', 'name signifying a being composed of matter and form').
st_adjective(said_of_genera_and_species_as_subsisting, la('de generibus et speciebus ut subsistentibus dictus', 'de generibus et speciebus ut subsistentibus dictus', 'de generibus et speciebus ut subsistentibus dictus'), 'said of genera and species, as things that subsist', 'thing said of genera and species, as things that subsist').
st_adjective(said_of_genera_and_species_only_as_the_individuals_under_them_subsist, la('de generibus et speciebus dictus inquantum individuis sub eis competit subsistere', 'de generibus et speciebus dicta inquantum individuis sub eis competit subsistere', 'de generibus et speciebus dictum inquantum individuis sub eis competit subsistere'), 'said of genera and species only inasmuch as the individuals under them subsist', 'thing said of genera and species only inasmuch as the individuals under them subsist').
st_adjective(attributed_to_matter_as_the_principle_of_substanding, la('materiae attributus ut principio substandi', 'materiae attributa ut principio substandi', 'materiae attributum ut principio substandi'), 'attributed to matter as the principle of substanding', 'thing attributed to matter as the principle of substanding').
st_adjective(signifying_matter, la('materiam significans', 'materiam significans', 'materiam significans'), 'a name signifying matter', 'name signifying matter').
st_adjective(signifying_among_rational_substances_what_the_three_names_signify_in_all_substances, la('in genere rationalium substantiarum significans quod illa tria nomina in toto genere substantiarum', 'in genere rationalium substantiarum significans quod illa tria nomina in toto genere substantiarum', 'in genere rationalium substantiarum significans quod illa tria nomina in toto genere substantiarum'), 'a name signifying in the genus of rational substances what those three names signify in the whole genus of substances', 'name signifying in the genus of rational substances what those three names signify in the whole genus of substances').
st_adjective(signifying_a_subject_subsisting_in_the_genus_of_substance, la('subiectum subsistens in genere substantiae significans', 'subiectum subsistens in genere substantiae significans', 'subiectum subsistens in genere substantiae significans'), 'a name signifying a subject which subsists in the genus of substance', 'name signifying a subject which subsists in the genus of substance').
st_adjective(put_by_the_latins_for_hypostasis_lest_there_be_occasion_of_error, la('pro hypostasi translatus ne sit erroris occasio', 'pro hypostasi translatus ne sit erroris occasio', 'pro hypostasi translatus ne sit erroris occasio'), 'used for "hypostasis" to avoid any occasion of error', 'thing used for "hypostasis" to avoid any occasion of error').
st_adjective(fittingly_said_of_god, la('de Deo convenienter dictus', 'de Deo convenienter dictus', 'de Deo convenienter dictus'), 'fittingly applied to God', 'thing fittingly applied to God').
st_adjective(said_of_god_only_metaphorically, la('de Deo non nisi metaphorice dictus', 'de Deo non nisi metaphorice dictus', 'de Deo non nisi metaphorice dictus'), 'applied to God only metaphorically', 'thing applied to God only metaphorically').
st_adjective(expressed_in_holy_scripture, la('in sacra Scriptura expressus', 'in sacra Scriptura expressus', 'in sacra Scriptura expressus'), 'expressed in Holy Scripture', 'thing expressed in Holy Scripture').
st_adjective(taken_from_the_masks_of_comedies_and_tragedies, la('ex personis comoediarum et tragoediarum traductus', 'ex personis comoediarum et tragoediarum traductus', 'ex personis comoediarum et tragoediarum traductus'), 'taken from the persons who represented men in comedies and tragedies', 'thing taken from the persons who represented men in comedies and tragedies').
st_adjective(signifying_what_is_most_perfect_in_all_nature, la('id quod est perfectissimum in tota natura significans', 'id quod est perfectissimum in tota natura significans', 'id quod est perfectissimum in tota natura significans'), 'a name signifying what is most perfect in all nature', 'name signifying what is most perfect in all nature').
st_adjective(signifying_what_holy_scripture_asserts_of_god, la('id quod sacra Scriptura de Deo asserit significans', 'id quod sacra Scriptura de Deo asserit significans', 'id quod sacra Scriptura de Deo asserit significans'), 'a name signifying what Holy Scripture affirms of God', 'name signifying what Holy Scripture affirms of God').
st_adjective(signifying_relation, la('relationem significans', 'relationem significans', 'relationem significans'), 'a name signifying relation', 'name signifying relation').
st_adjective(said_of_itself_and_not_relatively, la('ad se et non ad alterum dictus', 'ad se et non ad alterum dictus', 'ad se et non ad alterum dictus'), 'said in regard to itself, and not in regard to another', 'thing said in regard to itself, and not in regard to another').
st_adjective(answering_the_question_what, la('quaerentibus quid respondens', 'quaerentibus quid respondens', 'quaerentibus quid respondens'), 'the answer to the question "what?"', 'thing that answers the question "what?"').
st_adjective(said_equivocally_of_god_and_of_men_and_angels, la('aequivoce de Deo et hominibus et Angelis dictus', 'aequivoce de Deo et hominibus et Angelis dictus', 'aequivoce de Deo et hominibus et Angelis dictus'), 'said equivocally of God, of men and of angels', 'thing said equivocally of God, of men and of angels').
st_adjective(not_said_equivocally_from_the_diverse_ratio_of_the_less_common, la('ex diversa ratione minus communium non aequivoce dictus', 'ex diversa ratione minus communium non aequivoce dictus', 'ex diversa ratione minus communium non aequivoce dictus'), 'not made equivocal by the different sense of the less common terms', 'thing not made equivocal by the different sense of the less common terms').
st_adjective(signifying_what_is_distinct_in_the_divine_nature, la('id quod est distinctum in natura divina significans', 'id quod est distinctum in natura divina significans', 'id quod est distinctum in natura divina significans'), 'a name signifying what is distinct in the divine nature', 'name signifying what is distinct in the divine nature').
st_sense(sensus(hoc_singulare_vel_illud), 'hoc singulare vel illud', 'this or that singular thing').
st_sense(sensus(id_quod_pertinet_ad_communem_rationem_singularitatis), 'id quod pertinet ad communem rationem singularitatis', 'what belongs to the general idea of singularity').
st_sense(sensus(ut_substantia_communiter_accepta_per_individua_trahatur_ad_primam), 'ut substantia accipiatur communiter, prout dividitur per primam et secundam, et per hoc quod additur individua, trahatur ad standum pro substantia prima', 'as substance is taken in a general sense, as divided into first and second, and by the addition of individual is restricted to first substance').
st_sense(sensus(ut_substantia_determinate_pro_prima_vel_secunda_accipiatur), 'ut substantia determinate pro prima vel pro secunda accipiatur', 'as if substance were taken determinately for first or for second substance').
st_sense(sensus(nomen_intentionis_ut_intentio_tantum), 'de nomine intentionis ut nomen intentionis tantum', 'of an intentional term used merely as such').
st_sense(sensus(nomen_intentionis_acceptum_pro_nomine_rei_non_posito), 'de nomine intentionis accepto pro nomine rei quod non est positum', 'of an intentional term used for the name of a thing that has not been named').
st_sense(sensus(natura_ut_principium_intrinsecum_motus), 'de natura ut principium intrinsecum motus, ut in II Physic.', 'of nature as the intrinsic principle of motion, as in Phys. ii').
st_sense(sensus(natura_ut_essentia_quam_significat_definitio), 'de natura ut essentia uniuscuiusque rei, quam significat eius definitio', 'of nature as the essence of each thing, which its definition signifies').
st_sense(sensus(ut_aliquid_individuum_separatum), 'ut aliquid individuum separatum', 'as something individual and separated').
st_sense(sensus(ut_substantia_individua_quae_est_hypostasis_vel_substantia_prima), 'ut substantia individua quae est hypostasis vel substantia prima', 'as the individual substance which is a hypostasis or first substance').
st_sense(sensus(ex_usu_loquendi_ratione_excellentiae), 'ex usu loquendi, ratione suae excellentiae', 'by usage, by reason of its excellence').
st_sense(sensus(ex_propria_significatione_nominis), 'ex propria significatione nominis', 'by the proper signification of the word').
st_sense(sensus(compositum_ex_materia_et_forma_communi_prout_principia_speciei), 'de composito ex materia et forma communi, prout sunt principia speciei', 'of the composite of common matter and form, as principles of the species').
st_sense(sensus(compositum_ex_hac_materia_et_hac_forma), 'de composito ex hac materia et ex hac forma', 'of the composite of this matter and this form').
st_sense(sensus(inquantum_individuis_sub_generibus_et_speciebus_competit_subsistere), 'inquantum individuis sub generibus et speciebus comprehensis competit subsistere', 'inasmuch as it belongs to individuals comprised under genera and species to subsist').
st_sense(sensus(quod_ipsa_genera_et_species_subsistant), 'quod ipsa genera et species subsistant', 'that genera and species themselves subsist').
st_sense(sensus(ut_materia_est_principium_substandi), 'ut materia est principium substandi', 'as matter is the principle of substanding').
st_sense(sensus(ut_ipsa_materia_sit_hypostasis), 'ut ipsa materia sit hypostasis', 'as if matter itself were a hypostasis').
st_sense(sensus(de_eo_quod_scriptura_non_tradit_nec_voce_nec_sensu), 'de eo quod sacra Scriptura nec secundum vocem nec secundum sensum tradit', 'of what Scripture gives neither in word nor in sense').
st_sense(sensus(de_nomine_cuius_significatum_in_scriptura_asseritur_de_deo), 'de nomine cuius significatum multipliciter in sacra Scriptura asseritur de Deo', 'of a word whose meaning is affirmed of God in many places of Scripture').
st_sense(sensus(quantum_ad_id_a_quo_impositum_est_nomen), 'quantum ad id a quo impositum est nomen', 'as regards that from which the name was imposed').
st_sense(sensus(quantum_ad_id_ad_quod_significandum_imponitur), 'quantum ad id ad quod significandum imponitur', 'as regards what it was imposed to signify').
st_sense(sensus(quantum_ad_id_a_quo_est_impositum_ut_substet_accidentibus), 'quantum ad id a quo est impositum nomen, ut substet accidentibus', 'as regards that from which the name was imposed, as standing under accidents').
st_sense(sensus(quantum_ad_id_quod_impositum_est_ad_significandum_rem_subsistentem), 'quantum ad id quod est impositum ad significandum rem subsistentem', 'as regards what it was imposed to signify, a subsisting thing').
st_sense(sensus(ratio_ut_discursus_individuum_per_materiam_substantia_ut_substans_accidentibus), 'secundum quod ratio importat discursum, individuum principium individuationis materiam, et substantia substare accidentibus', 'as reason implies discourse, individual has matter for its principle, and substance means standing under accidents').
st_sense(sensus(ratio_ut_intellectualis_natura_individuum_ut_incommunicabile_substantia_ut_per_se_existens), 'secundum quod ratio importat communiter intellectualem naturam, individuum incommunicabilitatem, et substantia existere per se', 'as reason means intellectual nature in general, individual means incommunicability, and substance means existing by itself').
st_sense(sensus(de_relatione_significata_per_modum_relationis), 'de relatione significata per modum relationis', 'of relation signified by way of relation').
st_sense(sensus(de_relatione_significata_per_modum_substantiae_quae_est_hypostasis), 'de relatione significata per modum substantiae quae est hypostasis', 'of relation signified by way of substance, which is a hypostasis').
st_sense(sensus(cum_quid_quaerit_de_natura_quam_significat_definitio), 'cum quid quaerit de natura quam significat definitio', 'when "what" asks of the nature which the definition signifies').
st_sense(sensus(cum_quid_quaerit_suppositum), 'cum quid quaerit suppositum', 'when "what" asks of the suppositum').
st_sense(sensus(de_substantia_individua_ut_absolutum_in_creaturis), 'de substantia individua ut aliquid absolutum, sicut in creaturis', 'of individual substance as something absolute, as in creatures').
st_sense(sensus(de_substantia_individua_idest_distincta_vel_incommunicabili_in_divinis), 'de substantia individua, idest distincta vel incommunicabili, in cuius intellectu in divinis intelligitur relatio', 'of individual substance, that is, distinct or incommunicable, in the understanding of which relation is understood in God').

%   ---------------------------------------------------------------- I q.30

st_name(spiratio_communis, 'communis spiratio', 'common spiration').
st_noun(a_numeral_term_said_of_creatures, 'terminus numeralis de creaturis dictus', m, 'numeral term said of creatures', a).
st_noun(a_numeral_term_said_of_god, 'terminus numeralis in divinis', m, 'numeral term said of God', a).
st_noun(a_personal_property, 'proprietas personalis', f, 'personal property', a).
st_noun(a_plurality_of_relations, 'pluralitas relationum', f, 'plurality of relations', a).
st_noun(a_procession_by_way_of_nature, 'processio per modum naturae', f, 'procession by way of nature', a).
st_adjective(having_several_persons, la('plures personas habens', 'plures personas habens', 'plures personas habens'), 'such that there are several persons in Him', 'one in whom there are several persons').
st_adjective(having_several_substances, la('plures substantias habens', 'plures substantias habens', 'plures substantias habens'), 'such that there are several substances in Him', 'one in whom there are several substances').
st_adjective(having_number, la('numerum habens', 'numerum habens', 'numerum habens'), 'such that there is number in Him', 'one in whom there is number').
st_adjective(having_whole_and_part, la('totum et partem habens', 'totum et partem habens', 'totum et partem habens'), 'such that there is whole and part in Him', 'one in whom there is whole and part').
st_adjective(having_several_things_subsisting_in_the_divine_nature, la('plures res subsistentes in divina natura habens', 'plures res subsistentes in divina natura habens', 'plures res subsistentes in divina natura habens'), 'such that there are several things subsisting in the divine nature in Him', 'one in whom there are several things subsisting in the divine nature').
st_adjective(having_more_than_three_persons, la('plures personas quam tres habens', 'plures personas quam tres habens', 'plures personas quam tres habens'), 'such that there are more than three persons in Him', 'one in whom there are more than three persons').
st_adjective(having_only_three_persons, la('tres tantum personas habens', 'tres tantum personas habens', 'tres tantum personas habens'), 'such that there are only three persons in Him', 'one in whom there are only three persons').
st_adjective(having_four_real_relations, la('quatuor relationes reales habens', 'quatuor relationes reales habens', 'quatuor relationes reales habens'), 'such that there are four real relations in Him', 'one in whom there are four real relations').
st_adjective(having_a_person_proceeding_by_way_of_will_besides_one_by_way_of_nature, la('personam per modum voluntatis procedentem praeter eam quae per modum naturae habens', 'personam per modum voluntatis procedentem praeter eam quae per modum naturae habens', 'personam per modum voluntatis procedentem praeter eam quae per modum naturae habens'), 'such that there is in Him a person proceeding by way of the will besides one proceeding by way of nature', 'one in whom there is a person proceeding by way of the will besides one proceeding by way of nature').
st_adjective(having_a_person_proceeding_by_way_of_intellect_besides_one_by_way_of_nature, la('personam per modum intellectus procedentem praeter eam quae per modum naturae habens', 'personam per modum intellectus procedentem praeter eam quae per modum naturae habens', 'personam per modum intellectus procedentem praeter eam quae per modum naturae habens'), 'such that there is in Him a person proceeding by way of the intellect besides one proceeding by way of nature', 'one in whom there is a person proceeding by way of the intellect besides one proceeding by way of nature').
st_adjective(having_persons_proceeding_in_infinite_modes, la('personas infinitis modis procedentes habens', 'personas infinitis modis procedentes habens', 'personas infinitis modis procedentes habens'), 'such that there are in Him persons proceeding in an infinite number of ways', 'one in whom there are persons proceeding in an infinite number of ways').
st_adjective(having_persons_that_are_measured, la('personas mensuratas habens', 'personas mensuratas habens', 'personas mensuratas habens'), 'such that the persons in Him are measured', 'one in whom there are measured persons').
st_adjective(having_persons_only_as_relative_opposition_distinguishes_them, la('personas non nisi secundum oppositionem relativam distinctas habens', 'personas non nisi secundum oppositionem relativam distinctas habens', 'personas non nisi secundum oppositionem relativam distinctas habens'), 'such that there are persons in Him only as relative opposition distinguishes them', 'one in whom there are persons only as relative opposition distinguishes them').
st_adjective(exceeding_every_creature_infinitely, la('in infinitum omnem creaturam excedens', 'in infinitum omnem creaturam excedens', 'in infinitum omnem creaturam excedens'), 'such as to excel every creature infinitely', 'one that excels every creature infinitely').
st_adjective(having_in_reality_only_one_operation_which_is_his_essence, la('secundum rem non nisi unam operationem habens quae est sua essentia', 'secundum rem non nisi unam operationem habens quae est sua essentia', 'secundum rem non nisi unam operationem habens quae est sua essentia'), 'such that there is in Him in reality only one operation, His essence', 'one in whom there is in reality only one operation, His essence').
st_adjective(having_infinite_goodness, la('infinitam bonitatem habens', 'infinitam bonitatem habens', 'infinitam bonitatem habens'), 'possessed of infinite goodness', 'one possessed of infinite goodness').
st_adjective(producing_a_divine_person, la('divinam personam producens', 'divinam personam producens', 'divinam personam producens'), 'such as to produce a divine person', 'one that produces a divine person').
st_adjective(making_a_distinction_of_persons, la('distinctionem personarum faciens', 'distinctionem personarum faciens', 'distinctionem personarum faciens'), 'such as to make a distinction of persons', 'thing that makes a distinction of persons').
st_adjective(signifying_the_suppositum_and_not_the_essence, la('suppositum et non essentiam significans', 'suppositum et non essentiam significans', 'suppositum et non essentiam significans'), 'a name signifying the suppositum, and not the essence', 'name signifying the suppositum, and not the essence').
st_adjective(adding_something_positive_to_what_it_is_said_of, la('aliquid ponens supra ea de quibus dicitur', 'aliquid ponens supra ea de quibus dicitur', 'aliquid ponens supra ea de quibus dicitur'), 'such as to posit something beyond what it is said of', 'term that posits something beyond what it is said of').
st_adjective(signifying_the_things_of_which_it_is_said, la('illa de quibus dicitur significans', 'illa de quibus dicitur significans', 'illa de quibus dicitur significans'), 'such as to signify the things of which it is said', 'term that signifies the things of which it is said').
st_adjective(signifying_the_divine_essence, la('divinam essentiam significans', 'divinam essentiam significans', 'divinam essentiam significans'), 'such as to signify the divine essence', 'term that signifies the divine essence').
st_adjective(removing_unity_by_plurality_and_plurality_by_unity, la('per pluralitatem unitatem et per unitatem pluralitatem removens', 'per pluralitatem unitatem et per unitatem pluralitatem removens', 'per pluralitatem unitatem et per unitatem pluralitatem removens'), 'such as to remove unity by plurality and plurality by unity', 'term that removes unity by plurality and plurality by unity').
st_adjective(taken_from_transcendental_multitude, la('a multitudine transcendente sumptus', 'a multitudine transcendente sumptus', 'a multitudine transcendente sumptus'), 'taken from multitude as a transcendental', 'term taken from multitude as a transcendental').
st_adjective(removing_division_and_not_unity_or_multitude, la('divisionem et non unitatem vel multitudinem removens', 'divisionem et non unitatem vel multitudinem removens', 'divisionem et non unitatem vel multitudinem removens'), 'such as to remove division, and not unity or multitude', 'term that removes division, and not unity or multitude').
st_adjective(common_to_the_three_persons, la('tribus personis communis', 'tribus personis communis', 'tribus personis communis'), 'common to the three persons', 'thing common to the three persons').
st_adjective(signifying_the_essence_directly, la('essentiam in recto significans', 'essentiam in recto significans', 'essentiam in recto significans'), 'a name signifying the essence directly', 'name signifying the essence directly').
st_adjective(signifying_something_incommunicable, la('aliquid incommunicabile significans', 'aliquid incommunicabile significans', 'aliquid incommunicabile significans'), 'a name signifying something incommunicable', 'name signifying something incommunicable').
st_adjective(common_either_in_reality_or_as_a_universal, la('aut secundum rem aut ut universale communis', 'aut secundum rem aut ut universale communis', 'aut secundum rem aut ut universale communis'), 'common either really or as a universal', 'thing common either really or as a universal').
st_adjective(signifying_a_thing_subsisting_in_a_nature_distinct_from_others, la('rem subsistentem in natura distinctam ab aliis significans', 'rem subsistentem in natura distinctam ab aliis significans', 'rem subsistentem in natura distinctam ab aliis significans'), 'a name signifying a reality subsisting in a nature, distinct from the others', 'name signifying a reality subsisting in a nature, distinct from the others').
st_sense(sensus(de_substantia_ut_significat_suppositum), 'de substantia secundum quod significat suppositum', 'of substance as it signifies the suppositum').
st_sense(sensus(de_substantia_ut_significat_essentiam), 'de substantia secundum quod significat essentiam', 'of substance as it signifies the essence').
st_sense(sensus(de_proprietatibus_quae_non_et_subsistunt_et_realiter_distinguuntur), 'de proprietatibus quae non simul et subsistunt et realiter distinguuntur', 'of properties which do not both subsist and really differ').
st_sense(sensus(de_proprietatibus_relativis_in_deo_quae_et_subsistunt_et_realiter_distinguuntur), 'de proprietatibus relativis in Deo, quae et subsistunt et realiter ab invicem distinguuntur', 'of the relative properties in God, which both subsist and are really distinct from each other').
st_sense(sensus(de_pluralitate_absolute_dictorum), 'de pluralitate absolute dictorum', 'of plurality of things said absolutely').
st_sense(sensus(de_pluralitate_relationum), 'de pluralitate relationum', 'of plurality of relations').
st_sense(sensus(de_numero_absoluto_vel_in_rebus_creatis_numeratis), 'de numero absoluto, vel de numero in rebus creatis numeratis', 'of number taken absolutely, or of number in created things numbered').
st_sense(sensus(de_numero_personarum_in_deo), 'de numero personarum in Deo, ubi tantus est pater quanta tota Trinitas', 'of the number of persons in God, where the Father is as great as the whole Trinity').
st_sense(sensus(si_omnis_relatio_esset_proprietas_personalis), 'si omnis relatio esset proprietas personalis', 'if every relation were a personal property').
st_sense(sensus(cum_spiratio_conveniat_et_patri_et_filio), 'cum spiratio conveniat et patri et filio', 'since spiration belongs to both the Father and the Son').
st_sense(sensus(de_numero_simplici_in_acceptione_intellectus), 'de numero simplici, qui est tantum in acceptione intellectus', 'of simple number, which exists only in the mind').
st_sense(sensus(de_numero_rerum_in_divinis_personis), 'de numero rerum in divinis personis', 'of the number of real things in the divine persons').
st_sense(sensus(ut_unum_stet_pro_substantia_vel_relatione_cui_adiungitur), 'ut unum stet pro substantia vel pro relatione, secundum quod competit his quibus adiungitur', 'as one stands for substance or for relation, according as befits what it is joined to').
st_sense(sensus(ut_unum_ex_propria_significatione_addat_aliquid_supra_essentiam), 'ut unum ex propria significatione addat aliquid positivum supra essentiam', 'as if one added by its proper meaning something positive to the essence').
st_sense(sensus(de_multitudine_quae_est_species_quantitatis), 'de multitudine quae est species quantitatis', 'of multitude which is a species of quantity').
st_sense(sensus(de_multitudine_transcendente), 'de multitudine transcendente', 'of transcendental multitude').
st_sense(sensus(de_communitate_rei), 'de communitate rei', 'of a community of reality').
st_sense(sensus(de_communitate_rationis), 'de communitate rationis', 'of a community of idea').
st_sense(sensus(de_ipsa_persona_quae_est_incommunicabilis), 'de ipsa persona, quae est incommunicabilis', 'of the person itself, which is incommunicable').
st_sense(sensus(de_modo_existendi_incommunicabiliter_qui_pluribus_communis_esse_potest), 'de ipso modo existendi incommunicabiliter, qui pluribus communis esse potest', 'of the very mode of existing incommunicably, which can be common to many').
st_sense(sensus(si_communitas_rationis_esset_semper_generis_vel_speciei), 'si communitas rationis esset semper communitas generis vel speciei', 'if a community of idea were always that of genus or species').
st_sense(sensus(cum_communitas_rationis_sit_ut_individui_vagi), 'cum communitas rationis sit ut individui vagi', 'since the community of idea is that of a vague individual').

%   ---------------------------------------------------------------- I q.31

st_name(nomen_trinitatis, 'hoc nomen Trinitas', 'the name "Trinity"').
st_name(filius, 'Filius', 'the Son').
st_name(dictio_solus, 'haec dictio solus', 'the word "alone"').
st_name(consociatio_angelorum_et_animarum, 'consociatio Angelorum et animarum', 'the companionship of angels and of souls').
st_name(locutio_te_solum_deum_verum, 'haec locutio: te solum Deum verum', 'the saying "Thee, the only true God"').
st_name(locutio_nemo_novit_filium_nisi_pater, 'haec locutio: nemo novit filium nisi pater', 'the saying "no one knows the Son but the Father"').
st_name(cantus_tu_solus_altissimus, 'cantus Ecclesiae: tu solus altissimus, Iesu Christe', 'the Church''s chant "Thou alone art Most High, O Jesus Christ"').
st_noun(a_name_signifying_substance_or_relation, 'nomen significans substantiam vel relationem', n, 'name signifying substance or relation', a).
st_noun(a_collective_name, 'nomen collectivum', n, 'collective term', a).
st_noun(a_proportion_of_inequality, 'proportio inaequalitatis', f, 'proportion of inequality', a).
st_noun(the_determinate_number_of_the_divine_persons, 'determinatus numerus personarum divinarum', m, 'determinate number of the divine persons', the).
st_noun(another_suppositum_of_the_divine_nature_than_the_father, 'aliud suppositum divinae naturae quam pater', n, 'suppositum of the divine nature other than the Father', a).
st_noun(an_exclusive_word, 'dictio exclusiva', f, 'exclusive term', an).
st_noun(an_exclusive_word_joined_to_a_personal_term_with_a_common_predicate, 'dictio exclusiva termino personali adiuncta cum praedicato communi', f, 'exclusive term joined to a personal term with a common predicate', an).
st_adjective(having_triplicity, la('triplicitatem habens', 'triplicitatem habens', 'triplicitatem habens'), 'such that there is triplicity in Him', 'one in whom there is triplicity').
st_adjective(in_the_unity_of_the_divine_essence, la('in unitate essentiae divinae existens', 'in unitate essentiae divinae existens', 'in unitate essentiae divinae existens'), 'in the unity of the divine essence', 'thing in the unity of the divine essence').
st_adjective(having_three_essential_unities, la('tres essentiales unitates habens', 'tres essentiales unitates habens', 'tres essentiales unitates habens'), 'such that there are three essential unities in Him', 'one in whom there are three essential unities').
st_adjective(trine, la('trinus', 'trinus', 'trinus'), 'trine', 'thing that is trine').
st_adjective(signifying_determinately_what_plurality_signifies_indeterminately, la('determinate significans quod pluralitas indeterminate', 'determinate significans quod pluralitas indeterminate', 'determinate significans quod pluralitas indeterminate'), 'a name signifying determinately what plurality signifies indeterminately', 'name signifying determinately what plurality signifies indeterminately').
st_adjective(in_the_unity_of_nature_as_supposita_in_their_nature, la('in unitate naturae sicut supposita in natura sua', 'in unitate naturae sicut supposita in natura sua', 'in unitate naturae sicut supposita in natura sua'), 'in the unity of nature, as supposita are in their nature', 'thing in the unity of nature, as supposita are in their nature').
st_adjective(implying_a_distinction_in_the_supposita_of_that_of_which_it_is_said, la('distinctionem in suppositis illius de quo dicitur importans', 'distinctionem in suppositis illius de quo dicitur importans', 'distinctionem in suppositis illius de quo dicitur importans'), 'such as to imply a distinction in the supposita of that of which it is said', 'term that implies a distinction in the supposita of that of which it is said').
st_adjective(other_than_the_father, la('alius a patre', 'alius a patre', 'alius a patre'), 'other than the Father', 'one other than the Father').
st_adjective(alien_to_the_father, la('alienus a patre', 'alienus a patre', 'alienus a patre'), 'alien from the Father', 'one alien from the Father').
st_adjective(diverse_from_the_father, la('diversus a patre', 'diversus a patre', 'diversus a patre'), 'diverse from the Father', 'one diverse from the Father').
st_adjective(different_from_the_father, la('differens a patre', 'differens a patre', 'differens a patre'), 'different from the Father', 'one different from the Father').
st_adjective(another_thing_than_the_father, la('aliud a patre', 'aliud a patre', 'aliud a patre'), 'something else than the Father', 'thing other than the Father').
st_adjective(like_the_father, la('similis patri', 'similis patri', 'similis patri'), 'like the Father', 'one like the Father').
st_adjective(able_to_be_joined_to_an_essential_term_in_god, la('termino essentiali in divinis addi potens', 'termino essentiali in divinis addi potens', 'termino essentiali in divinis addi potens'), 'such as can be joined to an essential term in God', 'term that can be joined to an essential term in God').
st_adjective(signifying_that_which_is_not_with_another, la('eum qui cum alio non est significans', 'eum qui cum alio non est significans', 'eum qui cum alio non est significans'), 'a word signifying one who is not with another', 'word signifying one who is not with another').
st_adjective(predicable_with_that_term_of_each_person, la('cum illo termino de qualibet persona praedicabilis', 'cum illo termino de qualibet persona praedicabilis', 'cum illo termino de qualibet persona praedicabilis'), 'predicable with that term of every person', 'term predicable with that term of every person').
st_adjective(joined_with_respect_to_a_personal_or_an_essential_predicate, la('respectu praedicati personalis vel essentialis adiunctus', 'respectu praedicati personalis vel essentialis adiunctus', 'respectu praedicati personalis vel essentialis adiunctus'), 'joined as regards either a personal or an essential predicate', 'term joined as regards either a personal or an essential predicate').
st_adjective(excluding_every_other_suppositum_from_fellowship_in_the_predicate, la('omne aliud suppositum a consortio praedicati excludens', 'omne aliud suppositum a consortio praedicati excludens', 'omne aliud suppositum a consortio praedicati excludens'), 'such as to exclude every other suppositum from the predicate', 'term that excludes every other suppositum from the predicate').
st_adjective(excluding_solitude_from_god, la('solitudinem a divinis excludens', 'solitudinem a divinis excludens', 'solitudinem a divinis excludens'), 'such as to take away solitude from God', 'thing that takes away solitude from God').
st_adjective(making_a_true_proposition_in_its_proper_sense, la('propositionem secundum proprium sensum veram faciens', 'propositionem secundum proprium sensum veram faciens', 'propositionem secundum proprium sensum veram faciens'), 'such as to make a proposition true in its proper sense', 'term that makes a proposition true in its proper sense').
st_adjective(said_to_the_father, la('ad patrem dictus', 'ad patrem dicta', 'ad patrem dictum'), 'addressed to the Father', 'saying addressed to the Father').
st_adjective(meaning_that_the_father_alone_knows_the_son, la('significans quod solus pater novit filium', 'significans quod solus pater novit filium', 'significans quod solus pater novit filium'), 'a saying meaning that the Father alone knows the Son', 'saying meaning that the Father alone knows the Son').
st_adjective(excluding_only_another_thing_and_not_another_person, la('tantum aliud et non alium excludens', 'tantum aliud et non alium excludens', 'tantum aliud et non alium excludens'), 'a saying that excludes only other things, not another person', 'saying that excludes only other things, not another person').
st_adjective(one_in_essence_with_the_father, la('unus essentia cum patre', 'una essentia cum patre', 'unum essentia cum patre'), 'one in essence with the Father', 'one who is one in essence with the Father').
st_adjective(excluding_what_is_in_the_understanding_of_its_term, la('id quod est de intellectu termini cui adiungitur excludens', 'id quod est de intellectu termini cui adiungitur excludens', 'id quod est de intellectu termini cui adiungitur excludens'), 'such as to exclude what enters into the concept of the term to which it is joined', 'term that excludes what enters into the concept of the term to which it is joined').
st_adjective(sung_by_the_church, la('ab Ecclesia cantatus', 'ab Ecclesia cantatus', 'ab Ecclesia cantatus'), 'sung by the Church', 'thing sung by the Church').
st_adjective(excluding_another_person_from_the_predicate_in_its_proper_sense, la('secundum proprium sensum alium a consortio praedicati excludens', 'secundum proprium sensum alium a consortio praedicati excludens', 'secundum proprium sensum alium a consortio praedicati excludens'), 'such as to exclude, in its proper sense, another person from the predicate', 'term that excludes, in its proper sense, another person from the predicate').
st_adjective(meaning_alone_most_high_with_the_holy_ghost_in_the_glory_of_the_father, la('significans solum altissimum cum spiritu sancto in gloria Dei patris', 'significans solum altissimum cum spiritu sancto in gloria Dei patris', 'significans solum altissimum cum spiritu sancto in gloria Dei patris'), 'a saying meaning "alone Most High with the Holy Ghost, in the glory of God the Father"', 'saying meaning "alone Most High with the Holy Ghost, in the glory of God the Father"').
st_sense(sensus(quod_non_significet_ipsam_essentiam_neque_ipsas_relationes), 'quod non significet ipsam essentiam, neque ipsas relationes personarum', 'in that it signifies neither the essence itself nor the relations themselves of the persons').
st_sense(sensus(quod_non_significet_numerum_personarum_ad_invicem_relatarum_unius_essentiae), 'quod non significet numerum personarum unius essentiae ad invicem relatarum', 'as if it did not signify the number of the persons of one essence related to one another').
st_sense(sensus(quantum_ad_pluralitatem_suppositorum), 'quantum ad pluralitatem suppositorum', 'as regards the plurality of supposita').
st_sense(sensus(quantum_ad_unitatem_ordinis_tantum), 'quantum ad unitatem ordinis tantum', 'as regards a unity of order only').
st_sense(sensus(si_trinitas_esset_proportio_inaequalitatis), 'si Trinitas significaret proportionem inaequalitatis, ut triplicitas', 'if Trinity signified a proportion of inequality, as triplicity does').
st_sense(sensus(cum_trinitas_significet_numerum_ternarium_absolute), 'cum Trinitas absolute dicatur, significans numerum ternarium personarum', 'since Trinity is said absolutely, signifying the threefold number of persons').
st_sense(sensus(si_numerus_poneretur_in_unitate_essentiae_quasi_ter_una), 'si numerus poneretur in unitate essentiae, quasi sit ter una', 'if number were placed in the unity of the essence, as if it were three times one').
st_sense(sensus(cum_personae_numeratae_ponantur_in_unitate_naturae), 'cum personae numeratae ponantur in unitate naturae', 'since the persons numbered are placed in the unity of nature').
st_sense(sensus(in_nominibus_quae_non_important_distinctionem_suppositorum), 'in nominibus quae non important distinctionem in suppositis', 'in names that imply no distinction in the supposita').
st_sense(sensus(in_nomine_trinum_quod_importat_distinctionem_suppositorum), 'in nomine trinum, quod importat distinctionem in suppositis illius de quo dicitur', 'in the name trine, which implies a distinction in the supposita of that of which it is said').
st_sense(sensus(de_distinctione_substantiae_quae_est_hypostasis_vel_persona), 'de distinctione substantiae quae est hypostasis vel persona', 'of distinction of substance as hypostasis or person').
st_sense(sensus(de_distinctione_substantiae_quae_est_essentia), 'de distinctione substantiae quae est essentia', 'of distinction of substance as essence').
st_sense(sensus(si_differentia_sumatur_pro_distinctione), 'si differentia sumatur pro distinctione', 'if difference is taken for distinction').
st_sense(sensus(cum_differentia_importet_distinctionem_formae), 'cum differentia importet distinctionem formae', 'as difference implies distinction of form').
st_sense(sensus(de_his_quae_ponuntur_ex_parte_praedicati_formaliter), 'de his quae ponuntur ex parte praedicati, quod sumitur formaliter', 'of what is placed on the side of the predicate, taken formally').
st_sense(sensus(de_dictione_solus_quae_respicit_suppositum), 'de dictione solus, quae respicit suppositum, excludens aliud suppositum', 'of the word alone, which regards the suppositum, excluding another suppositum').
st_sense(sensus(si_pater_praedicet_relationem_tantum_et_fiat_descensus_sub_termino), 'si ly pater praedicet relationem tantum, vel fiat descensus sub termino exclusivo', 'if "Father" predicates the relation only, or a descent is made under the exclusive term').
st_sense(sensus(si_pater_praedicet_personam_et_dictio_exclusiva_immobilitet_terminum), 'si ly pater praedicet personam patris, et dictio exclusiva immobilitet terminum cui adiungitur', 'if "Father" predicates the person of the Father, and the exclusive term immobilizes the term to which it is joined').
st_sense(sensus(ut_solus_excludat_tantum_aliud_propter_unitatem_essentiae), 'ut ly solus excludat tantum aliud, propter essentiae unitatem', 'as "alone" excludes only other things, by the unity of essence').
st_sense(sensus(ut_solus_excludat_alias_personas), 'ut ly solus excludat alias personas', 'as if "alone" excluded the other persons').
st_sense(sensus(ut_non_excludatur_filius_vel_spiritus_sanctus_propter_unitatem_essentiae), 'ut non excludatur filius vel spiritus sanctus, propter essentiae unitatem', 'as the Son and the Holy Ghost are not excluded, by the unity of essence').
st_sense(sensus(ut_excludantur_filius_et_spiritus_sanctus), 'ut excludantur filius et spiritus sanctus', 'as if the Son and the Holy Ghost were excluded').
st_sense(sensus(de_his_quae_non_differunt_secundum_suppositum_ut_pars_et_universale), 'de his quae non differunt secundum suppositum, ut pars et universale', 'of what does not differ in suppositum, as the part and the universal').
st_sense(sensus(de_his_quae_differunt_supposito_ut_filius_a_patre), 'de his quae differunt supposito, ut filius a patre', 'of what differs in suppositum, as the Son from the Father').
st_sense(sensus(si_diceretur_absolute_solum_filium_esse_altissimum), 'si diceretur absolute solum filium esse altissimum', 'if it were said absolutely that the Son alone is Most High').
st_sense(sensus(cum_dicatur_solus_altissimus_cum_spiritu_sancto_in_gloria_patris), 'cum dicatur solus altissimus cum spiritu sancto, in gloria Dei patris', 'as it is said that He alone is Most High with the Holy Ghost, in the glory of God the Father').

%   ---------------------------------------------------------------- I q.32

st_name(traditio_divina_de_trinitate, 'traditio divina de cognitione Trinitatis', 'the divine teaching on the Trinity').
st_name(notiones, 'notiones in divinis', 'the doctrine of notions in God').
st_name(innascibilitas, 'innascibilitas', 'innascibility').
st_name(persona_patris, 'persona patris', 'the person of the Father').
st_name(procedere_a_patre, 'procedere a patre', 'proceeding from the Father').
st_noun(a_divine_person, 'persona divina', f, 'divine person', a).
st_noun(a_notion_that_is_a_relation_only_by_reduction, 'notio quae non est relatio nisi per reductionem', f, 'notion that is not a relation except by reduction', a).
st_noun(abstract_names_by_which_the_persons_are_said_to_be_distinguished, 'nomen abstractum quo personae distingui dicuntur', n, 'abstract term whereby we may answer that the persons are distinguished', an).
st_noun(the_matter_of_an_article_of_faith, 'materia articuli fidei', f, 'matter of an article of faith', the).
st_adjective(known_to_the_philosophers, la('philosophis notus', 'philosophis notus', 'philosophis notus'), 'known to the philosophers', 'thing known to the philosophers').
st_adjective(shown_by_arguments_from_the_divine_goodness_and_the_mind, la('rationibus ex bonitate divina et ex mente nostra ostensus', 'rationibus ex bonitate divina et ex mente nostra ostensus', 'rationibus ex bonitate divina et ex mente nostra ostensus'), 'shown by arguments from the divine goodness and from our mind', 'thing shown by arguments from the divine goodness and from our mind').
st_adjective(distinguished_by_the_origin_of_generation_and_procession, la('per originem generationis et processionis distinctus', 'per originem generationis et processionis distinctus', 'per originem generationis et processionis distinctus'), 'distinguished by origin of generation and procession', 'thing distinguished by origin of generation and procession').
st_adjective(pertaining_to_the_distinction_of_persons, la('ad distinctionem personarum pertinens', 'ad distinctionem personarum pertinens', 'ad distinctionem personarum pertinens'), 'belonging to the distinction of the persons', 'thing belonging to the distinction of the persons').
st_adjective(necessary_for_right_thinking_about_creation_and_salvation, la('necessaria ad recte sentiendum de creatione et de salute', 'necessaria ad recte sentiendum de creatione et de salute', 'necessaria ad recte sentiendum de creatione et de salute'), 'necessary for thinking rightly of creation and of salvation', 'thing necessary for thinking rightly of creation and of salvation').
st_adjective(to_be_posited_in_god, la('in divinis ponendus', 'in divinis ponendus', 'in divinis ponendus'), 'to be admitted in speaking of God', 'thing to be admitted in speaking of God').
st_adjective(mentioned_in_holy_scripture, la('in sacra Scriptura memoratus', 'in sacra Scriptura memoratus', 'in sacra Scriptura memoratus'), 'mentioned in Holy Scripture', 'thing mentioned in Holy Scripture').
st_adjective(pertaining_to_the_unity_of_essence_or_to_the_trinity_of_persons, la('ad unitatem essentiae vel ad Trinitatem personarum pertinens', 'ad unitatem essentiae vel ad Trinitatem personarum pertinens', 'ad unitatem essentiae vel ad Trinitatem personarum pertinens'), 'belonging to the unity of the essence or to the trinity of the persons', 'thing belonging to the unity of the essence or to the trinity of the persons').
st_adjective(most_simple, la('simplicissimus', 'simplicissimus', 'simplicissimus'), 'supremely simple', 'thing supremely simple').
st_adjective(known_by_abstract_principles_of_knowing, la('per abstracta principia cognoscendi cognitus', 'per abstracta principia cognoscendi cognitus', 'per abstracta principia cognoscendi cognitus'), 'known by abstract principles of knowing', 'thing known by abstract principles of knowing').
st_adjective(understood_in_the_persons_whom_scripture_mentions, la('in personis de quibus Scriptura mentionem facit intellectus', 'in personis de quibus Scriptura mentionem facit intellectus', 'in personis de quibus Scriptura mentionem facit intellectus'), 'understood in the persons whom Scripture mentions', 'thing understood in the persons whom Scripture mentions').
st_adjective(having_fewer_than_five_notions, la('pauciores quam quinque notiones habens', 'pauciores quam quinque notiones habens', 'pauciores quam quinque notiones habens'), 'such that there are fewer than five notions in Him', 'one in whom there are fewer than five notions').
st_adjective(having_more_than_five_notions, la('plures quam quinque notiones habens', 'plures quam quinque notiones habens', 'plures quam quinque notiones habens'), 'such that there are more than five notions in Him', 'one in whom there are more than five notions').
st_adjective(having_only_four_relations, la('quatuor tantum relationes habens', 'quatuor tantum relationes habens', 'quatuor tantum relationes habens'), 'such that there are only four relations in Him', 'one in whom there are only four relations').
st_adjective(called_fivefold, la('quinus dictus', 'quinus dictus', 'quinus dictus'), 'called quinary', 'one called quinary').
st_adjective(having_several_notions_that_differ_really_or_are_predicated_of_one_another, la('plures notiones habens quae vel re differunt vel de invicem praedicantur', 'plures notiones habens quae vel re differunt vel de invicem praedicantur', 'plures notiones habens quae vel re differunt vel de invicem praedicantur'), 'such as to have several notions that either really differ or are predicated of one another', 'one that has several notions that either really differ or are predicated of one another').
st_adjective(having_several_notions_that_neither_differ_really_nor_are_predicated_of_one_another, la('plures notiones habens quae nec re differunt nec de invicem praedicantur', 'plures notiones habens quae nec re differunt nec de invicem praedicantur', 'plures notiones habens quae nec re differunt nec de invicem praedicantur'), 'such as to have several notions that neither really differ nor are predicated of one another', 'one that has several notions that neither really differ nor are predicated of one another').
st_adjective(such_that_no_person_is_from_him, la('a quo nulla persona est', 'a quo nulla persona est', 'a quo nulla persona est'), 'such that no person is from Him', 'one from whom no person is').
st_adjective(common_to_the_son_and_the_holy_ghost_as_one_special_mode, la('filio et spiritui sancto communis ut unus specialis modus', 'filio et spiritui sancto communis ut unus specialis modus', 'filio et spiritui sancto communis ut unus specialis modus'), 'common to the Son and the Holy Ghost as one special mode', 'thing common to the Son and the Holy Ghost as one special mode').
st_adjective(having_notions_only_according_to_the_two_modes_of_origin_of_each_person, la('notiones non nisi secundum duos modos originis uniuscuiusque personae habens', 'notiones non nisi secundum duos modos originis uniuscuiusque personae habens', 'notiones non nisi secundum duos modos originis uniuscuiusque personae habens'), 'such that there are notions in Him only by the two modes of origin of each person', 'one in whom there are notions only by the two modes of origin of each person').
st_adjective(signified_as_ratios_making_the_persons_known_and_not_as_things, la('ut rationes notificantes personas et non ut res significatus', 'ut rationes notificantes personas et non ut res significatus', 'ut rationes notificantes personas et non ut res significatus'), 'signified as ideas notifying the persons, and not as realities', 'thing signified as ideas notifying the persons, and not as realities').
st_adjective(having_a_notion_from_this_that_no_person_is_from_him, la('notionem ex hoc quod nulla persona est ab eo habens', 'notionem ex hoc quod nulla persona est ab eo habens', 'notionem ex hoc quod nulla persona est ab eo habens'), 'such as to have a notion from this, that no person is from Him', 'one that has a notion from this, that no person is from Him').
st_adjective(admitting_contrary_opinions_without_heresy_unless_seen_to_be_against_faith, la('contrarias opiniones absque haeresi admittens nisi consideretur ex hoc sequi aliquid contrarium fidei', 'contrarias opiniones absque haeresi admittens nisi consideretur ex hoc sequi aliquid contrarium fidei', 'contrarias opiniones absque haeresi admittens nisi consideretur ex hoc sequi aliquid contrarium fidei'), 'such as to admit contrary opinions without heresy, unless one sees that something against faith follows', 'thing that admits contrary opinions without heresy, unless one sees that something against faith follows').
st_adjective(pertaining_to_the_matter_of_the_trinity, la('ad materiam Trinitatis pertinens', 'ad materiam Trinitatis pertinens', 'ad materiam Trinitatis pertinens'), 'belonging to the mystery of the Trinity', 'thing belonging to the mystery of the Trinity').
st_adjective(that_by_which_the_persons_are_known, la('id per quod personae cognoscuntur', 'id per quod personae cognoscuntur', 'id per quod personae cognoscuntur'), 'that by which the persons are known', 'thing by which the persons are known').
st_adjective(pertaining_to_faith_only_indirectly, la('indirecte tantum ad fidem pertinens', 'indirecte tantum ad fidem pertinens', 'indirecte tantum ad fidem pertinens'), 'belonging to faith only indirectly', 'thing belonging to faith only indirectly').
st_sense(sensus(quantum_ad_attributa_essentialia_quae_personis_appropriantur), 'quantum ad quaedam attributa essentialia quae personis appropriantur', 'as to certain essential attributes appropriated to the persons').
st_sense(sensus(per_propria_quae_sunt_paternitas_filiatio_processio), 'per propria, quae sunt paternitas, filiatio et processio', 'by its proper attributes, paternity, filiation and procession').
st_sense(sensus(rationibus_quae_trinitate_posita_congruunt), 'rationibus quae, Trinitate posita, ei congruunt', 'by reasons that agree with the Trinity once it is posited').
st_sense(sensus(rationibus_quae_sufficienter_probant), 'rationibus quae sufficienter probant', 'by reasons that sufficiently prove it').
st_sense(sensus(de_eo_quod_nec_in_se_nec_in_alio_in_scriptura_memoratur), 'de eo quod nec in se nec in alio in Scriptura memoratur', 'of what Scripture mentions neither in itself nor in another').
st_sense(sensus(de_notionibus_quae_intelliguntur_in_personis_de_quibus_fit_mentio), 'de notionibus, quae intelliguntur in personis de quibus fit mentio', 'of the notions, which are understood in the persons that Scripture mentions').
st_sense(sensus(quantum_ad_ea_quae_habent_ordinem_ad_actum_essentialem_vel_personalem), 'quantum ad ea quae habent ordinem ad aliquem actum essentialem vel personalem', 'as to what has order to an essential or personal act').
st_sense(sensus(quantum_ad_substantiva_et_ea_quae_removent_conditiones_creaturae), 'quantum ad substantiva, et essentialia quae removent conditiones creaturae a Deo', 'as to the substantives, and the essentials that remove the conditions of creatures from God').
st_sense(sensus(si_significatio_abstracta_praeiudicaret_simplicitati), 'si significatio in abstracto praeiudicaret simplicitati', 'if signifying in the abstract prejudiced simplicity').
st_sense(sensus(cum_propriae_rationes_personarum_absque_praeiudicio_simplicitatis_in_abstracto_significentur), 'cum propriae rationes personarum absque praeiudicio simplicitatis in abstracto significari possint', 'since the proper ideas of the persons can be signified in the abstract without prejudice to simplicity').
st_sense(sensus(ut_commune_sit_quoquo_modo_procedere_a_patre), 'ut commune sit quoquo modo esse a patre', 'as being from the Father is common in some way').
st_sense(sensus(ut_conveniant_in_uno_speciali_modo_existendi_a_patre), 'ut conveniant in uno speciali modo existendi a patre', 'as if they agreed in one special mode of existing from the Father').
st_sense(sensus(de_his_quae_directe_ad_fidem_pertinent), 'de his quae directe ad fidem pertinent', 'of what belongs to faith directly').
st_sense(sensus(de_his_quae_indirecte_tantum_ad_fidem_pertinent), 'de his quae indirecte tantum ad fidem pertinent', 'of what belongs to faith only indirectly').

%   ---------------------------------------------------------------- I q.33

st_name(nomen_patris, 'hoc nomen pater', 'the name "Father"').
st_name(nomen_principii, 'hoc nomen principium', 'the name "principle"').
st_noun(a_principle, 'principium', n, 'principle', a).
st_noun(a_principle_not_from_a_principle, 'principium non de principio', n, 'principle not from a principle', a).
st_noun(a_property_proper_to_the_father, 'proprietas patri propria', f, 'property proper to the Father', a).
st_noun(cause_of_the_son, 'causa filii', f, 'cause of the Son', the).
st_noun(principle_of_the_whole_deity, 'principium totius deitatis', n, 'principle of the whole Deity', the).
st_noun(that_from_which_another_proceeds, 'id a quo alius procedit', n, 'one from whom another proceeds', the).
st_adjective(common_only_as_implying_a_relation_to_creatures, la('communis non nisi ut importans respectum ad creaturam', 'communis non nisi ut importans respectum ad creaturam', 'communis non nisi ut importans respectum ad creaturam'), 'common only as implying a relation to creatures', 'thing common only as implying a relation to creatures').
st_adjective(compared_with_creatures_in_the_ratio_of_filiation, la('creaturae in ratione filiationis comparatus', 'creaturae in ratione filiationis comparatus', 'creaturae in ratione filiationis comparatus'), 'compared with the creature under the idea of filiation', 'one compared with the creature under the idea of filiation').
st_adjective(created, la('creatus', 'creatus', 'creatus'), 'created', 'thing created').
st_adjective(differing_in_substance_from_the_begotten, la('a genito secundum substantiam differens', 'a genito secundum substantiam differens', 'a genito secundum substantiam differens'), 'different in substance from the begotten', 'thing differing in substance from the begotten').
st_adjective(having_its_perfect_ratio_in_god_the_father_and_god_the_son_and_only_a_likeness_in_creatures, la('perfectam rationem in Deo patre et Deo filio, in creaturis vero aliqualem similitudinem tantum habens', 'perfectam rationem in Deo patre et Deo filio, in creaturis vero aliqualem similitudinem tantum habens', 'perfectam rationem in Deo patre et Deo filio, in creaturis vero aliqualem similitudinem tantum habens'), 'such that its perfect idea is found in God the Father and God the Son, and in creatures only a likeness', 'name whose perfect idea is found in God the Father and God the Son, and in creatures only a likeness').
st_adjective(having_non_procession_as_a_further_property, la('improcessibilitatem ut aliam proprietatem habens', 'improcessibilitatem ut aliam proprietatem habens', 'improcessibilitatem ut aliam proprietatem habens'), 'such as to have being unproceeding as a further property', 'one that has being unproceeding as a further property').
st_adjective(less_common_than_the_name_begetter, la('minus communis quam nomen generans', 'minus communis quam nomen generans', 'minus communis quam nomen generans'), 'less common than the name "begetter"', 'name less common than the name "begetter"').
st_adjective(more_common_than_the_name_cause_and_not_implying_diversity_of_substance, la('communius quam nomen causa et diversitatem substantiae non importans', 'communius quam nomen causa et diversitatem substantiae non importans', 'communius quam nomen causa et diversitatem substantiae non importans'), 'a wider word than "cause", one not implying diversity of substance', 'name wider than the word "cause", and not implying diversity of substance').
st_adjective(positing_something_in_the_father, la('aliquid in patre ponens', 'aliquid in patre ponens', 'aliquid in patre ponens'), 'such as to suppose something in the Father', 'thing that supposes something in the Father').
st_adjective(proper_when_taken_personally_and_common_when_taken_essentially, la('personaliter sumptum proprium et essentialiter sumptum commune', 'personaliter sumptum proprium et essentialiter sumptum commune', 'personaliter sumptum proprium et essentialiter sumptum commune'), 'proper to one person when taken personally, and common to the Trinity when taken essentially', 'name proper to one person when taken personally, and common to the Trinity when taken essentially').
st_adjective(properly_the_name_of_a_divine_person, la('proprie nomen divinae personae', 'proprie nomen divinae personae', 'proprie nomen divinae personae'), 'properly the name of a divine person', 'name that is properly the name of a divine person').
st_adjective(receiving_one_being_from_the_father_without_being_less, la('unum esse a patre accipiens nec tamen minor', 'unum esse a patre accipiens nec tamen minor', 'unum esse a patre accipiens nec tamen minor'), 'such as to receive the one being from the Father without being less', 'one that receives the one being from the Father without being less').
st_adjective(said_by_metaphor, la('secundum metaphoram dictus', 'secundum metaphoram dictus', 'secundum metaphoram dictus'), 'said metaphorically', 'term said metaphorically').
st_adjective(said_by_one_ratio_personally_and_essentially, la('personaliter et essentialiter secundum unam rationem dictus', 'personaliter et essentialiter secundum unam rationem dictus', 'personaliter et essentialiter secundum unam rationem dictus'), 'said with one meaning personally and essentially', 'name said with one meaning personally and essentially').
st_adjective(said_first_as_of_person_to_person_than_as_of_god_to_creature, la('per prius dictus secundum quod importat respectum personae ad personam quam respectum Dei ad creaturam', 'per prius dictus secundum quod importat respectum personae ad personam quam respectum Dei ad creaturam', 'per prius dictus secundum quod importat respectum personae ad personam quam respectum Dei ad creaturam'), 'said first as it implies the relation of person to person, before the relation of God to the creature', 'name said first as it implies the relation of person to person, before the relation of God to the creature').
st_adjective(said_first_of_god_than_of_creatures, la('per prius de Deo quam de creaturis dictus', 'per prius de Deo quam de creaturis dictus', 'per prius de Deo quam de creaturis dictus'), 'said of God before creatures', 'name said of God before creatures').
st_adjective(said_of_god_from_eternity_toward_the_son_and_from_time_toward_the_creature, la('de Deo ab aeterno respectu filii et ex tempore respectu creaturae dictus', 'de Deo ab aeterno respectu filii et ex tempore respectu creaturae dictus', 'de Deo ab aeterno respectu filii et ex tempore respectu creaturae dictus'), 'said of God from eternity with respect to the Son, and in time with respect to the creature', 'name said of God from eternity with respect to the Son, and in time with respect to the creature').
st_adjective(signified_as_not_from_another_by_removing_the_birth_of_the_son_which_implies_not_proceeding, la('ut non ab alio significatus per remotionem nativitatis filii, ex qua sequitur quod non sit procedens', 'ut non ab alio significatus per remotionem nativitatis filii, ex qua sequitur quod non sit procedens', 'ut non ab alio significatus per remotionem nativitatis filii, ex qua sequitur quod non sit procedens'), 'signified as not from another by the removal of the nativity of the Son, from which it follows that He does not proceed', 'one signified as not from another by the removal of the nativity of the Son').
st_adjective(signifying_a_relation, la('relationem significans', 'relationem significans', 'relationem significans'), 'a name signifying relation', 'name signifying relation').
st_adjective(taken_from_priority, la('a prioritate sumptus', 'a prioritate sumptus', 'a prioritate sumptus'), 'a name taken from priority', 'name taken from priority').
st_adjective(signifying_priority, la('prioritatem significans', 'prioritatem significans', 'prioritatem significans'), 'a name signifying priority', 'name signifying priority').
st_adjective(signifying_that_by_which_the_person_is_distinguished_from_all_others, la('id per quod persona ab omnibus aliis distinguitur significans', 'id per quod persona ab omnibus aliis distinguitur significans', 'id per quod persona ab omnibus aliis distinguitur significans'), 'signifying that whereby the person is distinguished from all other persons', 'name signifying that whereby the person is distinguished from all other persons').
st_adjective(signifying_that_from_which_another_proceeds, la('id a quo aliquid procedit significans', 'id a quo aliquid procedit significans', 'id a quo aliquid procedit significans'), 'signifying that whence another proceeds', 'name signifying that whence another proceeds').
st_adjective(signifying_the_completion_of_generation, la('complementum generationis significans', 'complementum generationis significans', 'complementum generationis significans'), 'signifying the complement of generation', 'name signifying the complement of generation').
st_adjective(such_as_may_belong_to_several_persons, la('pluribus personis convenire potens', 'pluribus personis convenire potens', 'pluribus personis convenire potens'), 'such as may belong to several persons', 'thing that may belong to several persons').
st_adjective(that_by_which_the_father_is_known_as_principle_not_from_a_principle, la('id per quod pater innotescit ut principium non de principio', 'id per quod pater innotescit ut principium non de principio', 'id per quod pater innotescit ut principium non de principio'), 'that by which the Father is known as the principle not from a principle', 'thing by which the Father is known as the principle not from a principle').
st_adjective(to_be_used_in_god, la('in divinis utendus', 'in divinis utendus', 'in divinis utendus'), 'to be used in speaking of God', 'name to be used in speaking of God').
st_adjective(unbegotten, la('ingenitus', 'ingenitus', 'ingenitus'), 'unbegotten', 'one unbegotten').
st_sense(sensus(si_nomen_significaret_id_a_quo_imponitur), 'si nomen significaret id a quo imponitur ad significandum', 'if a name signified that from which it is imposed').
st_sense(sensus(cum_non_idem_sit_quod_significat_nomen_et_a_quo_imponitur), 'cum non idem sit quod significat nomen, et a quo nomen imponitur', 'since what a name signifies is not the same as that from which it is imposed').
st_sense(sensus(apud_nos_ubi_relatio_non_est_subsistens_persona), 'apud nos, ubi relatio non est subsistens persona', 'with us, where relation is not a subsisting person').
st_sense(sensus(in_divinis_ubi_relatio_est_subsistens_persona), 'in divinis, ubi relatio est subsistens persona', 'in God, where the relation is a subsisting person').
st_sense(sensus(quantum_ad_nomina_quae_minus_determinant_modum_creaturae), 'quantum ad hoc quod nomen communius minus determinat modum convenientem creaturae', 'inasmuch as a wider name determines less the mode proper to creatures').
st_sense(sensus(cum_denominatio_a_perfectione_et_fine_fieri_debeat), 'cum denominatio rei maxime a perfectione et fine fieri debeat, et paternitas complementum generationis significet', 'since a thing is named chiefly from its perfection and end, and paternity signifies the complement of generation').
st_sense(sensus(de_verbo_humano_quod_non_est_subsistens), 'de verbo humano, quod non est aliquid subsistens', 'of the human word, which is not something subsisting').
st_sense(sensus(de_verbo_divino_quod_est_subsistens_in_natura_divina), 'de verbo divino, quod est aliquid subsistens in natura divina', 'of the divine Word, which is something subsisting in the divine nature').
st_sense(sensus(de_communibus_absolute_dictis), 'de communibus absolute dictis', 'of common terms taken absolutely').
st_sense(sensus(de_communibus_quae_important_respectum_ad_creaturam), 'de communibus quae important respectum ad creaturam', 'of common terms which imply relation to creatures').
st_sense(sensus(secundum_similitudinem_quandam_remotam), 'secundum similitudinem quandam remotam', 'by a certain remote likeness').
st_sense(sensus(secundum_univocationem), 'secundum univocationem', 'univocally').
st_sense(sensus(quantum_ad_proprietates_quae_positive_notificant), 'quantum ad proprietates quae positive notificant', 'as to properties that make known positively').
st_sense(sensus(cum_prima_et_simplicia_per_negationes_notificentur), 'cum prima et simplicia per negationes notificentur', 'since first and simple things are made known by negations').
st_sense(sensus(si_ingenitum_negative_tantum_sumatur), 'si ingenitum negative tantum sumatur', 'if unbegotten is taken merely negatively').
st_sense(sensus(prout_ingenitum_significat_quod_omnino_non_sit_ab_alio), 'prout ingenitum significat quod omnino non sit ab alio', 'as unbegotten signifies being from no other at all').
st_sense(sensus(prout_ingenitum_idem_significat_quod_increatum), 'prout ingenitum idem significat quod increatum', 'as unbegotten means the same as uncreated').
st_sense(sensus(prout_ingenitum_significat_id_quod_non_est_genitum_et_ad_relationem_pertinet), 'prout ingenitum significat id quod non est genitum, et ad relationem pertinet', 'as unbegotten means what is not begotten, and belongs to relation').

%   ---------------------------------------------------------------- I q.34

st_name(nomen_verbi, 'hoc nomen verbum', 'the name "Word"').
st_noun(a_personal_name_in_god, 'nomen personale in divinis', n, 'personal name in God', a).
st_noun(the_proper_name_of_the_son, 'proprium nomen filii', n, 'proper name of the Son', the).
st_adjective(called_the_word_of_the_son, la('verbum filii dictus', 'verbum filii dictus', 'verbum filii dictus'), 'called the Word of the Son', 'one called the Word of the Son').
st_adjective(conceiving_a_word_in_understanding, la('intelligendo verbum concipiens', 'intelligendo verbum concipiens', 'intelligendo verbum concipiens'), 'such as to conceive a word in understanding', 'one that conceives a word in understanding').
st_adjective(expressive_of_creatures_without_proceeding_from_them, la('creaturarum expressivum, licet a creaturis non procedat', 'creaturarum expressivum, licet a creaturis non procedat', 'creaturarum expressivum, licet a creaturis non procedat'), 'a name of what is expressive of creatures without proceeding from them', 'name of what is expressive of creatures without proceeding from them').
st_adjective(having_many_words, la('plura verba habens', 'plura verba habens', 'plura verba habens'), 'such that there are many words in Him', 'one in whom there are many words').
st_adjective(having_more_properties_than_were_enumerated, la('plures proprietates quam supra enumeratae sunt habens', 'plures proprietates quam supra enumeratae sunt habens', 'plures proprietates quam supra enumeratae sunt habens'), 'such that there are more properties in Him than those above mentioned', 'one in whom there are more properties than those above mentioned').
st_adjective(implying_a_relation_following_an_action_remaining_in_the_agent, la('relationem importans quae consequitur actionem in agente manentem', 'relationem importans quae consequitur actionem in agente manentem', 'relationem importans quae consequitur actionem in agente manentem'), 'a name implying a relation that follows an action abiding in the agent', 'name implying a relation that follows an action abiding in the agent').
st_adjective(implying_a_relation_to_creatures, la('respectum ad creaturam importans', 'respectum ad creaturam importans', 'respectum ad creaturam importans'), 'a name implying relation to creatures', 'name implying relation to creatures').
st_adjective(implying_a_relation_to_non_beings, la('respectum ad non entia importans', 'respectum ad non entia importans', 'respectum ad non entia importans'), 'a name implying relation to non-beings', 'name implying relation to non-beings').
st_adjective(implying_saying_and_being_said, la('dicere et dici importans', 'dicere et dici importans', 'dicere et dici importans'), 'a name implying speaking and being spoken', 'name implying speaking and being spoken').
st_adjective(implying_the_same_property_as_the_name_son, la('eandem proprietatem importans quae in nomine filii', 'eandem proprietatem importans quae in nomine filii', 'eandem proprietatem importans quae in nomine filii'), 'a name implying the same property as the name "Son"', 'name implying the same property as the name "Son"').
st_adjective(imposed_chiefly_to_signify_the_relation_to_the_speaker_and_consequently_to_creatures, la('principaliter impositum ad significandam relationem ad dicentem, et ex consequenti ad creaturas', 'principaliter impositum ad significandam relationem ad dicentem, et ex consequenti ad creaturas', 'principaliter impositum ad significandam relationem ad dicentem, et ex consequenti ad creaturas'), 'a name imposed chiefly to signify relation to the speaker, and consequently relation to creatures', 'name imposed chiefly to signify relation to the speaker, and consequently relation to creatures').
st_adjective(proceeding_from_the_father_by_way_of_utterance, la('a patre per modum prolationis procedens', 'a patre per modum prolationis procedens', 'a patre per modum prolationis procedens'), 'such as to proceed from the Father by way of utterance', 'one that proceeds from the Father by way of utterance').
st_adjective(said_essentially_of_god, la('essentialiter de Deo dictus', 'essentialiter de Deo dictus', 'essentialiter de Deo dictus'), 'said of God essentially', 'name said of God essentially').
st_adjective(said_of_god_from_time, la('de Deo ex tempore dictus', 'de Deo ex tempore dictus', 'de Deo ex tempore dictus'), 'said of God in time', 'name said of God in time').
st_adjective(said_relatively_as_the_son_to_the_father, la('relative dictus sicut filius ad patrem', 'relative dictus sicut filius ad patrem', 'relative dictus sicut filius ad patrem'), 'a name said relatively, as the Son is related to the Father', 'name said relatively, as the Son is related to the Father').
st_adjective(signifying_an_emanation_of_the_intellect, la('emanationem intellectus significans', 'emanationem intellectus significans', 'emanationem intellectus significans'), 'a name signifying an emanation of the intellect', 'name signifying an emanation of the intellect').
st_adjective(signifying_knowledge_or_thought, la('notitiam vel cogitationem significans', 'notitiam vel cogitationem significans', 'notitiam vel cogitationem significans'), 'a name signifying knowledge or thought', 'name signifying knowledge or thought').
st_adjective(signifying_something_made, la('aliquid factum significans', 'aliquid factum significans', 'aliquid factum significans'), 'a name signifying something made', 'name signifying something made').
st_adjective(signifying_something_proceeding_from_another, la('aliquid ab alio procedens significans', 'aliquid ab alio procedens significans', 'aliquid ab alio procedens significans'), 'a name signifying something proceeding from another', 'name signifying something proceeding from another').
st_adjective(signifying_something_proceeding_from_creatures, la('aliquid a creaturis procedens significans', 'aliquid a creaturis procedens significans', 'aliquid a creaturis procedens significans'), 'a name signifying something proceeding from creatures', 'name signifying something proceeding from creatures').
st_adjective(signifying_something_subsisting, la('rem subsistentem significans', 'rem subsistentem significans', 'rem subsistentem significans'), 'a name signifying a subsisting thing', 'name signifying a subsisting thing').
st_adjective(signifying_the_one_word_expressive_of_all_that_god_understands_by_one_act, la('unicum verbum significans expressivum omnium quae Deus uno actu intelligit', 'unicum verbum significans expressivum omnium quae Deus uno actu intelligit', 'unicum verbum significans expressivum omnium quae Deus uno actu intelligit'), 'a name signifying the one Word expressive of all that God understands by one act', 'name signifying the one Word expressive of all that God understands by one act').
st_adjective(understanding, la('intelligens', 'intelligens', 'intelligens'), 'understanding', 'one that understands').
st_sense(sensus(quantum_ad_verbum_aliquando_metaphorice_dictum), 'quantum ad verbum quod aliquando metaphorice dicitur in divinis', 'as to the word sometimes said metaphorically of God').
st_sense(sensus(quantum_ad_verbum_proprie_dictum_quod_oportet_poni), 'quantum ad verbum proprie dictum, quod oportet poni', 'as to the word properly said, which must be posited').
st_sense(sensus(de_notitia_pro_actu_vel_habitu_intellectus_accepta), 'de notitia pro actu intellectus cognoscentis vel pro eius habitu accepta', 'of knowledge taken for the act or habit of the knowing intellect').
st_sense(sensus(de_notitia_pro_eo_quod_intellectus_concipit_cognoscendo), 'de notitia pro eo quod intellectus concipit cognoscendo, quae est notitia genita', 'of knowledge taken for what the intellect conceives in knowing, begotten knowledge').
st_sense(sensus(si_dicere_improprie_pro_intelligere_et_dici_pro_re_in_verbo_intellecta_sumatur), 'si dicere improprie pro intelligere, et dici pro re in verbo intellecta sumatur', 'if to speak is taken improperly for to understand, and to be spoken for the thing understood in the word').
st_sense(sensus(proprie_loquendo_prout_dicere_est_proferre_verbum), 'proprie loquendo, prout dicere nihil aliud est quam proferre verbum', 'properly speaking, as to speak is nothing but to utter a word').
st_sense(sensus(figurative_prout_effectus_verbi_dicitur_verbum), 'figurative, prout significatum vel effectus verbi dicitur verbum', 'figuratively, as the thing signified or the effect of the word is called word').
st_sense(sensus(proprie_prout_verbum_significat_conceptum_intellectus), 'proprie, prout verbum significat conceptum intellectus', 'properly, as word signifies the concept of the intellect').
st_sense(sensus(de_verbis_nostris_quae_sunt_virtutes_animae), 'de verbis nostris, quae sunt virtutes animae', 'of our words, which are powers of the soul').
st_sense(sensus(de_verbo_dei_quod_est_substantiale_et_in_hypostasi_ens), 'de verbo Dei, quod est substantiale et in hypostasi ens', 'of the Word of God, which is substantial and has a hypostasis').
st_sense(sensus(secundum_varium_modum_prolationis_quem_valentinus_posuit), 'propter varium modum prolationis quem Valentinus posuit', 'for the varied mode of utterance Valentine posited').
st_sense(sensus(quia_filium_dixit_prolatione_natum), 'quia filium dixit prolatione natum, ut Ariani calumniabantur', 'because he said the Son was born by utterance, as the Arians slandered').
st_sense(sensus(de_intelligente_ut_producente_verbum), 'de intelligente ut producente verbum', 'of one who understands as producing a word').
st_sense(sensus(de_filio_qui_est_intelligens_ut_verbum_procedens), 'de filio, qui est intelligens non ut producens verbum, sed ut verbum procedens', 'of the Son, who understands not as producing a word, but as the Word proceeding').
st_sense(sensus(improprie_et_figurate_prout_verbum_dicitur_omne_manifestativum), 'improprie et figurate, prout verbum alicuius dici potest omne illud quod est manifestativum eius', 'improperly and figuratively, as whatever manifests another may be called its word').
st_sense(sensus(proprie_prout_verbum_significat_emanationem_intellectus), 'proprie, prout verbum significat emanationem intellectus', 'properly, as word signifies an emanation of the intellect').
st_sense(sensus(quantum_ad_id_quod_in_nomine_pertinet_ad_naturam), 'quantum ad id quod in nomine personae pertinet ad naturam', 'as to what in the name of a person belongs to the nature').
st_sense(sensus(ita_ut_nomen_personale_essentiam_in_significatione_includere_non_possit), 'ita ut nomen personale essentiam in sua significatione includere non possit', 'as though a personal name could not include the essence in its signification').
st_sense(sensus(ut_expressivum_et_factivum), 'ut expressivum et factivum', 'as expressive and operative').
st_sense(sensus(ut_expressivum_et_manifestativum), 'ut expressivum et manifestativum', 'as expressive and manifestative').

%   ---------------------------------------------------------------- I q.35

st_name(nomen_imaginis, 'hoc nomen imago', 'the name "Image"').
st_noun(an_image_in_god, 'imago in divinis', f, 'image in God', an).
st_adjective(called_the_image_of_god, la('imago Dei dictus', 'imago Dei dictus', 'imago Dei dictus'), 'called the image of God', 'one called the image of God').
st_adjective(implying_procession_from_another_like_it_in_species, la('processionem ab alio simili in specie importans', 'processionem ab alio simili in specie importans', 'processionem ab alio simili in specie importans'), 'a name implying that one proceeds from another like to it in species', 'name implying that one proceeds from another like to it in species').
st_adjective(proceeding_as_love_of_whose_ratio_likeness_in_species_is_not, la('procedens ut amor, de cuius ratione non est similitudo speciei', 'procedens ut amor, de cuius ratione non est similitudo speciei', 'procedens ut amor, de cuius ratione non est similitudo speciei'), 'such as to proceed as love, to whose nature likeness in species does not belong', 'one that proceeds as love, to whose nature likeness in species does not belong').
st_adjective(proceeding_from_another_by_way_of_likeness, la('ab alio secundum modum similitudinis procedens', 'ab alio secundum modum similitudinis procedens', 'ab alio secundum modum similitudinis procedens'), 'such as to proceed from another by way of similitude', 'one that proceeds from another by way of similitude').
st_adjective(proper_to_the_son, la('proprium filio', 'proprium filio', 'proprium filio'), 'proper to the Son', 'name proper to the Son').
st_adjective(said_of_the_one_divinity_of_the_trinity, la('de una divinitate Trinitatis dictus', 'de una divinitate Trinitatis dictus', 'de una divinitate Trinitatis dictus'), 'said of the one Godhead of the Trinity', 'name said of the one Godhead of the Trinity').
st_adjective(said_relatively_in_god, la('relative in divinis dictus', 'relative in divinis dictus', 'relative in divinis dictus'), 'said relatively in God', 'name said relatively in God').
st_adjective(signifying_a_likeness_in_species_of_the_ratio_of_the_procession, la('similitudinem speciei de ratione processionis existentem significans', 'similitudinem speciei de ratione processionis existentem significans', 'similitudinem speciei de ratione processionis existentem significans'), 'a name signifying a likeness in species that belongs to the nature of the procession', 'name signifying a likeness in species that belongs to the nature of the procession').
st_adjective(signifying_the_species_or_form_of_a_thing, la('speciem sive formam rei significans', 'speciem sive formam rei significans', 'speciem sive formam rei significans'), 'a name signifying the species or form of a thing', 'name signifying the species or form of a thing').
st_adjective(taken_from_imitation, la('ab imitando dictus', 'ab imitando dictus', 'ab imitando dictus'), 'a name derived from imitation', 'name derived from imitation').
st_sense(sensus(improprie_prout_imago_pro_exemplari_sumitur), 'improprie, prout imago pro exemplari sumitur', 'improperly, as image is taken for exemplar').
st_sense(sensus(proprie_prout_imago_est_quod_procedit_ad_similitudinem_alterius), 'proprie, prout imago est quod procedit ad similitudinem alterius', 'properly, as an image is what proceeds forth in likeness to another').
st_sense(sensus(de_specie_absolute_sumpta), 'de specie absolute sumpta', 'of species taken absolutely').
st_sense(sensus(de_specie_prout_importat_formam_deductam_in_aliquo_ab_alio), 'de specie prout importat formam deductam in aliquo ab alio', 'of species as it implies a form derived in one thing from another').
st_sense(sensus(si_imitatio_posterioritatem_significaret), 'si imitatio posterioritatem significaret', 'if imitation signified posteriority').
st_sense(sensus(cum_imitatio_in_divinis_solam_assimilationem_significet), 'cum imitatio in divinis personis non posterioritatem, sed solam assimilationem significet', 'since imitation in the divine persons signifies not posteriority, but only assimilation').
st_sense(sensus(prout_imago_pro_perfecta_similitudine_sumitur), 'prout imago pro perfecta similitudine sumitur', 'as image is used for perfect similitude').
st_sense(sensus(proprie_prout_imago_procedit_ut_verbum_simile_in_specie), 'proprie, prout imago procedit ut verbum, simile in specie ei a quo procedit', 'properly, as the image proceeds as word, like in species to that whence it proceeds').
st_sense(sensus(si_similitudo_speciei_sit_de_ratione_processionis_ut_in_verbo), 'si similitudo speciei sit de ratione processionis, ut in verbo', 'if likeness in species belongs to the nature of the procession, as in the word').
st_sense(sensus(si_similitudo_conveniat_processioni_non_ex_eius_ratione_ut_in_amore), 'si similitudo conveniat procedenti non ex ratione processionis, ut in amore', 'if likeness belongs to the one proceeding not from the nature of the procession, as in love').
st_sense(sensus(ut_imago_in_re_alterius_naturae_unde_homo_dicitur_ad_imaginem), 'ut imago in re alterius naturae, unde homo dicitur ad imaginem', 'as an image in a thing of another nature, whence man is said to be to the image').
st_sense(sensus(ut_imago_in_re_eiusdem_naturae_sicut_filius_est_imago_patris), 'ut imago in re eiusdem naturae secundum speciem, sicut filius est imago patris', 'as an image in a thing of the same nature in species, as the Son is the image of the Father').

%   ---------------------------------------------------------------- I q.36

st_name(nomen_spiritus_sancti, 'hoc nomen spiritus sanctus', 'the name "Holy Ghost"').
st_name(pater_et_filius, 'pater et filius', 'the Father and the Son').
st_name(spiritus_sanctus_et_pater, 'spiritus sanctus et pater', 'the Holy Ghost and the Father').
st_name(locutio_unum_principium_est_pater_et_filius, 'haec locutio, unum principium spiritus sancti est pater et filius', 'the proposition "the one principle of the Holy Ghost is the Father and the Son"').
st_noun(a_true_locution, 'locutio vera', f, 'true proposition', a).
st_noun(one_principle_of_a_divine_person, 'unum principium alicuius divinae personae', n, 'one principle of any divine person', none).
st_noun(one_principle_of_the_holy_ghost, 'unum principium spiritus sancti', n, 'one principle of the Holy Ghost', the).
st_noun(one_principle_that_is_the_father_or_one_principle_that_is_not_the_father, 'unum principium quod est pater, aut unum principium quod non est pater', n, 'one principle which is the Father, or one principle which is not the Father', the).
st_noun(one_principle_where_principle_stands_confusedly_for_both_persons, 'unum principium, ubi principium confuse pro duabus personis supponit', n, 'one principle, where "principle" stands indeterminately for the two persons together', the).
st_noun(the_same_principle_of_the_holy_ghost, 'idem principium spiritus sancti', n, 'same principle of the Holy Ghost', the).
st_noun(two_principles_of_the_son_and_the_holy_ghost, 'duo principia filii et spiritus sancti', n, 'two principles of the Son and of the Holy Ghost', none).
st_noun(two_spirators, 'duo spiratores', m, 'two spirators', none).
st_adjective(accommodated_to_signify_the_person_proceeding_by_way_of_love, la('ad significandam personam per modum amoris procedentem accommodatum', 'ad significandam personam per modum amoris procedentem accommodatum', 'ad significandam personam per modum amoris procedentem accommodatum'), 'a name accommodated to signify the person proceeding by way of love', 'name accommodated to signify the person proceeding by way of love').
st_adjective(confessed_in_the_creed_of_constantinople_as_proceeding_from_the_father_without_mention_of_the_son, la('in symbolo Constantinopolitano ex patre procedens confessus, filio non memorato', 'in symbolo Constantinopolitano ex patre procedens confessus, filio non memorato', 'in symbolo Constantinopolitano ex patre procedens confessus, filio non memorato'), 'confessed in the creed of Constantinople as proceeding from the Father, without mention of the Son', 'one confessed in the creed of Constantinople as proceeding from the Father, without mention of the Son').
st_adjective(denied_to_proceed_from_the_son_first_by_the_nestorians, la('primo a Nestorianis a filio non procedere dictus', 'primo a Nestorianis a filio non procedere dictus', 'primo a Nestorianis a filio non procedere dictus'), 'one first denied to proceed from the Son by the Nestorians', 'one first denied to proceed from the Son by the Nestorians').
st_adjective(distinguishable_from_the_son_without_proceeding_from_him, la('a filio distingui potens etiam si ab eo non procedat', 'a filio distingui potens etiam si ab eo non procedat', 'a filio distingui potens etiam si ab eo non procedat'), 'such as could be distinguished from the Son, even if He did not proceed from Him', 'one that could be distinguished from the Son, even if He did not proceed from Him').
st_adjective(distinguished_from_the_son_only_by_an_opposed_relation_of_origin, la('a filio non nisi relatione originis opposita distinctus', 'a filio non nisi relatione originis opposita distinctus', 'a filio non nisi relatione originis opposita distinctus'), 'distinguished from the Son only by an opposed relation of origin', 'one distinguished from the Son only by an opposed relation of origin').
st_adjective(from_the_one_power_of_the_father_and_the_son, la('ab una virtute patris et filii', 'ab una virtute patris et filii', 'ab una virtute patris et filii'), 'from the one power of the Father and the Son', 'one from the one power of the Father and the Son').
st_adjective(having_a_procession_coeternal_with_its_principle, la('processionem suo principio coaeternam habens', 'processionem suo principio coaeternam habens', 'processionem suo principio coaeternam habens'), 'such that His procession is co-eternal with His principle', 'one whose procession is co-eternal with His principle').
st_adjective(having_a_procession_that_is_not_eternal, la('processionem non aeternam habens', 'processionem non aeternam habens', 'processionem non aeternam habens'), 'such that His procession is not eternal', 'one whose procession is not eternal').
st_adjective(implicitly_confessed_as_proceeding_from_the_son_in_proceeding_from_the_father, la('implicite a filio procedens confessus in hoc quod a patre procedere dicitur', 'implicite a filio procedens confessus in hoc quod a patre procedere dicitur', 'implicite a filio procedens confessus in hoc quod a patre procedere dicitur'), 'implicitly confessed as proceeding from the Son, in being said to proceed from the Father', 'one implicitly confessed as proceeding from the Son, in being said to proceed from the Father').
st_adjective(naming_one_of_the_three_who_give_testimony_in_heaven, la('unum ex tribus qui testimonium dant in caelo nominans', 'unum ex tribus qui testimonium dant in caelo nominans', 'unum ex tribus qui testimonium dant in caelo nominans'), 'a name of one of the three who bear witness in heaven', 'name of one of the three who bear witness in heaven').
st_adjective(no_more_like_the_father_than_the_holy_ghost_since_likeness_in_god_is_by_essence, la('non similior patri quam spiritus sanctus, cum similitudo in divinis secundum essentiam attendatur', 'non similior patri quam spiritus sanctus, cum similitudo in divinis secundum essentiam attendatur', 'non similior patri quam spiritus sanctus, cum similitudo in divinis secundum essentiam attendatur'), 'no more like to the Father than is the Holy Ghost, since likeness in God is by reason of the essence', 'one no more like to the Father than is the Holy Ghost').
st_adjective(not_relatively_opposed_in_being_principle_of_the_holy_ghost, la('in hoc quod est esse principium spiritus sancti relative non oppositus', 'in hoc quod est esse principium spiritus sancti relative non oppositus', 'in hoc quod est esse principium spiritus sancti relative non oppositus'), 'not relatively opposed in being the principle of the Holy Ghost', 'those not relatively opposed in being the principle of the Holy Ghost').
st_adjective(proceeding_as_word, la('ut verbum procedens', 'ut verbum procedens', 'ut verbum procedens'), 'such as to proceed as the Word', 'one that proceeds as the Word').
st_adjective(proceeding_equally_from_both_by_one_spirative_power, la('aequaliter ab utroque per unam virtutem spirativam procedens', 'aequaliter ab utroque per unam virtutem spirativam procedens', 'aequaliter ab utroque per unam virtutem spirativam procedens'), 'such as to proceed equally from both, by one spirative power', 'one that proceeds equally from both, by one spirative power').
st_adjective(proceeding_from_the_father_through_the_son, la('a patre per filium procedens', 'a patre per filium procedens', 'a patre per filium procedens'), 'such as to proceed from the Father through the Son', 'one that proceeds from the Father through the Son').
st_adjective(proceeding_from_the_son, la('a filio procedens', 'a filio procedens', 'a filio procedens'), 'such as to proceed from the Son', 'one that proceeds from the Son').
st_adjective(proceeding_from_the_son_who_has_it_from_the_father_that_the_holy_ghost_proceeds_from_him, la('a filio procedens, qui habet a patre quod ab eo procedat spiritus sanctus', 'a filio procedens, qui habet a patre quod ab eo procedat spiritus sanctus', 'a filio procedens, qui habet a patre quod ab eo procedat spiritus sanctus'), 'such as to proceed from the Son, who receives from the Father that the Holy Ghost proceeds from Him', 'one that proceeds from the Son, who receives from the Father that the Holy Ghost proceeds from Him').
st_adjective(proceeding_immediately_from_the_father, la('immediate a patre procedens', 'immediate a patre procedens', 'immediate a patre procedens'), 'such as to proceed immediately from the Father', 'one that proceeds immediately from the Father').
st_adjective(proceeding_immediately_from_the_father_as_from_him_and_mediately_as_from_the_son, la('immediate a patre procedens inquantum est ab eo, et mediate inquantum est a filio', 'immediate a patre procedens inquantum est ab eo, et mediate inquantum est a filio', 'immediate a patre procedens inquantum est ab eo, et mediate inquantum est a filio'), 'such as to proceed from the Father immediately, as from Him, and mediately, as from the Son', 'one that proceeds from the Father immediately, as from Him, and mediately, as from the Son').
st_adjective(proceeding_more_from_the_father_than_from_the_son, la('magis a patre quam a filio procedens', 'magis a patre quam a filio procedens', 'magis a patre quam a filio procedens'), 'such as to proceed more from the Father than from the Son', 'one that proceeds more from the Father than from the Son').
st_adjective(proceeding_perfectly_from_the_father, la('perfecte a patre procedens', 'perfecte a patre procedens', 'perfecte a patre procedens'), 'such as to proceed perfectly from the Father', 'one that proceeds perfectly from the Father').
st_adjective(resting_in_the_son, la('in filio quiescens', 'in filio quiescens', 'in filio quiescens'), 'such as to rest in the Son', 'one that rests in the Son').
st_adjective(said_as_belonging_to_this_or_that_man, la('ut huius vel illius hominis dictus', 'ut huius vel illius hominis dictus', 'ut huius vel illius hominis dictus'), 'a name said as of this or that man', 'name said as of this or that man').
st_adjective(said_by_damascene_to_be_from_the_son, la('a Damasceno ex filio dictus', 'a Damasceno ex filio dictus', 'a Damasceno ex filio dictus'), 'said by Damascene to be from the Son', 'one said by Damascene to be from the Son').
st_adjective(said_in_holy_scripture_to_proceed_from_the_son, la('in sacra Scriptura a filio procedere dictus', 'in sacra Scriptura a filio procedere dictus', 'in sacra Scriptura a filio procedere dictus'), 'said in Holy Scripture to proceed from the Son', 'one said in Holy Scripture to proceed from the Son').
st_adjective(spirating_the_holy_ghost_as_they_are_several, la('spiritum sanctum spirantes ut sunt plures', 'spiritum sanctum spirantes ut sunt plures', 'spiritum sanctum spirantes ut sunt plures'), 'such as to spirate the Holy Ghost as they are several', 'those that spirate the Holy Ghost as they are several').
st_adjective(spirating_the_holy_ghost_through_the_father, la('spiritum sanctum per patrem spirans', 'spiritum sanctum per patrem spirans', 'spiritum sanctum per patrem spirans'), 'such as to spirate the Holy Ghost through the Father', 'one that spirates the Holy Ghost through the Father').
st_adjective(spirating_through_the_son_and_not_conversely_since_their_order_is_only_of_supposits, la('per filium spirans et non e converso, cum ordo eorum sit solum quantum ad supposita', 'per filium spirans et non e converso, cum ordo eorum sit solum quantum ad supposita', 'per filium spirans et non e converso, cum ordo eorum sit solum quantum ad supposita'), 'such as to spirate through the Son and not conversely, since their order is only of persons', 'one that spirates through the Son and not conversely').
st_adjective(word_by_likeness_to_the_mental_word_from_which_love_proceeds, la('verbum secundum similitudinem verbi mentalis, a quo amor procedit', 'verbum secundum similitudinem verbi mentalis, a quo amor procedit', 'verbum secundum similitudinem verbi mentalis, a quo amor procedit'), 'the Word after the similitude of the mental word, whence proceeds love', 'one who is the Word after the similitude of the mental word').
st_sense(sensus(prout_sumitur_in_virtute_duarum_dictionum), 'prout sumitur in virtute duarum dictionum', 'as taken in the sense of two words').
st_sense(sensus(in_vi_unius_dictionis_ex_usu_ecclesiae), 'in vi unius dictionis, ex usu Ecclesiae', 'as taken as one word, by the usage of the Church').
st_sense(sensus(prout_nomen_relative_dicitur_vel_pro_relativo_ponitur), 'prout nomen relative dicitur vel pro relativo ponitur', 'as a name is said relatively, or is put for a relative').
st_sense(sensus(prout_nomen_secundum_modum_significandi_relative_dicitur), 'prout nomen secundum modum significandi relative dicitur', 'as a name is said relatively by its mode of signifying').
st_sense(sensus(de_nominibus_quae_important_solam_relationem_eius_qui_est_a_principio), 'de nominibus quae important solam relationem eius qui est a principio, ut filius', 'of names that imply only the relation of one who is from a principle, as Son').
st_sense(sensus(de_nominibus_quae_important_relationem_principii_ut_pater_et_spiritus), 'de nominibus quae important relationem principii, ut pater et spiritus', 'of names that imply the relation of principle, as Father and Spirit').
st_sense(sensus(quantum_ad_verba), 'quantum ad verba', 'as to the words').
st_sense(sensus(quantum_ad_sensum), 'quantum ad sensum', 'as to the sense').
st_sense(sensus(de_quiete_quae_processionem_excluderet), 'de quiete quae processionem excluderet', 'of a rest that would exclude procession').
st_sense(sensus(de_quiete_qua_amor_amantis_quiescit_in_amato_vel_quantum_ad_humanam_naturam_christi), 'de quiete qua amor amantis quiescit in amato, vel quantum ad humanam naturam Christi', 'of the rest whereby the love of the lover rests in the beloved, or as to the human nature of Christ').
st_sense(sensus(si_verbum_acciperetur_secundum_similitudinem_verbi_vocalis), 'si verbum acciperetur secundum similitudinem verbi vocalis', 'if the Word were taken after the similitude of the vocal word').
st_sense(sensus(cum_verbum_accipiatur_secundum_similitudinem_verbi_mentalis), 'cum verbum accipiatur secundum similitudinem verbi mentalis, a quo amor procedit', 'since the Word is taken after the similitude of the mental word, whence love proceeds').
st_sense(sensus(quantum_ad_processionem_a_filio_prout_est_ab_eo), 'quantum ad processionem a filio, prout spiritus sanctus est ab eo', 'as to the procession from the Son, as the Holy Ghost is from Him').
st_sense(sensus(simpliciter_cum_inquantum_est_a_patre_immediate_procedat), 'simpliciter, cum inquantum est a patre immediate procedat', 'simply, since as He is from the Father He proceeds immediately').
st_sense(sensus(si_considerentur_supposita_spirationis), 'si considerentur supposita spirationis', 'if the supposita of the spiration are considered').
st_sense(sensus(si_attendatur_virtus_spirativa), 'si attendatur virtus spirativa', 'if the spirative power is considered').

%   ---------------------------------------------------------------- I q.37

st_name(nomen_amoris, 'hoc nomen amor', 'the name "Love"').
st_name(locutio_pater_et_filius_diligunt_se_spiritu_sancto, 'haec locutio, pater et filius diligunt se spiritu sancto', 'the proposition "the Father and the Son love each other by the Holy Ghost"').
st_name(locutio_pater_sapiens_sapientia_genita, 'haec locutio, pater est sapiens sapientia genita', 'the proposition "the Father is wise by the Wisdom begotten"').
st_name(locutio_pater_spirat_spiritu_sancto, 'haec locutio, pater et filius spirant spiritu sancto', 'the proposition "the Father and the Son spirate by the Holy Ghost"').
st_name(verbum_diligere, 'hoc verbum diligere', 'the word "to love"').
st_noun(the_proper_name_of_the_holy_ghost, 'proprium nomen spiritus sancti', n, 'proper name of the Holy Ghost', the).
st_adjective(predicated_of_each_person_and_of_all_together_in_the_singular, la('de singulis personis et de omnibus in communi singulariter praedicatum', 'de singulis personis et de omnibus in communi singulariter praedicatum', 'de singulis personis et de omnibus in communi singulariter praedicatum'), 'a name predicated in the singular of each person and of all together', 'name predicated in the singular of each person and of all together').
st_adjective(signifying_a_subsisting_person, la('personam subsistentem significans', 'personam subsistentem significans', 'personam subsistentem significans'), 'a name signifying a subsisting person', 'name signifying a subsisting person').
st_adjective(signifying_one_proceeding_from_the_father_and_the_son, la('aliquem a patre et filio procedentem significans', 'aliquem a patre et filio procedentem significans', 'aliquem a patre et filio procedentem significans'), 'a name signifying one proceeding from the Father and the Son', 'name signifying one proceeding from the Father and the Son').
st_adjective(signifying_the_mutual_love_of_the_father_and_the_son, la('mutuum amorem patris et filii significans', 'mutuum amorem patris et filii significans', 'mutuum amorem patris et filii significans'), 'a name signifying the mutual Love of the Father and the Son', 'name signifying the mutual Love of the Father and the Son').
st_adjective(loving, la('amans', 'amans', 'amans'), 'loving', 'one that loves').
st_adjective(having_a_love_proceeding_from_him, la('amorem ab eo procedentem habens', 'amorem ab eo procedentem habens', 'amorem ab eo procedentem habens'), 'such that a love proceeds from Him', 'one from whom a love proceeds').
st_adjective(used_to_express_the_relation_of_the_one_proceeding_by_way_of_love_to_its_principle, la('ad exprimendam habitudinem eius quod per modum amoris procedit ad suum principium usurpatum', 'ad exprimendam habitudinem eius quod per modum amoris procedit ad suum principium usurpatum', 'ad exprimendam habitudinem eius quod per modum amoris procedit ad suum principium usurpatum'), 'a name used to express the relation to its principle of what proceeds by way of love', 'name used to express the relation to its principle of what proceeds by way of love').
st_adjective(naming_the_lovers_from_the_love_proceeding_with_to_love_taken_notionally, la('diligentes ab amore procedente denominans, diligere notionaliter sumpto', 'diligentes ab amore procedente denominans, diligere notionaliter sumpto', 'diligentes ab amore procedente denominans, diligere notionaliter sumpto'), 'a proposition naming the lovers from the Love proceeding, "to love" being taken notionally', 'proposition naming the lovers from the Love proceeding').
st_adjective(loving_himself_by_the_holy_ghost, la('se spiritu sancto diligens', 'se spiritu sancto diligens', 'se spiritu sancto diligens'), 'such as to love Himself by the Holy Ghost', 'one that loves Himself by the Holy Ghost').
st_adjective(taken_notionally_as_well_as_essentially_unlike_to_be_wise, la('non solum essentialiter sed etiam notionaliter sumptum, non sicut esse sapientem', 'non solum essentialiter sed etiam notionaliter sumptum, non sicut esse sapientem', 'non solum essentialiter sed etiam notionaliter sumptum, non sicut esse sapientem'), 'taken not only essentially but also notionally, unlike "to be wise"', 'word taken not only essentially but also notionally').
st_adjective(including_a_determinate_effect_from_which_its_principle_is_named, la('determinatum effectum includens, a quo principium eius denominari potest', 'determinatum effectum includens, a quo principium eius denominari potest', 'determinatum effectum includens, a quo principium eius denominari potest'), 'a word whose idea includes a determined effect, from which its principle may be denominated', 'word whose idea includes a determined effect').
st_sense(sensus(secundum_quod_amor_essentialiter_sumitur), 'secundum quod amor essentialiter sumitur', 'as love is taken essentially').
st_sense(sensus(secundum_quod_amor_personaliter_sumitur), 'secundum quod amor personaliter sumitur', 'as love is taken personally').
st_sense(sensus(de_amore_in_nobis_qui_manet_in_amante_ut_accidens), 'de amore in nobis, qui manet in amante, non tamen subsistens', 'of love in us, which abides in the lover, but does not subsist').
st_sense(sensus(de_amore_in_deo_qui_est_subsistens), 'de amore in Deo, in quo nullum est accidens, qui est subsistens', 'of love in God, in whom there is no accident, which subsists').
st_sense(sensus(de_amante_ut_a_quo_procedit_amor), 'de amante ut a quo procedit amor', 'of a lover as that from which love proceeds').
st_sense(sensus(de_amante_essentialiter_ut_amor_procedens), 'de amante essentialiter, ut amor procedens', 'of one who loves essentially, as the Love proceeding').

%   ---------------------------------------------------------------- I q.38

st_name(nomen_doni, 'hoc nomen donum', 'the name "Gift"').
st_adjective(implying_a_distinction_in_god, la('distinctionem in divinis importans', 'distinctionem in divinis importans', 'distinctionem in divinis importans'), 'a name importing a distinction in God', 'name importing a distinction in God').
st_adjective(said_of_the_divine_essence, la('de essentia divina dictus', 'de essentia divina dictus', 'de essentia divina dictus'), 'a name said of the divine essence', 'name said of the divine essence').
st_adjective(implying_subjection, la('subiectionem importans', 'subiectionem importans', 'subiectionem importans'), 'a name implying subjection', 'name implying subjection').
st_adjective(naming_nothing_else_than_the_holy_ghost, la('nihil aliud quam spiritum sanctum nominans', 'nihil aliud quam spiritum sanctum nominans', 'nihil aliud quam spiritum sanctum nominans'), 'a name naming nothing else than the Holy Ghost', 'name naming nothing else than the Holy Ghost').
st_adjective(implying_an_aptitude_to_be_given_by_one_whose_it_is_by_origin, la('aptitudinem importans ut detur ab eo cuius est per originem', 'aptitudinem importans ut detur ab eo cuius est per originem', 'aptitudinem importans ut detur ab eo cuius est per originem'), 'a name importing an aptitude to be given by one to whom it belongs by origin', 'name importing an aptitude to be given by one to whom it belongs by origin').
st_adjective(given_to_us, la('nobis datus', 'nobis datus', 'nobis datus'), 'given to us', 'one given to us').
st_adjective(signifying_a_property_of_the_holy_ghost, la('proprietatem aliquam spiritus sancti significans', 'proprietatem aliquam spiritus sancti significans', 'proprietatem aliquam spiritus sancti significans'), 'a name signifying a property of the Holy Ghost', 'name signifying a property of the Holy Ghost').
st_adjective(signifying_proceeding_from_the_father_and_the_son, la('a patre et filio procedere significans', 'a patre et filio procedere significans', 'a patre et filio procedere significans'), 'a name signifying proceeding from the Father and the Son', 'name signifying proceeding from the Father and the Son').
st_adjective(signifying_love_as_the_first_gift, la('amorem ut primum donum significans', 'amorem ut primum donum significans', 'amorem ut primum donum significans'), 'a name signifying love as the first gift', 'name signifying love as the first gift').
st_adjective(properly_called_gift_as_proceeding_as_love_though_the_son_is_also_given, la('proprie donum dictus, quia ut amor procedit, licet etiam filius detur', 'proprie donum dictus, quia ut amor procedit, licet etiam filius detur', 'proprie donum dictus, quia ut amor procedit, licet etiam filius detur'), 'properly called Gift, as proceeding as love, although the Son, too, is given', 'one properly called Gift').
st_sense(sensus(prout_donum_est_dantis_per_modum_identitatis), 'prout donum est dantis per modum identitatis', 'as the gift is the giver''s by way of identity').
st_sense(sensus(prout_donum_est_dantis_per_originem_tantum), 'prout donum est dantis per originem tantum', 'as the gift is the giver''s by origin only').
st_sense(sensus(prout_donum_dicitur_per_modum_identitatis), 'primo modo, prout donum est dantis per modum identitatis', 'in the first way, as the gift is the giver''s by way of identity').
st_sense(sensus(prout_donum_dicitur_dantis_per_originem), 'tertio modo, prout donum dicitur dantis per originem', 'in the third way, as the gift is said to be the giver''s by origin').
st_sense(sensus(prout_donum_est_alicuius_ut_possessio_vel_servus), 'prout donum est alicuius ut possessio vel servus', 'as a gift is someone''s as a possession or a servant').
st_sense(sensus(secundum_quod_donum_est_nomen_personale_quod_originem_tantum_importat), 'secundum quod donum est nomen personale, quod originem tantum importat', 'as gift is a personal name, which imports origin only').
st_sense(sensus(quantum_ad_dationem_in_actu), 'quantum ad dationem in actu', 'as to actual giving').
st_sense(sensus(quantum_ad_aptitudinem_ut_possit_dari), 'quantum ad aptitudinem ut possit dari', 'as to the aptitude to be given').
st_sense(sensus(antequam_detur_cum_donum_non_importet_dationem_in_actu), 'antequam detur, cum donum non importet dationem in actu', 'before it is given, as gift does not imply actual giving').
st_sense(sensus(si_donum_diceretur_tantum_ex_eo_quod_datur), 'si donum diceretur tantum ex eo quod datur', 'if gift were so called only from being given').
st_sense(sensus(cum_proprie_dicatur_donum_qui_procedit_ut_amor), 'cum proprie dicatur donum qui a patre procedit ut amor', 'since He is properly called Gift who proceeds from the Father as love').
st_sense(sensus(postquam_iam_datum_est), 'postquam iam datum est', 'after it has been given').

%   ---------------------------------------------------------------- I q.39

st_name(appropriatio_augustini_unitas_aequalitas_concordia, 'appropriatio Augustini: in patre unitas, in filio aequalitas, in spiritu sancto concordia', 'Augustine''s appropriation of unity to the Father, equality to the Son, concord to the Holy Ghost').
st_name(appropriatio_hilarii, 'appropriatio Hilarii: aeternitas in patre, species in imagine, usus in munere', 'Hilary''s appropriation of eternity to the Father, species to the Image, use to the Gift').
st_name(appropriatio_potentiae_sapientiae_bonitatis, 'appropriatio potentiae patri, sapientiae filio, bonitatis spiritui sancto', 'the appropriation of power to the Father, wisdom to the Son, goodness to the Holy Ghost').
st_name(appropriationes_doctorum, 'essentialia a sacris doctoribus personis attributa', 'the essential attributes ascribed to the persons by the holy doctors').
st_name(attributa_essentialia, 'essentialia attributa', 'the essential attributes').
st_name(essentia_divina, 'essentia divina', 'the divine essence').
st_name(locutio_deus_est_trinitas, 'haec locutio: Deus est Trinitas', 'the proposition "God is the Trinity"').
st_name(locutio_deus_genuit_deum, 'haec locutio: Deus genuit Deum', 'the proposition "God begot God"').
st_name(locutio_deus_pater_genuit_alterum_se, 'haec locutio: Deus pater genuit alterum se', 'the proposition "God the Father begot another Himself"').
st_name(locutio_essentia_de_essentia, 'haec locutio: essentia de essentia', 'the proposition "essence from essence"').
st_name(locutio_essentia_est_generans, 'haec locutio: essentia est generans', 'the proposition "the essence is begetting"').
st_name(locutio_essentia_est_res_generans, 'haec locutio: essentia est res generans', 'the proposition "the essence is a thing begetting"').
st_name(locutio_essentia_generat_essentiam, 'haec locutio: essentia generat essentiam', 'the proposition "essence begets essence"').
st_name(locutio_genuit_deum_qui_non_est_deus_pater, 'haec locutio: Deus genuit Deum qui non est Deus pater', 'the proposition "God begot God who is not God the Father"').
st_name(locutio_genuit_se_deum_vel_alium_deum, 'haec locutio: Deus genuit se Deum vel alium Deum', 'the proposition "God begot either Himself God or another God"').
st_name(locutio_in_ipso, 'hoc quod dicitur: in ipso', 'the words "in Him"').
st_name(locutio_pater_est_deus_generans_et_filius_deus_non_generans, 'haec locutio: pater est Deus generans, et filius est Deus non generans', 'the proposition "the Father is God begetting and the Son is God not begetting"').
st_name(locutio_sunt_duo_dii, 'haec locutio: sunt duo dii', 'the proposition "there are two Gods"').
st_name(locutio_tres_personae_unius_essentiae, 'haec locutio: tres personae sunt unius essentiae', 'the proposition "the three persons are of one essence"').
st_name(nomen_res, 'hoc nomen res', 'the word "thing"').
st_name(tres_personae, 'pater et filius et spiritus sanctus', 'the Father, the Son and the Holy Ghost').
st_name(veritas_liber_vitae_qui_est, 'veritas, liber vitae, et hoc quod dico qui est', 'truth, the book of life, and "He who is"').
st_name(virtus, 'virtus', 'virtue').
st_adjective(a_singular_term_signifying_the_essence, la('terminus singularis essentiam significans', 'terminus singularis essentiam significans', 'terminus singularis essentiam significans'), 'a singular term signifying the essence', 'singular term signifying the essence').
st_adjective(able_to_stand_for_a_person, la('potens supponere pro persona', 'potens supponere pro persona', 'potens supponere pro persona'), 'able to stand for a person', 'term able to stand for a person').
st_adjective(able_to_stand_for_the_father, la('potens supponere pro persona patris', 'potens supponere pro persona patris', 'potens supponere pro persona patris'), 'able to stand for the person of the Father', 'term able to stand for the person of the Father').
st_adjective(appropriated_to_the_son_and_the_holy_ghost, la('filio et spiritui sancto appropriata', 'filio et spiritui sancto appropriata', 'filio et spiritui sancto appropriata'), 'appropriated to the Son and to the Holy Ghost', 'thing appropriated to the Son and the Holy Ghost').
st_adjective(appropriating_what_has_likeness_with_the_personal_properties, la('appropriatio eorum quae similitudinem habent cum propriis personarum', 'appropriatio eorum quae similitudinem habent cum propriis personarum', 'appropriatio eorum quae similitudinem habent cum propriis personarum'), 'an appropriation of what has a likeness to the properties of the persons', 'appropriation of what has a likeness to the properties of the persons').
st_adjective(appropriating_what_pertains_to_essence_and_operation, la('appropriatio eorum quae ad essentiam et operationem pertinent', 'appropriatio eorum quae ad essentiam et operationem pertinent', 'appropriatio eorum quae ad essentiam et operationem pertinent'), 'an appropriation of what belongs to essence and operation', 'appropriation of what belongs to essence and operation').
st_adjective(ascribed_by_the_apostle_to_christ_as_the_power_and_wisdom_of_god, la('ab apostolo Christo ascripta, Dei virtutem et Dei sapientiam', 'ab apostolo Christo ascripta, Dei virtutem et Dei sapientiam', 'ab apostolo Christo ascripta, Dei virtutem et Dei sapientiam'), 'ascribed by the Apostle to Christ, "the power of God and the wisdom of God"', 'thing ascribed by the Apostle to Christ').
st_adjective(attributing_to_the_essence_what_distinguishes_the_persons, la('essentiae attribuens id quo personae distinguuntur', 'essentiae attribuens id quo personae distinguuntur', 'essentiae attribuens id quo personae distinguuntur'), 'such as to attribute to the essence that by which the persons are distinguished', 'proposition attributing to the essence what distinguishes the persons').
st_adjective(construing_the_genitive_as_designating_the_form, la('in qua genitivus construitur in designatione formae', 'in qua genitivus construitur in designatione formae', 'in qua genitivus construitur in designatione formae'), 'one in which the genitive designates the form', 'proposition whose genitive designates the form').
st_adjective(denominating_one_person_by_what_is_appropriated_to_another, la('unam personam denominans per id quod appropriatur alteri', 'unam personam denominans per id quod appropriatur alteri', 'unam personam denominans per id quod appropriatur alteri'), 'such as to denominate one person by what is appropriated to another', 'appropriation denominating one person by what is appropriated to another').
st_adjective(denoting_god_as_containing_things_by_his_goodness, la('Deum denotans ut res sua bonitate continentem', 'Deum denotans ut res sua bonitate continentem', 'Deum denotans ut res sua bonitate continentem'), 'an expression denoting God as containing things by His goodness', 'expression denoting God as containing things by His goodness').
st_adjective(fittingly_appropriated_to_the_persons, la('convenienter personis appropriata', 'convenienter personis appropriata', 'convenienter personis appropriata'), 'fittingly appropriated to the persons', 'thing fittingly appropriated to the persons').
st_adjective(rightly_said_of_god, la('de Deo recte dicta', 'de Deo recte dicta', 'de Deo recte dicta'), 'rightly said of God', 'thing rightly said of God').
st_adjective(fittingly_made, la('convenienter facta', 'convenienter facta', 'convenienter facta'), 'fittingly made', 'thing fittingly made').
st_adjective(following_the_fourfold_consideration_of_god_taken_from_creatures, la('quadruplicem Dei considerationem ex creaturis sumptam sequens', 'quadruplicem Dei considerationem ex creaturis sumptam sequens', 'quadruplicem Dei considerationem ex creaturis sumptam sequens'), 'such as to follow the fourfold consideration of God taken from creatures', 'thing following the fourfold consideration of God taken from creatures').
st_adjective(generated, la('genita', 'genita', 'genita'), 'generated', 'thing generated').
st_adjective(generating_or_spirating_the_deity, la('deitatem generans vel spirans', 'deitatem generans vel spirans', 'deitatem generans vel spirans'), 'one that begets or spirates the Godhead', 'one begetting or spirating the Godhead').
st_adjective(giving_occasion_of_error, la('erroris occasionem dans', 'erroris occasionem dans', 'erroris occasionem dans'), 'such as to give occasion of error', 'thing giving occasion of error').
st_adjective(having_only_one_supposit_of_its_nature, la('unum tantum suppositum suae naturae habens', 'unum tantum suppositum suae naturae habens', 'unum tantum suppositum suae naturae habens'), 'such as to have only one supposit of its nature', 'thing having only one supposit of its nature').
st_adjective(having_the_persons_predicated_of_it_by_identity, la('de quo personae per identitatem praedicantur', 'de quo personae per identitatem praedicantur', 'de quo personae per identitatem praedicantur'), 'such that the persons are predicated of it by identity', 'term of which the persons are predicated by identity').
st_adjective(having_the_persons_predicated_of_it_only_accidentally, la('de quo personae non nisi accidentaliter praedicantur', 'de quo personae non nisi accidentaliter praedicantur', 'de quo personae non nisi accidentaliter praedicantur'), 'such that the persons are predicated of it only accidentally', 'term of which the persons are predicated only accidentally').
st_adjective(implying_being_from_a_principle, la('esse ab alio importantia', 'esse ab alio importantia', 'esse ab alio importantia'), 'such as to imply being from another', 'thing implying being from another').
st_adjective(implying_that_there_are_two_gods, la('duos deos esse importans', 'duos deos esse importans', 'duos deos esse importans'), 'such as to imply that there are two Gods', 'proposition implying that there are two Gods').
st_adjective(importing_the_relation_of_final_cause, la('habitudinem causae finalis importans', 'habitudinem causae finalis importans', 'habitudinem causae finalis importans'), 'an expression importing the relation of final cause', 'expression importing the relation of final cause').
st_adjective(in_the_son_who_is_generated, la('in filio, qui generatur, existens', 'in filio, qui generatur, existens', 'in filio, qui generatur, existens'), 'within the generated Son', 'thing within the generated Son').
st_adjective(in_which_god_stands_for_a_person_by_reason_of_the_notional_act, la('in qua hoc nomen Deus ratione actus notionalis pro persona supponit', 'in qua hoc nomen Deus ratione actus notionalis pro persona supponit', 'in qua hoc nomen Deus ratione actus notionalis pro persona supponit'), 'one in which "God", by reason of the notional act, stands for a person', 'proposition in which "God" stands for a person by reason of the notional act').
st_adjective(more_manifest_to_our_reason_than_the_personal_properties, la('nobis secundum rationem magis manifesta quam propria personarum', 'nobis secundum rationem magis manifesta quam propria personarum', 'nobis secundum rationem magis manifesta quam propria personarum'), 'more manifest to our reason than the properties of the persons', 'thing more manifest to our reason than the properties of the persons').
st_adjective(posterior_in_our_understanding_to_what_is_proper_to_the_persons, la('secundum modum intelligendi posteriora proprio personae', 'secundum modum intelligendi posteriora proprio personae', 'secundum modum intelligendi posteriora proprio personae'), 'posterior, in our mode of understanding, to what is proper to the person', 'thing posterior in our understanding to what is proper to the person').
st_adjective(predicated_of_the_father, la('de patre praedicatum', 'de patre praedicatum', 'de patre praedicatum'), 'predicated of the Father', 'term predicated of the Father').
st_adjective(predicated_of_the_three_persons_in_the_plural, la('de tribus personis pluraliter praedicatum', 'de tribus personis pluraliter praedicatum', 'de tribus personis pluraliter praedicatum'), 'predicated of the three persons in the plural', 'name predicated of the three persons in the plural').
st_adjective(predicated_of_the_three_persons_in_the_singular, la('de tribus personis singulariter praedicatum', 'de tribus personis singulariter praedicatum', 'de tribus personis singulariter praedicatum'), 'predicated of the three persons in the singular', 'name predicated of the three persons in the singular').
st_adjective(predicating_of_the_essence_the_three_persons_really_identical_with_it, la('de essentia tres personas sibi realiter idem praedicans', 'de essentia tres personas sibi realiter idem praedicans', 'de essentia tres personas sibi realiter idem praedicans'), 'such as to predicate of the essence the three persons really identical with it', 'proposition predicating of the essence the three persons really identical with it').
st_adjective(professed_in_augustines_credimus_unum_deum, la('in verbis Augustini professa: credimus unum Deum unam esse divini nominis Trinitatem', 'in verbis Augustini professa: credimus unum Deum unam esse divini nominis Trinitatem', 'in verbis Augustini professa: credimus unum Deum unam esse divini nominis Trinitatem'), 'professed in Augustine''s "we believe that one God is one divinely named Trinity"', 'proposition professed by Augustine').
st_adjective(professed_in_the_creed, la('in symbolo professa', 'in symbolo professa', 'in symbolo professa'), 'professed in the Creed', 'proposition professed in the Creed').
st_adjective(related_to_the_three_persons_as_a_common_term_to_its_inferiors, la('ad tres personas se habens sicut commune ad inferiora', 'ad tres personas se habens sicut commune ad inferiora', 'ad tres personas se habens sicut commune ad inferiora'), 'related to the three persons as a common term to its inferiors', 'term related to the persons as a common term to its inferiors').
st_adjective(rendering_the_hebrew_elohim, la('Hebraicum Elohim reddens', 'Hebraicum Elohim reddens', 'Hebraicum Elohim reddens'), 'a rendering of the Hebrew "Elohim"', 'rendering of the Hebrew "Elohim"').
st_adjective(said_of_the_lord_in_the_words_deus_unus_est, la('de domino dictum in verbis: Deus unus est', 'de domino dictum in verbis: Deus unus est', 'de domino dictum in verbis: Deus unus est'), 'said of the Lord in the words "is one God"', 'name said of the Lord in the words "is one God"').
st_adjective(said_when_we_say_the_person_of_the_father, la('id quod dicitur cum dicimus personam patris', 'id quod dicitur cum dicimus personam patris', 'id quod dicitur cum dicimus personam patris'), 'that which is said when we say "the person of the Father"', 'thing said when we say "the person of the Father"').
st_adjective(saying_no_more_than_that_they_are_of_one_nature, la('nihil plus dicens quam tres personas esse unius naturae', 'nihil plus dicens quam tres personas esse unius naturae', 'nihil plus dicens quam tres personas esse unius naturae'), 'such as to say no more than that they are of one nature', 'proposition saying no more than that they are of one nature').
st_adjective(saying_that_something_generates_itself, la('aliquid generare seipsum dicens', 'aliquid generare seipsum dicens', 'aliquid generare seipsum dicens'), 'such as to say that something begets itself', 'proposition saying that something begets itself').
st_adjective(saying_that_the_person_is_of_the_essence, la('personam esse essentiae dicens', 'personam esse essentiae dicens', 'personam esse essentiae dicens'), 'such as to say that the person is of the essence', 'proposition saying that the person is of the essence').
st_adjective(signifying_by_way_of_form, la('per modum formae significantia', 'per modum formae significantia', 'per modum formae significantia'), 'such as to signify by way of form', 'thing signifying by way of form').
st_adjective(signifying_one_having_deity, la('habentem deitatem significans', 'habentem deitatem significans', 'habentem deitatem significans'), 'a name signifying one that has Godhead', 'name signifying one that has Godhead').
st_adjective(signifying_personality_which_is_threefold_in_god, la('personalitatem significans, quae in divinis triplex est', 'personalitatem significans, quae in divinis triplex est', 'personalitatem significans, quae in divinis triplex est'), 'a name signifying personality, of which there are three in God', 'name signifying personality').
st_adjective(signifying_the_essence_as_an_abstract_form, la('essentiam ut formam abstractam significans', 'essentiam ut formam abstractam significans', 'essentiam ut formam abstractam significans'), 'a name signifying the essence as an abstract form', 'name signifying the essence as an abstract form').
st_adjective(signifying_the_essence_as_in_one_having_it, la('essentiam ut in habente ipsam significans', 'essentiam ut in habente ipsam significans', 'essentiam ut in habente ipsam significans'), 'a name signifying the essence as in one that has it', 'name signifying the essence as in one that has it').
st_adjective(signifying_the_essence_as_other_than_the_person, la('aliud esse essentiam quam personam significans', 'aliud esse essentiam quam personam significans', 'aliud esse essentiam quam personam significans'), 'such as to signify that the essence is other than the person', 'proposition signifying the essence as other than the person').
st_adjective(signifying_the_essence_otherwise_than_the_name_god, la('essentiam alio modo significans quam hoc nomen Deus', 'essentiam alio modo significans quam hoc nomen Deus', 'essentiam alio modo significans quam hoc nomen Deus'), 'a name signifying the essence in another mode than the name "God"', 'name signifying the essence in another mode than "God"').
st_adjective(signifying_the_essence_substantively, la('essentiam substantive significans', 'essentiam substantive significans', 'essentiam substantive significans'), 'a name signifying the essence substantively', 'name signifying the essence substantively').
st_adjective(signifying_the_same_as_homousion, la('idem significans quod homousion', 'idem significans quod homousion', 'idem significans quod homousion'), 'a proposition signifying the same as "homoousion"', 'proposition signifying the same as "homoousion"').
st_adjective(standing_for_a_person_only_by_restriction_from_the_predicate, la('pro persona non nisi ex restrictione praedicati supponens', 'pro persona non nisi ex restrictione praedicati supponens', 'pro persona non nisi ex restrictione praedicati supponens'), 'such as to stand for a person only by restriction from the predicate', 'term standing for a person only by restriction from the predicate').
st_adjective(such_that_a_divine_person_is_subject_to_it, la('cui persona divina subiicitur', 'cui persona divina subiicitur', 'cui persona divina subiicitur'), 'such that a divine person is subject to it', 'thing to which a divine person is subject').
st_adjective(such_that_nothing_is_denied_of_it_that_is_affirmed_of_a_person, la('de quo nihil negatur quod de persona affirmatur', 'de quo nihil negatur quod de persona affirmatur', 'de quo nihil negatur quod de persona affirmatur'), 'such that nothing is denied of it that is affirmed of a person', 'thing of which nothing is denied that is affirmed of a person').
st_adjective(such_that_their_appropriation_may_lead_to_error_of_faith, la('quorum appropriatio potest vergere in errorem fidei', 'quorum appropriatio potest vergere in errorem fidei', 'quorum appropriatio potest vergere in errorem fidei'), 'such that their appropriation may verge to error in faith', 'thing whose appropriation may verge to error in faith').
st_adjective(the_same_in_reality_as_a_divine_person, la('idem secundum rem quod persona divina', 'idem secundum rem quod persona divina', 'idem secundum rem quod persona divina'), 'the same in reality as a divine person', 'thing the same in reality as a divine person').
st_adjective(the_same_in_reality_as_its_supposit, la('idem secundum rem quod suum suppositum', 'idem secundum rem quod suum suppositum', 'idem secundum rem quod suum suppositum'), 'the same in reality as its supposit', 'thing the same in reality as its supposit').
st_adjective(three_by_substance, la('per substantiam tria', 'per substantiam tria', 'per substantiam tria'), 'three by substance', 'ones three by substance').
st_adjective(to_be_appropriated_to_the_father, la('patri appropriandum', 'patri appropriandum', 'patri appropriandum'), 'to be appropriated to the Father', 'thing to be appropriated to the Father').
st_adjective(verified_of_no_supposit_of_the_divine_nature, la('pro nullo supposito naturae divinae verificabilis', 'pro nullo supposito naturae divinae verificabilis', 'pro nullo supposito naturae divinae verificabilis'), 'such as to be verified of no supposit of the divine nature', 'proposition verified of no supposit of the divine nature').
st_sense(sensus(si_idem_essent_et_secundum_rem_et_secundum_modum_significandi), 'si Deus et essentia idem essent et secundum rem et secundum modum significandi', 'if God and the essence were the same both in reality and in mode of signifying').
st_sense(sensus(cum_idem_sint_secundum_rem_sed_alio_modo_significent), 'cum idem sint secundum rem, sed alio modo significent', 'since they are the same in reality, but signify in another mode').
st_sense(sensus(de_termino_qui_per_se_supponit_pro_persona), 'de termino qui per se supponit pro persona, ut homo', 'of a term which of itself stands for a person, as "man"').
st_sense(sensus(de_termino_qui_per_se_stat_pro_essentia), 'de termino qui per se stat pro essentia, ut Deus', 'of a term which of itself stands for the essence, as "God"').
st_sense(sensus(quasi_sit_ibi_subiectio_secundum_rem), 'quasi sit ibi aliqua suppositio vel subiectio secundum rem', 'as if there were some subjection there in reality').
st_sense(sensus(de_his_quae_sunt_idem_re_et_ratione), 'de his quae sunt idem re et ratione', 'of things the same in reality and in reason').
st_sense(sensus(de_his_quae_sunt_idem_re_sed_differunt_secundum_intelligentiae_rationem), 'de his quae sunt idem re, sed differunt secundum intelligentiae rationem', 'of things the same in reality but differing in their intelligible ratio').
st_sense(sensus(secundum_modum_nominandi_ex_rebus_creatis), 'secundum modum nominandi ex rebus creatis sumptum', 'according to the mode of naming taken from creatures').
st_sense(sensus(substantia_sumpta_pro_hypostasi), 'substantia sumpta pro hypostasi', '"substance" taken for hypostasis').
st_sense(sensus(substantia_sumpta_pro_essentia), 'substantia sumpta pro essentia', '"substance" taken for essence').
st_sense(sensus(quantum_ad_haec_verba), 'quantum ad haec verba', 'as to these words').
st_sense(sensus(quantum_ad_hunc_sensum), 'quantum ad hunc sensum', 'as to this sense').
st_sense(sensus(nisi_aliquid_addatur_ad_designationem_essentiae), 'nisi aliquid addatur ad designationem essentiae', 'unless something is added to designate the essence').
st_sense(sensus(cum_aliquid_additur_ad_designationem_essentiae), 'cum aliquid additur ad designationem essentiae, ut unius', 'when something is added to designate the essence, as "one"').
st_sense(sensus(male_intelligentibus), 'male intelligentibus', 'to those who understand it ill').
st_sense(sensus(bene_intelligentibus), 'bene intelligentibus', 'to those who understand it well').
st_sense(sensus(de_eo_quod_essentiam_adiective_significat), 'de eo quod essentiam adiective significat, ut habens deitatem', 'of what signifies the essence adjectively, as "having Godhead"').
st_sense(sensus(de_eo_quod_essentiam_substantive_significat), 'de eo quod essentiam substantive significat, ut Deus', 'of what signifies the essence substantively, as "God"').
st_sense(sensus(secundum_modum_loquendi_linguae_hebraeae), 'secundum modum loquendi linguae Hebraeae', 'according to the manner of speech of the Hebrew tongue').
st_sense(sensus(secundum_modum_loquendi_nostrum), 'secundum modum loquendi nostrum', 'according to our manner of speech').
st_sense(sensus(secundum_quod_res_pertinet_ad_relationem), 'secundum quod res pertinet ad relationem', 'as "thing" pertains to relation').
st_sense(sensus(secundum_quod_res_pertinet_ad_substantiam), 'secundum quod res pertinet ad substantiam', 'as "thing" pertains to substance').
st_sense(sensus(quantum_ad_hoc_quod_forma_significata_non_multiplicatur), 'quantum ad hoc quod forma significata non multiplicatur', 'as to the form signified not being multiplied').
st_sense(sensus(quantum_ad_hoc_quod_forma_significata_invenitur_in_pluribus_suppositis), 'quantum ad hoc quod forma significata invenitur in pluribus suppositis', 'as to the form signified being found in several supposits').
st_sense(sensus(ut_exponatur_per_concreta_vel_personalia), 'ut exponatur per nomina concreta vel personalia', 'as expounded by concrete or personal names').
st_sense(sensus(ut_extendatur_secundum_proprietatem_locutionis), 'ut extendatur secundum proprietatem locutionis', 'as extended according to the propriety of speech').
st_sense(sensus(ubi_generatum_accipit_naturam_aliam_numero), 'ubi generatum accipit naturam aliam numero', 'where the generated receives a nature other in number').
st_sense(sensus(ubi_genitus_accipit_eandem_naturam_numero), 'ubi genitus accipit eandem naturam numero quam generans habet', 'where the begotten receives the same nature in number as the begetter has').
st_sense(sensus(de_eo_quod_praedicatur_sicut_universale_de_particulari), 'de eo quod praedicatur sicut universale de particulari', 'of what is predicated as a universal of a particular').
st_sense(sensus(de_eo_quod_praedicatur_per_modum_identitatis_cum_diverso_modo_significandi), 'de eo quod praedicatur per modum identitatis, cum diverso modo significandi', 'of what is predicated by way of identity, with a different mode of signifying').
st_sense(sensus(quantum_ad_deitatem_generando_et_spirando_communicandam), 'quantum ad deitatem generando et spirando communicandam', 'as to communicating the Godhead by begetting and spirating').
st_sense(sensus(quantum_ad_deitatem_ipsam_generandam_vel_spirandam), 'quantum ad deitatem ipsam generandam vel spirandam', 'as to begetting or spirating the Godhead itself').
st_sense(sensus(si_appropriarentur_ut_eis_esse_propria_asserantur), 'si sic appropriarentur ut eis esse propria asserantur', 'if they were so appropriated as to be asserted proper to them').
st_sense(sensus(si_appropriantur_ad_manifestandum_personas), 'si appropriantur ad manifestandum personas per viam similitudinis vel dissimilitudinis', 'if they are appropriated to manifest the persons by way of likeness or unlikeness').
st_sense(sensus(si_sic_appropriarentur_quod_essent_eis_propria), 'si sic appropriarentur quod essent eis propria', 'if they were so appropriated as to be proper to them').
st_sense(sensus(si_appropriantur_ut_manifestent_personas), 'si appropriantur ut manifestent personas', 'if they are appropriated so as to manifest the persons').
st_sense(sensus(secundum_rationem_propriam_attributi), 'secundum rationem propriam attributi', 'according to the attribute''s own ratio').
st_sense(sensus(inquantum_habet_rationem_appropriati), 'inquantum habet rationem appropriati', 'inasmuch as it has the nature of the appropriated').
st_sense(sensus(quantum_ad_communitatem_essentiae_et_operationis), 'quantum ad id quod communiter ad essentiam et operationem pertinent', 'as to what they have in common with essence and operation').
st_sense(sensus(quantum_ad_rationem_qua_similitudinem_habent_cum_propriis_personarum), 'quantum ad rationem qua similitudinem habent cum propriis personarum', 'as to the ratio by which they have a likeness to the properties of the persons').
st_sense(sensus(quia_unumquodque_attribuitur_illi_in_quo_primo_invenitur), 'quia unumquodque attribuitur illi in quo primo invenitur', 'because each is attributed to that in which it is first found').
st_sense(sensus(quasi_una_persona_formaliter_denominetur_per_appropriatum_alteri), 'quasi una persona formaliter denominetur per id quod appropriatur alteri', 'as if one person were formally denominated by what is appropriated to another').
st_sense(sensus(secundum_quod_virtus_dicitur_id_quod_a_potentia_procedit), 'secundum quod virtus dicitur id quod a potentia rei procedit', 'as "virtue" means what proceeds from the power of a thing').
st_sense(sensus(secundum_quod_virtus_dicitur_ipsa_potentia_rei), 'secundum quod virtus dicitur ipsa potentia rei', 'as "virtue" means the power itself of a thing').
st_sense(sensus(si_personae_procederent_ut_ad_finem), 'si personae a patre procederent ut ad finem', 'if the persons proceeded from the Father as towards an end').
st_sense(sensus(cum_personae_non_procedant_ut_ad_finem_sed_naturali_processione), 'cum personae non procedant ut ad finem, sed naturali processione', 'since the persons proceed not as towards an end, but by natural procession').
st_sense(sensus(secundum_quod_appropriantur_filio), 'secundum quod appropriantur filio', 'as they are appropriated to the Son').
st_sense(sensus(secundum_propriam_rationem_essentialiter_sumpta), 'secundum propriam rationem, essentialiter sumpta', 'by their own ratio, taken essentially').

%   ---------------------------------------------------------------- I q.40

st_name(relatio_in_divinis, 'relatio in divinis', 'relation in God').
st_name(relationes_personales, 'relationes personales', 'the personal relations').
st_name(hypostasis_remota_proprietate_personali, 'hypostasis divina remota per intellectum proprietate personali', 'a divine hypostasis with its personal property abstracted by the intellect').
st_name(hypostasis_patris_remota_paternitate, 'hypostasis patris remota paternitate', 'the hypostasis of the Father with paternity removed').
st_name(paternitas_ut_constitutiva_personae, 'paternitas secundum quod est constitutiva personae patris', 'paternity as constituting the person of the Father').
st_name(paternitas_ut_relatio, 'paternitas secundum quod est relatio', 'paternity considered as a relation').
st_name(locutio_quia_generat_est_pater, 'haec locutio: quia generat, est pater', 'the proposition "because He begets, He is Father"').
st_name(filiatio, 'filiatio', 'filiation').
st_name(generatio_activa, 'generatio activa', 'active generation').
st_adjective(multiplied_as_the_persons_are_multiplied, la('multiplicatus sicut personae multiplicantur', 'multiplicatus sicut personae multiplicantur', 'multiplicatus sicut personae multiplicantur'), 'multiplied as the persons are multiplied', 'thing multiplied as the persons are multiplied').
st_adjective(in_a_divine_person, la('in persona divina existens', 'in persona divina existens', 'in persona divina existens'), 'in a divine person', 'thing in a divine person').
st_adjective(such_that_whatever_is_predicated_of_the_person_is_predicated_of_it, la('de quo praedicatur quidquid de persona praedicatur', 'de quo praedicatur quidquid de persona praedicatur', 'de quo praedicatur quidquid de persona praedicatur'), 'such that whatever is predicated of the person is predicated of it', 'thing of which whatever is said of the person is said').
st_adjective(that_by_which_a_divine_person_is_what_it_is, la('id quo persona divina est id quod est', 'id quo persona divina est id quod est', 'id quo persona divina est id quod est'), 'that by which a divine person is what it is', 'thing by which a divine person is what it is').
st_adjective(the_same_in_reality_as_the_divine_essence, la('idem secundum rem quod essentia divina', 'idem secundum rem quod essentia divina', 'idem secundum rem quod essentia divina'), 'the same in reality as the divine essence', 'thing the same in reality as the divine essence').
st_adjective(distinguishing_and_constituting_the_divine_persons, la('personas divinas distinguentia et constituentia', 'personas divinas distinguentia et constituentia', 'personas divinas distinguentia et constituentia'), 'such as to distinguish and constitute the divine persons', 'thing distinguishing and constituting the divine persons').
st_adjective(in_the_genus_of_substance, la('in genere substantiae', 'in genere substantiae', 'in genere substantiae'), 'in the genus of substance', 'thing in the genus of substance').
st_adjective(something_absolute, la('aliquid absolutum', 'aliquid absolutum', 'aliquid absolutum'), 'something absolute', 'absolute thing').
st_adjective(presupposing_distinction, la('distinctionem praesupponentia', 'distinctionem praesupponentia', 'distinctionem praesupponentia'), 'such as to presuppose distinction', 'thing presupposing distinction').
st_adjective(that_which_alone_multiplies_the_trinity, la('id quod solum Trinitatem personarum multiplicat', 'id quod solum Trinitatem personarum multiplicat', 'id quod solum Trinitatem personarum multiplicat'), 'that which alone multiplies the Trinity of the persons', 'thing that alone multiplies the Trinity').
st_adjective(intrinsic_to_the_persons_and_not_common_to_them, la('personis intrinseca et non communia', 'personis intrinseca et non communia', 'personis intrinseca et non communia'), 'intrinsic to the persons and not common to them', 'thing intrinsic to the persons and not common to them').
st_adjective(the_divine_persons_themselves_as_subsisting, la('ipsae personae divinae subsistentes', 'ipsae personae divinae subsistentes', 'ipsae personae divinae subsistentes'), 'the divine persons themselves as subsisting', 'thing that is the subsisting persons themselves').
st_adjective(that_which_distinguishes_least, la('id quod minimum distinguit', 'id quod minimum distinguit', 'id quod minimum distinguit'), 'that which distinguishes the least', 'thing that distinguishes the least').
st_adjective(remaining_in_the_intellect, la('in intellectu remanens', 'in intellectu remanens', 'in intellectu remanens'), 'such as to remain in the intellect', 'thing remaining in the intellect').
st_adjective(that_to_which_something_is_added, la('id ad quod persona se habet ex additione', 'id ad quod persona se habet ex additione', 'id ad quod persona se habet ex additione'), 'that to which the person is related by way of addition', 'thing to which the person is related by way of addition').
st_adjective(that_by_which_the_father_is_someone, la('id quo pater est aliquis', 'id quo pater est aliquis', 'id quo pater est aliquis'), 'that by which the Father is someone', 'thing by which the Father is someone').
st_adjective(someone, la('aliquis', 'aliquis', 'aliquis'), 'someone', 'someone').
st_adjective(remaining_as_unbegotten, la('ut ingenita remanens', 'ut ingenita remanens', 'ut ingenita remanens'), 'such as to remain as unbegotten', 'thing remaining as unbegotten').
st_adjective(deprived_of_that_by_which_the_person_has_all_it_has, la('privata eo quo persona habet quidquid habet', 'privata eo quo persona habet quidquid habet', 'privata eo quo persona habet quidquid habet'), 'deprived of that by which the person has all it has', 'thing deprived of that by which the person has all it has').
st_adjective(a_hypostasis_whose_constituting_relation_is_removed, la('hypostasis cuius relatio constituens removetur', 'hypostasis cuius relatio constituens removetur', 'hypostasis cuius relatio constituens removetur'), 'a hypostasis whose constituting relation is removed', 'hypostasis whose constituting relation is removed').
st_adjective(the_personal_property_of_a_proceeding_person, la('proprietas personalis personae procedentis', 'proprietas personalis personae procedentis', 'proprietas personalis personae procedentis'), 'a personal property of a proceeding person', 'personal property of a proceeding person').
st_adjective(understood_before_the_notional_act, la('actui notionali praeintellecta', 'actui notionali praeintellecta', 'actui notionali praeintellecta'), 'understood before the notional act', 'thing understood before the notional act').
st_adjective(a_relation_founded_on_an_action, la('relatio super actione fundata', 'relatio super actione fundata', 'relatio super actione fundata'), 'a relation founded on an action', 'relation founded on an action').
st_adjective(understood_after_the_nativity, la('post nativitatem intellecta', 'post nativitatem intellecta', 'post nativitatem intellecta'), 'understood after birth', 'thing understood after birth').
st_adjective(constituting_the_person_whose_operation_generation_is, la('constituens personam cuius operatio est generatio', 'constituens personam cuius operatio est generatio', 'constituens personam cuius operatio est generatio'), 'such as to constitute the person whose operation generation is', 'thing constituting the person whose operation generation is').
st_adjective(constituting_the_person_that_acts, la('personam agentem constituens', 'personam agentem constituens', 'personam agentem constituens'), 'such as to constitute the person acting', 'thing constituting the person acting').
st_adjective(a_relation_as_such_founded_on_the_act, la('relatio, inquantum huiusmodi, super actum fundata', 'relatio, inquantum huiusmodi, super actum fundata', 'relatio, inquantum huiusmodi, super actum fundata'), 'a relation, as such, founded upon the act', 'relation founded as such upon the act').
st_adjective(proceeding_from_the_person_of_the_father, la('a persona patris progrediens', 'a persona patris progrediens', 'a persona patris progrediens'), 'such as to proceed from the person of the Father', 'thing proceeding from the person of the Father').
st_adjective(presupposing_the_personal_property_of_the_father, la('proprietatem personalem patris praesupponens', 'proprietatem personalem patris praesupponens', 'proprietatem personalem patris praesupponens'), 'such as to presuppose the personal property of the Father', 'thing presupposing the personal property of the Father').
st_sense(sensus(de_eo_quod_est_in_alio_ut_res_in_re_alia), 'de eo quod est in alio ut res in re alia', 'of what is in another as one thing in another thing').
st_sense(sensus(de_eo_quod_est_in_alio_secundum_modum_significandi_sicut_forma_in_supposito), 'de eo quod est in alio, per modum identitatis, secundum modum significandi sicut forma in supposito', 'of what is in another by way of identity, yet in the mode of signifying as a form in its supposit').
st_sense(sensus(de_his_quae_sunt_idem_re_et_modo_significandi), 'de his quae sunt idem re et modo significandi', 'of things the same in reality and in mode of signifying').
st_sense(sensus(de_his_quae_sunt_idem_re_sed_diverso_modo_significantur), 'de his quae sunt idem re, sed diverso modo significantur', 'of things the same in reality but signified in different modes').
st_sense(sensus(de_distinctione_in_esse_in_quo_subsistunt), 'si personae distinguerentur in esse in quo subsistunt, vel in aliquo absoluto', 'if the persons were distinguished in the being in which they subsist, or in something absolute').
st_sense(sensus(de_distinctione_secundum_id_quod_ad_aliquid_dicuntur), 'cum distinguantur solum secundum id quod ad aliquid dicuntur', 'since they are distinguished only according to what is said relatively').
st_sense(sensus(quando_relatio_est_accidens), 'quando relatio est accidens', 'when the relation is an accident').
st_sense(sensus(si_relatio_sit_subsistens), 'si relatio sit subsistens', 'if the relation is subsistent').
st_sense(sensus(ut_hypostasis_patris_distinguitur_a_creaturis), 'ut hypostasis patris distinguitur a creaturis', 'as the Father''s hypostasis is distinguished from creatures').
st_sense(sensus(ut_hypostasis_patris_distinguitur_ab_aliis_personis), 'ut hypostasis patris distinguitur ab aliis personis', 'as the Father''s hypostasis is distinguished from the other persons').
st_sense(sensus(accepto_nomine_patris_secundum_quod_designat_relationem_tantum), 'accepto nomine patris secundum quod designat relationem tantum', 'taking the name "Father" as designating the relation only').
st_sense(sensus(accepto_nomine_patris_secundum_quod_significat_personam_subsistentem), 'accepto nomine patris secundum quod significat personam subsistentem', 'taking the name "Father" as signifying the subsisting person').
st_sense(sensus(de_relatione_secundum_quod_est_relatio), 'de relatione secundum quod est relatio', 'of a relation as it is a relation').
st_sense(sensus(de_relatione_secundum_quod_est_constitutiva_personae), 'de relatione secundum quod est constitutiva personae', 'of a relation as it constitutes the person').

%   ---------------------------------------------------------------- I q.41

st_name(actus_notionales, 'actus notionales', 'the notional acts').
st_name(locutio_filius_potest_generare_filium, 'haec locutio: filius potest generare filium', 'the proposition "the Son can beget a son"').
st_name(locutio_pater_vel_non_permanet_vel_est_filius, 'haec locutio: pater vel non permanet genito filio, vel est filius', 'the proposition "the Father either does not remain once the Son is begotten, or is the Son"').
st_name(locutio_possunt_esse_plures_filii_in_divinis, 'haec locutio: possunt esse plures filii in divinis', 'the proposition "there can be several Sons in God"').
st_name(locutio_sunt_plures_personae_quam_tres, 'haec locutio: sunt plures personae quam tres in divinis', 'the proposition "there are more than three persons in God"').
st_name(potentia_generandi, 'potentia generandi', 'the power of begetting').
st_name(potentia_generandi_et_spirandi, 'potentia generandi et spirandi', 'the power of begetting and of spirating').
st_name(praepositio_de_in_generatione_filii, 'haec praepositio de, cum filius dicitur natus de patre', 'the preposition "of" in "the Son is born of the Father"').
st_adjective(a_power_regarding_actions_by_which_something_proceeds_distinct_from_god, la('potentia respectu actionum quibus aliquid procedit a Deo distinctum', 'potentia respectu actionum quibus aliquid procedit a Deo distinctum', 'potentia respectu actionum quibus aliquid procedit a Deo distinctum'), 'a power regarding actions by which something proceeds distinct from God', 'power regarding actions by which something proceeds distinct from God').
st_adjective(either_an_active_or_a_passive_power, la('vel potentia activa vel passiva', 'vel potentia activa vel passiva', 'vel potentia activa vel passiva'), 'either an active or a passive power', 'power either active or passive').
st_adjective(signifying_the_essence, la('essentiam significans', 'essentiam significans', 'essentiam significans'), 'a name signifying the essence', 'name signifying the essence').
st_adjective(a_power_regarding_the_possible, la('potentia ad possibile', 'potentia ad possibile', 'potentia ad possibile'), 'a power regarding the possible', 'power regarding the possible').
st_adjective(a_power_regarding_understanding_and_willing, la('potentia per comparationem ad intelligere et velle', 'potentia per comparationem ad intelligere et velle', 'potentia per comparationem ad intelligere et velle'), 'a power in respect of understanding and willing', 'power in respect of understanding and willing').
st_adjective(begotten_by_nature, la('natura genitus', 'natura genitus', 'natura genitus'), 'begotten by nature', 'one begotten by nature').
st_adjective(begotten_by_the_father_of_his_own_nature, la('a patre de sua natura genitus', 'a patre de sua natura genitus', 'a patre de sua natura genitus'), 'begotten by the Father of His own nature', 'one begotten by the Father of His own nature').
st_adjective(begotten_by_the_will_as_principle, la('voluntate ut principio genitus', 'voluntate ut principio genitus', 'voluntate ut principio genitus'), 'begotten by will as by a principle', 'one begotten by will as by a principle').
st_adjective(begotten_not_by_natural_necessity, la('non naturali necessitate genitus', 'non naturali necessitate genitus', 'non naturali necessitate genitus'), 'begotten not by natural necessity', 'one begotten not by natural necessity').
st_adjective(begotten_of_necessity, la('necessitate genitus', 'necessitate genitus', 'necessitate genitus'), 'begotten of necessity', 'one begotten of necessity').
st_adjective(begotten_of_the_essence_communicated_to_him_and_subsisting_in_him, la('genitus de essentia patris sibi communicata et in eo subsistente', 'genitus de essentia patris sibi communicata et in eo subsistente', 'genitus de essentia patris sibi communicata et in eo subsistente'), 'begotten of the Father''s essence as communicated to Him and subsisting in Him', 'one begotten of the essence communicated to Him').
st_adjective(begotten_of_the_substance_of_the_father, la('de substantia patris genitus', 'de substantia patris genitus', 'de substantia patris genitus'), 'begotten of the substance of the Father', 'one begotten of the substance of the Father').
st_adjective(bringing_a_passion_with_them, la('ex se passionem inferentes', 'ex se passionem inferentes', 'ex se passionem inferentes'), 'such as of themselves to cause a passion', 'thing of itself causing a passion').
st_adjective(called_a_creature_in_scripture, la('in Scripturis creatura dictus', 'in Scripturis creatura dictus', 'in Scripturis creatura dictus'), 'called a creature in the Scriptures', 'one called a creature in the Scriptures').
st_adjective(designating_the_order_of_origin_of_the_persons, la('ordinem originis in personis designantes', 'ordinem originis in personis designantes', 'ordinem originis in personis designantes'), 'such as to designate the order of origin in the persons', 'thing designating the order of origin in the persons').
st_adjective(having_the_power_of_begetting, la('potentiam generandi habens', 'potentiam generandi habens', 'potentiam generandi habens'), 'one having the power of begetting', 'one having the power of begetting').
st_adjective(implying_that_the_father_does_not_remain_or_is_the_son, la('importans quod pater vel non permaneat vel sit filius', 'importans quod pater vel non permaneat vel sit filius', 'importans quod pater vel non permaneat vel sit filius'), 'such as to imply that the Father does not remain or is the Son', 'word implying that the Father does not remain or is the Son').
st_adjective(in_the_category_of_action, la('in genere actionis', 'in genere actionis', 'in genere actionis'), 'in the genus of action', 'thing in the genus of action').
st_adjective(made_from_nothing, la('ex nihilo factus', 'ex nihilo factus', 'ex nihilo factus'), 'made from nothing', 'thing made from nothing').
st_adjective(more_powerful_to_beget_than_a_created_father, la('potentior ad generandum quam pater creatus', 'potentior ad generandum quam pater creatus', 'potentior ad generandum quam pater creatus'), 'more powerful to beget than a created father', 'one more powerful to beget than a created father').
st_adjective(not_other_than_the_essence_of_the_father, la('non aliud ab essentia patris', 'non aliud ab essentia patris', 'non aliud ab essentia patris'), 'not another thing from the essence of the Father', 'thing not other than the essence of the Father').
st_adjective(proceeding_as_a_word, la('per modum verbi procedens', 'per modum verbi procedens', 'per modum verbi procedens'), 'one proceeding as a word', 'one proceeding as a word').
st_adjective(proceeding_as_love, la('ut amor procedens', 'ut amor procedens', 'ut amor procedens'), 'one proceeding as love', 'one proceeding as love').
st_adjective(proceeding_as_the_love_by_which_god_loves_himself, la('ut amor procedens quo Deus amat seipsum', 'ut amor procedens quo Deus amat seipsum', 'ut amor procedens quo Deus amat seipsum'), 'one proceeding as the love by which God loves Himself', 'one proceeding as the love by which God loves Himself').
st_adjective(proceeding_by_will_and_not_by_nature, la('voluntate et non natura procedens', 'voluntate et non natura procedens', 'voluntate et non natura procedens'), 'one proceeding by will and not by nature', 'one proceeding by will and not by nature').
st_adjective(required_by_the_omnipotence_of_the_father, la('ab omnipotentia patris requisita', 'ab omnipotentia patris requisita', 'ab omnipotentia patris requisita'), 'required by the omnipotence of the Father', 'thing required by the omnipotence of the Father').
st_adjective(requiring_several_filiations_multiplied_by_matter, la('requirens plures filiationes per materiam multiplicatas', 'requirens plures filiationes per materiam multiplicatas', 'requirens plures filiationes per materiam multiplicatas'), 'such as to require several filiations multiplied by matter', 'proposition requiring several filiations multiplied by matter').
st_adjective(said_of_god_as_the_will_to_beget_is, la('dicta de Deo sicut voluntas generandi', 'dicta de Deo sicut voluntas generandi', 'dicta de Deo sicut voluntas generandi'), 'said of God as the will to beget is said', 'thing said of God as the will to beget is').
st_adjective(signified_by_essential_names_or_by_names_of_persons_and_properties, la('per essentialia attributa vel per nomina personarum et proprietatum significati', 'per essentialia attributa vel per nomina personarum et proprietatum significati', 'per essentialia attributa vel per nomina personarum et proprietatum significati'), 'signified by the essential attributes or by the names of the persons and properties', 'thing signified by essential names or by names of persons and properties').
st_adjective(signifying_a_consubstantial_generating_principle, la('principium generans consubstantiale significans', 'principium generans consubstantiale significans', 'principium generans consubstantiale significans'), 'a word signifying a consubstantial generating principle', 'word signifying a consubstantial generating principle').
st_adjective(signifying_a_principle, la('principium significans', 'principium significans', 'principium significans'), 'a name signifying a principle', 'name signifying a principle').
st_adjective(signifying_the_divine_nature_directly_and_the_relation_obliquely, la('in recto naturam divinam, in obliquo relationem significans', 'in recto naturam divinam, in obliquo relationem significans', 'in recto naturam divinam, in obliquo relationem significans'), 'a name signifying the divine nature directly and the relation indirectly', 'name signifying the divine nature directly and the relation indirectly').
st_adjective(signifying_the_relation_and_not_the_essence, la('relationem et non essentiam significans', 'relationem et non essentiam significans', 'relationem et non essentiam significans'), 'a name signifying the relation and not the essence', 'name signifying the relation and not the essence').
st_adjective(such_as_the_generation_proper_to_the_father, la('sicut generatio quae est proprium patris', 'sicut generatio quae est proprium patris', 'sicut generatio quae est proprium patris'), 'such as the generation which is proper to the Father', 'act such as the generation proper to the Father').
st_adjective(that_by_which_the_begetter_begets, la('id quo generans generat', 'id quo generans generat', 'id quo generans generat'), 'that by which the begetter begets', 'thing by which the begetter begets').
st_adjective(the_principle_of_acts_posited_in_god, la('principium actuum qui in divinis ponuntur', 'principium actuum qui in divinis ponuntur', 'principium actuum qui in divinis ponuntur'), 'the principle of acts posited in God', 'principle of acts posited in God').
st_adjective(the_same_as_generation, la('idem quod generatio', 'idem quod generatio', 'idem quod generatio'), 'the same as generation', 'thing the same as generation').
st_adjective(the_son_of_the_fathers_love, la('filius dilectionis patris', 'filius dilectionis patris', 'filius dilectionis patris'), 'the Son of the Father''s love', 'son of the Father''s love').
st_adjective(the_true_son_of_god, la('verus Dei filius', 'verus Dei filius', 'verus Dei filius'), 'the true Son of God', 'true Son of God').
st_adjective(to_be_attributed_to_the_persons, la('personis attribuendi', 'personis attribuendi', 'personis attribuendi'), 'to be attributed to the persons', 'thing to be attributed to the persons').
st_adjective(unable_to_be_otherwise_than_he_is, la('non potens aliter esse quam est', 'non potens aliter esse quam est', 'non potens aliter esse quam est'), 'unable to be otherwise than He is', 'one unable to be otherwise than He is').
st_adjective(to_be_admitted_in_god, la('in divinis ponenda', 'in divinis ponenda', 'in divinis ponenda'), 'to be admitted in God', 'thing to be admitted in God').
st_sense(sensus(idem_re), 'idem re', 'the same in reality').
st_sense(sensus(de_actionibus_quae_designant_processum_creaturarum_a_deo), 'de actionibus quae designant processum creaturarum a Deo', 'of the actions which designate the procession of creatures from God').
st_sense(sensus(de_actionibus_quae_designant_processionem_personae_a_persona), 'de actionibus quae designant processionem personae a persona', 'of the actions which designate the procession of person from person').
st_sense(sensus(secundum_quod_actio_importat_originem_motus), 'secundum quod actio importat originem motus', 'as action imports the origin of motion').
st_sense(sensus(secundum_quod_actio_importat_solum_ordinem_originis), 'secundum quod actio, remoto motu, importat solum ordinem originis', 'as action, motion being removed, imports only the order of origin').
st_sense(sensus(ut_excludatur_necessitas_naturae_contra_voluntatem), 'ut excludatur necessitas naturae contra voluntatem', 'as excluding a natural necessity against the will').
st_sense(sensus(ut_excludatur_natura_ut_principium), 'ut excludatur natura ut principium generationis', 'as excluding nature as the principle of the generation').
st_sense(sensus(inquantum_est_a_deo_superabundanter_dilectus), 'inquantum est a Deo superabundanter dilectus', 'as superabundantly loved by God').
st_sense(sensus(quasi_dilectio_sit_principium_generationis_filii), 'quasi dilectio sit principium generationis filii', 'as if love were the principle of the Son''s generation').
st_sense(sensus(de_amore_quo_voluntas_se_habet_ad_alia_a_se), 'de amore quo voluntas Dei se habet ad alia a se', 'of the love by which God''s will regards other things than Himself').
st_sense(sensus(de_amore_quo_deus_naturaliter_amat_seipsum), 'de amore quo Deus naturaliter amat seipsum', 'of the love by which God naturally loves Himself').
st_sense(sensus(de_conceptionibus_quae_non_sunt_primorum_naturaliter_intellectorum), 'de conceptionibus quae non sunt primorum quae naturaliter intelliguntur', 'of conceptions that are not of the first things naturally understood').
st_sense(sensus(de_conceptione_qua_deus_naturaliter_intelligit_seipsum), 'de conceptione qua Deus naturaliter intelligit seipsum', 'of the conception by which God naturally understands Himself').
st_sense(sensus(de_necessitate_per_aliud_coactionis_vel_finis), 'de necessitate per aliud, coactionis vel finis', 'of necessity from another, of coercion or of an end').
st_sense(sensus(de_necessitate_per_se), 'de necessitate per se, qua aliquid non potest non esse', 'of necessity of itself, by which a thing cannot not be').
st_sense(sensus(cum_nihil_additur_respectu_cuius_salvetur_distinctio), 'cum nihil additur respectu cuius salvetur distinctio', 'when nothing is added in respect of which distinction is saved').
st_sense(sensus(cum_additur_aliquid_respectu_cuius_salvetur_distinctio), 'cum additur aliquid, ut patris, respectu cuius salvetur distinctio', 'when something is added, as "of the Father", in respect of which distinction is saved').
st_sense(sensus(de_sapientia_creata_vel_de_natura_assumpta), 'de sapientia creata, vel de natura creata assumpta a filio', 'of created wisdom, or of the created nature assumed by the Son').
st_sense(sensus(de_sapientia_genita_secundum_se), 'de sapientia genita secundum se', 'of the begotten Wisdom in itself').
st_sense(sensus(de_potentia_passiva_vel_activa_respectu_personae_factae), 'de potentia passiva, vel activa respectu personae factae', 'of passive power, or of active power regarding a person made').
st_sense(sensus(de_potentia_activa_respectu_personae_procedentis), 'de potentia activa respectu personae procedentis', 'of active power regarding a person proceeding').
st_sense(sensus(de_possibili_secundum_quod_necessario_opponitur), 'de possibili secundum quod necessario opponitur', 'of the possible as opposed to the necessary').
st_sense(sensus(de_possibili_secundum_quod_continetur_sub_necessario), 'de possibili secundum quod continetur sub necessario', 'of the possible as contained under the necessary').
st_sense(sensus(ut_id_quod_est_principium_quo_agens_agit), 'ut id quod est principium, sicut id quo agens agit', 'as that which is the principle, as that by which the agent acts').
st_sense(sensus(ut_ipsa_relatio_principii), 'ut ipsa relatio principii', 'as the relation of principle itself').
st_sense(sensus(quantum_ad_notionem_quae_connotatur), 'quantum ad notionem quae connotatur', 'as to the notion connoted').
st_sense(sensus(quantum_ad_essentiam_quae_significatur), 'quantum ad essentiam quae significatur', 'as to the essence signified').
st_sense(sensus(si_generandi_sit_gerundivum_verbi_passivi_vel_impersonalis), 'si generandi sit gerundivum verbi passivi vel impersonalis', 'if "of begetting" is the gerund of the passive or impersonal verb').
st_sense(sensus(si_generandi_sit_gerundivum_verbi_activi), 'si generandi sit gerundivum verbi activi', 'if "of begetting" is the gerund of the active verb').
st_sense(sensus(quantum_ad_hoc_quod_non_generare_non_est_ex_impotentia_filii), 'quantum ad hoc quod non generare non est ex impotentia filii', 'as meaning that His not begetting is not from the Son''s impotence').
st_sense(sensus(quantum_ad_hoc_quod_filius_posset_generare_filium), 'quantum ad hoc quod filius posset generare filium', 'as meaning that the Son could beget a son').

%   ---------------------------------------------------------------- I q.42

st_name(ordo_naturae, 'ordo naturae in divinis', 'the order of nature in God').
st_name(ordo_essentiae, 'ordo essentiae in divinis', 'an order of essence in God').
st_name(nomen_naturae, 'hoc nomen natura', 'the word "nature"').
st_name(locutio_pater_maior_me_est, 'haec locutio: pater maior me est', 'the saying "the Father is greater than I"').
st_name(locutio_non_potest_filius_a_se_facere_quidquam, 'haec locutio: non potest filius a se facere quidquam', 'the saying "the Son cannot do anything of Himself"').
st_adjective(equal_to_one_another, la('sibi invicem aequales', 'sibi invicem aequales', 'sibi invicem aequales'), 'equal to one another', 'thing equal to another').
st_adjective(having_one_quantity, la('unam quantitatem habentes', 'unam quantitatem habentes', 'unam quantitatem habentes'), 'such as to have one quantity', 'thing having one quantity').
st_adjective(agreeing_in_one_form, la('in una forma convenientes', 'in una forma convenientes', 'in una forma convenientes'), 'such as to agree in one form', 'thing agreeing in one form').
st_adjective(equal_to_the_son, la('filio aequalis', 'filio aequalis', 'filio aequalis'), 'equal to the Son', 'one equal to the Son').
st_adjective(related_by_a_real_relation_common_to_all_the_persons, la('relatione reali omnibus personis communi relati', 'relatione reali omnibus personis communi relati', 'relatione reali omnibus personis communi relati'), 'related by a real relation common to all the persons', 'thing related by a real relation common to all the persons').
st_adjective(having_one_quantity_in_number_which_is_the_essence, la('unam numero quantitatem habentes, quae est essentia', 'unam numero quantitatem habentes, quae est essentia', 'unam numero quantitatem habentes, quae est essentia'), 'such as to have one quantity in number, which is the essence', 'thing having one quantity in number, which is the essence').
st_adjective(coeternal_with_the_father, la('patri coaeternus', 'patri coaeternus', 'patri coaeternus'), 'coeternal with the Father', 'one coeternal with the Father').
st_adjective(proceeding_by_one_of_the_modes_by_which_one_thing_is_from_another, la('procedens aliquo modorum quibus aliquid est ex altero', 'procedens aliquo modorum quibus aliquid est ex altero', 'procedens aliquo modorum quibus aliquid est ex altero'), 'one proceeding by one of the modes whereby one thing comes from another', 'one proceeding by one of the modes whereby one thing comes from another').
st_adjective(having_a_principle, la('principium habens', 'principium habens', 'principium habens'), 'one having a principle', 'one having a principle').
st_adjective(begotten_by_the_father, la('a patre genitus', 'a patre genitus', 'a patre genitus'), 'begotten by the Father', 'one begotten by the Father').
st_adjective(begotten_by_a_nature_perfect_from_eternity_by_no_successive_action, la('genitus natura ab aeterno perfecta, actione non successiva', 'genitus natura ab aeterno perfecta, actione non successiva', 'genitus natura ab aeterno perfecta, actione non successiva'), 'begotten by a nature perfect from eternity, by an action that is not successive', 'one begotten by a nature perfect from eternity').
st_adjective(ever_born_in_the_standing_now_of_eternity, la('semper natus in nunc aeternitatis stante', 'semper natus in nunc aeternitatis stante', 'semper natus in nunc aeternitatis stante'), 'ever born, in the standing now of eternity', 'one ever born in eternity').
st_adjective(found_in_the_divine_persons, la('in divinis personis inventus', 'in divinis personis inventus', 'in divinis personis inventus'), 'found in the divine persons', 'thing found in the divine persons').
st_adjective(either_essence_or_person_or_notion, la('vel essentia vel persona vel notio', 'vel essentia vel persona vel notio', 'vel essentia vel persona vel notio'), 'either the essence, or a person, or a notion', 'thing that is either the essence, or a person, or a notion').
st_adjective(implying_that_one_person_is_prior_to_another, la('unam personam priorem alia importans', 'unam personam priorem alia importans', 'unam personam priorem alia importans'), 'such as to imply that one person is prior to another', 'order implying that one person is prior to another').
st_adjective(an_ordering_of_the_nature_itself, la('ordinatio ipsius naturae', 'ordinatio ipsius naturae', 'ordinatio ipsius naturae'), 'an ordering of the nature itself', 'ordering of the nature itself').
st_adjective(that_without_which_plurality_is_confusion, la('id sine quo pluralitas est confusio', 'id sine quo pluralitas est confusio', 'id sine quo pluralitas est confusio'), 'that without which plurality is confusion', 'thing without which plurality is confusion').
st_adjective(an_order_according_to_origin_without_priority, la('ordo secundum originem absque prioritate', 'ordo secundum originem absque prioritate', 'ordo secundum originem absque prioritate'), 'an order according to origin, without priority', 'order according to origin, without priority').
st_adjective(signifying_the_notion_of_origin_in_general, la('notionem originis in communi significans', 'notionem originis in communi significans', 'notionem originis in communi significans'), 'such as to signify the notion of origin in general', 'thing signifying the notion of origin in general').
st_adjective(importing_somehow_the_ratio_of_principle, la('quodammodo rationem principii importans', 'quodammodo rationem principii importans', 'quodammodo rationem principii importans'), 'a word importing in a certain way the idea of a principle', 'word importing in a certain way the idea of a principle').
st_adjective(equal_to_the_father_in_greatness, la('patri aequalis in magnitudine', 'patri aequalis in magnitudine', 'patri aequalis in magnitudine'), 'equal to the Father in greatness', 'one equal to the Father in greatness').
st_adjective(pertaining_to_the_dignity_of_the_father, la('ad dignitatem patris pertinens', 'ad dignitatem patris pertinens', 'ad dignitatem patris pertinens'), 'part of the Father''s dignity', 'thing pertaining to the Father''s dignity').
st_adjective(having_fewer_notions_than_the_father, la('pauciores notiones habens quam pater', 'pauciores notiones habens quam pater', 'pauciores notiones habens quam pater'), 'one having fewer notions than the Father', 'one having fewer notions than the Father').
st_adjective(attaining_by_generation_the_perfection_of_the_fathers_nature, la('per generationem pertingens ad perfectionem naturae patris', 'per generationem pertingens ad perfectionem naturae patris', 'per generationem pertingens ad perfectionem naturae patris'), 'one attaining by generation to the perfection of the Father''s nature', 'one attaining by generation to the perfection of the Father''s nature').
st_adjective(equal_according_to_the_godhead_less_according_to_the_manhood, la('aequalis patri secundum divinitatem, minor patre secundum humanitatem', 'aequalis patri secundum divinitatem, minor patre secundum humanitatem', 'aequalis patri secundum divinitatem, minor patre secundum humanitatem'), 'equal to the Father as touching His Godhead, less than the Father as touching His manhood', 'one equal according to the Godhead, less according to the manhood').
st_adjective(having_whatever_dignity_the_father_has, la('habens quidquid dignitatis habet pater', 'habens quidquid dignitatis habet pater', 'habens quidquid dignitatis habet pater'), 'one possessing whatever dignity the Father has', 'one possessing whatever dignity the Father has').
st_adjective(in_the_father, la('in patre existens', 'in patre existens', 'in patre existens'), 'in the Father', 'one in the Father').
st_adjective(in_another_by_one_of_the_eight_modes_of_the_philosopher, la('in alio secundum aliquem octo modorum philosophi', 'in alio secundum aliquem octo modorum philosophi', 'in alio secundum aliquem octo modorum philosophi'), 'in another by one of the Philosopher''s eight modes', 'thing in another by one of the Philosopher''s eight modes').
st_adjective(gone_forth_from_the_father, la('a patre egressus', 'a patre egressus', 'a patre egressus'), 'one gone forth from the Father', 'one gone forth from the Father').
st_adjective(in_the_son, la('in filio existens', 'in filio existens', 'in filio existens'), 'in the Son', 'one in the Son').
st_adjective(his_own_essence_communicated_to_the_son, la('sua essentia, quam filio communicat', 'sua essentia, quam filio communicat', 'sua essentia, quam filio communicat'), 'His own essence, which He communicates to the Son', 'one who is His own essence, communicated to the Son').
st_adjective(relatively_opposed_to_the_father, la('patri relative oppositus', 'patri relative oppositus', 'patri relative oppositus'), 'relatively opposed to the Father', 'one relatively opposed to the Father').
st_adjective(his_own_essence_which_is_in_the_father, la('sua essentia, quae est in patre', 'sua essentia, quae est in patre', 'sua essentia, quae est in patre'), 'His own essence, which is in the Father', 'one who is His own essence, which is in the Father').
st_adjective(equal_to_the_father_in_power, la('patri aequalis in potentia', 'patri aequalis in potentia', 'patri aequalis in potentia'), 'equal to the Father in power', 'one equal to the Father in power').
st_adjective(hearing_and_obeying_the_father, la('patrem audiens et ei obediens', 'patrem audiens et ei obediens', 'patrem audiens et ei obediens'), 'one hearing and obeying the Father', 'one hearing and obeying the Father').
st_adjective(able_to_beget_a_son_equal_to_himself, la('potens generare filium sibi aequalem', 'potens generare filium sibi aequalem', 'potens generare filium sibi aequalem'), 'able to beget a Son equal to Himself', 'one able to beget a Son equal to Himself').
st_adjective(doing_likewise_whatever_the_father_does, la('quaecumque pater facit similiter faciens', 'quaecumque pater facit similiter faciens', 'quaecumque pater facit similiter faciens'), 'one doing in like manner whatever the Father does', 'one doing in like manner whatever the Father does').
st_adjective(having_his_power_from_the_father_from_whom_he_has_his_nature, la('potestatem habens a patre, a quo habet naturam', 'potestatem habens a patre, a quo habet naturam', 'potestatem habens a patre, a quo habet naturam'), 'one having His power from the Father, of whom He has His nature', 'one having His power from the Father').
st_sense(sensus(de_quantitate_molis_vel_dimensiva), 'de quantitate molis vel dimensiva', 'of quantity of bulk or dimension').
st_sense(sensus(de_quantitate_virtutis), 'de quantitate virtutis', 'of quantity of virtue').
st_sense(sensus(de_his_quae_inaequaliter_formam_participant), 'de his quae inaequaliter formam participant', 'of things that share a form unequally').
st_sense(sensus(de_his_in_quibus_una_forma_aeque_perfecte_est), 'de his in quibus una forma aeque perfecte est', 'of things in which one form is equally perfect').
st_sense(sensus(quantum_ad_verba_quae_aequalitatem_cum_motu_significant), 'quantum ad verba quae aequalitatem cum motu significant, ut coaequari', 'as to verbs, which signify equality with motion, as "to be made equal"').
st_sense(sensus(quantum_ad_nomina_quibus_mutua_aequalitas_dicitur), 'quantum ad nomina, quibus mutua aequalitas dicitur', 'as to nouns, by which mutual equality is said').
st_sense(sensus(de_modis_processionis_inventis_in_creaturis), 'de modis processionis inventis in creaturis', 'of the modes of procession found in creatures').
st_sense(sensus(de_processione_verbi_ab_intellectu_semper_in_actu), 'de processione verbi ab intellectu semper in actu', 'of the procession of the word from an intellect always in act').
st_sense(sensus(de_principio_durationis), 'de principio durationis', 'of a principle of duration').
st_sense(sensus(de_principio_originis), 'de principio originis', 'of a principle of origin').
st_sense(sensus(de_generatione_quae_est_transmutatio), 'de generatione quae est transmutatio', 'of generation that is a change').
st_sense(sensus(de_generatione_divina_quae_non_est_transmutatio), 'de generatione divina, quae non est transmutatio', 'of the divine generation, which is not a change').
st_sense(sensus(de_ordine_naturae_in_rebus_creatis), 'de ordine naturae in rebus creatis', 'of the order of nature in creatures').
st_sense(sensus(de_ordine_naturae_in_divinis_qui_est_absque_prioritate), 'de ordine naturae in divinis, qui est absque prioritate', 'of the order of nature in God, which is without priority').
st_sense(sensus(de_christo_secundum_humanam_naturam), 'de Christo secundum humanam naturam', 'of Christ according to His human nature').
st_sense(sensus(de_filio_secundum_naturam_divinam), 'de filio secundum naturam divinam', 'of the Son according to His divine nature').
st_sense(sensus(ubi_est_totum_et_pars_quae_secundum_esse_distinguuntur), 'ubi est totum et pars, quae secundum esse distinguuntur', 'where there are a whole and parts distinct in being').
st_sense(sensus(ubi_omnes_relationes_sunt_unum_secundum_essentiam_et_esse), 'ubi omnes relationes sunt unum secundum essentiam et esse', 'where all the relations are one in essence and being').
st_sense(sensus(de_his_quae_sunt_in_creaturis), 'de his quae sunt in creaturis', 'of what is in creatures').
st_sense(sensus(de_his_quae_dei_sunt_quae_creaturae_non_sufficienter_repraesentant), 'de his quae Dei sunt, quae creaturae non sufficienter repraesentant', 'of what is of God, which creatures do not sufficiently represent').
st_sense(sensus(de_exitu_secundum_essentialem_distantiam), 'de exitu secundum essentialem aliquam distantiam', 'of a going forth by some essential distance').
st_sense(sensus(de_exitu_secundum_processionem_interiorem), 'de exitu secundum modum processionis interioris', 'of a going forth by way of interior procession').
st_sense(sensus(de_oppositis_secundum_essentiam), 'de oppositis secundum essentiam', 'of things opposed in essence').
st_sense(sensus(de_oppositis_relative), 'de oppositis relative', 'of things opposed relatively').
st_sense(sensus(inquantum_pater_communicat_filio_scientiam_sicut_et_essentiam), 'inquantum pater communicat filio scientiam, sicut et essentiam', 'inasmuch as the Father communicates knowledge to the Son, as He does the essence').
st_sense(sensus(quasi_filius_minoris_potentiae_obediat), 'quasi filius, minoris potentiae, obediat', 'as if the Son, being of less power, obeyed').
st_sense(sensus(si_eadem_potentia_haberetur_cum_eadem_relatione_dantis), 'si eadem potentia haberetur cum eadem relatione dantis', 'if the same power were had with the same relation, as giving').
st_sense(sensus(cum_eadem_potentia_habeatur_cum_alia_relatione_accipientis), 'cum eadem potentia habeatur cum alia relatione, ut accipientis', 'since the same power is had with another relation, as receiving').

%   ---------------------------------------------------------------- I q.43

st_name(missio_divinae_personae, 'missio divinae personae', 'the mission of a divine person').
st_name(missio_invisibilis, 'missio invisibilis divinae personae', 'the invisible mission of a divine person').
st_name(filius_et_spiritus_sanctus, 'filius et spiritus sanctus', 'the Son and the Holy Ghost').
st_name(locutio_eo_mittitur_filius_quo_generatur, 'haec locutio: eo mittitur filius quo generatur', 'the saying "the Son is sent as He is begotten"').
st_name(locutio_spiritus_datus_apostolis_ad_operationem_miraculorum, 'haec locutio: spiritus sanctus datus est apostolis ad operationem miraculorum', 'the saying "the Holy Ghost was given to the apostles for the working of miracles"').
st_name(operatio_miraculorum, 'operatio miraculorum', 'the working of miracles').
st_name(missiones_filii_et_spiritus_sancti, 'missiones filii et spiritus sancti', 'the missions of the Son and of the Holy Ghost').
st_name(patres_veteris_testamenti, 'patres veteris testamenti', 'the Fathers of the Old Testament').
st_name(christus_et_beati, 'Christus et beati', 'Christ and the blessed').
st_name(sacramenta_novae_legis, 'sacramenta novae legis', 'the sacraments of the New Law').
st_name(creaturae_visibiles_illae, 'illae creaturae visibiles in quibus spiritus sanctus apparuit', 'the visible creatures in which the Holy Ghost appeared').
st_name(missio_ab_eo_a_quo_non_est, 'missio personae divinae ab eo a quo non est', 'the mission of a divine person by one from whom He is not').
st_adjective(implying_that_the_one_sent_is_less_than_the_sender, la('importans quod missus sit minor mittente', 'importans quod missus sit minor mittente', 'importans quod missus sit minor mittente'), 'such as to imply that the one sent is less than the sender', 'thing implying that the one sent is less than the sender').
st_adjective(implying_separation_from_the_sender, la('importans separationem a mittente', 'importans separationem a mittente', 'importans separationem a mittente'), 'such as to imply separation from the sender', 'thing implying separation from the sender').
st_adjective(implying_departure_from_one_place_to_another, la('importans discessum ab aliquo loco et adventum ad alium', 'importans discessum ab aliquo loco et adventum ad alium', 'importans discessum ab aliquo loco et adventum ad alium'), 'such as to imply departure from one place and coming anew into another', 'thing implying departure from one place to another').
st_adjective(implying_procession_of_origin_and_a_new_mode_of_existing, la('importans processionem originis et novum modum existendi in aliquo', 'importans processionem originis et novum modum existendi in aliquo', 'importans processionem originis et novum modum existendi in aliquo'), 'such as to imply procession of origin and a new mode of existing in something', 'thing implying procession of origin and a new mode of existing in something').
st_adjective(temporal_only, la('temporalis tantum', 'temporalis tantum', 'temporalis tantum'), 'temporal only', 'thing temporal only').
st_adjective(implying_a_change_in_the_divine_person, la('importans mutationem personae divinae', 'importans mutationem personae divinae', 'importans mutationem personae divinae'), 'such as to imply a change in the divine person', 'thing implying a change in the divine person').
st_adjective(implying_procession, la('processionem importans', 'processionem importans', 'processionem importans'), 'such as to imply procession', 'thing implying procession').
st_adjective(determining_a_temporal_term_of_the_procession, la('terminum processionis temporalem determinans', 'terminum processionis temporalem determinans', 'terminum processionis temporalem determinans'), 'such as to determine a temporal term of the procession', 'thing determining a temporal term of the procession').
st_adjective(able_to_be_sent_because_eternally_begotten, la('potens mitti ex hoc quod est ab aeterno genitus', 'potens mitti ex hoc quod est ab aeterno genitus', 'potens mitti ex hoc quod est ab aeterno genitus'), 'able to be sent from the very fact that He is eternally begotten', 'one able to be sent because eternally begotten').
st_adjective(according_to_sanctifying_grace_only, la('secundum solam gratiam gratum facientem', 'secundum solam gratiam gratum facientem', 'secundum solam gratiam gratum facientem'), 'according to sanctifying grace only', 'thing according to sanctifying grace only').
st_adjective(himself_given_and_sent, la('ipsemet datus et missus', 'ipsemet datus et missus', 'ipsemet datus et missus'), 'Himself given and sent', 'one Himself given and sent').
st_adjective(having_the_gift_of_grace_as_its_cause, la('donum gratiae ut causam habens', 'donum gratiae ut causam habens', 'donum gratiae ut causam habens'), 'such as to have the gift of grace as its cause', 'thing having the gift of grace as its cause').
st_adjective(according_to_every_gift_by_which_the_son_is_known, la('secundum quodlibet donum quo filius cognoscitur', 'secundum quodlibet donum quo filius cognoscitur', 'secundum quodlibet donum quo filius cognoscitur'), 'according to every gift by which the Son is known', 'thing according to every gift by which the Son is known').
st_adjective(a_temporal_procession_to_sanctify_the_creature, la('temporalis processio ad sanctificandam creaturam', 'temporalis processio ad sanctificandam creaturam', 'temporalis processio ad sanctificandam creaturam'), 'a temporal procession for the creature''s sanctification', 'temporal procession for the creature''s sanctification').
st_adjective(by_which_a_divine_person_exists_in_a_new_mode_in_the_rational_creature, la('qua divina persona novo modo est in rationali creatura', 'qua divina persona novo modo est in rationali creatura', 'qua divina persona novo modo est in rationali creatura'), 'that by which a divine person exists in a new mode in the rational creature', 'thing by which a divine person exists in a new mode in the rational creature').
st_adjective(had_and_indwelling_in_the_gift_of_sanctifying_grace, la('in dono gratiae gratum facientis habitus et inhabitans', 'in dono gratiae gratum facientis habitus et inhabitans', 'in dono gratiae gratum facientis habitus et inhabitans'), 'possessed and dwelling within man in the gift of sanctifying grace', 'one possessed and indwelling in the gift of sanctifying grace').
st_adjective(according_to_a_gift_by_which_the_divine_person_himself_is_enjoyed, la('secundum donum quo ipsa divina persona fruimur', 'secundum donum quo ipsa divina persona fruimur', 'secundum donum quo ipsa divina persona fruimur'), 'according to a gift by which the divine person Himself is enjoyed', 'thing according to a gift by which the divine person Himself is enjoyed').
st_adjective(manifesting_sanctifying_grace, la('gratiae gratum facientis manifestativa', 'gratiae gratum facientis manifestativa', 'gratiae gratum facientis manifestativa'), 'such as to manifest sanctifying grace', 'thing manifesting sanctifying grace').
st_adjective(such_as_can_be_sent, la('cui convenit mitti', 'cui convenit mitti', 'cui convenit mitti'), 'such as can be sent', 'one who can be sent').
st_adjective(given_in_god, la('in divinis datus', 'in divinis datus', 'in divinis datus'), 'given, in God', 'one given in God').
st_adjective(indwelling_by_grace, la('per gratiam inhabitans', 'per gratiam inhabitans', 'per gratiam inhabitans'), 'dwelling in us by grace', 'one dwelling in us by grace').
st_adjective(signifying_a_notion_or_a_person, la('notionem vel personam significans', 'notionem vel personam significans', 'notionem vel personam significans'), 'such as to signify a notion or a person', 'thing signifying a notion or a person').
st_adjective(such_as_to_be_sent_invisibly, la('cui convenit invisibiliter mitti', 'cui convenit invisibiliter mitti', 'cui convenit invisibiliter mitti'), 'such as to be sent invisibly', 'one who can be sent invisibly').
st_adjective(one_to_whom_the_gifts_of_grace_pertain, la('ad quem dona gratiae pertinent', 'ad quem dona gratiae pertinent', 'ad quem dona gratiae pertinent'), 'one to whom the gifts of grace belong', 'one to whom the gifts of grace belong').
st_adjective(sent_according_to_a_gift_of_the_intellect, la('missus secundum donum intellectus', 'missus secundum donum intellectus', 'missus secundum donum intellectus'), 'one sent according to a gift of the intellect', 'one sent according to a gift of the intellect').
st_adjective(such_that_one_of_them_is_superfluous, la('tales ut altera earum superflueret', 'tales ut altera earum superflueret', 'tales ut altera earum superflueret'), 'such that one of them would be superfluous', 'things such that one of them would be superfluous').
st_adjective(indwelling_by_grace_and_from_another, la('per gratiam inhabitans et ab alio existens', 'per gratiam inhabitans et ab alio existens', 'per gratiam inhabitans et ab alio existens'), 'one dwelling in the soul by grace and from another', 'one dwelling by grace and from another').
st_adjective(distinguished_in_the_effects_of_grace_and_inseparable, la('in effectibus gratiae distinctae et inseparabiles', 'in effectibus gratiae distinctae et inseparabiles', 'in effectibus gratiae distinctae et inseparabiles'), 'distinguished in the effects of grace, and inseparable', 'things distinguished in the effects of grace and inseparable').
st_adjective(sharing_in_grace, la('gratiae particeps', 'gratiae particeps', 'gratiae particeps'), 'sharing in grace', 'one sharing in grace').
st_adjective(receiving_the_invisible_mission, la('ad quem fit missio invisibilis', 'ad quem fit missio invisibilis', 'ad quem fit missio invisibilis'), 'one to whom the invisible mission is made', 'one to whom the invisible mission is made').
st_adjective(progressing_in_virtue, la('in virtute proficiens', 'in virtute proficiens', 'in virtute proficiens'), 'one progressing in virtue', 'one progressing in virtue').
st_adjective(sanctified, la('sanctificatus', 'sanctificatus', 'sanctificatus'), 'sanctified', 'one sanctified').
st_adjective(having_the_indwelling_of_grace_and_a_renewal_by_grace, la('inhabitationem gratiae et innovationem per gratiam habens', 'inhabitationem gratiae et innovationem per gratiam habens', 'inhabitationem gratiae et innovationem per gratiam habens'), 'one in whom are the indwelling of grace and a renewal by grace', 'one in whom are the indwelling of grace and a renewal by grace').
st_adjective(sent_visibly, la('visibiliter missus', 'visibiliter missus', 'visibiliter missus'), 'sent visibly', 'one sent visibly').
st_adjective(less_than_the_father, la('minor patre', 'minor patre', 'minor patre'), 'less than the Father', 'one less than the Father').
st_adjective(having_assumed_a_visible_creature, la('creaturam visibilem assumens', 'creaturam visibilem assumens', 'creaturam visibilem assumens'), 'one who assumed a visible creature', 'one who assumed a visible creature').
st_adjective(showing_one_person_more_than_another, la('unam personam magis quam aliam demonstrantes', 'unam personam magis quam aliam demonstrantes', 'unam personam magis quam aliam demonstrantes'), 'such as to show one person more than another', 'things showing one person more than another').
st_adjective(sent_in_a_rational_creature, la('secundum creaturam rationalem missus', 'secundum creaturam rationalem missus', 'secundum creaturam rationalem missus'), 'sent in a rational creature', 'one sent in a rational creature').
st_adjective(formed_by_the_ministry_of_angels, la('ministerio Angelorum formatae', 'ministerio Angelorum formatae', 'ministerio Angelorum formatae'), 'formed by the ministry of the angels', 'things formed by the ministry of the angels').
st_adjective(receiving_a_visible_mission, la('ad quem fit missio visibilis', 'ad quem fit missio visibilis', 'ad quem fit missio visibilis'), 'one to whom the visible mission is made', 'one to whom the visible mission is made').
st_adjective(fittingly_manifested_by_visible_creatures_as_the_sign_of_sanctification, la('per creaturas visibiles convenienter manifestatus ut sanctificationis indicium', 'per creaturas visibiles convenienter manifestatus ut sanctificationis indicium', 'per creaturas visibiles convenienter manifestatus ut sanctificationis indicium'), 'one fittingly made manifest by visible creatures as the sign of sanctification', 'one fittingly made manifest by visible creatures as the sign of sanctification').
st_adjective(able_to_be_shown_as_the_sign_of_sanctification_by_any_creature, la('per quamcumque creaturam ut sanctificationis indicium monstrabilis', 'per quamcumque creaturam ut sanctificationis indicium monstrabilis', 'per quamcumque creaturam ut sanctificationis indicium monstrabilis'), 'one who can be shown as the sign of sanctification by any creature', 'one who can be shown as the sign of sanctification by any creature').
st_adjective(signifying_the_person_of_the_holy_ghost, la('personam spiritus sancti significantes', 'personam spiritus sancti significantes', 'personam spiritus sancti significantes'), 'such as to signify the person of the Holy Ghost', 'things signifying the person of the Holy Ghost').
st_adjective(sent_by_the_father_alone_as_principle_of_his_person, la('a solo patre missus, ut a principio suae personae', 'a solo patre missus, ut a principio suae personae', 'a solo patre missus, ut a principio suae personae'), 'sent by the Father alone, as by the principle of His person', 'one sent by the Father alone as principle of His person').
st_adjective(a_mission_by_one_from_whom_the_person_sent_is, la('missio ab eo a quo est persona missa', 'missio ab eo a quo est persona missa', 'missio ab eo a quo est persona missa'), 'a mission by one from whom the person sent is', 'mission by one from whom the person sent is').
st_adjective(a_mission_whose_sender_has_authority_over_the_one_sent, la('missio cuius mittens habet auctoritatem respectu missi', 'missio cuius mittens habet auctoritatem respectu missi', 'missio cuius mittens habet auctoritatem respectu missi'), 'a mission whose sender has authority over the one sent', 'mission whose sender has authority over the one sent').
st_adjective(such_that_the_holy_ghost_could_be_given_by_man, la('talis ut spiritus sanctus daretur ab homine', 'talis ut spiritus sanctus daretur ab homine', 'talis ut spiritus sanctus daretur ab homine'), 'such that the Holy Ghost could be given by a man', 'thing such that the Holy Ghost could be given by a man').
st_adjective(understood_of_the_sender_as_principle_of_the_effect, la('intellecta de mittente ut principio effectus secundum quem attenditur missio', 'intellecta de mittente ut principio effectus secundum quem attenditur missio', 'intellecta de mittente ut principio effectus secundum quem attenditur missio'), 'understood of the sender as the principle of the effect by which the mission is', 'thing understood of the sender as principle of the effect').
st_sense(sensus(de_missione_secundum_imperium_aut_consilium), 'de missione secundum imperium aut consilium', 'of mission by command or counsel').
st_sense(sensus(de_missione_secundum_solam_processionem_originis), 'de missione secundum solam processionem originis, quae est secundum aequalitatem', 'of mission by procession of origin only, which is according to equality').
st_sense(sensus(de_eo_quod_mittitur_ut_incipiat_esse_ubi_prius_nullo_modo_erat), 'de eo quod sic mittitur ut incipiat esse ubi prius nullo modo erat', 'of what is so sent as to begin to be where it was in no way before').
st_sense(sensus(de_missione_divinae_personae_quae_habet_solam_distinctionem_originis), 'de missione divinae personae, quae est sine separatione et habet solam distinctionem originis', 'of the mission of a divine person, which is without separation and has only distinction of origin').
st_sense(sensus(de_missione_quae_fit_secundum_motum_localem), 'de missione quae fit secundum motum localem', 'of mission by local motion').
st_sense(sensus(de_missione_quae_est_in_divinis), 'de missione quae est in divinis', 'of the mission there is in God').
st_sense(sensus(de_generatione_temporali_filii_a_matre), 'de generatione temporali filii, non a patre, sed a matre', 'of the temporal generation of the Son, not from the Father but from His mother').
st_sense(sensus(de_generatione_aeterna_filii_a_patre), 'de generatione aeterna filii a patre', 'of the eternal generation of the Son from the Father').
st_sense(sensus(de_mutatione_creaturae), 'de mutatione creaturae', 'of a change in the creature').
st_sense(sensus(de_mutatione_ipsius_personae_divinae), 'de mutatione ipsius personae divinae', 'of a change in the divine person Himself').
st_sense(sensus(de_eo_quod_importat_solam_habitudinem_ad_principium), 'de eo quod importat solam habitudinem ad principium', 'of what imports only the relation to the principle').
st_sense(sensus(de_eo_quod_cum_processione_determinat_terminum_temporalem), 'de eo quod cum processione a principio determinat terminum temporalem', 'of what with the procession from the principle determines a temporal term').
st_sense(sensus(de_causa_disponente_animam_ad_habendam_divinam_personam), 'de causa disponente animam ad habendam divinam personam', 'of a cause disposing the soul to have the divine person').
st_sense(sensus(de_causa_a_qua_est_ipsum_donum_gratiae), 'de causa a qua est ipsum donum gratiae', 'of the cause from which the gift of grace itself is').
st_sense(sensus(de_cognitione_secundum_quam_filius_nos_inhabitat_et_habetur), 'de cognitione secundum quam filius nos inhabitat et habetur a nobis', 'of the knowledge by which the Son dwells in us and is had by us').
st_sense(sensus(de_cognitione_per_quoslibet_effectus), 'de cognitione per quoslibet effectus', 'of knowledge through any effects whatever').
st_sense(sensus(si_dare_importet_liberalem_communicationem), 'si dare importet liberalem communicationem alicuius', 'if to give imports the liberal communication of something').
st_sense(sensus(si_dare_importet_auctoritatem_dantis_respectu_eius_quod_datur), 'si dare importet auctoritatem dantis respectu eius quod datur', 'if to give imports the authority of the giver over what is given').
st_sense(sensus(de_persona_quae_inhabitat_et_est_ab_alio), 'de persona quae inhabitat et est ab alio', 'of a person who dwells in us and is from another').
st_sense(sensus(de_persona_quae_inhabitat_nec_est_ab_alio), 'de persona quae inhabitat nec est ab alio', 'of a person who dwells in us and is not from another').
st_sense(sensus(de_notione_in_speciali), 'de notione in speciali', 'of a notion in special').
st_sense(sensus(de_notione_in_generali_prout_esse_ab_alio_est_commune_duabus_notionibus), 'de notione in generali, prout esse ab alio est commune duabus notionibus', 'of a notion in general, as being from another is common to two notions').
st_sense(sensus(de_donis_inquantum_dona_sunt), 'de donis inquantum dona sunt', 'of the gifts as gifts').
st_sense(sensus(de_donis_secundum_proprias_rationes_quae_filio_appropriantur), 'de donis secundum proprias rationes, quae per quandam appropriationem filio attribuuntur', 'of the gifts by their proper ratio, which are attributed to the Son by a kind of appropriation').
st_sense(sensus(de_quacumque_perfectione_intellectus), 'de quacumque perfectione intellectus', 'of any perfection of the intellect whatever').
st_sense(sensus(de_instructione_intellectus_qua_prorumpat_in_affectum_amoris), 'de instructione intellectus qua prorumpat in affectum amoris', 'of an instruction of the intellect that breaks forth into the affection of love').
st_sense(sensus(instrumentaliter_sicut_forma_artificiati_in_instrumentis_artis), 'instrumentaliter, sicut forma artificiati est in instrumentis artis', 'instrumentally, as the form of the thing made is in the instruments of art').
st_sense(sensus(sicut_in_termino_ad_quem_fit_missio), 'sicut in termino ad quem fit missio', 'as in the term to which the mission is made').
st_sense(sensus(de_eo_qui_creaturam_visibilem_in_unitatem_personae_assumpsit), 'de eo qui creaturam visibilem in unitatem personae assumpsit', 'of one who assumed the visible creature into the unity of His person').
st_sense(sensus(de_eo_qui_creaturam_visibilem_in_unitatem_personae_non_assumpsit), 'de eo qui creaturam visibilem in unitatem personae non assumpsit', 'of one who did not assume the visible creature into the unity of His person').
st_sense(sensus(quantum_ad_operationem_qua_tota_trinitas_eas_operata_est), 'quantum ad operationem, qua tota Trinitas eas operata est', 'as to the working by which the whole Trinity wrought them').
st_sense(sensus(quantum_ad_id_ad_quod_demonstrandum_specialiter_factae_sunt), 'quantum ad id ad quod demonstrandum specialiter factae sunt', 'as to the person they were made specially to show').
st_sense(sensus(si_mittens_designetur_ut_principium_personae_quae_mittitur), 'si mittens designetur ut principium personae quae mittitur', 'if the sender is designated as the principle of the person sent').
st_sense(sensus(si_mittens_intelligatur_principium_effectus_secundum_quem_attenditur_missio), 'si mittens intelligatur principium effectus secundum quem attenditur missio', 'if the sender is understood as the principle of the effect by which the mission is').

%   ---------------------------------------------------------------- I q.44

st_name(entia_intellecta_sine_habitudine_ad_causam, 'entia quae sine habitudine ad causam intelliguntur', 'the beings that are understood without the relation to a cause').
st_name(necessaria_in_rebus, 'multa necessaria in rebus', 'the many necessary things in existence').
st_name(mathematica, 'mathematica', 'mathematical things').
st_name(materia_prima, 'materia prima', 'prime matter').
st_name(exemplaria_prima_rerum, 'prima rerum exemplaria', 'the first exemplars of things').
st_name(locutio_ipsum_per_se_esse_prius_est_per_se_vita, 'haec locutio: ipsum secundum se esse prius est eo quod est per se vitam esse', 'the saying "self-subsisting being is before self-subsisting life"').
st_adjective(caused_by_god, la('a Deo causatum', 'a Deo causatum', 'a Deo causatum'), 'caused by God', 'thing caused by God').
st_adjective(demonstrable_through_their_agent_cause, la('per causam agentem demonstrabile', 'per causam agentem demonstrabile', 'per causam agentem demonstrabile'), 'demonstrable through its agent cause', 'thing demonstrable by its agent cause').
st_adjective(participating_being_and_not_being_its_own_being, la('non suum esse sed esse participans', 'non suum esse sed esse participans', 'non suum esse sed esse participans'), 'a thing not its own being, but participating being', 'thing that is not its own being but participates being').
st_adjective(created_by_god, la('a Deo creata', 'a Deo creata', 'a Deo creata'), 'created by God', 'thing created by God').
st_adjective(composed_of_a_subject_and_something_else, la('ex subiecto et aliquo alio composita', 'ex subiecto et aliquo alio composita', 'ex subiecto et aliquo alio composita'), 'composed of a subject and of something else', 'thing composed of a subject and of something else').
st_adjective(the_first_passive_principle, la('primum principium passivum', 'primum principium passivum', 'primum principium passivum'), 'the first passive principle', 'first passive principle').
st_adjective(in_act_in_some_way, la('aliquo modo in actu', 'aliquo modo in actu', 'aliquo modo in actu'), 'in some way actual', 'thing in some way actual').
st_adjective(pertaining_in_some_way_to_the_being_of_things, la('ad esse rerum aliquo modo pertinens', 'ad esse rerum aliquo modo pertinens', 'ad esse rerum aliquo modo pertinens'), 'something pertaining in some way to the being of things', 'thing pertaining in some way to the being of things').
st_adjective(the_first_exemplar_cause_of_all_things, la('prima causa exemplaris omnium rerum', 'prima causa exemplaris omnium rerum', 'prima causa exemplaris omnium rerum'), 'the first exemplar cause of all things', 'first exemplar cause of all things').
st_adjective(existing_outside_god, la('extra Deum existentia', 'extra Deum existentia', 'extra Deum existentia'), 'things existing outside God', 'thing existing outside God').
st_adjective(one_whom_creatures_resemble, la('cuius creaturae similitudinem habent', 'cuius creaturae similitudinem habent', 'cuius creaturae similitudinem habent'), 'one whom creatures are like', 'one whom creatures are like').
st_adjective(species_of_sensible_things_existing_per_se, la('species sensibilium per se existentes', 'species sensibilium per se existentes', 'species sensibilium per se existentes'), 'species of sensible things existing per se, as a per se man', 'species of sensible things existing per se').
st_adjective(species_existing_not_in_singulars, la('species non in singularibus existentes', 'species non in singularibus existentes', 'species non in singularibus existentes'), 'species existing not in singular things', 'species existing not in singular things').
st_adjective(principal_forms_contained_in_the_divine_intelligence, la('formae principales quae divina intelligentia continentur', 'formae principales quae divina intelligentia continentur', 'formae principales quae divina intelligentia continentur'), 'master forms contained in the divine intelligence', 'master form contained in the divine intelligence').
st_adjective(having_in_his_wisdom_the_ratios_of_all_things, la('in sua sapientia rationes omnium rerum habens', 'in sua sapientia rationes omnium rerum habens', 'in sua sapientia rationes omnium rerum habens'), 'one having in His wisdom the types of all things', 'one having in His wisdom the types of all things').
st_adjective(said_of_god_or_of_powers_given_to_things, la('de Deo vel de virtutibus rebus datis dicta', 'de Deo vel de virtutibus rebus datis dicta', 'de Deo vel de virtutibus rebus datis dicta'), 'a saying of God or of the powers given to things', 'saying of God or of the powers given to things').
st_adjective(the_final_cause_of_all_things, la('causa finalis omnium rerum', 'causa finalis omnium rerum', 'causa finalis omnium rerum'), 'the final cause of all things', 'final cause of all things').
st_adjective(acting_for_an_end, la('propter finem agens', 'propter finem agens', 'propter finem agens'), 'one acting for an end', 'one acting for an end').
st_adjective(in_need_of_the_end, la('fine indigens', 'fine indigens', 'fine indigens'), 'in need of the end', 'one in need of the end').
st_adjective(the_first_agent_of_all_things, la('primum agens omnium', 'primum agens omnium', 'primum agens omnium'), 'the first agent producing everything', 'first agent producing everything').
st_adjective(desired_by_all_things, la('ab omnibus appetitus', 'ab omnibus appetitus', 'ab omnibus appetitus'), 'desired by all things', 'thing desired by all things').
st_adjective(having_prior_and_posterior_in_himself, la('in se prius et posterius habens', 'in se prius et posterius habens', 'in se prius et posterius habens'), 'one in whom are before and after', 'one in whom are before and after').
st_adjective(one_principle_in_reality_considered_as_many_in_reason, la('unum principium secundum rem, in quo multa secundum rationem considerantur', 'unum principium secundum rem, in quo multa secundum rationem considerantur', 'unum principium secundum rem, in quo multa secundum rationem considerantur'), 'one principle in reality, in whom many things are considered in reason', 'one principle in reality considered as many in reason').
st_adjective(intending_only_to_communicate_his_goodness_which_every_creature_seeks, la('intendens solum communicare suam bonitatem, quam omnis creatura consequi intendit', 'intendens solum communicare suam bonitatem, quam omnis creatura consequi intendit', 'intendens solum communicare suam bonitatem, quam omnis creatura consequi intendit'), 'one intending only to communicate His goodness, which every creature intends to acquire', 'one intending only to communicate His goodness').
st_sense(sensus(quantum_ad_definitionem_entis_causati), 'quantum ad definitionem entis quod est causatum', 'as to the definition of a caused being').
st_sense(sensus(quantum_ad_ea_quae_sequuntur_ad_ens_per_participationem), 'quantum ad ea quae sequuntur ad ens per participationem', 'as to what follows on being by participation').
st_sense(sensus(de_his_quae_considerantur_secundum_habitudinem_ad_causam_agentem), 'de his quae considerantur secundum habitudinem quam habent ad causam agentem', 'of things considered in their relation to the agent cause').
st_sense(sensus(de_his_quae_accipiuntur_ut_abstracta_secundum_rationem), 'de his quae accipiuntur ut abstracta secundum rationem', 'of things taken as abstract in reason').
st_sense(sensus(de_fieri_particulari_quod_est_de_forma_in_formam), 'de fieri particulari, quod est de forma in formam', 'of particular becoming, from form to form').
st_sense(sensus(de_emanatione_rerum_ab_universali_principio_essendi), 'de emanatione rerum ab universali principio essendi', 'of the emanation of things from the universal principle of being').
st_sense(sensus(de_eo_quod_creatur_ut_totum), 'de eo quod creatur ut totum', 'of what is created as a whole').
st_sense(sensus(de_eo_quod_concreatur_ut_id_quod_se_habet_ex_parte_potentiae), 'de eo quod concreatur, ut id quod se habet ex parte potentiae', 'of what is created with it, as that which is on the side of potency').
st_sense(sensus(secundum_naturam_similitudine_speciei), 'secundum naturam, similitudine speciei', 'in nature, by likeness of species').
st_sense(sensus(secundum_repraesentationem_rationis_intellectae_a_deo), 'secundum repraesentationem rationis intellectae a Deo', 'by representation of the type understood by God').
st_sense(sensus(de_agente_imperfecto_quod_natum_est_agere_et_pati), 'de agente imperfecto, quod natum est agere et pati', 'of an imperfect agent, apt both to act and to be acted upon').
st_sense(sensus(de_primo_agente_qui_est_agens_tantum), 'de primo agente, qui est agens tantum', 'of the first agent, who is agent only').
st_sense(sensus(de_forma_generati_secundum_se), 'de forma generati secundum se', 'of the form of the thing generated in itself').
st_sense(sensus(de_forma_generati_inquantum_est_similitudo_formae_generantis), 'de forma generati inquantum est similitudo formae generantis', 'of the form of the thing generated as a likeness of the generator''s form').
st_sense(sensus(secundum_rationem_quae_in_intellectu_nostro_prius_et_posterius_cadunt), 'secundum rationem, quorum quaedam prius cadunt in intellectu nostro quam alia', 'in reason, some of which fall into our understanding before others').

%   ---------------------------------------------------------------- I q.45

st_name(factio_ex_nihilo, 'factio alicuius ex nihilo', 'the making of something from nothing').
st_name(creatio_passive_accepta, 'creatio passive accepta', 'creation taken passively').
st_name(creatio_active_accepta, 'creatio active accepta', 'creation taken actively').
st_name(res_creata, 'res creata', 'the thing created').
st_name(caelum_et_terra, 'caelum et terra', 'heaven and earth').
st_name(esse_rei_creatae, 'esse rei creatae', 'the being of a created thing').
st_name(substantiae_immateriales, 'substantiae immateriales creatae', 'created immaterial substances').
st_name(creaturae_facientes_ex_contrario, 'creaturae quae aliquid ex contrario faciunt', 'the creatures that make something from its contrary').
st_name(actio_creandi, 'creare', 'to create').
st_name(proprietates_creaturae, 'proprietates creaturae', 'the properties of a creature').
st_name(operatio_naturae, 'operatio naturae et artis', 'the operation of nature and art').
st_name(generatio_animalium_ex_putrefactione, 'generatio animalium ex putrefactione', 'the generation of animals through putrefaction').
st_name(ea_quae_sunt_a_natura, 'ea quae sunt a natura', 'nature''s productions').
st_adjective(making_something_from_nothing, la('aliquid ex nihilo faciens', 'aliquid ex nihilo faciens', 'aliquid ex nihilo faciens'), 'a making of something from nothing', 'making of something from nothing').
st_adjective(from_being_to_being, la('ex ente in ens', 'ex ente in ens', 'ex ente in ens'), 'from being to being', 'thing from being to being').
st_adjective(constituting_something_from_what_already_was, la('ex eo quod iam erat aliquid constituens', 'ex eo quod iam erat aliquid constituens', 'ex eo quod iam erat aliquid constituens'), 'a constituting of something from what was already', 'constituting of something from what was already').
st_adjective(the_noblest_and_first_of_all_actions, la('nobilissima et prima inter omnes actiones', 'nobilissima et prima inter omnes actiones', 'nobilissima et prima inter omnes actiones'), 'the most noble action, and first among all actions', 'most noble and first of all actions').
st_adjective(having_nothing_as_its_material_cause, la('nihil ut causam materialem habens', 'nihil ut causam materialem habens', 'nihil ut causam materialem habens'), 'such as to have nothing as its material cause', 'thing having nothing as its material cause').
st_adjective(the_emanation_of_all_being_from_the_universal_cause, la('emanatio totius entis a causa universali', 'emanatio totius entis a causa universali', 'emanatio totius entis a causa universali'), 'the emanation of all being from the universal cause', 'emanation of all being from the universal cause').
st_adjective(possible_to_god, la('Deo possibilis', 'Deo possibilis', 'Deo possibilis'), 'possible to God', 'thing possible to God').
st_adjective(contrary_to_a_first_principle, la('contra aliquod primum principium', 'contra aliquod primum principium', 'contra aliquod primum principium'), 'contrary to a first principle', 'thing contrary to a first principle').
st_adjective(a_change_from_no_subject, la('mutatio ex nullo subiecto', 'mutatio ex nullo subiecto', 'mutatio ex nullo subiecto'), 'a change from no subject', 'change from no subject').
st_adjective(a_becoming_that_precedes_its_having_become, la('fieri quod praecedit factum esse', 'fieri quod praecedit factum esse', 'fieri quod praecedit factum esse'), 'a becoming that precedes its having been made', 'becoming that precedes its having been made').
st_adjective(a_crossing_of_an_infinite_distance, la('pertransitio infinitae distantiae', 'pertransitio infinitae distantiae', 'pertransitio infinitae distantiae'), 'a crossing of an infinite distance', 'crossing of an infinite distance').
st_adjective(required_if_god_is_the_universal_cause_of_all_being, la('necessaria si Deus est causa universalis totius esse', 'necessaria si Deus est causa universalis totius esse', 'necessaria si Deus est causa universalis totius esse'), 'required if God is the universal cause of all being', 'thing required if God is the universal cause of all being').
st_adjective(something_in_the_creature, la('aliquid in creatura', 'aliquid in creatura', 'aliquid in creatura'), 'something in the creature', 'thing in the creature').
st_adjective(a_relation_to_the_creator_as_principle_of_its_being, la('relatio quaedam ad creatorem ut ad principium sui esse', 'relatio quaedam ad creatorem ut ad principium sui esse', 'relatio quaedam ad creatorem ut ad principium sui esse'), 'a certain relation to the Creator as to the principle of its being', 'relation to the Creator as to the principle of its being').
st_adjective(something_in_the_creator, la('aliquid in creatore', 'aliquid in creatore', 'aliquid in creatore'), 'something in the Creator', 'thing in the Creator').
st_adjective(a_medium_between_creator_and_creature, la('medium inter creatorem et creaturam', 'medium inter creatorem et creaturam', 'medium inter creatorem et creaturam'), 'a medium between the Creator and the creature', 'medium between the Creator and the creature').
st_adjective(both_subject_and_term_of_creation, la('subiectum creationis et terminus', 'subiectum creationis et terminus', 'subiectum creationis et terminus'), 'both the subject and the term of creation', 'thing both subject and term of creation').
st_adjective(a_making_according_to_the_whole_substance, la('factio secundum totam substantiam', 'factio secundum totam substantiam', 'factio secundum totam substantiam'), 'a making according to the whole substance', 'making according to the whole substance').
st_adjective(what_remains_of_action_and_passion_without_motion, la('id quod remanet ab actione et passione subtracto motu', 'id quod remanet ab actione et passione subtracto motu', 'id quod remanet ab actione et passione subtracto motu'), 'what remains of action and passion when motion is removed', 'thing that remains of action and passion without motion').
st_adjective(a_real_relation_of_the_creature_to_god, la('relatio realis creaturae ad Deum', 'relatio realis creaturae ad Deum', 'relatio realis creaturae ad Deum'), 'a real relation of the creature to God', 'real relation of the creature to God').
st_adjective(properly_created, la('proprie creatum', 'proprie creatum', 'proprie creatum'), 'properly created', 'thing properly created').
st_adjective(subsisting, la('subsistens', 'subsistens', 'subsistens'), 'subsisting', 'thing subsisting').
st_adjective(from_nothing, la('ex nihilo', 'ex nihilo', 'ex nihilo'), 'from nothing', 'thing from nothing').
st_adjective(presupposed_in_natural_generation, la('in generatione naturali suppositum', 'in generatione naturali suppositum', 'in generatione naturali suppositum'), 'presupposed in natural generation', 'thing presupposed in natural generation').
st_adjective(a_creature_to_which_being_properly_belongs, la('creatura cui proprie convenit esse', 'creatura cui proprie convenit esse', 'creatura cui proprie convenit esse'), 'creatures to which being properly belongs, as subsisting composites', 'creature to which being properly belongs').
st_adjective(having_being_properly, la('cui proprie convenit esse', 'cui proprie convenit esse', 'cui proprie convenit esse'), 'that to which being properly belongs', 'thing to which being properly belongs').
st_adjective(only_from_creation, la('non nisi ex creatione existens', 'non nisi ex creatione existens', 'non nisi ex creatione existens'), 'existing only by creation', 'thing existing only by creation').
st_adjective(able_to_create, la('potens creare', 'potens creare', 'potens creare'), 'able to create', 'thing able to create').
st_adjective(having_finite_power, la('virtutem finitam habens', 'virtutem finitam habens', 'virtutem finitam habens'), 'possessed of a finite power', 'thing possessed of a finite power').
st_adjective(producing_being_absolutely, la('esse absolute producens', 'esse absolute producens', 'esse absolute producens'), 'such as to produce being absolutely', 'thing producing being absolutely').
st_adjective(common_to_the_whole_trinity, la('commune toti Trinitati', 'commune toti Trinitati', 'commune toti Trinitati'), 'common to the whole Trinity', 'thing common to the whole Trinity').
st_adjective(proper_to_a_person, la('proprium alicuius personae', 'proprium alicuius personae', 'proprium alicuius personae'), 'proper to some one person', 'thing proper to some one person').
st_adjective(caused_by_the_processions_of_the_divine_persons, la('a processionibus divinarum personarum causatum', 'a processionibus divinarum personarum causatum', 'a processionibus divinarum personarum causatum'), 'caused by the processions of the divine persons', 'thing caused by the processions of the divine persons').
st_adjective(attributed_differently_to_the_divine_persons, la('diversimode divinis personis attributum', 'diversimode divinis personis attributum', 'diversimode divinis personis attributum'), 'attributed diversely to the divine persons', 'thing attributed diversely to the divine persons').
st_adjective(reduced_to_one_essential_attribute_more_than_another, la('ad unum attributum essentiale magis quam ad aliud reductum', 'ad unum attributum essentiale magis quam ad aliud reductum', 'ad unum attributum essentiale magis quam ad aliud reductum'), 'reduced to one essential attribute more than to another', 'thing reduced to one essential attribute more than to another').
st_adjective(belonging_to_god_by_his_essence, la('Deo conveniens secundum suum esse, quod est eius essentia', 'Deo conveniens secundum suum esse, quod est eius essentia', 'Deo conveniens secundum suum esse, quod est eius essentia'), 'belonging to God according to His being, that is, His essence', 'thing belonging to God by His essence').
st_adjective(bearing_a_trace_of_the_trinity, la('vestigium Trinitatis habens', 'vestigium Trinitatis habens', 'vestigium Trinitatis habens'), 'bearing a trace of the Trinity', 'thing bearing a trace of the Trinity').
st_adjective(such_that_the_trinity_can_be_traced_from_it, la('ex quo Trinitas investigari potest', 'ex quo Trinitas investigari potest', 'ex quo Trinitas investigari potest'), 'such that the Trinity can be traced from it', 'thing from which the Trinity can be traced').
st_adjective(bearing_traces_of_the_trinity_to_infinity, la('vestigia Trinitatis in infinitum habentes', 'vestigia Trinitatis in infinitum habentes', 'vestigia Trinitatis in infinitum habentes'), 'such as to bear traces of the Trinity, each in each, to infinity', 'things bearing traces of the Trinity to infinity').
st_adjective(caused_in_some_way_by_the_processions_of_the_persons, la('a processionibus personarum aliquo modo causatum', 'a processionibus personarum aliquo modo causatum', 'a processionibus personarum aliquo modo causatum'), 'caused in some way by the processions of the persons', 'thing caused in some way by the processions of the persons').
st_adjective(having_substance_form_and_order_reducible_to_the_divine_persons, la('substantiam, formam et ordinem habens in divinas personas reducenda', 'substantiam, formam et ordinem habens in divinas personas reducenda', 'substantiam, formam et ordinem habens in divinas personas reducenda'), 'a thing having substance, form and order, to be reduced to the divine persons as to their cause', 'thing having substance, form and order reducible to the divine persons').
st_adjective(mixed_with_creation, la('creationi admixta', 'creationi admixta', 'creationi admixta'), 'mixed with the work of creation', 'thing mixed with the work of creation').
st_adjective(producing_a_form_not_from_anything, la('formam non ex aliquo producens', 'formam non ex aliquo producens', 'formam non ex aliquo producens'), 'producing a form not from anything', 'thing producing a form not from anything').
st_adjective(producing_a_substantial_form, la('formam substantialem producens', 'formam substantialem producens', 'formam substantialem producens'), 'productive of a substantial form', 'thing productive of a substantial form').
st_adjective(not_from_a_like_agent, la('non ab aliquo sibi simili', 'non ab aliquo sibi simili', 'non ab aliquo sibi simili'), 'not from a thing like to it', 'thing not from a thing like to it').
st_adjective(called_creatures, la('creaturae dicta', 'creaturae dicta', 'creaturae dicta'), 'called creatures', 'things called creatures').
st_adjective(making_properly_a_composite_from_matter, la('compositum ex materia proprie faciens', 'compositum ex materia proprie faciens', 'compositum ex materia proprie faciens'), 'properly making the composite, from matter', 'thing properly making the composite from matter').
st_sense(sensus(secundum_quod_creari_dicuntur_ea_quae_in_melius_reformantur), 'secundum quod creari dicuntur ea quae in melius reformantur', 'as things reformed for the better are said to be created').
st_sense(sensus(de_creatione_ut_est_emanatio_totius_esse), 'de creatione ut est emanatio totius esse', 'of creation as the emanation of all being').
st_sense(sensus(si_dignitas_actionis_ex_termino_a_quo_consideraretur), 'si dignitas actionis ex termino a quo consideraretur', 'if the dignity of an action were taken from its term whence').
st_sense(sensus(cum_mutationes_dignitatem_accipiant_a_termino_ad_quem), 'cum mutationes speciem et dignitatem accipiant a termino ad quem', 'since changes take their species and dignity from the term whither').
st_sense(sensus(de_emanatione_effectuum_particularium_a_causis_particularibus), 'de emanatione effectuum particularium a causis particularibus', 'of the emanation of particular effects from particular causes').
st_sense(sensus(de_prima_emanatione_ab_universali_rerum_principio), 'de prima emanatione ab universali rerum principio', 'of the first emanation from the universal principle of things').
st_sense(sensus(secundum_modum_intelligendi_et_significandi_tantum), 'secundum modum intelligendi et significandi tantum', 'only according to our mode of understanding and signifying').
st_sense(sensus(secundum_rem_qua_nihil_idem_aliter_se_habet_nunc_et_prius), 'secundum rem, qua nihil idem aliter se habet nunc et prius', 'in reality, where nothing the same is otherwise now and before').
st_sense(sensus(secundum_quod_creatio_significatur_ut_mutatio), 'secundum quod creatio significatur ut mutatio', 'as creation is signified as a change').
st_sense(sensus(secundum_quod_creatio_passive_accepta_est_in_creatura), 'secundum quod creatio passive accepta est in creatura, et est creatura', 'as creation taken passively is in the creature, and is a creature').
st_sense(sensus(secundum_diversa_ut_significatur_mutatio_et_ut_vere_est_relatio), 'secundum diversa, ut significatur mutatio et ut vere est relatio', 'in different respects, as creation is signified as a change and as it truly is a relation').
st_sense(sensus(ut_importat_propriam_rationem_obiecti_creationis), 'ut ly esse importat propriam rationem obiecti creationis', 'as "being" there imports the proper ratio of the object of creation').
st_sense(sensus(ut_importat_subiectum_creatum), 'ut ly esse importat subiectum creatum', 'as "being" there imports the created subject').
st_sense(sensus(quasi_ex_principiis_praeexistentibus), 'quasi ex principiis praeexistentibus', 'as if from pre-existing principles').
st_sense(sensus(ut_compositum_simul_cum_omnibus_suis_principiis_in_esse_producitur), 'ut compositum simul cum omnibus suis principiis in esse producitur', 'as the composite is brought into being together with all its principles').
st_sense(sensus(quantum_ad_ordinem_quo_virtus_creandi_communis_personis_convenit), 'quantum ad ordinem quo virtus creandi, communis tribus personis, eis convenit', 'as to the order in which the power of creating, common to the three persons, belongs to them').
st_sense(sensus(quasi_virtus_creandi_non_sit_communis_tribus_personis), 'quasi virtus creandi non sit communis tribus personis', 'as if the power of creating were not common to the three persons').
st_sense(sensus(per_rationem_naturalem_ut_trinitas_demonstretur), 'per rationem naturalem, ut Trinitas demonstretur', 'by natural reason, so that the Trinity is demonstrated').
st_sense(sensus(secundum_appropriata_per_quae_ex_creaturis_in_trinitatem_veniri_potest), 'secundum appropriata, per quae ex creaturis in Trinitatem veniri potest', 'by appropriated things, through which one can come from creatures to the Trinity').
st_sense(sensus(per_accidens_compositis_factis), 'per accidens, compositis factis', 'per accidens, when the composites are made').
st_sense(sensus(quasi_formae_ipsae_per_se_fiant), 'quasi formae ipsae per se fiant', 'as if the forms themselves were made per se').
st_sense(sensus(si_nullum_agens_naturale_sufficeret), 'si nullum agens naturale sufficeret', 'if no natural agent sufficed').
st_sense(sensus(cum_sufficiat_agens_universale_quod_est_virtus_caelestis), 'cum sufficiat agens universale, quod est virtus caelestis', 'since the universal agent, the heavenly power, suffices').

%   ---------------------------------------------------------------- I q.46

st_name(mundus, 'mundus', 'the world').
st_name(motus, 'motus', 'movement').
st_name(tempus, 'tempus', 'time').
st_name(novitas_mundi, 'novitas mundi', 'the newness of the world').
st_name(artes_et_habitationes, 'artes et habitationes regionum', 'the arts and the inhabiting of countries').
st_adjective(existing_from_eternity, la('ab aeterno existens', 'ab aeterno existens', 'ab aeterno existens'), 'existing from eternity', 'thing existing from eternity').
st_adjective(necessarily_always_existing, la('necessario semper existens', 'necessario semper existens', 'necessario semper existens'), 'such as necessarily to exist always', 'thing necessarily existing always').
st_adjective(preceded_by_a_matter_in_potency_to_it, la('a materia in potentia ad ipsum praecessus', 'a materia in potentia ad ipsum praecessus', 'a materia in potentia ad ipsum praecessus'), 'preceded by a matter in potency to it', 'thing preceded by a matter in potency to it').
st_adjective(containing_incorruptible_things, la('incorruptibilia continens', 'incorruptibilia continens', 'incorruptibilia continens'), 'containing incorruptible things', 'thing containing incorruptible things').
st_adjective(containing_an_ungenerated_matter_and_heaven, la('materiam et caelum ingenita continens', 'materiam et caelum ingenita continens', 'materiam et caelum ingenita continens'), 'containing an unbegotten matter and heaven', 'thing containing an unbegotten matter and heaven').
st_adjective(preceded_by_a_vacuum, la('a vacuo praecessus', 'a vacuo praecessus', 'a vacuo praecessus'), 'preceded by a vacuum', 'thing preceded by a vacuum').
st_adjective(beginning_to_move_only_upon_some_preexisting_change, la('non incipiens movere nisi aliquo motu praeexistente', 'non incipiens movere nisi aliquo motu praeexistente', 'non incipiens movere nisi aliquo motu praeexistente'), 'one who begins to move only upon some pre-existing movement', 'one who begins to move only upon some pre-existing movement').
st_adjective(always_in_its_beginning_and_end, la('semper in suo principio et fine', 'semper in suo principio et fine', 'semper in suo principio et fine'), 'always in its beginning and end', 'thing always in its beginning and end').
st_adjective(prior_to_the_world_in_duration, la('prior mundo duratione', 'prior mundo duratione', 'prior mundo duratione'), 'prior to the world by duration', 'one prior to the world by duration').
st_adjective(the_sufficient_cause_of_the_world_from_eternity, la('ab aeterno sufficiens causa mundi', 'ab aeterno sufficiens causa mundi', 'ab aeterno sufficiens causa mundi'), 'the sufficient cause of the world from eternity', 'sufficient cause of the world from eternity').
st_adjective(acting_by_an_eternal_action, la('actione aeterna agens', 'actione aeterna agens', 'actione aeterna agens'), 'one whose action is eternal', 'one whose action is eternal').
st_adjective(depending_for_its_being_on_the_will_of_god, la('cuius esse ex voluntate Dei dependet', 'cuius esse ex voluntate Dei dependet', 'cuius esse ex voluntate Dei dependet'), 'a thing whose being depends on the will of God', 'thing whose being depends on the will of God').
st_adjective(possible_before_it_was_by_the_active_power_of_god, la('antequam esset possibilis secundum potentiam activam Dei', 'antequam esset possibilis secundum potentiam activam Dei', 'antequam esset possibilis secundum potentiam activam Dei'), 'possible before it existed, by the active power of God', 'thing possible before it existed by the active power of God').
st_adjective(preceded_by_a_place_or_space, la('a loco aut spatio praecessus', 'a loco aut spatio praecessus', 'a loco aut spatio praecessus'), 'preceded by a place or space', 'thing preceded by a place or space').
st_adjective(having_being_after_non_being_as_god_willed, la('habens esse post non esse, qualem Deus voluit', 'habens esse post non esse, qualem Deus voluit', 'habens esse post non esse, qualem Deus voluit'), 'such as to have being after not being, as God willed', 'thing having being after not being as God willed').
st_adjective(held_by_faith_alone, la('sola fide tentus', 'sola fide tentus', 'sola fide tentus'), 'held by faith alone', 'thing held by faith alone').
st_adjective(demonstrably_the_efficient_cause_of_the_world, la('demonstrative causa effectiva mundi', 'demonstrative causa effectiva mundi', 'demonstrative causa effectiva mundi'), 'demonstrably the effective cause of the world', 'one demonstrably the effective cause of the world').
st_adjective(an_agent_by_intellect, la('agens per intellectum', 'agens per intellectum', 'agens per intellectum'), 'one acting by intellect', 'one acting by intellect').
st_adjective(begun_at_determinate_times, la('ex determinatis temporibus incepta', 'ex determinatis temporibus incepta', 'ex determinatis temporibus incepta'), 'begun at some fixed time', 'things begun at some fixed time').
st_adjective(proved_from_this_that_nothing_can_equal_god, la('probata ex hoc quod nihil Deo aequari potest', 'probata ex hoc quod nihil Deo aequari potest', 'probata ex hoc quod nihil Deo aequari potest'), 'proved from this, that nothing can be equal to God', 'thing proved from this, that nothing can be equal to God').
st_adjective(proved_from_the_impossibility_of_traversing_infinite_days, la('probata ex hoc quod infiniti dies pertransiri non possunt', 'probata ex hoc quod infiniti dies pertransiri non possunt', 'probata ex hoc quod infiniti dies pertransiri non possunt'), 'proved from this, that infinite days cannot be passed through', 'thing proved from the impossibility of passing through infinite days').
st_adjective(proved_from_the_impossibility_of_infinite_efficient_causes, la('probata ex hoc quod in causis efficientibus non est procedere in infinitum', 'probata ex hoc quod in causis efficientibus non est procedere in infinitum', 'probata ex hoc quod in causis efficientibus non est procedere in infinitum'), 'proved from this, that there is no infinite series in efficient causes', 'thing proved from the impossibility of an infinite series of efficient causes').
st_adjective(proved_from_the_impossibility_of_infinite_souls_in_act, la('probata ex hoc quod infinitae animae actu esse non possunt', 'probata ex hoc quod infinitae animae actu esse non possunt', 'probata ex hoc quod infinitae animae actu esse non possunt'), 'proved from this, that an infinite number of souls cannot actually exist', 'thing proved from the impossibility of infinite souls in act').
st_adjective(knowable_only_from_the_divine_will, la('non nisi ex voluntate divina cognoscibilis', 'non nisi ex voluntate divina cognoscibilis', 'non nisi ex voluntate divina cognoscibilis'), 'knowable only from the divine will', 'thing knowable only from the divine will').
st_adjective(necessarily_prior_in_duration_to_what_he_makes, la('necessario prior facto duratione', 'necessario prior facto duratione', 'necessario prior facto duratione'), 'necessarily prior in duration to the thing He makes', 'one necessarily prior in duration to the thing made').
st_adjective(made_from_nothing_as_not_made_from_something, la('ex nihilo factus, non post nihilum, sed quia non de aliquo', 'ex nihilo factus, non post nihilum, sed quia non de aliquo', 'ex nihilo factus, non post nihilum, sed quia non de aliquo'), 'made from nothing, not after nothing, but as not made from anything', 'thing made from nothing as not made from anything').
st_adjective(an_intellect_deliberating_what_is_to_be_done, la('intellectus deliberando investigans quid agendum sit', 'intellectus deliberando investigans quid agendum sit', 'intellectus deliberando investigans quid agendum sit'), 'an intellect which deliberates to find out what should be done', 'intellect deliberating what should be done').
st_adjective(compatible_with_an_eternal_world, la('cum aeternitate mundi compossibiles', 'cum aeternitate mundi compossibiles', 'cum aeternitate mundi compossibiles'), 'compatible with the eternity of the world', 'things compatible with the eternity of the world').
st_adjective(in_the_beginning_of_time, la('in principio temporis', 'in principio temporis', 'in principio temporis'), 'in the beginning of time', 'thing in the beginning of time').
st_adjective(in_time, la('in tempore', 'in tempore', 'in tempore'), 'in time', 'thing in time').
st_adjective(created_in_the_indivisible_beginning_of_time, la('in principio temporis indivisibili creatum', 'in principio temporis indivisibili creatum', 'in principio temporis indivisibili creatum'), 'created in the indivisible beginning of time', 'thing created in the indivisible beginning of time').
st_adjective(that_by_which_heaven_and_earth_were_created_together_with_time, la('qua caelum et terra simul cum tempore creata sunt', 'qua caelum et terra simul cum tempore creata sunt', 'qua caelum et terra simul cum tempore creata sunt'), 'that by which heaven and earth were created together with time', 'thing by which heaven and earth were created together with time').
st_sense(sensus(quantum_ad_modum_naturalem_quo_generabilia_incipiunt), 'quantum ad modum naturalem quo generabilia et corruptibilia incipiunt esse', 'as to the natural mode in which generable and corruptible things begin to be').
st_sense(sensus(simpliciter_etiam_per_creationem), 'simpliciter, etiam per creationem', 'absolutely, even by creation').
st_sense(sensus(quantum_ad_inceptionem_per_generationem), 'quantum ad inceptionem per generationem', 'as to a beginning by generation').
st_sense(sensus(quantum_ad_productionem_in_esse_per_creationem), 'quantum ad productionem in esse per creationem', 'as to production into being by creation').
st_sense(sensus(contra_ponentes_mobilia_aeterna_sed_motum_non_aeternum), 'contra eos qui ponebant mobilia aeterna, sed motum non aeternum', 'against those who held eternal movable things but not eternal movement').
st_sense(sensus(si_mobilia_per_creationem_incoeperunt), 'si mobilia per creationem incoeperunt', 'if the movable things began by creation').
st_sense(sensus(de_agente_particulari_quod_praesupponit_materiam_et_tempus), 'de agente particulari, quod praesupponit materiam et tempus', 'of a particular agent, which presupposes matter and time').
st_sense(sensus(de_agente_universali_quod_producit_rem_et_tempus), 'de agente universali, quod producit rem et tempus', 'of the universal agent, which produces the thing and time').
st_sense(sensus(supposita_aeternitate_motus), 'supposita aeternitate motus', 'supposing the eternity of movement').
st_sense(sensus(si_motus_incipiat), 'si motus incipiat', 'if movement begins').
st_sense(sensus(si_principium_temporis_esset_mensura_creationis), 'si principium temporis esset mensura creationis', 'if the beginning of time were the measure of creation').
st_sense(sensus(quia_simul_cum_tempore_caelum_et_terra_creata_sunt), 'quia simul cum tempore caelum et terra creata sunt', 'because heaven and earth were created together with time').
st_sense(sensus(quasi_in_ipso_primo_nunc_sit_tempus), 'quasi in ipso primo nunc sit tempus', 'as if time were in the first now itself').
st_sense(sensus(quia_ab_eo_incipit_tempus), 'quia ab eo incipit tempus', 'because time begins from it').
st_sense(sensus(in_causis_efficientibus_per_accidens), 'quod in causis efficientibus per accidens proceditur in infinitum, ut homo generatur ab homine', 'that there is an infinite series of efficient causes accidentally, as man is begotten of man').
st_sense(sensus(in_causis_efficientibus_per_se), 'quod in causis efficientibus per se proceditur in infinitum, quod improbatur', 'that there is an infinite series of efficient causes per se, which is disproved').

%   ---------------------------------------------------------------- I q.47

st_name(distinctio_et_multitudo_rerum, 'distinctio et multitudo rerum', 'the distinction and multitude of things').
st_name(finis_creaturae, 'finis creaturae', 'the end of the creation').
st_name(inaequalitas_rerum, 'inaequalitas rerum', 'the inequality of things').
st_adjective(from_the_intention_of_the_first_agent, la('ex intentione primi agentis', 'ex intentione primi agentis', 'ex intentione primi agentis'), 'from the intention of the first agent', 'thing from the intention of the first agent').
st_adjective(being_from_god, la('a Deo', 'a Deo', 'a Deo'), 'from God', 'thing from God').
st_adjective(supremely_one, la('maxime unus', 'maxime unus', 'maxime unus'), 'supremely one', 'thing supremely one').
st_adjective(the_one_exemplar_cause_of_his_effect, la('unus et causa exemplaris sui effectus', 'unus et causa exemplaris sui effectus', 'unus et causa exemplaris sui effectus'), 'one and the exemplar cause of His effect', 'one who is one and the exemplar cause of his effect').
st_adjective(required_to_represent_the_divine_goodness, la('ad repraesentandam divinam bonitatem requisitus', 'ad repraesentandam divinam bonitatem requisitus', 'ad repraesentandam divinam bonitatem requisitus'), 'required to represent the divine goodness, which one creature cannot do sufficiently', 'thing required to represent the divine goodness').
st_adjective(a_voluntary_agent_acting_by_an_understood_form, la('agens voluntarium per formam intellectam agens', 'agens voluntarium per formam intellectam agens', 'agens voluntarium per formam intellectam agens'), 'a voluntary agent, acting by an intellectual form', 'voluntary agent acting by an intellectual form').
st_adjective(able_to_make_many_things_though_one, la('licet unus, potens multa facere', 'licet unus, potens multa facere', 'licet unus, potens multa facere'), 'able, though one, to make many things', 'one able, though one, to make many things').
st_adjective(representing_the_first_exemplar_perfectly, la('exemplar primum perfecte repraesentans', 'exemplar primum perfecte repraesentans', 'exemplar primum perfecte repraesentans'), 'such as to represent the first exemplar perfectly', 'thing representing the first exemplar perfectly').
st_adjective(equal_to_its_end_which_is_god, la('fini qui est Deus adaequatus', 'fini qui est Deus adaequatus', 'fini qui est Deus adaequatus'), 'a means equal to its end, which is God', 'thing equal to its end which is God').
st_adjective(caused_by_the_wisdom_of_god, la('ex sapientia Dei causata', 'ex sapientia Dei causata', 'ex sapientia Dei causata'), 'caused by the wisdom of God', 'thing caused by the wisdom of God').
st_adjective(making_all_things_equal, la('omnia aequalia faciens', 'omnia aequalia faciens', 'omnia aequalia faciens'), 'one who makes all things equal', 'one who makes all things equal').
st_adjective(the_best_agent, la('optimus', 'optimus', 'optimus'), 'the best', 'one who is the best').
st_adjective(one_in_unity, la('unus', 'unus', 'unus'), 'one', 'one who is one').
st_adjective(presupposing_inequality_in_giving_being, la('inaequalitatem rerum praesupponens in operatione qua esse communicat', 'inaequalitatem rerum praesupponens in operatione qua esse communicat', 'inaequalitatem rerum praesupponens in operatione qua esse communicat'), 'one who presupposes an inequality of things to the operation whereby He gives being', 'one presupposing an inequality of things in giving being').
st_adjective(required_for_the_perfection_of_the_universe, la('ad perfectionem universi requisita', 'ad perfectionem universi requisita', 'ad perfectionem universi requisita'), 'required for the perfection of the universe', 'thing required for the perfection of the universe').
st_adjective(the_cause_of_the_formal_distinction_of_things, la('causa distinctionis formalis rerum', 'causa distinctionis formalis rerum', 'causa distinctionis formalis rerum'), 'the cause of the formal distinction of things', 'cause of the formal distinction of things').
st_adjective(making_the_universe_best_as_a_whole_and_one_creature_better_than_another, la('totum universum optimum constituens, unam creaturam alia meliorem', 'totum universum optimum constituens, unam creaturam alia meliorem', 'totum universum optimum constituens, unam creaturam alia meliorem'), 'one who made the universe best as a whole, and one creature better than another', 'one making the universe best as a whole').
st_adjective(sharing_only_in_an_equality_of_proportion, la('aequalitatem proportionis tantum participans', 'aequalitatem proportionis tantum participans', 'aequalitatem proportionis tantum participans'), 'such as to share in an equality of proportion only', 'thing sharing in an equality of proportion only').
st_adjective(a_maker_of_many_worlds, la('plures mundos producens', 'plures mundos producens', 'plures mundos producens'), 'one who has produced many worlds', 'one producing many worlds').
st_adjective(creating_by_a_reason_with_infinite_power, la('non sine ratione creans, potentia infinitus', 'non sine ratione creans, potentia infinitus', 'non sine ratione creans, potentia infinitus'), 'one who created things not without a reason, and whose power is infinite', 'one creating by a reason with infinite power').
st_adjective(doing_what_is_better, la('faciens quod melius est', 'faciens quod melius est', 'faciens quod melius est'), 'one who does what is best', 'one doing what is best').
st_adjective(having_a_form_in_matter, la('formam in materia habens', 'formam in materia habens', 'formam in materia habens'), 'a thing having a form in matter', 'thing having a form in matter').
st_adjective(multipliable_in_number, la('secundum numerum multiplicabilis', 'secundum numerum multiplicabilis', 'secundum numerum multiplicabilis'), 'such as can be multiplied in number', 'thing multipliable in number').
st_adjective(the_whole_of_things_from_god_ordered_to_each_other_and_to_god, la('universitas eorum quae sunt a Deo, ad invicem et ad Deum ordinata', 'universitas eorum quae sunt a Deo, ad invicem et ad Deum ordinata', 'universitas eorum quae sunt a Deo, ad invicem et ad Deum ordinata'), 'the whole of what comes from God, ordered to each other and to God', 'whole of things from God ordered to each other and to God').
st_adjective(ordering_all_things_in_one_order_and_to_one_end, la('omnia uno ordine et ad unum ordinans', 'omnia uno ordine et ad unum ordinans', 'omnia uno ordine et ad unum ordinans'), 'one who orders all things in one order and to one end', 'one ordering all things in one order and to one end').
st_adjective(intending_material_plurality_as_end, la('pluralitatem materialem ut finem intendens', 'pluralitatem materialem ut finem intendens', 'pluralitatem materialem ut finem intendens'), 'one who intends material plurality as the end', 'one intending material plurality as end').
st_adjective(composed_of_the_whole_of_its_matter, la('ex sua tota materia constans', 'ex sua tota materia constans', 'ex sua tota materia constans'), 'composed of the whole of its matter', 'thing composed of the whole of its matter').
st_sense(sensus(de_agente_per_naturam_quod_agit_per_formam_per_quam_est), 'de agente per naturam, quod agit per formam per quam est', 'of a natural agent, which acts by the form which makes it what it is').
st_sense(sensus(de_agente_voluntario_quod_agit_per_formam_intellectam), 'de agente voluntario, quale est Deus, quod agit per formam intellectam', 'of a voluntary agent, such as God is, which acts by an intellectual form').
st_sense(sensus(de_exemplato_quod_perfecte_repraesentat_exemplar), 'de exemplato quod perfecte repraesentat exemplar, ut imago increata', 'of a representation which reflects the exemplar perfectly, as the uncreated image').
st_sense(sensus(de_exemplato_quod_non_perfecte_repraesentat), 'de exemplato quod non perfecte repraesentat exemplar, ut omnis creatura', 'of a representation which does not reflect the exemplar perfectly, as every creature').
st_sense(sensus(quando_id_quod_est_ad_finem_adaequat_finem), 'quando id quod est ad finem adaequat finem', 'when the means is equal to the end').
st_sense(sensus(quando_non_adaequat_ut_creatura_deum), 'quando non adaequat finem, sicut creatura finem qui est Deus', 'when it is not equal to the end, as the creature to its end, which is God').
st_sense(sensus(producere_totum_effectum_optimum), 'producere totum effectum suum optimum', 'to produce an effect which is best in its entirety').
st_sense(sensus(quamlibet_partem_facere_optimam_simpliciter), 'quamlibet partem totius facere optimam simpliciter', 'to make every part of the whole the best absolutely').
st_sense(sensus(de_primo_quod_procedit_ab_unitate_scilicet_filio), 'de primo quod procedit ab unitate, scilicet filio, cui appropriatur aequalitas', 'of the first that proceeds from unity, the Son, to whom equality is appropriated').
st_sense(sensus(de_creatura_cui_competit_inaequalitas), 'de creatura, cui competit inaequalitas', 'of the creature, to which inequality belongs').
st_sense(sensus(in_retributione_praemiorum), 'in retributione praemiorum, quorum inaequalitas debetur inaequalibus meritis', 'in the distribution of rewards, whose inequality is due to unequal merits').
st_sense(sensus(in_constitutione_rerum), 'in constitutione rerum', 'in the constitution of things').
st_sense(sensus(de_eo_quod_non_constat_ex_tota_sua_materia), 'de eo quod non constat ex tota sua materia', 'of what is not composed of the whole of its matter').
st_sense(sensus(de_mundo_qui_constat_ex_tota_sua_materia), 'de mundo, qui constat ex tota sua materia', 'of the world, which is composed of the whole of its matter').

%   ---------------------------------------------------------------- I q.48

st_name(malum, 'malum', 'evil').
st_name(bonum_et_malum, 'bonum et malum', 'good and evil').
st_name(bonum_inquantum_bonum, 'bonum, secundum quod est bonum', 'good as such').
st_name(malum_in_rebus_voluntariis, 'malum in rebus voluntariis', 'evil in voluntary things').
st_name(defectus_creaturae_se_in_esse_non_conservandi, 'defectus creaturae quod se in esse conservare non potest', 'the defect of a creature in not being able to preserve its own existence').
st_name(corruptio_in_rebus_irrationalibus, 'corruptio et defectus in rebus irrationalibus', 'the corruption and defect in irrational creatures').
st_name(tentatio, 'tentatio', 'temptation').
st_name(culpa, 'culpa', 'fault').
st_name(poena, 'poena', 'pain').
st_name(divisio_mali_per_poenam_et_culpam, 'divisio mali per poenam et culpam', 'the division of evil into pain and fault').
st_adjective(a_fitting_division, la('divisio conveniens', 'divisio conveniens', 'divisio conveniens'), 'a fitting division of evil in voluntary things, neither insufficient nor superfluous', 'fitting division of evil in voluntary things').
st_adjective(signifying_an_absence_of_good, la('absentiam boni significans', 'absentiam boni significans', 'absentiam boni significans'), 'such as to signify an absence of good', 'thing signifying an absence of good').
st_adjective(a_genus, la('genus quoddam', 'genus quoddam', 'genus quoddam'), 'a genus', 'genus').
st_adjective(a_difference_constituting_a_species, la('differentia constitutiva speciei', 'differentia constitutiva speciei', 'differentia constitutiva speciei'), 'a difference constituting a species', 'difference constituting a species').
st_adjective(an_extreme_of_two_contraries, la('unum contrariorum', 'unum contrariorum', 'unum contrariorum'), 'one of two contraries', 'one of two contraries').
st_adjective(acting_by_corrupting_good, la('agens, corrumpendo bonum', 'agens, corrumpendo bonum', 'agens, corrumpendo bonum'), 'such as to act, by corrupting good', 'thing acting by corrupting good').
st_adjective(belonging_to_the_perfection_of_the_universe, la('ad perfectionem universitatis rerum pertinens', 'ad perfectionem universitatis rerum pertinens', 'ad perfectionem universitatis rerum pertinens'), 'such as to belong to the perfection of the universe', 'thing belonging to the perfection of the universe').
st_adjective(an_existing_being, la('ens existens', 'ens existens', 'ens existens'), 'an existing being', 'existing being').
st_adjective(having_the_nature_of_good, la('rationem bonitatis habens', 'rationem bonitatis habens', 'rationem bonitatis habens'), 'such as to have the nature of good', 'thing having the nature of good').
st_adjective(found_in_things, la('in rebus inventum', 'in rebus inventum', 'in rebus inventum'), 'found in things', 'thing found in things').
st_adjective(a_being_or_a_privation_of_being, la('ens aliquod vel privatio entis', 'ens aliquod vel privatio entis', 'ens aliquod vel privatio entis'), 'either something or a privation of something', 'thing that is something or a privation of something').
st_adjective(a_being_in_things, la('ens in rebus', 'ens in rebus', 'ens in rebus'), 'a being in things', 'being in things').
st_adjective(a_thing, la('res quaedam', 'res quaedam', 'res quaedam'), 'a thing', 'thing').
st_adjective(always_making_what_is_better, la('semper faciens quod melius est', 'semper faciens quod melius est', 'semper faciens quod melius est'), 'one who always makes what is best', 'one always making what is best').
st_adjective(found_in_things_made_by_god, la('in rebus a Deo conditis inventum', 'in rebus a Deo conditis inventum', 'in rebus a Deo conditis inventum'), 'found in things made by God', 'thing found in things made by God').
st_adjective(the_failing_of_a_thing_in_goodness, la('defectus alicuius a bono', 'defectus alicuius a bono', 'defectus alicuius a bono'), 'in this, that a thing fails in goodness', 'failing of a thing in goodness').
st_adjective(a_being_as_signifying_the_truth_of_a_proposition, la('ens, ut significat veritatem propositionis', 'ens, ut significat veritatem propositionis', 'ens, ut significat veritatem propositionis'), 'a being, in the sense of the truth of a proposition', 'being in the sense of the truth of a proposition').
st_adjective(making_what_is_best_in_the_whole_not_in_every_part, la('faciens quod melius est in toto, non in unaquaque parte', 'faciens quod melius est in toto, non in unaquaque parte', 'faciens quod melius est in toto, non in unaquaque parte'), 'one who makes what is best in the whole, not in every part', 'one making what is best in the whole, not in every part').
st_adjective(in_good_as_in_its_subject, la('in bono sicut in subiecto', 'in bono sicut in subiecto', 'in bono sicut in subiecto'), 'in good as in its subject', 'thing in good as in its subject').
st_adjective(in_what_exists, la('in existentibus', 'in existentibus', 'in existentibus'), 'in that which exists', 'thing in that which exists').
st_adjective(a_non_being, la('non ens', 'non ens', 'non ens'), 'a non-being', 'non-being').
st_adjective(requiring_a_being_as_its_subject, la('requirens ens in quo sit sicut in subiecto', 'requirens ens in quo sit sicut in subiecto', 'requirens ens in quo sit sicut in subiecto'), 'such as to require being as its subject', 'thing requiring being as its subject').
st_adjective(contraries, la('contraria', 'contraria', 'contraria'), 'contraries', 'contraries').
st_adjective(a_privation_whose_subject_is_being_in_potency, la('privatio cuius subiectum est ens in potentia', 'privatio cuius subiectum est ens in potentia', 'privatio cuius subiectum est ens in potentia'), 'a privation, whose subject is being in potentiality', 'privation whose subject is being in potentiality').
st_adjective(in_a_good_other_than_the_good_opposed_to_it, la('in quodam alio bono quam quod ei opponitur', 'in quodam alio bono quam quod ei opponitur', 'in quodam alio bono quam quod ei opponitur'), 'in some good other than the good opposed to it', 'thing in some good other than the good opposed to it').
st_adjective(wholly_consuming_good, la('totaliter consumens bonum', 'totaliter consumens bonum', 'totaliter consumens bonum'), 'such as to consume good wholly', 'thing wholly consuming good').
st_adjective(hurting_by_taking_away_good, la('nocens inquantum adimit bonum', 'nocens inquantum adimit bonum', 'nocens inquantum adimit bonum'), 'such as to hurt by taking away good', 'thing hurting by taking away good').
st_adjective(always_taking_away_from_a_finite_created_good, la('semper aliquid auferens a bono creato finito', 'semper aliquid auferens a bono creato finito', 'semper aliquid auferens a bono creato finito'), 'such as always to take away something from a finite created good', 'thing always taking from a finite created good').
st_adjective(leaving_the_aptitude_of_the_subject_in_its_root, la('habilitatem subiecti in sua radice relinquens', 'habilitatem subiecti in sua radice relinquens', 'habilitatem subiecti in sua radice relinquens'), 'such as to leave the aptitude of the subject in its root, the substance of the subject', 'thing leaving the aptitude of the subject in its root').
st_adjective(either_pain_or_fault, la('vel poena vel culpa', 'vel poena vel culpa', 'vel poena vel culpa'), 'either a pain or a fault', 'thing that is either a pain or a fault').
st_adjective(an_evil, la('malum quoddam', 'malum quoddam', 'malum quoddam'), 'an evil', 'evil').
st_adjective(hurting, la('nocens', 'nocens', 'nocens'), 'such as to hurt', 'thing that hurts').
st_adjective(a_pain, la('poenale', 'poenale', 'poenale'), 'penal', 'penal thing').
st_adjective(a_subtraction_of_form_and_integrity_or_of_due_operation, la('subtractio formae et integritatis vel debitae operationis', 'subtractio formae et integritatis vel debitae operationis', 'subtractio formae et integritatis vel debitae operationis'), 'a subtraction either of the form and integrity of a thing or of its due operation', 'subtraction of form and integrity or of due operation').
st_adjective(having_more_of_evil_than_pain, la('plus de ratione mali habens quam poena', 'plus de ratione mali habens quam poena', 'plus de ratione mali habens quam poena'), 'such as to have more of evil than pain has', 'thing having more of evil than pain').
st_adjective(having_more_of_evil_than_fault, la('plus de ratione mali habens quam culpa', 'plus de ratione mali habens quam culpa', 'plus de ratione mali habens quam culpa'), 'such as to have more of evil than fault has', 'thing having more of evil than fault').
st_adjective(related_to_fault_as_reward_to_merit, la('ad culpam se habens ut praemium ad meritum', 'ad culpam se habens ut praemium ad meritum', 'ad culpam se habens ut praemium ad meritum'), 'related to fault as reward to merit', 'thing related to fault as reward to merit').
st_adjective(opposed_to_the_good_of_the_agent, la('bono agentis oppositum', 'bono agentis oppositum', 'bono agentis oppositum'), 'opposed to the good of the agent', 'thing opposed to the good of the agent').
st_adjective(a_privation_of_the_end, la('privatio finis', 'privatio finis', 'privatio finis'), 'a privation of the end', 'privation of the end').
st_adjective(that_which_wisdom_inflicts_pain_to_avoid, la('id ad quod vitandum sapientia infert poenam', 'id ad quod vitandum sapientia infert poenam', 'id ad quod vitandum sapientia infert poenam'), 'that which divine wisdom inflicts pain to prevent', 'thing divine wisdom inflicts pain to prevent').
st_adjective(that_by_which_one_becomes_evil, la('id ex quo fit aliquis malus', 'id ex quo fit aliquis malus', 'id ex quo fit aliquis malus'), 'that by which one becomes evil', 'thing by which one becomes evil').
st_adjective(that_of_which_god_is_the_author, la('id cuius Deus est auctor', 'id cuius Deus est auctor', 'id cuius Deus est auctor'), 'that of which God is the author', 'thing of which God is the author').
st_sense(sensus(genus_contrariorum_non_simpliciter), 'genus non simpliciter, sed contrariorum', 'a genus not simply, but in regard to contraries').
st_sense(sensus(genus_simpliciter), 'genus simpliciter', 'a genus simply').
st_sense(sensus(ratione_boni_adiuncti), 'ratione boni adiuncti', 'by reason of the good annexed').
st_sense(sensus(malum_inquantum_malum), 'malum inquantum malum', 'evil as such').
st_sense(sensus(secundum_quod_inveniuntur_in_moralibus), 'secundum quod inveniuntur in moralibus', 'as they are found in morals').
st_sense(sensus(de_quocumque_malo), 'de quocumque malo', 'of any sort of evil').
st_sense(sensus(de_agente_effective_vel_per_modum_finis), 'de agente effective vel per modum causae finalis', 'of what acts effectively or as a final cause').
st_sense(sensus(de_agente_formaliter_ut_privatio_corrumpit), 'de agente formaliter, sicut privatio boni corrumpit bonum', 'of what acts formally, as the privation of good corrupts good').
st_sense(sensus(per_accidens_ratione_boni_adiuncti), 'per accidens, idest ratione boni adiuncti', 'accidentally, that is, by reason of some good joined to it').
st_sense(sensus(per_se_ut_malum), 'per se, ut malum', 'of itself, as evil').
st_sense(sensus(ab_ente_et_non_ente_simpliciter_ut_habitu_et_pura_negatione), 'ab ente simpliciter et non ente simpliciter, idest ab habitu et pura negatione', 'from simple being and simple not-being, that is, from habit and pure negation').
st_sense(sensus(a_privatione_entis), 'a privatione entis', 'from the privation of being').
st_sense(sensus(de_ente_ut_significat_entitatem_rei), 'de ente ut significat entitatem rei, prout dividitur per decem praedicamenta', 'of being as signifying the entity of a thing, divisible by the ten predicaments').
st_sense(sensus(de_ente_ut_significat_veritatem_propositionis), 'de ente ut significat veritatem propositionis', 'of being as conveying the truth of a proposition').
st_sense(sensus(si_deus_faceret_melius_in_unaquaque_parte), 'si Deus faceret quod melius est in unaquaque parte', 'if God made what is best in every single part').
st_sense(sensus(cum_deus_faciat_melius_in_toto), 'cum Deus faciat quod melius est in toto', 'since God makes what is best in the whole').
st_sense(sensus(sicut_pars_aut_proprietas_naturalis), 'sicut pars, aut sicut proprietas naturalis alicuius existentis', 'as a part, or as a natural property of any existing thing').
st_sense(sensus(sicut_in_subiecto), 'sicut in subiecto', 'as in a subject').
st_sense(sensus(de_non_ente_negative_accepto), 'de non ente negative accepto', 'of not-being understood negatively').
st_sense(sensus(de_privatione_quae_est_negatio_in_subiecto), 'de privatione, quae est negatio in subiecto', 'of privation, which is negation in a subject').
st_sense(sensus(de_bono_quod_malo_opponitur), 'de bono quod malo opponitur', 'of the good opposed to the evil').
st_sense(sensus(de_quodam_alio_bono), 'de quodam alio bono', 'of some other good').
st_sense(sensus(de_bono_quod_opponitur_malo), 'de bono quod opponitur malo, sicut lumen tenebris', 'of the good opposed to evil, as light to darkness').
st_sense(sensus(de_aliis_bonis), 'de aliis bonis', 'of other goods').
st_sense(sensus(ex_parte_qua_attingit_actum), 'ex ea parte qua attingit actum', 'where it touches act').
st_sense(sensus(ex_parte_qua_tenet_se_cum_subiecto), 'ex ea parte qua tenet se cum subiecto', 'where it touches the subject').
st_sense(sensus(de_diminutione_per_subtractionem_ut_in_quantitate), 'de diminutione per subtractionem, ut in quantitatibus', 'of diminution by subtraction, as in quantities').
st_sense(sensus(de_diminutione_per_remissionem_ut_in_qualitatibus), 'de diminutione per remissionem, ut in qualitatibus et formis, quae in infinitum fit per accidens', 'of diminution by remission, as in qualities and forms, which may go on infinitely, accidentally').
st_sense(sensus(de_defectu_boni_quod_natum_est_et_debet_haberi), 'de defectu boni quod natum est et debet haberi', 'of the defect of a good which is naturally due').
st_sense(sensus(de_defectu_eius_quod_est_contra_rationem_rei), 'de defectu eius quod est contra rationem rei', 'of the defect of what is against the nature of the thing').
st_sense(sensus(si_poena_et_culpa_dividerent_malum_simpliciter), 'si poena et culpa dividerent malum simpliciter', 'if pain and fault divided evil absolutely considered').
st_sense(sensus(cum_dividant_malum_in_rebus_voluntariis), 'cum dividant malum in rebus voluntariis', 'since they divide evil in voluntary things').
st_sense(sensus(in_eo_qui_tentatur_non_immutato), 'in eo qui tentatur, nisi aliqualiter immutetur', 'in the one tempted, unless some change is wrought in him').
st_sense(sensus(in_tentante_aut_in_tentato_immutato_ad_malum), 'in tentante, aut in tentato immutato ad malum', 'in the tempter, or in the tempted when changed to evil').
st_sense(sensus(quod_nocet_agenti_in_seipso), 'quod nocet agenti in seipso', 'of what injures the agent in himself').
st_sense(sensus(quod_nocet_agenti_in_sua_actione), 'quod nocet agenti in sua actione', 'of what injures the agent in his operation').
st_sense(sensus(quantum_ad_terminationem), 'quantum ad terminationem, quia culpa terminatur ad poenam', 'as to its outcome, since fault results in pain').
st_sense(sensus(quantum_ad_intentionem), 'quantum ad intentionem, quia culpa non intenditur propter poenam', 'as to intention, since fault is not intended for the pain').
st_sense(sensus(bono_agentis_quod_est_perfectio_prima), 'bono agentis quod est perfectio prima', 'to the good of the agent which is the first perfection').
st_sense(sensus(perfectiori_bono_agentis_quod_est_ordo_actionis), 'perfectiori bono agentis, quod est ordo actionis', 'to the more perfect good of the agent, the order of action').
st_sense(sensus(si_culpa_privaret_tantum_ordine_ad_finem), 'si culpa privaret tantum ordine ad finem, poena vero fine', 'if fault deprived only of the order to the end, and pain of the end').
st_sense(sensus(cum_utrumque_privetur_et_per_culpam_et_per_poenam), 'cum utrumque privetur aliquo modo et per culpam et per poenam', 'since both may be lost in some way both by fault and by pain').

%   ---------------------------------------------------------------- I q.49

st_name(malum_culpae, 'malum culpae', 'the evil of fault').
st_name(malum_poenae, 'malum poenae', 'the evil of pain').
st_name(summum_malum, 'summum malum', 'a supreme evil').
st_name(summum_bonum, 'summum bonum', 'the supreme good').
st_name(malum_et_peius, 'malum et peius', 'evil and worse').
st_name(res_malae_apud_nos, 'res quae sunt malae apud nos', 'the things which are evil among us').
st_name(causae_mali, 'causae mali', 'the causes of evil').
st_adjective(caused_by_good, la('a bono causatum', 'a bono causatum', 'a bono causatum'), 'caused by good', 'thing caused by good').
st_adjective(having_a_cause_per_se, la('causam per se habens', 'causam per se habens', 'causam per se habens'), 'such as to have a direct cause', 'thing having a direct cause').
st_adjective(from_a_deficient_cause, la('a causa deficiente procedens', 'a causa deficiente procedens', 'a causa deficiente procedens'), 'such as to proceed from a deficient cause', 'thing proceeding from a deficient cause').
st_adjective(having_a_cause, la('causam habens', 'causam habens', 'causam habens'), 'such as to have a cause', 'thing having a cause').
st_adjective(having_a_cause_drawing_a_thing_out_of_its_due_disposition, la('causam habens trahentem rem extra suam dispositionem', 'causam habens trahentem rem extra suam dispositionem', 'causam habens trahentem rem extra suam dispositionem'), 'such as to have a cause drawing the thing out of its due disposition', 'thing having a cause drawing it out of its due disposition').
st_adjective(caused_per_accidens_by_a_good_other_than_its_contrary, la('per accidens causatum a bono alio quam sibi contrario', 'per accidens causatum a bono alio quam sibi contrario', 'per accidens causatum a bono alio quam sibi contrario'), 'caused accidentally by a good other than its contrary', 'thing caused accidentally by a good other than its contrary').
st_adjective(reduced_to_god_as_its_cause, la('in Deum sicut in causam reductum', 'in Deum sicut in causam reductum', 'in Deum sicut in causam reductum'), 'reduced to God as to its cause', 'thing reduced to God as to its cause').
st_adjective(the_cause_of_the_safety_of_all_things, la('causa salutis omnium rerum', 'causa salutis omnium rerum', 'causa salutis omnium rerum'), 'the cause of the safety of all things', 'cause of the safety of all things').
st_adjective(caused_by_a_defect_of_the_agent, la('ex defectu agentis causatum', 'ex defectu agentis causatum', 'ex defectu agentis causatum'), 'caused by a defect of the agent', 'thing caused by a defect of the agent').
st_adjective(required_by_the_order_of_justice_in_the_universe, la('ab ordine iustitiae in universo requisitum', 'ab ordine iustitiae in universo requisitum', 'ab ordine iustitiae in universo requisitum'), 'required by the order of justice, which belongs to the order of the universe', 'thing required by the order of justice in the universe').
st_adjective(failing_to_do_what_is_necessary_for_safety, la('deficiens ab agendo quod est necessarium ad salutem', 'deficiens ab agendo quod est necessarium ad salutem', 'deficiens ab agendo quod est necessarium ad salutem'), 'one who fails in doing what is necessary for the safety of all', 'one failing to do what safety requires').
st_adjective(existing_as_first_cause_of_every_evil, la('existens ut primum principium omnis mali', 'existens ut primum principium omnis mali', 'existens ut primum principium omnis mali'), 'something existing as the first cause of every evil', 'thing existing as first cause of every evil').
st_adjective(existing_as_cause_of_every_good, la('in rerum natura existens ut causa omnis boni', 'in rerum natura existens ut causa omnis boni', 'in rerum natura existens ut causa omnis boni'), 'in nature, as the cause of every good', 'thing in nature as cause of every good').
st_adjective(said_by_access_to_a_supreme_term, la('per accessum ad summum dicta', 'per accessum ad summum dicta', 'per accessum ad summum dicta'), 'so called in relation to a supreme term', 'things so called in relation to a supreme term').
st_adjective(evil_by_participation, la('malae per participationem', 'malae per participationem', 'malae per participationem'), 'evil by participation', 'things evil by participation').
st_adjective(the_cause_of_every_being, la('causa omnis entis', 'causa omnis entis', 'causa omnis entis'), 'the cause of every being', 'cause of every being').
st_adjective(reduced_to_one_first_common_cause, la('ad unam primam causam communem reducta', 'ad unam primam causam communem reducta', 'ad unam primam causam communem reducta'), 'reduced to one first common cause', 'things reduced to one first common cause').
st_adjective(having_a_privation_opposed_to_it, la('privationem sibi oppositam habens', 'privationem sibi oppositam habens', 'privationem sibi oppositam habens'), 'such as to have a privation opposed to it', 'thing having a privation opposed to it').
st_adjective(reduced_to_some_good_cause, la('in aliquam causam bonam reductae', 'in aliquam causam bonam reductae', 'in aliquam causam bonam reductae'), 'reduced to some good cause', 'things reduced to some good cause').
st_sense(sensus(de_voluntate_bona_quae_non_producit_actum_moralem_malum), 'de voluntate bona, ex qua non producitur actus moralis malus', 'of a good will, which does not produce a morally bad act').
st_sense(sensus(de_creatura_rationali_quae_bona_est), 'de creatura rationali, quae bona est, a qua causatur motus malae voluntatis', 'of the rational creature, which is good and causes the movement of an evil will').
st_sense(sensus(de_malo_quod_est_bono_contrarium), 'de malo quod est ipsi bono contrarium', 'of the evil contrary to that good').
st_sense(sensus(de_quodam_alio_malo_per_accidens), 'de quodam alio malo, quod per accidens causatur', 'of some other evil, caused accidentally').
st_sense(sensus(si_ipse_defectus_esset_culpa_vel_malum_per_se), 'si ipse defectus causae esset culpa vel malum per se', 'if the defect of the cause were itself fault or evil per se').
st_sense(sensus(cum_esse_deficiens_accidat_bono_cui_per_se_competit_agere), 'cum esse deficiens accidat bono, cui per se competit agere', 'since being deficient befalls a good, to which acting belongs of itself').
st_sense(sensus(causam_per_se), 'causam per se', 'a direct cause').
st_sense(sensus(causam_per_accidens), 'causam per accidens', 'an accidental cause').
st_sense(sensus(de_malo_poenae), 'de malo poenae', 'of the evil of penalty').
st_sense(sensus(de_malo_culpae), 'de malo culpae', 'of the evil of fault').
st_sense(sensus(quantum_ad_id_quod_habet_entitatis_et_perfectionis), 'quantum ad id quod habet entitatis et perfectionis', 'as regards what it has of being and perfection').
st_sense(sensus(quantum_ad_id_quod_habet_de_defectu), 'quantum ad id quod habet de defectu', 'as regards what it has of defect').
st_sense(sensus(quantum_ad_causas_particulares), 'quantum ad causas particulares', 'as to particular causes').
st_sense(sensus(quantum_ad_primam_causam_communem), 'quantum ad primam causam communem', 'as to the first common cause').
st_sense(sensus(de_bono_cui_adiungitur_potentia), 'de bono cui adiungitur potentia', 'of the good which has some potentiality').
st_sense(sensus(de_summo_bono_quod_est_actus_purus), 'de summo bono, quod est actus purus', 'of the supreme good, who is pure act').

%   ---------------------------------------------------------------- I q.50

st_name(angeli, 'Angeli', 'the angels').
st_name(anima_humana, 'anima humana', 'the human soul').
st_adjective(incorporeal_only_as_regards_us, la('incorporeus quantum ad nos tantum', 'incorporeus quantum ad nos tantum', 'incorporeus quantum ad nos tantum'), 'incorporeal only as regards us', 'thing incorporeal only as regards us').
st_adjective(always_mobile, la('semper mobilis', 'semper mobilis', 'semper mobilis'), 'ever movable', 'ever movable thing').
st_adjective(circumscribed_by_limits, la('certis limitibus circumscriptus', 'certis limitibus circumscriptus', 'certis limitibus circumscriptus'), 'limited within certain bounds', 'thing limited within certain bounds').
st_adjective(an_intellectual_creature, la('creatura intellectualis', 'creatura intellectualis', 'creatura intellectualis'), 'an intellectual creature', 'intellectual creature').
st_adjective(composed_of_matter_and_form, la('ex materia et forma compositus', 'ex materia et forma composita', 'ex materia et forma compositum'), 'composed of matter and form', 'thing composed of matter and form').
st_adjective(a_form_without_matter, la('forma tantum, sine materia', 'forma tantum, sine materia', 'forma tantum, sine materia'), 'a form only, without matter', 'form without matter').
st_adjective(receiving_and_being_a_subject, la('recipiens et substans', 'recipiens et substans', 'recipiens et substans'), 'such as to receive and to substand', 'thing that receives and substands').
st_adjective(an_intellectual_substance, la('substantia intellectualis', 'substantia intellectualis', 'substantia intellectualis'), 'an intellectual substance', 'intellectual substance').
st_adjective(in_a_multitude_exceeding_all_material_multitude, la('in multitudine maxima, omnem materialem multitudinem excedentes', 'in multitudine maxima, omnem materialem multitudinem excedentes', 'in multitudine maxima, omnem materialem multitudinem excedentes'), 'in a multitude exceeding all material multitude', 'things in a multitude exceeding all material multitude').
st_adjective(divided_as_a_continuum, la('secundum divisionem continui multiplicati', 'secundum divisionem continui multiplicati', 'secundum divisionem continui multiplicati'), 'multiplied by the division of a continuum', 'things multiplied by division of a continuum').
st_adjective(nearest_to_god_among_creatures, la('inter naturas creatas Deo propinquiores', 'inter naturas creatas Deo propinquiores', 'inter naturas creatas Deo propinquiores'), 'nearest to God among created natures', 'things nearest to God among created natures').
st_adjective(no_more_than_the_movements_of_the_heavenly_bodies, la('non plures quam motus corporum caelestium', 'non plures quam motus corporum caelestium', 'non plures quam motus corporum caelestium'), 'no more in number than the movements of the heavenly bodies', 'things no more than the heavenly movements').
st_adjective(multiplied_only_as_the_heavenly_bodies_require, la('non nisi secundum exigentiam corporum caelestium multiplicati', 'non nisi secundum exigentiam corporum caelestium multiplicati', 'non nisi secundum exigentiam corporum caelestium multiplicati'), 'multiplied only as the heavenly bodies require', 'things multiplied only as the heavenly bodies require').
st_adjective(more_perfect_creatures_whose_excess_is_by_multitude, la('creaturae perfectiores, quarum excessus attenditur secundum multitudinem', 'creaturae perfectiores, quarum excessus attenditur secundum multitudinem', 'creaturae perfectiores, quarum excessus attenditur secundum multitudinem'), 'more perfect creatures, whose excess is by multitude', 'more perfect creatures whose excess is by multitude').
st_adjective(numbered_by_the_distinction_of_forms, la('numerati ex distinctione formarum', 'numerati ex distinctione formarum', 'numerati ex distinctione formarum'), 'numbered by the distinction of forms', 'things numbered by distinction of forms').
st_adjective(of_one_species_with_another_angel, la('eiusdem speciei cum alio Angelo', 'eiusdem speciei cum alio Angelo', 'eiusdem speciei cum alio Angelo'), 'of one species with another angel', 'thing of one species with another angel').
st_adjective(agreeing_with_others_in_what_is_noblest, la('conveniens cum aliis in eo quod est nobilissimum', 'conveniens cum aliis in eo quod est nobilissimum', 'conveniens cum aliis in eo quod est nobilissimum'), 'such as to agree with others in what is noblest in them', 'thing agreeing with others in what is noblest').
st_adjective(differing_from_the_others_only_by_more_and_less, la('ab aliis non differens nisi secundum magis et minus', 'ab aliis non differens nisi secundum magis et minus', 'ab aliis non differens nisi secundum magis et minus'), 'such as to differ from the others only by more and less', 'thing differing from others only by more and less').
st_adjective(of_one_species_with_another_soul, la('eiusdem speciei cum alia anima', 'eiusdem speciei cum alia anima', 'eiusdem speciei cum alia anima'), 'of one species with every other soul', 'thing of one species with another soul').
st_adjective(to_be_multiplied_the_more_as_more_perfect_in_nature, la('tanto magis multiplicandus quanto perfectior in natura', 'tanto magis multiplicandus quanto perfectior in natura', 'tanto magis multiplicandus quanto perfectior in natura'), 'such as ought to be multiplied the more as it is more perfect in nature', 'thing to be multiplied the more as more perfect').
st_adjective(first_middle_or_last_even_in_one_order, la('primus vel medius vel ultimus etiam in uno ordine', 'primus vel medius vel ultimus etiam in uno ordine', 'primus vel medius vel ultimus etiam in uno ordine'), 'first, middle or last, even within one order', 'thing first, middle or last within one order').
st_adjective(distinguished_materially_from_another_angel, la('materialiter ab alio Angelo distinctus', 'materialiter ab alio Angelo distinctus', 'materialiter ab alio Angelo distinctus'), 'distinguished materially from another angel', 'thing distinguished materially from another angel').
st_adjective(multiplied_in_species_rather_than_in_individuals, la('secundum species magis quam secundum individua multiplicatus', 'secundum species magis quam secundum individua multiplicatus', 'secundum species magis quam secundum individua multiplicatus'), 'such as to be multiplied in species rather than in individuals of one species', 'thing multiplied in species rather than individuals').
st_adjective(immortal_by_nature, la('natura immortalis', 'natura immortalis', 'natura immortalis'), 'immortal by nature', 'thing immortal by nature').
st_adjective(dissoluble_by_nature, la('natura dissolubilis', 'natura dissolubilis', 'natura dissolubilis'), 'dissoluble by nature', 'thing dissoluble by nature').
st_adjective(able_to_be_brought_to_nothing, la('in nihilum redigi potens', 'in nihilum redigi potens', 'in nihilum redigi potens'), 'such as can be brought to nothing', 'thing that can be brought to nothing').
st_sense(sensus(quia_medium_deo_comparatum_videtur_corporeum), 'quia medium, Deo comparatum, videtur corporeum', 'in that a medium, compared with God, seems corporeal').
st_sense(sensus(quasi_in_eo_sit_aliquid_de_natura_corporea), 'quasi in eo sit aliquid de natura corporea', 'as if there were in it anything of corporeal nature').
st_sense(sensus(prout_intelligere_et_velle_motus_dicuntur), 'prout intelligere et velle motus quidam dicuntur', 'as understanding and willing are called movements').
st_sense(sensus(de_motu_quo_movetur_corpus), 'de motu quo movetur corpus', 'of the movement by which a body is moved').
st_sense(sensus(terminis_localibus), 'terminis localibus', 'by local limits').
st_sense(sensus(terminis_essentialibus), 'terminis essentialibus', 'by essential limits').
st_sense(sensus(in_rebus_materialibus_ubi_aliud_determinat_et_aliud_determinatur), 'in rebus materialibus, ubi aliud est quod determinat et aliud quod determinatur', 'in material things, where one thing determines and another is determined').
st_sense(sensus(in_rebus_immaterialibus), 'in rebus immaterialibus', 'in immaterial things').
st_sense(sensus(si_idem_esset_modus_quo_recipit_intellectus_et_materia), 'si idem esset modus quo recipit intellectus, et quo recipit materia', 'if the receptive mode of the intellect and of matter were the same').
st_sense(sensus(cum_intellectus_recipiat_formam_secundum_rationem_formae), 'cum intellectus recipiat formam secundum ipsam rationem formae', 'since the intellect receives the form according to the very nature of a form').
st_sense(sensus(secundum_quid_quia_forma_non_recipitur_in_alio), 'secundum quid, inquantum forma non recipitur in alio', 'relatively, in that the form is not received in anything else').
st_sense(sensus(simpliciter_secundum_esse), 'simpliciter, secundum esse', 'simply, as to being').
st_sense(sensus(de_numero_qui_est_quantitas_discreta), 'de numero qui est quantitas discreta, causatus ex divisione continui', 'of number as discrete quantity, caused by division of a continuum').
st_sense(sensus(de_multitudine_quae_est_de_transcendentibus), 'de multitudine quae est de transcendentibus, causata ex distinctione formarum', 'of multitude as a transcendental, caused by distinction of forms').
st_sense(sensus(quantum_ad_multitudinem_in_sui_compositione), 'quantum ad multitudinem in sui compositione', 'as to multitude in its composition').
st_sense(sensus(quantum_ad_paucitatem_individuorum), 'quantum ad hoc quod in paucis salvetur', 'as to being preserved in few').
st_sense(sensus(si_substantiae_separatae_essent_propter_corporales), 'si substantiae separatae essent propter substantias corporales', 'if the separate substances were for the sake of corporeal substances').
st_sense(sensus(cum_finis_sit_nobilior_his_quae_sunt_ad_finem), 'cum finis sit nobilior his quae sunt ad finem', 'since the end is nobler than the means').
st_sense(sensus(secundum_opinionem_ponentium_materiam_causam_distinctionis), 'secundum opinionem ponentium materiam causam distinctionis rerum', 'according to the opinion of those who held matter the cause of distinction').
st_sense(sensus(secundum_divinam_sapientiam_ordines_excogitantem), 'secundum divinam sapientiam, diversos ordines immaterialium substantiarum excogitantem', 'according to the divine wisdom, devising the diverse orders of immaterial substances').
st_sense(sensus(si_differentia_esset_nobilior_sicut_alia_natura), 'si differentia esset nobilior genere sicut alia et alia natura', 'if the difference were nobler than the genus as one nature than another').
st_sense(sensus(cum_differentia_sit_nobilior_sicut_determinatum_indeterminato), 'cum differentia sit nobilior genere sicut determinatum indeterminato', 'since the difference is nobler as the determined than the undetermined').
st_sense(sensus(secundum_quod_causantur_ex_intensione_et_remissione_unius_formae), 'secundum quod causantur ex intensione et remissione unius formae', 'as caused by the intensity or remissness of one form').
st_sense(sensus(secundum_quod_causantur_ex_formis_diversorum_graduum), 'secundum quod causantur ex formis diversorum graduum', 'as caused by forms of diverse degrees').
st_sense(sensus(si_angeli_multiplicarentur_sicut_animae_secundum_individua), 'si Angeli multiplicarentur sicut animae, secundum individua in una specie', 'if the angels were multiplied as souls are, in individuals of one species').
st_sense(sensus(cum_in_angelis_melius_sit_multiplicari_species), 'cum in Angelis multo melius sit quod multiplicentur species', 'since in the angels it is much better that the species be multiplied').
st_sense(sensus(secundum_numerum), 'secundum numerum', 'by number').
st_sense(sensus(de_immortalitate_perfecta_quae_includit_omnimodam_immutabilitatem), 'de immortalitate perfecta, quae includit omnimodam immutabilitatem', 'of perfect immortality, which includes complete immutability').
st_sense(sensus(de_incorruptibilitate_substantiae), 'de incorruptibilitate substantiae', 'of the incorruptibility of the substance').
st_sense(sensus(de_corporibus_caelestibus_quae_plato_per_deos_intelligit), 'de corporibus caelestibus, quae Plato per deos intelligit', 'of the heavenly bodies, which Plato means by gods').
st_sense(sensus(de_angelis), 'de Angelis', 'of the angels').
st_sense(sensus(si_in_seipso_haberet_principium_corruptionis), 'si in seipso haberet aliquod principium corruptionis', 'if it had in itself some principle of corruption').
st_sense(sensus(per_hoc_quod_deus_possit_subtrahere_conservationem), 'per hoc quod Deus possit illud in non esse redigere, subtrahendo suam conservationem', 'because God could reduce it to non-existence by withdrawing His preservation').

%   ---------------------------------------------------------------- I q.51

st_adjective(having_a_body_naturally_united_to_it, la('corpus naturaliter sibi unitum habens', 'corpus naturaliter sibi unitum habens', 'corpus naturaliter sibi unitum habens'), 'such as to have a body naturally united to it', 'thing having a body naturally united to it').
st_adjective(needing_a_corporeal_substance, la('corporeo solatio indigens', 'corporeo solatio indigens', 'corporeo solatio indigens'), 'in need of corporeal substance', 'thing in need of corporeal substance').
st_adjective(a_rational_animal, la('animal rationale', 'animal rationale', 'animal rationale'), 'a rational animal', 'rational animal').
st_adjective(living_more_perfectly_than_souls, la('perfectius vivens quam animae', 'perfectius vivens quam animae', 'perfectius vivens quam animae'), 'such as to live more perfectly than souls', 'thing living more perfectly than souls').
st_adjective(a_perfect_intellectual_substance_not_needing_the_senses, la('substantia perfecte intellectualis, non indigens acquirere scientiam a sensibilibus', 'substantia perfecte intellectualis, non indigens acquirere scientiam a sensibilibus', 'substantia perfecte intellectualis, non indigens acquirere scientiam a sensibilibus'), 'a perfectly intellectual substance, not needing to acquire knowledge from sensible things', 'perfectly intellectual substance not needing the senses').
st_adjective(sometimes_assuming_bodies, la('interdum corpora assumentes', 'interdum corpora assumentes', 'interdum corpora assumentes'), 'such as sometimes to assume bodies', 'things that sometimes assume bodies').
st_adjective(doing_anything_superfluous, la('aliquid superfluum facientes', 'aliquid superfluum facientes', 'aliquid superfluum facientes'), 'such as to do anything superfluous', 'things doing anything superfluous').
st_adjective(uniting_a_body_to_themselves, la('corpus sibi unientes', 'corpus sibi unientes', 'corpus sibi unientes'), 'such as to unite a body to themselves', 'things uniting a body to themselves').
st_adjective(assuming_bodies_from_some_element, la('corpora ex aliquo elemento assumentes', 'corpora ex aliquo elemento assumentes', 'corpora ex aliquo elemento assumentes'), 'such as to assume bodies from some element', 'things assuming bodies from some element').
st_adjective(appearing_so_as_to_be_seen_by_all_in_bodily_vision, la('apparentes ut ab omnibus videantur corporea visione', 'apparentes ut ab omnibus videantur corporea visione', 'apparentes ut ab omnibus videantur corporea visione'), 'such as to appear so as to be seen by all, in bodily vision', 'things appearing so as to be seen by all in bodily vision').
st_adjective(exercising_vital_functions_in_assumed_bodies, la('opera vitae in corporibus assumptis exercentes, quantum ad id quod est proprium viventium', 'opera vitae in corporibus assumptis exercentes, quantum ad id quod est proprium viventium', 'opera vitae in corporibus assumptis exercentes, quantum ad id quod est proprium viventium'), 'such as to exercise, in assumed bodies, the functions of life as to what is proper to the living', 'things exercising vital functions in assumed bodies').
st_adjective(using_pretence, la('fictione utentes', 'fictione utentes', 'fictione utentes'), 'such as to use pretence', 'things using pretence').
st_adjective(fashioning_organs_in_vain, la('frustra organa formantes', 'frustra organa formantes', 'frustra organa formantes'), 'such as to fashion organs in vain', 'things fashioning organs in vain').
st_adjective(moving_hither_and_thither_in_assumed_bodies, la('motu processivo in corporibus assumptis moti', 'motu processivo in corporibus assumptis moti', 'motu processivo in corporibus assumptis moti'), 'such as to move hither and thither in assumed bodies', 'things moving hither and thither in assumed bodies').
st_adjective(speaking_in_assumed_bodies, la('in corporibus assumptis loquentes', 'in corporibus assumptis loquentes', 'in corporibus assumptis loquentes'), 'such as to speak in assumed bodies', 'things speaking in assumed bodies').
st_adjective(eating_in_assumed_bodies, la('in corporibus assumptis comedentes', 'in corporibus assumptis comedentes', 'in corporibus assumptis comedentes'), 'such as to eat in assumed bodies', 'things eating in assumed bodies').
st_adjective(begetting_men_in_assumed_bodies, la('in corporibus assumptis homines generantes', 'in corporibus assumptis homines generantes', 'in corporibus assumptis homines generantes'), 'such as to beget men in assumed bodies', 'things begetting men in assumed bodies').
st_adjective(not_giving_life_to_the_bodies_they_assume, la('corpora assumpta non vivificantes', 'corpora assumpta non vivificantes', 'corpora assumpta non vivificantes'), 'such as not to give life to the bodies they assume', 'things not giving life to the bodies they assume').
st_adjective(assuming_bodies_to_signify_their_spiritual_properties, la('corpora assumentes ut spirituales proprietates designentur', 'corpora assumentes ut spirituales proprietates designentur', 'corpora assumentes ut spirituales proprietates designentur'), 'such as to assume bodies that their spiritual properties may be signified', 'things assuming bodies to signify their spiritual properties').
st_adjective(fashioning_organs_to_signify_their_spiritual_powers, la('organa formantes ut virtutes spirituales designentur', 'organa formantes ut virtutes spirituales designentur', 'organa formantes ut virtutes spirituales designentur'), 'such as to fashion organs that their spiritual powers may be signified', 'things fashioning organs to signify spiritual powers').
st_sense(sensus(corpore_ad_aliquid_assumpto), 'corpore ad aliquid assumpto', 'of a body assumed for some purpose').
st_sense(sensus(corpore_naturaliter_unito), 'corpore naturaliter unito', 'of a body naturally united').
st_sense(sensus(metaphorice_propter_similitudinem_rationis), 'metaphorice, propter similitudinem rationis', 'metaphorically, on account of the likeness to the rational nature').
st_sense(sensus(si_assumerent_propter_seipsos), 'si corpora assumerent propter seipsos', 'if they assumed bodies for themselves').
st_sense(sensus(cum_assumant_propter_nos), 'cum corpora assumant propter nos', 'since they assume bodies on our account').
st_sense(sensus(neque_ut_formae_neque_solum_ut_motori), 'neque ut formae, neque solum ut motori', 'neither as to a form, nor merely as to a mover').
st_sense(sensus(ut_motori_repraesentato_per_corpus_assumptum), 'ut motori repraesentato per corpus mobile assumptum', 'as to a mover represented by the assumed movable body').
st_sense(sensus(de_aere_in_sua_raritate_manente), 'de aere in sua raritate manente', 'of air remaining in its rarity').
st_sense(sensus(de_aere_condensato_virtute_divina), 'de aere condensato virtute divina', 'of air condensed by the divine power').
st_sense(sensus(si_assumerentur_ad_adstruendum_quod_sint_homines_viventes), 'si corpora assumerentur ad adstruendum quod sint homines viventes', 'if the bodies were assumed to maintain that they are living men').
st_sense(sensus(cum_assumantur_ut_spirituales_proprietates_designentur), 'cum assumantur ut spirituales proprietates Angelorum designentur', 'since they are assumed that the spiritual properties of the angels may be signified').
st_sense(sensus(si_organa_formarentur_ut_per_ea_sentiatur), 'si organa formarentur ut per ea sentiatur', 'if the organs were fashioned for sensation through them').
st_sense(sensus(cum_formentur_ut_virtutes_spirituales_designentur), 'cum formentur ut virtutes spirituales Angelorum designentur', 'since they are fashioned that the spiritual powers of the angels may be made manifest').
st_sense(sensus(de_motu_a_motore_coniuncto), 'de motu qui est a motore coniuncto', 'of movement coming from a united mover').
st_sense(sensus(de_motu_quo_moventur_corpora_assumpta), 'de motu quo moventur corpora assumpta ab Angelis', 'of the movement by which bodies assumed by angels are moved').
st_sense(sensus(formando_sonos_in_aere_similes_vocibus_humanis), 'formando sonos in aere similes vocibus humanis', 'by fashioning sounds in the air like human voices').
st_sense(sensus(comestione_figurativa_spiritualis_comestionis), 'comestione figurativa spiritualis comestionis', 'by an eating figurative of spiritual eating').
st_sense(sensus(vera_comestione), 'vera comestione', 'by true eating').

%   ---------------------------------------------------------------- I q.52

st_name(plures_angeli, 'plures Angeli', 'several angels').
st_name(angelus_et_corpus, 'Angelus et corpus', 'an angel and a body').
st_name(anima_et_daemon, 'anima et Daemon', 'the soul and a demon').
st_name(duae_animae, 'duae animae', 'two souls').
st_adjective(having_position_in_the_continuous, la('situm habens in continuo', 'situm habens in continuo', 'situm habens in continuo'), 'such as to have position in the continuous', 'thing having position in the continuous').
st_adjective(measured_and_contained_by_place, la('loco mensuratus et contentus', 'loco mensuratus et contentus', 'loco mensuratus et contentus'), 'measured and contained by place', 'thing measured and contained by place').
st_adjective(applying_its_power_to_some_place, la('virtutem suam alicui loco applicans', 'virtutem suam alicui loco applicans', 'virtutem suam alicui loco applicans'), 'such as to apply its power to some place', 'thing applying its power to some place').
st_adjective(able_to_be_in_several_places_at_once, la('in pluribus locis simul esse potens', 'in pluribus locis simul esse potens', 'in pluribus locis simul esse potens'), 'able to be in several places at once', 'thing able to be in several places at once').
st_adjective(not_less_powerful_than_the_soul, la('non minoris virtutis quam anima', 'non minoris virtutis quam anima', 'non minoris virtutis quam anima'), 'not less endowed with power than the soul', 'thing not less endowed with power than the soul').
st_adjective(in_every_part_of_its_assumed_body, la('in qualibet parte corporis assumpti existens', 'in qualibet parte corporis assumpti existens', 'in qualibet parte corporis assumpti existens'), 'in every part of the body it assumes', 'thing in every part of the body it assumes').
st_adjective(sometimes_operating_in_several_places_at_once, la('aliquando simul in pluribus locis operans', 'aliquando simul in pluribus locis operans', 'aliquando simul in pluribus locis operans'), 'such as sometimes to operate in several places at once', 'thing sometimes operating in several places at once').
st_adjective(in_place_by_applying_a_finite_power, la('in loco per applicationem virtutis finitae existens', 'in loco per applicationem virtutis finitae existens', 'in loco per applicationem virtutis finitae existens'), 'in a place by the application of a finite power', 'thing in a place by the application of a finite power').
st_adjective(able_to_be_in_the_same_place_at_once, la('simul in eodem loco esse potentes', 'simul in eodem loco esse potentes', 'simul in eodem loco esse potentes'), 'able to be in the same place at once', 'things able to be in the same place at once').
st_adjective(filling_place, la('locum replentes', 'locum replentes', 'locum replentes'), 'such as to fill a place', 'things filling a place').
st_adjective(able_to_be_in_the_same_body, la('in eodem corpore esse potentes', 'in eodem corpore esse potentes', 'in eodem corpore esse potentes'), 'able to be in the same body', 'things able to be in the same body').
st_adjective(several_complete_causes_immediately_of_one_thing, la('plures causae completae immediatae unius et eiusdem rei', 'plures causae completae immediatae unius et eiusdem rei', 'plures causae completae immediatae unius et eiusdem rei'), 'several complete causes immediately of one and the same thing', 'several complete immediate causes of one thing').
st_adjective(in_place_in_the_same_way, la('eodem modo in loco', 'eodem modo in loco', 'eodem modo in loco'), 'in a place in the same way', 'things in a place in the same way').
st_adjective(related_to_the_body_by_the_same_relation_of_cause, la('ad corpus secundum eandem habitudinem causae comparati', 'ad corpus secundum eandem habitudinem causae comparati', 'ad corpus secundum eandem habitudinem causae comparati'), 'related to the body by the same relation of cause', 'things related to the body by the same relation of cause').
st_sense(sensus(de_esse_in_loco_per_contactum_quantitatis_dimensivae), 'de esse in loco per contactum quantitatis dimensivae', 'of being in a place by contact of dimensive quantity').
st_sense(sensus(de_esse_in_loco_per_applicationem_virtutis), 'de esse in loco per applicationem virtutis', 'of being in a place by the application of power').
st_sense(sensus(de_partibus_unius_totius_cui_virtus_immediate_applicatur), 'de partibus unius totius cui virtus immediate applicatur, quod reputatur ut unus locus', 'of the parts of the one whole to which the power is immediately applied, which is reputed as one place').
st_sense(sensus(de_pluribus_locis_distinctis), 'de pluribus locis distinctis', 'of several distinct places').

%   ---------------------------------------------------------------- I q.53

st_name(angelus_beatus, 'Angelus beatus', 'a blessed angel').
st_name(anima_beata, 'anima beata', 'a blessed soul').
st_name(motus_angeli, 'motus localis Angeli', 'the local movement of an angel').
st_name(illuminatio, 'illuminatio', 'illumination').
st_adjective(able_to_move_locally, la('localiter moveri potens', 'localiter moveri potens', 'localiter moveri potens'), 'able to be moved locally', 'thing able to be moved locally').
st_adjective(impartible, la('impartibilis', 'impartibilis', 'impartibile'), 'without parts', 'thing without parts').
st_adjective(imperfect_being, la('imperfectus', 'imperfecta', 'imperfectum'), 'imperfect', 'imperfect thing').
st_adjective(in_need, la('indigens', 'indigens', 'indigens'), 'in want', 'thing in want').
st_adjective(applying_its_power_successively_to_diverse_places, la('virtutem suam diversis locis successive applicans', 'virtutem suam diversis locis successive applicans', 'virtutem suam diversis locis successive applicans'), 'such as to apply its power to diverse places successively', 'thing applying its power to diverse places successively').
st_adjective(passing_through_the_middle_when_moving_continuously, la('per medium transiens, si motus eius sit continuus', 'per medium transiens, si motus eius sit continuus', 'per medium transiens, si motus eius sit continuus'), 'such as to pass through the middle, if its movement be continuous', 'thing passing through the middle when moving continuously').
st_adjective(able_to_pass_from_extreme_to_extreme_without_the_middle, la('de extremo in extremum non per medium transire potens', 'de extremo in extremum non per medium transire potens', 'de extremo in extremum non per medium transire potens'), 'able to pass from one extreme to another without going through the middle', 'thing able to pass from extreme to extreme without the middle').
st_adjective(bound_always_to_pass_through_the_middle, la('semper per medium transire necesse habens', 'semper per medium transire necesse habens', 'semper per medium transire necesse habens'), 'bound always to pass through the middle', 'thing bound always to pass through the middle').
st_adjective(numbering_infinite_points_by_its_motion, la('puncta infinita suo motu numerans', 'puncta infinita suo motu numerans', 'puncta infinita suo motu numerans'), 'such as to reckon infinite points in its movement', 'thing reckoning infinite points in its movement').
st_adjective(passing_in_thought_from_extreme_to_extreme_without_the_middle, la('cogitatione de extremo in extremum non per medium transiens', 'cogitatione de extremo in extremum non per medium transiens', 'cogitatione de extremo in extremum non per medium transiens'), 'such as to pass by thought from one extreme to another without the middle', 'thing passing by thought from extreme to extreme without the middle').
st_adjective(moved_before_it_has_been_moved, la('prius in moveri quam in mutatum esse existens', 'prius in moveri quam in mutatum esse existens', 'prius in moveri quam in mutatum esse existens'), 'such as to be in process of movement before it has been moved', 'thing in process of movement before it has been moved').
st_adjective(containing_place_rather_than_contained_by_it, la('loco superior ut continens, non subditus ut contentus', 'loco superior ut continens, non subditus ut contentus', 'loco superior ut continens, non subditus ut contentus'), 'above place as containing it, not subject to it as contained', 'thing above place as containing it').
st_adjective(consuming_the_infinite_middle_places_by_continuity_of_motion, la('loca media infinita per continuitatem motus consumens', 'loca media infinita per continuitatem motus consumens', 'loca media infinita per continuitatem motus consumens'), 'such as to consume the infinite intermediate places by the continuity of its movement', 'thing consuming the infinite intermediate places by continuous movement').
st_adjective(applying_its_essence_to_the_things_it_thinks, la('essentiam suam rebus quas cogitat applicans', 'essentiam suam rebus quas cogitat applicans', 'essentiam suam rebus quas cogitat applicans'), 'such as to apply its essence to the things it thinks of', 'thing applying its essence to the things it thinks of').
st_adjective(in_an_instant, la('in instanti', 'in instanti', 'in instanti'), 'in an instant', 'thing in an instant').
st_adjective(from_a_power_improportionably_exceeding_bodily_moving_power, la('a virtute procedens quae improportionabiliter excedit virtutem moventem aliquod corpus', 'a virtute procedens quae improportionabiliter excedit virtutem moventem aliquod corpus', 'a virtute procedens quae improportionabiliter excedit virtutem moventem aliquod corpus'), 'from a power exceeding beyond all proportion the power which moves a body', 'thing from a power exceeding beyond all proportion any power moving a body').
st_adjective(such_that_the_angel_is_in_the_terminus_a_quo_through_the_whole_preceding_time, la('talis ut Angelus in toto tempore praecedenti sit in termino a quo', 'talis ut Angelus in toto tempore praecedenti sit in termino a quo', 'talis ut Angelus in toto tempore praecedenti sit in termino a quo'), 'such that the angel is in the term whence during the whole of the preceding time', 'thing such that the angel is in the term whence during the whole preceding time').
st_adjective(having_many_nows_succeeding_one_another, la('multa nunc sibi succedentia habens', 'multa nunc sibi succedentia habens', 'multa nunc sibi succedentia habens'), 'having many instants succeeding one another', 'thing having many instants succeeding one another').
st_adjective(the_term_of_another_continuous_motion, la('terminus alterius motus continui', 'terminus alterius motus continui', 'terminus alterius motus continui'), 'the term of another continuous movement', 'term of another continuous movement').
st_adjective(such_that_in_continuous_time_the_angel_varies_through_infinite_places, la('talis ut, si tempus sit continuum, Angelus per infinita loca varietur', 'talis ut, si tempus sit continuum, Angelus per infinita loca varietur', 'talis ut, si tempus sit continuum, Angelus per infinita loca varietur'), 'such that, if its time be continuous, the angel is changed through infinite places', 'thing such that in continuous time the angel is changed through infinite places').
st_sense(sensus(de_indivisibili_secundum_quantitatem_cui_respondet_locus_indivisibilis), 'de indivisibili secundum quantitatem, cui respondet locus de necessitate indivisibilis', 'of what is indivisible in quantity, to which an indivisible place of necessity answers').
st_sense(sensus(de_angelo_cuius_virtus_applicari_potest_divisibili), 'de Angelo, cuius virtus potest applicari alicui divisibili', 'of an angel, whose power can be applied to something divisible').
st_sense(sensus(de_motu_existentis_in_potentia), 'de motu existentis in potentia', 'of the movement of what exists in potency').
st_sense(sensus(de_motu_secundum_applicationem_virtutis_existentis_in_actu), 'de motu qui est secundum applicationem virtutis, qui est existentis in actu', 'of the movement by application of power, which is of what exists in act').
st_sense(sensus(de_motu_existentis_in_actu_propter_indigentiam_alterius), 'de motu existentis in actu, qui est propter indigentiam alterius', 'of the movement of what exists in act, which is for the need of another').
st_sense(sensus(si_velocitas_esset_secundum_quantitatem_virtutis), 'si velocitas motus Angeli esset secundum quantitatem suae virtutis', 'if the speed of the angel\'s movement were according to the quantity of its power').
st_sense(sensus(cum_velocitas_sit_secundum_determinationem_voluntatis), 'cum velocitas motus Angeli sit secundum determinationem suae voluntatis', 'since the speed of the angel\'s movement is according to the determination of its will').

%   ---------------------------------------------------------------- I q.54

st_name(intelligere_angeli, 'intelligere Angeli', 'the angel\'s act of understanding').
st_name(intellectus_agens, 'intellectus agens', 'the active intellect').
st_name(intellectus_et_intellectum_angeli, 'intellectus et intellectum in Angelo', 'the intellect and the thing understood in an angel').
st_name(forma_angeli, 'forma qua Angelus est', 'the form whereby the angel exists').
st_name(daemones, 'Daemones', 'the demons').
st_adjective(whose_action_is_its_substance, la('cuius actio est sua substantia', 'cuius actio est sua substantia', 'cuius actio est sua substantia'), 'such that its action is its substance', 'thing whose action is its substance').
st_adjective(the_essence_of_the_angel, la('essentia Angeli', 'essentia Angeli', 'essentia Angeli'), 'the essence of the angel', 'essence of the angel').
st_adjective(the_life_of_the_angel, la('vita Angeli', 'vita Angeli', 'vita Angeli'), 'the life of the angel', 'life of the angel').
st_adjective(the_same, la('idem', 'idem', 'idem'), 'the same', 'thing the same').
st_adjective(whose_being_is_its_substance, la('cuius esse est sua substantia', 'cuius esse est sua substantia', 'cuius esse est sua substantia'), 'such that its being is its substance', 'thing whose being is its substance').
st_adjective(really_a_middle_between_the_intellect_and_the_thing_understood, la('realiter medium inter intellectum et rem intellectam', 'realiter medium inter intellectum et rem intellectam', 'realiter medium inter intellectum et rem intellectam'), 'really a medium between the intellect and the thing understood', 'thing really a medium between intellect and thing understood').
st_adjective(the_being_of_the_angel, la('esse Angeli', 'esse Angeli', 'esse Angeli'), 'the existence of the angel', 'existence of the angel').
st_adjective(a_kind_of_living_of_the_angel, la('quoddam vivere Angeli', 'quoddam vivere Angeli', 'quoddam vivere Angeli'), 'a kind of living of the angel', 'kind of living of the angel').
st_adjective(the_principle_both_of_its_being_and_of_its_understanding, la('principium essendi et intelligendi secundum eandem rationem', 'principium essendi et intelligendi secundum eandem rationem', 'principium essendi et intelligendi secundum eandem rationem'), 'the principle of its existing and of its understanding under the same aspect', 'principle of existing and understanding under the same aspect').
st_adjective(a_movement_of_the_angel, la('motus Angeli', 'motus Angeli', 'motus Angeli'), 'a movement of the angel', 'movement of the angel').
st_adjective(having_infinity_of_its_very_nature, la('de sui ratione infinitatem habens', 'de sui ratione infinitatem habens', 'de sui ratione infinitatem habens'), 'having infinity of its very nature', 'thing having infinity of its very nature').
st_adjective(whose_essence_is_its_intellective_power, la('cuius essentia est sua potentia intellectiva', 'cuius essentia est sua potentia intellectiva', 'cuius essentia est sua potentia intellectiva'), 'such that its essence is its intellective power', 'thing whose essence is its intellective power').
st_adjective(called_intellect_and_mind, la('intellectus et mens dictus', 'intellectus et mens dictus', 'intellectus et mens dictus'), 'called intellect and mind', 'thing called intellect and mind').
st_adjective(the_subject_of_an_accident, la('subiectum accidentis', 'subiectum accidentis', 'subiectum accidentis'), 'the subject of an accident', 'subject of an accident').
st_adjective(a_simple_form, la('forma simplex', 'forma simplex', 'forma simplex'), 'a simple form', 'simple form').
st_adjective(its_own_potency, la('sua potentia', 'sua potentia', 'sua potentia'), 'its own potency', 'thing that is its own potency').
st_adjective(divided_into_substance_power_and_operation, la('in substantiam, virtutem et operationem divisus', 'in substantiam, virtutem et operationem divisus', 'in substantiam, virtutem et operationem divisus'), 'divided into substance, power, and operation', 'thing divided into substance, power, and operation').
st_adjective(whose_understanding_is_its_being, la('cuius intelligere est suum esse', 'cuius intelligere est suum esse', 'cuius intelligere est suum esse'), 'such that its act of understanding is its existence', 'thing whose act of understanding is its existence').
st_adjective(in_potency_to_substantial_being, la('in potentia ad esse substantiale', 'in potentia ad esse substantiale', 'in potentia ad esse substantiale'), 'in potency to substantial being', 'thing in potency to substantial being').
st_adjective(having_an_active_and_a_possible_intellect, la('intellectum agentem et possibilem habens', 'intellectum agentem et possibilem habens', 'intellectum agentem et possibilem habens'), 'a thing having an active and a passive intellect', 'thing having an active and a passive intellect').
st_adjective(receiving_illumination_and_illuminating, la('illuminationem recipiens et illuminans', 'illuminationem recipiens et illuminans', 'illuminationem recipiens et illuminans'), 'such as to receive enlightenment and to enlighten', 'thing receiving enlightenment and enlightening').
st_adjective(related_to_phantasms, la('ad phantasmata comparatus', 'ad phantasmata comparatus', 'ad phantasmata comparatus'), 'related to the phantasms', 'thing related to the phantasms').
st_adjective(understanding_in_potency_or_having_objects_intelligible_in_potency, la('quandoque intelligens in potentia tantum, vel intelligibilia habens in potentia', 'quandoque intelligens in potentia tantum, vel intelligibilia habens in potentia', 'quandoque intelligens in potentia tantum, vel intelligibilia habens in potentia'), 'such as sometimes to understand only in potency, or to have objects intelligible only in potency', 'thing understanding in potency or having objects intelligible in potency').
st_adjective(having_sensitive_powers, la('vires sensitivas habens', 'vires sensitivas habens', 'vires sensitivas habens'), 'having sensitive powers', 'thing having sensitive powers').
st_adjective(having_a_life_that_understands_and_senses, la('vitam habens quae intelligit et sentit', 'vitam habens quae intelligit et sentit', 'vitam habens quae intelligit et sentit'), 'having a life which understands and feels', 'thing having a life which understands and feels').
st_adjective(knowing_many_things_by_experience, la('multa per experientiam noscens', 'multa per experientiam noscens', 'multa per experientiam noscens'), 'such as to learn many things by experience', 'thing learning many things by experience').
st_adjective(having_an_imaginative_power, la('vim imaginativam habens', 'vim imaginativam habens', 'vim imaginativam habens'), 'having an imaginative power', 'thing having an imaginative power').
st_sense(sensus(praedicatione_per_concomitantiam), 'praedicatione per concomitantiam', 'by a predication of concomitance').
st_sense(sensus(praedicatione_per_essentiam), 'praedicatione per essentiam', 'by an essential predication').
st_sense(sensus(secundum_quod_vita_pro_essentia_ponitur), 'secundum quod vita quandoque pro essentia ponitur', 'as life is sometimes put for essence').
st_sense(sensus(secundum_quod_vita_significat_actum_vivendi_in_abstracto), 'secundum quod vita se habet ad vivere sicut cursus ad currere', 'as life is to living as a course to running, the act in the abstract').
st_sense(sensus(secundum_quod_vivere_sumitur_pro_ipso_esse_viventis), 'secundum quod vivere sumitur pro ipso esse viventis', 'as to live is taken for the very being of the living').
st_sense(sensus(secundum_quod_vivere_sumitur_pro_operatione_vitae), 'secundum quod vivere sumitur pro operatione vitae', 'as to live is taken for a vital operation').
st_sense(sensus(eadem_forma_sed_non_secundum_eandem_rationem), 'eadem forma, sed non secundum eandem rationem', 'the same form, but not under the same aspect').
st_sense(sensus(eadem_forma_secundum_eandem_rationem), 'eadem forma secundum eandem rationem', 'the same form under the same aspect').
st_sense(sensus(de_forma_simplici_quae_est_actus_purus), 'de forma simplici quae est actus purus', 'of a simple form which is pure act').
st_sense(sensus(de_forma_simplici_quae_non_est_suum_esse), 'de forma simplici quae non est suum esse, sed comparatur ad ipsum ut potentia ad actum', 'of a simple form which is not its own being, but is compared to it as potency to act').
st_sense(sensus(in_natura_in_qua_contingit_generari_vel_fieri), 'in omni natura in qua contingit esse generari vel fieri', 'in every nature in which there is generation or becoming').
st_sense(sensus(in_natura_in_qua_scientia_non_generatur_sed_naturaliter_adest), 'in natura in qua scientia non generatur, sed naturaliter adest', 'in a nature in which knowledge is not generated, but is present naturally').
st_sense(sensus(de_illuminatione_intelligibilium_in_potentia_per_abstractionem), 'de illuminatione intelligibilium in potentia, per abstractionem', 'of enlightening things intelligible in potency, by abstraction').
st_sense(sensus(de_illuminatione_alterius_intelligentis), 'de illuminatione alterius intelligentis', 'of enlightening another who understands').
st_sense(sensus(per_similitudinem_certae_apprehensionis_intellectus), 'per similitudinem, secundum certam apprehensionem intellectus', 'by a likeness, according to the certain apprehension of the intellect').
st_sense(sensus(per_similitudinem_cognitorum), 'per similitudinem cognitorum', 'by likeness of the things known').
st_sense(sensus(per_similitudinem_virtutis_cognoscitivae), 'per similitudinem virtutis cognoscitivae', 'by likeness of the knowing power').
st_sense(sensus(ex_eo_quod_habent_falsam_practicam_existimationem_de_vero_bono), 'ex eo quod habent falsam practicam existimationem de vero bono', 'from their having a false practical estimate of the true good').

%   ---------------------------------------------------------------- I q.55

st_name(angeli_superiores, 'Angeli superiores', 'the higher angels').
st_adjective(knowing_all_things_by_its_essence, la('omnia per suam essentiam cognoscens', 'omnia per suam essentiam cognoscens', 'omnia per suam essentiam cognoscens'), 'such as to know all things by its essence', 'thing knowing all things by its essence').
st_adjective(knowing_things_according_to_the_proper_nature_of_its_mind, la('res secundum propriam naturam mentis cognoscens', 'res secundum propriam naturam mentis cognoscens', 'res secundum propriam naturam mentis cognoscens'), 'such as to know things according to the proper nature of its mind', 'thing knowing things according to the proper nature of its mind').
st_adjective(such_that_its_intellect_is_the_thing_understood, la('talis ut in eo idem sit intellectus et quod intelligitur', 'talis ut in eo idem sit intellectus et quod intelligitur', 'talis ut in eo idem sit intellectus et quod intelligitur'), 'such that in it the intellect is the same as what is understood', 'thing in which the intellect is the same as what is understood').
st_adjective(containing_all_things_intelligibly_in_its_substance, la('omnia in se per modum intelligibilem continens', 'omnia in se per modum intelligibilem continens', 'omnia in se per modum intelligibilem continens'), 'such as to contain all things in itself in an intelligible mode', 'thing containing all things in itself intelligibly').
st_adjective(enlightened_by_the_types_of_things, la('rationibus rerum illuminatus', 'rationibus rerum illuminatus', 'rationibus rerum illuminatus'), 'enlightened by the types of things', 'thing enlightened by the types of things').
st_adjective(whose_essence_is_determined_to_genus_and_species, la('cuius essentia est determinata ad genus et ad speciem', 'cuius essentia est determinata ad genus et ad speciem', 'cuius essentia est determinata ad genus et ad speciem'), 'such that its essence is restricted to genus and species', 'thing whose essence is restricted to genus and species').
st_adjective(understanding_by_species_received_from_things, la('per species a rebus acceptas intelligens', 'per species a rebus acceptas intelligens', 'per species a rebus acceptas intelligens'), 'such as to understand by species drawn from things', 'thing understanding by species drawn from things').
st_adjective(not_knowing_by_a_knowledge_that_causes_things, la('non per scientiam quae sit causa rerum cognoscens', 'non per scientiam quae sit causa rerum cognoscens', 'non per scientiam quae sit causa rerum cognoscens'), 'such as not to know by a knowledge which causes things', 'thing not knowing by a knowledge which causes things').
st_adjective(abstracting_intelligible_species_from_phantasms, la('species intelligibiles a phantasmatibus abstrahens', 'species intelligibiles a phantasmatibus abstrahens', 'species intelligibiles a phantasmatibus abstrahens'), 'such as to abstract intelligible species from phantasms', 'thing abstracting intelligible species from phantasms').
st_adjective(moving_locally_in_vain, la('frustra secundum locum motus', 'frustra secundum locum motus', 'frustra secundum locum motus'), 'moved locally to no purpose', 'thing moved locally to no purpose').
st_adjective(gathering_knowledge_from_divisible_or_sensible_things, la('cognitionem a rebus divisibilibus aut sensibilibus congregans', 'cognitionem a rebus divisibilibus aut sensibilibus congregans', 'cognitionem a rebus divisibilibus aut sensibilibus congregans'), 'such as to gather its knowledge from things divisible or sensible', 'thing gathering knowledge from things divisible or sensible').
st_adjective(having_an_intellective_power_not_naturally_complete, la('potentiam intellectivam non completam naturaliter habens', 'potentiam intellectivam non completam naturaliter habens', 'potentiam intellectivam non completam naturaliter habens'), 'having a power of understanding not naturally complete', 'thing having a power of understanding not naturally complete').
st_adjective(wholly_free_from_bodies_and_subsisting_in_intelligible_being, la('a corporibus totaliter absolutus, in esse intelligibili subsistens', 'a corporibus totaliter absolutus, in esse intelligibili subsistens', 'a corporibus totaliter absolutus, in esse intelligibili subsistens'), 'utterly free from bodies, and subsisting in intelligible being', 'thing utterly free from bodies and subsisting in intelligible being').
st_adjective(having_an_imagination, la('imaginationem habens', 'imaginationem habens', 'imaginationem habens'), 'having an imagination', 'thing having an imagination').
st_adjective(moving_locally_to_work_something_in_a_place, la('localiter motus ad operandum aliquid in loco', 'localiter motus ad operandum aliquid in loco', 'localiter motus ad operandum aliquid in loco'), 'moved locally to work something in a place', 'thing moved locally to work something in a place').
st_adjective(understanding_by_more_universal_species_than_the_lower, la('per species magis universales quam inferiores intelligentes', 'per species magis universales quam inferiores intelligentes', 'per species magis universales quam inferiores intelligentes'), 'such as to understand by more universal species than the lower', 'things understanding by more universal species than the lower').
st_adjective(understanding_by_species_abstracted_from_things, la('per species a rebus abstractas intelligentes', 'per species a rebus abstractas intelligentes', 'per species a rebus abstractas intelligentes'), 'such as to understand by species abstracted from things', 'things understanding by species abstracted from things').
st_adjective(having_a_more_imperfect_knowledge_than_the_lower, la('scientiam magis imperfectam quam inferiores habentes', 'scientiam magis imperfectam quam inferiores habentes', 'scientiam magis imperfectam quam inferiores habentes'), 'having a more imperfect knowledge than the lower', 'things having a more imperfect knowledge than the lower').
st_adjective(having_proper_knowledge_of_the_diverse_things_known, la('propriam cognitionem de diversis cognitis habentes', 'propriam cognitionem de diversis cognitis habentes', 'propriam cognitionem de diversis cognitis habentes'), 'having a proper knowledge of each of the diverse things known', 'things having a proper knowledge of the diverse things known').
st_adjective(nearer_and_more_like_to_god_than_the_lower, la('Deo propinquiores et similiores quam inferiores', 'Deo propinquiores et similiores quam inferiores', 'Deo propinquiores et similiores quam inferiores'), 'nearer to and more like unto God than the lower', 'things nearer to and more like unto God than the lower').
st_adjective(knowing_more_perfectly_by_a_more_universal_medium, la('per medium magis universale perfectius cognoscentes', 'per medium magis universale perfectius cognoscentes', 'per medium magis universale perfectius cognoscentes'), 'such as to know more perfectly by a more universal medium', 'things knowing more perfectly by a more universal medium').
st_adjective(knowing_many_things_properly_by_one_excellent_form, la('per unam formam excellentem multa propria cognitione cognoscentes', 'per unam formam excellentem multa propria cognitione cognoscentes', 'per unam formam excellentem multa propria cognitione cognoscentes'), 'such as to know many things with proper knowledge by one excellent form', 'things knowing many things properly by one excellent form').
st_sense(sensus(ut_ly_secundum_determinat_virtutem_cognoscitivam), 'ut ly secundum determinet virtutem cognoscitivam, quae convenit Angelo secundum suam naturam', 'as "according to" determines the knowing power, which befits the angel by its nature').
st_sense(sensus(ut_ly_secundum_determinat_medium_cognitionis), 'ut ly secundum determinet medium cognitionis, quod est similitudo cogniti', 'as "according to" determines the medium of knowledge, the likeness of the thing known').
st_sense(sensus(quia_similitudo_per_quam_intelligit_est_forma_eius), 'quia similitudo per quam intelligit est forma eius', 'because the likeness by which it understands is its form').
st_sense(sensus(quasi_substantia_intellectus_sit_ipsa_similitudo), 'quasi substantia intellectus sit ipsa similitudo per quam intelligit', 'as though the substance of the intellect were the very likeness by which it understands').
st_sense(sensus(secundum_quandam_rationem_communem), 'secundum quandam rationem communem', 'according to a certain common notion').
st_sense(sensus(perfecte_et_secundum_propriam_rationem), 'perfecte et secundum propriam rationem', 'perfectly and according to their proper notion').
st_sense(sensus(si_similitudines_non_essent_a_deo_creaturarum_causa), 'si similitudines creaturarum in mente Angeli non essent a Deo, qui est creaturarum causa', 'if the likenesses of creatures in the angel\'s mind were not from God, the cause of creatures').
st_sense(sensus(cum_similitudines_sint_a_deo_creaturarum_causa), 'cum similitudines creaturarum in mente Angeli sint a Deo, qui est creaturarum causa', 'since the likenesses of creatures in the angel\'s mind are from God, the cause of creatures').
st_sense(sensus(in_intellectu_a_rebus_cognitionem_accipiente), 'in intellectu a rebus cognitionem accipiente', 'in an intellect receiving its knowledge from things').
st_sense(sensus(in_intellectu_a_rebus_cognitionem_non_accipiente), 'in intellectu a rebus cognitionem non accipiente', 'in an intellect not receiving its knowledge from things').
st_sense(sensus(ex_parte_rei_cognitae), 'ex parte rei cognitae', 'on the part of the thing known').
st_sense(sensus(ex_parte_medii_cognoscendi), 'ex parte medii cognoscendi', 'on the part of the medium of knowing').
st_sense(sensus(de_ratione_propria_adaequata), 'de ratione propria adaequata', 'of the proper and adequate type').
st_sense(sensus(de_ratione_excellenti), 'de ratione excellenti', 'of an eminent type').

%   ---------------------------------------------------------------- I q.56

st_name(homines, 'homines', 'men').
st_adjective(intelligible_in_act, la('intelligibilis actu', 'intelligibilis actu', 'intelligibilis actu'), 'intelligible in act', 'thing intelligible in act').
st_adjective(knowing_itself, la('seipsum cognoscens', 'seipsum cognoscens', 'seipsum cognoscens'), 'such as to know itself', 'thing knowing itself').
st_adjective(knowing_its_own_powers, la('proprias virtutes cognoscens', 'proprias virtutes cognoscens', 'proprias virtutes cognoscens'), 'such as to know its own powers', 'thing knowing its own powers').
st_adjective(a_singular_substance, la('substantia singularis', 'substantia singularis', 'substantia singularis'), 'a singular substance', 'singular substance').
st_adjective(moved_and_acted_upon_by_itself, la('a seipso motus et passus', 'a seipso motus et passus', 'a seipso motus et passus'), 'moved by and passive to itself', 'thing moved by and passive to itself').
st_adjective(an_immaterial_subsisting_form, la('forma subsistens immaterialis', 'forma subsistens immaterialis', 'forma subsistens immaterialis'), 'an immaterial subsisting form', 'immaterial subsisting form').
st_adjective(a_subsisting_intelligible_form, la('forma intelligibilis subsistens in genere intelligibilium', 'forma intelligibilis subsistens in genere intelligibilium', 'forma intelligibilis subsistens in genere intelligibilium'), 'a subsisting intelligible form in the genus of intelligible beings', 'subsisting intelligible form').
st_adjective(in_potency_as_to_understanding_itself, la('in potentia quantum ad hoc quod intelligit seipsum', 'in potentia quantum ad hoc quod intelligit seipsum', 'in potentia quantum ad hoc quod intelligit seipsum'), 'in potency as regards understanding itself', 'thing in potency as regards understanding itself').
st_adjective(knowing_another_angel, la('alium Angelum cognoscens', 'alium Angelum cognoscens', 'alium Angelum cognoscens'), 'such as to know another angel', 'thing knowing another angel').
st_adjective(having_in_itself_a_determinate_nature_of_those_it_would_know, la('aliquam naturam determinatam de numero naturarum cognoscendarum in se habens', 'aliquam naturam determinatam de numero naturarum cognoscendarum in se habens', 'aliquam naturam determinatam de numero naturarum cognoscendarum in se habens'), 'having within itself some determinate nature from the number of the natures it would know', 'thing having within itself a determinate nature from those it would know').
st_adjective(the_cause_or_effect_of_the_angel_it_knows, la('causa vel causatum Angeli quem cognoscit', 'causa vel causatum Angeli quem cognoscit', 'causa vel causatum Angeli quem cognoscit'), 'the cause or the effect of the angel it knows', 'cause or effect of the angel it knows').
st_adjective(knowing_another_angel_by_a_species_in_its_intellect, la('alium Angelum per speciem in intellectu suo existentem cognoscens', 'alium Angelum per speciem in intellectu suo existentem cognoscens', 'alium Angelum per speciem in intellectu suo existentem cognoscens'), 'such as to know another angel by a species existing in its intellect', 'thing knowing another angel by a species in its intellect').
st_adjective(unable_to_know_an_angel_god_might_now_create_anew, la('Angelum quem Deus nunc de novo crearet cognoscere non potens', 'Angelum quem Deus nunc de novo crearet cognoscere non potens', 'Angelum quem Deus nunc de novo crearet cognoscere non potens'), 'unable to know an angel whom God might now create anew', 'thing unable to know an angel God might now create anew').
st_adjective(knowing_the_things_that_are_not_corrupted, la('res quae non corrumpuntur sciens', 'res quae non corrumpuntur sciens', 'res quae non corrumpuntur sciens'), 'such as to know the things which are not corrupted', 'thing knowing the things which are not corrupted').
st_adjective(having_impressed_on_it_the_types_of_all_spiritual_creatures, la('rationes omnium spiritualium creaturarum sibi impressas habens', 'rationes omnium spiritualium creaturarum sibi impressas habens', 'rationes omnium spiritualium creaturarum sibi impressas habens'), 'having impressed on it the forms of all spiritual creatures', 'thing having impressed on it the forms of all spiritual creatures').
st_adjective(proportioned_to_the_universe_god_disposed_to_make, la('universo quod Deus facere disposuit proportionatus', 'universo quod Deus facere disposuit proportionatus', 'universo quod Deus facere disposuit proportionatus'), 'proportioned to the universe which God determined to make', 'thing proportioned to the universe which God determined to make').
st_adjective(able_to_know_god_by_its_natural_principles, la('per sua naturalia Deum cognoscere potens', 'per sua naturalia Deum cognoscere potens', 'per sua naturalia Deum cognoscere potens'), 'able to know God by its natural principles', 'thing able to know God by its natural principles').
st_adjective(a_heavenly_mind, la('mens caelestis', 'mens caelestis', 'mens caelestis'), 'a heavenly mind', 'heavenly mind').
st_adjective(infinitely_distant_from_god, la('in infinitum a Deo distans', 'in infinitum a Deo distans', 'in infinitum a Deo distans'), 'infinitely distant from God', 'thing infinitely distant from God').
st_adjective(knowing_god_either_by_his_essence_or_in_the_mirror_of_creatures, la('Deum vel per eius essentiam vel in speculo creaturarum cognoscens', 'Deum vel per eius essentiam vel in speculo creaturarum cognoscens', 'Deum vel per eius essentiam vel in speculo creaturarum cognoscens'), 'such as to know God either in His essence or in the mirror of creatures', 'thing knowing God either in His essence or in the mirror of creatures').
st_sense(sensus(de_speculo_rerum_sensibilium), 'de speculo rerum sensibilium, ex quibus divinam cognitionem accipiunt homines', 'of the mirror of sensible things, from which men derive their knowledge of God').
st_sense(sensus(de_speculo_ipsius_naturae_angelicae), 'de speculo ipsius naturae angelicae, divinam similitudinem repraesentantis', 'of the mirror of the angelic nature itself, representing the divine likeness').
st_adjective(bearing_the_image_of_god_impressed_on_its_nature, la('imaginem Dei in sua natura impressam habens', 'imaginem Dei in sua natura impressam habens', 'imaginem Dei in sua natura impressam habens'), 'bearing the image of God impressed on its nature', 'thing bearing the image of God impressed on its nature').
st_sense(sensus(perfecte_secundum_quod_procedit_ab_ordine_divinae_sapientiae), 'perfecte, secundum quod virtus procedit ab ordine divinae sapientiae', 'perfectly, as the power proceeds from the order of the divine wisdom').
st_sense(sensus(de_singularibus_in_rebus_corporalibus_ratione_materiae), 'de singularibus quae sunt in rebus corporalibus, ratione materiae', 'of the singulars in corporeal things, by reason of matter').
st_sense(sensus(de_singularibus_sine_materia_subsistentibus), 'de singularibus sine materia subsistentibus', 'of singulars subsisting without matter').
st_sense(sensus(si_natura_interius_existens_affinitatem_cum_aliis_non_haberet), 'si natura interius existens affinitatem cum aliis naturis non haberet', 'if the nature within had no affinity with the other natures').
st_sense(sensus(cum_naturae_angelorum_ordine_distinguantur_et_affinitatem_habeant), 'cum naturae Angelorum ordine distinguantur et affinitatem ad invicem habeant', 'since the angels\' natures are distinguished by order and have affinity with one another').
st_sense(sensus(per_speciem_differentem_secundum_esse_materiale_et_immateriale), 'per speciem quae differret ab Angelo cognito secundum esse materiale et immateriale', 'by a species differing from the angel known as material from immaterial being').
st_sense(sensus(per_speciem_differentem_secundum_esse_naturale_et_intentionale), 'per speciem quae differt ab Angelo cognito secundum esse naturale et intentionale', 'by a species differing from the angel known as natural from intentional being').
st_sense(sensus(de_cognitione_comprehensionis), 'de cognitione comprehensionis', 'of the knowledge of comprehension').
st_sense(sensus(de_quacumque_cognitione), 'de quacumque cognitione', 'of any knowledge whatever').
st_sense(sensus(quantum_ad_comprehensionem_et_visionem_essentiae), 'quantum ad comprehensionem et visionem essentiae', 'as to comprehension and the vision of the essence').
st_sense(sensus(quantum_ad_aliquam_cognitionem), 'quantum ad aliquam cognitionem', 'as to some knowledge').

%   ---------------------------------------------------------------- I q.57

st_name(intellectus_hominis, 'intellectus hominis', 'the intellect of man').
st_name(resurgentes, 'resurgentes', 'those who rise again').
st_name(prophetae, 'prophetae', 'the prophets').
st_name(futura, 'futura', 'future things').
st_adjective(knowing_material_things, la('res materiales cognoscens', 'res materiales cognoscens', 'res materiales cognoscens'), 'such as to know material things', 'thing knowing material things').
st_adjective(perfected_by_material_things, la('per res materiales perfectus', 'per res materiales perfectus', 'per res materiales perfectus'), 'perfected by material things', 'thing perfected by material things').
st_adjective(having_material_things_in_its_mind_by_their_essences, la('res materiales in mente per suas essentias habens', 'res materiales in mente per suas essentias habens', 'res materiales in mente per suas essentias habens'), 'having material things in its mind by their essences', 'thing having material things in its mind by their essences').
st_adjective(having_sense_or_imagination, la('sensum vel imaginationem habens', 'sensum vel imaginationem habens', 'sensum vel imaginationem habens'), 'having sense or imagination', 'thing having sense or imagination').
st_adjective(having_all_material_things_pre_existing_in_it_intelligibly, la('omnia materialia in se intelligibiliter praeexistentia habens', 'omnia materialia in se intelligibiliter praeexistentia habens', 'omnia materialia in se intelligibiliter praeexistentia habens'), 'such that all material things pre-exist in it intelligibly', 'thing in which all material things pre-exist intelligibly').
st_adjective(likened_to_the_singular_as_singular, la('singulari inquantum est singulare assimilatus', 'singulari inquantum est singulare assimilatus', 'singulari inquantum est singulare assimilatus'), 'likened to the singular as singular', 'thing likened to the singular as singular').
st_adjective(knowing_singulars_by_singular_or_universal_species, la('singularia per species singulares aut universales cognoscens', 'singularia per species singulares aut universales cognoscens', 'singularia per species singulares aut universales cognoscens'), 'such as to know singulars by singular or by universal species', 'thing knowing singulars by singular or universal species').
st_adjective(guarding_individual_men, la('homines singulares custodiens', 'homines singulares custodiens', 'homines singulares custodiens'), 'such as to guard individual men', 'thing guarding individual men').
st_adjective(above_man_in_the_order_of_nature_with_a_more_unified_power, la('naturae ordine supra hominem, virtutem magis unitam habens', 'naturae ordine supra hominem, virtutem magis unitam habens', 'naturae ordine supra hominem, virtutem magis unitam habens'), 'above man in the order of nature, with a more united power', 'thing above man in the order of nature with a more united power').
st_adjective(knowing_by_species_from_god_representing_also_the_principles_of_individuation, la('per species a Deo inditas cognoscens, quae etiam principia individuationis repraesentant', 'per species a Deo inditas cognoscens, quae etiam principia individuationis repraesentant', 'per species a Deo inditas cognoscens, quae etiam principia individuationis repraesentant'), 'such as to know by species given by God, which represent the principles of individuation too', 'thing knowing by species from God representing also the principles of individuation').
st_adjective(knowing_future_things_in_themselves, la('futura in seipsis cognoscens', 'futura in seipsis cognoscens', 'futura in seipsis cognoscens'), 'such as to know future things in themselves', 'thing knowing future things in themselves').
st_adjective(knowing_the_future_in_its_causes, la('futura in causis suis cognoscens', 'futura in causis suis cognoscens', 'futura in causis suis cognoscens'), 'such as to know the future in its causes', 'thing knowing the future in its causes').
st_adjective(knowing_many_future_things, la('multa futura cognoscentes', 'multa futura cognoscentes', 'multa futura cognoscentes'), 'such as to know many future events', 'things knowing many future events').
st_adjective(having_an_intellect_above_time, la('intellectum supra tempus habens', 'intellectum supra tempus habens', 'intellectum supra tempus habens'), 'having an intellect above time', 'thing having an intellect above time').
st_adjective(knowing_by_innate_universal_species, la('per species innatas universales cognoscens', 'per species innatas universales cognoscens', 'per species innatas universales cognoscens'), 'such as to know by innate universal species', 'thing knowing by innate universal species').
st_adjective(knowing_things_distant_in_place, la('distantia secundum locum cognoscens', 'distantia secundum locum cognoscens', 'distantia secundum locum cognoscens'), 'such as to know things distant in place', 'thing knowing things distant in place').
st_adjective(having_a_proper_sign_of_the_godhead, la('proprium signum divinitatis habens', 'proprium signum divinitatis habens', 'proprium signum divinitatis habens'), 'having the proper sign of the Godhead', 'thing having the proper sign of the Godhead').
st_adjective(present_to_all_time_by_eternity, la('per aeternitatem toti tempori praesens', 'per aeternitatem toti tempori praesens', 'per aeternitatem toti tempori praesens'), 'present to all time by eternity', 'thing present to all time by eternity').
st_adjective(knowing_the_causes_of_things_universally_and_perfectly, la('rerum causas universalius et perfectius cognoscens', 'rerum causas universalius et perfectius cognoscens', 'rerum causas universalius et perfectius cognoscens'), 'such as to know the causes of things more universally and perfectly', 'thing knowing the causes of things universally and perfectly').
st_adjective(already_existing_in_nature_and_sharing_a_species, la('iam in rerum natura existentia et aliquam speciem participantia', 'iam in rerum natura existentia et aliquam speciem participantia', 'iam in rerum natura existentia et aliquam speciem participantia'), 'already in existence and sharing in some species', 'things already in existence and sharing a species').
st_adjective(knowing_the_thoughts_of_hearts_as_they_are_in_the_intellect, la('cogitationes cordium prout sunt in intellectu cognoscens', 'cogitationes cordium prout sunt in intellectu cognoscens', 'cogitationes cordium prout sunt in intellectu cognoscens'), 'such as to know the thoughts of hearts as they are in the intellect', 'thing knowing the thoughts of hearts as they are in the intellect').
st_adjective(able_to_know_thoughts_in_their_effects, la('cogitationes in suo effectu cognoscere potens', 'cogitationes in suo effectu cognoscere potens', 'cogitationes in suo effectu cognoscere potens'), 'able to know thoughts in their effects', 'thing able to know thoughts in their effects').
st_adjective(seeing_into_the_conscience_of_another, la('conscientiam alterius penetrantes', 'conscientiam alterius penetrantes', 'conscientiam alterius penetrantes'), 'such as to penetrate the conscience of another', 'things penetrating the conscience of another').
st_adjective(seeing_the_intelligible_species_of_another_intellect, la('species intelligibiles alterius intellectus videns', 'species intelligibiles alterius intellectus videns', 'species intelligibiles alterius intellectus videns'), 'such as to see the intelligible species of another intellect', 'thing seeing the intelligible species of another intellect').
st_adjective(knowing_what_is_in_the_phantasy, la('ea quae sunt in phantasia cognoscens', 'ea quae sunt in phantasia cognoscens', 'ea quae sunt in phantasia cognoscens'), 'such as to know what is in the imagination', 'thing knowing what is in the imagination').
st_adjective(having_what_is_proper_to_god, la('id quod est proprium Dei habens', 'id quod est proprium Dei habens', 'id quod est proprium Dei habens'), 'having what is proper to God', 'thing having what is proper to God').
st_adjective(knowing_what_depends_on_another_s_will_alone, la('ea quae ex sola voluntate alterius dependent cognoscens', 'ea quae ex sola voluntate alterius dependent cognoscens', 'ea quae ex sola voluntate alterius dependent cognoscens'), 'such as to know what depends on another\'s will alone', 'thing knowing what depends on another\'s will alone').
st_adjective(marking_hidden_bodily_changes_more_subtly_than_men, la('immutationes occultas corporales subtilius quam homines perpendens', 'immutationes occultas corporales subtilius quam homines perpendens', 'immutationes occultas corporales subtilius quam homines perpendens'), 'such as to detect hidden bodily changes more subtly than men', 'thing detecting hidden bodily changes more subtly than men').
st_adjective(knowing_human_phantasy_only_as_it_follows_a_bodily_impression, la('phantasiam hominis cognoscens tantum secundum quod sequitur impressionem corporalem', 'phantasiam hominis cognoscens tantum secundum quod sequitur impressionem corporalem', 'phantasiam hominis cognoscens tantum secundum quod sequitur impressionem corporalem'), 'such as to know man\'s imagination only as it follows some bodily impression', 'thing knowing man\'s imagination only as it follows a bodily impression').
st_adjective(knowing_the_mysteries_of_grace_by_natural_knowledge, la('mysteria gratiae naturali cognitione cognoscens', 'mysteria gratiae naturali cognitione cognoscens', 'mysteria gratiae naturali cognitione cognoscens'), 'such as to know the mysteries of grace by natural knowledge', 'thing knowing the mysteries of grace by natural knowledge').
st_adjective(knowing_mysteries_of_grace_in_the_word_as_god_wills_to_reveal_them, la('mysteria gratiae in verbo cognoscens, secundum quod Deus voluerit revelare', 'mysteria gratiae in verbo cognoscens, secundum quod Deus voluerit revelare', 'mysteria gratiae in verbo cognoscens, secundum quod Deus voluerit revelare'), 'such as to know mysteries of grace in the Word, as God wills to reveal them', 'thing knowing mysteries of grace in the Word as God reveals them').
st_adjective(knowing_all_the_mysteries_of_grace, la('omnia mysteria gratiae cognoscens', 'omnia mysteria gratiae cognoscens', 'omnia mysteria gratiae cognoscens'), 'such as to know all the mysteries of grace', 'thing knowing all the mysteries of grace').
st_adjective(knowing_the_mystery_of_the_incarnation_from_the_beginning, la('mysterium incarnationis a principio cognoscens', 'mysterium incarnationis a principio cognoscens', 'mysterium incarnationis a principio cognoscens'), 'such as to know the mystery of the Incarnation from the beginning', 'thing knowing the mystery of the Incarnation from the beginning').
st_adjective(seeing_the_wisdom_of_god, la('ipsam Dei sapientiam videns', 'ipsam Dei sapientiam videns', 'ipsam Dei sapientiam videns'), 'such as to behold the wisdom of God', 'thing beholding the wisdom of God').
st_adjective(knowing_the_mysteries_of_grace_by_revelation, la('mysteria gratiae per revelationem cognoscentes', 'mysteria gratiae per revelationem cognoscentes', 'mysteria gratiae per revelationem cognoscentes'), 'such as to know mysteries of grace by revelation', 'things knowing mysteries of grace by revelation').
st_adjective(learning_about_the_mysteries_of_grace, la('de mysteriis gratiae quaerens et discens', 'de mysteriis gratiae quaerens et discens', 'de mysteriis gratiae quaerens et discens'), 'such as to seek out and learn the mysteries of grace', 'thing seeking out and learning the mysteries of grace').
st_adjective(seeing_the_word_and_things_in_the_word, la('verbum et res in verbo videns', 'verbum et res in verbo videns', 'verbum et res in verbo videns'), 'such as to see the Word and things in the Word', 'thing seeing the Word and things in the Word').
st_adjective(knowing_more_excellently_what_the_prophets_knew_of_grace, la('quidquid prophetae de mysteriis gratiae cognoverunt excellentius cognoscens', 'quidquid prophetae de mysteriis gratiae cognoverunt excellentius cognoscens', 'quidquid prophetae de mysteriis gratiae cognoverunt excellentius cognoscens'), 'such as to know more excellently whatever the prophets knew of the mysteries of grace', 'thing knowing more excellently what the prophets knew of grace').
st_sense(sensus(secundum_speciem_intelligibilem_quam_habet_in_intellectu), 'secundum speciem intelligibilem quam habet in intellectu', 'by the intelligible species it has in the intellect').
st_sense(sensus(secundum_esse_reale_rerum_materialium), 'secundum esse reale ipsarum rerum materialium', 'by the real being of the material things themselves').
st_sense(sensus(secundum_esse_suum_reale), 'secundum esse suum reale', 'according to their real being').
st_sense(sensus(ut_intellectum_est_in_intelligente), 'ut intellectum est in intelligente', 'as the thing understood is in the one understanding').
st_sense(sensus(si_cognitionem_acciperet_a_rebus_materialibus), 'si cognitionem acciperet a rebus materialibus', 'if it received its knowledge from material things').
st_sense(sensus(cum_cognoscat_per_species_connaturales_actu_intelligibiles), 'cum cognoscat per species connaturales actu intelligibiles', 'since it knows by connatural species actually intelligible').
st_sense(sensus(de_intellectu_nostro_qui_intelligit_abstrahendo), 'de intellectu nostro, qui non intelligit res nisi abstrahendo', 'of our intellect, which understands only by abstracting').
st_sense(sensus(de_intellectu_angelico_non_abstrahente), 'de intellectu angelico, qui non intelligit abstrahendo', 'of the angelic intellect, which does not understand by abstracting').
st_sense(sensus(secundum_convenientiam_in_genere_vel_specie), 'secundum convenientiam in genere vel in specie, aut in accidente', 'by agreement in genus or species or accident').
st_sense(sensus(sicut_superius_habet_similitudinem_cum_inferiori), 'sicut superius habet similitudinem cum inferiori, ut sol cum igne', 'as the higher has likeness with the lower, as the sun with fire').
st_sense(sensus(de_speciebus_universalibus_quae_non_repraesentant_principia_individuationis), 'de speciebus universalibus quae non sunt similitudines principiorum individuationis', 'of universal species which are not likenesses of the principles of individuation').
st_sense(sensus(de_formis_universalibus_quae_repraesentant_etiam_principia_individuationis), 'de formis universalibus quae sunt similitudines et quantum ad principia universalia et quantum ad individuationis principia', 'of universal forms which are likenesses both of the universal principles and of the principles of individuation').
st_sense(sensus(in_causis_suis_vel_deo_revelante), 'in causis suis, vel Deo revelante', 'in their causes, or by God\'s revelation').
st_sense(sensus(supra_tempus_quo_mensurantur_corporales_motus), 'supra tempus quo mensurantur corporales motus', 'above the time by which bodily movements are measured').
st_sense(sensus(supra_successionem_intelligibilium_conceptionum), 'supra successionem intelligibilium conceptionum', 'above the succession of intelligible conceptions').
st_sense(sensus(quantum_est_de_se_ex_parte_specierum), 'quantum est de se, ex parte specierum', 'as far as the species go of themselves').
st_sense(sensus(ex_parte_futurorum_quae_nondum_habent_naturam), 'ex parte futurorum, quae nondum habent naturam per quam speciebus assimilentur', 'on the part of future things, which have not yet the nature by which they are likened to the species').
st_sense(sensus(quantum_ad_qualitatem_mentis_secundum_gratiam_et_gloriam), 'quantum ad qualitatem mentis, secundum quantitatem gratiae et gloriae', 'as to the quality of the mind, according to the measure of grace and glory').
st_sense(sensus(quantum_ad_cogitationes_quas_voluntas_claudit), 'quantum ad cogitationes quas voluntas sua secreta claudens tenet', 'as to the thoughts which the will keeps, closing its secrets').
st_sense(sensus(in_generali), 'in generali', 'in general').
st_sense(sensus(quantum_ad_speciales_conditiones), 'quantum ad speciales conditiones', 'as to its special conditions').
st_sense(sensus(si_eam_comprehenderent), 'si divinam sapientiam comprehenderent', 'if they comprehended the divine wisdom').
st_sense(sensus(cum_eam_contemplentur_non_comprehendentes), 'cum divinam sapientiam contemplentur, non tamen comprehendant', 'since they contemplate the divine wisdom without comprehending it').

%   ---------------------------------------------------------------- I q.58

st_name(angeli_boni, 'Angeli boni', 'the good angels').
st_name(cognitio_matutina_et_vespertina, 'cognitio matutina et vespertina', 'the morning and the evening knowledge').
st_noun(an_intellect, 'intellectus', m, 'intellect', an).
st_adjective(able_to_be_in_an_angel_at_the_same_time, la('simul in Angelo esse potentes', 'simul in Angelo esse potentes', 'simul in Angelo esse potentes'), 'able to be in an angel at the same time', 'things able to be in an angel at the same time').
st_adjective(always_actually_beholding_the_word, la('semper actu verbum intuens', 'semper actu verbum intuens', 'semper actu verbum intuens'), 'always actually beholding the Word', 'thing always actually beholding the Word').
st_adjective(called_one_day, la('dies unus dictum', 'dies unus dictum', 'dies unus dictum'), 'called one day', 'thing called one day').
st_adjective(desiring_to_look_upon_god, la('in Deum prospicere desiderans', 'in Deum prospicere desiderans', 'in Deum prospicere desiderans'), 'desiring to look upon God', 'thing desiring to look upon God').
st_adjective(enjoying_contemplation_from_its_creation, la('ex quo creatus est contemplatione perfruens', 'ex quo creatus est contemplatione perfruens', 'ex quo creatus est contemplatione perfruens'), 'enjoying contemplation from its creation', 'thing enjoying contemplation from its creation').
st_adjective(fallen_from_the_truth_of_wisdom_with_depraved_reason, la('a veritate sapientiae cadens et rationem depravatam habens', 'a veritate sapientiae cadens et rationem depravatam habens', 'a veritate sapientiae cadens et rationem depravatam habens'), 'fallen from the truth of wisdom, with a depraved reason', 'thing fallen from the truth of wisdom, with a depraved reason').
st_adjective(formed_at_once_by_diverse_intelligible_species, la('simul diversis speciebus intelligibilibus formatus', 'simul diversis speciebus intelligibilibus formatus', 'simul diversis speciebus intelligibilibus formatus'), 'formed at once by diverse intelligible species', 'thing formed at once by diverse intelligible species').
st_adjective(gathering_divine_knowledge_from_diffuse_discourse, la('divinam cognitionem a sermonibus diffusis congregans', 'divinam cognitionem a sermonibus diffusis congregans', 'divinam cognitionem a sermonibus diffusis congregans'), 'gathering divine knowledge from separate discourses', 'thing gathering divine knowledge from separate discourses').
st_adjective(having_a_morning_and_an_evening_knowledge, la('cognitionem matutinam et vespertinam habens', 'cognitionem matutinam et vespertinam habens', 'cognitionem matutinam et vespertinam habens'), 'having a morning and an evening knowledge', 'thing having a morning and an evening knowledge').
st_adjective(having_a_multitude_of_concepts, la('multitudinem intellectuum habens', 'multitudinem intellectuum habens', 'multitudinem intellectuum habens'), 'having a multitude of things understood', 'thing having a multitude of things understood').
st_adjective(having_a_night_knowledge, la('cognitionem nocturnam habens', 'cognitionem nocturnam habens', 'cognitionem nocturnam habens'), 'having a night knowledge', 'thing having a night knowledge').
st_adjective(having_a_substance_with_some_admixture_of_potency, la('substantiam aliquid de potentia permixtum habens', 'substantiam aliquid de potentia permixtum habens', 'substantiam aliquid de potentia permixtum habens'), 'having a substance with some admixture of potency', 'thing having a substance with some admixture of potency').
st_adjective(having_a_third_knowledge_for_the_being_of_things_in_the_angelic_mind, la('tertiam cognitionem propter esse rerum in intelligentia angelica habens', 'tertiam cognitionem propter esse rerum in intelligentia angelica habens', 'tertiam cognitionem propter esse rerum in intelligentia angelica habens'), 'having a third knowledge, for the being of things in the angelic mind', 'thing having a third knowledge, for the being of things in the angelic mind').
st_adjective(having_a_wanton_fancy, la('phantasiam protervam habens', 'phantasiam protervam habens', 'phantasiam protervam habens'), 'having a wanton fancy', 'thing having a wanton fancy').
st_adjective(having_falsity_in_its_intellect_per_se, la('falsitatem per se in intellectu habens', 'falsitatem per se in intellectu habens', 'falsitatem per se in intellectu habens'), 'having falsity per se in the intellect', 'thing having falsity per se in the intellect').
st_adjective(having_falsity_or_error_in_their_intellect, la('falsitatem aut errorem in intellectu habentes', 'falsitatem aut errorem in intellectu habentes', 'falsitatem aut errorem in intellectu habentes'), 'having falsity or error in their intellect', 'things having falsity or error in their intellect').
st_adjective(having_its_intelligible_potency_wholly_completed_by_connatural_species, la('potentiam intelligibilem per species connaturales totaliter completam habens', 'potentiam intelligibilem per species connaturales totaliter completam habens', 'potentiam intelligibilem per species connaturales totaliter completam habens'), 'having its intelligible potency wholly completed by connatural species', 'thing having its intelligible potency wholly completed by connatural species').
st_adjective(having_knowledge_mixed_with_darkness, la('cognitionem tenebris admixtam habens', 'cognitionem tenebris admixtam habens', 'cognitionem tenebris admixtam habens'), 'having a knowledge mixed with darkness', 'thing having a knowledge mixed with darkness').
st_adjective(having_nescience, la('nescientiam habens', 'nescientiam habens', 'nescientiam habens'), 'having nescience', 'thing having nescience').
st_adjective(in_potency_to_the_vision_of_the_word, la('in potentia ad visionem verbi', 'in potentia ad visionem verbi', 'in potentia ad visionem verbi'), 'in potency to the vision of the Word', 'thing in potency to the vision of the Word').
st_adjective(judging_with_the_divine_ordering_saved, la('salva ordinatione divina iudicantes', 'salva ordinatione divina iudicantes', 'salva ordinatione divina iudicantes'), 'judging with the divine ordering saved', 'things judging with the divine ordering saved').
st_adjective(knowing_all_things_at_once_in_the_word, la('omnia simul in verbo cognoscens', 'omnia simul in verbo cognoscens', 'omnia simul in verbo cognoscens'), 'such as to know all things at once in the Word', 'thing knowing all things at once in the Word').
st_adjective(knowing_by_discursion, la('discurrendo cognoscens', 'discurrendo cognoscens', 'discurrendo cognoscens'), 'such as to know by discursion', 'thing knowing by discursion').
st_adjective(knowing_distant_natures_by_diverse_species, la('naturas distantes per diversas species cognoscens', 'naturas distantes per diversas species cognoscens', 'naturas distantes per diversas species cognoscens'), 'such as to know distant natures by diverse species', 'thing knowing distant natures by diverse species').
st_adjective(knowing_many_things_by_one_innate_species, la('multa una specie innata cognoscens', 'multa una specie innata cognoscens', 'multa una specie innata cognoscens'), 'such as to know many things by one innate species', 'thing knowing many things by one innate species').
st_adjective(knowing_one_thing_through_another, la('unum per aliud cognoscens', 'unum per aliud cognoscens', 'unum per aliud cognoscens'), 'such as to know one thing through another', 'thing knowing one thing through another').
st_adjective(knowing_only_by_understanding, la('non nisi intelligendo cognoscens', 'non nisi intelligendo cognoscens', 'non nisi intelligendo cognoscens'), 'such as to know only by understanding', 'thing knowing only by understanding').
st_adjective(knowing_syllogisms_without_acquiring_unknown_truth_by_syllogizing, la('syllogismos cognoscens, non tamen veritatem ignotam syllogizando acquirens', 'syllogismos cognoscens, non tamen veritatem ignotam syllogizando acquirens', 'syllogismos cognoscens, non tamen veritatem ignotam syllogizando acquirens'), 'such as to know syllogisms without acquiring unknown truth by syllogizing', 'thing knowing syllogisms without acquiring unknown truth by syllogizing').
st_adjective(knowing_the_falsity_of_the_negation_in_knowing_the_truth_of_the_affirmation, la('cognita veritate affirmationis falsitatem negationis cognoscens', 'cognita veritate affirmationis falsitatem negationis cognoscens', 'cognita veritate affirmationis falsitatem negationis cognoscens'), 'such as to know the falsity of the negation in knowing the truth of the affirmation', 'thing knowing the falsity of the negation in knowing the truth of the affirmation').
st_adjective(knowing_things_both_in_the_word_and_in_their_own_nature, la('res et in verbo et in propria natura cognoscens', 'res et in verbo et in propria natura cognoscens', 'res et in verbo et in propria natura cognoscens'), 'such as to know things both in the Word and in their own nature', 'thing knowing things both in the Word and in their own nature').
st_adjective(knowing_things_in_the_word_by_one_intelligible_species, la('res in verbo una specie intelligibili cognoscens', 'res in verbo una specie intelligibili cognoscens', 'res in verbo una specie intelligibili cognoscens'), 'such as to know things in the Word by one intelligible species', 'thing knowing things in the Word by one intelligible species').
st_adjective(knowledge_through_diverse_media_innate_forms_and_the_word, la('per diversa media, formas innatas et verbum, cognitio', 'per diversa media, formas innatas et verbum, cognitio', 'per diversa media, formas innatas et verbum, cognitio'), 'knowledge through diverse media, innate forms and the Word', 'knowledge through diverse media, innate forms and the Word').
st_adjective(moved_in_understanding, la('intelligendo motus', 'intelligendo motus', 'intelligendo motus'), 'moved in understanding', 'thing moved in understanding').
st_adjective(one_and_the_same_knowledge, la('una et eadem cognitio', 'una et eadem cognitio', 'una et eadem cognitio'), 'one and the same knowledge', 'one and the same knowledge').
st_adjective(opposed_as_imperfect_to_perfect, la('sicut imperfectum perfecto oppositae', 'sicut imperfectum perfecto oppositae', 'sicut imperfectum perfecto oppositae'), 'opposed as the imperfect to the perfect', 'things opposed as the imperfect to the perfect').
st_adjective(referring_their_knowledge_of_creatures_to_the_praise_of_god, la('cognitionem creaturarum ad laudem Dei referentes', 'cognitionem creaturarum ad laudem Dei referentes', 'cognitionem creaturarum ad laudem Dei referentes'), 'referring their knowledge of creatures to the praise of God', 'things referring their knowledge of creatures to the praise of God').
st_adjective(seeing_at_once_in_first_principles_all_that_can_be_known_in_them, la('statim in principiis omnia quae in eis cognosci possunt inspiciens', 'statim in principiis omnia quae in eis cognosci possunt inspiciens', 'statim in principiis omnia quae in eis cognosci possunt inspiciens'), 'seeing at once in first principles all that can be known in them', 'thing seeing at once in first principles all that can be known in them').
st_adjective(seeing_at_once_in_the_quiddity_all_that_can_be_said_of_it, la('statim in quidditate omnia quae de ea dici possunt inspiciens', 'statim in quidditate omnia quae de ea dici possunt inspiciens', 'statim in quidditate omnia quae de ea dici possunt inspiciens'), 'seeing at once in the quiddity all that can be said of it', 'thing seeing at once in the quiddity all that can be said of it').
st_adjective(sometimes_in_potency_as_before_learning_to_what_it_naturally_knows, la('quandoque in potentia sicut ante addiscere ad ea quae naturaliter cognoscit', 'quandoque in potentia sicut ante addiscere ad ea quae naturaliter cognoscit', 'quandoque in potentia sicut ante addiscere ad ea quae naturaliter cognoscit'), 'sometimes in potency, as before learning, to what it naturally knows', 'thing sometimes in potency, as before learning, to what it naturally knows').
st_adjective(such_that_one_is_referred_to_the_other, la('ita ut una ad aliam referatur', 'ita ut una ad aliam referatur', 'ita ut una ad aliam referatur'), 'such that one is referred to the other', 'things such that one is referred to the other').
st_adjective(syllogizing_and_knowing_causes_in_effects, la('syllogizans et in effectibus causas cognoscens', 'syllogizans et in effectibus causas cognoscens', 'syllogizans et in effectibus causas cognoscens'), 'such as to syllogize and know causes in effects', 'thing syllogizing and knowing causes in effects').
st_adjective(terminating_one_movement_in_diverse_terms, la('unum motum ad diversos terminos terminans', 'unum motum ad diversos terminos terminans', 'unum motum ad diversos terminos terminans'), 'such as to terminate one movement in diverse terms', 'thing terminating one movement in diverse terms').
st_adjective(understanding_by_composing_and_dividing, la('componendo et dividendo intelligens', 'componendo et dividendo intelligens', 'componendo et dividendo intelligens'), 'such as to understand by composing and dividing', 'thing understanding by composing and dividing').
st_adjective(understanding_by_knowing_what_a_thing_is, la('intelligendo quod quid est intelligens', 'intelligendo quod quid est intelligens', 'intelligendo quod quid est intelligens'), 'such as to understand by knowing what a thing is', 'thing understanding by knowing what a thing is').
st_adjective(understanding_composite_things_simply, la('composita simpliciter intelligens', 'composita simpliciter intelligens', 'composita simpliciter intelligens'), 'such as to understand composite things simply', 'thing understanding composite things simply').
st_adjective(understanding_many_things_at_once, la('simul multa intelligens', 'simul multa intelligens', 'simul multa intelligens'), 'such as to understand many things at once', 'thing understanding many things at once').
st_adjective(understanding_the_composition_and_division_of_enunciations, la('compositionem et divisionem enuntiationum intelligens', 'compositionem et divisionem enuntiationum intelligens', 'compositionem et divisionem enuntiationum intelligens'), 'such as to understand the composition and division of enunciations', 'thing understanding the composition and division of enunciations').
st_adjective(understanding_with_simple_intelligence, la('simplici intelligentia intelligens', 'simplici intelligentia intelligens', 'simplici intelligentia intelligens'), 'such as to understand with simple intelligence', 'thing understanding with simple intelligence').
st_adjective(uttering_affirmative_and_negative_enunciations, la('affirmativas et negativas enuntiationes proferens', 'affirmativas et negativas enuntiationes proferens', 'affirmativas et negativas enuntiationes proferens'), 'such as to utter affirmative and negative enunciations', 'thing uttering affirmative and negative enunciations').
st_sense(sensus(cognitionem_veritatis_ignotae_syllogizando_acquirendo), 'cognitionem veritatis ignotae syllogizando acquirendo', 'by acquiring knowledge of unknown truth by syllogizing').
st_sense(sensus(cum_potentia_non_sit_denudata_ab_actu), 'cum potentia non sit denudata ab actu', 'since its potency is not stripped of act').
st_sense(sensus(de_desiderio_quod_excludit_fastidium), 'de desiderio quod non excludit rem desideratam sed fastidium', 'of a desire that excludes not the thing desired but weariness of it').
st_sense(sensus(de_desiderio_rei_non_habitae), 'de desiderio rei non habitae', 'of desire for a thing not possessed').
st_sense(sensus(de_motu_qui_est_actus_imperfecti), 'de motu qui est actus imperfecti, scilicet existentis in potentia', 'of movement as the act of the imperfect, of what is in potency').
st_sense(sensus(de_motu_qui_est_actus_perfecti), 'de motu qui est actus perfecti, sicut intelligere et sentire', 'of movement as the act of the perfect, as understanding and sensing').
st_sense(sensus(de_multitudine_intellectuum_quorum_unum_attribuitur_alteri), 'de multitudine intellectuum quorum unum attribuitur alteri vel removetur ab altero', 'of a multitude of things understood of which one is attributed to or removed from another').
st_sense(sensus(de_qualibet_multitudine_intellectuum), 'de qualibet multitudine intellectuum', 'of any multitude of things understood').
st_sense(sensus(ex_multis_memoriis_discurrendo), 'ex multis memoriis discurrendo', 'by discursion from many remembrances').
st_sense(sensus(ex_priori_noto_in_cognitionem_posterius_ignoti), 'ex priori noto in cognitionem posterius ignoti deveniendo', 'by coming from something first known to know something later unknown').
st_sense(sensus(multa_ut_distincta), 'multa ut distincta', 'many things as distinct').
st_sense(sensus(multa_ut_unum), 'multa ut unum', 'many things as one').
st_sense(sensus(per_accidens_quantum_ad_supernaturalia), 'per accidens, quantum ad supernaturalia', 'by accident, as to supernatural things').
st_sense(sensus(per_se_circa_quod_quid_est), 'per se, circa quod quid est', 'per se, as to what a thing is').
st_sense(sensus(per_similitudinem_prout_cognoscunt_sensibilia_praesentia), 'per similitudinem, prout cognoscunt sensibilia praesentia', 'by a likeness, as they know sensible things present').
st_sense(sensus(quasi_falsitas_per_se_in_intellectu), 'quasi falsitas per se in intellectu', 'as falsity per se in the intellect').
st_sense(sensus(quod_cognoscunt_componendo_et_dividendo), 'quod cognoscunt componendo et dividendo', 'that they know by composing and dividing').
st_sense(sensus(quod_cognoscunt_compositionem_et_divisionem), 'quod cognoscunt compositionem et divisionem', 'that they know composition and division').
st_sense(sensus(respectu_naturalium_cognoscibilium), 'respectu naturalium cognoscibilium', 'as to natural knowables').
st_sense(sensus(respectu_supernaturalium), 'respectu supernaturalium', 'as to supernatural things').
st_sense(sensus(secundum_quod_non_subduntur_divinae_sapientiae), 'secundum quod non subduntur divinae sapientiae', 'in that they are not subject to the divine wisdom').
st_sense(sensus(secundum_similitudinem_admixtionis_tenebrarum), 'secundum similitudinem admixtionis tenebrarum', 'by likeness to the mingling of darkness').
st_sense(sensus(secundum_similitudinem_principii_et_termini), 'secundum similitudinem principii et termini', 'by likeness to beginning and end').
st_sense(sensus(secundum_unitatem_cognitionis), 'secundum unitatem cognitionis', 'by the unity of the knowledge').
st_sense(sensus(secundum_unitatem_rei_cognitae), 'secundum unitatem rei cognitae', 'by the unity of the thing known').
st_sense(sensus(si_potentia_esset_denudata_ab_actu), 'si potentia esset denudata ab actu', 'if its potency were stripped of act').
st_sense(sensus(simul_in_uno_inspecto_aliud_sicut_in_speculo), 'simul in uno inspecto aliud inspiciendo, sicut imago in speculo', 'by seeing one thing at once in another, as an image in a mirror').
st_sense(sensus(tanquam_syllogismum_cognoscentes), 'tanquam syllogismum cognoscentes', 'as knowing a syllogism').

st_sense(sensus(quantum_ad_rationem_existendi), 'quantum ad rationem existendi', 'as to the ground of existing').
st_sense(sensus(quantum_ad_rationem_cognoscendi), 'quantum ad rationem cognoscendi', 'as to the ground of knowing').
st_sense(sensus(si_esse_in_intelligentia_angelica_non_esset_esse_creaturae), 'si esse rerum in intelligentia angelica non esset esse creaturae', 'if the being of things in the angelic mind were not the being of a creature').
st_sense(sensus(cum_angeli_ipsi_creaturae_sint), 'cum etiam ipsi Angeli creaturae sint', 'since the angels themselves are creatures').
st_sense(sensus(de_imperfecto_quod_perfecto_opponitur), 'de imperfecto quod perfecto opponitur', 'of the imperfect that is opposed to the perfect').
st_sense(sensus(de_imperfecto_quod_perfecto_non_opponitur), 'de imperfecto quod perfecto non opponitur', 'of the imperfect that is not opposed to the perfect').

%   ---------------------------------------------------------------- I q.59

st_name(bonum_et_verum, 'bonum et verum', 'the good and the true').
st_name(intellectus_et_voluntas, 'intellectus et voluntas', 'intellect and will').
st_name(liberum_arbitrium, 'liberum arbitrium', 'free choice').
st_name(voluntas_angeli, 'voluntas Angeli', 'the will of an angel').
st_adjective(an_inclination_of_the_angel_to_its_good, la('inclinatio Angeli in suum bonum', 'inclinatio Angeli in suum bonum', 'inclinatio Angeli in suum bonum'), 'an inclination of the angel to its good', 'inclination of the angel to its good').
st_adjective(differing_really, la('realiter differentes', 'realiter differentes', 'realiter differentes'), 'differing really', 'things differing really').
st_adjective(diversified_by_the_formal_ratio_of_their_objects, la('secundum formalem rationem obiectorum diversificatae', 'secundum formalem rationem obiectorum diversificatae', 'secundum formalem rationem obiectorum diversificatae'), 'diversified by the formal ratio of their objects', 'things diversified by the formal ratio of their objects').
st_adjective(extending_to_a_good_outside_the_essence_of_the_willer, la('in bonum extra essentiam volentis se extendens', 'in bonum extra essentiam volentis se extendens', 'in bonum extra essentiam volentis se extendens'), 'extending to a good outside the essence of the one willing', 'thing extending to a good outside the essence of the one willing').
st_adjective(extending_to_the_exterior_thing_by_tending_to_it, la('in rem exteriorem tendendo se extendens', 'in rem exteriorem tendendo se extendens', 'in rem exteriorem tendendo se extendens'), 'extending to the exterior thing by tending to it', 'thing extending to the exterior thing by tending to it').
st_adjective(having_a_will_undetermined_to_what_is_below_it_without_imperfection, la('voluntatem respectu eorum quae infra ipsum sunt non determinatam sine imperfectione habens', 'voluntatem respectu eorum quae infra ipsum sunt non determinatam sine imperfectione habens', 'voluntatem respectu eorum quae infra ipsum sunt non determinatam sine imperfectione habens'), 'without imperfection in having a will undetermined to what is below it', 'thing without imperfection in having a will undetermined to what is below it').
st_adjective(having_an_intellect_related_indifferently_to_either_in_natural_intelligibles, la('intellectum ad utrumlibet se habentem in naturalibus intelligibilibus habens', 'intellectum ad utrumlibet se habentem in naturalibus intelligibilibus habens', 'intellectum ad utrumlibet se habentem in naturalibus intelligibilibus habens'), 'having an intellect related indifferently to either in natural intelligibles', 'thing having an intellect related indifferently to either in natural intelligibles').
st_adjective(having_an_irascible_and_a_concupiscible, la('irascibilem et concupiscibilem habens', 'irascibilem et concupiscibilem habens', 'irascibilem et concupiscibilem habens'), 'having an irascible and a concupiscible appetite', 'thing having an irascible and a concupiscible appetite').
st_adjective(having_appetite, la('appetitum habens', 'appetitum habens', 'appetitum habens'), 'having appetite', 'thing having appetite').
st_adjective(having_charity_temperance_hope_and_fortitude, la('caritatem, temperantiam, spem et fortitudinem habens', 'caritatem, temperantiam, spem et fortitudinem habens', 'caritatem, temperantiam, spem et fortitudinem habens'), 'having charity, temperance, hope and fortitude', 'thing having charity, temperance, hope and fortitude').
st_adjective(having_free_choice_more_excellently_than_men, la('liberum arbitrium excellentius quam homines habens', 'liberum arbitrium excellentius quam homines habens', 'liberum arbitrium excellentius quam homines habens'), 'having free choice more excellently than men', 'thing having free choice more excellently than men').
st_adjective(having_fury_and_concupiscence, la('furorem et concupiscentiam habens', 'furorem et concupiscentiam habens', 'furorem et concupiscentiam habens'), 'having fury and concupiscence', 'thing having fury and concupiscence').
st_adjective(having_fury_and_concupiscence_only_metaphorically, la('furorem et concupiscentiam metaphorice tantum habens', 'furorem et concupiscentiam metaphorice tantum habens', 'furorem et concupiscentiam metaphorice tantum habens'), 'having fury and concupiscence only metaphorically', 'thing having fury and concupiscence only metaphorically').
st_adjective(having_love_joy_anger_hope_and_fear, la('amorem, gaudium, iram, spem et timorem habens', 'amorem, gaudium, iram, spem et timorem habens', 'amorem, gaudium, iram, spem et timorem habens'), 'having love, joy, anger, hope and fear', 'thing having love, joy, anger, hope and fear').
st_adjective(having_only_an_intellectual_appetite, la('non nisi appetitum intellectivum habens', 'non nisi appetitum intellectivum habens', 'non nisi appetitum intellectivum habens'), 'having only an intellectual appetite', 'thing having only an intellectual appetite').
st_adjective(having_reason, la('rationem habens', 'rationem habens', 'rationem habens'), 'having reason', 'thing having reason').
st_adjective(having_some_imperfection, la('aliquam imperfectionem habens', 'aliquam imperfectionem habens', 'aliquam imperfectionem habens'), 'having some imperfection', 'thing having some imperfection').
st_adjective(having_the_image_of_god_in_its_mind, la('imaginem Dei in mente habens', 'imaginem Dei in mente habens', 'imaginem Dei in mente habens'), 'having the image of God in its mind', 'thing having the image of God in its mind').
st_adjective(in_the_higher_angels_more_nobly_than_in_the_lower, la('nobiliori modo in superioribus Angelis quam in inferioribus', 'nobiliori modo in superioribus Angelis quam in inferioribus', 'nobiliori modo in superioribus Angelis quam in inferioribus'), 'in the higher angels in a nobler way than in the lower', 'thing in the higher angels in a nobler way than in the lower').
st_adjective(inquiring_by_counsel, la('consilio inquirens', 'consilio inquirens', 'consilio inquirens'), 'such as to inquire by counsel', 'thing inquiring by counsel').
st_adjective(knowing_the_universal_ratio_of_good, la('universalem rationem boni cognoscens', 'universalem rationem boni cognoscens', 'universalem rationem boni cognoscens'), 'such as to know the universal ratio of good', 'thing knowing the universal ratio of good').
st_adjective(movable, la('mobilis', 'mobilis', 'mobilis'), 'movable', 'thing movable').
st_adjective(natural_to_the_angels, la('Angelis naturale', 'Angelis naturale', 'Angelis naturale'), 'natural to the angels', 'thing natural to the angels').
st_adjective(of_goods_only, la('bonorum tantum', 'bonorum tantum', 'bonorum tantum'), 'of good things only', 'thing of good things only').
st_adjective(related_as_common_and_proper, la('sicut commune et proprium se habentes', 'sicut commune et proprium se habentes', 'sicut commune et proprium se habentes'), 'related as common and proper', 'things related as common and proper').
st_adjective(the_same_as_the_angel_s_intellect, la('idem quod intellectus Angeli', 'idem quod intellectus Angeli', 'idem quod intellectus Angeli'), 'the same as the angel\'s intellect', 'thing the same as the angel\'s intellect').
st_adjective(the_same_as_the_angel_s_nature, la('idem quod natura Angeli', 'idem quod natura Angeli', 'idem quod natura Angeli'), 'the same as the angel\'s nature', 'thing the same as the angel\'s nature').
st_sense(sensus(de_electione_per_subitam_acceptionem_veritatis), 'de electione per subitam acceptionem veritatis', 'of choice by the sudden acceptance of truth').
st_sense(sensus(de_electione_secundum_quod_est_hominis), 'de electione secundum quod est hominis', 'of choice as it is in man').
st_sense(sensus(de_furore_et_concupiscentia_metaphorice_dictis), 'de furore et concupiscentia metaphorice dictis', 'of fury and concupiscence said metaphorically').
st_sense(sensus(de_furore_et_concupiscentia_proprie_dictis), 'de furore et concupiscentia proprie dictis', 'of fury and concupiscence properly so called').
st_sense(sensus(de_inclinatione_in_aliquid_exterius), 'de inclinatione in aliquid exterius', 'of the inclination to something outside').
st_sense(sensus(de_inclinatione_in_esse_suum), 'de inclinatione in esse suum', 'of the inclination to its own being').
st_sense(sensus(de_ratione_ut_discurrit_ab_intellectu_distincta), 'de ratione ut discurrit, ab intellectu distincta', 'of reason as discursive, distinct from intellect').
st_sense(sensus(de_ratione_ut_est_universalium_contra_sensum), 'de ratione ut est universalium, contra sensum qui est particularium', 'of reason as it is of universals, against sense which is of particulars').
st_sense(sensus(quantum_ad_nomen_sumptum_ab_appetendo_quae_non_habentur), 'quantum ad nomen, sumptum ab appetendo ea quae non habentur', 'as to the name, taken from desiring what is not had').
st_sense(sensus(quantum_ad_omnia_ad_quae_appetitiva_pars_se_extendit), 'quantum ad omnia ad quae appetitiva pars se extendit', 'as to all that the appetitive part extends to').
st_sense(sensus(secundum_nobilitatem_modi_sicut_iudicium_intellectus), 'secundum nobilitatem modi, sicut iudicium intellectus', 'as to the nobility of its mode, as the judgment of the intellect').
st_sense(sensus(secundum_quod_libertas_est_remotio_coactionis), 'secundum quod in libertate consideratur remotio coactionis', 'as liberty is considered as the removal of coercion').
st_sense(sensus(secundum_quod_nominant_simplicem_voluntatis_actum), 'secundum quod nominant simplicem voluntatis actum', 'as they name a simple act of the will').
st_sense(sensus(secundum_quod_sunt_passiones), 'secundum quod sunt passiones', 'as they are passions').

%   ---------------------------------------------------------------- I q.60

st_name(praeceptum_de_diligendo_deum_supra_seipsum, 'praeceptum de diligendo Deum supra seipsum', 'the precept of loving God above oneself').
st_noun(love_of_an_angel, 'dilectio Angeli', f, 'love of an angel', a).
st_noun(a_moral_precept_of_the_law, 'praeceptum morale legis', n, 'moral precept of the law', a).
st_adjective(acted_upon_rather_than_acting, la('magis actus quam agens', 'magis actus quam agens', 'magis actus quam agens'), 'acted upon rather than acting', 'thing acted upon rather than acting').
st_adjective(agreeing_in_nature_with_another_angel, la('cum alio Angelo in natura conveniens', 'cum alio Angelo in natura conveniens', 'cum alio Angelo in natura conveniens'), 'agreeing in nature with another angel', 'thing agreeing in nature with another angel').
st_adjective(belonging_by_nature_to_god_the_universal_good, la('naturaliter Dei, qui est bonum universale, existens', 'naturaliter Dei, qui est bonum universale, existens', 'naturaliter Dei, qui est bonum universale, existens'), 'belonging by nature to God, the universal good', 'thing belonging by nature to God, the universal good').
st_adjective(desiring_some_good_for_itself_by_choice, la('aliquod bonum sibi per electionem desiderans', 'aliquod bonum sibi per electionem desiderans', 'aliquod bonum sibi per electionem desiderans'), 'desiring some good for itself by choice', 'thing desiring some good for itself by choice').
st_adjective(having_a_nature_reflected_upon_itself, la('naturam in seipsam reflexam habens', 'naturam in seipsam reflexam habens', 'naturam in seipsam reflexam habens'), 'having a nature reflected upon itself', 'thing having a nature reflected upon itself').
st_adjective(having_a_perfect_will_tending_to_the_end_and_to_what_is_for_the_end, la('voluntatem perfectam in finem et in ea quae sunt ad finem tendentem habens', 'voluntatem perfectam in finem et in ea quae sunt ad finem tendentem habens', 'voluntatem perfectam in finem et in ea quae sunt ad finem tendentem habens'), 'having a perfect will tending to the end and to what is for the end', 'thing having a perfect will tending to the end and to what is for the end').
st_adjective(having_an_intellectual_nature, la('naturam intellectualem habens', 'naturam intellectualem habens', 'naturam intellectualem habens'), 'having an intellectual nature', 'thing having an intellectual nature').
st_adjective(having_charity_by_nature, la('caritatem naturaliter habens', 'caritatem naturaliter habens', 'caritatem naturaliter habens'), 'having charity by nature', 'thing having charity by nature').
st_adjective(having_elective_love, la('dilectionem electivam habens', 'dilectionem electivam habens', 'dilectionem electivam habens'), 'having elective love', 'thing having elective love').
st_adjective(having_elective_love_though_knowing_only_naturally, la('dilectionem electivam habens, quamvis naturaliter tantum cognoscat', 'dilectionem electivam habens, quamvis naturaliter tantum cognoscat', 'dilectionem electivam habens, quamvis naturaliter tantum cognoscat'), 'having elective love, though it knows only naturally', 'thing having elective love, though it knows only naturally').
st_adjective(having_intellectual_love, la('amorem intellectualem habens', 'amorem intellectualem habens', 'amorem intellectualem habens'), 'having intellectual love', 'thing having intellectual love').
st_adjective(having_natural_knowledge, la('cognitionem naturalem habens', 'cognitionem naturalem habens', 'cognitionem naturalem habens'), 'having natural knowledge', 'thing having natural knowledge').
st_adjective(having_natural_love, la('dilectionem naturalem habens', 'dilectionem naturalem habens', 'dilectionem naturalem habens'), 'having natural love', 'thing having natural love').
st_adjective(having_natural_love_towards_the_other_angels, la('dilectionem naturalem ad alios Angelos habentes', 'dilectionem naturalem ad alios Angelos habentes', 'dilectionem naturalem ad alios Angelos habentes'), 'having natural love towards the other angels', 'things having natural love towards the other angels').
st_adjective(having_only_natural_knowledge_besides_infused, la('praeter infusam non nisi cognitionem naturalem habens', 'praeter infusam non nisi cognitionem naturalem habens', 'praeter infusam non nisi cognitionem naturalem habens'), 'having only natural knowledge, besides infused knowledge', 'thing having only natural knowledge, besides infused knowledge').
st_adjective(having_rational_love, la('amorem rationalem habens', 'amorem rationalem habens', 'amorem rationalem habens'), 'having rational love', 'thing having rational love').
st_adjective(knowing_another_angel_as_itself, la('alium Angelum sicut seipsum cognoscens', 'alium Angelum sicut seipsum cognoscens', 'alium Angelum sicut seipsum cognoscens'), 'knowing another angel as itself', 'thing knowing another angel as itself').
st_adjective(loving_another_angel_naturally_as_itself, la('alium Angelum naturaliter sicut seipsum diligens', 'alium Angelum naturaliter sicut seipsum diligens', 'alium Angelum naturaliter sicut seipsum diligens'), 'loving another angel naturally as itself', 'thing loving another angel naturally as itself').
st_adjective(loving_another_with_a_love_derived_from_its_self_love, la('alium dilectione a dilectione sui derivata diligens', 'alium dilectione a dilectione sui derivata diligens', 'alium dilectione a dilectione sui derivata diligens'), 'loving another with a love derived from its love of itself', 'thing loving another with a love derived from its love of itself').
st_adjective(loving_another_with_friendship, la('alterum amicabiliter diligens', 'alterum amicabiliter diligens', 'alterum amicabiliter diligens'), 'loving another with friendship', 'thing loving another with friendship').
st_adjective(loving_god_as_the_universal_good_with_natural_love, la('Deum ut universale bonum naturali dilectione diligens', 'Deum ut universale bonum naturali dilectione diligens', 'Deum ut universale bonum naturali dilectione diligens'), 'loving God as the universal good with natural love', 'thing loving God as the universal good with natural love').
st_adjective(loving_god_more_than_itself_with_natural_love, la('Deum plus quam seipsum naturali dilectione diligens', 'Deum plus quam seipsum naturali dilectione diligens', 'Deum plus quam seipsum naturali dilectione diligens'), 'loving God more than itself with natural love', 'thing loving God more than itself with natural love').
st_adjective(loving_god_more_than_themselves, la('Deum plus quam seipsos diligentes', 'Deum plus quam seipsos diligentes', 'Deum plus quam seipsos diligentes'), 'loving God more than themselves', 'things loving God more than themselves').
st_adjective(loving_god_naturally_inasmuch_as_he_is_good_to_it, la('Deum naturaliter inquantum est ei bonus diligens', 'Deum naturaliter inquantum est ei bonus diligens', 'Deum naturaliter inquantum est ei bonus diligens'), 'loving God naturally inasmuch as He is good to it', 'thing loving God naturally inasmuch as He is good to it').
st_adjective(loving_it_as_an_end_with_a_love_that_cannot_be_removed, la('ipsum tanquam finem dilectione quae removeri non potest diligens', 'ipsum tanquam finem dilectione quae removeri non potest diligens', 'ipsum tanquam finem dilectione quae removeri non potest diligens'), 'loving it as an end with a love that cannot be removed', 'thing loving it as an end with a love that cannot be removed').
st_adjective(loving_its_like, la('sibi simile diligens', 'sibi simile diligens', 'sibi simile diligens'), 'loving its like', 'thing loving its like').
st_adjective(loving_itself, la('seipsum diligens', 'seipsum diligens', 'seipsum diligens'), 'loving itself', 'thing loving itself').
st_adjective(loving_itself_with_elective_love, la('seipsum dilectione electiva diligens', 'seipsum dilectione electiva diligens', 'seipsum dilectione electiva diligens'), 'loving itself with elective love', 'thing loving itself with elective love').
st_adjective(loving_itself_with_natural_and_elective_love_in_different_respects, la('seipsum dilectione naturali et electiva secundum diversa diligens', 'seipsum dilectione naturali et electiva secundum diversa diligens', 'seipsum dilectione naturali et electiva secundum diversa diligens'), 'loving itself with natural and elective love in different respects', 'thing loving itself with natural and elective love in different respects').
st_adjective(loving_itself_with_natural_love, la('seipsum dilectione naturali diligens', 'seipsum dilectione naturali diligens', 'seipsum dilectione naturali diligens'), 'loving itself with natural love', 'thing loving itself with natural love').
st_adjective(meriting_or_demeriting_by_its_love, la('sua dilectione merens vel demerens', 'sua dilectione merens vel demerens', 'sua dilectione merens vel demerens'), 'meriting or demeriting by its love', 'thing meriting or demeriting by its love').
st_adjective(more_one_by_nature_with_god_than_with_itself, la('magis unum per naturam cum Deo quam secum', 'magis unum per naturam cum Deo quam secum', 'magis unum per naturam cum Deo quam secum'), 'more one by nature with God than with itself', 'thing more one by nature with God than with itself').
st_adjective(naturally_desiring_its_own_good_and_perfection, la('suum bonum et suam perfectionem naturaliter appetens', 'suum bonum et suam perfectionem naturaliter appetens', 'suum bonum et suam perfectionem naturaliter appetens'), 'naturally desiring its own good and perfection', 'thing naturally desiring its own good and perfection').
st_adjective(of_the_law_of_nature, la('de lege naturae', 'de lege naturae', 'de lege naturae'), 'of the law of nature', 'thing of the law of nature').
st_adjective(pertaining_to_charity_or_to_iniquity, la('ad caritatem vel ad iniquitatem pertinens', 'ad caritatem vel ad iniquitatem pertinens', 'ad caritatem vel ad iniquitatem pertinens'), 'pertaining to charity or to iniquity', 'thing pertaining to charity or to iniquity').
st_adjective(tending_into_another, la('in alterum tendens', 'in alterum tendens', 'in alterum tendens'), 'tending to something else', 'thing tending to something else').
st_adjective(uniting_diverse_things_into_one, la('diversa in unum uniens', 'diversa in unum uniens', 'diversa in unum uniens'), 'uniting diverse things into one', 'thing uniting diverse things into one').
st_adjective(natural, la(naturalis, naturalis, naturale), natural, 'thing natural').
st_sense(sensus(cum_sicut_designet_similitudinem), 'cum ly sicut designet similitudinem', 'since "as" designates likeness').
st_sense(sensus(de_amore_ad_alia_qui_a_se_derivatur), 'de amore ad alia, qui a se derivatur', 'of the love of others, which is derived from the love of self').
st_sense(sensus(de_amore_ad_seipsum_qui_magis_unus_est), 'de amore ad seipsum, qui magis unus est', 'of the love of self, which is more one').
st_sense(sensus(de_amore_naturali_in_natura_intellectuali), 'de amore naturali ut est in natura intellectuali', 'of natural love as it is in an intellectual nature').
st_sense(sensus(de_amore_qui_est_solum_naturalis), 'de amore qui est solum naturalis, naturae quae non addit sensum aut intellectum', 'of the love that is natural only, of a nature that adds no sense or intellect').
st_sense(sensus(ex_parte_cogniti_et_dilecti), 'ex parte cogniti et dilecti', 'on the part of the one known and loved').
st_sense(sensus(ex_parte_diligentis_et_cognoscentis), 'ex parte diligentis et cognoscentis', 'on the part of the one loving and knowing').
st_sense(sensus(in_his_quae_ex_aequo_dividuntur), 'in his quae ex aequo dividuntur', 'in things equally divided').
st_sense(sensus(in_his_quorum_unum_est_tota_ratio_existendi_alteri), 'in his quorum unum est tota ratio existendi et bonitatis alteri', 'in things of which one is the whole ground of the other\'s existing and goodness').
st_sense(sensus(inquantum_deus_est_bonum_commune_omnium), 'inquantum Deus est bonum commune omnium', 'inasmuch as God is the common good of all').
st_sense(sensus(inquantum_inclinatio_naturalis_est_eis_indita_ab_auctore_naturae), 'inquantum inclinatio naturalis est eis indita ab auctore naturae', 'inasmuch as their natural inclination is given them by the author of nature').
st_sense(sensus(quantum_ad_commune_et_bonum_universale), 'quantum ad commune et ad bonum universale', 'as to the common and the universal good').
st_sense(sensus(quantum_ad_effectus_particulares_voluntati_contrarios), 'quantum ad effectus particulares qui voluntati contrariantur', 'as to particular effects contrary to the will').
st_sense(sensus(quantum_ad_id_quod_est_ei_singulare), 'quantum ad id quod est ei singulare tantum', 'as to what is singular to it only').
st_sense(sensus(secundum_diversa), 'secundum diversa', 'in different respects').
st_sense(sensus(secundum_quod_deus_est_bonum_beatificans), 'secundum quod Deus est bonum beatificans supernaturali beatitudine', 'as God is the good that beatifies with supernatural beatitude').
st_sense(sensus(secundum_quod_deus_est_universale_bonum), 'secundum quod Deus est universale bonum, a quo dependet omne bonum naturale', 'as God is the universal good on which all natural good depends').
st_sense(sensus(si_inquantum_dicat_finem), 'si ly inquantum dicat finem', 'if "inasmuch as" names the end').
st_sense(sensus(si_inquantum_dicat_rationem_amoris_ex_parte_amantis), 'si ly inquantum dicat rationem amoris ex parte amantis', 'if "inasmuch as" names the ground of love on the part of the lover').
st_sense(sensus(si_sicut_designet_aequalitatem), 'si ly sicut designet aequalitatem', 'if "as" designates equality').
st_sense(sensus(sic_quod_non_agant), 'sic quod non agant', 'so as not to act').
st_sense(sensus(tanquam_bonum_quod_quis_vult_sibi_et_per_consequens_alii), 'tanquam bonum quod quis vult sibi, et per consequens alii', 'as the good one wills to oneself, and so to another').
st_sense(sensus(tanquam_cui_aliquis_velit_bonum), 'tanquam cui aliquis velit bonum', 'as that to which one wills good').

%   ---------------------------------------------------------------- I q.61

st_name(angelus_peccans, 'Angelus peccans', 'the angel who sinned').
st_adjective(a_part_of_the_one_universe_with_the_corporeal_creature, la('pars unius universi cum creatura corporea', 'pars unius universi cum creatura corporea', 'pars unius universi cum creatura corporea'), 'a part of the one universe with the corporeal creature', 'part of the one universe with the corporeal creature').
st_adjective(capable_of_truth_by_its_intellect, la('per intellectum capax veritatis', 'per intellectum capax veritatis', 'per intellectum capax veritatis'), 'capable of truth by its intellect', 'thing capable of truth by its intellect').
st_adjective(created_before_the_corporeal_world, la('ante mundum corporeum creatus', 'ante mundum corporeum creatus', 'ante mundum corporeum creatus'), 'created before the corporeal world', 'thing created before the corporeal world').
st_adjective(created_in_a_corporeal_place, la('in loco corporeo creatus', 'in loco corporeo creatus', 'in loco corporeo creatus'), 'created in a corporeal place', 'thing created in a corporeal place').
st_adjective(created_in_the_highest_body, la('in supremo corpore, idest caelo Empyreo, creatus', 'in supremo corpore, idest caelo Empyreo, creatus', 'in supremo corpore, idest caelo Empyreo, creatus'), 'created in the highest body, the empyrean heaven', 'thing created in the highest body, the empyrean heaven').
st_adjective(created_in_the_upper_air, la('in superiori parte aeris creatus', 'in superiori parte aeris creatus', 'in superiori parte aeris creatus'), 'created in the upper air', 'thing created in the upper air').
st_adjective(depending_on_a_body_in_its_being_or_becoming, la('a corpore secundum esse vel fieri dependens', 'a corpore secundum esse vel fieri dependens', 'a corpore secundum esse vel fieri dependens'), 'depending on a body in its being or its becoming', 'thing depending on a body in its being or its becoming').
st_adjective(differing_from_corporeal_nature_more_than_one_corporeal_nature_from_another, la('plus a natura corporali distans quam una natura corporalis ab alia', 'plus a natura corporali distans quam una natura corporalis ab alia', 'plus a natura corporali distans quam una natura corporalis ab alia'), 'more distant from corporeal nature than one corporeal nature from another', 'thing more distant from corporeal nature than one corporeal nature from another').
st_adjective(having_a_cause_producing_its_whole_substance, la('causam producentem totam substantiam habens', 'causam producentem totam substantiam habens', 'causam producentem totam substantiam habens'), 'having a cause producing its whole substance', 'thing having a cause producing its whole substance').
st_adjective(having_no_cause_of_its_being_and_unity, la('nullam causam sui esse et unitatis habens', 'nullam causam sui esse et unitatis habens', 'nullam causam sui esse et unitatis habens'), 'having no cause of its being and unity', 'thing having no cause of its being and unity').
st_adjective(made_by_an_agent, la('ab aliquo agente factus', 'ab aliquo agente factus', 'ab aliquo agente factus'), 'made by some agent', 'thing made by some agent').
st_adjective(made_from_nothing_after_nothing_had_been, la('ex nihilo factus, postquam nihil fuerat', 'ex nihilo factus, postquam nihil fuerat', 'ex nihilo factus, postquam nihil fuerat'), 'made from nothing, after nothing had been', 'thing made from nothing, after nothing had been').
st_adjective(made_in_a_corporeal_place_to_show_its_order_to_corporeal_nature, la('in loco corporeo factus ad ostendendum ordinem ad naturam corpoream', 'in loco corporeo factus ad ostendendum ordinem ad naturam corpoream', 'in loco corporeo factus ad ostendendum ordinem ad naturam corpoream'), 'made in a corporeal place to show its order to corporeal nature', 'thing made in a corporeal place to show its order to corporeal nature').
st_adjective(mentioned_in_the_account_of_creation_in_genesis, la('in Genesis I inter creata memoratus', 'in Genesis I inter creata memoratus', 'in Genesis I inter creata memoratus'), 'mentioned in the account of creation in Genesis 1', 'thing mentioned in the account of creation in Genesis 1').
st_adjective(midway_between_the_divine_and_the_corporeal_nature, la('medius inter naturam divinam et naturam corpoream', 'medius inter naturam divinam et naturam corpoream', 'medius inter naturam divinam et naturam corpoream'), 'midway between the divine and the corporeal nature', 'thing midway between the divine and the corporeal nature').
st_adjective(presiding_over_the_whole_corporeal_creature, la('toti creaturae corporali praesidens', 'toti creaturae corporali praesidens', 'toti creaturae corporali praesidens'), 'presiding over the whole corporeal creature', 'thing presiding over the whole corporeal creature').
st_adjective(produced_by_god_through_his_being, la('a Deo per suum esse productus', 'a Deo per suum esse productus', 'a Deo per suum esse productus'), 'produced by God through His being', 'thing produced by God through His being').
st_adjective(receiving_its_form_from_the_agent, la('formam ab agente accipiens', 'formam ab agente accipiens', 'formam ab agente accipiens'), 'receiving its form from the agent', 'thing receiving its form from the agent').
st_adjective(sometimes_being_and_sometimes_not, la('quandoque ens et quandoque non ens', 'quandoque ens et quandoque non ens', 'quandoque ens et quandoque non ens'), 'such as sometimes to be and sometimes not to be', 'thing that sometimes is and sometimes is not').
st_adjective(subject_to_time, la('tempori subiectus', 'tempori subiectus', 'tempori subiectus'), 'subject to time', 'thing subject to time').
st_adjective(under_the_time_that_numbers_the_succession_of_its_being_after_non_being, la('sub tempore quod est numerus successionis esse eius post non esse', 'sub tempore quod est numerus successionis esse eius post non esse', 'sub tempore quod est numerus successionis esse eius post non esse'), 'under the time that numbers the succession of its being after non-being', 'thing under the time that numbers the succession of its being after non-being').
st_adjective(willing_to_ascend_into_a_higher_heaven, la('in superius caelum ascendere volens', 'in superius caelum ascendere volens', 'in superius caelum ascendere volens'), 'willing to ascend into a higher heaven', 'thing willing to ascend into a higher heaven').
st_sense(sensus(ad_ostendendum_ordinem_eorum_ad_naturam_corpoream), 'ad ostendendum ordinem eorum ad naturam corpoream', 'to show their order to corporeal nature').
st_sense(sensus(cum_deus_non_sit_pars_universi_sed_supra_totum), 'cum Deus non sit pars universi, sed supra totum universum', 'since God is not a part of the universe, but above it').
st_sense(sensus(cum_esse_dei_sit_eius_velle_non_necessario_se_habens_ad_creaturas), 'cum esse Dei sit eius velle, quod non de necessitate se habet ad productionem creaturarum', 'since God\'s being is His willing, which is not of necessity related to producing creatures').
st_sense(sensus(de_agente_per_transmutationem_materiae), 'de agente per transmutationem materiae', 'of an agent acting by transmutation of matter').
st_sense(sensus(de_angelis_qui_peccaverunt_de_inferioribus_ordinibus), 'de Angelis qui peccaverunt, qui fuerunt de inferioribus ordinibus', 'of the angels who sinned, who were of the lower orders').
st_sense(sensus(de_caelo_aliquo_corporeo), 'de caelo aliquo corporeo', 'of some corporeal heaven').
st_sense(sensus(de_caelo_sanctae_trinitatis), 'de caelo sanctae Trinitatis', 'of the heaven of the Holy Trinity').
st_sense(sensus(de_causa_formali_aut_agente_per_transmutationem_materiae), 'de causa formali, aut agente per transmutationem materiae', 'of a formal cause, or an agent by transmutation of matter').
st_sense(sensus(de_causa_producente_totam_substantiam), 'de causa producente totam substantiam', 'of a cause producing the whole substance').
st_sense(sensus(de_omnibus_angelis), 'de omnibus Angelis', 'of all the angels').
st_sense(sensus(de_tempore_quod_est_numerus_motus_caeli), 'de tempore quod est numerus motus caeli', 'of the time that numbers the movement of the heavens').
st_sense(sensus(de_tempore_quod_est_numerus_successionis_esse_eius_post_non_esse), 'de tempore quod est numerus successionis esse eius post non esse', 'of the time that numbers the succession of its being after non-being').
st_sense(sensus(quantum_ad_expressam_mentionem), 'quantum ad expressam mentionem', 'as to express mention').
st_sense(sensus(quantum_ad_significationem_nomine_caeli_aut_lucis), 'quantum ad significationem nomine caeli aut lucis', 'as to their being signified by the name of heaven or of light').
st_sense(sensus(quasi_dependentes_a_corpore_secundum_esse_vel_fieri), 'quasi dependentes a corpore secundum esse vel fieri', 'as depending on a body in being or becoming').
st_sense(sensus(secundum_sententiam_doctorum_graecorum), 'secundum sententiam doctorum Graecorum', 'according to the opinion of the Greek doctors').
st_sense(sensus(secundum_sententiam_probabiliorem), 'secundum sententiam probabiliorem', 'according to the more probable opinion').
st_sense(sensus(si_deus_esset_pars_universi_sicut_angelus), 'si Deus esset pars universi, sicut Angelus', 'if God were a part of the universe, as the angel is').
st_sense(sensus(si_produceret_per_esse_ex_necessitate_naturae), 'si per esse suum ex necessitate naturae produceret', 'if He produced through His being by necessity of nature').

%   ---------------------------------------------------------------- I q.62

st_name(anima_separata_habens_meritum, 'anima a corpore separata habens meritum', 'the separated soul that has merit').
st_noun(a_wayfarer, 'viator', m, 'wayfarer', a).
st_noun(a_creature_whose_last_beatitude_is_above_its_nature, 'creatura cuius ultima beatitudo est supra naturam', f, 'creature whose last beatitude is above its nature', a).
st_adjective(able_to_advance_in_beatitude, la('in beatitudine proficere potens', 'in beatitudine proficere potens', 'in beatitudine proficere potens'), 'able to advance in beatitude', 'thing able to advance in beatitude').
st_adjective(able_to_merit, la('mereri potens', 'mereri potens', 'mereri potens'), 'able to merit', 'thing able to merit').
st_adjective(able_while_having_grace_not_to_use_it_and_to_sin, la('habens gratiam ea non uti et peccare potens', 'habens gratiam ea non uti et peccare potens', 'habens gratiam ea non uti et peccare potens'), 'able while having grace not to use it and to sin', 'thing able while having grace not to use it and to sin').
st_adjective(always_in_the_act_of_the_knowledge_and_love_of_glory, la('semper in actu cognitionis et dilectionis beatae', 'semper in actu cognitionis et dilectionis beatae', 'semper in actu cognitionis et dilectionis beatae'), 'always in the act of the knowledge and love of glory', 'thing always in the act of the knowledge and love of glory').
st_adjective(apt_by_nature_to_attain_its_last_perfection_at_once, la('secundum naturam statim ultimam perfectionem adipisci natus', 'secundum naturam statim ultimam perfectionem adipisci natus', 'secundum naturam statim ultimam perfectionem adipisci natus'), 'apt by nature to attain its last perfection at once', 'thing apt by nature to attain its last perfection at once').
st_adjective(blessed_at_once_after_one_act_of_charity, la('statim post unum actum caritate informatum beatus', 'statim post unum actum caritate informatum beatus', 'statim post unum actum caritate informatum beatus'), 'blessed at once after one act of charity', 'thing blessed at once after one act of charity').
st_adjective(blessed_in_the_first_instant_of_its_creation, la('in primo instanti suae creationis beatus', 'in primo instanti suae creationis beatus', 'in primo instanti suae creationis beatus'), 'blessed in the first instant of its creation', 'thing blessed in the first instant of its creation').
st_adjective(confirmed_in_good_from_its_creation, la('statim ut creatus est in bono confirmatus', 'statim ut creatus est in bono confirmatus', 'statim ut creatus est in bono confirmatus'), 'confirmed in good from its creation', 'thing confirmed in good from its creation').
st_adjective(created_blessed_with_the_beatitude_its_nature_can_reach, la('beatus creatus quantum ad beatitudinem quam virtute suae naturae assequi potest', 'beatus creatus quantum ad beatitudinem quam virtute suae naturae assequi potest', 'beatus creatus quantum ad beatitudinem quam virtute suae naturae assequi potest'), 'created blessed with the beatitude its nature can reach', 'thing created blessed with the beatitude its nature can reach').
st_adjective(created_formed_and_perfect_from_the_beginning, la('statim in principio formatus et perfectus creatus', 'statim in principio formatus et perfectus creatus', 'statim in principio formatus et perfectus creatus'), 'created formed and perfect from the beginning', 'thing created formed and perfect from the beginning').
st_adjective(created_formless_and_afterwards_formed, la('primo informiter creatus et postmodum formatus', 'primo informiter creatus et postmodum formatus', 'primo informiter creatus et postmodum formatus'), 'created formless and afterwards formed', 'thing created formless and afterwards formed').
st_adjective(created_in_sanctifying_grace, la('in gratia gratum faciente creatus', 'in gratia gratum faciente creatus', 'in gratia gratum faciente creatus'), 'created in sanctifying grace', 'thing created in sanctifying grace').
st_adjective(created_in_the_last_beatitude, la('in ultima beatitudine creatus', 'in ultima beatitudine creatus', 'in ultima beatitudine creatus'), 'created in the last beatitude', 'thing created in the last beatitude').
st_adjective(differing_from_the_other_angels_in_species_not_in_number_only, la('ab aliis Angelis specie, non solo numero, differens', 'ab aliis Angelis specie, non solo numero, differens', 'ab aliis Angelis specie, non solo numero, differens'), 'differing from the other angels in species not in number only', 'thing differing from the other angels in species not in number only').
st_adjective(finding_it_difficult_to_turn_to_god, la('cui difficile est converti ad Deum', 'cui difficile est converti ad Deum', 'cui difficile est converti ad Deum'), 'such as to find it difficult to turn to God', 'thing finding it difficult to turn to God').
st_adjective(having_a_beatitude_added_to_its_nature, la('beatitudinem naturae additam habens', 'beatitudinem naturae additam habens', 'beatitudinem naturae additam habens'), 'having a beatitude added to its nature', 'thing having a beatitude added to its nature').
st_adjective(having_a_created_nature_that_can_fail, la('naturam creatam quae deficere potest habens', 'naturam creatam quae deficere potest habens', 'naturam creatam quae deficere potest habens'), 'having a created nature that can fail', 'thing having a created nature that can fail').
st_adjective(having_a_degree_of_nature_ordered_by_god_to_a_degree_of_grace_and_glory, la('gradum naturae a Deo ad gradum gratiae et gloriae ordinatum habens', 'gradum naturae a Deo ad gradum gratiae et gloriae ordinatum habens', 'gradum naturae a Deo ad gradum gratiae et gloriae ordinatum habens'), 'having a degree of nature ordered by God to a degree of grace and glory', 'thing having a degree of nature ordered by God to a degree of grace and glory').
st_adjective(having_a_rational_will, la('voluntatem rationalem habens', 'voluntatem rationalem habens', 'voluntatem rationalem habens'), 'having a rational will', 'thing having a rational will').
st_adjective(having_difficulty_in_acting_well, la('difficultatem ad bene operandum habens', 'difficultatem ad bene operandum habens', 'difficultatem ad bene operandum habens'), 'having difficulty in acting well', 'thing having difficulty in acting well').
st_adjective(having_grace_before_it_was_blessed, la('gratiam habens antequam esset beatus', 'gratiam habens antequam esset beatus', 'gratiam habens antequam esset beatus'), 'such as to have had grace before it was blessed', 'thing having had grace before it was blessed').
st_adjective(having_its_natural_perfection_at_once_by_the_dignity_of_its_nature, la('perfectionem naturalem statim propter suae naturae dignitatem habens', 'perfectionem naturalem statim propter suae naturae dignitatem habens', 'perfectionem naturalem statim propter suae naturae dignitatem habens'), 'having its natural perfection at once by the dignity of its nature', 'thing having its natural perfection at once by the dignity of its nature').
st_adjective(having_its_nature_immediately_from_god, la('naturam immediate a Deo habens', 'naturam immediate a Deo habens', 'naturam immediate a Deo habens'), 'having its nature immediately from God', 'thing having its nature immediately from God').
st_adjective(having_merited_its_beatitude, la('suam beatitudinem merens', 'suam beatitudinem merens', 'suam beatitudinem merens'), 'such as to have merited its beatitude', 'thing having merited its beatitude').
st_adjective(having_natural_knowledge_and_love_imperfect_compared_with_that_of_glory, la('cognitionem et dilectionem naturalem respectu beatae imperfectam habens', 'cognitionem et dilectionem naturalem respectu beatae imperfectam habens', 'cognitionem et dilectionem naturalem respectu beatae imperfectam habens'), 'having natural knowledge and love imperfect compared with that of glory', 'thing having natural knowledge and love imperfect compared with that of glory').
st_adjective(having_perfect_charity, la('perfectam caritatem habens', 'perfectam caritatem habens', 'perfectam caritatem habens'), 'having perfect charity', 'thing having perfect charity').
st_adjective(having_reached_the_degree_of_beatitude_determined_for_it_by_predestination, la('gradum beatitudinis ex praedestinatione determinatum consecutus', 'gradum beatitudinis ex praedestinatione determinatum consecutus', 'gradum beatitudinis ex praedestinatione determinatum consecutus'), 'such as to have reached the degree of beatitude determined for it by predestination', 'thing having reached the degree of beatitude determined for it by predestination').
st_adjective(having_sufficient_knowledge_and_love_of_glory, la('cognitionem et dilectionem gloriae sufficientem habens', 'cognitionem et dilectionem gloriae sufficientem habens', 'cognitionem et dilectionem gloriae sufficientem habens'), 'having sufficient knowledge and love of glory', 'thing having sufficient knowledge and love of glory').
st_adjective(having_the_last_beatitude_as_the_end_of_its_nature_not_as_something_of_it, la('ultimam beatitudinem ut naturae finem, non ut aliquid naturae, habens', 'ultimam beatitudinem ut naturae finem, non ut aliquid naturae, habens', 'ultimam beatitudinem ut naturae finem, non ut aliquid naturae, habens'), 'having the last beatitude as the end of its nature not as something of it', 'thing having the last beatitude as the end of its nature not as something of it').
st_adjective(having_undiminished_free_choice, la('liberum arbitrium non minutum habens', 'liberum arbitrium non minutum habens', 'liberum arbitrium non minutum habens'), 'having undiminished free choice', 'thing having undiminished free choice').
st_adjective(in_its_last_degree_of_beatitude_by_divine_predestination, la('in ultimo gradu beatitudinis quantum ad seipsum secundum praedestinationem divinam', 'in ultimo gradu beatitudinis quantum ad seipsum secundum praedestinationem divinam', 'in ultimo gradu beatitudinis quantum ad seipsum secundum praedestinationem divinam'), 'in its last degree of beatitude by divine predestination', 'thing in its last degree of beatitude by divine predestination').
st_adjective(in_the_highest_degree_of_beatitude, la('in summo gradu beatitudinis', 'in summo gradu beatitudinis', 'in summo gradu beatitudinis'), 'in the highest degree of beatitude', 'thing in the highest degree of beatitude').
st_adjective(knowing_the_word_and_things_in_the_word_from_the_beginning, la('a principio verbum et res in verbo cognoscens', 'a principio verbum et res in verbo cognoscens', 'a principio verbum et res in verbo cognoscens'), 'such as to know the Word and things in the Word from the beginning', 'thing knowing the Word and things in the Word from the beginning').
st_adjective(meriting_in_one_instant_and_blessed_in_another, la('in uno instanti merens et in alio beatus', 'in uno instanti merens et in alio beatus', 'in uno instanti merens et in alio beatus'), 'meriting in one instant and blessed in another', 'thing meriting in one instant and blessed in another').
st_adjective(needing_grace_to_turn_to_god_as_the_object_of_beatitude, la('gratia indigens ut convertatur in Deum prout est obiectum beatitudinis', 'gratia indigens ut convertatur in Deum prout est obiectum beatitudinis', 'gratia indigens ut convertatur in Deum prout est obiectum beatitudinis'), 'in need of grace to turn to God as the object of beatitude', 'thing in need of grace to turn to God as the object of beatitude').
st_adjective(needing_habitual_grace_for_the_conversion_that_merits_beatitude, la('gratia habituali indigens ad conversionem quae est meritum beatitudinis', 'gratia habituali indigens ad conversionem quae est meritum beatitudinis', 'gratia habituali indigens ad conversionem quae est meritum beatitudinis'), 'in need of habitual grace for the conversion that merits beatitude', 'thing in need of habitual grace for the conversion that merits beatitude').
st_adjective(needing_habitual_grace_to_prepare_itself_for_grace, la('gratia habituali indigens ut se ad gratiam praeparet', 'gratia habituali indigens ut se ad gratiam praeparet', 'gratia habituali indigens ut se ad gratiam praeparet'), 'in need of habitual grace to prepare itself for grace', 'thing in need of habitual grace to prepare itself for grace').
st_adjective(ordered_to_a_beatitude_whose_seed_is_grace, la('ad beatitudinem ordinatus cuius semen est gratia', 'ad beatitudinem ordinatus cuius semen est gratia', 'ad beatitudinem ordinatus cuius semen est gratia'), 'ordered to a beatitude whose seed is grace', 'thing ordered to a beatitude whose seed is grace').
st_adjective(perfected_by_grace_in_a_nature_that_has_its_perfection_at_once, la('per gratiam perfectus in natura quae statim perfectionem habet', 'per gratiam perfectus in natura quae statim perfectionem habet', 'per gratiam perfectus in natura quae statim perfectionem habet'), 'perfected by grace in a nature that has its perfection at once', 'thing perfected by grace in a nature that has its perfection at once').
st_adjective(reaching_beatitude_at_once_without_impediment, la('statim beatitudinem consequens nisi sit impedimentum', 'statim beatitudinem consequens nisi sit impedimentum', 'statim beatitudinem consequens nisi sit impedimentum'), 'such as to reach beatitude at once, unless there be some impediment', 'thing reaching beatitude at once unless impeded').
st_adjective(reaching_beatitude_by_turning_to_god, la('per conversionem ad Deum ad beatitudinem perveniens', 'per conversionem ad Deum ad beatitudinem perveniens', 'per conversionem ad Deum ad beatitudinem perveniens'), 'reaching beatitude by turning to God', 'thing reaching beatitude by turning to God').
st_adjective(reaching_beatitude_from_a_state_far_distant_from_it, la('ad beatitudinem a statu multum distanti perveniens', 'ad beatitudinem a statu multum distanti perveniens', 'ad beatitudinem a statu multum distanti perveniens'), 'reaching beatitude from a state far distant from it', 'thing reaching beatitude from a state far distant from it').
st_adjective(reaching_beatitude_only_by_merit, la('non nisi per meritum ad beatitudinem pertingens', 'non nisi per meritum ad beatitudinem pertingens', 'non nisi per meritum ad beatitudinem pertingens'), 'such as to reach beatitude only by merit', 'thing reaching beatitude only by merit').
st_adjective(reaching_beatitude_through_many_meritorious_acts, la('per multa media meritoria ad beatitudinem perveniens', 'per multa media meritoria ad beatitudinem perveniens', 'per multa media meritoria ad beatitudinem perveniens'), 'reaching beatitude through many meritorious acts', 'thing reaching beatitude through many meritorious acts').
st_adjective(reaching_by_its_operation_an_end_exceeding_its_power, la('per suam operationem ad finem virtutem suam excedentem pertingens', 'per suam operationem ad finem virtutem suam excedentem pertingens', 'per suam operationem ad finem virtutem suam excedentem pertingens'), 'reaching by its operation an end exceeding its power', 'thing reaching by its operation an end exceeding its power').
st_adjective(receiving_grace_according_to_its_works, la('gratiam ex operibus suis accipiens', 'gratiam ex operibus suis accipiens', 'gratiam ex operibus suis accipiens'), 'receiving grace according to its works', 'thing receiving grace according to its works').
st_adjective(receiving_grace_according_to_the_degree_of_their_natural_gifts, la('gratiam secundum gradum naturalium accipientes', 'gratiam secundum gradum naturalium accipientes', 'gratiam secundum gradum naturalium accipientes'), 'given grace according to the degree of their natural gifts', 'things given grace according to the degree of their natural gifts').
st_adjective(receiving_grace_and_glory_according_to_the_degree_of_its_natural_gifts, la('gratiam et gloriam secundum gradum naturalium consecutus', 'gratiam et gloriam secundum gradum naturalium consecutus', 'gratiam et gloriam secundum gradum naturalium consecutus'), 'such as to have received grace and glory according to the degree of its natural gifts', 'thing receiving grace and glory according to the degree of its natural gifts').
st_adjective(receiving_grace_from_the_mere_will_of_god, la('gratiam ex mera Dei voluntate accipiens', 'gratiam ex mera Dei voluntate accipiens', 'gratiam ex mera Dei voluntate accipiens'), 'receiving grace from the mere will of God', 'thing receiving grace from the mere will of God').
st_adjective(receiving_grace_with_its_nature_as_the_principle_of_good_operation, la('gratiam statim cum natura ut principium bene operandi accipiens', 'gratiam statim cum natura ut principium bene operandi accipiens', 'gratiam statim cum natura ut principium bene operandi accipiens'), 'receiving grace with its nature as the principle of good operation', 'thing receiving grace with its nature as the principle of good operation').
st_adjective(retaining_its_nature_in_beatitude, la('naturam in beatitudine retinens', 'naturam in beatitudine retinens', 'naturam in beatitudine retinens'), 'retaining its nature in beatitude', 'thing retaining its nature in beatitude').
st_adjective(retaining_natural_knowledge_and_love, la('cognitionem et dilectionem naturalem retinens', 'cognitionem et dilectionem naturalem retinens', 'cognitionem et dilectionem naturalem retinens'), 'retaining natural knowledge and love', 'thing retaining natural knowledge and love').
st_adjective(rewarded_at_once_after_one_act, la('statim post unum actum praemiati', 'statim post unum actum praemiati', 'statim post unum actum praemiati'), 'rewarded at once after one act', 'things rewarded at once after one act').
st_adjective(turned_away_from_god, la('a Deo aversi', 'a Deo aversi', 'a Deo aversi'), 'turned away from God', 'things turned away from God').
st_adjective(turning_to_god_naturally, la('naturaliter in Deum conversus', 'naturaliter in Deum conversus', 'naturaliter in Deum conversus'), 'turning to God naturally', 'thing turning to God naturally').
st_adjective(turning_to_god_with_the_whole_power_of_its_nature, la('secundum totam virtutem suae naturae ad Deum conversus', 'secundum totam virtutem suae naturae ad Deum conversus', 'secundum totam virtutem suae naturae ad Deum conversus'), 'turning to God with the whole power of its nature', 'thing turning to God with the whole power of its nature').
st_adjective(used_by_god_in_ministries_for_its_own_profit, la('a Deo in ministeriis ad suam utilitatem adhibitus', 'a Deo in ministeriis ad suam utilitatem adhibitus', 'a Deo in ministeriis ad suam utilitatem adhibitus'), 'used by God in ministries for its own profit', 'thing used by God in ministries for its own profit').
st_adjective(willing_and_acting_only_as_attending_to_god, la('non nisi attendens ad Deum volens vel agens', 'non nisi attendens ad Deum volens vel agens', 'non nisi attendens ad Deum volens vel agens'), 'willing and acting only as attending to God', 'thing willing and acting only as attending to God').
st_sense(sensus(cognitione_gloriae_per_essentiam_verbi), 'cognitione gloriae, per essentiam verbi', 'by the knowledge of glory, through the Word\'s essence').
st_sense(sensus(cognitione_naturali_per_similitudinem_verbi), 'cognitione naturali, per similitudinem verbi in sua natura relucentem', 'by natural knowledge, through the Word\'s likeness shining in its nature').
st_sense(sensus(cum_ea_quae_sunt_beatitudinis_praeexigant_ea_quae_sunt_naturae), 'cum ea quae sunt beatitudinis praeexigant ea quae sunt naturae', 'since what belongs to beatitude presupposes what belongs to nature').
st_sense(sensus(cum_sit_in_ultimo_quantum_ad_seipsum_secundum_praedestinationem), 'cum sit in ultimo quantum ad seipsum, secundum praedestinationem divinam', 'since it is in its last degree as to itself, by divine predestination').
st_sense(sensus(de_bono_creato_in_se_considerato), 'de bono creato in se considerato', 'of created good considered in itself').
st_sense(sensus(de_conversione_caritatis_quae_est_per_gratiam), 'de conversione caritatis, quae est per gratiam', 'of the conversion of charity, which is through grace').
st_sense(sensus(de_conversione_naturali), 'de conversione naturali', 'of natural conversion').
st_sense(sensus(de_conversione_qua_quis_se_praeparat_ad_gratiam), 'de conversione qua quis se praeparat ad gratiam', 'of the conversion by which one prepares oneself for grace').
st_sense(sensus(de_conversione_quae_est_meritum_vel_fruitio), 'de conversione quae est meritum beatitudinis vel fruitio', 'of the conversion that is the merit of beatitude or fruition').
st_sense(sensus(de_operationibus_quarum_una_ad_aliam_non_ordinatur), 'de operationibus quarum una ad aliam non ordinatur', 'of operations of which neither is ordered to the other').
st_sense(sensus(de_operationibus_quarum_una_ad_aliam_ordinatur), 'de operationibus quarum una ad aliam ordinatur', 'of operations of which one is ordered to the other').
st_sense(sensus(de_perfectione_ad_quam_per_operationem_pervenire_debebat), 'de perfectione ad quam per suam operationem pervenire debebat', 'of the perfection it was to reach by its operation').
st_sense(sensus(de_perfectione_naturae), 'de perfectione naturae', 'of the perfection of its nature').
st_sense(sensus(de_utili_sicut_pars_ad_totum), 'de utili sicut pars utilis est ad totum', 'of the useful as a part is useful to the whole').
st_sense(sensus(de_utili_sicut_quod_est_in_via_ad_finem), 'de utili sicut quod est in via ad finem', 'of the useful as what is on the way to the end').
st_sense(sensus(ex_aliqua_contrarietate_vel_impedimento), 'ex aliqua contrarietate vel impedimento naturalis virtutis', 'from some contrariety or impediment of natural power').
st_sense(sensus(ex_aliquo_impedimento_potentiae_adiuncto), 'ex aliquo impedimento potentiae adiuncto', 'from some impediment joined to the power').
st_sense(sensus(ex_coniunctione_perfecta_ad_bonum_increatum), 'ex coniunctione perfecta ad bonum increatum', 'as perfectly united to the uncreated good').
st_sense(sensus(ex_hoc_quod_opus_est_supra_virtutem_naturae), 'ex hoc quod opus bonum est supra virtutem naturae', 'because the good work is above the power of nature').
st_sense(sensus(in_natura_angelica_quae_statim_perfectionem_consequitur), 'in natura angelica, quae statim perfectionem consequitur', 'in the angelic nature, which attains its perfection at once').
st_sense(sensus(in_natura_quae_non_statim_perfectionem_consequitur), 'in natura quae non statim perfectionem consequitur', 'in a nature that does not attain its perfection at once').
st_sense(sensus(inquantum_deus_est_beatificans_per_suae_essentiae_visionem), 'inquantum Deus est beatificans per suae essentiae visionem', 'as God beatifies by the vision of His essence').
st_sense(sensus(inquantum_deus_est_principium_naturalis_esse), 'inquantum Deus est principium naturalis esse', 'as God is the principle of natural being').
st_sense(sensus(per_comparationem_ad_formationem_gloriae), 'per comparationem ad formationem gloriae', 'compared with the formation of glory').
st_sense(sensus(per_comparationem_ad_formationem_gratiae), 'per comparationem ad formationem gratiae, ordine temporis', 'compared with the formation of grace, in order of time').
st_sense(sensus(pro_perfectione_naturali_in_statu_innocentiae), 'pro perfectione naturali quam Angelus habuit in statu innocentiae', 'for the natural perfection the angel had in the state of innocence').
st_sense(sensus(pro_ultima_beatitudine), 'pro ultima beatitudine', 'for the last beatitude').
st_sense(sensus(propter_hoc_quod_est_supernaturale), 'propter hoc quod est supernaturale', 'because it is supernatural').
st_sense(sensus(quantum_ad_ea_ad_quae_non_naturaliter_ordinantur), 'quantum ad ea ad quae non naturaliter ordinantur', 'as to what they are not naturally ordered to').
st_sense(sensus(quantum_ad_ipsum_deum_quem_vident_esse_essentiam_bonitatis), 'quantum ad ipsum Deum, quem vident esse ipsam essentiam bonitatis', 'as to God, whom they see to be the very essence of goodness').
st_sense(sensus(si_beatitudo_esset_per_se_subsistens), 'si beatitudo creata esset per se subsistens', 'if created beatitude subsisted of itself').
st_sense(sensus(si_non_esset_in_ultimo_quantum_ad_seipsum), 'si non esset in ultimo quantum ad seipsum', 'if it were not in its last degree as to itself').

%   ---------------------------------------------------------------- I q.63

st_name(diabolus, 'Diabolus', 'the devil').
st_name(genus_daemonum_porphyrii, 'genus Daemonum quod Porphyrius ponit', 'the class of demons Porphyry speaks of').
st_name(vulpes, 'vulpes', 'the fox').
st_name(primus_homo, 'primus homo', 'the first man').
st_name(homines_mali, 'homines mali', 'wicked men').
st_noun(demon, 'daemon', m, 'demon', a).
st_noun(a_cherub, 'Cherub', m, 'Cherub', a).
st_noun(heavenly_body, 'corpus caeleste', n, 'heavenly body', a).
st_noun(a_murderer_from_the_beginning, 'homicida ab initio', m, 'murderer from the beginning', a).
st_noun(an_intellectual_creature_with_acting_for_its_end_placed_in_its_choice, 'creatura intellectualis in cuius arbitrio positum est agere propter finem', f, 'intellectual creature in whose choice it lies to act for its end', an).
st_adjective(able_to_fall_from_its_due_end_without_frustrating_the_divine_intention, la('a fine debito deficere potens divina intentione non frustrata', 'a fine debito deficere potens divina intentione non frustrata', 'a fine debito deficere potens divina intentione non frustrata'), 'able to fall from its due end without frustrating the divine intention', 'thing able to fall from its due end without frustrating the divine intention').
st_adjective(able_to_have_by_affection_only_sins_a_spiritual_nature_can_be_affected_to, la('ea solum peccata secundum affectum habere potens ad quae spiritualis natura affici potest', 'ea solum peccata secundum affectum habere potens ad quae spiritualis natura affici potest', 'ea solum peccata secundum affectum habere potens ad quae spiritualis natura affici potest'), 'able to have by affection only sins a spiritual nature can be affected to', 'thing able to have by affection only sins a spiritual nature can be affected to').
st_adjective(able_to_have_by_affection_sins_other_than_pride_and_envy, la('alia peccata quam superbiam et invidiam secundum affectum habere potens', 'alia peccata quam superbiam et invidiam secundum affectum habere potens', 'alia peccata quam superbiam et invidiam secundum affectum habere potens'), 'able to have by affection sins other than pride and envy', 'thing able to have by affection sins other than pride and envy').
st_adjective(able_to_have_carnal_sins_by_affection, la('peccata carnalia secundum affectum habere potens', 'peccata carnalia secundum affectum habere potens', 'peccata carnalia secundum affectum habere potens'), 'able to have carnal sins by affection', 'thing able to have carnal sins by affection').
st_adjective(able_to_have_every_spiritual_sin_by_affection, la('omnia peccata spiritualia secundum affectum habere potens', 'omnia peccata spiritualia secundum affectum habere potens', 'omnia peccata spiritualia secundum affectum habere potens'), 'able to have every spiritual sin by affection', 'thing able to have every spiritual sin by affection').
st_adjective(able_to_have_evil, la('malum habere potens', 'malum habere potens', 'malum habere potens'), 'able to have evil', 'thing able to have evil').
st_adjective(able_to_have_pride_and_envy, la('superbiam et invidiam habere potens', 'superbiam et invidiam habere potens', 'superbiam et invidiam habere potens'), 'able to have pride and envy', 'thing able to have pride and envy').
st_adjective(able_to_have_the_vices_born_of_pride_and_envy, la('vitia ex superbia et invidia nata habere potens', 'vitia ex superbia et invidia nata habere potens', 'vitia ex superbia et invidia nata habere potens'), 'able to have the vices born of pride and envy', 'thing able to have the vices born of pride and envy').
st_adjective(always_moved_by_love_towards_god, la('semper motu dilectionis in Deum motus', 'semper motu dilectionis in Deum motus', 'semper motu dilectionis in Deum motus'), 'always moved by love towards God', 'thing always moved by love towards God').
st_adjective(among_the_works_god_saw_to_be_very_good, la('inter ea quae Deus vidit valde bona', 'inter ea quae Deus vidit valde bona', 'inter ea quae Deus vidit valde bona'), 'among the works God saw to be very good', 'thing among the works God saw to be very good').
st_adjective(apprehending_a_creature_equal_to_god, la('creaturam Deo aequalem apprehendens', 'creaturam Deo aequalem apprehendens', 'creaturam Deo aequalem apprehendens'), 'apprehending a creature equal to God', 'thing apprehending a creature equal to God').
st_adjective(being_in_potency, la('in potentia', 'in potentia', 'in potentia'), 'in potency', 'thing in potency').
st_adjective(blessed_at_once_after_the_first_instant, la('statim post primum instans beatus', 'statim post primum instans beatus', 'statim post primum instans beatus'), 'blessed at once after the first instant', 'thing blessed at once after the first instant').
st_adjective(confirmed_in_good_unless_it_sinned_at_once_after_the_first_instant, la('in bono firmatus nisi statim post primum instans peccasset', 'in bono firmatus nisi statim post primum instans peccasset', 'in bono firmatus nisi statim post primum instans peccasset'), 'confirmed in good unless it sinned at once after the first instant', 'thing confirmed in good unless it sinned at once after the first instant').
st_adjective(created_with_fuller_wisdom_than_man, la('in maiori plenitudine sapientiae quam homo conditus', 'in maiori plenitudine sapientiae quam homo conditus', 'in maiori plenitudine sapientiae quam homo conditus'), 'created with fuller wisdom than man', 'thing created with fuller wisdom than man').
st_adjective(delighting_in_the_obscenities_of_carnal_sins, la('in obscenitatibus carnalium peccatorum delectans', 'in obscenitatibus carnalium peccatorum delectans', 'in obscenitatibus carnalium peccatorum delectans'), 'delighting in the obscenities of carnal sins', 'thing delighting in the obscenities of carnal sins').
st_adjective(deprived_of_the_beatitude_it_had_merited, la('beatitudine quam meruit privatus', 'beatitudine quam meruit privatus', 'beatitudine quam meruit privatus'), 'deprived of the beatitude it had merited', 'thing deprived of the beatitude it had merited').
st_adjective(desiring_dominion_over_others, la('principatum super alia appetens', 'principatum super alia appetens', 'principatum super alia appetens'), 'such as to desire dominion over others', 'thing desiring dominion over others').
st_adjective(desiring_likeness_to_god_in_that_in_which_it_is_not_apt_to_be_likened, la('similitudinem Dei appetens quantum ad hoc in quo non natus est assimilari', 'similitudinem Dei appetens quantum ad hoc in quo non natus est assimilari', 'similitudinem Dei appetens quantum ad hoc in quo non natus est assimilari'), 'such as to desire likeness to God in that in which it is not apt by nature to be likened', 'thing desiring likeness to God in that in which it is not apt by nature to be likened').
st_adjective(desiring_only_what_is_truly_good, la('non nisi id quod est vere bonum appetens', 'non nisi id quod est vere bonum appetens', 'non nisi id quod est vere bonum appetens'), 'such as to desire only what is truly good', 'thing desiring only what is truly good').
st_adjective(desiring_to_be_as_god, la('esse ut Deus appetens', 'esse ut Deus appetens', 'esse ut Deus appetens'), 'such as to desire to be as God', 'thing desiring to be as God').
st_adjective(desiring_to_be_equal_to_god, la('esse aequalis Deo appetens', 'esse aequalis Deo appetens', 'esse aequalis Deo appetens'), 'such as to desire to be equal to God', 'thing desiring to be equal to God').
st_adjective(desiring_to_be_like_god, la('esse similis Deo appetens', 'esse similis Deo appetens', 'esse similis Deo appetens'), 'such as to desire to be like God', 'thing desiring to be like God').
st_adjective(desiring_to_have_final_beatitude_by_his_own_power, la('finalem beatitudinem per suam virtutem habere appetens', 'finalem beatitudinem per suam virtutem habere appetens', 'finalem beatitudinem per suam virtutem habere appetens'), 'such as to desire to have final beatitude by his own power', 'thing desiring to have final beatitude by its own power').
st_adjective(distinguished_as_darkness_from_light_when_light_was_made, la('ut tenebrae a luce distinctus dum facta est lux', 'ut tenebrae a luce distinctus dum facta est lux', 'ut tenebrae a luce distinctus dum facta est lux'), 'distinguished as darkness from light when light was made', 'thing distinguished as darkness from light when light was made').
st_adjective(drawn_after_it_by_the_dragon, la('a dracone secum tracti', 'a dracone secum tracti', 'a dracone secum tracti'), 'drawn after him by the dragon', 'things drawn after him by the dragon').
st_adjective(evil_in_the_first_instant_of_its_creation, la('in primo instanti suae creationis malus', 'in primo instanti suae creationis malus', 'in primo instanti suae creationis malus'), 'evil in the first instant of its creation', 'thing evil in the first instant of its creation').
st_adjective(exceeded_by_god_in_degree_of_nature, la('a Deo secundum gradum naturae excessus', 'a Deo secundum gradum naturae excessus', 'a Deo secundum gradum naturae excessus'), 'exceeded by God in degree of nature', 'thing exceeded by God in degree of nature').
st_adjective(fallen_from_only_some_orders, la('non de omnibus ordinibus lapsi', 'non de omnibus ordinibus lapsi', 'non de omnibus ordinibus lapsi'), 'fallen from only some of the orders', 'things fallen from only some of the orders').
st_adjective(falling_after_some_interval_from_its_creation, la('post aliquam moram a sua creatione lapsus', 'post aliquam moram a sua creatione lapsus', 'post aliquam moram a sua creatione lapsus'), 'falling after some interval from its creation', 'thing falling after some interval from its creation').
st_adjective(falling_away_from_god_by_sinning, la('a Deo peccando deficiens', 'a Deo peccando deficiens', 'a Deo peccando deficiens'), 'falling away from God by sinning', 'thing falling away from God by sinning').
st_adjective(fewer_than_the_good_of_their_kind, la('pauciores quam boni sui generis', 'pauciores quam boni sui generis', 'pauciores quam boni sui generis'), 'fewer than the good of their kind', 'things fewer than the good of their kind').
st_adjective(frustrating_the_divine_ordinance_in_the_noblest_creature, la('ordinationem divinam in nobilissima creatura frustrans', 'ordinationem divinam in nobilissima creatura frustrans', 'ordinationem divinam in nobilissima creatura frustrans'), 'frustrating the divine ordinance in the noblest creature', 'thing frustrating the divine ordinance in the noblest creature').
st_adjective(greater_in_malice_than_the_lower_angels, la('in malitia maior quam inferiores Angeli', 'in malitia maior quam inferiores Angeli', 'in malitia maior quam inferiores Angeli'), 'greater in malice than the lower angels', 'thing greater in malice than the lower angels').
st_adjective(having_a_free_choice_inflexible_after_choosing, la('liberum arbitrium inflexibile post electionem habens', 'liberum arbitrium inflexibile post electionem habens', 'liberum arbitrium inflexibile post electionem habens'), 'having a free choice inflexible after choosing', 'thing having a free choice inflexible after choosing').
st_adjective(having_a_will_whose_rule_is_not_itself, la('voluntatem habens quae non est ipsa regula sui actus', 'voluntatem habens quae non est ipsa regula sui actus', 'voluntatem habens quae non est ipsa regula sui actus'), 'having a will whose rule is not itself', 'thing having a will whose rule is not itself').
st_adjective(having_an_action_of_free_choice_above_natural_action, la('supra actionem naturalem actionem liberi arbitrii habens', 'supra actionem naturalem actionem liberi arbitrii habens', 'supra actionem naturalem actionem liberi arbitrii habens'), 'having an action of free choice above natural action', 'thing having an action of free choice above natural action').
st_adjective(having_by_affection_only_pride_and_envy, la('secundum affectum solum superbiam et invidiam habens', 'secundum affectum solum superbiam et invidiam habens', 'secundum affectum solum superbiam et invidiam habens'), 'having by affection only pride and envy', 'thing having by affection only pride and envy').
st_adjective(having_done_what_is_against_natural_inclination, la('contra naturalem inclinationem agens', 'contra naturalem inclinationem agens', 'contra naturalem inclinationem agens'), 'such as to have done what is against natural inclination', 'things that have done what is against natural inclination').
st_adjective(having_from_god_whatever_is_in_its_merit, la('quidquid est in merito a Deo habens', 'quidquid est in merito a Deo habens', 'quidquid est in merito a Deo habens'), 'having from God whatever is in its merit', 'thing having from God whatever is in its merit').
st_adjective(having_greater_natural_power_than_the_lower_angels, la('maiorem naturalem virtutem quam inferiores habens', 'maiorem naturalem virtutem quam inferiores habens', 'maiorem naturalem virtutem quam inferiores habens'), 'having greater natural power than the lower angels', 'thing having greater natural power than the lower angels').
st_adjective(having_only_an_intellectual_nature, la('non nisi naturam intellectualem habens', 'non nisi naturam intellectualem habens', 'non nisi naturam intellectualem habens'), 'having only an intellectual nature', 'thing having only an intellectual nature').
st_adjective(having_sinned, la('qui peccavit', 'qui peccavit', 'qui peccavit'), 'one that has sinned', 'thing that has sinned').
st_adjective(highest_of_all_the_angels, la('supremus inter omnes Angelos', 'supremus inter omnes Angelos', 'supremus inter omnes Angelos'), 'the highest of all the angels', 'thing highest of all the angels').
st_adjective(in_the_truth_but_not_remaining_in_it, la('in veritate qui fuit sed non permansit', 'in veritate qui fuit sed non permansit', 'in veritate qui fuit sed non permansit'), 'in the truth but not remaining in it', 'thing in the truth but not remaining in it').
st_adjective(incurring_the_guilt_of_all_sins, la('omnium peccatorum reatum incurrens', 'omnium peccatorum reatum incurrens', 'omnium peccatorum reatum incurrens'), 'incurring the guilt of all sins', 'thing incurring the guilt of all sins').
st_adjective(induced_to_sin_by_the_exhortation_of_the_first_sinning_angel, la('quadam exhortatione primi Angeli peccantis ad peccandum inducti', 'quadam exhortatione primi Angeli peccantis ad peccandum inducti', 'quadam exhortatione primi Angeli peccantis ad peccandum inducti'), 'induced to sin by the exhortation of the first angel who sinned', 'things induced to sin by the exhortation of the first angel who sinned').
st_adjective(knowing_by_natural_knowledge_that_equality_with_god_is_impossible, la('naturali cognitione sciens aequalitatem cum Deo esse impossibilem', 'naturali cognitione sciens aequalitatem cum Deo esse impossibilem', 'naturali cognitione sciens aequalitatem cum Deo esse impossibilem'), 'knowing by natural knowledge that equality with God is impossible', 'thing knowing by natural knowledge that equality with God is impossible').
st_adjective(leading_men_to_all_sins, la('homines ad omnia peccata inducens', 'homines ad omnia peccata inducens', 'homines ad omnia peccata inducens'), 'leading men to all sins', 'thing leading men to all sins').
st_adjective(meriting_in_the_first_instant_of_their_creation, la('in primo instanti suae creationis merens', 'in primo instanti suae creationis merens', 'in primo instanti suae creationis merens'), 'meriting in the first instant of their creation', 'thing meriting in the first instant of their creation').
st_adjective(most_inclined_towards_god, la('magis in Deum inclinatus', 'magis in Deum inclinatus', 'magis in Deum inclinatus'), 'most inclined towards God', 'thing most inclined towards God').
st_adjective(naturally_deceitful, la('naturaliter fallax', 'naturaliter fallax', 'naturaliter fallax'), 'naturally deceitful', 'thing naturally deceitful').
st_adjective(naturally_evil, la('naturaliter malus', 'naturaliter malus', 'naturaliter malus'), 'naturally evil', 'thing naturally evil').
st_adjective(not_walking_upon_its_breast_and_belly_from_the_first, la('non statim supra pectus et ventrem ambulans', 'non statim supra pectus et ventrem ambulans', 'non statim supra pectus et ventrem ambulans'), 'not walking upon its breast and belly from the first', 'thing not walking upon its breast and belly from the first').
st_adjective(of_a_nature_in_which_god_found_wickedness, la('in quibus Deus reperit pravitatem', 'in quibus Deus reperit pravitatem', 'in quibus Deus reperit pravitatem'), 'of a nature in which God found wickedness', 'thing of a nature in which God found wickedness').
st_adjective(operating_rightly_in_the_first_instant_of_its_creation, la('in primo instanti suae creationis recte operans', 'in primo instanti suae creationis recte operans', 'in primo instanti suae creationis recte operans'), 'operating rightly in the first instant of its creation', 'thing operating rightly in the first instant of its creation').
st_adjective(ordered_by_nature_to_the_universal_good, la('secundum naturam in bonum universale ordinatus', 'secundum naturam in bonum universale ordinatus', 'secundum naturam in bonum universale ordinatus'), 'ordered by nature to the universal good', 'thing ordered by nature to the universal good').
st_adjective(placing_an_impediment_to_its_beatitude_at_once_after_meriting, la('statim post meritum impedimentum suae beatitudinis praestans', 'statim post meritum impedimentum suae beatitudinis praestans', 'statim post meritum impedimentum suae beatitudinis praestans'), 'placing an impediment to its beatitude at once after meriting', 'thing placing an impediment to its beatitude at once after meriting').
st_adjective(sinning_after_the_first_sinning_angel, la('post primum Angelum peccantem peccans', 'post primum Angelum peccantem peccans', 'post primum Angelum peccantem peccans'), 'such as to sin after the first angel who sinned', 'thing sinning after the first angel who sinned').
st_adjective(sinning_by_desiring_to_be_as_god, la('appetendo esse ut Deus peccans', 'appetendo esse ut Deus peccans', 'appetendo esse ut Deus peccans'), 'sinning by desiring to be as God', 'thing sinning by desiring to be as God').
st_adjective(sinning_first_by_not_keeping_the_rule_of_the_superior_in_spiritual_goods, la('primo peccans per hoc quod in affectu spiritualium bonorum regulam superioris non servat', 'primo peccans per hoc quod in affectu spiritualium bonorum regulam superioris non servat', 'primo peccans per hoc quod in affectu spiritualium bonorum regulam superioris non servat'), 'sinning first by not keeping the rule of the superior in spiritual goods', 'thing sinning first by not keeping the rule of the superior in spiritual goods').
st_adjective(sinning_first_by_pride, la('primo per superbiam peccans', 'primo per superbiam peccans', 'primo per superbiam peccans'), 'sinning first by pride', 'thing sinning first by pride').
st_adjective(sinning_in_an_instant_other_than_that_of_its_creation, la('in alio instanti quam creationis peccans', 'in alio instanti quam creationis peccans', 'in alio instanti quam creationis peccans'), 'sinning in an instant other than that of its creation', 'thing sinning in an instant other than that of its creation').
st_adjective(sinning_more_gravely_than_the_first_sinning_angel, la('gravius quam primus Angelus peccans', 'gravius quam primus Angelus peccans', 'gravius quam primus Angelus peccans'), 'such as to sin more gravely than the first angel who sinned', 'thing sinning more gravely than the first angel who sinned').
st_adjective(sinning_of_free_choice_alone_not_of_proneness, la('non ex pronitate sed ex solo libero arbitrio peccans', 'non ex pronitate sed ex solo libero arbitrio peccans', 'non ex pronitate sed ex solo libero arbitrio peccans'), 'sinning of free choice alone not of proneness', 'thing sinning of free choice alone not of proneness').
st_adjective(subject_in_punishment_to_the_first_sinning_angel, la('primo Angelo peccanti in poena subditi', 'primo Angelo peccanti in poena subditi', 'primo Angelo peccanti in poena subditi'), 'subject in punishment to the first angel who sinned', 'things subject in punishment to the first angel who sinned').
st_adjective(to_be_judged_by_the_motive_of_its_sin, la('secundum motivum ad peccandum considerandus', 'secundum motivum ad peccandum considerandus', 'secundum motivum ad peccandum considerandus'), 'to be judged by the motive of its sin', 'thing to be judged by the motive of its sin').
st_adjective(turning_to_its_own_good_without_order_to_the_rule_of_the_divine_will, la('ad proprium bonum absque ordine ad regulam divinae voluntatis se convertens', 'ad proprium bonum absque ordine ad regulam divinae voluntatis se convertens', 'ad proprium bonum absque ordine ad regulam divinae voluntatis se convertens'), 'turning to its own good without order to the rule of the divine will', 'thing turning to its own good without order to the rule of the divine will').
st_adjective(walking_perfect_in_its_ways_until_iniquity_was_found, la('perfectus in viis suis ambulans donec inventa est iniquitas', 'perfectus in viis suis ambulans donec inventa est iniquitas', 'perfectus in viis suis ambulans donec inventa est iniquitas'), 'walking perfect in its ways until iniquity was found', 'thing walking perfect in its ways until iniquity was found').
st_adjective(willing_to_be_subject_to_the_first_sinning_angel, la('primo Angelo peccanti subesse volentes', 'primo Angelo peccanti subesse volentes', 'primo Angelo peccanti subesse volentes'), 'such as to will to be subject to the first angel who sinned', 'things willing to be subject to the first angel who sinned').
st_sense(sensus(ab_initio_creationis), 'ab initio ex quo creatus est', 'from the beginning wherein he was created').
st_sense(sensus(ab_initio_peccati), 'ab initio peccati, quia nunquam a peccato suo recessit', 'from the beginning of sin, since he never went back from his sin').
st_sense(sensus(de_ambulatione_corporali_quae_tempore_mensuratur), 'de ambulatione corporali, quae per tempus mensuratur', 'of corporeal walking, which is measured by time').
st_sense(sensus(de_ambulatione_metaphorice_pro_motu_liberi_arbitrii), 'de ambulatione metaphorice dicta pro motu liberi arbitrii tendentis in bonum', 'of walking said metaphorically of the movement of free choice tending to good').
st_sense(sensus(de_esse_ut_deus_per_aequiparantiam), 'de esse ut Deus per aequiparantiam', 'of being as God by equality').
st_sense(sensus(de_esse_ut_deus_per_similitudinem), 'de esse ut Deus per similitudinem', 'of being as God by likeness').
st_sense(sensus(de_inclinatione_quae_necessitatem_inducit), 'de inclinatione quae necessitatem inducit', 'of an inclination that imposes necessity').
st_sense(sensus(de_inclinatione_quae_necessitatem_non_inducit), 'de inclinatione quae necessitatem non inducit, sicut in supremo Angelo', 'of an inclination that imposes no necessity, as in the highest angel').
st_sense(sensus(de_peccatis_pure_spiritualibus), 'de peccatis pure spiritualibus', 'of purely spiritual sins').
st_sense(sensus(de_peccatis_quae_large_spiritualia_dicuntur), 'de peccatis quae large spiritualia dicuntur', 'of sins called spiritual in a broad sense').
st_sense(sensus(de_tempore_quod_in_angelis_est_successio_operationum), 'de tempore quod in Angelis est ipsa successio operationum intellectus vel affectus', 'of the time that in the angels is the succession of their acts of intellect or affection').
st_sense(sensus(ex_invidia_inquantum_sunt_impedimenta_humani_boni), 'ex invidia, inquantum peccata hominum sunt impedimenta humani boni', 'through envy, as men\'s sins are hindrances of man\'s good').
st_sense(sensus(ex_parte_electionis_quae_non_habet_debitum_ordinem), 'ex parte electionis quae non habet debitum ordinem', 'on the part of the choice, which lacks its due order').
st_sense(sensus(ex_parte_naturae_intellectualis), 'ex parte naturae intellectualis', 'on the part of the intellectual nature').
st_sense(sensus(ex_parte_rei_electae), 'ex parte rei electae', 'on the part of the thing chosen').
st_sense(sensus(inquantum_tempus_est_continuum), 'inquantum tempus est continuum', 'so far as time is continuous').
st_sense(sensus(prioritate_naturae), 'prioritate naturae', 'by priority of nature').
st_sense(sensus(prioritate_temporis), 'prioritate temporis', 'by priority of time').
st_sense(sensus(propter_aliquam_moram_post_primum_instans), 'propter aliquam moram post primum instans', 'because of some interval after the first instant').
st_sense(sensus(propter_consuetudinem_vel_ex_parte_naturae_sensitivae), 'propter consuetudinem, vel ex parte naturae sensitivae', 'by custom, or on the part of the sensitive nature').
st_sense(sensus(propter_primum_instans_in_quo_malus_non_fuit), 'propter primum instans, in quo malus non fuit', 'because of the first instant, in which he was not wicked').
st_sense(sensus(quantum_ad_homines_qui_sequuntur_bona_sensibilia), 'quantum ad homines, qui sequuntur bona sensibilia', 'as to men, who follow sensible goods').
st_sense(sensus(quantum_ad_id_in_quo_natus_est_deo_assimilari_debito_ordine), 'quantum ad id in quo aliquid natum est Deo assimilari, debito ordine', 'as to that in which a thing is apt by nature to be likened to God, in due order').
st_sense(sensus(quantum_ad_id_in_quo_non_natus_est_assimilari), 'quantum ad id in quo non natus est assimilari', 'as to that in which it is not apt by nature to be likened').
st_sense(sensus(quantum_ad_naturam_intellectualem), 'quantum ad naturam intellectualem', 'as to the intellectual nature').
st_sense(sensus(quantum_ad_nomen_a_scientia_sumptum), 'quantum ad nomen, quod a scientia sumitur', 'as to the name, which is taken from knowledge').
st_sense(sensus(quantum_ad_ordinem_sub_seraphim), 'quantum ad ordinem sub Seraphim', 'as to an order beneath the Seraphim').
st_sense(sensus(quantum_ad_partem_intellectivam_ut_convertantur_in_hoc_vel_in_illud), 'quantum ad partem intellectivam, ut convertantur in hoc vel in illud', 'as to the intellective part, to turn to this or that').
st_sense(sensus(quasi_ipsi_afficiantur_ad_delectationes_carnales), 'quasi ipsi afficiantur ad delectationes carnales', 'as if they themselves were affected to carnal pleasures').
st_sense(sensus(secundum_actum_peccati), 'secundum actum peccati', 'according to the act of sin').
st_sense(sensus(secundum_dei_praescientiam), 'secundum Dei praescientiam', 'according to God\'s foreknowledge').
st_sense(sensus(secundum_illos_qui_ponunt_maiorem_diabolum_de_infimo_ordine), 'secundum illos qui ponunt maiorem Diabolum de infimo ordine fuisse', 'according to those who hold that the chief devil was of the lowest order').
st_sense(sensus(secundum_illos_qui_ponunt_maiorem_diabolum_de_supremo_ordine), 'secundum illos qui ponunt maiorem Diabolum de supremo ordine fuisse', 'according to those who hold that the chief devil was of the highest order').
st_sense(sensus(secundum_quod_deus_est_obiectum_beatitudinis_supernaturalis), 'secundum quod Deus est obiectum beatitudinis supernaturalis', 'as God is the object of supernatural beatitude').

%   ---------------------------------------------------------------- I q.64

st_noun(a_spiritual_nature, 'natura spiritualis', f, 'spiritual nature', a).
st_adjective(apprehending_immovably_by_intellect, la('immobiliter per intellectum apprehendens', 'immobiliter per intellectum apprehendens', 'immobiliter per intellectum apprehendens'), 'such as to apprehend immovably by intellect', 'thing apprehending immovably by intellect').
st_adjective(by_nature_an_intellect_of_simple_substance, la('secundum naturam quidam intellectus simplicis substantiae', 'secundum naturam quidam intellectus simplicis substantiae', 'secundum naturam quidam intellectus simplicis substantiae'), 'by nature an intellect of simple substance', 'thing by nature an intellect of simple substance').
st_adjective(doing_a_good_action, la('bene faciens', 'bene faciens', 'bene faciens'), 'such as to do a good action', 'thing doing a good action').
st_adjective(doing_some_good_work, la('aliqua bona opera faciens', 'aliqua bona opera faciens', 'aliqua bona opera faciens'), 'such as to do some good work', 'thing doing some good work').
st_adjective(fallen_through_another, la('per alium lapsus', 'per alium lapsus', 'per alium lapsus'), 'fallen through another', 'thing fallen through another').
st_adjective(having_a_malice_less_than_the_mercy_of_god, la('malitiam misericordia Dei minorem habens', 'malitiam misericordia Dei minorem habens', 'malitiam misericordia Dei minorem habens'), 'such as to have a malice less than the mercy of God', 'thing having a malice less than the mercy of God').
st_adjective(having_a_perverse_and_obstinate_will, la('perversae et obstinatae voluntatis', 'perversae et obstinatae voluntatis', 'perversae et obstinatae voluntatis'), 'of a perverse and obstinate will', 'thing of a perverse and obstinate will').
st_adjective(having_a_place_of_punishment, la('locum poenalem habens', 'locum poenalem habens', 'locum poenalem habens'), 'such as to have a place of punishment', 'thing having a place of punishment').
st_adjective(having_a_sensitive_appetite_in_a_bodily_organ, la('appetitum sensitivum in organo corporali habens', 'appetitum sensitivum in organo corporali habens', 'appetitum sensitivum in organo corporali habens'), 'such as to have a sensitive appetite in a bodily organ', 'thing having a sensitive appetite in a bodily organ').
st_adjective(having_chosen_evil_with_a_free_choice_inflexible_after_choosing, la('malum eligens libero arbitrio post electionem inflexibili', 'malum eligens libero arbitrio post electionem inflexibili', 'malum eligens libero arbitrio post electionem inflexibili'), 'such as to have chosen evil with a free choice inflexible after choosing', 'thing having chosen evil with a free choice inflexible after choosing').
st_adjective(having_fear, la('timorem habens', 'timorem habens', 'timorem habens'), 'such as to have fear', 'thing having fear').
st_adjective(having_great_happiness, la('magnam beatitudinem habens', 'magnam beatitudinem habens', 'magnam beatitudinem habens'), 'such as to have great happiness', 'thing having great happiness').
st_adjective(having_hell_as_a_place_of_punishment_by_reason_of_their_sin, la('Infernum ratione suae culpae locum poenalem habens', 'Infernum ratione suae culpae locum poenalem habens', 'Infernum ratione suae culpae locum poenalem habens'), 'such as to have hell as a place of punishment by reason of their sin', 'thing having hell as a place of punishment by reason of their sin').
st_adjective(having_hell_as_their_only_place_of_punishment, la('solum Infernum locum poenalem habens', 'solum Infernum locum poenalem habens', 'solum Infernum locum poenalem habens'), 'such as to have hell as their only place of punishment', 'thing having hell as their only place of punishment').
st_adjective(having_joy, la('gaudium habens', 'gaudium habens', 'gaudium habens'), 'such as to have joy', 'thing having joy').
st_adjective(having_morning_or_evening_knowledge, la('cognitionem matutinam vel vespertinam habens', 'cognitionem matutinam vel vespertinam habens', 'cognitionem matutinam vel vespertinam habens'), 'such as to have morning or evening knowledge', 'thing having morning or evening knowledge').
st_adjective(having_nocturnal_knowledge_of_things_in_their_own_nature, la('cognitionem rerum in propria natura nocturnam habens', 'cognitionem rerum in propria natura nocturnam habens', 'cognitionem rerum in propria natura nocturnam habens'), 'such as to have nocturnal knowledge of things in their own nature', 'thing having nocturnal knowledge of things in their own nature').
st_adjective(having_some_knowledge_of_truth, la('aliquam veritatis cognitionem habens', 'aliquam veritatis cognitionem habens', 'aliquam veritatis cognitionem habens'), 'such as to have some knowledge of truth', 'thing having some knowledge of truth').
st_adjective(having_sorrow, la('dolorem habens', 'dolorem habens', 'dolorem habens'), 'such as to have sorrow', 'thing having sorrow').
st_adjective(having_sorrow_as_a_passion, la('dolorem secundum quod est passio habens', 'dolorem secundum quod est passio habens', 'dolorem secundum quod est passio habens'), 'such as to have sorrow as a passion', 'thing having sorrow as a passion').
st_adjective(having_the_affective_knowledge_that_produces_love_of_god, la('cognitionem affectivam amorem Dei producentem habens', 'cognitionem affectivam amorem Dei producentem habens', 'cognitionem affectivam amorem Dei producentem habens'), 'such as to have the affective knowledge that produces love of God', 'thing having the affective knowledge that produces love of God').
st_adjective(having_the_dark_atmosphere_as_a_place_of_punishment, la('aerem caliginosum locum poenalem habens', 'aerem caliginosum locum poenalem habens', 'aerem caliginosum locum poenalem habens'), 'such as to have the dark atmosphere as a place of punishment', 'thing having the dark atmosphere as a place of punishment').
st_adjective(having_the_speculative_knowledge_of_grace_lessened_not_taken_away, la('cognitionem gratiae speculativam non ablatam sed diminutam habens', 'cognitionem gratiae speculativam non ablatam sed diminutam habens', 'cognitionem gratiae speculativam non ablatam sed diminutam habens'), 'such as to have the speculative knowledge of grace lessened not taken away', 'thing having the speculative knowledge of grace lessened not taken away').
st_adjective(having_their_natural_gifts_entire, la('dona naturalia integra habens', 'dona naturalia integra habens', 'dona naturalia integra habens'), 'such as to have their natural gifts entire', 'thing having their natural gifts entire').
st_adjective(having_their_natural_knowledge_undiminished, la('naturalem cognitionem non diminutam habens', 'naturalem cognitionem non diminutam habens', 'naturalem cognitionem non diminutam habens'), 'such as to have their natural knowledge undiminished', 'thing having their natural knowledge undiminished').
st_adjective(knowing_by_nature_or_by_learning_or_by_experience, la('naturaliter vel ab alio accipiendo vel per experientiam cognoscens', 'naturaliter vel ab alio accipiendo vel per experientiam cognoscens', 'naturaliter vel ab alio accipiendo vel per experientiam cognoscens'), 'such as to know by nature or by learning or by experience', 'thing knowing by nature or by learning or by experience').
st_adjective(knowing_god, la('Deum cognoscens', 'Deum cognoscens', 'Deum cognoscens'), 'such as to know God', 'thing knowing God').
st_adjective(knowing_separated_substances, la('substantias separatas cognoscens', 'substantias separatas cognoscens', 'substantias separatas cognoscens'), 'such as to know separated substances', 'thing knowing separated substances').
st_adjective(knowing_the_mystery_of_the_kingdom_of_god, la('mysterium regni Dei cognoscens', 'mysterium regni Dei cognoscens', 'mysterium regni Dei cognoscens'), 'such as to know the mystery of the kingdom of God', 'thing knowing the mystery of the kingdom of God').
st_adjective(obstinate_in_evil, la('in malo obstinatus', 'in malo obstinatus', 'in malo obstinatus'), 'obstinate in evil', 'thing obstinate in evil').
st_adjective(procuring_the_good_of_men_indirectly_by_exercising_them, la('bonum hominum indirecte per exercitationem procurans', 'bonum hominum indirecte per exercitationem procurans', 'bonum hominum indirecte per exercitationem procurans'), 'such as to procure the good of men indirectly by exercising them', 'thing procuring the good of men indirectly by exercising them').
st_adjective(punished_with_fire_in_the_dark_atmosphere, la('in aere caliginoso poena ignis punitus', 'in aere caliginoso poena ignis punitus', 'in aere caliginoso poena ignis punitus'), 'punished with fire in the dark atmosphere', 'things punished with fire in the dark atmosphere').
st_adjective(punished_with_what_is_repugnant_to_their_will, la('eo quod voluntati repugnat punitus', 'eo quod voluntati repugnat punitus', 'eo quod voluntati repugnat punitus'), 'punished with what is repugnant to their will', 'things punished with what is repugnant to their will').
st_adjective(resisting_by_will_what_is_or_is_not, la('voluntate renitens ad id quod est vel non est', 'voluntate renitens ad id quod est vel non est', 'voluntate renitens ad id quod est vel non est'), 'such as to resist by will what is or is not', 'thing resisting by will what is or is not').
st_adjective(restorable_through_another, la('per alium reparabilis', 'per alium reparabilis', 'per alium reparabilis'), 'restorable through another', 'thing restorable through another').
st_adjective(retaining_the_sin_by_which_he_first_sinned, la('peccatum quo primo peccavit retinens', 'peccatum quo primo peccavit retinens', 'peccatum quo primo peccavit retinens'), 'such as to retain the sin by which he first sinned', 'thing retaining the sin by which he first sinned').
st_adjective(set_over_men_in_the_order_of_nature, la('ordine naturae hominibus praelatus', 'ordine naturae hominibus praelatus', 'ordine naturae hominibus praelatus'), 'set over men in the order of nature', 'things set over men in the order of nature').
st_adjective(sinning_more_gravely_than_man, la('gravius quam homo peccans', 'gravius quam homo peccans', 'gravius quam homo peccans'), 'such as to sin more gravely than man', 'thing sinning more gravely than man').
st_adjective(sorrowing_for_evil, la('de malo dolens', 'de malo dolens', 'de malo dolens'), 'such as to sorrow for evil', 'thing sorrowing for evil').
st_adjective(sorrowing_for_the_evil_of_sin_on_account_of_the_sin, la('de malo culpae propter se dolens', 'de malo culpae propter se dolens', 'de malo culpae propter se dolens'), 'such as to sorrow for the evil of sin on account of the sin', 'thing sorrowing for the evil of sin on account of the sin').
st_adjective(whose_pride_ascends_continually, la('cuius superbia ascendit semper', 'cuius superbia ascendit semper', 'cuius superbia ascendit semper'), 'such that their pride ascends continually', 'things whose pride ascends continually').
st_sense(sensus(aliquo_modo_per_quaedam_temporalia_effecta), 'aliquo modo, per quaedam temporalia effecta', 'in some way, through certain temporal effects').
st_sense(sensus(de_actu_ex_voluntate_deliberata_procedente), 'de actu ex voluntate deliberata procedente', 'of the act that comes of deliberate will').
st_sense(sensus(de_actu_naturali), 'de actu naturali', 'of the natural act').
st_sense(sensus(de_diversis), 'de diversis', 'about different things').
st_sense(sensus(de_eodem), 'de eodem', 'about the same thing').
st_sense(sensus(de_dolore_de_malo_culpae_propter_se), 'de dolore de malo culpae propter se', 'of sorrow for the evil of sin on its own account').
st_sense(sensus(de_dolore_de_malo_poenae_vel_culpae_propter_poenam), 'de dolore de malo poenae, vel de malo culpae propter poenam', 'of sorrow for the evil of punishment, or for the evil of sin on account of the punishment').
st_sense(sensus(de_his_qui_poenitentiae_capaces_non_sunt), 'de his qui poenitentiae capaces non sunt', 'of those who are not capable of repentance').
st_sense(sensus(de_libero_arbitrio_hominis_flexibili_et_ante_et_post_electionem), 'de libero arbitrio hominis, quod flexibile est ad oppositum et ante electionem et post', 'of man\'s free choice, which is flexible to the opposite both before and after choice').
st_sense(sensus(de_libero_arbitrio_secundum_modum_et_conditionem_naturae_angelicae), 'de libero arbitrio secundum modum et conditionem naturae angelicae', 'of free choice according to the manner and condition of the angelic nature').
st_sense(sensus(de_poenitentibus), 'de poenitentibus', 'of those who repent').
st_sense(sensus(de_timore_dei_cohibente_a_peccato), 'de timore Dei cohibente a peccato', 'of the fear of God that restrains from sin').
st_sense(sensus(de_timore_mali_futuri), 'de timore mali futuri', 'of the fear of future evil').
st_sense(sensus(perfecte_et_per_certitudinem), 'perfecte et per certitudinem', 'perfectly and with certainty').
st_sense(sensus(quantum_ad_alligationem_actualem_igni_gehennali), 'quantum ad alligationem actualem igni gehennali', 'as to actual confinement in the fire of hell').
st_sense(sensus(quantum_ad_appetitum), 'quantum ad appetitum', 'as to desire').
st_sense(sensus(quantum_ad_cognitionem_dei_quae_eis_competit_ex_natura), 'quantum ad cognitionem Dei quae eis competit ex natura', 'as to the knowledge of God that belongs to them from nature').
st_sense(sensus(quantum_ad_hoc_quod_credat_se_posse_obtinere), 'quantum ad hoc quod credat se posse obtinere', 'as to his believing that he can obtain it').
st_sense(sensus(quantum_ad_hominem_cui_substantiae_separatae_sunt_superiores), 'quantum ad hominem, cui substantiae separatae sunt ordine naturae superiores', 'as to man, above whom the separated substances are in the order of nature').
st_sense(sensus(quantum_ad_poenam_ignis_quam_secum_portant), 'quantum ad poenam ignis Gehennae, quam secum portant quocumque vadant', 'as to the punishment of the fire of hell, which they carry with them wherever they go').
st_sense(sensus(quantum_ad_substantiam_dei_et_cognitionem_per_gratiam), 'quantum ad substantiam Dei et cognitionem quae est per gratiam', 'as to God\'s substance and the knowledge that is by grace').
st_sense(sensus(quantum_ad_substantiam_separatam_cui_est_connaturale), 'quantum ad substantiam separatam, cui cognoscere substantiam separatam est connaturale', 'as to a separated substance, to which knowing a separated substance is connatural').
st_sense(sensus(quasi_afficiens_alterando_naturam), 'quasi afficiens alterando naturam', 'as affecting the nature by changing it').
st_sense(sensus(quasi_afficiens_voluntatem_contristando), 'quasi afficiens voluntatem contristando', 'as affecting the will by saddening it').

%   ---------------------------------------------------------------- I q.65

st_noun(corporeal_creature, 'creatura corporalis', f, 'corporeal creature', a).
st_noun(corporeal_form, 'forma corporalis', f, 'corporeal form', a).
st_noun(first_corporeal_form, 'forma corporalis quam corpora in prima productione habuerunt', f, 'corporeal form that bodies had in their first production', a).
st_noun(generated_corporeal_form, 'forma corporalis rei generatae', f, 'corporeal form of a generated thing', a).
st_noun(a_finite_effect, 'effectus finitus', m, 'finite effect', a).
st_noun(a_form_by_participation, 'forma per participationem', f, 'form had by participation', a).
st_noun(a_form_of_matter_serving_the_angels_at_their_nod, 'forma materiae Angelis ad nutum servientis', f, 'form of a matter that serves the angels at their nod', a).
st_noun(a_part_of_the_universe, 'pars universi', f, 'part of the universe', a).
st_adjective(reduced_to_what_is_such_by_its_essence, la('reductus ad id quod est per essentiam', 'reducta ad id quod est per essentiam', 'reductum ad id quod est per essentiam'), 'reduced to what is such by its essence', 'thing reduced to what is such by its essence').
st_adjective(arranged_by_chance, la('a casu dispositus', 'a casu dispositus', 'a casu dispositus'), 'arranged by chance', 'thing arranged by chance').
st_adjective(caused_by_a_composite_agent_moved_by_a_spiritual_substance, la('ab agente composito quod a substantia spirituali movetur causatus', 'ab agente composito quod a substantia spirituali movetur causatus', 'ab agente composito quod a substantia spirituali movetur causatus'), 'caused by a composite agent moved by a spiritual substance', 'thing caused by a composite agent moved by a spiritual substance').
st_adjective(caused_by_the_heavenly_bodies, la('a corporibus caelestibus causatus', 'a corporibus caelestibus causatus', 'a corporibus caelestibus causatus'), 'caused by the heavenly bodies', 'thing caused by the heavenly bodies').
st_adjective(coming_from_the_forms_that_are_without_matter, la('a formis quae sunt sine materia veniens', 'a formis quae sunt sine materia veniens', 'a formis quae sunt sine materia veniens'), 'such as to come from the forms that are without matter', 'thing coming from the forms that are without matter').
st_adjective(continuing_for_ever, la('in aeternum perseverans', 'in aeternum perseverans', 'in aeternum perseverans'), 'such as to continue for ever', 'thing continuing for ever').
st_adjective(created_that_it_might_be, la('creatus ut esset', 'creatus ut esset', 'creatus ut esset'), 'created that it might be', 'thing created that it might be').
st_adjective(derived_from_spiritual_substances_as_moving_to_forms, la('a substantiis spiritualibus tanquam moventibus ad formas derivatus', 'a substantiis spiritualibus tanquam moventibus ad formas derivatus', 'a substantiis spiritualibus tanquam moventibus ad formas derivatus'), 'derived from spiritual substances as moving to forms', 'thing derived from spiritual substances as moving to forms').
st_adjective(first_produced_by_creation, la('primo per creationem productus', 'primo per creationem productus', 'primo per creationem productus'), 'first produced by creation', 'thing first produced by creation').
st_adjective(further_removed_from_god_than_spiritual_creatures, la('magis a Deo distans quam creaturae spirituales', 'magis a Deo distans quam creaturae spirituales', 'magis a Deo distans quam creaturae spirituales'), 'further removed from God than spiritual creatures', 'thing further removed from God than spiritual creatures').
st_adjective(given_without_any_change_from_potency_to_act, la('absque transmutatione de potentia in actum datus', 'absque transmutatione de potentia in actum datus', 'absque transmutatione de potentia in actum datus'), 'given without any change from potency to act', 'thing given without any change from potency to act').
st_adjective(good_by_its_nature, la('secundum suam naturam bonus', 'secundum suam naturam bonus', 'secundum suam naturam bonus'), 'good by its nature', 'thing good by its nature').
st_adjective(having_being_common_to_all_things_however_diverse, la('esse habens quod communiter invenitur in omnibus rebus quantumcumque diversis', 'esse habens quod communiter invenitur in omnibus rebus quantumcumque diversis', 'esse habens quod communiter invenitur in omnibus rebus quantumcumque diversis'), 'such as to have the being common to all things however diverse', 'thing having the being common to all things however diverse').
st_adjective(having_being_only_as_the_composite_has_being_by_it, la('esse non habens nisi quia compositum per eum esse habet', 'esse non habens nisi quia compositum per eum esse habet', 'esse non habens nisi quia compositum per eum esse habet'), 'such as to have being only as the composite has being by it', 'thing having being only as the composite has being by it').
st_adjective(having_its_being_from_the_one_principle_of_being, la('esse habens ab uno essendi principio', 'esse habens ab uno essendi principio', 'esse habens ab uno essendi principio'), 'such as to have its being from the one principle of being', 'thing having its being from the one principle of being').
st_adjective(made_because_it_is_good_that_it_be, la('ideo factus quia bonum est ipsum esse', 'ideo factus quia bonum est ipsum esse', 'ideo factus quia bonum est ipsum esse'), 'made because it is good that it be', 'thing made because it is good that it be').
st_adjective(made_for_the_goodness_of_god, la('propter Dei bonitatem factus', 'propter Dei bonitatem factus', 'propter Dei bonitatem factus'), 'made for the goodness of God', 'thing made for the goodness of God').
st_adjective(made_for_the_spiritual_creature, la('propter creaturam spiritualem factus', 'propter creaturam spiritualem factus', 'propter creaturam spiritualem factus'), 'made for the spiritual creature', 'thing made for the spiritual creature').
st_adjective(made_on_account_of_movements_of_free_choice, la('propter motus liberi arbitrii factus', 'propter motus liberi arbitrii factus', 'propter motus liberi arbitrii factus'), 'made on account of movements of free choice', 'thing made on account of movements of free choice').
st_adjective(made_to_punish_the_sin_of_spiritual_creatures, la('ad poenam creaturae spiritualis peccantis factus', 'ad poenam creaturae spiritualis peccantis factus', 'ad poenam creaturae spiritualis peccantis factus'), 'made to punish the sin of spiritual creatures', 'thing made to punish the sin of spiritual creatures').
st_adjective(ordered_by_divine_wisdom_as_lower_to_higher, la('per divinam sapientiam ut inferius ad superius ordinatus', 'per divinam sapientiam ut inferius ad superius ordinatus', 'per divinam sapientiam ut inferius ad superius ordinatus'), 'ordered by divine wisdom as lower to higher', 'thing ordered by divine wisdom as lower to higher').
st_adjective(ordered_to_god_as_end_by_representing_his_goodness, la('in Deum sicut in finem ordinatus inquantum divinam bonitatem repraesentat', 'in Deum sicut in finem ordinatus inquantum divinam bonitatem repraesentat', 'in Deum sicut in finem ordinatus inquantum divinam bonitatem repraesentat'), 'ordered to God as end by representing His goodness', 'thing ordered to God as end by representing His goodness').
st_adjective(poured_into_matter_by_the_angels, la('ab Angelis materiae influxus', 'ab Angelis materiae influxus', 'ab Angelis materiae influxus'), 'poured into matter by the angels', 'thing poured into matter by the angels').
st_adjective(produced_by_god_through_the_medium_of_the_angels, la('a Deo mediantibus Angelis productus', 'a Deo mediantibus Angelis productus', 'a Deo mediantibus Angelis productus'), 'produced by God through the medium of the angels', 'thing produced by God through the medium of the angels').
st_adjective(produced_immediately_by_god, la('immediate a Deo productus', 'immediate a Deo productus', 'immediate a Deo productus'), 'produced immediately by God', 'thing produced immediately by God').
st_adjective(produced_with_nothing_presupposed, la('nullo praesupposito productus', 'nullo praesupposito productus', 'nullo praesupposito productus'), 'produced with nothing presupposed', 'thing produced with nothing presupposed').
st_adjective(producible_by_the_finite_power_of_a_spiritual_creature, la('per finitam virtutem spiritualis creaturae producibilis', 'per finitam virtutem spiritualis creaturae producibilis', 'per finitam virtutem spiritualis creaturae producibilis'), 'producible by the finite power of a spiritual creature', 'thing producible by the finite power of a spiritual creature').
st_adjective(representing_the_divine_being_and_its_goodness, la('divinum esse et bonitatem eius repraesentans', 'divinum esse et bonitatem eius repraesentans', 'divinum esse et bonitatem eius repraesentans'), 'such as to represent the divine being and its goodness', 'thing representing the divine being and its goodness').
st_adjective(signified_by_the_heaven_and_earth_god_created_in_the_beginning, la('per caelum et terram quae in principio creavit Deus intellectus', 'per caelum et terram quae in principio creavit Deus intellectus', 'per caelum et terram quae in principio creavit Deus intellectus'), 'signified by the heaven and earth God created in the beginning', 'thing signified by the heaven and earth God created in the beginning').
st_adjective(the_cause_of_diverse_things_by_his_wisdom, la('diversorum productorum causa per suam sapientiam', 'diversorum productorum causa per suam sapientiam', 'diversorum productorum causa per suam sapientiam'), 'the cause of diverse things by His wisdom', 'cause of diverse things by His wisdom').
st_adjective(unequal_to_spiritual_creatures, la('spiritualibus inaequalis', 'spiritualibus inaequalis', 'spiritualibus inaequalis'), 'unequal to spiritual creatures', 'thing unequal to spiritual creatures').
st_adjective(withdrawing_from_god, la('a Deo retrahens', 'a Deo retrahens', 'a Deo retrahens'), 'such as to withdraw from God', 'thing withdrawing from God').
st_sense(sensus(a_rationibus_in_mente_divina_vel_ab_angelis_per_motum), 'a rationibus rerum in mente divina, vel ab Angelis per motum', 'from the types of things in the divine mind, or from the angels by movement').
st_sense(sensus(ab_angelis_per_influxum), 'ab Angelis per influxum', 'from the angels by influx').
st_sense(sensus(ex_culpa_eorum_qui_insipienter_eis_utuntur), 'ex culpa eorum qui insipienter eis utuntur', 'by the fault of those who use them foolishly').
st_sense(sensus(hoc_modo_ut_nihil_praesupponatur), 'hoc modo ut nihil praesupponatur', 'in such a way that nothing is presupposed').
st_sense(sensus(in_prima_rerum_institutione), 'in prima rerum institutione', 'in the first institution of things').
st_sense(sensus(in_retribuendo), 'in retribuendo', 'in retribution').
st_sense(sensus(influendo), 'influendo', 'by pouring in').
st_sense(sensus(movendo), 'movendo', 'by moving').
st_sense(sensus(quantum_est_de_se), 'quantum est de se', 'of themselves').
st_sense(sensus(secundum_formam_vel_ut_sunt_hominis_praemia), 'secundum formam substantialem, vel secundum quod sunt hominis praemia', 'as to their substantial form, or as they are man\'s rewards').
st_sense(sensus(secundum_materiam), 'secundum materiam', 'as to matter').
st_sense(sensus(si_aliquid_praesupponatur), 'si aliquid praesupponatur', 'if something is presupposed').
st_sense(sensus(ut_diversi_gradus_in_creaturis_constituantur), 'ita quod ex divina sapientia diversi gradus in creaturis constituuntur', 'such that by the divine wisdom diverse grades are constituted in creatures').
st_sense(sensus(ut_una_creatura_creetur_ab_alia), 'ut una creatura creetur ab alia', 'such that one creature is created by another').

%   ---------------------------------------------------------------- I q.66

st_name(caelum_empyreum, 'caelum Empyreum', 'the empyrean heaven').
st_name(locus, 'locus', 'place').
st_name(materia_informis, 'materia informis', 'formless matter').
st_noun(a_being_in_act_without_act, 'ens actu sine actu', n, 'being in act without act', a).
st_noun(a_being_in_potency_by_what_it_is, 'ens in potentia secundum id quod est', n, 'being in potency by what it is', a).
st_noun(a_bodily_place, 'locus corporeus', m, 'bodily place', a).
st_noun(a_sensible_body, 'corpus sensibile', n, 'sensible body', a).
st_noun(a_work_of_nature, 'opus naturae', n, 'work of nature', a).
st_noun(an_effect_proving_imperfection_in_its_agent, 'effectus imperfectioni agentis attestans', m, 'effect proving imperfection in its agent', an).
st_noun(matter_considered_in_itself, 'materia in se considerata', f, 'matter considered in itself', none).
st_noun(the_accident_in_the_sacrament_of_the_altar, 'accidens in sacramento altaris', n, 'accident in the Sacrament of the Altar', the).
st_noun(the_body_in_which_bodily_glory_began_from_the_beginning, 'corpus in quo a principio corporalis gloria inchoata est', n, 'body in which bodily glory began from the beginning', the).
st_noun(the_heaven_god_created_in_the_beginning, 'caelum quod in principio creavit Deus', n, 'heaven that God created in the beginning', the).
st_noun(the_measure_of_the_duration_of_formless_matter, 'mensura durationis materiae informis', f, 'measure of the duration of formless matter', the).
st_noun(the_measure_of_the_movement_of_the_firmament, 'numerus motus firmamenti', m, 'measure of the firmament\'s movement', the).
st_noun(one_matter_of_all_corporeal_things, 'una materia omnium corporalium', f, 'one matter of all corporeal things', the).
st_adjective(able_to_be_made_by_god_to_be_in_act_without_form, la('a Deo fieri potens ut sit in actu sine forma', 'a Deo fieri potens ut sit in actu sine forma', 'a Deo fieri potens ut sit in actu sine forma'), 'able to be made by God to be in act without form', 'thing able to be made by God to be in act without form').
st_adjective(able_to_produce_a_perfect_thing_at_once, la('statim rem perfectam producere potens', 'statim rem perfectam producere potens', 'statim rem perfectam producere potens'), 'able to produce a perfect thing at once', 'thing able to produce a perfect thing at once').
st_adjective(acting_and_acted_upon_mutually_with_the_elements, la('cum elementis agens et patiens ad invicem', 'cum elementis agens et patiens ad invicem', 'cum elementis agens et patiens ad invicem'), 'such as to act and be acted upon mutually with the elements', 'thing acting and acted upon mutually with the elements').
st_adjective(assigned_to_contemplation, la('contemplationi deputatus', 'contemplationi deputatus', 'contemplationi deputatus'), 'assigned to contemplation', 'thing assigned to contemplation').
st_adjective(called_invisible_or_void_as_considered_in_itself, la('in se consideratus invisibilis vel inanis dictus', 'in se consideratus invisibilis vel inanis dictus', 'in se consideratus invisibilis vel inanis dictus'), 'called invisible or void as considered in itself', 'thing called invisible or void as considered in itself').
st_adjective(corruptible_by_nature, la('per naturam corruptibilis', 'per naturam corruptibilis', 'per naturam corruptibilis'), 'corruptible by nature', 'thing corruptible by nature').
st_adjective(counted_among_the_first_created_things, la('inter primo creata computatus', 'inter primo creata computatus', 'inter primo creata computatus'), 'counted among the first created things', 'thing counted among the first created things').
st_adjective(created_at_the_beginning_of_time, la('in principio temporis creatus', 'in principio temporis creatus', 'in principio temporis creatus'), 'created at the beginning of time', 'thing created at the beginning of time').
st_adjective(created_before_time, la('carens temporibus', 'carens temporibus', 'carens temporibus'), 'created before time was', 'thing created before time was').
st_adjective(created_together_with_formless_matter, la('materiae informi concreatus', 'materiae informi concreatus', 'materiae informi concreatus'), 'created together with formless matter', 'thing created together with formless matter').
st_adjective(created_under_one_common_form, la('sub forma una communi creatus', 'sub forma una communi creatus', 'sub forma una communi creatus'), 'created under one common form', 'thing created under one common form').
st_adjective(divided_by_day_and_night_from_the_beginning, la('a principio per diem et noctem divisus', 'a principio per diem et noctem divisus', 'a principio per diem et noctem divisus'), 'divided by day and night from the beginning', 'thing divided by day and night from the beginning').
st_adjective(existing_without_a_subject_by_the_power_of_god, la('virtute divina sine subiecto existens', 'virtute divina sine subiecto existens', 'virtute divina sine subiecto existens'), 'such as to exist without a subject by the power of God', 'thing existing without a subject by the power of God').
st_adjective(formless_before_its_formation_in_time, la('tempore ante suam formationem informis', 'tempore ante suam formationem informis', 'tempore ante suam formationem informis'), 'formless before its formation in time', 'thing formless before its formation in time').
st_adjective(formless_in_a_way_and_afterwards_formed_and_distinguished, la('quodammodo informis et postmodum formatus et distinctus', 'quodammodo informis et postmodum formatus et distinctus', 'quodammodo informis et postmodum formatus et distinctus'), 'formless in a way and afterwards formed and distinguished', 'thing formless in a way and afterwards formed and distinguished').
st_adjective(having_a_general_relation_to_things, la('generalem habitudinem ad res habens', 'generalem habitudinem ad res habens', 'generalem habitudinem ad res habens'), 'such as to have a general relation to things', 'thing having a general relation to things').
st_adjective(having_influence_on_the_lower_bodies, la('influentiam in inferiora corpora habens', 'influentiam in inferiora corpora habens', 'influentiam in inferiora corpora habens'), 'such as to have influence on the lower bodies', 'thing having influence on the lower bodies').
st_adjective(having_matter_in_potency_to_the_form_of_a_corruptible_body, la('materiam in potentia ad formam corruptibilis corporis habens', 'materiam in potentia ad formam corruptibilis corporis habens', 'materiam in potentia ad formam corruptibilis corporis habens'), 'such as to have matter in potency to the form of a corruptible body', 'thing having matter in potency to the form of a corruptible body').
st_adjective(having_matter_in_potency_to_the_form_of_an_element, la('materiam in potentia ad formam elementi habens', 'materiam in potentia ad formam elementi habens', 'materiam in potentia ad formam elementi habens'), 'such as to have matter in potency to the form of an element', 'thing having matter in potency to the form of an element').
st_adjective(having_the_same_form_of_corporeity_as_the_elements, la('eandem formam corporeitatis cum elementis habens', 'eandem formam corporeitatis cum elementis habens', 'eandem formam corporeitatis cum elementis habens'), 'such as to have the same form of corporeity as the elements', 'thing having the same form of corporeity as the elements').
st_adjective(having_the_same_matter_as_the_elements, la('eandem materiam cum elementis habens', 'eandem materiam cum elementis habens', 'eandem materiam cum elementis habens'), 'such as to have the same matter as the elements', 'thing having the same matter as the elements').
st_adjective(having_the_same_specific_form_as_the_elements, la('eandem formam qua corpora distinguuntur cum elementis habens', 'eandem formam qua corpora distinguuntur cum elementis habens', 'eandem formam qua corpora distinguuntur cum elementis habens'), 'such as to have the same distinguishing form as the elements', 'thing having the same distinguishing form as the elements').
st_adjective(one_in_genus_with_the_elements, la('unum genere cum elementis', 'unum genere cum elementis', 'unum genere cum elementis'), 'one in genus with the elements', 'thing one in genus with the elements').
st_adjective(only_in_potency, la('solum in potentia', 'solum in potentia', 'solum in potentia'), 'only in potency', 'thing only in potency').
st_adjective(producing_being_in_act_out_of_nothing, la('ens actu ex nihilo producens', 'ens actu ex nihilo producens', 'ens actu ex nihilo producens'), 'such as to produce being in act out of nothing', 'thing producing being in act out of nothing').
st_adjective(shining_so_as_to_light_the_air_always, la('ita lucidus ut aer continue illuminaretur', 'ita lucidus ut aer continue illuminaretur', 'ita lucidus ut aer continue illuminaretur'), 'so luminous as to light the air constantly', 'thing so luminous as to light the air constantly').
st_adjective(signified_by_the_earth_void_and_empty, la('per terram inanem et vacuam significatus', 'per terram inanem et vacuam significatus', 'per terram inanem et vacuam significatus'), 'signified by the earth void and empty', 'thing signified by the earth void and empty').
st_adjective(such_that_the_forms_that_follow_are_accidents, la('talis ut sequentes formae essent accidentia', 'talis ut sequentes formae essent accidentia', 'talis ut sequentes formae essent accidentia'), 'such that the forms that follow are accidents', 'thing such that the forms that follow are accidents').
st_adjective(understood_in_act, la('intellectum in actu', 'intellectum in actu', 'intellectum in actu'), 'understood in act', 'thing understood in act').
st_adjective(understood_in_the_empyrean_heaven_containing_all, la('in caelo Empyreo omnia continente intellectus', 'in caelo Empyreo omnia continente intellectus', 'in caelo Empyreo omnia continente intellectus'), 'understood in the empyrean heaven containing all', 'thing understood in the empyrean heaven containing all').
st_adjective(wholly_luminous, la('totus lucidus', 'tota lucida', 'totum lucidum'), 'wholly luminous', 'thing wholly luminous').
st_adjective(wholly_form_and_act, la('totum forma et actus', 'totum forma et actus', 'totum forma et actus'), 'wholly form and act', 'thing wholly form and act').
st_sense(sensus(duratione), 'duratione', 'in duration').
st_sense(sensus(in_ultima_consummatione_gloriae), 'in ultima consummatione gloriae', 'in the final consummation of glory').
st_sense(sensus(influendo_aliquid_fixum_et_stabile), 'influendo aliquid fixum et stabile', 'by giving something fixed and stable').
st_sense(sensus(influendo_aliquid_transiens_per_motum), 'influendo aliquid transiens et adveniens per motum', 'by giving something that comes and goes by movement').
st_sense(sensus(inquantum_hic_motus_est_primus_motuum), 'inquantum hic motus est primus motuum', 'in so far as this movement is the first movement').
st_sense(sensus(origine_seu_natura), 'origine seu natura', 'by origin or nature').
st_sense(sensus(propter_congruitatem), 'propter congruitatem', 'as congruous').
st_sense(sensus(propter_necessitatem), 'propter necessitatem', 'as necessary').
st_sense(sensus(secundum_logicam_considerationem), 'secundum logicam considerationem', 'logically considered').
st_sense(sensus(secundum_statum_mundi), 'secundum ipsum statum mundi', 'in the present state of the world').
st_sense(sensus(si_genus_consideretur_physice), 'si genus consideretur physice', 'if genus is taken in a physical sense').
st_sense(sensus(unitate_materiae), 'unitate materiae', 'with the unity of matter').
st_sense(sensus(unitate_ordinis), 'unitate ordinis', 'with the unity of order').

%   ---------------------------------------------------------------- I q.67

st_name(lux, 'lux', 'light').
st_name(nomen_lucis, 'nomen lucis', 'the name "light"').
st_name(productio_lucis, 'productio lucis', 'the production of light').
st_name(sol, 'sol', 'the sun').
st_name(motus_circularis_caeli, 'motus circularis caeli', 'the circular movement of the heaven').
st_name(tenebrae_spirituales, 'tenebra spiritualis', 'spiritual darkness').
st_noun(a_division_from_a_darkness_not_then_existing_but_foreseen_or_from_unformed_creatures, 'divisio a tenebris non quae tunc essent sed praevisis, vel ab informitate creaturae non formatae', f, 'division from a darkness not then existing but foreseen, or from the formlessness of creatures not yet formed', a).
st_noun(a_local_movement_of_a_body, 'motus localis corporis', m, 'local movement of a body', a).
st_noun(a_sensible_quality, 'qualitas sensibilis', f, 'sensible quality', a).
st_noun(a_species_of_fire, 'species ignis', f, 'species of fire', a).
st_noun(a_substantial_form, 'forma substantialis', f, 'substantial form', a).
st_noun(an_active_quality_following_the_substantial_form_of_a_body, 'qualitas activa consequens formam substantialem alicuius corporis', f, 'active quality following the substantial form of a body', an).
st_noun(an_intelligible_name_of_god, 'nomen intelligibile Dei', n, 'intellectual name of God', an).
st_noun(the_production_of_an_accident, 'productio accidentis', f, 'production of an accident', the).
st_noun(the_production_of_that_by_which_all_other_things_are_made_manifest, 'productio eius per quod omnia alia manifestantur', f, 'production of that by which all other things are made manifest', the).
st_noun(the_production_of_that_without_which_there_can_be_no_day, 'productio eius sine quo non potest esse dies', f, 'production of that without which there can be no day', the).
st_noun(the_production_of_the_quality_of_the_first_body, 'productio qualitatis primi corporis', f, 'production of the quality of the first body', the).
st_noun(the_production_of_what_is_common_to_the_lower_and_higher_bodies, 'productio eius in quo communicant inferiora corpora cum superioribus', f, 'production of what is common to the lower and higher bodies', the).
st_noun(the_substantial_form_of_the_air_it_is_in, 'forma substantialis aeris in quo est', f, 'substantial form of the air it is in', the).
st_adjective(among_the_names_said_metaphorically_of_god, la('inter ea quae de Deo metaphorice dicuntur positum', 'inter ea quae de Deo metaphorice dicuntur positum', 'inter ea quae de Deo metaphorice dicuntur positum'), 'among the names said metaphorically of God', 'thing among the names said metaphorically of God').
st_adjective(carried_intersected_and_reflected, la('quae fertur, intersecatur et reflectitur', 'quae fertur, intersecatur et reflectitur', 'quod fertur, intersecatur et reflectitur'), 'carried intersected and reflected', 'thing carried intersected and reflected').
st_adjective(causing_natural_changes, la('transmutationes naturales causans', 'transmutationes naturales causans', 'transmutationes naturales causans'), 'such as to cause natural changes', 'thing causing natural changes').
st_adjective(causing_substantial_forms_in_lower_things, la('formas substantiales in istis inferioribus causans', 'formas substantiales in istis inferioribus causans', 'formas substantiales in istis inferioribus causans'), 'such as to cause substantial forms in lower things', 'thing causing substantial forms in lower things').
st_adjective(corrupted_when_the_air_grows_dark, la('aere obtenebrescente corrupta', 'aere obtenebrescente corrupta', 'aere obtenebrescente corrupta'), 'corrupted when the air grows dark', 'thing corrupted when the air grows dark').
st_adjective(denominating_the_air, la('aerem denominans', 'aerem denominans', 'aerem denominans'), 'such as to give its name to the air', 'thing giving its name to the air').
st_adjective(existing_in_the_beginning, la('in principio existens', 'in principio existens', 'in principio existens'), 'existing in the beginning', 'thing existing in the beginning').
st_adjective(extended_by_use_to_whatever_makes_manifest_in_any_knowledge, la('secundum usum ad omne quod facit manifestationem secundum quamcumque cognitionem extensum', 'secundum usum ad omne quod facit manifestationem secundum quamcumque cognitionem extensum', 'secundum usum ad omne quod facit manifestationem secundum quamcumque cognitionem extensum'), 'extended by use to whatever makes manifest in any knowledge', 'thing extended by use to whatever makes manifest in any knowledge').
st_adjective(first_imposed_to_signify_what_makes_manifest_to_the_sight, la('primo institutum ad significandum id quod facit manifestationem in sensu visus', 'primo institutum ad significandum id quod facit manifestationem in sensu visus', 'primo institutum ad significandum id quod facit manifestationem in sensu visus'), 'first imposed to signify what makes manifest to the sight', 'thing first imposed to signify what makes manifest to the sight').
st_adjective(fittingly_placed_on_the_first_day, la('convenienter in prima die posita', 'convenienter in prima die posita', 'convenienter in prima die posita'), 'fittingly placed on the first day', 'thing fittingly placed on the first day').
st_adjective(having_a_contrary, la('contrarium habens', 'contrarium habens', 'contrarium habens'), 'such as to have a contrary', 'thing having a contrary').
st_adjective(having_diverse_effects_according_to_the_natures_of_the_bodies_it_is_from, la('diversos effectus secundum diversas naturas corporum habens', 'diversos effectus secundum diversas naturas corporum habens', 'diversos effectus secundum diversas naturas corporum habens'), 'such as to have diverse effects according to the natures of the bodies it is from', 'thing having diverse effects according to the natures of the bodies it is from').
st_adjective(having_only_intentional_being, la('esse intentionale tantum habens', 'esse intentionale tantum habens', 'esse intentionale tantum habens'), 'such as to have only intentional being', 'thing having only intentional being').
st_adjective(holding_the_first_place_among_bodies, la('in corporibus primum locum tenens', 'in corporibus primum locum tenens', 'in corporibus primum locum tenens'), 'such as to hold the first place among bodies', 'thing holding the first place among bodies').
st_adjective(in_the_same_place_as_the_air, la('simul cum aere in eodem loco', 'simul cum aere in eodem loco', 'simul cum aere in eodem loco'), 'in the same place as the air', 'thing in the same place as the air').
st_adjective(instituted_on_the_first_day, la('primo die institutus', 'primo die institutus', 'primo die institutus'), 'instituted on the first day', 'thing instituted on the first day').
st_adjective(made_in_an_instant, la('in instanti', 'in instanti', 'in instanti'), 'made in an instant', 'thing made in an instant').
st_adjective(made_on_the_first_day, la('prima die factus', 'prima die factus', 'prima die factus'), 'made on the first day', 'thing made on the first day').
st_adjective(remaining_in_its_subject_after_the_agent_has_gone, la('in subiecto permanens postquam agens discesserit', 'in subiecto permanens postquam agens discesserit', 'in subiecto permanens postquam agens discesserit'), 'such as to remain in its subject after the agent has gone', 'thing remaining in its subject after the agent has gone').
st_adjective(said_properly_of_spiritual_things, la('proprie in spiritualibus dictum', 'proprie in spiritualibus dictum', 'proprie in spiritualibus dictum'), 'said properly of spiritual things', 'thing said properly of spiritual things').
st_adjective(said_properly_of_spiritual_things_as_extended_by_use, la('secundum usum loquentium proprie in spiritualibus dictum', 'secundum usum loquentium proprie in spiritualibus dictum', 'secundum usum loquentium proprie in spiritualibus dictum'), 'said properly of spiritual things as extended by use', 'thing said properly of spiritual things as extended by use').
st_adjective(said_properly_of_spiritual_things_in_its_first_imposition, la('secundum primam impositionem proprie in spiritualibus dictum', 'secundum primam impositionem proprie in spiritualibus dictum', 'secundum primam impositionem proprie in spiritualibus dictum'), 'said properly of spiritual things in its first imposition', 'thing said properly of spiritual things in its first imposition').
st_adjective(sensible_of_itself, la('per se sensibilis', 'per se sensibilis', 'per se sensibilis'), 'sensible of itself', 'thing sensible of itself').
st_adjective(signifying_whatever_makes_manifest, la('omne quod manifestat significans', 'omne quod manifestat significans', 'omne quod manifestat significans'), 'such as to signify whatever makes manifest', 'thing signifying whatever makes manifest').
st_sense(sensus(cum_non_fit_transmutatio_materiae), 'cum non fit transmutatio materiae ad susceptionem formae substantialis', 'when there is no change of matter towards a substantial form').
st_sense(sensus(cum_subiectum_transmutatur_ad_formam), 'cum materia recipit formam quam qualitas consequitur', 'when matter receives the form the quality follows').
st_sense(sensus(de_causa_instrumentali), 'de causa instrumentali', 'of an instrumental cause').
st_sense(sensus(de_causa_principali), 'de causa principali', 'of a principal cause').
st_sense(sensus(de_motibus_propriis_diversorum_corporum), 'de motibus propriis diversorum corporum', 'of the proper movements of the different bodies').
st_sense(sensus(de_motu_communi_toti_caelo), 'de motu communi toti caelo', 'of the movement common to the whole heaven').
st_sense(sensus(de_qualitate_primi_corporis_alterantis), 'de qualitate primi corporis alterantis', 'of the quality of the first body that causes alteration').
st_sense(sensus(de_qualitatibus_corporum_contrarietati_subiectorum), 'de qualitatibus corporum contrarietati subiectorum', 'of the qualities of bodies subject to contrariety').
st_sense(sensus(inter_formationes_accidentales), 'inter formationes secundum conditiones accidentales', 'among the formations as to accidental conditions').
st_sense(sensus(inter_omnia_creata), 'inter omnia creata', 'among all things created').
st_sense(sensus(pro_corpore_lucido_in_actu), 'pro corpore lucido in actu, scilicet pro igne', 'for a body actually luminous, namely fire').
st_sense(sensus(pro_igne_in_propria_materia), 'pro igne in propria materia', 'for fire in its own matter').
st_sense(sensus(pro_ipsa_luce), 'pro ipsa luce', 'for light itself').
st_sense(sensus(quantum_ad_specialem_et_determinatam_virtutem), 'quantum ad specialem et determinatam virtutem', 'as to its special and determinate power').
st_sense(sensus(quantum_ad_substantiam_solis), 'quantum ad substantiam solis', 'as to the substance of the sun').
st_sense(sensus(secundum_primam_impositionem), 'secundum primam impositionem', 'in its first imposition').
st_sense(sensus(secundum_usum_loquentium), 'secundum usum loquentium', 'in the common use of speech').

%   ---------------------------------------------------------------- I q.68

st_name(firmamentum, 'firmamentum', 'the firmament').
st_name(caelum, 'caelum', 'the heaven').
st_name(terra, 'terra', 'the earth').
st_name(aquae_supra_firmamentum, 'aquae supra firmamentum', 'the waters above the firmament').
st_name(aquae_supra_et_infra_firmamentum, 'aquae supra et infra firmamentum', 'the waters above and below the firmament').
st_noun(the_boundary_of_each_of_the_waters, 'terminus utrarumque aquarum', m, 'boundary of each of the waters', the).
st_adjective(existing_above_the_firmament, la('supra firmamentum existens', 'supra firmamentum existentes', 'supra firmamentum existens'), 'existing above the firmament', 'thing existing above the firmament').
st_adjective(heavy_by_nature, la('naturaliter gravis', 'naturaliter graves', 'naturaliter grave'), 'heavy by nature', 'thing heavy by nature').
st_adjective(fluid_by_nature, la('naturaliter fluidus', 'naturaliter fluidae', 'naturaliter fluidum'), 'fluid by nature', 'thing fluid by nature').
st_adjective(there_in_vain, la('frustra ibi existens', 'frustra ibi existentes', 'frustra ibi existens'), 'there in vain', 'thing there in vain').
st_adjective(divided_by_god_from_the_waters_under_the_firmament, la('a Deo ab aquis quae sub firmamento sunt divisus', 'a Deo ab aquis quae sub firmamento sunt divisae', 'a Deo ab aquis quae sub firmamento sunt divisum'), 'divided by God from the waters under the firmament', 'thing divided by God from the waters under the firmament').
st_adjective(affirmed_by_scripture_to_be_above_the_firmament, la('a Scriptura supra firmamentum esse dictus', 'a Scriptura supra firmamentum esse dictae', 'a Scriptura supra firmamentum esse dictum'), 'affirmed by scripture to be above the firmament', 'thing affirmed by scripture to be above the firmament').
st_adjective(bidden_to_praise_god_as_fire_and_hail_are, la('ad laudandum Deum invitatus sicut ignis et grando', 'ad laudandum Deum invitatae sicut ignis et grando', 'ad laudandum Deum invitatum sicut ignis et grando'), 'bidden to praise God as fire and hail are', 'thing bidden to praise God as fire and hail are').
st_adjective(rational_creatures, la('creatura rationalis', 'creaturae rationales', 'creatura rationalis'), 'rational creatures', 'rational creature').
st_adjective(serving_for_rain_or_the_daily_movement_or_to_temper_the_heat_of_the_heavens, la('ad pluvias vel ad motum diurnum vel ad contemperandum calorem caelestium corporum serviens', 'ad pluvias vel ad motum diurnum vel ad contemperandum calorem caelestium corporum servientes', 'ad pluvias vel ad motum diurnum vel ad contemperandum calorem caelestium corporum serviens'), 'such as to serve for rain, or the daily movement, or to temper the heat of the heavenly bodies', 'thing serving for rain, or the daily movement, or to temper the heat of the heavenly bodies').
st_adjective(of_one_species, la('eiusdem speciei', 'eiusdem speciei', 'eiusdem speciei'), 'of one species', 'thing of one species').
st_adjective(having_one_natural_place, la('unum locum naturalem habens', 'unum locum naturalem habentes', 'unum locum naturalem habens'), 'such as to have one natural place', 'thing having one natural place').
st_adjective(differing_in_species, la('specie differens', 'specie differentes', 'specie differens'), 'differing in species', 'thing differing in species').
st_adjective(made_on_the_second_day, la('secunda die factum', 'secunda die factum', 'secunda die factum'), 'made on the second day', 'thing made on the second day').
st_adjective(called_heaven_by_god, la('a Deo caelum vocatum', 'a Deo caelum vocatum', 'a Deo caelum vocatum'), 'called heaven by God', 'thing called heaven by God').
st_adjective(made_before_all_the_days, la('ante omnem diem factum', 'ante omnem diem factum', 'ante omnem diem factum'), 'made before all the days', 'thing made before all the days').
st_adjective(naturally_prior_to_the_water_and_the_earth, la('naturaliter prius aqua et terra', 'naturaliter prius aqua et terra', 'naturaliter prius aqua et terra'), 'naturally prior to the water and the earth', 'thing naturally prior to the water and the earth').
st_adjective(formed_out_of_matter_created_before_all_the_days, la('ex materia ante omnem diem creata formatum', 'ex materia ante omnem diem creata formatum', 'ex materia ante omnem diem creata formatum'), 'formed out of matter created before all the days', 'thing formed out of matter created before all the days').
st_adjective(said_by_scripture_to_be_made_on_the_second_day, la('a Scriptura secunda die factum esse dictum', 'a Scriptura secunda die factum esse dictum', 'a Scriptura secunda die factum esse dictum'), 'said by scripture to be made on the second day', 'thing said by scripture to be made on the second day').
st_adjective(formed_in_some_way_on_the_second_day, la('secunda die aliqualiter formatum', 'secunda die aliqualiter formatum', 'secunda die aliqualiter formatum'), 'formed in some way on the second day', 'thing formed in some way on the second day').
st_adjective(dividing_the_waters_from_the_waters, la('aquas ab aquis dividens', 'aquas ab aquis dividens', 'aquas ab aquis dividens'), 'such as to divide the waters from the waters', 'thing dividing the waters from the waters').
st_adjective(dividing_lower_transparent_bodies_from_higher, la('corpora inferiora diaphana a superioribus dividens', 'corpora inferiora diaphana a superioribus dividens', 'corpora inferiora diaphana a superioribus dividens'), 'such as to divide the lower transparent bodies from the higher', 'thing dividing the lower transparent bodies from the higher').
st_adjective(touched_by_waters_on_either_side, la('ex utraque parte ab aquis contactum', 'ex utraque parte ab aquis contactum', 'ex utraque parte ab aquis contactum'), 'touched by waters on either side', 'thing touched by waters on either side').
st_adjective(containing_several_distinct_heavens, la('plures caelos distinctos continens', 'plures caelos distinctos continens', 'plures caelos distinctos continens'), 'such as to contain several distinct heavens', 'thing containing several distinct heavens').
st_adjective(consisting_of_the_whole_of_its_matter, la('ex tota sua materia constans', 'ex tota sua materia constans', 'ex tota sua materia constans'), 'such as to consist of the whole of its matter', 'thing consisting of the whole of its matter').
st_adjective(said_of_many_by_one_common_notion, la('de pluribus secundum unam rationem communem dictum', 'de pluribus secundum unam rationem communem dictum', 'de pluribus secundum unam rationem communem dictum'), 'said of many by one common notion', 'thing said of many by one common notion').
st_adjective(spoken_of_by_scripture_as_heavens_of_heavens, la('a Scriptura caeli caelorum dictum', 'a Scriptura caeli caelorum dictum', 'a Scriptura caeli caelorum dictum'), 'spoken of by Scripture as heavens of heavens', 'thing spoken of by Scripture as heavens of heavens').
st_adjective(standing_to_the_earth_as_circumference_to_centre, la('ad terram se habens ut circumferentia ad centrum', 'ad terram se habens ut circumferentia ad centrum', 'ad terram se habens ut circumferentia ad centrum'), 'such as to stand to the earth as a circumference to its centre', 'thing standing to the earth as a circumference to its centre').
st_adjective(made_one_by_the_oneness_of_its_centre, la('per unitatem centri unum factum', 'per unitatem centri unum factum', 'per unitatem centri unum factum'), 'made one by the oneness of its centre', 'thing made one by the oneness of its centre').
st_adjective(having_sublimity_and_some_luminosity_in_all_its_kinds, la('sublimitatem et aliquam luminositatem in omnibus caelis habens', 'sublimitatem et aliquam luminositatem in omnibus caelis habens', 'sublimitatem et aliquam luminositatem in omnibus caelis habens'), 'such as to have sublimity and some luminosity in all its kinds', 'thing having sublimity and some luminosity in all its kinds').
st_sense(sensus(aequivoce), 'aequivoce', 'equivocally').
st_sense(sensus(de_aqua_elementari_spissa_circa_terram), 'de aqua elementari spissa, quae est circa terram', 'of the dense elemental water about the earth').
st_sense(sensus(de_aquis_tenuibus_circa_caelum_vel_de_materia_corporum), 'de aquis tenuibus circa caelum, vel de materia corporum quae per aquam intelligitur', 'of the rare waters about the heaven, or of the matter of bodies understood by water').
st_sense(sensus(eadem_ratione), 'eadem ratione', 'for the same purpose').
st_sense(sensus(non_eadem_ratione_sed_generationis_et_quietis), 'non eadem ratione, sed ut locus generationis et locus quietis', 'not for the same purpose, but as the place of generation and the place of rest').
st_sense(sensus(quantum_ad_aliquam_formationem), 'quantum ad aliquam formationem', 'as to some formation').
st_sense(sensus(quantum_ad_substantiam), 'quantum ad substantiam', 'as to substance').
st_sense(sensus(secundum_quod_dicitur_proprie_et_naturaliter), 'secundum quod caelum dicitur proprie et naturaliter', 'as heaven is said in its proper and natural sense').
st_sense(sensus(secundum_quod_importat_universitatem_creaturarum_corporalium), 'secundum quod importat universitatem creaturarum corporalium', 'as it means the whole of corporeal creatures').

%   ---------------------------------------------------------------- I q.69

st_name(congregatio_aquarum, 'congregatio aquarum', 'the gathering together of the waters').
st_name(omnes_aquae, 'omnes aquae', 'all the waters').
st_name(productio_plantarum, 'productio plantarum', 'the production of plants').
st_name(productio_mineralium, 'productio lapidum et metallorum', 'the production of stones and metals').
st_name(productio_spinarum_et_tribulorum, 'productio spinarum et tribulorum', 'the production of thorns and thistles').
st_noun(a_local_movement_natural_to_the_waters, 'motus localis aquis naturalis', m, 'local movement natural to the waters', a).
st_noun(a_work_perfected_by_local_movement_only, 'opus secundum solum motum localem perfectum', n, 'work perfected by local movement only', a).
st_noun(the_formation_of_the_lowest_body_by_its_uncovering, 'formatio ultimi corporis per hoc quod discooperta est aquis', f, 'formation of the lowest body by its uncovering', the).
st_noun(the_impression_of_the_forms_of_water_and_earth_on_formless_matter, 'impressio formarum aquae et terrae in materiam informem', f, 'impression of the forms of water and earth on formless matter', the).
st_noun(the_production_of_living_things, 'productio viventium', f, 'production of living things', the).
st_noun(the_removal_of_the_earths_want_of_comeliness, 'remotio informitatis terrae quae erat incomposita sive vacua', f, 'removal of the earth\'s want of comeliness', the).
st_adjective(belonging_to_the_curse_of_the_earth, la('ad maledictionem terrae pertinens', 'ad maledictionem terrae pertinens', 'ad maledictionem terrae pertinens'), 'belonging to the curse of the earth', 'thing belonging to the curse of the earth').
st_adjective(continuous_with_one_another, la('ad invicem continuatus', 'ad invicem continuatae', 'ad invicem continuatum'), 'in continuous contact with one another', 'thing in continuous contact with one another').
st_adjective(gathered_into_one_place, la('in unum locum congregatus', 'in unum locum congregatae', 'in unum locum congregatum'), 'gathered into one place', 'thing gathered into one place').
st_adjective(expressed_by_the_word_of_making, la('verbo factionis expressus', 'verbo factionis expressa', 'verbo factionis expressum'), 'expressed by the word of making', 'thing expressed by the word of making').
st_adjective(fittingly_placed_on_the_third_day, la('convenienter tertia die positus', 'convenienter tertia die posita', 'convenienter tertia die positum'), 'fittingly placed on the third day', 'thing fittingly placed on the third day').
st_adjective(fittingly_said_to_be_made_on_the_third_day, la('convenienter tertia die factus esse dictus', 'convenienter tertia die facta esse dicta', 'convenienter tertia die factum esse dictum'), 'fittingly said to be made on the third day', 'thing fittingly said to be made on the third day').
st_adjective(having_a_place_on_the_earth_to_gather_into, la('locum super terram habens in quo aquae congregari possent', 'locum super terram habens in quo aquae congregari possent', 'locum super terram habens in quo aquae congregari possent'), 'such as to have a place on the earth to be gathered into', 'thing having a place on the earth to be gathered into').
st_adjective(hidden_and_not_manifestly_distinct_from_the_earth, la('occultus et a terra non manifeste distinctus', 'occulta et a terra non manifeste distincta', 'occultum et a terra non manifeste distinctum'), 'hidden and not manifestly distinct from the earth', 'thing hidden and not manifestly distinct from the earth').
st_adjective(mentioned_in_the_formation_of_the_earth, la('in terrae formatione commemoratus', 'in terrae formatione commemorata', 'in terrae formatione commemoratum'), 'mentioned in the formation of the earth', 'thing mentioned in the formation of the earth').
st_adjective(named_at_the_beginning_of_creation, la('in principio suae creationis nominatus', 'in principio suae creationis nominata', 'in principio suae creationis nominatum'), 'named at the beginning of creation', 'thing named at the beginning of creation').
st_adjective(needing_no_divine_command, la('divino praecepto non indigens', 'divino praecepto non indigens', 'divino praecepto non indigens'), 'in need of no Divine command', 'thing in need of no Divine command').
st_adjective(said_by_scripture_to_be_on_the_third_day, la('a Scriptura tertia die factus esse dictus', 'a Scriptura tertia die facta esse dicta', 'a Scriptura tertia die factum esse dictum'), 'said by scripture to be on the third day', 'thing said by scripture to be on the third day').
st_sense(sensus(de_vita_manifesta_per_motum_et_sensum), 'de vita manifesta per motum localem et sensum', 'of life manifest by local movement and sense').
st_sense(sensus(de_vita_occulta_plantarum), 'de vita occulta plantarum', 'of the hidden life of plants').
st_sense(sensus(pro_arida_prout_distinguitur_contra_mare), 'pro arida, prout distinguitur contra mare', 'for the dry land as distinct from the sea').
st_sense(sensus(pro_materia_prima_vel_secundum_suam_naturam), 'pro materia prima, vel secundum suam naturam', 'for prime matter, or in respect of its nature').
st_sense(sensus(secundum_se_productarum), 'secundum se productarum', 'as produced in themselves').
st_sense(sensus(si_unus_locus_accipiatur_simpliciter), 'si unus locus accipiatur simpliciter', 'if one place is taken simply').
st_sense(sensus(si_unus_locus_sit_unus_terminus_vel_seorsum_a_terra), 'si unus locus sit unus terminus, scilicet mare, vel seorsum a terra sicca', 'if one place is one goal, the sea, or apart from the dry land').
st_sense(sensus(ut_homini_in_poenam_germinantium), 'ut homini in poenam germinantium', 'as springing up in punishment of man').

%   ---------------------------------------------------------------- I q.70

st_name(luna, 'luna', 'the moon').
st_name(productio_luminarium, 'productio luminarium', 'the production of the lights').
st_name(causa_productionis_luminarium, 'causa productionis luminarium', 'the cause assigned for the production of the lights').
st_name(distinctio_temporum, 'distinctio temporum et dierum', 'the distinction of seasons and days').
st_noun(a_cause_of_life, 'causa vitae', f, 'cause of life', a).
st_noun(a_cause_of_what_takes_place_here, 'causa eorum quae hic aguntur', f, 'cause of what takes place upon the earth', a).
st_noun(a_formation_by_the_conferring_of_a_determinate_power, 'formatio per collationem determinatae virtutis', f, 'formation by the conferring of a determinate power', a).
st_noun(a_giving_of_substantial_forms_to_matter_existing_before, 'datio formarum substantialium materiae prius existenti', f, 'giving of substantial forms to a matter existing before', a).
st_noun(a_setting_of_the_stars_in_the_higher_firmament, 'positio siderum in firmamento quantum ad superiorem partem', f, 'setting of the stars in the higher firmament', a).
st_noun(adornment_of_the_lower_bodies, 'ornamentum inferiorum corporum', n, 'adornment of the lower bodies', an).
st_noun(a_sign_of_bodily_changes_not_of_what_depends_on_free_will, 'signum corporalium transmutationum, non eorum quae dependent ex libero arbitrio', n, 'sign of changes effected in corporeal creatures, not of those depending on the free-will', a).
st_noun(light_of_heaven, 'luminare caeli', n, 'light of heaven', a).
st_noun(the_adornment_of_the_heaven, 'ornatus caeli', m, 'adornment of the heaven', the).
st_noun(the_production_of_light, 'productio lucis', f, 'production of light', the).
st_noun(the_production_of_the_causes_of_plants, 'productio causarum plantarum', f, 'production of the causes of plants', the).
st_noun(the_production_of_things_moving_in_the_heaven, 'productio rerum quae habent motum in caelo', f, 'production of things having movement in the heaven', the).
st_noun(the_usefulness_of_the_lights_to_men, 'utilitas luminarium ad homines', f, 'usefulness of the lights to men', the).
st_noun(one_of_the_two_great_lights, 'ex duobus magnis luminaribus unum', n, 'one of the two great lights', none).
st_noun(one_of_the_two_greatest_lights, 'ex duobus maximis luminaribus unum', n, 'one of the two greatest lights', none).
st_noun(a_light_whose_effect_is_more_felt_in_this_lower_world, 'luminare cuius effectus magis sentitur in istis inferioribus', n, 'light whose influence is more felt in this lower world', a).
st_adjective(agreeing_with_the_other_adornments_by_its_proper_movement, la('cum aliis quae ad ornatum pertinent secundum proprium motum conveniens', 'cum aliis quae ad ornatum pertinent secundum proprium motum conveniens', 'cum aliis quae ad ornatum pertinent secundum proprium motum conveniens'), 'in agreement by its proper movement with the other things that belong to adornment', 'thing agreeing by its proper movement with the other adornments').
st_adjective(animate_as_plants_and_animals, la('animatus eo modo quo plantae et animalia', 'animata eo modo quo plantae et animalia', 'animatum eo modo quo plantae et animalia'), 'animate in the way plants and animals are', 'thing animate in the way plants and animals are').
st_adjective(begun_on_the_first_day, la('a primo die incoeptus', 'a primo die incoepta', 'a primo die incoeptum'), 'begun on the first day', 'thing begun on the first day').
st_adjective(belonging_to_the_first_of_movables, la('ad primum mobile pertinens', 'ad primum mobile pertinens', 'ad primum mobile pertinens'), 'of the first of movables', 'thing belonging to the first of movables').
st_adjective(described_with_the_firmament_made_on_the_second_day, la('simul cum firmamento secunda die facto descriptus', 'simul cum firmamento secunda die facto descripta', 'simul cum firmamento secunda die facto descriptum'), 'described together with the firmament made on the second day', 'thing described together with the firmament made on the second day').
st_adjective(described_with_the_formation_of_the_body_it_is_fixed_in, la('simul cum formatione corporis cui inhaeret descriptus', 'simul cum formatione corporis cui inhaeret descripta', 'simul cum formatione corporis cui inhaeret descriptum'), 'described together with the formation of the body it is fixed in', 'thing described together with the formation of the body it is fixed in').
st_adjective(fittingly_described, la('convenienter descriptus', 'convenienter descripta', 'convenienter descriptum'), 'fittingly described', 'thing fittingly described').
st_adjective(fittingly_placed_on_the_fourth_day, la('convenienter quarta die positus', 'convenienter quarta die posita', 'convenienter quarta die positum'), 'fittingly placed on the fourth day', 'thing fittingly placed on the fourth day').
st_adjective(having_a_nobler_form_than_plants_and_animals, la('nobiliorem formam habens quam plantae et animalia', 'nobiliorem formam habens quam plantae et animalia', 'nobiliorem formam habens quam plantae et animalia'), 'of a nobler form than plants and animals', 'thing having a nobler form than plants and animals').
st_adjective(having_a_soul_united_to_it_for_operations_exercised_through_the_body, la('animam habens sibi unitam propter operationes quae mediante corpore exercentur', 'animam habens sibi unitam propter operationes quae mediante corpore exercentur', 'animam habens sibi unitam propter operationes quae mediante corpore exercentur'), 'such as to have a soul united to it for operations exercised through the body', 'thing having a soul united to it for operations exercised through the body').
st_adjective(made_for_seasons_days_and_years, la('in tempora et dies et annos factus', 'in tempora et dies et annos facta', 'in tempora et dies et annos factum'), 'made for seasons, and days, and years', 'thing made for seasons, and days, and years').
st_adjective(made_for_signs, la('in signa factus', 'in signa facta', 'in signa factum'), 'made for signs', 'thing made for signs').
st_adjective(made_full, la('plenus factus', 'plena facta', 'plenum factum'), 'made full', 'thing made full').
st_adjective(made_new, la('primus factus', 'prima facta', 'primum factum'), 'made new', 'thing made new').
st_adjective(made_to_give_light_upon_the_earth, la('factus ut illuminet terram', 'facta ut illuminet terram', 'factum ut illuminet terram'), 'made to give light upon the earth', 'thing made to give light upon the earth').
st_adjective(made_to_rule_the_night, la('factus ut praesit nocti', 'facta ut praesit nocti', 'factum ut praesit nocti'), 'made to rule the night', 'thing made to rule the night').
st_adjective(moved_by_a_living_substance, la('a substantia vivente motus', 'a substantia vivente mota', 'a substantia vivente motum'), 'moved by a living substance', 'thing moved by a living substance').
st_adjective(moved_by_an_apprehending_substance, la('ab aliqua substantia apprehendente motus', 'ab aliqua substantia apprehendente mota', 'ab aliqua substantia apprehendente motum'), 'moved by an apprehending substance', 'thing moved by an apprehending substance').
st_adjective(moved_by_an_intrinsic_principle, la('a principio intrinseco motus', 'a principio intrinseco mota', 'a principio intrinseco motum'), 'moved by an intrinsic principle', 'thing moved by an intrinsic principle').
st_adjective(moved_without_resting_in_an_end_attained, la('ita motus ut habito fine non quiescat', 'ita mota ut habito fine non quiescat', 'ita motum ut habito fine non quiescat'), 'so moved as not to rest in an end attained', 'thing so moved as not to rest in an end attained').
st_adjective(naturally_moved, la('naturaliter motus', 'naturaliter mota', 'naturaliter motum'), 'naturally moved', 'thing naturally moved').
st_adjective(nobler_than_the_bodies_of_plants_and_animals, la('nobilior quam corpora plantarum et animalium', 'nobilior quam corpora plantarum et animalium', 'nobilius quam corpora plantarum et animalium'), 'nobler than the bodies of plants and animals', 'thing nobler than the bodies of plants and animals').
st_adjective(nobler_than_the_earth, la('melior quam terra', 'melior quam terra', 'melius quam terra'), 'nobler than the earth', 'thing nobler than the earth').
st_adjective(of_service_to_men_as_regards_sight, la('hominibus utilis quantum ad visum', 'hominibus utilis quantum ad visum', 'hominibus utile quantum ad visum'), 'of service to men as regards sight', 'thing of service to men as regards sight').
st_adjective(of_service_to_men_as_regards_the_changes_of_the_seasons, la('hominibus utilis quantum ad vicissitudines temporum', 'hominibus utilis quantum ad vicissitudines temporum', 'hominibus utile quantum ad vicissitudines temporum'), 'of service to men as regards the changes of the seasons', 'thing of service to men as regards the changes of the seasons').
st_adjective(of_service_to_men_as_signs_of_the_weather, la('hominibus utilis quantum ad significationem pluviosi temporis vel sereni', 'hominibus utilis quantum ad significationem pluviosi temporis vel sereni', 'hominibus utile quantum ad significationem pluviosi temporis vel sereni'), 'of service to men as signs of fair or foul weather', 'thing of service to men as signs of fair or foul weather').
st_adjective(owed_a_place_before_the_production_of_plants, la('ante productionem plantarum ponendus', 'ante productionem plantarum ponenda', 'ante productionem plantarum ponendum'), 'owed a place before the production of plants', 'thing owed a place before the production of plants').
st_adjective(owed_to_the_first_day, la('primae diei debitus', 'primae diei debita', 'primae diei debitum'), 'owed to the first day', 'thing owed to the first day').
st_adjective(to_be_feared_as_a_sign, la('ut signum timendus', 'ut signum timenda', 'ut signum timendum'), 'to be feared as a sign', 'thing to be feared as a sign').
st_sense(sensus(de_causa_instrumentali_quae_agit_in_virtute_principalis_agentis), 'de causa instrumentali, quae agit in virtute principalis agentis', 'of an instrumental cause, acting in virtue of the principal agent').
st_sense(sensus(de_communi_distinctione_per_diem_et_noctem), 'de communi distinctione temporis per diem et noctem', 'of the general division of time into day and night').
st_sense(sensus(de_composito_ex_motore_et_mobili_secundum_contactum_virtutis), 'de composito ex motore et mobili secundum contactum virtutis', 'of what is composed of mover and moved by contact of power').
st_sense(sensus(de_composito_ex_motore_et_mobili_sicut_ex_forma_et_materia), 'de composito ex motore et mobili sicut ex forma et materia', 'of what is composed of mover and moved as of form and matter').
st_sense(sensus(de_principio_activo), 'de principio activo', 'of the active principle').
st_sense(sensus(de_principio_passivo), 'de principio passivo', 'of the passive principle').
st_sense(sensus(de_specialibus_distinctionibus_dierum_et_temporum_et_annorum), 'de specialibus distinctionibus dierum et temporum et annorum', 'of the particular distinctions of days and seasons and years').
st_sense(sensus(quantum_ad_rationem_formae), 'quantum ad rationem formae', 'with regard to the nature of form').
st_sense(sensus(secundum_efficaciam_et_virtutem), 'secundum efficaciam et virtutem', 'as to influence and power').
st_sense(sensus(secundum_quantitatem), 'secundum quantitatem', 'as to dimensions').
st_sense(sensus(secundum_quod_in_se_consideratur), 'secundum quod in se consideratur', 'considered in itself').
st_sense(sensus(secundum_quod_ordinatur_ad_integritatem_universi), 'secundum quod ordinatur ad integritatem universi', 'as ordained to the good of the universe').
st_sense(sensus(ut_causarum_a_quibus_plantae_primordialem_originem_habent), 'ut causarum a quibus plantae primordialem originem habent', 'as causes from which the plants originate primarily').
st_sense(sensus(ut_causarum_cooperantium_sicut_agricola), 'ut causarum cooperantium, sicut agricola', 'as causes cooperating, as the husbandman cooperates').
st_sense(sensus(ut_lux_determinatae_virtutis_ad_determinatos_effectus), 'ut lux determinatae virtutis ad determinatos effectus', 'as light with a definite power to produce determinate effects').
st_sense(sensus(ut_lux_secundum_communem_lucis_naturam), 'ut lux secundum communem lucis naturam', 'as light in general').

%   ---------------------------------------------------------------- I q.71

st_name(productio_piscium_et_avium, 'productio piscium et avium', 'the production of fishes and birds').
st_name(productio_avium, 'productio avium', 'the production of birds').
st_name(productio_piscium, 'productio piscium', 'the production of fishes').
st_noun(a_production_for_which_the_power_of_water_suffices, 'productio ad quam sufficit virtus aquae', f, 'production for which the power of water suffices', a).
st_noun(a_production_from_elemental_matter_by_the_word_of_god, 'productio ex materia elementari per verbum Dei', f, 'production from elemental matter by the Word of God', a).
st_noun(a_production_of_bodies_in_which_earth_predominates, 'productio corporum in quibus magis terra dominatur quam aqua', f, 'production of bodies in which earth predominates over water', a).
st_noun(a_production_of_things_moving_in_the_air, 'productio eorum quae motum habent in aere', f, 'production of things that move in the air', a).
st_noun(a_production_of_things_moving_in_the_lower_air, 'productio eorum quae motum habent in inferiori parte aeris', f, 'production of things that move in the lower part of the air', a).
st_noun(a_production_including_animals_that_walk_on_land, 'productio comprehendens animalia quae pedibus gradiuntur in terra', f, 'production including animals that walk on land', a).
st_noun(a_production_of_animals_less_perfect_than_land_animals, 'productio animalium imperfectiorum quam animalia terrestria', f, 'production of animals less perfect than land animals', a).
st_noun(the_adornment_of_the_intermediate_body, 'ornatus medii corporis', m, 'adornment of the intermediate body', the).
st_adjective(fittingly_said_to_be_brought_forth_by_the_waters, la('convenienter ab aquis productus esse dictus', 'convenienter ab aquis producta esse dicta', 'convenienter ab aquis productum esse dictum'), 'fittingly said to be brought forth by the waters', 'thing fittingly said to be brought forth by the waters').
st_adjective(fittingly_placed_on_the_fifth_day, la('convenienter quinta die positus', 'convenienter quinta die posita', 'convenienter quinta die positum'), 'fittingly placed on the fifth day', 'thing fittingly placed on the fifth day').
st_adjective(sufficiently_described_in_scripture, la('sufficienter in Scriptura designatus', 'sufficienter in Scriptura designata', 'sufficienter in Scriptura designatum'), 'sufficiently described in Scripture', 'thing sufficiently described in Scripture').
st_adjective(described_also_by_the_words_god_created_great_whales, la('etiam per verba, creavit Deus cete grandia, designatus', 'etiam per verba, creavit Deus cete grandia, designata', 'etiam per verba, creavit Deus cete grandia, designatum'), 'described also by the words "God created great whales"', 'thing described also by the words "God created great whales"').
st_adjective(described_with_mention_of_the_waters_and_the_firmament, la('cum mentione aquarum et firmamenti caeli descriptus', 'cum mentione aquarum et firmamenti caeli descripta', 'cum mentione aquarum et firmamenti caeli descriptum'), 'described with mention of the waters and the firmament of heaven', 'thing described with mention of the waters and the firmament of heaven').
st_adjective(owed_a_place_after_the_production_of_land_animals, la('post productionem animalium terrestrium ponendus', 'post productionem animalium terrestrium ponenda', 'post productionem animalium terrestrium ponendum'), 'owed a place after the production of land animals', 'thing owed a place after the production of land animals').
st_sense(sensus(si_corpora_considerentur_secundum_se), 'si corpora avium et piscium considerentur secundum se', 'if their bodies are considered in themselves').
st_sense(sensus(si_considerentur_secundum_quod_sunt_nata_moveri_talibus_motibus), 'si considerentur secundum quod sunt nata moveri talibus motibus', 'if considered as by nature constituted to move with certain specific motions').
st_sense(sensus(secundum_propriam_dignitatem), 'secundum propriam dignitatem', 'as to the superiority of the animals themselves').
st_sense(sensus(secundum_ordinem_corporum_quae_eis_ornantur), 'secundum ordinem corporum quae eis ornantur', 'as to the order of the bodies which they are set to adorn').

%   ---------------------------------------------------------------- I q.72

st_name(productio_animalium_terrestrium, 'productio animalium terrestrium', 'the production of land animals').
st_name(enumeratio_quadrupedum, 'enumeratio quadrupedum cum iumentis et bestiis', 'the enumeration of quadrupeds with cattle and beasts').
st_name(factio_hominis, 'factio hominis', 'the making of man').
st_name(productio_animalium_ex_corruptione_inanimatorum, 'productio animalium quae generantur ex corruptione rerum inanimatarum vel plantarum', 'the production of animals generated from the corruption of inanimate things or of plants').
st_name(productio_animalium_venenosorum, 'productio animalium venenosorum', 'the production of poisonous animals').
st_noun(a_production_of_things_that_are_themselves_living_souls, 'productio eorum quae sunt ipsa anima vivens', f, 'production of things that are themselves living souls', a).
st_noun(a_division_of_a_genus_against_its_species, 'divisio generis contra speciem', f, 'division of a genus against its species', a).
st_noun(an_addition_to_include_animals_falling_under_none_of_these_classes, 'additio ut comprehendantur animalia quae sub nullo horum comprehenduntur', f, 'addition made to include animals that fall under none of these classes', an).
st_noun(a_production_whose_mention_of_genus_and_species_denotes_the_generation_of_like_from_like, 'productio in qua mentio generis et speciei designat generationes similium ex similibus', f, 'production in which the mention of genus and species denotes the generation of like from like', a).
st_noun(a_production_of_animals_more_like_man_than_birds_and_fishes, 'productio animalium magis similium homini quam aves et pisces', f, 'production of animals more like man than birds and fishes', a).
st_noun(a_production_in_which_the_blessing_given_to_birds_and_fishes_is_understood, 'productio in qua intelligitur benedictio avibus et piscibus data', f, 'production in which the blessing given to birds and fishes is understood', a).
st_noun(a_generation_of_animals_from_putrefaction, 'generatio animalium ex putrefactione', f, 'generation of animals from putrefaction', a).
st_noun(a_generation_from_corruption, 'generatio ex corruptione', f, 'generation from corruption', a).
st_noun(a_generation_of_the_nobler_from_the_corruption_of_the_less_noble, 'generatio nobiliorum ex corruptione ignobiliorum', f, 'generation of the more perfect from the corruption of the less perfect', a).
st_noun(a_production_of_things_harmful_to_man, 'productio rerum homini noxiarum', f, 'production of things injurious to man', a).
st_noun(a_production_of_things_completing_the_integrity_of_the_universe, 'productio rerum quibus completur universitatis integritas', f, 'production of things necessary for the perfection of the universe', a).
st_noun(a_production_of_animals_whose_life_is_more_perfect_than_that_of_fishes, 'productio animalium quorum vita perfectior est quam piscium', f, 'production of animals whose life is more perfect than that of fishes', a).
st_noun(the_adornment_of_the_lowest_body, 'ornatus ultimi corporis', m, 'adornment of the lowest body', the).
st_adjective(fittingly_placed_on_the_sixth_day, la('convenienter sexta die positus', 'convenienter sexta die posita', 'convenienter sexta die positum'), 'fittingly placed on the sixth day', 'thing fittingly placed on the sixth day').
st_adjective(fittingly_described_by_the_words_let_the_earth_bring_forth_the_living_creature, la('convenienter per verba, producat terra animam viventem, descriptus', 'convenienter per verba, producat terra animam viventem, descripta', 'convenienter per verba, producat terra animam viventem, descriptum'), 'fittingly described by the words "Let the earth bring forth the living creature"', 'thing fittingly described by the words "Let the earth bring forth the living creature"').
st_adjective(described_with_mention_of_genus_and_species, la('cum mentione generis et speciei descriptus', 'cum mentione generis et speciei descripta', 'cum mentione generis et speciei descriptum'), 'described with mention of genus and species', 'thing described with mention of genus and species').
st_adjective(fittingly_described_with_mention_of_genus_and_species, la('convenienter cum mentione generis et speciei descriptus', 'convenienter cum mentione generis et speciei descripta', 'convenienter cum mentione generis et speciei descriptum'), 'fittingly described with mention of genus and species', 'thing fittingly described with mention of genus and species').
st_adjective(needing_to_be_expressly_said_to_be_blessed, la('indigens ut expresse benedici dicatur', 'indigens ut expresse benedici dicatur', 'indigens ut expresse benedici dicatur'), 'in need of being expressly said to be blessed', 'thing in need of being expressly said to be blessed').
st_adjective(fitting_to_the_first_institution_of_things, la('primae rerum institutioni conveniens', 'primae rerum institutioni conveniens', 'primae rerum institutioni conveniens'), 'compatible with the first formation of things', 'thing compatible with the first formation of things').
st_adjective(fittingly_made_before_sin, la('convenienter ante peccatum factus', 'convenienter ante peccatum facta', 'convenienter ante peccatum factum'), 'fittingly made before sin', 'thing fittingly made before sin').
st_adjective(described_with_mention_of_the_earth, la('cum mentione terrae descriptus', 'cum mentione terrae descripta', 'cum mentione terrae descriptum'), 'described with mention of the earth', 'thing described with mention of the earth').
st_sense(sensus(proprie_ut_sint_ipsa_anima_vivens), 'proprie, ut sint ipsa anima vivens', 'properly, as being themselves living souls').
st_sense(sensus(quasi_animae_dominantes_corporibus_propter_perfectionem_vitae), 'quasi animae dominantes corporibus, propter perfectionem vitae', 'as it were living souls with bodies subject to them, from the higher perfection of their life').
st_sense(sensus(de_generatione_ex_corruptione_animalium), 'de generatione ex corruptione animalium, nisi potentialiter tantum', 'of generation from the corruption of animals, otherwise than potentially').
st_sense(sensus(de_generatione_nobiliorum_ex_corruptione_ignobiliorum), 'de generatione nobiliorum ex corruptione ignobiliorum', 'of the generation of the more perfect from the corruption of the less perfect').
st_sense(sensus(post_peccatum_hominis), 'post peccatum hominis', 'after man sinned').
st_sense(sensus(ante_peccatum_cum_homo_ordinate_usus_fuisset_rebus_mundi), 'ante peccatum, cum homo ordinate usus fuisset rebus mundi', 'before sin, when man would have used the things of this world conformably to the order designed').

%   ---------------------------------------------------------------- I q.73

st_name(completio_divinorum_operum, 'completio divinorum operum', 'the completion of the Divine works').
st_name(expositio_creationis_per_hominem, 'expositio qua dicitur Deus creasse, quia fecit hominem creare', 'the explanation that God created in making man create').
st_name(expositio_requiei_per_hominem, 'expositio qua dicitur Deus requievisse, quia fecit hominem requiescere', 'the explanation that God rested in making man rest').
st_name(dies_septimus, 'dies septimus', 'the seventh day').
st_noun(a_completion_at_the_end_of_the_world_or_in_christ, 'completio quae est in fine mundi vel in Christo', f, 'completion at the end of the world or in Christ', a).
st_noun(a_completion_to_which_entirely_new_things_were_added_afterwards, 'completio cui postea totaliter nova superaddita sunt', f, 'completion to which entirely new things were added afterwards', a).
st_noun(a_completion_in_which_all_later_works_preexisted_in_some_way, 'completio in qua omnia postea facta aliqualiter praecesserunt', f, 'completion in which all things made afterwards had in a sense gone before', a).
st_noun(the_completeness_of_the_universe_at_its_first_founding, 'integritas universi in prima rerum institutione', f, 'completeness of the universe at its first founding', the).
st_noun(a_fitting_explanation, 'conveniens expositio', f, 'fitting explanation', a).
st_noun(an_explanation_founded_on_our_rest_in_the_fruition_of_god, 'expositio fundata in nostra requie per Dei fruitionem', f, 'explanation founded on our rest in the enjoyment of God', an).
st_noun(a_time_in_which_some_good_accrues_or_some_evil_is_avoided, 'tempus in quo aliquod bonum evenit vel aliquod malum vitatur', n, 'time in which some good thing happens or some evil is avoided', a).
st_noun(a_day_on_which_the_divine_goodness_is_communicated, 'dies in quo divina bonitas se communicat', m, 'day on which the Divine goodness communicates itself', a).
st_noun(a_day_following_works_each_of_which_was_already_blessed, 'dies sequens opera quorum singulis benedictio iam commemorata est', m, 'day following works over each of which a blessing was already pronounced', a).
st_noun(a_day_of_the_governing_of_creatures, 'dies administrationis creaturae', m, 'day of God\'s providing for His creatures', a).
st_noun(a_day_of_the_multiplication_of_things, 'dies multiplicationis rerum', m, 'day of the multiplication of things', a).
st_noun(a_day_of_gods_rest_in_himself, 'dies quo Deus in seipso requievit', m, 'day of God\'s rest in Himself', a).
st_adjective(fittingly_ascribed_to_the_seventh_day, la('convenienter septimae diei attributus', 'convenienter septimae diei attributa', 'convenienter septimae diei attributum'), 'fittingly ascribed to the seventh day', 'thing fittingly ascribed to the seventh day').
st_adjective(acting_on_the_seventh_day, la('septima die aliquid operans', 'septima die aliquid operans', 'septima die aliquid operans'), 'acting on the seventh day', 'thing acting on the seventh day').
st_adjective(governing_his_creatures_and_moving_them_to_their_proper_operation, la('creaturam administrans et ad propriam operationem eam movens', 'creaturam administrans et ad propriam operationem eam movens', 'creaturam administrans et ad propriam operationem eam movens'), 'directing His creatures and moving them to the work proper to them', 'thing directing creatures and moving them to their proper work').
st_adjective(resting_on_the_seventh_day_from_all_his_work, la('die septimo ab omni opere suo requiescens', 'die septimo ab omni opere suo requiescens', 'die septimo ab omni opere suo requiescens'), 'resting on the seventh day from all work', 'thing resting on the seventh day from all work').
st_adjective(working_until_now, la('usque modo operans', 'usque modo operans', 'usque modo operans'), 'working until now', 'thing working until now').
st_adjective(ceasing_from_movement_or_labor, la('a motu vel labore cessans', 'a motu vel labore cessans', 'a motu vel labore cessans'), 'ceasing from movement or labor', 'thing ceasing from movement or labor').
st_adjective(ceasing_from_founding_new_creatures, la('a novis creaturis condendis cessans', 'a novis creaturis condendis cessans', 'a novis creaturis condendis cessans'), 'ceasing from founding new creatures', 'thing ceasing from founding new creatures').
st_adjective(resting_in_himself_after_his_works_were_made, la('post opera condita in seipso requiescens', 'post opera condita in seipso requiescens', 'post opera condita in seipso requiescens'), 'resting in Himself after His works were made', 'thing resting in itself after its works were made').
st_adjective(fittingly_blessed, la('convenienter benedictus', 'convenienter benedicta', 'convenienter benedictum'), 'fittingly blessed', 'thing fittingly blessed').
st_adjective(fittingly_sanctified, la('convenienter sanctificatus', 'convenienter sanctificata', 'convenienter sanctificatum'), 'fittingly sanctified', 'thing fittingly sanctified').
st_sense(sensus(de_consummatione_gratiae_et_gloriae), 'de consummatione gratiae et gloriae', 'of the consummation of grace and of glory').
st_sense(sensus(de_consummatione_naturae), 'de consummatione naturae', 'of the consummation of nature').
st_sense(sensus(de_opere_novam_creaturam_condendi), 'de opere novam creaturam condendi', 'of the work of making new creatures').
st_sense(sensus(de_opere_conservandi_et_administrandi_creaturam_conditam), 'de opere conservandi et administrandi creaturam conditam', 'of the work of preserving and providing for the creatures He has made').
st_sense(sensus(de_requie_proprie_dicta), 'de requie proprie dicta, quae opponitur motui et labori', 'of rest properly so called, opposed to movement and labor').
st_sense(sensus(de_requie_quae_opponitur_productioni_novarum_rerum_et_desiderio), 'de requie quae opponitur productioni novarum rerum, et desiderio in aliud tendenti', 'of rest opposed to the production of new creatures and to the desire tending to an external object').
st_sense(sensus(quantum_ad_deum), 'quantum ad Deum', 'as regards God').
st_sense(sensus(quantum_ad_creaturas_per_multiplicationem_et_quietem_in_deo), 'quantum ad creaturas, quibus aliquid accrescit per multiplicationem et quietem in Deo', 'as regards creatures, to which something is added by their multiplying and resting in God').
st_sense(sensus(quantum_ad_productionem_rerum_in_primis_causis), 'quantum ad productionem rerum in primis causis', 'as to the production of creatures in their first causes').
st_sense(sensus(quantum_ad_multiplicationem_et_conservationem_rerum), 'quantum ad multiplicationem et conservationem rerum', 'as to the multiplying and preserving of creatures').
st_sense(sensus(de_bono_quod_pertinet_ad_primam_naturae_institutionem), 'de bono quod pertinet ad primam naturae institutionem', 'of the good that belongs to the first institution of nature').
st_sense(sensus(de_benedictione_quae_pertinet_ad_naturae_propagationem), 'de benedictione quae pertinet ad naturae propagationem', 'of the blessing that belongs to the propagation of nature').

%   ---------------------------------------------------------------- I q.74

st_name(enumeratio_septem_dierum, 'enumeratio septem dierum', 'the enumeration of the seven days').
st_name(opus_creationis, 'opus creationis', 'the work of creation').
st_name(distinctio_ignis_et_aeris, 'distinctio ignis et aeris', 'the distinction of fire and air').
st_name(productio_avium_et_hominis, 'productio avium et hominis', 'the production of birds and of man').
st_name(productio_lucis_et_luminarium, 'productio lucis et luminarium', 'the production of light and of the luminaries').
st_name(opus_sex_dierum, 'opus sex dierum', 'the work of the six days').
st_name(descriptio_creationis, 'descriptio creationis caeli et terrae', 'the account of the creation of heaven and earth').
st_name(descriptio_creationis_et_secundae_diei, 'descriptio operis creationis et operis secundae diei', 'the account of the work of creation and of the work of the second day').
st_name(spiritus_dei, 'spiritus Dei', 'the Spirit of God').
st_name(additio_verbi_fecit, 'additio verbi, fecit Deus, post verbum, factum est', 'the addition of "God made" after "it was done"').
st_name(divisio_diei_per_vespere_et_mane, 'divisio diei per vespere et mane', 'the division of the day by evening and morning').
st_name(dictio_dies_unus, 'dictio, dies unus', 'the words "one day"').
st_noun(a_work_as_distinct_from_the_others_as_they_are_from_each_other, 'opus non minus distinctum ab aliis quam illa ab invicem', n, 'work no less distinct from the others than these are from one another', a).
st_noun(the_distinction_of_elements_nobler_than_earth_and_water, 'distinctio elementorum nobiliorum quam terra et aqua', f, 'distinction of elements nobler than earth and water', the).
st_noun(a_production_of_animals_differing_from_the_others_as_much_as_they_differ_from_each_other, 'productio animalium quae non minus distant ab aliis quam alia ab invicem', f, 'production of animals differing from the others as much as these differ from each other', a).
st_noun(the_production_of_an_accident_and_of_its_subject, 'productio accidentis et sui subiecti', f, 'production of an accident and of its subject', the).
st_noun(a_day_on_which_nothing_was_first_instituted, 'dies in quo nihil primitus est institutum', m, 'day on which nothing was first instituted', a).
st_noun(an_enumeration_by_which_each_part_of_the_world_is_first_distinguished_and_then_adorned, 'enumeratio per quam singulae partes mundi primo distinguuntur et postmodum ornantur', f, 'enumeration by which each part of the world is first distinguished and then adorned', an).
st_noun(an_enumeration_answering_to_the_perfection_of_the_number_six, 'enumeratio respondens perfectioni senarii numeri', f, 'enumeration corresponding to the perfection of the number six', an).
st_noun(a_work_done_in_an_instant_and_not_in_a_day, 'opus in instanti factum et non in die', n, 'work done in an instant and not in a day', a).
st_noun(a_production_adorning_a_part_adorned_by_others_on_the_same_day, 'productio ornans partem mundi quam alia eodem die ornant', f, 'production adorning a part of the world adorned by others on the same day', a).
st_noun(a_day_to_which_gods_rest_in_himself_is_attributed, 'dies cui deputatur quod Deus in seipso requiescit', m, 'day to which God\'s rest in Himself is attributed', a).
st_noun(a_work_done_in_the_one_day_in_which_god_made_heaven_earth_and_every_plant, 'opus factum in uno die quo fecit Deus caelum et terram et omne virgultum agri', n, 'work done in the one day in which God made heaven and earth and every plant of the field', a).
st_noun(a_work_in_which_god_created_all_things_together, 'opus in quo Deus creavit omnia simul', n, 'work in which God created all things together', a).
st_noun(a_work_each_part_of_which_was_perfected_in_an_instant, 'opus cuius singulae partes in instanti perfectae sunt', n, 'work each part of which was perfected in an instant', a).
st_noun(a_work_whose_days_scripture_calls_second_and_third, 'opus cuius dies Scriptura secundum et tertium vocat', n, 'work whose days Scripture calls second and third', a).
st_noun(a_work_whose_days_are_distinguished_by_the_natural_order_of_the_things_known, 'opus cuius dies distinguuntur secundum naturalem ordinem rerum cognitarum', n, 'work whose days are distinguished by the natural order of the things known', a).
st_noun(a_work_whose_days_show_a_succession_of_time_and_of_production, 'opus cuius dies ostendunt successionem temporis et productionis rerum', n, 'work whose days signify a succession both in time and in the things produced', a).
st_noun(a_work_in_which_different_days_serve_different_states_of_the_world, 'opus in quo diversis statibus mundi diversi dies deserviunt', n, 'work in which different days are assigned to the different states of the world', a).
st_noun(an_account_of_a_work_made_by_the_word_of_god, 'descriptio operis per verbum Dei facti', f, 'account of a work made by the Word of God', an).
st_noun(an_account_not_naming_the_creation_of_water, 'descriptio quae aquae creationem non commemorat', f, 'account not mentioning the creation of water', an).
st_noun(an_account_of_works_god_saw_to_be_very_good, 'descriptio operum quae vidit Deus esse valde bona', f, 'account of works God saw to be very good', an).
st_noun(a_spirit_that_is_god, 'spiritus qui est Deus', m, 'spirit that is God', a).
st_noun(a_saying_that_god_made_what_was_already_made, 'dictio qua dicitur Deus fecisse quod iam factum est', f, 'saying that God made what was already made', a).
st_noun(a_division_leaving_out_other_parts_of_the_day, 'divisio quae alias partes diei praetermittit', f, 'division leaving out other parts of the day', a).
st_noun(a_word_not_answering_to_second_and_third, 'dictio quae secundo et tertio non correspondet', f, 'word not corresponding to second and third', a).
st_noun(an_account_naming_the_son_as_the_principle_in_which_god_created, 'descriptio in qua filius commemoratur ut principium in quo Deus creavit', f, 'account in which the Son is mentioned as the beginning in which God created', an).
st_noun(an_account_in_which_no_creature_is_left_out, 'descriptio in qua nulla creatura praetermittitur', f, 'account in which no creature is omitted', an).
st_noun(an_account_in_which_the_approval_is_answered_by_the_spirit_or_given_with_the_third_day, 'descriptio in qua approbationi respondet spiritus superlatus aquis, vel quae refertur ad tertiam diem', f, 'account in which the approval is answered by the Spirit moving over the waters, or is given with the third day', an).
st_noun(a_saying_how_the_work_was_done, 'dictio qua subditur quomodo factum fuit', f, 'saying how the work was done', a).
st_noun(a_naming_of_the_terms_or_beginnings_of_the_day, 'designatio terminorum vel principiorum diei', f, 'naming of the ends or beginnings of the day', a).
st_noun(a_word_prefiguring_the_measure_of_the_natural_day, 'dictio qua praefigitur mensura diei naturalis', f, 'word by which the measure of a natural day is fixed', a).
st_adjective(owed_a_day_of_its_own, la('proprio die debitus', 'proprio die debita', 'proprio die debitum'), 'owed a day of its own', 'thing owed a day of its own').
st_adjective(reckoned_with_the_water_or_with_the_heaven, la('cum aqua vel cum caelo computatus', 'cum aqua vel cum caelo computata', 'cum aqua vel cum caelo computatum'), 'reckoned with the water or with the heaven', 'thing reckoned with the water or with the heaven').
st_adjective(fittingly_numbered_with_the_others, la('convenienter aliis connumeratus', 'convenienter aliis connumerata', 'convenienter aliis connumeratum'), 'fittingly numbered with the others', 'thing fittingly numbered with the others').
st_adjective(distinguished_as_first_second_and_third_day_by_some_order, la('aliquo ordine in primum, secundum et tertium diem distinctus', 'aliquo ordine in primum, secundum et tertium diem distincta', 'aliquo ordine in primum, secundum et tertium diem distinctum'), 'distinguished by some order into a first, second and third day', 'thing distinguished by some order into a first, second and third day').
st_adjective(maker_of_the_seventh_day, la('faciens diem septimum', 'faciens diem septimum', 'faciens diem septimum'), 'the maker of the seventh day', 'maker of the seventh day').
st_adjective(not_ceasing_on_the_seventh_day_from_the_propagation_of_things, la('die septimo a propagandis rebus non cessans', 'die septimo a propagandis rebus non cessans', 'die septimo a propagandis rebus non cessans'), 'not ceasing on the seventh day from providing for the increase of things', 'thing not ceasing on the seventh day from providing for the increase of things').
st_adjective(fitting_without_the_words_god_said, la('convenienter sine verbis, dixit Deus, positus', 'convenienter sine verbis, dixit Deus, posita', 'convenienter sine verbis, dixit Deus, positum'), 'fittingly set down without the words "God said"', 'thing fittingly set down without the words "God said"').
st_adjective(fitting_without_the_words_god_saw_that_it_was_good, la('convenienter sine verbis, vidit Deus quod esset bonum, positus', 'convenienter sine verbis, vidit Deus quod esset bonum, posita', 'convenienter sine verbis, vidit Deus quod esset bonum, positum'), 'fittingly set down without the words "God saw that it was good"', 'thing fittingly set down without the words "God saw that it was good"').
st_adjective(fittingly_said_to_be_borne_over_the_waters, la('convenienter super aquas ferri dictus', 'convenienter super aquas ferri dicta', 'convenienter super aquas ferri dictum'), 'fittingly said to move over the waters', 'thing fittingly said to move over the waters').
st_adjective(borne_over_not_in_place_but_by_surpassing_power, la('superlatus non loco sed praeexcellente potentia', 'superlata non loco sed praeexcellente potentia', 'superlatum non loco sed praeexcellente potentia'), 'moving over not in place but by pre-eminent power', 'thing moving over not in place but by pre-eminent power').
st_adjective(fittingly_used, la('convenienter adhibitus', 'convenienter adhibita', 'convenienter adhibitum'), 'fittingly used', 'thing fittingly used').
st_sense(sensus(quantum_ad_naturam_lucis_in_aliquo_subiecto), 'quantum ad naturam lucis in aliquo subiecto primo die factam', 'as to the nature of light, existing in a subject, made on the first day').
st_sense(sensus(quantum_ad_formationem_luminarium_quarto_die), 'quantum ad formationem luminarium quarto die', 'as to the forming of the luminaries on the fourth day').
st_sense(sensus(quantum_ad_productionem_virgultorum_potentialiter), 'quantum ad productionem virgultorum potentialiter', 'as to the production of the plants potentially').
st_sense(sensus(quantum_ad_productionem_virgultorum_in_actu), 'quantum ad productionem virgultorum in actu', 'as to the production of the plants actually').
st_sense(sensus(quantum_ad_rerum_substantiam_quodammodo_informem), 'quantum ad rerum substantiam quodammodo informem', 'as regards their substance in some measure formless').
st_sense(sensus(quantum_ad_formationem_per_distinctionem_et_ornatum), 'quantum ad formationem quae facta est per distinctionem et ornatum', 'as regards that formation of things which lies in distinction and adornment').
st_sense(sensus(expresse_sub_proprio_nomine), 'expresse, sub proprio nomine', 'expressly, under its own name').
st_sense(sensus(sub_nomine_caeli_et_terrae_implicite), 'sub nomine caeli et terrae, implicite', 'implicitly, under the names of heaven and earth').
st_sense(sensus(ferri_secundum_locum_vel_situm), 'ferri secundum locum vel situm', 'to move in place or occupy place').
st_sense(sensus(superferri_praeexcellente_potentia), 'superferri praeexcellente potentia', 'to move over by pre-eminent power').
st_sense(sensus(si_ponantur_ut_partes_diei_enumerandae), 'si ponantur ut partes diei enumerandae', 'if they are set down to enumerate the parts of the day').
st_sense(sensus(si_ponantur_ut_termini_vel_principia_temporum), 'si ponantur ut termini diei vel principia temporum', 'if they are set down as the ends of the day or the beginnings of times').
st_sense(sensus(si_solus_ordo_dierum_designaretur), 'si solus ordo dierum designaretur', 'if only the order of the days were denoted').
st_sense(sensus(si_designetur_mensura_diei_naturalis), 'si designetur mensura diei naturalis', 'if the measure of a natural day is to be fixed').

%   ---------------------------------------------------------------- I q.75

st_name(anima_et_angelus, 'anima et Angelus', 'the soul and the angel').
st_noun(a_mover_that_is_moved, 'movens motum', n, 'mover moved', a).
st_noun(a_knower_of_corporeal_things, 'cognoscens res corporeas', n, 'knower of corporeal things', a).
st_noun(a_first_principle_of_life, 'primum principium vitae', n, 'first principle of life', a).
st_noun(an_act_of_a_body, 'actus corporis', m, 'act of a body', an).
st_noun(this_particular_thing, 'hoc aliquid', n, '"this particular thing"', none).
st_noun(soul_of_a_brute_animal, 'anima bruti animalis', f, 'soul of a brute animal', a).
st_noun(a_soul_every_operation_of_which_belongs_to_the_composite, 'anima cuius omnis operatio est coniuncti', f, 'soul every operation of which belongs to the composite', a).
st_noun(that_which_is_within_man, 'quod est intus in homine', n, 'thing within man', a).
st_noun(a_particular_substance_of_human_nature, 'substantia particularis humanae naturae', f, 'particular substance of human nature', a).
st_noun(a_human_person, 'persona humana', f, 'human person', a).
st_noun(a_composite_of_soul_and_body, 'compositum ex anima et corpore', n, 'composite of soul and body', a).
st_noun(a_part_of_the_human_species, 'pars speciei humanae', f, 'part of the human species', a).
st_noun(a_form_of_a_body, 'forma corporis', f, 'form of a body', a).
st_noun(a_form_participating_being, 'forma participans esse', f, 'form having existence by participation', a).
st_adjective(not_occupying_space_by_its_bulk, la('mole non diffusus per spatium loci', 'mole non diffusa per spatium loci', 'mole non diffusum per spatium loci'), 'a thing that does not occupy space by its bulk', 'thing that does not occupy space by its bulk').
st_adjective(touching_what_it_moves, la('tangens id quod movet', 'tangens id quod movet', 'tangens id quod movet'), 'a thing touching what it moves', 'thing touching what it moves').
st_adjective(in_potency_to_the_likenesses_of_corporeal_things, la('in potentia ad similitudines rerum corporearum', 'in potentia ad similitudines rerum corporearum', 'in potentia ad similitudines rerum corporearum'), 'in potentiality to the likenesses of corporeal things', 'thing in potentiality to the likenesses of corporeal things').
st_adjective(something_subsistent, la('aliquid subsistens', 'aliquid subsistens', 'aliquid subsistens'), 'something subsistent', 'subsistent thing').
st_adjective(said_to_operate, la('dictus operari', 'dicta operari', 'dictum operari'), 'said to operate', 'thing said to operate').
st_adjective(having_some_operation_apart_from_the_body, la('habens aliquam operationem sine corpore', 'habens aliquam operationem sine corpore', 'habens aliquam operationem sine corpore'), 'a thing having some operation apart from the body', 'thing having some operation apart from the body').
st_adjective(having_an_operation_per_se_in_which_the_body_does_not_share, la('habens operationem per se, cui non communicat corpus', 'habens operationem per se, cui non communicat corpus', 'habens operationem per se, cui non communicat corpus'), 'a thing having an operation "per se" in which the body does not share', 'thing having an operation "per se" in which the body does not share').
st_adjective(able_to_know_the_natures_of_all_bodies, la('potens cognoscere naturas omnium corporum', 'potens cognoscere naturas omnium corporum', 'potens cognoscere naturas omnium corporum'), 'able to know the natures of all bodies', 'thing able to know the natures of all bodies').
st_adjective(apprehending_its_objects_apart_from_the_body, la('apprehendens sua obiecta sine corpore', 'apprehendens sua obiecta sine corpore', 'apprehendens sua obiecta sine corpore'), 'a thing perceiving its objects apart from the body', 'thing perceiving its objects apart from the body').
st_adjective(moving_the_body, la('movens corpus', 'movens corpus', 'movens corpus'), 'a thing moving the body', 'thing moving the body').
st_adjective(differing_in_species_from_the_other_animals, la('specie differens ab aliis animalibus', 'specie differens ab aliis animalibus', 'specie differens ab aliis animalibus'), 'different in species from the other animals', 'thing different in species from the other animals').
st_adjective(differing_from_the_other_animals_in_form, la('secundum formam ab aliis animalibus differens', 'secundum formam ab aliis animalibus differens', 'secundum formam ab aliis animalibus differens'), 'different from the other animals in form', 'thing different from the other animals in form').
st_adjective(acted_on_by_the_sensible_with_a_change_in_the_body, la('patiens a sensibili cum corporis immutatione', 'patiens a sensibili cum corporis immutatione', 'patiens a sensibili cum corporis immutatione'), 'acted on by the sensible with a change in the body', 'thing acted on by the sensible with a change in the body').
st_adjective(moving_by_an_appetite_whose_operation_is_with_a_change_in_the_body, la('movens per appetitum cuius operatio est cum corporis immutatione', 'movens per appetitum cuius operatio est cum corporis immutatione', 'movens per appetitum cuius operatio est cum corporis immutatione'), 'a thing moving by an appetite whose operation is with a change in the body', 'thing moving by an appetite whose operation is with a change in the body').
st_adjective(performing_an_operation_that_is_not_of_the_soul_alone, la('operans operationem quae non est animae tantum', 'operans operationem quae non est animae tantum', 'operans operationem quae non est animae tantum'), 'a thing performing an operation that is not of the soul alone', 'thing performing an operation that is not of the soul alone').
st_adjective(participating_primary_matter_as_part_of_itself, la('participans materiam primam tanquam partem sui', 'participans materiam primam tanquam partem sui', 'participans materiam primam tanquam partem sui'), 'a thing participating of primary matter as part of itself', 'thing participating of primary matter as part of itself').
st_adjective(a_subject_that_is_changed, la('subiectum quod transmutatur', 'subiectum quod transmutatur', 'subiectum quod transmutatur'), 'a subject that is changed', 'subject that is changed').
st_adjective(having_a_cause_of_its_being, la('habens causam sui esse', 'habens causam sui esse', 'habens causam sui esse'), 'a thing having a cause of its existence', 'thing having a cause of its existence').
st_adjective(knowing_a_thing_in_its_nature_absolutely, la('cognoscens rem in sua natura absolute', 'cognoscens rem in sua natura absolute', 'cognoscens rem in sua natura absolute'), 'a thing knowing a thing in its nature absolutely', 'thing knowing a thing in its nature absolutely').
st_adjective(receiving_forms_absolutely, la('recipiens formas absolute', 'recipiens formas absolute', 'recipiens formas absolute'), 'a thing receiving forms absolutely', 'thing receiving forms absolutely').
st_adjective(made_out_of_nothing, la('ex nihilo factus', 'ex nihilo facta', 'ex nihilo factum'), 'made out of nothing', 'thing made out of nothing').
st_adjective(able_to_return_to_nothing, la('vertibilis in nihilum', 'vertibilis in nihilum', 'vertibile in nihilum'), 'able to return to nothingness', 'thing able to return to nothingness').
st_adjective(having_its_proper_operation_only_with_the_body, la('habens propriam operationem non sine corpore', 'habens propriam operationem non sine corpore', 'habens propriam operationem non sine corpore'), 'a thing having its proper operation only with the body', 'thing having its proper operation only with the body').
st_adjective(surviving_the_dissolution_of_the_body, la('remanens destructo corpore', 'remanens destructo corpore', 'remanens destructo corpore'), 'a thing surviving the dissolution of the body', 'thing surviving the dissolution of the body').
st_adjective(without_contrariety, la('absque contrarietate', 'absque contrarietate', 'absque contrarietate'), 'without contrariety', 'thing without contrariety').
st_adjective(naturally_desiring_always_to_exist, la('naturaliter desiderans esse semper', 'naturaliter desiderans esse semper', 'naturaliter desiderans esse semper'), 'a thing naturally desiring always to exist', 'thing naturally desiring always to exist').
st_adjective(produced_by_god_and_not_by_a_power_of_the_body, la('a Deo, non ex virtute corporea, productus', 'a Deo, non ex virtute corporea, producta', 'a Deo, non ex virtute corporea, productum'), 'produced by God and not by a power of the body', 'thing produced by God and not by a power of the body').
st_adjective(unlike_the_soul_of_a_brute_in_its_beginning, la('animae bruti quantum ad principium dissimilis', 'animae bruti quantum ad principium dissimilis', 'animae bruti quantum ad principium dissimilis'), 'unlike the soul of a brute in its beginning', 'thing unlike the soul of a brute in its beginning').
st_adjective(ordained_to_the_same_end, la('ad eundem finem ordinatus', 'ad eundem finem ordinati', 'ad eundem finem ordinatum'), 'ordained to the same end', 'thing ordained to the same end').
st_adjective(agreeing_in_intellectual_nature, la('conveniens in intellectuali esse', 'convenientes in intellectuali esse', 'conveniens in intellectuali esse'), 'alike in intellectual nature', 'thing alike in intellectual nature').
st_adjective(agreeing_in_the_ultimate_specific_difference, la('conveniens in ultima differentia specifica', 'convenientes in ultima differentia specifica', 'conveniens in ultima differentia specifica'), 'alike in the ultimate specific difference', 'thing alike in the ultimate specific difference').
st_adjective(differing_solely_by_the_union_of_the_soul_with_the_body, la('differens solum per unionem animae ad corpus', 'differentes solum per unionem animae ad corpus', 'differens solum per unionem animae ad corpus'), 'different solely by the union of the soul with the body', 'thing different solely by the union of the soul with the body').
st_adjective(having_different_natural_operations, la('habens diversas operationes naturales', 'habentes diversas operationes naturales', 'habens diversas operationes naturales'), 'of different natural operations', 'thing of different natural operations').
st_adjective(incorporeal_substances_distinct_in_number, la('numero distinctus inter substantias incorporeas', 'substantiae incorporeae numero distinctae', 'numero distinctum inter substantias incorporeas'), 'incorporeal substances distinct in number', 'thing distinct in number among incorporeal substances').
st_adjective(differing_in_grade_of_intellectuality, la('gradu intellectualitatis differens', 'gradu intellectualitatis differentes', 'gradu intellectualitatis differens'), 'different in grade of intellectuality', 'thing different in grade of intellectuality').
st_sense(sensus(mota_per_accidens), 'mota per accidens', 'moved accidentally').
st_sense(sensus(mota_per_se), 'mota per se', 'moved essentially').
st_sense(sensus(de_contactu_quantitatis), 'de contactu quantitatis', 'of contact of "quantity"').
st_sense(sensus(de_contactu_virtutis), 'de contactu virtutis', 'of contact of "power"').
st_sense(sensus(pro_subsistente_completo_in_natura_speciei), 'pro subsistente completo in natura alicuius speciei', 'for that which subsists, and is complete in a specific nature').
st_sense(sensus(pro_quocumque_subsistente), 'pro quocumque subsistente', 'for anything subsistent').
st_sense(sensus(magis_proprie_cum_homo_intelligat_per_animam), 'magis proprie, cum homo intelligat per animam', 'more correctly, since man understands through the soul').
st_sense(sensus(sicut_oculus_dicitur_videre), 'sicut oculus videt', 'as the eye sees').
st_sense(sensus(ratione_obiecti_quia_phantasma_comparatur_ad_intellectum_sicut_color_ad_visum), 'ratione obiecti, phantasma enim comparatur ad intellectum sicut color ad visum', 'on the part of the object; for the phantasm is to the intellect what color is to the sight').
st_sense(sensus(sicut_organo_quo_actio_exerceatur), 'sicut organo quo talis actio exerceatur', 'as its origin of action').
st_sense(sensus(secundum_quod_principale_in_homine_dicitur_homo), 'secundum quod principale in homine dicitur homo', 'in that what is principal in man is said to be man').
st_sense(sensus(proprie_et_simpliciter), 'proprie et simpliciter', 'properly and simply').
st_sense(sensus(de_subiectione_et_transmutatione_materiae_primae), 'de subiici et transmutari materiae primae', 'of the subjection and change of primary matter').
st_sense(sensus(de_subiectione_et_transmutatione_intellectus_ad_species_intelligibiles), 'de subiici et transmutari intellectus, secundum quod est in potentia ad species intelligibiles', 'of the subjection and change of the intelligence, by reason of its being in potentiality with regard to the intelligible species').
st_sense(sensus(de_causa_formali_et_transmutante_de_potentia_in_actum), 'de causa formali et transmutante de potentia in actum', 'of the formal cause, and the cause transmuting from potentiality to act').
st_sense(sensus(de_causa_creante), 'de causa creante', 'of the creating cause').
st_sense(sensus(per_potentiam_ad_non_esse_in_creatura), 'per potentiam ad non esse in creatura', 'by a potentiality to non-existence in the creature').
st_sense(sensus(per_potentiam_creatoris_ad_hoc_quod_esse_non_influat), 'per potentiam in creatore ad hoc quod esse non influat', 'by the power in the Creator of ceasing to sustain existence').
st_sense(sensus(secundum_quod_corpori_est_unita), 'secundum quod corpori est unita', 'by virtue of its union with the body').
st_sense(sensus(separata_a_corpore), 'separata a corpore', 'after separation from the body').
st_sense(sensus(de_fine_proximo_et_naturali), 'de fine proximo et naturali', 'of the proximate and natural end').
st_sense(sensus(de_fine_ultimo_et_supernaturali), 'de fine ultimo et supernaturali', 'of the ultimate and supernatural end').

%   ---------------------------------------------------------------- I q.76

st_name(principium_intellectivum, 'intellectivum principium', 'the intellectual principle').
st_name(scientia_magistri_et_discipuli, 'scientia in discipulo et magistro', 'the knowledge in the disciple and in the master').
st_name(embryo, 'embryo', 'the embryo').
st_name(corpus_humanum, 'corpus humanum', 'the human body').
st_noun(a_composite_corruptible_like_the_other_animals, 'compositum corruptibile sicut alia animalia', n, 'composite corruptible like the other animals', a).
st_noun(a_form_existing_in_its_proper_disposed_matter, 'forma quae est in materia sibi propria et disposita', f, 'form existing in its proper disposed matter', a).
st_noun(a_form_not_merged_in_matter, 'forma non totaliter a materia comprehensa', f, 'form not entirely merged in matter', a).
st_noun(a_mixed_body_in_which_the_substantial_forms_of_the_elements_remain, 'corpus mixtum in quo manent formae substantiales elementorum', n, 'mixed body in which the substantial forms of the elements remain', a).
st_noun(a_particular_cause_of_individuals, 'causa particularis individuorum', f, 'particular cause of individuals', a).
st_noun(a_power_of_the_soul_which_is_the_form_of_man, 'virtus animae quae est forma hominis', f, 'power of the soul which is the form of man', a).
st_noun(a_principle_one_of_whose_operations_impedes_another_when_intense, 'principium cuius una operatio, cum fuerit intensa, impedit aliam', n, 'principle one of whose operations, when intense, impedes another', a).
st_noun(an_animal_before_it_is_a_man, 'animal antequam homo', n, 'animal before it is a man', an).
st_noun(an_immaterial_substance_in_men_who_are_all_of_one_species, 'substantia immaterialis in hominibus qui sunt omnes unius speciei', f, 'immaterial substance in men who are all of one species', an).
st_noun(one_form, 'una forma', f, 'one form', none).
st_noun(one_of_many_forms_of_one_species, 'una ex formis quae sunt multae unius speciei', f, 'one of many forms belonging to one species', none).
st_noun(organ_of_a_nobler_power, 'organum principalioris potentiae', n, 'organ of a nobler power', an).
st_noun(part_of_the_body, 'pars corporis', f, 'part of the body', a).
st_noun(that_by_which_the_body_is_a_body_and_organic_and_has_life_potentially, 'id per quod corpus est corpus et organicum et habens vitam in potentia', n, 'thing by which the body is a body, and organic, and has life potentially', the).
st_noun(that_by_which_this_man_himself_understands, 'id quo hic homo ipse intelligit', n, 'thing by which this man himself understands', the).
st_noun(that_by_which_we_first_understand, 'id quo primo intelligimus', n, 'thing by which we first understand', the).
st_noun(that_from_which_mans_constituting_difference_is_taken, 'id a quo sumitur differentia constitutiva hominis', n, 'thing from which the constituting difference of man is taken', the).
st_noun(the_act_of_a_body_which_has_a_substantial_form_by_which_it_is_a_body, 'actus corporis quod habet aliquam formam substantialem per quam est corpus', m, 'act of a body which has a substantial form by which it is a body', the).
st_noun(the_act_of_a_physical_organic_body_having_life_potentially, 'actus corporis physici organici potentia vitam habentis', m, 'act of a physical organic body having life potentially', the).
st_noun(the_form_and_act_of_each_part_of_the_body, 'forma et actus cuiuslibet partis corporis', f, 'form and act of each part of the body', the).
st_noun(the_form_by_which_man_is_absolutely_one, 'forma per quam homo est unum simpliciter', f, 'form by which man is absolutely one', the).
st_noun(the_form_by_which_man_is_really_the_thing_which_is_an_animal, 'forma per quam homo vere est id quod est animal', f, 'form by which man is really the thing which is an animal', the).
st_noun(the_moving_part_of_what_moves_itself, 'pars movens eius quod movet seipsum', f, 'moving part of what moves itself', the).
st_noun(the_only_substantial_form_in_man, 'sola forma substantialis in homine', f, 'only substantial form in man', the).
st_noun(the_principle_of_the_proper_operation_of_man, 'principium propriae operationis hominis', n, 'principle of the proper operation of man', the).
st_noun(the_substantial_form_of_man, 'forma substantialis hominis', f, 'substantial form of man', the).
st_adjective(united_to_the_body_as_its_form, la('unitus corpori ut forma', 'unita corpori ut forma', 'unitum corpori ut forma'), 'united to the body as its form', 'thing united to the body as its form').
st_adjective(having_a_determinate_nature, la('habens determinatam naturam', 'habens determinatam naturam', 'habens determinatam naturam'), 'a thing having a determinate nature', 'thing having a determinate nature').
st_adjective(receiving_forms_materially_and_individually, la('recipiens formas materialiter et individualiter', 'recipiens formas materialiter et individualiter', 'recipiens formas materialiter et individualiter'), 'a thing receiving forms materially and individually', 'thing receiving forms materially and individually').
st_adjective(having_every_power_an_act_of_the_body, la('habens omnem virtutem actum corporis', 'habens omnem virtutem actum corporis', 'habens omnem virtutem actum corporis'), 'a thing having every power an act of the body', 'thing having every power an act of the body').
st_adjective(having_being_per_se, la('habens esse per se', 'habens esse per se', 'habens esse per se'), 'a thing having being per se', 'thing having being per se').
st_adjective(always_united_to_its_matter, la('semper unitus suae materiae', 'semper unita suae materiae', 'semper unitum suae materiae'), 'always united to its matter', 'thing always united to its matter').
st_adjective(communicating_the_existence_in_which_it_subsists_to_the_body, la('communicans esse in quo subsistit corpori', 'communicans esse in quo subsistit corpori', 'communicans esse in quo subsistit corpori'), 'a thing communicating the existence in which it subsists to the body', 'thing communicating the existence in which it subsists to the body').
st_adjective(one_in_all_men, la('unus in omnibus hominibus', 'una in omnibus hominibus', 'unum in omnibus hominibus'), 'one in all men', 'thing one in all men').
st_adjective(reduced_to_one_when_the_bodies_are_removed, la('reductus ad unum, sublatis corporibus', 'reducta ad unum, sublatis corporibus', 'reductum ad unum, sublatis corporibus'), 'reduced to one when the bodies are removed', 'thing reduced to one when the bodies are removed').
st_adjective(receiving_the_species_of_things_individually, la('recipiens species rerum individualiter', 'recipiens species rerum individualiter', 'recipiens species rerum individualiter'), 'a thing receiving the species of things individually', 'thing receiving the species of things individually').
st_adjective(understanding_what_is_understood_by_another_as_something_individual, la('intelligens id quod ab alio intelligitur ut aliquid individuale', 'intelligens id quod ab alio intelligitur ut aliquid individuale', 'intelligens id quod ab alio intelligitur ut aliquid individuale'), 'a thing understanding what is understood by another as something individual', 'thing understanding what is understood by another as something individual').
st_adjective(one_in_number, la('unus numero', 'una numero', 'unum numero'), 'one in number', 'thing one in number').
st_adjective(having_the_precedence_over_all_that_belongs_to_man, la('principalitatem habens inter omnia quae ad hominem pertinent', 'principalitatem habens inter omnia quae ad hominem pertinent', 'principalitatem habens inter omnia quae ad hominem pertinent'), 'a thing having the precedence over all that belongs to man', 'thing having the precedence over all that belongs to man').
st_adjective(retaining_its_being_after_the_dissolution_of_the_body, la('remanens in suo esse destructo corpore', 'remanens in suo esse destructo corpore', 'remanens in suo esse destructo corpore'), 'a thing retaining its being after the dissolution of the body', 'thing retaining its being after the dissolution of the body').
st_adjective(retaining_its_multiplied_being_after_the_dissolution_of_the_bodies, la('remanens in suo esse multiplicato destructis corporibus', 'remanens in suo esse multiplicato destructis corporibus', 'remanens in suo esse multiplicato destructis corporibus'), 'a thing retaining its multiplied being after the dissolution of the bodies', 'thing retaining its multiplied being after the dissolution of the bodies').
st_adjective(understanding_by_a_species_abstracted_from_individual_matter, la('intelligens per speciem abstractam a materia individuali', 'intelligens per speciem abstractam a materia individuali', 'intelligens per speciem abstractam a materia individuali'), 'a thing understanding by a species abstracted from individual matter', 'thing understanding by a species abstracted from individual matter').
st_adjective(knowing_the_universal, la('cognoscens universale', 'cognoscens universale', 'cognoscens universale'), 'a thing knowing the universal', 'thing knowing the universal').
st_adjective(understanding_a_thing_by_its_likeness, la('intelligens rem per similitudinem eius', 'intelligens rem per similitudinem eius', 'intelligens rem per similitudinem eius'), 'a thing understanding a thing by its likeness', 'thing understanding a thing by its likeness').
st_adjective(understanding_the_same_thing_as_other_intellects, la('intelligens idem quod alii intellectus', 'intelligens idem quod alii intellectus', 'intelligens idem quod alii intellectus'), 'a thing understanding the same thing as other intellects', 'thing understanding the same thing as other intellects').
st_adjective(one_in_essence_with_the_sensitive_and_nutritive_soul, la('unus per essentiam cum sensitiva et nutritiva', 'una per essentiam cum sensitiva et nutritiva', 'unum per essentiam cum sensitiva et nutritiva'), 'one in essence with the sensitive and nutritive soul', 'thing one in essence with the sensitive and nutritive soul').
st_adjective(of_one_genus_with_the_other_animals, la('unius generis cum aliis animalibus', 'unius generis cum aliis animalibus', 'unius generis cum aliis animalibus'), 'of one genus with the other animals', 'thing of one genus with the other animals').
st_adjective(presupposing_the_sensitive_soul_as_a_material_subject, la('praesupponens animam sensitivam sicut materiale subiectum', 'praesupponens animam sensitivam sicut materiale subiectum', 'praesupponens animam sensitivam sicut materiale subiectum'), 'a thing presupposing the sensitive soul as a material subject', 'thing presupposing the sensitive soul as a material subject').
st_adjective(having_first_a_soul_which_is_sensitive_only, la('habens prius animam quae est sensitiva tantum', 'habens prius animam quae est sensitiva tantum', 'habens prius animam quae est sensitiva tantum'), 'a thing having first a soul which is sensitive only', 'thing having first a soul which is sensitive only').
st_adjective(inhering_immediately_in_primary_matter, la('immediate inhaerens materiae primae', 'immediate inhaerens materiae primae', 'immediate inhaerens materiae primae'), 'a thing inhering immediately in primary matter', 'thing inhering immediately in primary matter').
st_adjective(among_the_most_imperfect_forms, la('inter formas imperfectissimas', 'inter formas imperfectissimas', 'inter formas imperfectissimas'), 'among the most imperfect forms', 'thing among the most imperfect forms').
st_adjective(giving_being_simply_to_man, la('dans homini esse simpliciter', 'dans homini esse simpliciter', 'dans homini esse simpliciter'), 'a thing giving being simply to man', 'thing giving being simply to man').
st_adjective(giving_matter_every_degree_of_perfection, la('dans materiae omnem gradum perfectionis', 'dans materiae omnem gradum perfectionis', 'dans materiae omnem gradum perfectionis'), 'a thing giving matter every degree of perfection', 'thing giving matter every degree of perfection').
st_adjective(fittingly_united_to_such_a_body, la('convenienter unitus tali corpori', 'convenienter unita tali corpori', 'convenienter unitum tali corpori'), 'fittingly united to such a body', 'thing fittingly united to such a body').
st_adjective(united_to_a_most_subtle_body, la('unitus subtilissimo corpori', 'unita subtilissimo corpori', 'unitum subtilissimo corpori'), 'united to a most subtle body', 'thing united to a most subtle body').
st_adjective(united_to_a_body_composed_of_parts_of_various_species, la('unitus corpori composito ex partibus dissimilium specierum', 'unita corpori composito ex partibus dissimilium specierum', 'unitum corpori composito ex partibus dissimilium specierum'), 'united to a body composed of parts of various species', 'thing united to a body composed of parts of various species').
st_adjective(united_to_a_body_naturally_provided_with_covering_and_arms, la('unitus corpori naturaliter habenti tegumenta et arma', 'unita corpori naturaliter habenti tegumenta et arma', 'unitum corpori naturaliter habenti tegumenta et arma'), 'united to a body naturally provided with covering and arms', 'thing united to a body naturally provided with covering and arms').
st_adjective(having_to_gather_knowledge_from_individual_things_by_way_of_the_senses, la('veritatem colligere debens ex rebus divisibilibus per viam sensus', 'veritatem colligere debens ex rebus divisibilibus per viam sensus', 'veritatem colligere debens ex rebus divisibilibus per viam sensus'), 'a thing having to gather knowledge from individual things by way of the senses', 'thing having to gather knowledge from individual things by way of the senses').
st_adjective(united_to_the_body_through_accidental_dispositions, la('unitus corpori mediantibus dispositionibus accidentalibus', 'unita corpori mediantibus dispositionibus accidentalibus', 'unitum corpori mediantibus dispositionibus accidentalibus'), 'united to the body through accidental dispositions', 'thing united to the body through accidental dispositions').
st_adjective(received_in_matter_divided_by_dimensions, la('receptus in materia per dimensiones divisa', 'recepta in materia per dimensiones divisa', 'receptum in materia per dimensiones divisa'), 'received in matter divided by dimensions', 'thing received in matter divided by dimensions').
st_adjective(connected_with_the_body_by_virtual_contact, la('applicatus corpori per contactum virtutis', 'applicata corpori per contactum virtutis', 'applicatum corpori per contactum virtutis'), 'connected with the body by virtual contact', 'thing connected with the body by virtual contact').
st_adjective(giving_matter_its_actual_existence, la('dans materiae esse in actu', 'dans materiae esse in actu', 'dans materiae esse in actu'), 'a thing giving matter its actual existence', 'thing giving matter its actual existence').
st_adjective(united_to_the_body_by_means_of_a_body, la('unitus corpori mediante aliquo corpore', 'unita corpori mediante aliquo corpore', 'unitum corpori mediante aliquo corpore'), 'united to the body by means of a body', 'thing united to the body by means of a body').
st_adjective(administering_the_body_by_fire_and_air, la('administrans corpus per ignem et aerem', 'administrans corpus per ignem et aerem', 'administrans corpus per ignem et aerem'), 'a thing administering the body by fire and air', 'thing administering the body by fire and air').
st_adjective(separated_from_the_body_when_breathing_ceases, la('separatus a corpore deficiente spiritu', 'separata a corpore deficiente spiritu', 'separatum a corpore deficiente spiritu'), 'separated from the body when breathing ceases', 'thing separated from the body when breathing ceases').
st_adjective(very_distant_from_the_body, la('multum distans a corpore', 'multum distans a corpore', 'multum distans a corpore'), 'very distant from the body', 'thing very distant from the body').
st_adjective(one_with_the_body_as_shape_with_wax, la('unus cum corpore sicut figura cum cera', 'una cum corpore sicut figura cum cera', 'unum cum corpore sicut figura cum cera'), 'one with the body as shape with wax', 'thing one with the body as shape with wax').
st_adjective(whole_in_each_part_of_the_body, la('totus in qualibet parte corporis', 'tota in qualibet parte corporis', 'totum in qualibet parte corporis'), 'whole in each part of the body', 'thing whole in each part of the body').
st_adjective(in_each_part_of_the_body, la('in qualibet parte corporis', 'in qualibet parte corporis', 'in qualibet parte corporis'), 'in each part of the body', 'thing in each part of the body').
st_adjective(existing_only_in_an_organic_body, la('non existens nisi in corpore organico', 'non existens nisi in corpore organico', 'non existens nisi in corpore organico'), 'a thing existing only in an organic body', 'thing existing only in an organic body').
st_adjective(having_all_its_powers_in_each_part_of_the_body, la('habens omnes suas potentias in qualibet parte corporis', 'habens omnes suas potentias in qualibet parte corporis', 'habens omnes suas potentias in qualibet parte corporis'), 'a thing having all its powers in each part of the body', 'thing having all its powers in each part of the body').
st_adjective(nobler_than_another_part, la('principalior quam alia pars', 'principalior quam alia pars', 'principalior quam alia pars'), 'nobler than another part', 'thing nobler than another part').
st_adjective(composed_of_a_soul_and_a_whole_body, la('compositus ex anima et corpore toto', 'composita ex anima et corpore toto', 'compositum ex anima et corpore toto'), 'composed of a soul and a whole body', 'thing composed of a soul and a whole body').
st_adjective(exceeding_the_entire_capacity_of_the_body, la('excedens totam corporis capacitatem', 'excedens totam corporis capacitatem', 'excedens totam corporis capacitatem'), 'beyond the entire capacity of the body', 'thing beyond the entire capacity of the body').
st_adjective(in_no_part_of_the_body, la('in nulla parte corporis', 'in nulla parte corporis', 'in nulla parte corporis'), 'in no part of the body', 'thing in no part of the body').
st_sense(sensus(secundum_virtutem_intellectivam_quae_non_est_organi_corporalis), 'secundum virtutem intellectivam, quae non est virtus alicuius organi corporalis', 'as to the intellectual power, which is not the power of a corporeal organ').
st_sense(sensus(secundum_animam_cuius_est_haec_virtus), 'secundum animam, cuius est haec virtus', 'as to the soul, to which this power belongs').
st_sense(sensus(quantum_ad_virtutes_quae_sunt_corporis_actus), 'quantum ad virtutes quae sunt corporis actus', 'as to the powers which are acts of the body').
st_sense(sensus(quantum_ad_virtutem_intellectivam_quae_non_est_corporis_actus), 'quantum ad virtutem intellectivam, quae non est corporis actus', 'as to the intellectual power, which is not the act of the body').
st_sense(sensus(secundum_aptitudinem_et_inclinationem_naturalem_ad_unionem), 'secundum aptitudinem et inclinationem naturalem ad corporis unionem', 'by aptitude and natural inclination to be united to the body').
st_sense(sensus(secundum_unionem_in_actu), 'secundum unionem in actu', 'as actually united').
st_sense(sensus(de_substantia_immateriali_quae_non_est_forma_materiae), 'de substantia immateriali quae non est forma alicuius materiae', 'of an immaterial substance which is not the form of any matter').
st_sense(sensus(de_anima_intellectiva_quae_est_forma_materiae), 'de anima intellectiva, quae est forma materiae', 'of the intellectual soul, which is the form of matter').
st_sense(sensus(in_una_ratione_speciei), 'in una ratione speciei', 'in the one nature of the species').
st_sense(sensus(numero), 'numero', 'numerically').
st_sense(sensus(de_anima_quae_est_sensitiva_tantum), 'de anima quae est sensitiva tantum', 'of a soul which is sensitive only').
st_sense(sensus(de_anima_quae_cum_sensitivo_intellectivum_habet), 'de anima quae cum sensitivo etiam intellectivum habet', 'of a soul which has the intellectual together with the sensitive').
st_sense(sensus(secundum_considerationem_rationis), 'secundum considerationem rationis', 'in the consideration of reason').
st_sense(sensus(secundum_rem_naturalem), 'secundum rem naturalem', 'in the real nature of things').
st_sense(sensus(secundum_vim_motivam), 'secundum vim motivam', 'as to the motive power').
st_sense(sensus(secundum_esse_suum_ut_forma_corporis), 'secundum esse suum, ut forma corporis', 'as to its being, as the form of the body').
st_sense(sensus(non_actu_sed_virtute), 'non actu, sed virtute', 'not actually, but virtually').
st_sense(sensus(actu_et_integrae), 'actu et integrae', 'actually and entire').
st_sense(sensus(quantum_ad_conditionem_quae_eligitur_ut_sit_conveniens_formae), 'quantum ad conditionem quae eligitur ut sit conveniens formae', 'as to the condition chosen as suitable to the form').
st_sense(sensus(quantum_ad_conditionem_quae_ex_necessitate_materiae_consequitur), 'quantum ad conditionem quae consequitur ex necessitate prioris dispositionis', 'as to the condition which follows by force of the first disposition').
st_sense(sensus(quantum_ad_posteriorem_effectum_formae), 'quantum ad posteriorem effectum formae', 'as regards the subsequent effect of the form').
st_sense(sensus(quantum_ad_omnem_effectum_formae), 'quantum ad omnem effectum formae', 'as regards all the effects of the form').
st_sense(sensus(secundum_considerationem_rationis_quantum_ad_ulteriores_gradus), 'secundum considerationem rationis, quantum ad ulteriores gradus', 'in the consideration of reason, as regards the further degrees').
st_sense(sensus(secundum_rem_ante_formam_substantialem), 'secundum rem, ante formam substantialem', 'in reality, before the substantial form').
st_sense(sensus(quantum_ad_administrandum_et_movendum_corpus), 'quantum ad administrandum et movendum corpus', 'as to governing and moving the body').
st_sense(sensus(quantum_ad_unionem_ut_forma_per_suum_esse), 'quantum ad unionem ut forma per suum esse', 'as to its union as form by its being').
st_sense(sensus(quantum_ad_motionem_corporis), 'quantum ad motionem corporis', 'as to the motion of the body').
st_sense(sensus(quantum_ad_unionem_animae_ut_formae), 'quantum ad unionem animae ut formae', 'as to the union of the soul as form').
st_sense(sensus(si_utriusque_conditiones_seorsum_considerentur), 'si utriusque conditiones seorsum considerentur', 'if the conditions of each are considered separately').
st_sense(sensus(inquantum_anima_est_forma_corporis), 'inquantum anima est forma corporis', 'inasmuch as the soul is the form of the body').
st_sense(sensus(quantum_ad_potentiam_motivam_animae), 'quantum ad potentiam motivam animae', 'as to the motive power of the soul').
st_sense(sensus(quantum_ad_essentiam_animae), 'quantum ad essentiam animae', 'as to the essence of the soul').
st_sense(sensus(sicut_primi_et_proportionati_perfectibilis), 'sicut primi et proportionati perfectibilis', 'as of its primary and proportionate perfectible').
st_sense(sensus(ita_ut_non_sit_actus_partium_per_posterius), 'ita ut non sit actus partium per posterius', 'so as not to be the act of the parts secondarily').

%   ---------------------------------------------------------------- I q.77

st_name(essentia_animae, 'essentia animae', 'the essence of the soul').
st_name(mens_notitia_et_amor, 'mens, notitia et amor', 'mind, knowledge, and love').
st_name(potentiae_animae, 'potentiae animae', 'the powers of the soul').
st_name(potentiae_sensitivae, 'potentiae sensitivae', 'the sensitive powers').
st_name(sonus_et_color, 'sonus et color', 'sound and color').
st_name(res_cognita_et_appetita, 'res quae cognoscitur et appetitur', 'the thing known by the cognitive power and desired by the appetitive').
st_name(sensus_hominis, 'sensus', 'sense').
st_name(phantasia, 'phantasia', 'the imagination').
st_name(memoria, 'memoria', 'memory').
st_name(vis_concupiscibilis, 'vis concupiscibilis', 'the concupiscible power').
st_noun(simple_form, 'forma simplex', f, 'simple form', a).
st_noun(power_of_the_soul, 'potentia animae', f, 'power of the soul', a).
st_noun(power_of_the_body, 'potentia corporis', f, 'power of the body', a).
st_noun(sensitive_power, 'potentia sensitiva', f, 'sensitive power', a).
st_noun(an_accidental_form, 'forma accidentalis', f, 'accidental form', an).
st_noun(a_subject_of_an_accident, 'subiectum accidentis', n, 'subject of an accident', a).
st_noun(a_form_with_some_potentiality_admixed, 'forma cui aliquid de potentialitate admixtum est', f, 'form having an admixture of potentiality', a).
st_noun(a_power_following_the_substantial_form, 'virtus quae consequitur formam substantialem', f, 'power which results from the substantial form', a).
st_noun(an_imperfect_participation_of_the_intellect, 'deficiens participatio intellectus', f, 'imperfect participation of the intelligence', an).
st_noun(principle_of_an_operation_performed_by_a_corporeal_organ, 'principium operationis quae per organum corporale exercetur', n, 'principle of an operation performed by a corporeal organ', a).
st_noun(that_by_which_we_first_sense_and_understand, 'id quo primo sentimus et intelligimus', n, 'thing by which we first sense and understand', the).
st_noun(that_by_which_the_soul_is_in_potency_to_a_further_act, 'id quo anima est in potentia ad ulteriorem actum', n, 'thing by which the soul is in potentiality to a further act', the).
st_noun(that_from_which_a_substantial_difference_is_taken, 'id a quo sumitur differentia substantialis', n, 'thing from which a substantial difference is taken', the).
st_noun(the_sensitive_or_rational_soul_itself, 'ipsa anima sensitiva vel rationalis', f, 'sensitive or rational soul itself', the).
st_noun(its_own_potentiality, 'sua potentia', f, 'its own potentiality', none).
st_noun(its_own_power, 'sua virtus', f, 'its own power', none).
st_adjective(the_same_in_subject_but_different_in_aspect, la('idem subiecto, diversus ratione', 'eadem subiecto, diversa ratione', 'idem subiecto, diversum ratione'), 'the same in subject but different in aspect', 'thing the same in subject but different in aspect').
st_adjective(in_the_soul_essentially, la('substantialiter vel essentialiter in anima', 'substantialiter vel essentialiter in anima', 'substantialiter vel essentialiter in anima'), 'in the soul essentially', 'thing in the soul essentially').
st_adjective(in_potency_to_the_substantial_form_as_its_act, la('in potentia ad formam substantialem ut ad suum actum', 'in potentia ad formam substantialem ut ad suum actum', 'in potentia ad formam substantialem ut ad suum actum'), 'in potentiality to the substantial form as to its act', 'thing in potentiality to the substantial form as to its act').
st_adjective(approaching_nearest_to_the_likeness_of_god, la('maxime ad divinam similitudinem accedens', 'maxime ad divinam similitudinem accedens', 'maxime ad divinam similitudinem accedens'), 'a thing approaching nearest to the likeness of God', 'thing approaching nearest to the likeness of God').
st_adjective(having_several_powers, la('habens plures potentias', 'habens plures potentias', 'habens plures potentias'), 'possessed of several powers', 'thing possessed of several powers').
st_adjective(excelling_all_other_forms_in_power, la('excedens omnes alias formas in virtute', 'excedens omnes alias formas in virtute', 'excedens omnes alias formas in virtute'), 'a thing excelling all other forms in power', 'thing excelling all other forms in power').
st_adjective(giving_existence_in_various_degrees_of_perfection_by_one_essence, la('dans esse secundum diversos gradus perfectionis per eandem essentiam', 'dans esse secundum diversos gradus perfectionis per eandem essentiam', 'dans esse secundum diversos gradus perfectionis per eandem essentiam'), 'a thing giving existence in the different degrees of perfection by one essence', 'thing giving existence in the different degrees of perfection by one essence').
st_adjective(in_the_last_degree_of_those_to_whom_beatitude_is_possible, la('in ultimo gradu eorum quibus competit beatitudo', 'in ultimo gradu eorum quibus competit beatitudo', 'in ultimo gradu eorum quibus competit beatitudo'), 'in the last degree of those to whom beatitude is possible', 'thing in the last degree of those to whom beatitude is possible').
st_adjective(on_the_confines_of_spiritual_and_corporeal_creatures, la('in confinio spiritualium et corporalium creaturarum', 'in confinio spiritualium et corporalium creaturarum', 'in confinio spiritualium et corporalium creaturarum'), 'on the confines of spiritual and corporeal creatures', 'thing on the confines of spiritual and corporeal creatures').
st_adjective(distinguished_by_acts_and_objects, la('distinctus per actus et obiecta', 'distincta per actus et obiecta', 'distinctum per actus et obiecta'), 'distinguished by acts and objects', 'thing distinguished by acts and objects').
st_adjective(distinguished_by_any_difference_of_objects, la('distinctus per quamcumque diversitatem obiectorum', 'distincta per quamcumque diversitatem obiectorum', 'distinctum per quamcumque diversitatem obiectorum'), 'distinguished by any difference of objects', 'thing distinguished by any difference of objects').
st_adjective(diversified_in_species_by_what_is_accidental, la('diversificatus secundum speciem per ea quae sunt per accidens', 'diversificata secundum speciem per ea quae sunt per accidens', 'diversificatum secundum speciem per ea quae sunt per accidens'), 'diversified in species by what is accidental', 'thing diversified in species by what is accidental').
st_adjective(determined_to_its_species_by_what_is_subsequent_or_extrinsic, la('determinatus ad speciem per id quod posterius vel extrinsecum est', 'determinata ad speciem per id quod posterius vel extrinsecum est', 'determinatum ad speciem per id quod posterius vel extrinsecum est'), 'determined to its species by what is subsequent or extrinsic', 'thing determined to its species by what is subsequent or extrinsic').
st_adjective(having_contrary_objects, la('habens obiecta contraria', 'habens obiecta contraria', 'habens obiecta contraria'), 'a thing having contrary objects', 'thing having contrary objects').
st_adjective(belonging_to_different_powers, la('ad diversas potentias pertinens', 'ad diversas potentias pertinens', 'ad diversas potentias pertinens'), 'a thing belonging to different powers', 'thing belonging to different powers').
st_adjective(belonging_to_one_power, la('ad unam potentiam pertinens', 'ad unam potentiam pertinentes', 'ad unam potentiam pertinens'), 'under one power', 'thing under one power').
st_adjective(agreeing_in_the_one_formality_regarded_by_a_higher_power, la('conveniens in una ratione obiecti quam respicit superior potentia', 'convenientes in una ratione obiecti quam respicit superior potentia', 'conveniens in una ratione obiecti quam respicit superior potentia'), 'one in the formality of the object which a higher power regards', 'thing one in the formality of the object which a higher power regards').
st_adjective(preceded_in_reason_by_its_acts_and_objects, la('cui actus et obiecta secundum rationem priora sunt', 'cui actus et obiecta secundum rationem priora sunt', 'cui actus et obiecta secundum rationem priora sunt'), 'preceded in reason by its acts and objects', 'thing preceded in reason by its acts and objects').
st_adjective(directed_to_an_act_diversified_by_the_nature_of_its_object, la('ordinatus ad actum qui diversificatur secundum rationem obiecti', 'ordinata ad actum qui diversificatur secundum rationem obiecti', 'ordinatum ad actum qui diversificatur secundum rationem obiecti'), 'directed to an act diversified by the nature of its object', 'thing directed to an act diversified by the nature of its object').
st_adjective(regarding_the_common_aspect_of_both_contraries, la('respiciens communem rationem utriusque contrariorum', 'respiciens communem rationem utriusque contrariorum', 'respiciens communem rationem utriusque contrariorum'), 'a thing regarding the common aspect of both contraries', 'thing regarding the common aspect of both contraries').
st_adjective(having_an_order_among_themselves, la('ordinem ad alia habens', 'ordinem ad invicem habentes', 'ordinem ad alia habens'), 'in an order of before and after', 'thing having an order to others').
st_adjective(falling_under_one_division, la('sub una divisione cadens', 'sub una divisione cadentes', 'sub una divisione cadens'), 'contradistinguished from one another', 'thing coming under one division').
st_adjective(ordered_on_the_part_of_the_soul_or_of_the_objects, la('ordinatus ex parte animae vel obiectorum', 'ordinatae ex parte animae vel obiectorum', 'ordinatum ex parte animae vel obiectorum'), 'ordered on the part of the soul or of the objects', 'thing ordered on the part of the soul or of the objects').
st_adjective(having_operations_dependent_one_on_another, la('habens operationem ab alterius operatione dependentem', 'habentes operationes ab invicem dependentes', 'habens operationem ab alterius operatione dependentem'), 'dependent on another in operation', 'thing whose operation depends on that of another').
st_adjective(like_figures_which_have_an_order, la('figuris comparatus, quae ordinem habent', 'figuris comparatae, quae ordinem habent', 'figuris comparatum, quae ordinem habent'), 'compared to figures, which have an order', 'thing compared to figures, which have an order').
st_adjective(proceeding_from_one_into_many, la('ab uno in multitudinem procedens', 'ab uno in multitudinem procedentes', 'ab uno in multitudinem procedens'), 'many things proceeding from one', 'thing proceeding from one into many').
st_adjective(in_the_soul_alone_as_in_its_subject, la('in sola anima sicut in subiecto', 'in sola anima sicut in subiecto', 'in sola anima sicut in subiecto'), 'in the soul alone as in a subject', 'thing in the soul alone as in a subject').
st_adjective(in_the_body_as_in_its_subject, la('in corpore sicut in subiecto', 'in corpore sicut in subiecto', 'in corpore sicut in subiecto'), 'in the body as in a subject', 'thing in the body as in a subject').
st_adjective(sensing_some_things_without_the_body, la('quaedam sentiens sine corpore', 'quaedam sentiens sine corpore', 'quaedam sentiens sine corpore'), 'a thing sensing some things without the body', 'thing sensing some things without the body').
st_adjective(principle_of_an_operation_performed_without_a_corporeal_organ, la('principium operationis quae sine organo corporali exercetur', 'principium operationis quae sine organo corporali exercetur', 'principium operationis quae sine organo corporali exercetur'), 'principles of operations performed without a corporeal organ', 'principle of an operation performed without a corporeal organ').
st_adjective(belonging_to_the_soul_as_to_its_principle, la('animae sicut principii', 'animae sicut principii', 'animae sicut principii'), 'of the soul as of its principle', 'thing of the soul as of its principle').
st_adjective(primarily_in_the_soul_as_in_its_principle, la('per prius in anima sicut in principio', 'per prius in anima sicut in principio', 'per prius in anima sicut in principio'), 'primarily in the soul as in its principle', 'thing primarily in the soul as in its principle').
st_adjective(derived_from_the_essence_of_the_soul, la('ab essentia animae fluens', 'ab essentia animae fluentes', 'ab essentia animae fluens'), 'derived from the essence of the soul', 'thing derived from the essence of the soul').
st_adjective(derived_from_one_simple_thing, la('ab uno simplici procedens', 'ab uno simplici procedentes', 'ab uno simplici procedens'), 'derived from one simple thing', 'thing derived from one simple thing').
st_adjective(many_and_various, la('multiplex et diversus', 'multae et diversae', 'multiplex et diversum'), 'many and various', 'thing many and various').
st_adjective(having_the_essence_of_the_soul_as_their_cause, la('ab essentia animae causatus', 'ab essentia animae causatae', 'ab essentia animae causatum'), 'caused by the essence of the soul', 'thing caused by the essence of the soul').
st_adjective(produced_by_some_movement_of_the_soul, la('per aliquem motum animae productus', 'per aliquem motum animae productae', 'per aliquem motum animae productum'), 'produced by some movement of the soul', 'thing produced by some movement of the soul').
st_adjective(among_the_natural_properties_of_the_soul, la('inter proprietates naturales animae', 'inter proprietates naturales animae', 'inter proprietates naturales animae'), 'among the natural properties of the soul', 'thing among the natural properties of the soul').
st_adjective(accidents_whose_subject_is_actual_by_the_soul, la('accidens cuius subiectum est actu per animam', 'accidentia quorum subiectum est actu per animam', 'accidens cuius subiectum est actu per animam'), 'accidents whose subject is actual by the soul', 'accident whose subject is actual by the soul').
st_adjective(derived_from_the_essence_of_the_soul_by_means_of_another_power, la('ab essentia animae mediante alia potentia procedens', 'ab essentia animae mediante alia potentia procedens', 'ab essentia animae mediante alia potentia procedens'), 'derived from the essence of the soul by means of another power', 'thing derived from the essence of the soul by means of another power').
st_adjective(created_at_the_same_time_with_the_soul, la('simul cum anima concreatus', 'simul cum anima concreata', 'simul cum anima concreatum'), 'created at the same time with the soul', 'thing created at the same time with the soul').
st_adjective(having_another_power_as_its_subject, la('habens aliam potentiam ut subiectum', 'habens aliam potentiam ut subiectum', 'habens aliam potentiam ut subiectum'), 'a thing having another power as its subject', 'thing having another power as its subject').
st_adjective(like_in_species_to_that_from_which_it_arises, la('similis secundum speciem ei a quo oritur', 'similis secundum speciem ei a quo oritur', 'simile secundum speciem ei a quo oritur'), 'like in species to that from which it arises', 'thing like in species to that from which it arises').
st_adjective(actually_in_the_separated_soul, la('actu in anima separata', 'actu in anima separata', 'actu in anima separata'), 'actually in the separated soul', 'thing actually in the separated soul').
st_adjective(taken_with_it_by_the_soul_withdrawing_from_the_body, la('secum ab anima a corpore recedente tractus', 'secum ab anima a corpore recedente tractae', 'secum ab anima a corpore recedente tractum'), 'taken with it by the soul in withdrawing from the body', 'thing taken with it by the soul in withdrawing from the body').
st_adjective(weakened_when_the_body_becomes_weak, la('debilitatus debilitato corpore', 'debilitatae debilitato corpore', 'debilitatum debilitato corpore'), 'weakened when the body becomes weak', 'thing weakened when the body becomes weak').
st_adjective(corrupted_when_the_body_is_corrupted, la('corruptus corrupto corpore', 'corruptae corrupto corpore', 'corruptum corrupto corpore'), 'corrupted when the body is corrupted', 'thing corrupted when the body is corrupted').
st_adjective(grieving_and_rejoicing, la('tristans et gaudens', 'tristans et gaudens', 'tristans et gaudens'), 'sorrowful or joyful', 'thing sorrowful or joyful').
st_adjective(grieving_and_rejoicing_by_the_intellectual_appetite, la('tristans et gaudens secundum appetitum intellectivum', 'tristans et gaudens secundum appetitum intellectivum', 'tristans et gaudens secundum appetitum intellectivum'), 'sorrowful or joyful by the intellectual appetite', 'thing sorrowful or joyful by the intellectual appetite').
st_adjective(of_the_sensitive_or_nutritive_part, la('sensitivae vel nutritivae partis', 'sensitivae vel nutritivae partis', 'sensitivae vel nutritivae partis'), 'of the sensitive or nutritive part', 'thing of the sensitive or nutritive part').
st_adjective(joined_with_the_flesh, la('cum carne coniunctus', 'cum carne coniunctae', 'cum carne coniunctum'), 'joined with the flesh', 'thing joined with the flesh').
st_adjective(in_the_composite_as_in_its_subject, la('in coniuncto sicut in subiecto', 'in coniuncto sicut in subiecto', 'in coniuncto sicut in subiecto'), 'in the composite as in a subject', 'thing in the composite as in a subject').
st_sense(sensus(absque_ordine_et_in_uno_recipiente), 'absque ordine et in uno recipiente', 'without order and in one recipient').
st_sense(sensus(accidens_ut_dividitur_contra_substantiam), 'accidens secundum quod dividitur contra substantiam', 'accident as what is divided against substance').
st_sense(sensus(accidens_ut_unum_quinque_universalium), 'accidens secundum quod ponitur unum quinque universalium', 'accident as one of the five universals').
st_sense(sensus(actu), 'actu', 'actually').
st_sense(sensus(de_forma_cui_aliquid_de_potentialitate_admixtum_est), 'de forma cui aliquid de potentialitate admixtum est', 'of a form that has an admixture of potentiality').
st_sense(sensus(de_forma_quae_est_actus_purus), 'de forma quae est actus purus, ut in Deo', 'of a form which is pure act, as in God').
st_sense(sensus(de_memoria_in_mente), 'de memoria eo modo quo Augustinus ponit memoriam in mente', 'of memory as Augustine places memory in the mind').
st_sense(sensus(de_memoria_quae_est_pars_animae_sensitivae), 'de memoria eo modo quo ponitur pars animae sensitivae', 'of memory as a part of the sensitive soul').
st_sense(sensus(de_oppositis_quae_non_se_habent_ut_perfectum_et_imperfectum), 'de oppositis quae non se habent ut perfectum et imperfectum', 'of opposites which are not as perfect and imperfect').
st_sense(sensus(de_oppositis_ut_perfectum_et_imperfectum), 'de oppositis oppositione perfecti et imperfecti', 'of things opposed as perfect and imperfect').
st_sense(sensus(de_ortu_per_naturalem_resultationem), 'de ortu per naturalem resultationem', 'of rising by a natural resultance').
st_sense(sensus(de_ortu_per_transmutationem), 'de ortu per transmutationem', 'of rising by a transmutation').
st_sense(sensus(de_potentiis_quae_ordinantur_secundum_alios_duos_modos), 'de potentiis quae ordinantur secundum alios duos modos', 'of powers among which the two other kinds of order exist').
st_sense(sensus(de_potentiis_quae_ordinantur_solum_secundum_ordinem_obiectorum), 'de potentiis in quibus attenditur ordo solum secundum tertium modum', 'of powers among which order of the third kind only exists').
st_sense(sensus(ex_parte_obiecti_quod_sentitur), 'ex parte obiecti quod sentitur', 'on the part of the object sensed').
st_sense(sensus(in_hoc_quod_per_unam_potentiam_eam_consequatur), 'in hoc quod per unam potentiam eam consequatur', 'in attaining it by one power').
st_sense(sensus(inquantum_referuntur_ad_animam_ut_cognitam_et_amatam), 'inquantum referuntur ad ipsam ut cognitam et amatam', 'as referred to the soul as known and loved').
st_sense(sensus(inquantum_substantia_uno_accidente_mediante_recipit_aliud), 'inquantum substantia uno accidente mediante recipit aliud', 'inasmuch as substance receives an accident through the means of another').
st_sense(sensus(inquantum_sunt_potentiae_animae_cognoscentis_et_amantis), 'inquantum sunt potentiae animae cognoscentis et amantis', 'as powers of the soul knowing and loving').
st_sense(sensus(inquantum_suscipiunt_communis_generis_praedicationem), 'inquantum suscipiunt communis generis praedicationem', 'according as they receive the predication of the common genus').
st_sense(sensus(magis_quam_creaturae_inferiores_in_hoc_quod_perfectam_bonitatem_consequi_potest), 'magis quam creaturae inferiores, in hoc quod perfectam bonitatem consequi potest', 'more than inferior creatures, in being able to acquire perfect goodness').
st_sense(sensus(ordine_quodam_vel_propter_diversitatem_recipientium), 'ordine quodam, vel propter diversitatem recipientium', 'in a certain order, or if there be diversity of recipients').
st_sense(sensus(per_id_quod_omnino_posterius_et_extrinsecum_est), 'per id quod omnino posterius et extrinsecum est', 'by what is subsequent and extrinsic in every way').
st_sense(sensus(per_id_quod_prius_est_in_intentione_vel_principium_aut_finis_actionis), 'per id quod prius est in intentione, vel principium aut finis actionis', 'by what is prior in intention, or the principle or end of the action').
st_sense(sensus(proprietates_animae_ut_principii), 'proprietates animae ut principii', 'properties of the soul as their principle').
st_sense(sensus(proprietates_solius_animae_ut_subiecti), 'proprietates solius animae ut subiecti', 'properties of the soul alone as their subject').
st_sense(sensus(prout_sunt_in_coniuncto_sicut_in_subiecto), 'prout sunt in coniuncto sicut in subiecto', 'as they are in the composite as in their subject').
st_sense(sensus(quantum_ad_animam_quae_est_virtuale_principium_earum), 'quantum ad animam, quae manet immutabilis et est virtuale principium earum', 'as regards the soul, which remains unchangeable and is their virtual principle').
st_sense(sensus(quantum_ad_esse), 'quantum ad esse', 'as regards their being').
st_sense(sensus(secundum_quod_actus_sentiendi_exit_a_sentiente), 'secundum quod actus sentiendi exit a sentiente', 'as the act of sense proceeds from the sentient').
st_sense(sensus(si_ad_aequalia_se_extendat), 'si ad aequalia se extendat', 'if it extends to equal things').
st_sense(sensus(si_plura_ei_subiiciantur), 'si plura ei subiiciantur', 'if it is over many things').
st_sense(sensus(sicut_ad_principium), 'sicut ad principium', 'as to their principle').
st_sense(sensus(sicut_ad_subiectum), 'sicut ad subiectum', 'as to their subject').
st_sense(sensus(sicut_in_principio), 'sicut in principio', 'as in their principle').
st_sense(sensus(virtute_tantum), 'virtute tantum', 'virtually only').

%   ---------------------------------------------------------------- I q.78

st_name(appetitivum, 'appetitivum', 'the appetitive power').
st_name(motivum_secundum_locum, 'motivum secundum locum', 'the locomotive power').
st_name(nutritivum_augmentativum_generativum, 'nutritivum, augmentativum et generativum', 'the nutritive, augmentative, and generative').
st_name(vis_generativa, 'vis generativa', 'the generative power').
st_name(vis_augmentativa, 'vis augmentativa', 'the augmentative power').
st_name(vis_nutritiva, 'vis nutritiva', 'the nutritive power').
st_name(natura_corporea, 'natura corporea', 'corporeal nature').
st_name(sensus_exteriores, 'sensus exteriores', 'the exterior senses').
st_name(sensibilia_communia, 'sensibilia communia', 'the common sensibles').
st_name(tactus, 'tactus', 'touch').
st_name(gustus, 'gustus', 'taste').
st_name(sensus_communis, 'sensus communis', 'the common sense').
st_name(intellectus_noster, 'intellectus noster', 'our intellect').
st_name(vis_aestimativa, 'vis aestimativa', 'the estimative power').
st_name(phantasia_et_memoria, 'phantasia et memoria', 'imagination and memory').
st_name(aestimativa_et_memorativa, 'aestimativa et memorativa', 'the estimative and memorative powers').
st_name(cogitativa_et_reminiscitiva, 'cogitativa et reminiscitiva', 'the cogitative and reminiscitive powers').
st_name(visio_spiritualis, 'visio spiritualis', 'spiritual vision').
st_name(discretio_et_perceptio_actuum_sensuum, 'discernere sensibilia et percipere actus sensuum', 'discerning sensibles and perceiving the acts of the senses').
st_name(vis_quinta_avicennae, 'quintum quod Avicenna ponit, quod componit et dividit formas imaginatas', 'the fifth power Avicenna assigns, which combines and divides imaginary forms').
st_noun(a_genus_of_powers_of_the_soul, 'genus potentiarum animae', n, 'genus of powers of the soul', a).
st_noun(one_of_the_three_souls, 'una ex tribus animabus', f, 'one of the three souls', none).
st_noun(a_mode_of_living, 'modus vivendi', m, 'mode of living', a).
st_noun(a_power_preparing_the_semen, 'potentia per quam semen praeparatur', f, 'power that prepares the semen', a).
st_noun(a_kind_of_touch, 'tactus quidam', m, 'kind of touch', a).
st_noun(a_sense_distinct_from_touch, 'sensus alter praeter tactum', m, 'sense distinct from touch', a).
st_noun(an_action_of_the_imagination_alone, 'actio imaginationis tantum', f, 'action of the imagination alone', an).
st_noun(an_interior_power_besides_the_proper_exterior_senses, 'vis interior praeter sensus exteriores proprios', f, 'interior power besides the proper exterior senses', an).
st_noun(the_thing_to_which_all_the_apprehensions_of_the_senses_are_referred, 'id ad quod referuntur omnes apprehensiones sensuum', n, 'thing to which all the apprehensions of the senses are referred', the).
st_adjective(among_the_powers_of_the_soul, la('inter potentias animae', 'inter potentias animae', 'inter potentias animae'), 'among the powers of the soul', 'thing among the powers of the soul').
st_adjective(called_a_natural_force, la('qui dicitur vis naturalis', 'vires naturales dictae', 'quod dicitur vis naturalis'), 'called natural forces', 'thing called a natural force').
st_adjective(ordained_to_what_is_common_to_living_and_non_living_things, la('ordinatus ad id quod est commune viventibus et non viventibus', 'ordinata ad id quod est commune viventibus et non viventibus', 'ordinatum ad id quod est commune viventibus et non viventibus'), 'ordained to what is common to living and non-living things', 'thing ordained to what is common to living and non-living things').
st_adjective(giving_species_and_due_quantity_by_the_same_active_power, la('dans speciem et debitam quantitatem eadem virtute activa', 'dans speciem et debitam quantitatem eadem virtute activa', 'dans speciem et debitam quantitatem eadem virtute activa'), 'a thing giving species and due quantity by the same active power', 'thing giving species and due quantity by the same active power').
st_adjective(generating_the_inanimate_body_from_determinate_matter_as_an_extrinsic_agent, la('generans corpus inanimatum ex materia determinata ut agens extrinsecum', 'generans corpus inanimatum ex materia determinata ut agens extrinsecum', 'generans corpus inanimatum ex materia determinata ut agens extrinsecum'), 'a thing generating the inanimate body from determinate matter as an extrinsic agent', 'thing generating the inanimate body from determinate matter as an extrinsic agent').
st_adjective(other_than_the_generative_power, la('alius a generativa', 'alia a generativa', 'aliud a generativa'), 'other than the generative power', 'thing other than the generative power').
st_adjective(preservative_of_the_living_thing, la('conservativus rei viventis', 'conservativa rei viventis', 'conservativum rei viventis'), 'preservative of the living thing', 'thing preservative of the living thing').
st_adjective(directed_to_the_operations_required_by_the_body_living_by_the_soul, la('ordinatus ad operationes necessarias corpori viventi per animam', 'ordinatae ad operationes necessarias corpori viventi per animam', 'ordinatum ad operationes necessarias corpori viventi per animam'), 'directed to the operations required by the body living by the soul', 'thing directed to the operations required by the body living by the soul').
st_adjective(directed_to_the_acquiring_of_due_quantity, la('ordinatus ad debitam quantitatem acquirendam', 'ordinata ad debitam quantitatem acquirendam', 'ordinatum ad debitam quantitatem acquirendam'), 'directed to the acquiring of due quantity', 'thing directed to the acquiring of due quantity').
st_adjective(directed_to_preserving_the_living_body_in_existence_and_due_quantity, la('ordinatus ad conservandum corpus vivens in esse et quantitate debita', 'ordinata ad conservandum corpus vivens in esse et quantitate debita', 'ordinatum ad conservandum corpus vivens in esse et quantitate debita'), 'directed to preserving the living body in existence and due quantity', 'thing directed to preserving the living body in existence and due quantity').
st_adjective(common_to_all_the_powers_of_the_soul, la('commune omnibus potentiis animae', 'commune omnibus potentiis animae', 'commune omnibus potentiis animae'), 'common to all the powers of the soul', 'thing common to all the powers of the soul').
st_adjective(contained_in_sense_intellect_or_appetite, la('contentus in sensu, intellectu aut appetitu', 'contenta in sensu, intellectu aut appetitu', 'contentum in sensu, intellectu aut appetitu'), 'contained in sense, intellect or appetite', 'thing contained in sense, intellect or appetite').
st_adjective(regarding_something_extrinsic_as_its_end, la('respiciens rem extrinsecam ut finem', 'respiciens rem extrinsecam ut finem', 'respiciens rem extrinsecam ut finem'), 'a power regarding something extrinsic as its end', 'power regarding something extrinsic as its end').
st_adjective(regarding_something_extrinsic_as_the_term_of_its_movement, la('respiciens rem exteriorem ut terminum operationis et motus', 'respiciens rem exteriorem ut terminum operationis et motus', 'respiciens rem exteriorem ut terminum operationis et motus'), 'a power regarding something extrinsic as the term of its operation and movement', 'power regarding something extrinsic as the term of its operation and movement').
st_adjective(cognizant_of_accidents, la('cognoscitivi accidentium', 'cognoscitiva accidentium', 'cognoscitivum accidentium'), 'cognizant of accidents', 'thing cognizant of accidents').
st_adjective(multiplied_according_to_the_number_of_the_genera_of_accidents, la('multiplicati secundum numerum generum accidentium', 'multiplicata secundum numerum generum accidentium', 'multiplicatum secundum numerum generum accidentium'), 'multiplied according to the number of the genera of accidents', 'thing multiplied according to the number of the genera of accidents').
st_adjective(fittingly_distinguished_as_five, la('convenienter quinque distincti', 'convenienter quinque distincta', 'convenienter quinque distinctum'), 'fittingly distinguished as five', 'thing fittingly distinguished as five').
st_adjective(distinguished_according_to_the_diversity_of_the_exterior_immuting_sensible, la('distincti secundum diversitatem exterioris immutativi', 'distincta secundum diversitatem exterioris immutativi', 'distinctum secundum diversitatem exterioris immutativi'), 'distinguished according to the diversity of the exterior sensible that immutes them', 'thing distinguished according to the diversity of the exterior sensible that immutes it').
st_adjective(sensible_per_se_and_not_by_accident, la('sensibilia per se, et non per accidens', 'sensibilia per se, et non per accidens', 'sensibilia per se, et non per accidens'), 'sensibles per se, and not by accident', 'sensible per se, and not by accident').
st_adjective(cognizant_of_several_contrarieties, la('cognoscitivus plurium contrarietatum', 'cognoscitiva plurium contrarietatum', 'cognoscitivum plurium contrarietatum'), 'cognizant of several contrarieties', 'thing cognizant of several contrarieties').
st_adjective(one_in_genus_but_divided_into_several_specific_senses, la('unus genere, sed divisus in multos sensus secundum speciem', 'una genere, sed divisa in multos sensus secundum speciem', 'unum genere, sed divisum in multos sensus secundum speciem'), 'one in genus, but divided into several specific senses', 'sense one in genus, but divided into several specific senses').
st_adjective(not_necessarily_immuted_naturally_in_its_organ_by_its_proper_quality, la('non de necessitate naturaliter immutatus in organo secundum qualitatem sibi proprie obiectam', 'non de necessitate naturaliter immutata in organo secundum qualitatem sibi proprie obiectam', 'non de necessitate naturaliter immutatum in organo secundum qualitatem sibi proprie obiectam'), 'not necessarily immuted naturally in its organ by its proper quality', 'sense not necessarily immuted naturally in its organ by its proper quality').
st_adjective(common_to_the_proper_senses, la('communis sensibus propriis', 'communis sensibus propriis', 'commune sensibus propriis'), 'common to the proper senses', 'thing common to the proper senses').
st_adjective(sufficiently_done_by_the_proper_senses, la('sufficienter factus per sensus proprios', 'sufficienter facta per sensus proprios', 'sufficienter factum per sensus proprios'), 'sufficiently done by the proper senses', 'thing sufficiently done by the proper senses').
st_adjective(requiring_the_common_sense, la('requirens sensum communem', 'requirens sensum communem', 'requirens sensum communem'), 'a thing requiring the common sense', 'thing requiring the common sense').
st_adjective(passions_of_the_first_sensitive, la('qui est passio primi sensitivi', 'passiones primi sensitivi', 'quod est passio primi sensitivi'), 'passions of the first sensitive', 'passion of the first sensitive').
st_adjective(distinct_from_sense, la('a sensu distinctus', 'a sensu distinctae', 'a sensu distinctum'), 'distinct from sense', 'thing distinct from sense').
st_adjective(knowing_something_besides_what_it_receives_from_the_senses, la('cognoscens aliquid praeter id quod a sensu accipit', 'cognoscens aliquid praeter id quod a sensu accipit', 'cognoscens aliquid praeter id quod a sensu accipit'), 'a power knowing anything besides what it receives from the senses', 'power knowing anything besides what it receives from the senses').
st_adjective(perceiving_intentions_which_the_exterior_sense_does_not_perceive, la('percipiens intentiones quas sensus exterior non percipit', 'percipiens intentiones quas sensus exterior non percipit', 'percipiens intentiones quas sensus exterior non percipit'), 'a power perceiving intentions which the exterior sense does not perceive', 'power perceiving intentions which the exterior sense does not perceive').
st_adjective(appointed_for_the_apprehension_of_intentions_not_received_through_the_senses, la('ordinatus ad apprehendendum intentiones quae per sensum non accipiuntur', 'ordinata ad apprehendendum intentiones quae per sensum non accipiuntur', 'ordinatum ad apprehendendum intentiones quae per sensum non accipiuntur'), 'appointed for the apprehension of intentions not received through the senses', 'thing appointed for the apprehension of intentions not received through the senses').
st_adjective(distinct_from_the_imagination, la('ab imaginatione distinctus', 'ab imaginatione distinctae', 'ab imaginatione distinctum'), 'distinct from the imagination', 'thing distinct from the imagination').
st_adjective(apprehending_or_preserving_intentions_not_received_through_the_senses, la('apprehendens vel conservans intentiones quae per sensum non accipiuntur', 'apprehendentes vel conservantes intentiones quae per sensum non accipiuntur', 'apprehendens vel conservans intentiones quae per sensum non accipiuntur'), 'for apprehending or preserving intentions not received through the senses', 'power apprehending or preserving intentions not received through the senses').
st_adjective(a_storehouse_of_forms_or_intentions_received, la('qui est thesaurus formarum vel intentionum', 'thesauri formarum vel intentionum', 'quod est thesaurus formarum vel intentionum'), 'storehouses of forms or intentions', 'storehouse of forms or intentions').
st_adjective(sufficiently_provided_for_by_the_imaginative_power, la('per virtutem imaginativam sufficienter praestitus', 'per virtutem imaginativam sufficienter praestita', 'per virtutem imaginativam sufficienter praestitum'), 'sufficiently provided for by the imaginative power', 'thing sufficiently provided for by the imaginative power').
st_adjective(other_than_the_estimative_and_memorative_powers, la('alius praeter aestimativam et memorativam', 'aliae vires praeter aestimativam et memorativam', 'alia vis praeter aestimativam et memorativam'), 'other than the estimative and memorative powers', 'power other than the estimative and memorative').
st_adjective(excelling_by_affinity_to_the_universal_reason_and_not_by_what_is_proper_to_sense, la('eminentiam habens per affinitatem ad rationem universalem, non per id quod est proprium sensitivae partis', 'eminentiam habentes per affinitatem ad rationem universalem, non per id quod est proprium sensitivae partis', 'eminentiam habens per affinitatem ad rationem universalem, non per id quod est proprium sensitivae partis'), 'raised by an affinity to the universal reason, not by what is proper to the sensitive part', 'thing raised by an affinity to the universal reason, not by what is proper to the sensitive part').
st_sense(sensus(de_appetitu_animali_qui_consequitur_formam_apprehensam), 'de appetitu animali, qui consequitur formam apprehensam', 'of the animal appetite, which results from the form apprehended').
st_sense(sensus(de_appetitu_naturali), 'de appetitu naturali', 'of the natural appetite').
st_sense(sensus(de_distinctione_a_speciebus_tactus_per_totum_corpus_diffusis), 'de distinctione a tactu quantum ad illas species quae per totum corpus diffunduntur', 'of distinction from the species of touch distributed in the body').
st_sense(sensus(de_distinctione_a_tactu_in_genere), 'de distinctione a tactu in genere', 'of distinction from touch in general').
st_sense(sensus(de_generatione_communiter_sumpta), 'de generatione communiter sumpta', 'of generation taken commonly').
st_sense(sensus(de_generatione_viventium_per_semen), 'de generatione viventium, quae est per semen', 'of the generation of living things, which is through the semen').
st_sense(sensus(de_viribus_quae_dicuntur_naturales_propter_similitudinem_effectus_et_instrumentum), 'de viribus quae dicuntur naturales quia habent effectum similem naturae et agunt instrumentaliter per qualitates', 'of forces called natural because their effect is like that of nature and they act instrumentally through the qualities').
st_sense(sensus(de_viribus_quae_sunt_naturales_tantum), 'de viribus quae sunt naturales tantum', 'of forces which are natural only').
st_sense(sensus(inquantum_anima_subiicitur_eis_mediante_primo_sensitivo), 'inquantum anima subiicitur eis mediante primo sensitivo', 'inasmuch as the soul is their subject through the first sensitive').
st_sense(sensus(inquantum_non_sunt_sensibilia_per_accidens), 'inquantum non sunt sensibilia per accidens', 'inasmuch as they are not accidental sensibles').
st_sense(sensus(inquantum_primo_et_per_se_immutarent_sensum), 'inquantum primo et per se immutarent sensum', 'inasmuch as they would move the senses first and of their own nature').
st_sense(sensus(per_praedicationem_sicut_genus), 'per praedicationem, sicut genus', 'by predication, as a genus').
st_sense(sensus(quantum_ad_ea_quae_in_re_apprehensa_per_sensum_cognoscit), 'quantum ad ea quae in re apprehensa per sensum cognoscit', 'as to what it knows in the thing apprehended through the senses').
st_sense(sensus(quantum_ad_originem_operationis), 'quantum ad originem operationis', 'as to the origin of its operation').
st_sense(sensus(si_nihil_deperderetur), 'si nihil deperderetur', 'if nothing were lost').
st_sense(sensus(sicut_accidentia_quorum_subiectum_est_ipse_sensus), 'sicut accidentia quorum subiectum est ipse sensus', 'as accidents whose subject is the sense itself').
st_sense(sensus(sicut_communis_radix_et_principium_exteriorum_sensuum), 'sicut communis radix et principium exteriorum sensuum', 'as the common root and principle of the exterior senses').
st_sense(sensus(ubi_humidum_per_calorem_consumptum_restaurari_oportet), 'ubi humidum per calorem consumptum restaurari oportet', 'where the humidity consumed by heat must be restored').
st_sense(sensus(ut_imperans_motum), 'ut imperans motum', 'as commanding the movement').
st_sense(sensus(ut_in_partibus_corporis_obedientibus_appetitui), 'ut in partibus corporis, ut sint habilia ad obediendum appetitui', 'as in the parts of the body, to make them obey the appetite').

%   ---------------------------------------------------------------- I q.79

st_name(intellectus_possibilis, 'intellectus possibilis', 'the possible intellect').
st_name(potentiae_vegetativae, 'potentiae vegetativae partis', 'the powers of the vegetative part').
st_name(operatio_intellectus, 'operatio intellectus', 'the operation of the intellect').
st_name(homo, 'homo', 'man').
st_name(memoria_conservativa, 'memoria prout est vis conservativa specierum', 'memory taken as the power of retaining species').
st_name(memoria_praeteriti_ut_praeteriti, 'memoria prout eius obiectum est praeteritum ut praeteritum', 'memory taken as having the past as past for its object').
st_name(memoria_praeteritorum, 'memoria prout est praeteritorum', 'memory as regarding the past').
st_name(intellectus_in_habitu, 'intellectus in habitu', 'the intellect in habit').
st_name(memoria_intellectiva, 'memoria intellectiva', 'the intellectual memory').
st_name(memoria_sensitiva, 'memoria in parte sensitiva', 'memory in the sensitive part').
st_name(memoria_augustini, 'memoria prout ab Augustino accipitur', 'memory as Augustine takes it').
st_name(ratio_in_homine, 'ratio', 'reason').
st_name(ratio_superior_et_inferior, 'ratio superior et inferior', 'the higher and lower reason').
st_name(scientificum_et_ratiocinativum, 'scientificum et ratiocinativum', 'the scientific and the ratiocinative part').
st_name(intelligentia, 'intelligentia', 'intelligence').
st_name(intellectus_speculativus_et_practicus, 'intellectus speculativus et practicus', 'the speculative and practical intellects').
st_name(aestimativa_et_imaginativa, 'aestimativa et imaginativa', 'the estimative and the imaginative').
st_name(intellectus_practicus, 'intellectus practicus', 'the practical intellect').
st_name(synderesis, 'synderesis', 'synderesis').
st_name(conscientia, 'conscientia', 'conscience').
st_noun(the_essence_of_the_soul, 'ipsa essentia animae', f, 'very essence of the soul', the).
st_noun(an_intellect_like_that_of_the_angels, 'intellectus similis intellectui Angelorum', m, 'intellect like that of the angels', an).
st_noun(an_intellect_whose_understanding_is_not_its_being, 'intellectus cuius intelligere non est suum esse', m, 'intellect whose understanding is not its being', an).
st_noun(a_passive_power, 'potentia passiva', f, 'passive power', a).
st_noun(the_act_of_a_bodily_organ, 'actus organi corporalis', m, 'act of a bodily organ', an).
st_noun(an_immaterial_power, 'virtus immaterialis', f, 'immaterial power', an).
st_noun(the_principle_of_an_action_of_ours, 'principium actionis nostrae', n, 'principle of an action of ours', the).
st_noun(a_power_participated_from_the_supreme_intellect_by_an_immaterial_essence, 'virtus a supremo intellectu participata ab essentia immateriali', f, 'power participated from the supreme intellect by an immaterial essence', a).
st_noun(the_cause_of_the_universal_which_is_one_in_many, 'causa universalis quod est unum in multis', f, 'cause of the universal which is one in many', the).
st_noun(that_by_which_all_men_assent_to_the_first_conceptions, 'id per quod omnes homines primis conceptionibus assentiunt', n, 'thing by which all men assent to the first conceptions', the).
st_noun(a_power_of_souls_multiplied_with_men, 'virtus animarum quae multiplicantur secundum multiplicationem hominum', f, 'power of souls multiplied according to the number of men', a).
st_noun(a_power_other_than_the_intellect, 'alia potentia ab intellectu', f, 'power other than the intellect', a).
st_noun(a_power_other_than_the_will, 'alia potentia a voluntate', f, 'power other than the will', a).
st_noun(a_power_other_than_sense, 'alia potentia a sensu', f, 'power other than sense', a).
st_noun(the_storehouse_of_species, 'thesaurus specierum', m, 'storehouse of species', the).
st_noun(the_habitual_retention_of_the_soul, 'habitualis animae retentio', f, 'habitual retention of the soul', the).
st_noun(an_intellectual_power, 'potentia intellectiva', f, 'intellectual power', an).
st_noun(a_power_of_another_genus_than_the_intellect, 'potentia alterius generis ab intellectu', f, 'power of another genus than the intellect', a).
st_noun(the_very_act_of_the_intellect, 'actus intellectus', m, 'act of the intellect', the).
st_noun(an_act_divided_from_the_other_acts_attributed_to_the_intellect, 'actus ab aliis actibus qui attribuuntur intellectui divisus', m, 'act separate from the others attributed to the intellect', an).
st_noun(a_natural_habit, 'habitus naturalis', m, 'natural habit', a).
st_noun(that_to_which_the_first_principles_naturally_bestowed_on_us_belong, 'id ad quod pertinent prima principia nobis naturaliter indita', n, 'thing to which first principles bestowed on us by nature belong', a).
st_noun(an_act, 'actus', m, 'act', an).
st_noun(a_spirit_in_the_soul, 'spiritus in anima', m, 'spirit in the soul', a).
st_noun(a_subject_of_sin, 'subiectum peccati', n, 'subject of sin', a).
st_noun(the_application_of_knowledge_to_something, 'applicatio scientiae ad aliquid', f, 'application of knowledge to something', the).
st_adjective(the_same_as_the_mind, la('idem quod mens', 'eadem quae mens', 'idem quod mens'), 'the same as the mind', 'thing the same as the mind').
st_adjective(that_in_which_diverse_genera_of_powers_are_united, la('id in quo diversa genera potentiarum uniuntur', 'id in quo diversa genera potentiarum uniuntur', 'id in quo diversa genera potentiarum uniuntur'), 'that in which diverse genera of powers are united', 'thing in which diverse genera of powers are united').
st_adjective(immaterial_by_its_essence, la('per suam essentiam immaterialis', 'per suam essentiam immaterialis', 'per suam essentiam immateriale'), 'immaterial by its essence', 'thing immaterial by its essence').
st_adjective(having_the_intellect_as_its_power_and_not_as_its_substance, la('habens intellectum ut virtutem et non ut substantiam', 'habens intellectum ut virtutem et non ut substantiam', 'habens intellectum ut virtutem et non ut substantiam'), 'a thing having the intellect as its power and not as its substance', 'thing having the intellect as its power and not as its substance').
st_adjective(in_potency_to_intelligibles, la('in potentia ad intelligibilia', 'in potentia ad intelligibilia', 'in potentia ad intelligibilia'), 'in potency to the intelligibles', 'thing in potency to the intelligibles').
st_adjective(passive_by_reason_of_matter, la('passivus secundum materiam', 'passiva secundum materiam', 'passivum secundum materiam'), 'passive by reason of matter', 'thing passive by reason of matter').
st_adjective(active_powers, la('activus', 'activae', 'activum'), 'active', 'thing active').
st_adjective(passing_from_potency_to_act_in_its_operation, la('exiens de potentia in actum in sua operatione', 'exiens de potentia in actum in sua operatione', 'exiens de potentia in actum in sua operatione'), 'a thing passing from potency to act in its operation', 'thing passing from potency to act in its operation').
st_adjective(passive_in_the_first_two_senses, la('passivus secundum primos duos modos passionis', 'passiva secundum primos duos modos passionis', 'passivum secundum primos duos modos passionis'), 'passive in the first two senses', 'thing passive in the first two senses').
st_adjective(passive_with_regard_to_all_universal_being, la('passivus respectu totius entis universalis', 'passiva respectu totius entis universalis', 'passivum respectu totius entis universalis'), 'passive with regard to the whole universal being', 'thing passive with regard to the whole universal being').
st_adjective(nobler_than_what_is_active_with_regard_to_a_particular_being, la('nobilior eo quod est activum respectu entis particularis', 'nobilior eo quod est activum respectu entis particularis', 'nobilius eo quod est activum respectu entis particularis'), 'nobler than what is active with regard to a particular being', 'thing nobler than what is active with regard to a particular being').
st_adjective(having_an_active_intellect, la('intellectum agentem habens', 'intellectum agentem habens', 'intellectum agentem habens'), 'a thing having an active intellect', 'thing having an active intellect').
st_adjective(needing_an_active_power_to_make_its_objects_actual, la('indigens virtute activa quae faciat sua obiecta in actu', 'indigens virtute activa quae faciat sua obiecta in actu', 'indigens virtute activa quae faciat sua obiecta in actu'), 'a thing needing an active power to make its objects actual', 'thing needing an active power to make its objects actual').
st_adjective(needing_a_medium_to_be_brought_into_act, la('requirens aliquod medium quod necesse sit fieri in actu', 'requirens aliquod medium quod necesse sit fieri in actu', 'requirens aliquod medium quod necesse sit fieri in actu'), 'a thing requiring some medium that has to be brought into act', 'thing requiring some medium that has to be brought into act').
st_adjective(sufficient_by_its_immateriality_to_make_species_intelligible_in_act, la('sufficiens per suam immaterialitatem ad faciendum species intelligibiles in actu', 'sufficiens per suam immaterialitatem ad faciendum species intelligibiles in actu', 'sufficiens per suam immaterialitatem ad faciendum species intelligibiles in actu'), 'sufficient by its immateriality to make species intelligible in act', 'thing sufficient by its immateriality to make species intelligible in act').
st_adjective(understanding_natures_not_intelligible_in_act, la('intelligens naturas quae non sunt intelligibiles actu', 'intelligens naturas quae non sunt intelligibiles actu', 'intelligens naturas quae non sunt intelligibiles actu'), 'a thing understanding natures which are not actually intelligible', 'thing understanding natures which are not actually intelligible').
st_adjective(having_its_objects_in_act_outside_the_soul, la('habens sua obiecta actu extra animam', 'habens sua obiecta actu extra animam', 'habens sua obiecta actu extra animam'), 'a thing having its objects in act outside the soul', 'thing having its objects in act outside the soul').
st_adjective(requiring_for_understanding_what_light_is_for_seeing, la('requirens ad intelligendum id quod est lumen ad videndum', 'requirens ad intelligendum id quod est lumen ad videndum', 'requirens ad intelligendum id quod est lumen ad videndum'), 'a thing requiring for understanding what light is for seeing', 'thing requiring for understanding what light is for seeing').
st_adjective(receiving_what_does_not_exist_in_act_in_nature, la('recipiens id quod non existit actu in rerum natura', 'recipiens id quod non existit actu in rerum natura', 'recipiens id quod non existit actu in rerum natura'), 'a thing receiving what does not exist in act in nature', 'thing receiving what does not exist in act in nature').
st_adjective(having_in_itself_a_proper_power_derived_from_the_universal_causes, la('habens in se propriam virtutem a causis universalibus derivatam', 'habens in se propriam virtutem a causis universalibus derivatam', 'habens in se propriam virtutem a causis universalibus derivatam'), 'a thing having in itself a proper power derived from the universal causes', 'thing having in itself a proper power derived from the universal causes').
st_adjective(something_in_our_soul, la('aliquid animae nostrae', 'aliquid animae nostrae', 'quod est aliquid animae nostrae'), 'something in our soul', 'thing in our soul').
st_adjective(giving_light_for_understanding, la('illuminans ad intelligendum', 'illuminans ad intelligendum', 'illuminans ad intelligendum'), 'a thing giving light for understanding', 'thing giving light for understanding').
st_adjective(not_sometimes_understanding_and_sometimes_not, la('non aliquando intelligens et aliquando non intelligens', 'non aliquando intelligens et aliquando non intelligens', 'non aliquando intelligens et aliquando non intelligens'), 'a thing not sometimes understanding and sometimes not', 'thing not sometimes understanding and sometimes not').
st_adjective(able_to_understand_whenever_he_wills, la('semper potens intelligere cum voluerit', 'semper potens intelligere cum voluerit', 'semper potens intelligere cum voluerit'), 'able always to understand when he wills', 'thing able always to understand when it wills').
st_adjective(in_act_with_regard_to_the_intelligibles, la('in actu respectu intelligibilium', 'in actu respectu intelligibilium', 'in actu respectu intelligibilium'), 'in act with regard to the intelligibles', 'thing in act with regard to the intelligibles').
st_adjective(flowing_from_the_essence_of_the_soul, la('fluens ab essentia animae', 'fluens ab essentia animae', 'fluens ab essentia animae'), 'a thing flowing from the essence of the soul', 'thing flowing from the essence of the soul').
st_adjective(perfect_among_lower_things, la('perfectus in inferioribus rebus', 'perfecta in inferioribus rebus', 'perfectum in inferioribus rebus'), 'perfect among lower things', 'thing perfect among lower things').
st_adjective(making_objects_actual_and_not_itself_an_object, la('faciens obiecta in actu, non se habens ut obiectum', 'faciens obiecta in actu, non se habens ut obiectum', 'faciens obiecta in actu, non se habens ut obiectum'), 'a thing making objects actual without itself being an object', 'thing making objects actual without itself being an object').
st_adjective(requiring_also_phantasms_and_practice_for_understanding, la('requirens ad intelligendum etiam phantasmata et exercitium', 'requirens ad intelligendum etiam phantasmata et exercitium', 'requirens ad intelligendum etiam phantasmata et exercitium'), 'a thing requiring also phantasms and practice for understanding', 'thing requiring also phantasms and practice for understanding').
st_adjective(actually_immaterial_but_in_potency_to_determinate_species, la('actu immaterialis, sed in potentia ad determinatas species', 'actu immaterialis, sed in potentia ad determinatas species', 'actu immateriale, sed in potentia ad determinatas species'), 'actually immaterial but in potency to determinate species', 'thing actually immaterial but in potency to determinate species').
st_adjective(separate_from_the_body, la('separatus a corpore', 'separata a corpore', 'separatum a corpore'), 'separate from the body', 'thing separate from the body').
st_adjective(like_a_light, la('sicut lumen', 'sicut lumen', 'quod est sicut lumen'), 'like a light', 'thing like a light').
st_adjective(in_the_intellectual_part, la('in parte intellectiva', 'in parte intellectiva', 'in parte intellectiva'), 'in the intellectual part', 'thing in the intellectual part').
st_adjective(common_to_man_and_beast, la('hominibus pecoribusque communis', 'hominibus pecoribusque communis', 'hominibus pecoribusque commune'), 'common to man and beast', 'thing common to man and beast').
st_adjective(knowing_something_under_a_determinate_time, la('cognoscitivus alicuius sub determinato tempore', 'cognoscitiva alicuius sub determinato tempore', 'cognoscitivum alicuius sub determinato tempore'), 'a power knowing a thing under a fixed time', 'power knowing a thing under a fixed time').
st_adjective(retaining_species_not_actually_understood, la('conservativus specierum quae actu non intelliguntur', 'conservativa specierum quae actu non intelliguntur', 'conservativum specierum quae actu non intelliguntur'), 'retentive of species not actually understood', 'thing retentive of species not actually understood').
st_adjective(one_mind_with_understanding_and_will, la('una mens cum intelligentia et voluntate', 'una mens cum intelligentia et voluntate', 'quod est una mens cum intelligentia et voluntate'), 'one mind with understanding and will', 'thing that is one mind with understanding and will').
st_adjective(more_stable_and_immovable_than_corporeal_matter, la('magis stabilis naturae et immobilis quam materia corporalis', 'magis stabilis naturae et immobilis quam materia corporalis', 'magis stabilis naturae et immobile quam materia corporalis'), 'of a more stable and immovable nature than corporeal matter', 'thing of a more stable and immovable nature than corporeal matter').
st_adjective(apprehending_the_past_as_past, la('apprehensivus praeteriti ut praeteriti', 'apprehensiva praeteriti ut praeteriti', 'apprehensivum praeteriti ut praeteriti'), 'apprehensive of the past as past', 'thing apprehensive of the past as past').
st_adjective(retaining_species_without_a_bodily_organ, la('conservativus specierum praeter concomitantiam organi corporalis', 'conservativa specierum praeter concomitantiam organi corporalis', 'conservativum specierum praeter concomitantiam organi corporalis'), 'retentive of species without the association of a bodily organ', 'thing retentive of species without the association of a bodily organ').
st_adjective(understanding_that_it_understood_before, la('intelligens se prius intellexisse', 'intelligens se prius intellexisse', 'intelligens se prius intellexisse'), 'a thing understanding that it understood before', 'thing understanding that it understood before').
st_adjective(differentiated_by_the_differences_of_beings, la('diversificatus secundum differentias entium', 'diversificata secundum differentias entium', 'diversificatum secundum differentias entium'), 'differentiated by the differences of beings', 'thing differentiated by the differences of beings').
st_adjective(that_from_which_understanding_arises_as_its_equal, la('id a quo oritur intelligentia sibi aequalis', 'id a quo oritur intelligentia sibi aequalis', 'id a quo oritur intelligentia sibi aequalis'), 'that from which understanding arises as its equal', 'thing from which understanding arises as its equal').
st_adjective(regarding_its_object_under_the_common_ratio_of_being, la('respiciens suum obiectum secundum communem rationem entis', 'respiciens suum obiectum secundum communem rationem entis', 'respiciens suum obiectum secundum communem rationem entis'), 'a power regarding its object under the common ratio of being', 'power regarding its object under the common ratio of being').
st_adjective(belonging_to_the_passive_power_of_the_intellect, la('pertinens ad potentiam passivam intellectus', 'pertinens ad potentiam passivam intellectus', 'pertinens ad potentiam passivam intellectus'), 'a thing belonging to the passive power of the intellect', 'thing belonging to the passive power of the intellect').
st_adjective(differentiated_by_past_and_present, la('diversificatus per praeteritum et praesens', 'diversificata per praeteritum et praesens', 'diversificatum per praeteritum et praesens'), 'differentiated by past and present', 'thing differentiated by past and present').
st_adjective(distinguished_from_the_intellect_in_the_order_of_ascent, la('ab intellectu distinctus in ordine ascendendi', 'ab intellectu distincta in ordine ascendendi', 'ab intellectu distinctum in ordine ascendendi'), 'distinguished from the intellect in the order of ascent', 'thing distinguished from the intellect in the order of ascent').
st_adjective(compared_to_the_intellect_as_time_to_eternity, la('comparatus ad intellectum sicut tempus ad aeternitatem', 'comparata ad intellectum sicut tempus ad aeternitatem', 'comparatum ad intellectum sicut tempus ad aeternitatem'), 'compared to the intellect as time to eternity', 'thing compared to the intellect as time to eternity').
st_adjective(that_in_which_man_excels_irrational_animals, la('id quo homo irrationabilibus animalibus antecellit', 'id quo homo irrationabilibus animalibus antecellit', 'id quo homo irrationabilibus animalibus antecellit'), 'that in which man excels irrational animals', 'thing in which man excels irrational animals').
st_adjective(compared_to_understanding_as_movement_to_rest, la('comparatus ad intelligere sicut moveri ad quiescere', 'comparata ad intelligere sicut moveri ad quiescere', 'comparatum ad intelligere sicut moveri ad quiescere'), 'compared to understanding as movement to rest', 'thing compared to understanding as movement to rest').
st_adjective(related_to_the_angelic_power_of_knowing_as_imperfect_to_perfect, la('comparatus ad vim cognoscitivam Angelorum ut imperfectum ad perfectum', 'comparata ad vim cognoscitivam Angelorum ut imperfectum ad perfectum', 'comparatum ad vim cognoscitivam Angelorum ut imperfectum ad perfectum'), 'related to the angels\' power of knowing as the imperfect to the perfect', 'thing related to the angels\' power of knowing as the imperfect to the perfect').
st_adjective(two_powers, la('duae potentiae', 'duae potentiae', 'duae potentiae'), 'two powers', 'thing that is two powers').
st_adjective(two_parts_of_the_soul, la('quod est duae partes animae', 'duae partes animae', 'quod est duae partes animae'), 'two parts of the soul', 'pair of parts of the soul').
st_adjective(related_as_what_rules_and_what_arises_from_it, la('se habens ut id quod regulat et id quod ab eo oritur', 'se habentes ut id quod regulat et id quod ab eo oritur', 'se habens ut id quod regulat et id quod ab eo oritur'), 'related as what rules and what arises from it', 'pair related as what rules and what arises from it').
st_adjective(distinguished_as_opinion_and_the_judging_mind, la('distinctus ut opinio et mens diiudicans', 'distinctae ut opinio et mens diiudicans', 'distinctum ut opinio et mens diiudicans'), 'distinguished as opinion and the judging mind', 'pair distinguished as opinion and the judging mind').
st_adjective(distinguished_only_by_their_functions, la('non nisi per officia distinctus', 'non nisi per officia distinctae', 'non nisi per officia distinctum'), 'distinct only by their functions', 'pair distinct only by their functions').
st_adjective(related_as_medium_and_term_of_one_movement_of_reason, la('se habens ut medium et terminus unius motus rationis', 'se habentes ut medium et terminus unius motus rationis', 'se habens ut medium et terminus unius motus rationis'), 'related as the medium and the term of one movement of reason', 'pair related as the medium and the term of one movement of reason').
st_adjective(considering_man_otherwise_than_reason, la('hominem aliter quam ratio intuens', 'hominem aliter quam ratio intuens', 'hominem aliter quam ratio intuens'), 'a power considering man otherwise than reason', 'power considering man otherwise than reason').
st_adjective(of_indivisible_things_in_which_there_is_nothing_false, la('indivisibilium in quibus non est falsum', 'indivisibilium in quibus non est falsum', 'quod est indivisibilium in quibus non est falsum'), 'of indivisible things in which there is nothing false', 'knowledge of indivisible things in which there is nothing false').
st_adjective(apprehensive_and_motive_respectively, la('quod est alter apprehensivus, alter motivus', 'alter apprehensivus, alter motivus', 'quod est alter apprehensivus, alter motivus'), 'the one apprehensive and the other motive', 'pair of which the one is apprehensive and the other motive').
st_adjective(having_objects_differing_in_ratio_as_the_true_and_the_good, la('habens obiecta ratione differentia, verum et bonum', 'habentes obiecta ratione differentia, verum et bonum', 'habens obiecta ratione differentia, verum et bonum'), 'powers whose objects differ in nature as the true and the good', 'pair of powers whose objects differ in nature as the true and the good').
st_adjective(related_as_one_becoming_the_other_by_extension, la('se habens ut unum quod per extensionem fit alterum', 'se habentes ut unum quod per extensionem fit alterum', 'se habens ut unum quod per extensionem fit alterum'), 'related as one that becomes the other by extension', 'pair related as one that becomes the other by extension').
st_adjective(differing_by_what_is_accidental_to_the_ratio_of_the_object, la('differens per id quod accidentaliter se habet ad rationem obiecti', 'differentes per id quod accidentaliter se habet ad rationem obiecti', 'differens per id quod accidentaliter se habet ad rationem obiecti'), 'distinguished only by what is accidental to the nature of the object', 'pair distinguished only by what is accidental to the nature of the object').
st_adjective(differentiated_by_differences_that_differentiate_the_sensitive_powers, la('diversificatus per differentias quae diversificant sensitivas potentias', 'diversificata per differentias quae diversificant sensitivas potentias', 'diversificatum per differentias quae diversificant sensitivas potentias'), 'differentiated by differences that differentiate the sensitive powers', 'thing differentiated by differences that differentiate the sensitive powers').
st_adjective(divided_against_the_powers_in_one_division, la('divisus contra potentias sub una divisione', 'divisa contra potentias sub una divisione', 'divisum contra potentias sub una divisione'), 'divided against powers under one division', 'thing divided against powers under one division').
st_adjective(opposed_to_sensuality, la('oppositus sensualitati', 'opposita sensualitati', 'oppositum sensualitati'), 'opposed to sensuality', 'thing opposed to sensuality').
st_adjective(related_to_opposites, la('se habens ad opposita', 'se habens ad opposita', 'se habens ad opposita'), 'related to opposites', 'thing related to opposites').
st_adjective(able_to_be_laid_aside, la('potens deponi', 'potens deponi', 'potens deponi'), 'able to be laid aside', 'thing able to be laid aside').
st_adjective(said_to_witness_bind_incite_and_accuse, la('dictus testificari, ligare, instigare et accusare', 'dicta testificari, ligare, instigare et accusare', 'dictum testificari, ligare, instigare et accusare'), 'said to witness, bind, incite and accuse', 'thing said to witness, bind, incite and accuse').
st_adjective(the_unchangeable_rules_by_which_we_judge, la('regulas incommutabiles continens quibus iudicamus', 'regulas incommutabiles continens quibus iudicamus', 'regulas incommutabiles continens quibus iudicamus'), 'the unchangeable rules by which we judge', 'thing containing the unchangeable rules by which we judge').
st_sense(sensus(de_mente_pro_anima_intellectiva_a_principaliori_virtute_nominata), 'de mente pro anima intellectiva, quae nominatur a principaliori sua virtute', 'of the mind taken for the intellectual soul, named from its chief power').
st_sense(sensus(de_mente_pro_ipsa_potentia), 'de mente pro ipsa potentia', 'of the mind taken for the power itself').
st_sense(sensus(secundum_diversas_rationes_obiectorum), 'secundum diversas rationes obiectorum', 'according to the different formalities of their objects').
st_sense(sensus(quantum_ad_modum_operandi_sine_organo_corporali), 'quantum ad modum operandi sine organo corporali', 'as to the mode of operating without a corporeal organ').
st_sense(sensus(quantum_ad_ipsum_intelligere), 'quantum ad ipsum intelligere', 'as to understanding itself').
st_sense(sensus(quantum_ad_hoc_quod_tota_virtus_in_intellectu_consistat), 'quantum ad hoc quod tota virtus in intellectu consistat', 'as to the whole power consisting in the intellect').
st_sense(sensus(quod_ex_immaterialitate_habet_virtutem_ad_intelligendum), 'quod ex immaterialitate habet virtutem ad intelligendum', 'that from its immateriality it has the power of understanding').
st_sense(sensus(quod_ipsa_immaterialitas_sit_eius_intellectus), 'quod ipsa immaterialitas sit eius intellectus', 'that its immateriality is its intellect').
st_sense(sensus(de_primo_et_secundo_modo_passionis), 'de primo et secundo modo passionis', 'of passion in the first and second senses').
st_sense(sensus(de_tertio_modo_passionis), 'de tertio modo passionis', 'of passion in the third sense').
st_sense(sensus(de_intellectu_passivo_qui_est_actus_organi_corporalis), 'de intellectu passivo, qui est actus organi corporalis', 'of the so-called passive intellect, which is the act of a corporeal organ').
st_sense(sensus(de_intellectu_possibili_qui_non_est_passivus_nisi_tertio_modo), 'de intellectu possibili, qui non est passivus nisi tertio modo', 'of the possible intellect, which is passive only in the third sense').
st_sense(sensus(si_ad_idem_actio_et_passio_referantur), 'si ad idem actio et passio referantur', 'if the action and the passion are referred to the same thing').
st_sense(sensus(si_ad_diversa_referantur), 'si ad diversa referantur', 'if they are referred to different things').
st_sense(sensus(quantum_ad_hoc_quod_uterque_est_in_potentia_ad_sua_obiecta), 'quantum ad hoc quod uterque est in potentia ad sua obiecta', 'as to each being in potency to its objects').
st_sense(sensus(quantum_ad_hoc_quod_obiecta_actu_extra_animam_inveniantur), 'quantum ad hoc quod obiecta actu extra animam inveniantur', 'as to the objects being found in act outside the soul').
st_sense(sensus(quantum_ad_rationem_propter_quam_lumen_requiritur), 'quantum ad rationem propter quam lumen requiritur', 'as to the reason for which light is required').
st_sense(sensus(quantum_ad_hoc_quod_sicut_lumen_ad_videndum_ita_intellectus_agens_necessarius_est), 'quantum ad hoc quod sicut lumen ad videndum, ita intellectus agens necessarius est ad intelligendum', 'as to the active intellect being necessary for understanding, as light for seeing').
st_sense(sensus(supposito_agente), 'supposito agente', 'if the agent pre-exists').
st_sense(sensus(si_agens_non_praeexistit), 'si agens non praeexistit', 'if the agent does not pre-exist').
st_sense(sensus(sicut_per_causam_universalem), 'sicut per causam universalem', 'as by a universal cause').
st_sense(sensus(quasi_anima_nullam_particularem_virtutem_participet), 'quasi anima nullam particularem virtutem participet', 'as though the soul derived no particular power').
st_sense(sensus(quia_non_est_ex_parte_intellectus_agentis_quod_quandoque_non_intelligimus), 'quia non est ex parte intellectus agentis quod quandoque non intelligimus', 'because it is not owing to the active intellect that sometimes we do not understand').
st_sense(sensus(quasi_intellectus_agens_sit_substantia_semper_actu_intelligens), 'quasi intellectus agens sit substantia semper actu intelligens', 'as though the active intellect were a substance always actually understanding').
st_sense(sensus(si_intellectus_agens_compararetur_ad_possibilem_ut_obiectum_agens_ad_potentiam), 'si intellectus agens compararetur ad possibilem ut obiectum agens ad potentiam', 'if the active intellect were related to the possible as an active object to a power').
st_sense(sensus(cum_se_habeat_ut_faciens_obiecta_in_actu), 'cum se habeat ut faciens obiecta in actu', 'since it is related as making the objects to be in act').
st_sense(sensus(respectu_eiusdem), 'respectu eiusdem', 'with regard to the same thing').
st_sense(sensus(respectu_immaterialitatis_et_determinatarum_specierum), 'respectu immaterialitatis et determinatarum specierum', 'with regard to immateriality and to determinate species').
st_sense(sensus(quia_non_est_actus_alicuius_organi_corporalis), 'quia non est actus alicuius organi corporalis', 'because it is not the act of any corporeal organ').
st_sense(sensus(quasi_sit_aliqua_substantia_separata), 'quasi sit aliqua substantia separata', 'as though it were a separate substance').
st_sense(sensus(secundum_habitudinem_ad_omnia_a_quibus_abstrahit_universale), 'secundum habitudinem ad omnia a quibus abstrahit universale', 'in its relation to all the things from which it abstracts the universal').
st_sense(sensus(in_omnibus_habentibus_intellectum), 'in omnibus habentibus intellectum', 'in all that have an intellect').
st_sense(sensus(in_virtute_eiusdem_speciei_ab_uno_principio_derivata), 'in virtute eiusdem speciei ab uno principio derivata', 'in a power of the same species derived from one principle').
st_sense(sensus(in_virtute_eadem_numero), 'in virtute eadem numero', 'in a power the same in number').
st_sense(sensus(ex_parte_obiecti_prout_praeteritum_est_hic_et_nunc), 'ex parte obiecti, prout praeteritum est hic et nunc', 'on the part of the object, as the past is here and now').
st_sense(sensus(ex_parte_actus_secundum_quod_intelligit_se_prius_intellexisse), 'ex parte actus, secundum quod intelligit se prius intellexisse', 'on the part of the act, as it understands that it previously understood').
st_sense(sensus(si_ista_tria_accipiantur_pro_tribus_potentiis), 'si ista tria accipiantur pro tribus potentiis', 'if these three are taken for three powers').
st_sense(sensus(secundum_intentionem_augustini_qui_memoriam_accipit_pro_habituali_retentione), 'secundum intentionem Augustini, qui memoriam accipit pro habituali animae retentione', 'in Augustine\'s meaning, who takes memory for the soul\'s habit of retention').
st_sense(sensus(si_oriatur_sicut_potentia_a_potentia), 'si oriatur sicut potentia a potentia', 'if it arose as a power from a power').
st_sense(sensus(si_oriatur_sicut_actus_ex_habitu), 'si oriatur sicut actus ex habitu', 'if it arises as act from habit').
st_sense(sensus(secundum_distinctionem_potentiarum), 'secundum distinctionem potentiarum', 'according to the distinction of powers').
st_sense(sensus(secundum_ordinem_actuum), 'secundum ordinem actuum', 'according to the order of actions').
st_sense(sensus(de_esse_in_aeternitate_et_in_tempore_proprie_dicto), 'de esse in aeternitate et in tempore proprie dicto', 'of being in eternity and in time properly so called').
st_sense(sensus(de_comparatione_immobilis_ad_mobile), 'de comparatione immobilis ad mobile', 'of the comparison of the immovable to the movable').
st_sense(sensus(de_partibus_secundum_distinctionem_potentiarum), 'de partibus secundum distinctionem potentiarum', 'of parts according to the distinction of powers').
st_sense(sensus(de_partitionibus_secundum_diversa_officia), 'de partitionibus secundum diversa officia', 'of parts according to their various functions').
st_sense(sensus(inquantum_principia_inferioris_deducuntur_a_principiis_superioris), 'inquantum principia quibus utitur inferior ratio, deducuntur a principiis superioris rationis', 'as far as the principles of the lower reason are drawn from the principles of the higher').
st_sense(sensus(quasi_potentia_ex_potentia_oriatur), 'quasi potentia ex potentia oriatur', 'as though a power arose from a power').
st_sense(sensus(secundum_diversam_aptitudinem_ad_recipiendum_diversos_habitus), 'secundum diversam aptitudinem ad recipiendum diversos habitus', 'according to a different aptitude for receiving various habits').
st_sense(sensus(quasi_sint_duae_potentiae), 'quasi sint duae potentiae', 'as though they were two powers').
st_sense(sensus(si_distinctio_sit_secundum_diversitatem_potentiarum), 'si distinctio sit secundum diversitatem potentiarum', 'if the distinction is according to the variety of powers').
st_sense(sensus(cum_distinctio_sit_secundum_diversitatem_actuum), 'cum distinctio sit secundum diversitatem actuum', 'since the distinction is according to the variety of acts').
st_sense(sensus(de_distinctis_sicut_potentia_a_potentia), 'de distinctis sicut potentia a potentia', 'of things distinct as power from power').
st_sense(sensus(de_distinctis_sicut_actus_a_potentia), 'de distinctis sicut actus a potentia', 'of things distinct as act from power').
st_sense(sensus(pro_actu_intellectus_qui_transcendit_actum_rationis), 'pro actu intellectus qui transcendit actum rationis', 'for the act of the intellect which transcends the act of reason').
st_sense(sensus(pro_potentia_alia_ab_intellectu), 'pro potentia alia ab intellectu', 'for a power distinct from the intellect').
st_sense(sensus(de_differentia_actuum_quae_non_potest_reduci_in_idem_principium), 'de differentia actuum quae non potest reduci in idem principium', 'of a difference of acts which cannot be reduced to the same principle').
st_sense(sensus(de_differentia_actuum_quae_reducitur_in_idem_principium), 'de differentia actuum quae reducitur in idem principium', 'of a difference of acts which is reduced to the same principle').
st_sense(sensus(quasi_dirigens_ad_motum_secundum_modum_suae_apprehensionis), 'quasi dirigens ad motum, secundum modum suae apprehensionis', 'as directing towards movement, according to its mode of apprehension').
st_sense(sensus(quasi_exequens_motum), 'quasi exequens motum', 'as executing movement').
st_sense(sensus(de_bono_ordinabili_ad_opus_sub_ratione_veri), 'de bono ordinabili ad opus, sub ratione veri', 'of the good directed to operation, under the aspect of truth').
st_sense(sensus(quasi_verum_et_bonum_differant_ut_diversae_rationes_obiecti_intellectus), 'quasi verum et bonum differant ut diversae rationes obiecti intellectus', 'as though the true and the good differed as diverse formalities of the intellect\'s object').
st_sense(sensus(si_divisio_sit_secundum_diversitatem_potentiarum), 'si divisio sit secundum diversitatem potentiarum', 'if the division is by the variety of powers').
st_sense(sensus(si_divisio_attendatur_secundum_diversitatem_actuum), 'si divisio attendatur secundum diversitatem actuum', 'if the division is taken from the variety of acts').
st_sense(sensus(de_oppositis_sicut_diversis_speciebus_unius_generis), 'de oppositis sicut diversis speciebus unius generis', 'of opposites as different species of one genus').
st_sense(sensus(de_oppositione_actuum), 'de oppositione actuum', 'of an opposition of acts').
st_sense(sensus(sicut_ad_potentiam_cui_attribuuntur), 'sicut ad potentiam cui attribuuntur', 'as to the power to which they are attributed').
st_sense(sensus(quasi_habitus_earum_sit_ipsa_potentia), 'quasi habitus earum sit ipsa potentia', 'as though their habit were the power itself').
st_sense(sensus(secundum_quod_spiritus_pro_mente_ponitur_quia_est_mentis_dictamen), 'secundum quod spiritus pro mente ponitur, quia est quoddam mentis dictamen', 'so far as spirit is the same as mind, conscience being a pronouncement of the mind').
st_sense(sensus(quasi_conscientia_sit_ipsa_mens_vel_potentia), 'quasi conscientia sit ipsa mens vel potentia', 'as though conscience were the mind itself, or a power').
st_sense(sensus(sicut_cognitum_in_cognitione), 'sicut cognitum in cognitione', 'as the thing known is in knowledge').

%   ---------------------------------------------------------------- I q.80

st_name(habentia_cognitionem, 'habentia cognitionem', 'things that have knowledge').
st_name(appetitus_sensitivus_et_intellectivus, 'appetitus sensitivus et intellectivus', 'the sensitive and intellectual appetites').
st_name(vis_motiva_consequens_intellectum_et_sensum, 'vis motiva consequens intellectum et vis motiva consequens sensum', 'the motive power following the intellect and that following sense').
st_name(appetitus_superior, 'appetitus superior', 'the higher appetite').
st_noun(a_special_power_of_the_soul, 'specialis potentia animae', f, 'special power of the soul', a).
st_adjective(having_an_inclination_above_the_natural_inclination, la('habens inclinationem supra modum inclinationis naturalis', 'habentia inclinationem supra modum inclinationis naturalis', 'habens inclinationem supra modum inclinationis naturalis'), 'things having an inclination surpassing the natural inclination', 'thing having an inclination surpassing the natural inclination').
st_adjective(common_to_animate_and_inanimate_things, la('communis animatis et inanimatis', 'communis animatis et inanimatis', 'commune animatis et inanimatis'), 'common to animate and inanimate things', 'thing common to animate and inanimate things').
st_adjective(having_the_same_object_as_the_apprehensive_power, la('habens idem obiectum quod vis apprehensiva', 'habens idem obiectum quod vis apprehensiva', 'habens idem obiectum quod vis apprehensiva'), 'a thing having the same object as the apprehensive power', 'thing having the same object as the apprehensive power').
st_adjective(regarding_the_desirable_in_general, la('respiciens appetibile in communi', 'respiciens appetibile in communi', 'respiciens appetibile in communi'), 'a power regarding the desirable in general', 'power regarding the desirable in general').
st_adjective(having_forms_above_the_mode_of_natural_forms, la('habens formas supra modum formarum naturalium', 'habentia formas supra modum formarum naturalium', 'habens formas supra modum formarum naturalium'), 'things having forms above the manner of natural forms', 'thing having forms above the manner of natural forms').
st_adjective(that_by_which_the_animal_desires_what_it_apprehends, la('id per quod animal appetere potest ea quae apprehendit', 'id per quod animal appetere potest ea quae apprehendit', 'id per quod animal appetere potest ea quae apprehendit'), 'that by which the animal is able to desire what it apprehends', 'thing by which the animal is able to desire what it apprehends').
st_adjective(differing_by_what_is_accidental_to_the_appetible, la('differentes per id quod accidit appetibili', 'differentes per id quod accidit appetibili', 'differens per id quod accidit appetibili'), 'distinguished by what is accidental to the appetible', 'pair distinguished by what is accidental to the appetible').
st_adjective(tending_only_to_singular_things, la('tendentes in res singulares tantum', 'tendentes in res singulares tantum', 'tendens in res singulares tantum'), 'powers tending only to individual things', 'pair tending only to individual things').
st_adjective(moved_by_apprehended_things_of_different_genera, la('moti ab apprehensis alterius generis', 'motae ab apprehensis alterius generis', 'motum ab apprehensis alterius generis'), 'moved by apprehended things of different genera', 'pair of powers moved by apprehended things of different genera').
st_adjective(distinguished_by_the_differences_of_things_apprehended_as_by_proper_objects, la('distincti secundum differentiam apprehensorum sicut secundum propria obiecta', 'distinctae secundum differentiam apprehensorum sicut secundum propria obiecta', 'distinctum secundum differentiam apprehensorum sicut secundum propria obiecta'), 'distinguished by the differences of the things apprehended as by their proper objects', 'pair distinguished by the differences of the things apprehended as by their proper objects').
st_adjective(moving_by_means_of_the_lower_appetite, la('movens mediante appetitu inferiori', 'movens mediante appetitu inferiori', 'movens mediante appetitu inferiori'), 'a thing moving by means of the lower appetite', 'thing moving by means of the lower appetite').
st_adjective(requiring_another_motive_power, la('requirens aliam vim motivam', 'requirens aliam vim motivam', 'requirens aliam vim motivam'), 'a thing requiring another motive power', 'thing requiring another motive power').
st_sense(sensus(secundum_modum_communem_quo_invenitur_in_omnibus), 'secundum modum communem quo invenitur in omnibus', 'in the common manner in which it is found in all things').
st_sense(sensus(supra_modum_communem_in_habentibus_cognitionem), 'supra modum communem, prout invenitur in habentibus cognitionem', 'above the common manner, as it is found in things that have knowledge').
st_sense(sensus(quantum_ad_res_extra_animam_in_quas_fertur), 'quantum ad res extra animam in quas fertur', 'as to the things outside the soul to which it tends').
st_sense(sensus(quantum_ad_rationem_secundum_quam_fertur), 'quantum ad rationem secundum quam fertur', 'as to the aspect under which it tends to them').

%   ---------------------------------------------------------------- derived

label(Id, la, L) :- st_noun(Id, L, _, _, _).
label(Id, en, L) :- st_noun(Id, _, _, L, _).
lex(Id, la, noun(L, G)) :- st_noun(Id, L, G, _, _).
lex(Id, en, noun(L, A)) :- st_noun(Id, _, _, L, A).

label(Id, la, N) :- st_adjective(Id, la(_, _, N), _, _).
label(Id, en, E) :- st_adjective(Id, _, E, _).
lex(Id, la, adj(M, F, N)) :- st_adjective(Id, la(M, F, N), _, _).
lex(Id, en, adj(E)) :- st_adjective(Id, _, E, _).
lex(Id, en, noun(N, a)) :- st_adjective(Id, _, _, N).

label(Id, la, L) :- st_name(Id, L, _).
label(Id, en, L) :- st_name(Id, _, L).
lex(Id, la, noun(L, G)) :- st_name(Id, L, _), ( name_gender(Id, G0) -> G = G0 ; G = n ).
lex(Id, en, noun(L, none)) :- st_name(Id, _, L).
singular_name(Id) :- st_name(Id, _, _).

%   Names of several together, with a plural copula (I q.36 a.4).
plural_name(pater_et_filius).
plural_name(spiritus_sanctus_et_pater).
plural_name(appropriationes_doctorum).
plural_name(attributa_essentialia).
plural_name(tres_personae).
plural_name(veritas_liber_vitae_qui_est).
plural_name(relationes_personales).
plural_name(actus_notionales).
plural_name(filius_et_spiritus_sanctus).
plural_name(missiones_filii_et_spiritus_sancti).
plural_name(patres_veteris_testamenti).
plural_name(christus_et_beati).
plural_name(sacramenta_novae_legis).
plural_name(creaturae_visibiles_illae).
plural_name(entia_intellecta_sine_habitudine_ad_causam).
plural_name(necessaria_in_rebus).
plural_name(mathematica).
plural_name(exemplaria_prima_rerum).
plural_name(caelum_et_terra).
plural_name(substantiae_immateriales).
plural_name(creaturae_facientes_ex_contrario).
plural_name(proprietates_creaturae).
plural_name(ea_quae_sunt_a_natura).
plural_name(artes_et_habitationes).
plural_name(bonum_et_malum).
plural_name(malum_et_peius).
plural_name(res_malae_apud_nos).
plural_name(causae_mali).
plural_name(angeli).
plural_name(plures_angeli).
plural_name(angelus_et_corpus).
plural_name(anima_et_daemon).
plural_name(duae_animae).
plural_name(intellectus_et_intellectum_angeli).
plural_name(daemones).
plural_name(angeli_superiores).
plural_name(homines).
plural_name(resurgentes).
plural_name(prophetae).
plural_name(futura).
plural_name(angeli_boni).
plural_name(cognitio_matutina_et_vespertina).
plural_name(bonum_et_verum).
plural_name(intellectus_et_voluntas).
plural_name(homines_mali).
plural_name(aquae_supra_firmamentum).
plural_name(aquae_supra_et_infra_firmamentum).
plural_name(omnes_aquae).
plural_name(anima_et_angelus).
plural_name(mens_notitia_et_amor).
plural_name(potentiae_animae).
plural_name(potentiae_sensitivae).
plural_name(sonus_et_color).
plural_name(nutritivum_augmentativum_generativum).
plural_name(sensus_exteriores).
plural_name(sensibilia_communia).
plural_name(phantasia_et_memoria).
plural_name(aestimativa_et_memorativa).
plural_name(cogitativa_et_reminiscitiva).
plural_name(potentiae_vegetativae).
plural_name(ratio_superior_et_inferior).
plural_name(scientificum_et_ratiocinativum).
plural_name(intellectus_speculativus_et_practicus).
plural_name(aestimativa_et_imaginativa).
plural_name(habentia_cognitionem).
plural_name(appetitus_sensitivus_et_intellectivus).
plural_name(vis_motiva_consequens_intellectum_et_sensum).
name_gender(terra, f).
name_gender(aquae_supra_firmamentum, f).
name_gender(aquae_supra_et_infra_firmamentum, f).
name_gender(omnes_aquae, f).
name_gender(congregatio_aquarum, f).
name_gender(productio_plantarum, f).
name_gender(productio_mineralium, f).
name_gender(productio_spinarum_et_tribulorum, f).
name_gender(luna, f).
name_gender(productio_luminarium, f).
name_gender(causa_productionis_luminarium, f).
name_gender(distinctio_temporum, f).
name_gender(productio_piscium_et_avium, f).
name_gender(productio_avium, f).
name_gender(productio_piscium, f).
name_gender(productio_animalium_terrestrium, f).
name_gender(enumeratio_quadrupedum, f).
name_gender(factio_hominis, f).
name_gender(productio_animalium_ex_corruptione_inanimatorum, f).
name_gender(productio_animalium_venenosorum, f).
name_gender(completio_divinorum_operum, f).
name_gender(expositio_creationis_per_hominem, f).
name_gender(expositio_requiei_per_hominem, f).
name_gender(dies_septimus, m).
name_gender(enumeratio_septem_dierum, f).
name_gender(distinctio_ignis_et_aeris, f).
name_gender(productio_avium_et_hominis, f).
name_gender(productio_lucis_et_luminarium, f).
name_gender(descriptio_creationis, f).
name_gender(descriptio_creationis_et_secundae_diei, f).
name_gender(spiritus_dei, m).
name_gender(additio_verbi_fecit, f).
name_gender(divisio_diei_per_vespere_et_mane, f).
name_gender(dictio_dies_unus, f).
name_gender(anima_et_angelus, f).
name_gender(scientia_magistri_et_discipuli, f).
name_gender(embryo, m).
name_gender(essentia_animae, f).
name_gender(mens_notitia_et_amor, f).
name_gender(potentiae_animae, f).
name_gender(potentiae_sensitivae, f).
name_gender(sonus_et_color, f).
name_gender(res_cognita_et_appetita, f).
name_gender(sensus_hominis, m).
name_gender(phantasia, f).
name_gender(memoria, f).
name_gender(vis_concupiscibilis, f).
name_gender(nutritivum_augmentativum_generativum, f).
name_gender(vis_generativa, f).
name_gender(vis_augmentativa, f).
name_gender(vis_nutritiva, f).
name_gender(natura_corporea, f).
name_gender(sensus_exteriores, m).
name_gender(tactus, m).
name_gender(gustus, m).
name_gender(sensus_communis, m).
name_gender(intellectus_noster, m).
name_gender(vis_aestimativa, f).
name_gender(phantasia_et_memoria, f).
name_gender(aestimativa_et_memorativa, f).
name_gender(cogitativa_et_reminiscitiva, f).
name_gender(visio_spiritualis, f).
name_gender(intellectus_hominis, m).
name_gender(intellectus_agens, m).
name_gender(intellectus_possibilis, m).
name_gender(potentiae_vegetativae, f).
name_gender(operatio_intellectus, f).
name_gender(homo, m).
name_gender(memoria_conservativa, f).
name_gender(memoria_praeteriti_ut_praeteriti, f).
name_gender(memoria_praeteritorum, f).
name_gender(intellectus_in_habitu, m).
name_gender(memoria_intellectiva, f).
name_gender(memoria_sensitiva, f).
name_gender(memoria_augustini, f).
name_gender(ratio_in_homine, f).
name_gender(ratio_superior_et_inferior, f).
name_gender(scientificum_et_ratiocinativum, f).
name_gender(intelligentia, f).
name_gender(intellectus_speculativus_et_practicus, f).
name_gender(aestimativa_et_imaginativa, f).
name_gender(intellectus_practicus, m).
name_gender(synderesis, f).
name_gender(conscientia, f).
name_gender(habentia_cognitionem, f).
name_gender(appetitus_sensitivus_et_intellectivus, m).
name_gender(vis_motiva_consequens_intellectum_et_sensum, f).
name_gender(appetitus_superior, m).
name_gender(anima_humana, f).

label(Id, la, L) :- st_sense(Id, L, _).
label(Id, en, L) :- st_sense(Id, _, L).

concept(Id, term)  :- st_noun(Id, _, _, _, _).
concept(Id, term)  :- st_adjective(Id, _, _, _).
concept(Id, term)  :- st_name(Id, _, _).
concept(Id, sense) :- st_sense(Id, _, _).

%   Citations of premisses.  supra(Art): a conclusion of an earlier
%   article, checked against it; ex(Art): "ut ex dictis patet", drawn
%   from that article but not one of its stated conclusions; infra(Art):
%   shown later; subintellecta: a premiss St Thomas leaves unstated.
citation(Id, la, T) :- st_cite(Id, T, _).
citation(Id, en, T) :- st_cite(Id, _, T).
citation(supra(A), Lang, T) :- st_ref(A, Lang, R), ref_word(supra, Lang, W), format(atom(T), '~w ~w', [W, R]).
citation(ex(A), Lang, T)    :- st_ref(A, Lang, R), ref_word(ex, Lang, W), format(atom(T), '~w ~w', [W, R]).
citation(infra(A), Lang, T) :- st_ref(A, Lang, R), ref_word(infra, Lang, W), format(atom(T), '~w ~w', [W, R]).
citation(subintellecta, la, 'subintellecta').
citation(subintellecta, en, 'understood').
citation(subintellecta(_), Lang, T) :- citation(subintellecta, Lang, T).

ref_word(supra, la, 'supra,').      ref_word(supra, en, 'shown in').
ref_word(ex, la, 'ex dictis,').     ref_word(ex, en, 'from what is said in').
ref_word(infra, la, 'infra,').      ref_word(infra, en, 'shown later,').

st_ref(st(i, Q, A), _, T) :- format(atom(T), 'I q.~w a.~w', [Q, A]).

concept(Q, question) :- question(Q, _, _).
concept(A, article)  :- article(A, _, _, _).
