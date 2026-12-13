/*  load.pl -- load the knowledge base.

    swipl prolog/load.pl
    ?- render(prop(a, man, animal), la, S).
*/

:- prolog_load_context(directory, Dir),
   asserta(user:file_search_path(kb, Dir)).

% Shared data predicates (label/3, text/3, source/3, ...).
:- ensure_loaded(kb(core/schema)).

% Facts, in module user.
:- ensure_loaded(kb(logic/data/tree)).
:- ensure_loaded(kb(logic/data/concepts)).
:- ensure_loaded(kb(logic/data/lexicon_la)).
:- ensure_loaded(kb(logic/data/lexicon_en)).
:- ensure_loaded(kb(logic/data/texts_la)).
:- ensure_loaded(kb(logic/data/texts_en)).

% Reasoning.
:- use_module(kb(core/render)).
:- use_module(kb(core/checks)).
:- use_module(kb(logic/predicables)).
:- use_module(kb(logic/propositions)).
:- use_module(kb(logic/opposition)).
:- use_module(kb(logic/conversion)).
:- use_module(kb(logic/semantics)).
:- use_module(kb(logic/syllogism)).
:- use_module(kb(logic/reduction)).
:- use_module(kb(logic/hypothetical)).
:- use_module(kb(logic/prover)).

% Metaphysics: facts, in module user.
:- ensure_loaded(kb(metaphysics/data/kinds)).
:- ensure_loaded(kb(metaphysics/data/concepts)).
:- ensure_loaded(kb(metaphysics/data/theses)).
:- ensure_loaded(kb(metaphysics/data/principles)).
:- ensure_loaded(kb(metaphysics/data/lexicon_la)).
:- ensure_loaded(kb(metaphysics/data/lexicon_en)).
:- ensure_loaded(kb(metaphysics/data/texts_la)).
:- ensure_loaded(kb(metaphysics/data/texts_en)).

% Metaphysics: reasoning.
:- use_module(kb(metaphysics/act_potency)).
:- use_module(kb(metaphysics/being)).
:- use_module(kb(metaphysics/cosmology)).
:- use_module(kb(metaphysics/psychology)).
:- use_module(kb(metaphysics/theodicy)).
:- use_module(kb(metaphysics/arguments)).
:- use_module(kb(metaphysics/theses)).
