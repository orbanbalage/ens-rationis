/*  core/checks.pl -- consistency checks for the bilingual layer.

    check_bilingual(-Problems) lists every breach of the design rules:
      no_label(Id, Lang)          a concept lacks a label in a language
      no_source(Passage, Lang)    a text has no source
      no_translator(Passage, en)  an English text has no translator fact
      missing_version(P, Lang)    a passage exists in one language only
      no_about(Passage)           a passage is not linked to any concept
      unknown_concept(P, Id)      about/2 names an ID that is no concept
*/

:- encoding(utf8).

:- module(checks,
          [ check_bilingual/1,     % -Problems
            concept_id/1           % ?Id
          ]).

:- use_module(library(lists)).

concept_id(Id) :-
    setof(I, K^some_concept(I, K), Ids),
    member(Id, Ids).

some_concept(I, K) :- user:concept(I, K).

check_bilingual(Problems) :-
    findall(P, problem(P), Ps),
    sort(Ps, Problems).

problem(no_label(Id, Lang)) :-
    concept_id(Id),
    user:language(Lang),
    \+ user:label(Id, Lang, _).
problem(no_source(Pa, Lang)) :-
    user:text(Pa, Lang, _),
    \+ user:source(Pa, Lang, _).
problem(no_translator(Pa, en)) :-
    user:text(Pa, en, _),
    \+ user:translator(Pa, en, _).
problem(missing_version(Pa, Lang)) :-
    user:text(Pa, _, _),
    user:language(Lang),
    \+ user:text(Pa, Lang, _).
problem(no_about(Pa)) :-
    user:text(Pa, la, _),
    \+ user:about(Pa, _).
problem(unknown_concept(Pa, Id)) :-
    user:about(Pa, Id),
    \+ user:concept(Id, _).
