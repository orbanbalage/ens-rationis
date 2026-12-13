/*  logic/data/concepts.pl -- the second intentions of the Logic.

    The notions logic itself studies (Hugon, Apparatus, p. 17: the formal
    object of logic is the ens rationis that directs the three acts of the
    mind).  Each is a neutral ID; IDs that would otherwise clash are
    namespaced as Kind(Name), e.g. matter(necessary) and mode(necessary).

    Labels are in lexicon_la.pl and lexicon_en.pl.
*/

:- encoding(utf8).

:- discontiguous concept/2, cites/2.

%   The three acts of the mind and their signs (Hugon, Logica Minor,
%   tractatus I-III).
concept(act(simple_apprehension), act_of_mind).
concept(act(judgment),            act_of_mind).
concept(act(reasoning),           act_of_mind).
concept(sign(term),               sign).
concept(sign(proposition),        sign).
concept(sign(argumentation),      sign).

act_sign(act(simple_apprehension), sign(term)).
act_sign(act(judgment),            sign(proposition)).
act_sign(act(reasoning),           sign(argumentation)).

concept(ens_rationis, logic).
concept(first_intention,  intention).
concept(second_intention, intention).

%   Predicables, ranks, modes of predicating per se.
concept(predicable(genus),      predicable).
concept(predicable(species),    predicable).
concept(predicable(difference), predicable).
concept(predicable(property),   predicable).
concept(predicable(accident),   predicable).
concept(rank(supreme),          rank).
concept(rank(subalternate),     rank).
concept(rank(lowest),           rank).
concept(per_se(first_mode_primo),   per_se_mode).
concept(per_se(first_mode_secundo), per_se_mode).
concept(per_se(second_mode),        per_se_mode).
concept(univocal,   term_division).
concept(analogous,  term_division).
concept(equivocal,  term_division).
concept(porphyrian_tree, schema).
concept(differ(numerically), difference_kind).
concept(differ(in_species),  difference_kind).
concept(differ(in_genus),    difference_kind).
concept(differ(totally),     difference_kind).
concept(accident(separable),   accident_kind).
concept(accident(inseparable), accident_kind).

%   The proposition.
concept(form(a), form).
concept(form(e), form).
concept(form(i), form).
concept(form(o), form).
concept(quantity(universal),  quantity).
concept(quantity(particular), quantity).
concept(quantity(singular),   quantity).
concept(quantity(indefinite), quantity).
concept(quality(affirmative), quality).
concept(quality(negative),    quality).
concept(matter(necessary),    matter).
concept(matter(contingent),   matter).
concept(matter(remote),       matter).
concept(truth_value(true),         truth_value).
concept(truth_value(false),        truth_value).
concept(truth_value(undetermined), truth_value).
concept(distributed,          supposition).

%   Opposition, equipollence, modals, conversion.
concept(opposition(contradictory), opposition).
concept(opposition(contrary),      opposition).
concept(opposition(subcontrary),   opposition).
concept(opposition(subaltern),     opposition).
concept(square_of_opposition,      schema).
concept(equipollence,              equipollence).
concept(mode(necessary),  mode).
concept(mode(impossible), mode).
concept(mode(possible),   mode).
concept(mode(contingent), mode).
concept(conversion(simple),         conversion).
concept(conversion(per_accidens),   conversion).
concept(conversion(contraposition), conversion).
concept(infinite_term,              term_division).

%   The syllogism.
concept(syllogism, argumentation).
concept(term(major),  syllogistic_term).
concept(term(minor),  syllogistic_term).
concept(term(middle), syllogistic_term).
concept(premiss(major), premiss).
concept(premiss(minor), premiss).
concept(conclusion,     premiss).
concept(rule(R), syllogism_rule) :- syllogism:rule(R, _).
concept(figure(F), figure) :- syllogism:figure(F, _, _).
concept(direction(direct),   direction).
concept(direction(indirect), direction).
concept(system(scholastic), mood_system).
concept(system(galenic),    mood_system).
concept(M, mood) :- syllogism:mood_name(M, _, _, _).
concept(figure_rule(R), figure_rule) :- syllogism:figure_rule(_, R).
concept(dictum_de_omni,  principle).
concept(dictum_de_nullo, principle).
concept(perfect_syllogism,   syllogism_kind).
concept(imperfect_syllogism, syllogism_kind).

%   Reduction.
concept(reduction(direct),          reduction).
concept(reduction(per_impossibile), reduction).
concept(reduction(transpose),       reduction).

%   Hypothetical syllogisms.
concept(hypothetical(conditional), hypothetical).
concept(hypothetical(disjunctive), hypothetical).
concept(hypothetical(conjunctive), hypothetical).
concept(hyp_mood(ponens(first)),   hypothetical_mood).
concept(hyp_mood(tollens(first)),  hypothetical_mood).
concept(hyp_mood(tollens(second)), hypothetical_mood).
concept(hyp_mood(ponens(second)),  hypothetical_mood).
concept(hyp_mood(ponendo_tollens), hypothetical_mood).
concept(hyp_mood(tollendo_ponens), hypothetical_mood).
concept(legitimacy(legitimate),    legitimacy).
concept(legitimacy(sophistic),     legitimacy).
concept(legitimacy(not_per_se),    legitimacy).

%   Where each doctrine rests (from sources/logic-map.md).
cites(square_of_opposition, hugon(logica, loc(minor, tr(2), q(3), a(1)), page(153))).
cites(square_of_opposition, aristotle(de_interpretatione, bekker('17a26-18a12'))).
cites(square_of_opposition, aquinas(in_periherm, book(1), lect(9-13))).
cites(conversion(simple),   hugon(logica, loc(minor, tr(2), q(3), a(2)), page(158))).
cites(conversion(simple),   aristotle(prior_analytics, bekker('25a1-25b25'))).
cites(equipollence,         hugon(logica, loc(minor, tr(2), q(3), a(3)), page(161))).
cites(equipollence,         aristotle(de_interpretatione, bekker('19b19-20b12'))).
cites(mode(necessary),      hugon(logica, loc(minor, tr(2), q(2), a(5)), page(146))).
cites(mode(necessary),      aristotle(de_interpretatione, bekker('21a34-23a26'))).
cites(matter(necessary),    hugon(logica, loc(minor, tr(2), q(2), a(2)), page(131))).
cites(matter(necessary),    aquinas(in_periherm, book(1), lect(13))).
cites(quantity(indefinite), hugon(logica, loc(minor, tr(2), q(2), a(2)), page(133))).
cites(quantity(indefinite), aquinas(in_periherm, book(1), lect(11), n(9))).
cites(quantity(indefinite), aristotle(de_interpretatione, bekker('17b29-37'))).
cites(quantity(indefinite), grenier(thomistic_philosophy, vol(1), n(45), page(31))).
cites(per_se(first_mode_primo), aristotle(posterior_analytics, bekker('73a34-b26'))).
cites(per_se(first_mode_primo), aquinas(in_post_an, book(1), lect(10))).
cites(syllogism,            hugon(logica, loc(minor, tr(3), q(1), a(2)), page(167))).
cites(syllogism,            aristotle(prior_analytics, bekker('24b18-22'))).
cites(dictum_de_omni,       aristotle(prior_analytics, bekker('24b26-30'))).
cites(rule(three_terms),    hugon(logica, loc(minor, tr(3), q(1), a(3)), page(177))).
cites(rule(three_terms),    peter_of_spain(summulae, tr(4))).
cites(figure(first),        hugon(logica, loc(minor, tr(3), q(1), a(4)), page(181))).
cites(figure(first),        aristotle(prior_analytics, bekker('25b26-29a18'))).
cites(barbara,              hugon(logica, loc(minor, tr(3), q(1), a(5)), page(187))).
cites(reduction(direct),    hugon(logica, loc(minor, tr(3), q(1), a(6)), page(194))).
cites(reduction(direct),    aristotle(prior_analytics, bekker('29a19-29b25'))).
cites(hypothetical(conditional), hugon(logica, loc(minor, tr(3), q(2), a(2)), page(207))).
cites(hypothetical(conditional), aristotle(prior_analytics, bekker('50a16-b4'))).
cites(predicable(genus),    hugon(logica, loc(minor, tr(1), q(1), a(4)), page(52))).
cites(predicable(genus),    porphyry(isagoge, c(2))).
cites(predicable(genus),    aristotle(topics, bekker('101b11-103b19'))).
