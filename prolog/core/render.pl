/*  core/render.pl -- language-neutral structures to Latin and English.

    say(+Id, +Lang, -Label)       the label of a concept, falling back to
                                  the ID itself (in brackets) if missing.
    render(+X, +Lang, -String)    a proposition, syllogism, hypothetical
                                  proposition or proof as a sentence.

    Latin agreement: the sign agrees with the subject noun (omnis homo,
    omne animal, nulla substantia), a predicate adjective agrees with the
    subject's gender (omnis homo est justus, omne animal est sensibile).
*/

:- encoding(utf8).

:- module(render,
          [ say/3,
            render/3,
            render_proof/3
          ]).

:- use_module(library(lists)).
:- use_module(library(apply)).

say(Id, Lang, Label) :-
    (   user:label(Id, Lang, Label0) -> Label = Label0
    ;   format(atom(Label), '[~w]', [Id])
    ).

%   ----------------------------------------------------------------
%   Propositions

render(prop(F, S, P), Lang, Str) :- !,
    render_prop(Lang, F, S, P, Str).
render(syl(Maj, Min, C), Lang, Str) :- !,
    render(Maj, Lang, A), render(Min, Lang, B), render(C, Lang, D),
    connective(Lang, minor, Atqui), connective(Lang, conclusion, Ergo),
    format(string(Str), "~s ~w ~s ~w ~s", [A, Atqui, B, Ergo, D]).
render(if(P, Q), Lang, Str) :- !,
    render(P, Lang, A), render(Q, Lang, B),
    connective(Lang, if, Si), connective(Lang, then, Then),
    format(string(Str), "~w ~s~w ~s", [Si, A, Then, B]).
render(or(Ps), Lang, Str) :- !,
    maplist([P, S]>>render(P, Lang, S), Ps, Ss),
    connective(Lang, or, Or),
    atomic_list_concat(Ss, Or, Str0), string_concat(Str0, "", Str).
render(not(P), Lang, Str) :- !,
    render(P, Lang, A),
    connective(Lang, not, Non),
    format(string(Str), "~w~s", [Non, A]).
render(Id, Lang, Str) :-
    atom(Id), !,
    say(Id, Lang, L), atom_string(L, Str).

connective(la, minor, 'Atqui').
connective(la, conclusion, 'Ergo').
connective(la, if, 'Si').
connective(la, then, ',').
connective(la, or, ' aut ').
connective(la, not, 'Non: ').
connective(en, minor, 'But').
connective(en, conclusion, 'Therefore').
connective(en, if, 'If').
connective(en, then, ', then').
connective(en, or, ' or ').
connective(en, not, 'Not: ').

render_prop(la, F, S, P, Str) :-
    la_noun(S, nom, SForm, G),
    la_predicate(P, G, PForm),
    (   singular(S)
    ->  ( F == a -> Copula = 'est' ; Copula = 'non est' ),
        format(string(Str), "~w ~w ~w.", [SForm, Copula, PForm])
    ;   la_sign(F, G, Sign, Copula),
        (   Sign == ''
        ->  format(string(Str0), "~w ~w ~w.", [SForm, Copula, PForm]),
            capitalise(Str0, Str)
        ;   format(string(Str0), "~w ~w ~w ~w.", [Sign, SForm, Copula, PForm]),
            capitalise(Str0, Str)
        )
    ).
render_prop(en, F, S, P, Str) :-
    en_noun(S, SForm),
    en_predicate(P, PForm),
    (   singular(S)
    ->  ( F == a -> Copula = 'is' ; Copula = 'is not' ),
        format(string(Str), "~w ~w ~w.", [SForm, Copula, PForm])
    ;   en_sign(F, Sign, Copula),
        (   Sign == ''
        ->  format(string(Str0), "~w ~w ~w.", [SForm, Copula, PForm])
        ;   format(string(Str0), "~w ~w ~w ~w.", [Sign, SForm, Copula, PForm])
        ),
        capitalise(Str0, Str)
    ).

singular(S) :- atom(S), user:individual_of(S, _), !.
singular(S) :- atom(S), user:singular_name(S).

la_sign(a, G, Sign, est)         :- la_form(omnis, G, Sign).
la_sign(e, G, Sign, est)         :- la_form(nullus, G, Sign).
la_sign(i, G, Sign, est)         :- la_form(aliquis, G, Sign).
la_sign(o, G, Sign, 'non est')   :- la_form(aliquis, G, Sign).
la_sign(indef(affirmative), _, '', est).
la_sign(indef(negative), _, '', 'non est').

la_form(omnis,   m, omnis).   la_form(omnis,   f, omnis).   la_form(omnis,   n, omne).
la_form(nullus,  m, nullus).  la_form(nullus,  f, nulla).   la_form(nullus,  n, nullum).
la_form(aliquis, m, aliquis). la_form(aliquis, f, aliqua).  la_form(aliquis, n, aliquod).

en_sign(a, 'every', is).
en_sign(e, 'no', is).
en_sign(i, 'some', is).
en_sign(o, 'some', 'is not').
en_sign(indef(affirmative), '', is).
en_sign(indef(negative), '', 'is not').

%   Latin nouns.  An infinite term keeps the gender of its noun.
la_noun(non(T), C, Form, G) :- !,
    la_noun(T, C, F0, G), atom_concat('non ', F0, Form).
la_noun(T, _, Form, G) :-
    (   user:lex(T, la, noun(Form, G)) -> true
    ;   user:lex(T, la, proper(Form)) -> G = m
    ;   user:lex(T, la, adj(M, F, N)) -> G = n, Form0 = N, Form = Form0, _ = M-F
    ;   say(T, la, Form), G = n
    ).

la_predicate(non(T), G, Form) :- !,
    la_predicate(T, G, F0), atom_concat('non ', F0, Form).
la_predicate(T, G, Form) :-
    (   user:lex(T, la, adj(M, F, N))
    ->  nth_gender(G, [M, F, N], Form)
    ;   user:lex(T, la, noun(Form, _)) -> true
    ;   user:lex(T, la, proper(Form)) -> true
    ;   say(T, la, Form)
    ).

nth_gender(m, [M, _, _], M).
nth_gender(f, [_, F, _], F).
nth_gender(n, [_, _, N], N).

%   English.
en_noun(non(T), Form) :- !, en_noun(T, F0), atom_concat('non-', F0, Form).
en_noun(T, Form) :-
    (   user:lex(T, en, noun(Form, _)) -> true
    ;   user:lex(T, en, proper(Form)) -> true
    ;   user:lex(T, en, adj(A)) -> format(atom(Form), '~w thing', [A])
    ;   say(T, en, Form)
    ).

en_predicate(non(T), Form) :- !,
    en_noun(T, F0), format(atom(Form), 'a non-~w', [F0]).
en_predicate(T, Form) :-
    (   user:lex(T, en, adj(Form)) -> true
    ;   user:lex(T, en, noun(N, Art))
    ->  ( Art == none -> Form = N ; format(atom(Form), '~w ~w', [Art, N]) )
    ;   user:lex(T, en, proper(Form)) -> true
    ;   say(T, en, Form)
    ).

capitalise(S0, S) :-
    string_chars(S0, [C|Cs]), upcase_atom(C, U),
    atom_chars(U, [UC]), string_chars(S, [UC|Cs]).

%   ----------------------------------------------------------------
%   Proofs, as an indented list.

render_proof(Proof, Lang, Lines) :-
    phrase(proof_lines(Proof, Lang, 0), Lines).

proof_lines(proof(P, How), Lang, D) --> !,
    { render(P, Lang, S), how(How, Lang, H), indent(D, I),
      format(string(Line), "~w~s  (~w)", [I, S, H]), D1 is D + 1 },
    [Line],
    sub_proofs(How, Lang, D1).

sub_proofs(given(_), _, _) --> [].
sub_proofs(conversion(_, P), L, D) --> proof_lines(P, L, D).
sub_proofs(subalternation(P), L, D) --> proof_lines(P, L, D).
sub_proofs(syllogism(_, A, B), L, D) --> proof_lines(A, L, D), proof_lines(B, L, D).

how(given(Id), _, Id).
how(conversion(K, _), Lang, H) :- say(conversion(K), Lang, H).
how(subalternation(_), Lang, H) :- say(opposition(subaltern), Lang, H).
how(syllogism(N, _, _), Lang, H) :- say(N, Lang, H).

indent(D, I) :- N is D * 2, length(Cs, N), maplist(=(' '), Cs), atom_chars(I, Cs).
