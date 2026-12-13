/*  metaphysics/act_potency.pl -- act and potency: Theses I and II, and
    the three compositions they ground (Theses III, V, VII, VIII).

    Thesis I:  "Potentia et actus ita dividunt ens, ut quidquid est, vel
    sit actus purus, vel ex potentia et actu tamquam primis atque
    intrinsecis principiis necessario coalescat."

    Thesis II: "Actus, utpote perfectio, non limitatur nisi per
    potentiam ... in quo ordine actus est purus, in eodem nonnisi
    illimitatus et unicus exsistit; ubi vero est finitus ac multiplex,
    in veram incidit cum potentia compositionem."

    Lumbreras distinguishes three orders in which act and potency
    compose a creature, and the theses name each:

      existence   essence (potency) and esse (act)         Thesis III
      essence     prime matter (potency) and form (act)    Thesis VIII
      accident    substance (potency) and accidents (act)  Thesis V

    Hugon gives the relation of act and potency in thirteen effata
    (Metaphysica, Ontologia tr. I q.2 a.2, pp. 281-286; data/
    principles.pl).  The rules below use four of them:

      I     Omne ens mutabile componitur ex potentia et actu.
      V     Nihil reducitur de potentia in actum nisi per aliquod ens actu.
      IX    Actus in eo ordine quo est actus limitatur tantum ex potentia
            subjectiva.
      X     Actus multiplicatur tantum per potentiam.
*/

:- encoding(utf8).

:- module(act_potency,
          [ order/1,               % ?Order
            composition/4,         % ?Kind, ?Order, ?Potency, ?Act
            pure_in_order/2,       % ?Kind, ?Order
            pure_act/1,            % ?Kind
            limited/2,             % ?Kind, ?Order
            infinite/2,            % ?Kind, ?How
            corporeal/1,           % ?Kind
            multiplied_in_species/1, % ?Kind
            species_of_individual/2, % ?Individual, ?Species
            unique_in_order/2,     % ?Order, ?Kinds
            mutable_is_composite/1 % -Violations
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).

%!  order(?Order)
order(existence).
order(essence).
order(accident).

%!  composition(?Kind, ?Order, ?Potency, ?Act) is nondet.
%
%   existence: whatever is not the first cause has its esse from
%   another, so its esse is received in an essence that is not esse
%   (Summa I q.3 a.4: "illud cuius esse est aliud ab essentia sua,
%   habeat esse causatum ab alio"; and conversely, by Thesis II, esse
%   that is pure is unique, and it is God's: I q.44 a.1, "esse
%   subsistens non potest esse nisi unum").
%
%   essence: a body is extended and changes substantially, so its
%   essence has a determinable principle that remains through the change
%   and a determining one that comes and goes (Lumbreras on Thesis VIII).
%
%   accident: a creature acts, and its action is not its esse (only in
%   God is operation his substance: Summa I q.54 a.1-2, q.77 a.1); so
%   the acts of a creature are accidents received in its substance as
%   act in potency (I q.3 a.6: "subiectum comparatur ad accidens, sicut
%   potentia ad actum").  Thesis V adds that this composition requires
%   the composition of essence and esse: see being:accidents_need_esse/1.

composition(K, existence, essence, esse) :-
    user:kind(K),
    \+ user:uncaused(K).
composition(K, essence, prime_matter, Form) :-
    corporeal(K),
    user:substantial_form_of(K, Form).
composition(K, accident, substance, accidents) :-
    user:kind(K),
    composition(K, existence, _, _),
    once(user:has_operation(K, _)).

%!  corporeal(?Kind) is nondet.
%   Thesis VIII from the phenomena of bodies.
corporeal(K) :-
    user:kind(K),
    user:phenomenon(K, extension),
    user:phenomenon(K, substantial_change).

%!  pure_in_order(?Kind, ?Order) is nondet.
%   In this order Kind's act is not received in any potency.
pure_in_order(K, O) :-
    user:kind(K),
    order(O),
    \+ composition(K, O, _, _).

%!  pure_act(?Kind) is nondet.
%   Thesis I, first member: pure in every order.
pure_act(K) :-
    user:kind(K),
    forall(order(O), pure_in_order(K, O)).

%!  limited(?Kind, ?Order) is nondet.
%   Thesis II, effatum IX: act is limited only by the potency that
%   receives it, so it is limited exactly where there is composition.
limited(K, O) :-
    composition(K, O, _, _).

%!  infinite(?Kind, ?How) is nondet.
%   How = simpliciter for pure act.  How = secundum_quid(essence) for a
%   form not received in matter but receiving esse: Hugon, p. 279-280,
%   "forma angelica non recipitur in aliqua materia; ex qua parte nihil
%   habet quod ipsam coarctet ac limitet ... Attamen non est sua ultima
%   actualitas".
infinite(K, simpliciter) :-
    pure_act(K).
infinite(K, secundum_quid(essence)) :-
    user:kind(K),
    \+ pure_act(K),
    pure_in_order(K, essence),
    composition(K, existence, _, _).

%!  multiplied_in_species(?Kind) is nondet.
%   Effatum X: act is multiplied only by potency.  A specific form is
%   multiplied in many individuals only when received in matter.
multiplied_in_species(K) :-
    composition(K, essence, prime_matter, _).

%!  species_of_individual(?Individual, ?Species) is nondet.
%   Peter and Paul are individuals of the one species man; a pure form
%   is not multiplied, so each angel is the only member of its species
%   (Summa I q.50 a.4).
species_of_individual(I, S) :-
    user:individual_of(I, S),
    user:kind(S),
    multiplied_in_species(S).
species_of_individual(A, species(A)) :-
    user:angel_individual(A),
    \+ multiplied_in_species(angel).

%!  unique_in_order(?Order, -Kinds) is nondet.
%   The kinds whose act is pure in Order.  Thesis II: in the order of
%   esse there can be only one; tests check that there is one.
unique_in_order(O, Ks) :-
    order(O),
    findall(K, pure_in_order(K, O), Ks).

%!  mutable_is_composite(-Violations) is det.
%   Effatum I: every mutable being is composed of potency and act; and
%   its converse used in the first way (Thesis XXII): what is not
%   composed is immutable.  Violations lists kinds that break either.
mutable_is_composite(Vs) :-
    findall(mutable_but_pure(K),
            ( user:mutable(K), pure_act(K) ), V1),
    findall(immutable_but_composite(K),
            ( user:kind(K), \+ user:mutable(K), composition(K, _, _, _) ), V2),
    append(V1, V2, Vs).
