/*  metaphysics/cosmology.pl -- matter and form, quantity, individuation,
    place: Theses VIII to XII.
*/

:- encoding(utf8).

:- module(cosmology,
          [ essential_parts/3,       % ?Kind, ?Matter, ?Form
            principle_of_body/1,     % ?Principle
            has_esse_per_se/1,       % ?X
            produced_per_se/1,       % ?X
            in_category/3,           % ?X, ?Category, ?How
            parts/2,                 % ?Kind, ?PartsKind
            quantity_distinct/1,     % ?Kind
            individuation/2,         % ?Kind, ?Principle
            presence/2,              % ?Kind, ?Mode
            places/2                 % ?Kind, ?HowMany
          ]).

:- use_module(library(lists)).
:- use_module(act_potency).

%   ----------------------------------------------------------------
%   Thesis VIII.  "Creatura vero corporalis est quoad ipsam essentiam
%   composita potentia et actu; quae potentia et actus ordinis
%   essentiae, materiae et formae nominibus designantur."

%!  essential_parts(?Kind, ?Matter, ?Form)
essential_parts(K, prime_matter, F) :-
    composition(K, essence, prime_matter, F).

%   ----------------------------------------------------------------
%   Thesis IX.  "Earum partium neutra per se esse habet, nec per se
%   producitur vel corrumpitur, nec ponitur in praedicamento nisi
%   reductive ut principium substantiale."
%
%   Esse belongs to what subsists: Summa I q.45 a.4, "formae autem et
%   accidentia ... non dicuntur entia quasi ipsa sint, sed quia eis
%   aliquid est", and so they are concreated rather than created.  The
%   thesis speaks of bodies as such; the human soul, a spiritual form,
%   is the exception that Thesis XV states and Hugon notes ("No hablamos
%   aquí de una forma espiritual, como el alma humana", Las XXIV Tesis,
%   p. 40).  So a form has esse per se when it subsists, and only the
%   rational soul does (psychology:subsistent_form/1).

%!  principle_of_body(?P)   matter, or the substantial form of a body.
principle_of_body(prime_matter) :-
    once(composition(_, essence, prime_matter, _)).
principle_of_body(F) :-
    composition(_, essence, prime_matter, F).

%!  has_esse_per_se(?X)
%   A complete kind, or a form that operates by itself (Summa I q.75
%   a.3: "similiter enim unumquodque habet esse et operationem").
has_esse_per_se(K) :-
    user:kind(K).
has_esse_per_se(F) :-
    principle_of_body(F),
    F \== prime_matter,
    once(operates_per_se(F)).

operates_per_se(F) :-
    user:substantial_form_of(K, F),
    user:has_operation(K, Op),
    user:operation_mode(Op, inorganic).

%!  produced_per_se(?X)   What is the term of production is what has esse.
produced_per_se(X) :-
    has_esse_per_se(X).

%!  in_category(?X, ?Category, ?How)   How = directly or reductively.
in_category(K, substance, directly) :-
    user:kind(K),
    \+ pure_act(K).                  % God is in no genus (Summa I q.3 a.5)
in_category(P, substance, reductively) :-
    principle_of_body(P).

%   ----------------------------------------------------------------
%   Thesis X.  "Etsi corpoream naturam extensio in partes integrales
%   consequitur, non tamen idem est corpori esse substantiam et esse
%   quantum ... Quantitas vero, quae extensionem substantiae tribuit, a
%   substantia realiter differt, et est veri nominis accidens."
%
%   Integral parts (homogeneous, outside one another) come from
%   quantity; essential parts (matter and form, within one another) from
%   the composition of the essence.  The real distinction follows from
%   the accidental composition: quantity is an act received in the
%   substance as in its potency (Lumbreras: "between the persevering
%   support of successive quantities and these quantities in
%   succession").  St Thomas: "prima dispositio materiae est quantitas
%   dimensiva" (Summa III q.77 a.2).

%!  parts(?Kind, ?PartsKind)   integral or essential.
parts(K, essential) :- composition(K, essence, prime_matter, _).
parts(K, integral)  :- quantity_distinct(K).

%!  quantity_distinct(?Kind)   Kind has quantity as an accident really
%   distinct from its substance.
quantity_distinct(K) :-
    corporeal(K),
    composition(K, accident, substance, _).

%   ----------------------------------------------------------------
%   Thesis XI.  "Quantitate signata materia principium est
%   individuationis, id est, numericae distinctionis, quae in puris
%   spiritibus esse non potest, unius individui ab alio in eadem natura
%   specifica."

%!  individuation(?Kind, ?Principle)
individuation(K, materia_signata) :-
    multiplied_in_species(K),
    quantity_distinct(K).
individuation(K, none_within_species) :-
    user:kind(K),
    \+ multiplied_in_species(K),
    \+ pure_act(K).

%   ----------------------------------------------------------------
%   Thesis XII.  "Eadem efficitur quantitate ut corpus circumscriptive
%   sit in loco, et in uno tantum loco de quacumque potentia per hunc
%   modum esse possit."
%
%   St Thomas, Summa I q.52 a.2: "corpus est in loco circumscriptive,
%   quia commensuratur loco.  Angelus autem non circumscriptive ...
%   sed definitive, quia ita est in uno loco, quod non in alio.  Deus
%   autem neque circumscriptive neque definitive, quia est ubique."

%!  presence(?Kind, ?Mode)
presence(K, circumscriptive) :-
    quantity_distinct(K).
presence(K, definitive) :-
    user:kind(K),
    \+ corporeal(K),
    limited(K, existence).
presence(K, everywhere) :-
    pure_act(K).

%!  places(?Kind, ?HowMany)   By its own mode of presence.
places(K, one)        :- presence(K, circumscriptive).
places(K, one)        :- presence(K, definitive).
places(K, all)        :- presence(K, everywhere).
