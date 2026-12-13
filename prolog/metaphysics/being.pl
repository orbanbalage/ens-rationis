/*  metaphysics/being.pl -- essence and esse, the analogy of being,
    substance and accidents, relation, the spiritual creature: Theses
    III to VII.
*/

:- encoding(utf8).

:- module(being,
          [ ipsum_esse_subsistens/1,  % ?Kind
            participates_esse/1,      % ?Kind
            really_distinct/3,        % ?Kind, ?A, ?B
            simplest/1,               % ?Kind
            mode_of_esse/2,           % ?Being, ?Mode
            predication_of_being/3,   % +A, +B, -How
            analogy_of_being/3,       % +A, +B, -Analogies
            accidents_need_esse/1,    % -Violations
            relation_kind/2,          % ?Relation, ?RealOrOfReason
            spiritual_creature/1,     % ?Kind
            compositions/2            % +Kind, -Orders
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).
:- use_module(act_potency).

%   ----------------------------------------------------------------
%   Thesis III.  "In absoluta ipsius esse ratione unus subsistit Deus,
%   unus est simplicissimus; cetera cuncta quae ipsum esse participant,
%   naturam habent qua esse coarctatur, ac tamquam distinctis realiter
%   principiis, essentia et esse constant."

%!  ipsum_esse_subsistens(?Kind)   esse not received in any essence.
ipsum_esse_subsistens(K) :-
    pure_in_order(K, existence).

%!  participates_esse(?Kind)       esse received and restricted.
participates_esse(K) :-
    composition(K, existence, essence, esse).

%!  really_distinct(?Kind, ?A, ?B)
%   Potency and act that compose a thing are really distinct principles
%   of it (Hugon, p. 308: "Essentia porro est potentia ipsa realis,
%   existentia est actus.  Igitur essentia est aliqua realitas
%   distincta ab actu existentiae").
really_distinct(K, P, A) :-
    composition(K, _, P, A).

%!  simplest(?Kind)   No composition of any kind.
simplest(K) :-
    pure_act(K).

%!  compositions(+Kind, -Orders)   The orders in which Kind is composed.
compositions(K, Os) :-
    findall(O, ( order(O), once(composition(K, O, _, _)) ), Os).

%   ----------------------------------------------------------------
%   Thesis IV.  "Ens, quod denominatur ab esse, non univoce de Deo ac de
%   creaturis dicitur, nec tamen prorsus aequivoce, sed analogice,
%   analogia tum attributionis tum proportionalitatis."
%
%   Univocal: the same notion in each.  Being is had by essence in God
%   and by participation in creatures, in itself by substance and in
%   another by accident, so the notion is not the same.  Equivocal:
%   nothing in common but the name.  But esse is intrinsic to each, and
%   the creature has it from God as effect from cause (Summa I q.13
%   a.5: "si non erit convenientia nisi ex nomine tantum ... omnes
%   demonstrationes a philosophis datae de Deo essent sophisticae").
%
%   Which analogy?  The thesis says both attribution and
%   proportionality.  St Thomas, in the article the thesis cites (I
%   q.13 a.5), calls it analogy "unius ad alterum", not "multorum ad
%   unum".  Hugon (Metaphysica, p. 258-260) concludes: "Analogia inter
%   Deum et creaturas, substantiam et accidens, non est analogia
%   plurium ad tertium, sed unius ad alterum" and "est analogia
%   proportionalitatis; est etiam proportionis, non formaliter, sed
%   virtualiter."  In Hugon's Logic (tr. I q.1 a.3) "proportion" is the
%   analogy unius ad alterum and "attribution" the analogy plurium ad
%   tertium.  So the thesis's attributio is Hugon's proportio, and both
%   are encoded with Hugon's qualification: proper proportionality
%   formally, the analogy of one to another virtually.

%!  mode_of_esse(?Being, ?Mode)
mode_of_esse(K, by_essence)       :- ipsum_esse_subsistens(K).
mode_of_esse(K, by_participation) :- participates_esse(K).
mode_of_esse(substance, in_itself).
mode_of_esse(accident,  in_another).

%!  cause_of_esse(?Cause, ?Effect)
cause_of_esse(C, K) :-
    ipsum_esse_subsistens(C),
    participates_esse(K).

%   Substance is prior to accident, and accident has its esse in it.
prior_in_being(substance, accident).

%!  predication_of_being(+A, +B, -How) is semidet.
%   Being is never univocal of two different beings: it is not a genus,
%   since the differences that would contract it are themselves being
%   (Hugon, Logica p. 67: "ens non praedicatur univoce de suis
%   inferioribus"; Grenier n. 504).  Nor is it equivocal: each has esse
%   intrinsically, as its own act.  So it is analogical.
predication_of_being(A, B, analogical) :-
    has_esse(A), has_esse(B),
    A \== B, !.

has_esse(X) :- mode_of_esse(X, _), !.

ordered(A, B) :- cause_of_esse(A, B).
ordered(A, B) :- cause_of_esse(B, A).
ordered(A, B) :- prior_in_being(A, B).
ordered(A, B) :- prior_in_being(B, A).

%!  analogy_of_being(+A, +B, -Analogies) is semidet.
%   Analogies is a list of Kind-How, How formal or virtual.  Proper
%   proportionality holds of any two beings (each has esse in proportion
%   to its own essence); the analogy of one to another holds, virtually,
%   where one is the cause or the subject of the other's esse.
analogy_of_being(A, B, As) :-
    predication_of_being(A, B, analogical),
    (   ordered(A, B)
    ->  As = [proper_proportionality-formal, proportion-virtual]
    ;   As = [proper_proportionality-formal]
    ).

%   ----------------------------------------------------------------
%   Thesis V.  "Est praeterea in omni creatura realis compositio
%   subiecti subsistentis cum formis secundario additis, sive
%   accidentibus: ea vero, nisi esse realiter in essentia distincta
%   reciperetur, intelligi non posset."
%
%   Hugon's fourth argument for the real distinction (p. 310-311):
%   accidental esse cannot be joined to substantial esse by identity
%   (they differ in genus) nor as act to potency (esse is the last act);
%   both must be received in a third, the essence, which must be
%   distinct from both.

%!  accidents_need_esse(-Violations) is det.
%   Every kind composed of substance and accidents is also composed of
%   essence and esse.
accidents_need_esse(Vs) :-
    findall(K, ( composition(K, accident, _, _),
                 \+ composition(K, existence, _, _) ), Vs).

%   ----------------------------------------------------------------
%   Thesis VI.  "Praeter absoluta accidentia est etiam relativum, sive
%   ad aliquid.  Quamvis enim ad aliquid non significet secundum
%   propriam rationem aliquid alicui inhaerens, saepe tamen causam in
%   rebus habet, et ideo realem entitatem distinctam a subiecto."
%
%   relation(Id, Subject, Term, Foundation).  St Thomas (Summa I q.28
%   a.1): a respect is real "quando aliquae res secundum suam naturam ad
%   invicem ordinatae sunt", of reason only "cum comparat ratio hominem
%   animali, ut speciem ad genus".  The creature's relation to God is
%   real, God's to the creature of reason only, since God is outside
%   the order of creatures (I q.13 a.7).

relation(creature_to_god, creature,    god,      dependence_in_esse).
relation(god_to_creature, god,         creature, creative_action).
relation(son_to_father,   son,         father,   generation).
relation(species_to_genus, man,        animal,   comparison_by_reason).

%   A foundation is real when it is something in the subject itself and
%   orders it, by its nature, to the term.  God's creative action is
%   his substance and does not order him to creatures (I q.13 a.7).
real_foundation(dependence_in_esse).
real_foundation(generation).

%!  relation_kind(?Relation, ?Kind)   Kind = real or of_reason.
relation_kind(R, real) :-
    relation(R, S, T, F),
    S \== T,
    real_foundation(F).
relation_kind(R, of_reason) :-
    relation(R, _, _, F),
    \+ real_foundation(F).

%   ----------------------------------------------------------------
%   Thesis VII.  "Creatura spiritualis est in sua essentia omnino
%   simplex.  Sed remanet in ea compositio duplex: essentiae cum esse et
%   substantiae cum accidentibus."

%!  spiritual_creature(?Kind)
spiritual_creature(K) :-
    user:kind(K),
    \+ user:uncaused(K),
    \+ corporeal(K).
