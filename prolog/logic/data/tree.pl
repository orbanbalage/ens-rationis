/*  logic/data/tree.pl -- the Porphyrian tree, the ten categories and the
    transcendentals, as language-neutral facts.

    Hugon, Logica Minor tr. I q.1 a.6 (p. 67): the tree "as emended by
    St Thomas and the Scholastics": substance, body, living body, animal,
    man, Peter.  The opposite member of each division is given too, so
    that remote matter (repugnance) can be computed.

    Labels and texts are in lexicon_la.pl, lexicon_en.pl and texts_*.pl.
*/

:- encoding(utf8).

:- discontiguous concept/2, cites/2.

%   species_of(?Species, ?Genus, ?Difference)
%   Species is constituted by Difference dividing Genus.  Difference
%   `unnamed` means the tree gives none (a species added as an example).

supreme_genus(substance).

species_of(body,                 substance,      corporeal).
species_of(incorporeal_substance, substance,     incorporeal).
species_of(living_body,          body,           animate).
species_of(inanimate_body,       body,           inanimate).
species_of(animal,               living_body,    sentient).
species_of(plant,                living_body,    insentient).
species_of(man,                  animal,         rational).
species_of(brute,                animal,         irrational).
species_of(stone,                inanimate_body, unnamed).

%   individual_of(?Individual, ?LowestSpecies)
individual_of(peter, man).
individual_of(paul,  man).

%   property_of(?Species, ?Property)   proprium in the fourth sense:
%   to every one, to it alone, and always (Isagoge c. 4).
property_of(man,    risible).

%   accident_of(?Species, ?Accident, ?Kind)   Kind: separable or inseparable.
accident_of(man, white,   separable).
accident_of(man, just,    separable).
accident_of(man, sitting, separable).
accident_of(man, running, separable).

concept(X, term) :- species_of(X, _, _).
concept(X, term) :- supreme_genus(X).
concept(X, term) :- species_of(_, _, X), X \== unnamed.
concept(X, term) :- individual_of(X, _).
concept(X, term) :- property_of(_, X).
concept(X, term) :- accident_of(_, X, _).

cites(porphyrian_tree, hugon(logica, loc(minor, tr(1), q(1), a(6)), page(67))).
cites(porphyrian_tree, porphyry(isagoge, c(2))).
cites(porphyrian_tree, aquinas(de_ente, c(2))).

%   ----------------------------------------------------------------
%   The ten categories (Hugon, Logica Minor tr. I q.1 a.7, pp. 70-75).
%
%   category_division(?Category, ?Path)  Path is Hugon's derivation
%   ("Prob. Min.", p. 74): the chain of divisions that leads to it.

category_division(substance, [exists_in_itself]).
category_division(quantity,  [exists_in_another, absolute, by_reason_of_matter]).
category_division(quality,   [exists_in_another, absolute, by_reason_of_form]).
category_division(relation,  [exists_in_another, purely_relative]).
category_division(action,    [exists_in_another, connoting_extrinsic, as_active_principle]).
category_division(passion,   [exists_in_another, connoting_extrinsic, as_passive_principle]).
category_division(where,     [exists_in_another, connoting_extrinsic, measure_of_place, place_absolutely]).
category_division(position,  [exists_in_another, connoting_extrinsic, measure_of_place, order_of_parts_in_place]).
category_division(when,      [exists_in_another, connoting_extrinsic, measure_of_time]).
category_division(habitus,   [exists_in_another, connoting_extrinsic, ornament_or_covering]).

%   Hugon's second argument (p. 75): each category answers one question.
category_question(substance, quid).
category_question(quantity,  quantus).
category_question(quality,   qualis).
category_question(relation,  cujus).
category_question(action,    quid_agat).
category_question(passion,   quid_patiatur).
category_question(where,     ubi).
category_question(when,      quando).
category_question(position,  quomodo_situs).
category_question(habitus,   quid_gerat).

%   Order of the mnemonic verse "Arbor sex servos ardore refrigerat ustos,
%   Ruri cras stabo, sed tunicatus ero" (p. 75).
category_order([substance, quantity, relation, quality, action, passion,
                where, when, position, habitus]).

concept(X, category)          :- category_division(X, _).
concept(X, category_division) :- category_division(_, P), member(X, P).
concept(X, category_question) :- category_question(_, X).

cites(categories, hugon(logica, loc(minor, tr(1), q(1), a(7)), page(70))).
cites(categories, aristotle(categories, bekker('1b25-2a4'))).
cites(categories, aristotle(metaphysics, bekker('1017a22-30'))).
cites(categories, aquinas(in_metaph, book(5), lect(9))).

%   ----------------------------------------------------------------
%   Transcendentals (Hugon tr. I q.1 a.4, p. 52; De Veritate q.1 a.1).
%   Being is above every genus and is not predicated univocally
%   (Hugon p. 67: "ens non praedicatur univoce de suis inferioribus").

transcendental(being).
transcendental(thing).
transcendental(one).
transcendental(something).
transcendental(true).
transcendental(good).

concept(X, transcendental) :- transcendental(X).

cites(transcendentals, hugon(logica, loc(minor, tr(1), q(1), a(4)), page(52))).
cites(transcendentals, aquinas(de_veritate, q(1), a(1))).

%   Univocal and analogous terms (Hugon tr. I q.1 a.3, pp. 45-47).
%   Hugon distinguishes three analogies: of proportion (the notion is in
%   one intrinsically, in the other extrinsically, by reference to the
%   first), of attribution (said of several by order to a third), and of
%   proportionality, proper or metaphorical.
%
%   analogy(?Kind, ?Term, ?Analogates, ?Example)

analogy_kind(proportion).
analogy_kind(attribution).
analogy_kind(proper_proportionality).
analogy_kind(metaphorical_proportionality).

analogy(proportion,                   healthy, [animal, food]).
analogy(attribution,                  healthy, [food, colour]).
analogy(proper_proportionality,       being,   [substance, accidental_being]).
analogy(metaphorical_proportionality, foot,    [man, mountain]).

%   Prime analogate (summum analogatum), where Hugon names one.
prime_analogate(healthy, animal).

univocal(man,    [peter, paul]).          % same notion by species
univocal(animal, [peter, ox]).            % same notion by genus only

concept(X, analogy_kind) :- analogy_kind(X).
concept(X, term) :- analogy(_, X, _).
concept(X, term) :- analogy(_, _, L), member(X, L), \+ species_of(X, _, _),
                    \+ supreme_genus(X).
concept(ox, term).

cites(analogy, hugon(logica, loc(minor, tr(1), q(1), a(3)), page(45))).
cites(analogy, aquinas(summa_theologiae, part(1), q(13), a(5))).
cites(analogy, aquinas(in_sent, book(1), d(19), q(5), a(2), ad(1))).
cites(analogy, cajetan(de_nominum_analogia)).
cites(analogy, aristotle(metaphysics, bekker('1003a33-b10'))).
