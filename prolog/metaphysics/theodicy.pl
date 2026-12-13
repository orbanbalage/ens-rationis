/*  metaphysics/theodicy.pl -- God's existence, his metaphysical essence,
    creation and premotion: Theses XXII to XXIV.
*/

:- encoding(utf8).

:- module(theodicy,
          [ how_known/2,             % ?Truth, ?Way
            way/3,                   % ?N, ?From, ?To
            series/3,                % ?N, ?Start, -Series
            terminus/3,              % ?N, ?Start, -First
            no_regress/2,            % ?N, -Argument
            metaphysical_essence/2,  % ?Kind, ?Essence
            divine_attribute/3,      % ?Kind, ?Attribute, ?Because
            can_create/1,            % ?Kind
            instrument_of/2,         % ?Action, ?Possible
            needs_premotion/1        % ?Kind
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(act_potency).
:- use_module(being).
:- use_module(psychology).
:- use_module(kb(logic/hypothetical)).

%   ----------------------------------------------------------------
%   Thesis XXII.  "Deum esse neque immediata intuitione percipimus,
%   neque a priori demonstramus, sed utique a posteriori, hoc est, per
%   ea quae facta sunt, ducto argumento ab effectibus ad causam."
%
%   Not by intuition: the proper object of our intellect is the quiddity
%   of material things (Thesis XVIII), and God is not material.  Not a
%   priori: a demonstration propter quid goes through the cause, and God
%   has none.  A posteriori: "ex quolibet autem effectu potest
%   demonstrari propriam causam eius esse" (Summa I q.2 a.2), and there
%   are effects, the things that participate esse.

%!  how_known(?Truth, ?Way)   Way: immediate_intuition, a_priori,
%   a_posteriori.  Only the ways that hold are returned.
how_known(god_exists, immediate_intuition) :-
    uncaused(G),
    object_of_intellect(man, proper, O),
    proper_object_includes(O, G).
how_known(god_exists, a_priori) :-
    uncaused(G),
    has_cause(G).
how_known(god_exists, a_posteriori) :-
    uncaused(G),
    participates_esse(K),
    effect_of(K, G), !.

uncaused(G) :- user:uncaused(G).

proper_object_includes(quiddity_of_material_things, K) :- corporeal(K).
has_cause(K) :- participates_esse(K).
effect_of(K, G) :- participates_esse(K), being:ipsum_esse_subsistens(G).

%   The five ways (Summa I q.2 a.3).  way(N, From, To): the effect the
%   argument starts from and the first it concludes to.

way(1, moved_things,                first_unmoved_mover).
way(2, subordinated_efficient_causes, first_uncaused_cause).
way(3, corruptible_things,          absolutely_necessary_being).
way(4, grades_of_perfection,        maximally_being).
way(5, order_of_the_universe,       governing_intellect).

%   step(N, X, Y): in the series of the Nth way, X depends on Y.
%
%   1. Motion.  St Thomas's own series: the stick moves the stone only
%      as moved by the hand (I q.2 a.3).  The man moves his hand by his
%      will, and the will, passing from potency to act, is moved by the
%      first mover (Thesis XXIV, premotion).
step(1, stone, stick).
step(1, stick, hand).
step(1, hand,  man).
step(1, man,   M) :- needs_premotion(man), first_cause(M).
%   2. Efficient causes in esse: whatever participates esse has it from
%      the one whose esse is unreceived (I q.44 a.1).
step(2, K, G) :- participates_esse(K), K \== G, first_cause(G).
%   3. What can be and not be (what has matter) has its being from a
%      being necessary of itself, either directly or through beings
%      necessary by another ("necessarium habens causam suae
%      necessitatis aliunde"): the angels, the human soul.
step(3, K, angel) :- contingent(K).
step(3, angel, G) :- necessary_by_another(angel), first_cause(G).
%   4. Grades: the less perfect is referred to the more, up to the
%      maximum (degrees of immateriality, Thesis XVIII).
step(4, X, Y) :-
    immateriality(X, D), D1 is D + 1, immateriality(Y, D1).
%   5. Things without knowledge act for an end; they are directed by an
%      intellect; a created intellect is itself ordered to its end by
%      another; the first is the intellect that orders all.
step(5, stone, I) :- intellect_directing(stone, I).
step(5, I, G) :- I \== G, intellectual(I), participates_esse(I), first_cause(G).

intellect_directing(K, man) :-
    \+ ( user:has_operation(K, Op), user:cognitive(Op) ),
    intellectual(man).

contingent(K) :- composition(K, essence, prime_matter, _).
necessary_by_another(K) :- participates_esse(K), \+ contingent(K).
first_cause(G) :- uncaused(G).

%!  series(?N, ?Start, -Series) is nondet.
%   The series from Start up to a member that depends on nothing
%   further.  Fails if the series does not end (a cycle).
series(N, Start, [Start|Rest]) :-
    way(N, _, _),
    climb(N, Start, [Start], Rest).

climb(N, X, Seen, [Y|Rest]) :-
    step(N, X, Y), !,
    \+ memberchk(Y, Seen),
    climb(N, Y, [Y|Seen], Rest).
climb(_, _, _, []).

%!  terminus(?N, ?Start, -First)
terminus(N, Start, First) :-
    series(N, Start, S),
    last(S, First).

%!  no_regress(?N, -Argument)
%   The step against an infinite regress, as a hypothetical syllogism
%   in the legitimate mood (tollens, second figure): if there were no
%   first, there would be no intermediate and no last; but there is a
%   last (the effect we see); therefore there is a first.
no_regress(N, argument(Major, Minor, Conclusion, Verdict)) :-
    way(N, From, To),
    Major = if(not(first(To)), not(effect(From))),
    Minor = effect(From),
    once(( hypothetical(Major, Minor, Conclusion, Verdict),
           Verdict = mood(_, _, legitimate) )).

%   ----------------------------------------------------------------
%   Thesis XXIII.  "Divina Essentia, per hoc quod exercitae actualitati
%   ipsius esse identificatur, seu per hoc quod est ipsum Esse
%   subsistens, in sua veluti metaphysica ratione bene nobis constituta
%   proponitur, et per hoc idem rationem nobis exhibet suae infinitatis
%   in perfectione."
%
%   The metaphysical essence is the first perfection we conceive in God,
%   by which he is distinguished from all else and from which the other
%   attributes follow.  Each attribute below is derived from
%   ipsum_esse_subsistens/1 and the principles of act and potency only.

%!  metaphysical_essence(?Kind, ?Essence)
metaphysical_essence(K, ipsum_esse_subsistens) :-
    ipsum_esse_subsistens(K).

%!  divine_attribute(?Kind, ?Attribute, ?Because)
divine_attribute(K, infinite, effatum(9)) :-
    ipsum_esse_subsistens(K),
    \+ limited(K, _).
divine_attribute(K, unique, effatum(10)) :-
    ipsum_esse_subsistens(K),
    unique_in_order(existence, [K]).
divine_attribute(K, simplest, thesis(3)) :-
    ipsum_esse_subsistens(K),
    simplest(K).
divine_attribute(K, immutable, effatum(1)) :-
    ipsum_esse_subsistens(K),
    pure_act(K).
divine_attribute(K, in_no_genus, thesis(4)) :-
    ipsum_esse_subsistens(K),
    forall(( participates_esse(C) ), predication_of_being(K, C, analogical)).

%   ----------------------------------------------------------------
%   Thesis XXIV.  "Ipsa igitur puritate sui esse, a finitis omnibus
%   rebus secernitur Deus.  Inde infertur primo, mundum nonnisi per
%   creationem a Deo procedere potuisse; deinde virtutem creativam, qua
%   per se primo attingitur ens in quantum ens, nec miraculose ulli
%   finitae naturae esse communicabilem; nullum denique creatum agens
%   in esse cuiuscumque effectus influere, nisi motione accepta a prima
%   causa."
%
%   Creation is the production of being as being, from no presupposed
%   subject.  "Inter omnes autem effectus, universalissimum est ipsum
%   esse.  Unde oportet quod sit proprius effectus primae et
%   universalissimae causae, quae est Deus" (Summa I q.45 a.5).  An
%   instrument acts by disposing a subject for the principal agent's
%   effect; creation presupposes no subject, so nothing can create even
%   as an instrument (ibid.).

%!  can_create(?Kind)
can_create(K) :-
    ipsum_esse_subsistens(K).

presupposes_subject(generation).
presupposes_subject(alteration).
action(creation).
action(generation).
action(alteration).

%!  instrument_of(?Action, ?Possible)   Can a creature act as an
%   instrument in this action?
instrument_of(A, yes) :- action(A), presupposes_subject(A).
instrument_of(A, no)  :- action(A), \+ presupposes_subject(A).

%!  needs_premotion(?Kind)
%   A created agent passes from potency to act when it acts (its
%   operation is an accident received in it), and nothing passes from
%   potency to act except by a being in act (effatum V).  The being in
%   act that is not itself moved is the first cause.
needs_premotion(K) :-
    user:has_operation(K, _),
    composition(K, accident, _, _).
