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
