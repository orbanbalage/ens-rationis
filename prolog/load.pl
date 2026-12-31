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

% The Summa: texts (generated), terms, and the arguments of each article.
:- ensure_loaded(kb(summa/data/lexicon)).
:- ensure_loaded(kb(summa/data/prima_pars/q002)).
:- ensure_loaded(kb(summa/data/prima_pars/q003)).
:- ensure_loaded(kb(summa/data/prima_pars/q004)).
:- ensure_loaded(kb(summa/data/prima_pars/q005)).
:- ensure_loaded(kb(summa/data/prima_pars/q006)).
:- ensure_loaded(kb(summa/data/prima_pars/q007)).
:- ensure_loaded(kb(summa/data/prima_pars/q008)).
:- ensure_loaded(kb(summa/data/prima_pars/q009)).
:- ensure_loaded(kb(summa/data/prima_pars/q010)).
:- ensure_loaded(kb(summa/data/prima_pars/q011)).
:- ensure_loaded(kb(summa/data/prima_pars/q012)).
:- ensure_loaded(kb(summa/data/prima_pars/q013)).
:- ensure_loaded(kb(summa/data/prima_pars/q014)).
:- ensure_loaded(kb(summa/data/prima_pars/q015)).
:- ensure_loaded(kb(summa/data/prima_pars/q016)).
:- ensure_loaded(kb(summa/data/prima_pars/q017)).
:- ensure_loaded(kb(summa/data/prima_pars/q018)).
:- ensure_loaded(kb(summa/data/prima_pars/q019)).
:- ensure_loaded(kb(summa/data/prima_pars/q020)).
:- ensure_loaded(kb(summa/data/prima_pars/q021)).
:- ensure_loaded(kb(summa/data/prima_pars/q022)).
:- ensure_loaded(kb(summa/data/prima_pars/q023)).
:- ensure_loaded(kb(summa/data/prima_pars/q024)).
:- ensure_loaded(kb(summa/data/prima_pars/q025)).
:- ensure_loaded(kb(summa/data/prima_pars/q026)).
:- ensure_loaded(kb(summa/data/prima_pars/q027)).
:- ensure_loaded(kb(summa/data/prima_pars/q028)).
:- ensure_loaded(kb(summa/data/prima_pars/q029)).
:- ensure_loaded(kb(summa/data/prima_pars/q030)).
:- ensure_loaded(kb(summa/data/prima_pars/q031)).
:- ensure_loaded(kb(summa/data/prima_pars/q032)).
:- ensure_loaded(kb(summa/data/prima_pars/q033)).
:- ensure_loaded(kb(summa/data/prima_pars/q034)).
:- ensure_loaded(kb(summa/data/prima_pars/q035)).
:- ensure_loaded(kb(summa/data/prima_pars/q036)).
:- ensure_loaded(kb(summa/data/prima_pars/q037)).
:- ensure_loaded(kb(summa/data/prima_pars/q038)).
:- ensure_loaded(kb(summa/data/prima_pars/q039)).
:- ensure_loaded(kb(summa/data/prima_pars/q040)).
:- ensure_loaded(kb(summa/data/prima_pars/q041)).
:- ensure_loaded(kb(summa/data/prima_pars/q042)).
:- ensure_loaded(kb(summa/data/prima_pars/q043)).
:- ensure_loaded(kb(summa/data/prima_pars/q044)).
:- ensure_loaded(kb(summa/data/prima_pars/q045)).
:- ensure_loaded(kb(summa/data/prima_pars/q046)).
:- ensure_loaded(kb(summa/data/prima_pars/q047)).
:- ensure_loaded(kb(summa/data/prima_pars/q048)).
:- ensure_loaded(kb(summa/data/prima_pars/q049)).
:- ensure_loaded(kb(summa/data/prima_pars/q050)).
:- ensure_loaded(kb(summa/data/prima_pars/q051)).
:- ensure_loaded(kb(summa/data/prima_pars/q052)).
:- ensure_loaded(kb(summa/data/prima_pars/q053)).
:- ensure_loaded(kb(summa/data/prima_pars/q054)).
:- ensure_loaded(kb(summa/data/prima_pars/q055)).
:- ensure_loaded(kb(summa/data/prima_pars/q056)).
:- ensure_loaded(kb(summa/data/prima_pars/q057)).
:- ensure_loaded(kb(summa/data/prima_pars/q058)).
:- ensure_loaded(kb(summa/data/prima_pars/q059)).
:- ensure_loaded(kb(summa/data/prima_pars/q060)).
:- ensure_loaded(kb(summa/data/prima_pars/q061)).
:- ensure_loaded(kb(summa/data/prima_pars/q062)).
:- ensure_loaded(kb(summa/data/prima_pars/q063)).
:- ensure_loaded(kb(summa/data/prima_pars/q064)).
:- ensure_loaded(kb(summa/data/prima_pars/q065)).
:- ensure_loaded(kb(summa/data/prima_pars/q066)).
:- ensure_loaded(kb(summa/data/prima_pars/q067)).
:- ensure_loaded(kb(summa/data/prima_pars/q068)).
:- ensure_loaded(kb(summa/data/prima_pars/q069)).
:- ensure_loaded(kb(summa/data/prima_pars/q070)).
:- ensure_loaded(kb(summa/data/prima_pars/q071)).
:- ensure_loaded(kb(summa/data/prima_pars/q072)).
:- ensure_loaded(kb(summa/data/prima_pars/q073)).
:- ensure_loaded(kb(summa/data/prima_pars/q074)).
:- ensure_loaded(kb(summa/prima_pars/q002)).
:- ensure_loaded(kb(summa/prima_pars/q003)).
:- ensure_loaded(kb(summa/prima_pars/q004)).
:- ensure_loaded(kb(summa/prima_pars/q005)).
:- ensure_loaded(kb(summa/prima_pars/q006)).
:- ensure_loaded(kb(summa/prima_pars/q007)).
:- ensure_loaded(kb(summa/prima_pars/q008)).
:- ensure_loaded(kb(summa/prima_pars/q009)).
:- ensure_loaded(kb(summa/prima_pars/q010)).
:- ensure_loaded(kb(summa/prima_pars/q011)).
:- ensure_loaded(kb(summa/prima_pars/q012)).
:- ensure_loaded(kb(summa/prima_pars/q013)).
:- ensure_loaded(kb(summa/prima_pars/q014)).
:- ensure_loaded(kb(summa/prima_pars/q015)).
:- ensure_loaded(kb(summa/prima_pars/q016)).
:- ensure_loaded(kb(summa/prima_pars/q017)).
:- ensure_loaded(kb(summa/prima_pars/q018)).
:- ensure_loaded(kb(summa/prima_pars/q019)).
:- ensure_loaded(kb(summa/prima_pars/q020)).
:- ensure_loaded(kb(summa/prima_pars/q021)).
:- ensure_loaded(kb(summa/prima_pars/q022)).
:- ensure_loaded(kb(summa/prima_pars/q023)).
:- ensure_loaded(kb(summa/prima_pars/q024)).
:- ensure_loaded(kb(summa/prima_pars/q025)).
:- ensure_loaded(kb(summa/prima_pars/q026)).
:- ensure_loaded(kb(summa/prima_pars/q027)).
:- ensure_loaded(kb(summa/prima_pars/q028)).
:- ensure_loaded(kb(summa/prima_pars/q029)).
:- ensure_loaded(kb(summa/prima_pars/q030)).
:- ensure_loaded(kb(summa/prima_pars/q031)).
:- ensure_loaded(kb(summa/prima_pars/q032)).
:- ensure_loaded(kb(summa/prima_pars/q033)).
:- ensure_loaded(kb(summa/prima_pars/q034)).
:- ensure_loaded(kb(summa/prima_pars/q035)).
:- ensure_loaded(kb(summa/prima_pars/q036)).
:- ensure_loaded(kb(summa/prima_pars/q037)).
:- ensure_loaded(kb(summa/prima_pars/q038)).
:- ensure_loaded(kb(summa/prima_pars/q039)).
:- ensure_loaded(kb(summa/prima_pars/q040)).
:- ensure_loaded(kb(summa/prima_pars/q041)).
:- ensure_loaded(kb(summa/prima_pars/q042)).
:- ensure_loaded(kb(summa/prima_pars/q043)).
:- ensure_loaded(kb(summa/prima_pars/q044)).
:- ensure_loaded(kb(summa/prima_pars/q045)).
:- ensure_loaded(kb(summa/prima_pars/q046)).
:- ensure_loaded(kb(summa/prima_pars/q047)).
:- ensure_loaded(kb(summa/prima_pars/q048)).
:- ensure_loaded(kb(summa/prima_pars/q049)).
:- ensure_loaded(kb(summa/prima_pars/q050)).
:- ensure_loaded(kb(summa/prima_pars/q051)).
:- ensure_loaded(kb(summa/prima_pars/q052)).
:- ensure_loaded(kb(summa/prima_pars/q053)).
:- ensure_loaded(kb(summa/prima_pars/q054)).
:- ensure_loaded(kb(summa/prima_pars/q055)).
:- ensure_loaded(kb(summa/prima_pars/q056)).
:- ensure_loaded(kb(summa/prima_pars/q057)).
:- ensure_loaded(kb(summa/prima_pars/q058)).
:- ensure_loaded(kb(summa/prima_pars/q059)).
:- ensure_loaded(kb(summa/prima_pars/q060)).
:- ensure_loaded(kb(summa/prima_pars/q061)).
:- ensure_loaded(kb(summa/prima_pars/q062)).
:- ensure_loaded(kb(summa/prima_pars/q063)).
:- ensure_loaded(kb(summa/prima_pars/q064)).
:- ensure_loaded(kb(summa/prima_pars/q065)).
:- ensure_loaded(kb(summa/prima_pars/q066)).
:- ensure_loaded(kb(summa/prima_pars/q067)).
:- ensure_loaded(kb(summa/prima_pars/q068)).

% The Summa: reasoning.
:- use_module(kb(summa/argue)).
:- use_module(kb(summa/disputatio)).
