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
lex(Id, la, noun(L, n)) :- st_name(Id, L, _).
lex(Id, en, noun(L, none)) :- st_name(Id, _, L).
singular_name(Id) :- st_name(Id, _, _).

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
